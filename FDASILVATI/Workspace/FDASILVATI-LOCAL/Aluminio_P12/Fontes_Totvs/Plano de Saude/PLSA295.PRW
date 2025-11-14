#include "PROTHEUS.CH"
#Include "PLSMGER.CH"
#include "TOPCONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA295 ³ Autor ³ Michele Tatagiba     ³ Data ³ 22.11.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Classe de Carencia                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Advanced Protheus 7.10                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA295
                                
Private aRotina   := MenuDef()
                        
Private cCadastro  := "Classe de Carencia"

mBrowse(006,001,022,075,"BDL")

Return      



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA295MntºAutor  ³Geraldo Felix Juniorº Data ³  06/04/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Manutencao das classes de carencia.                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAPLS                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLSA295Mnt(cAlias,nReg,nOpc)                
Local I__f := 0

LOCAL aButtons    := {}
LOCAL nOpca		  := 2
LOCAL lRet     := .T.
LOCAL BG8Name  := RetSQLName("BG8")
LOCAL cSQL     := ""

PRIVATE aTELA[0][0]
PRIVATE aGETS[0]
PRIVATE lCarTDE    := .f.
PRIVATE oEnchoice

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis para controle do tipo de acomodacao                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aTrbPc  := {}
PRIVATE oBrwPc
PRIVATE aCabPc  := {}
PRIVATE aDadPc  := {}

PRIVATE aCols      := {}
PRIVATE aHeader    := {}
     
aadd(aButtons,{"FERIAS",{|| PLS295ADPC(nOpc) },"Tipo de Acomodacao"})

If nOpc == K_Incluir
   Copy cAlias TO Memory Blank
Else
    Copy cAlias TO MEMORY
Endif    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a GetDados do Padrao de Tipo de Acomodacao                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Store Header "BWG" TO aCabPc For .T.
BWG->(DbSetOrder(1))
If ! BWG->(DbSeek(xFilial("BWG")+M->BDL_CODINT+M->BDL_CODIGO))
   Store COLS Blank "BWG" TO aDadPc FROM aCabPc
Else
   Store COLS "BWG" TO aDadPc FROM aCabPc VETTRAB aTrbPc While xFilial("BWG")+M->BDL_CODINT+M->BDL_CODIGO == BWG->(BWG_FILIAL+BWG_CODINT+BWG_CLASSE)
Endif

DEFINE MSDIALOG oDlg TITLE cCadastro FROM 008.2,010.3 TO 030.4,100.3 OF GetWndDefault()

if Val(GetVersao(.F.)) >= 12 //Valida versão 12
	oEnchoice := MsMGet():New(cAlias,nReg,nOpc,,,,,{035,001,260,355},,,,,,oDlg,,,.F.)
Else
	oEnchoice := MsMGet():New(cAlias,nReg,nOpc,,,,,{015,001,260,355},,,,,,oDlg,,,.F.)
Endif

ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{|| nOpca := 1,If(Obrigatorio(oEnchoice:aGets,oEnchoice:aTela),(PlsEndBrw(),oDlg:End()),.F.)},{||nOpca:=2,oDlg:End()},.F.,aButtons))

