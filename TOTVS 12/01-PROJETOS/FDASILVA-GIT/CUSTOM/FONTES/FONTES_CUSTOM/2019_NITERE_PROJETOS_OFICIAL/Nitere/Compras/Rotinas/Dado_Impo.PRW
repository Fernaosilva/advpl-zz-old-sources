#INCLUDE "rwmake.ch"
#INCLUDE "MsOle.ch"
#INCLUDE "Report.ch"
#INCLUDE "Protheus.ch"
#INCLUDE "SHELL.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "TBICONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณNOVO7     บ Autor ณ AP6 IDE            บ Data ณ  01/04/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Codigo gerado pelo AP6 IDE.                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
User Function Dado_Impo(xAlias,nReg,nOpca)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
local aAreaAnt		:= getarea()
local nCols			:= 0
local lOk			:= .f.
local aPos			:= {}
local nModelo		:= 3
local lF3			:= .f.
local lMemoria		:= .t.
local lColumn		:= .f.
local caTela		:= ''
local lNoFolder		:= .f.
local lProperty		:= .f.
local nTopEnch		:= 0
local nBotEnch		:= 0
local nTopGet		:= 0
local nBotGet		:= 0

local nMax			:= 999
local nFreeze		:= 0
//local nOpc			:= 3

//local cLinOK		:= 'u_ImpLinOk'
//local cTudoOK		:= 'u_ImpTudOk'
//local cDelOK		:= 'AllWaysTrue'
//local cSuperDel		:= ''
//Local cFieldOk		:= 'AllWaysTrue'

local aSize			:= MsAdvSize()
local aInfo			:= {aSize[1],aSize[2],aSize[3],aSize[4],3,3}

local cCpoEnch2		:= ''
local cCpoGet2		:= ''
//local nTxPis		:= getmv('MV_#TXPIS2')
//local nTxCof		:= getmv('MV_#TXCOF2')
Local nX			:= 0
local nMoeda		:= 0
local nBaixFold		:= 0
local nDireFold		:= 0
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis da MsNewGetDados()      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
// Vetor responsavel pela montagem da aHeader
Local aCpoGDa       := {""}
// Vetor com os campos que poderao ser alterados
Local aAlter       	:= {""}
// Posicao do elemento do vetor aRotina que a MsNewGetDados usara como referencia  
Local nOpc         	:= GD_INSERT+GD_DELETE+GD_UPDATE
Local cLinhaOk     	:= "AllwaysTrue"    // Funcao executada para validar o contexto da linha atual do aCols
Local cTudoOk      	:= "AllwaysTrue"    // Funcao executada para validar o contexto geral da MsNewGetDados (todo aCols)
Local cIniCpos     	:= ""               // Nome dos campos do tipo caracter que utilizarao incremento automatico.
                                         // Este parametro deve ser no formato "+<nome do primeiro campo>+<nome do
                                         // segundo campo>+..."
Local nFreeze      	:= 000              // Campos estaticos na GetDados.
Local nMax         	:= 999              // Numero maximo de linhas permitidas. Valor padrao 99
Local cCampoOk     	:= "AllwaysTrue"    // Funcao executada na validacao do campo
Local cSuperApagar 	:= ""               // Funcao executada quando pressionada as teclas <Ctrl>+<Delete>
Local cApagaOk     	:= "AllwaysTrue"    // Funcao executada para validar a exclusao de uma linha do aCols

// Exemplo: Aadd(aButtons,{"USER", {|| Alert("Inclua a Acao")}, "Contatos"})
Local aButtons		:= {}

local nPosPrdSC7	:= aScan(aHeader,{|x| Alltrim(x[2]) == "C7_PRODUTO"})
local nPosTotSC7	:= aScan(aHeader,{|x| Alltrim(x[2]) == "C7_TOTAL"})
local nPosVUnSC7	:= aScan(aHeader,{|x| Alltrim(x[2]) == "C7_PRECO"})
local nPosQTDSC7	:= aScan(aHeader,{|x| Alltrim(x[2]) == "C7_QUANT"})
local nPosIteSC7	:= aScan(aHeader,{|x| Alltrim(x[2]) == "C7_ITEM"})

local nPosItem1		:= 0
LOCAL nPosProd1		:= 0
local nPosDesc1		:= 0
local nPosDesIN		:= 0
local nPosDesPT		:= 0
local nPosNCM		:= 0
local nPosAICM		:= 0
local nPosICM		:= 0
local nPosSUSIP		:= 0

local nPosItem		:= 0
LOCAL nPosProd		:= 0
local nPosDesc		:= 0
local nPosQtd		:= 0
local nPosVlUn		:= 0
local nPosVlOr		:= 0
local nPosTot		:= 0
local nPosAlII		:= 0
local nPosII		:= 0
local nPosFreI		:= 0
local nPosSegI		:= 0
local nPosBIPI		:= 0
local nPosAIPI		:= 0
local nPosVIPI		:= 0
local nPosBPIS		:= 0
local nPosAPIS		:= 0
local nPosVPIS		:= 0
local nPosBCOF		:= 0
local nPosACOF		:= 0
local nPosVCOF		:= 0
local nPosMoed		:= 0
local nPosTxCB		:= 0

Local aPosObj  		:= {}
Local aObjects 		:= {}
Local aSize    		:= {}
Local aPosGet  		:= {}
Local aInfo    		:= {}
Local nGetLin  		:= 0

// Variaveis Private da Funcao
Private cCadastro 	:= "Cadastro de dados para importa็ใo."
private aCpoGet1	:= {}
private aAlterGet1	:= {}
private aCpoEnch2	:= {}
private aAltEnch2	:= {}
private aCpoGet2	:= {}
private aAlterGet2	:= {}
private aColsDe		:= {}
private aHeaderDe	:= {}
private aColsDI		:= {}
private aHeaderDI	:= {}
private aAlt		:= {}

private oDlg
private oGetD1
private oGetD2
private oEnch
private aTELA[0][0]
private aGets[0]
private cIndex		:= ''

Private cAlias1 	:= "SZO"
PRIVATE cAlias2		:= 'SZP'

private nTotPed  		:= 0
private nTotDes  		:= 0

private oSAY1
private oSAY2
private oSAY3
private oSAY4

// Variaveis Locais da Funcao
private cProcess	 := ''
private oProcess

if empty(cA120Forn) 
	msgalert('Sem dados de fornecedor !')
	return
else
	dbselectarea('SA2')
	dbsetorder(1)	// filial + codigo  + loja
	dbseek(xfilial('SA2')+cA120Forn+cA120Loj)
	
	if upper(alltrim(sa2->a2_est)) # 'EX'
		msgalert('Fornecedor interno, esta op็ใo e somente para importa็ใo !')
		return
	endif
	
	if len(aCols) == 1 .and. empty(aCols[len(aCols),2])
		msgalert('Sem dados para complemento da importa็ใo !')
		return
	endif
endif

dbselectarea(cAlias1)
dbsetorder(1)	// filial + numped
if !dbseek(xfilial(cAlias1)+cA120Num)
	nOpc:=3
else
	nOpc:=4
endif
//
//	DADOS PARA DESEMBARAวO
//
aCpoGet1	:= {}
aAlterGet1	:= {}

cCpoGet1	:= 'ZP_ITEM|ZP_PRODUTO|ZP_DESC|ZP_DESC_IN|ZP_DESC_PT|ZP_NCM|ZP_ALIQICM|ZP_ICMS|ZP_SUS_IPI|'
cAltGet1	:= 'ZP_DESC_IN|ZP_ALIQICM|ZP_ICMS|ZP_SUS_IPI|'
//
//	DADOS PARA DI
//
aCpoEnch2	:= {}
aAltEnch2	:= {}
aCpoGet2	:= {}
aAlterGet2	:= {}

