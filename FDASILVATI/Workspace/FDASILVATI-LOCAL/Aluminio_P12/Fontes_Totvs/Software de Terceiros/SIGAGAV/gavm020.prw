#include "gavm020.ch"
#include "Protheus.ch"

Static __nExcDelMsGet := 0

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVM020  ³ Autor ³ Adilson Gomes       ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Prestacao de Contas (Caixinha)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVM020()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	    ³ SIGAGAV 							                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GAVM020()

Local	aCores	:= {	{"FTE_TIPO=='00'"	, "BR_VERDE"	},;	// Reposição de valor
							{"FTE_TIPO=='01'"	, "BR_CINZA"	},;	// Aporte Sem Origem
							{"FTE_TIPO=='03'"	, "BR_AMARELO"	},;	// Prestacao de Contas
							{"FTE_TIPO=='04'"	, "BR_AZUL"		},;	// Reembolso de despesas
							{"FTE_TIPO=='05'"	, "BR_VERMELHO"},;	// Fechamento de Caixinha
							{"FTE_TIPO=='06'"	, "BR_LARANJA"	},;	// Reversão de Aporte
							{"FTE_TIPO=='07'"	, "BR_BRANCO"	} }	// Transferencia entre caixinhas

Private lPresCta	:= .F.
Private cCadastro 	:= STR0001 //"Mov. Caixinha - Prestação de Contas."
Private aRotina		:= MenuDef()

// Privates para controle de contabilização on-line
Private lOnLineLC	:= .F.
Private lAglutLC	:= .F.
Private lMostraLC	:= .F.

// Privates para filtro do mBrowse
Private aIndFTE 	:= {}
Private cFiltro 	:= Gvm020FtBrw()	// Retorna Expressao de Filtro (o browse somente mostrara' os registros do usuario X caixa)
Private bFiltro 	:= {|| }
// Variáveis de integracao no sistemas PROTHEUS X SISJURI/BCS

Private cBCS_CASO	:= ""
Private cBCS_CLIE	:= ""
Private cBCS_LOJA	:= ""
Private cSISJURI 	:= GetNewPar('MV_GAVBCSX','2')

If cFiltro == ""
   Aviso(STR0067, STR0068 + ".", {"OK"} ) //"Acesso não permitido","Você não possui nenhum código de caixinha vinculado! Não será permitido acessar esta rotina."
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se usuario tiver permissao, adiciona o botao "Ver Saldo"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Gvm019Sld()
	 aAdd( aRotina, {STR0065 , "GVM019VSld", 0, 6} ) // "Ver Saldo"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Habilita tecla F12 para contabilizacao, e valida os parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("GVM02B",.F.)
ValidaF12()
SetKey( VK_F12, { || Pergunte("GVM02B",.T.),ValidaF12() } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtra o mBrowse ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
bFiltro := { || FilBrowse( "FTE", @aIndFTE, @cFiltro ) }
Eval(bFiltro)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse(06,01,22,75,"FTE",,,,,,aCores)
Return
                               
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gvm020Psc³ Autor ³ Adilson Gomes       ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de prestacao de contas para o adiantamento.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm020Psc						                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	    ³ GAVM020()      					                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm020Psc(cAlias, nReg, nOpc)

Local lGravaOK		:= .T.
Local aGetArea		:= GetArea()
Local aGetFTE		:= FTE->(GetArea())
Local aAdtSel		:= {}
Local nOpca			:= 0
Local nUsado		:= 0
Local lContinua 	:= .T.
Local cCampos   	:= ""
Local cNroAnt   	:= SEU->EU_NUM
Local nRecnoSEU		:= SEU->(Recno())
Local lGM020Cpos	:= ExistBlock("GM020GD")
Local nSaveSx8		:= 0
Local lVeSaldo		:= .F.
Local cGrpSX1		:= "GVM020    "
Local cCbCaixa		:= ""
Local nLoop			:= 0
Local cCodTmkep		:= " "
Local aButtons 		:= Nil
Local cCodLanc		:= ""
Local aAtuFTE		:= {}
local lGetDel		:= nOpc != 2 .and. nOpc != 5
Local lGm020PGr		:= ExistBlock( "GM020PGR" )	
Local lGm020PDL		:= ExistBlock( "GM020PDL" )
Local nValTit		:= 0 	// Valor do titulo a ser gerado
Local nOpAviso		:= 0	// Nro. da opcao escolhida pelo usuario na funcao Aviso, quanto 'a geracao do titulo do financeiro
Local oDlg
Local oGetGD
Local cCaption
Local oFont

Private aRateio		:= {} // Array com os dados de rateio das despesas
Private aHeaderRat	:= {} // aHeader de rateio
Private aHeader		:= {}
Private aCols		:= {}
Private aNroCols	:= {}
Private bNumRel
Private oSaldo	  
Private oSldDesp	 
Private oSldCaixa	 
Private cTmkepeer	:= "  "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do cabecalho e getdados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nSldCaixa	:= 0
Private ngm020sld	:= 0
Private nSldOrig 	:= 0
Private nSldDesp 	:= 0
Private cFTDCaixa	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variavel usada na funcao Gvm020Vlr() para diferenciar³
//³a prestacao de contas do lancamento de despesa       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lPresCta := .t.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Habilita botão de rateio se estiver sendo utilizada no GAV ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aButtons := { { 'S4WB013N', { || If(Gvm020LinOk(.t.,.t.), GVM020Rat(nOpc,cCodLanc),AllWaysTrue() ) }, STR0008,STR0009 } } //"Rateia o valor entre assuntos"###"Rateio"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o aHeader para GetDados utilizada na rotina de rateio ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cSISJURI = "1"
aHeaderRat := aClone( ApBuildHeader( "FSI" , {	"FSI_REFER","FSI_CODDOC","FSI_DATA","FSI_VLRTOT", ;
												"FSI_DESCRI","FSI_NOMCLI","FSI_DATDIG","FSI_TIMEK","FSI_SALDO", ;
												"FSI_NOMTMK","FSI_DSCLOC","FSI_VLRUNI","FSI_VLMCON", ;
							 					"FSI_QUANT","FSI_MSIDEN", "FSI_DESASS","FSI_CONTRA",;
							 					"FSI_IDIORI","FSI_IDIOMA","FSI_MOEDA","FSI_IDITRD","FSI_NARRLI",;
							 					"FSI_ASSUNT","FSI_CODCLI" } ) )
Else
aHeaderRat := aClone( ApBuildHeader( "FSI" , {	"FSI_REFER","FSI_CODDOC","FSI_DATA","FSI_VLRTOT", ;
												"FSI_DESCRI","FSI_NOMCLI","FSI_DATDIG","FSI_TIMEK","FSI_SALDO", ;
												"FSI_NOMTMK","FSI_DSCLOC","FSI_VLRUNI","FSI_VLMCON", ;
							 					"FSI_QUANT","FSI_MSIDEN", "FSI_DESASS","FSI_CONTRA",;
							 					"FSI_IDIORI","FSI_IDIOMA","FSI_MOEDA","FSI_IDITRD","FSI_NARRLI",;
							 					"FSI_SJCASO","FSI_SJCLIE" } ) )
Endif



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Rotina para verificar qual caixa o usuario podera usar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCbCaixa := Left(Gvm018NrCx(), 03)
	
if Empty(cCbCaixa)
	return
endif

If nOpc != 2 .and. nOpc != 5
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Rotina para verificar a existencia do grupo no SX1³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ValidSX1(cGrpSX1)
	if !pergunte(cGrpSX1,.t.)
		return
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica o saldo minimo do caixa³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Gvm017SldMin(cCbCaixa)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Rotina para selecionar os adiantamentos e retornar um array³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCodTmkep := mv_par01
	aAdtSel := Gvm020SelPst(cCodTmkep,mv_par02,mv_par03,cCbCaixa)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o usuario cancelou a selecao dos adto³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if Len(aAdtSel) == 0
		return
	endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza o variavel com o valor de adiantamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	for nLoop := 1 to Len(aAdtSel)
		nGm020sld += aAdtSel[nLoop][2]
		nSldOrig  += aAdtSel[nLoop][2]
	next nLoop

Else

	cCodTmkep := FTE->FTE_TIMEK

Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz a montagem do aHeader a partir dos campos SX3.           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCampos := "FTE_NRDTO|FTE_DTEMIS|FTE_CODFOR|FTE_LJFOR|FTE_VALOR|FTE_HISTOR|FTE_NATURE|"

//Ponto de entrada para adicao de campos na getdados.
If lGM020Cpos
	cCampos += ExecBlock("GM020GD",.F.,.F.,cCampos)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz a montagem do aHeader³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek(cAlias)
While SX3->(!EOF()) .And. (x3_arquivo == cAlias)
	IF X3USO(x3_usado) .and. cNivel >= x3_nivel .and. trim(x3_campo)$ cCampos
		nUsado++
		aAdd(aHeader,{ TRIM(X3Titulo()),x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context} )
	Endif
	
	If Trim(x3_campo) == "FTE_NUM"
		bNumRel := X3_RELACAO
	EndIf
	
	SX3->( dbSkip() )
Enddo

If nOpc != 2 .and. nOpc != 5
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz a montagem do aCols ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("FTE")
	aAdd(aCols,Array(nUsado+1))
	For nLoop := 1 to Len(aHeader)
		If ( aHeader[nLoop][10] != "V")
			aCols[1][nLoop] := CriaVar(aHeader[nLoop][2])
		EndIf
		aCols[1][nUsado+1] := .F.
	Next nLoop
Else
	aAtuFTE := Gvm020SelVis(FTE->FTE_NUM,FTE->FTE_CODCX,.T.)
Endif
                       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no cadastro do caixinha ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTD->( dbSetOrder(1) )
FTD->( dbSeek(xFilial("FTD")+cCbCaixa) )
cCaption :=	FTD->FTD_CODIGO+" - "+FTD->FTD_NOME
nSldCaixa:= FTD->FTD_SALDO
cFTDCaixa:= FTD->FTD_CODIGO
DEFINE FONT oFont NAME "Arial" SIZE 10,12 BOLD 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no cadastro de timekeeper ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FSA->( dbSetOrder(1) )
FSA->( dbSeek(xFilial("FSA")+cCodTmkep) )
cTmkepeer := AllTrim(FSA->FSA_CODIGO)+" - "+FSA->FSA_NOME

nOpca := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para visualização ou exclusao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc != 2 .and. nOpc != 5
	nSaveSX8 := GetSX8Len()
	cCodLanc := GetSx8Num("FTE","FTE_NUM")
else
	cCodLanc :=	FTE->FTE_NUM
endif
DEFINE MSDIALOG oDlg TITLE STR0010+cCodLanc From 9,0 To 35,80 OF oMainWnd //"Prestação de Contas nº "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona na tabela de amarracao Usuario x Caixinha³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTK->( dbSetOrder(2) )
FTK->( dbGotop() )
If FTK->( dbSeek(xFilial("FTK")+cFTDCaixa+__cUserID) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o usuario tiver permissao para visualizar o saldo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lVeSaldo := FTK->FTK_VERSLD=="1"
EndIf

@ 015,010  SAY STR0011+cTmkepeer FONT oFont OF oDlg PIXEL //"Beneficiário: "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Box de informações do caixinha³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 025,005 TO 060,155 LABEL STR0012 COLOR CLR_BLUE OF oDlg PIXEL //"Caixinha"
@ 030,012  SAY cCaption SIZE 100,20 OF oDlg PIXEL

If lVeSaldo

	@ 040, 012 SAY STR0013 SIZE 030,20 OF oDlg PIXEL //"Saldo Real: "
	@ 040, 035 SAY FTD->FTD_SALDO PICTURE PesqPict("FTD","FTD_VALOR") OF oDlg COLOR CLR_HBLUE PIXEL
	
	@ 050, 012 SAY STR0014 SIZE 030,20 OF oDlg PIXEL	 //"Saldo Atual: "
	@ 050, 035 SAY oSldCaixa VAR nSldCaixa PICTURE PesqPict("FTD","FTD_VALOR") OF oDlg COLOR CLR_HBLUE PIXEL

EndIf                

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Box de informações do adiantamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 025,165 TO 060,315 LABEL STR0015 COLOR CLR_BLUE OF oDlg PIXEL //"Adiantamento"

@ 030, 172 SAY STR0016 SIZE 040,20 OF oDlg PIXEL //"Valor. Original: "
@ 030, 205  SAY nSldOrig PICTURE PesqPict("FTD","FTD_VALOR") OF oDlg COLOR CLR_HBLUE PIXEL

@ 040, 172 SAY STR0014 SIZE 040,20 OF oDlg PIXEL //"Saldo Atual: "
@ 040, 205  SAY oSaldo VAR nGm020sld PICTURE PesqPict("FTD","FTD_VALOR") OF oDlg ;
				COLOR CLR_BLUE PIXEL

@ 050, 172 SAY STR0017 SIZE 040,20 OF oDlg PIXEL //"Reembolso: "
@ 050, 205  SAY oSldDesp VAR nSldDesp PICTURE PesqPict("FTD","FTD_VALOR") OF oDlg COLOR CLR_BLUE PIXEL

oGetGD := MSGetDados():New(62,5,190,315,nOpc,"Gvm020LinOk(.t.)","AllWaysTrue()",,lGetDel,,,,999,,,,"Gmv020DelOk(.t.)")

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpca:=1,If(oGetGD:TudoOk(),oDlg:End(),nOpca := 0)},;
																{||oDlg:End()},,aButtons) centered

if nOpc != 2 .and. nOpc != 5
	If nOpcA == 1

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o valor total da despesa está acima do valor   ³
		//³estipulado para reembolso pelo caixinha. Caso esteja, sera'³
		//³opcional a geracao de um título no contas a pagar, sendo   ³
		//³este tratamento feito pela funcao Gvm020GrvPst.            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FTD->FTD_VREEMB <> 0
			If ( nSldDesp > FTD->FTD_VREEMB)
				If nSldDesp > 0
	      		nOpAviso 	:= Aviso( STR0069, STR0070 + Chr(10) + Chr(10) + STR0071, { STR0072, STR0012 } )//"Reembolso","Esta prestação de contas atingiu o valor estabelecido como teto para reembolso.","O reembolso será pelo:","Contas a Pagar","Caixinha"
	  			EndIf
	      	If nOpAviso	== 1
   	   		nValTit	:= nSldOrig + nSldDesp
      		EndIf
	   	EndIf
	   EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gravação dos dados gerados pela prestação de contas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Gvm020GrvPst(aAdtSel,cCodLanc,cCbCaixa,cCodTmkep,nValTit)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se p modulo é o GAV e efetua a gravação do rateio³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		GVM020GRV(cCodLanc,nOpc,cCodTmkep)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de entrada para complementar a gravacao da prestacao de contas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if lGM020PGR
			execblock( "GM020PGR", .F., .F.,{cCodLanc,cCbCaixa} )
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Confirmação do número no SX8³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If __lSX8
			Do While ( GetSX8Len() > nSaveSX8 )
				ConfirmSX8()
			EndDo
		Else
			RollBackSX8()
		Endif
	Else
		RollBackSX8()
	Endif
elseif nOpc == 5	//opcao de exclusao
	If nOpcA == 1

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de entrada para complementar a gravacao da prestacao de contas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if lGM020PDL
			execblock( "GM020PDL", .F., .F.,{cCodLanc,cCbCaixa} )
		endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o modulo é o GAV e efetua a exclusão do rateio³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		GVM020GRV(cCodLanc,nOpc)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Rotina para exclusao do FTE e FTF caso haja dev. de adto³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Gvm020DelFTE(aAtuFTE,cCodLanc,cCbCaixa,.t.)						
	Endif
endif
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gvm020Des³ Autor ³ Adilson Gomes       ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para validar a inclusao do adiantamento.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm019VldInc(cExp1)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	     ³ GAVM020()	       				                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm020Des(cAlias, nReg, nOpc)