If nOpca == K_OK
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicio da Transacao...                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpc == K_Excluir
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualizo os Procedimentos Incompativeis                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSQL := "SELECT * FROM "+BG8Name+" WHERE "
		cSQL += BG8Name+".BG8_FILIAL = '"+xFilial("BG8")+"' AND "
		cSQL += "BG8_CLACAR = '"+BDL->BDL_CODIGO+"' AND D_E_L_E_T_ <> '*'"
		
		TCQUERY cSQL NEW ALIAS "TrbBG8"
		
		If ! TrbBG8->(Eof())
			lRet := .F.
			SX2->(DbSetOrder(1))
			SX2->(DbSeek("BG8"))
			MsgInfo("Nao e possivel Excluir pois este registro esta sendo utilizado ["+AllTrim(SX2->(X2NOME()))+"]")
			Return(.F.)
		Endif
		TrbBG8->(DbCloseArea())
	Endif
	
	PLUPTENC(cAlias,nOpc)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Tipo de Acomodacao...                                               ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ            
    If Type('oBrwPc') == "O"
       aChave := {}
       aadd(aChave,{"BWG_CODINT",M->BDL_CODINT})
       aadd(aChave,{"BWG_CLASSE",M->BDL_CODIGO})
       oBrwPc:Grava(aChave)
    Endif
    
    
    If GetNewPar("MV_PLSEXCO",.F.)
	    //Atualizo os dados no ATUNIO
	    If M->BDL_CODINT != BDL->BDL_CODINT .OR. ;
	    	M->BDL_CARENC != BDL->BDL_CARENC .OR. ;
	    	M->BDL_UNICAR != BDL->BDL_UNICAR
	    	
	    	If GetNewPar("MV_SIPSIN",.T.) //Verifico se a atualização do NIO deve ser Sincrona (o PLS espera o processo terminar) ou Assincrona (é lançada uma thread separada para fazer a atualização)
	    		P295BenNIO(.F.) //Atualiza as carencias dos beneficiários
	    	Else
	    		StartJob("P295BenNIO",GetEnvServer(),.F.,cEmpAnt,cFilAnt,.T./*lJob*/)
	    	EndIf
	    
	    EndIf
    EndIf
        	
Endif


Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLS295ADPC³ Autor ³ Geraldo Felix Junior ³ Data ³ 06.04.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta a getdados do Tipo de Acomodacao                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLS295ADPC(nOpc)

LOCAL oDlgPc                   
Local nOpca       := 0

DEFINE MSDIALOG oDlgPc TITLE "Tipo de Acomodacao - "+BDL->BDL_DESCRI FROM 009,000 TO 029,060 OF GetWndDefault()
oDlgPc:lEscClose := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o Browse dos Procedimentos                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBrwPc  := TPLSBrw():New(0013,001,237,150,nil  ,oDlgPc,nil    , nil      ,nil    ,nil  , nil, .T.  ,nil   ,.T.   ,nil   ,aCabPc ,aDadPc ,.F. ,"BWG" ,nOpc,"Tipo de Acomodacao - "+Alltrim(BDL->BDL_DESCRI) ,,nil,nil,aTrbPc)

ACTIVATE MSDIALOG oDlgPc CENTERED ON INIT ( EnchoiceBar(oDlgPc, {|| nOpca:=1,oDlgPc:End()},{|| nOpca:= 0,oDlgPc:End()} ))

If nOpca == 1
   aCabPc := aClone(oBrwPc:aHeader)
   aDadPc := aClone(oBrwPc:aCols)
Endif


Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Darcio R. Sporl       ³ Data ³04/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados         ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Private aRotina := {	{ STRPL01	,	'AxPesqui'		, 0 , K_Pesquisar  , 0, .F.},;
						{ STRPL02	,	'PLSA295Mnt'	, 0 , K_Visualizar , 0, Nil},; 
						{ STRPL03		,	'PLSA295Mnt'	, 0 , K_Incluir    , 0, Nil},; 
						{ STRPL04		,	'PLSA295Mnt'	, 0 , K_Alterar    , 0, Nil},;
						{ STRPL05		,	'PLSA295Mnt'	, 0 , K_Excluir    , 0, Nil}}
Return(aRotina)

/*
Carrega os dados do Beneficiário em um array
Carrega as coberturas do beneficiário passado
Passa essas informações para o NIO.

Retorno
lRet	: retorno logico indicando se a cobertura do beneficiario foi atualizada no NIO 
*/
Function CarAtuNIO(cOriDad,cTrbPla,nOpc,dDataBase)
Local cCodOpeSip := ""
Local cCodProSip := ""
Local aDadCobAux := {}		
Local aDadCob := {}
Local nOpcSip := nOpc
Local lRet := .F.

