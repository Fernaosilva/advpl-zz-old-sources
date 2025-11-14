#INCLUDE "rwmake.ch"
#include 'protheus.ch'
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO11    º Autor ³ AP6 IDE            º Data ³  16/05/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Codigo gerado pelo AP6 IDE.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function Gera_NFE(cAlias,nReg,nOpcX)
local aArea			:= getarea()
local cAlias1		:= 'SZO'
local cAlias2		:= 'SZP'
local cSerie		:= getmv('MV_#SERIMP')

local cDoc 			:= soma1(Tabela( "01",cSerie),9)
local nDespesa		:= 0

Local aCabec 		:= {}
Local aItens 		:= {}
Local aLinha 		:= {}
Local nX     		:= 0
Local nY     		:= 0
Local lOk    		:= .T.
local cNumPed		:= sc7->c7_num
local cNaturez		:= ''
local cFornece		:= sc7->(c7_fornece+c7_loja)
local cMsg			:= ''
local aPedItem		:= {}
local nCont			:= 0
local nPos			:= 0

Private lMsHelpAuto := .T.
PRIVATE lMsErroAuto := .F.

dbselectarea('SA2')
dbsetorder(1)	// filial + codigo  + loja
dbseek(xfilial('SA2')+sc7->(c7_fornece+c7_loja))

if upper(alltrim(sa2->a2_est)) # 'EX'
	msgalert('Fornecedor interno, esta opção e somente para importação !')
	return
endif

cNaturez	:= if (empty(sa2->a2_naturez),'2006',alltrim(sa2->a2_naturez))

DbSelectArea("SE4")
DbSetOrder(1)

SE4->(MsSeek(xFilial("SE4")+SC7->C7_COND))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbselectarea(cAlias1)
dbseek(xfilial(cAlias1)+cNumPed)

nDespesa += (cAlias1)->ZO_VLICMS
nDespesa += (cAlias1)->ZO_VLPIS
nDespesa += (cAlias1)->ZO_VLCOF

nDespesa += (cAlias1)->ZO_TXSISCO
nDespesa += (cAlias1)->ZO_DESCONS
nDespesa += (cAlias1)->ZO_COLLECT
nDespesa += (cAlias1)->ZO_DELIVER
nDespesa += (cAlias1)->ZO_HANDL
nDespesa += (cAlias1)->ZO_CAPATAZ
nDespesa += (cAlias1)->ZO_LIBERAC
nDespesa += (cAlias1)->ZO_ARMINFR
nDespesa += (cAlias1)->ZO_ARMPSEC
nDespesa += (cAlias1)->ZO_MARINHA
nDespesa += (cAlias1)->ZO_TRANARM

nDespesa += (cAlias1)->ZO_REMOCAO
nDespesa += (cAlias1)->ZO_CUSTMOV
nDespesa += (cAlias1)->ZO_DTA
nDespesa += (cAlias1)->ZO_FRETINT
nDespesa += (cAlias1)->ZO_ESCOLTA
nDespesa += (cAlias1)->ZO_CUSTDES
nDespesa += (cAlias1)->ZO_SDA
nDespesa += (cAlias1)->ZO_DESPADM
nDespesa += (cAlias1)->ZO_CPMF
nDespesa += (cAlias1)->ZO_DESPCAM
nDespesa += (cAlias1)->ZO_IMP_IN 
nDespesa += (cAlias1)->ZO_OUTDESP

cMsg	:= ''
IF !EMPTY((cAlias1)->zo_di)
	cMsg	+= 'DI : ' + (cAlias1)->zo_di
endif
if (cAlias1)->zo_vlpis # 0
	cMsg	+= ' PIS : R$ ' + transform((cAlias1)->zo_vlpis,'@E 999,999,999.99')
endif
if (cAlias1)->zo_vlcof # 0
	cMsg	+= ' COFINS : R$ ' + transform((cAlias1)->zo_vlcof,'@E 999,999,999.99')
endif
if (cAlias1)->zo_txsisco # 0
	cMsg	+= ' TX. SISCOMEX : R$ ' + TRANSFORM((cAlias1)->zo_txsisco,'@E 999,999,999.99')
endif
if (cAlias1)->zo_vlicms	# 0
	cMsg	+= ' ICMS : R$ ' + transform((cAlias1)->zo_vlicms,'@E 999,999,999.99')
endif
if nDespesa # 0
	cMsg	+= ' DESP. ACESSORIAS : R$ ' + TRANSFORM(nDespesa,'@E 999,999,999.99')
endif

aCabec := {}

