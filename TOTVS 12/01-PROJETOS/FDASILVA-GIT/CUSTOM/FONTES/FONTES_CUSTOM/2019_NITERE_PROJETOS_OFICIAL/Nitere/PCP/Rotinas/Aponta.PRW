#INCLUDE "rwmake.ch"
#INCLUDE "protheus.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณNOVO11    บ Autor ณ AP6 IDE            บ Data ณ  03/06/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Codigo gerado pelo AP6 IDE.                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
User Function Aponta()
// Variaveis Locais da Funcao
Local cOP	 	:= Space(15)
Local nQtd	 	:= 0
Local cTm		:= Space(3)
Local cObs	 	:= Space(100)
LOCAL cProd		:= space(15)
local cDesc		:= space(50)

// Variaveis Private da Funcao
Private _oDlg				// Dialog Principal

DEFINE MSDIALOG _oDlg TITLE "Apontamento de OP." FROM 178,181 TO 382,710 PIXEL

	// Cria as Groups do Sistema
	@ 003,009 TO 095,254 LABEL "" PIXEL OF _oDlg

	// Cria Componentes Padroes do Sistema
	@ 010,021 Say "Ordem de Produ็ใo :" Size 052,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 010,078 MsGet cOP F3 "SC2" Size 084,009 valid busca_prod(@cOP,@cProd,@cDesc) COLOR CLR_BLACK PIXEL OF _oDlg
	@ 022,042 Say "Produto :" Size 052,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 022,078 MsGet cProd when .f. Size 080,009 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 034,040 Say "Descri็ใo :" Size 052,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 034,078 MsGet cDesc when .f. Size 169,009 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 046,038 Say "Quantidade :" Size 032,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 046,078 MsGet nQtd picture '@E 999,999,999' Size 060,009 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 058,059 Say "TM :" Size 013,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 058,078 MsGet cTM  f3 'SF5_EX' Size 026,009 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 070,038 Say "Observa็ใo :" Size 034,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 070,078 MsGet cObs picture "@!" Size 169,009 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 088,096 Button "Confirmar" Size 037,012 PIXEL OF _oDlg Action(Confirmar(@cOP,@nQtd,@cTm,@cObs,@cProd,@cDesc))
	@ 088,206 Button "Sair" Size 037,012 PIXEL OF _oDlg Action(_oDlg:end())

ACTIVATE MSDIALOG _oDlg CENTERED 

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณNOVO11    บAutor  ณMicrosiga           บ Data ณ  06/03/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
static function confirmar(cOP,nQtd,cTm,cObs,cProd,cDesc)

Local nQuant		:= nQtd
Local cTpMov		:= cTm
Local cProduto  	:= ""
Local cUnidade  	:= ""
Local cArmazem		:= ""
Local dDataEmis		:= ddatabase
local cDoc			:= ''
local cCC			:= ''

Local _aVetor 		:= {}
local cTotPar		:= ''
local cArqLog		:= ''

local cMsg			:= ''
local aOP			:= {}
local aProd			:= {}

Private lMsErroAuto 	:= 	.F.
Private	lMsHelpAuto		:=	.T.

if nQtd <= 0 .or. empty(cTm) .or. empty(cOP)
	msgalert('Campos necessario para o apontamento, nใo foram preenchidos !')
	return
endif
//
//	carga da ordem de produ็ใo
//
dbselectarea('SC2')
dbsetorder(1)  // filial + OP + item + sequencia
dbseek(xfilial('SC2')+substr(alltrim(cOP),1,8)+'001')
cCC		:= sc2->c2_cc

dbseek(xfilial('SC2')+alltrim(cOP))


while !eof() .and. sc2->c2_num == substr(cOP,1,6)

	if ascan(aOP,sc2->(c2_num+c2_item+c2_sequen)) == 0
	     
		aadd(aOP	,{sc2->(c2_num+c2_item+c2_sequen),sc2->c2_quant,sc2->c2_quje,IF(nQuant > sc2->c2_quant .or. sc2->c2_quant > nQuant, sc2->c2_quant,nQuant),cCC})
		aadd(aProd	,{sc2->c2_produto, sc2->c2_um, sc2->c2_local})
	
	endif

	if empty(sc2->c2_cc)
		reclock('SC2',.f.)
			sc2->c2_cc	:= cCC
		msunlok()
	endif

	dbskip()
enddo
//
//  posicione da ultima para a primeiro selecionada
//
for t:= len(aOP) to 1 step -1

	if (aOP[t,3] + nQuant) == aOP[t,2]
		cTotPar		:= 'T'
	else
		cTotPar		:= 'P'
	endif
	
	cDoc	:= substr(aOP[t,1],1,8)
	
	_aVetor:={	{"D3_TM"      	,cTpMov        		,NIL},;
				{"D3_COD"     	,aProd[t,1]    		,NIL},;
				{"D3_UM"      	,aProd[t,2]      	,NIL},;
				{"D3_QUANT"   	,aOP[t,4]         	,NIL},;
				{"D3_OP"      	,aOp[t,1]			,NIL},;
				{"D3_LOCAL"   	,aProd[t,3]      	,NIL},;
				{"D3_DOC"     	,cDoc				,NIL},;
				{"D3_EMISSAO" 	,dDataEmis     		,NIL},;
				{"D3_CC" 		,aOP[t,5]  			,NIL},;
				{"D3_PARCTOT" 	,cTotPar       		,NIL},;
				{"D3_OBS1"		,cObs				,Nil}}
	
	MSExecAuto({|x,y| MATA250(x,y)},_aVetor,3) //Inclusao
	
	If lMsErroAuto
		
		DisarmTransaction()
		
		cArqLog := "log"+alltrim(cOP)+dtos(ddatabase)+STRTRAN(TIME(),':','')+".LOG"
		mostraerro("\LOGS\",cArqLog)
	
		cMsg	:= "Nใo foi feito o apontamento devido a erro. Ver log do sistema."
	
	Else
		
		cMsg	:= "Apontamento feito com sucesso..."
	Endif
	
	msgalert(cMsg)

next t

cOP		 	:= Space(15)
nQtd	 	:= 0
cTm			:= Space(3)
cObs	 	:= Space(100)
cProd		:= space(15)
cDesc		:= space(50)

return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAPONTA    บAutor  ณMicrosiga           บ Data ณ  06/03/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
static function busca_prod(cOP,cProd,cDesc)
local aArea		:= getarea()
local lRet		:= .t.

dbselectarea('SC2')
if dbseek(xfilial('SC2')+alltrim(cOP))

	cProd	:= sc2->c2_produto
	cDesc	:= posicione('SB1',1,xfilial('SB1')+sc2->c2_produto,'B1_DESC')

endif

restarea(aArea)
return lRet