DEFAULT cOriDad := "1"
DEFAULT cTrbPla := ""
	
	//Primeiro monto o array com os dados do beneficiário
	aCmpSip := PlPrDadNio(@cCodOpeSip,@cCodProSip,cOriDad,,,@aDadCobAux,cTrbPla)
							
	//Carrega as coberturas do beneficiário.
	//O trabalho de levantar itens de cobertura cobertos é do sistema de origem (no caso o PLS)
	//Esta mesma função é usada na carga inicial de beneficiários.
	PlCenCarCob("B3O",aCmpSip[4][2],aDadCobAux[1]/*cContrato*/,aDadCobAux[2]/*cProduto*/,DTOS(aDadCobAux[3])/*cDatCarBen*/,/*nIncluidos*/,;
				aDadCobAux[4]/*lAtenOdon*/,{},aDadCobAux[5]/*lPodeBR8*/,aDadCobAux[6]/*cCodIntBen*/,;
				aDadCobAux[8]/*cDatInc*/,aDadCobAux[7]/*cRegAns*/,,,,.F.,@aDadCob,aDadCobAux[9]/*cSexo*/,aDadCobAux[10]/*dDatNasc*/,;
				aDadCobAux[11]/*cCodSeg*/,aDadCobAux[12]/*cForCon*/)
	
	//Chamo a rotina genérica que atualiza o Núcleo de Informações da Central de Obrigações
	lRet := PLSAtuNIO("B3O",aCmpSip,nOpcSip,dDataBase,.F.,.F.,aDadCob)
Return lRet


//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CarregaCarencia

Funcao criada para carregar informacoes de carencia do beneficiario

@param cAlias		Alias / area de trabalho que esta sendo movimentado
@param cMatric		Matricula do beneficiario
@param cContrato	Chave completa do contrato do beneficiario
@param cProduto		Chave completa do produto do beneficiario 

@return lRetorno	Indica se foi .T. ou nao .F. encontrado carencia para o beneficiario no PLS

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function CarregaCarencia(cClaCar)
Local lRetorno	:= .F.
Local cSql		:= ""

//Consulta para obter os dados de cobertura/carencia, otimizado para o Exposto.
cSql := " SELECT "
cSql += " BDL_CODIGO, "
cSql += " BFG_CARENC,BFG_CODINT,BFG_CODEMP,BFG_MATRIC,BFG_TIPREG, "
cSql += " BFD_CLACAR,BFD_CODINT,BFD_CODEMP,BFD_MATRIC, "
cSql += " BT8_CLACAR,BT8_CODINT,BT8_CODIGO,BT8_NUMCON,BT8_VERCON,BT8_SUBCON,BT8_VERSUB,BT8_CODPRO,BT8_VERPRO, "
cSql += " BB2_CLACAR,BB2_CODIGO,BB2_VERSAO, "
cSql += " BG8_CLACAR,BG8_CODPAD,BG8_CODPSA,BG8_CODINT,BG8_CODGRU, "
cSql += " BR8_CLACAR,BR8_CODPAD,BR8_CODPSA "

cSql += " FROM " + RetSqlName("BDL") + " BDL "

//COBERTURA NO USUARIO - PROCEDIMENTOS EXCLUSIVOS PARA O BENEFICIARIO
cSql += " LEFT OUTER JOIN " + RetSqlName("BFG") + " BFG "
cSql += " ON BFG_FILIAL = '" + xFilial("BFG") + "' "
cSql += " AND BFG_BENUTL = '1'"
cSql += " AND BFG_CLACAR = BDL_CODIGO "
cSql += " AND BFG.D_E_L_E_T_ <> '*' "

