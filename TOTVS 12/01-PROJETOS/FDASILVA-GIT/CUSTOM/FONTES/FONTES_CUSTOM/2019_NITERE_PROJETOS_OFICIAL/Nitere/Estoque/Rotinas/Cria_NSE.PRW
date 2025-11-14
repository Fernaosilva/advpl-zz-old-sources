#INCLUDE "rwmake.ch"
#include 'protheus.ch'
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO13    º Autor ³ AP6 IDE            º Data ³  09/11/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Codigo gerado pelo AP6 IDE.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function Cria_NSE()
// Variaveis Locais da Funcao
Local cProd			:= Space(30)
Local cDescr		:= Space(80)
Local nQtd			:= 0
Local cOBS	 		:= Space(25)
Local oProd
Local oDescr
Local oQtd
Local oObs

// Variaveis Private da Funcao
Private _oDlg				// Dialog Principal

DEFINE MSDIALOG _oDlg TITLE "Criação de Serial para Produto sem Ordem de Produção." FROM 178,181 TO 339,717 PIXEL

	// Cria as Groups do Sistema
	@ 004,003 TO 072,266 LABEL "" PIXEL OF _oDlg

	// Cria Componentes Padroes do Sistema
	@ 016,007 Say "Produto :" Size 023,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 016,044 MsGet oProd Var cProd picture '@!' F3 "SB1" Size 076,009 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 016,174 Button "Busca" Size 037,012 PIXEL OF _oDlg Action(Busca_SB1(cProd,@cDescr,@oDescr))
	@ 029,007 Say "Descrição :" Size 029,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 029,044 MsGet oDescr Var cDescr Size 215,009 COLOR CLR_BLACK PIXEL OF _oDlg when .f.
	@ 042,007 Say "Quantidade :" Size 032,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 042,044 MsGet oQtd Var nQtd picture '@E 999,999,999' Size 060,009 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 055,007 Say "Obs :" Size 013,008 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 055,044 MsGet oObs Var cObs picture '@!' Size 069,009 COLOR CLR_BLACK PIXEL OF _oDlg	
	@ 065,174 Button "Gerar" Size 037,012 PIXEL OF _oDlg Action(Confirmar(@cProd,@nQtd,@cDescr,@cObs))
	@ 065,223 Button "Sair" Size 037,012 PIXEL OF _oDlg Action(_oDlg:end())

ACTIVATE MSDIALOG _oDlg CENTERED 

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CRIA_NSE  ºAutor  ³Microsiga           º Data ³  11/09/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function Busca_SB1(cProduto,cDesc,oDesc)

DbselectArea("SB1")
Dbsetorder(1)
If Dbseek(xFilial("SB1")+cProduto)
	cDesc	:= alltrim(sb1->b1_desc)
	oDesc:refresh()
Else
	// Produto nao encontrado na SB1
	Aviso("Atencao","Produto nao encontrado no cadastro de produtos (SB1). Informe o ADM do sistema deste erro!!!",{"Ok"},2)
endif

return 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CRIA_NSE  ºAutor  ³Microsiga           º Data ³  11/09/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function Confirmar(cProduto,nQtd,cDescr,cObs)
local cMsg			:= ''

Local nNumSerUlt	:= ''	 				// Ultimo numero de serie
Local nNumSerIni    := 0	 				// Numero de serie inicial
Local nNumSerFim    := 0	 				// Numero de serie final

local cAno			:= ''					// ano para o serial
local cSemana		:= ''					// numero de semana do ano para o serial
local xNumSerUlt	:= ''					// sequencia auxiliar de geração de numero de serie
local lSerIBM		:= .f.					// gera serial IBM
local cPartNum		:= ''					// Part Number IBM
local cCodEmIBM		:= getmv('MV_#CODIBM')	// Codigo da empresa na IBM
local cNumSerIBM	:= ''					// numero de serie da IBM
local nSeqIBM		:= 0					// Sequencial da IBM
Local cSerIBMIni    := ''	 				// Numero de serie inicial
Local cSerIBMFim    := ''	 				// Numero de serie final
local cNSEIBM		:= ''

