#include "PROTHEUS.CH"

/*/{Protheus.doc} PlsCtbSE1
Efetua a contabilizacao de um titulo a receber
@type function
@author PLSTEAM
@since 18.09.03
@version 1.0
/*/
function PlsCtbSE1(nHdlPrv,cPadrao,cPrograma,cLote,_F1,_F2,_F3,_F4,_F5,_F6,_F7,aFlagCTB,cModo,aRegBFQ,cChavTitPai)
local nTotDoc 	:= 0
local nRegAtu 	:= 0
local cSql		:= "" 
local cArea 	:= alias()
local nQtdReg 	:= 0
local nQtdLid 	:= 0
local cCodPro 	:= ""
local nTam1   	:= TamSX3("BSQ_CODSEQ")[1]
local lContab 	:= .f.
local cPad01	:= ''
local nInd    	:= 0
local nVez		:= 0
Local nRecSe1	:= 0
local nPos		:= 0
local nValParc  := 0
local lLctoCtb	:= .f.	// Guarda conteudo do LanceiCtb para loop no BM1/BMN
local lCtCusto	:= .f.	// Flag para verificar se há Custo Operacional nesse Título
local lCtCoPar	:= .f.	// Flag para verificar se há Co-Participação nesse Título
local lCtTxAdm	:= .f.	// Flag para verificar se há Taxa Administrativa nesse Título
local cCtpl15	:= getNewPar('MV_PLCT15','104/127/134/137/138/139/140/141/142/143/144/145') 	// Lancamento de Faturamento de Custo Operacional 
local cCtpl16	:= getNewPar('MV_PLCT16','116/121/124/147/148/149/150/151/152/153/154/155') 	// Lancamento de Faturamento de Co-Participacao
local cCtpl17	:= getNewPar('MV_PLCT17','117/156/157/158/159/160/161/162/163/164/165/166/167') // Lancamento de Faturamento de Taxa Administrativa sobre Custo Operacional
local cCtpl18	:= getNewPar('MV_PLCT18','168/169/170/171/172/173/174/175/176/177') 			// Lancamento de Faturamento de Taxa Administrativa sobre Co-Participacao
local aRetPF	:= {}
local aPosVl1	:= {}	// Array de lançamentos de faturamento - valor custo operacional
local aPosVl2	:= {}	// Array de lançamentos de faturamento - valor co-participacao
local aPosTx1	:= {}	// Array de lançamentos de faturamento - taxa custo operacional
local aPosTx2	:= {}	// Array de lançamentos de faturamento - taxa co-participacao

default aFlagCTB := {}
default aRegBFQ  := {}
default cChavTitPai := ""

private lPlsUlt := .f.
private cTipPF 	:= '' 
private cTipPF1 := '' 
private cTipAto := '' 
private aRetVlr := {} 
private aRetTxa := {} 
private nPosLct := 0
private cAlias	:= ''

if len(aRegBFQ) == 0
	
	if  getNewPar("MV_PLSATIV", .f.)
	
		aRegBFQ := {}
	
		BFQ->(dbSetOrder(1))
		BFQ->(dbGoTop())
	
		do while ! BFQ->(Eof())
		
			aAdd(aRegBFQ, { BFQ->BFQ_FILIAL, BFQ->BFQ_CODINT, BFQ->BFQ_PROPRI, BFQ->BFQ_CODLAN, BFQ->BFQ_CONTAB })
		
		BFQ->(dbSkip())
		endDo
		
	endIf
endIf

BA1->(dbSetOrder(2))
BA3->(dbSetOrder(1))
BBT->(dbSetOrder(7))
BED->(dbSetOrder(3))   // BED-Cobranca/Vias de Carteirinha
BF4->(dbSetOrder(1))
BFQ->(dbSetOrder(1))
BHT->(dbSetOrder(3))
BI3->(dbSetOrder(1))
BMK->(dbSetOrder(1))
BQC->(dbSetOrder(1))
BSQ->(dbSetOrder(1))
BSP->(dbSetOrder(1))
BT6->(dbSetOrder(1))
BTO->(dbSetOrder(3))

// Verifica se tem a matricula informada no SE1                        
if  ! empty(SE1->E1_MATRIC)
	
	// Posiciona BA3-Familia                                           
	if  SE1->(E1_CODINT+E1_CODEMP+E1_MATRIC) <> BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)
		BA3->(msSeek(xFilial("BA3") + SE1->(E1_CODINT+E1_CODEMP+E1_MATRIC)))
	endIf
	
	// Posiciona BI3-Produto Saude                                     
	if  BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO) <> BI3->(BI3_CODINT+BI3_CODIGO+BI3_VERSAO)
		BI3->(msSeek(xFilial("BI3") + BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO)))
	endIf
	
	// Posiciona BT6-Subcontrato - Contrato Pessoa Juridica                                       
	if  BA3->BA3_TIPOUS = "2" 
		BT6->(msSeek(xFilial("BT6")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB+BA3_CODPLA+BA3_VERSAO)))
	endIf
	
endIf

// Verifica se tem o subcontrato informado no SE1                      
if  !empty(SE1->(E1_CODINT+E1_CODEMP+E1_CONEMP+E1_VERCON+E1_SUBCON+E1_VERSUB))
	
	// Posiciona BQC-Subcontrato                                       
	if  SE1->(E1_CODINT+E1_CODEMP+E1_CONEMP+E1_VERCON+E1_SUBCON+E1_VERSUB) <> BQC->(BQC_CODIGO+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB)
		BQC->(msSeek(xFilial("BQC") + SE1->(E1_CODINT+E1_CODEMP+E1_CONEMP+E1_VERCON+E1_SUBCON+E1_VERSUB)))
	endIf
	
endIf

// Posiciona BBT-Titulos gerados pelo PLS (complemento do SE1)         
BBT->(msSeek(xFilial("BBT") + SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)))

if  ! empty(BBT->BBT_CODTIP)
	
	// Cobranca de carteirinha
	if  BBT->BBT_CODTIP = "107" 

		// localiza a cobranca de identificacao que originou o titulo
		BED->(msSeek(xFilial("BED") + SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)))
		
	endIf
	
endIf

// Posiciona BFQ - Lancamentos do Faturamento                          
if  ! empty(BBT->BBT_CODTIP)
	BFQ->(msSeek(xFilial("BFQ") + BBT->(BBT_CODOPE+BBT_CODTIP)))
endIf

// Incluida para contabilizar o lancamento padronizado oriundo do mod. 
// Financeiro, ativando posteriormente os LPs do mod.PLS. 13/05/08 RC  
if  VerPadrao(cPadrao)

	nTotDoc	+= detProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB,RetArrCTL(cPadrao))

	lContab  := .t.
	lLctoCtb := iIf(LanceiCtb, LanceiCtb, lLctoCtb)
	
endIf

// Processa LP P00/P10-valores baseados no SE1
// Inclusao do CR (P00)                         
cPadrao := retLP(1, cModo)

if  VerPadrao(cPadrao)

	nTotDoc	+= detProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao))
	lContab := .t.
	lLctoCtb:= iIf(LanceiCtb, LanceiCtb, lLctoCtb)
	
endIf


