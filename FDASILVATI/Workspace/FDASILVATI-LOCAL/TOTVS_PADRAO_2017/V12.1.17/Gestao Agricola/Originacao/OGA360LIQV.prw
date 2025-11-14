#Include "FINA460.CH"
#include "PROTHEUS.CH"
#include "FWMVCDEF.CH"
#INCLUDE "FILEIO.CH"

Static lFWCodFil := FindFunction("FWCodFil")

// Rotina que Faz a Liqd. de Vendas
// Infelizmente n. foi possivel utilzar o Execauto
// Pois no execauto n. conseguimos dizer , q vr. dos
// tits. marcados que qeremos liquidar;

Function OG360LQVND ( cLqdGerada, cCond, cCliLqdDe,cCliLjaDe,cCliLqd,cljaLqd, cTp, cNaturez, nMoedaOR, cPrefix,cBco,cAg,cConta,dDtVencto,cEmit,nVrOpg,nAcrescLq,nDecrescLq,cQuery,oGridNKK )

// -- Variaveis Local --
Local    nZ			:= 1
Local    nX			:= 1
Local 	 lContinua	:= .t.
Local    nCount		:= 0
Local 	nVrLqdAux	:= 0


// Local da rotina a460Liquid
// Vars da Rotina fina460
Local cIndexTrb		:= ""
Local nTamLiq    	:= TamSX3("E1_NUMLIQ")[1]

Local nTamTit	:= TamSX3("E1_PREFIXO")[1]+TamSX3("E1_NUM")[1]+TamSX3("E1_PARCELA")[1]+TamSX3("E1_TIPO")[1]
Local nTamChave:= TamSX3("E1_FILIAL")[1]+TamSX3("E1_CLIENTE")[1]+TamSX3("E1_LOJA")[1]+nTamTit
local nTamHist	:= TamSX3("E1_HIST")[1]  
local nTmMoeda	:= TamSX3("M2_MOEDA2")[1]
local nTamMoed	:= TamSX3("M2_MOEDA2")[2] 
Local nTamNome	:= Len(FWFilialName())+5


Local aCampos := {{"MARCA"   	,"C", 2,0},; 
						{"FILIALX"	,"C",nTamNome,0},; 
						{"TITULO"	,"C",nTamTit+3,0},;
						{"MOEDAO"	,"N", 2,0},;			//Moeda do Titulo
						{"CTMOED"	,"N",nTmMoeda,nTamMoed},;			//Moeda do Titulo
						{"VALORI"	,"N",15,2},;			//Valor original do titulo 		
						{"ABATIM"	,"N",15,2},;
						{"BAIXADO"	,"N",15,2},;
						{"VALCVT"	,"N",15,2},;			//Valor convertido para a moeda escolhida
						{"JUROS"	,"N",15,2},;
						{"VLMULTA"	,"N",15,2},;
						{"DESCON"	,"N",15,2},;
						{"VALLIQ"	,"N",15,3},;
						{"EMISSAO"	,"D",08,0},;
						{"VENCTO"	,"D",08,0},;
						{"ACRESC"	,"N",15,2},;
						{"DECRESC"	,"N",15,2},;
						{"HISTOR"	,"C",nTamHist,0},;
						{"CHAVE"	,"C",nTamChave,0},;
						{"CHAVE2"	,"C",nTamChave,0},;
						{"BASEIMP"	,"N",15,2},;
						{"PIS"		,"N",15,2},;
						{"COFINS"	,"N",15,2},;                                  
						{"CSLL"		,"N",15,2},;
						{"OUTRIMP"	,"N",15,2},;
						{"TITPAI"	,"C",nTamChave,0},;
						{"BKPVLLIQ", "N",15,3},;
						{"MULTALJ"	,"N",15,2},;
						{"BKPDESC", "N",15,3}}						


Local aTamBco := TamSx3("E1_BCOCHQ")
Local aTamAge := TamSx3("E1_AGECHQ")
Local aTamCta := TamSx3("E1_CTACHQ")
Local aTam    := TamSX3("E1_NUM")





