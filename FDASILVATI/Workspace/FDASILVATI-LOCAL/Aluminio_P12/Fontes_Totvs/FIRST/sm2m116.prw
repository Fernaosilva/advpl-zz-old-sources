#INCLUDE "SM2M116.CH" 
#INCLUDE "TBICONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
#INCLUDE "ISAMQry.CH"

#DEFINE ROTINA 		01 // Define a Rotina : 1-Inclusao / 2-Exclusao
#DEFINE TIPONF		02 // Considerar Notas : 1 - Compra , 2 - Devolucao
#DEFINE DATAINI		03 // Data Inicial para Filtro das NF Originais
#DEFINE DATAATE		04 // Data Final para Filtro das NF originais
#DEFINE FORNORI		05 // Cod. Fornecedor para Filtro das NF Originais
#DEFINE FORMUL		06 // Utiliza Formulario proprio ? 1-Sim,2-Nao
#DEFINE NUMNF		07 // Num. da NF de Conhecimento de Frete
#DEFINE SERNF		08 // Serie da NF de COnhecimento de Frete
#DEFINE FORNECE		09 // Codigo do Fornecedor da NF de FRETE
#DEFINE TES			10 // Tes utilizada na Classificacao da NF
#DEFINE VALOR		11 // Valor total do Frete sem Impostos
#DEFINE UFORIGEM	12 // Estado de Origem do Frete
#DEFINE AGLUTINA	13 // Aglutina Produtos : .T. , .F.
#DEFINE BSICMRET	14 // Base do Icms Retido    
#DEFINE VLICMRET	15 // Valor do Icms Retido
#DEFINE FILTRONF   16 // Filtra nota com conhecimento frete .F. , .T.
#DEFINE ALIQICMS	17  //Aliquota do ICMS

#DEFINE VALMERC	 	1	// Valor total do mercadoria                                                       
#DEFINE VALDESC		2	// Valor total do desconto
#DEFINE FRETE  		3	// Valor total do Frete
#DEFINE VALDESP		4	// Valor total da despesa                        
#DEFINE TOTF1	    5	// Total de Despesas Folder 1
#DEFINE TOTPE		6	// Total da Nota Fiscal
#DEFINE TOTF3	   	7	// Total utilizado no Folder 3
#DEFINE VALIRRF		8	// Valor IRRF
#DEFINE TOTIRRF		9	// Total abatendo IRRF

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM2M116  ³ Autor ³ Jose C. Frasson        ³ Data ³03.08.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Digitacao de Conhecimento de Frete              ³±±
±±³          ³ baseado na funcao MATA116                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SM2M116()
Private lInclui := .T.

While lInclui 
	SM2M116a(@lInclui)
EndDo
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM2M116a ³ Autor ³ Jose C. Frasson        ³ Data ³03.08.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Digitacao de Conhecimento de Frete              ³±±
±±³          ³ baseado na funcao MATA116                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SM2M116a(lInclui)
LOCAL cRetPE 	 	:= ""
LOCAL lContinua  	:= .T.  
LOCAL aUsButtons 	:= {}
LOCAL xAutoCab	 	:= .F.
Local aIndexSF1		:= {}
Local cFiltraSF1	:= ""
Local cQuerySF1		:= ""
Local cAuxFil   	:= ""
Local cMarca        := GetMark()
Local aCampos 		:=	{{ "F1_OK",,		" ",			"@!" },;
						 { "F1_EMISSAO",,	"Emissão", 		"@!" },; 	// "Emissao"
					 	 { "F1_DOC",, 		"Documento", 	"@!" },; 	// "Documento"
					 	 { "F1_SERIE",, 	"Série",		"@!" },; 	// "Série"
					 	 { "F1_PESSOA",, 	"Pessoa", 		"@!" },; 	// "Pessoa" 
					 	 { "F1_NOMPES",, 	"Nome", 		"@!" },; 	// "Nome" 
					 	 { "F1_VALBRUT",, 	"Valor da NF",  FieldDic("F1_VALBRUT",SD_FPICTURE,'SF1') }} // "Valor da NF"

Private cCadastro  		:= "" 
Private aParametros		:= {}
Private aBackSDE   		:= {}    
Private dEmisOld    	:= ""
Private cCA100ForOld	:= ""
Private cCondicaoOld 	:= ""
PRIVATE bFiltraBrw		:= {|| {"","","","","","",""}}

PRIVATE aRotina 		:= MenuDef()
PRIVATE cCodCat   		:= CriaVar("SED","ED_CODCAT")
PRIVATE cMoedaCor		:= "1" 

PRIVATE dDataIni
PRIVATE dDataFim
PRIVATE nRotina 
PRIVATE cFornOri
PRIVATE nTipoOri
PRIVATE lAglutProd
PRIVATE cUFOri	
Private lGerOs	 := .F.
Private c116UFOri	:= CriaVar("SA1","A1_EST",.F.)
Private lEdita := .T.					 	 					 	 

If cPaisLoc <> "BRA"
	HELP(2,STR0039,STR0021,STR0023) //"Use a rotina de inclusao de notas de entrada, selecionado o tipo FRETE, para incluir notas fiscais de conhecimento de frete. " //"Rotina fora de uso"
	lContinua := .F.
Else
	If !A116Setup(@aParametros)
		lContinua := .F.
	EndIf
EndIf

If lContinua
	dDataIni	:= aParametros[DATAINI]
	dDataFim	:= aParametros[DATAATE]
	nRotina     := aParametros[ROTINA]
	cFornOri	:= aParametros[FORNORI]
	nTipoOri	:= aParametros[TIPONF]
	lAglutProd	:= aParametros[AGLUTINA]
	cUFOri		:= aParametros[UFORIGEM]
	lFiltroNF	:= aParametros[FILTRONF]

	If nRotina == 1
		aadd(aRotina, {STR0004,"A116Inclui"	,0,5}) //"Excluir"
		lInclui := .F.
	Else
		aadd(aRotina, {STR0005,"A116Inclui",0,6}) //"Gera Conhec."
	End

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SF1")
	dbSetOrder(1)

	cFiltraSF1	:= "F1_FILIAL == '" + xFilial("SF1") + "' .And. "

	If !Empty(cFornOri)
		cFiltraSF1	+= "F1_PESSOA == '" + cFornOri + "' .And. "
	Endif	

	cFiltraSF1 += "DTOS(F1_DTDIGIT) >= '" + DTOS(dDataIni) + "' .And. " +;
				  "DTOS(F1_DTDIGIT) <= '" + DTOS(dDataFim) + "' .And. "

	If nRotina==1  // Excluir Conhecimentos
		cFiltraSF1 += 'F1_TIPO == "3" .And. F1_ORIGLAN == "F "'
	Else
		cFiltraSF1	+= 'F1_TIPO $"' + If(nTipoOri==1,"1","24")+'"'
		If lFiltroNF
			cFiltraSF1 += ' .AND. F1_ORIGLAN == "F "'
        Else
        	cFiltraSF1 += ' .AND. F1_ORIGLAN <> "F "'
		EndIf
		cFiltraSF1 += ' .AND. F1_STATUS == " "'
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza filtragem                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	bFiltraBrw := {|x| IIf(x==Nil,FilBrowse("SF1",@aIndexSF1,@cFiltraSF1),{cFiltraSF1,cQuerySF1,cAuxFil,aIndexSF1}) }
	Eval(bFiltraBrw)
	dbGotop()
	
	If !SF1->(Eof())
		If nRotina == 1
			MBrowse("SF1",cCadastro,aRotina) //"Cadastro de Bancos"  
		Else
			MarkBrowse("SF1",cCadastro,aRotina,"F1_OK",,aCampos,.T.,,,,,)
		EndIf
	Else
		HELP(2,STR0039,STR0050,STR0049) //"Atenção"###"Não existem registros com o filtro informado"###"Verifique os parâmetros da rotina"
		lContinua := .F.
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Restaura as condicoes de Entrada                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	EndFilBrw("SF1",aIndexSF1)
Else
	lInclui := .F.
EndIf
SF1->(dbSetOrder(1))
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A116Setup³ Autor ³                        ³ Data ³03.08.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz a montagem da tela de parametros do SM2M116.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1 : [1] Define a Rotina : 1-Inclusao / 2-Exclusao       ³±±
±±³          ³        [2] Considerar Notas : 1 - Compra , 2 - Devolucao   ³±±
±±³          ³        [3] Data Inicial para Filtro das NF Originais       ³±±
±±³          ³        [4] Data Final para Filtro das NF originais         ³±±
±±³          ³        [5] Cod. Fornecedor para Filtro das NF Originais    ³±±
±±³          ³        [6] Utiliza Formulario proprio ? 1-Sim,2-Nao        ³±±
±±³          ³        [7] Num. da NF de Conhecimento de Frete             ³±±
±±³          ³        [8] Serie da NF de COnhecimento de Frete            ³±±
±±³          ³        [9} Codigo do Fornecedor da NF de FRETE             ³±±
±±³          ³        [10]Tes utilizada na Classificacao da NF            ³±±
±±³          ³        [11]Valor total do Frete sem Impostos               ³±±
±±³          ³        [12]Estado de Origem do Frete                       ³±±
±±³          ³        [13]Aglutina Produtos : .T. , .F.                   ³±±
±±³          ³        [14]Base do Icms Retido                             ³±±
±±³          ³        [15]Valor do Icms Retido                            ³±±
±±³          ³        [16]Filtra nota com conhecimento frete 1-Nao , 2-Sim³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function A116Setup(aParametros)

Local aCombo1	    := {STR0006,STR0007} //"Incluir NF de Conhec. Frete"###"Excluir NF de Conhec. Frete"
Local aCombo2	    := {STR0008,STR0009} //"NF Normal"###"NF Devol./Benef."
Local aCombo3	    := {STR0010,STR0011} //"NÃo"###"Sim"
Local aCombo4	    := {STR0011,STR0010} //"Sim"###"NÃo"
Local aCliFor	    := {{STR0012,"FOR"},{STR0013,"SA1"}} //"Fornecedor"###"Cliente"
Local nCombo1	    := 1
Local nCombo2	    := 1
Local nCombo3	    := 1
Local nCombo4	    := 1

Local n116Valor	    := 0
Local n116BsIcmret	:= 0
Local n116VlrIcmRet	:= 0
Local n116BasIcm    := 0
Local nOpcAuto      := 2
Local nX            := 0
Local d116DataDe    := dDataBase() - 90
Local d116DataAte   := dDataBase()
Local c116Combo1    := aCombo1[nCombo1]
Local c116Combo2    := aCombo2[1]
Local c116Combo3    := aCombo3[1]
Local c116Combo4	:= aCombo4[1]

Local c116NumNF	    := CriaVar("SF1","F1_DOC")
Local c116SerNF	    := CriaVar("SF1","F1_SERIE")
Local c116Fornece   := CriaVar("SF1","F1_PESSOA")
Local c116Tes	    := CriaVar("SD1","D1_TES")
Local lRet		    := .F.
Local c116LojaOri   := ""

Local oDlg
Local oCombo2
Local oCombo3
Local oCombo4

Local oCliFor
Local oFornOri

Private aValidGet	:= {}
Private aCombo5	    := {STR0011,STR0010} //"NÃo"###"Sim"
Private nCombo5	    := 1
Private c116Combo5  := aCombo5[1]
Private c116FornOri   := CriaVar("SF1","F1_PESSOA")

Private oCombo1
Private oCombo5

