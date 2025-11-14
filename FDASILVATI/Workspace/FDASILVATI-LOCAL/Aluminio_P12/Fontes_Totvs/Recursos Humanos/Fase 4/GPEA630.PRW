#INCLUDE "GPEA1630.ch"
#Include "fileio.ch"
#Include "fivewin.ch"
#INCLUDE "PONCALEN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gpea630  ³ Autor ³ Equipe RH             ³ Data ³ 08/12/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consulta Lancamentos (Recibo de Pagamento)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Natie       ³16/03/04|fnc No|Utiliza fBuscaSal e fBuscaFunc - Traz     ³±±
±±³            ³        |1027  |Funcao e Salario do Mes de referencia     ³±±
±±³Natie       ³16/03/04|      |Acerto na Tela                            ³±±
±±³Kelly       ³24/07/06|      |Ajuste na variavel cNroHoras da funcao    ³±±
±±³            ³        |      |a630MontaCols, para buscar o campo        ³±±
±±³            ³        |      |R?_QTDSEM no lugar de R?_SEQ.             ³±±
±±³Luiz Gustavo|08/01/07³Melhor³Inclusao da funcao MenuDef() para versao  ³±± 
±±³      	   ³--------³------³9.12.                                     ³±±
±±³Silvia      |23/11/07³136572|Substituicao da __AHEADER_RESERV10__      ³±±
±±³			   ³        ³      ³pelo  __AHEADER_CONTEXT__  	              ³±±
±±³Erika       ³26/05/08³------³Alteracao do CH para compatibilizar dicio-³±±
±±³            ³        ³      ³narios Mexico e R 1.2.                    ³±±
±±³Igor Franzoi³14/10/08³      ³Selecao de apenas um roteiro (f30Roteiro) ³±±
±±³Mauricio T. ³21/04/09³9298/ ³Atualizar o roteiro na funcao de atualiza-³±±
±±³            ³        ³2009  ³cao da getdados da variavel de roteiro    ³±±
±±³Valdeci Lira³05/08/09³19437 ³Atualizar o roteiro com a chamada da cons.³±±
±±³            ³        ³2009  ³padrao RCH e tenta encontrar outro roteiro³±±
±±³            ³        ³      ³apenas quando não houver um informado.    ³±±
±±³------------³--------³------³ versao 11.5------------------------------³±±
±±³Emerson     ³24/06/11³014532³Atender a Nova Interface Totvs 11.5 utili-³±±
±±³Campos      ³        ³ /2011³zando a funcao MsAdvSize( p/ flexibilidade³±±
±±³            ³        ³      ³da tela de acordo com a resolucao).       ³±±
±±³M. Silveira ³05/07/12³TFGXD2³Ajuste em gp630Vis para carregar os dados ³±±
±±³            ³        ³      ³dos lancamentos somente quando necessario.³±±
±±³Glaucia M.  ³29/08/12³22238 ³Ajuste na navegacao de funcionarios perte-³±±
±±³            ³        ³TFQWDL³centes a processos diferentes.            ³±±±±±±±±±±±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fabricio &  ³28/02/14³Prj.M_RH001     ³#Implementado apresentacao de novas colunas³±±
±±³Ademar Jr.  ³        ³Req.002100/2101 ³na Consulta do Recibo de Pagto.            ³±±
±±³            ³        ³                ³                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ¿±±
±±³M.Camargo   ³27/05/14³TSKZHG ³Se agrega fecha de admisión en sección     ³±±
±±³Ademar Jr.  ³        ³       ³datos del empleado, y se alinea al izquier-³±±
±±³            ³        ³       ³da dicha sección.                          ³±±
±±³            ³        ³       ³Se inicalizaron las variables Ccateg       ³±±
±±³            ³        ³       ³cRegime, cTpPrev                           ³±±
±±³Cecilia Car.³10/05/17³DHRPAG-³Ajuste para que seja filtrada as filiais   ³±±
±±³            ³        ³300    ³que o usuário não tem acesso.              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Function Gpea630(nOpcAuto,nOpAuto)

LOCAL cFiltraSRA			//Variavel para filtro
LOCAL aIndexSRA	:= {}		//Variavel Para Filtro
                                                                              
Private aRotina := MenuDef() // ajuste para versao 9.12 - chamada da funcao MenuDef() que contem aRotina

cCadastro := OemToAnsi(STR0003) //"Recibo de Pagamento"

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
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SRA")
	mBrowse( 6, 1,22,75,"SRA",,,,,,fCriaCor() )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta o filtro utilizando a funcao FilBrowse                     	   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	EndFilBrw("SRA",aIndexSra)
EndIf	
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
Local cFecAdm		:= DTOC(SRA->RA_ADMISSAO)
Local cMat			:= SRA->RA_MAT
Local cSemana 		:= Space(GetSx3Cache("RCH_NUMPAG", "X3_TAMANHO"))
Local cMes			:= ""
Local cAno			:= ""

Local cCateg:=''
Local cRegime:=''
Local cTpPrev:=''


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
Local oCateg
Local oRegime
Local oFunc   
Local oPeriodo
Local oSemana
Local oRoteiro
Local oTotLiq 
Local oTotdesc 	
Local oTotProv 	
Local oFecAdm
Local lAxPesqui :=.F. 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Blocos de Codigo                                            ³
//³================                                            ³
//³Serao utilizados na acao do botoes de movimentacao, "Avanca"³
//³"Retrocede", "Avanca Todos" e "Retrocede Todos".            ³
//³O Bloco "bFica" sera utilizado quando forem alterados os    ³
//³campos data de referencia, semana e tipo de lancamento.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local bRetrocOne := {|| SRA->( dbskip(-1))	,aCols:= {}, a630AtualFunc(@cDescFil,@cDescEnd,@cDescCGC,@cFuncionario,@cFuncao,@cSalario,cSemana, @cCateg,@cRegime,@cTpPrev),oGet:oBrowse:Refresh(),oDLG:Refresh()}
Local bRetrocAll := {|| SRA->( dbGoTop())	,aCols:= {}, a630AtualFunc(@cDescFil,@cDescEnd,@cDescCGC,@cFuncionario,@cFuncao,@cSalario,cSemana, @cCateg,@cRegime,@cTpPrev),oGet:oBrowse:Refresh(),oDLG:Refresh()}
Local bAvancaOne := {|| SRA->( dbskip())	,If( SRA->(! EOF()),aCols:= {},.T.), a630AtualFunc(@cDescFil,@cDescEnd,@cDescCGC,@cFuncionario,@cFuncao,@cSalario,cSemana, @cCateg,@cRegime,@cTpPrev),oGet:oBrowse:Refresh(),oDLG:Refresh()}
Local bAvancaAll := {|| SRA->( dbGoBottom()),aCols:= {}, a630AtualFunc(@cDescFil,@cDescEnd,@cDescCGC,@cFuncionario,@cFuncao,@cSalario,cSemana, @cCateg,@cRegime,@cTpPrev),oGet:oBrowse:Refresh(),oDLG:Refresh()}
Local bFica      := {|| a630AtualFunc(@cDescFil,@cDescEnd,@cDescCGC,@cFuncionario,@cFuncao,@cSalario,cSemana, @cCateg,@cRegime,@cTpPrev),If(lDaRefresh,(oGet:oBrowse:Refresh(),oDLG:Refresh()),.t.)}
Local cFilterAux := ""

