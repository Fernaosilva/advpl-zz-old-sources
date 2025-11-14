
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PLSR730.CH"
#IFDEF TOP
	#INCLUDE "TOPCONN.CH"
#ENDIF

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑฑ
ฑฑณFuncao    ณ PLSR730 ณ Autor ณ Natie Sugahara         ณ Data ณ 27/08/03 ณฑฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑฑ
ฑฑณDescricao ณ Coordena Por Percentual / Quantidade                       ณฑฑฑ
ฑฑณ          ณ                                                            ณฑฑฑ
ฑฑณ          ณ                                                            ณฑฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑฑ
ฑฑณSintaxe   ณ PLSR730()                                                  ณฑฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑฑ
ฑฑณ Uso      ณ Advanced Protheus                                          ณฑฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑฑ
ฑฑณ Alteracoes desde sua construcao inicial                               ณฑฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑฑ
ฑฑณ Data     ณ BOPS ณ Programador ณ Breve Descricao                       ณฑฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑฑ
ฑฑณ          |      |             |                                       ณฑฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/                                
Function PLSR730()
/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Define variaveis padroes para todos os relatorios...                     ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
PRIVATE wnRel
PRIVATE cNomeProg   := "PLSR730"
PRIVATE nLimite     := 220
PRIVATE nTamanho    := "G"
Private nQtdeClas	:= 0
PRIVATE Titulo		:= oEmToAnsi(STR0001)
PRIVATE cDesc1      := oEmToAnsi(STR0001)
PRIVATE cDesc2      := ""
PRIVATE cDesc3      := ""
PRIVATE cAlias      := "BEA"
PRIVATE cPerg       := "PLR730"
PRIVATE Li         	:= 0
PRIVATE m_pag       := 1
PRIVATE lCompres    := .F.
PRIVATE lDicion     := .F.
PRIVATE lFiltro     := .T.
PRIVATE lCrystal    := .F.
PRIVATE aReturn     := { oEmToAnsi(STR0002), 1,oEmToAnsi(STR0003) , 1, 1, 1, "",1 }
PRIVATE aOrd		:= { STR0004 }														//-- Medico solicitante
PRIVATE lAbortPrint := .F.
PRIVATE cCabec1     := ""
PRIVATE cCabec2     := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis Utilizadas na funcao IMPR                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
PRIVATE cCabec
PRIVATE Colunas		:= 220
PRIVATE AT_PRG  	:= "PLSR730"
PRIVATE wCabec0 	:= 3
PRIVATE wCabec1		:= ""
PRIVATE wCabec2		:= ""
PRIVATE wCabec3		:= ""
PRIVATE wCabec4		:=""
PRIVATE wCabec5		:=""
PRIVATE wCabec6		:=""
PRIVATE wCabec7		:=""
PRIVATE wCabec8		:=""
PRIVATE wCabec9		:=""
PRIVATE CONTFL		:=1
PRIVATE cPathPict	:= ""


Pergunte(cPerg,.F.)

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Envia controle para a funcao SETPRINT                        ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
wnrel:="Plsr730"					           //Nome Default do relatorio em Disco
wnrel:=SetPrint(cAlias,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,nTamanho)

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  | Verifica se foi cancelada a operacao                                     ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
If nLastKey  == 27
	Return
Endif
/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Configura impressora                                                     ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
SetDefault(aReturn,cAlias)
If nLastKey = 27
	Return
Endif 

MsAguarde({|lEnd| R730Imp( @lEnd,wnRel,cAlias ) },Titulo )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma   ณ R730Imp  ณ Autor ณ Natie Sugahara        ณ Data ณ 27/07/03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao  ณ Emite relatorio                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Static Function R730Imp()
Local   cSQL			:= ""
Local   cDEt			:= ""
Local   cCodEsp			:= ""
Local   cCodLoc			:= ""
Local   cCodMed 		:= ""
Local   cDescEspec		:= ""
Local   cDescMed		:= ""
Local   cClasseProc		:= ""
Local   cCodigoBJE		:= ""
Local   cCodigos		:= ""
Local   cCodigoMed		:= ""
Local   nX				:= 0
Local   nY				:= 0
Local   nOrdem  		:= aReturn[8]
Local   nPos			:= 0
Local   nPosClasse		:= 0
Local   aArrayBJE		:= {} 				//-- Array classe de Procedimentos
Local   aTotal  		:= {} 				//-- Array Totais das Classes

