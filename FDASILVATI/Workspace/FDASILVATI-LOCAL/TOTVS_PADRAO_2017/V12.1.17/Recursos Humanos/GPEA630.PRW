#INCLUDE "GPEA1630.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "PONCALEN.CH"
#INCLUDE "FWBROWSE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ Gpea630  ณ Autor ณ Equipe RH             ณ Data ณ 08/12/03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Consulta Lancamentos (Recibo de Pagamento)                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Generico                                                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฑฑ
ฑฑณProgramador  ณ Data   ณchamadoณ  Motivo da Alteracao                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฑฑ
ฑฑณMohanad Odeh ณ22/03/13ณM12RH01ณUnificacao da Folha V12                 ณฑฑ
ฑฑณ             ณ        ณRQ0118 ณ                                        ณฑฑ
ฑฑณWagner Mobileณ28/10/14ณTQXLTU ณAlterada a rotina para FwBrowse, pois naณฑฑ
ฑฑณ             ณ        ณ       ณMBrowse se possuir 1 filtro no fonte a  ณฑฑ
ฑฑณ             ณ        ณ       ณopcao filtro nao e apresentada no browseณฑฑ
ฑฑณRenan Borges ณ27/11/14ณTQXLTU ณExecutado filtro dentro da visualiza็ใo ณฑฑ
ฑฑณ             ณ        ณ       ณdos recibos de pagamento, para filtrar  ณฑฑ
ฑฑณ             ณ        ณ       ณigualmente apenas os registros filtradosณฑฑ
ฑฑณ             ณ        ณ       ณno browse.                              ณฑฑ
ฑฑณGustavo M.   ณ27/01/15ณTRHME5 ณAjuste para n desposicionar registro ao ณฑฑ
ฑฑณ             ณ        ณ       ณvisualizar.							  ณฑ
ฑฑณHenrique V.  ณ20/04/15ณTRYGJU ณCorre็ใo na fun็ใo que retorna a Fun็ใo ณฑฑ
ฑฑณ             ณ        ณ       ณdos funcionแrios quando ้ utilizado os  ณฑฑ
ฑฑณ             ณ        ณ       ณbot๕es na parte de baixo do browse para ณฑฑ
ฑฑณ             ณ        ณ       ณvisualizar os recibos dos funcionแrios  ณฑฑ
ฑฑณVictor A.    ณ26/07/16ณTVLAMV ณAdicionado GET para permitir que o      ณฑฑ
ฑฑณ             ณ        ณ       ณusuแrio informe o processo desejado na  ณฑฑ
ฑฑณ             ณ        ณ       ณfiltragem.							  ณฑฑ
ฑฑณAllyson M    ณ17/08/16ณTVUY47 ณAjuste na chamada de fBuscaSal() p/     ณฑฑ
ฑฑณ             ณ        ณ       ณindicar o retorno do salario base 	  ณฑฑ
ฑฑณGabriel A.   ณ21/12/16ณMRH    ณAjuste para que caso a string retornada ณฑฑ
ฑฑณ             ณ        ณ-3119  ณpela fValidFil() for maior que 2000     ณฑฑ
ฑฑณ             ณ        ณ       ณbytes seja filtrada as filiais que o    ณฑฑ
ฑฑณ             ณ        ณ       ณusuแrio nใo tem acesso.                 ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Gpea630(nOpcAuto,nOpAuto)

LOCAL oBrwSRA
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
	// VERIFICA SE O ARQUIVO ESTA VAZIO
	If !ChkVazio("SRA")
		Return
	Endif

	//Monta o Browse
	oBrwSRA:= FwMBrowse():New()
	oBrwSRA:SetAlias( 'SRA' )
	oBrwSRA:SetDescription(cCadastro) 		//"Cadastro de Funcionarios"	

	GpLegend(@oBrwSRA,.T.)
	oBrwSRA:SetmenuDef( 'GPEA010' )

	// Inicializa o filtro utilizando a funcao FilBrowse
	cFiltraRh 	:= CHKRH("GPEA630","SRA","1")	
	oBrwSRA:SetFilterDefault(cFiltraRh)
	oBrwSRA:Activate()