Local lGravaOK		:= .T.
Local aGetArea		:= GetArea()
Local aGetFTE		:= FTE->(GetArea())
Local nOpca			:= 0
Local nUsado		:= 0
Local lContinua 	:= .T.
Local cCampos   	:= ""
Local lGM020Cpos	:= ExistBlock("GM020GD")
Local nSaveSx8		:= GetSx8Len()
Local nY			:= 0
Local cCbCaixa		:= ""
Local oDlg
local oGetGD
Local cCaption
Local oFont
Local lVeSaldo		:= .F.
Local aButtons		:= Nil
Local cCodLanc		:= ""
Local aAtuFTE		:= {}
local lGetDel		:= nOpc != 2 .and. nOpc != 5
Local lGm020DGr		:= ExistBlock( "GM020DGR" )	
Local lGm020DDL		:= ExistBlock( "GM020DDL" )	

Private aHeaderRat 	:= {} // aHeader de rateio
Private aRateio		:= {} // Array com os dados de rateio das despesas
Private aHeader		:= {}
Private aCols   	:= {}
Private aNroCols	:= {}
Private bNumRel
Private oSldDesp
Private oSldCaixa
Private oNomeTmk
Private oSldCx 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do cabecalho e getdados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nSldCaixa	:= 0
//Private nSldDesp := 0
Private cFTDCaixa	:= ""
Private cTmkepeer	:= "   "

nSldDesp := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variavel usada na funcao Gvm020Vlr() para diferenciar³
//³a prestacao de contas do lancamento de despesa       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lPresCta := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Habilita botão de rateio se estiver sendo utilizada no GAV   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aButtons := { { 'S4WB013N', { || If( Gvm020LinOk(.f.,.t.), GVM020Rat(nOpc,cCodLanc),AllWaysTrue() ) }, STR0008,STR0009 } } //"Rateia o valor entre assuntos"###"Rateio"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o aHeader para GetDados utilizada na rotina de rateio  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If cSISJURI = "1"
aHeaderRat := aClone( ApBuildHeader( "FSI" , {	"FSI_REFER","FSI_CODDOC","FSI_DATA","FSI_VLRTOT", ;
												"FSI_DESCRI","FSI_NOMCLI","FSI_DATDIG","FSI_TIMEK","FSI_SALDO", ;
												"FSI_NOMTMK","FSI_DSCLOC","FSI_VLRUNI","FSI_VLMCON", ;
							 					"FSI_QUANT","FSI_MSIDEN", "FSI_DESASS","FSI_CONTRA",;
							 					"FSI_IDIORI","FSI_IDIOMA","FSI_MOEDA","FSI_IDITRD","FSI_NARRLI",;
							 					"FSI_ASSUNT","FSI_CODCLI" } ) )
Else
aHeaderRat := aClone( ApBuildHeader( "FSI" , {	"FSI_REFER","FSI_CODDOC","FSI_DATA","FSI_VLRTOT", ;
												"FSI_DESCRI","FSI_NOMCLI","FSI_DATDIG","FSI_TIMEK","FSI_SALDO", ;
												"FSI_NOMTMK","FSI_DSCLOC","FSI_VLRUNI","FSI_VLMCON", ;
							 					"FSI_QUANT","FSI_MSIDEN", "FSI_DESASS","FSI_CONTRA",;
							 					"FSI_IDIORI","FSI_IDIOMA","FSI_MOEDA","FSI_IDITRD","FSI_NARRLI",;
							 					"FSI_SJCASO","FSI_SJCLIE" } ) )
Endif



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz a montagem do aHeader a partir dos campos SX3.           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCampos := "FTE_TIMEK|FTE_NRDTO|FTE_DTEMIS|FTE_CODFOR|FTE_LJFOR|FTE_VALOR|FTE_HISTOR|FTE_NATURE|"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para adicao de campos na getdados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGM020Cpos
	cCampos += ExecBlock("GM020GD",.F.,.F.,cCampos)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz a montagem do aHeader³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek(cAlias)
While SX3->(!EOF()) .And. (x3_arquivo == cAlias)
	IF X3USO(x3_usado) .and. cNivel >= x3_nivel .and. trim(x3_campo)$ cCampos
		nUsado++
		aAdd(aHeader,{ TRIM(X3Titulo()),x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context} )
	Endif
	
	If Trim(x3_campo) == "FTE_NUM"
		bNumRel := X3_RELACAO
	EndIf
	
	SX3->( dbSkip() )
Enddo

if nOpc != 2 .and. nOpc != 5
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz a montagem do aCols ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("FTE")
	aAdd(aCols,Array(nUsado+1))
	For ny := 1 to Len(aHeader)
		If ( aHeader[ny][10] != "V")
			aCols[1][ny] := CriaVar(aHeader[ny][2])
		EndIf
		aCols[1][nUsado+1] := .F.
	Next ny
else
	aAtuFTE := Gvm020SelVis(FTE->FTE_NUM,FTE->FTE_CODCX,.f.)
endif

if nOpc != 2 .and. nOpc != 5
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chamada da rotina com os caixinhas liberados para o³
	//³usuário atual do sistema                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCbCaixa := Left(gvm018NrCx(), 03)
	
	if Empty(cCbCaixa)
		return
	endif
else
	cCbCaixa := FTE->FTE_CODCX
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica o saldo minimo do caixa³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Gvm017SldMin(cCbCaixa)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no cadastro do caixinha ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTD->( dbSetOrder(1) )
FTD->( dbSeek(xFilial("FTD")+cCbCaixa) )
cCaption :=	FTD->FTD_CODIGO+" - "+FTD->FTD_NOME
nSldCaixa:= FTD->FTD_SALDO
cFTDCaixa:= FTD->FTD_CODIGO
DEFINE FONT oFont NAME "Arial" SIZE 10,12 BOLD 

nOpca := 0

if nOpc != 2 .and. nOpc != 5
	nSaveSX8 := GetSX8Len()
	cCodLanc := GetSx8Num("FTE","FTE_NUM")
else
	cCodLanc :=	FTE->FTE_NUM
endif
DEFINE MSDIALOG oDlg TITLE STR0018+cCodLanc From 9,0 To 35,80 OF oMainWnd //"Lançamento de Despesas nº"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona na tabela de amarracao Usuario x Caixinha³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTK->( dbSetOrder(2) )
FTK->( dbGotop() )
If FTK->( dbSeek(xFilial("FTK")+cFTDCaixa+__cUserID) )

	lVeSaldo := FTK->FTK_VERSLD=="1"

EndIf

@ 015,010 SAY STR0011 SIZE 60,20 FONT oFont OF oDlg PIXEL //"Beneficiário: "
@ 015,065 SAY oNomeTmk VAR cTmkepeer SIZE 150,20 FONT oFont OF oDlg PIXEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Box de informações do caixinha³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 025,005 TO 060,155 LABEL STR0012 COLOR CLR_BLUE OF oDlg PIXEL //"Caixinha"
@ 030,012  SAY cCaption SIZE 100,20 OF oDlg PIXEL

If lVeSaldo

	@ 040, 012 SAY STR0013 SIZE 030,20 OF oDlg PIXEL //"Saldo Real: "
	@ 040, 035 SAY FTD->FTD_SALDO PICTURE PesqPict("FTE","FTE_SLDADTO") OF oDlg COLOR CLR_HBLUE PIXEL
	
	@ 050, 012 SAY STR0014 SIZE 030,20 OF oDlg PIXEL	 //"Saldo Atual: "
	@ 050, 035 SAY oSldCaixa VAR nSldCaixa PICTURE PesqPict("FTE","FTE_SLDADTO") OF oDlg COLOR CLR_HBLUE PIXEL

EndIf                

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Box de informações do adiantamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 025,165 TO 060,315 LABEL STR0019 COLOR CLR_BLUE OF oDlg PIXEL //"Despesas"

@ 040, 172 SAY STR0017 SIZE 040,20 OF oDlg PIXEL //"Reembolso: "
@ 040, 205  SAY oSldDesp VAR nSldDesp PICTURE PesqPict("FTE","FTE_SLDADTO") OF oDlg COLOR CLR_BLUE PIXEL

oGetGD := MSGetDados():New(62,5,190,315,nOpc,"Gvm020LinOk(.f.)","AllWaysTrue()",,lGetDel,,,,999,,,,"Gmv020DelOk(.f.)")
oGetGD:oBrowse:bChange := { || Gvm020Tmk(.t.) }

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpca:=1,If(oGetGD:TudoOk(),oDlg:End(),nOpca := 0)},;
																{||oDlg:End()},,aButtons) centered
if nOpc != 2 .and. nOpc != 5
	If nOpcA == 1
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gravacao dos registros de despesas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Gvm020GrvDes(cCodLanc,cCbCaixa)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a chama esta sendo feita pelo modulo GAV³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		GVM020GRV(cCodLanc,nOpc)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de entrada para complementar a gravacao da despesas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if lGM020DGR
			execblock( "GM020DGR", .F., .F.,{cCodLanc,cCbCaixa} )
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Confirmacao do numero no SX8³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If __lSX8
			Do While ( GetSX8Len() > nSaveSX8 )
				ConfirmSX8()
			EndDo
		Else
			RollBackSX8()
		Endif
	Else
		RollBackSX8()
	Endif
elseif nOpc == 5	//opcao de exclusao
	If nOpcA == 1

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de entrada para complementar a gravacao da despesas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if lGM020DDL
			execblock( "GM020DDL", .F., .F.,{cCodLanc,cCbCaixa} )
		endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o modulo é o GAV e efetua a exclusao do rateio³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		GVM020GRV(cCodLanc,nOpc)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Rotina de exclusao do FTE³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Gvm020DelFTE(aAtuFTE,cCodLanc,cCbCaixa,.f.)
	Endif
endif
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM020Leg ³ Autor ³ Adilson Gomes       ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para validacao da despesa digitada pelo usuario.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM020Leg()						                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	     ³ SIGAGAV/GAVM020                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM020Leg(cApSemOrig)
Local aLegenda	:= {}
Local cApSOrig	:= SuperGetMv("MV_GVM017A",,"2")		//Verifica se a opcao de "Aporte sem Origem" esta' habilitado (1=Sim, 2=Nao)

If cApSOrig == "1"
	aLegenda := {	{"BR_AMARELO"	, STR0022},; 		//"Pestação de Contas"
					{"BR_AZUL"		, STR0023},; 		//"Reembolso de despesas"
					{"BR_VERDE"		, STR0024},; 		//"Reposição de Valor"
					{"BR_VERMELHO"	, STR0025},; 		//"Fechamento do caixinha"
					{"BR_LARANJA"	, STR0097},; 		//"Reversão de Aporte"
					{"BR_BRANCO"	, STR0105},; 		//"Transferência"						
					{"BR_CINZA"		, STR0026} } 		//"Aporte Sem Origem - Ativo"
Else
	aLegenda := {	{"BR_AMARELO"	, STR0022},; 		//"Pestação de Contas"
					{"BR_AZUL"		, STR0023},; 		//"Reembolso de despesas"
					{"BR_VERDE"		, STR0024},; 		//"Reposição de Valor"
					{"BR_VERMELHO"	, STR0025},; 		//"Fechamento do caixinha"
					{"BR_LARANJA"	, STR0097},; 		//"Reversão de Aporte"
					{"BR_BRANCO"	, STR0105},; 		//"Transferência"						
					{"BR_CINZA"		, STR0090} } 		//"Aporte Sem Origem - Inativo"
EndIf

BrwLegenda(cCadastro,STR0027,aLegenda) //"Legenda"

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gm020LinOk³ Autor ³ Adilson Gomes       ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para validacao da despesa digitada pelo usuario.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ gvm020LinOk()    				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	     ³ SIGAGAV -                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function gvm020LinOk(lGetPresCta,lCallBut)
Local lRetFun	:= .t.
Local nLoop		:= 0
Local lLinDel	:= .F.
Local nPosVlr	:= aScan(aHeader, {|x| AllTrim(x[2])=="FTE_VALOR" } )
Local cTxHelp	:= ""
Local aGetFSA	:= FSA->( GetArea() )
Local aGetArea	:= GetArea()
Local lGvm020OK	:= ExistBlock( "GVM20LOK" )	

default lGetPresCta := .t.
default lCallBut	:= .f.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a linha atual esta deletada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType( aCols[n, Len(aCols[n])] ) == "L"
	lLinDel := aCols[n,Len(aCols[n])]
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento caso a linha nao esteja deletada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !lLinDel
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Varifica se o valor esta preenchido³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if GdFieldGet("FTE_VALOR",n)==0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³String usada na função help()³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTxHelp := STR0028+CHR(13)+CHR(10) //"É obrigatório o preencimento do"
		cTxHelp += STR0029 //"campo valor."
	
		Help(" ",1,"NVAZIO","GVMVLRZERO",cTxHelp,1,0)
		lRetFun := .f.
	endif
	
endif

if nPosVlr != 0

	if !lGetPresCta	
		nSldDesp := 0
		
		for nLoop := 1 to Len(aCols)
			If !aCols[nLoop][Len(aHeader)+1]
				nSldDesp += aCols[nLoop][nPosVlr]
			EndIf
		next nLoop
	endif

	FTD->( dbSetOrder(1) )
	FTD->( dbSeek(xFilial("FTD")+cFTDCaixa) )
	if FTD->FTD_SALDO < nSldDesp
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³String usada na função help()³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTxHelp := STR0032+CHR(13)+CHR(10) //"Valor informado é superior ao saldo do"
		cTxHelp += STR0033 //"caixinha."
	
		Help(" ",1,"NVAZIO","GVM020SLD",cTxHelp,1,0)
		lRetFun := .F.
	endif
    
    oSldDesp:Refresh()
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pondo de entrada para validacao extra da funcao linha OK³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lRetFun
	If lGvm020OK
		lRetFun := execblock( "GVM20LOK", .F., .F.,lGetPresCta )
		If ValType( lRetFun ) != "L"
			lRetFun := .t.
		EndIf
	Endif
endif

RestArea( aGetFSA )
RestArea( aGetArea )

// So chama o rateio se a linha estiver validada e se a rotina estiver sendo utilizada no GAV
If lRetFun .and. !lLinDel .and. !lCallBut

	lRetFun := GVM020Rat()
	
EndIf

Return lRetFun

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gvm020Vlr ³ Autor ³ Adilson Gomes       ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para validar a inclusao do adiantamento.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm019VldInc(cExp1)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	     ³ GVM019INC()      				                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm020Vlr()
Local aGetArea	:= GetArea()
Local lRetFun	:= .T.
Local nLoop		:= 0
Local nPosVlr	:= 0
Local cTxHelp	:= ""
Local nVlrAtu	:= 0

if Type("lPresCta") == "L" .and. lPresCta
	nPosVlr		:= Ascan( aHeader, {|x| AllTrim(x[2])=="FTE_VALOR" } )
	nGm020sld	:= nSldOrig
		
	For nLoop := 1 To Len(aCols)
		If !aCols[nLoop,Len(aCols[nLoop])]
			If n == nLoop
				nGm020sld -= M->FTE_VALOR
			Else
				nGm020sld -= aCols[nLoop][nPosVlr]
			EndIf
		EndIf
	Next nLoop
		
	if nGm020sld < 0
		nVlrAtu  := nSldDesp
		nSldDesp := nGm020sld * -1
	else
		nSldDesp := 0
	endif   
	
	FTD->( dbSetOrder(1) )
	FTD->( dbSeek(xFilial("FTD")+cFTDCaixa) )
	If FTD->FTD_SALDO < nSldDesp

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³String usada na função help()³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTxHelp := STR0032+CHR(13)+CHR(10) //"Valor informado é superior ao saldo do"
		cTxHelp += STR0033 //"caixinha."
	
		Help(" ",1,"NVAZIO","G20VLDSLD",cTxHelp,1,0)
		nSldDesp := nVlrAtu
		lRetFun  := .F.

	Else
	
		nSldCaixa := FTD->FTD_SALDO - nSldDesp
	
	EndIf
	
	oSldDesp:Refresh()
	If nGm020sld < 0
		oSaldo:nClrText := CLR_RED
	Else
		oSaldo:nClrText := CLR_HBLUE
	EndIf
   oSaldo:Refresh()    
	oSldCaixa:Refresh()
	