cCpoEnch2	:= 'ZO_NUMPED|ZO_FORNE|ZO_LOJA|ZO_NOME|ZO_MOEDA|ZO_DATA|ZO_PROCESS|ZO_TRANSP|ZO_NOMTRAS|ZO_VIATRAN|ZO_INTERM|ZO_DI|ZO_DTDI|ZO_LOCDESE|ZO_UFDESEM|'
cCpoEnch2	+= 'ZO_INCOTER|ZO_TXCAMBI|ZO_PGIMPOR|ZO_PGREAL|ZO_VLFRETE|ZO_FREREAL|ZO_SEGURO|ZO_SEGREAL|ZO_CAPINTE|ZO_CAPREAL|ZO_VLII|ZO_VLIPI|ZO_BASEICMS|'
cCpoEnch2	+= 'ZO_VLICMS|ZO_VLPIS|ZO_VLCOF|ZO_TXSISCO|ZO_DESCONS|ZO_COLLECT|ZO_DELIVER|ZO_HANDL|ZO_CAPATAZ|ZO_LIBERAC|ZO_ARMINFR|ZO_ARMPSEC|'
cCpoEnch2	+= 'ZO_MARINHA|ZO_TRANARM|ZO_REMOCAO|ZO_CUSTMOV|ZO_DTA|ZO_FRETINT|ZO_ESCOLTA|ZO_CUSTDES|ZO_SDA|ZO_DESPADM|ZO_CPMF|ZO_DESPCAM|ZO_IMP_IN|ZO_OUTDESP|'

cAltEnch2	:= 'ZO_PROCESS|ZO_TRANSP|ZO_NOMTRAS|ZO_VIATRAN|ZO_INTERM|ZO_DI|ZO_DTDI|ZO_LOCDESE|ZO_UFDESEM|ZO_INCOTER|ZO_TXCAMBI|ZO_PESOB|ZO_VLFRETE|ZO_SEGURO|'
cAltEnch2	+= 'ZO_CAPINTE|ZO_VLIPI|ZO_BASEICMS|ZO_VLICMS|ZO_VLPIS|ZO_VLCOF|ZO_TXSISCO|ZO_DESCONS|ZO_COLLECT|ZO_DELIVER|ZO_HANDL|ZO_CAPATAZ|ZO_LIBERAC|'
cAltEnch2	+= 'ZO_ARMINFR|ZO_ARMPSEC|ZO_MARINHA|ZO_TRANARM|ZO_REMOCAO|ZO_CUSTMOV|ZO_DTA|ZO_FRETINT|ZO_ESCOLTA|ZO_CUSTDES|ZO_SDA|ZO_DESPADM|ZO_CPMF|'
cAltEnch2	+= 'ZO_DESPCAM|ZO_IMP_IN|ZO_OUTDESP|'

cCpoGet2	:= 'ZP_ITEM|ZP_PRODUTO|ZP_DESC|ZP_QTD|ZP_PESO|ZP_ALIQII|ZP_II|ZP_VLORIG|ZP_VLUNIT|ZP_TOTAL|ZP_FRETEI|ZP_SEGUROI|ZP_BASEIPI|ZP_ALIQIPI|ZP_VLIPI|'
cCpoGet2	+= 'ZP_BASEPIS|ZP_ALIQPIS|ZP_VLPIS|ZP_BASECOF|ZP_ALIQCOF|ZP_VLCOF|ZP_MOEDA|ZP_TXCAMBI'
cAltGet2	:= 'ZP_PESO|ZP_VLUNIT|ZP_TOTAL|ZP_BASEIPI|ZP_ALIQIPI|ZP_VLIPI|ZP_BASEPIS|ZP_ALIQPIS|ZP_VLPIS|ZP_BASECOF|ZP_ALIQCOF|ZP_VLCOF|'

dbselectarea('SX3')
dbsetorder(1)
dbseek(cAlias1)

while !eof() .and. sx3->x3_arquivo == cAlias1
	
	if ( X3USO(SX3->X3_USADO) .And. AllTrim(SX3->X3_CAMPO) $ cCpoEnch2 )
		aadd(aCpoEnch2,sx3->x3_campo)
	endif
	
	if ( X3USO(SX3->X3_USADO) .And. AllTrim(SX3->X3_CAMPO) $ cAltEnch2 )
		aadd(aAltEnch2,sx3->x3_campo)
	endif
	
	dbskip()
enddo
// criar as variaveis de m-> pai
regtomemory(cAlias1,if(nOpc==3,.t.,.f.))
//
cProcess	:= m->zo_process
//
//  monta o aHeader
//
DbSelectArea("SX3")
while !eof() .and. sx3->x3_arquivo == cAlias2

	if ( X3USO(SX3->X3_USADO) .And. AllTrim(SX3->X3_CAMPO) $ cCpoGet1 )
		Aadd(aCpoGet1,{ AllTrim(X3Titulo()),;
			SX3->X3_CAMPO	,;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID	,;
			SX3->X3_USADO	,;
			SX3->X3_TIPO	,;
			SX3->X3_F3 		,;
			SX3->X3_CONTEXT,;
			SX3->X3_CBOX	,;
			SX3->X3_RELACAO})
	Endif
	if ( X3USO(SX3->X3_USADO) .And. AllTrim(SX3->X3_CAMPO) $ cAltGet1 )
		aadd(aAlterGet1,sx3->x3_campo)
	endif

	if ( X3USO(SX3->X3_USADO) .And. AllTrim(SX3->X3_CAMPO) $ cCpoGet2 )
		Aadd(aCpoGet2,{ AllTrim(X3Titulo()),;
			SX3->X3_CAMPO	,;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID	,;
			SX3->X3_USADO	,;
			SX3->X3_TIPO	,;
			SX3->X3_F3 		,;
			SX3->X3_CONTEXT,;
			SX3->X3_CBOX	,;
			SX3->X3_RELACAO})
	Endif
	if ( X3USO(SX3->X3_USADO) .And. AllTrim(SX3->X3_CAMPO) $ cAltGet2 )
		aadd(aAlterGet2,sx3->x3_campo)
	endif
	
	dbskip()
enddo
//
aHeaderDe	:= aclone(aCpoGet1)
//
nPosItem1	:= aScan(aHeaderDe,{|x| Alltrim(x[2]) == "ZP_ITEM"})
nPosProd1	:= aScan(aHeaderDe,{|x| Alltrim(x[2]) == "ZP_PRODUTO"})
nPosDesc1	:= aScan(aHeaderDe,{|x| Alltrim(x[2]) == "ZP_DESC"})
nPosDesIN	:= aScan(aHeaderDe,{|x| Alltrim(x[2]) == "ZP_DESC_IN"})
nPosDesPT	:= aScan(aHeaderDe,{|x| Alltrim(x[2]) == "ZP_DESC_PT"})
nPosNCM		:= aScan(aHeaderDe,{|x| Alltrim(x[2]) == "ZP_NCM"})
nPosAICM	:= aScan(aHeaderDe,{|x| Alltrim(x[2]) == "ZP_ALIQICM"})
nPosICM		:= aScan(aHeaderDe,{|x| Alltrim(x[2]) == "ZP_ICMS"})
nPosSUSIP	:= aScan(aHeaderDe,{|x| Alltrim(x[2]) == "ZP_SUS_IPI"})
//
aHeaderDI	:= aclone(aCpoGet2)
//
nPosItem	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_ITEM"})
nPosProd	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_PRODUTO"})
nPosDesc	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_DESC"})
nPosQtd		:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_QTD"})
nPosVlUn	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_VLUNIT"})
nPosTot		:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_TOTAL"})
nPosVlOr	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_VLORIG"})
nPosPeso	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_PESO"})
nPosAlII  	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_ALIQII"})
nPosII  	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_II"})
nPosFreI	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_FRETEI"})
nPosSegI	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_SEGUROI"})
nPosBIPI	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_BASEIPI"})
nPosAIPI	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_ALIQIPI"})
nPosVIPI	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_VLIPI"})
nPosBPIS	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_BASEPIS"})
nPosAPIS	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_ALIQPIS"})
nPosVPIS	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_VLPIS"})
nPosBCOF	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_BASECOF"})
nPosACOF	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_ALIQCOF"})
nPosVCOF	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_VLCOF"})
nPosMoed	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_MOEDA"})
nPosTxCB	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_TXCAMBI"})
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Faz o calculo automatico de dimensoes de objetos     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSize := MsAdvSize()
aObjects := {}
AAdd( aObjects, { 100, 100, .t., .t. } )
AAdd( aObjects, { 100, 100, .t., .t. } )
AAdd( aObjects, { 100, 020, .t., .f. } )

aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