// Processa 2 vezes:                                                   
//    -> 1. vez para o BM1 - composicao de cobranca                    
//    -> 2. vez para o BMN - historico da composicao de cobranca para  
//                           titulos cancelados                        
for nVez := 1 to 2
	
	// Zera variáveis para tratamento no BM1 e no BMN
	lCtCusto	:= .f.	// Flag para verificar se há Custo Operacional nesse Título
	lCtCoPar	:= .f.	// Flag para verificar se há Co-Participação nesse Título
	lCtTxAdm	:= .f.	// Flag para verificar se há Taxa Administrativa nesse Título
	
	// Verifica qual alias ira processar desta vez                     
	if  nVez == 1
		cAlias := "BM1"
	else
	
		SIX->(dbSetOrder(1))
		if  ! PLSaliasEX("BMN") .or. ! SIX->(msSeek("BMN4"))
			exit
		endIf
		
		cAlias := "BMN"
		
	endIf
	
	// Posiciona no primeiro registro do BM1
	&(cAlias+"->(dbSetOrder(4))") // BM1_FILIAL + BM1_PREFIX + BM1_NUMTIT + BM1_PARCEL + BM1_TIPTIT + BM1_CODINT + BM1_CODEMP + BM1_MATRIC + BM1_TIPREG + BM1_CODTIP
	&(cAlias+"->(MsSeek(xFilial('"+cAlias+"')+'" + cChavTitPai + "'))")

	// Processa Lancamentos de Composicao de Cobranca ...
	while ! &(cAlias+"->(Eof())") .And. &(cAlias+"->("+cAlias+"_FILIAL+"+cAlias+"_PREFIX+"+cAlias+"_NUMTIT+"+cAlias+"_PARCEL+"+cAlias+"_TIPTIT)") == xFilial(cAlias) + cChavTitPai
		
		// Se nao encontrar o lancamento no BFQ ou se BFQ_CONTAB for igual a "0", NAO CONTABILIZA
		nInd := aScan(aRegBFQ, { |x| x[1]+x[2]+x[3]+x[4] == xFilial("BFQ")+&(cAlias+"->("+cAlias+"_CODINT+"+cAlias+"_CODTIP)") })
		
		if nInd == 0
			&(cAlias+"->(dbSkip())")
			loop
		else
			if aRegBFQ[nInd, 5] == "0"
				&(cAlias+"->(dbSkip())")
				loop
			endIf
		endIf
		
		// Se contabilizando BM1, é inclusão de título e o BM1_LAPRO já foi marcado
		if nVez == 1 .and. cModo == "ICR" .and. !empty(&(cAlias+"->("+cAlias+"_LAPRO)"))
			&(cAlias+"->(dbSkip())")
			loop
		endIf
		
		// Posiciona BA3-Familia                                               
		if  &(cAlias+"->("+cAlias+"_CODINT+"+cAlias+"_CODEMP+"+cAlias+"_MATRIC)") <> BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)
			BA3->(msSeek(xFilial("BA3")+&(cAlias+"->("+cAlias+"_CODINT+"+cAlias+"_CODEMP+"+cAlias+"_MATRIC)")))
		endIf
		
		// Posiciona BA1-Usuario                                               
		if  &(cAlias+"->("+cAlias+"_CODINT+"+cAlias+"_CODEMP+"+cAlias+"_MATRIC+"+cAlias+"_TIPREG)") <> BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
			BA1->(msSeek(xFilial("BA1")+&(cAlias+"->("+cAlias+"_CODINT+"+cAlias+"_CODEMP+"+cAlias+"_MATRIC+"+cAlias+"_TIPREG)")))
		endIf
		
		// Identifica codigo do produto a ser posicionado                      
		if  ! empty(BA1->BA1_CODPLA)
			cCodPro := BA1->BA1_CODPLA
		else
			cCodPro := BA3->BA3_CODPLA
		endIf
		
		// Posiciona BI3-Produto Saude                                         
		if  &(cAlias+"->"+cAlias+"_CODINT") + cCodPro <> BI3->(BI3_CODINT+BI3_CODIGO)
			BI3->(msSeek(xFilial("BI3") + &(cAlias+"->"+cAlias+"_CODINT") + cCodPro))
		endIf
		
		// Posiciona BHT-Cadastro Parametros Produto x Contabilidade           
		//           (Produto Saude / Alterar / Parametros Contabilizacao)     
		//   Obs: o campo CODIGO na chave do BHT = Operadora+Produto           
		if  &(cAlias+"->"+cAlias+"_CODINT") + cCodPro + &(cAlias+"->"+cAlias+"_CODTIP") <> BHT->(BHT_CODIGO+BHT_CODOCO)
			BHT->(msSeek(xFilial("BHT") + &(cAlias+"->"+cAlias+"_CODINT") + cCodPro + &(cAlias+"->"+cAlias+"_CODTIP")))
		endIf
		
		// Se for pessoa juridica,                                             
		// Posiciona BQC-Subcontrato                                           
		// Posiciona BT6-Contratos x Produtos                                  
		if  BA3->BA3_TIPOUS == "2"
			BQC->(msSeek(xFilial("BQC")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB)))
			BT6->(msSeek(xFilial("BT6")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB+BA3_CODPLA+BA3_VERSAO)))
		endIf
		
		// Posiciona BSQ-Debito/Credito Cobranca                               
		//           (Faturamento / Debitos/Creditos)                          
		// Posiciona BSP-Cadastro Debitos/Creditos Cobranca                    
		//           (Faturamento / Tp Lanc Deb/Cred)                          
		if  &(cAlias+"->"+cAlias+"_alias") = "BSQ"

			if  substr(&(cAlias+"->"+cAlias+"_ORIGEM"),1,nTam1) <> BSQ->BSQ_CODSEQ
				BSQ->(msSeek(xFilial("BSQ") + substr(&(cAlias+"->"+cAlias+"_ORIGEM"),1,nTam1)))
			endIf
			
			if  BSQ->BSQ_CODLAN <> BSP->BSP_CODSER
				BSP->(msSeek(xFilial("BSP") + BSQ->BSQ_CODLAN))
			endIf
			
		else
		
			BSQ->(DbGoBottom())
			BSQ->(dbSkip())
			BSP->(DbGoBottom())
			BSP->(dbSkip())
			
		endIf
		
		// Posiciona BFQ - Lancamentos do Faturamento                          
		if  &(cAlias+"->("+cAlias+"_CODINT+"+cAlias+"_CODTIP)") <> BFQ->(BFQ_CODINT+BFQ_PROPRI+BFQ_CODLAN)
			BFQ->(msSeek(xFilial("BFQ") + &(cAlias+"->("+cAlias+"_CODINT+"+cAlias+"_CODTIP)")))
		endIf

		// Verifica se na composicao de cobrança (BM1) existe algum tipo de    
		// lançamento que precisa ser contabilizado no nível do procedimento.  
		// RN136 - Contabilizar: Co em VD, Participacao e Taxa Administrativa. 
		// RC - 03/10/07.                                                      
		// Analisa se o lançamento é de Custo Operacional  /// ???? e o Plano é Pré-Pagamento
		if BFQ->(BFQ_PROPRI+BFQ_CODLAN) $ cCtpl15

			lCtCusto	:= .t.
		
		// Analisa se o lançamento é de Co-Participação
		elseIf BFQ->(BFQ_PROPRI+BFQ_CODLAN) $ cCtpl16
			
			lCtCoPar	:= .t.
		
		// Analisa se o lançamento é de Taxa Administrativa sobre Custo Operacional ou sobre Co-Participação
		elseIf BFQ->(BFQ_PROPRI+BFQ_CODLAN) $ cCtpl17+'/'+cCtpl18
			
			lCtTxAdm	:= .t.
			
		endIf
		
		// Verifica se eh opcional                  
		// Opcionais/Termos Aditivos                           
		if  &(cAlias+"->"+cAlias+"_CODTIP") = "102" 
			
			// Posiciona BF4-Opcionais dos Usuarios                                
			if  &(cAlias+"->("+cAlias+"_CODINT+"+cAlias+"_CODEMP+"+cAlias+"_MATRIC+"+cAlias+"_TIPREG)") + alltrim(&(cAlias+"->"+cAlias+"_CODEVE")) <> BF4->(BF4_CODINT+BF4_CODEMP+BF4_MATRIC+BF4_TIPREG+BF4_CODPRO)
				BF4->(msSeek(xFilial("BF4") + &(cAlias+"->("+cAlias+"_CODINT+"+cAlias+"_CODEMP+"+cAlias+"_MATRIC+"+cAlias+"_TIPREG)") + alltrim(&(cAlias+"->"+cAlias+"_CODEVE"))))
			endIf
			
		else
			
			// Posiciona BF4-Opcionais dos Usuarios - move para fim de arquivo     
			BF4->(DbGoBottom())
			BF4->(dbSkip())
			
		endIf
		
		// Ponto de entrada para permitir posicionar outras tabelas                
		if  ExistBlock("PLSCTBP1")
			ExecBlock("PLSCTBP1",.f.,.f.)
		endIf
		
		// Executa LP, caso identificado                                       
		nQtdLid++
		lPlsUlt := nQtdLid == nQtdReg
		
		// Executa LP, caso identificado
		// Inclusao do CR (P01/P02)      
		cPadrao := retLP(2, cModo, cAlias)
		
		if  VerPadrao(cPadrao)
		
			nTotDoc += detProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao))
			lContab := .t.
			lLctoCtb:= iIf(LanceiCtb, LanceiCtb, lLctoCtb)
			
		endIf
		
		//Marca o registro de composição de cobrança como provisionado nos       
		//lançamentos padronizados, independente da contabilização deste.        
		//Necessário para identificar se o registro foi provisionado em casos de 
		//cancelamento antes da contabilização.                                  
		if nVez == 1 .and. empty(&(cAlias+"->("+cAlias+"_LAPRO)"))
			
			RecLock(cAlias,.f.)
				&(cAlias+"->("+cAlias+"_LAPRO)") := 'S'
			&(cAlias+"->(msUnlock())")
			
		endIf
		
		// Acessa proximo registro gravando antes o posicionamento atual       
		nRegAtu	:= &(cAlias+"->(Recno())")

		&(cAlias+"->(dbSkip())")
		
	endDo
	
	
	//Retorna posicionamento do BM1/BMN para permitir que os lançamentos padronizados
	//verifiquem se o registro já foi contabilizado na provisão.                     
	&(cAlias+"->(dbGoTo("+Trim(Str(nRegAtu,0))+"))")
	
	// Contabiliza guias no nível do procedimento, se houver lancto PLS    
	// RN136 - Contabilizar: Co em VD, Participacao e Taxa Administrativa. 
	// Se inclusao do CR, posiciona no BD6 direto pelo SE1
	// Inclusao do CR (P05/P06/P07)
	if cModo == "ICR"     
	
		cPadrao := "9A4"
		cPad01	:= "9A5"
		cPad02	:= "9A6"
		
	// Exclusao do CR  - SERÁ DESATIVADO (P15/P16/P17)	
	elseIf cModo == "ECR"     
		
		cPadrao := "9AC"
		cPad01	:= "9AD"
		cPad02	:= "9AE"
		
	// Baixa do CR (P45/P46/P47)	
	elseIf cModo == "BCR"     
		
		cPadrao := "9B0"
		cPad01	:= "9B1"
		cPad02	:= "9B2"
		
	// Cancelamento da Baixa do CR (P55/P56/P57)	
	elseIf cModo == "CBCR"    
		
		cPadrao := "9B8"
		cPad01	:= "9B9"
		cPad02	:= "9BA"
		
	endIf
	
	if nVez == 1
		cAlias	:= 'BD6'
	else

		// Se exclusao ou baixa por cancelamento, posiciona no BD6 pelo BMO (Historico do Relacionamento Titulos x Guias)
		SIX->(dbSetOrder(1))
		if  ! PLSaliasEX("BMO") .or. !SIX->(msSeek("BMO1"))
			exit
		endIf
		
		//GRAVACAO do BMO NO PL625E1D/PL629E1D
		cAlias	:= 'BMO'
		
	endIf
	
	if ( lCtCusto .or. lCtCoPar .or. lCtTxAdm ) .and. ( VerPadrao(cPadrao) .or. VerPadrao(cPad01) .or. VerPadrao(cPad02) )
		
		// Cria Array de posicionamento de lançamentos
		// Lancamento Custo Operacional - Valor
		aAdd( aPosVl1, '104' )
		aAdd( aPosVl1, '127' )
		aAdd( aPosVl1, '134' )
		aAdd( aPosVl1, '137' )
		aAdd( aPosVl1, '138' )
		aAdd( aPosVl1, '139' )
		aAdd( aPosVl1, '140' )
		aAdd( aPosVl1, '141' )
		aAdd( aPosVl1, '142' )
		aAdd( aPosVl1, '143' )
		aAdd( aPosVl1, '144' )
		aAdd( aPosVl1, '145' )
		
		// Lancamento Custo Operacional - Taxa
		aAdd( aPosTx1, '156' )
		aAdd( aPosTx1, '157' )
		aAdd( aPosTx1, '158' )
		aAdd( aPosTx1, '159' )
		aAdd( aPosTx1, '160' )
		aAdd( aPosTx1, '161' )
		aAdd( aPosTx1, '162' )
		aAdd( aPosTx1, '163' )
		aAdd( aPosTx1, '164' )
		aAdd( aPosTx1, '165' )
		aAdd( aPosTx1, '166' )
		aAdd( aPosTx1, '167' )
		
		// Lancamento CoParticipacao - Valor
		aAdd( aPosVl2, '116' )
		aAdd( aPosVl2, '' )			// Posicões 2 e 3 não são utilizadas
		aAdd( aPosVl2, '' )
		aAdd( aPosVl2, '147' )
		aAdd( aPosVl2, '148' )
		aAdd( aPosVl2, '149' )
		aAdd( aPosVl2, '150' )
		aAdd( aPosVl2, '151' )
		aAdd( aPosVl2, '152' )
		aAdd( aPosVl2, '153' )
		aAdd( aPosVl2, '154' )
		aAdd( aPosVl2, '155' )
		
		// Lancamento CoParticipacao - Taxa
		aAdd( aPosTx2, '168' )
		aAdd( aPosTx2, '' )			// Posicões 2 e 3 não são utilizadas
		aAdd( aPosTx2, '' )
		aAdd( aPosTx2, '169' )
		aAdd( aPosTx2, '170' )
		aAdd( aPosTx2, '171' )
		aAdd( aPosTx2, '172' )
		aAdd( aPosTx2, '173' )
		aAdd( aPosTx2, '174' )
		aAdd( aPosTx2, '175' )
		aAdd( aPosTx2, '176' )
		aAdd( aPosTx2, '177' )
		
		// Tratamento incluido em 14/05/08 para tratamento contábil em lotes de intercâmbio
		if BTO->(dbSeek(xFilial('BTO')+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO),.f.))
			
			cString	:= '0'+AllTrim(BTO->BTO_OPEORI+SE1->(E1_PLNUCOB+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CODINT+E1_CODEMP+E1_MATRIC+E1_TIPREG))
			cStrWhl := '0'+BTO->BTO_OPEORI+SE1->(E1_PLNUCOB+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)
			
		else
			
			cString	:= '0'+AllTrim(SE1->(E1_CODINT+E1_PLNUCOB+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CODINT+E1_CODEMP+E1_MATRIC+E1_TIPREG))
			cStrWhl := '0'+SE1->(E1_CODINT+E1_PLNUCOB+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)
			
		endIf
		
		// CRIAR INDICE NO BD6- BD6_FILIAL+BD6_STAFAT+BD6_OPEFAT+BD6_NUMFAT+BD6_PREFIX+BD6_NUMTIT+BD6_PARCEL+BD6_TIPTIT+BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG
		&(cAlias+"->(dbOrderNickName('"+cAlias+"CONT'))")
		&(cAlias+"->(dbSeek(xFilial('"+cAlias+"')+ cString, .f. ))")
		
		while ! &(cAlias+"->(Eof())") .and. &(cAlias+"->("+cAlias+"_FILIAL+"+cAlias+"_STAFAT+"+cAlias+"_OPEFAT+"+cAlias+"_NUMFAT+"+cAlias+"_PREFIX+"+cAlias+"_NUMTIT+"+cAlias+"_PARCEL+"+cAlias+"_TIPTIT )") == xFilial(cAlias)+cStrWhl
			
			// Se houver participação financeira
			// P05 ou P45
			if &(cAlias+"->("+cAlias+"_VLRBPF)") > 0 .and. VerPadrao(cPadrao)			
			
				nTotDoc	+= detProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao))
				lContab := .t.
				lLctoCtb:= iIf(LanceiCtb, LanceiCtb, lLctoCtb)
				
			endIf
			
			// Se houver taxa administrativa
			if &(cAlias+"->("+cAlias+"_VLRTAD)") > 0 .and. VerPadrao(cPad01)			// P06 ou P46
			
				nTotDoc	+= detProva(nHdlPrv,cPad01,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPad01))
				lContab := .t.
				lLctoCtb:= iIf(LanceiCtb, LanceiCtb, lLctoCtb)
				
			endIf
			
			// Se nao houver participação financeira e nem taxas				// P05
			if VerPadrao(cPadrao) .and. &(cAlias+"->("+cAlias+"_VLRTPF)") <= 0 .and. &(cAlias+"->("+cAlias+"_VLRBPF)") <= 0 .and. &(cAlias+"->("+cAlias+"_VLRTAD)") <=0
				
				nTotDoc	+= detProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao))
				lContab := .t.
				lLctoCtb:= iIf(LanceiCtb, LanceiCtb, lLctoCtb)
				
				&(cAlias+"->(dbSkip())")
				
				loop
				
			endIf
			
			// P07 ou P47
			if VerPadrao(cPad02)			
				
				if cAlias == 'BD6'
					
					// Posiciona BMK em Eof() para não executar lançamentos por ele nesta condição
					BMK->(dbGoBottom())
					BMK->(dbSkip())
					
					// Identifica se a participação financeira é referente a Custo Operacional ou Co-Participação
					// Se Custo Operacional por Compra de procedimento (C.O. em PP)
					if &(cAlias+"->("+cAlias+"_GUIACO)") = '1'
						
						cTipPF	:= '1'
						
					// Se lançamento de Custo Operacional em Demais Modalidades	
					elseIf &(cAlias+"->("+cAlias+"_PERCOP)")==100 .OR. &(cAlias+"->"+cAlias+"_VLRBPF == "+cAlias+"->("+cAlias+"_VLRTPF - "+cAlias+"_VLRTAD)")
						
						cTipPF	:= '0'
						
					// demais trata em Co-Participação	
					else
						
						cTipPF	:= '2'
						
					endIf
					
					// Chama funcao que retornará array do PLTIPATO
					// Parâmetro: 1-Custo Operacional  / 2-Co-Participacao
					// Executa a chamada da PLTIPATO e retorna array com lctos.
					aRetPF	:= PLSTIPOCOP(cTipPF)			
					
					aRetVlr	:= aRetPF[1]
					aRetTxa	:= aRetPF[2]
					
					if valType(aRetVlr) == 'A'
						
						for nPos := 1 to len(aRetVlr)
						
							nPosLct	:= nPos
							
							// Para Co-Participação não existe lançamento nas posições 2 e 3
							if cTipPF == '2' .and. nPos >= 2 .and. nPos <= 3
								
								loop
							endIf
							
							// Verifica se há valor nessa posição do lançamento
							if aRetVlr[nPosLct] > 0
								
								// Posiciona BFQ para utilização no Lançamento P07, para classificacao do ato no CTBPLS11
								if cTipPF $ '0/1'
									BFQ->(dbSeek(xFilial('BFQ')+PlsIntPad()+aPosVl1[nPosLct],.f.))
								else		
									BFQ->(dbSeek(xFilial('BFQ')+PlsIntPad()+aPosVl2[nPosLct],.f.))
								endIf

								if BFQ->BFQ_CONTAB == "0"
									loop
								endIf
								
								// Chamada do Lançamento P07
								if  VerPadrao(cPad02)
									
									nTotDoc	+= detProva(nHdlPrv,cPad02,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPad02))
									lContab := .t.
									lLctoCtb:= iIf(LanceiCtb, LanceiCtb, lLctoCtb)
									
								endIf
								
							endIf
							
						Next
						
					endIf
					
					// Muda a variavel somente para tratamento nos lançamentos
					if valType(aRetTxa) == 'A'
						
						cTipPF	:= iIf(cTipPF== '0', '5', iIf(cTipPF=='1', '3', '4' ) )
						
						for nPos := 1 to len(aRetTxa)
						
							nPosLct	:= nPos
						
							// Para Co-Participação não existe lançamento nas posições 2 e 3
							if cTipPF == '4' .and. nPos >= 2 .and. nPos <= 3
								loop
							endIf
							
							// Verifica se há valor nessa posição do lançamento
							if aRetTxa[nPosLct] > 0
								
								// Posiciona BFQ para utilização no Lançamento P07, classificando o tipo de ato
								if cTipPF $ '3/5'
									BFQ->(dbSeek(xFilial('BFQ')+PlsIntPad()+aPosTx1[nPosLct],.f.))
								else
									BFQ->(dbSeek(xFilial('BFQ')+PlsIntPad()+aPosTx2[nPosLct],.f.))
								endIf
								
								if BFQ->BFQ_CONTAB == "0"
									loop
								endIf
								
								// Chamada do Lançamento P07
								if  VerPadrao(cPad02)
									nTotDoc	+= detProva(nHdlPrv,cPad02,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPad02))
									lContab := .t.
									lLctoCtb:= iIf(LanceiCtb, LanceiCtb, lLctoCtb)
								endIf
								
							endIf
							
						Next
						
					endIf
					
				// Tratamento pelo BMO/BMK
				else
				
					// Está no BMO
					if BMK->(dbSeek(xFilial('BMK')+BMO->BMO_RELBMK, .f.))

						while !BMK->(Eof()) .and. BMK->BMK_RELBMO == BMO->BMO_RELBMK

							// Posiciona BMK e contabiliza no loop
							BFQ->(dbSeek(xFilial('BFQ')+PlsIntPad()+BMK->BMK_CODTIP,.f.))
							if BFQ->BFQ_CONTAB == "0"
								BMK->(dbSkip())
								loop
							endIf
							
							// Chamada do Lançamento P07/P47
							if  VerPadrao(cPad02)
								nTotDoc	+= detProva(nHdlPrv,cPad02,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPad02))
								lContab := .t.
								lLctoCtb:= iIf(LanceiCtb, LanceiCtb, lLctoCtb)
							endIf
							
						BMK->(dbSkip())
						endDo
						
					endIf
					
				endIf
				
			endIf
			
			&(cAlias+"->(dbSkip())")
		endDo
		
	endIf
		
	// Processa LP P09/P19-valores baseados no SE1
	// Inclusao do CR (P09/P08)                         
	if cModo == "ICR"      
		
		if nVez == 1
			cAlias 	:= 'BM1'
			cPadrao := "9A8"
		else
			cAlias 	:= 'BMN'
			cPadrao := "9A7"
		endIf
		
	// Exclusao do CR   --> possivelmente será desativado. RC. (P19)	
	elseIf cModo == "ECR"      
		
		if nVez == 1
			cAlias 	:= 'BM1'
			cPadrao := "9AF"
		else
			loop
		endIf
	// Baixa do CR (P49/P48)	
	elseIf cModo == "BCR"   
	   
		if nVez == 1
			cAlias 	:= 'BM1'
			cPadrao := "9B4"
		else
			cAlias 	:= 'BMN'
			cPadrao := "9B3"
		endIf
		
	// Cancelamento da Baixa do CR (P59/P58)	
	elseIf cModo == "CBCR"     
		
		if nVez == 1
			cAlias 	:= 'BM1'
			cPadrao := "9BC"
		else
			cAlias 	:= 'BMN'
			cPadrao := "9BB"
		endIf
		
	endIf
	
	if  VerPadrao(cPadrao)
		nTotDoc	+= detProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao))
		lContab := .t.
		lLctoCtb:= iIf(LanceiCtb, LanceiCtb, lLctoCtb)
	endIf
	