//Abre o Video de Treinamento da rotina
M2M116Video (.F.)

   DEFINE MSDIALOG oDlg FROM 87 ,52  TO 480,609 TITLE STR0014+cCadastro Of oMainWnd PIXEL //"Parametros "
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Parâmetros para Filtro   |
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   @ 22 ,3   TO 68 ,274 LABEL STR0022 OF oDlg PIXEL //"Parametros do Filtro"
   @ 6 ,48  MSCOMBOBOX oCombo1 VAR c116Combo1 ITEMS aCombo1 SIZE 83 ,50 OF oDlg PIXEL VALID (nCombo1:=aScan(aCombo1,c116Combo1));
			ON CHANGE AtuSetup()
   @ 7  ,6   SAY STR0024 Of oDlg PIXEL SIZE 43,09 //"Quanto a Nota"
   @ 7  ,140 SAY STR0025 Of oDlg PIXEL SIZE 100 ,9 //"Filtrar notas com conhecimento de frete"
   @ 7  ,245 MSCOMBOBOX oCombo5 VAR c116Combo5 ITEMS aCombo5 SIZE 30 ,50 OF oDlg PIXEL When (nCombo1==1) VALID (nCombo5:=aScan(aCombo5,c116Combo5))
   @ 34 ,12  SAY STR0026 Of oDlg PIXEL SIZE 60 ,9 //"Data Inicial"
   @ 34 ,145 SAY STR0027 Of oDlg PIXEL SIZE 59 ,9 //"Data Final"
   @ 33 ,48  MSGET d116DataDe  Valid !Empty(d116DataDe) OF oDlg PIXEL SIZE 60 ,9
   @ 33 ,185 MSGET d116DataAte Valid !Empty(d116DataAte) OF oDlg PIXEL SIZE 60 ,9
	
   @ 52  ,12 SAY STR0028 Of oDlg PIXEL SIZE 54 ,9 //"Considerar"
   @ 51  ,48 MSCOMBOBOX oCombo2 VAR c116Combo2 ITEMS aCombo2 SIZE 60 ,50 OF oDlg PIXEL When .F. // (nCombo1==1) VALID ((nCombo2:=aScan(aCombo2,c116Combo2)),oCliFor:Refresh(),oFornOri:cF3:=aCliFor[nCombo2][2],c116FornOri:=SPACE(Len(c116FornOri)))
	
   @ 52 ,145 SAY oCliFor VAR aCliFor[nCombo2][1] Of oDlg PIXEL SIZE 28 ,9
   @ 51 ,185 MSGET o116FornOri VAR c116FornOri Picture PesqPict("SA1","A1_PESSOA");
			 OF oDlg PIXEL SIZE 40 ,9;
			 When (nCombo1==1 .Or. nCombo3==1) ;
			 VALID Empty(c116FornOri) .Or. A116StpVld(nCombo2,c116FornOri,,1) 
			 
	// --------------------------------------------------------------
	// Cria a consulta padrão para o objeto
	// --------------------------------------------------------------
	FstLookUp("SAO", c116FornOri, o116FornOri)

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Dados para Nf Conhecimento de Frete  |
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   @ 74 ,3   TO 179,274 LABEL STR0029 OF oDlg PIXEL //"Dados da NF de Frete"
   @ 86 ,10  SAY STR0030 Of oDlg PIXEL SIZE 32 ,9 COLOR CLR_BLACK,oDlg:nClrPane //"Form. Proprio"
   @ 86 ,44  SAY "*" Of oDlg PIXEL SIZE 5 ,9 COLOR CLR_HRED, oDlg:nClrPane
   @ 85 ,47  MSCOMBOBOX oCombo3 VAR c116Combo3 ITEMS aCombo3 SIZE 35 ,50 OF oDlg PIXEL When .F. 
	
   @ 86 ,145 SAY STR0031 Of oDlg PIXEL SIZE 39 ,9 COLOR CLR_BLACK,oDlg:nClrPane //"Num. Conhec."
   @ 86 ,182 SAY "*" Of oDlg PIXEL SIZE 5 ,9 COLOR CLR_HRED, oDlg:nClrPane
   @ 85 ,185 MSGET c116NumNF Picture PesqPict("SF1","F1_DOC") OF oDlg PIXEL SIZE 31 ,9;
   			 When (nCombo1==1) //VALID !Empty(c116NumNF) 
	
   @ 86 ,225 SAY STR0047 Of oDlg PIXEL SIZE 15 ,9  //"Serie"
   @ 85 ,242 MSGET c116SerNF Picture PesqPict("SF1","F1_SERIE") OF oDlg PIXEL SIZE 19 ,9  When (nCombo1==1.And.nCombo3==1) VALID A116ChkNFE(nCombo3,c116Fornece,c116NumNF,c116SerNF)
	
   @ 105,10  SAY STR0048 Of oDlg PIXEL SIZE 47 ,9 COLOR CLR_BLACK,oDlg:nClrPane //"Transportador"
   @ 105,44  SAY "*" Of oDlg PIXEL SIZE 5 ,9 COLOR CLR_HRED, oDlg:nClrPane
   @ 104,47  MSGET o116Fornece VAR c116Fornece  Picture PesqPict("SA1","A1_PESSOA");
		     OF oDlg PIXEL SIZE 40 ,9 When (nCombo1==1) VALID A116StpVld(1,c116Fornece,@c116UfOri,2) .And.A116ChkNFE(nCombo3,c116Fornece,c116NumNF,c116SerNF)
			
	// --------------------------------------------------------------
	// Cria a consulta padrão para o objeto
	// --------------------------------------------------------------
	FstLookUp("SAO", c116Fornece, o116Fornece)
							
   @ 105,114 SAY STR0032 Of oDlg PIXEL SIZE 32 ,9 COLOR CLR_BLACK,oDlg:nClrPane //"Cod. TES"
   @ 105,137 SAY "*" Of oDlg PIXEL SIZE 5 ,9 COLOR CLR_HRED, oDlg:nClrPane
   @ 104,140 MSGET o116TES VAR c116TES Picture PesqPict("SD1","D1_TES");
			 OF oDlg PIXEL SIZE 25 ,9 When (nCombo1==1) VALID  (Empty(c116Tes) .Or. ExistCpo("SF4",c116Tes)) .And. A116ChkTES(c116TES)

	// --------------------------------------------------------------
	// Cria a consulta padrão para o objeto
	// --------------------------------------------------------------
	FstLookUp("SF4", c116TES, o116TES)
				
   @ 105,175 SAY STR0046 Of oDlg PIXEL SIZE 33 ,9 COLOR CLR_BLACK,oDlg:nClrPane //" Valor"
   @ 105,200 SAY "*" Of oDlg PIXEL SIZE 5 ,9 COLOR CLR_HRED, oDlg:nClrPane  
   @ 104,203 MSGET n116Valor Picture PesqPict("SF1","F1_VALBRUT") ;
		     OF oDlg PIXEL SIZE 61 ,9 When (nCombo1==1)
	
   @ 125,10  SAY STR0033 Of oDlg PIXEL SIZE 36 ,9 //"UF Origem"
   @ 124,47  MSGET o116UfOri VAR c116UfOri Picture PesqPict("SA1","A1_EST");
		     OF oDlg PIXEL SIZE 25 ,9 	When (nCombo1==1) VALID !Vazio(c116UFOri) .Or. ExistCPO("SA8",c116UFOri)

	// --------------------------------------------------------------
	// Cria a consulta padrão para o objeto
	// --------------------------------------------------------------
	FstLookUp("SA8", c116UfOri, o116UfOri)
		      
   @ 125,120 SAY STR0034 Of oDlg PIXEL SIZE 48 ,9 //"Aglutina Produtos ?"
   @ 125,180 MSCOMBOBOX oCombo4 VAR c116Combo4 ITEMS aCombo4 SIZE 30 ,50 OF oDlg PIXEL When (nCombo1==1) VALID (nCombo4:=aScan(aCombo4,c116Combo4))
   @ 146,10  SAY STR0035 Of oDlg PIXEL SIZE 49 ,9 //"Bs Icms Ret."
   @ 144,47  MSGET oGetBs VAR n116BsIcmRet  Picture PesqPict("SD1","D1_BRICMS") F3 "SF3";
		     OF oDlg PIXEL SIZE 70 ,9 When (nCombo1==1) VALID Positivo(n116BsIcmRet)

   @ 144,140 SAY STR0036 Of oDlg PIXEL SIZE 41 ,9 //"Vlr. Icms Ret."
   @ 143,180 MSGET n116VlrIcmRet Picture PesqPict("SD1","D1_ICMSRET") F3 "SF3";
    	     OF oDlg PIXEL SIZE 70 ,9 When (nCombo1==1) VALID Positivo(n116VlrIcmRet)
   @ 164,10 SAY "Alíquota ICMS:" Of oDlg PIXEL SIZE 41 ,9
   @ 164,47 MSGET n116BasIcm Picture PesqPict("SD1","D1_PICM") F3 "SF3";
    	     OF oDlg PIXEL SIZE 70 ,9 When (nCombo1==1) VALID Positivo(n116BasIcm)

   @182,239 BUTTON STR0037 SIZE 35 ,10  FONT oDlg:oFont ACTION If(A116StpOk(c116NumNF,c116Fornece,c116Tes,c116FornOri,nCombo1,n116Valor,nCombo3),(lRet:=.T.,oDlg:End()),Nil)  OF oDlg PIXEL //"Confirma >>"
   @182,199 BUTTON STR0038 SIZE 35 ,10  FONT oDlg:oFont ACTION (oDlg:End())  OF oDlg PIXEL //"<< Cancelar"
   @182,134 BUTTON STR0069 SIZE 60 ,10	FONT oDlg:oFont ACTION M2M116Video(.T.) OF oDlg PIXEL //"Vídeo de Treinamento"
   ACTIVATE MSDIALOG oDlg CENTERED

nCombo1:= If(nCombo1==1,2,1)

aParametros:= {	nCombo1,; 	// 1 Define a Rotina : 1-Inclusao / 2-Exclusao
	nCombo2,; 		      	// 2 Considerar Notas : 1 - Compra , 2 - Devolucao
	d116DataDe,; 		  	// 3 Data Inicial para Filtro das NF Originais
	d116DataAte,;		  	// 4 Data Final para Filtro das NF originais
	c116FornOri,;		  	// 5 Cod. Fornecedor para Filtro das NF Originais
	nCombo3,; 			  	// 6 Utiliza Formulario proprio ? 1-Nao,2-Sim
	c116NumNF,;  		  	// 7 Num. da NF de Conhecimento de Frete
	c116SerNF,;  		  	// 8 Serie da NF de COnhecimento de Frete
	c116Fornece,;		  	// 09 Codigo do Fornecedor da NF de FRETE
	c116Tes,;    		  	// 10 Tes utilizada na Classificacao da NF
	n116Valor,;  		  	// 11 Valor total do Frete sem Impostos
	c116UFOri,;  		  	// 12 Estado de Origem do Frete
	(nCombo4==1),; 		  	// 13 Aglutina Produtos : .T. , .F.
	n116BsIcmRet,;	      	// 14 Base do Icms Retido
	n116VlrIcmRet,;		  	// 15 Valor do Icms Retido
	(nCombo5==2),;  		// 16 Filtra nota com conhecimento frete .F. , .T.
	n116BasIcm;				// 17 Aliquota ICMS
	}

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A116StpVl³ Autor ³                        ³ Data ³30.08.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida o codigo do fornecedor/cliente digitado.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Tipo de conhecimento de Frete     	                  ³±±
±±³          ³       1 - Cliente                        	              ³±±
±±³          ³       2 - Fornecedor                                       ³±±
±±³          ³ExpC2: Codigo do cliente/fornecedor                         ³±±
±±³          ³ExpC3: Uf de Origem				                          ³±±
±±³          ³ExpC4: Origem.     				                          ³±±
±±³          ³       1 - Cliente/Fornecedor do Filtro	                  ³±±
±±³          ³       2 - Cliente/Fornecedor do Documento de Frete         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL: Validacao do fornecedor/cliente                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATA116                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A116StpVld(nTipo,cCodigo,c116UfOri,nOrigem)
Local aArea		:= GetArea()
Local aAreaSA1	:= SA1->(GetArea())
Local lRet		:= .F.

If !Empty(cCodigo)
	If nTipo == 2
		dbSelectArea("SA1")
		If !Empty(cCodigo)
			SA1->(dbSetOrder(1))
			SA1->(MsSeek(xFilial("SA1")+cCodigo))
			If SA1->(Found())
				lRet := .T.
				If nOrigem == 2 .And. SA1->A1_EST 
					lRet := .F.
					HELP("  ",1,STR0071) // "Informe um transportador que não seja do exterior."
				EndIf
			Else
				HELP("  ",1,"REGNOIS")
			EndIf
		EndIf
	Else
		If !Empty(cCodigo)
			dbSelectArea("SA1")
			SA1->(dbSetOrder(1))
			SA1->(MsSeek(xFilial("SA1")+cCodigo))
			If SA1->(Found())
				If c116UfOri <> Nil
					c116UfOri := SA1->A1_EST
                Endif
				lRet := .T.
				If nOrigem == 2 .And. AllTrim(SA1->A1_EST) == "EX" 
					lRet := .F.
					c116UfOri := Space(Len(SA1->A1_EST))
					HELP("  ",1,STR0071) // "Informe um transportador que não seja do exterior."
				EndIf
			Else
				HELP("  ",1,"REGNOIS")
			EndIf
		EndIf
	EndIf