// Private da function FINA460
PRIVATE cFilMsg   := "2" //Filtra movimentos de msg unica 
Private aPos   := {  15,  1, 70, 315 }
Private cCadastro := STR0001 //"Liquida‡„o"
Private cLote
Private lAltera	:= .F.
Private lUsaGE		:= Upper(AllTrim(FunName())) == "ACAA710" 
Private	lhlplog 	:= .T.
Private lOpcAuto	:= .f. 	// (xOpcAuto<>Nil)
Private aAutoCab	:={} 	//If(xAutoCab<>Nil	,xAutoCab,{})
Private aAutoItens	:={}	//If(xAutoItens<>Nil,xAutoItens,{})
Private nOpcAuto	:= 0	//If(xOpcAuto<>Nil	,xOpcAuto,0)
Private cAutoFil	:=""	//If(xAutoFil<>Nil	,xAutoFil,"")
Private cNumLiqCan	:=""	// If(xNumLiq<>Nil		,xNumLiq,"")

Private lOracle := "ORACLE" $ Upper(TcGetDB())
Private cMatApl := " NULL "
Private nCodSer := " NULL "
PRIVATE lMsgUnq	:= FWHasEai('FINA460',.T.,,.T.) .AND. FWHasEai('FINA040',,.T.,.T.)//indica se usa geração de título por mensagem unica. 

// Variaveis Private do a460Liquid()

Private cLiquid		:= Space(nTamLiq)
Private nUsado2		:= 0
Private CurLen
Private nIntervalo	:= 1
Private dData460I 	:=dDataBase
Private dData460F 	:=dDataBase
Private cCliente 	:= Criavar ("E1_CLIENTE",.F.)
Private cLoja    	:= Criavar ("E1_LOJA",.F.)
Private cCliDE 		:= Criavar ("E1_CLIENTE",.F.)
Private cLojaDE  	:= Criavar ("E1_LOJA",.F.)
Private cCliAte 	:= Criavar ("E1_CLIENTE",.F.)
Private cLojaAte 	:= Criavar ("E1_LOJA",.F.)
Private cNomeCli	:= CriaVar ("E1_NOMCLI")
Private nMoeda 		:= nMoedaOR //1
Private nValor 		:= 0
Private nQtdTit 	:= 0
Private nValorMax 	:= 0				// valor maximo de liquidacao (digitado)
Private nValorDe  	:= 0 			   // valor inicial dos titulos
Private nValorAte 	:=  9999999999.99 // Valor final dos titulos
Private nValorLiq 	:= 0				// valor da liquidacao ap¢s mBrowse
Private nNroParc	:= 0				// numero de parcelas digitadas
Private cCondicao 	:= Space(3)		// numero de parcelas automaticas
Private cLastCond 	:= cCondicao
Private cNatureza	:= Criavar ("E1_NATUREZ")
Private nPosAtu		:= 0
Private nPosAnt		:= 9999
Private nColAnt		:= 9999
Private aHeader 	:= {}
Private aCols  		:= {}
Private cMarca    	:= GetMark()
Private lInverte	:= .F.
Private cTipo		:= Criavar ("E1_TIPO")
Private cParc460	:= F460Parc()	// controle de parcela (E1_PARCELA)
Private cNumRA        := If(lUsaGE, Space(TamSx3("JA2_NUMRA")[1])," ")
Private nSaldoBx	:= 0
///Private lReliquida 	:= IIF(nOpcx == 2,.F.,.T.)
Private l460Fil   	:= ExistBlock("FA460FIL")
Private oDlgKco
Private nValorAcr 	:= 0				// valor da liquidacao ap¢s mBrowse
Private nValorDcr 	:= 0				// valor da liquidacao ap¢s mBrowse
Private nValorTot 	:= 0
Private cNumDe		:= CriaVar("E1_NUM")
Private cNumAte		:= CriaVar("E1_NUM")
Private cPrefDe		:= CriaVar("E1_PREFIXO")
Private cPrefAte	:= CriaVar("E1_PREFIXO")