aPosGet := MsObjGetPos(aSize[3]-aSize[1],315,{{003,033,160,200,240,263}} )
//
// faz a montagem a linha do aCols
//
if nOpc == 3
    //
	m->zo_numped	:= cA120Num
	m->zo_forne		:= cA120Forn
	m->zo_loja		:= cA120Loj
	m->zo_nome		:= sa2->a2_nome
	m->zo_moeda		:= nMoedaPed
	nMoeda			:= if(nTxMoeda==0,1,nTxMoeda)
	m->zo_txcambi	:= nMoeda
	m->ZO_PGIMPOR	:= 0
	m->zo_data		:= dA120Emis
	//
	for t:= 1 to len(aCols)
	    m->ZO_PGIMPOR	+= aCols[t,nPosTotSC7]
	next t
	//
	M->ZO_PGREAL := ROUND(m->(ZO_PGIMPOR*nMoeda),2)
	//
	//
	//
	for t:= 1 to len(aCols)
	
		sb1->(dbseek(xfilial('SB1')+aCols[t,nPosPrdSC7]))
		syd->(dbseek(xfilial('SYD')+sb1->(b1_posipi+b1_ex_ncm)))
		
		aadd(aColsDI,array(len(aHeaderDI)+1))
		aColsDI[t,nPosItem]	:= aCols[t,nPosIteSC7]
		aColsDI[t,nPosProd]	:= aCols[t,nPosPrdSC7]
		aColsDI[t,nPosDesc]	:= SB1->B1_DESC
		aColsDI[t,nPosQtd]	:= aCols[t,nPosQTDSC7]
		aColsDI[t,nPosPeso]	:= 0
		aColsDI[t,nPosVlUn]	:= (aCols[t,nPosVUnSC7] * nMoeda)
		aColsDI[t,nPosVlOr]	:= (aCols[t,nPosVUnSC7] * nMoeda)
		aColsDI[t,nPosTot]	:= (aCols[t,nPosTotSC7] * nMoeda)
		aColsDI[t,nPosAPIS]	:= SYD->YD_PER_PIS
		aColsDI[t,nPosACOF]	:= SYD->YD_PER_COF
		aColsDI[t,nPosMoed]	:= nMoedaPed
		aColsDI[t,nPosTxCB]	:= nMoeda
		aColsDI[t,nPosBIPI]	:= 0
		aColsDI[t,nPosBPIS]	:= 0
		aColsDI[t,nPosBCOF]	:= 0
		aColsDI[t,nPosVPIS]	:= 0
		aColsDI[t,nPosVIPI]	:= 0
		aColsDI[t,nPosVCOF]	:= 0
		aColsDI[t,nPosAIPI]	:= 0
		aColsDI[t,nPosAlII]	:= SYD->YD_PER_II
		aColsDI[t,nPosII]	:= ROUND(aColsDI[t,nPosVlOr] * (aColsDI[t,nPosAlII] / 100),2)
		aColsDI[t,nPosSegI]	:= M->ZO_SEGURO*(aCols[t,nPosTotSC7]/m->ZO_PGIMPOR)
		aColsDI[t,nPosFreI]	:= 0
	    aColsDI[t,len(aHeaderDI)+1]	:= .f.
		//
		aadd(aColsDe,array(len(aHeaderDe)+1))
		aColsDe[t,nPosItem]		:= aCols[t,nPosIteSC7]
		aColsDe[t,nPosProd]		:= aCols[t,nPosPrdSC7]
		aColsDe[t,nPosDesc]		:= SB1->B1_DESC
		aColsDe[t,nPosDesIN]	:= SB1->B1_YDESC_I
		aColsDe[t,nPosDesPT]	:= SB1->B1_YPTA
		aColsDe[t,nPosNCM]		:= SB1->B1_POSIPI
		aColsDe[t,nPosAICM]		:= 18	//criavar(aHeaderDe[nPosAICM,2])
		aColsDe[t,nPosICM]		:= criavar(aHeaderDe[nPosICM,2])
		aColsDe[t,nPosSUSIP]	:= criavar(aHeaderDe[nPosSUSIP,2])
	    aColsDe[t,len(aHeaderDe)+1]	:= .f.

	NEXT t
	//
    //
elseif nOpc <> 3 

	nMoeda			:= if(nTxMoeda==0,1,nTxMoeda)
	
	dbselectarea(cAlias2)
	dbsetorder(1)
	dbseek(xfilial(cAlias2)+(cAlias1)->ZO_numped)
	
	while !eof() .and. (cAlias2)->ZP_numped == (cAlias1)->ZO_numped
		aadd(aColsDI,array(len(aHeaderDI)+1))
		nCols++
		for t:= 1 to len(aHeaderDI)
			if trim(aHeaderDI[t,10]) <> 'V'
				aColsDI[nCols,t]	:= fieldget(fieldpos(aHeaderDI[t,2]))
			else
 				aColsDI[nCols,t]	:= criavar(aHeaderDI[t,2])
 		    endif
		    aColsDI[nCols,len(aHeaderDI)+1]	:= .f.
		next
		//
		aadd(aColsDe,array(len(aHeaderDe)+1))
		for t:= 1 to len(aHeaderDe)
			if trim(aHeaderDe[t,10]) <> 'V'
				aColsDe[nCols,t]	:= fieldget(fieldpos(aHeaderDe[t,2]))
			else
 				aColsDe[nCols,t]	:= criavar(aHeaderDe[t,2])
 				
 				if alltrim(aHeaderDe[t,2]) == 'ZP_DESC_IN' .and. empty(aColsDe[nCols,2])
 					aColsDe[nCols,t]	:= POSICIONE('SB1',1,XFILIAL('SB1')+aColsDe[nCols,2],'B1_YDESC_I')
 				elseif alltrim(aHeaderDe[t,2]) == 'ZP_DESC_PT' .and. empty(aColsDe[nCols,2])
 					aColsDe[nCols,t]	:= POSICIONE('SB1',1,XFILIAL('SB1')+aColsDe[nCols,2],'B1_YPTA')
 				endif
 				
 		    endif
 		    aColsDe[nCols,len(aHeaderDe)+1]	:= .f.
		next
		//		
		aadd(aAlt,recno())
		dbskip()
	enddo

	for t:= 1 to len(aCols)
		aColsDI[t,nPosVlOr]	:= (aCols[t,nPosVUnSC7] * nMoeda)
	next
endif

// cria as variaveis de m-> filho
regtomemory(cAlias2,if(nOpc==3,.t.,.f.))

nTopEnch	:= 002
nBotEnch	:= round((aInfo[4]/5)*2,0)
                                  
nTopGet		:= (nBotEnch + 1)
nBotGet		:= aInfo[4]// - nTopGet - 50

nMax		:= len(aColsDI)

aTitles	:= {OemtoAnsi('Desembara็o'),OemtoAnsi('Dados DI')}

// Exemplo: Aadd(aButtons,{"USER", {|| Alert("Inclua a Acao")}, "Contatos"})
aadd(aButtons,{"PRODUTO", {||Impr_Des()}, "Imp. Desemb."})
//aadd(aButtons,{"PRODUTO", {||Impr_Fec()}, "Imp. Fecham."})
aadd(aButtons,{"PRODUTO", {||u_Rodape_Imp()}, "Recalculo"})