Else
	lRet := .F.
EndIf
RestArea(aAreaSA1)
RestArea(aArea)
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A116ChkNFE³ Autor ³                       ³ Data ³07.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se a NF ja existe ou esta sendo incluida em outra  ³±±
±±³          ³estacao .                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Informe 1 para consistir o documento de entrada      ³±±
±±³          ³ExpC2: Codigo do fornecedor                                 ³±±
±±³          ³ExpC3: Numero do documento de entrada                       ³±±
±±³          ³ExpC4: Serie dodocumento de entrada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL: Validacao do documento de entrada                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATA116                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A116ChkNFE(nFormul,cFornece,cNFiscal,cSerie)
Local lRet      := .T.

If !Empty(cFornece)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste duplicidade de digitacao de Nota Fiscal  			        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nFormul == 1
		SF1->(dbSetOrder(1))
		If SF1->(MsSeek(xFilial("SF1")+cNFiscal+cSerie+cFornece,.F.))
			HELP(2,STR0039,STR0051,STR0052) // "Atenção"###"Nota Fiscal/Série já cadastrada para esse Transportador."###"Verifique os dados digitados."
			lRet := .F.
		EndIf
	EndIf
EndIf

Return (lRet)  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A116NCF   ³ Autor ³                       ³ Data ³03.08.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que aplica ponto de entrada para manipular numero da ³±±
±±³          ³nf de conhecimento                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Numero do documento de entrada                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL:  Retornar o valor manipulado do Doc.Entrada           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATA116                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A116NCF(c116NumNF)
Local lRet := .T.
Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A116StpVld³ Autor ³                       ³ Data ³03.08.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica os dados do formulario de selecao do conhecimento  ³±±
±±³          ³de frete.                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Documento de Saida                                   ³±±
±±³          ³ExpC2: Codigo do fornecedor                                 ³±±
±±³          ³ExpC3: TES                                                  ³±±
±±³          ³ExpC4: Fornecedor de Origem                                 ³±±
±±³          ³ExpN5: Indica se valida o conhecimento de frete             ³±±
±±³          ³ExpN6: Valor do conhecimento de frete                       ³±±
±±³          ³ExpN7: Indica se valida o numero do conhecimento de frete   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL: Validacao do documento de entrada                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATA116                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A116StpOk(cNumNF,cFornece,cTes,cFornOri,nCombo1,nValor,nCombo3)
Local lRet := .T.

If nCombo1 == 1
	If (Empty(cNumNF).And.nCombo3==1) .Or. Empty(cFornece) .Or. Empty(cTes) .Or. Empty(nValor)
		HELP(2,STR0039,STR0053,STR0054) // "Atenção"###"Existem campos de preenchimento obrigatorio que nao foram informados."###"Verifique os campos da tela de que contem os dados da nota fiscal."### 
		lRet := .F.
	EndIf
EndIf	

If lRet .And. (Empty(cFornOri))
	HELP(2,STR0039,STR0055,STR0056) // "Atenção"###"Fornecedor não informado."###"Verifique os campos da tela de que contem os dados da nota fiscal."
	lRet := .F.
EndIf	

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A116Inclui³ Autor ³ Edson Maricate        ³ Data ³27/03/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias de entrada                                     ³±±
±±³          ³ExpC2: Campo com a marca da Markbrowse                      ³±±
±±³          ³ExpC3: Opcao do arotina                                     ³±±
±±³          ³ExpC4: Codigo da marca                                      ³±±
±±³          ³ExpC5: Indicador de inversao de marca                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MATA116                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION A116Inclui() // cAlias,cCampo,nOpcX,cMarca,lInverte)
Local lContinua	 := .T.

Local l116Inclui := IIF(nRotina = 2,.T.,.F.)
Local l116Exclui := IIF(nRotina = 1,.T.,.F.)
Local l116Visual := IIF(nRotina = 1,.T.,.F.)  

Local aObj := {}
Local aObjects	 := {}

Local lDigita    := .F.
Local lAglutina  := .F.
Local lGeraLanc  := .F.

Local lAviso     := .T.
Local lM116ACOL  := .F.

Local bCabOk     := {|| .T.} 
Local bIPRefresh := {|| MaFisToCols(aHeader,aCols,,"MT100"),Eval(bRefresh),Eval(bGdRefresh)}	// Carrega os valores da Funcao fiscal e executa o Refresh

Local aCpos2	 	:= {"D1_PRCUNI","D1_TOTAL","D1_PICM","D1_IPI","D1_VALICM","D1_CFOP","D1_TES","D1_BASEICM","D1_BASEIPI","D1_VALIPI","D1_CLASFIS"}
Local aInfForn	 	:= {"","",CTOD("  /  /  "),CTOD("  /  /  "),"","","",""}
Local aValores	 	:= {0,0,0,0,0,0,0,0,0}
Local aTitles	 	:= {STR0015,; //"Totais"
					 	STR0017,; //"Descontos/Frete/Despesas"
					 	STR0019,; //"Impostos"
					 	STR0020}  //"Duplicatas"
Local aFldCBAtu  	:= Array(Len(aTitles))
Local aSizeAut	 	:= MsAdvSize(,.F.,400)
Local aAuxRefSD1 	:= MaFisSXRef("SD1") 
Local aHeadSE2   	:= {}
Local aHeadSEV   	:= {}
Local aColsSE2   	:= {}
Local aColsSEV   	:= {}
Local aRecSD1	 	:= {}
Local aRecSE2	 	:= {}
Local aRecSF3	 	:= {}
Local aRecSC5	 	:= {}
Local aRecSF8	 	:= {}
Local aRecSDE	 	:= {}
Local aRecSF1Ori 	:= {}
Local aInfo 	 	:= {}
Local aPosGet	 	:= {}
Local aPosObj	 	:= {}
Local aPosSD1	 	:= {}
Local aStruSD1   	:= {}
Local aChave     	:= Array(5)
Local aNotas     	:= {}
Local aItIcm     	:= {}
Local aAmarrAFN	 	:= {}
Local lTemICM    	:= .F.
Local lAzFrete	 	:= .F. // GetMv("MV_AZFRETE",,".F." ) // Indica se no conhecimento de frete, deve zerar a aliquota do item que tiver aliquota zerada na NF de origem

Local cItemSDE	 	:= ""
Local cCadastro	 	:= STR0001 //"Nota Fiscal de Conhecimento de Frete"
Local cArquivo 	 	:= ""
Local cItem		 	:= StrZero(0,Len(SD1->D1_ITEM))
Local cLocCQ	 	:= GetMv("MV_CQ",,"")
Local cQuery     	:= ""
Local cQrySF1    	:= Eval(bFiltraBrw,1)
Local cAliasSF1  	:= "SF1"
Local cAliasSD1  	:= "SD1"
Local cRatDesp	 	:= GetMV("MV_RATDESP",,"")
Local cIndex     	:= "" 
Local cCond      	:= "" 
Local cVarFoco  	:= "     "                
Local cRecIss 	 	:= "1"
Local cWhere      := ""

Local oDlg
Local oLivro

Local nOpc       	:= 0
Local nUsado	 	:= 0
Local nTotal	 	:= 0
Local nDifTotal	 	:= 0
Local nDifIcms   	:= 0
Local nDif			:= 0
Local nDifBase   	:= 0

Local nPosProd   	:= 0
Local nPosDesc   	:= 0
Local nPosUM     	:= 0

Local nPosLoc	 	:= 0
Local nPosNumCQ  	:= 0
Local nPosNota   	:= 0
Local nPosConta  	:= 0
Local nPosItCta 	:= 0
Local nPosCC     	:= 0
Local nPosOP     	:= 0
Local nPosSegUm  	:= 0 
Local nPesoTotal 	:= 0
Local nPosUnit   	:= 0
Local nPosTotal  	:= 0
Local nPosPeso   	:= 0
Local nPosClaFis 	:= 0
Local nPosCLVL   	:= 0
Local nPosNfOri  	:= 0
Local nPosSeriOri	:= 0
Local nPosItemOri	:= 0
Local nPItem     	:= 0
Local nPosTes	 	:= 0
Local nPosCFOP	 	:= 0
Local nPosICMSRET	:= 0
Local nPosBRICMS	:= 0
Local nPosAlqICM  := 0
Local nPosLOTE   	:= 0
Local nPosPrd     := 0
Local nPosDTFABRI   := 0
Local nPosDTVALID   := 0
Local nRecOrigem  := 0
Local nRecAtual   := 0

Local nPosTipo   	:= RetPosCpo("SF1","F1_TIPO")
Local nPosPessoa 	:= RetPosCpo("SF1","F1_PESSOA")
Local nX         	:= 0
Local nY         	:= 0
Local nW         	:= 0
Local nZ			:= 0
Local nPosicao   	:= 0
Local nTotNot    	:= 1
Local nTpRodape  	:= 0
Local nRecSF1
Local nRatDesp   	:= Val(SubStr(cRatDesp,At("DESP=",cRatDesp)+5,1))
Local nRatFrete  	:= Val(SubStr(cRatDesp,At("FR=",cRatDesp)+3,1))
Local nRatSeg    	:= Val(SubStr(cRatDesp,At("SEG=",cRatDesp)+4,1))
Local nMaxItem   	:= 0
Local nIndexSE2  	:= 0 

Local lPCCBaixa  	:= GetMv("MV_BX10925",.T.,"2") == "1"  .and. (!Empty( SE5->( FieldPos( "E5_VRETPIS" ) ) ) .And. !Empty( SE5->( FieldPos( "E5_VRETCOF" ) ) ) .And. ; 
				 		!Empty( SE5->( FieldPos( "E5_VRETCSL" ) ) ) .And. !Empty( SE5->( FieldPos( "E5_PRETPIS" ) ) ) .And. ;
				 		!Empty( SE5->( FieldPos( "E5_PRETCOF" ) ) ) .And. !Empty( SE5->( FieldPos( "E5_PRETCSL" ) ) ) .And. ;
				 		!Empty( SE2->( FieldPos( "E2_SEQBX"   ) ) ) .And. !Empty( SFQ->( FieldPos( "FQ_SEQDES"  ) ) ) )
Local nResto     	:= 0
Local lRet116SD1 	:= .T.
Local lRet       	:= .T.
Local aAtuExc	 	:= {}
Local nLancAp		:=	0
Local aHeadCDA		:=	{}
Local aColsCDA		:=	{}
Local aBtnBack		:=	{}
Local nOpcX			:= IIF(l116Inclui,3,5)
Local lVisual		:= .F.
Local a040Var		:= {}
Local lOk			:= .F.
Local oMsmget
Local aCposEnc  	:= Iif(cPaisLoc<>"BRA",{"F1_TIPO","F1_FORMUL"},{})   
Local nCntFor   	:= 0 
Local cStrChave 	:= SF1->F1_DOC+"/"+SF1->F1_SERIE+"/"+SF1->F1_PESSOA+"/"+DToC(SF1->F1_EMISSAO)
Local cChave
Local lAliqICM   := .F.
Local cDocOri    := ""
Local cSerOri    := ""
Local cTransp    := ""
Local nJ         := 0
Local aPessoa    := {}
Local nPesoIte   := 0
Local lHelpPeso	:= .T.

If lPccBaixa
	cModRetPis 		:= "3"