EndIf	



Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณgp630Vis  ณ Autor ณ Equipe RH             ณ Data ณ 08/12/03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Programa de Consulta de lancamentos                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ gp630Vis(ExpC1,ExpN1,ExpN2)                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 = Alias do arquivo                                   ณฑฑ
ฑฑณ          ณ ExpN1 = Numero do registro                                 ณฑฑ
ฑฑณ          ณ ExpN2 = Numero da opcao selecionada                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ GPE                                                        ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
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
Local cMat			:= SRA->RA_MAT
Local cSemana 		:= Space(GetSx3Cache("RCH_NUMPAG", "X3_TAMANHO"))
Local cMes			:= ""
Local cAno			:= ""
Local oBrwAux
Local oFilAux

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
Local oPeriodo
Local oSemana
Local oRoteiro
Local oTotLiq 
Local oTotdesc 	
Local oTotProv 	
Local oProcesso
Local lAxPesqui :=.F. 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBlocos de Codigo                                            ณ
//ณ================                                            ณ
//ณSerao utilizados na acao do botoes de movimentacao, "Avanca"ณ
//ณ"Retrocede", "Avanca Todos" e "Retrocede Todos".            ณ
//ณO Bloco "bFica" sera utilizado quando forem alterados os    ณ
//ณcampos data de referencia, semana e roteiro.                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local bRetrocOne := {|| SRA->( dbskip(-1))	 ,aCols:= {}, a630AtualFunc(@cDescFil,@cDescEnd,@cDescCGC,@cFuncionario,@cFuncao,@cSalario,cSemana),oGet:oBrowse:Refresh(),oDLG:Refresh()}
Local bRetrocAll := {|| SRA->( dbGoTop())	 ,aCols:= {},a630AtualFunc(@cDescFil,@cDescEnd,@cDescCGC,@cFuncionario,@cFuncao,@cSalario,cSemana),oGet:oBrowse:Refresh(),oDLG:Refresh()}
Local bAvancaOne := {|| SRA->( dbskip())	 ,If( SRA->(! EOF()),aCols:= {},.T.),a630AtualFunc(@cDescFil,@cDescEnd,@cDescCGC,@cFuncionario,@cFuncao,@cSalario,cSemana),oGet:oBrowse:Refresh(),oDLG:Refresh()}
Local bAvancaAll := {|| SRA->( dbGoBottom()),aCols:= {},a630AtualFunc(@cDescFil,@cDescEnd,@cDescCGC,@cFuncionario,@cFuncao,@cSalario,cSemana),oGet:oBrowse:Refresh(),oDLG:Refresh()}
Local bFica      := {|| a630AtualFunc(@cDescFil,@cDescEnd,@cDescCGC,@cFuncionario,@cFuncao,@cSalario,cSemana),If(lDaRefresh,(oGet:oBrowse:Refresh(),oDLG:Refresh()),.t.)}
Local cFilterAux := ""

Private aInfo		:= {}
Private aCodFol		:= {}
Private nTotLiq 	:= 0
Private nTotdesc 	:= 0
Private	nTotProv 	:= 0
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

//SALVA A INTEGRIDADE DOS DADOS
nSavRec         := RecNo()
cAlias          := "SRC"

//MONTA A ENTRADA DE DADOS DO arquivo
Private aTELA[0,0],aGETS[0],aHeader[0],nUsado:=0

oBrwAux    := GetMBrowse()

If oBrwAux != nil
	oFilAux    := oBrwAux:FwFilter()
	If oFilAux != nil
		cFilterAux := oFilAux:GetExprADVPL()
		
		If Len(fValidFil()) <= 2000
			cFilterAux += If( !( Empty( cFilterAux ) ), ' .And. SRA->RA_FILIAL $ fValidFil() ', ' SRA->RA_FILIAL $ fValidFil() ' )
		Else
			cFilterAux += If( !( Empty( cFilterAux ) ), ' .And. !( SRA->RA_FILIAL $ fValidFil(,.T.) ) ', ' !( SRA->RA_FILIAL $ fValidFil(,.T.) ) ' )
		EndIf
		
		DbSetFilter({||&cFilterAux},cFilterAux)
	Endif
Endif

// MONTA O CABECALHO
dbSelectArea("Sx2")
dbSeek(cAlias)
         
aHeader := Array( 6 , __ELEMENTOS_AHEADER__ )