DbselectArea("SB1")
Dbsetorder(1)
Dbgotop()
If Dbseek(xFilial("SB1")+cProduto)
     
	// Valida se produto controla numero de serie
	If sb1->B1_CONNSE <> "1"
		msgalert('Produto não esta com o flag de geração de numero de serie habilitado !')
		Return
	Endif
           
	if sb1->b1_xseribm == 'S'
		lSerIBM		:= .t.
		cPartNum	:= if(empty(sb1->b1_xparnum),'XXXXXXX',alltrim(sb1->b1_xparnum))
	endif

Else
    
	// Produto nao encontrado na SB1
	Aviso("Atencao","Produto nao encontrado no cadastro de produtos (SB1). Informe o ADM do sistema deste erro!!!",{"Ok"},2)
	Return    

Endif  

// Acessa tabela de numero de serie (SZB)
DbselectArea("SZF")
Dbsetorder(2)	// Filial + Num Serie
// Ultimo registro
DBGoBottom()
nNumSerUlt := substr(cValToChar(szf->ZF_NUMSER),5,6)

cAno		:= substr(dtos(dDatabase),3,2)
cSemana		:= u__semana(dDatabase,'C',2)

if lSerIBM
	cNumSerIBM	:= '5S2'+cPartNum+'BR'+cCodEmIBM+cAno+cSemana+'M'

	dbsetorder(12)	// filial + produto + serial IBM
	if dbseek(xfilial()+cProduto+cNumSerIBM)
		
	    while !eof() .and. substr(szf->zf_seribm,1,19) == cNumSerIBM
	    	nSeqIBM++
	    	dbskip()
	    enddo
	
	endif

endif

// Gera dados para gravacao
For nCont := 1 To nQtd

	// Numeros de serie do intervalo
	xNumSerUlt	:= strzero((val(nNumSerUlt) + 1),6)
	nNumSerUlt	:= if (len(xNumSerUlt) == 7, '000000',xNumSerUlt)
	nNumSer 	:= val(cAno+cSemana+nNumSerUlt)
	cNSEIBM		:= if(empty(cNumSerIBM),'',cNumSerIBM+strzero((nCont+nSeqIBM),3))

	// Primeiro numero de serie
	If nCont == 1 
		nNumSerIni 	:= val(cAno+cSemana+nNumSerUlt)
		cSerIBMIni	:= if(empty(cNumSerIBM),'',cNumSerIBM+strzero((nCont+nSeqIBM),3))
	// Ultimo numero de serie
	elseIf nCont == nQtd
		nNumSerFim 	:= val(cAno+cSemana+nNumSerUlt)
		cSerIBMFim	:= if(empty(cNumSerIBM),'',cNumSerIBM+strzero((nCont+nSeqIBM),3))
	Endif

	// Gravacao dos dados
	Reclock("SZF",.T.)
	
		szf->ZF_FILIAL	:= xFilial("SZF")
		szf->ZF_PRODUTO	:= cProduto
		szf->ZF_DESC	:= sb1->B1_DESC
		szf->zf_obs		:= cObs
		szf->ZF_NUM		:= 'REVEND'
		szf->ZF_ITEM	:= ''
		szf->ZF_SEQUEN	:= ''
		szf->ZF_EMISOP	:= dDataBase
		szf->ZF_NUMSER	:= nNumSer
		szf->zf_seribm	:= cNSEIbm
		szf->Zf_DTAPO	:= dDataBase

	Msunlock() 

next
//
// Aviso de geracao
cMsg	:= "Foi gerados numeros de serie de " + Alltrim(Str(nNumSerIni)) + " ate " + Alltrim(Str(nNumSerFim)) + " para o produto!!!"
//
if lSerIBM
	cMsg	+= chr(13) + chr(10)
	cMsg	+= "Foi gerados numeros de serie para IBM de "
	cMsg	+= Alltrim(cSerIBMIni) + " ate " + Alltrim(cSerIBMFim) + " para o produto!!!"
endif
//
//
//
msgalert(cMsg)
//
cProduto	:= Space(30)
cDescr		:= Space(80)
nQtd		:= 0
cObs		:= space(15)
_oDlg:refresh()
//
return