Endif     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declara as variaveis PrivateS                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRelImp := MaFisRelImp("MT100",{"SF1","SD1"})
Private cTipo	  	:= IIf(l116Inclui,"C",SF1->F1_TIPO)
Private cFormul	  	:= IIf(l116Inclui,IIf(aParametros[FORMUL]==2,"S","N"),SF1->F1_FORMUL)
Private cNFiscal  	:= IIf(l116Inclui,aParametros[NUMNF],SF1->F1_DOC)
Private cSerie	  	:= IIf(l116Inclui,aParametros[SERNF],SF1->F1_SERIE)
Private dDEmissao 	:= IIf(l116Inclui,dDataBase(),SF1->F1_EMISSAO)
Private cA100For  	:= IIf(l116Inclui,aParametros[FORNECE],SF1->F1_PESSOA)
Private cEspecie  	:= IIf(l116Inclui,CriaVar("SF1","F1_ESPECIE"),SF1->F1_ESPECIE)

If (l116Inclui .And. cA100For <> SA1->A1_PESSOA)
	SA1->(MsSeek(xFilial("SA1")+cA100For))
EndIf

Private cCondicao 	:= IIf(l116Inclui,SA1->A1_COND,SF1->F1_COND)
Private lReajuste  	:= .F.
Private lAmarra    	:= .F.

Private lPrecoDes  	:= .F.
Private lDataUCOM  	:= .F.
Private lAtuAmarra 	:= .F.
Private n          	:= 1
Private nMoedaCor  	:= 1

Private aCols	   	:= {}
Private aHeader    	:= CriaAhead("SD1")
Private aRatVei    	:= {}
Private aRatFro    	:= {}
Private aArraySDG  	:= {}
Private aRatAFN    	:= {}
Private oFoco103
Private lMudouNum   := .F. 	
PRIVATE oLancApICMS

PRIVATE bRefresh		
Private bGDRefresh 
PRIVATE bDoRefresh		
PRIVATE bFolderRefresh	
PRIVATE bListRefresh	
PRIVATE nItemNF
PRIVATE aDupl		:= {}
Private lEdita 		:= .F.

PRIVATE aHeadSDE 	:= CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
PRIVATE aColsSDE 	:= {}

PRIVATE oGetDados
PRIVATE aButtons	:= {}

Private aCabPed := {}

Private aPrdConh := {}

If l116Inclui
	Aadd( aButtons ,{ "CARGA"  ,{|| If(M2M040CabOk(oMsmGet,IIF(l116Inclui, .F., .T.)) .And. M2M040RaOk(oMsmGet,IIF(l116Inclui, .F., .T.)),M2M040Rate(oGetDados,IIF(l116Inclui, .F., .T.),nOpcX),) } ,"Incluir rateio por item"/*STR0118*/ ,"Rateio" }) //"Incluir rateio por item" ## "Rateio" //"Incluir Rateio por item"
Endif