Next

// Fim do tratamento - Custo Operacional / Co-Participacao / Taxas. By RC - 24/10/07
// Verifica se o titulo foi contabilizado                              
if  ! lContab
	ConOut("SE1-Titulo a Receber nao contabilizado: " + SerieNfId('SE1',2,'E1_PREFIXO')+"."+SE1->E1_NUM+"."+SE1->E1_PARCELA+"."+SE1->E1_TIPO)
endIf

//Regrava variável LanceiCtb se tiver lançamento em um dos 
//pontos de acionamento.                                   
LanceiCtb := iIf(lLctoCtb, lLctoCtb, LanceiCtb)
	
return nTotDoc


/*/{Protheus.doc} PlsCtbSE2
Efetua a contabilizacao de um titulo a pagar
@type function
@author PLSTEAM
@since 18.09.03
@version 1.0
/*/
function PlsCtbSE2(nHdlPrv,cPadrao,cPrograma,cLote,_F1,_F2,_F3,_F4,_F5,_F6,_F7,aFlagCTB,cModo)
local nTotDoc  	:= 0
local cSql 		:= ""
local cArea 	:= alias()
local lContab  	:= .f.
local lFezBD7  	:= .f.
local lCtoCtb	:= .f.		// Guarda conteudo do LanceiCtb para loop no BM1/BMN

