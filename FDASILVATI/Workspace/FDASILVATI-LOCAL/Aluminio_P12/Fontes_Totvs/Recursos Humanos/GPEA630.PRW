#INCLUDE "GPEA630.ch"
#Include "fileio.ch"
#Include "fivewin.ch"
#INCLUDE "GPEA630.CH"
#INCLUDE "PONCALEN.CH"
#INCLUDE "FWBROWSE.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gpea630  ³ Autor ³ Equipe RH             ³ Data ³  08/12/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consulta Lancamentos (Recibo de Pagamento)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data     ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Natie       ³ 16/03/04 |fnc No|Utiliza fBuscaSal e fBuscaFunc - Traz     ³±±
±±³            ³          |1027  |Funcao e Salario do Mes de referencia     ³±±
±±³Natie       ³ 16/03/04 |      |Acerto na Tela                            ³±±
±±³Tania       ³28/04/2006³092133³Acertada leitura da SRI pelo indice 1, na ³±±
±±³            ³          ³------³consulta do recibo de 13o.                ³±±
±±³Luiz Gustavo|08/12/2006³Melhor³ Inclusao da funcao MenuDef() para        ³±±  
±±³    	       ³----------³------| versao 9.12                              |±±
±±³Silvia      |17/04/2007³124251³ Inicializacao de variavel - Paraguai     ³±±  
±±³Pedro Eloy  ³14/11/2007³136097³Feito o filtro p/ tratar a filial do usua.³±±
±±³Marcelo     ³16/06/2009|013319|Ajuste em FFilterTo e implementacao da    ³±±
±±³            ³          |  2009|variavel cFiltraRh para conservar o filtro³±±
±±³            ³          |      |do usuario ao navegar pelos registros.    ³±±
±±³Luis Ricardo³30/11/2010|027454|A linha do aSort da funcao a630MontaCols	³±±
±±³Cinalli     ³          |  2010|foi comentada para permitir a visualizacao³±±
±±³            ³          |      |das verbas na sequencia de PROVENTOS,		³±±
±±³            ³          |      |DESCONTOS e BASES.						³±±
±±³Allyson M   ³17/05/2012|012856|Ajuste na validacao da variavel cSemana.  ³±±
±±³            ³          |  2012|Retirada da validacao que e' digitada pois³±±
±±³            ³          |TFACW6|pode se cadastrar qualquer no. na semana. ³±±
±±³Gustavo M.  ³05/09/2012|TFRWBN|Ajuste para corrigir error.log ao trocar 	³±±
±±³            ³          |      |o registro								³±±
±±³Allyson M   ³27/08/2013|TGWGPD|Ajuste p/ tratamento do campo M0_CEI no   ³±±
±±³            ³          |      |array aInfo.								³±±
±±³Renan Borges³28/10/2014³TPCX44³Alterada a rotina para FwBrowse, pois na  ³±±
±±³            ³          ³  	 ³MBrowse se possuir 1 filtro no fonte a    ³±±
±±³            ³          ³  	 ³opcao filtro nao e apresentada no browse. ³±±
±±³Renan Borges³11/11/2014³TPCX44³Executado filtro dentro da visualização   ³±±
±±³            ³          ³  	 ³dos recibos de pagamento, para filtrar    ³±±
±±³            ³          ³  	 ³igualmente apenas os registros filtrados  ³±±
±±³            ³          ³  	 ³no browse.                                ³±±
±±³Mariana M   ³15/12/2014|TRAUW3|Ajuste para que, ao visualizar um recibo  ³±±
±±³            ³          |      |de pagamento, o sistema mostre o recibo do³±±
±±³            ³          |      |funcionário posicionado   				³±±
±±³Allyson M   ³04/12/2015|TTQZAH|Ajuste na exibicao do recibo de folha e 13³±±
±±³            ³          |      |p/ correta exibicao dos lancamentos do 13:³±±
±±³            ³          |      |se houve antecipacao de 13 nas ferias, os	³±±
±±³            ³          |      |lancamentos somente serao exibidos na 	³±±
±±³            ³          |      |folha; e se houve calculo do 13, esses	³±±
±±³            ³          |      |lancamentos somente serao exibidos no 13	³±±
±±³Allyson M   ³08/03/2016|TUPUJ6|Ajuste na exibicao do recibo de folha p/  ³±±
±±³            ³          |      |correta exibicao dos lancamentos do 13, se³±±
±±³            ³          |      |o pagamento foi realizado na folha        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Gpea630(nOpcAuto,nOpAuto)

Private oBrwSRA

Private cFiltraSRA				//Variavel para filtro
Private aIndexSRA	:= {}		//Variavel Para Filtro
Private bFiltraBrw 	:= {|| Nil}	//Variavel para Filtro


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotina := MenuDef() // ajuste para versao 9.12 - chamada da funcao MenuDef() que contem aRotina

cCadastro := OemToAnsi(STR0003) //"Recibo de Pagamento"

dbSelectArea("SR3")

If nOpcAuto <> Nil
	Do Case
		Case nOpcAuto == 3
			INCLUI := .T.
			ALTERA := .F.
		Case nOpcAuto == 4
			INCLUI := .F.
			ALTERA := .T.
		OtherWise	
			INCLUI := .F.
			ALTERA := .F.
	EndCase		

	dbSelectArea('SRA')
	nPos := Ascan(aRotina,{|x| x[4]== nOpcAuto},nOpAuto)
	If ( nPos <> 0 )
		bBlock := &( "{ |a,b,c,d,e| " + aRotina[ nPos,2 ] + "(a,b,c,d,e) }" )
		Eval( bBlock, Alias(), (Alias())->(Recno()),nPos)
	EndIf
Else

	//Monta o Browse
	oBrwSRA:= FwMBrowse():New()
	oBrwSRA:SetAlias( 'SRA' )
	oBrwSRA:SetDescription(cCadastro) 		//"Cadastro de Funcionarios"	

	GpLegend(@oBrwSRA,.T.)
	oBrwSRA:SetmenuDef( 'GPEA010' )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o Arquivo Esta Vazio                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !ChkVazio("SRA")
		Return
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFiltraRh 	:= CHKRH("GPEA630","SRA","1")
	cFiltraRh 	+= If( !Empty( cFiltraRh ), '.And. SRA->RA_FILIAL $ fValidFil()', 'SRA->RA_FILIAL $ fValidFil()' )	
	oBrwSRA:SetFilterDefault(cFiltraRh)   
	oBrwSRA:Activate()
	