aObj := Array(11)
a040Var	:= 	{0,0,0,0,0,0,0,0,0} 
bFolderRefresh	:= {|| (M2M116RObj(aObj))}						// Efetua o Refresh do Folder
bGDRefresh		:= {|| (oGetDados:oBrowse:Refresh()) }			// Efetua o Refresh da GetDados
bRefresh		:= {|| (M2M116Rfsh(@a040Var)),(Eval(bFolderRefresh)),Eval(bDoRefresh)}	//Efetua o Refresh da NF
bListRefresh	:= {|| (MaFisToCols(oGetDados:aHeader,oGetDados:aCols,,"MT100")),Eval(bRefresh),Eval(bGdRefresh)}	// Carrega os valores da Funcao fiscal e executa o Refresh
nItemNF         := 0	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aHeader                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nPosProd   	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_CODPROD"})
nPosDesc	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_DESCRI"})
nPosUM    	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_CODUM"})
nPosNumCQ  	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_NUMCQ"})
nPosLoc	   	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_LOCAL"})
nPosCC     	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_CC"})
nPosOP     	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_OP"})
nPosSegUm  	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_SEGUM"})
nPosTotal  	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_TOTAL"})
nPosClaFis 	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_CLASFIS"})
nPosCLVL   	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_CLVL"})
nPosNfOri  	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_NFORI"})
nPosSeriOri	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_SERIORI"})
nPosItemOri	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_ITEMORI"})
nPItem     	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_ITEM"})
nPosTes    	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_TES"})
nPosCFOP   	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_CFOP"})
nPosUnit 	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_PRCUNI"})
nPosICMSRET	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_ICMSRET"})                                                        
nPosBRICMS	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_BRICMS"})
nPosAlqICM	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_PICM"})
nPosLOTE	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_LOTE"})
nPosDTFABRI	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_DTFABRI"})
nPosDTVALID	:= Ascan(aHeader,{|x| Trim(x[2]) == "D1_DTVALID"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona os campos de Alias e Recno ao aHeader para WalkThru.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ADHeadRec("SD1",aHeader)

cCadastro := "Nota Fiscal de Conhecimento de Frete" // STR???? "Nota Fiscal de Conhecimento de Frete"

If l116Inclui

	dbSelectArea("SD1")
	dbSetOrder(1)
	If MsSeek(xFilial("SD1")+cNFiscal+cSerie+cA100For)
		lContinua := .F.
		HELP(2,STR0039,STR0066 + AllTrim(cNFiscal) + STR0067  + AllTrim(cSerie),STR0068) // "Atenção"###"Já foi realizado a inclusão do Documento de Frete: "		" Serie: "###"Informe outro Documento de Frete."
	EndIf

	If lContinua
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tratamento para rotina automatica                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cMarca   := ThisMark()
		lInverte := ThisInv()
		
		
		dbSelectArea("SF1")
		dbSetOrder(1)
		Eval(bFiltraBrw)
		MsSeek(xFilial("SF1"))
	
		While !Eof() .And. xFilial("SF1") == (cAliasSF1)->F1_FILIAL
	
			If IsMark("F1_OK",cMarca,lInverte)
				aadd(aRecSF1Ori,(cAliasSF1)->(RecNo()))
	
				dbSelectArea("SD1")
				dbSetOrder(1)
				MsSeek(xFilial("SD1")+(cAliasSF1)->F1_DOC+(cAliasSF1)->F1_SERIE+(cAliasSF1)->F1_PESSOA)
			
				aChave[1] := (cAliasSF1)->F1_DOC
				aChave[2] := (cAliasSF1)->F1_SERIE
				aChave[3] := (cAliasSF1)->F1_PESSOA
	
				While !Eof() .And. (cAliasSD1)->D1_FILIAL == xFilial("SD1") .And.;
						(cAliasSD1)->D1_DOC 	== aChave[1] .And.;
						(cAliasSD1)->D1_SERIE	== aChave[2] .And.;
						(cAliasSD1)->D1_PESSOA 	== aChave[3] 
	
					If (cAliasSD1)->D1_ORIGLAN == "F "
						HELP(2,STR0039,STR0045,STR0049) // "Atenção"###"Entre os itens selecionados ja existe um documento de frete vinculado."###"Verifique os parâmetros da rotina"
						lContinua := .F.              
						exit
					EndIf
					
					If (cAliasSD1)->D1_VALISS == 0
						If Len(aCols) > 9999
							lAglutProd := .F.
						EndIf
											
						nX	:= aScan(aCols,{|x| x[nPosProd] == (cAliasSD1)->D1_CODPROD 		.And.;
								x[nPosLoc] 				== (cAliasSD1)->D1_LOCAL 				.And.;
								Alltrim(x[nPosLOTE])	== Alltrim((cAliasSD1)->D1_LOTE)		.And.;
								Alltrim(x[nPosDTFABRI])	== Alltrim((cAliasSD1)->D1_DTFABRI)	.And.;
								Alltrim(x[nPosDTFABRI])	== Alltrim((cAliasSD1)->D1_DTVALID) })

						nRecAtual := (cAliasSD1)->(Recno())
						cWhere := "D1_FILIAL == ?xFilial('SD1')? .And. D1_CODPROD == ?"+cAliasSD1+"->D1_CODPROD?"
						cWhere += " .And. D1_TIPO $ '124'"
						nRecOrigem := XSELECT #(Recno()) ;
							FROM (TAB SD1 ;
							WHERE &cWhere ;
								FOR Posicione("SF4",1,SD1->D1_TES, "F4_UPRC") == "1" ;
								ORDER -12 ) ;
							TOP 1
						
						If ValType(nRecOrigem) != "U" .And. nRecOrigem == nRecAtual ;
							.And. (nPosPrd := aScan(aPrdConh,{|X|  X[1] == (cAliasSD1)->D1_CODPROD})) == 0
							aAdd(aPrdConh,{(cAliasSD1)->D1_CODPROD,; // [1] Codigo do produto
											 (cAliasSD1)->D1_TES,; // [2] TES de origem
											  0,; // [3] Quantidade do produto
											  0,; // [4] Valor do ICMS Solidario + Valor do ICMS Complementar do doc de Origem
											  0,; // [5] Valor do ICMS do Item do doc de Origem
											  0,; // [6] Valor do IPI do Item do doc de Origem
											  0,; // [7] Valor do Frete + Valor da Despesa - Valor do Desconto do doc de Origem 
											  0}) // [8] Valor do Frete do Conhecimento de Frete 
											  
						EndIf
						
						If !lAglutProd .Or. nX==0
							aadd(aAmarrAFN, {})
							aadd(aCols,	Array(Len(aHeader)+1))
							nX	:= Len(aCols)
	
							If Empty(aChave[5])
								
								For nY := 1 to Len(aHeader)
	
									Do Case
										Case AllTrim(aHeader[nY][2]) == "D1_ITEM"
											cItem := Soma1(cItem,Len((cAliasSD1)->D1_ITEM))
											aCols[nX][nY] := cItem
										Case aHeader[nY][10] <> "V"
											aCols[nX][nY] := CriaVar("SD1",aHeader[nY][2])
									EndCase
		
									aCols[nX][Len(aHeader)+1] := .F.
								Next nY
								
								aChave[5] := aClone(aCols[1])
							Else
								aCols[nX] := aClone(aChave[5])
							EndIf
							
							aCols[nX,nPosProd]   := (cAliasSD1)->D1_CODPROD
							aCols[nX,nPosDesc]   := (cAliasSD1)->D1_DESCRI
							aCols[nX,nPosUM]     := (cAliasSD1)->D1_CODUM
							aCols[nX,nPosLoc]    := (cAliasSD1)->D1_LOCAL
							aCols[nX,nPosTes]    := aParametros[TES]
		
							aCols[nX,nPosNfOri]  	:= (cAliasSD1)->D1_DOC
							aCols[nX,nPosSeriOri]	:= (cAliasSD1)->D1_SERIE
							aCols[nX,nPosItemOri]	:= (cAliasSD1)->D1_ITEM
						
							aCols[nX,nPosLOTE]		:= (cAliasSD1)->D1_LOTE
							aCols[nX,nPosDTFABRI]	:= (cAliasSD1)->D1_DTFABRI
							aCols[nX,nPosDTVALID]	:= (cAliasSD1)->D1_DTVALID
		
							SB1->(DbSeek (xFilial ("SB1")+aCols[nX,nPosProd]))
							
							If !Empty( nPosSegUM )
								aCols[nX,nPosSegUM] := (cAliasSD1)->D1_SEGUM
							EndIf
							
							aCols[nX,nPosICMSRET]	:= aParametros[BSICMRET]
							aCols[nX,nPosBRICMS]	:= aParametros[VLICMRET]
							IF !EMPTY(aParametros[ALIQICMS])
								lAliqICM := .T.
							EndIf
		
							If nPosClaFis<>0
								aCols[nX, nPosClaFis]:= SB1->B1_ORIGEM+Iif (SF4->(FieldPos ("F4_SITTRIB"))>0, SF4->F4_SITTRIB, "  ")
							EndIf
		
							If nPosCLVL >0
								aCols[nX,nPosCLVL]  := (cAliasSD1)->D1_CLVL
							Endif					
		
							If nPosLoc > 0 .And. (cAliasSD1)->D1_LOCAL == cLocCQ
								aCols[nX][nPosLoc] := cLocCQ
							EndIf
		
							If nPosOP>0
								aCols[nX,nPosOP] := (cAliasSD1)->D1_OP
							EndIf
						EndIf
						
						If ValType(nRecOrigem) != "U" .And. nRecOrigem == nRecAtual .And.;
							(nPosPrd := aScan(aPrdConh,{|X|  X[1] == (cAliasSD1)->D1_CODPROD})) > 0
							aPrdConh[nPosPrd][3] += (cAliasSD1)->D1_QUANT
							aPrdConh[nPosPrd][4] += (cAliasSD1)->D1_ICMSRET+(cAliasSD1)->D1_VALCMP
							aPrdConh[nPosPrd][5] += (cAliasSD1)->D1_VALICM
							aPrdConh[nPosPrd][6] += (cAliasSD1)->D1_VALIPI
							aPrdConh[nPosPrd][7] += (cAliasSD1)->D1_FRETE+(cAliasSD1)->D1_DESPESA-(cAliasSD1)->D1_VALDESC
						EndIf

						If nRatFrete == 2
							nPesoIte := Posicione("SB1", 1, aCols[nX,nPosProd], "B1_PESO")
							aCols[nX,nPosTotal] += nPesoIte * (cAliasSD1)->D1_QUANT
							nTotal += nPesoIte * (cAliasSD1)->D1_QUANT
							If nPesoIte <= 0 .AND. lHelpPeso 
								SmHelp(2, "PESOITEM", "A opção de Rateio por Peso está ativa e um dos itens não possui PESO cadastrado",;
								 "Acesse o cadastro do item " + Alltrim((cAliasSD1)->D1_CODPROD) + " e preencha o campo B1_PESO." + ;
								 " Os itens sem PESO são excluídos automaticamente da NF")
								lHelpPeso := .F.
							EndIf
						Else
							aCols[nX,nPosTotal] += (cAliasSD1)->D1_TOTAL
							nTotal += (cAliasSD1)->D1_TOTAL
						EndIf
	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Inclui o item do acols que a aliquota eh zero                ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If (cAliasSD1)->D1_PICM == 0
							Aadd(aItIcm,nX)
						Else
							lTemIcm := .T.
						EndIf
					EndIf
	
					dbSelectArea(cAliasSD1)
					dbSkip()
				EndDo
				
			EndIf
	
			If !lContinua 
				Exit
			Endif
	
			dbSelectArea(cAliasSF1)
			dbSkip()
		EndDo
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Rateio da do frete nos itens do conhecimento de frete               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 to Len(aCols)
			aCols[nX][nPosTotal]	:= NoRound((aCols[nX][nPosTotal]/nTotal)*aParametros[VALOR],2,@nDifTotal)
			If Round(nDifTotal,2) >= 0.01
				aCols[nX][nPosTotal]	+= Round(nDifTotal,2)
				nDifTotal				-= Round(nDifTotal,2)
			EndIf
			aCols[nX][nPosUnit]	:= aCols[nX][nPosTotal]
			
			If (nPosPrd := aScan(aPrdConh,{ |X| X[1] == aCols[nX][nPosProd] })) > 0
				aPrdConh[nPosPrd][8] += aCols[nX][nPosUnit]
			EndIf
			
			For nW := 1 to Len(aAmarrAFN[nX])
				nResto := 0
				aAmarrAFN[nX,nW][6] := NoRound((aAmarrAFN[nX,nW][4]/nTotal)*aParametros[VALOR],2,@nResto)
				aAmarrAFN[nX,nW][7] := aCols[nX][nPosTotal]
				If Round(nResto,2) >= 0.01
					aAmarrAFN[nX,nW][6] += Round(nResto,2)
				EndIf
			Next nW
	
			If aCols[nX][nPosTotal] == 0
				aCols[nX][Len(aHeader)+1] := .T.
			Endif 
			
			// Acumular o Total da Nota
			
			a040Var[VALMERC] 	+= aCols[nX][nPosTotal]    
			a040Var[TOTPE] 		+= aCols[nX][nPosTotal]
			
		Next nX
		
		aadd(aNotas,aCols)
	EndIf
Else
	If l116Exclui
		aRecSF8	:=	A116GetSF8(@lContinua)
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o Array contendo as duplicatas SE2             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( l116Visual .Or. l116Exclui ) .And. Empty(aRecSE2)
		dbSelectArea('SE2')
		dbSetOrder(2)
		If MsSeek(xFilial("SE2")+SF1->F1_PESSOA + SF1->F1_DOC)
			While !Eof() .And. lContinua .And. xFilial("SE2") + SF1->F1_PESSOA + SF1->F1_DOC ==;
					E2_FILIAL + E2_PESSOA + E2_NUM .And. lContinua
				If !(SE2->E2_VALOR == SE2->E2_SALDO)
					HELP(2,"A100FINBX",STR0064,STR0065) // "Os títulos para este documento estão baixados ou parcialmente baixado."###"Realize a exclusão da baixa." 
					lContinua := .F.
					Exit
				EndIf
				aadd(aRecSE2,RecNo())
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Trava os registros do SE2 - exclusao                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If l116Exclui
					If !SoftLock("SE2")
						lContinua := .F.
					Endif
				EndIf
				dbSkip()
			EndDo
		EndIf
	EndIf  
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz a montagem do aCols com os dados do SD1                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SD1")
	dbSetOrder(1)
	MsSeek(xFilial('SD1')+cNFiscal+SF1->F1_SERIE+SF1->F1_PESSOA)
	While !Eof().And.lContinua .And. SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA ==	;
			xFilial('SD1')+cNFiscal+SF1->F1_SERIE+SF1->F1_PESSOA

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Trava os registros na alteracao e  exclusao            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If l116Exclui
			If !SoftLock("SD1")
				lContinua := .F.
			Else
				aadd(aRecSD1,RecNo())
			Endif
		EndIf
		aadd(aCols,Array(Len(aHeader)+1))
		
		For nY := 1 to Len(aHeader)
			Do Case
				Case AllTrim(aHeader[nY][2]) == "D1_ITEM"
					cItem := Soma1(cItem,Len((cAliasSD1)->D1_ITEM))
					aCols[Len(aCols)][nY] := cItem
				Case aHeader[nY][10] <> "V"
					aCols[Len(aCols)][nY] := FieldGet(FieldPos(aHeader[nY][2]))
				Otherwise
					aCols[Len(aCols)][nY] := CriaVar("SD1",aHeader[nY][2])
			EndCase
			aCols[Len(aCols)][Len(aHeader)+1] := .F.
		Next nY

		dbSelectArea("SD1")
		dbSkip()
	EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta um Array de Notas conforme o numero de itens      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aadd(aNotas,aCols)
EndIf

If Empty(aCols)
	lContinua := .F.
	SmHelp( 2, "Atenção", "Nota informada só possui itens com ISS", "Verifique a(s) nota(s) selecionada(s)." )
EndIF

If lContinua .And. Len(aNotas) > 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o numero maximo de itens da nota fiscal                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 To Len(aNotas)

		If l116Inclui

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Abertura da funcao fiscal                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MaFisIni(cA100For,"F","C",Nil,aRelImp,,!lVisual)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Altera a origem do conhecimento de Frete                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cUFOri)
				MaFisAlt("NF_UFORIGEM",cUFOri)
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Preparacao do acols para o conhecimento de frete                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aCols := aNotas[nX]
			If l116Inclui
				cItem := StrZero(0,Len(SD1->D1_ITEM))
				For nY := 1 To Len(aCols)
					cItem := Soma1(cItem,Len(SD1->D1_ITEM))
					aCols[nY][nPItem]   := cItem
					For nw := 1 to Len(aAmarrAFN[ny])
						aAmarrAFN[ny,nw][8]	 := cItem
					Next nw
				Next nY
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Carrega os impostos                                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MaColsToFis(aHeader,aCols,,"MT100",.T.)
			IF lAliqICM
				 For nZ := 1 to Len(aCols)
				 	aCols[nZ,nPosAlqICM] := aParametros[ALIQICMS]
				 	MaFisAlt("IT_ALIQICM",aCols[nX,nPosAlqICM],nZ)
				 Next
			EndIf
			If lTemICM .And. lAzFrete
		 		For nX := 1 to Len(aItIcm)
					MaFisAlt("IT_ALIQICM",0,aItIcm[nX])
				Next
			EndIf

			If aParametros[BSICMRET]<>0 .And. aParametros[VLICMRET]<>0
				MaFisAlt("NF_BASESOL",aParametros[BSICMRET])  
				MaFisAlt("NF_VALSOL",aParametros[VLICMRET])
			EndIf

			MaFisToCols(aHeader,aCols,,"MT100")
			IF lAliqICM
				 For nZ := 1 to Len(aCols)
					 aCols[nZ,nPosAlqICM] := aParametros[ALIQICMS]
					 aCols[nZ][21] := aParametros[VALOR]
				Next
			EndIf
		Else
			aCols := aNotas[nX]
		EndIf

		aObjects := {}
		AAdd( aObjects, { 120 , 86 ,.T. ,.F. } )
		AAdd( aObjects, {  90 , 93 ,.T. ,.T. } )
		AAdd( aObjects, {   0 , 75 ,.T. ,.F. } )
		
		aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
		aPosObj	:= MsObjSize( aInfo, aObjects )
		
		aPosGet := MsObjGetPos(aSizeAut[3]-aSizeAut[1],310,;
				{{5,70,160,205,310},;
				{6,34,200,215},;
				{6,34,80,113,160,175},;
				{6,34,245,268,260},;
				{11,50,150,190},;
				{310,130,190,293,205}})
	
		DEFINE MSDIALOG oDlg From aSizeAut[7],0 to aSizeAut[6],aSizeAut[5] TITLE cCadastro of oMainWnd PIXEL

		oMsmget := Msmget():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],"SF1",nOpcx,aCposEnc)
        
  		// Preencher os campos da Enchoice
		M->F1_FILIAL 	:= "  "
		M->F1_TIPO		:= "3"
		M->F1_FORMUL 	:= aParametros[6]
		M->F1_DOC		:= cNfiscal 		
		M->F1_SERIE		:= cSerie
		M->F1_PESSOA	:= cA100For
		M->F1_EMISSAO	:= dDEmissao
		M->F1_NOMPES	:= POSICIONE('SA1',1,cA100For,'A1_NOME')
		M->F1_ORIGLAN 	:= "F"
		
		oMsmget:Refresh()
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Objeto criado para receber o foco quando pressionado o botao confirma ³
		//³ da dialog. Usado para identificar quando foi pressionado o botao      ³
		//³ confirma, atraves do parametro passado ao lostfocus                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 100000,100000 MSGET oFoco103 VAR cVarFoco SIZE 12,09 PIXEL OF oDlg 
		oFoco103:Cargo := {.T.,.T.}
		oFoco103:Disable()			

		oGetDados := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],"SD1",nOpc,,,"A116LinOk",,"+D1_ITEM",,,,,,,'NfeDelItem')

		oGetDados:oBrowse:bGotFocus	:= bCabOk
		oFolder := TFolder():New(aPosObj[3,1],aPosObj[3,2],{"Totais" 						/*STR0012*/,;
															  "Descontos/Frete/Despesas" 	/*STR0012*/,;
															  "Impostos" 					/*STR0014*/,;
															  "Duplicatas" /*STR0014*/},{},oDlg,,,, .T., .F.,aPosObj[3,4]-aPosObj[3,2],aPosObj[3,3]-aPosObj[3,1],) //"Totais"###"Descontos/Frete/Despesas"###"Impostos"###"Duplicatas"
		oGetDados:aHeader:= aClone(aHeader)
		oGetDados:aCols  := aClone(aCols)
		oGetDados:oBrowse:Refresh()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Busca Condicao default do cadastro de Pessoa.                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oMsmGet:aEntryCtrls[nPosPessoa]:bLOSTFOCUS := { || cCondicao := POSICIONE("SA1",1,cA100For,"A1_COND")}		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Folder dos Totalizadores                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oFolder:aDialogs[1]:oFont := oDlg:oFont
		@ 06,aPosGet[1,1] SAY "Valor dos Serviços" /*STR0016*/ Of oFolder:aDialogs[1] PIXEL SIZE 55 ,9  //"Valor dos Serviços"
		@ 05,aPosGet[1,2] MSGET aObj[1] VAR a040Var[VALMERC] PICTURE PesqPict("SF1","F1_VALBRUT") OF oFolder:aDialogs[1] PIXEL When .F. SIZE 80 ,9
		@ 06,aPosGet[1,3] SAY "Descontos" /*STR0017*/ Of oFolder:aDialogs[1] PIXEL SIZE 49 ,9  //"Descontos"
		@ 05,aPosGet[1,4] MSGET aObj[2] VAR a040Var[VALDESC]  PICTURE PesqPict("SF1","F1_VALBRUT") OF oFolder:aDialogs[1] PIXEL When .F. SIZE 80 ,9			

		@ 20,aPosGet[1,1] SAY "" /*STR0018*/ Of oFolder:aDialogs[1] PIXEL SIZE 45 ,9  //"Frete"
		@ 19,aPosGet[1,2] MSGET aObj[3] VAR a040Var[FRETE]  PICTURE PesqPict("SF1","F1_VALBRUT") OF oFolder:aDialogs[1] PIXEL When .F. SIZE 0,0 //SIZE 80 ,9

		@ 20,aPosGet[1,3] SAY "Despesas" /*STR0019*/ Of oFolder:aDialogs[1] PIXEL SIZE 50 ,9 //"Despesas"
		@ 19,aPosGet[1,4] MSGET aObj[4] VAR a040Var[VALDESP]  PICTURE PesqPict("SF1","F1_VALBRUT") OF oFolder:aDialogs[1] PIXEL When .F.  SIZE 80 ,9

		@ 33,aPosGet[1,3] SAY "Descontado IRRF" /*STR0117*/ Of oFolder:aDialogs[1] PIXEL SIZE 50 ,9 //"Descontado IRRF"
		@ 33,aPosGet[1,4] MSGET aObj[11] VAR a040Var[TOTIRRF]  PICTURE PesqPict("SF1","F1_VALBRUT") OF oFolder:aDialogs[1] PIXEL When .F.  SIZE 80 ,9	

		@ 51,aPosGet[1,3] SAY "Total da Nota" /*STR0020*/ Of oFolder:aDialogs[1] PIXEL SIZE 58 ,9 //"Total da Nota"
		@ 49,aPosGet[1,4] MSGET aObj[5] VAR a040Var[TOTPE]  PICTURE PesqPict("SF1","F1_VALBRUT") OF oFolder:aDialogs[1] PIXEL When .F. SIZE 80 ,9
		@ 45,3 TO 46,aPosGet[1,5] LABEL '' OF oFolder:aDialogs[1] PIXEL
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Folder das Despesas acessorias e descontos                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oFolder:aDialogs[2]:oFont := oDlg:oFont
		@ 09,aPosGet[5,1] SAY "Desconto" /*STR0021*/ Of oFolder:aDialogs[2] PIXEL SIZE 48 ,9 //"Desconto"
		@ 08,aPosGet[5,2] MSGET aObj[6] VAR a040Var[VALDESC]  PICTURE PesqPict("SF1","F1_VALBRUT") OF oFolder:aDialogs[2] PIXEL When .F. /*!l040Visual  VALID Positivo(a040Var[VALDESC]).And.M2M040VFold("NF_DESCONTO",a040Var[VALDESC],)*/ SIZE 80,9
		@ 09,aPosGet[5,3] SAY "Frete" /*STR0018*/ Of oFolder:aDialogs[2] PIXEL SIZE 35 ,9 //"Frete"
		@ 08,aPosGet[5,4] MSGET aObj[7] VAR a040Var[FRETE]  PICTURE PesqPict("SF1","F1_VALBRUT") OF oFolder:aDialogs[2] PIXEL WHEN .F. /* !l040Visual VALID Positivo(a040Var[FRETE]).And.M2M040VFold("NF_FRETE",a040Var[FRETE],)*/ SIZE 80,9
		@ 26,aPosGet[5,3] SAY "Despesas" /*STR0019*/ Of oFolder:aDialogs[2] PIXEL SIZE 42 ,9 //"Despesas"
		@ 25,aPosGet[5,4] MSGET aObj[8] VAR a040Var[VALDESP] PICTURE PesqPict("SF1","F1_VALBRUT") OF oFolder:aDialogs[2] PIXEL WHEN .F. /*!l040Visual VALID Positivo(a040Var[VALDESP]).And.M2M040VFold("NF_DESPESA",a040Var[VALDESP],)*/ SIZE 80,9
		@ 40,3 TO 32,aPosGet[6,1] LABEL '' OF oFolder:aDialogs[2] PIXEL
		@ 48,aPosGet[6,2] SAY "Total (Frete+Despesas)" /*STR0022*/ Of oFolder:aDialogs[2] PIXEL SIZE 60 ,9  //"Total ( Frete+Despesas)"
		@ 47,aPosGet[6,3] MSGET a040Var[TOTPE] PICTURE PesqPict("SF1","F1_VALBRUT")  OF oFolder:aDialogs[2] PIXEL WHEN .F. SIZE 80,9
	
		If l116Exclui
			nRecSF1 := SF1->(RecNo())
		Endif
		
		bCondic := { || !Eof() .And. 	SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_PESSOA + SF1->F1_TIPO == ;
										SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_PESSOA + SD1->D1_TIPO}

		M2M040CabOk(oMsmGet,.F.)

		For nx := 1 to Len(aRecSD1)
			SD1->(dbGoto(aRecSD1[nx]))
			MaFisIniLoad(nx)
			For ny := 1 To Len(aRelImp)
				If aRelImp[ny][1]=="SD1"
					MaFisLoad(aRelImp[ny][3],SD1->(FieldGet(FieldPos(aRelImp[ny][2]))),nx)
				EndIf
			Next ny
			MaFisEndLoad(nx,2)
			MaFisAlt("NF_VALIRR",SF1->F1_IRRF,)	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Executa o Refresh nos valores de impostos.  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			M2M116Rfsh(@a040Var)
		Next	
	
		aObj[9] := MaFisRodape(1,oFolder:aDialogs[3],,{5,4,( aPosObj[1,4]-aPosObj[1,2] )-10,53},bListRefresh,.T.)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Folder do Financeiro                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oFolder:aDialogs[4]:oFont := oDlg:oFont	
