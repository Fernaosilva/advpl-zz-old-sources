#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa = APONTOP													   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 05/11/14  													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Rotina que efetua o apontamento da producao processo novo   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Nitere - PCP                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
User Function APONTOP()
	aponta_novo()
return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³APONTOP2  ºAutor  ³Microsiga           º Data ³  10/19/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
user function Apont_Lot()
	aponta_Lote()
return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³APONTOP2  ºAutor  ³Microsiga           º Data ³  10/19/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function Aponta_Novo()
local oFont1 := TFont():New("MS Sans Serif",,020,,.T.,,,,,.F.,.F.)
local oFont2 := TFont():New("MS Sans Serif",,020,,.T.,,,,,.F.,.F.)

local  cNSE	 := Space(10)
local bValid 	:= .T.

local xMsg1	:= ''
local o_Msg1
local xMsg2	:= ''
local o_Msg2

// Variaveis Private da Funcao
Private oEdit1

Private _oDlg				// Dialog Principal
private lMatPri	:= .F.
private cOPAnt	:= ''
private bOK		:= .F.

if dtos(getmv('MV_ULMES')) >= dtos(ddatabase)
	msgalert('Periodo de apontamento esta coincidindo ao periodo de fechamento de estoque !')
	return
endif

While bValid
	
	cEdit1	 := Space(10)
	
	DEFINE MSDIALOG _oDlg TITLE "Apontamento de OP - Nitere" FROM C(276),C(314) TO C(427),C(850) PIXEL
	
	// Cria as Groups do Sistema
	@ C(002),C(004) TO C(052),C(263) LABEL "Apontamento" PIXEL OF _oDlg
	
	// Cria Componentes Padroes do Sistema
	@ C(012),C(011) Say "Esta rotina tem por objetivo efetuar o apontamento da producao de um determinado numero de serie......" Size C(246),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
	@ C(030),C(011) Say "Informe o numero de serie produzido" Size C(087),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
	//@ C(030),C(100) MsGet oEdit1 Var cNSE Size C(154),C(009) Valid(APONT(@cNSE)) COLOR CLR_BLACK PIXEL OF _oDlg
	@ C(030),C(100) MsGet oEdit1 Var cNSE Size C(154),C(009) on change (APONT(Ver_Serial(@cNSE, @cNSE),@xMsg1,@o_Msg1,@xMsg2,@o_Msg2,@_oDlg)) COLOR CLR_BLACK PIXEL OF _oDlg
	@ C(040),C(011) SAY o_Msg1 PROMPT xMsg1 SIZE C(246),C(025) OF _oDlg FONT oFont1 COLORS 255, 16777215 PIXEL
	@ C(040),C(011) SAY o_Msg2 PROMPT xMsg2 SIZE C(246),C(025) OF _oDlg FONT oFont2 COLORS 32768, 16777215 PIXEL
	@ C(057),C(225) Button "Sair" Size C(037),C(012) PIXEL OF _oDlg Action(bValid := .F.,_oDlg:End())
	
	oEdit1:SetFocus()
	
	ACTIVATE MSDIALOG _oDlg CENTERED
	
Enddo

Return(.T.)
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa = C     													   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 05/11/14   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Funcao responsavel por manter o Layout independente da      ±±
±± resolucao horizontal do Monitor do Usuario.  					       ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Nitere - PCP                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function C(nTam)
Local nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor
If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)
	nTam *= 0.8
ElseIf (nHRes == 798).Or.(nHRes == 800)	// Resolucao 800x600
	nTam *= 1
Else	// Resolucao 1024x768 e acima
	nTam *= 1.28
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para tema "Flat"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If "MP8" $ oApp:cVersion
	If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
		nTam *= 0.90
	EndIf
EndIf
Return Int(nTam)
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa = APONT    													   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 05/11/14   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Funcao responsavel por apontar a producao		           ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Nitere - PCP                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function APONT(aNumSer,cMsg1,oMsg1,cMsg2,oMsg2,oDlg)
// Declaracao de variavel locais
Local cNumSer 		:= ''
Local cOp	    	:= ""
Local nQuant		:= len(aNumSer)
Local cTpMov		:= ''
Local cProduto  	:= ""
Local cUnidade  	:= ""
Local cArmazem		:= ""
Local dDataEmis
Local _aVetor 		:= {}
Local cDoc
local cTotPar		:= ''
local cArqLog		:= ''
local lLib			:= .f.
local cCC			:= ''
//Local bOk := .f.

Private lMsErroAuto 	:= 	.F.
Private	lMsHelpAuto		:=	.T.