EndIf

bFiltraBrw := {||oBrwSRA:ExecuteFilter(.T.)}
	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp630Vis  ³ Autor ³ Equipe RH             ³ Data ³ 08/12/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Consulta de lancamentos                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ gp630Vis(ExpC1,ExpN1,ExpN2)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPE                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
FUNCTION gp630Vis(cAlias,nReg,nOpcx)

Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local bSet15		:= { || NIL }
Local bSet24		:= { || NIL }
Local nSavRec
Local cMat			:= SRA->RA_MAT
Local aPesqIdx 		:= {}
Local aPesqOrd		:= {}
Local lSeeAll		:= .T.
Local cPesqOrd      
Local cPesqCampo	:= space(40)
Local cFuncionario
Local cDescFil
Local cFuncao
Local cDescEnd
Local cDescCGC
Local cSalario
Local dDtReferencia	:= cTod("")
Local cSemana 		:= space(02)
Local cTipo         := ""
Local aTipo 		:= {"Folha","Adto.","1a Parc","2a Parc"}
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Objetos          ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Local oFont
Local oGroup
Local oGet
Local oDlg     
Local oBtnPgNext
Local oBtnPgPrev
Local oBntNext
Local oBntPrev
Local oPesqCbx
Local oPesqGet 
Local oFuncao     
Local oSalario
Local oFunc   
Local odtRef
Local oSemana
Local oTipo
Local oTotLiq 
Local oTotdesc 	
Local oTotProv 	
Local lAxPesqui :=.F. 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Blocos de Codigo                                            ³
//³================                                            ³
//³Serao utilizados na acao do botoes de movimentacao, "Avanca"³
//³"Retrocede", "Avanca Todos" e "Retrocede Todos".            ³
//³O Bloco "bFica" sera utilizado quando forem alterados os    ³
//³campos data de referencia, semana e tipo de lancamento.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local bRetrocOne := {|| FFilterTo(), SRA->( dbskip(-1) ),aCols:= {}, a630AtualFunc(@cDescFil,@cDescEnd,@cDescCGC,@cFuncionario,@cFuncao,@cSalario,dDtReferencia,cSemana,cTipo),oGet:oBrowse:Refresh(),oDLG:Refresh()}
Local bRetrocAll := {|| FFilterTo(), SRA->( dbGoTop() ),aCols:= {}, a630AtualFunc(@cDescFil,@cDescEnd,@cDescCGC,@cFuncionario,@cFuncao,@cSalario,dDtReferencia,cSemana,cTipo),oGet:oBrowse:Refresh(),oDLG:Refresh()}
Local bAvancaOne := {|| FFilterTo(), SRA->( dbskip() ),If( SRA->(! EOF()),aCols:= {},.T.),a630AtualFunc(@cDescFil,@cDescEnd,@cDescCGC,@cFuncionario,@cFuncao,@cSalario,dDtReferencia,cSemana,cTipo),oGet:oBrowse:Refresh(),oDLG:Refresh()}
Local bAvancaAll := {|| FFilterTo(), SRA->( dbGoBottom()),aCols:= {},a630AtualFunc(@cDescFil,@cDescEnd,@cDescCGC,@cFuncionario,@cFuncao,@cSalario,dDtReferencia,cSemana,cTipo),oGet:oBrowse:Refresh(),oDLG:Refresh()}
Local bFica      := {|| a630AtualFunc(@cDescFil,@cDescEnd,@cDescCGC,@cFuncionario,@cFuncao,@cSalario,@dDtReferencia,cSemana,cTipo),If(lDaRefresh,(oGet:oBrowse:Refresh(),oDLG:Refresh()),.t.)}

Private aInfo		:= {}
Private aCodFol		:= {}
Private nTotLiq 	:= 0
Private nTotdesc 	:= 0
Private	nTotProv 	:= 0
Private aCols   	:= {}
Private cFilAnterior:= ""
Private dReferAnt	:= ctod("")
Private cSemAnt		:= space(02)
Private cTipoAnt	:= space(06)
Private lDaRefresh 	:= .F.	
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Salva a integridade dos dados                                         ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
nSavRec         := RecNo()
cAlias          := "SRC"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aTELA[0,0],aGETS[0],aHeader[0],nUsado:=0

Eval(bFiltraBrw)
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o cabecalho                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("Sx2")
dbSeek(cAlias)
         
aHeader := Array( 6 , __ELEMENTOS_AHEADER__ )