//Variaveis do SIGAGE
Private cNumRA		:= If(lUsaGE, Space(TamSx3("JA2_NUMRA")[1])," ")
Private cNomeAlu	:= If(lUsaGE, Space(TamSx3("JA2_NOME")[1])," ")
Private cNrDoc		:= If(lUsaGE, Space(TamSx3("E1_NRDOC")[1])," ")
Private cMotivo		:= If(lUsaGE, Space(TamSX3("E1_MOTNEG")[1])," ")
Private cCliCombo	:= If(lUsaGE, Space(TamSx3("E1_CLIENTE")[1])," ")
Private cChvRaNDoc  := ""
Private nIDAPLIC 	:= 0 //Integracao Protheus x RM Classis
Private cTurma	 	:= ""
Private nContrato   := 0

Private aDiario := {}
Private cCodDiario:= ""
PRIVATE cFilMsg   := "2" //Filtra movimentos de msg unica     

// Fim Privates a460Liquid --



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ POR MAIS ESTRANHO QUE PARE€A, ESTA FUNCAO DEVE SER CHAMADA AQUI! ³
	//³                                                                  ³
	//³ A fun‡„o SomaAbat reabre o SE1 com outro nome pela ChkFile para  ³
	//³ efeito de performance. Se o alias auxiliar para a SumAbat() n„o  ³
	//³ estiver aberto antes da IndRegua, ocorre Erro de & na ChkFile,   ³
	//³ pois o Filtro do SE1 uptrapassa 255 Caracteres.                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SomaAbat("","","","R")
	
	// Cria Arquivo Temporario						 ³
	TRB := sTaticcall(FINA460 , Fa460Gerarq, aCampos,@cIndexTrb )	 
	///Fa460Gerarq(aCampos,@cIndexTrb)
	
	
// -- cQuery vem da Chamada da Rotina no OGA360 Deve ter os cpos do Array aCampos do TRB
	cAliasSE1 := GetNextAlias()
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasSE1,.F.,.T.)	
//--- Fim Selecionando Registros de Acordo com a Fixação e Ctrato ---	
	
	
	//Carrega Registros do Arquivo Temporario       ³
	Fa460Repl(TRB,cAliasSE1)
	

SE1->(DbSetOrder(1))
	//--Posiciono o TRB no Inicio
    lContinua 	:= .t.
    aTravados := {}   //Conterá Recnos Travados para Destrava-los Caso Algo Ocorra
    
    aSaveLines := FWSaveRows() 		// Salva a posição de todos os Grids
	For nX:= 1 To oGridNKK:Length() Step 1
	
		oGridNKK:GoLine( nX )
		
	    IF oGridNKK:IsDeleted()
	       Loop
	    EndIF
	    // Vr. do Titulo a Liquidar = Vr. fixado a Liquidar + Vr. do Frete + Vr. Seguro + Vr. Despesa //
		nVrLqdAux := oGridNKK:GetValue('NKK_VRLQDF') + oGridNKK:GetValue('NKK_FRELQD') + oGridNKK:GetValue('NKK_SEGLQD') + oGridNKK:GetValue('NKK_DSPLQD')
		
		//Como n. Posso Acrescer ou decrescer no titulo e somente na Liquidação entao o vr. a liquidar entao:
		// Se tenho q decrescer -> Tenho q Adicionar no Vr. a Liquidar para no final lançar o decrescimo na liquidação de forma acumulada um unico
		// 		decrescimo de todos os titulos;
		// Se tenho q Acrescer	-> Tenho q Decrescer no Vr. a Liquidar para no Final Lancar o acrescimo  na Liquidacao de forma acumulada um unico
		//      Acrescimo.
		nVrLqdAux += oGridNKK:GetValue('NKK_DECRES') - oGridNKK:GetValue('NKK_ACRESC')
		//Encontrando o Recno do Titulo
		nRecnoTIT := 0
		nRecnoTIT := OG360RgTIT( oGridNKK:GetValue('NKK_TABLQD'), oGridNKK:GetValue('NKK_CPOTIT'),oGridNKK:GetValue('NKK_CHVTIT')  )
			
			IF SE1->(DbGoto( nRecnoTIT ) )
			    cMensagem := 'Titulo não encontrado. O título selecionado pode ter sido exlcuido por outro processo. Titulo/Parcela:' + '[' + SE1->E1_NUM + '/' + SE1->E1_PARCELA + ']'