elseif Type("lPresCta") == "L" .and. !lPresCta
	nPosVlr		:= Ascan( aHeader, {|x| AllTrim(x[2])=="FTE_VALOR" } )
	nSldDesp	:= 0
	
	For nLoop := 1 To Len(aCols)
		If !aCols[nLoop,Len(aCols[nLoop])]
			If n == nLoop
				nSldDesp += M->FTE_VALOR
				nVlrAtu  := M->FTE_VALOR
			Else
				nSldDesp += aCols[nLoop][nPosVlr]
			EndIf
		EndIf
	Next nLoop
		
	FTD->( dbSetOrder(1) )
	FTD->( dbSeek(xFilial("FTD")+cFTDCaixa) )
	if FTD->FTD_SALDO < nSldDesp
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³String usada na função help()³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTxHelp := STR0032+CHR(13)+CHR(10) //"Valor informado é superior ao saldo do"
		cTxHelp += STR0033 //"caixinha."
	
		Help(" ",1,"NVAZIO","G20VLDSLD",cTxHelp,1,0)
		lRetFun := .F.
		nSldDesp -= nVlrAtu
	
	Else
	
		nSldCaixa := FTD->FTD_SALDO - nSldDesp
	
	endif
	
//	oSldDesp:Refresh()
//	oSldCaixa:Refresh()
endif

RestArea( aGetArea )
Return lRetFun

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gvm020Vlr ³ Autor ³ Adilson Gomes       ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para validar a inclusao do adiantamento.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm019VldInc(cExp1)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	     ³ GVM019INC()      				                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm020Tmk(lbChange)
Local lRetFun  := .t.
Local aGetArea := GetArea()
Local aGetFSA  := FSA->( GetArea() )
Local nPosTmk  := 0
Local cChvBuq  := "  "

Default lbChange := .f.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a chamada veio pelo bChamge do objeito o get³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lbChange
	if (nPosTmk := aScan(aHeader, {|x| AllTrim(x[2])=="FTE_TIMEK" } ) )!= 0
		cChvBuq := aCols[n][nPosTmk]
	endif
else
	cChvBuq := M->FTE_TIMEK
endif

if Type("lPresCta") == "L" .and. !lPresCta
	FSA->( dbSetOrder(1) )
	FSA->( dbGotop() )
	if FSA->( dbSeek(xFilial("FSA")+cChvBuq) )
		cTmkepeer := AllTrim(FSA->FSA_CODIGO)+" - "+FSA->FSA_NOME
	else
		cTmkepeer := "  "
	endif
	oNomeTmk:Refresh()
endif

RestArea( aGetFSA )
RestArea( aGetArea )
Return lRetFun

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gmv020DelOk³ Autor ³ Adilson Gomes      ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para validar a exclusao da linha.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm020DelOk( lExp1 )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	     ³ GVM020()         				                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gmv020DelOk(lPrtCtaDel)
Local lRetFun	:= .t.
Local nPosVlr	:= aScan( aHeader, {|x| AllTrim(x[2])=="FTE_VALOR" } )
Local nPosDel	:= Len(aCols[n])
Local nLoop		:= 0

Default lPrtCtaDel := .t.

__nExcDelMsGet++

If (__nExcDelMsGet%2)==0
	Return .T.
Endif

if lPrtCtaDel
	nGm020sld := nSldOrig
		
	For nLoop := 1 To Len(aCols)
		If !aCols[nLoop][nPosDel]
			nGm020sld -= aCols[nLoop][nPosVlr]
		EndIf
	Next nLoop
		
	if nGm020sld < 0
		nVlrAtu  := nSldDesp
		nSldDesp := nGm020sld * -1
	else
		nSldDesp := 0
	endif              
	
	nSldCaixa := FTD->FTD_SALDO - nSldDesp
	
	oSldDesp:Refresh()
	If nGm020sld < 0
		oSaldo:nClrText := CLR_RED
	EndIf
	oSaldo:Refresh()
	oSldCaixa:Refresh()
endif

if !lPrtCtaDel
	nSldDesp := 0
	
	for nLoop := 1 to Len(aCols)
		If !aCols[nLoop][nPosDel]
			nSldDesp += aCols[nLoop][nPosVlr]
		EndIf
	next nLoop

	nSldCaixa := FTD->FTD_SALDO - nSldDesp

	oSldDesp:Refresh() 
	oSldCaixa:Refresh()
endif

__nExcDelMsGet := 0

return lRetFun

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gvm020Vlr ³ Autor ³ Adilson Gomes       ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para validar a inclusao do adiantamento.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm019VldInc(cExp1)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	     ³ GVM019INC()      				                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm020When()
Local nPosRat	:= Ascan( aHeader, {|x| AllTrim(x[2])=="FTE_RATEIO" } )
Local nRetFun	:=  .t.

nRetFun := (aCols[n][nPosRat] == "2")

return nRetFun

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gvm020Rat ³ Autor ³ Alexandre B. Silva  ³ Data ³ 11/08/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para realizar o rateio de lançamentos entre assuntos³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm020Rat()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	     ³ GAVM020     		   				                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm020Rat(nOpc,cCodLanc)

Local oDlgRat	:= Nil			// Objeto do diálogo
Local oPanelRat	:= Nil			// Panel para exibição dos valores
Local aColsRat	:= {}			// aCols para NewGetDados
Local nTipoGD	:= 0			// Tipo de GetDados do rateio
Local oTotRat	:= Nil			// Objeto do valor de total rateado
Local nTotRat	:= 0.00			// Variável de atualização do total rateado
Local oPercRat	:= Nil			// Objeto do percentual rateado
Local nPercRat	:= 0.00			// Variável de atualização do total rateado
Local nLenRat	:= Len(aRateio)	// Tamanho do array de rateios
Local nTamCol	:= 0			// Tamanho da linha de array (acols ou rateio)
Local nPosRat	:= 0			// Variável de controle para percorrer array de rateios
Local aItemRat	:= {}			// Array com as posições dos itens utilizados do array aRateio
Local nOpcA		:= 1			// Variável de controle de confirmação ou cancelamento do dialog
Local nContDel	:= 0			// Variavel auxiliar para exclusão dos itens do array de rateio antes de atualizar com o acols

//Variaveis do Folder (Rodape da Tela)
Local oFolderRat				// Objeto Folder com os detalhes da despesa
Local oDescAssunt				// Objeto Descricao do Assunto
Local oDescClie					// Objeto Descricao do Cliente
Local oDescLocal				// Objeto Descricao da Localidade
Local oDescDesp					// Objeto Descricao da Despesa
Local oIdioDesp					// Objeto Descricao do Idioma da Despesa
Local cDescAssunt	:= ""		// Variavel Descricao do Assunto
Local cDescClie		:= ""		// Variavel Descricao do Cliente
Local cDescLocal	:= ""		// Variavel Descricao da Localidade
Local cDescDesp		:= ""		// Variavel Descricao da Despesa
Local cIdioDesp		:= ""		// Variavel Descricao do Idioma da Despesa

Private nTotARat	:= GDFieldGet("FTE_VALOR")		// Valor a ratear
Private dDataRat 	:= GDFieldGet("FTE_DTEMIS") 	// Data de emissao
Private cTimek	 	:= GDFieldGet("FTE_TIMEK") 	// Código do Timekeeper

Private cCliDesp	:= "" 	// Variavel para filtro no SXB de assuntos
Private cLojaDesp	:= "" 	// Variavel para filtro no SXB de assuntos
Private oGetRat		:= Nil	// Objeto da GetDados de rateios

DEFAULT nOpc := 3 // Prestação de contas
DEFAULT cCodLanc := "" 

DEFINE FONT oFont NAME "Arial" SIZE 10,12 BOLD

// Se não for lançamento de prestação de contas ou de despesas, faz a carga do array de rateios

If cTimek == Nil // Veio da prestacao de contas
         
	cTimek := Left(cTmkepeer,8)

EndIf

If nOpc != 3 .and. nOpc != 4 .and. Len(aRateio) == 0

	GVM020SelRat(aRateio,cCodLanc)
	
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aCols - Rateio                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
If Len(aRateio) != 0 // Já existem rateios

	nTamCol := Len(aRateio[1]) - 1// Atualiza tamanho da linha do acols
	
	// Verifica se já existe rateio para o lançamento atual
	If (nPosRat := aScan(aRateio, { | _aRat |	, aTail(_aRat) == n } ) ) != 0 
	
		// Se existir, carrega acols 
		While nPosRat <= Len(aRateio) .and. aTail(aRateio[nPosRat]) == n
		
			aAdd(aColsRat,aClone(aRateio[nPosRat]))
			aAdd(aItemRat,nPosRat)
			
			nPosRat++
			
		EndDo	
	
		// Ajusta tamanho das linhas do acols	
		aEval(aColsRat, { | _aCol, _nIt | aSize(aColsRat[_nIt],nTamCol) } )
		
	EndIf
	
EndIf

If Len(aColsRat) == 0 // Não foram inseridos dados no acols, criará um vazio

	aColsRat := GAVMACOLS( "FSI", aHeaderRat, 3, "FSI_CODDOC", xFilial("FSI"),;
						{ || FSI->FSI_FILIAL == xFilial("FSI") } )[1]
						
EndIf

// Se não houver rateio ou se a rotina for chamada de fora da validação de linha, abre a tela de rateio
If nPosRat == 0 .or. AllTrim(ProcName(1)) != "GVM020LINOK"

	DEFINE MSDIALOG oDlgRat TITLE STR0034 FROM  10, 10 TO 360,630 Of oMainWnd PIXEL //"Rateio de Assuntos"
	

	oPanelRat	:= TPanel():New(,,,oDlgRat, NIL, .T., .F., NIL, NIL, , , .T., .F. )
	
	@ 03,002 TO 25,100 LABEL STR0035 COLOR CLR_BLUE OF oPanelRat PIXEL //"Total a Ratear"
	@ 12,025 SAY nTotARat Picture PesqPict("FTE","FTE_VALOR") FONT oFont ;
						COLOR CLR_HBLUE SIZE 60,20 OF oPanelRat PIXEL
	
	@ 03,115 TO 25,210 LABEL STR0036 COLOR CLR_BLUE OF oPanelRat PIXEL //"Total Rateado"
	@ 12,135 SAY oTotRat VAR nTotRat Picture PesqPict("FTE","FTE_VALOR") FONT oFont ;
						COLOR CLR_HBLUE SIZE 60,20 OF oPanelRat PIXEL

	@ 03,225 TO 25,310 LABEL STR0037 COLOR CLR_BLUE OF oPanelRat PIXEL						 //"Percentual Rateado"
	@ 12,255 SAY oPercRat VAR nPercRat Picture "@E 999.99" FONT oFont ;
						COLOR CLR_HBLUE SIZE 60,20 OF oPanelRat PIXEL

	If nOpc == 3 .or. nOpc == 4 // Se for lançamento de prestação de contas ou despesas, habilita a edição do acols
		nTipoGD := GD_INSERT+GD_UPDATE+GD_DELETE
	EndIf

	oGetRat := MsNewGetDados():New( 1, 1, 1, 316, nTipoGD, "GVM020LOk", "AllWaysTrue", , , ,999 ;
																	,"GVM020FOk()",,,oDlgRat,;
																	aHeaderRat,aColsRat)
	
	//Rodape' da tela, com os detalhes da despesa conforme a linha corrente da MsNewGetDados
	oFolderRat	:= TFolder():New(1,1,{ STR0096 },{},oDlgRat,,,, .T., .F.,1,316,)	//"Detalhes da Despesa"
   @ 002,005 Say STR0091		Color CLR_BLUE 	Pixel of oFolderRat:aDialogs[1]		//"Assunto:"
   @ 013,005 Say STR0092		Color CLR_BLUE 	Pixel of oFolderRat:aDialogs[1]		//"Cliente:"
   @ 013,180 Say STR0093		Color CLR_BLUE 	Pixel of oFolderRat:aDialogs[1]		//"Localidade:"
   @ 024,005 Say STR0094		Color CLR_BLUE 	Pixel of oFolderRat:aDialogs[1]		//"Despesa:"
   @ 024,180 Say STR0095		Color CLR_BLUE 	Pixel of oFolderRat:aDialogs[1]		//"Idioma:"
	@ 002,030 Say oDescAssunt	Var cDescAssunt	Size 270,6 Pixel of oFolderRat:aDialogs[1]
	@ 013,030 Say oDescClie		Var cDescClie		Size 130,6 Pixel of oFolderRat:aDialogs[1]
	@ 013,210 Say oDescLocal	Var cDescLocal		Size 130,6 Pixel of oFolderRat:aDialogs[1]
	@ 024,030 Say oDescDesp 	Var cDescDesp 		Size 130,6 Pixel of oFolderRat:aDialogs[1]
	@ 024,210 Say oIdioDesp 	Var cIdioDesp 		Size 130,6 Pixel of oFolderRat:aDialogs[1]

	//Executa a validacao para o rateio e a atualizacao do folder/rodape' da tela.
	oGetRat:oBrowse:bSetGet	:= { || GVM020TAtu( @nTotRat, oTotRat, @nPercRat, oPercRat) , GVM020FldDet(oDescAssunt,@cDescAssunt,oDescClie,@cDescClie,oDescLocal,@cDescLocal,oDescDesp,@cDescDesp,oIdioDesp,@cIdioDesp) }
	oGetRat:oBrowse:bChange	:= { || GVM020TAtu( @nTotRat, oTotRat, @nPercRat, oPercRat) , GVM020FldDet(oDescAssunt,@cDescAssunt,oDescClie,@cDescClie,oDescLocal,@cDescLocal,oDescDesp,@cDescDesp,oIdioDesp,@cIdioDesp) }
	
	AlignObject( oDlgRat,{oPanelRat,oGetRat:oBrowse,oFolderRat},1,2,{50,100,92} )
	
	nOpcA := 0 // Seta controle do dialogo para cancelado

	ACTIVATE MSDIALOG oDlgRat CENTERED ON INIT EnchoiceBar(	oDlgRat, {|| If(GVM020TOk(nTotRat),(nOpcA := 1,oDlgRat:End()),Nil) },;
																				{|| oDlgRat:End()  })
	
	If nOpcA == 1 // Confirmou a operação
	
		If Len(aItemRat) != 0 // Já havia rateios para este lançamentos
		
			aEval(aItemRat, { | _nItem | aDel(aRateio,_nItem - nContDel), nContDel++ } ) // Exclui os rateios anteriores
			aSize(aRateio,nLenRat - Len(aItemRat)) // Atualiza tamanho do array de rateio
			nLenRat	:= Len(aRateio) // atualiza variável de controle do tamanho do array de rateio
			
		EndIf
		
		// Adiciona as linhas do acols no final do array de rateios
		aEval(oGetRat:aCols, { | _aCol | aAdd(aRateio,aClone(_aCol)), nLenRat++, aAdd(aRateio[nLenRat],n) } )
		
		aSort(aRateio,,, { | _x, _y | aTail(_x) < aTail(_y) } ) // Ordena o array por sequencia de lançamento
	
	EndIf

EndIf
	
Return nOpcA == 1

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gvm020SelR³ Autor ³ Alexandre B. Silva  ³ Data ³ 13/08/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para fazer a carga dos rateios de lancamentos       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gvm020SelRat(aRateio,cCodLanc)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	     ³ GAVM020     		   				                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM020SelRat(aRateio,cCodLanc)

Local cSeqLanc  	:= "000" // Sequencia do lançamento
Local nLoop			:= 0 // Controle de loop
Local nLenCols		:= Len(aCols) // Tamanho do array de lançamentos
Local nTamChave		:= TamSX3("FTJ_CHAVE")[1] // Tamanho do campo chave do FTJ
Local nItemRat		:= 0 // Controle do array de rateios

// Seleciona índices a serem utilizados

FTJ->(DbOrderNickName("FTJ_CHAVE"))
FSI->(DbOrderNickName("FSI_CODDOC"))

For nLoop := 1 to nLenCols

	cSeqLanc := Soma1(cSeqLanc,3) // Incrementa sequencia
	
	FTJ->(DbSeek(xFilial("FTJ")+PadR(cCodLanc+cSeqLanc,nTamChave," "))) // Posiciona documento de despesa
	
	FSI->(DbSeek(xFilial("FSI")+FTJ->FTJ_CODIGO)) // Posiciona apontamentos de despesa
	
	While !FSI->(Eof()) .and. FSI->FSI_FILIAL+FSI->FSI_CODDOC == xFilial("FSI")+FTJ->FTJ_CODIGO
	
		If Empty(FSI->FSI_IDPAI)	//Não considera os apontamentos referente 
		
			aAdd(aRateio,{})
			nItemRat++
			
			// Alimenta array de rateios com os dados dos apontamentos
	
			aEval(aHeaderRat, { | _aHead | aAdd(aRateio[nItemRat],;
													 		If(_aHead[10] == "V",;
													 			CriaVar(_aHead[2]),;
													 			FSI->(FieldGet(FieldPos(_aHead[2])))) ) } )
			
			
			aAdd(aRateio[nItemRat],.F.) // linha de marcação de deletado (para getdados de rateio)
			aAdd(aRateio[nItemRat],nLoop) // Link para linha do acols
		
		Endif  
		
		FSI->(DbSkip())
		
	EndDo
	