//define msdialog oDlg title cCadastro from 178,181 to 665,881 pixel
define msdialog oDlg title cCadastro from aSize[7],0 to aSize[6],aSize[5] of oMainWnd pixel

	aPos	:= {nTopEnch,002,nBotEnch-10,aInfo[3]- 5}

	nBaixFold		:= nBotEnch * 2.45
	nDireFold		:= aInfo[3]

	oFolder	:= TFolder():New(001,001,aTitles,{"HEADER"},oDlg,,,, .T., .F.,nDireFold,nBaixFold)
	
	// Cria Componentes Padroes do Sistema
	@ 005,016 Say "Numero do processo de importa็ใo" Size 110,008 COLOR CLR_BLACK PIXEL OF oFolder:aDialogs[1]
	@ 018,016 MsGet oProcess Var cProcess Size 083,009 picture "@!" COLOR CLR_BLACK PIXEL OF oFolder:aDialogs[1]
	
	oGetD1	:= MsNewGetDados():New(040,002,nBotGet - 40,aInfo[3] - 5,3,cLinhaOk,cTudoOk,,aAlterGet1,nFreeze,nMax,,,,oFolder:aDialogs[1],aHeaderDe,aColsDe)	

	oGetD1:oBrowse:lhscroll	:= .f.
	oGetD1:aCols	:= aColsDe
	oGetD1:REFRESH()
    
	Enchoice(cAlias1, iif(nOpc == 3, 1 , 2 ), nOpc,/*aCRA*/,/*cLetra*/,/*cTexto*/,aCpoEnch2 ,aPos,;
	aAltEnch2,nModelo,/*nColMens*/,/*cMensagem*/,/*cTudoOk*/,oFolder:aDialogs[2],lF3,;
	lMemoria,lColumn,caTela,lNoFolder,lProperty)

	oGetD2	:= MsNewGetDados():New(nTopGet,002,nBotGet - 40,aInfo[3] - 5,3,cLinhaOk,cTudoOk,,aAlterGet2,nFreeze,nMax,,,,oFolder:aDialogs[2],aHeaderDI,aColsDI)
	
	oGetD2:oBrowse:lhscroll	:= .f.
	oGetD2:aCols	:= aColsDI
	oGetD2:REFRESH()

	nGetLin := aPosObj[3,1] -15
	//@ nGetLin	,aPosGet[1,2] SAY oSAY1 VAR Space(40)						SIZE 120,09 PICTURE "@!" OF oFolder:aDialogs[2] PIXEL
	//@ nGetLin	,aPosGet[1,3] SAY OemToAnsi("Total :")						SIZE 020,09 OF oFolder:aDialogs[2] PIXEL	//"Total :"
	@ nGetLin	,aPosGet[1,3] SAY OemToAnsi("Produto:")						SIZE 060,09 OF oFolder:aDialogs[2] PIXEL
	@ nGetLin	,aPosGet[1,4] SAY oSAY2 VAR 0 PICTURE TM(0,22,2)			SIZE 060,09 OF oFolder:aDialogs[2]	PIXEL
	@ nGetLin	,aPosGet[1,5] SAY OemToAnsi("Despesas:")					SIZE 030,09 OF oFolder:aDialogs[2] PIXEL	//"Desc. :"
	@ nGetLin	,aPosGet[1,6] SAY oSAY3 VAR 0 PICTURE TM(0,22,2)			SIZE 060,09 OF oFolder:aDialogs[2]	PIXEL RIGHT
	//@ nGetLin+10,aPosGet[1,5] SAY OemToAnsi("=")							SIZE 020,09 OF oFolder:aDialogs[2] PIXEL
	@ nGetLin+10,aPosGet[1,5] SAY OemToAnsi("Total :")						SIZE 020,09 OF oFolder:aDialogs[2] PIXEL	//"Total :"
	@ nGetLin+10,aPosGet[1,6] SAY oSAY4 VAR 0 PICTURE TM(0,22,2)			SIZE 060,09 OF oFolder:aDialogs[2] PIXEL RIGHT

	if !empty(cProcess)
		oProcess:disable()
	else
		oProcess:enable()
	endif

	SetKey( VK_F10, { || u_Recalc_imp() } ) 
	SetKey( VK_F11, { || u_Rodape_Imp() } ) 

	u_Rodape_Imp()

activate msdialog oDlg on INIT EnchoiceBar(oDlg, {||(oDlg:end(),lOk := .t.)},{||oDlg:end(),lOk := .f.},,aButtons)

if lOK
	IF nOpc == 3
		begin transaction
			GrvDados()
		end transaction
		
		rollbacksx8()
		
	elseif nOpc	== 4
		begin transaction
			AltDados()
		end transaction	
	elseif nOpc	== 5
		begin transaction
			ExclDados()
		end transaction	
	endif
endif

SetKey( VK_F10, ) 
SetKey( VK_F11, ) 

restarea(aAreaAnt)
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDADO_IMPO บAutor  ณMicrosiga           บ Data ณ  05/07/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
user function Rodape_Imp()
local nCambio	:= m->ZO_TXCAMBI
local nValPIS	:= 0
local nValCOF	:= 0
local nValIPI	:= 0
local nValIte	:= 0	

local aCol		:= oGetD2:aCols
Local nPosVlIt	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_VLUNIT"})
local nPosQTD	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_QTD"})
local nPosAlII	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_ALIQII"})
local nPosII	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_II"})
Local nPosVlOr	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_VLORIG"})
Local nPosVTot	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_TOTAL"})

Local nPosBIPI	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_BASEIPI"})
Local nPosBPIS  := aScan(aHeaderDI,{|x| AllTrim(x[2]) == "ZP_BASEPIS"})
Local nPosBCOF  := aScan(aHeaderDI,{|x| AllTrim(x[2]) == "ZP_BASECOF"})

Local nPosAIPI	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_ALIQIPI"})
Local nPosAPIS  := aScan(aHeaderDI,{|x| AllTrim(x[2]) == "ZP_ALIQPIS"})
Local nPosACOF  := aScan(aHeaderDI,{|x| AllTrim(x[2]) == "ZP_ALIQCOF"})

Local nPosVPIS	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_VLPIS"})
Local nPosVCOF  := aScan(aHeaderDI,{|x| AllTrim(x[2]) == "ZP_VLCOF"})
Local nPosVIPI  := aScan(aHeaderDI,{|x| AllTrim(x[2]) == "ZP_VLIPI"})

Local nPosPeso	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_PESO"})
Local nPosFreI	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_FRETEI"})
Local nPosSegI	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_SEGUROI"})

local nPosTxCa	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_TXCAMBI"})

LOCAL nValDolar	:= 0

nTotPed	:= 0
nTotDes	:= 0
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSoma as variaveis da Enchoice                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
M->ZO_PGREAL  := ROUND(m->ZO_PGIMPOR * nCambio,2)
m->ZO_FREREAL := round(M->ZO_VLFRETE * nCambio,2)
m->ZO_SEGREAL := round(M->ZO_SEGURO * nCambio,2)
m->ZO_CAPREAL := round(M->ZO_CAPINTE * nCambio,2)

nTotPed += M->ZO_VLIPI

nTotDES += M->ZO_VLICMS

nTotDes += M->ZO_TXSISCO
nTotDes += M->ZO_DESCONS
nTotDes += M->ZO_COLLECT
nTotDes += M->ZO_DELIVER
nTotDes += M->ZO_HANDL
nTotDes += M->ZO_CAPATAZ
nTotDes += M->ZO_LIBERAC
nTotDes += M->ZO_ARMINFR
nTotDes += M->ZO_ARMPSEC
nTotDes += M->ZO_MARINHA
nTotDes += M->ZO_TRANARM

nTotDes += M->ZO_REMOCAO
nTotDes += M->ZO_CUSTMOV
nTotDes += M->ZO_DTA
nTotDes += M->ZO_FRETINT
nTotDes += M->ZO_ESCOLTA
nTotDes += M->ZO_CUSTDES
nTotDes += M->ZO_SDA
nTotDes += M->ZO_DESPADM
nTotDes += M->ZO_CPMF
nTotDes += M->ZO_DESPCAM
nTotDes += M->ZO_IMP_IN 
nTotDes += M->ZO_OUTDESP