Private   aData			:= {}				//-- Array Linha  de Detalhe

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Acessa parametros do relatorio...                                        ณ
  ณ Variaveis utilizadas para parametros                                     ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
cOperadora	:= mv_par01					//-- codigo da Operadora
cLocalDe	:= mv_par02					//-- Local de Atendimento De
cLocalAte 	:= mv_par03					//-- Local de Atendimento Ate
cProdDe   	:= mv_par04					//-- Codigo do Produto De Saude De 
cProdAte  	:= mv_par05					//-- Codigo do Produto De Saude Ate 
cEmpreDe	:= mv_par06					//-- Empresa De
cEmpreAte	:= mv_par07					//-- Empresa Ate
cCodMedDe	:= mv_par08					//-- Codigo Medico De
cCodMedAte	:= mv_par09					//-- Codigo Medico Ate
cFamiliaDe  := mv_par10  				//-- Familia De
cFamiliaAte	:= mv_par11					//-- Familia Ate
cUsuarioDe  := mv_par12					//-- Grupo Usuario De 
cUsuarioAte := mv_par13					//-- Grupo Usuario Ate
cClasse    	:= mv_par14					//-- Classe de Procedimentos (06 classes de Procedimentos - BJE) 
dDataDe 	:= mv_par15  				//-- Data Inicial
dDataAte 	:= mv_par16  				//-- Data Final
nCoordena	:= mv_par17					//-- Coordena Tipo [1]= Percentual ,  [2]= Quantidade

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Monta a String com  o Codigo da  Especialidade  e Classe proc. Desejados ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
cCodigoBJE	:= fString( "BJE_CODIGO"  , cClasse)
cCodigos   	:= fStringBCO("BJE_CODIGO", cClasse)
nQtdeClas	:= Int( Len(alltrim( cClasse) ) / PLS730Tam("BJE_CODIGO")  ) 
Titulo		:= If( nCoordena = 1,  oemToansi(STR0014) , oemToansi(STR0015) ) 
/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Array da Linha de detalhe /                                              ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
fMontaData()
aTotal	:= fMontaTot()

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Faz filtro no arquivo...                                                 ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	cSQL := "SELECT BEA.BEA_OPEMOV ,BEA.BEA_ANOAUT, BEA.BEA_MESAUT, BEA.BEA_NUMAUT, BEA.BEA_CODLOC, BEA.BEA_CDPFSO, BEA.BEA_CODESP, BEA.BEA_CODEMP,BEA.BEA_MATRIC,BEA.BEA_TIPREG,BEA.BEA_DATPRO,BEA.BEA_SIGLA, BEA.BEA_ESTSOL ,BEA.BEA_REGSOL , "
	cSQL += "       BE2.BE2_OPEMOV ,BE2.BE2_ANOAUT, BE2.BE2_MESAUT, BE2.BE2_NUMAUT, BE2.BE2_TIPO  , BE2.BE2_CDPFSO, BE2.BE2_CODPRO, BE2.BE2_QTDPRO ,"
	cSQL += "       BR8.BR8_CODPSA ,BR8.BR8_CLASSE, "
	cSQL += "       BA3.BA3_CODINT ,BA3.BA3_CODEMP ,BA3.BA3_CODPLA "
	cSQL += "FROM "+RetSQLName("BEA")+" BEA, " + RetSQLName("BE2")+" BE2 , " + RetSQLName("BA3")+" BA3 , "+  RetSQLName("BR8")+  " BR8  WHERE "
	cSQL += "BEA.BEA_FILIAL = '"+xFilial("BEA") + "' AND "
	cSQL += "BE2.BE2_FILIAL = '"+xFilial("BE2") + "' AND "
	cSQL += "BR8.BR8_FILIAL = '"+xFilial("BR8") + "' AND "
	cSQL += "BA3.BA3_FILIAL = '"+xFilial("BA3") + "' AND "
	cSQL += "BEA.D_E_L_E_T_ = ' ' AND " 
	cSQL += "BE2.D_E_L_E_T_ = ' ' AND "	
	cSQL += "BR8.D_E_L_E_T_ = ' ' AND "	
	cSQL += "BA3.D_E_L_E_T_ = ' ' AND " 
	//-- Relaciona BEA / BE2
	cSQL += "BEA.BEA_OPEMOV = BE2.BE2_OPEMOV AND "
	cSQL += "BEA.BEA_OPEMOV = BE2.BE2_OPEMOV AND "	
	cSQL += "BEA.BEA_ANOAUT = BE2.BE2_ANOAUT AND "
	cSQL += "BEA.BEA_MESAUT = BE2.BE2_MESAUT AND "
	cSQL += "BEA.BEA_NUMAUT = BE2.BE2_NUMAUT AND "
	cSQL += "BEA.BEA_CDPFSO = BE2.BE2_CDPFSO AND "
	//-- Relaciona BA3 / BE2 
	cSQL += "BA3.BA3_CODINT = BE2.BE2_OPEMOV AND "
	cSQL += "BA3.BA3_CODEMP = BE2.BE2_CODEMP AND "
	cSQL += "BA3.BA3_MATRIC = BE2.BE2_MATRIC AND "
	//-- Relaciona BE2 / BR8
	cSQL += "BE2.BE2_CODPRO = BR8.BR8_CODPSA AND "	
	cSQL += "BEA.BEA_TIPO   = '2' AND "														//-- SADT
	cSQL += "BR8.BR8_CLASSE IN  ( ' " + cCodigos + "') AND "
	cSQL += "BEA_OPEMOV =  '"       + cOperadora                                              +"' AND "
	cSQL += "BEA_CODLOC >= '"       + cLocalDe        +"' AND BEA_CODLOC <= '"+ cLocalAte     +"' AND "
	cSQL += "BEA_CODEMP >= '"       + cEmpreDe        +"' AND BEA_CODEMP <= '"+ cEmpreAte     +"' AND "
	cSQL += "BEA_MATRIC >= '"       + cFamiliaDe      +"' AND BEA_MATRIC <= '"+ cFamiliaAte   +"' AND "	
	cSQL += "BEA_CDPFSO >= '"       + cCodMedDe       +"' AND BEA_CDPFSO <= '"+ cCodMedAte    +"' AND "	
	cSQL += "BA3_CODINT  + BA3_CODPLA >= '"+ cProdDe  +"' AND BA3_CODINT + BA3_CODPLA <= '"+ cProdAte  +"' AND "	
	cSQL += "BEA_OPEMOV  + BEA_CODEMP + BEA_MATRIC+ BEA_TIPREG >= '"          + cUsuarioDe    +"' AND "
	cSQL += "BEA_OPEMOV  + BEA_CODEMP + BEA_MATRIC+ BEA_TIPREG <= '"          + cUsuarioAte   +"' AND "	
	cSQL += "BEA_DATPRO >= '"       + dtos(dDataDe)   +"' AND BEA_DATPRO <= '"+ dtos(dDataAte)+"' "
	
	/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	  ณ Se houver filtro executa parse para converter expressoes adv para SQL    ณ
	  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	If ! Empty(aReturn[7])
		cSQL += " and " + PLSParSQL( aReturn[7] )
	Endif
	/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	  ณ Define order by de acordo com a ordem...                                 ณ
      ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	cSQL += " ORDER BY BEA_CODLOC + BEA_CODESP + BEA_SIGLA + BEA_ESTSOL + BEA_REGSOL  "
	cSQL := PLSAvaSQL(cSQL)
	PLSQuery(cSQL,"BEATrb")

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Monta cabecalho com as classe de procedimento escolhidas           ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/		           
aArrayBJE	:= fPLSCodBJE() 
Li			:= 0 
BEATrb->(dbgoTop())
While  !( BEATrb->(Eof()) )
	cCodLoc	:= BEATrb->BEA_CODLOC
	Impr(oEmToAnsi(STR0007) + cOperadora + "-" + cCodLoc  + space(1) + fDesc("BD1", (cOperadora+ cCodLoc) ,"BD1_DESLOC") , "C",,,01,.T. )  	//-- Unidade
	Impr(oemToAnsi(STR0006) + DTOC(dDataDe) + " a " + DTOC(dDataAte), "C",,,01,.T. ) 															//-- Periodo
	Impr("","C")
	While  !( BEATrb->(Eof()) ) .AND. BEATrb->BEA_CODLOC == cCodLoc
		cCodLoc	:= BEATrb->BEA_CODLOC
		cCodEsp	:= BEATrb->BEA_CODESP
		While  !( BEATrb->(Eof()) ) .AND. BEATrb->(BEA_CODLOC + BEA_CODESP ) == cCodLoc + cCodEsp
			cCodLoc		:= BEATrb->BEA_CODLOC
			cCodEsp		:= BEATrb->BEA_CODESP
			cCodMed		:= BEATrb->( BEA_ESTSOL + BEA_REGSOL +BEA_SIGLA )
			cCodigoMed	:= fDesc("BB0", cCodMed , "BB0_CODIGO" ,,,4)
			/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			  ณ Exibe mensagem...                                                  ณ
			  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
			cDescEspec	:=LEFT(fDesc("BAQ" ,cOperadora + cCodEsp  ,  "BAQ_DESCRI") , 06)
			MsProcTXT("Especialidade " +  space(1)+ cDescEspec +"..." )

			/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			  ณ Dados das Consultas                                                ณ
			  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
			PLR730ENCAMI(cCodigoMed	,  cCodLoc , cCodEsp)
			PLR730CONSUL(cCodigoMed	,  cCodLoc , cCodEsp)

			While  !( BEATrb->(Eof()) ) .AND. BEATrb->(BEA_CODLOC + BEA_CODESP  + BEA_ESTSOL + BEA_REGSOL+ BEA_SIGLA ) == cCodLoc + cCodEsp + cCodMed
			
				cClasseProc	:= fdesc("BR8",BEATrb->( BE2_CODPRO ), "BR8_CLASSE",,,3 )					//-- Retorna a Classe a que pertence o Procedimento
				nPosClasse	:= Ascan( aArrayBJE,{ |x| x  	== cClasseProc } )
				If nPosClasse > 0
					aData[   1 , nPosClasse]	:= aData[    1,nPosClasse] + BEATrb->BE2_QTDPRO
				Endif
				BEATrb->( dbSkip() )
			Enddo
			fImpresDet( @aTotal, cCodEsp  )
			FMontaData()		
		Enddo
	Enddo
	/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	  ณ Impressao do Total Geral                                                 |
	  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	Impr("","C")
	Impr(__PrtThinLine() ,"C")
	Impr("","C")
	fImpresTot( aTotal )
	Impr(__PrtThinLine() ,"C")
	Impr("","C")
	aTotal	:= fMontaTot()