//			    n. dar mensagem aqui para evitar q registros fique travados enquanto o usuaro n. sair da tela
///				Help( ,, 'Ajuda',, cMensagem'Titulo não encontrado. O título selecionado pode ter sido exlcuido por outro processo. Titulo/Parcela:' + '[' + SE1->E1_NUM + '/' + SE1->E1_PARCELA + ']' , 1, 0,) //"HELP"##Titulo está sendo atualizado por outro processo. Aguarde e tente novamente;Titulo/Parcela:' + '[' +SE1->E1_NUM + "/" E1_PARCELA + ']'
				lContinua:= .f.
				Exit
		    EndIF
			IF lContinua .and.  SE1->E1_SALDO <  nVrLqdAux
			//IF lContinua .and.  SE1->E1_SALDO <  oGridNKK:GetValue('NKK_SLDTIT')
				cAux := '[' + SE1->E1_NUM + '/' + SE1->E1_PARCELA + '/' + SE1->E1_PREFIXO + '/' + SE1->E1_CLIENTE + '-' + SE1->E1_LOJA + ']'
				cMensagem := 'Saldo do Titulo está menor do que o Vr. a ser Liquidado pela OP/OR informado na Aba Entregas. Titulo pode ter sido baixado por outro processo. Clique em Refresh TitS/Entregas. em ações do Browse de Entregas e tente confirmar novamente.Pref/Tít/Parc/Forn: '
				cMensagem += cAux
//				    n. dar mensagem aqui para evitar q registros fique travados enquanto o usuaro n. sair da tela				 
////				Help( ,, 'Ajuda',, 'Saldo do Titulo está menor do que o Vr. a ser Liquidado pela OP/OR informado na Aba Entregas. Titulo pode ter sido baixado por outro processo. Clique em Refresh TitS/Entregas. em ações do Browse de Entregas e tente confirmar novamente.Pref/Tít/Parc/Forn: ' + cAux , 1, 0,) //"HELP"##Titulo está sendo atualizado por outro processo. Aguarde e tente novamente;Titulo/Parcela:' + '[' +SE1->E1_NUM + "/" E1_PARCELA + ']' 	        
				lContinua := .f. 
				Exit
			EndIF
			
			If lContinua    // Se titulo foi encontrado e o Vr. é suficiente para Baixar o q preciso marco para liquidar
			    While (.t.)
					IF SE1->( MsRLock() )    // Se Travar
						aAdd(aTravados,SE1->( Recno() ))   // aRRay auxiliar Caso precise destravalos
						IF TRB->(DBSEEK( SE1->(E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO ) ))
						                       //SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO
					        RecLock("TRB")
					    	Replace MARCA 		With cMarca
					    	Replace VALLIQ		With nVrLqdAux
					    	TRB->(MsUnlock())
					    	nQtdTit	++
					    	Exit
					    Else
					      Final('Erro: Titulo não encontrado no sistema')
					    EndIF
					Else   //Senao conseguiu travar
					    For nCount := 1 to 10	// tento nos proximos 10 segundos locar o registro
					        Sleep( 1000 )  // Espera 1 segundo
					    nExt nCount
					    IF nCount >= 10  // Infelizmente esperei 10 segundos mas n. foi possivel locar o registro
					    	cAux := '[' + SE1->E1_PREFIXO + '/' + SE1->E1_NUM + '/' + SE1->E1_PARCELA + '/' +  SE1->E1_CLIENTE + '-' + SE1->E1_LOJA + ']'
					        cMensagem := 'Título está sendo atualizado por outro processo; Agurde e tente novamente. Pref/Tit/Parc/For:'
					        cMensagem += cAux
					        lContinua := .f.
						   Exit
						EndIF
					EndIF
				EndDo   
			EndIF
		IF !lContinua
			Exit
		EndIF
	nExt NX
	FWRestRows( aSaveLines ) //Restaura a posição anterior dos Grids
	
	IF ! lContinua // Algo Está errado ( Tit. n. pode ser locado, Nao encontrado, ou saldo unsuficiente)
	   DisarmTransaction()   //a Transação foi Aberta no OGA360, tenho q desarmar Para utilizar o MSRUNLOCK()
	   For nX := 1 to Len(aTravados)  // Tenho q destravar os Registros, ou ficaram todos travados 
	   		SE1->(DbGoto( aTravados[nx]) )
	   		MSRUNLOCK()
	   neXt nx
	   
		Help( ,, 'Ajuda',, cMensagem , 1, 0,)
	   
	   Return(.f.)
	EndIF