default aFlagCTB := {}

// Seleciona indices ...
BAG->(dbSetOrder(1))
BAU->(dbSetOrder(1))
BBB->(dbSetOrder(1))
BBC->(dbSetOrder(1))
BD7->(dbSetOrder(5))
BGQ->(dbSetOrder(4))
BHT->(dbSetOrder(2))
BHU->(dbSetOrder(1))
BI3->(dbSetOrder(1))
BLR->(dbSetOrder(1))


// Posiciona BAU-Cadastro RDA
BAU->(msSeek(xFilial("BAU") + SE2->E2_CODRDA))

// Posiciona BAG-Cadastro Classes da RDA
if  BAU->BAU_TIPPRE <> BAG->BAG_CODIGO
	BAG->(msSeek(xFilial("BAG") + BAU->BAU_TIPPRE))
endIf

// Processa LP P20/P30-valores baseados no SE2
// Inclusao do CP (P20)
cPadrao := retLP(3, cModo)

if  VerPadrao(cPadrao)

	nTotDoc	+= iIf(cModo=='CCH',detProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao)), detProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao)))
	lContab := .t.
	lLctoCtb:= iIf(LanceiCtb, LanceiCtb, lLctoCtb)
	
endIf


// Seleciona registros do BMS...
cSql := "SELECT BMS_CODRDA,BMS_OPERDA,BMS_CODLAN,BMS_ORIGEM,BMS_CODPLA,BMS_CODSER, "
cSql += "       BMS_ANOLOT,BMS_MESLOT,BMS_OPELOT,BMS_NUMLOT,R_E_C_N_O_ AS BMS_RECNO "
cSql += "FROM " + RetSqlName("BMS") + " "
cSql += "WHERE BMS_FILIAL = '" + xFilial("BMS")  + "' "
cSql += "  AND BMS_OPERDA = '" + PlsIntPad() + "' "
cSql += "  AND BMS_CODRDA = '" + SE2->E2_CODRDA  + "' "
cSql += "  AND BMS_OPELOT = '" + SE2->E2_PLOPELT + "' "
cSql += "  AND BMS_ANOLOT = '" + SE2->E2_ANOBASE + "' "
cSql += "  AND BMS_MESLOT = '" + SE2->E2_MESBASE + "' "
cSql += "  AND BMS_NUMLOT = '" + substr(SE2->E2_PLLOTE,7,4)  + "' "
cSql += "  AND D_E_L_E_T_ = ' ' "
cSql += "ORDER BY " + BMS->(IndexKey())
PlsQuery(cSql, "BMSTRB")