if len(aNumSer) == 0
	cMsg1	:= "Sem numeração serial para fazer apontamento."
	oMsg1:refresh()
	
	cMsg2	:= ""
	oMsg2:refresh()
	return
endif

// Acessa a tabela de numero de serie
Dbselectarea("SZF")
Dbsetorder(2)
Dbgotop()
If Dbseek(xFilial("SZF")+str(aNumSer[1],10))
	
	If Alltrim(Dtos(ZF_DTAPO)) == ""
		
		dDataEmis	:= Date()
		
		/*Comentado por leandro devido a erro que esta ocorrendo */
		//cNumSer 	:= xNumSer
		cOp	    	:= ZF_NUM + ZF_ITEM + ZF_SEQUEN
		//nQuant		:= 1
		cTpMov		:= getmv("MV_#TMPRO")
		cProduto  	:= ZF_PRODUTO
		cUnidade  	:= POSICIONE("SB1",1,xFILIAL("SB1")+cProduto,"B1_UM")
		cArmazem	:= POSICIONE("SB1",1,xFILIAL("SB1")+cProduto,"B1_LOCPAD")
		dDataEmis	:= dDataBase
		cDoc		:= ZF_NUM + ZF_ITEM
		
		// Acessa tabela de movimentações
		DbselectArea("SD3")
		Dbsetorder(1)
		Dbgotop()
		/*Ajuste feito para quando o quantidade produzida fica igual a solicitada*/
		dbselectarea('SC2')
		dbsetorder(1)  // filial + OP + item + sequencia
		dbseek(xfilial('SC2')+szf->(zf_num+zf_item+zf_sequen))
		cCC		:= sc2->c2_cc

		if (sc2->c2_quje + nQuant) == sc2->c2_quant
			cTotPar		:= 'T'
		else
			cTotPar		:= 'P'
		endif
		/*Fim do ajuste*/
		
		//putmv('MV_BXPROP','N')
		//putmv('MV_REQAUT','D')
										
		_aVetor:={	{"D3_TM"      	,cTpMov        		,NIL},;
					{"D3_COD"     	,cProduto      		,NIL},;
					{"D3_UM"      	,cUnidade       	,NIL},;
					{"D3_QUANT"   	,nQuant	         	,NIL},;
					{"D3_OP"      	,cOp				,NIL},;
					{"D3_LOCAL"   	,cArmazem       	,NIL},;
					{"D3_DOC"     	,cDoc				,NIL},;
					{"D3_EMISSAO" 	,dDataEmis     		,NIL},;
					{"D3_CC" 		,cCC 	   			,NIL},;
					{"D3_PARCTOT" 	,cTotPar       		,NIL}}//,;