// --- Fim Marcando todos os Requisitos do TRB 			--- //
	
	
	
	//--  Criando o Array aHeader
	cMoeda := AllTrim(Str(nMoeda,2))
	Aadd(aHeader,{'Prefixo'	,"E1_PREFIXO","!!!",3,0,"AllWaysTrue()","û","C","SE1" } ) 					//"PREFIXO "
	Aadd(aHeader,{'Tipo'	,"E1_TIPO","@!",3,0,"FA460TIPO()","û","C","SE1" } ) 						//"TIPO" 
	Aadd(aHeader,{'Bco'		,"E1_BCOCHQ","@!",aTamBco[1],0,"AllWaysTrue()","û","C","SE1" } ) 			//"BCO. "
	Aadd(aHeader,{'Agencia'	,"E1_AGECHQ","@!",aTamAge[1],0,"AllwaysTrue()","û","C","SE1" } ) 			//"AGENCIA"
	Aadd(aHeader,{'Conta'	,"E1_CTACHQ","@!",aTamCta[1],0,"a460CtaChq()","û","C","SE1" } )  			//"CONTA"
	Aadd(aHeader,{'Nr. Chq'	,"E1_NUM","@!",aTam[1],0,"a460NumChq()","û","C","SE1" } )					//"NRO. CHEQUE"
	Aadd(aHeader,{'Data Boa',"E1_VENCTO"," ",8,0,"a460DataOK()","û","D","SE1" } ) 						//"DATA BOA"
	Aadd(aHeader,{'Emitente',"E1_EMITCHQ","@!S40",40,0,"a460Emit()","û","C","SE1" } )					//"Nome do Emitente"
	Aadd(aHeader,{'Valor'	,"E1_VLCRUZ","@E 9999,999,999.99",14,2,"A460Valor()","û","N","SE1" } )		//"VALOR"
	Aadd(aHeader,{'Acrescimos',"E1_ACRESC","@E 999,999.99",10,2,"A460Valor()","û","N","SE1" } )			//"ACRESCIIMOS"
	Aadd(aHeader,{'Descrescimos',"E1_DECRESC","@E 999,999.99",10,2,"A460Valor()","û","N","SE1" } )			//"DECRESCIMOS"
	Aadd(aHeader,{'Vr.Total',"E1_VALOR","@E 9999,999,999.99",14,2,"AllwaysTrue()","û","N","SE1" } )	//"VALOR TOTAL"
	//--

	
 // -- Acols -- 
 	nUsado2 			:= Len(aHeader)
	aCols 				:= Array( 1 , (nUsado2+1) )
	aCols[1,nUsado2+1]	:= .F.

 //--Fim Acols
 
		//---------------- Trata numero da liquidacao Retirado do FINA460 ---------------------------------------
		cLiquid 	:= 	GetMv("MV_NUMLIQ",,.t.)
		SE1->(dbSetOrder(15))
		cLiquid 	:= IIf (ValType("cLiquid") != "C",Space(nTamLiq),Soma1(cLiquid,nTamLiq))
		// verifica se ja existe liquidacao com o mesmo numero
		While (!Empty(cLiquid) .and. SE1->(MsSeek(xFilial("SE1")+cLiquid)))
			cLiquid := Soma1(cLiquid)    // busca o proximo numero disponivel
		Enddo
		//--------------------------------------------------------------------------------------------------------

		While !MayIUseCode("E1_NUMLIQ"+xFilial("SE1")+cLiquid)
			cLiquid := Soma1(cLiquid)
		EndDo
//	-- Atribuindo Vrs. as Variaveis de Get fora do Grid  	-- //

cCondicao 	:= cCond
cCliente 	:= cClilqd
cLoja 		:= cLjaLqd
M->E1_TIPO 	:= cTp
cTipo		:=M->E1_TIPO
cNatureza 	:= cNaturez
nMoeda 		:= nMoeda