aHeader[ 1 , __AHEADER_TITLE__		]	:= STR0004
aHeader[ 1 , __AHEADER_FIELD__		]	:= "RC_PD"
aHeader[ 1 , __AHEADER_PICTURE__	]	:= GetSx3Cache( "RC_PD" , "X3_PICTURE" ) 
aHeader[ 1 , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RC_PD" , "X3_TAMANHO" )
aHeader[ 1 , __AHEADER_DEC__		]	:= 0
aHeader[ 1 , __AHEADER_VALID__		]	:= ""
aHeader[ 1 , __AHEADER_USE__		]	:= "û" 
aHeader[ 1 , __AHEADER_TYPE__		]	:= GetSx3Cache( "RC_PD" , "X3_TIPO" ) 
aHeader[ 1  , __AHEADER_F3__		]	:= GetSx3Cache( "RC_PD" , "X3_F3"	 ) 
aHeader[ 1 , __AHEADER_CONTEXT__	]	:= ""
aHeader[ 1 , __AHEADER_CBOX__		]	:= ""
aHeader[ 1 , __AHEADER_INITPAD__	]	:= ""
aHeader[ 1 , __AHEADER_WHEN__		]	:= ""
aHeader[ 1 , __AHEADER_VISUAL__		]	:= "V"
aHeader[ 1 , __AHEADER_VLDUSR__		]	:= ""
aHeader[ 1 , __AHEADER_RESERV16__	]	:= ""
aHeader[ 1 , __AHEADER_RESERV17__	]	:= .F.

aHeader[ 2 , __AHEADER_TITLE__		]	:= STR0005
aHeader[ 2 , __AHEADER_FIELD__		]	:= "RC_DESCPD"
aHeader[ 2 , __AHEADER_PICTURE__	]	:= GetSx3Cache( "RC_DESCPD" , "X3_PICTURE" ) 
aHeader[ 2 , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RC_DESCPD" , "X3_TAMANHO" )
aHeader[ 2 , __AHEADER_DEC__		]	:= 0
aHeader[ 2 , __AHEADER_VALID__		]	:= ""
aHeader[ 2 , __AHEADER_USE__		]	:= "û" 
aHeader[ 2 , __AHEADER_TYPE__		]	:= GetSx3Cache( "RC_DESCPD" , "X3_TIPO" ) 
aHeader[ 2  , __AHEADER_F3__		]	:= ""
aHeader[ 2 , __AHEADER_CONTEXT__	]	:= ""
aHeader[ 2 , __AHEADER_CBOX__		]	:= ""
aHeader[ 2 , __AHEADER_INITPAD__	]	:= ""
aHeader[ 2 , __AHEADER_WHEN__		]	:= ""
aHeader[ 2 , __AHEADER_VISUAL__		]	:= "V"
aHeader[ 2 , __AHEADER_VLDUSR__		]	:= ""
aHeader[ 2 , __AHEADER_RESERV16__	]	:= ""
aHeader[ 2 , __AHEADER_RESERV17__	]	:= .F.

aHeader[ 3 , __AHEADER_TITLE__		]	:= STR0006
aHeader[ 3 , __AHEADER_FIELD__		]	:= "RC_HORAS"
aHeader[ 3 , __AHEADER_PICTURE__	]	:= GetSx3Cache( "RC_HORAS" , "X3_PICTURE" ) 
aHeader[ 3 , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RC_HORAS" , "X3_TAMANHO"  )
aHeader[ 3 , __AHEADER_DEC__		]	:= GetSx3Cache( "RC_HORAS" , "X3_DECIMAL"  )
aHeader[ 3 , __AHEADER_VALID__		]	:= ""
aHeader[ 3 , __AHEADER_USE__		]	:= "û" 
aHeader[ 3 , __AHEADER_TYPE__		]	:= GetSx3Cache( "RC_HORAS" , "X3_TIPO" ) 
aHeader[ 3  , __AHEADER_F3__		]	:= ""
aHeader[ 3 , __AHEADER_CONTEXT__	]	:= ""
aHeader[ 3 , __AHEADER_CBOX__		]	:= ""
aHeader[ 3 , __AHEADER_INITPAD__	]	:= ""
aHeader[ 3 , __AHEADER_WHEN__		]	:= ""
aHeader[ 3 , __AHEADER_VISUAL__		]	:= "V"
aHeader[ 3 , __AHEADER_VLDUSR__		]	:= ""
aHeader[ 3 , __AHEADER_RESERV16__	]	:= ""
aHeader[ 3 , __AHEADER_RESERV17__	]	:= .F.

aHeader[ 4 , __AHEADER_TITLE__		]	:= STR0007
aHeader[ 4 , __AHEADER_FIELD__		]	:= "RC_VALOR"
aHeader[ 4 , __AHEADER_PICTURE__	]	:= GetSx3Cache( "RC_VALOR" , "X3_PICTURE" ) 
aHeader[ 4 , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RC_VALOR" , "X3_TAMANHO"  )
aHeader[ 4 , __AHEADER_DEC__		]	:= GetSx3Cache( "RC_VALOR" , "X3_DECIMAL"  )
aHeader[ 4 , __AHEADER_VALID__		]	:= ""
aHeader[ 4 , __AHEADER_USE__		]	:= "û" 
aHeader[ 4 , __AHEADER_TYPE__		]	:= GetSx3Cache( "RC_VALOR" , "X3_TIPO" ) 
aHeader[ 4  , __AHEADER_F3__		]	:= ""
aHeader[ 4 , __AHEADER_CONTEXT__	]	:= ""
aHeader[ 4 , __AHEADER_CBOX__		]	:= ""
aHeader[ 4 , __AHEADER_INITPAD__	]	:= ""
aHeader[ 4 , __AHEADER_WHEN__		]	:= ""
aHeader[ 4 , __AHEADER_VISUAL__		]	:= "V"
aHeader[ 4 , __AHEADER_VLDUSR__		]	:= ""
aHeader[ 4 , __AHEADER_RESERV16__	]	:= ""
aHeader[ 4 , __AHEADER_RESERV17__	]	:= .F.

aHeader[ 5 , __AHEADER_TITLE__		]	:= STR0008
aHeader[ 5 , __AHEADER_FIELD__		]	:= "RC_VALOR"
aHeader[ 5 , __AHEADER_PICTURE__	]	:= GetSx3Cache( "RC_VALOR" , "X3_PICTURE" ) 
aHeader[ 5 , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RC_VALOR" , "X3_TAMANHO"  )
aHeader[ 5 , __AHEADER_DEC__		]	:= GetSx3Cache( "RC_VALOR" , "X3_DECIMAL"  )
aHeader[ 5 , __AHEADER_VALID__		]	:= ""
aHeader[ 5 , __AHEADER_USE__		]	:= "û" 
aHeader[ 5 , __AHEADER_TYPE__		]	:= GetSx3Cache( "RC_VALOR" , "X3_TIPO" ) 
aHeader[ 5  , __AHEADER_F3__		]	:= ""
aHeader[ 5 , __AHEADER_CONTEXT__	]	:= ""
aHeader[ 5 , __AHEADER_CBOX__		]	:= ""
aHeader[ 5 , __AHEADER_INITPAD__	]	:= ""
aHeader[ 5 , __AHEADER_WHEN__		]	:= ""
aHeader[ 5 , __AHEADER_VISUAL__		]	:= "V"
aHeader[ 5 , __AHEADER_VLDUSR__		]	:= ""
aHeader[ 5 , __AHEADER_RESERV16__	]	:= ""
aHeader[ 5 , __AHEADER_RESERV17__	]	:= .F.

aHeader[ 6 , __AHEADER_TITLE__		]	:= STR0009
aHeader[ 6 , __AHEADER_FIELD__		]	:= "RC_VALOR"
aHeader[ 6 , __AHEADER_PICTURE__	]	:= GetSx3Cache( "RC_VALOR" , "X3_PICTURE" ) 
aHeader[ 6 , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RC_VALOR" , "X3_TAMANHO"  )
aHeader[ 6 , __AHEADER_DEC__		]	:= GetSx3Cache( "RC_VALOR" , "X3_DECIMAL"  )
aHeader[ 6 , __AHEADER_VALID__		]	:= ""
aHeader[ 6 , __AHEADER_USE__		]	:= "û" 
aHeader[ 6 , __AHEADER_TYPE__		]	:= GetSx3Cache( "RC_VALOR" , "X3_TIPO" ) 
aHeader[ 6  , __AHEADER_F3__		]	:= ""
aHeader[ 6 , __AHEADER_CONTEXT__	]	:= ""
aHeader[ 6 , __AHEADER_CBOX__		]	:= ""
aHeader[ 6 , __AHEADER_INITPAD__	]	:= ""
aHeader[ 6 , __AHEADER_WHEN__		]	:= ""
aHeader[ 6 , __AHEADER_VISUAL__		]	:= "V"
aHeader[ 6 , __AHEADER_VLDUSR__		]	:= ""
aHeader[ 6 , __AHEADER_RESERV16__	]	:= ""
aHeader[ 6 , __AHEADER_RESERV17__	]	:= .F.

//             Titulo 	, Campo     , Picture          ,Tam,D, Valid          ,Usado,Tipo,Arq } )
//AADD(aHeader,{STR0004 	,"RC_PD"    ,"@!"               ,03,0,"RcPdValid(.t.)","û"  ,"C","SRV",NIL,NIL,NIL }) //"Codigo"
//AADD(aHeader,{STR0005 	,"RC_DESCPD","@!"               ,20,0,""              ,"û"  ,"C",""   ,NIL,NIL,NIL  }) //"Descricao"
//AADD(aHeader,{STR0006	,"RC_HORAS" ,"@E 999.99"        ,06,0,"GP090Pula(.t.)","û"  ,"N",""   ,NIL,NIL,NIL }) //"Referencia"
//AADD(aHeader,{STR0007  	,"RC_VALOR" ,"@E 999,999,999.99",12,2,""              ,"û"  ,"N",""   ,NIL,NIL,NIL }) //"Provento"
//AADD(aHeader,{STR0008  	,"RC_VALOR" ,"@E 999,999,999.99",12,2,"RcPdValid(.t.)","û"  ,"N",""   ,NIL,NIL,NIL }) //"Desconto"
//AADD(aHeader,{STR0009  	,"RC_VALOR" ,"@E 999,999,999.99",12,2,"RcPdValid(.t.)","û"  ,"N",""   ,NIL,NIL,NIL }) //"Bases"
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega as informacoes iniciais das variaveis e da getDados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cDataRef 		:= GetMv("MV_FOLMES")
dDtReferencia	:= cToD("01/"+substr(cDataRef,5,2)+"/"+substr(cDataRef,1,4))
dDtReferencia 	:= If (Empty(ddtreferencia),dDataBase,dDtReferencia)

cFuncionario	:= SRA->RA_MAT +" - "+ SRA->RA_NOME
cFuncao			:= SRA->RA_CODFUNC+" - "+ fDesc( "SRJ" , SRA->RA_CODFUNC, "RJ_DESC" )
cSalario		:= transform(SRA->RA_SALARIO,"@E 999,999,999.99")
                       
dReferAnt		:= dDtReferencia
cTipoAnt		:= "Folha"

//-- Carrega o aInfo com os dados do SIGAMAT.EMP
If fInfo(@aInfo,SRA->RA_FILIAL)
	cFilAnterior:= SRA->RA_FILIAL
	cDescFil 	:= SRA->RA_FILIAL+" - "+ aInfo[03]
	cDescEnd 	:= aInfo[4]          
	cDescCGC 	:= If( Len(aInfo) >= 27 .And. !Empty( aInfo[27] ), aInfo[27], aInfo[8] )
EndIf

If ! Fp_CodFol(@aCodFol,SRA->RA_FILIAL) 
	Return
Endif

a630MontaCols(SRA->RA_FILIAL,cMat,dDtReferencia,"Folha",cSemana)

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize()
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
aAdd( aObjCoords , { 010 , 036 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aAdd( aObjCoords , { 030 , 050 , .T. , .F. } )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra o corpo dos valores variaveis                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nOpca := 0
DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD
DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0003) FROM aAdvSize[7],0 TO aAdvSize[6]+30,aAdvSize[5] OF oMainWnd PIXEL	//"Consulta Lancamentos"

	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Define grupo do cabecalho       ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	@ aObjSize[1,1]+2 , ( aObjSize[1,2]+ 002 )  GROUP oGroup TO ( aObjSize[1,3] - 3 ), (( aObjSize[1,4]*0.33) - 2 ) LABEL OemToAnsi(STR0010) OF oDlg PIXEL	 //"Empresa"
	oGroup:oFont:= oFont
	@ aObjSize[1,1]+2 , ( aObjSize[1,4]*0.33 )  GROUP oGroup TO ( aObjSize[1,3] - 3 ), (( aObjSize[1,4]*0.67) - 2 ) LABEL OemToAnsi(STR0011) OF oDlg PIXEL	 //"Funcionario"
	oGroup:oFont:= oFont
	@ aObjSize[1,1]+2 , ( aObjSize[1,4]*0.67 )  GROUP oGroup TO ( aObjSize[1,3] - 3 ), (  aObjSize[1,4]            ) LABEL OemToAnsi(STR0006) OF oDlg PIXEL	 //"Referencia"
	oGroup:oFont:= oFont

	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Define grupo do rodape          ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	@ (aObjSize[3,1]+03) , (  aObjSize[3,2]+2   ) 	GROUP oGroup TO ( aObjSize[3,3] - 30 ),(( aObjSize[3,4]*0.33) - 2 ) LABEL OemToAnsi(STR0012) OF oDlg PIXEL	 //"Total de Proventos" 
	oGroup:oFont:= oFont 
	@ (aObjSize[3,1]+03) , ( aObjSize[3,4]*0.33 )	GROUP oGroup TO ( aObjSize[3,3] - 30 ),(( aObjSize[3,4]*0.67) - 2 ) LABEL OemToAnsi(STR0013) OF oDlg PIXEL	 //"Total de Descontos"
	oGroup:oFont:= oFont 
	@ (aObjSize[3,1]+03) , ( aObjSize[3,4]*0.67 )	GROUP oGroup TO ( aObjSize[3,3] - 30 ),(  aObjSize[3,4]             )  LABEL OemToAnsi(STR0014) OF oDlg PIXEL	 //"Liquido"
	oGroup:oFont:= oFont 

	@ (aObjSize[3,1]+27) , ( ( aObjSize[3,2]+2		  ) ) 	GROUP oGroup TO ( aObjSize[3,3] +05 ),( (aObjSize[3,4])	  ) LABEL OemToAnsi(STR0025) OF oDlg PIXEL	 //"Pesquisar Funcionarios"
	oGroup:oFont:= oFont 
                                                                                                                                             
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Lista grupo Empresa       ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	@ ( ( aObjSize[1,1] ) +07.5 ) , ( ( aObjSize[1,2] ) + 5 )	SAY  cDescFil	SIZE 146,10 OF oDlg PIXEL FONT oFont
	@ ( ( aObjSize[1,1] ) +14.5 ) , ( ( aObjSize[1,2] ) + 5 )	SAY  cDescEnd 	SIZE 146,10 OF oDlg PIXEL FONT oFont
	@ ( ( aObjSize[1,1] ) +21.5 ) , ( ( aObjSize[1,2] ) + 5 )	SAY  cDescCGC 	SIZE 146,10 OF oDlg PIXEL FONT oFont
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Lista grupo Funcionario   ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	@ ( ( aObjSize[1,1] ) +07.5 ) , ( ( aObjSize[1,4]*0.33 ) + 5 ) SAY  oFunc    Var cFuncionario                       SIZE 146,10 OF oDlg PIXEL FONT oFont 
	@ ( ( aObjSize[1,1] ) +14.5 ) , ( ( aObjSize[1,4]*0.33 ) + 5 ) SAY  oFuncao  Var (OemtoAnsi(STR0015) + cFuncao )    SIZE 146,10 OF oDlg PIXEL FONT oFont
	@ ( ( aObjSize[1,1] ) +21.5 ) , ( ( aObjSize[1,4]*0.33 ) + 5 ) SAY  oSalario Var (OemToAnsi(STR0016)+ "-"+cSalario) SIZE 146,10 OF oDlg PIXEL FONT oFont
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Lista grupo Referencia    ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	@ ( ( aObjSize[1,1] ) + 07.5 ) , (  (aObjSize[1,4]*0.68) )	SAY  STR0017        			SIZE 146,10 OF oDlg PIXEL FONT oFont //"Data  "
	@ ( ( aObjSize[1,1] ) + 14.5 ) , (  (aObjSize[1,4]*0.68) )	MsGet odtRef  VAR dDtReferencia SIZE 40,10 OF oDlg PIXEL FONT oFont valid Gp630Movimenta(bFica)
	@ ( ( aObjSize[1,1] ) + 07.5 ) , (  (aObjSize[1,4]*0.79) )	SAY  STR0018        	   		SIZE 146,10 OF oDlg PIXEL FONT oFont //"Semana "
	@ ( ( aObjSize[1,1] ) + 14.5 ) , (  (aObjSize[1,4]*0.79) )	MsGet oSemana VAR cSemana   	SIZE 10,10 OF oDlg PIXEL FONT oFont PICTURE "99" Valid Gp630Movimenta(bFica)
	@ ( ( aObjSize[1,1] ) + 07.5 ) , (  (aObjSize[1,4]*0.88) )	SAY  STR0019        	   		SIZE 146,10 OF oDlg PIXEL FONT oFont //"Tipo"
    @ ( ( aObjSize[1,1] ) + 14.5 ) , (  (aObjSize[1,4]*0.88) )	MSCOMBOBOX oTipo VAR cTipo ITEMS aTipo  SIZE 30,10 OF oDlg PIXEL FONT oFont valid Gp630Movimenta(bFica)

	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Lista grupo Totais        ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	@ ( ( aObjSize[3,1] ) +10 ) , ( aObjSize[3,4]*0.10 )       SAY  oTotProv VAR nTotProv 	SIZE 146,10 OF oDlg PIXEL FONT oFont Picture "@E 999,999,999.99" 
	@ ( ( aObjSize[3,1] ) +10 ) , ( aObjSize[3,4]*0.43 )       SAY  oTotDesc VAR nTotDESC 	SIZE 146,10 OF oDlg PIXEL FONT oFont Picture "@E 999,999,999.99"
	@ ( ( aObjSize[3,1] ) +10 ) , ( aObjSize[3,4]*0.75 )       SAY  oTotLIq  VAR nTotLiq 		SIZE 146,10 OF oDlg PIXEL FONT oFont Picture "@E 999,999,999.99"

	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Lista Botoes de posicionamento do funcionario ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	@ ( ( aObjSize[3,1] ) +38 ) , ( ( aObjSize[3,2] )+08.96) 	BUTTON oBtnPgPrev 	PROMPT OemToAnsi("<<")	 SIZE 021.5,009 DESIGN ACTION Gp630Movimenta(bRetrocAll) OF oDlg PIXEL
	@ ( ( aObjSize[3,1] ) +38 ) , ( ( aObjSize[3,2] )+29.96)	BUTTON oBtnPrev		PROMPT OemToAnsi("<")	 SIZE 021.5,009 DESIGN ACTION Gp630Movimenta(bRetrocOne) OF oDlg PIXEL
	@ ( ( aObjSize[3,1] ) +38 ) , ( ( aObjSize[3,2] )+50.96)	BUTTON oBntNext 	PROMPT OemToAnsi(">")	 SIZE 021.5,009 DESIGN ACTION Gp630Movimenta(bAvancaOne) OF oDlg PIXEL
	@ ( ( aObjSize[3,1] ) +38 ) , ( ( aObjSize[3,2] )+71.96)	BUTTON oBtnPgNext 	PROMPT OemToAnsi(">>")	 SIZE 021.5,009 DESIGN ACTION Gp630Movimenta(bAvancaALL) OF oDlg PIXEL

    AxPesqOrd("SRA",@aPesqIdx,,lSeeAll,@aPesqOrd)
    cPesqOrd := aPesqOrd[1]

	@ ( ( aObjSize[3,1] ) +36 ) , ( ( aObjSize[3,4] )*0.28) COMBOBOX oPesqCbx VAR cPesqOrd ITEMS aPesqOrd SIZE 100,36 PIXEL OF oDlg ;
	      ON CHANGE If(lAxPesqui,(DbSelectArea(cAlias),DbSetOrder(aPesqIdx[oPesqCbx:nAt][1]),;
	      MbrSetAllCols(cAlias,aIdxCol,,__oObjBrow),__oObjBrow:Refresh()),)

  	@ ( ( aObjSize[3,1] ) +36 ) , ( ( aObjSize[3,4] )*0.28 + 110) MSGET oPesqGet VAR cPesqCampo SIZE 100,09 PIXEL OF oDlg 

    @ ( ( aObjSize[3,1] ) +38 ) , ( ( aObjSize[3,4] )*0.28 + 220) BUTTON "Ok" SIZE 021.5,009 PIXEL OF oDlg ;     //"Pesquisar" 
		      ACTION (AxPesqSeek("SRA",.F.,cPesqCampo,,aPesqIdx,oPesqCbx:nAt,lSeeAll,),Gp630Movimenta(bFica))

	oGet	:= MSGetDados():New(aObjSize[2,1],aObjSize[2,2],aObjSize[2,3],aObjSize[2,4],nOpcx,,,"",.F.,,2)
	
	bSet15	:= {||nopca:=1,oDlg:End()}
	bSet24	:= {||oDlg:End()}

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 ) CENTERED

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da janela                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAlias := "SRA"
dbSelectArea(cAlias)
dbGoTo( nSavRec )
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³a630MontaColsºAutor  ³Microsiga           º Data ³  12/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta o aCols com base nos dados dos lancamentos mensais       º±±
±±º          ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a630MontaCols(cFil,cMatricula,dDataRef,cTipo,cSemana)

Local cDtRef 		:= mesAno(dDataRef)
Local cAcessaSRA  	:= &("{ || " + ChkRH("GPER030","SRA","2") + "}")
Local cAcessaSRC  	:= &("{ || " + ChkRH("GPER030","SRC","2") + "}")
Local cAcessaSRD  	:= &("{ || " + ChkRH("GPER030","SRD","2") + "}")
Local cAcessaSRI  	:= &("{ || " + ChkRH("GPER030","SRI","2") + "}")
Local cNroHoras   	:= &("{ || If(SRC->RC_QTDSEM > 0, SRC->RC_QTDSEM, SRC->RC_HORAS) }")
Local cChave		:= ""
Local cChaveComp  	:= ""                
Local cPD			:= ""
Local aCodBenef		:= {}
Local cMesAnoRef	:= ""
Local cAliasRC		:= ""
Local cAliasRI		:= ""
Local aOrdBagRC    	:= {}
Local aOrdBagRI   	:= {}
Local cArqMovRC    	:= ""
Local cArqMovRI    	:= ""
Local cCompetencia	:= GetMv( "MV_FOLMES",,Space(06) ) 
Local nAteLim 		:= 0
Local nBaseFgts		:= 0
Local nFgts 		:= 0
Local nBaseIr 		:= 0
Local nBaseIrFe 	:= 0
Local nCnt			:= 0
Local lVerLanc		:= .T.
Local nI
Local nHoras	 	:= 0
	
Private aLanca		:={}         // Zera Lancamentos
Private aProve		:={}         // Zera Lancamentos
Private aDesco		:={}         // Zera Lancamentos
Private aBases		:={}         // Zera Lancamentos
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Zera as variaveis totalizadoras  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTotLiq 	:= nTotdesc		:= nTotProv	:= 0

aCols := {}
                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Carrega aCodFol                  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cFil # cFilAnterior
	If ! Fp_CodFol(@aCodFol,cFil) 
		Return
	Endif             
	cFilAnterior:= cFil
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Verifica se existe o arquivo de fechamento do mes informado  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMesAnoRef 	:= StrZero(Month(dDataRef),2) + StrZero(Year(dDataRef),4)

If  MesAno(dDataRef) < cCompetencia
	//-- Abre o SRI
	If cTipo == "2a Parc"
		If !OpenSrc( "13"+Substr(cMesAnoRef,3,4), @cAliasRI, @aOrdBagRI, @cArqMovRI, dDataRef,.F., .T. )
			lVerLanc:= .F.
		EndIf
	Else
		//-- Abre o SRC
		If !OpenSrc( cMesAnoRef, @cAliasRC, @aOrdBagRC, @cArqMovRC, dDataRef, .F.,.T. )
			lVerLanc:= .F.
		EndIf
	EndIf	  
ElseIf ! Empty(cCompetencia)  .And.  MesAno(dDataRef) > cCompetencia 
	cCompetencia 	:= substr(cCompetencia,5,2)+"/"+substr(cCompetencia,1,4) 
	cMesAnoRef		:= substr(cMesAnoRef,1,2)+"/"+substr(cMesAnoRef,3,4) 
    Aviso( STR0020,STR0021+"( "+cMesAnoRef+" )"+STR0022+" ( "+ cCompetencia+" ).", { "Ok" },,STR0023 )   //"Atencao"###"Data de referencia "###" maior que data de competencia em aberto "###"Data de Referencia Invalida"
	dDataRef		:= cToD("01/"+cCompetencia)
	lDaRefresh		:= .T.
EndIf

If lVerLanc
	If cTipo == "Adto." .OR. cTipo == "Folha"  //Folha/Adto./1a Parc/2a Parc
		dbSelectArea("SRC")
		dbSetOrder(1)
		If dbSeek(cFIL + cMatricula)
			While SRC->(!Eof()) .And. SRC->RC_FILIAL+SRC->RC_MAT == cFIL+cMatricula
				If SRC->RC_SEMANA # cSemana
					SRC->(dbSkip())
					Loop
				Endif
			    If !Eval(cAcessaSRC)
			       dbSkip()
			       Loop
			    EndIf
				If (cTipo == "Adto.") .And. (SRC->RC_PD == aCodFol[7,1])      // Desconto de Adto
					fSomaPdRec("P",aCodFol[6,1],Eval(cNroHoras),SRC->RC_VALOR)
					nTOTPROV += SRC->RC_VALOR
				Elseif (cTipo == "Adto.") .And. (SRC->RC_PD == aCodFol[12,1])
					fSomaPdRec("D",aCodFol[9,1],Eval(cNroHoras),SRC->RC_VALOR)
					nTOTDESC += SRC->RC_VALOR
				Elseif (cTipo == "Adto.") .And. (SRC->RC_PD == aCodFol[8,1])
					fSomaPdRec("P",aCodFol[8,1],Eval(cNroHoras),SRC->RC_VALOR)
					nTOTPROV += SRC->RC_VALOR
				Else
					If PosSrv( SRC->RC_PD , SRA->RA_FILIAL , "RV_TIPOCOD" ) == "1"
						If (cTipo # "Adto.") .Or. (cTipo == "Adto." .And. SRV->RV_ADIANTA == "S")
							If cPaisLoc == "PAR" .and. Eval(cNroHoras) == 30
						       LocGHabRea(Ctod("01/"+SubStr(DTOC(dDataRef),4)), Ctod(StrZero(F_ULTDIA(dDataRef),2)+"/"+Strzero(Month(dDataRef),2)+"/"+right(str(Year(dDataRef)),2),"ddmmyy"),@nHoras)
							Else
							   nHoras := Eval(cNroHoras)
							Endif
							fSomaPdRec("P",SRC->RC_PD,nHoras,SRC->RC_VALOR)
							nTOTPROV += SRC->RC_VALOR
						Endif
					Elseif SRV->RV_TIPOCOD == "2"
						If (cTipo # "Adto.") .Or. (cTipo == "Adto." .And. SRV->RV_ADIANTA == "S")
							fSomaPdRec("D",SRC->RC_PD,Eval(cNroHoras),SRC->RC_VALOR)
							nTOTDESC += SRC->RC_VALOR
						Endif
					Elseif SRV->RV_TIPOCOD == "3"
						If (cTipo # "Adto.") .Or. (cTipo == "Adto" .And. SRV->RV_ADIANTA == "S")
							fSomaPdRec("B",SRC->RC_PD,Eval(cNroHoras),SRC->RC_VALOR)
						Endif
					Endif
				Endif
				If cTipo == "Adto"
					If SRC->RC_PD == aCodFol[10,1]
						nBaseIr := SRC->RC_VALOR
					Endif
				ElseIf SRC->RC_PD == aCodFol[13,1]
					nAteLim += SRC->RC_VALOR
				Elseif SRC->RC_PD$ aCodFol[108,1]+'*'+aCodFol[17,1]
					nBaseFgts += SRC->RC_VALOR
				Elseif SRC->RC_PD$ aCodFol[109,1]+'*'+aCodFol[18,1]
					nFgts += SRC->RC_VALOR
				Elseif SRC->RC_PD == aCodFol[15,1]
					nBaseIr += SRC->RC_VALOR
				Elseif SRC->RC_PD == aCodFol[16,1]
					nBaseIrFe += SRC->RC_VALOR
				Endif
				dbSelectArea("SRC")
				dbSkip()
			Enddo
		Endif
	Elseif cTipo == "1a Parc" //1a parcela 13
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Busca os codigos de pensao definidos no cadastro beneficiario³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		fBusCadBenef(@aCodBenef, "131",{aCodfol[172,1]})
		dbSelectArea("SRC")
		dbSetOrder(1)
		If dbSeek(cFIL + cMatricula)
			While SRC->(!Eof()) .And. SRC->RC_FILIAL + SRC->RC_MAT == cFIL + cMatricula
			    If !Eval(cAcessaSRC)
			       dbSkip()
			       Loop
			    EndIf
				If SRC->RC_PD == aCodFol[22,1] .And. !(SRC->RC_TIPO2 $ "K/R")
					fSomaPdRec("P",SRC->RC_PD,Eval(cNroHoras),SRC->RC_VALOR)
					nTOTPROV += SRC->RC_VALOR
				Elseif Ascan(aCodBenef, { |x| x[1] == SRC->RC_PD }) > 0
					fSomaPdRec("D",SRC->RC_PD,Eval(cNroHoras),SRC->RC_VALOR)
					nTOTDESC += SRC->RC_VALOR
				Elseif SRC->RC_PD == aCodFol[108,1] .Or. SRC->RC_PD == aCodFol[109,1] .Or. SRC->RC_PD == aCodFol[173,1] 
					fSomaPdRec("B",SRC->RC_PD,Eval(cNroHoras),SRC->RC_VALOR)
				Endif
					
				If SRC->RC_PD == aCodFol[108,1]
					nBaseFgts := SRC->RC_VALOR
				Elseif SRC->RC_PD == aCodFol[109,1]
					nFgts     := SRC->RC_VALOR
				Endif
				dbSelectArea("SRC")
				dbSkip()
			Enddo
		Endif
	Elseif cTipo == "2a Parc" //Folha/Adto./1a Parc/2a Parc
		dbSelectArea("SRI")
		dbSetOrder(1)
		If dbSeek(cFIL + SRA->RA_MAT)
			While !Eof() .And. SRI->RI_FILIAL + SRI->RI_MAT == SRA->RA_FILIAL + SRA->RA_MAT
			    If !Eval(cAcessaSRI)
			       dbSkip()
			       Loop
			    EndIf
				If PosSrv( SRI->RI_PD , cFIL , "RV_TIPOCOD" ) == "1"
					fSomaPdRec("P",SRI->RI_PD,SRI->RI_HORAS,SRI->RI_VALOR)
					nTOTPROV = nTOTPROV + SRI->RI_VALOR
				Elseif SRV->RV_TIPOCOD == "2"
					fSomaPdRec("D",SRI->RI_PD,SRI->RI_HORAS,SRI->RI_VALOR)
					nTOTDESC = nTOTDESC + SRI->RI_VALOR
				Elseif SRV->RV_TIPOCOD == "3"
					fSomaPdRec("B",SRI->RI_PD,SRI->RI_HORAS,SRI->RI_VALOR)
				Endif
	
				If SRI->RI_PD == aCodFol[19,1]
					nAteLim += SRI->RI_VALOR
				Elseif SRI->RI_PD$ aCodFol[108,1]
					nBaseFgts += SRI->RI_VALOR
				Elseif SRI->RI_PD$ aCodFol[109,1]
					nFgts += SRI->RI_VALOR
				Elseif SRI->RI_PD == aCodFol[27,1]
					nBaseIr += SRI->RI_VALOR
				Endif
				dbSkip()
			Enddo
		Endif
	Endif
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o aCols com os valores calculados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nCnt   :=0    
If cTipo != "1a Parc" .Or. ( cTipo == "1a Parc" .And. nTOTPROV > 0 )
	If len(aProve) > 0
		For nI :=1 to len(aProve)    
			AAdd(aCols,Array(len(aHeader)))
			nCnt++
	
			aCols[nCnt,1] := substr(aProve[nI,1],1,3)  //verba
			aCols[nCnt,2] := substr(aProve[nI,1],4)    //Descricao
			aCols[nCnt,3] := aProve[nI,2]              //quantidade
			aCols[nCnt,4] := aProve[nI,3]              //valor
		Next
	EndIf
	If len(aDesco) >0
		For nI :=1 to len(aDesco)
			AAdd(aCols,Array(len(aHeader)))
			nCnt++
		
			aCols[nCnt,1] := substr(aDesco[nI,1],1,3)
			aCols[nCnt,2] := substr(aDesco[nI,1],4)
			aCols[nCnt,3] := aDesco[nI,2]
			aCols[nCnt,5] := aDesco[nI,3]
		Next
	EndIf
	If len(aBases)>0
		For nI :=1 to len(aBases)
			AAdd(aCols,Array(len(aHeader)))
			nCnt++
		
			aCols[nCnt,1] := substr(aBases[nI,1],1,3)
			aCols[nCnt,2] := substr(aBases[nI,1],4)
			aCols[nCnt,3] := aBases[nI,2]
			aCols[nCnt,6] := aBases[nI,3]
		Next
	EndIf                   
EndIf                   

If len(aCols) == 0
    Aviso( STR0020,STR0024, { "Ok" },, )   //Atencao##"Nao existe lancamentos para este funcionario"
	aCols := GdRmkaCols( aHeader )
EndIf
	
nTotLiq := nTotProv-nTotDesc

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ A linha abaixo foi comentada para permitir a visualizacao	³
//³ das verbas na sequencia PROVENTOS, DESCONTOS E BASES.		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//aSort(aCols,,,{|x,y| x[1]<y[1]})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona arq. defaut do Siga caso Imp. Mov. Anteriores      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty( cAliasRC )
	fFimArqMov( cAliasRC , aOrdBagRC , cArqMovRC )
EndIf

If !Empty( cAliasRI )
	fFimArqMov( cAliasRI , aOrdBagRI , cArqMovRI)
EndIf
	
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao  ³Gp630MovimentaºAutor  ³Microsiga           º Data ³  12/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.   ³ Executa bloco de codigo a cada movimentacao dos botoes de      º±±
±±º        ³ movimentacao.                                                  º±±
±±ÌÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso     ³ AP                                                             º±±
±±ÈÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gp630Movimenta( bFunc )

Eval(bFunc)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao  ³a630AtualFuncºAutor  ³Microsiga           º Data ³  12/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.   ³ Atualiza os dados do funcionario na tela e chama a rotina paraº±±
±±º        ³ refazer o aCols.                                              º±±
±±ÌÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso     ³ AP                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a630AtualFunc(cDescFil,cDescEnd,cDescCGC,cFuncionario,cFuncao,cSalario,dDataRef,cSemana,cTipo)
Local cCodFunc		:= ""		//-- codigo da Funcao do funcionario 
Local cDescFunc		:= ""		//-- Descricao da Funcao do Funcionario 

//Dados da Filial
If SRA->( EOF() )  
    Aviso( STR0020,"Nao ha mais funcionarios para consulta", { "Ok" },, )
	SRA->( dbSkip(-1))
	return
EndIf 
                   
If SRA->RA_FILIAL # cFilAnterior
	If fInfo(@aInfo,SRA->RA_FILIAL)
		cFilAnterior:= SRA->RA_FILIAL
		cDescFil 	:= SRA->RA_FILIAL+" - "+ aInfo[03]
		cDescEnd 	:= aInfo[4]          
		cDescCGC 	:= If( Len(aInfo) >= 27 .And. !Empty( aInfo[27] ), aInfo[27], aInfo[8] )
	EnDif	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se mudou as informacoes de data, semana ou tipo de lancamento³
//³atualiza as informacoes e dá refresh na janela.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lDaRefresh := .F.
If (dDataRef#dReferAnt) .or. (cSemana#cSemAnt) .or. (cTipo#cTipoAnt)
	lDaRefresh 	:= .T.
	dReferAnt	:=	dDataRef                      
	cSemAnt		:= 	cSemana                                 
	cTipoAnt	:= 	cTipo
EndIf		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega Funcao do Funcion. de acordo com a Dt Referencia     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
fBuscaFunc(dDataRef,@cCodFunc, @cDescFunc ) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza os dados do Funcionario.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cFuncionario	:= SRA->RA_MAT +" - " + SRA->RA_NOME
cFuncao 		:= cCodFunc + " - " + cDescFunc 
cSalario		:= transform(fBuscaSal(dDataRef),"@E 999,999,999.99")
nTotLiq			:= nTotProv-nTotDesc

//--cSalario	:= transform(SRA->RA_SALARIO,"@E 999,999,999.99")
//--cFuncao		:= SRA->RA_CODFUNC+" - "+ fDesc( "SRJ" , SRA->RA_CODFUNC, "RJ_DESC" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama funcao para montagem do acols.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
a630MontaCols( SRA->RA_FILIAL,SRA->RA_MAT,@dDataRef,cTipo,cSemana)

Set Filter To

Return

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faço o filtro da filial, devido nao estar tratando na rotina de pesquisa.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Function FFilterTo()
	dbSelectArea("SRA")
Return

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ MenuDef		³Autor³  Luiz Gustavo     ³ Data ³08/12/2006³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Isola opcoes de menu para que as opcoes da rotina possam    ³
³          ³ser lidas pelas bibliotecas Framework da Versao 9.12 .      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA630                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   

Static Function MenuDef()

PRIVATE aRotina := {	{ STR0001 , "PesqBrw" , 0 , 1, ,.F.},;         //"Pesquisar" 
						{ STR0002 , "gp630Vis", 0 , 2} }         //"Visualiza"
						
Return aRotina
