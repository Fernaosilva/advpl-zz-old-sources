#INCLUDE "PROTHEUS.CH"
#INCLUDE "MNTA766.CH"

#DEFINE _nVERSAO 6 //Versao do fonte

//-------------------------------------------------------------------
/*/{Protheus.doc} MNTA766
Programa de Cadastro de Notificações

@author  Hugo Rizzo Pereira
@since   20/08/2011
@version P12
/*/
//-------------------------------------------------------------------
Function MNTA766

// Armazena variaveis p/ devolucao (NGRIGHTCLICK)
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

// Define Array contendo as Rotinas a executar do programa
Private aRotina := MenuDef()

// Define o cabecalho da tela de atualizacoes
Private cCadastro := OemtoAnsi(STR0008)  //"Notificações"
Private aCHKDEL   := {}
Private cFilterTRX := ""

Private lIntFin  := GETNEWPAR("MV_NGMNTFI","N") == "S" // Verifica se há integração com Modulo Financeiro

// Se integrado ao modulo financeiro devera aplicar o update UPDMNT22 (Integração com Contas a Pagar)
If lIntFin
	If !NGCADICBASE('TRZ_FORNEC',"A",'TRZ',.F.) .OR. !NGCADICBASE('TRX_NUMSE2',"A",'TRX',.F.) .OR.;
		!NGCADICBASE('TS0_TIPO',"A",'TS0',.F.)   .OR. !NGCADICBASE('TS1_TIPO',"A",'TS1',.F.)
	   If !NGINCOMPDIC("UPDMNT22","TEAHZ4",.f.)
	   	Return
	   Endif
	Endif
Endif

bKeyF9  := SetKey(VK_F9)
SETKEY(VK_F9, {|| NGVersao("MNTA766",_nVERSAO) })
cFilterTRX := STR0007  //"NOTIFICACAO"

// Endereca a funcao de BROWSE
// cExprFilTop serve para habilitar a opcao de filtrar
dbSelectArea("TRX")
dbSetOrder(1)
cExprFilTop := "TRX_TPMULT = '" + Padr(cFilterTRX,TAMSX3("TRX_TPMULT")[1]) + "'"
//Set Filter To AllTrim(TRX_TPMULT) == cFilterTRX //"NOTIFICACAO"####Aplica filtro para trazer apenas Notificações
mBrowse(6, 1, 22, 75, "TRX",,,,,,,,,,,,,,cExprFilTop)

// Retorna condicao inicial do arquivo
SETKEY(VK_F9,bKeyF9)

DbselectArea("TRX")
DbsetOrder(1)
Set Filter To
DbsetOrder(1)
DbSeek(xFilial("TRX"))

// Devolve variaveis armazenadas (NGRIGHTCLICK)
NGRETURNPRM(aNGBEGINPRM)

Return .t.

// ----------- Elementos contidos por dimensao ------------
// 1. Nome a aparecer no cabecalho
// 2. Nome da Rotina associada
// 3. Usado pela rotina
// 4. Tipo de Transa‡„o a ser efetuada
//    1 - Pesquisa e Posiciona em um Banco de Dados
//    2 - Simplesmente Mostra os Campos
//    3 - Inclui registros no Bancos de Dados
//    4 - Altera o registro corrente
//    5 - Remove o registro corrente do Banco de Dados
Static Function MenuDef()
Local aRotina := {}

aRotina :=	{{ STR0001, "AxPesqui"    , 0 , 1},;  //"Pesquisar"
			 { STR0002, "MNTA766CAD"  , 0 , 2},;  //"Visualizar"
 			 { STR0003, "MNTA766CAD"  , 0 , 3},;  //"Incluir"
             { STR0004, "MNTA766CAD"  , 0 , 4},;  //"Alterar"
             { STR0005, "MNTA766CAD"  , 0 , 5},;  //"Excluir"
             { STR0006, "MNTA766CAD"  , 0 , 6} }  //"Gerar Multa"

//Ponto de Entrada para adicionar botões no Ações Relacionadas
If ExistBlock("MNTA7662")
	aRotina := ExecBlock("MNTA7662",.F.,.F.,{aRotina})
EndIf

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} MNT766NCPO
Define os campos que não serão exibidos em tela.