aadd(aCabec,{"F1_TIPO"   	,"N"})
aadd(aCabec,{"F1_FORMUL" 	,"S"})
aadd(aCabec,{"F1_DOC"    	,cDoc})
aadd(aCabec,{"F1_SERIE"  	,cSerie})
aadd(aCabec,{"F1_EMISSAO"	,dDataBase})
aadd(aCabec,{"F1_FORNECE"	,sc7->c7_fornece})
aadd(aCabec,{"F1_LOJA"   	,sc7->c7_loja})
aadd(aCabec,{"F1_ESPECIE"	,"SPED"})
aadd(aCabec,{"F1_COND"		,SC7->C7_COND})
//aadd(aCabec,{"F1_MENNOTA"	,cMsg})
aadd(aCabec,{"F1_TEXTP11"	,substr(cMsg,  1,60)})
aadd(aCabec,{"F1_TEXTP12"	,SUBSTR(cMsg, 61,60)})
AADD(aCabec,{"F1_TEXTP13"	,SUBSTR(cMsg,121,60)})
AADD(aCabec,{"F1_TEXTP14"	,SUBSTR(cMsg,181,60)})
AADD(aCabec,{"F1_TEXTP15"	,SUBSTR(cMsg,241,60)})
AADD(aCabec,{"F1_TEXTP16"	,SUBSTR(cMsg,301,60)})

dbselectarea(cAlias2)
dbsetorder(1)	//	filial + num. pedido
dbseek(xfilial(cAlias2)+cNumPed)

aItens 		:= {}
aPedItem	:= {}

while !eof() .and. (cAlias2)->zp_numped == cNumPed

	DbSelectArea("SB1")
	DbSetOrder(1)
	
	SB1->(MsSeek(xFilial("SB1")+(cAlias2)->zp_produto))

	aLinha := {}

	aadd(aLinha,{"D1_FILIAL"	,xfilial('SD1')			,Nil})
	aadd(aLinha,{"D1_ITEM" 		,(cAlias2)->zp_item		,Nil})
	aadd(aLinha,{"D1_COD"  		,(cAlias2)->zp_PRODUTO	,Nil})
	aadd(aLinha,{"D1_DESCPRO"  	,(cAlias2)->zp_DESC		,Nil})
	aadd(aLinha,{"D1_QUANT"		,(cAlias2)->zp_qtd		,Nil})
	aadd(aLinha,{"D1_VUNIT"		,(cAlias2)->zp_vlunit	,Nil})
	aadd(aLinha,{"D1_TOTAL"		,(cAlias2)->zp_total	,Nil})
	aadd(aLinha,{'D1_LOCAL'		,sb1->b1_locpad			,NIL})
	aadd(aLinha,{'D1_TIPO'		,'N'					,NIL})
	aadd(aLinha,{'D1_RATEIO'	,'2'					,NIL})
	aadd(aLinha,{'D1_CC'		,'DT450000'				,NIL})
	//aadd(aLinha,{'D1_PEDIDO'	,sc7->c7_num			,NIL})
	//aadd(aLinha,{'D1_ITEMPC'	,(cAlias2)->zp_item		,NIL})
	
	aadd(aPedItem,{(cAlias2)->zp_PRODUTO,(cAlias2)->zp_item,cNumPed})
	
	aadd(aItens,aLinha)

	dbselectarea(cAlias2)
	dbskip()
enddo

aadd(aCabec,{"F1_DESPESA"   ,nDespesa})
aadd(aCabec,{"E2_NATUREZ"	,cNaturez})

dbselectarea('SC7')
dbseek(xfilial('SC7')+cNumPed)

///
///  msexecauto mata140
///
MSExecAuto({|x,y,z| MATA140(x,y,z)}, aCabec, aItens, 3)

If !lMsErroAuto
	dbselectarea('SX5')
	if dbseek(XFILIAL('SX5')+'01'+ALLTRIM(cSerie))
		RECLOCK('SX5',.F.)
			SX5->X5_DESCRI	:= cDoc
			SX5->X5_DESCspa	:= cDoc
			SX5->X5_DESCeng	:= cDoc
		MSUNLOCK()
	endif
	
	dbselectarea('SC7')
	dbsetorder(1)	// filial + pedido
	
	dbseek(xfilial('SC7')+cNumPed)
	
	while !eof() .and. sc7->c7_num == cNumPed
		RECLOCK('SC7',.F.)
			sc7->c7_qtdacla		:= sc7->c7_quant
		MSUNLOCK()
		
		dbskip()
	enddo
    /**/
	SD1->(DBCOMMIT())
	dbselectarea('SD1')
	dbsetorder(1)	// filial + doc + serie + fornecedor + loja + produto + item
	dbseek(xfilial('SD1') + cDoc + cSerie + cFornece + aPedItem[1,1] + aPedItem[1,2])
	while !eof() .and. sd1->(d1_doc+d1_serie+d1_fornece+d1_loja) == cDoc + cSerie + cFornece

		//dbseek(xfilial('SD1') + cDoc + cSerie + cFornece + aPedItem[nCont,1] + aPedItem[nCont,2])
		nPos	:= ascan(aPedItem,{|x| Alltrim(x[1]) == alltrim(sd1->d1_cod)})
		
		reclock('SD1',.f.)
			sd1->D1_PEDIDO	:= aPedItem[nPos,3]
			sd1->D1_ITEMPC	:= aPedItem[nPos,2]
		msunlock()
		
    	dbskip()
    	//nCont++
	
	enddo

	/**/
	msgalert('Pre-Nota '+cDoc+' serie ' +cSerie+' gerada com sucesso.')
Else
	mostraerro()
EndIf

restarea(aArea)
Return