// Processa Lancamentos de Pagamento ...
while ! BMSTRB->(Eof())
	
	// Inicializa variaveis
	lFezBD7 := .f.
	
	// Posiciona BMS original
	BMS->(dbGoTo(BMSTRB->BMS_RECNO))
	
	// Posiciona BHU-Cadastro Parametros Contabilidade da RDA
	//           (RDA Cadastro / Complemento / Parametros Contabilidade)
	if  BMS->(BMS_CODRDA+BMS_OPERDA+BMS_CODLAN) <> BHU->(BHU_CODIGO+BHU_CODINT+BHU_CODOCO)
		BHU->(msSeek(xFilial("BHU") + BMS->(BMS_CODRDA+BMS_OPERDA+BMS_CODLAN)))
	endIf
	
	// Posiciona BLR-Cadastro Lancamentos de Pagamento
	//           (RDA / Cad Tipo Lancto)
	if  BMS->(BMS_OPERDA+BMS_CODLAN) <> BLR->(BLR_CODINT+BLR_PROPRI+BLR_CODLAN)
		BLR->(msSeek(xFilial("BLR") + BMS->(BMS_OPERDA+BMS_CODLAN)))
	endIf
	
	// Verifica se este tipo de lancamento deve ser contabilizado
	if  BLR->BLR_CONTAB == '0'
		BMSTRB->(dbSkip())
		loop
	endIf
	
	// Verifica a origem do movimento, determina o LP e posiciona tabelas
	do case
		
		// Origem BD7 -
		// LP P11
		// Posiciona BI3-Cadastro Produto Saude
		//           BHT-Cadastro Parametros Produto x Contabilidade
		//           (Produto Saude / Alterar / Parametros Contabilizacao)
		//   Obs: o campo CODIGO na chave do BHT = Operadora+Produto
		case BMS->BMS_ORIGEM == "BD7"
			
			cPadrao := retLP(4, cModo)
			
			if  ! VerPadrao(cPadrao)
				cPadrao := ""
			else
			
				if  ! empty(BMS->BMS_CODPLA)
			
					if  BMS->(BMS_OPERDA+BMS_CODPLA) <> BI3->(BI3_CODINT+BI3_CODIGO)
						BI3->(msSeek(xFilial("BI3") + BMS->(BMS_OPERDA+BMS_CODPLA)))
					endIf
			
					if  BMS->(BMS_OPERDA+BMS_CODPLA)+BAU->BAU_TIPPRE <> BHT->(BHT_CODIGO+BHT_TIPPRE)
						BHT->(msSeek(xFilial("BHT") + BMS->(BMS_OPERDA+BMS_CODPLA)+BAU->BAU_TIPPRE))
					endIf

				endIf

				if  getNewPar("MV_PLSCBD7","0") == "1"

					BD7->(msSeek(xFilial("BD7")+BMS->(BMS_OPERDA+BMS_OPELOT+BMS_ANOLOT+BMS_MESLOT+BMS_NUMLOT+BMS_CODRDA)))
					
					while ! BD7->(eof()) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_OPELOT+BD7_NUMLOT+BD7_CODRDA) == xFilial("BD7")+BMS->(BMS_OPERDA+BMS_OPELOT+BMS_ANOLOT+BMS_MESLOT+BMS_NUMLOT+BMS_CODRDA)
					
						if  BD7->BD7_CODPLA <> BMS->BMS_CODPLA .or. BD7->BD7_CC <> BMS->BMS_CC
							BD7->(dbSkip())
							loop
						endIf
						
						if  BI3->(BI3_CODINT+BI3_CODIGO) <> BD7->(BD7_CODOPE+BD7_CODPLA)
							BI3->(msSeek(xFilial("BI3") + BD7->(BD7_CODOPE+BD7_CODPLA)))
						endIf
						
						// Ponto de entrada para permitir posicionar outras tabelas
						if  ExistBlock("PLSCTBP2")
							ExecBlock("PLSCTBP2",.f.,.f.)
						endIf
						
						// Executa LP, caso identificado
						if  VerPadrao(cPadrao)
							nTotDoc += iIf(cModo=='CCH',detProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao)), detProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao)))
							lContab := .t.
							lLctoCtb:= iIf(LanceiCtb, LanceiCtb, lLctoCtb)
						endIf
						
						lFezBD7 := .t.
						
					BD7->(dbSkip())
					endDo
					
					cPadrao := ""
					
				endIf
				
			endIf
			
		// Origem BBC-Movimento Debito/Credito - Valor Fixo na RDA
		// LP P13
		// O faturamento grava o BBC no BGQ para historico
		// Posiciona BGQ-Movimento Debitos/Creditos
		//           (Pagto da RDA / Debitos/Creditos)
		//           BBB-Cadastro de Servicos
		//           (Pagto da RDA / Tipo Lanc Deb/Cred)
		case BMS->BMS_ORIGEM == "BBC"
			
			cPadrao := retLP(5, cModo)

			if  ! VerPadrao(cPadrao)
				cPadrao := ""
			endIf
			
			if  ! empty(BMS->BMS_CODSER)
				BGQ->(msSeek(xFilial("BGQ") + BMS->(BMS_OPERDA+BMS_CODRDA+BMS_ANOLOT+BMS_MESLOT+BMS_CODLAN+BMS_OPELOT+BMS_NUMLOT)))
				BBB->(msSeek(xFilial("BBB") + BMS->BMS_CODSER))
			endIf
			
		// Origem BGQ-Movimento Debito/Credito - Lancamento Mensal
		// LP P13
		// Posiciona BGQ-Movimento Debitos/Creditos
		//           (Pagto da RDA / Debitos/Creditos)
		//           BBB-Cadastro de Servicos
		//           (Pagto da RDA / Tipo Lanc Deb/Cred)
		case BMS->BMS_ORIGEM == "BGQ"
			
			cPadrao := retLP(6, cModo)

			if  ! VerPadrao(cPadrao)
				cPadrao := ""
			endIf
			
			if  ! empty(BMS->BMS_CODSER)
				BGQ->(msSeek(xFilial("BGQ") + BMS->(BMS_OPERDA+BMS_CODRDA+BMS_ANOLOT+BMS_MESLOT+BMS_CODLAN+BMS_OPELOT+BMS_NUMLOT)))
				BBB->(msSeek(xFilial("BBB") + BMS->BMS_CODSER))
			endIf
			
		// Origem BCE-Apontamentos p/ Formas de Pagto RDA
		// LP P14
		// Posiciona BBB-Cadastro de Servicos
		//           (Pagto da RDA / Tipo Lanc Deb/Cred)
		case BMS->BMS_ORIGEM == "BCE"
		
			cPadrao := retLP(7, cModo)
			
			if ! VerPadrao(cPadrao)
				cPadrao := ""
			endIf
			
			if  ! empty(BMS->BMS_CODSER)
				BBB->(msSeek(xFilial("BBB") + BMS->BMS_CODSER))
			endIf
			
		// Outras origens nao previstas
		otherWise

			cPadrao := retLP(8, cModo)
			
			if  ! VerPadrao(cPadrao)
				cPadrao := ""
			endIf
			
			if  ! empty(BMS->BMS_CODPLA)
			
				if  BMS->(BMS_OPERDA+BMS_CODPLA) <> BI3->(BI3_CODINT+BI3_CODIGO)
					BI3->(msSeek(xFilial("BI3") + BMS->(BMS_OPERDA+BMS_CODPLA)))
				endIf
			
				if  BMS->(BMS_OPERDA+BMS_CODPLA)+BAU->BAU_TIPPRE <> BHT->(BHT_CODIGO+BHT_TIPPRE)
					BHT->(msSeek(xFilial("BHT") + BMS->(BMS_OPERDA+BMS_CODPLA) + BAU->BAU_TIPPRE))
				endIf
				
			endIf
			
			if  ! empty(BMS->BMS_CODSER)
				BBB->(msSeek(xFilial("BBB") + BMS->BMS_CODSER))
			endIf
			
	endCase
	
	// Verifica se o LP foi identificado
	
	if  empty(cPadrao) .and. ! lFezBD7
	
		cPadrao := retLP(8, cModo)
		
		if  ! VerPadrao(cPadrao)
			cPadrao := ""
		endIf
		
	endIf
	
	// Executa LP, caso identificado
	
	if  VerPadrao(cPadrao)
		nTotDoc += detProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao))
		lContab := .t.
		lLctoCtb:= iIf(LanceiCtb, LanceiCtb, lLctoCtb)
	endIf
	
	