//					M2M040Financ(cCondicao,		oDlg,				lVisual,					aRecSE2,nPosX,									lWhenGet,cCodCat)
		aObj[10] :=	M2M040Financ(@cCondicao,	oFolder:aDialogs[4],IIF(l116Inclui,.F.,.T.),	aRecSE2,( aPosObj[3,4]-aPosObj[3,2] ) - 101,,			@cCodCat)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Transfere o foco para a getdados - nao retirar                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oFoco103:bGotFocus := { || oGetDados:oBrowse:SetFocus() }			
			
	  	ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{|| If( l116Visual .And. !l116Exclui .Or. ( oMsmGet:ChkRequired().And.oGetDados:TudoOk().And. If(l116Inclui,M2M040TudOk(.T.,oGetDados).And. A116TudOk(l116Inclui,oGetDados),A116TudOk(l116Inclui,oGetDados))),(lOk:=.T.,nOpc := 1,oDlg:End()),lOk:=.F.) },{||oDlg:End()},,aButtons) ,oMsmGet:oBox:Align := CONTROL_ALIGN_TOP,oGetDados:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT,oFOlder:Align := CONTROL_ALIGN_BOTTOM)		
		SetKey( VK_F4, Nil )
	
		If nOpc == 1 .And. (l116Inclui.Or.l116Exclui)  
		                   
			If lRet
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Inicializa a gravacao atraves nas funcoes MATXFIS         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MaFisWrite(1)
				
				Begin Transaction
					If l116Exclui
						aAtuExc := A116CredP(l116Exclui,aRecSF8)
						If GetMv("MV_CUSTENT")== "2" 
							If M->F1_TIPO $ "3|6|7" .And. Len(aNotas)> 0								
								For nJ:=1 To len(aNotas[nJ])
									cDocOri := aNotas[1][nJ][33]
									cSerOri := aNotas[1][nJ][34]
									cItemOri:= aNotas[1][nJ][35]
									cDoc    := SF1->F1_DOC
									cSerie  := SF1->F1_SERIE
									cTransp:= SF1->F1_PESSOA								
									aadd(aPessoa, SmPessOri(cDocOri, cSerOri, cTransp, cDoc, cSerie))												
								Next nJ
							EndIf
						EndIf
					Endif
					MaFisSetLv(.T.) // executa a funcao de livros fiscais

					M2M040Grv(nRecSF1,aRecSD1,l116Exclui,.F.,oGetDados:aCols,oGetDados:aHeader,aRecSE2,cCodCat)
					A116Grava(l116Exclui,aRecSF1Ori,aRecSF8,aAmarrAFN,aAtuExc)
					MaFisEnd()  

					If nOpc == 1 .And. (l116Inclui.Or.l116Exclui)  
						Pergunte("M2M040",.F.)
						If MV_PAR03 == 2 .And. Len(aPrdConh) > 0
							M3M320Auto()//Faz o calculo automatico do custo de reposição
						EndIf
						If GetMv("MV_CUSTENT")== "2" 
							If M->F1_TIPO $ "3|6|7" .And. Len(aNotas)> 0								
								For nJ:=1 To len(aNotas[nJ])
									cDocOri := aNotas[1][nJ][33]
									cSerOri := aNotas[1][nJ][34]
									cItemOri:= aNotas[1][nJ][35]
									cDoc    := SF1->F1_DOC
									cSerie  := SF1->F1_SERIE
									cTransp := SF1->F1_PESSOA								
									If l116Inclui
										aadd(aPessoa, SmPessOri(cDocOri, cSerOri, cTransp, cDoc, cSerie))												
										cPessoa:= aPessoa[nJ]
										cChave := SD1->D1_FILIAL + cDocOri + cSerOri + cPessoa + "1"
									Else
										cPessoa:= aPessoa[nJ]
										cChave := SD1->D1_FILIAL + cDocOri + cSerOri + cPessoa + "1" + cItemOri	//passa dados da origem para calcular o custo do complemento
									EndIf
									Processa({ |lEnd| M2M200Proc(cChave, , , cTransp)})
								Next nJ
							Else
								cChave := SF1->(F1_FILIAL+F1_DOC+F1_SERIE+F1_PESSOA+F1_TIPO)
								Processa({ |lEnd| M2M200Proc(cChave)})
							EndIf
						EndIf
						NFEGrvRat(cCodCat) // Grava o Rateio por Centro de Custo
					EndIf
					
				End Transaction  
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Apaga o arquivo da Indregua                                  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				#IFNDEF TOP				
					RetIndex( "SE2" )  
					FErase( cIndex+OrdBagExt() ) 
				#ENDIF		
	
				If !InTransact()
					SF1->(dbSetOrder(1))
				Endif	
	    	EndIf
		EndIf
		
		MaFisEnd()
		Eval(bFiltraBrw)
		SysRefresh() 
	Next nX
EndIf

If SF1->(Eof())
	CloseBrowse()
Endif

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A116LinOk ³ Autor ³ Edson Maricate        ³ Data ³08.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Critica se a linha digitada esta' Ok                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA116                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A116LINOK()
Local lRet	:= .F.
Local aArea	:= GetArea()
Local nPosCod,nPosQuant,nPosVUnit,nPosTotal
Local nPosTes,nPosCfo
Local nx := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica preenchimento dos campos da linha do acols      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If CheckCols(n,aCols)

	For nX:= 1 To Len(aHeader)
		cCampo:=AllTrim(aHeader[nX][2])
		Do Case
		Case cCampo == 'D1_CODPROD'
			nPosCod		:= nX
//		Case cCampo == 'D1_UM'
//			nPosUm		:= nX
		Case cCampo == 'D1_QUANT'
			nPosQuant	:= nX
		Case cCampo == 'D1_VUNIT'
			nPosVunit	:= nX
		Case cCampo == 'D1_TOTAL'
			nPosTotal 	:= nX
		Case cCampo == 'D1_TES'
			nPosTes		:= nX
		Case cCampo == 'D1_CF'
			nPosCFO		:= nX
		EndCase
	Next nX
	
	If !aCols[n][Len(aCols[n])]
		Do Case
		Case Empty(aCols[n][nPosCod]) .Or. ;
				Empty(aCols[n][nPosVUnit]) .Or. ;
				Empty(aCols[n][nPosTotal]).Or. ;
				Empty(aCols[n][nPosCFO])  .Or. ;
				Empty(aCols[n][nPosTES])
			Help("  ",1,"A100VZ")
		Case !ExistCpo('SF4',aCols[n][nPostes])
			lRet := .F.
		OtherWise
			lRet := .T.
		EndCase
	Else
		lRet := .T.
	EndIf
	
	RestArea(aArea)
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A116TudOk ³ Autor ³ Edson Maricate        ³ Data ³08.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Critica se as linhas digitadas estao OK.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA116                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A116Tudok()
Local lRet := .T.