Next nLoop

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVM020TOK ºAutor  ³Alexandre B. Silva  º Data ³ 11/08/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao geral do rateio de lançamentos                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GVM020Rat                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM020TOk(nTotRat)

Local lRet 		:= .T.
Local nLoop 	:= 0
Local nLenCol	:= Len(oGetRat:aCols)

If nTotRat != nTotARat
		
	MsgStop(STR0038) //"O Total Rateado deve ser igual ao Valor do Lançamento."
	lRet := .F.
	
Else

	For nLoop := 1 to nLenCol
	
		oGetRat:oBrowse:nAt := nLoop
		
		If !aTail(oGetRat:aCols[nLoop]) .and. !(lRet := oGetRat:LinhaOk())
			
			Exit
			
		EndIf
		
	Next nLoop  
	
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVM020LOK ºAutor  ³Alexandre B. Silva  º Data ³ 11/08/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao da linha do rateio de lançamentos                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GVM020Rat                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM020LOk()

Local lRet      := .T.                 
Local aArea	    := BMKArea("FSG,FSB,FSC,SM2")
Local nRecnoFSC := 0
Local cLocalid  := GDFieldGet("FSI_LOCALI"	,oGetRat:oBrowse:nAt,,aHeaderRat,oGetRat:aCols)
Local cTipoDesp := GDFieldGet("FSI_TIPOD"	,oGetRat:oBrowse:nAt,,aHeaderRat,oGetRat:aCols)
Local nVlrOri   := GDFieldGet("FSI_VLRORI"	,oGetRat:oBrowse:nAt,,aHeaderRat,oGetRat:aCols)
Local nPosLocal := GDFieldPos("FSI_LOCALI"	,aHeaderRat)
Local nPosTipoD	:= GDFieldPos("FSI_TIPOD"	,aHeaderRat)
Local dDtApon	:= If(GDFieldPos("FSI_DATA",aHeaderRat) > 0,;
				      GDFieldGet("FSI_DATA",nItemRat,,aHeaderRat,aRateio),dDataBase)
Local cTAssunt	:= ""

//Local nPosAss := GDFieldPos("FSI_ASSUNT"	,aHeaderRat)
Local nPosAss	:= iif( cSISJURI="1",;
						GDFieldPos("FSI_SJCASO"	,aHeaderRat),;
						GDFieldPos("FSI_ASSUNT"	,aHeaderRat) )

//Local cAssunt := GDFieldGet("FSI_ASSUNT"	,oGetRat:oBrowse:nAt,,aHeaderRat,oGetRat:aCols)
Local cAssunt := iif( cSISJURI="1",;
						GDFieldGet("FSI_SJCASO"	,oGetRat:oBrowse:nAt,,aHeaderRat,oGetRat:aCols),;
						GDFieldGet("FSI_ASSUNT"	,oGetRat:oBrowse:nAt,,aHeaderRat,oGetRat:aCols) )

Local nPosCli	:= iif( cSISJURI="1",;
						GDFieldPos("FSI_SJCLIE"	,aHeaderRat),;
						GDFieldPos("FSI_CODCLI"	,aHeaderRat) )

Local cCliente := iif( cSISJURI="1",;
						GDFieldGet("FSI_SJCLIE"	,oGetRat:oBrowse:nAt,,aHeaderRat,oGetRat:aCols),;
						GDFieldGet("FSI_CODCLI"	,oGetRat:oBrowse:nAt,,aHeaderRat,oGetRat:aCols) )

Local nQtdAss	:= 0.00
Local cMensagem	:= ""

Local cStatus	:= GetMv("MV_GAVAPCX",,"13")
//Parametro criado devido a solicitacao de melhoria da Demarest, para permitir que aponte 
//despesas conforme status dos Assuntos informados no Parametro MV_GAVAPCX. (Default = 1-Normal/3-Despesa)

If cSISJURI = "1"
	cTAssunt := strzero( val(cCliente),5) + "-" + strzero( val(cAssunt),5)
	FSB->(DbGoTo(GavRecAssu(cTAssunt,dDtApon)[1]))
Else
	FSB->(DbGoTo(GavRecAssu(cAssunt, dDtApon)[1]))
Endif

cStatuAss := GavStatAss(FSB->FSB_CONTRA,FSB->FSB_CODIGO,dDtApon)[1]

// Posiciona índices
SM2->(dbSetOrder(1))

aEval(oGetRat:aCols, { | _aCol, _nLin | ;
								If (!aTail(_aCol) 	.and.;
									_aCol[nPosAss]	== cAssunt	.and.	;
									_aCol[nPosCli]	== cCliente	.and.	;  // Foi acrescido pela integracao Sisjuri
									_aCol[nPosLocal] == cLocalid .and.	;
									_aCol[nPosTipoD] == cTipoDesp;
									,nQtdAss++,Nil) } )
								
If nQtdAss > 1

	cMensagem := STR0039 //"O Assunto já consta deste rateio."

// Verifica se o fornecedor é obrigatório
ElseIf ! ( cStatuAss $ cStatus ) //Verifica se o assunto permite o apontamento de despesas

	cMensagem := STR0040 //"Assunto nao aceita apontamento de despesas nesta data."
	
Else

	//Retorna o contrato valido na vigencia
	nRecnoFSC := GavContrat(FSB->FSB_CONTRA,dDtApon)
	
	If nRecnoFSC == 0

		cMensagem := STR0041 //"Data do apontamento fora da vigência do contrato."

	Else                   
	
		FSC->( dbGoto( nRecnoFSC ) )
	
	EndIf

	If Empty(cMensagem) .And. FSC->FSC_MOEDA != "1"

		If !SM2->(dbSeek(dDataRat))

			cMensagem := STR0042 //"Cotacao da Moeda não cadastrada para esta data"

		ElseIf SM2->&("M2_MOEDA"+FSC->FSC_MOEDA) == 0 // Moeda com valor nulo

			cMensagem := STR0043 //"Cotacao da Moeda está nula para esta data"

		EndIf

	EndIf
	
EndIf                                  

If !Empty(cMensagem)

	MsgStop(cMensagem)
	lRet	:= .F.
	
EndIf

BMKArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GV0020FOk ºAutor  ³Alexandre B. Silva  º Data ³ 11/08/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao do campo digitado no GetDados (FieldOk)          º±±
±±º          ³ do rateio de lançamentos                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GVM020Rat                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM020FOk()

Local lRet		:= .T.
Local nPosPerc 	:= GDFieldPos("FSI_PERCEN",aHeaderRat)	//Posicao do campo de percentual
Local nPosVlr 	:= GDFieldPos("FSI_VLRORI",aHeaderRat)	//Posicao do valor da venda 
Local nPosTipoD	:= GDFieldPos("FSI_TIPOD", aHeaderRat)	//Posicao do tipo de Despesa 
Local cReadCpo	:= AllTrim(Upper(ReadVar()))			//Identifica qual campo está sendo validado

// Local nPosCli:= GDFieldPos("FSI_CODCLI",aHeaderRat)	//Posicao do codigo do cliente
Local nPosCli	:= iif( cSISJURI="1",;
						GDFieldPos("FSI_SJCLIE",aHeaderRat),;
						GDFieldPos("FSI_CODCLI",aHeaderRat) )
Local nPosAss	:= iif( cSISJURI="1",;
						GDFieldPos("FSI_SJCASO",aHeaderRat),;
						GDFieldPos("FSI_CODASS",aHeaderRat) )
Local nPosLoja	:= GDFieldPos("FSI_LOJA",aHeaderRat)

Local nLinha	:= oGetRat:oBrowse:nAt
Local cBCS_TCLIE:= ""
Local cBCS_TCASO:= ""

Do Case

	Case cReadCpo == "M->FSI_VLRORI" // Está digitando o valor, vai calcular o percentual
		
		oGetRat:aCols[oGetRat:oBrowse:nAt,nPosPerc] := NoRound( &(cReadCpo) / nTotARat * 100, 2)
		oGetRat:aCols[oGetRat:oBrowse:nAt,nPosVlr]  := &(cReadCpo)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Funcao que recalcula o percentual                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		GVM020RecPer(&( cReadCpo ))
	
	Case cReadCpo == "M->FSI_PERCEN" // Está digitando o percentual, vai calcular o valor
	
		oGetRat:aCols[oGetRat:oBrowse:nAt,nPosVlr]  := NoRound((nTotARat * &(cReadCpo)) / 100 , 2)
		oGetRat:aCols[oGetRat:oBrowse:nAt,nPosPerc] := &(cReadCpo)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Funcao que recalcula os valores                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		GVM020RecVal(&( cReadCpo ))
	
	Case cReadCpo == "M->FSI_CODCLI" // Validacao do codigo do cliente
	
		lRet := GavTemChav("SA1",&(cReadCpo),1,.F.,.T.,.F.)
		
	Case cReadCpo == "M->FSI_LOJA" .And. nPosCli > 0 // Validacao da Loja
	
		M->FSI_LOJA := strzero( val(M->FSI_LOJA), TamSX3("FSI_LOJA")[1] )		
		oGetRat:aCols[nLinha,nPosLoja] := &(cReadCpo)
//		lRet := GavTemChav("SA1",cBCS_TCLIE + &(cReadCpo),1,.F.,.T.)
		lRet := GavTemChav("SA1",oGetRat:aCols[oGetRat:oBrowse:nAt,nPosCli]+&(cReadCpo),1,.F.,.T.)

	Case cReadCpo == "M->FSI_SJCASO"

		oGetRat:aCols[nLinha,nPosAss] := &(cReadCpo)
        cBCS_CASO := &(cReadCpo)

	Case cReadCpo == "M->FSI_SJCLIE" // Validacao do codigo do cliente - Integracao

		oGetRat:aCols[nLinha,nPosCli] := &(cReadCpo)

  		cBCS_CLIE	:= &(cReadCpo)
		cBCS_TCLIE	:= strzero( val( M->FSI_SJCLIE ), TamSX3("FSI_CODCLI")[1] )		
		cBCS_TCASO	:= strzero( val(M->FSI_SJCLIE),5 ) + "-" + strzero( val(oGetRat:aCols[nLinha,nPosAss]),5)

		lRet :=  GavTemChav("FSB",cBCS_TCASO   ,"FSB_CODIGO",.F.,.T.,,.T.)

		if lRet
			cAche := FSB->FSB_CODCLI + FSB->FSB_LOJA
			if !GavTemChav("SA1",cAche,1,.F.,.T.,.F. )
				// cMensagem STR0000
				cMensagem := "Inconsistencia na base de dados. O cliente nao foi encontrado no cadastro"
				lRet := .F.
            endif
		endif

		oGetRat:oBrowse:ColPos:=oGetRat:oBrowse:ColPos + 1
		// oGetRat:oBrowse:ColPos:SetFocus() - nao eh necessario usar como FOCUS - integracao

//		Ao posicionar a chave do Assunto eh guardado o numero da loja - Alterado em 30/01/2009
		cBCS_LOJA := FSB->FSB_LOJA

//		As linhas abaixo sao as mesmas consistencias no Apontamento de despesas ...      
//		cContrato := GavRecAssu(&(cReadCpo),M->FTJ_DATA,"FSB_CONTRA")[2]
//		cContrato := GavRecAssu(cBCS_TCASO, M->FTJ_DATA,"FSB_CONTRA")[2]
//	
//		If ! ( GavStatAss(cContrato,&(cReadCpo),M->FTJ_DATA)[1] $ cStatus) //Verifica se o assunto permite o apontamento de despesas
//		If ! ( GavStatAss(cContrato,cBCS_TCASO, M->FTJ_DATA)[1] $ cStatus) //Verifica se o assunto permite o apontamento de despesas
//	
//			cMensagem := STR0019 // "Assunto nao aceita apontamento de despesas nesta data."
//				
//		Else
//	
//			//Retorna o contrato valido na vigencia
//			nRecnoFSC := GavContrato( cContrato , M->FTJ_DATA )
//				
//			If nRecnoFSC == 0
//			
//				cMensagem := STR0054 // "Data do apontamento fora da vigência do contrato."
//			
//			Else                   
//				
//				FSC->( dbGoto( nRecnoFSC ) )
//				
//			EndIf
//			
//			If Empty(cMensagem) .And. FSC->FSC_MOEDA != "1"
//			
//				If !SM2->(dbSeek(M->FTJ_DATA))
//			
//					cMensagem := STR0050 // "Cotacao da Moeda não cadastrada para esta data"
//			
//				ElseIf SM2->&("M2_MOEDA"+FSC->FSC_MOEDA) == 0 // Moeda com valor nulo
//			
//					cMensagem := STR0051 // "Cotacao da Moeda está nula para esta data"
//			
//				EndIf
//			
//			EndIf
//			
//		EndIf
//			
//		If Empty(cMensagem)
//	
//			If (lRet := GavPermApt(M->FTJ_TIMEK,cContrato,&(cReadCpo), M->FTJ_DATA,"2"))
//			If (lRet := GavPermApt(M->FTJ_TIMEK,cContrato,cBCS_TCASO,  M->FTJ_DATA,"2"))
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Funcao que recalcula o percentual                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
//				GVM002RecPer(&cReadCpo ,oGetFSI:aCols[nLinha,nPosTipoD], oGetFSI:aCols[nLinha,nPosVlr],oGetFSI:oBrowse:nAt)
//				GVM002RecPer(cBCS_TCASO,oGetRat:aCols[nLinha,nPosTipoD],oGetRat:aCols[nLinha,nPosVlr],oGetRat:oBrowse:nAt)
//
//				oGetRat:oBrowse:ColPos:=oGetRat:oBrowse:ColPos + 1
				//	oGetRat:oBrowse:ColPos:SetFocus() - nao eh necessario usar como FOCUS - integracao
//					
//			EndIf
//
//		EndIf
		
EndCase

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVM020RecVºAutor  ³Alexandre B. Silva  º Data ³ 11/08/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que recalcula os valores do sistema.                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GVM020Rat                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM020RecVal(nValCpo)

Local lRet 		:= .T.  									//Retorno da Funcao
Local nPosPerc 	:= GDFieldPos("FSI_PERCEN",aHeaderRat)		//Posicao de percentual
Local nPosVlr 	:= GDFieldPos("FSI_VLRORI",aHeaderRat)		//Posicao dos valores
Local nLoop    	:= 0										//Var Auxiliar
Local nLenCols 	:= Len( oGetRat:aCols )						//Len do aCols
Local nDifValor	:= 0										//Var que acumula a diferenca dos valores

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Percorre todos os itens do sistema.                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
For nLoop := 1 to nLenCols

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe registro deletado.                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If ! aTail( oGetRat:aCols[nLoop] )
		oGetRat:aCols[nLoop,nPosVlr] := NoRound(nTotARat * oGetRat:aCols[nLoop,nPosPerc] / 100 , 2, @nDifValor)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso a diferenca seja maior que 1 centavo, arredonda         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		If nDifValor >= 0.01
			oGetRat:aCols[nLoop,nPosVlr] += 0.01
			nDifValor -= 0.01
		EndIf
	EndIf
Next nLoop

Return lRet     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVM020RecPºAutor  ³Alexandre B. Silva  º Data ³ 11/08/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que recalcula os percentuais do sistema.            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GVM020Rat                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM020RecPer(nValCpo)

Local lRet 		:= .T.  //Retorno da Funcao
Local nPosPerc	:= GDFieldPos("FSI_PERCEN",aHeaderRat)
Local nPosVlr 	:= GDFieldPos("FSI_VLRORI",aHeaderRat)
Local nLoop     := 0
Local nLenCols	:= Len( oGetRat:aCols )
Local nDifPerc	:= 0