BMSTRB->(dbSkip())
endDo


// Fecha BMS Temporario...
BMSTRB->(dbCloseArea())

// Seleciona registros no BMR...
cSql := "SELECT BMR_CODRDA,BMR_OPERDA,BMR_CODLAN, "
cSql += "       BMR_ANOLOT,BMR_MESLOT,BMR_OPELOT,BMR_NUMLOT,R_E_C_N_O_ AS BMR_RECNO "
cSql += "FROM " + RetSqlName("BMR") + " "
cSql += "WHERE BMR_FILIAL = '" + xFilial("BMR")  + "' "
cSql += "  AND BMR_OPERDA = '" + SE2->E2_PLOPELT + "' "
cSql += "  AND BMR_CODRDA = '" + SE2->E2_CODRDA  + "' "
cSql += "  AND BMR_OPELOT = '" + SE2->E2_PLOPELT + "' "
cSql += "  AND BMR_ANOLOT = '" + SE2->E2_ANOBASE + "' "
cSql += "  AND BMR_MESLOT = '" + SE2->E2_MESBASE + "' "
cSql += "  AND BMR_NUMLOT = '" + substr(SE2->E2_PLLOTE,7,4)  + "' "
cSql += "  AND D_E_L_E_T_ = ' ' "
cSql += "ORDER BY " + BMR->(IndexKey())
PlsQuery(cSql, "BMRTRB")

// Processa Lancamentos de Pagamento ...
while ! BMRTRB->(Eof())
	
	// Posiciona BMR original
	BMR->(dbGoTo(BMRTRB->BMR_RECNO))
	
	// Posiciona BHU-Cadastro Parametros Contabilidade da RDA
	//           (RDA Cadastro / Complemento / Parametros Contabilidade)
	if  BMR->(BMR_CODRDA+BMR_OPERDA+BMR_CODLAN) <> BHU->(BHU_CODIGO+BHU_CODINT+BHU_CODOCO)
		BHU->(msSeek(xFilial("BHU") + BMR->(BMR_CODRDA+BMR_OPERDA+BMR_CODLAN)))
	endIf
	
	// Posiciona BLR-Cadastro Lancamentos de Pagamento
	//           (RDA / Cad Tipo Lancto)
	if  BMR->(BMR_OPERDA+BMR_CODLAN) <> BLR->(BLR_CODINT+BLR_PROPRI+BLR_CODLAN)
		BLR->(msSeek(xFilial("BLR") + BMR->(BMR_OPERDA+BMR_CODLAN)))
	endIf
	
	// Verifica se este tipo de lancamento deve ser contabilizado
	if  BLR->BLR_CONTAB == '0'
		BMRTRB->(dbSkip())
		loop
	endIf
	
	// Determina o LP
	cPadrao := retLP(9, cModo)
	
	if  ! VerPadrao(cPadrao)
		cPadrao := ""
	endIf
	
	// Executa LP, caso identificado
	if  VerPadrao(cPadrao)
		nTotDoc += detProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao))
		lContab := .t.
		lLctoCtb:= iIf(LanceiCtb, LanceiCtb, lLctoCtb)
	endIf
	
	
BMRTRB->(dbSkip())
endDo


// Fecha BMR Temporario
BMRTRB->(dbCloseArea())

if  ! empty(cArea)
	dbSelectArea(cArea)
endIf

// Processa LP P29/P39-valores baseados no SE2
cPadrao := retLP(10, cModo)

if  VerPadrao(cPadrao)
	nTotDoc	+= iIf(cModo=='CCH',detProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao)), detProva(nHdlPrv,cPadrao,cPrograma,cLote,,,,,,,,@aFlagCTB, RetArrCTL(cPadrao)))
	lContab := .t.
	lLctoCtb:= iIf(LanceiCtb, LanceiCtb, lLctoCtb)
endIf

// Verifica se o titulo foi contabilizado
if  ! lContab
	ConOut("SE2-Titulo a Pagar nao contabilizado: " + SerieNfId('SE2',2,'E2_PREFIXO')+"."+SE2->E2_NUM+"."+SE2->E2_PARCELA+"."+SE2->E2_TIPO)
endIf

//Regrava variável LanceiCtb se tiver lançamento em um dos
//pontos de acionamento.
LanceiCtb	:= iIf(lLctoCtb, lLctoCtb, LanceiCtb)
	
return nTotDoc


/*/{Protheus.doc} PlsLp
Verifica a existencia do LP do PLS a Receber
@type function
@author PLSTEAM
@since 18.09.03
@version 1.0
/*/
function plsLP(cModo)

lRet := .f.

// Inclusao Contas a Receber                                           
if cModo == "ICR"

	lRet := VerPadrao("9A0") .or. VerPadrao("9A1") .or. VerPadrao("9A2") .or. VerPadrao("9A3") .or. VerPadrao("9A4") .or.;
			VerPadrao("9A5") .or. VerPadrao("9A6") .or. VerPadrao("9A7") .or. VerPadrao("9A8")
	
// Exclusao Contas a Receber                                           
elseIf cModo == "ECR"

	lRet := VerPadrao("9A9") .or. VerPadrao("9AA") .or. VerPadrao("9AB") .or. VerPadrao("9AC") .or. VerPadrao("9AD") .or.;
			VerPadrao("9AE") .or. VerPadrao("9AF")
		
// Inclusao Contas a Pagar                                             
elseIf cModo == "ICP"

	lRet := VerPadrao("9AG") .or. VerPadrao("9AH") .or. VerPadrao("9AI") .or. VerPadrao("9AJ") .or. VerPadrao("9AK") .or.;
			VerPadrao("9AL") .or. VerPadrao("9AM") .or. VerPadrao("9AN")
			
// Exclusao Contas a Pagar                                             
elseIf cModo == "ECP"

	lRet := VerPadrao("9AO") .or. VerPadrao("9AP") .or. VerPadrao("9AQ") .or. VerPadrao("9AR") .or.VerPadrao("9AS") .or.;
			VerPadrao("9AT") .or. VerPadrao("9AU") .or. VerPadrao("9AV")
	
// Baixas do Contas a Receber                                          
elseIf cModo == "BCR"

	lRet := VerPadrao("9AW") .or. VerPadrao("9AX") .or. VerPadrao("9AY") .or. VerPadrao("9AZ") .or. VerPadrao("9B0") .or.;
			VerPadrao("9B1") .or. VerPadrao("9B2") .or. VerPadrao("9B4")
	
// Cancelamento de Baixas do Contas a Receber                          
elseIf cModo == "CBCR"

	lRet := VerPadrao("9B5") .or. VerPadrao("9B6") .or. VerPadrao("9B7") .or. VerPadrao("9B8") .or. VerPadrao("9B9") .or.;
			VerPadrao("9BA") .or. VerPadrao("9BB") .or. VerPadrao("9BC")
	
// Baixas do Contas a Pagar                                            
elseIf cModo == "BCP"

	lREt := VerPadrao("9BD") .or. VerPadrao("9BE") .or. VerPadrao("9BF") .or. VerPadrao("9BG") .or. VerPadrao("9BH") .or.;
			VerPadrao("9BI") .or. VerPadrao("9BJ") .or. VerPadrao("9BK")
		
// Cancelamento de Baixas do Contas a Pagar                            
elseIf cModo == "CBCP"

	lRet := VerPadrao("9BL") .or. VerPadrao("9BM") .or. VerPadrao("9BN") .or. VerPadrao("9BO") .or. VerPadrao("9BP") .or.;
			VerPadrao("9BQ") .or. VerPadrao("9BR") .or. VerPadrao("9BS")
		