Enddo

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Fecha arquivo...                                                   ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ-|*/
BEATrb->(DbCloseArea())
m_pag := 0
Impr("","F")

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Libera impressao                                                         ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
If  aReturn[5] == 1
	Set Printer To
	Ourspool(wnRel)
EndIf
/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Fim do Relatขrio                                                         ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
Return

								
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfString     บAutor  ณMicrosiga           บ Data ณ  27/15/03   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta a String  com  os Cod. das Classes        que se deseja บฑฑ
ฑฑบ          ณlistar no relatorio                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PLSR730                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fString( cCampo, cCodigos)
Local cString	:= ""
Local nFor 		:= 0
Local nTam 		:= PLS730Tam(cCampo) 			//-- Tamanho do campo a ser filtrado

If !Empty(cCodigos)
	For nFor := 1 To Len(ALLTRIM(cCodigos)) Step nTam
		cString+= Subs(cCodigos,nFor, nTam)
		cString+= Replicate("*",nTam)
	Next
Endif
Return(cString)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfStringBCO  บAutor  ณMicrosiga           บ Data ณ  27/08/03   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta a String  p/ filtro Query  das Classes de Procedimentos บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PLSR730                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function  fStringBCO(cCampo,  cCodigos)
Local cString	:= ""
Local nFor		:= 0 
Local nTam 		:= PLS730Tam(cCampo) 			//-- Tamanho do campo a ser filtrado