For nLoop := 1 to nLenCols

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe registro deletado.                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If ! aTail( oGetRat:aCols[nLoop] )
		oGetRat:aCols[nLoop,nPosPerc] := NoRound( oGetRat:aCols[nLoop,nPosVlr] / nTotARat * 100, 2, @nDifPerc)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso a diferenca seja maior que 1 centavo, arredonda         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		If nDifPerc >= 0.01
			oGetRat:aCols[nLoop,nPosPerc] += 0.01
			nDifPerc -= 0.01
		EndIf
	EndIf
Next nLoop

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM020TATU | Autor ³ Alexandre B. Silva  ³ Data ³11/08/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para atualizar os valores totalizadores             ³±±
±±³          ³ do rateio                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM020TATU(oTotRat, oPercRat)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GVM020Rat                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                      
Function GVM020TAtu(nTotRat, oTotRat, nPercRat, oPercRat)

Local nPosPerc	:= GDFieldPos("FSI_PERCEN",aHeaderRat)
Local nPosTot	:= GDFieldPos("FSI_VLRORI",aHeaderRat)
Local nPosLoja	:= GDFieldPos("FSI_LOJA",aHeaderRat)
// Linha atual. Se o browser estiver posicionado alem do acols (voltando de linha em branco), pega ultimo registro
Local nLin		:= If(oGetRat:oBrowse:nAt > Len(oGetRat:aCols), Len(oGetRat:aCols),oGetRat:oBrowse:nAt)

Local nPosCli	:= iif( cSISJURI = "1",;
						GDFieldPos("FSI_SJCLIE",aHeaderRat),;
						GDFieldPos("FSI_CODCLI",aHeaderRat) )
nPercRat		:= 0.00
nTotRat			:= 0.00


aEval ( oGetRat:aCols, { | _aLinCol, _nLinCol | If(!aTail(_aLinCol), ;
						(nPercRat += _aLinCol[nPosPerc], nTotRat += _aLinCol[nPosTot]), ;
							Nil) } )
If nPosCli > 0

	cCliDesp  := oGetRat:aCols[nLin][nPosCli]
	cLojaDesp := oGetRat:aCols[nLin][nPosLoja] 	
Else

	cCliDesp := ""
	cLojaDesp:= ""	
	
EndIf

oPercRat:Refresh()
oTotRat:Refresh()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ValidSX1  ³ Autor ³ Adilson Gomes       ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina para criar o grupo de pergunta no SX1.               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidSX1(cGrpPerg)
Local aArea    := GetArea()
Local aPergs   := {}
Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}
Local cKey     := ""

aAdd(aPergs,{STR0044,STR0044,STR0044,"mv_ch1","C",08,0,0,"G",'ExistCpo("FSA")',"mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","FSA",""}) //"Cód. do Timekeeper ?     "###"Cód. do Timekeeper ?     "###"Cód. do Timekeeper ?     "
aAdd(aPergs,{STR0045,STR0046,STR0046,"mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Da data de emissão ?     "###"Da data de emissao ?     "###"Da data de emissao ?     "
aAdd(aPergs,{STR0047,STR0048,STR0048,"mv_ch3","D",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Até a data de emissão ?  "###"Ate a data de emissão ?  "###"Ate a data de emissão ?  "
AjustaSx1(cGrpPerg,aPergs)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona Help no grupo de perguntas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHelpPor:={}
aHelpEng:={}
aHelpSpa:={}
cKey := "P."+AllTrim(cGrpPerg)+"01."
aAdd(aHelpPor,'Informe o código do timekeeper a ser')
aAdd(aHelpPor,'considerado na seleção dos registros.')
aAdd(aHelpPor,'Botão STR0049 disponível') //"Cad. de Timekeeper"
aAdd(aHelpPor,'para realizar consultas a datas.')
PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)

aHelpPor:={}
aHelpEng:={}
aHelpSpa:={}
cKey := "P."+AllTrim(cGrpPerg)+"02."
aAdd(aHelpPor,'Informe a data inicial do intervalo de')
aAdd(aHelpPor,'datas de emissão dos adiantamentos')
aAdd(aHelpPor,'a serem consideradas na seleção dos')
aAdd(aHelpPor,'registros. Botão STR0050 disponível') //"Calendário"
aAdd(aHelpPor,'para realizar consultas a datas.')
PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)

aHelpPor:={}
aHelpEng:={}
aHelpSpa:={}
cKey := "P."+AllTrim(cGrpPerg)+"03."
aAdd(aHelpPor,'Informe a data final do intervalo de')
aAdd(aHelpPor,'datas de emissão dos adiantamentos')
aAdd(aHelpPor,'a serem consideradas na seleção dos')
aAdd(aHelpPor,'registros. Botão STR0050 disponível') //"Calendário"
aAdd(aHelpPor,'para realizar consultas a datas.')
PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)

RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gvm020SelPst³ Autor ³ Adilson Gomes     ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina para selecao dos adto atraves de markbrowse.         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Gvm020SelPst(cCodTmk,dDtInic,dDtFinal,cCodCx)
Local aCpsDesc	:= {}
Local aGetArea	:= GetArea()
Local aRetFun	:= {}
Local bOK		:= {|| nOpca:=1, oDlg1:End()}
Local bCancel	:= {|| nOpca:=2, oDlg1:End()}
Local cArqTmp	:= ""
Local cCodTmkep	:= " "
Local lInverte	:= .f.
Local cMarca	:= GetMark()
Local oMeter	:= nil
Local oText		:= nil
Local oDlg		:= nil
Local oValor	:= nil
Local oQtdTit	:= nil
Local oValorBx	:= nil
Local oDlg1		:= nil
Local oVlrTot	:= nil
Local nOpca		:= 0
Local nTimeOut	:= SuperGetMv("MV_FATOUT",,900)*1000 // Estabelece 15 minutos
Local nQtdTit	:= 0
Local nVlrSel	:= 0
Local nVlrTot	:= 0
Local nRegZero	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Descrição dos campos da tabela TMP1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCpsDesc:={}
aAdd(aCpsDesc,{"RB_OK"		,"", "OK"		, "@!"})
aAdd(aCpsDesc,{"RB_NUM"		,"", STR0051	, "@!"}) //"Número"
aAdd(aCpsDesc,{"RB_DTEMIS"	,"", STR0052	, "@D"}) //"Dt. Emissão"
aAdd(aCpsDesc,{"RB_SLDADT"	,"", STR0053	, "@E 9999,999,999.99"}) //"Saldo Adto."
aAdd(aCpsDesc,{"RB_VALOR"	,"", STR0054	, "@E 9999,999,999.99"}) //"Valor Adto."
aAdd(aCpsDesc,{"RB_HISTOR"	,"", STR0055	, "@!"}) //"Historico"

FSA->( dbSetOrder(1) )
FSA->( dbSeek(xFilial("FSA")+cCodTmk) )
cCodTmkep := AllTrim(FSA->FSA_CODIGO)+" - "+AllTrim(FSA->FSA_NOME)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao da tela de seleção dos titulos para baixa parcial³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg1 TITLE STR0015 From 9,0 To 28,80 OF oMainWnd //"Adiantamento"
oTimer:= TTimer():New(nTimeOut,{|| oDlg1:End() },oDlg1)
oTimer:Activate()

@ 01.0,00.3	To 3.10,17 OF oDlg1
@ 01.6,00.8	SAY STR0056										FONT oDlg1:oFont //"Beneficiário:"
@ 02.4,00.8	Say cCodTmkep											FONT oDlg1:oFont COLOR CLR_HBLUE
@ 01.0,17	To 3.10,39 OF oDlg1
@ 01.6,18	Say STR0057									FONT oDlg1:oFont //"Total em Adto."
@ 01.6,25	Say STR0058									FONT oDlg1:oFont //"Valor Selecionado"
@ 01.6,34	Say STR0059 										FONT oDlg1:oFont //"Tít. Selec."
@ 02.4,19	Say oVlrTot  VAR nVlrTot Picture "@E 999,999,999.99" 	FONT oDlg1:oFont
@ 02.4,27	Say oValor   VAR nVlrSel Picture "@E 999,999,999.99" 	FONT oDlg1:oFont COLOR CLR_HBLUE
@ 02.4,35.5	Say oQtdTit  VAR nQtdTit Picture "9999" 			 	FONT oDlg1:oFont SIZE 20,11

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgMeter({|	oMeter, oText, oDlg1,;
			lEnd | Gvm020Trb(oMeter,oText,oDlg,lEnd,cMarca,oValor,oQtdTit,@cArqTmp,cCodTmk,;
							 dDtInic,dDtFinal,cCodCx,@nVlrSel,@nQtdTit,@nRegZero)},;
							 STR0060,STR0015) //"Criando Arquivo Temporário..."###"Adiantamento"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao ira continuar se nao houver registro para o tmk informado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if nRegZero == 0
	msgStop(STR0061,STR0062) //"Não há registro com os parâmetros informados"###"Atenção"
endif

TMP1->( dbGotop() )
oMark:=MsSelect():New("TMP1","RB_OK","!RB_VALOR",aCpsDesc,@lInverte,@cMarca,{45,2,143,313})
oMark:bMark := { || Gvm020Exib(@nVlrSel,@nQtdTit,cMarca,oValor,oQtdTit)}
oMark:oBrowse:lhasMark := .t.
oMark:oBrowse:lCanAllmark := .t.
oMark:oBrowse:bAllMark := { || Gvm020Inv(cMarca,oValor,oQtdTit,@nVlrSel,@nQtdTit)}

nVlrTot := nVlrSel

ACTIVATE MSDIALOG oDlg1 CENTER ON INIT EnchoiceBar(oDlg1,bOK,bCancel) VALID (oTimer:End(),Gvm020VldMk(nVlrSel))

If nOpca==1 //OK

	TMP1->( dbGotop() )
	Do While TMP1->( !EOF() )
		if TMP1->RB_OK == cMarca
			aAdd(aRetFun, {TMP1->RB_NUM, TMP1->RB_SLDADT} )
		endif
	
		TMP1->( dbSkip() )
	EndDo
Endif

TMP1->(dbCloseArea())
fErase(cArqTmp+GetDBExtension())
RestArea( aGetArea )
Return aRetFun

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gvm020Trb ³ Autor ³ Adilson Gomes       ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina para criar a tabela temporaria para o markbrowse     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Gvm020Trb(oMeter,oText,oDlg,lEnd,cMarca,oValor,oQtdTit,cArqTmp,cCodTmk,dDtInic,dDtFinal,cCodCx,nVlrSel,nQtdTit,nRegZero)
Local aCampos	:= {}
Local nMeter	:= 1
Local nCntReg	:= 0
Local aGetArea	:= GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do arquivo temporário³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aCampos,{"RB_OK"		,"C", 02, 00})
aAdd(aCampos,{"RB_NUM"		,"C", 08, 00})
aAdd(aCampos,{"RB_DTEMIS"	,"D", 08, 00})
aAdd(aCampos,{"RB_SLDADT"	,"N", 17, 02})
aAdd(aCampos,{"RB_VALOR"	,"N", 17, 02})
aAdd(aCampos,{"RB_HISTOR"	,"C", 30, 00})