// Inclusao de Comissoes                                               
elseIf cModo == "ICM"

	lREt := VerPadrao("9BT") .or. VerPadrao("9BU") .or. VerPadrao("9BV")
		
// Exclusao de Comissoes                                               
elseIf cModo == "ECM"

	lRet := VerPadrao("9BW") .or. VerPadrao("9BX") .or. VerPadrao("9BY")

// Contabilização de Guias                                             
elseIf cModo == "BCM"

	lRet := VerPadrao("9BZ") .or. VerPadrao("9C0") .or. VerPadrao("9C1")
	
// Cancelamento de Baixas do Contas a Pagar - Comissoes                
elseIf cModo == "CBCM"

	lRet := VerPadrao("9C2") .or. VerPadrao("9C3") .or. VerPadrao("9C4")
	
// Cheques                                                             
elseIf cModo == "CHQ"

	lRet := VerPadrao("9C5") .or. VerPadrao("9C6") .or. VerPadrao("9C7") .or. VerPadrao("9C8") .or. VerPadrao("9C9") .or.;
			VerPadrao("9CA") .or. VerPadrao("9CB") .or. VerPadrao("9CC")
	
// Cancelamento de Cheques                                             
elseIf cModo == "CCH"

	lRet := VerPadrao("9CD") .or. VerPadrao("9CE") .or. VerPadrao("9CF") .or. VerPadrao("9CG") .or. VerPadrao("9CH") .or.;
			VerPadrao("9CI") .or. VerPadrao("9CJ") .or. VerPadrao("9CK")

// Contabilização de Guias                                             
elseIf cModo == "GUI"

	lRet := VerPadrao("9CL") .or. VerPadrao("9CM") .or. VerPadrao("9CN") .or. VerPadrao("9CO") .or. VerPadrao("9CP") .or.;
			VerPadrao("9CQ") .or. VerPadrao("9CR") .or. VerPadrao("9CS") .or. VerPadrao("9CT")
	
endIf

return(lRet)

/*/{Protheus.doc} retLP
Retorna LP
@type function
@author PLSTEAM
@since 27.01.17
@version 1.0
/*/
static function retLP(nTp, cModo, cAlias)
default cAlias := ''

do case

	// Processa LP P00/P10-valores baseados no SE1
	// Inclusao do CR (P00)
	case nTp == 1 
		
		if cModo == "ICR"
			
			cPadrao := "9A0"
			
		// Exclusao do CR (P10)
		elseIf cModo == "ECR"
			
			cPadrao := "9A9"
			
		// Baixa do CR (P40)
		elseIf cModo == "BCR"
			
			cPadrao := "9AW"
			
		// Cancelamento da Baixa do CR  (P50)
		elseIf cModo == "CBCR"
			
			cPadrao := "9B5"
			
		endIf

	// Executa LP, caso identificado
	// Inclusao do CR (P01/P02)
	case nTp == 2 

		if cModo == "ICR"
			
			if cAlias == "BM1"
				cPadrao := "9A1"
			else
				cPadrao := "9A2"
			endIf
			
		// Exclusao do CR (P11/P12)
		elseIf cModo == "ECR"
			
			if cAlias == "BM1"
				cPadrao := "9AA"
			else
				cPadrao := "9AB"
			endIf
			
		// Baixa do CR (P41/P42)
		elseIf cModo == "BCR"
			
			if cAlias == "BM1"
				cPadrao := "9AX"
			else
				cPadrao := "9AY"
			endIf
			
		// Cancelamento da Baixa do CR (P51/P52)
		elseIf cModo == "CBCR"
			
			if cAlias == "BM1"
				cPadrao := "9B6"
			else
				cPadrao := "9B7"
			endIf
			
		endIf

	// Processa LP P20/P30-valores baseados no SE2
	// Inclusao do CP (P20)
	case nTp == 3 

		if cModo == "ICP"
			
			cPadrao := "9AG"
			
		// Exclusao do CP (P30)
		elseIf cModo == "ECP"
			
			cPadrao := "9AO"
			
		// Baixa do CP (P60)
		elseIf cModo == "BCP"
			
			cPadrao := "9BD"
			
		// Cancelamento da Baixa do CP (P70)
		elseIf cModo == "CBCP"
			
			cPadrao := "9BL"
			
		// Cheques
		elseIf cModo == "CHQ"
			
			cPadrao := "9C5"
			
		// Cancelamento de Cheques
		elseIf cModo == "CCH"
			
			cPadrao := "9CD"
			
		endIf

	case nTp == 4
	
		// P21
		if cModo == "ICP"
			
			cPadrao := "9AH"
			
		// P31
		elseIf cModo == "ECP"
			
			cPadrao := "9AP"
			
		// P61
		elseIf cModo == "BCP"
			
			cPadrao := "9BE"
			
		// P71
		elseIf cModo == "CBCP"
			
			cPadrao := "9BM"
			
		// Cheque
		elseIf cModo == "CHQ"
			
			cPadrao := "9C6"
			
		// Cancelamento de Cheque
		elseIf cModo == "CCH"
			
			cPadrao := "9CE"
			
		endIf

	case nTp == 5

		// P22
		if cModo == "ICP"
			
			cPadrao := "9AI"
			
		// P32
		elseIf cModo == "ECP"
			
			cPadrao := "9AQ"
			
		// P62
		elseIf cModo == "BCP"
			
			cPadrao := "9BF"
			
		// P72
		elseIf cModo == "CBCP"
			
			cPadrao := "9BN"
			
		// Cheque
		elseIf cModo == "CHQ"
			
			cPadrao := "9C7"
			
		// Cancelamento de Cheque
		elseIf cModo == "CCH"
			
			cPadrao := "9CF"
			
		endIf

	case nTp == 6 

		// P23
		if cModo == "ICP"
			
			cPadrao := "9AJ"
			
		// P33
		elseIf cModo == "ECP"
			
			cPadrao := "9AR"
			
		// P63
		elseIf cModo == "BCP"
			
			cPadrao := "9BG"
			
		// P73
		elseIf cModo == "CBCP"
			
			cPadrao := "9BO"
			
		// Cheque
		elseIf cModo == "CHQ"
			
			cPadrao := "9C8"
			
		// Cancelamento de Cheque
		elseIf cModo == "CCH"
			
			cPadrao := "9CG"
			
		endIf
		
	case nTp == 7 

		// P24
		if cModo == "ICP"
			
			cPadrao := "9AK"
			
		// P34
		elseIf cModo == "ECP"
			
			cPadrao := "9AS"
			
		// P64
		elseIf cModo == "BCP"
			
			cPadrao := "9BH"
			
		// P74
		elseIf cModo == "CBCP"
			
			cPadrao := "9BP"
			
		// Cheque
		elseIf cModo == "CHQ"
			
			cPadrao := "9C9"
			
		// Cancelamento de Cheque
		elseIf cModo == "CCH"
			
			cPadrao := "9CH"
			
		endIf
		
	case nTp == 8

		// P28
		if cModo == "ICP"
			
			cPadrao := "9AM"
			
		// P38
		elseIf cModo == "ECP"
			
			cPadrao := "9AU"
			
		// P68
		elseIf cModo == "BCP"
			
			cPadrao := "9BJ"
			
		// P78
		elseIf cModo == "CBCP"
			
			cPadrao := "9BR"
			
		// Cheque
		elseIf cModo == "CHQ"
			
			cPadrao := "9CB"
			
		// Cancelamento de Cheque
		elseIf cModo == "CCH"
			
			cPadrao := "9CJ"
			
		endIf

	// Determina o LP
	case nTp == 9
	
		// P27
		if cModo == "ICP"
			
			cPadrao := "9AL"
			
		// P37
		elseIf cModo == "ECP"
			
			cPadrao := "9AT"
			
		// P67
		elseIf cModo == "BCP"
			
			cPadrao := "9BI"
			
		// P77
		elseIf cModo == "CBCP"
			
			cPadrao := "9BQ"
			
		// Cheque
		elseIf cModo == "CHQ"
			
			cPadrao := "9CA"
			
		// Cancelamento de Cheque
		elseIf cModo == "CCH"
			
			cPadrao := "9CI"
			
		endIf

	// Processa LP P29/P39-valores baseados no SE2
	case nTp == 10

		// P29
		if cModo == "ICP"
			
			cPadrao := "9AN"
			
		// P39
		elseIf cModo == "ECP"
			
			cPadrao := "9AV"
			
		// P69
		elseIf cModo == "BCP"
			
			cPadrao := "9BK"
			
		// P79
		elseIf cModo == "CBCP"
			
			cPadrao := "9BS"
			
		// Cheque
		elseIf cModo == "CHQ"
			
			cPadrao := "9CC"
			
		// Cancelamento de Cheque
		elseIf cModo == "CCH"
			
			cPadrao := "9CK"
			
		endIf
		
	endCase