for t:=1 to len(aCol)

	aCol[t,nPosTxCa]	:= nCambio

	//aCol[t,nPosVlOr]	:= (aCol[t,nPosVlOr] / nCambio)
	//nValDolar			:= (aCol[t,nPosVlOr] / nCambio)
	aCol[t,nPosVlIt]	:= aCol[t,nPosVlOr]
	
	aCol[t,nPosVTot]	:= round(aCol[t,nPosVlIt] * aCol[t,nPosQTD],2)

    aCol[t,nPosFreI]	:= round((m->ZO_FREREAL * (aCol[t,nPosPeso] / m->ZO_PESOB)),5)
	aCol[t,nPosSegI]	:= round((m->ZO_SEGREAL * ((aCol[t,nPosVlOr] * aCol[t,nPosQTD])/ m->ZO_PGREAL)),5)
    //aCol[t,nPosFreI]	:= round((m->ZO_VLFRETE * (aCol[t,nPosPeso] / m->ZO_PESOB)),5)
	//aCol[t,nPosSegI]	:= round((m->ZO_SEGURO * ((nValDolar * aCol[t,nPosQTD])/ m->ZO_SEGURO)),5)

	aCol[t,nPosII]		:= round((((aCol[t,nPosFreI]+aCol[t,nPosSegI]+(aCol[t,nPosVlOr] * aCol[t,nPosQTD]))*aCol[t,nPosAlII])/100),2)

	aCol[t,nPosVlIt]	:= round(aCol[t,nPosVlOr] + ((aCol[t,nPosFreI] + aCol[t,nPosSegI] + aCol[t,nPosII] ) / aCol[t,nPosQTD]),5)
	//aCol[t,nPosVlIt]	:= round(nValDolar + ((aCol[t,nPosFreI] + aCol[t,nPosSegI] + aCol[t,nPosII] ) / aCol[t,nPosQTD]),5)
	aCol[t,nPosVTot]	:= round(aCol[t,nPosVlIt] * aCol[t,nPosQTD],2)
	
	aCol[t,nPosBIPI]	:= round(((aCol[t,nPosVlOr] * aCol[t,nPosQTD])+aCol[t,nPosFreI] + aCol[t,nPosSegI]),2)
	aCol[t,nPosBPIS]	:= round(((aCol[t,nPosVlOr] * aCol[t,nPosQTD])+aCol[t,nPosFreI] + aCol[t,nPosSegI]),2)
	aCol[t,nPosBCOF]	:= round(((aCol[t,nPosVlOr] * aCol[t,nPosQTD])+aCol[t,nPosFreI] + aCol[t,nPosSegI]),2)
	
	aCol[t,nPosVIPI]	:= round(((aCol[t,nPosBIPI] * aCol[t,nPosAIPI])/100),2)
	aCol[t,nPosVPIS]	:= round(((aCol[t,nPosBPIS] * aCol[t,nPosAPIS])/100),2)
	aCol[t,nPosVCOF]	:= round(((aCol[t,nPosBCOF] * aCol[t,nPosACOF])/100),2)
	
	nValIte	+= aCol[t,nPosVTot]
	nTotDes += aCol[t,nPosVPIS]
	//nTotDes += aCol[t,nPosVIPI]
	nTotDes += aCol[t,nPosVCOF]

	nValPIS	+= aCol[t,nPosVPIS]
	nValCOF	+= aCol[t,nPosVCOF]
	nValIPI	+= aCol[t,nPosVIPI]

next

oGetD2:aCols		:= aCol

M->ZO_VLPIS	:= nValPIS
M->ZO_VLCOF	:= nValCOF
M->ZO_VLIPI	:= nValIPI

nTotPed	+= nValIte

oSay2:SetText(nTotPed)
oSay3:SetText(nTotDes)
oSay4:SetText(IIF(nTotDes!=0,nTotPed+nTotDes,nTotPed))

aColsDI	:= oGetD2:aCols

oDlg:REFRESH()

return .t.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ GrvDados บ Autor ณ Roberto                   ณ 05/03/2009  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cadastro solicitacao de transferencia de produto por       บฑฑ
ฑฑบ          ณ armazem.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
static function GrvDados
local bCampo	:= {|nField|field(nField)}
local nItem		:= 0
local nCont		:= 0
local nPosProd	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_PRODUTO"})

procregua(len(aColsDI)+Fcount())

dbselectarea(cAlias1)

reclock(cAlias1,.t.)

	for t:= 1 to fCount()
		incproc()
		
		if 'ZO_FILIAL' == alltrim(FieldName(t))
			fieldput(t,xfilial(cAlias1))
		elseif 'ZO_PROCESS' == alltrim(FieldName(t))
			if !empty(cProcess)
				fieldput(t,cProcess)
			else
				fieldput(t,m->&(eval(bCampo,t)))
			endif
		else
			fieldput(t,m->&(eval(bCampo,t)))
		endif
	next

msunlock()

dbselectarea(cAlias2)
dbsetorder(2)	// filial + produto + num. pedido
//
//	Dados da Desembara็o
//
for t := 1 to len(aColsDe)

	incproc()
	
    if !aColsDe[t,len(aHeaderDe)+1]

		if dbseek(xfilial(cAlias2)+aColsDe[t,nPosProd]+(cAlias1)->zo_numped)
			reclock(cAlias2,.f.)
    	else
			reclock(cAlias2,.t.)
		endif

			for z:= 1 to len(aHeaderDe)
				if aHeaderDe[z,10] <> 'V'
					fieldput(fieldpos(aHeaderDe[z,2]),aColsDe[t,z])
				endif
			next		
			(cAlias2)->zp_filial	:= xfilial('SZP')
			(cAlias2)->zp_numped	:= (cAlias1)->zo_numped
		msunlock()
	endif

next t
//
//	Dados da DI
//
for t := 1 to len(aColsDI)

	incproc()
	
    if !aColsDI[t,len(aHeaderDI)+1]

		if dbseek(xfilial(cAlias2)+aColsDI[t,nPosProd]+(cAlias1)->zo_numped)
			reclock(cAlias2,.f.)
    	else
			reclock(cAlias2,.t.)
		endif

			for z:= 1 to len(aHeaderDI)
				if aHeaderDI[z,10] <> 'V'
					fieldput(fieldpos(aHeaderDI[z,2]),aColsDI[t,z])
				endif
			next		
			(cAlias2)->zp_filial	:= xfilial('SZP')
			(cAlias2)->zp_numped	:= (cAlias1)->zo_numped
		msunlock()
	endif

next t

confirmsx8()

return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AltDados บ Autor ณ Roberto                   ณ 05/03/2009  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cadastro solicitacao de transferencia de produto por       บฑฑ
ฑฑบ          ณ armazem.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
static function AltDados
local bCampo	:= {|nField|field(nField)}
local nItem		:= 0
local nPosProd	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_PRODUTO"})

procregua(len(aColsDI)+fcount())
dbselectarea(cAlias1)

reclock(cAlias1,.f.)

for t:= 1 to fcount()
	incproc()
	if 'FILIAL' $ fieldname(t)
		fieldput(t,xfilial(cAlias1))
	else
		fieldput(t,m->&(eval(bCampo,t)))
	endif
next

msunlock()

dbselectarea(cAlias2)
dbsetorder(2)	// filial + produto + num. pedido
//
//	Dados Desembara็o
//
for t := 1 to len(aColsDe)

	dbseek(xfilial(cAlias2)+aColsDe[t,nPosProd]+(cAlias1)->zo_numped)
	
	reclock(cAlias2,.f.)
	
		for z:= 1 to len(aHeaderDe)
			fieldput(fieldpos(trim(aHeaderDe[z,2])),aColsDe[t,z])
		next 

	msunlock()

next t	
//
//	Dados da DI
//
for t := 1 to len(aColsDI)

	dbseek(xfilial(cAlias2)+aColsDI[t,nPosProd]+(cAlias1)->zo_numped)
	
	reclock(cAlias2,.f.)
	
		for z:= 1 to len(aHeaderDI)
			fieldput(fieldpos(trim(aHeaderDI[z,2])),aColsDI[t,z])
		next 

	msunlock()

next t	

return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ExclDadosบ Autor ณ Roberto                   ณ 05/03/2009  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cadastro solicitacao de transferencia de produto por       บฑฑ
ฑฑบ          ณ armazem.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
static function ExclDados

procregua(len(aColsDI)+1)

dbselectarea(cAlias2)
dbsetorder(1)
dbseek(xfilial(cAlias2)+(cAlias1)->zo_numped)

while !eof() .and. (cAlias2)->zp_filial == xfilial(cAlias2) .and. (cAlias1)->zo_numped == (cAlias2)->zp_numped
	
	incproc()
	
	reclock(cAlias2,.f.)
		dbdelete()
	msunlock()
	
    dbskip()
    
enddo

dbselectarea(cAlias1)
dbsetorder(1)

incproc()

reclock(cAlias1,.f.)
	dbdelete()
msunlock()

return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ImpTudOk บ Autor ณ Roberto                   ณ 05/03/2009  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Valida็ใo de todo o processo de cadastro dos dados de      บฑฑ
ฑฑบ          ณ importa็ใo do pedido de compras.                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
user function ImpTudOk()
local lRet		:= .t.
local nDel		:= 0
local nCont		:= 0
local lRetMenos	:= .f.
local lRetMais	:= .f.

for t := 1 to len(aColsDI)
	if aColsDI[t,len(aheaderDI)+1]
		nDel++
	endif
next

if nDel == len(aColsDI)
	msginfo('Para excluir todos os itens, utilize a opcao EXCLUIR !',cCadastro)
	lRet	:= .f.
endif