If Empty(M->F1_DOC)
	Help(2,STR0039,STR0059,STR0052) // "Atenção"###"O Campo Número da Nota Fiscal é de preenchimento obrigatório."###"Verifique os dados digitados"
	lRet := .F.
Endif
     
If lRet
	// Verificar o campo F1_ESPECIE
	
	If Empty(M->F1_ESPECIE)
		Help(2,STR0039,STR0060,STR0052) // "Atenção"###"O Campo Espécie é de preenchimento obrigatório."###"Verifique os dados digitados"
		lRet := .F.
	Endif
Endif

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a condicao de pagamento.           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If MaFisRet(,"NF_BASEDUP") > 0 .And. Empty(cCondicao)
		HELP(2,"CONDPAG",STR0062,STR0063) //"Condicao de pagamento invalida."###"Verifique a condicao de pagamento na pasta Financeiro."
		oFolder:nOption := 4
		lRet := .F.
	EndIf
Endif
	
If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a condicao de pagamento.           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(cCondicao)
		HELP(2,"CONDPAG",STR0062,STR0070) //"Condicao de pagamento invalida."###"Informe uma condição de pagamento ou utilize um TES que gera duplicata."
		oFolder:nOption := 4   
		lRet := .F.
	EndIf
Endif

If lRet
	If Empty(cCodCat) .And. M->F1_TIPO <> "2"
		HELP(2,"NATUREZ",STR0057,STR0058)  //"Categoria obrigatória."###"Selecione uma categoria."
		oFolder:nOption := 4   
		lRet := .F.
	EndIf              
Endif

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o total da NF esta negativo/zerado devido ao valor do desconto |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If MaFisRet(,"NF_TOTAL")<=0
		Help("  ",1,'TOTAL')
		lRet := .F.
	EndIf
Endif
	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A116Grava ³ Autor ³ Edson Maricate        ³ Data ³08.02.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Complementa a gravacao da NF de Frete                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA116                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A116Grava(l116Exclui,aRecSF1Ori,aRecSF8,aAmarrAFN,aAtuExc)
Local aArea	    := GetArea() 
Local aAreaSF1	:= SF1->(GetArea())
Local aAreaSD1	:= SD1->(GetArea())

Local nX        := 0
Local nY        := 0
Local nW        := 0   
Local nA        := 0
Local nSD1Qtd   := 0
Local nInd      := 0
Local aCusto    := {}
Local aSD1Vlr   := {}
Local cMvEstado := GetMV("MV_ESTADO",,"")
Local nResult   := 0
Local nLimite   := 0 
Local nLimAtu	:= 0
Local nTotal    := 0
Local nTotalCP  := 0
Local nDifTotal := 0
Local aResult   := {}
Local lContinua := .F.
Local aAtuSD1	:= {}
Local cNfFrete 	:= ""
Local cSeFrete	:= ""
Local cForFrete	:= ""

Default aAtuExc := {}

If !l116Exclui

	For nX := 1 to Len(aRecSF1Ori)
		dbSelectArea("SF1")	
		MsGoto(aRecSF1Ori[nX])

		cNfFrete := SF1->F1_DOC
		cSeFrete := SF1->F1_SERIE
		cForFrete:= SF1->F1_PESSOA

		dbSelectArea("SF8")
		RecLock("SF8",.T.)

		SF8->F8_FILIAL	:= xFilial("SF8")
		SF8->F8_DTDIGIT	:= M->F1_EMISSAO
		SF8->F8_NFDIFRE	:= M->F1_DOC 
		SF8->F8_SEDIFRE	:= M->F1_SERIE 
		SF8->F8_TRANSP	:= M->F1_PESSOA
		SF8->F8_NFORIG	:= SF1->F1_DOC
		SF8->F8_SERORIG	:= SF1->F1_SERIE
		SF8->F8_FORNECE	:= SF1->F1_PESSOA
		SF8->F8_TIPO	:= "F"
		MsUnlock()

		dbSelectArea("SF1")
		RecLock("SF1",.F.)
		
		SF1->F1_ORIGLAN	:= "F "
		SF1->F1_OK      := ""
		MsUnlock()

		nSD1Qtd   := 0
		dbSelectArea("SD1")
        dbClearFilter()        
        dbSetOrder(1)
		MsSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA)
        While ( !Eof() .And. SD1->D1_FILIAL   == xFilial("SD1") .And.;
					            SD1->D1_DOC    == SF1->F1_DOC    .And.;
				 	            SD1->D1_SERIE  == SF1->F1_SERIE  .And.;
					            SD1->D1_PESSOA == SF1->F1_PESSOA )

			RecLock("SD1",.F.,.T.)
			SD1->D1_ORIGLAN   := "F "
			MsUnlock()

			If SD1->D1_QUANT >0 
				aAdd( aSD1Vlr ,{ cNFFrete,cSeFrete,cForFrete,SD1->D1_CODPROD,SD1->D1_QUANT } )
			EndIf
			
			//Calculo Crédito Presumido Santa Catarina
			//RICMS - Anexo 02 - Benefícios Fiscais - Capitulo III (Art. 18)
			If cMvEstado=="SC"
				dbSelectArea("SF4")
				SF4->(dbClearFilter())
				SF4->(dbSetOrder(1))
				SF4->(dbSeek(xFilial("SF4")+SD1->D1_TES))
	                  
				If SF4->(FieldPos("F4_CRDPRES"))>0
					dbSelectArea("SFT")
					SFT->(dbClearFilter())
					SFT->(dbSetOrder(1))
					SFT->(dbSeek(xFilial("SFT")+"E"+SD1->D1_SERIE+SD1->D1_DOC+SD1->D1_PESSOA+SD1->D1_ITEM+SD1->D1_CODPROD))
	           		// Adiciona ao vetor os itens e seus respectivos limites de credito presumido
	           		aAdd(aResult, { SD1->D1_FILIAL,;
	           						SD1->D1_DOC,;
	           						SD1->D1_SERIE,;
	           						SD1->D1_PESSOA,;
	           						SD1->D1_CODPROD ,;
	           						SD1->D1_ITEM,;
	           						SD1->D1_TOTAL,;
	           						NoRound((SFT->FT_VALCONT * SF4->F4_CRDPRES) / 100,2),;
	           						SD1->D1_CRPRESC})
					lContinua :=.T.
				EndIf
			EndIf
			dbSelectArea("SD1")
			dbSkip()
		EndDo
	Next nX
	
	//Continuacao do Calculo Credito Presumido SC
	If lContinua

		// Atualizar os dados das notas originais
		For nX := 1 to Len(aRecSF1Ori)
			
			nResult  := 0
			nLimite  := 0
			nLimAtu	 := 0
			nTotal   := 0
			nTotalCP := 0
			
			dbSelectArea("SF1")
			MsGoto(aRecSF1Ori[nX])
			
			// obtem o valor total de cada nota original
			For nY := 1 to Len(aResult)
				If (aResult[nY][1] == SF1->F1_FILIAL .And. aResult[nY][2] == SF1->F1_DOC .And. aResult[nY][3] == SF1->F1_SERIE  .And. aResult[nY][4] == SF1->F1_PESSOA)
					nTotal += aResult[nY][8]
				EndIf
			Next nY
			
			// Atualizar os itens da nota original com o valor de crédito presumido
			dbSelectArea("SD1")
	        dbClearFilter()        
	        dbSetOrder(1)
			MsSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA)
	        Do While ( !Eof() .And. SD1->D1_FILIAL == xFilial("SD1") .And.;
						            SD1->D1_DOC    == SF1->F1_DOC    .And.;
					 	            SD1->D1_SERIE  == SF1->F1_SERIE  .And.;
						            SD1->D1_PESSOA== SF1->F1_PESSOA)

				// Localizar o item na NF de origem
				If (nY := aScan( aResult, {|x| x[1] == SD1->D1_FILIAL .and. x[2] == SD1->D1_DOC .and. x[3] == SD1->D1_SERIE .and.;
					 x[4] == SD1->D1_PESSOA .and. x[6] == SD1->D1_CODPROD .and. x[7] == SD1->D1_ITEM .and. x[9] > 0 })) > 0

					// Definir o limite de crédito presumido para o item
					nLimite := NoRound((aResult[nY][8]/nTotal)*aParametros[VALOR],2,@nDifTotal)
					nLimAtu := Iif(Round(nDifTotal,2) >= 0.01,nLimite+=Round(nDifTotal,2),nLimite)
					nLimite += Iif(aResult[nY][10]>0,NoRound(aResult[nY][10],2,@nDifTotal),0)

					If Round(nDifTotal,2) >= 0.01
						nLimite	  += Round(nDifTotal,2)
						nDifTotal -= Round(nDifTotal,2)
					EndIf
					
					// Define qual e o valor do crédito presumido para o item
					nResult := IIf( (aResult[nY][9] > nLimite), nLimite, aResult[nY][9])
					
					// Atualizar os itens da nota original
					RecLock("SD1",.F.,.T.)
					SD1->D1_CRPRESC := nResult
					MsUnlock()

					//Alimento o array com os valores dos creditos presumidos calculados, para atualizar
					//depois nos itens do conhecimento de frete.
	           		aAdd(aAtuSD1, { cNfFrete,;
	           						cSeFrete,;
	           						cForFrete,;
	           						SD1->D1_CODPROD ,;
	           						SD1->D1_ITEM,;
	           						Iif(nLimite<>nResult,nResult-aResult[nY][10],nLimAtu)})								

					// Atualizar os itens do livro fiscal da nota original
					// com o valor de crédito presumido apurado
					dbSelectArea("SFT")
			       	SFT->(dbClearFilter())
			       	SFT->(dbSetOrder(1))

					SFT->(dbSeek(xFilial("SFT")+"E"+SD1->D1_SERIE+SD1->D1_DOC+SD1->D1_PESSOA+SD1->D1_ITEM+SD1->D1_CODPROD))
					If SFT->(FieldPos("FT_CRDPRES"))>0
						RecLock("SFT",.F.)
						SFT->FT_CRDPRES := SD1->D1_CRPRESC
						MsUnlock()
					EndIf

					// Acumular o valor do crédito presumido
					nTotalCP += SD1->D1_CRPRESC
				EndIf
				dbSelectArea("SD1")
				dbSkip()
			EndDo

			// Atualizar o livro fiscal da nota original 
			// com o valor de crédito presumido apurado
		   	dbSelectArea("SF3")
		   	SF3->(dbClearFilter())
		   	SF3->(dbSetOrder(4))
			SF3->(dbSeek(xFilial("SF3") + SF1->F1_PESSOA + SF1->F1_DOC + SF1->F1_SERIE))
			If !EOF() .And. SF3->(FieldPos("F3_CRDPRES"))>0
				RecLock("SF3",.F.)
				SF3->F3_CRDPRES := nTotalCP
				MsUnlock()
			EndIf			
		Next nX
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualizo os itens do conhecimento com os valores do cred pres³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nA := 1 to Len(aAtuSD1)
		SD1->(dbSetOrder(1))
		If SD1->(MsSeek(xFilial("SD1")+aAtuSD1[Na][1]+aAtuSD1[Na][2]+aAtuSD1[Na][3]+aAtuSD1[Na][4]+aAtuSD1[Na][5]+aAtuSD1[Na][6]))
			If SD1->(FieldPos("D1_CRPRESC"))>0
				RecLock("SD1",.F.)
				SD1->D1_CRPRESC := aAtuSD1[Na][7]
				MsUnlock()
			EndIf		
		Endif		
	Next nA