// -- Cliente De Ate
cCliDE 		:= cCliLqdDe
cLojaDE  	:= cCliLjaDe
cCliAte 	:= cCliLqdDe
cLojaAte 	:= cCliLjaDe

nNroParc	:= 1
nValorLiq	:= nVrOPG


/*

		
		@ 044 , 200	SAY STR0119	SIZE 35,8 FONT oDlg2:oFont  PIXEL Of oPanel2 //"Acrescimos"
		@ 044 , 280 SAY oValorAcr	VAR nValorAcr	Picture "@E 999,999,999.99" SIZE 50,8 FONT oDlg2:oFont PIXEL Of oPanel2 
		@ 052 , 200	SAY STR0120	SIZE 35,8 FONT oDlg2:oFont  PIXEL Of oPanel2 //"Decrescimos"
		@ 052 , 280	SAY oValorDcr	VAR nValorDcr	Picture "@E 999,999,999.99" SIZE 50,8 FONT oDlg2:oFont PIXEL Of oPanel2 
		@ 060 , 200	SAY STR0121	SIZE 35,8 FONT oDlg2:oFont  PIXEL Of oPanel2 //"Total Geral"
		@ 060 , 280	SAY oValorTot	VAR nValorTot	Picture "@E 999,999,999.99" SIZE 50,8 FONT oDlg2:oFont PIXEL Of oPanel2
*/		


		
// -- Atribuindo Vrs. as Vars do Grid --- //


//--Vars. somente para quardar a Posicao das cols Do Aheader --//
nPosPrefix 	:= 01
nPosTipo	:= 02
nPosBco		:= 03
nPosAgencia	:= 04
nPosCta		:= 05
nPosChq		:= 06
nPosDtBoa	:= 07
nPosEmit	:= 08
nPosVr		:= 09
nPosAcr		:= 10
nPosDesc	:= 11
nPosTotal	:= 12
//--Fim Vars. somente para quardar a Posicao das cols Do Aheader --//

// -- Atribuindo Acols --
aCols[1,nPosPrefix]		:= cPrefix
aCols[1,nPostipo] 		:= cTp
aCols[1,nPosBco]		:= cBco 
aCols[1,nPosAgencia] 	:= cAg
aCols[1,nPosCta] 		:= cConta

aCols[1,nPoschq] 		:= cLiquid // -- Eh isso mesmo o Nr. do Chq. será o Nr. da Liquidação --- //
aCols[1,nPosDtboa] 		:= dDtVencto
aCols[1,nPosEmit] 		:= '** Liqd. Originação **'
aCols[1,nPosVr] 		:= nVrOpg
aCols[1,nPosAcr]		:= nAcrescLq
aCols[1,nPosDesc]		:= nDecrescLq

IF aCols[1,nPosAcr] > 0 		//Se existe Acrecimo desconsidera Decrescimo
	aCols[1,nPosDesc]:=  0		// decrescimo      		
	aCols[nCond,12]:=aCols[nCond,9]+aCols[nCond,10]	// valor do cheque
EndIF

acols[1,nUsado2+1] 	:= .f.  		//Não deletado


//--- 	Recupera o nr. do Lote Contabil 		--- //
LoteCont( "FIN" )

// --- 	Ajustando Vars do Pergunte  da FINA460 	--- //
pergunte("AFI460",.F.)
    	

// -- Gerando a Liquidação --
	//a460Grava(aHeader,aHeader)
	lOk := .f.
	lOk := sTaticcall(FINA460 , a460Grava, aHeader,aCols )
	
	IF .NOT. lOk
	    Return(.f.)
	EndIF
		
// --	

			If GetMv("MV_NUMLIQ") < cLiquid
				RecLock("SX6",.F.)
				Replace X6_CONTEUD with cLiquid
				Replace X6_CONTSPA with cLiquid
				Replace X6_CONTENG with cLiquid				
				MsUnlock()
			Endif
			

// Atribui o Nr. da Liquidação Gerada a Var. Recebida como Ponteiro
cLqdGerada := cLiquid
			
// -- Fechando o TRB / Query ---//
Trb->( DbCloseArea() )
(cAliasSE1)->( DbCloseArea() )

Return(.t.)