if len(aColsDI) == 1 .and. alltrim(aColsDI[1,2]) == '' 
	msginfo('Campo de produto no grid nao foram preenchidos !',cCadastro)
	lRet	:= .f.
elseif len(aColsDI) == 1 .and. aColsDI[1,5] == 0
	msginfo('Campo de quantidade no grid nao foram preenchidos !',cCadastro)
	lRet	:= .f.
endif

return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ImpLinok บ Autor ณ Roberto                   ณ 05/03/2009  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Valida็ใo da linha do grid para cadastro de dados de impor-บฑฑ
ฑฑบ          ณ ta็ใo do pedido de compras.                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
user function ImpLinok()
local lRet		:= .t.


return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDADO_IMPO บAutor  ณMicrosiga           บ Data ณ  06/29/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
static function Impr_Des()
local wnrel 	:= FunName()
local cPath 	:= ''
local cRel		:= cProcess
local cTitulo	:= 'INSTRUวรO DE DESEMBARAวO'

//Inicio do lay-out / impressao
local lPreview 			:= .T.
local lAdjustToLegacy 	:= .F.
local lDisableSetup  	:= .T.

Private oFont08   	:= TFont():New("Arial",,8,,.F.,,,,.F.,.F.)
Private oFont08N  	:= TFont():New("Arial",,8,,.T.,,,,.F.,.F.)
Private oFont09   	:= TFont():New("Arial",,9,,.F.,,,,.F.,.F.)
Private oFont09N  	:= TFont():New("Arial",,9,,.T.,,,,.F.,.F.)
Private oFont10   	:= TFont():New("Arial",,10,,.F.,,,,.F.,.F.)
Private oFont10N  	:= TFont():New("Arial",,10,,.T.,,,,.F.,.F.)
Private oFont11   	:= TFont():New("Arial",,11,,.F.,,,,.F.,.F.)
Private oFont11N  	:= TFont():New("Arial",,11,,.T.,,,,.F.,.F.)
Private oFont12   	:= TFont():New("Arial",,12,,.F.,,,,.F.,.F.)
Private oFont12N  	:= TFont():New("Arial",,12,,.T.,,,,.F.,.F.)
Private oFont13   	:= TFont():New("Arial",,11,,.F.,,,,.F.,.F.)
Private oFont13N  	:= TFont():New("Arial",,11,,.T.,,,,.F.,.F.)
Private oFont14   	:= TFont():New("Arial",,12,,.F.,,,,.F.,.F.)
Private oFont14N	:= TFont():New("Arial",,12,,.T.,,,,.F.,.F.) 
private oPrn

if !szp->(dbseek(xfilial('SZP')+cA120Num))
	msgalert('Impressao deste relatorio, somente podera ser feito ap๓s salvamento do mesmo !')
	return
else
	cPath := cGetFile(,'Selecione o Local Para Salvar o Relatorio',1,,.F.,nOR(GETF_LOCALHARD,GETF_LOCALFLOPPY,GETF_RETDIRECTORY ),.F.,.T.)
	
	If AllTrim(cPath) == '' .or. empty(cRel) 
		msgalert('Destino nao selecionado ou numero do processo sem preenchimento !')
		Return()
	EndIf
	
	oPrn := FWMSPrinter():New(alltrim(cRel)+".rel",6,lAdjustToLegacy,,lDisableSetup) 
	
	//Abre tela de Definicoes de Impressora
	//Define o tamanho do papel
	
	oPrn:SetResolution(72)
	oPrn:SetMargin(00,00,00,00)
	oPrn:cPathPDF := cPath
	
	//oPrn:SetPortrait()
	oPrn:SetLandscape()		// A4     297mm x 210mm   876 x 620
	oPrn:SetPaperSize(9)	// funciona somente para impressao em pdf - A4     210mm x 297mm  620 x 876
	//oPrn:setup()
	
	Itens_Des(cTitulo)
	
	oPrn:EndPage()
	oPrn:Preview()
endif
	
return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPICKLIST  บAutor  ณMicrosiga           บ Data ณ  01/12/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
static function Itens_Des(cTitulo)
Local nLin			:= 0

Local nCol01 		:= 025	//Item
Local nCol02 		:= 060	//Descri็ao
Local nCol03 		:= 630	//ncm
Local nCol04 		:= 700	//aliq. icms
Local nCol05 		:= 720	//recolhido ou exonerado
Local nCol06 		:= 780	//ipi suspendo
//Local nCol07	 	:= 500	//
local nEspaco		:= 15
local nLinAux		:= 10

local nFimPg		:= 550
local nPg			:= 1

private lPrima		:= .t.

// A4     297mm x 210mm   876 x 620

dbSelectArea(cAlias2)
dbsetorder(1)
dbseek(xfilial(cAlias2)+(cAlias1)->zo_numped)

nLin := 1000

while !(cAlias2)->(Eof()) .and. (cAlias2)->zp_numped == (cAlias1)->zo_numped

	If nLin >= nFimPg
	
		nLin := XCabecD(cTitulo,nLin,@nPg)

	EndIf

	dbSelectArea('SB1')
	SB1->(dbSeek(xFilial('SB1')+(cAlias2)->zp_PRODUTO))
	
	oPrn:Say(nLin+2,nCol01		,Szp->zp_ITEM										,oFont09)
	oPrn:Say(nLin+2,nCol02		,(cAlias2)->zp_desc_in								,oFont09)
	oPrn:Say(nLin+2,nCol03		,transform((cAlias2)->zp_ncm,'@R 9999.99.99')		,oFont09)
	oPrn:Say(nLin+2,nCol04-20	,transform((cAlias2)->zp_aliqicm,'@E 99,99')		,oFont09)
	oPrn:Say(nLin+2,nCol05		,if((cAlias2)->zp_icms=='E','EXONERADO','RECOLHIDO'),oFont09)
	oPrn:Say(nLin+2,nCol06+10	,if((cAlias2)->zp_sus_ipi=='S','SIM','NAO')			,oFont09)
	
	nLin+=nLinAux
	oPrn:Say(nLin+2,nCol02		,sb1->b1_ypta							,oFont09)

	if !empty(sb1->b1_ypta2)
		nLin+=nLinAux
		oPrn:Say(nLin+2,nCol02		,sb1->b1_ypta2							,oFont09)	
	endif

	if !empty(sb1->b1_ypta3)
		nLin+=nLinAux
		oPrn:Say(nLin+2,nCol02		,sb1->b1_ypta3							,oFont09)	
	endif
	
	nLin+=nLinAux
	oPrn:Line(nLin ,020,nLin ,820)
	nLin+=5

	If nLin >= nFimPg
		oPrn:Say(nLin+2,350		,'***   C O N T I N U A   ***',oFont09)
	endif
	
	dbselectarea(cAlias2)
	dbskip()

enddo

return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPICKLIST  บAutor  ณMicrosiga           บ Data ณ  01/12/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function XCabecD(cTitulo,nLin,nPg)
Local cBitMap	:= '\system\Logo_nitere.bmp'

Local nCol01 		:= 025	//Item
Local nCol02 		:= 060	//Descri็ao
Local nCol03 		:= 630	//ncm
Local nCol04 		:= 680	//aliq. icms
Local nCol05 		:= 720	//recolhido ou exonerado
Local nCol06 		:= 785	//ipi suspendo
//Local nCol07	 	:= 500	//
local nEspaco		:= 15
local nLinAux		:= 7

If lPRIMA                
	oPrn:StartPage()
	lPRIMA := .F.
Else
	oPrn:EndPage()
	oPrn:StartPage()
EndIf

oPrn:Box(030,020,580,820)
nLin := 030
oPrn:SayBitmap(nLin+5,nLin,cBitMap,80,23)

nLin += nEspaco
oPrn:Say(nLin,300,cTitulo		,oFont14N)
nLin += nEspaco + nLinAux
oPrn:Line(nLin,020,nLin,820)
nLin += nLinAux

oPrn:Say(nLin+5,nCol01,'Item'						,oFont09N)
oPrn:Say(nLin+5,nCol02,'Descri็ao (Invoice/PTA)'	,oFont09N)
oPrn:Say(nLin+5,nCol03,'NCM'						,oFont09N)
oPrn:Say(nLin+5,nCol04,'%ICMS'			  		,oFont09N)
oPrn:Say(nLin+5,nCol05,'Recol./Exone.'			,oFont09N)
oPrn:Say(nLin+5,nCol06,'IPI Susp.'				,oFont09N)