//COBERTURA FAMILIA - EXCLUSIVOS DE PROCEDIMENTOS NA FAMILIA...
cSql += " LEFT OUTER JOIN " + RetSqlName("BFD") + " BFD "
cSql += " ON BFD_FILIAL = '" + xFilial("BFD") + "' "
cSql += " AND BFD_BENUTL = '1'"
cSql += " AND BFD_CLACAR = BDL_CODIGO "
cSql += " AND BFD.D_E_L_E_T_ <> '*' "

//OBTEM PROCEDIMENTOS PARAMETRIZADOS EXCLUSIVOS NO CONTRATO/SUBCONTRATO
cSql += " LEFT OUTER JOIN " + RetSqlName("BT8") + " BT8 "
cSql += " ON BT8_FILIAL = '" + xFilial("BT8") + "' "
cSql += " AND BT8_BENUTL = '1'"
cSql += " AND BT8_CLACAR = BDL_CODIGO "
cSql += " AND BT8.D_E_L_E_T_ <> '*' "

//OBTEM CARENCIAS POR PROCEDIMENTO NO PRODUTO DO BENEFICIARIO
cSql += " LEFT OUTER JOIN " + RetSqlName("BB2") + " BB2 "
cSql += " ON BB2_FILIAL = '" + xFilial("BB2") + "' "
cSql += " AND BB2_BENUTL = '1'"
cSql += " AND BB2_CLACAR = BDL_CODIGO "
cSql += " AND BB2.D_E_L_E_T_ <> '*' "

//LIGAR DIRETAMENTE NO PROCEDIMENTO PARA OBTER OS GRUPOS DE COBERTURA DE CADA UM...
cSql += " LEFT OUTER JOIN " + RetSqlName("BG8") + " BG8 "
cSql += " ON BG8_FILIAL = '" + xFilial("BG8") + "' "
cSql += " AND BG8_BENUTL = '1'"
cSql += " AND BG8_CLACAR = BDL_CODIGO "
cSql += " AND BG8.D_E_L_E_T_ <> '*' "

//OBTEM PROCEDIMENTOS...
cSql += " LEFT OUTER JOIN " + RetSqlName("BR8") + " BR8 "
cSql += " ON BG8_FILIAL = '" + xFilial("BG8") + "' "
cSql += " AND BR8_CLACAR = BDL_CODIGO "
cSql += " AND BR8.D_E_L_E_T_ <> '*' "

//WHERE
cSql += "WHERE BDL_CODIGO == '" + cClaCar + "' "
cSql += "AND BDL.D_E_L_E_T_ <> '*' "

cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBCAR",.F.,.T.)

If TRBCAR->(Eof())
	lRetorno := .F.
Else
	lRetorno := .T.
EndIf

Return lRetorno


/*
Retorna familias/beneficiários que usam o plano alterado

Retorno
lRet	: retorno logico indicando se o beneficiario do PLS esta .T. ou nao .F. cadastrado na tabela B3K
*/
Static Function CarregaBenef(cTrb,cTipo,cCodInt,cCodPro,cVerPro,cCodEmp,cMatric,cTipReg,cNumCon,cVerCon,cSubCon,cVerSub)
Local cSql 		:= ""
Local lRet 		:= .F.

DEFAULT cTrb  	:= ""
DEFAULT cTipo 	:= ""
DEFAULT cCodInt	:= ""
DEFAULT cCodPro	:= ""
DEFAULT cVerPro	:= ""
DEFAULT cCodEmp	:= ""
DEFAULT cMatric	:= ""
DEFAULT cTipReg 	:= ""
DEFAULT cNumCon 	:= ""
DEFAULT cVerCon 	:= ""
DEFAULT cSubCon 	:= ""
DEFAULT cVerSub 	:= ""