@author  Hugo Rizzo Pereira
@since   20/08/2011
@version P12
/*/
//-------------------------------------------------------------------
Function MNT766NCPO(nOpc)

Local aArea := GetArea()
Local nTamTot 	:= 0
Local nInd		:= 0
Local cCampo	:= ""
Local cFolder	:= ""

Private aHeader := {}

//Caso a opção seja 'Gerar Multa', desconsidera a retirada de campos
If nOpc == 6
	Return
Endif

//Campos do Folder 02 - Pagamento
FillGetDados(3,"TRX",1,,,{|| .T.},)
nTamTot := Len(aHeader) - 2

For nInd := 1 To nTamTot
	cCampo := aHeader[nInd,2]
	cFolder 	:= Posicione("SX3",2,cCampo,"X3_FOLDER")

	If cFolder == "2"
		Aadd(aCAMPOSN,cCampo)
   	EndIf
Next nInd

aHeader := {} // Zera o aHeader para o novo FillGetDados
//Campos do Folder 05 - Restituição
FillGetDados(3,"TRX",1,,,{|| .T.},)
nTamTot := Len(aHeader) - 2

For nInd := 1 To nTamTot
	cCampo := aHeader[nInd,2]
	cFolder 	:= Posicione("SX3",2,cCampo,"X3_FOLDER")

	If cFolder == "5"
		Aadd(aCAMPOSN,cCampo)
   	EndIf
Next nInd

RestArea(aArea)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MNTA766CAD
Define tela gerenciamento de Notificações.

@author  Hugo Rizzo Pereira
@since   20/08/2011
@version P12
/*/
//-------------------------------------------------------------------
Function MNTA766CAD(cAlias,nRecno,nOpc)
Local nOpcAux   := If(nOpc == 6,4,nOpc) //Se a opcao selecionada for 'Gerar Multa', atribui o valor de 'Alteração' (When de campos)
Local aOldNgBtn := If(Type("aNgButton") == "A",aNgButton,{}) //Armazena NGBUTTON atual
Local nRet      := 0
Local cAliasQry := "", cQuery := ""

//Variáveis para seleção de campos
Private aCAMPOSN := {}
Private aCHOICE  := {}

Private lPagAutFin := .T. //Tratamento para uso da função MNT765CONF em integração com o financeiro (FINA090.PRX)

MNTA765VAR() //Define variaveis private requeridas

//Variáveis utilizadas na montagem da tela (MNTA765)
cTPMT     := If(nOpc == 6,NGSEEK("TSH",TRX->TRX_CODINF,1,"TSH_FLGTPM"),"")
cDesMulta := STR0007 //"NOTIFICACAO"

MNT765VARM(nOpcAux) //Verifica variáveis private, e retira, conforme a opção atual, os campos requisitados
MNT766NCPO(nOpc)    //Retira aba de Pagamento e Restiutição
lNaoValida := MNT765ANAO(nOpc==6) //Retirada de campos na aba de pagamento quando não integrado ao Módulo Financeiro

aNGBUTTON := {}
aCHOICE   := NGCAMPNSX3("TRX",aCAMPOSN)

dbSelectArea("TRX")

If nOpc == 6 //Gerar Multa
	bNGGrava := {|| MNTA765TP(3)}        //Redefine bNGGRAVA para opção de Inclusão para ser validado conforme tal
	nRet := MNT765GER("TRX",nRecno,nOpc) //Tela específica para Geração de Multa
	nOpc := 3	                          //Altera opção para Inclusão, para que sejam feitas as consistencias conforme a mesma
Else
	bNGGrava := {|| MNTA765TP(nOpc,.t.)}
	nRet := NGCAD01("TRX",nRecno,nOpc)
Endif

If nRet == 1 //Se confirmou a tela de cadastro
	MNT765CONF(nOpc) //Consistências finais
	//Ponto de Entrada para Validação após a confirmação da Notificação
	If ExistBlock("MNTA7661")
		ExecBlock("MNTA7661",.F.,.F.)
	EndIf
ElseIf nOpc == 3
	RollBackSxe()
EndIf