nLin += nLinAux
oPrn:Line(nLin ,020,nLin ,820)
nLin += nLinAux

nLinAux := 570
oPrn:Line(nLinAux,020,nLinAux,820)
nLinAux+=07
oPrn:Say(nLinAux,022, 'Emitido em: '+DToC(Date()) + ' - ' + Time(),oFont08)
oPrn:Say(nLinAux,350, 'Nitere',oFont08)
oPrn:Say(nLinAux,776, 'Pแgina:  '+StrZero(nPg,3),oFont08)

nPg++

Return nLin
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDADO_IMPO บAutor  ณMicrosiga           บ Data ณ  06/29/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
static function Impr_Fec()
local wnrel 	:= FunName()
local cPath 	:= ''
local cRel		:= 'Fechamento de contas '+cProcess
local cTitulo	:= 'CONTROLE DE PRESTAวรO DE CONTAS '
local cTitulo2	:= 'PROCESSOS DE IMPORTAวรO'

//Inicio do lay-out / impressao
local lPreview 			:= .T.
local lAdjustToLegacy 	:= .F.
local lDisableSetup  	:= .T.

Private oFont08   	:= TFont():New("Arial",,8,,.F.,,,,.F.,.F.)
Private oFont08N  	:= TFont():New("Arial",,8,,.T.,,,,.F.,.F.)
Private oFont09   	:= TFont():New("Arial",,9,,.F.,,,,.F.,.F.)
Private oFont09N  	:= TFont():New("Arial",,9,,.T.,,,,.F.,.F.)
Private oFont10   	:= TFont():New("Arial",,10,,.F.,,,,.F.,.F.)
Private oFont10N  	:= TFont():New("Arial",,10,,.T.,,,,.F.,.F.)
Private oFont11   	:= TFont():New("Arial",,11,,.F.,,,,.F.,.F.)
Private oFont11N  	:= TFont():New("Arial",,11,,.T.,,,,.F.,.F.)
Private oFont12   	:= TFont():New("Arial",,12,,.F.,,,,.F.,.F.)
Private oFont12N  	:= TFont():New("Arial",,12,,.T.,,,,.F.,.F.)
Private oFont13   	:= TFont():New("Arial",,11,,.F.,,,,.F.,.F.)
Private oFont13N  	:= TFont():New("Arial",,11,,.T.,,,,.F.,.F.)
Private oFont14   	:= TFont():New("Arial",,12,,.F.,,,,.F.,.F.)
Private oFont14N	:= TFont():New("Arial",,12,,.T.,,,,.F.,.F.) 
private oPrn

if !szp->(dbseek(xfilial('SZP')+cA120Num))
	msgalert('Impressao deste relatorio, somente podera ser feito ap๓s salvamento do mesmo !')
	return
else
	cPath := cGetFile(,'Selecione o Local Para Salvar o Relatorio',1,,.F.,nOR(GETF_LOCALHARD,GETF_LOCALFLOPPY,GETF_RETDIRECTORY ),.F.,.T.)
	
	If AllTrim(cPath) == '' .or. empty(cRel) 
		msgalert('Destino nao selecionado ou numero do processo sem preenchimento !')
		Return()
	EndIf
	
	oPrn := FWMSPrinter():New(alltrim(cRel)+".rel",6,lAdjustToLegacy,,lDisableSetup) 
	
	//Abre tela de Definicoes de Impressora
	//Define o tamanho do papel
	
	oPrn:SetResolution(72)
	oPrn:SetMargin(00,00,00,00)
	oPrn:cPathPDF := cPath
	
	oPrn:SetPortrait()
	//oPrn:SetLandscape()		// A4     297mm x 210mm   876 x 620
	oPrn:SetPaperSize(9)	// funciona somente para impressao em pdf - A4     210mm x 297mm  620 x 876
	//oPrn:setup()
	
	Itens_Fec(cTitulo,cTitulo2)
	
	oPrn:EndPage()
	oPrn:Preview()
endif
	
return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPICKLIST  บAutor  ณMicrosiga           บ Data ณ  01/12/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
static function Itens_Fec(cTitulo, cTitulos2)
Local nLin			:= 0

Local nCol01 		:= 025	//Item
Local nCol02 		:= 060	//Descri็ao
Local nCol03 		:= 630	//ncm
Local nCol04 		:= 700	//aliq. icms
Local nCol05 		:= 720	//recolhido ou exonerado
Local nCol06 		:= 780	//ipi suspendo
//Local nCol07	 	:= 500	//
local nEspaco		:= 15
local nLinAux		:= 10

local nFimPg		:= 550
local nPg			:= 1

private lPrima		:= .t.

// A4     297mm x 210mm   876 x 620

dbSelectArea(cAlias2)
dbsetorder(1)
dbseek(xfilial(cAlias2)+(cAlias1)->zo_numped)

nLin := 1000

while !(cAlias2)->(Eof()) .and. (cAlias2)->zp_numped == (cAlias1)->zo_numped

	If nLin >= nFimPg
	
		nLin := XCabecF(cTitulo,nLin,@nPg)

	EndIf

/*

	dbSelectArea('SB1')
	SB1->(dbSeek(xFilial('SB1')+(cAlias2)->zp_PRODUTO))
	
	oPrn:Say(nLin+2,nCol01		,Szp->zp_ITEM										,oFont09)
	oPrn:Say(nLin+2,nCol02		,(cAlias2)->zp_desc_in								,oFont09)
	oPrn:Say(nLin+2,nCol03		,transform((cAlias2)->zp_ncm,'@R 9999.99.99')		,oFont09)
	oPrn:Say(nLin+2,nCol04-20	,transform((cAlias2)->zp_aliqicm,'@E 99,99')		,oFont09)
	oPrn:Say(nLin+2,nCol05		,if((cAlias2)->zp_icms=='E','EXONERADO','RECOLHIDO'),oFont09)
	oPrn:Say(nLin+2,nCol06+10	,if((cAlias2)->zp_sus_ipi=='S','SIM','NAO')			,oFont09)
	
	nLin+=nLinAux
	oPrn:Say(nLin+2,nCol02		,sb1->b1_ypta							,oFont09)

	if !empty(sb1->b1_ypta2)
		nLin+=nLinAux
		oPrn:Say(nLin+2,nCol02		,sb1->b1_ypta2							,oFont09)	
	endif

	if !empty(sb1->b1_ypta3)
		nLin+=nLinAux
		oPrn:Say(nLin+2,nCol02		,sb1->b1_ypta3							,oFont09)	
	endif
	
	nLin+=nLinAux
	oPrn:Line(nLin ,020,nLin ,820)
	nLin+=5

	If nLin >= nFimPg
		oPrn:Say(nLin+2,350		,'***   C O N T I N U A   ***',oFont09)
	endif
	
	dbselectarea(cAlias2)
	dbskip()
*/

enddo

return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPICKLIST  บAutor  ณMicrosiga           บ Data ณ  01/12/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function XCabecF(cTitulo,nLin,nPg)
Local cBitMap	:= '\system\Logo_nitere.bmp'

Local nCol01 		:= 025	//Item
Local nCol02 		:= 060	//Descri็ao
Local nCol03 		:= 630	//ncm
Local nCol04 		:= 680	//aliq. icms
Local nCol05 		:= 720	//recolhido ou exonerado
Local nCol06 		:= 785	//ipi suspendo
//Local nCol07	 	:= 500	//
local nEspaco		:= 15
local nLinAux		:= 7

If lPRIMA                
	oPrn:StartPage()
	lPRIMA := .F.
Else
	oPrn:EndPage()
	oPrn:StartPage()
EndIf

oPrn:Box(010,010,820,580)
nLin := 030
oPrn:SayBitmap(nLin+5,nLin,cBitMap,80,23)

nLin += nEspaco
oPrn:Say(nLin,300,cTitulo		,oFont14N)
nLin += nEspaco + nLinAux
oPrn:Line(nLin,020,nLin,820)
nLin += nLinAux

oPrn:Say(nLin+5,nCol01,'Item'						,oFont09N)
oPrn:Say(nLin+5,nCol02,'Descri็ao (Invoice/PTA)'	,oFont09N)
oPrn:Say(nLin+5,nCol03,'NCM'						,oFont09N)
oPrn:Say(nLin+5,nCol04,'%ICMS'			  		,oFont09N)
oPrn:Say(nLin+5,nCol05,'Recol./Exone.'			,oFont09N)
oPrn:Say(nLin+5,nCol06,'IPI Susp.'				,oFont09N)