cSql := " SELECT BA1_CODINT,BA1_CODEMP,BA1_CONEMP,BA1_MATRIC,BA1_TIPREG,BA1_DIGITO,BA1_CODPLA,BA1_VERSAO,BA1_ESTADO "
cSql += " ,BA1_DATCAR,BA1_VERCON,BA1_SUBCON,BA1_VERSUB,BA1_SEXO,BA1_CODCCO,BA1_DATNAS,BA1_DATINC,BA1_DATBLO,BA3_CODPLA,BA3_VERSAO,BA3_ESTADO "
cSql += " FROM " + RetSqlName("BA3") + "	, " + RetSqlName("BA1") + " "
cSql += " WHERE BA3_FILIAL = '" + xFilial("BA3") + "' "
cSql += " AND BA1_FILIAL = '" + xFilial("BA3") + "'"
cSql += " AND BA3_CODINT = BA1_CODINT "
cSql += " AND BA3_CODEMP = BA1_CODEMP "
cSql += " AND BA3_MATRIC = BA1_MATRIC "
cSql += " AND BA3_CONEMP = BA1_CONEMP "
cSql += " AND BA3_VERCON = BA1_VERCON "
cSql += " AND BA3_SUBCON = BA1_SUBCON "
cSql += " AND BA3_VERSUB = BA1_VERSUB "
cSql += " AND BA1_DATBLO = '' "
cSql += " AND BA3_DATBLO = '' "

//Por Produto
If cTipo == "1" //Operadora e Produto
	cSql += " AND BA3_CODINT = '" + cCodInt + "' " 
	cSql += " AND BA1_CODINT = '" + cCodInt + "' " 
	cSql += " AND ( "
	cSql += "        (BA1_CODPLA = '" + cCodPro + "'	AND BA1_VERSAO = '" + cVerPro + "'	) "
	cSql += " 			OR (BA1_CODPLA = '' AND BA3_CODPLA = '" + cCodPro + "' AND BA3_VERSAO = '" + cVerPro + "' )"
	cSql += "      )"
ElseIf cTipo == "2" //Por Familia
	cSql += " AND BA1_CODINT = '" + cCodInt + "' " 
	cSql += " AND BA1_CODEMP = '" + cCodEmp + "' "
	cSql += " AND BA1_MATRIC = '" + cMatric + "' "
ElseIf cTipo == "3" //Por Beneficiário
	cSql += " AND BA1_CODINT = '" + cCodInt + "' " 
	cSql += " AND BA1_CODEMP = '" + cCodEmp + "' "
	cSql += " AND BA1_MATRIC = '" + cMatric + "' "
	cSql += " AND BA1_TIPREG = '" + cTipReg + "' "
ElseIf cTipo == "4" //Por Contrato e Produto
	cSql += " AND BA1_CODINT = '" + cCodInt + "' " 
	cSql += " AND BA1_CODEMP = '" + cCodEmp + "' " 
	cSql += " AND BA1_VERCON = '" + cVerCon + "' " 
	cSql += " AND BA1_SUBCON = '" + cSubCon + "' " 
	cSql += " AND BA1_VERSUB = '" + cVerSub + "' " 
	cSql += " AND BA1_MATRIC = '" + cMatric + "' " 
	cSql += " AND ( "
	cSql += "        (BA1_CODPLA = '" + cCodPro + "'	AND BA1_VERSAO = '" + cVerPro + "'	) "
	cSql += " 			OR (BA1_CODPLA = '' AND BA3_CODPLA = '" + cCodPro + "' AND BA3_VERSAO = '" + cVerPro + "' )"
	cSql += "      )"
ElseIf cTipo == "5" //Produto
	cSql += " AND ( "
	cSql += "        (BA1_CODPLA = '" + cCodPro + "'	AND BA1_VERSAO = '" + cVerPro + "'	) "
	cSql += " 			OR (BA1_CODPLA = '' AND BA3_CODPLA = '" + cCodPro + "' AND BA3_VERSAO = '" + cVerPro + "' )"
	cSql += "      )"
EndIf

cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cTrb,.F.,.T.)