cArqTmp := CriaTrab(aCampos, .T.)
dbUseArea(.T.,,cArqTmp,"TMP1",.F.,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³rotina para seleção de registro no tabela de adiantamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Gvm020Qry(cCodTmk,cCodCX,dtos(dDtInic),dtos(dDtFinal),@nCntReg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se ha registro, sera usado na chamada principal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nRegZero := nCntReg

oMeter:SetTotal(nCntReg)
oMeter:Set(0)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizacao do do arquivo temporário³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TTFT->( dbGotop() )
Do While TTFT->(!EOF())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inclusão do registro no arquivo TMP1³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("TMP1",.t.)
	TMP1->RB_OK		:= cMarca
	TMP1->RB_NUM	:= TTFT->FTF_NUM
	TMP1->RB_DTEMIS	:= stod(TTFT->FTF_DTEMIS)
	TMP1->RB_SLDADT	:= TTFT->FTF_SLDADT
	TMP1->RB_VALOR	:= TTFT->FTF_VALOR
	TMP1->RB_HISTOR	:= TTFT->FTF_HISTOR
	MsUnLock()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o registro foi selecionado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(TMP1->RB_OK)
		nVlrSel += TMP1->RB_SLDADT
		nQtdTit++
	EndIf

	TTFT->( dbSkip() )
	nMeter++
	oMeter:Set(nMeter)
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fecha area de trabalho criada atraves de query³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TTFT->( dbCloseArea() )
RestArea( aGetArea )

oValor:Refresh()
oQtdTit:Refresh()
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gvm020Exib³ Autor ³ Adilson Gomes       ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina para exibir os totais dos itens selecionados.        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Gvm020Exib(nVlrSel,nQtdTit,cMarca,oValor,oQtdTit)

If (IsMark("RB_OK",ThisMark(),ThisInv()))
	nVlrSel += TMP1->RB_SLDADT
	nQtdTit++
Else
	nVlrSel -= TMP1->RB_SLDADT
	nQtdTit--
	nQtdTit:= Iif(nQtdTit<0,0,nQtdTit)
EndIF

oValor:Refresh()
oQtdTit:Refresh()
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gvm020Inv ³ Autor ³ Adilson Gomes       ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina pata inverter a marcação existente, marca ou desmarca³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Gvm020Inv(cMarca,oValor,oQtdTit,nVlrSel,nQtdTit)
Local nRegTMP := TMP1->(Recno())

TMP1->( dbGotop() )
Do While TMP1->(!Eof())
	RecLock("TMP1")
	If TMP1->RB_OK == cMarca
		TMP1->RB_OK := "  "
		nVlrSel -= TMP1->RB_SLDADT
		nQtdTit--
	Else
		TMP1->RB_OK := cMarca
		nVlrSel += TMP1->RB_SLDADT
		nQtdTit++
	Endif
	MsUnlock()
	TMP1->( dbSkip() )
EndDo

TMP1->( dbGoto(nRegTMP) )

oValor:Refresh()
oQtdTit:Refresh()
oMark:oBrowse:Refresh(.t.)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gvm020VldMk³ Autor ³ Adilson Gomes      ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para validar a tela de markbrowse TudoOk            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Gvm020VldMk(nVlrSel)
Local lRetFun := .t.
Local cTxHelp := ""

if nVlrSel == 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³String usada na função help()³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTxHelp := STR0063+CHR(13)+CHR(10) //"Nenhum adiantamento foi selecionado."
	cTxHelp += STR0064 //"É obrigatório a seleção do adiantamento."

	Help(" ",1,"NVAZIO","Gm020MkOK",cTxHelp,1,0)
	lRetFun := .f.
endif

Return lRetFun

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gvm020Qry   ³ Autor ³ Adilson Gomes     ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para selecionar os registros na tabela FTF          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Gvm020Qry(cCodTmk, cCodCX, cDtInic, cDtFinal,nCntReg)
Local cQuery	:= ""
Local cOrdQy	:= ""
Local aGetArea	:= GetArea()
Local aGetFTF	:= FTF->( GetArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleção dos registros na tabela de adiantamento atraves de query³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "select * from "+RetSqlName("FTF")
cQuery += " where FTF_FILIAL = '"+xFilial("FTF")+"'"
cQuery += " and FTF_TIPO = '01'"
cQuery += " and FTF_CODCX = '"+cCodCX+"'"
cQuery += " and FTF_TIMEK = '"+cCodTmk+"'"
cQuery += " and FTF_DTEMIS between '"+cDtInic+"' and '"+cDtFinal+"'"
cQuery += " and FTF_SLDADT != 0"
cQuery += " and D_E_L_E_T_ = ' '"
cQuery := ChangeQuery(cQuery)
cOrdQy := " ORDER BY FTF_FILIAL, FTF_CODCX, FTF_TIMEK, FTF_DTEMIS"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se esta area esta em uso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if Select("TTFT") > 0
	TTFT->( dbCloseArea() )
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Area de trabalho para os adiantamentos em aberto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea( .t., "TOPCONN", TCGenQry(,,cQuery), "TTFT", .f., .t. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se esta area esta em uso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if Select("CNTTMP1") > 0
	CNTTMP1->( dbCloseArea() )
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Area de trabalho para contagem dos registros selecionados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea( .t., "TOPCONN", TCGenQry(,,"SELECT COUNT(*) T_RECNO FROM ("+cQuery+") CONTREC"), "CNTTMP1", .f., .t. )
nCntReg := CNTTMP1->T_RECNO
CNTTMP1->( dbCloseArea() )

RestArea( aGetFTF )
RestArea( aGetArea )
return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gvm020Grv   ³ Autor ³ Alexandre B. Silva³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gravação dos lançamentos do caixinha                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM020Grv(cCodLanFTE,nOpc,cCodTmkep)

Local cSeqLanFTE:= "000" 			// Sequência de lançamentos
Local cCodGrupo	:= "" 				// Código para grupo de despesas
Local cCodDocDes:= "" 				// Código para documento de despesas
Local nLoop		:= 0 				// Variável de controle de loop
Local nLenCol	:= Len(aCols) 		// Tamanho do array de lançamentos
Local nLenRat	:= Len(aRateio) 	// Tamanho do array de rateios
Local nPosDel	:= If(nOpc!=5,Len(aRateio[1]) - 1,0) // Posição do flag de deletado no array de rateios
Local dDataEmi	:= CtoD("  /  /  ") // Data do lançamento
Local nValorDoc	:= 0.00 			// Valor do lançamento (documento)
Local cTimek	:= ""  				// Código do timekeeper
Local nItemRat	:= 0 				// Variável de controle para array de rateios
Local cAssunto	:= "" 				// Código do assunto
Local aDespVal	:= {} 				// Array que receberá o retorno da função de valorização de despesas
Local nTamChave	:= TamSX3("FTJ_CHAVE")[1] // Tamanho da chave do FTJ
Local aRecFSI	:= {} 				// Array de recnos do FSI para rotina de exclusão

// Variaveis para contabilizacao
Local nHdlPrv	:= 0				// Handle para o arquivo
Local cLoteFat	:= ""				// Numero do Lote para contabilizacao
Local cArqFat	:= ""				// Nome do arquivo a ser criado
Local nTotalCTB	:= 0.00				// Acumulador, com o valor total a ser contabilizado
Local aFlagCTB	:= {}				// Parametro a ser enviado para a funcao GVM002LC e cA100Incl
Local lUsaFlag	:= GetNewPar("MV_CTBFLAG",.F.) .And. CtbInUse() // Utiliza flag contabil

DEFAULT cCodTmkep := ""				// Codigo do TimeKeeper

Begin Transaction

	If nOpc != 5 // Inclusão de prestação de contas ou lançamento de despesas

		// Seleciona índices a serem utilizados

		FSD->( dbSetOrder(1) )
		FSB->( dbSetOrder(1) )
		FSA->( dbSetOrder(1) )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Geração do grupo de despesas (FTI)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		cCodGrupo := GetSXENum("FTI","FTI_CODIGO") // Recebe código para novo grupo de despesas
		
		FTI->(RecLock("FTI",.T.))
	   
		FTI->FTI_FILIAL := xFilial("FTI")
		FTI->FTI_CODIGO := cCodGrupo
		FTI->FTI_STATUS := "3" // Liberado para faturamento
		FTI->FTI_DTABER := dDataBase
		FTI->FTI_CODUSU := __cUserID
		FTI->FTI_DTENCE := dDataBase
		FTI->FTI_ULTDAT := dDataBase
		FTI->FTI_ROTCHV := "2" // Caixinha
		
		FTI->(MsUnlock())
		
		FTI->(FKCommit())

		For nLoop := 1 to nLenCol // Percorre lançamentos
	
			If !aTail(aCols[nLoop]) // Linha não deletada ?
			
				dDataEmi		:= GDFieldGet("FTE_DTEMIS",nLoop) 	// Data de emissão
				nValorDoc	:= GDFieldGet("FTE_VALOR",nLoop) 	// Valor do documento
				cTimek		:= If(!Empty(cCodTmkep),cCodTmkep,GDFieldGet("FTE_TIMEK",nLoop)) // Código do Timekeeper
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Posicionamento das tabelas          )³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				           
				FSA->(DbSeek(xFilial("FSA")+cTimek)) // Posiciona tabela de timekeepers
							
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Geração do documento de despesa (FTJ)³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				cCodDocDes := GetSXENum("FTJ","FTJ_CODIGO") // Recebe código para novo documento de despesa
				cSeqLanFTE := Soma1(cSeqLanFTE,3) // Incrementa sequencia de lançamento para chave do doc. de despesa
	
				FTJ->(RecLock("FTJ",.T.))				
				FTJ->FTJ_FILIAL	:= xFilial("FTJ")
				FTJ->FTJ_REFER	:= cCodGrupo
				FTJ->FTJ_CODIGO	:= cCodDocDes
				FTJ->FTJ_DATA	:= dDataEmi
				FTJ->FTJ_DATDIG	:= dDataBase
				FTJ->FTJ_TIPDOC	:= "1" // Requisição
				FTJ->FTJ_TIMEK	:= cTimek
				FTJ->FTJ_FORNEC	:= GDFieldGet("FTE_CODFOR",nLoop)
				FTJ->FTJ_LOJA	:= GDFieldGet("FTE_LJFOR",nLoop)
				FTJ->FTJ_NFISC	:= GDFieldGet("FTE_NRDTO",nLoop)
				FTJ->FTJ_VLCPAG	:= nValorDoc
				FTJ->FTJ_ROTCHV	:= "2" // Caixinha
				FTJ->FTJ_CHAVE	:= cCodLanFTE+cSeqLanFTE
				FTJ->FTJ_MOEDA	:= "1"
	
				FTJ->(MsUnlock())
				
				FTJ->(FKCommit())

				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Contabilizacao Online³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lOnLineLC
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³  Posiciona numero do lote para lancamentos do fatur. ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cLoteFat := "008820" //If(SX5->(DbSeek(cFilial+"09FAT")),Trim(X5Descri()),"FAT ")

					If (nHdlPrv := HeadProva(cLoteFat,"GAVM020",Subs(cUsuario,7,6),@cArqFat)) <= 0

						HELP(" ",1,"HDLNAOGERA")
	
					EndIf
				
				EndIf				   
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Geração dos apontamentos de dsp.(FSI)³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
				nItemRat := aScan(aRateio, { | _aRat | aTail(_aRat) == nLoop } ) // Posiciona array de rateio
				
				While nItemRat <= nLenRat .and. aTail(aRateio[nItemRat]) == nLoop // Percorre array de rateios do lançamento
				
					If !aRateio[nItemRat][nPosDel] // Linha não deletada
				
						// cAssunto := GDFieldGet("FSI_ASSUNT",nItemRat,,aHeaderRat,aRateio) // Código do assunto
						if cSISJURI = "1"
							cBCS_CASO	:= GDFieldGet("FSI_SJCASO",nItemRat,,aHeaderRat,aRateio)
                            cBCS_CLIE	:= GDFieldGet("FSI_SJCLIE", nItemRat,,aHeaderRat,aRateio)
							cAssunto	:= strzero(val(cBCS_CLIE),5) + "-" + strzero(val(cBCS_CASO),5) 
						Else 
							cAssunto :=	GDFieldGet("FSI_ASSUNT",nItemRat,,aHeaderRat,aRateio)
                        Endif

						dDataEmi := If(GDFieldPos("FSI_DATA",aHeaderRat)>0,;
												GDFieldGet("FSI_DATA",nItemRat,,aHeaderRat,aRateio),;
												dDataEmi)
						
						FSB->(DbGoTo(GavRecAssu(cAssunto,dDataEmi)[1])) // Posiciona tabela de assuntos
	
						FSI->(RecLock("FSI",.T.))
						
						FSI->FSI_FILIAL := xFilial("FSI")
						FSI->FSI_REFER	:= cCodGrupo
						FSI->FSI_CODDOC	:= cCodDocDes
						FSI->FSI_CONTRA	:= FSB->FSB_CONTRA
						FSI->FSI_ASSUNT	:= FSB->FSB_CODIGO
						FSI->FSI_CODCLI	:= FSB->FSB_CODCLI
						FSI->FSI_LOJA	:= FSB->FSB_LOJA
						FSI->FSI_IDIORI	:= FSB->FSB_LINGUA
						FSI->FSI_DATA	:= dDataEmi
						FSI->FSI_TIPOD	:= GDFieldGet("FSI_TIPOD",nItemRat,,aHeaderRat,aRateio)
						FSI->FSI_LOCALI	:= GDFieldGet("FSI_LOCALI",nItemRat,,aHeaderRat,aRateio)
						FSI->FSI_DATDIG	:= dDataBase
						FSI->FSI_TIMEK	:= cTimek
						FSI->FSI_PERCEN	:= GDFieldGet("FSI_PERCEN",nItemRat,,aHeaderRat,aRateio)
						FSI->FSI_VLRORI	:= GDFieldGet("FSI_VLRORI",nItemRat,,aHeaderRat,aRateio)
						FSI->FSI_FFATU	:= "2"
						FSI->FSI_STATUS	:= "1"
						FSI->FSI_ORIGEM	:= "GAVM020"
						FSI->FSI_CCUSTO	:= GDFieldGet("FSI_CCUSTO",nItemRat,,aHeaderRat,aRateio)
						FSI->FSI_APPRIM	:= "2"

						if cSISJURI = "1"
							FSI->FSI_SJCASO	:= cBCS_CASO
							FSI->FSI_SJCLIE	:= cBCS_CLIE
		                endif				

 						aDespVal	:= GavVluDesp(	FSI->FSI_ASSUNT,FSI->FSI_TIPOD,;
														FSI->FSI_VLRORI,dDataEmi)

						FSI->FSI_QUANT	 := aDespVal[1]
						FSI->FSI_SALDO	 := FSI->FSI_QUANT				
						FSI->FSI_VLRUNI := aDespVal[2]
						FSI->FSI_VLUREA := aDespVal[3]
						FSI->FSI_MOEDA  := aDespVal[4]
	
						// Trata campos MEMO virtuais   
	
						If GDFieldPos("FSI_NARRAT",aHeaderRat) > 0

							MSMM(Nil,TamSX3("FSI_NARRAT")[1],,GDFieldGet("FSI_NARRAT",nItemRat,,aHeaderRat,aRateio),;
											1,,,"FSI","FSI_CODRAT","FTZ")
										
						EndIf

						FSI->(MsUnlock())
						
						aAdd(aRecFSI,FSI->(Recno()))
						
					EndIf
	
					nItemRat++
				
				EndDo
	         
				If lOnLineLC
					nTotalCTB += GVM002LC( FTJ->( RecNo() ) , nOpc,  nHdlPrv, cLoteFat, "GAVM020",lUsaFlag,aFlagCTB)
				EndIf
				
			EndIf

		Next nLoop
		
		If nTotalCTB > 0 .And. lOnLineLC

			RodaProva(nHdlPrv,nTotalCTB)
			cA100Incl(cArqFat,nHdlPrv,nOpc,cLoteFat,lMostraLC,lAglutLC,,,,aFlagCTB)
			nTotalCTB := 0
			
		EndIf
		
	Else // Exclusão
	
		// Seleciona índices a serem utilizados

		FTI->(DbOrderNickName("FTI_CODIGO"))
		FTJ->(DbOrderNickName("FTJ_CHAVE"))
		FSI->(DbOrderNickName("FSI_CODDOC"))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Contabilizacao Online³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lOnLineLC
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³  Posiciona numero do lote para lancamentos do fatur. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cLoteFat := "008820" //If(SX5->(DbSeek(cFilial+"09FAT")),Trim(X5Descri()),"FAT ")

			If (nHdlPrv := HeadProva(cLoteFat,"GAVM020",Subs(cUsuario,7,6),@cArqFat)) <= 0

				HELP(" ",1,"HDLNAOGERA")
					
			Else

					nTotalCTB := GVM002LC( FTJ->( RecNo() ) , nOpc,  nHdlPrv, cLoteFat, "GAVM020",lUsaFlag,aFlagCTB)
					RodaProva(nHdlPrv,nTotalCTB)
					cA100Incl(cArqFat,nHdlPrv,nOpc,cLoteFat,lMostraLC,lAglutLC,,,,aFlagCTB)
					nTotalCTB := 0

				EndIf
				
			EndIf				   


		For nLoop := 1 to nLenCol // Percorre lançamentos
		
			cSeqLanFTE := Soma1(cSeqLanFTE,3) // Calcula sequencia do lançamento para chave do FTJ
			
			FTJ->(DbSeek(xFilial("FTJ")+Padr(cCodLanFTE+cSeqLanFTE,nTamChave," "))) // Posiciona FTJ
			
			FSI->(DbSeek(xFilial("FSI")+FTJ->FTJ_CODIGO)) // Posiciona FSI
			
			While !FSI->(Eof()) .and. FSI->FSI_FILIAL+FSI->FSI_CODDOC == xFilial("FSI")+FTJ->FTJ_CODIGO
			
				aAdd(aRecFSI,FSI->(Recno())) // Alimenta array com recnos para exclusão
			
				FSI->(DbSkip())
				
			EndDo
			
			aEval(aRecFSI, { | _aRec | GavDelApo("FSI",_aRec, .T.) } )

/*			aEval(aRecFSI,{ | _nRec |	FSI->(DbGoTo(_nRec)), ; // Posiciona FSI
												FSI->(RecLock("FSI",.F.)),; // Bloqueia registro
												FSI->(DbDelete()),; // Deleta registro
												FSI->(MsUnlock()) } )// Desbloqueia registro
												
			*/

			cCodGrupo := FTJ->FTJ_REFER // Guarda referencia do grupo de despesas

			FTJ->(RecLock("FTJ",.F.))	// Bloqueia registro para exclusão
			FTJ->(DbDelete()) 			// Exclui registro
			FTJ->(MsUnlock()) 			// Desbloqueia registro
	
		Next nLoop
		
		FTI->(DbSeek(xFilial("FTI")+cCodGrupo)) // Posiciona registro de grupo de despesas
		FTI->(RecLock("FTI",.F.)) // Bloqueia registro
		FTI->(DbDelete()) // Exlcui registro
		FTI->(MsUnlock()) // Desbloqueia registro

	EndIf

End Transaction

// Rateio de apontamentos
If nOpc != 5 

	aEval(aRecFSI,{ | _nRec | GavRatApon(_nRec,,.T.,,'FSI') } )
	
EndIf

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gvm020GrvPst³ Autor ³ Adilson Gomes     ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para gravacao do registro na tabela FTE.            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Gvm020GrvPst(aCodAdtSel,cCodLanc,cCodCX,cCodTmk,nValTit)
Local aGetArea		:= GetArea()
Local aGetFTF		:= FTF->( GetArea() )
Local cItemPst		:= "000"
Local nLoop			:= 0
Local nLoop1		:= 0
Local nFldPos		:= 0
Local nTamItem		:= TamSX3("FTE_ITEM")[1]
Local nPosVlr		:= aScan(aHeader, {|x| AllTrim(x[2])=="FTE_VALOR" } )
Local nVlrPst		:= 0
Local nSldAdt		:= 0
Local nRecFTF		:= 0
Local nVlAdtBs		:= nSldOrig
Local nVlAdtAt		:= 0
Local nVlDesAt		:= 0
Local nSaveSX8		:= GetSX8Len()
Local nOpcTit		:= 0																				// Nr. da Opcao ao se pressionar o botao do obj. oTit (1=Ok, 2=Cancelar)
Local lOk			:= .F.																			// Flag usado na validacao do titulo a ser gerado no SE2
Local cNumTit		:= ""																				// Numero do titulo a ser gerado no contas a pagar
Local cParcela		:= SuperGetMV("MV_1DUP",,"A")												// Parcela para o titulo a ser gerado
Local cHistTit		:= SuperGetMV("MV_GVM020B",,STR0098)					// Historico para aporte ref. a reembolso pelo financeiro//"REP.SALDO P.CONT."
Local cPrefixo		:= SuperGetMV("MV_GVM020C",,Space(TamSx3("E2_PREFIXO")[1]))	//	Prefixo para o titulo quando reembolso pelo financeiro
Local cTipo			:= SuperGetMV("MV_GVM020E",,"DH " )										// Tipo para o titulo quando reembolso pelo financeiro
Local cFornec		:= SuperGetMV("MV_GVM020G",,Space(TamSx3("E2_FORNECE")[1]))	// Fornecedor para o titulo quando reembolso pelo financeiro
Local cLojaFor		:= SuperGetMV("MV_GVM020H",,Space(TamSx3("E2_LOJA")[1]))		// Loja do Fornecedor para o titulo quando reembolso pelo financeiro
Local dVencto		:= SuperGetMV("MV_GVM020I",,dDataBase)									// Data de Vencimento para o titulo quando reembolso pelo financeiro
Local cNatureza		:= SuperGetMV("MV_GVM020J",,"")											// Natureza para o titulo quando reembolso pelo financeiro
Local cHistSE2		:=	SuperGetMV("MV_GVM020K",,STR0099)					// Historico para titulo gerado no contas a pagar//"REEMB.PREST.CONTAS"
Local cPicFornec	:= PesqPict("SE2","E2_FORNECE")											// Picture para o fornecedor
Local cPicLojaFor	:= PesqPict("SE2","E2_LOJA")												// Picture para a loja do fornecedor
Local cFilSE2		:= ""																				// Filial para o SE2
Local cChaveSE2		:= ""																				// Chave do SE2, gravado na tabela FTE, para localizacao do titulo gerado
Local aAreaSA2		:=	{}																				// Guarda a area atual da tabela SA2 - Fornecedores
Local aDadSE2		:=	{}																				// Array com os dados para geracao do titulo via msExecAuto
Local oTit																								// Objeto tela para insercao dos dados do titulo a ser gerado

Default nValTit	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso o usuario tenha escolhido gerar o titulo pelo Contas a Pagar,³
//³apresenta a tela para informacao dos dados do titulo              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nValTit <> 0 .And. nSldDesp > 0

	//Alimenta com a filial da tabela SE2
	cFilSE2 := xFilial("SE2")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Apresenta perguntas ao usuario, para a geracao do titu-³
	//³lo no Contas a Pagar.                                  ³
	//³Obs.: o "while" abaixo e' necessario para que o usuario³
	//³nao feche a tela pressionando ESC.                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   While Empty(cTipo) .Or. Empty(cFornec) .Or. Empty(cLojaFor) .Or. Empty(dVencto) .Or. !lOk

		If cNumTit == ""
			cNumTit := GetSx8Num("SE2","E2_NUM")
		EndIf

		Define msDialog oTit Title STR0073 From 000,000 To 250,250 Pixel Style DS_MODALFRAME Status //"Dados do título a ser gerado"
		@ 105,065 Button ( STR0088 )	Action ( oTit:End() , nOpcTit := 2 )	Size 40,15	Pixel Of oTit // "Cancelar"
		@ 005,015 Say STR0074 + Transform(nSldDesp,"@E 9999,999,999.99") Pixel Of oTit //"Valor do título:"
		@ 020,015 Say STR0076 	Pixel Of oTit // "Nr.Título"
		@ 033,015 Say STR0077	Pixel Of oTit // "Tipo"
		@ 046,015 Say STR0075 	Pixel Of oTit // "Prefixo"
		@ 059,015 Say STR0078	Pixel Of oTit // "Fornecedor"
		@ 072,015 Say STR0079	Pixel Of oTit // "Loja"
		@ 085,015 Say STR0080	Pixel Of oTit // "Vencimento"
		@ 020,045 msGet cNumTit 		When .F. Size 60,7	Pixel Of oTit
		@ 033,045 msGet cTipo			When .F. Size 60,7	Pixel Of oTit
		@ 046,045 msGet cPrefixo		When .F. Size 60,7 Pixel Of oTit
		@ 059,045 msGet cFornec			Picture cPicFornec	F3 "SA2" Valid !Empty(cFornec) .And. ExistCpo("SA2",cFornec) Size 60,7 Pixel Of oTit
		@ 072,045 msGet cLojaFor		Picture cPicLojaFor	Valid !Empty(cLojaFor) .And. ExistCpo("SA2",cFornec+cLojaFor)	Size 60,7 Pixel Of oTit
		@ 085,045 msGet dVencto			Valid !Empty(dVencto)	Size 60,7	Pixel Of oTit
		@ 105,015 Button ( STR0081 )	Action ( oTit:End() )	Size 40,15	Pixel Of oTit // "Ok"
		Activate msDialog oTit Centered
		
		//Se pressionar o botao "Cancelar", sai da rotina
		If nOpcTit == 2
			Aviso(STR0088, STR0089 + ".", {"OK"} ) // "Cancelar","Não houve alterações na Prestação de Contas ou no Adiantamento"
			Return Nil
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se há algum título com os dados informados pelo usuario,      ³
		//³impedindo desta forma erro por insercao de registro com chave duplicada³
		//³na execucao da rotina automatica.                                      ³
		//³Chave unica do SE2:                                                    ³
		//³E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cTipo) .And. !Empty(cFornec) .And. !Empty(cLojaFor) .And. !Empty(dVencto)
			aAreaSA2 := SA2->(GetArea())
			dbSelectArea("SE2")
			dbSetOrder(1) //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA
			If (dbSeek(cFilSE2+cPrefixo+cNumTit+cParcela+cTipo+cFornec+cLojaFor))
				lOk := .F.
				Aviso( STR0086, STR0087 , { STR0081 } ) // "Título já existe","Não será possível gerar um título com estas informações. Modifique algum campo, ou contacte o administrador do sistema","OK"
			Else
				lOk := .T.
			EndIf	
			RestArea(aAreaSA2)
		Else
			lOk := .F.
		EndIf

	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona na tabela SA2, para compor o titulo³
	//³com os dados do fornecedor.                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAreaSA2 := SA2->(GetArea())
	dbSelectArea("SA2")
	dbSetOrder(1) // A2_FILIAL+A2_COD+A2_LOJA
	dbSeek(xFilial("SA2")+cFornec+cLojaFor)
	
	aDadSE2 :=	{	{"E2_FILIAL"	,cFilSE2	, NIL},;
			 		{"E2_PREFIXO"	,cPrefixo	, NIL},;
					{"E2_NUM"		,cNumTit	, NIL},;
					{"E2_PARCELA"	,cParcela   , NIL},;
					{"E2_TIPO"		,cTipo      , NIL},;
					{"E2_NATUREZ"	,cNatureza	, NIL},;
					{"E2_FORNECE"	,cFornec	, NIL},;
					{"E2_LOJA"		,cLojaFor	, NIL},;
					{"E2_EMISSAO"	,dDataBase	, NIL},;
					{"E2_VENCTO"	,dVencto	, NIL},;
					{"E2_HIST"		,cHistSE2	, NIL},;
					{"E2_VALOR"		,nSldDesp	, NIL}}
						
   RestArea(aAreaSA2)


	Begin Transaction		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza aporte no caixinha, no valor do reembolso³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("FTE", .t.)
	FTE->FTE_FILIAL	:= xFilial("FTE")
	FTE->FTE_CODCX	:= cCodCX
	FTE->FTE_NUM	:= GetSx8Num("FTE","FTE_NUM")
	FTE->FTE_ITEM	:= "001"
	FTE->FTE_TIPO	:= "00"
	FTE->FTE_DTEMIS	:= dDataBase
	FTE->FTE_DTDIG	:= dDataBase
	FTE->FTE_VALOR	:= nValTit
	FTE->FTE_HISTOR	:= cHistTit + cCodLanc 
	FTE->FTE_SEQRP	:= Posicione("FTD",1,xFilial("FTD")+cCodCX,"FTD_SEQRP")
	FTE->FTE_DTBX	:= dDataBase
	FTE->( MsUnlock() )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera o titulo no contas a pagar³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lMsErroAuto := .F.
	MSExecAuto(	{ |a,b,c| FINA050(a,b,c) },aDadSE2,,3)
	If !lMsErroAuto
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gera chave do SE2, caso tenha gerado o titulo com sucesso, a ser gravado na tabela FTE³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//Chave Unica do SE2: E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA
		cChaveSE2 := cFilSE2 + cPrefixo + cNumTit + cParcela + cTipo + cFornec + cLojaFor

      Aviso( STR0082 , STR0083 , { STR0081 } ) // "Sucesso","O título foi criado com sucesso no contas a pagar","Ok"
      
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Confirmação do número no SX8³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If __lSX8
			Do While ( GetSX8Len() > nSaveSX8 )
				ConfirmSX8()
			EndDo
		Else
			RollBackSX8()
		Endif
      
	Else
      Aviso( STR0084 , STR0085 , { STR0081 } ) // "ATENÇÃO !","Não foi possível gerar o título no contas a pagar. Contacte o administrador do sistema","OK"
      RollBackSx8()
		DisarmTransaction()
	Endif

	End Transaction

Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Rotina para atualizar o saldo do caixinha³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	gvm017Sld(cCodCX, nSldDesp, "-")
	
EndIf



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravacao da linha digitada pelo usuario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
for nLoop1 := 1 to len(aCols)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a linha do aCols nao esta deletada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if !aTail( aCols[nLoop1] )
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Incremente o numero do item com + 1³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cItemPst := Soma1(cItemPst, nTamItem)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor total da pestacao de contas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nVlrPst  += aCols[nLoop1][nPosVlr]
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gravação do registro na tabela FTE³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Begin Transaction

		RecLock("FTE", .t.)
		FTE->FTE_FILIAL	:= xFilial("FTE")
		FTE->FTE_CODCX	:= cCodCX
		FTE->FTE_TIPO	:= "03"
		FTE->FTE_NUM	:= cCodLanc
		FTE->FTE_ITEM	:= cItemPst
		FTE->FTE_TIMEK	:= cCodTmk
		FTE->FTE_DTDIG	:= dDataBase
		FTE->FTE_SEQRP	:= Posicione("FTD",1,xFilial("FTD")+cCodCX,"FTD_SEQRP")
		For nLoop := 1 to len(aHeader)
			If ( nFldPos := FieldPos(aHeader[nLoop][02]) ) > 0
				FieldPut( nFldPos, aCols[nLoop1][nLoop] )
			Endif
		Next nLoop
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Distribuicao entre os valores de adto e reembolso³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if nVlAdtBs >= FTE->FTE_VALOR
			nVlAdtAt := FTE->FTE_VALOR
			nVlDesAt := 0
			nVlAdtBs -= nVlAdtAt
		elseif nVlAdtBs < FTE->FTE_VALOR
			nVlAdtAt := nVlAdtBs
			if (FTE->FTE_VALOR + nVlAdtAt) == 0
				nVlAdtAt := 0
			else
				if nVlAdtBs == nSldOrig
					nVlAdtAt := nSldOrig
				endif
			endif
			nVlDesAt := FTE->FTE_VALOR - nVlAdtAt
			nVlAdtBs -= nVlAdtAt
		endif
		
		FTE->FTE_VLRADT := nVlAdtAt
		FTE->FTE_VLREEM := nVlDesAt
		FTE->FTE_CHVSE2 := cChaveSE2

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Confirmação do número no SX8³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If __lSX8
			Do While ( GetSX8Len() > nSaveSX8 )
				ConfirmSX8()
			EndDo
		Else
			RollBackSX8()
		Endif
		
		FTE->( MsUnlock() )

		End Transaction

	endif
next nLoop1


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ordenar os adiantamentos por valor³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCodAdtSel := aSort(aCodAdtSel,,, { | x , y | x[2] < y[2] } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alteracao do status do adiantamento no FTF³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nLoop := 1 to len(aCodAdtSel)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona no adiantamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTF->( dbSetOrder(1) )
	FTF->( dbGotop() )
	FTF->( dbSeek(xFilial("FTF")+aCodAdtSel[nLoop][1]) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o valor da pestacao de contas e maior que o adiantamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if nVlrPst >= FTF->FTF_VALOR
		nSldAdt := 0
		nVlrPst -= FTF->FTF_VALOR
	else
		nSldAdt := FTF->FTF_SLDADT-nVlrPst
		nVlrPst := 0
		if nSldAdt < 0
			nSldAdt := 0
		endif
	endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alteracao dos dados na tabela de adiantamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	begin transaction
	RecLock("FTF", .f.)
	FTF->FTF_DTBX	:= dDataBase
	FTF->FTF_SLDADT	:= 0
	FTF->FTF_NRADTO	:= cCodLanc
	FTF->( MsUnLock() )
	end transaction
	
	nRecFTF := FTF->( recno() )
	
	if nSldAdt != 0
		begin transaction
		RecLock("FTF", .t.)
		For nLoop1 := 1 To FTF->( FCount() )
			FTF->( FieldPut(nLoop1, CriaVar(FieldName(nLoop1))) )
		Next nLoop1
		FTF->FTF_FILIAL := xFilial("FTF")
		FTF->FTF_CODCX	:= cCodCX
		FTF->FTF_TIMEK	:= cCodTmk
		FTF->FTF_NRDEV	:= cCodLanc
		FTF->FTF_NRADTO	:= aCodAdtSel[nLoop][1]
		FTF->FTF_TIPO	:= "02"
		FTF->FTF_VALOR	:= nSldAdt
		FTF->FTF_HISTOR	:= "DEV.REF.ADTO. "+FTF->FTF_NRADTO
		FTF->FTF_DEVADT	:= "1"
		FTF->FTF_SEQRP	:= Posicione("FTD",1,xFilial("FTD")+cCodCX,"FTD_SEQRP")
		FTF->( MsUnLock() )
		end transaction

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Rotina para atualiza o saldo do caixinha³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		gvm017Sld(cCodCX, nSldAdt, "+")
	endif
Next nLoop
      
RestArea( aGetFTF )
RestArea( aGetArea )
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gvm020GrvPst³ Autor ³ Adilson Gomes     ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para gravacao do registro na tabela FTE.            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Gvm020GrvDes(cCodLanc,cCodCX)
Local aGetArea	:= GetArea()
Local cItemDes	:= "000"
Local nLoop		:= 0
Local nLoop1	:= 0
Local nFldPos	:= 0
Local nTamItem	:= TamSX3("FTE_ITEM")[1]
Local nPosVlr	:= aScan(aHeader, {|x| AllTrim(x[2])=="FTE_VALOR" } )
Local nVlrPst	:= 0
Local nSldAdt	:= 0
Local nRecFTF	:= 0
                    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravacao da linha digitada pelo usuario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
for nLoop1 := 1 to len(aCols)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a linha do aCols nao esta deletada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if !aTail( aCols[nLoop1] )
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Incremente o numero do item com + 1³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cItemDes := Soma1(cItemDes, nTamItem)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gravação do registro na tabela FTE³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Begin Transaction
		RecLock("FTE", .t.)
		FTE->FTE_FILIAL	:= xFilial("FTE")
		FTE->FTE_CODCX	:= cCodCX
		FTE->FTE_TIPO	:= "04"
		FTE->FTE_NUM	:= cCodLanc
		FTE->FTE_ITEM	:= cItemDes
		FTE->FTE_DTDIG	:= dDataBase
		FTE->FTE_SEQRP	:= Posicione("FTD",1,xFilial("FTD")+cCodCX,"FTD_SEQRP")
		For nLoop := 1 to len(aHeader)
			If ( nFldPos := FieldPos(aHeader[nLoop][02]) ) > 0
				FieldPut( nFldPos, aCols[nLoop1][nLoop] )
			Endif
		Next nLoop
		FTE->FTE_VLREEM := FTE->FTE_VALOR
		FTE->( MsUnlock() )
		End Transaction

	endif
next nLoop1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Rotina para atualiza o saldo do caixinha³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
gvm017Sld(cCodCX, nSldDesp, "-")

RestArea( aGetArea )
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gvm020Vis ³ Autor ³ Adilson Gomes       ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de visualização dos registros.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVM020()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso	     ³ SIGAGAV 							                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm020Vis(cAlias, nReg, nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se é adiantamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if FTE->FTE_TIPO == "03"
	Gvm020Psc(cAlias, nReg, nOpc)
elseif FTE->FTE_TIPO == "04"	//Despesa
	Gvm020Des(cAlias, nReg, nOpc)
else	//Outros
	AxVisual(cAlias, nReg, nOpc)
endif
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVM020  ³ Autor ³ Adilson Gomes       ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de adianamento para o caixinha.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVM020()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Gvm020SelVis(cNumPest,cCodCX,lPresConta)
Local cQuery	:= ""
Local cExcCpo	:= ""
Local nCpoHed	:= Len(aHeader)+1
Local nLoop		:= 0
Local aStruFTE	:= FTE->( dbStruct() )
Local nVlrPst	:= 0
Local nVlrAdto	:= 0
Local aGetArea	:= GetArea()
Local aRetFun	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleção dos registros na tabela de adiantamento atraves de query³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "select * from "+RetSqlName("FTE")
cQuery += " where FTE_FILIAL = '"+xFilial("FTE")+"'"
cQuery += " and FTE_NUM='"+cNumPest+"'"
cQuery += " and D_E_L_E_T_ = ' '"
cQuery := ChangeQuery(cQuery)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se esta area esta em uso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TMP3") > 0
	TMP3->( dbCloseArea() )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Area de trabalho para alimentar o aCols³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea( .t., "TOPCONN", TCGenQry(,,cQuery), "TMP3", .f., .t. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Compatibiliza os campos com a query³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nLoop := 1 To Len(aStruFTE)
	If aStruFTE[nLoop,2] != "C"
		TcSetField("TMP3",aStruFTE[nLoop,1],aStruFTE[nLoop,2],aStruFTE[nLoop,3],aStruFTE[nLoop,4])
	EndIf
Next nLoop

TMP3->( dbGotop() )
Do While TMP3->( !eof() )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria nova linha no aCols³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd( aCols, Array(nCpoHed) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza os dados do aCols³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nLoop := 1 to Len(aHeader)
		If ( aHeader[nLoop][10] != "V")
			cExcCpo := "TMP3->"+aHeader[nLoop][2]
			aCols[Len(aCols)][nLoop] := &cExcCpo
		EndIf
		aCols[Len(aCols)][nCpoHed] := .F.
	Next nLoop
	
	nVlrPst += TMP3->FTE_VALOR
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Guarda o numero recno³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aRetFun,TMP3->R_E_C_N_O_)

	TMP3->( dbSkip() )
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a chamada é da prestacao de contas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lPresConta
	
	cQuery := "select Sum(FTF_VALOR) FTF_VALOR from "+RetSqlName("FTF")
	cQuery += " where FTF_FILIAL='"+xFilial("FTF")+"'"
	cQuery += " and FTF_CODCX = '"+cCodCX+"'"
	cQuery += " and FTF_NRADTO = '"+cNumPest+"'"
	cQuery += " Group By FTF_FILIAL, FTF_CODCX, FTF_NUM
	cQuery := ChangeQuery(cQuery)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se esta area esta em uso³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if Select("SUMTMP3") > 0
		SUMTMP3->( dbCloseArea() )
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Area de trabalho para alimentar o aCols³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbUseArea( .t., "TOPCONN", TCGenQry(,,cQuery), "SUMTMP3", .f., .t. )
	TcSetField("SUMTMP3","FTF_VALOR","N",17,02)
	nSldOrig  := SUMTMP3->FTF_VALOR
	nGm020sld := nSldOrig - nVlrPst
	nSldDesp  := iif(nGm020sld < 0, nGm020sld*-1, 0)
	                              
	SUMTMP3->( dbCloseArea() )
else
	nSldDesp  := nVlrPst
endif

RestArea( aGetArea )
Return aRetFun

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gvm020DelFTE³ Autor ³ Adilson Gomes     ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de exclusao dos registros na FTE e FTF caso haja    ³±±
±±³          ³ devolucao de adiantamento.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVM020()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Gvm020DelFTE(aAtuFTE,cCodLanc,cCodCX,lPstContas)
Local nLoop		:= 0
Local aGetArea	:= GetArea()
Local aGetFTF	:= FTF->( GetArea() )
Local nVlrAdt	:= 0
Local nVlrPst	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³verifica se a registros para exclusao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if Len(aAtuFTE) == 0
	return
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³verifica se a chamada foi efeita pela prestação de contas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lPstContas
	Begin Transaction
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento para os registros de devolução³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTF->( dbSetOrder(4) )
	FTF->( dbGotop() )
	FTF->( dbSeek(xFilial("FTF")+"02"+cCodLanc,.t.) )
	Do While FTF->( !EOF() ) .and.;
			 FTF->FTF_FILIAL == xFilial("FTF") .and.;
			 FTF->FTF_NRDEV == cCodLanc .and.;
			 FTF->FTF_TIPO == "02"
	
		if FTF->FTF_DEVADT == "1"
			RecLock("FTF", .f.)
			FTF->( dbDelete() )
			FTF->( MsUnLock() )
		endif
		
		FTF->( dbSkip() )
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento para os registros de adiantamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FTF->( dbSetOrder(5) )
	FTF->( dbGotop() )
	FTF->( dbSeek(xFilial("FTF")+"01"+cCodLanc,.t.) )
	Do While FTF->( !EOF() ) .and.;
			 FTF->FTF_FILIAL == xFilial("FTF") .and.;
			 FTF->FTF_NRADTO == cCodLanc .and.;
			 FTF->FTF_TIPO == "01"
	
		RecLock("FTF", .f.)
		FTF->FTF_DTBX	:= stod("")
		FTF->FTF_SLDADT	:= FTF->FTF_VALOR
		FTF->FTF_NRADTO	:= Space( Len(FTF->FTF_NRADTO) )
		FTF->( MsUnLock() )
		
		nVlrAdt += FTF->FTF_VALOR
		
		FTF->( dbSkip() )
	EndDo

	End Transaction
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exclusao do registro na FTE³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Transaction

For nLoop := 1 to Len(aAtuFTE)
	FTE->( dbGoto(aAtuFTE[nLoop]) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Somatoria do valor lancado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVlrPst += FTE->FTE_VALOR
	
	RecLock("FTE", .f.)
	FTE->( dbDelete() )
	FTE->( MsUnLock() )
Next nLoop

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se é prestacao de contas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lPstContas
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se houve reembolso ao beneficiario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if (nVlrPst - nVlrAdt) > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Rotina para atualiza o saldo do caixinha³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		gvm017Sld(cCodCX, nVlrPst - nVlrAdt, "+")
	else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Rotina para atualiza o saldo do caixinha³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		gvm017Sld(cCodCX, (nVlrPst - nVlrAdt) * -1, "-")
	endif
else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Rotina para atualiza o saldo do caixinha³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	gvm017Sld(cCodCX, nVlrPst, "+")
endif

End Transaction
      
RestArea( aGetFTF )
RestArea( aGetArea )
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gvm020Del ³ Autor ³ Adilson Gomes      ³ Data ³            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para chamada da exclusao.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVM020()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gvm020Del(cAlias, nReg, nOpc)

Local cTxHelp	:= ""
Local lBlqAporte := GetNewPar("MV_GVBLQAP",.F.) // Parametro para verificar se deve bloquear exclusao com aporte posterior

if !FTE->FTE_TIPO $ "03|04"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³String usada na função help()³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTxHelp := STR0100+CHR(13)+CHR(10) // "Não será possível excluir esse"
	cTxHelp += STR0101+CHR(13)+CHR(10) // "registro. Selecione um registro"
	cTxHelp += STR0102+CHR(13)+CHR(10)
	cTxHelp += STR0103 // "despesa para exclusao."	
	Help(" ",1,"NVAZIO","Gm020VdDsp",cTxHelp,1,0)
	return
endif

FTD->(DbSetOrder(1))
FTD->(DbSeek(xFilial("FTD")+FTF->FTF_CODCX))

// Verifica se existe aporte posterior ao lancamento
If lBlqAporte .And. FTD->FTD_SEQRP != FTE->FTE_SEQRP

 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 //³String usada na função help()³
 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	cTxHelp := "Não será possível excluir esse"+CHR(13)+CHR(10)
	cTxHelp += "movimento, uma vez que este faz"+CHR(13)+CHR(10)
	cTxHelp += "parte da reposição nº "+FTE->FTE_SEQRP+"."
	Help(" ",1,"NVAZIO","Gm020SeqRep",cTxHelp,1,0)
	Return
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no cadastro do caixinha ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FTD->( dbSetOrder(1) )
FTD->( dbSeek(xFilial("FTD")+FTE->FTE_CODCX) )
if FTD->FTD_SITUAC	== "2"
	msgStop(STR0104,STR0062) // "Caixinha esta fechado para movimentações."###"Atenção"
	return
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se é adiantamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if FTE->FTE_TIPO == "03"
	Gvm020Psc(cAlias, nReg, nOpc)
elseif FTE->FTE_TIPO == "04"	//Despesa
	Gvm020Des(cAlias, nReg, nOpc)
endif
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |ValidaF12 ºAutor  ³Alexandre B. Silva  º Data ³ 19/10/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida dados quando teclado F12                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVM002                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValidaF12

If mv_par01 == 1 

	If  __TTSInUse

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Nao e' permitido utilizar Lancamento On-Line com TTS ativado ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		HELP(" ",1,"460TTSLANC")

		lOnLineLC	:= .F.
		lAglutLC		:= .F.
		lMostraLC	:= .F.
		
	Else
	
		lOnLineLC	:= .T.
		lAglutLC		:= mv_par02 == 1
		lMostraLC	:= mv_par03 == 1
		
	EndIf
	
Else

	lOnLineLC	:= .F.
	lAglutLC		:= .F.
	lMostraLC	:= .F.
	
Endif

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM020Pesq³ Autor ³ Alexandre B. Silva    ³ Data ³ 03/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Pesquisa na tela de browse - necessário por causa do filtro ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVM020Pesq()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GAVM020                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GVM020Pesq(cAlias,nReg,nOpc)

Local nOrder := FTE->(IndexOrd())
Local nRecno

AxPesqui(cAlias,nReg,nOpc)     

nRecno := FTE->(Recno())
FTE->(DbSetOrder(nOrder))
Eval(bFiltro)
FTE->(DbGoto(nRecno))
	
Return NIL



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Gvm020FtBrw³ Autor ³ Ronald Piscioneri    ³ Data ³21/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna string com o filtro para o Browse					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GVM020 - usado no filtro do mBrowse                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³GAVM020 - SIGAGAV - Gestao Advocaticia                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Gvm020FtBrw()

Local aCaixas	 	:= {}						//	Guarda o codigo do caixinha habilitado para o usuario corrente, em cada dimensao
Local cFiltroFTE	:= ""						// Retorno da Funcao: string contendo o filtro para o mBrowse
Local nX				:= 0						// Contador para For-Next

aCaixas := GavCodCx()

If Len(aCaixas) > 0
	cFiltroFTE := "FTE->FTE_FILIAL == '" + xFilial("FTE") + "'"
	For nX := 1 to Len(aCaixas)
		If nX == 1
			cFiltroFTE += " .AND. FTE->FTE_CODCX == '" + aCaixas[nX] + "'"
		Else
			cFiltroFTE += " .OR. FTE->FTE_CODCX == '" + aCaixas[nX] + "'"
		EndIf
	Next
EndIf

Return cFiltroFTE



//ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
//±±ºPrograma  ³Gvm020FldDetºAutor³Ronald Piscioner    º Data ³ 09/01/2007  º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºDescricao ³Atualizacao do rodape da tela de rateio (folder), de acordo º±±
//±±º          ³com a informacao digitada ou mudanca de linha no aCols do   º±±
//±±º          ³objeto.                                                     º±±
//±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
//±±ºUso       ³GAVM020 - Prestacao de Contas / SIGAGAV                     º±±
//±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function GVM020FldDet(oDescAssunt,cDescAssunt,oDescClie,cDescClie,oDescLocal,cDescLocal,oDescDesp,cDescDesp,oIdioDesp,cIdioDesp)

Local cAssunt	:= ""					//Conteudo do campo M->FSI_ASSUNT da linha em edicao
Local cLocal   	:= ""					//Conteudo do campo M->FSI_LOCAL da linha em edicao
Local cTipoDesp	:= ""					//Conteudo do campo M->FSI_TIPOD da linha em edicao
Local cCliente	:= ""					//Conteudo do campo M->FSI_CODCLI da linha em edicao
Local cLoja 	:= ""					//Conteudo do campo M->FSI_LOJA da linha em edicao
Local nPos		:= oGetRat:oBrowse:Nat	//Nro. da linha em edicao na MsNewGetDados


//Ajuste para o nro. da linha, pois caso se abra uma nova linha e volte,
//o nAt da propriedade oBrowse nao e' atualizado em tempo real
If Len(oGetRat:aCols) < nPos
	nPos := Len(oGetRat:aCols)
EndIf


//Pega o conteudo dos campos
cLocal  		:= oGetRat:aCols[nPos][GDFieldPos("FSI_LOCALI"	,aHeaderRat)]
cTipoDesp		:= oGetRat:aCols[nPos][GDFieldPos("FSI_TIPOD"	,aHeaderRat)]
cLoja			:= oGetRat:aCols[nPos][GDFieldPos("FSI_LOJA"  	,aHeaderRat)]

// cAssunt   	:= oGetRat:aCols[nPos][GDFieldPos("FSI_ASSUNT"	,aHeaderRat)]
cAssunt	:= iif( cSISJURI="1",;
				oGetRat:aCols[nPos][GDFieldPos("FSI_SJCASO"	,aHeaderRat)],;
				oGetRat:aCols[nPos][GDFieldPos("FSI_ASSUNT"	,aHeaderRat)] )

// cCliente		:= oGetRat:aCols[nPos][GDFieldPos("FSI_CODCLI"	,aHeaderRat)]
cCliente	:= iif( cSISJURI="1",;
					oGetRat:aCols[nPos][GDFieldPos("FSI_SJCLIE"	,aHeaderRat)],;
					oGetRat:aCols[nPos][GDFieldPos("FSI_CODCLI"	,aHeaderRat)] )

cTCliente		:= strzero( val(cCliente), TamSX3("FSI_CODCLI")[1] )
cTAssunt		:= strzero( val(cTCliente), 5 ) + "-" + strzero( val(cAssunt), 5 )

//Procura a descricao do assunto e do idioma
If Alltrim(cAssunt) <> ""

	// cDescAssunt := Posicione("FSB",1,xFilial("FSB")+cAssunt,"FSB_DESCRI")
	// cIdioDesp	:= Posicione("FSB",1,xFilial("FSB")+cAssunt,"FSB_LINGUA")

	cDescAssunt := Posicione("FSB",1,xFilial("FSB")+cTAssunt,"FSB_DESCRI")
	cIdioDesp	:= Posicione("FSB",1,xFilial("FSB")+cTAssunt,"FSB_LINGUA")

Else
	cDescAssunt := ""
	cIdioDesp	:= ""
EndIf

//Procura o nome do cliente
If Alltrim(cCliente) <> ""
	// cDescClie:= Posicione("SA1",1,xFilial("SA1")+cCliente+cLoja,"A1_NOME")
	cDescClie	:= Posicione("SA1",1,xFilial("SA1")+cTCliente+cLoja,"A1_NOME")
Else
	cDescClie	:= ""
EndIf

//Procura a descricao do local
If Alltrim(cLocal) <> ""
	cDescLocal	:= Posicione("FSE",1,xFilial("FSE")+cLocal,"FSE_NOME")
Else
	cDescLocal	:= ""
EndIf

//Procura a descricao da despesa
If Alltrim(cTipoDesp) <> "" .And. Alltrim(cIdioDesp) <> ""
	cDescDesp	:= Posicione("FT2",2,xFilial("FT2")+"FSG"+cTipoDesp+ " "+cIdioDesp,"FT2_DESCRI")
Else
	cDescDesp	:= ""
EndIf

//Atualiza os objetos do folder/rodape' da tela
oDescAssunt:Refresh()
oDescClie:Refresh()
oDescLocal:Refresh()
oIdioDesp:Refresh()
oDescDesp:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef    | Autor ³ Alexandre B. Silva  ³ Data ³14/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Menu funcional                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MenuDef                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MenuDef

Local aRotina := {	{STR0002	, "GVM020Pesq"	, 0, 1},;	//"Pesquisar"
					{STR0003	, "Gvm020Vis"	, 0, 2},;	//"Visualizar"
					{STR0004	, "Gvm020Psc"	, 0, 3},;	//"P&rest.Contas"
					{STR0005	, "Gvm020Des"	, 0, 3},;	//"Lanc.Desp."
					{STR0006	, "Gvm020Del"	, 0, 5},;	//"Excluir"
					{STR0066	, "Gvm019Lst"	, 0, 6},;	//"Listar. Adtos
					{STR0007	, "GVM020Leg"	, 0, 6} }	//"Lege&nda"
								
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada - Adiciona rotinas ao aRotina ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRotina := BmkInsOpc( "GVM020MNU", aRotina )
	aRotina := BmkInsOpc( "GVM02001", aRotina)

Return aRotina