Private aInfo		:= {}
Private aCodFol		:= {}
Private nTotLiq 	:= 0
Private nTotdesc 	:= 0
Private	 nTotProv 	:= 0
Private aCols   	:= {}
Private cFilAnterior:= ""
Private dDataRef	:= cTod("")
Private cProcesso	:= SRA->RA_PROCES
Private cPerAnt		:= Space(GetSx3Cache("RCH_PER", "X3_TAMANHO"))
Private cSemAnt		:= Space(GetSx3Cache("RCH_NUMPAG", "X3_TAMANHO"))
Private cRotAnt		:= Space(GetSx3Cache("RCH_ROTEIR", "X3_TAMANHO"))
Private lDaRefresh 	:= .F.	
Private aPerAberto	:= {}
Private aPerFechado	:= {}
Private cPeriodo	:= Space(GetSx3Cache("RCH_PER", "X3_TAMANHO"))
Private cRoteiro	:= Space(GetSx3Cache("RCH_ROTEIR", "X3_TAMANHO"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³O parametro MV_GSPUBL = "2" identifica que eh GSP-Caixa. Se existir o³
//³parametro MV_VDFLOGO eh porque eh GSP-MP (novo modelo de GSP).       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Private cGsPubl := SuperGetMv("MV_GSPUBL",,"1")
If cGsPubl == "2" .And. GetMv("MV_VDFLOGO",,"0") <> "0"
   cGsPubl := "3"
EndIf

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
	
If Len(fValidFil()) <= 2000
	cFilterAux += If( !( Empty( cFilterAux ) ), ' .And. SRA->RA_FILIAL $ fValidFil() ', ' SRA->RA_FILIAL $ fValidFil() ' )
Else
	cFilterAux += If( !( Empty( cFilterAux ) ), ' .And. !( SRA->RA_FILIAL $ fValidFil(,.T.) ) ', ' !( SRA->RA_FILIAL $ fValidFil(,.T.) ) ' )
EndIf

DbSetFilter({||&cFilterAux},cFilterAux)	
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o cabecalho                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("Sx2")
dbSeek(cAlias)
         
If cGsPubl == "3"
	aHeader := Array( 17 , __ELEMENTOS_AHEADER__ )
Else
	aHeader := Array( 6 , __ELEMENTOS_AHEADER__ )
EndIf

nCol := 1
aHeader[ nCol , __AHEADER_TITLE__		]	:= STR0004
aHeader[ nCol , __AHEADER_FIELD__		]	:= "RC_PD"
aHeader[ nCol , __AHEADER_PICTURE__		]	:= GetSx3Cache( "RC_PD" , "X3_PICTURE" ) 
aHeader[ nCol , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RC_PD" , "X3_TAMANHO" )
aHeader[ nCol , __AHEADER_DEC__			]	:= 0
aHeader[ nCol , __AHEADER_VALID__		]	:= ""
aHeader[ nCol , __AHEADER_USE__			]	:= "û" 
aHeader[ nCol , __AHEADER_TYPE__		]	:= GetSx3Cache( "RC_PD" , "X3_TIPO" ) 
aHeader[ nCol  , __AHEADER_F3__			]	:= GetSx3Cache( "RC_PD" , "X3_F3"	 ) 
aHeader[ nCol , __AHEADER_CONTEXT__		]	:= ""
aHeader[ nCol , __AHEADER_CBOX__		]	:= ""
aHeader[ nCol , __AHEADER_INITPAD__		]	:= ""
aHeader[ nCol , __AHEADER_WHEN__		]	:= ""
aHeader[ nCol , __AHEADER_VISUAL__		]	:= "V"
aHeader[ nCol , __AHEADER_VLDUSR__		]	:= ""
aHeader[ nCol , __AHEADER_RESERV16__	]	:= ""
aHeader[ nCol , __AHEADER_RESERV17__	]	:= .F.
nCol++
aHeader[ nCol , __AHEADER_TITLE__		]	:= STR0005
aHeader[ nCol , __AHEADER_FIELD__		]	:= "RC_DESCPD"
aHeader[ nCol , __AHEADER_PICTURE__		]	:= GetSx3Cache( "RC_DESCPD" , "X3_PICTURE" ) 
aHeader[ nCol , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RC_DESCPD" , "X3_TAMANHO" )
aHeader[ nCol , __AHEADER_DEC__			]	:= 0
aHeader[ nCol , __AHEADER_VALID__		]	:= ""
aHeader[ nCol , __AHEADER_USE__			]	:= "û" 
aHeader[ nCol , __AHEADER_TYPE__		]	:= GetSx3Cache( "RC_DESCPD" , "X3_TIPO" ) 
aHeader[ nCol  , __AHEADER_F3__			]	:= ""
aHeader[ nCol , __AHEADER_CONTEXT__		]	:= ""
aHeader[ nCol , __AHEADER_CBOX__		]	:= ""
aHeader[ nCol , __AHEADER_INITPAD__		]	:= ""
aHeader[ nCol , __AHEADER_WHEN__		]	:= ""
aHeader[ nCol , __AHEADER_VISUAL__		]	:= "V"
aHeader[ nCol , __AHEADER_VLDUSR__		]	:= ""
aHeader[ nCol , __AHEADER_RESERV16__	]	:= ""
aHeader[ nCol , __AHEADER_RESERV17__	]	:= .F.
nCol++
aHeader[ nCol , __AHEADER_TITLE__		]	:= STR0006
aHeader[ nCol , __AHEADER_FIELD__		]	:= "RC_HORAS"
aHeader[ nCol , __AHEADER_PICTURE__		]	:= GetSx3Cache( "RC_HORAS" , "X3_PICTURE" ) 
aHeader[ nCol , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RC_HORAS" , "X3_TAMANHO"  )
aHeader[ nCol , __AHEADER_DEC__			]	:= GetSx3Cache( "RC_HORAS" , "X3_DECIMAL"  )
aHeader[ nCol , __AHEADER_VALID__		]	:= ""
aHeader[ nCol , __AHEADER_USE__			]	:= "û" 
aHeader[ nCol , __AHEADER_TYPE__		]	:= GetSx3Cache( "RC_HORAS" , "X3_TIPO" ) 
aHeader[ nCol  , __AHEADER_F3__			]	:= ""
aHeader[ nCol , __AHEADER_CONTEXT__		]	:= ""
aHeader[ nCol , __AHEADER_CBOX__		]	:= ""
aHeader[ nCol , __AHEADER_INITPAD__		]	:= ""
aHeader[ nCol , __AHEADER_WHEN__		]	:= ""
aHeader[ nCol , __AHEADER_VISUAL__		]	:= "V"
aHeader[ nCol , __AHEADER_VLDUSR__		]	:= ""
aHeader[ nCol , __AHEADER_RESERV16__	]	:= ""
aHeader[ nCol , __AHEADER_RESERV17__	]	:= .F.
nCol++
aHeader[ nCol , __AHEADER_TITLE__		]	:= STR0007
aHeader[ nCol , __AHEADER_FIELD__		]	:= "RC_VALOR"
aHeader[ nCol , __AHEADER_PICTURE__		]	:= GetSx3Cache( "RC_VALOR" , "X3_PICTURE" ) 
aHeader[ nCol , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RC_VALOR" , "X3_TAMANHO"  )
aHeader[ nCol , __AHEADER_DEC__			]	:= GetSx3Cache( "RC_VALOR" , "X3_DECIMAL"  )
aHeader[ nCol , __AHEADER_VALID__		]	:= ""
aHeader[ nCol , __AHEADER_USE__			]	:= "û" 
aHeader[ nCol , __AHEADER_TYPE__		]	:= GetSx3Cache( "RC_VALOR" , "X3_TIPO" ) 
aHeader[ nCol  , __AHEADER_F3__			]	:= ""
aHeader[ nCol , __AHEADER_CONTEXT__		]	:= ""
aHeader[ nCol , __AHEADER_CBOX__		]	:= ""
aHeader[ nCol , __AHEADER_INITPAD__		]	:= ""
aHeader[ nCol , __AHEADER_WHEN__		]	:= ""
aHeader[ nCol , __AHEADER_VISUAL__		]	:= "V"
aHeader[ nCol , __AHEADER_VLDUSR__		]	:= ""
aHeader[ nCol , __AHEADER_RESERV16__	]	:= ""
aHeader[ nCol , __AHEADER_RESERV17__	]	:= .F.
nCol++
aHeader[ nCol , __AHEADER_TITLE__		]	:= STR0008
aHeader[ nCol , __AHEADER_FIELD__		]	:= "RC_VALOR"
aHeader[ nCol , __AHEADER_PICTURE__		]	:= GetSx3Cache( "RC_VALOR" , "X3_PICTURE" ) 
aHeader[ nCol , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RC_VALOR" , "X3_TAMANHO"  )
aHeader[ nCol , __AHEADER_DEC__			]	:= GetSx3Cache( "RC_VALOR" , "X3_DECIMAL"  )
aHeader[ nCol , __AHEADER_VALID__		]	:= ""
aHeader[ nCol , __AHEADER_USE__			]	:= "û" 
aHeader[ nCol , __AHEADER_TYPE__		]	:= GetSx3Cache( "RC_VALOR" , "X3_TIPO" ) 
aHeader[ nCol  , __AHEADER_F3__			]	:= ""
aHeader[ nCol , __AHEADER_CONTEXT__		]	:= ""
aHeader[ nCol , __AHEADER_CBOX__		]	:= ""
aHeader[ nCol , __AHEADER_INITPAD__		]	:= ""
aHeader[ nCol , __AHEADER_WHEN__		]	:= ""
aHeader[ nCol , __AHEADER_VISUAL__		]	:= "V"
aHeader[ nCol , __AHEADER_VLDUSR__		]	:= ""
aHeader[ nCol , __AHEADER_RESERV16__	]	:= ""
aHeader[ nCol , __AHEADER_RESERV17__	]	:= .F.
nCol++
aHeader[ nCol , __AHEADER_TITLE__		]	:= STR0009
aHeader[ nCol , __AHEADER_FIELD__		]	:= "RC_VALOR"
aHeader[ nCol , __AHEADER_PICTURE__		]	:= GetSx3Cache( "RC_VALOR" , "X3_PICTURE" ) 
aHeader[ nCol , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RC_VALOR" , "X3_TAMANHO"  )
aHeader[ nCol , __AHEADER_DEC__			]	:= GetSx3Cache( "RC_VALOR" , "X3_DECIMAL"  )
aHeader[ nCol , __AHEADER_VALID__		]	:= ""
aHeader[ nCol , __AHEADER_USE__			]	:= "û" 
aHeader[ nCol , __AHEADER_TYPE__		]	:= GetSx3Cache( "RC_VALOR" , "X3_TIPO" ) 
aHeader[ nCol  , __AHEADER_F3__			]	:= ""
aHeader[ nCol , __AHEADER_CONTEXT__		]	:= ""
aHeader[ nCol , __AHEADER_CBOX__		]	:= ""
aHeader[ nCol , __AHEADER_INITPAD__		]	:= ""
aHeader[ nCol , __AHEADER_WHEN__		]	:= ""
aHeader[ nCol , __AHEADER_VISUAL__		]	:= "V"
aHeader[ nCol , __AHEADER_VLDUSR__		]	:= ""
aHeader[ nCol , __AHEADER_RESERV16__	]	:= ""
aHeader[ nCol , __AHEADER_RESERV17__	]	:= .F.

If cGsPubl == "3"
	nCol++
	aHeader[ nCol , __AHEADER_TITLE__		]	:= "Tipo"
	aHeader[ nCol , __AHEADER_FIELD__		]	:= "RC_TIPO1"
	aHeader[ nCol , __AHEADER_PICTURE__		]	:= GetSx3Cache( "RC_TIPO1" , "X3_PICTURE" ) 
	aHeader[ nCol , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RC_TIPO1" , "X3_TAMANHO"  )
	aHeader[ nCol , __AHEADER_DEC__			]	:= GetSx3Cache( "RC_TIPO1" , "X3_DECIMAL"  )
	aHeader[ nCol , __AHEADER_VALID__		]	:= ""
	aHeader[ nCol , __AHEADER_USE__			]	:= "û" 
	aHeader[ nCol , __AHEADER_TYPE__		]	:= GetSx3Cache( "RC_TIPO1" , "X3_TIPO" ) 
	aHeader[ nCol  , __AHEADER_F3__			]	:= ""
	aHeader[ nCol , __AHEADER_CONTEXT__		]	:= ""
	aHeader[ nCol , __AHEADER_CBOX__		]	:= ""
	aHeader[ nCol , __AHEADER_INITPAD__		]	:= ""
	aHeader[ nCol , __AHEADER_WHEN__		]	:= ""
	aHeader[ nCol , __AHEADER_VISUAL__		]	:= "V"
	aHeader[ nCol , __AHEADER_VLDUSR__		]	:= ""
	aHeader[ nCol , __AHEADER_RESERV16__	]	:= ""
	aHeader[ nCol , __AHEADER_RESERV17__	]	:= .F.
    nCol++
	aHeader[ nCol , __AHEADER_TITLE__		]	:= "Origem"
	aHeader[ nCol , __AHEADER_FIELD__		]	:= "RC_TIPO2"
	aHeader[ nCol , __AHEADER_PICTURE__		]	:= GetSx3Cache( "RC_TIPO2" , "X3_PICTURE" ) 
	aHeader[ nCol , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RC_TIPO2" , "X3_TAMANHO"  )
	aHeader[ nCol , __AHEADER_DEC__			]	:= GetSx3Cache( "RC_TIPO2" , "X3_DECIMAL"  )
	aHeader[ nCol , __AHEADER_VALID__		]	:= ""
	aHeader[ nCol , __AHEADER_USE__			]	:= "û" 
	aHeader[ nCol , __AHEADER_TYPE__		]	:= GetSx3Cache( "RC_TIPO2" , "X3_TIPO" ) 
	aHeader[ nCol  , __AHEADER_F3__			]	:= ""
	aHeader[ nCol , __AHEADER_CONTEXT__		]	:= ""
	aHeader[ nCol , __AHEADER_CBOX__		]	:= ""
	aHeader[ nCol , __AHEADER_INITPAD__		]	:= ""
	aHeader[ nCol , __AHEADER_WHEN__		]	:= ""
	aHeader[ nCol , __AHEADER_VISUAL__		]	:= "V"
	aHeader[ nCol , __AHEADER_VLDUSR__		]	:= ""
	aHeader[ nCol , __AHEADER_RESERV16__	]	:= ""
	aHeader[ nCol , __AHEADER_RESERV17__	]	:= .F.
	nCol++
	aHeader[ nCol , __AHEADER_TITLE__		]	:= "INSS"
	aHeader[ nCol , __AHEADER_FIELD__		]	:= "RV_INSS"
	aHeader[ nCol , __AHEADER_PICTURE__		]	:= GetSx3Cache( "RV_INSS" , "X3_PICTURE" ) 
	aHeader[ nCol , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RV_INSS" , "X3_TAMANHO"  )
	aHeader[ nCol , __AHEADER_DEC__			]	:= GetSx3Cache( "RV_INSS" , "X3_DECIMAL"  )
	aHeader[ nCol , __AHEADER_VALID__		]	:= ""
	aHeader[ nCol , __AHEADER_USE__			]	:= "û" 
	aHeader[ nCol , __AHEADER_TYPE__		]	:= GetSx3Cache( "RV_INSS" , "X3_TIPO" ) 
	aHeader[ nCol  , __AHEADER_F3__			]	:= ""
	aHeader[ nCol , __AHEADER_CONTEXT__		]	:= ""
	aHeader[ nCol , __AHEADER_CBOX__		]	:= ""
	aHeader[ nCol , __AHEADER_INITPAD__		]	:= ""
	aHeader[ nCol , __AHEADER_WHEN__		]	:= ""
	aHeader[ nCol , __AHEADER_VISUAL__		]	:= "V"
	aHeader[ nCol , __AHEADER_VLDUSR__		]	:= ""
	aHeader[ nCol , __AHEADER_RESERV16__	]	:= ""
	aHeader[ nCol , __AHEADER_RESERV17__	]	:= .F.
	nCol++
	aHeader[ nCol , __AHEADER_TITLE__		]	:= "IR"
	aHeader[ nCol , __AHEADER_FIELD__		]	:= "RV_IR"
	aHeader[ nCol , __AHEADER_PICTURE__		]	:= GetSx3Cache( "RV_IR" , "X3_PICTURE" ) 
	aHeader[ nCol , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RV_IR" , "X3_TAMANHO"  )
	aHeader[ nCol , __AHEADER_DEC__			]	:= GetSx3Cache( "RV_IR" , "X3_DECIMAL"  )
	aHeader[ nCol , __AHEADER_VALID__		]	:= ""
	aHeader[ nCol , __AHEADER_USE__			]	:= "û" 
	aHeader[ nCol , __AHEADER_TYPE__		]	:= GetSx3Cache( "RV_IR" , "X3_TIPO" ) 
	aHeader[ nCol  , __AHEADER_F3__			]	:= ""
	aHeader[ nCol , __AHEADER_CONTEXT__		]	:= ""
	aHeader[ nCol , __AHEADER_CBOX__		]	:= ""
	aHeader[ nCol , __AHEADER_INITPAD__		]	:= ""
	aHeader[ nCol , __AHEADER_WHEN__		]	:= ""
	aHeader[ nCol , __AHEADER_VISUAL__		]	:= "V"
	aHeader[ nCol , __AHEADER_VLDUSR__		]	:= ""
	aHeader[ nCol , __AHEADER_RESERV16__	]	:= ""
	aHeader[ nCol , __AHEADER_RESERV17__	]	:= .F.
	nCol++
	aHeader[ nCol , __AHEADER_TITLE__		]	:= "FER"
	aHeader[ nCol , __AHEADER_FIELD__		]	:= "RV_REFFER"
	aHeader[ nCol , __AHEADER_PICTURE__		]	:= GetSx3Cache( "RV_REFFER" , "X3_PICTURE" ) 
	aHeader[ nCol , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RV_REFFER" , "X3_TAMANHO"  )
	aHeader[ nCol , __AHEADER_DEC__			]	:= GetSx3Cache( "RV_REFFER" , "X3_DECIMAL"  )
	aHeader[ nCol , __AHEADER_VALID__		]	:= ""
	aHeader[ nCol , __AHEADER_USE__			]	:= "û" 
	aHeader[ nCol , __AHEADER_TYPE__		]	:= GetSx3Cache( "RV_REFFER" , "X3_TIPO" ) 
	aHeader[ nCol  , __AHEADER_F3__			]	:= ""
	aHeader[ nCol , __AHEADER_CONTEXT__		]	:= ""
	aHeader[ nCol , __AHEADER_CBOX__		]	:= ""
	aHeader[ nCol , __AHEADER_INITPAD__		]	:= ""
	aHeader[ nCol , __AHEADER_WHEN__		]	:= ""
	aHeader[ nCol , __AHEADER_VISUAL__		]	:= "V"
	aHeader[ nCol , __AHEADER_VLDUSR__		]	:= ""
	aHeader[ nCol , __AHEADER_RESERV16__	]	:= ""
	aHeader[ nCol , __AHEADER_RESERV17__	]	:= .F.
	nCol++
	aHeader[ nCol , __AHEADER_TITLE__		]	:= "13"
	aHeader[ nCol , __AHEADER_FIELD__		]	:= "RV_REF13"
	aHeader[ nCol , __AHEADER_PICTURE__		]	:= GetSx3Cache( "RV_REF13" , "X3_PICTURE" ) 
	aHeader[ nCol , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RV_REF13" , "X3_TAMANHO"  )
	aHeader[ nCol , __AHEADER_DEC__			]	:= GetSx3Cache( "RV_REF13" , "X3_DECIMAL"  )
	aHeader[ nCol , __AHEADER_VALID__		]	:= ""
	aHeader[ nCol , __AHEADER_USE__			]	:= "û" 
	aHeader[ nCol , __AHEADER_TYPE__		]	:= GetSx3Cache( "RV_REF13" , "X3_TIPO" ) 
	aHeader[ nCol  , __AHEADER_F3__			]	:= ""
	aHeader[ nCol , __AHEADER_CONTEXT__		]	:= ""
	aHeader[ nCol , __AHEADER_CBOX__		]	:= ""
	aHeader[ nCol , __AHEADER_INITPAD__		]	:= ""
	aHeader[ nCol , __AHEADER_WHEN__		]	:= ""
	aHeader[ nCol , __AHEADER_VISUAL__		]	:= "V"
	aHeader[ nCol , __AHEADER_VLDUSR__		]	:= ""
	aHeader[ nCol , __AHEADER_RESERV16__	]	:= ""
	aHeader[ nCol , __AHEADER_RESERV17__	]	:= .F.
	nCol++
	aHeader[ nCol , __AHEADER_TITLE__		]	:= "INCORP"
	aHeader[ nCol , __AHEADER_FIELD__		]	:= "RV_INCORP"
	aHeader[ nCol , __AHEADER_PICTURE__		]	:= GetSx3Cache( "RV_INCORP" , "X3_PICTURE" ) 
	aHeader[ nCol , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RV_INCORP" , "X3_TAMANHO"  )
	aHeader[ nCol , __AHEADER_DEC__			]	:= GetSx3Cache( "RV_INCORP" , "X3_DECIMAL"  )
	aHeader[ nCol , __AHEADER_VALID__		]	:= ""
	aHeader[ nCol , __AHEADER_USE__			]	:= "û" 
	aHeader[ nCol , __AHEADER_TYPE__		]	:= GetSx3Cache( "RV_INCORP" , "X3_TIPO" ) 
	aHeader[ nCol  , __AHEADER_F3__			]	:= ""
	aHeader[ nCol , __AHEADER_CONTEXT__		]	:= ""
	aHeader[ nCol , __AHEADER_CBOX__		]	:= ""
	aHeader[ nCol , __AHEADER_INITPAD__		]	:= ""
	aHeader[ nCol , __AHEADER_WHEN__		]	:= ""
	aHeader[ nCol , __AHEADER_VISUAL__		]	:= "V"
	aHeader[ nCol , __AHEADER_VLDUSR__		]	:= ""
	aHeader[ nCol , __AHEADER_RESERV16__	]	:= ""
	aHeader[ nCol , __AHEADER_RESERV17__	]	:= .F.
	nCol++
	aHeader[ nCol , __AHEADER_TITLE__		]	:= "FGTS"
	aHeader[ nCol , __AHEADER_FIELD__		]	:= "RV_FGTS"
	aHeader[ nCol , __AHEADER_PICTURE__		]	:= GetSx3Cache( "RV_FGTS" , "X3_PICTURE" ) 
	aHeader[ nCol , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RV_FGTS" , "X3_TAMANHO"  )
	aHeader[ nCol , __AHEADER_DEC__			]	:= GetSx3Cache( "RV_FGTS" , "X3_DECIMAL"  )
	aHeader[ nCol , __AHEADER_VALID__		]	:= ""
	aHeader[ nCol , __AHEADER_USE__			]	:= "û" 
	aHeader[ nCol , __AHEADER_TYPE__		]	:= GetSx3Cache( "RV_FGTS" , "X3_TIPO" ) 
	aHeader[ nCol  , __AHEADER_F3__			]	:= ""
	aHeader[ nCol , __AHEADER_CONTEXT__		]	:= ""
	aHeader[ nCol , __AHEADER_CBOX__		]	:= ""
	aHeader[ nCol , __AHEADER_INITPAD__		]	:= ""
	aHeader[ nCol , __AHEADER_WHEN__		]	:= ""
	aHeader[ nCol , __AHEADER_VISUAL__		]	:= "V"
	aHeader[ nCol , __AHEADER_VLDUSR__		]	:= ""
	aHeader[ nCol , __AHEADER_RESERV16__	]	:= ""
	aHeader[ nCol , __AHEADER_RESERV17__	]	:= .F.
	nCol++
	aHeader[ nCol , __AHEADER_TITLE__		]	:= "ID"
	aHeader[ nCol , __AHEADER_FIELD__		]	:= "RV_CODFOL"
	aHeader[ nCol , __AHEADER_PICTURE__		]	:= GetSx3Cache( "RV_CODFOL" , "X3_PICTURE" ) 
	aHeader[ nCol , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RV_CODFOL" , "X3_TAMANHO"  )
	aHeader[ nCol , __AHEADER_DEC__			]	:= GetSx3Cache( "RV_CODFOL" , "X3_DECIMAL"  )
	aHeader[ nCol , __AHEADER_VALID__		]	:= ""
	aHeader[ nCol , __AHEADER_USE__			]	:= "û" 
	aHeader[ nCol , __AHEADER_TYPE__		]	:= GetSx3Cache( "RV_CODFOL" , "X3_TIPO" ) 
	aHeader[ nCol  , __AHEADER_F3__			]	:= ""
	aHeader[ nCol , __AHEADER_CONTEXT__		]	:= ""
	aHeader[ nCol , __AHEADER_CBOX__		]	:= ""
	aHeader[ nCol , __AHEADER_INITPAD__		]	:= ""
	aHeader[ nCol , __AHEADER_WHEN__		]	:= ""
	aHeader[ nCol , __AHEADER_VISUAL__		]	:= "V"
	aHeader[ nCol , __AHEADER_VLDUSR__		]	:= ""
	aHeader[ nCol , __AHEADER_RESERV16__	]	:= ""
	aHeader[ nCol , __AHEADER_RESERV17__	]	:= .F.
	nCol++
	aHeader[ nCol , __AHEADER_TITLE__		]	:= "AC.AUX."
	aHeader[ nCol , __AHEADER_FIELD__		]	:= "RV_ACUMAUX"
	aHeader[ nCol , __AHEADER_PICTURE__		]	:= GetSx3Cache( "RV_ACUMAUX" , "X3_PICTURE" ) 
	aHeader[ nCol , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RV_ACUMAUX" , "X3_TAMANHO"  )
	aHeader[ nCol , __AHEADER_DEC__			]	:= GetSx3Cache( "RV_ACUMAUX" , "X3_DECIMAL"  )
	aHeader[ nCol , __AHEADER_VALID__		]	:= ""
	aHeader[ nCol , __AHEADER_USE__			]	:= "û" 
	aHeader[ nCol , __AHEADER_TYPE__		]	:= GetSx3Cache( "RV_ACUMAUX" , "X3_TIPO" ) 
	aHeader[ nCol  , __AHEADER_F3__			]	:= ""
	aHeader[ nCol , __AHEADER_CONTEXT__		]	:= ""
	aHeader[ nCol , __AHEADER_CBOX__		]	:= ""
	aHeader[ nCol , __AHEADER_INITPAD__		]	:= ""
	aHeader[ nCol , __AHEADER_WHEN__		]	:= ""
	aHeader[ nCol , __AHEADER_VISUAL__		]	:= "V"
	aHeader[ nCol , __AHEADER_VLDUSR__		]	:= ""
	aHeader[ nCol , __AHEADER_RESERV16__	]	:= ""
	aHeader[ nCol , __AHEADER_RESERV17__	]	:= .F.
	nCol++
	aHeader[ nCol , __AHEADER_TITLE__		]	:= ""
	aHeader[ nCol , __AHEADER_FIELD__		]	:= "RC_SEQ"
	aHeader[ nCol , __AHEADER_PICTURE__		]	:= GetSx3Cache( "RC_SEQ" , "X3_PICTURE" ) 
	aHeader[ nCol , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RC_SEQ" , "X3_TAMANHO"  )
	aHeader[ nCol , __AHEADER_DEC__			]	:= GetSx3Cache( "RC_SEQ" , "X3_DECIMAL"  )
	aHeader[ nCol , __AHEADER_VALID__		]	:= ""
	aHeader[ nCol , __AHEADER_USE__			]	:= "û" 
	aHeader[ nCol , __AHEADER_TYPE__		]	:= GetSx3Cache( "RC_SEQ" , "X3_TIPO" ) 
	aHeader[ nCol  , __AHEADER_F3__			]	:= ""
	aHeader[ nCol , __AHEADER_CONTEXT__		]	:= ""
	aHeader[ nCol , __AHEADER_CBOX__		]	:= ""
	aHeader[ nCol , __AHEADER_INITPAD__		]	:= ""
	aHeader[ nCol , __AHEADER_WHEN__		]	:= ""
	aHeader[ nCol , __AHEADER_VISUAL__		]	:= "V"
	aHeader[ nCol , __AHEADER_VLDUSR__		]	:= ""
	aHeader[ nCol , __AHEADER_RESERV16__	]	:= ""
	aHeader[ nCol , __AHEADER_RESERV17__	]	:= .F.

EndIf

//-- Carrega o aInfo com os dados do SIGAMAT.EMP
If fInfo(@aInfo,SRA->RA_FILIAL)
	cFilAnterior:= SRA->RA_FILIAL
	cDescFil 	:= SUBSTR(SRA->RA_FILIAL+" - "+ aInfo[03],1,40)	//"PROCURADORIA GERAL DE JUSTICA DO ESTADO DE MATO GROSSO      "
	cDescEnd 	:= SUBSTR(aInfo[4],1,40)          
	cDescCGC 	:= SUBSTR(aInfo[8],1,40)
EndIf

If ! Fp_CodFol(@aCodFol,SRA->RA_FILIAL) 
	Return
Endif

cRoteiro := fGetRotOrdinar()   	// Roteiro Ordinario para o periodo de admissao e aumento
cRotAnt  := cRoteiro

dbSelectArea( "RCH" )
dbSetOrder(5)
dbSeek(xFilial("RCH")+ cProcesso + cRoteiro + Space(8), .F.)
If Eof()
	cRoteiro := Space( GetSx3Cache( "RCH_ROTEIR", "X3_TAMANHO" ) )
	cRotAnt  := cRoteiro
	dbSeek(xFilial("RCH")+ cProcesso + cRoteiro + Space(8), .F.)
EndIf
While !Eof()
	If Empty(RCH->RCH_DTFECH) .AND. (RCH->RCH_PROCES == cProcesso) .And. RCH->RCH_ROTEIR == cRoteiro
		cPeriodo := RCH->RCH_PER
		cPerAnt	 := cPeriodo
		cSemana	 := RCH->RCH_NUMPAG
		cSemAnt	 := cSemana
		Exit
	EndIf
	dbSkip()
EndDo

// Retorna o mes e o ano do periodo selecionado na pergunte.
AnoMesPer(cProcesso, cRoteiro, cPeriodo, @cMes, @cAno, cSemana )
dDataRef := CTOD("01/" + cMes + "/" + cAno)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega as informacoes iniciais das variaveis e da getDados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFuncionario	:= SRA->RA_MAT +" - "+ SRA->RA_NOME
cFuncao			:= SRA->RA_CODFUNC+" - "+ fDesc( "SRJ" , SRA->RA_CODFUNC, "RJ_DESC" )
If cGsPubl == "3"
	cSalario	:= transform(fBuscaSal1(dDataRef,,,.T.),"@E 999,999,999.99")
Else
	cSalario	:= transform(SRA->RA_SALARIO,"@E 999,999,999.99")
EndIf
If cGsPubl == "3"
	cCateg		:= SRA->RA_CATFUNC + "-" + ALLTRIM(POSICIONE("SX5",1,XFILIAL("SX5")+"28"+SRA->RA_CATFUNC,"X5_DESCRI"))
	cRegime		:= If(SRA->RA_REGIME == "1","CLT","Estatutario")
	cTpPrev		:= If(SRA->RA_TPPREVI == "1","RGPS","RPPS")
EndIf

//Carregar os periodos abertos (aPerAberto) e/ou 
// os periodos fechados (aPerFechado), dependendo 
// do periodo (ou intervalo de periodos) selecionado
RetPerAbertFech(cProcesso	,; // Processo selecionado na Pergunte.
				cRoteiro	,; // Roteiro selecionado na Pergunte.
				cPeriodo	,; // Periodo selecionado na Pergunte.
				cSemana		,; // Numero de Pagamento selecionado na Pergunte.
				NIL			,; // Periodo Ate - Passar "NIL", pois neste relatorio eh escolhido apenas um periodo.
				NIL			,; // Numero de Pagamento Ate - Passar "NIL", pois neste relatorio eh escolhido apenas um numero de pagamento.
				@aPerAberto	,; // Retorna array com os Periodos e NrPagtos Abertos
				@aPerFechado ) // Retorna array com os Periodos e NrPagtos Fechados

If Empty( cRoteiro )
	cRoteiro := cRotAnt
EndIf

a630MontaCols(SRA->RA_FILIAL,cMat,dDataRef)

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize()
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 10 , 5 }
aAdd( aObjCoords , { 000 , 035 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aAdd( aObjCoords , { 000 , 020 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 025 , .T. , .F. } )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra o corpo dos valores variaveis                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nOpca := 0
DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD
DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0003) FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL	//"Consulta Lancamentos"

	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Define grupo do cabecalho       ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If !(cGsPubl == "3")
	   	@ aObjSize[1,1] , aObjSize[1,2] GROUP oGroup 		TO aObjSize[1,3],aObjSize[1,4]*0.33 LABEL OemToAnsi(STR0010) OF oDlg PIXEL	 //"Empresa"
		oGroup:oFont:= oFont
		@ aObjSize[1,1] , aObjSize[1,4]*0.335 GROUP oGroup 	TO aObjSize[1,3],aObjSize[1,4]*0.66 LABEL OemToAnsi(STR0011) OF oDlg PIXEL	 //"Funcionario"
		oGroup:oFont:= oFont
		@ aObjSize[1,1] , aObjSize[1,4]*0.665 GROUP oGroup 	TO aObjSize[1,3] ,aObjSize[1,4] 	LABEL OemToAnsi(STR0006) OF oDlg PIXEL	 //"Referencia"
		oGroup:oFont:= oFont
	Else
	   	@ aObjSize[1,1] , aObjSize[1,2] GROUP oGroup 		TO aObjSize[1,3],aObjSize[1,4]*0.25 LABEL OemToAnsi(STR0010) OF oDlg PIXEL	 //"Empresa"
		oGroup:oFont:= oFont
		@ aObjSize[1,1] , aObjSize[1,4]*0.255 GROUP oGroup 	TO aObjSize[1,3],aObjSize[1,4]*0.75 LABEL OemToAnsi("Servidor") OF oDlg PIXEL	 //"Funcionario"
		oGroup:oFont:= oFont
		@ aObjSize[1,1] , aObjSize[1,4]*0.755 GROUP oGroup 	TO aObjSize[1,3] ,aObjSize[1,4] 	LABEL OemToAnsi(STR0006) OF oDlg PIXEL	 //"Referencia"
		oGroup:oFont:= oFont
	EndIf

	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Define grupo do rodape          ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	@ aObjSize[3,1], aObjSize[3,2]+2    	GROUP oGroup TO aObjSize[3,3], aObjSize[3,4]*0.33 LABEL OemToAnsi(STR0012) OF oDlg PIXEL	 //"Total de Proventos" 
	oGroup:oFont:= oFont 
	@ aObjSize[3,1], aObjSize[3,4]*0.335	GROUP oGroup TO aObjSize[3,3], aObjSize[3,4]*0.66 LABEL OemToAnsi(STR0013) OF oDlg PIXEL	 //"Total de Descontos"
	oGroup:oFont:= oFont 
	@ aObjSize[3,1], aObjSize[3,4]*0.665	GROUP oGroup TO aObjSize[3,3], aObjSize[3,4]      LABEL OemToAnsi(STR0014) OF oDlg PIXEL	 //"Liquido"
	oGroup:oFont:= oFont 

	@ aObjSize[4,1], aObjSize[4,2]		   	GROUP oGroup TO aObjSize[4,3], aObjSize[4,4]	  LABEL OemToAnsi(STR0025) OF oDlg PIXEL	 //"Pesquisar Funcionarios"
	oGroup:oFont:= oFont 
                                                                                                                                             
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Lista grupo Empresa       ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	@ aObjSize[1,1]+07.5, aObjSize[1,2]* 1.5	SAY  cDescFil	SIZE 146,10 OF oDlg PIXEL FONT oFont
	@ aObjSize[1,1]+14.5, aObjSize[1,2]* 1.5	SAY  cDescEnd 	SIZE 146,10 OF oDlg PIXEL FONT oFont
	@ aObjSize[1,1]+21.5, aObjSize[1,2]* 1.5	SAY  transform(cDescCGC,"@R 99.999.999/9999-99") 	SIZE 146,10 OF oDlg PIXEL FONT oFont
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Lista grupo Funcionario   ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If !(cGsPubl == "3")
		@ aObjSize[1,1]+07.5, aObjSize[1,4]*0.345 SAY  oFunc    Var cFuncionario							SIZE 146,10 OF oDlg PIXEL FONT oFont 
		@ aObjSize[1,1]+14.5, aObjSize[1,4]*0.345 SAY  oFuncao  Var (OemtoAnsi(STR0015) + cFuncao )			SIZE 146,10 OF oDlg PIXEL FONT oFont
		@ aObjSize[1,1]+21.5, aObjSize[1,4]*0.345 SAY  oSalario Var (OemToAnsi(STR0016)+ "-"+ cSalario )	SIZE 146,10 OF oDlg PIXEL FONT oFont
		
		If cPaisLoc $ "CHI"
			@ aObjSize[1,1]+28.5, aObjSize[1,4]*0.345 SAY  oFecAdm  Var (OemToAnsi(STR0029)+ cFecAdm  )	SIZE 146,10 OF oDlg PIXEL FONT oFont
		EndIF
	Else
		@ aObjSize[1,1]+07.5, aObjSize[1,4]*0.27 SAY  oFunc    Var cFuncionario							SIZE 146,10 OF oDlg PIXEL FONT oFont 
		@ aObjSize[1,1]+14.5, aObjSize[1,4]*0.27 SAY  oFuncao  Var (OemtoAnsi(STR0015) + cFuncao )		SIZE 146,10 OF oDlg PIXEL FONT oFont
		@ aObjSize[1,1]+14.5, aObjSize[1,4]*0.55 SAY  oRegime  Var ('Regime/Previd.: ' + cRegime + "/" + cTpPrev )	SIZE 146,10 OF oDlg PIXEL FONT oFont
		@ aObjSize[1,1]+21.5, aObjSize[1,4]*0.27 SAY  oSalario Var (OemToAnsi(STR0016)+ "-"+ cSalario )	SIZE 146,10 OF oDlg PIXEL FONT oFont
		@ aObjSize[1,1]+21.5, aObjSize[1,4]*0.55 SAY  oCateg   Var ('Categoria: '+cCateg )				SIZE 146,50 OF oDlg PIXEL FONT oFont
	EndIf
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Lista grupo Referencia    ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If !(cGsPubl == "3")
		@ aObjSize[1,1]+07.5, (  (aObjSize[1,4]*0.68) )	SAY   STR0026   			 			SIZE 146,10 OF oDlg PIXEL FONT oFont //"Periodo  "
		@ aObjSize[1,1]+14.5, (  (aObjSize[1,4]*0.68) )	MsGet oPeriodo  VAR cPeriodo F3 "RCH"	SIZE 40,10  OF oDlg PIXEL FONT oFont valid ExistCpo("RCH", cProcesso + cPeriodo, 1) .and. SetRoteiro() .and. Gp630Movimenta(bFica) HASBUTTON
		@ aObjSize[1,1]+07.5, (  (aObjSize[1,4]*0.805) )	SAY   STR0018    			 			SIZE 146,10 OF oDlg PIXEL FONT oFont //"Semana "
		@ aObjSize[1,1]+14.5, (  (aObjSize[1,4]*0.805) )	MsGet oSemana 	VAR cSemana  F3 "RCH01" SIZE 10,10  OF oDlg PIXEL FONT oFont PICTURE "99" Valid ExistCpo("RCH", cProcesso + cPeriodo + cSemana, 1) .and. Gp630Movimenta(bFica) HASBUTTON
		@ aObjSize[1,1]+07.5, (  (aObjSize[1,4]*0.88) )	SAY   STR0019    			 			SIZE 146,10 OF oDlg PIXEL FONT oFont //"Tipo"
	    @ aObjSize[1,1]+14.5, (  (aObjSize[1,4]*0.88) )	MsGet oRoteiro 	VAR cRoteiro 			SIZE 30,10  OF oDlg PIXEL FONT oFont valid f030Roteiro(.T.,,.F.) .and. ExistCpo("SRY", cRoteiro, 1) .and. Gp630Movimenta(bFica)
	Else
		@ aObjSize[1,1]+07.5, (  (aObjSize[1,4]*0.77) )	SAY   STR0026   			 			SIZE 146,10 OF oDlg PIXEL FONT oFont //"Periodo  "
		@ aObjSize[1,1]+14.5, (  (aObjSize[1,4]*0.77) )	MsGet oPeriodo  VAR cPeriodo F3 "RCH"	SIZE 40,10  OF oDlg PIXEL FONT oFont valid ExistCpo("RCH", cProcesso + cPeriodo, 1) .and. SetRoteiro() .and. Gp630Movimenta(bFica) HASBUTTON
		@ aObjSize[1,1]+07.5, (  (aObjSize[1,4]*0.855) )	SAY   STR0018    			 			SIZE 146,10 OF oDlg PIXEL FONT oFont //"Semana "
		@ aObjSize[1,1]+14.5, (  (aObjSize[1,4]*0.855) )	MsGet oSemana 	VAR cSemana  F3 "RCH01" SIZE 10,10  OF oDlg PIXEL FONT oFont PICTURE "99" Valid ExistCpo("RCH", cProcesso + cPeriodo + cSemana, 1) .and. Gp630Movimenta(bFica) HASBUTTON
		@ aObjSize[1,1]+07.5, (  (aObjSize[1,4]*0.92) )	SAY   STR0019    			 			SIZE 146,10 OF oDlg PIXEL FONT oFont //"Tipo"
	    @ aObjSize[1,1]+14.5, (  (aObjSize[1,4]*0.92) )	MsGet oRoteiro 	VAR cRoteiro 			SIZE 30,10  OF oDlg PIXEL FONT oFont valid f030Roteiro(.T.,,.F.) .and. ExistCpo("SRY", cRoteiro, 1) .and. Gp630Movimenta(bFica)
	EndIf
	
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Lista grupo Totais        ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	@ aObjSize[3,1]+10, aObjSize[3,2]*2.5   SAY  oTotProv VAR nTotProv 	SIZE 146,10 OF oDlg PIXEL FONT oFont Picture "@E 999,999,999.99" 
	@ aObjSize[3,1]+10, aObjSize[3,4]*0.35  SAY  oTotDesc VAR nTotDESC 	SIZE 146,10 OF oDlg PIXEL FONT oFont Picture "@E 999,999,999.99"
	@ aObjSize[3,1]+10, aObjSize[3,4]*0.68	SAY  oTotLIq  VAR nTotLiq 	SIZE 146,10 OF oDlg PIXEL FONT oFont Picture "@E 999,999,999.99"

	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³ Lista Botoes de posicionamento do funcionario ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	@ aObjSize[4,1]+10, aObjSize[3,2]+08.96	BUTTON oBtnPgPrev 	PROMPT OemToAnsi("<<")	 SIZE 021.5,009 DESIGN ACTION Gp630Movimenta(bRetrocAll) OF oDlg PIXEL
	@ aObjSize[4,1]+10, aObjSize[3,2]+29.96	BUTTON oBtnPrev		PROMPT OemToAnsi("<")	 SIZE 021.5,009 DESIGN ACTION Gp630Movimenta(bRetrocOne) OF oDlg PIXEL
	@ aObjSize[4,1]+10, aObjSize[3,2]+50.96	BUTTON oBntNext 	PROMPT OemToAnsi(">")	 SIZE 021.5,009 DESIGN ACTION Gp630Movimenta(bAvancaOne) OF oDlg PIXEL
	@ aObjSize[4,1]+10, aObjSize[3,2]+71.96	BUTTON oBtnPgNext 	PROMPT OemToAnsi(">>")	 SIZE 021.5,009 DESIGN ACTION Gp630Movimenta(bAvancaALL) OF oDlg PIXEL

    AxPesqOrd("SRA",@aPesqIdx,,lSeeAll,@aPesqOrd)
    cPesqOrd := aPesqOrd[1]

	@ aObjSize[4,1]+10, aObjSize[3,4]*0.32 COMBOBOX oPesqCbx VAR cPesqOrd ITEMS aPesqOrd SIZE 100,36 PIXEL OF oDlg ;
	      ON CHANGE If(lAxPesqui,(DbSelectArea(cAlias),DbSetOrder(aPesqIdx[oPesqCbx:nAt][1]),;
	      MbrSetAllCols(cAlias,aIdxCol,,__oObjBrow),__oObjBrow:Refresh()),)

  	@ aObjSize[4,1]+10, (aObjSize[3,4]*0.32)+115 MSGET oPesqGet VAR cPesqCampo SIZE 100,09 PIXEL OF oDlg 

    @ aObjSize[4,1]+10, (aObjSize[4,4]*0.32)+215 BUTTON "Ok" SIZE 021.5,009 PIXEL OF oDlg ;     //"Pesquisar" 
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
Function a630MontaCols(cFil,cMatricula,dDataRef)

Local cAcessaSRA  	:= &("{ || " + ChkRH("GPER030","SRA","2") + "}")
Local cAcessaSRC  	:= &("{ || " + ChkRH("GPER030","SRC","2") + "}")
Local cAcessaSRD  	:= &("{ || " + ChkRH("GPER030","SRD","2") + "}")
Local cNroHoras   	:= &("{ || If(aVerbasFunc[nReg,5] > 0, aVerbasFunc[nReg,5], aVerbasFunc[nReg,6]) }")
Local nAteLim 		:= 0
Local nBaseFgts		:= 0
Local nFgts 		:= 0
Local nBaseIr 		:= 0
Local nBaseIrFe 	:= 0
Local nCnt			:= 0
Local nI
Local nReg			:= 0
Local aComplemP		:= {}
Local aComplemD		:= {}
Local aComplemB		:= {}
	
Private aLanca		:={}         // Zera Lancamentos
Private aProve		:={}         // Zera Lancamentos
Private aDesco		:={}         // Zera Lancamentos
Private aBases		:={}         // Zera Lancamentos
 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| Zera as variaveis totalizadoras  |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotLiq	:= nTotdesc	:= nTotProv	:= 0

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

	//Retorna as verbas do funcionario, de acordo com os periodos selecionados
	aVerbasFunc	:= RetornaVerbasFunc(cFil, cMatricula, NIL, cRoteiro, NIL, aPerAberto, aPerFechado)

	For nReg := 1 to Len(aVerbasFunc)
		If (Len(aPerAberto) > 0 .AND. !Eval(cAcessaSRC)) .OR. (Len(aPerFechado) > 0 .AND. !Eval(cAcessaSRD))
			dbSkip()
			Loop
		EndIf

		If PosSrv( aVerbasFunc[nReg,3] , SRA->RA_FILIAL , "RV_TIPOCOD" ) == "1"
			If cPaisLoc == "PAR" .and. Eval(cNroHoras) == 30
		 		LocGHabRea(Ctod("01/"+SubStr(DTOC(dDataRef),4)), Ctod(StrZero(F_ULTDIA(dDataRef),2)+"/"+Strzero(Month(dDataRef),2)+"/"+right(str(Year(dDataRef)),2),"ddmmyy"),@nHoras)
			Else
			   	nHoras := Eval(cNroHoras)
			Endif
			fSomaPdRec("P",aVerbasFunc[nReg,3],nHoras,aVerbasFunc[nReg,7])
			nTOTPROV += aVerbasFunc[nReg,7]
			aadd(aComplemP,{aVerbasFunc[nReg,4],aVerbasFunc[nReg,17]})
		Elseif SRV->RV_TIPOCOD == "2"
			fSomaPdRec("D",aVerbasFunc[nReg,3],Eval(cNroHoras),aVerbasFunc[nReg,7])
			nTOTDESC += aVerbasFunc[nReg,7]
			aadd(aComplemD,{aVerbasFunc[nReg,4],aVerbasFunc[nReg,17]})
		Elseif SRV->RV_TIPOCOD $ "3/4"
			fSomaPdRec("B",aVerbasFunc[nReg,3],Eval(cNroHoras),aVerbasFunc[nReg,7])
			aadd(aComplemB,{aVerbasFunc[nReg,4],aVerbasFunc[nReg,17]})
		Endif   
		
		If aVerbasFunc[nReg,3] $ aCodFol[10,1]+'*'+aCodFol[15,1]+'*'+aCodFol[27,1] 
			nBaseIr += aVerbasFunc[nReg,7]
		ElseIf aVerbasFunc[nReg,3] $ aCodFol[13,1]+'*'+aCodFol[19,1]
			nAteLim += aVerbasFunc[nReg,7]
		Elseif aVerbasFunc[nReg,3] $ aCodFol[108,1]+'*'+aCodFol[17,1]
			nBaseFgts += aVerbasFunc[nReg,7]
		Elseif aVerbasFunc[nReg,3] $ aCodFol[109,1]+'*'+aCodFol[18,1]
			nFgts += aVerbasFunc[nReg,7]
		Elseif aVerbasFunc[nReg,3] == aCodFol[16,1]
			nBaseIrFe += aVerbasFunc[nReg,7]
		Endif
	Next nReg

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o aCols com os valores calculados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nCnt   :=0    
If len(aProve) > 0
	For nI :=1 to len(aProve)    
		AAdd(aCols,Array(len(aHeader)))
		nCnt++
		nCol := 1
		aCols[nCnt,nCol++] := substr(aProve[nI,1],1,3)  //verba
		aCols[nCnt,nCol++] := substr(aProve[nI,1],4)    //Descricao
		aCols[nCnt,nCol++] := aProve[nI,2]              //quantidade
		aCols[nCnt,nCol++] := aProve[nI,3]              //valor
		If cGsPubl == "3"
			nCol += 2
			aCols[nCnt,nCol++] := aComplemP[nI,1]
			aCols[nCnt,nCol++] := aComplemP[nI,2]
			aCols[nCnt,nCol++] := PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_INSS" )
			aCols[nCnt,nCol++] := PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_IR" )
			aCols[nCnt,nCol++] := PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_REFFER" )
			aCols[nCnt,nCol++] := PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_REF13" )
			aCols[nCnt,nCol++] := PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_INCORP" )
			aCols[nCnt,nCol++] := PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_FGTS" )
			aCols[nCnt,nCol++] := PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_CODFOL" )
			aCols[nCnt,nCol++] := ALLTRIM(PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_ACUMAUX" ))
			aCols[nCnt,nCol++] := " 1"
		EndIf
	Next
EndIf
If len(aDesco) >0
	For nI :=1 to len(aDesco)
		AAdd(aCols,Array(len(aHeader)))
		nCnt++
		nCol := 1
		aCols[nCnt,nCol++] := substr(aDesco[nI,1],1,3)
		aCols[nCnt,nCol++] := substr(aDesco[nI,1],4)
		aCols[nCnt,nCol++] := aDesco[nI,2]
		nCol++
		aCols[nCnt,nCol++] := aDesco[nI,3]
		If cGsPubl == "3"
			nCol++
			aCols[nCnt,nCol++] := aComplemD[nI,1]
			aCols[nCnt,nCol++] := aComplemD[nI,2]
			aCols[nCnt,nCol++] := PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_INSS" )
			aCols[nCnt,nCol++] := PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_IR" )
			aCols[nCnt,nCol++] := PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_REFFER" )
			aCols[nCnt,nCol++] := PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_REF13" )
			aCols[nCnt,nCol++] := PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_INCORP" )
			aCols[nCnt,nCol++] := PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_FGTS" )
			aCols[nCnt,nCol++] := PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_CODFOL" )
			aCols[nCnt,nCol++] := ALLTRIM(PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_ACUMAUX" ))
			aCols[nCnt,nCol++] := " 2"
		EndIf
	Next
EndIf
If len(aBases)>0
	For nI :=1 to len(aBases)
		AAdd(aCols,Array(len(aHeader)))
		nCnt++
		nCol := 1
		aCols[nCnt,nCol++] := substr(aBases[nI,1],1,3)
		aCols[nCnt,nCol++] := substr(aBases[nI,1],4)
		aCols[nCnt,nCol++] := aBases[nI,2]
		nCol += 2
		aCols[nCnt,nCol++] := aBases[nI,3]
		If cGsPubl == "3"
			aCols[nCnt,nCol++] := aComplemB[nI,1]
			aCols[nCnt,nCol++] := aComplemB[nI,2]
			aCols[nCnt,nCol++] := PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_INSS" )
			aCols[nCnt,nCol++] := PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_IR" )
			aCols[nCnt,nCol++] := PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_REFFER" )
			aCols[nCnt,nCol++] := PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_REF13" )
			aCols[nCnt,nCol++] := PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_INCORP" )
			aCols[nCnt,nCol++] := PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_FGTS" )
			aCols[nCnt,nCol++] := PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_CODFOL" )
			aCols[nCnt,nCol++] := ALLTRIM(PosSrv( aCols[nCnt,1] , XFILIAL("SRV") , "RV_ACUMAUX" ))
			aCols[nCnt,nCol++] := " 3"
		EndIf
	Next
EndIf                   

If len(aCols) == 0
    Aviso( STR0020,STR0024, { "Ok" },, )   //Atencao##"Nao existe lancamentos para este funcionario"
	aCols := GdRmkaCols( aHeader )
EndIf
	
nTotLiq := nTotProv-nTotDesc
If cGsPubl == "3"
	aSort(aCols,,,{|x,y| x[17]+x[1] < y[17]+y[1]})
Else
	aSort(aCols,,,{|x,y| x[1]<y[1]})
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
Function a630AtualFunc(cDescFil,cDescEnd,cDescCGC,cFuncionario,cFuncao,cSalario,cSemana, cCateg,cRegime,cTpPrev)
Local cCodFunc		:= ""		//-- codigo da Funcao do funcionario 
Local cDescFunc		:= ""		//-- Descricao da Funcao do Funcionario 
Local cMes			:= ""
Local cAno			:= ""

DEFAULT dDataRef := CTOD("01/" + cMes + "/" + cAno)

//Dados da Filial
If SRA->( EOF() )  
    Aviso( STR0020,STR0027, { "Ok" },, )
	SRA->( dbSkip(-1))
	return
EndIf 
                   
If SRA->RA_FILIAL # cFilAnterior
	If fInfo(@aInfo,SRA->RA_FILIAL)
		cFilAnterior:= SRA->RA_FILIAL
		cDescFil 	:= SUBSTR(SRA->RA_FILIAL+" - "+ aInfo[03],1,40)	//"PROCURADORIA GERAL DE JUSTICA DO ESTADO DE MATO GROSSO      "
		cDescEnd 	:= SUBSTR(aInfo[4],1,40)          
		cDescCGC 	:= SUBSTR(aInfo[8],1,40)
	EnDif	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se mudou as informacoes de data, semana ou tipo de lancamento³
//³atualiza as informacoes e dá refresh na janela.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lDaRefresh := .F.
If !(cPeriodo == cPerAnt) .or. !(cSemana == cSemAnt) .or. !(cRoteiro == cRotAnt)
	lDaRefresh 	:= .T.

	If Empty(cRoteiro)	
		// Recupera o roteiro do periodo/numero de pagamento informado.
		cRoteiro	:= gp240RetCont("RCH", 1, xFilial("RCH") + cProcesso + cPeriodo + cSemana, "RCH_ROTEIR")
		If Empty(cRoteiro)
			cRoteiro := SPACE(3)
		EndIf
	EndIf	
	cPerAnt		:=	cPeriodo
	cSemAnt		:= 	cSemana                                 
	cRotAnt		:= 	cRoteiro
	
	// Retorna o mes e o ano do periodo selecionado na pergunte.
	AnoMesPer(cProcesso, cRoteiro, cPeriodo, @cMes, @cAno, cSemana )
	dDataRef := CTOD("01/" + cMes + "/" + cAno)

	//Carregar os periodos abertos (aPerAberto) e/ou 
	// os periodos fechados (aPerFechado), dependendo 
	// do periodo (ou intervalo de periodos) selecionado
	RetPerAbertFech(cProcesso	,; // Processo selecionado na Pergunte.
					cRoteiro	,; // Roteiro selecionado na Pergunte.
					cPeriodo	,; // Periodo selecionado na Pergunte.
					cSemana		,; // Numero de Pagamento selecionado na Pergunte.
					NIL			,; // Periodo Ate - Passar "NIL", pois neste relatorio eh escolhido apenas um periodo.
					NIL			,; // Numero de Pagamento Ate - Passar "NIL", pois neste relatorio eh escolhido apenas um numero de pagamento.
					@aPerAberto	,; // Retorna array com os Periodos e NrPagtos Abertos
					@aPerFechado ) // Retorna array com os Periodos e NrPagtos Fechados
EndIf		

If Empty(dDataRef)
	// Retorna o mes e o ano do periodo selecionado na pergunte.
	AnoMesPer(cProcesso, cRoteiro, cPeriodo, @cMes, @cAno, cSemana )
	dDataRef := CTOD("01/" + cMes + "/" + cAno)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega Funcao do Funcion. de acordo com a Dt Referencia     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
fBuscaFunc(dDataRef, @cCodFunc, @cDescFunc ) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza os dados do Funcionario.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFuncionario	:= SRA->RA_MAT +" - "+ SRA->RA_NOME
//cFuncao 		:= cCodFunc + " - " + cDescFunc 
cFuncao 		:= cCodFunc+" - "+ fDesc( "SRJ", cCodFunc, "RJ_DESC" )
If cGsPubl == "3"
	cSalario	:= transform(fBuscaSal1(dDataRef,,,.T.),"@E 999,999,999.99")
ElseIf !empty(cAno) .AND. !empty(cMes)
	cSalario	:= transform(fBuscaSal(dDataRef),"@E 999,999,999.99")
Else
	cSalario	:= transform(SRA->RA_SALARIO,"@E 999,999,999.99")
Endif   
If cGsPubl == "3"
	cCateg		:= SRA->RA_CATFUNC + "-" + ALLTRIM(POSICIONE("SX5",1,XFILIAL("SX5")+"28"+SRA->RA_CATFUNC,"X5_DESCRI"))
	cRegime		:= If(SRA->RA_REGIME == "1","CLT","Estatutario")
	cTpPrev		:= If(SRA->RA_TPPREVI == "1","RGPS","RPPS")
EndIf
nTotLiq		:= nTotProv-nTotDesc

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama funcao para montagem do acols.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
a630MontaCols( SRA->RA_FILIAL,SRA->RA_MAT,dDataRef)

Return

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ MenuDef		³Autor³  Luiz Gustavo     ³ Data ³08/01/2007³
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
Local aRotina :=   {	{ STR0001 , "PesqBrw" , 0 , 1 , ,.F.},;  //"Pesquisar" 
						{ STR0002 , "gp630Vis", 0 , 2} }   //"Visualiza"

Return aRotina     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEA630   ºAutor  ³Microsiga           º Data ³  08/05/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Seta o roteiro para o retorno da consulta padrao RCH        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function SetRoteiro()   
	If (!(Type("cRoteiro") == "U") .AND. !(Type("RCH->RCH_ROTEIR") == "U"))
		cRoteiro := RCH->RCH_ROTEIR             
	EndIf
Return .T.