//					{"D3_NUMSER" 	,Val(xNumSer)  		,NIL}}
		
		MSExecAuto({|x,y| MATA250(x,y)},_aVetor,3) //Inclusao
		
		If lMsErroAuto
			
			DisarmTransaction()
			
			cArqLog := "log"+alltrim(cDoc)+dtos(ddatabase)+STRTRAN(TIME(),':','')+".LOG"
			mostraerro("\LOGS\",cArqLog)

            lLib	:= AnaliLog("\LOGS\",cArqLog,cProduto)
			
			if !lLib
				cMsg1	:= "Não foi feito o apontamento devido a erro. Ver log do sistema."
				oMsg1:refresh()
				
				cMsg2	:= ""
				oMsg2:refresh()
			else
				cMsg1	:= ""
				oMsg1:refresh()
				Sleep(1000)
				cMsg2	:= "Apontamento feito com sucesso..."
				oMsg2:refresh()
			endif

		Else
			
			Dbselectarea("SZF")
			Dbsetorder(2)
			Dbgotop()
			for t:=1 to len(aNumSer)
				Dbseek(xFilial("SZF")+str(aNumSer[t],10))
				// Gravacao do apontamento
				Reclock("SZF",.F.)
					Zf_DTAPO := dDataEmis
				Msunlock()
			next
			
			cMsg1	:= ""
			oMsg1:refresh()
			Sleep(1000)
			cMsg2	:= "Apontamento feito com sucesso..."
			oMsg2:refresh()
			
			//xNumSer	:= space(10)
			//oEdit1:SetFocus()
			
			Sleep(1000)
			inkey()
			inkey()
		Endif

		//putmv('MV_BXPROP','S')
		//putmv('MV_REQAUT','A')
		
		lMsErroAuto 	:= 	.F.
		lMsHelpAuto		:=	.T.
		
		IF lLib
			Dbselectarea("SZF")
			Dbsetorder(2)
			Dbgotop()
		    for t:=1 to len(aNumSer)
		    
				if Dbseek(xFilial("SZF")+str(aNumSer[1],10))
					// Apos solucao do problema descomentar acima e apagar essa atualização
					// Gravacao do apontamento
					Reclock("SZF",.F.)
						Zf_DTAPO	:= dDataEmis
					Msunlock()
				endif
			next
		endif
		
	Else
		
		//Alert("Numero de serie ja apontado...")
		cMsg1	:= "Numero de serie ja apontado..."
		oMsg1:refresh()
		cMsg2	:= ""
		oMsg2:refresh()
		
		//oEdit1:SetFocus()
		
		Sleep(1000)
		
		inkey()
		inkey()
	Endif
	
Else
	
	//Alert("Numero de serie nao encontrado")
	cMsg1	:= "Numero de serie nao encontrado"
	oMsg1:refresh()
	
	cMsg2	:= ""
	oMsg2:refresh()
	
	//oEdit1:SetFocus()
	
	Sleep(1000)
	inkey()
	inkey()
	oDlg:End()
	Return
	
Endif

oDlg:End()
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO5     º Autor ³ AP6 IDE            º Data ³  15/09/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Codigo gerado pelo AP6 IDE.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static Function AnaliLog(cDir,cArqLog,cProduto)
local lRet	:= .f.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abertura do arquivo texto                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private cArqTxt := cDir+cArqLog
Private nHdl    := fOpen(cArqTxt,68)

Private cEOL    := "CHR(13)+CHR(10)"
If Empty(cEOL)
    cEOL := CHR(13)+CHR(10)
Else
    cEOL := Trim(cEOL)
    cEOL := &cEOL
Endif

If nHdl == -1
    MsgAlert("O arquivo de nome "+cArqTxt+" nao pode ser aberto! Verifique os parametros.","Atencao!")
    Return
else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa a regua de processamento                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	lRet := RunCont(cProduto)
	
	if lRet
		Ferase(cArqTxt)
	endif

Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ RUNCONT  º Autor ³ AP5 IDE            º Data ³  15/09/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela PROCESSA.  A funcao PROCESSA  º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunCont(cProduto)
Local nTamFile, nTamLin, cBuffer, nBtLidos
local lRet	:= .f.
local cMsg	:= 'MVESTNEG'

nTamFile := fSeek(nHdl,0,2)
fSeek(nHdl,0,0)
nTamLin  := nTamFile+Len(cEOL)
cBuffer  := Space(nTamLin) // Variavel para criacao da linha do registro para leitura

nBtLidos := fRead(nHdl,@cBuffer,nTamLin) // Leitura da primeira linha do arquivo texto

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava os campos obtendo os valores da linha lida do arquivo texto.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if alltrim(cProduto) $ cBuffer .and. alltrim(cMsg) $ cBuffer
	lRet	:= .t.
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ O arquivo texto deve ser fechado, bem como o dialogo criado na fun- ³
//³ cao anterior.                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

fClose(nHdl)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³APONTOP   ºAutor  ³Microsiga           º Data ³  12/01/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
user function Ver_Empenho(xOP, xTotPar)
local lRet		:= .f.
local aAreaSC2	:= sc2->(getarea())
local aAreaSD4	:= sd4->(getarea())
local _cCodProd	:= sc2->c2_produto
local nQuant	:= 0
local aEstrut	:= {}

private nEstru	:= 0

//aEstrut	:= Estrut(_cCodProd)
//
//  Criando a carga para analise do empenho
//
//for t:=1 to len(aEstrut)

//	aEstrut[t,4]	:= (aEstrut[t,4] * nQuant)
	
//next

if xTotPar == 'T'

	dbselectarea('SD4')
	dbsetorder(2)

	/*
	for t:= 1 to len(aEstrut)
        
		nQuant	:= 0
		
		dbseek(xfilial('SD4')+xOP+'  '+aEstrut[t,3])
		
		while sd4->(d4_op+d4_cod) == xOP+'  '+aEstrut[t,3]
    
			nQuant	+= sd4->d4_quant
					
			dbskip()
		enddo
		
		if nQuant < aEstrut[t,4]
		
			lRet	:= .f.
			exit
		
		endif
		
	next
	*/

	dbseek(xfilial('SD4')+xOP)
	nQuant	:= 0
	
	while alltrim(sd4->d4_op) == xOP
    
		nQuant	+= sd4->d4_quant
				
		dbskip()
	enddo
	
	if nQuant # 0
		lRet	:= .f.
	else
		lRet	:= .t.
	endif

else
	lRet	:= .t.
endif

sd4->(restarea(aAreaSD4))
sc2->(restarea(aAreaSC2))
return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³APONTOP2  ºAutor  ³Microsiga           º Data ³  19/10/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function Aponta_Lote()

local oFont1 	:= TFont():New("MS Sans Serif",,020,,.T.,,,,,.F.,.F.)
local oFont2 	:= TFont():New("MS Sans Serif",,020,,.T.,,,,,.F.,.F.)

local cNSEIni	:= Space(10)
local cNSEFim	:= Space(10)
local bValid	:= .T.

local xMsg1	:= ''
local o_Msg1
local xMsg2	:= ''
local o_Msg2

// Variaveis Private da Funcao
Private oNSEIni
Private oNSEFim

Private _oDlg_				// Dialog Principal
private lMatPri	:= .F.
private cOPAnt	:= ''
private bOK		:= .F.

if dtos(getmv('MV_ULMES')) >= dtos(ddatabase)
	msgalert('Periodo de apontamento esta coincidindo ao periodo de fechamento de estoque !')
	return
endif

While bValid
	
	cNSEIni		:= Space(10)
	cNSEFim		:= space(10)
	
	DEFINE MSDIALOG _oDlg_ TITLE "Apontamento de OP - Nitere - Lote" FROM C(276),C(314) TO C(427),C(850) PIXEL
	
		// Cria as Groups do Sistema
		@ C(002),C(004) TO C(052),C(263) LABEL "Apontamento" PIXEL OF _oDlg_
		
		// Cria Componentes Padroes do Sistema
		@ C(012),C(011) Say "Esta rotina tem por objetivo efetuar o apontamento da producao de um determinado numero de serie......" Size C(246),C(008) COLOR CLR_BLACK PIXEL OF _oDlg_
		@ C(030),C(011) Say "Informe o numero de serie produzido" Size C(087),C(008) COLOR CLR_BLACK PIXEL OF _oDlg_
		//@ C(030),C(100) MsGet oEdit1 Var cNSE Size C(154),C(009) Valid(APONT(@cNSE)) COLOR CLR_BLACK PIXEL OF _oDlg_
		@ C(030),C(100) MsGet oNSEIni Var cNSEIni Size C(054),C(009) COLOR CLR_BLACK PIXEL OF _oDlg_
		//@ C(030),C(180) MsGet oNSEFim Var cNSEFim Size C(054),C(009) on change (APONT(@cNSE,2)) COLOR CLR_BLACK PIXEL OF _oDlg_
		@ C(030),C(180) MsGet oNSEFim Var cNSEFim Size C(054),C(009) on change (APONT(ver_serial(@cNSEIni,@cNSEFim),@xMsg1,@o_Msg1,@xMsg2,@o_Msg2,@_oDlg_)) COLOR CLR_BLACK PIXEL OF _oDlg_
		@ C(040),C(011) SAY o_Msg1 PROMPT xMsg1 SIZE C(246),C(025) OF _oDlg_ FONT oFont1 COLORS 255, 16777215 PIXEL
		@ C(040),C(011) SAY o_Msg2 PROMPT xMsg2 SIZE C(246),C(025) OF _oDlg_ FONT oFont2 COLORS 32768, 16777215 PIXEL
		@ C(057),C(225) Button "Sair" Size C(037),C(012) PIXEL OF _oDlg_ Action(bValid := .F.,_oDlg_:End())
		
		oNSEIni:SetFocus()
	
	ACTIVATE MSDIALOG _oDlg_ CENTERED
	
Enddo

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³APONTOP   ºAutor  ³Microsiga           º Data ³  10/21/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function Ver_Serial(cSerIni, cSerFim)
local aRet		:= {}

// Acessa a tabela de numero de serie
Dbselectarea("SZF")
Dbsetorder(2)
Dbgotop()
If Dbseek(xFilial("SZF")+Str(Val(cSerIni),10,0))
	
	While ! Eof() .And. szf->ZF_NUMSER >= Val(cSerIni).and. szf->ZF_NUMSER <= Val(cSerFim)

        If Alltrim(Dtos(szf->ZF_DTAPO)) == ''
        	aadd(aRet,szf->ZF_NUMSER)
        endif

		Dbskip()
		
	Enddo

endif

cSerIni		:= Space(10)
cSerFim		:= space(10)

return aRet