Else
	For nX	:= 1 to Len(aRecSF8)
		dbSelectArea("SF8")
		MsGoto(aRecSF8[nX])
        dbSelectArea("SF1")
        SF1->(DbCloseArea())
        dbSelectArea("SF1")
        SF1->(dbClearFilter())
        SF1->(dbSetOrder(1))
        ApplyFilter("F1_FILIAL == '" + xFilial('SF1') + "' .And. F1_DOC == '" + ;
        				SF8->F8_NFORIG + "' .AND. F1_SERIE == '" + SF8->F8_SERORIG + ;
        				"' .AND. F1_PESSOA == '" + SF8->F8_FORNECE + "'")
        dbGoTop()
        // Guardo as informacoes nota fiscal original    
        If !(EOF())
			Reclock("SF1",.F.)
	      	SF1->F1_ORIGLAN   := "  "
      	  	MsUnlock()
          
		  	nLimAtu := 0
		  
		  	dbSelectArea("SD1")
		  	SD1->(DbCloseArea())
		  	dbSelectArea("SD1")
	      	SD1->(dbClearFilter())
	      	SD1->(dbSetOrder(1))
	      	ApplyFilter("D1_FILIAL == '" + xFilial("SD1") + "' .AND. D1_DOC == '" +;
	      					SF1->F1_DOC + "' .AND. D1_SERIE == '" + SF1->F1_SERIE + ;
	      					"' .AND. D1_PESSOA == '" + SF1->F1_PESSOA + "'")
          	DbGoTop()
          	While ( !Eof() )
	
				RecLock("SD1",.F.)
	          	SD1->D1_ORIGLAN   := "  "

	          	If (FieldPos("D1_CRPRESC"))>0 .And. Len(aAtuExc)>0
					If (nY := aScan( aAtuExc, {|x| x[1] == SF8->F8_NFDIFRE .And. x[2] == SF8->F8_SEDIFRE .And. x[3] == SF8->F8_FORNECE .And. x[5] == SD1->D1_CODPROD .And. x[6] == SD1->D1_ITEM })) > 0
		          		SD1->D1_CRPRESC   -= aAtuExc[nY][7] //deduzo o valor do credito presumido do item do conhecimento 			
		      	  	  	nLimAtu 			+= aAtuExc[nY][7]		
					Endif
	          	EndIf
	          	MsUnlock()		
	
	          	dbSelectArea("SD1")
	          	dbSkip()
	      	EndDo    
	    Endif

        dbSelectArea("SF8")
		RecLock("SF8",.F.,.T.)
		dbDelete()
		MsUnlock()
	Next
	dbSelectArea("SF1")
	DbClearFilter()
EndIf
RestArea(aArea)  
RestArea(aAreaSF1)
RestArea(aAreaSD1)
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A116GetSF8³ Autor ³ Bruno Sobieski        ³ Data ³22.07.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Pega os registros do SF8 referentes a nota fiscal atual     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATA116,LOCXNF (NAO DEFINIR COMO STATIC!!!)                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A116GetSF8(lContinua)
Local aRet	:=	{}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega os itens do SF8                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SF8")
dbSetOrder(1)
MsSeek(xFilial("SF8")+SF1->F1_DOC+SF1->F1_SERIE)		
Do While !Eof() .And. xFilial("SF8")+SF1->F1_DOC+SF1->F1_SERIE == F8_FILIAL+F8_NFDIFRE+F8_SEDIFRE .And. lContinua
	If xFilial("SF8")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA != F8_FILIAL+F8_NFDIFRE+F8_SEDIFRE+F8_TRANSP
		dbSkip()
		Loop
	EndIf
	If !SoftLock("SF8")
		lContinua	:= .F.
	EndIf
	aadd(aRet,RecNo())
	dbSkip()
End
Return aRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A116ChkTES³ Autor ³ Nereu Humberto Junior ³ Data ³05.11.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se o TES digitado e de entrada.                    ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do TES                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL: Validacao do Tipo de Entrada/Saida (TES)              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MATA116                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A116ChkTES(cCodTES)
Local lRet       := .T.
Local aArea      := GetArea()

If SubStr(cCodTES,1,1) >= "5" .And. cCodTES <> "500"
	HELP(2,STR0039,STR0039,STR0052) // "Atenção"###"Código de TES inválida.""###"Verifique os dados digitados."
	lRet := .F.
Endif	

dbSelectArea ( "SF4" )
dbSeek ( xFilial("SF4") + cCodTES )

If SF4->F4_DUPLIC <> "1" // verifica se gera duplicata.
	SmHelp(2, STR0039, "Nota de Complemento de Frete não pode ser gerada sem duplicata.", STR0052)
	lRet := .F.
EndIf

If SF4->F4_AGREG == "N" //Verifica se não agrega valor
	SmHelp(2, STR0039, "TES informada não agrega valor.", "Verifique o campo Agrega Valor do TES informado ou informe outro TES.")
	lRet := .F.
EndIf

RestArea(aArea)
Return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A116CredP ³ Autor ³ Luciana Pires         ³ Data ³29.04.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica os creditos presumidos na exclusão do conhec. frete³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA116                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A116CredP(l116Exclui,aRecSF8)
Local aArea	    := GetArea()
Local nX        := 0
Local cMvEstado := GetMV("MV_ESTADO",,"")
Local aAtuExc	:= {}

If l116Exclui
	For nX	:= 1 to Len(aRecSF8)
		dbSelectArea("SF8")
		MsGoto(aRecSF8[nX])
        dbSelectArea("SF1")
        dbClearFilter()        
        dbSetOrder(1)
        // Guardo as informacoes credito presumido SC - nota conhecimento de frete
		If cMvEstado=="SC" .And. SD1->(FieldPos("D1_CRPRESC"))>0 .And. SF4->(FieldPos("F4_CRDPRES"))>0
 			If SF1->(dbSeek(xFilial("SF1")+SF8->F8_NFDIFRE+SF8->F8_SEDIFRE+SF8->F8_TRANSP+SF8->F8_LOJTRAN+"C"))
		
				dbSelectArea("SD1")
		      	dbClearFilter()        
		      	dbSetOrder(1)
	          	MsSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA)
	          	While ( !SD1->(Eof()) .And. SD1->D1_FILIAL	==	xFilial("SD1")	.And.;
								    		 SD1->D1_DOC    == 	SF1->F1_DOC     .And.;
					 			             SD1->D1_SERIE  == 	SF1->F1_SERIE  	.And.;
						        		     SD1->D1_PESSOA	== 	SF1->F1_PESSOA)
		
					//Alimento o array com os valores dos creditos presumidos calculados, para atualizar
					//depois nos itens do conhecimento de frete.
			    	If SD1->D1_CRPRESC > 0
				        AAdd(aAtuExc, {SD1->D1_DOC,;   			//1
				         				SD1->D1_SERIE,; 		//2
				         				SD1->D1_PESSOA,; 		//3
		        		 				SD1->D1_CODPROD,;     	//4
		         						SD1->D1_ITEM,;     		//5
		         						SD1->D1_CRPRESC})		//6							
					  	//Depois de guardar para deduzir da nota original, eu zero o valor do credito do item do 
					  	//conhecimento de frete
					  	RecLock("SD1",.F.)
						SD1->D1_CRPRESC   := 0 			
						MsUnlock()
					Endif					        	  	
	        	  	SD1->(dbSkip())
				EndDo	   			
			Endif	
        Endif
	Next
EndIf
RestArea(aArea)

Return(aAtuExc)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³a116CDAOk ³ Autor ³ Microsiga SA          ³ Data ³31/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para validar a linha do acols de lancamentos         ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T. ou .F.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function a116CDAOk()
Local	lRet	:=	.T.
Local	nPosLanc:=	0
Local	nPosVlr	:=	0
Local	nNumIte	:=	0

If Type("oLancApICMS")=="O"
	nPosLanc:=	aScan(oLancApICMS:aHeader,{|aX|aX[2]=="CDA_CODLAN"})
	nPosVlr:=	aScan(oLancApICMS:aHeader,{|aX|aX[2]=="CDA_VALOR"})
	nNumIte:=	aScan(oLancApICMS:aHeader,{|aX|aX[2]=="CDA_NUMITE"})

	If !oLancApICMS:aCols[oLancApICMS:nAT,Len(oLancApICMS:aCols[oLancApICMS:nAT])] .And.;
		!Empty(oLancApICMS:aCols[oLancApICMS:nAT,nNumIte])
		
		If nPosLanc>0 .And. Empty(oLancApICMS:aCols[oLancApICMS:nAT,nPosLanc])
			Help(1," ","OBRIGAT",,"CDA_CODLAN"+Space(30),3,0)
			lRet	:=	.F.
		EndIf
	
		If lRet .And. nPosLanc>0 .And. Empty(oLancApICMS:aCols[oLancApICMS:nAT,nPosVlr])
			Help(1," ","OBRIGAT",,"CDA_VALOR"+Space(30),3,0)
			lRet	:=	.F.
		EndIf
	EndIf
EndIf
Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Daniel A.M.Moreira    ³ Data ³03/10/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MenuDef()
PRIVATE aRotina	:= {}
Return(aRotina)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M116RObj³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa o refresh nos objetos do array.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 = Array contendo os Objetos                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function M2M116RObj(aObj)
Local nx

For nx := 1 to Len(aObj)
	aObj[nx]:Refresh()
Next

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2M116Rfsh³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza o conteudo dos Gets do Folder.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function M2M116Rfsh(a040Var)
Local aArea	:= GetArea()
a040Var[VALMERC]	:= MaFisRet(,"NF_VALMERC")
a040Var[VALDESC] 	:= MaFisRet(,"NF_DESCONTO")
a040Var[FRETE]	 	:= MaFisRet(,"NF_FRETE")
a040Var[TOTPE]	 	:= MaFisRet(,"NF_TOTAL")
a040Var[VALDESP] 	:= MaFisRet(,"NF_DESPESA")
a040Var[VALIRRF] 	:= MaFisRet(,"NF_VALIRR")
a040Var[TOTF1]	 	:= a040Var[VALDESP]
a040Var[TOTF3]	 	:= a040Var[FRETE]+a040Var[VALDESP]
a040Var[TOTIRRF] 	:= a040Var[TOTPE]-a040Var[VALIRRF]
RestArea(aArea)
Return .T.


Static Function AtuSetup()
c116FornOri	:= Space(06)
c116NumNF	:= Space(06)
lEdita := .F.
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M116Video(lForce)
Faz chamada ao youtube abrindo o vídeo de treinamento da rotina

@Param lForce, lógico, Se .T. força a abertura do vídeo sem a verificar a tabela USRWIZ

@author Janaina Jesus
@since 06/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2M116Video(lForce)
Local aPage := {}

Default lForce     := .F.

aPage:= {STR0001, "SMWIZARDCOMPONENT", "001",{ ;
			{"URL", "www.youtube.com/embed/iZhMmthxZ0A"},;
			{"SHARE","http://www.youtube.com/watch?v=iZhMmthxZ0A"},;
			{"FORCE",lForce}}}

WizVideo(aPage)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SmPessOrI
Busca o fornecedor da nota de origem do complemento.

@Param cDocOri, caracter, Numeração do documento de origem do complemento
@Param cSerOri, caracter, Serie de origem do complemento
@Param cTransp, caracter, Transportadora informada no complemento
@Param cDoc, caracter, Numeração do Documento de complemento
@Param cSerie, caracter, Serie do documento de complemento 

@author Janaina Jesus
@since 01/08/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function SmPessOri(cDocOri, cSerOri, cTransp, cDoc, cSerie)
Local aArea      := GetArea()
Local cRet       := ""

dbSelectArea("SF8")
dbSetOrder(3)

If dbSeek( xFilial("SF8") + cDoc + cSerie + cTransp )

	While 	!SF8->( Eof( )) .and.;
			SF8->(F8_FILIAL+F8_NFDIFRE+F8_SEDIFRE+F8_TRANSP) == xFilial("SF8") + cDoc + cSerie + cTransp
			
		If cDocOri == SF8->F8_NFORIG .And. cSerOri == SF8->F8_SERORIG
			cRet:= SF8->F8_FORNECE
			Exit
		EndIf
		
		SF8->( DbSkip())
	EndDo
	
EndIf
RestArea(aArea)
Return cRet