aNgButton := aOldNgBtn

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MNT765GER
description
@author  Hugo Rizzo Pereira
@since   15/08/2011
@version P12
@obs usado em MNTA765
/*/
//-------------------------------------------------------------------
Function MNT765GER(cAlias,nRecno,nOpcx)
Local aAreaAt := TRX->(GetArea())
Local aSize   := MsAdvSize(,.f.,430)
Local ny,aObjects := {}

Private aTELA[0][0],aGETS[0]

//Variáveis utilizadas para definição de parcelas (Integração com Financeiro)
Private aParcelas  := {}
Private cCHANGEKEY := ""
Private lGeraNot   := .t. //Utilizada no X3_WHEN do campo TRX_NUMAIT
Private lTemIte	  := .T.

//Variáveis para montagem da tela
Aadd(aObjects,{050,050,.t.,.t.})
Aadd(aObjects,{100,100,.t.,.t.})
aInfo   := {aSize[1],aSize[2],aSize[3],aSize[4],0,0}
aPosObj := MsObjSize(aInfo, aObjects,.t.)

INCLUI    := .t.             //Define como opção de Inclusão para validar a inclusão da multa
cTRXMULTA := TRX->TRX_MULTA  //Alimenta variável para carregar
cOldCodInf := TRX->TRX_CODINF

RegToMemory("TRX",.F.)
MNT766NFC() //Carrega memórias dos campos da notificação atual

//Habilita botão de Parcelas caso integrado ao módulo Financeiro
If lIntFin
	Aadd(aNgButton,{"OMSDIVIDE" ,{|| NGPARCELAS(M->TRX_VALOR,M->TRX_DTEMIS,M->TRX_CONPAG,M->TRX_DESCON,,.t.) },STR0009,STR0009}) //"Parcelas"
Endif

nOpca := 0
DEFINE MSDIALOG oGMDlg TITLE STR0010 From aSize[7],0 To aSize[6],aSize[5] OF oMainWnd PIXEL

	oGRMTPN01 := TPanel():New(0, 0, Nil, oGMDlg, Nil, .T., .F., Nil, Nil, 0, 0, .T., .F. )
	oGRMTPN01:Align := CONTROL_ALIGN_ALLCLIENT

   oGRMTENC01 := Msmget():New("TRX",nRecno,3,,,,aCHOICE,aPosObj[1],,3,,,,oGRMTPN01)

ACTIVATE MSDIALOG oGMDlg ON INIT EnchoiceBar(oGMDlg,{|| nOpca := 1,If(!OBRIGATORIO(aGets,aTela),nOpca := 0,If(!Eval(bNGGRAVA),nOpca := 0,oGMDlg:End()))},{|| oGMDlg:End()},;
	AlignObject(oGMDlg,{oGRMTENC01:oBox},1),aNgButton)

If nOpca == 1

	DbSelectArea("TRX")
	dbSetOrder(1)
	dbgoto(nRecno)

	//Altera Notificação transformando-a em Multa
   RecLock("TRX",.F.)
   For ny := 1 To FCOUNT()
      nx := "M->" + FieldName(ny)
      If "_FILIAL" $ Upper(nx)
         &nx. := xFilial("TRX")
      Endif
      FieldPut(ny, &nx.)
   Next ny
   MsUnlock("TRX")

Endif

RestArea(aAreaAt)

Return nOpca

//-------------------------------------------------------------------
/*/{Protheus.doc} MNT766NFC
Carrega memórias dos campos da notificação atual

@author  Hugo Rizzo Pereira
@since   29/07/11
@version P12
/*/
//-------------------------------------------------------------------
Function MNT766NFC
Local nI
Local aOldArea 	:= GetArea()
Local aMemos 	:= {	{"TRX_OBPAGA","TRX_MMPAGA"},{"TRX_OBCOND","TRX_MMCOND"},;
						{"TRX_OBRECU","TRX_MMRECU"},{"TRX_OBREST","TRX_MMREST"},;
						{"TRX_OBS","TRX_MMSYP"}}
Local cRelacao 	:= ""

dbSelectArea("TRX")
For nI := 1 TO TRX->(FCount())
   x := "TRX->" +TRX->(FieldName(nI))
   y := "M->" + TRX->(FieldName(nI))

   //Se for um campo memo (SYP), atualiza conteudo conforme SYP
   If (nPosMemo := aScan(aMemos,{|x| x[2] == AllTrim(TRX->(FieldName(nI))) })) > 0 .And. ;
   	NGCADICBASE(TRX->(FieldName(nI)),'A','TRX',.F.)
   	&("M->"+aMemos[nPosMemo,1]) := MSMM(&x.,,,,3)
   Endif

   //Caso possua, executa gatilho do campo em questão
	If ExistTrigger(FieldName(nI))
		RunTrigger(1,,,FieldName(nI))
	EndIf

Next nI

//Atualiza memória indicando o tipo da multa conforme o Cod. Infração informado
M->TRX_TPMULT := If(cTPMT == "1",STR0011 ,STR0012) //"TRANSITO"####"PRODUTO PERIGOSO"

aHeader := {} // Zera o aHeader para uitlizar no FillGetDados
//Chamada do X3_RELACAO do campo TRX_NUMSE2
cRelacao := Posicione("SX3",2,"TRX_NUMSE2","X3_RELACAO")
IF !Empty(cRelacao)
	M->TRX_NUMSE2 := &(Trim(cRelacao))
Endif

RestArea(aOldArea)

Return .t.