lRet := !(cTrbPla)->(Eof())

Return lRet





Function P295BenNIO(lJob)

Default lJob := .F.

If lJob
	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Inicio PLJOBNIO",ARQUIVO_LOG)

	RpcSetType(3)
	RpcSetEnv(cEmp,cFil,,,'PLS')
	
	PlsAtuMonitor(1,"PLJOBNIO")
EndIf
	
	lTemBenef := .F.
	    	
	If CarregaCarencia(BDL->BDL_CODIGO)
    	Do While !TRBCAR->(Eof())
    		Do Case
				//Se encontrar parametrizacao para o procedimento, tem cobertura e ve a carencia...
				Case !Empty(TRBCAR->BFG_CLACAR)
					//Seleciono os beneficiários por matrícula
					lTemBenef := CarregaBenef("TRBBEN","3",TRBCAR->BFG_CODINT,,,TRBCAR->BFG_CODEMP,TRBCAR->BFG_MATRIC,TRBCAR->BFG_TIPREG)
				//Se encontrar o grupo de cobertura na familia, tem cobertura.
				Case !Empty(TRBCAR->BFD_CLACAR)
					//Seleciono os beneficiários por matrícula da família
					lTemBenef := CarregaBenef("TRBBEN","2",TRBCAR->BFD_CODINT,,,TRBCAR->BFD_CODEMP,TRBCAR->BFD_MATRIC)
				//Se encontrar o procedimentos no contrato/sub, tem cobertura...
				Case !Empty(TRBCAR->BT8_CLACAR)
					//Seleciono os beneficiários por contrato
					lTemBenef := CarregaBenef("TRBBEN","4",TRBCAR->BT8_CODINT,TRBCAR->BT8_CODPRO,TRBCAR->BT8_VERPRO,TRBCAR->BT8_CODIGO,;
										,,TRBCAR->BT8_NUMCON,TRBCAR->BT8_VERCON,TRBCAR->BT8_SUBCON,TRBCAR->BT8_VERSUB)
				//Se encontrar parametrizacao diretamente no produto do usuario, tem cobertura e ve a carencia...
				Case !Empty(TRBCAR->BB2_CLACAR)
					//Busca os beneficiários por produto
					lTemBenef := CarregaBenef("TRBBEN","5",,TRBCAR->BB2_CODIGO,TRBCAR->BB2_VERSAO)
				//Se encontrar o grupo de cobertura no produto, tem cobertura.
				Case !Empty(TRBCAR->BG8_CLACAR)
					PLBG8NIO(nOpc,TRBCAR->BG8_CODPAD,TRBCAR->BG8_CODPSA,TRBCAR->(BG8_CODINT+BG8_CODGRU))
					lTemBenef := .F.
				//Se encontrar o grupo de cobertura no produto, tem cobertura.
				Case !Empty(TRBCAR->BR8_CLACAR)
										
			EndCase
			
			//Passo cada beneficiário e suas coberturas para o NIO
			If lTemBenef
				Do While !TRBBEN->(Eof()) 
					
					CarAtuNIO("4","TRBBEN",nOpc,dDataBase)
						
					TRBBEN->(DbSkip())
				EndDo
			EndIf
			
			TRBCAR->(DbSkip())
		EndDo
	EndIf //CarregaCarencia()
	
If lJob
	PlsLogFil("[" + DTOS(Date()) + " " + Time() + "] Fim PLJOBNIO",ARQUIVO_LOG)
EndIf

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlsAtuMonitor

Funcao criada para atualizar mensagem de observacao no servidor

@param nQtdeReg		Quantidade de registros processados
@param cMsg			Mensagem informativa 

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PlsAtuMonitor(nTerminal,cMsg)
Default nTerminal	:= 0
Default cMsg		:= ""

	If nTerminal % 1 == 0

		PtInternal(1,AllTrim(cMsg))
	
	EndIf

Return Nil