nLin += nLinAux
oPrn:Line(nLin ,020,nLin ,820)
nLin += nLinAux

nLinAux := 570
oPrn:Line(nLinAux,020,nLinAux,820)
nLinAux+=07
oPrn:Say(nLinAux,022, 'Emitido em: '+DToC(Date()) + ' - ' + Time(),oFont08)
oPrn:Say(nLinAux,350, 'Nitere',oFont08)
oPrn:Say(nLinAux,776, 'Pแgina:  '+StrZero(nPg,3),oFont08)

nPg++

Return nLin
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDADO_IMPO บAutor  ณMicrosiga           บ Data ณ  08/03/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
user function Recalc_imp()
local nMoeda		:= if(nTxMoeda==0,1,nTxMoeda)

local nPosPrdSC7	:= aScan(aHeader,{|x| Alltrim(x[2]) == "C7_PRODUTO"})
local nPosTotSC7	:= aScan(aHeader,{|x| Alltrim(x[2]) == "C7_TOTAL"})
local nPosVUnSC7	:= aScan(aHeader,{|x| Alltrim(x[2]) == "C7_PRECO"})
local nPosQTDSC7	:= aScan(aHeader,{|x| Alltrim(x[2]) == "C7_QUANT"})
local nPosIteSC7	:= aScan(aHeader,{|x| Alltrim(x[2]) == "C7_ITEM"})

local nPosItem1		:= 0
LOCAL nPosProd1		:= 0
local nPosDesc1		:= 0
local nPosDesIN		:= 0
local nPosDesPT		:= 0
local nPosNCM		:= 0
local nPosAICM		:= 0
local nPosICM		:= 0
local nPosSUSIP		:= 0

local nPosItem		:= 0
LOCAL nPosProd		:= 0
local nPosDesc		:= 0
local nPosQtd		:= 0
local nPosVlUn		:= 0
local nPosVlOr		:= 0
local nPosTot		:= 0
local nPosAlII		:= 0
local nPosII		:= 0
local nPosFreI		:= 0
local nPosSegI		:= 0
local nPosBIPI		:= 0
local nPosAIPI		:= 0
local nPosVIPI		:= 0
local nPosBPIS		:= 0
local nPosAPIS		:= 0
local nPosVPIS		:= 0
local nPosBCOF		:= 0
local nPosACOF		:= 0
local nPosVCOF		:= 0
local nPosMoed		:= 0
local nPosTxCB		:= 0
//
aHeaderDe	:= aclone(aCpoGet1)
//
nPosItem1	:= aScan(aHeaderDe,{|x| Alltrim(x[2]) == "ZP_ITEM"})
nPosProd1	:= aScan(aHeaderDe,{|x| Alltrim(x[2]) == "ZP_PRODUTO"})
nPosDesc1	:= aScan(aHeaderDe,{|x| Alltrim(x[2]) == "ZP_DESC"})
nPosDesIN	:= aScan(aHeaderDe,{|x| Alltrim(x[2]) == "ZP_DESC_IN"})
nPosDesPT	:= aScan(aHeaderDe,{|x| Alltrim(x[2]) == "ZP_DESC_PT"})
nPosNCM		:= aScan(aHeaderDe,{|x| Alltrim(x[2]) == "ZP_NCM"})
nPosAICM	:= aScan(aHeaderDe,{|x| Alltrim(x[2]) == "ZP_ALIQICM"})
nPosICM		:= aScan(aHeaderDe,{|x| Alltrim(x[2]) == "ZP_ICMS"})
nPosSUSIP	:= aScan(aHeaderDe,{|x| Alltrim(x[2]) == "ZP_SUS_IPI"})
//
aHeaderDI	:= aclone(aCpoGet2)
//
nPosItem	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_ITEM"})
nPosProd	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_PRODUTO"})
nPosDesc	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_DESC"})
nPosQtd		:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_QTD"})
nPosVlUn	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_VLUNIT"})
nPosTot		:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_TOTAL"})
nPosVlOr	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_VLORIG"})
nPosPeso	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_PESO"})
nPosAlII  	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_ALIQII"})
nPosII  	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_II"})
nPosFreI	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_FRETEI"})
nPosSegI	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_SEGUROI"})
nPosBIPI	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_BASEIPI"})
nPosAIPI	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_ALIQIPI"})
nPosVIPI	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_VLIPI"})
nPosBPIS	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_BASEPIS"})
nPosAPIS	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_ALIQPIS"})
nPosVPIS	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_VLPIS"})
nPosBCOF	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_BASECOF"})
nPosACOF	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_ALIQCOF"})
nPosVCOF	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_VLCOF"})
nPosMoed	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_MOEDA"})
nPosTxCB	:= aScan(aHeaderDI,{|x| Alltrim(x[2]) == "ZP_TXCAMBI"})


for t:= 1 to len(aCols)
	
	sb1->(dbseek(xfilial('SB1')+aCols[t,nPosPrdSC7]))
	syd->(dbseek(xfilial('SYD')+sb1->(b1_posipi+b1_ex_ncm)))
		
	//aadd(aColsDI,array(len(aHeaderDI)+1))
	aColsDI[t,nPosItem]	:= aCols[t,nPosIteSC7]
	aColsDI[t,nPosProd]	:= aCols[t,nPosPrdSC7]
	aColsDI[t,nPosDesc]	:= SB1->B1_DESC
	aColsDI[t,nPosQtd]	:= aCols[t,nPosQTDSC7]
	//aColsDI[t,nPosPeso]	:= 0
	aColsDI[t,nPosVlUn]	:= (aCols[t,nPosVUnSC7] * nMoeda)
	aColsDI[t,nPosVlOr]	:= (aCols[t,nPosVUnSC7] * nMoeda)
	aColsDI[t,nPosTot]	:= (aCols[t,nPosTotSC7] * nMoeda)
	aColsDI[t,nPosAPIS]	:= SYD->YD_PER_PIS
	aColsDI[t,nPosACOF]	:= SYD->YD_PER_COF
	aColsDI[t,nPosMoed]	:= nMoedaPed
	aColsDI[t,nPosTxCB]	:= nMoeda
	//aColsDI[t,nPosBIPI]	:= 0
	//aColsDI[t,nPosBPIS]	:= 0
	//aColsDI[t,nPosBCOF]	:= 0
	//aColsDI[t,nPosVPIS]	:= 0
	//aColsDI[t,nPosVIPI]	:= 0
	//aColsDI[t,nPosVCOF]	:= 0
	//aColsDI[t,nPosAIPI]	:= 0
	aColsDI[t,nPosAlII]	:= SYD->YD_PER_II
	aColsDI[t,nPosII]	:= ROUND(aColsDI[t,nPosVlOr] * (aColsDI[t,nPosAlII] / 100),2)
	aColsDI[t,nPosSegI]	:= M->ZO_SEGURO*(aCols[t,nPosTotSC7]/m->ZO_PGIMPOR)
	//aColsDI[t,nPosFreI]	:= 0
    //aColsDI[t,len(aHeaderDI)+1]	:= .f.
	//
	//aadd(aColsDe,array(len(aHeaderDe)+1))
	aColsDe[t,nPosItem]		:= aCols[t,nPosIteSC7]
	aColsDe[t,nPosProd]		:= aCols[t,nPosPrdSC7]
	aColsDe[t,nPosDesc]		:= SB1->B1_DESC
	aColsDe[t,nPosDesIN]	:= SB1->B1_YDESC_I
	aColsDe[t,nPosDesPT]	:= SB1->B1_YPTA
	aColsDe[t,nPosNCM]		:= SB1->B1_POSIPI
	aColsDe[t,nPosAICM]		:= 18	//criavar(aHeaderDe[nPosAICM,2])
	aColsDe[t,nPosICM]		:= criavar(aHeaderDe[nPosICM,2])
	aColsDe[t,nPosSUSIP]	:= criavar(aHeaderDe[nPosSUSIP,2])
    //aColsDe[t,len(aHeaderDe)+1]	:= .f.

NEXT t

oGetD2:aCols		:= aColsDI

oGetD1:aCols		:= aColsDE

u_Rodape_Imp()

return