For nFor:= 1 to LeN(Alltrim(cCodigos) )  Step nTam
	cString	+= Subs(cCodigos, nFor, nTam) 
	cString += If(nFor < LeN(Alltrim(cCodigos) )- nTam ,  "','","")
Next nFor 	
Return(cString) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLS730Tam บAutor  ณMicrosiga           บ Data ณ  08/18/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna Tamanho do Campo desejado                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function  PLS730Tam(cCampo)
Local aArray:= TAMSX3(cCampo)
Local nTam	:= aArray[1]
Return(nTam) 

/*                                       
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfImpresLoc  บAutor  ณMicrosiga           บ Data ณ  19/08/03   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCalculo consultas por Especialidades                          บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function  fImpresTot( aTotal )
Local cDet			:= ""
Local cPictPerc		:= "@E 999.99"
Local cPictQtde		:= "@E 99,999" 
Local ny

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Impressao do Total                                                 ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
Impr("TOTAL GERAL ","C",,,01)
Impr(__PrtThinLine() ,"C")
cDet	+= Transform(aTotal[2], cPictQtde ) + " |"									//-- Num. Consultas 
For nY := 3 to Len(aTotal)

	If nCoordena = 1				//-- Coordena Por percentual
		cDet	+= space(2) + Transform( If(aTotal[2] > 0 , ( aTotal[nY] / aTotal[2] ) * 100 ,  0  ) ,cPictPerc ) +"  |"  //--  % por consultas
	Else 							//-- Coordena Por Quantidade
		cDet	+= space(4) + Transform( aTotal[nY] ,"@E 9999") + "  |"
	Endif
Next nY	
Impr(cDet, "C",,, 37, .T. )
Return

/*                                       
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfImpresDet  บAutor  ณMicrosiga           บ Data ณ  19/08/03   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImpressao do total Geral                                      บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PLSR730                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static function  fImpresDet( aTotal, cCodEsp)
Local cDet			:= ""
Local cPictPerc		:= "@E 999.99"
Local cPictQtde		:= "@E 99,999" 
Local lCoordena		:= (nCoordena = 1 ) 
Local ny

/*        10        20        30        40        50        60        70        80        90       100       110       120       130      140
  1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890124567890
  Unidade : 999 xxxxxxxxxxxxxxx
 ____________________________________________________________________________________________________________________________________________________________
 "                                            | Classe 01| Classe 02| Classe 03| Classe 04| Classe 05| Classe 06|        |        | Cons.  |        | Carga   |
 "Cod    Medico               Espec    Cons   | descricao| descricao| descricao| descricao| descricao| descricao| Encam. | Total  | Marcada|   %    | Horar.  |  
 _____________________________________________________________________________________________________________________________________________________________| 
  999999 xxxxxxxxxxxxxxxxxxxx xxxxxxxx 99.999 |  999.99  |  999.99  |  999.99  |  999.99  |  999.99  |  999.99  | 999.99 | 999.99 | 99.999 | 999.99 | 9999.99 |
  999999 xxxxxxxxxxxxxxxxxxxx xxxxxxxx 99.999 |    9999  |    9999  |    9999  |    9999  |    9999  |    9999  |   9999 |   9999 | 99.999 | 999.99 | 9999.99 |
*/

		/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		  ณ Exibe mensagem...                                                  ณ
		  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
		cDet 		:= Transform(aData[1,1],"@E 999999" )   + space(1)
		cDet		+= LEFT(fDesc("BB0", aData[1,1]           , "BB0_NOME"  ),20)+ space(1)	//-- Codigo + Medico
		cDet		+= LEFT(fDesc("BAQ",cOperadora + cCodEsp  , "BAQ_DESCRI"),08)+ space(1)	//-- Especialidade
		cDet		+= Transform(aData[1,2], cPictQtde ) + " |"								//-- Num. Consultas Realizadas
		aTotal[2]	:= aTotal[2]+aData[1,2]
		For nY	:= 3 to ( nQtdeClas + 2 )
			/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			  ณ Verifica se foi abortada a impressao...                            ณ
			  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
			If Interrupcao(lAbortPrint)
				Exit
			Endif

			If lCoordena 						//-- Coordena Por percentual 
				cDet		+= space(2) + Transform( If(aData[1,2] > 0 , ( aData[1,nY] / aData[1,2] ) * 100 ,  0  ) ,cPictPerc ) +"  |"  //--  % por consultas
			Else 								//-- Coordena Por Quantidade 
				cDet		+= space(4) + Transform( aData[1,nY] ,"@E 9999"  ) + "  |"	
			Endif
			aTotal[ny]	:= 	aTotal[ny]+ aData[1,nY]
		Next nY
		If lCoordena
			cDet	+= space(1) + Transform(aData[1, nQtdeClas + 3  ], cPictPerc ) + " | "	//-- Encaminhamento
			cDet	+=            Transform(aData[1, nQtdeClas + 4  ], cPictPerc ) + " | "	//-- Total das classe   %
		Else 
			cDet	+= space(3) + Transform(aData[1, nQtdeClas + 3  ], "@E 9999" )	+ " | "	//-- Encaminhamento
			cDet	+= space(2) + Transform(aData[1, nQtdeClas + 4  ], "@E 9999" ) + " | "	//-- Total das classe   %
		Endif	
	
		cDet	+= Transform(aData[1, nQtdeClas + 5  ]                      , cPictQtde )   + " | "	//-- Consultas Marcadas
		cDet	+= Transform( (aData[1,2]/aData[1, nQtdeClas + 6  ]) * 100 , cPictPerc )   + " | "	//-- Percentuais de consultas Realizadas
		cDet	+= Transform(aData[1, nQtdeClas + 7  ]                      , "@E 9999.99") + " |"		//-- Carga Horaria
		Impr(cDet, "C",,, 00, .T. )