return(cPadrao)

/*/{Protheus.doc} DivVlComp
Retorna o valor apropriado em dias conforme competencia
@type function
@author PLSTEAM
@since 18.09.03
@version 1.0
/*/
function DivVlComp(nValor,dData,nVez)
local nUltDia := 0 
local nDiaMes := 0
local nVlrDia := 0 
local nVlrRet := 0

default nValor	:= 0
default dData	:= dDataBase
default nVez	:= 1

nUltDia := day(LastDay(dData,0))
nDiaMes := day(dData)

if nUltDia == nDiaMes
	nVlrRet := iIf(nVez == 2, 0, nValor)
else
	nVlrDia := noRound( nValor / nUltDia, 2 )
	nVlrRet := noRound( nVlrDia * iIf(nUltDia - nDiaMes > 0,nUltDia - nDiaMes,1), 2 )
	
	if nVez == 2
		nVlrRet := nValor - nVlrRet
	endIf
endIf
	
return(nVlrRet)

//------------------------------------------------------------------
/*/{Protheus.doc} PLVLDBLQCO

@description Valida bloqueio contábil
@author Karine Riquena Limp
@since 09/09/2016
@version P12
@return Retorna .f. se estiver bloqueado e .t. se não

/*/
//------------------------------------------------------------------
function PLVLDBLQCO(dData, aProcesso, lHelp, cHelp)
local lRet := .t.

//A função CTBVALIDT retorna F se a data estiver bloqueada e T se não estiver
lRet := ctbValiDt(nil,dData ,lHelp,nil,nil,{"PLS000"},cHelp)

if lRet
	
	lRet := ctbValiDt(nil,dData ,lHelp,nil,nil,aProcesso,cHelp)
	
endIf

return lRet

//------------------------------------------------------------------
/*/{Protheus.doc} PLRETVLRBM1

@description Retorna valor proporcional da composição - BM1, caso o título seja de negociação na contabilização da baixa
@author Fábio Siqueira dos Santos
@since 31/10/2016
@version P12
@return Retorna valor da BM1 (total ou proporcional) 

/*/
//------------------------------------------------------------------
Function PLRETVLRBM1(cChave)
Local nVlrBM1	:= 0
Local nTotVlr	:= 0 
Local nTotParc	:= 0
Local nParc		:= 0
Local nDifBm1	:= 0
Local nTotBM1	:= 0
Local nRecSe1	:= 0

//está posicionado no BM1, buscar o título principal e/ou título filho
//caso encontre o título filho, realizar o cálculo proporcional
FI7->(dbSetOrder(1))//FI7_FILIAL+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI+FI7_CLIORI+FI7_LOJORI
If FI7->(msSeek(xFilial("FI7")+cChave))
	
	//pega o valor total
	nRecSe1 := SE1->( recno() )
	
	SE1->( dbSetOrder(1) )
	SE1->( msSeek( xFilial("SE1") + cChave ) )
	
	//valor da parcela
	nTotVlr := SE1->E1_VALOR
	
	SE1->( dbGoTo(nRecSe1) )
	 
	while !FI7->(eof()) .and. FI7->(FI7_FILIAL+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI) == xFilial("FI7") + cChave
		
		nPorcTit:= round( (FI7->FI7_VALOR / nTotVlr) * 100 ,2)
		nTotBM1	+= round( (BM1->BM1_VALOR * nPorcTit) / 100,2)
		nRecFI7	:= FI7->(recno())
		
	FI7->(dbSkip())
	endDo
	
	//preciso saber se estou na última parcela, para isso posiciona na tabela FI7, através da chave do SE1 (nesse caso estou no título filho)
	FI7->(DbSetOrder(2))//FI7_FILIAL+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI+FI7_CLIORI+FI7_LOJORI
	FI7->(DbSeek(xFilial("FI7")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)))
	//se o recno do registro atual da FI7 é igual ao último recno da FI7, fazer o controle de arredondamento 
	if nRecFI7 == FI7->(recno())

		if nTotBM1 <> BM1->BM1_VALOR
			nPorcTit	:= round( (SE1->E1_VALOR / nTotVlr) * 100 ,2 )
			nVlrBM1		:= round( (BM1->BM1_VALOR * nPorcTit) / 100 ,2)
			
			nDifBm1		:= nTotBM1 - BM1->BM1_VALOR
			
			iIf(nDifBm1 > 0, nVlrBM1 := nVlrBM1 - nDifBm1, nVlrBM1 := nVlrBM1 + (nDifBm1*-1) )
			
		else
			nPorcTit	:= round( (SE1->E1_VALOR / nTotVlr) * 100 ,2)
			nVlrBM1		:= round( (BM1->BM1_VALOR * nPorcTit) / 100 ,2)	 
		endIf
		
	else
		//se por acaso aqui estiver no título filho posicionado, eu faço o cálculo da % pelo valor do título
		nPorcTit	:= round( (SE1->E1_VALOR / nTotVlr) * 100 ,2)
		nVlrBM1		:= round( (BM1->BM1_VALOR * nPorcTit) / 100 ,2)
	EndIf
	
else
	nVlrBM1 := BM1->BM1_VALOR
endIf   

return nVlrBM1 

//------------------------------------------------------------------
/*/{Protheus.doc} PLRETVLREC

@description Retorna valor a receber do título negociado
@author Fábio Siqueira dos Santos
@since 01/11/2016
@version P12
@return Retorna valor a receber do título negociado

/*/
//------------------------------------------------------------------
Function PLRETVLREC(cChave)
Local nVlrRec	:= 0

//está posicionado no BM1, buscar o título principal 
//caso encontre o título, verificar todos os filhos e somar os valores dos títulos em aberto
SE1->(DbSetOrder(2))//E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO  	                                                                                                                                                                               
FI7->(DbSetOrder(1))//FI7_FILIAL+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI+FI7_CLIORI+FI7_LOJORI

If FI7->(DbSeek(xFilial("FI7")+cChave))

	While !FI7->(Eof()) .And. FI7->(FI7_FILIAL+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI) == xFilial("FI7")+cChave

		SE1->(DbSeek(xFilial("SE1")+FI7->(FI7_CLIDES+FI7_LOJDES+FI7_PRFDES+FI7_NUMDES+FI7_PARDES+FI7_TIPDES)))
		If SE1->E1_SALDO > 0
			nVlrRec += SE1->E1_SALDO
		EndIf

		FI7->(DbSkip())
	EndDo

Else
	SE1->(DbSeek(xFilial("SE1")+cChave))
	nVlrRec := SE1->E1_SALDO	
EndIf

Return nVlrRec 

//------------------------------------------------------------------
/*/{Protheus.doc} PLRETVLRTOT

@description Retorna valor total da negociação e valor total recebido da negociação
@author Fábio Siqueira dos Santos
@since 01/11/2016
@version P12
@return Retorna valor total da negociação e valor total recebido da negociação

/*/
//------------------------------------------------------------------
Function PLRETVLRTOT(cChave)
Local nVlrRec := 0
Local nVlrTot := 0

//está posicionado no BM1, buscar o título principal 
//caso encontre o título, verificar todos os filhos e somar os valores dos títulos em aberto                                                                                
FI7->(DbSetOrder(1))//FI7_FILIAL+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI+FI7_CLIORI+FI7_LOJORI
If FI7->(DbSeek(xFilial("FI7")+cChave))
	
    SE1->(DbSetOrder(2))//E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO                                                                                              
	While !FI7->(Eof()) .and. FI7->(FI7_FILIAL+FI7_PRFORI+FI7_NUMORI+FI7_PARORI+FI7_TIPORI) == xFilial("FI7")+cChave
		
		SE1->(msSeek(xFilial("SE1")+FI7->(FI7_CLIDES+FI7_LOJDES+FI7_PRFDES+FI7_NUMDES+FI7_PARDES+FI7_TIPDES)))
		
		nVlrRec += SE1->E1_VALOR - SE1->E1_SALDO
		nVlrTot += SE1->E1_VALOR
		
	FI7->(DbSkip())
	EndDo

Else
	SE1->(DbSetOrder(1))//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO                                                                                              
	SE1->(DbSeek(xFilial("SE1")+cChave))
	nVlrRec += SE1->E1_VALOR - SE1->E1_SALDO
	nVlrTot += SE1->E1_VALOR
EndIf

Return ({nVlrRec, nVlrTot})  