aHeader[ 1 , __AHEADER_TITLE__		]	:= STR0004		// "Codigo"
aHeader[ 1 , __AHEADER_FIELD__		]	:= "RC_PD"
aHeader[ 1 , __AHEADER_PICTURE__	]	:= GetSx3Cache( "RC_PD" , "X3_PICTURE" ) 
aHeader[ 1 , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RC_PD" , "X3_TAMANHO" )
aHeader[ 1 , __AHEADER_DEC__		]	:= 0
aHeader[ 1 , __AHEADER_VALID__		]	:= ""
aHeader[ 1 , __AHEADER_USE__		]	:= "๛" 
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

aHeader[ 2 , __AHEADER_TITLE__		]	:= STR0005		// "Descricao"
aHeader[ 2 , __AHEADER_FIELD__		]	:= "RC_DESCPD"
aHeader[ 2 , __AHEADER_PICTURE__	]	:= GetSx3Cache( "RC_DESCPD" , "X3_PICTURE" ) 
aHeader[ 2 , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RC_DESCPD" , "X3_TAMANHO" )
aHeader[ 2 , __AHEADER_DEC__		]	:= 0
aHeader[ 2 , __AHEADER_VALID__		]	:= ""
aHeader[ 2 , __AHEADER_USE__		]	:= "๛" 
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

aHeader[ 3 , __AHEADER_TITLE__		]	:= STR0006		// "Referencia"
aHeader[ 3 , __AHEADER_FIELD__		]	:= "RC_HORAS"
aHeader[ 3 , __AHEADER_PICTURE__	]	:= GetSx3Cache( "RC_HORAS" , "X3_PICTURE" ) 
aHeader[ 3 , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RC_HORAS" , "X3_TAMANHO"  )
aHeader[ 3 , __AHEADER_DEC__		]	:= GetSx3Cache( "RC_HORAS" , "X3_DECIMAL"  )
aHeader[ 3 , __AHEADER_VALID__		]	:= ""
aHeader[ 3 , __AHEADER_USE__		]	:= "๛" 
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

aHeader[ 4 , __AHEADER_TITLE__		]	:= STR0007		// "Provento"
aHeader[ 4 , __AHEADER_FIELD__		]	:= "RC_VALOR"
aHeader[ 4 , __AHEADER_PICTURE__	]	:= GetSx3Cache( "RC_VALOR" , "X3_PICTURE" ) 
aHeader[ 4 , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RC_VALOR" , "X3_TAMANHO"  )
aHeader[ 4 , __AHEADER_DEC__		]	:= GetSx3Cache( "RC_VALOR" , "X3_DECIMAL"  )
aHeader[ 4 , __AHEADER_VALID__		]	:= ""
aHeader[ 4 , __AHEADER_USE__		]	:= "๛" 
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

aHeader[ 5 , __AHEADER_TITLE__		]	:= STR0008		// "Desconto"
aHeader[ 5 , __AHEADER_FIELD__		]	:= "RC_VALOR"
aHeader[ 5 , __AHEADER_PICTURE__	]	:= GetSx3Cache( "RC_VALOR" , "X3_PICTURE" ) 
aHeader[ 5 , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RC_VALOR" , "X3_TAMANHO"  )
aHeader[ 5 , __AHEADER_DEC__		]	:= GetSx3Cache( "RC_VALOR" , "X3_DECIMAL"  )
aHeader[ 5 , __AHEADER_VALID__		]	:= ""
aHeader[ 5 , __AHEADER_USE__		]	:= "๛" 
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

aHeader[ 6 , __AHEADER_TITLE__		]	:= STR0009		// "Bases"
aHeader[ 6 , __AHEADER_FIELD__		]	:= "RC_VALOR"
aHeader[ 6 , __AHEADER_PICTURE__	]	:= GetSx3Cache( "RC_VALOR" , "X3_PICTURE" ) 
aHeader[ 6 , __AHEADER_WIDTH__		]	:= GetSx3Cache( "RC_VALOR" , "X3_TAMANHO"  )
aHeader[ 6 , __AHEADER_DEC__		]	:= GetSx3Cache( "RC_VALOR" , "X3_DECIMAL"  )
aHeader[ 6 , __AHEADER_VALID__		]	:= ""
aHeader[ 6 , __AHEADER_USE__		]	:= "๛" 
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

//CARREGA AS INFORMACOES INICIAIS DAS VARIAVEIS E DA GETDADOS
cFuncionario	:= SRA->RA_MAT +" - "+ SRA->RA_NOME
cFuncao			:= SRA->RA_CODFUNC+" - "+ fDesc( "SRJ" , SRA->RA_CODFUNC, "RJ_DESC" )
cSalario		:= transform(SRA->RA_SALARIO,"@E 999,999,999.99")

//CARREGA O AINFO COM OS DADOS DO SIGAMAT.EMP
If fInfo(@aInfo,SRA->RA_FILIAL)
	cFilAnterior:= SRA->RA_FILIAL
	cDescFil 	:= SUBSTR(SRA->RA_FILIAL+" - "+ aInfo[03],1,40)
	cDescEnd 	:= SUBSTR(aInfo[4],1,40)          
	cDescCGC 	:= SUBSTR(aInfo[8],1,40)
EndIf

If ! Fp_CodFol(@aCodFol,SRA->RA_FILIAL) 
	Return
Endif

cRoteiro := If(SRA->RA_CATFUNC $ "P*A",fGetCalcRot("9"),fGetRotOrdinar())	// ROTEIRO ORDINARIO PARA O PERIODO DE ADMISSAO E AUMENTO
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

// RETORNA O MES E O ANO DO PERIODO SELECIONADO NA PERGUNTE
AnoMesPer(cProcesso, cRoteiro, cPeriodo, @cMes, @cAno)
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

If Empty( cRoteiro )
	cRoteiro := cRotAnt
EndIf

a630MontaCols(SRA->RA_FILIAL,cMat,dDataRef)

// MONTA AS DIMENSOES DOS OBJETOS
aAdvSize		:= MsAdvSize()
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 10 , 5 }
aAdd( aObjCoords , { 000 , 035 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aAdd( aObjCoords , { 000 , 020 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 025 , .T. , .F. } )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

// MOSTRA O CORPO DOS VALORES VARIAVEIS
nOpca := 0
DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD
DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0003) FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL	//"Consulta Lancamentos"

	// DEFINE GRUPO DO CABECALHO
   	@ aObjSize[1,1] , aObjSize[1,2] GROUP oGroup 		TO aObjSize[1,3],aObjSize[1,4]*0.33 LABEL OemToAnsi(STR0010) OF oDlg PIXEL	 //"Empresa"
	oGroup:oFont:= oFont
	@ aObjSize[1,1] , aObjSize[1,4]*0.335 GROUP oGroup 	TO aObjSize[1,3],aObjSize[1,4]*0.66 LABEL OemToAnsi(STR0011) OF oDlg PIXEL	 //"Funcionario"
	oGroup:oFont:= oFont
	@ aObjSize[1,1] , aObjSize[1,4]*0.665 GROUP oGroup 	TO aObjSize[1,3] ,aObjSize[1,4] 	LABEL OemToAnsi(STR0006) OF oDlg PIXEL	 //"Referencia"
	oGroup:oFont:= oFont

	//DEFINE GRUPO DO RODAPE
	@ aObjSize[3,1], aObjSize[3,2]+2    	GROUP oGroup TO aObjSize[3,3], aObjSize[3,4]*0.33 LABEL OemToAnsi(STR0012) OF oDlg PIXEL	 //"Total de Proventos" 
	oGroup:oFont:= oFont 
	@ aObjSize[3,1], aObjSize[3,4]*0.335	GROUP oGroup TO aObjSize[3,3], aObjSize[3,4]*0.66 LABEL OemToAnsi(STR0013) OF oDlg PIXEL	 //"Total de Descontos"
	oGroup:oFont:= oFont 
	@ aObjSize[3,1], aObjSize[3,4]*0.665	GROUP oGroup TO aObjSize[3,3], aObjSize[3,4]      LABEL OemToAnsi(STR0014) OF oDlg PIXEL	 //"Liquido"
	oGroup:oFont:= oFont 

	@ aObjSize[4,1], aObjSize[4,2]		   	GROUP oGroup TO aObjSize[4,3], aObjSize[4,4]	  LABEL OemToAnsi(STR0025) OF oDlg PIXEL	 //"Pesquisar Funcionarios"
	oGroup:oFont:= oFont 

	// LISTA GRUPO EMPRESA
	@ aObjSize[1,1]+07.5, aObjSize[1,2]* 1.5	SAY  cDescFil	SIZE 146,10 OF oDlg PIXEL FONT oFont
	@ aObjSize[1,1]+14.5, aObjSize[1,2]* 1.5	SAY  cDescEnd 	SIZE 146,10 OF oDlg PIXEL FONT oFont
	@ aObjSize[1,1]+21.5, aObjSize[1,2]* 1.5	SAY  cDescCGC 	SIZE 146,10 OF oDlg PIXEL FONT oFont

	//LISTA GRUPO FUNCIONARIO
	@ aObjSize[1,1]+07.5, aObjSize[1,4]*0.35 SAY  oFunc    Var cFuncionario                       SIZE 146,10 OF oDlg PIXEL FONT oFont 
	@ aObjSize[1,1]+14.5, aObjSize[1,4]*0.35 SAY  oFuncao  Var (OemtoAnsi(STR0015) + cFuncao )    SIZE 146,10 OF oDlg PIXEL FONT oFont
	@ aObjSize[1,1]+21.5, aObjSize[1,4]*0.35 SAY  oSalario Var (OemToAnsi(STR0016)+ "-"+cSalario) SIZE 146,10 OF oDlg PIXEL FONT oFont
	

	//LISTA GRUPO REFERENCIA
	//--> Adicionado GET para capturar o Processo 
	@ aObjSize[1,1]+07.5, (  (aObjSize[1,4]*0.68) )	SAY   STR0042   			 			 SIZE 146,10 OF oDlg PIXEL FONT oFont //"Processo  "
	@ aObjSize[1,1]+14.5, (  (aObjSize[1,4]*0.68) )	MsGet oProcesso  VAR cProcesso F3 "RCJ2" SIZE 40,10  OF oDlg PIXEL FONT oFont HASBUTTON
	
	@ aObjSize[1,1]+07.5, (  (aObjSize[1,4]*0.76) )	SAY   STR0026   			 			SIZE 146,10 OF oDlg PIXEL FONT oFont //"Periodo  "
	@ aObjSize[1,1]+14.5, (  (aObjSize[1,4]*0.76) )	MsGet oPeriodo  VAR cPeriodo F3 "RCH"	SIZE 40,10  OF oDlg PIXEL FONT oFont valid ExistCpo("RCH", cProcesso + cPeriodo, 1) .and. SetRoteiro() .and. Gp630Movimenta(bFica) HASBUTTON
	@ aObjSize[1,1]+07.5, (  (aObjSize[1,4]*0.855) )	SAY   STR0018    			 			SIZE 146,10 OF oDlg PIXEL FONT oFont //"Semana "
	@ aObjSize[1,1]+14.5, (  (aObjSize[1,4]*0.855) )	MsGet oSemana 	VAR cSemana  F3 "RCH01" SIZE 10,10  OF oDlg PIXEL FONT oFont PICTURE "99" Valid ExistCpo("RCH", cProcesso + cPeriodo + cSemana, 1) .and. Gp630Movimenta(bFica) HASBUTTON
	@ aObjSize[1,1]+07.5, (  (aObjSize[1,4]*0.93) )	SAY   STR0019    			 			SIZE 146,10 OF oDlg PIXEL FONT oFont //"Tipo"
    @ aObjSize[1,1]+14.5, (  (aObjSize[1,4]*0.93) )	MsGet oRoteiro 	VAR cRoteiro 			SIZE 30,10  OF oDlg PIXEL FONT oFont valid f030Roteiro(.T.,,.F.) .and. ExistCpo("SRY", cRoteiro, 1) .and. Gp630Movimenta(bFica)

	//LISTA GRUPO TOTAIS
	@ aObjSize[3,1]+10, aObjSize[3,2]*2.5   SAY  oTotProv VAR nTotProv 	SIZE 146,10 OF oDlg PIXEL FONT oFont Picture "@E 999,999,999.99" 
	@ aObjSize[3,1]+10, aObjSize[3,4]*0.35  SAY  oTotDesc VAR nTotDESC 	SIZE 146,10 OF oDlg PIXEL FONT oFont Picture "@E 999,999,999.99"
	@ aObjSize[3,1]+10, aObjSize[3,4]*0.68	SAY  oTotLIq  VAR nTotLiq 	SIZE 146,10 OF oDlg PIXEL FONT oFont Picture "@E 999,999,999.99"

	//LISTA BOTOES DE POSICIONAMENTO DO FUNCIONARIO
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
		      ACTION (AxPesqSeek("SRA",.F.,cPesqCampo,,aPesqIdx,oPesqCbx:nAt,lSeeAll,),Gp630Movimenta(bFica,.T.))

	oGet	:= MSGetDados():New(aObjSize[2,1],aObjSize[2,2],aObjSize[2,3],aObjSize[2,4],nOpcx,,,"",.F.,,2)
	
	bSet15	:= {||nopca:=1,oDlg:End()}
	bSet24	:= {||oDlg:End()}

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 ) CENTERED

cAlias := "SRA"
dbSelectArea(cAlias)
dbGoTo( nSavRec )
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณa630MontaColsบAutor  ณMicrosiga           บ Data ณ  12/10/03   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta o aCols com base nos dados dos lancamentos mensais       บฑฑ
ฑฑบ          ณ                                                               บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                            บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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

Private aLanca		:={}         // Zera Lancamentos
Private aProve		:={}         // Zera Lancamentos
Private aDesco		:={}         // Zera Lancamentos
Private aBases		:={}         // Zera Lancamentos

	// Zera as variaveis totalizadoras
	nTotLiq	:= nTotdesc	:= nTotProv	:= 0
	aCols := {}
	// CARREGA ACODFOL
	If cFil # cFilAnterior
		If ! Fp_CodFol(@aCodFol,cFil) 
			Return
		Endif             
		cFilAnterior:= cFil
	Endif

	//RETORNA AS VERBAS DO FUNCIONARIO, DE ACORDO COM OS PERIODOS SELECIONADOS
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
		Elseif SRV->RV_TIPOCOD == "2"
			fSomaPdRec("D",aVerbasFunc[nReg,3],Eval(cNroHoras),aVerbasFunc[nReg,7])
			nTOTDESC += aVerbasFunc[nReg,7]
		Elseif SRV->RV_TIPOCOD $ "3/4"
			fSomaPdRec("B",aVerbasFunc[nReg,3],Eval(cNroHoras),aVerbasFunc[nReg,7])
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

// MONTA O ACOLS COM OS VALORES CALCULADOS
nCnt   :=0    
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

If len(aCols) == 0
    Aviso( STR0020,STR0024, { "Ok" },, )   //Atencao##"Nao existe lancamentos para este funcionario"
	aCols := GdRmkaCols( aHeader )
EndIf
	
nTotLiq := nTotProv-nTotDesc

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออัออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao  ณGp630MovimentaบAutor  ณMicrosiga           บ Data ณ  12/10/03   บฑฑ
ฑฑฬออออออออุออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.   ณ Executa bloco de codigo a cada movimentacao dos botoes de      บฑฑ
ฑฑบ        ณ movimentacao.                                                  บฑฑ
ฑฑฬออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso     ณ AP                                                             บฑฑ
ฑฑศออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Gp630Movimenta(bFunc,lPesq)
DEFAULT lPesq := .F.
If lPesq .and. cProcesso <> SRA->RA_PROCES //Se utilizou a barra de pesquisa, e o processo ้ diferente, altera variaveis.
	cProcesso := SRA->RA_PROCES
	cRoteiro := If(SRA->RA_CATFUNC $ "P*A",fGetCalcRot("9"),fGetRotOrdinar())
EndIf
Eval(bFunc)
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออัอออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao  ณa630AtualFuncบAutor  ณMicrosiga           บ Data ณ  12/12/03   บฑฑ
ฑฑฬออออออออุอออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.   ณ Atualiza os dados do funcionario na tela e chama a rotina paraบฑฑ
ฑฑบ        ณ refazer o aCols.                                              บฑฑ
ฑฑฬออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso     ณ AP                                                            บฑฑ
ฑฑศออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function a630AtualFunc(cDescFil,cDescEnd,cDescCGC,cFuncionario,cFuncao,cSalario,cSemana)
Local cCodFunc		:= ""		//-- codigo da Funcao do funcionario 
Local cDescFunc		:= ""		//-- Descricao da Funcao do Funcionario 
Local cMes			:= ""
Local cAno			:= ""

//Dados da Filial
If SRA->( EOF() )  
    Aviso( STR0020,STR0027, { "Ok" },, )
	SRA->( dbSkip(-1))
	return
EndIf 
                   
If SRA->RA_FILIAL # cFilAnterior
	If fInfo(@aInfo,SRA->RA_FILIAL)
		cFilAnterior:= SRA->RA_FILIAL
		cDescFil 	:= SRA->RA_FILIAL+" - "+ aInfo[03]
		cDescEnd 	:= aInfo[4]          
		cDescCGC 	:= aInfo[8]
	EnDif	
EndIf

If Empty(cRoteiro)	
	// Recupera o roteiro do periodo/numero de pagamento informado.
	cRoteiro	:= gp240RetCont("RCH", 1, xFilial("RCH") + cProcesso + cPeriodo + cSemana, "RCH_ROTEIR")
	If Empty(cRoteiro)
		cRoteiro := SPACE(3)
	EndIf
EndIf

// Retorna o mes e o ano do periodo selecionado na pergunte.
AnoMesPer(cProcesso, cRoteiro, cPeriodo, @cMes, @cAno, cSemana )
dDataRef := CTOD("01/" + cMes + "/" + cAno)

//SE MUDOU AS INFORMACOES DE DATA, SEMANA OU TIPO DE LANCAMENTO ATUALIZA AS INFORMACOES E DA REFRESH NA JANELA
lDaRefresh := .F.
If !(cPeriodo == cPerAnt) .or. !(cSemana == cSemAnt) .or. !(cRoteiro == cRotAnt)
	lDaRefresh 	:= .T.

	cPerAnt		:=	cPeriodo
	cSemAnt		:= 	cSemana                                 
	cRotAnt		:= 	cRoteiro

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

// CARREGA FUNCAO DO FUNCION. DE ACORDO COM A DT REFERENCIA
fBuscaFunc(dDataRef,@cCodFunc, @cDescFunc ) 

// ATUALIZA OS DADOS DO FUNCIONARIO
cFuncionario	:= SRA->RA_MAT +" - " + SRA->RA_NOME
cFuncao 		:= cCodFunc + " - " + cDescFunc 
If !empty(cAno) .AND. !empty(cMes) 
	cSalario		:= transform(fBuscaSal(dDataRef, Nil, Nil, .F.),"@E 999,999,999.99")
Else
	cSalario		:= transform(SRA->RA_SALARIO,"@E 999,999,999.99")
Endif

nTotLiq			:= nTotProv-nTotDesc

//CHAMA FUNCAO PARA MONTAGEM DO ACOLS
a630MontaCols( SRA->RA_FILIAL,SRA->RA_MAT,dDataRef)

Return

/*                                	
ฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟ
ณFuno    ณ MenuDef		ณAutorณ  Luiz Gustavo     ณ Data ณ08/01/2007ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤด
ณDescrio ณIsola opcoes de menu para que as opcoes da rotina possam    ณ
ณ          ณser lidas pelas bibliotecas Framework da Versao 9.12 .      ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณSintaxe   ณ< Vide Parametros Formais >									ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณ Uso      ณGPEA630                                                     ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณ Retorno  ณaRotina														ณ
รฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤด
ณParametrosณ< Vide Parametros Formais >									ณ
ภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/   
Static Function MenuDef()
Local aRotina :=   {	{ STR0001 , "PesqBrw",	0 , 1 , ,.F.},;	//"Pesquisar" 
						{ STR0002 , "gp630Vis",	0 , 2},;			//"Visualiza"
						{ STR0028 , "gpLegend", 0 , 5 , ,.F.} }	//"Legenda"

Return aRotina     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGPEA630   บAutor  ณMicrosiga           บ Data ณ  08/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSeta o roteiro para o retorno da consulta padrao RCH        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
STATIC FUNCTION SetRoteiro()
	If (!(Type("cRoteiro") == "U") .AND. !(Type("RCH->RCH_ROTEIR") == "U"))
		cRoteiro := RCH->RCH_ROTEIR             
	EndIf
Return .T.