Return(nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLS730DET บAutor  ณMicrosiga           บ Data ณ  08/18/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta Cabecalho da Linha de Detalhe de acordo com  a Classe บฑฑ
ฑฑบ          ณespecificada pelo MV_PAR04                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PLS730DET( aArrayBJE, cTipo )
Local cCabecalho	:= If(cTipo="1" ,space(44) + "| ", oemToAnsi(STR0008) )
Local nx 			:= 0

/*
 ____________________________________________________________________________________________________________________________________________________________
 "                                            | Classe 01| Classe 02| Classe 03| Classe 04| Classe 05| Classe 06|        |        | Cons.  |        | Carga   |
 "Cod    Medico               Espec    Cons   | descricao| descricao| descricao| descricao| descricao| descricao| Encam. | Total  | Marcada|   %    | Horar.  |  
 _____________________________________________________________________________________________________________________________________________________________| 
  999999 xxxxxxxxxxxxxxxxxxxx xxxxxxxx 99.999 |  999.99  |  999.99  |  999.99  |  999.99  |  999.99  |  999.99  | 999.99 | 999.99 | 99.999 | 999.99 | 9999.99 |
  999999 xxxxxxxxxxxxxxxxxxxx xxxxxxxx 99.999 |    9999  |    9999  |    9999  |    9999  |    9999  |    9999  |   9999 |  9999  | 99.999 | 999.99 | 9999.99 |
*/

For nx:= 3 to Len(aArrayBJE)
	If cTipo = "1"
		cCabecalho += SPACE(1) + aArrayBJE[nx] + SPACE(2) +  "| "
	ElseIf cTipo = "2"
		cCabecalho += left( fDesc("BJE",  aArrayBJE[nx] ,  "BJE_DESCRI"),  09) +  "| "
	Endif
Next
cCabecalho += If(cTipo = "1",oEmToAnsi(STR0009),oEmToAnsi(STR0010) )
Return(cCabecalho)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfPLSCodBJE บAutor  ณMicrosiga           บ Data ณ  08/18/03   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta Array das Classe de Procedimentos                      บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                          บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function fPLSCodBJE()
Local nX 		:= 1
Local aCodBJE	:= {}
Local nTam		:= Len(alltrim(cClasse) )      //-- Tamanho do X1_CNT01

aadd( aCodBJE , "" )
aadd( aCodBJE , "" )
While nX <= nTam 
	aadd( aCodBJE , substr(cClasse, nX,6) )
	nX 	+= 6
Enddo

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Monta o Cabecalho da linha detalhe de acordo com a Classe de Procedimento|
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
fCabecalho(aCodBJE)

Return(aCodBJE)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfMontaData  บAutor  ณMicrosiga           บ Data ณ  21/08/03   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta array aData                                             บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PLS730                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Static Function fMontaData()
Local nX		:= 0
Local nY		:= 0

aData		:= array(1, nQtdeClas + 7 )

aData[1,1]:= ""							//-- Codigo Medico
aData[1,2]:= 0  						//-- No Consulta 
For nx:= 1 to 1
	For nY := 3 to (nQtdeClas	+ 7 ) 	//-- Classes procedimentos
		aData[1,nY] := 0 
	Next nY	
Next nX 
Return(aData)



Static Function fMontaTot()
Local aTotal 	:= {}
Local nX		:= 1

aadd(aTotal,  "" )
aadd(aTotal,  0  )
While nX <= nQtdeClas
	aadd( aTotal  , 0 )
	nX += 1
Enddo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfCabecalhoบAutor  ณMicrosiga           บ Data ณ  08/26/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta cabeclhao de acordo com as Classe de Procedimentos   บฑฑ
ฑฑบ          ณ escolhidos                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static function fCabecalho(aArrayBJE)

  WCabec1 	:= PLS730DET(  aArrayBJE ,"1")			//-- cTipo =2 -> Cabecalho com  codigo 
  WCabec2 	:= PLS730DET(  aArrayBJE ,"2")			//-- cTipo =1 -> Cabecalho Descricao

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLR815ENCAMIบAutor  ณMicrosiga           บ Data ณ  07/11/03   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณQtde de Encaminhamentos efetuados pelo Medico solicitante     บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function  PLR730ENCAMI(cCodMedico , cCodLoc , cCodEspec)
					
Local cSQL		:= 0
Local aAreaBEATrb:= BEATrb->( GetArea() )

cSQL := "SELECT  BBD_FILIAL , BBD_CODINT , BBD_CODLOC, BBD_CODESP , BBD_CDPFSO, BBD_DATA  , COUNT(*) ENCAMINHA "
cSQL += "FROM "+BBD->(RetSQLName("BBD")) +" WHERE "
cSQL += "BBD_FILIAL = '"+xFilial("BBD")+"' "
cSQL += "AND D_E_L_E_T_ = ' '  AND "
cSQL += "BBD_STATUS IN ('1','4','7','8')  AND "
cSQL += "BBD_CODINT = '"  + cOperadora    +"' AND "
cSQL += "BBD_CODLOC = '"  + cCodLoc       +"' AND "
cSQL += "BBD_CODESP = '"  + cCodEspec     +"' AND "
cSQL += "BBD_CDPFSO =  '" + cCodMedico    +"' AND "
cSQL += "BBD_DATA   >= '" + dtos(dDataDe) +"' AND BBD_DATA   <= '"+ dtos(dDataAte)  +"' "

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Se houver filtro executa parse para converter expressoes adv para SQL    ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
If ! Empty(aReturn[7])
	cSQL += " and " + PLSParSQL( aReturn[7] )
Endif
cSQL  	+= "GROUP BY	 BBD_FILIAL , BBD_CODINT , BBD_CODLOC, BBD_CODESP , BBD_CDPFSO, BBD_DATA "
cSQL 	:= PLSAvaSQL(cSQL)
PLSQuery(cSQL,"BBDAux2")

aData[1,          1    ]	:=  cCodMedico 
aData[1,nQtdeClas + 3  ]	:=  BBDAux2->ENCAMINHA

BBDAux2->(dbCloseArea())
RestArea(aAreaBEATrb)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLR730CONSULบAutor  ณMicrosiga           บ Data ณ  27/08/03   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDados das Consultas efetuadas no periodo                      บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function  PLR730CONSUL(cCodMed,cCodLoc , cCodEsp)
Local cSQL 	:= ""
Local nQtde	:= (nQtdeClas)

cSQL := "SELECT  BBD_FILIAL, BBD_CODINT, BBD_CODLOC, BBD_CODESP, BBD_CODIGO, BBD_DATA, BBD_HORENT , BBD_HORSAI, BBD_STATUS "
cSQL += "FROM "+BBD->(RetSQLName("BBD"))+" WHERE "  
cSQL += "BBD_FILIAL = '"+xFilial("BBD")+"' AND "
cSQL += "D_E_L_E_T_ = ' '  AND "
cSQL += "BBD_STATUS  = '1' AND "
cSQL += "BBD_CODINT  = '" + cOperadora		+"' AND "
cSQL += "BBD_CODLOC  = '" + cCodLoc       	+"' AND "
cSQL += "BBD_CODESP  = '" + cCodEsp		 	+"' AND "
cSQL += "BBD_CODIGO  = '" + cCodMed  	 	+"' AND "
cSQL += "BBD_DATA   >= '" + dtos(dDataDe)  	+"' AND BBD_DATA   <= '"+ dtos(dDataAte)+"' "

/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  ณ Se houver filtro executa parse para converter expressoes adv para SQL    ณ
  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
If ! Empty(aReturn[7])
	cSQL += " and " + PLSParSQL( aReturn[7] )
Endif
cSQL 	:= PLSAvaSQL(cSQL)
PLSQuery(cSQL,"BBDAux3")

BBDAux3->( dbGoTop() )
While !BBDAux3->(Eof())
	nCargaHoR	:= fCalcDifHr( BBDAux3->BBD_HORENT ,BBDAux3->BBD_HORSAI )
	aData[1,nQtde + 5 ]	:= aData[1,nQtde + 5 ] + 1			//-- Consultas Marcadas
	aData[1,nQtde + 7 ]	:= aData[1,nQtde + 7 ] + nCargaHoR	//-- Carga Horaria das consultas
	If BBDAux3->BBD_STATUS  =="4"							//-- Consultas Efetivadas
		aData[1,nQtde + 6 ]	:= aData[1,nQtde + 6 ] + 1	
	Endif
	BBDAux3->( dbSkip() )
Enddo
 
BBDAux3->( dbcloseArea() )
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณfCalcDifHrบAutor  ณMicrosiga           บ Data ณ  07/11/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function  fCalcDifHr(cHor1,cHor2)
LOCAL nMin1 := 0
LOCAL nMin2 := 0
LOCAL nMin  := 0

nMin1	:= (Val(SubStr(cHor1,1,2))*60)+Val(SubStr(cHor1,4,2))
nMin2 	:= (Val(SubStr(cHor2,1,2))*60)+Val(SubStr(cHor2,4,2))
nMin	:= (nMin2 - nMin1)

Return(nMin)
