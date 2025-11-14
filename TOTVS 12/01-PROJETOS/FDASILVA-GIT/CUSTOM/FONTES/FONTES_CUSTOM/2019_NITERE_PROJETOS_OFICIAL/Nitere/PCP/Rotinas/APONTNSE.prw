#INCLUDE "PROTHEUS.CH"
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
± Programa = APONTNSE  													   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 05/11/14   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Rotina que efetua o apontamento das no romaneio             ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Nitere - PCP                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/   
User Function APONTNSE()
local oFont1 := TFont():New("MS Sans Serif",,032,,.T.,,,,,.F.,.F.)

// Declaracao de variaveis privates da funcao
Private _oDlg				// Dialog Principal

// Variaveis que definem a Acao do Formulario
Private cRomaneio	:= ZG_NUMROM   
Private aNotas   	:= {}
Private bUPDATE     := .T.
private nQTD		:= 0
Private nQTD2		:= 0
private nQtdNota	:= 0
Private aAreaSZG	:= GetArea()
Private oGetD // Pivates das NewGetDados  
private aItens		:= {}

private aHead       := {}               // Array a ser tratado internamente na MsNewGetDados como aHeader
private aCol		:= {}               // Array a ser tratado internamente na MsNewGetDados como aCols

//
Dbselectarea("SZH")
Dbsetorder(1)	//filial + num. romaneio
Dbseek(xFilial("SZH")+cRomaneio)

Dbselectarea("SD2")
Dbsetorder(3)	// filial + nota fiscal + serie
Dbseek(xFilial("SD2")+szh->(zh_nota+zh_serie))

while !eof() .and. sd2->(d2_doc+d2_serie) == szh->(zh_nota+zh_serie)

	aadd(aItens,{sd2->d2_cod,sd2->d2_quant,sd2->d2_item,sd2->d2_qtdnse,sd2->d2_numrom})
	dbskip()

enddo
// Acessa tabela de romaneio X nota fiscal
// Acessa a tabela de numero de serie
Dbselectarea("SZF")
Dbsetorder(10)
Dbgotop()
dbseek(xfilial('SZF')+cRomaneio)

While ! Eof() .And. Alltrim(ZF_NUMROM) == Alltrim(cRomaneio)
	
	nQTD2 += 1
	Dbskip()	
	
Enddo

RestArea(aAreaSZG)

If Alltrim(Dtos(ZG_DTBAIX)) <> ""

    Aviso("Atenção","Romaneio ja baixado!!!",{"Ok"},2)
    bUPDATE := .F.	 

Endif   

If Alltrim(Dtos(ZG_DTSAID)) <> ""

    Aviso("Atenção","Romaneio ja fechado!!!",{"Ok"},2)
    bUPDATE := .F.	 

Endif

DEFINE MSDIALOG _oDlg TITLE "Apontamento de numero de serie" FROM C(244),C(264) TO C(631),C(1050) PIXEL

	// Cria as Groups do Sistema
	@ C(001),C(004) TO C(034),C(387) LABEL "Numero de serie" PIXEL OF _oDlg
	@ C(035),C(004) TO C(163),C(387) LABEL "Numeros de series apontados" PIXEL OF _oDlg
	@ C(172),C(010) SAY oSay1 PROMPT 'Falta : ' + cValToChar(nQTD) SIZE 083, 019 OF _oDlg FONT oFont1 COLORS 0, 16777215 PIXEL

	// Cria Componentes Padroes do Sistema
                  
	If bUPDATE
	
		@ C(172),C(349) Button "Confirmar" Size C(037),C(012) PIXEL OF _oDlg Action(Confirmar(1))
	
	Else
	
		@ C(172),C(349) Button "Confirmar" Size C(037),C(012) PIXEL OF _oDlg Action(_oDlg:End())
	
	Endif
	
	@ C(172),C(299) Button "Excluir" 					Size C(037),C(012) PIXEL OF _oDlg Action(Excluir()) When bUPDATE 
	@ C(007),C(010) Button "Incluir Numero de Serie" 	Size C(370),C(012) PIXEL OF _oDlg Action(Incluir()) When bUPDATE
	@ C(020),C(010) Button "Incluir Lote NSE" 			Size C(370),C(012) PIXEL OF _oDlg Action(Incluir_L()) When bUPDATE
	
	// Chamadas das GetDados do Sistema
	fGetDados1()

ACTIVATE MSDIALOG _oDlg CENTERED 

Return(.T.)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
± Programa = fGetDados1  												   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 05/11/14   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Montagem da GetDados                                        ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Nitere - PCP                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/   
Static Function fGetDados1()
// Declaracao de variaveis locais
Local nX			:= 0
LOCAL cProduto		:= ''
local cItem			:= ''

// Variaveis da MsNewGetDados()
// Vetor responsavel pela montagem da aHeader
Local aCpoGDa       	:= {"ZF_NUMSER","ZF_PRODUTO","ZF_DESC","ZF_NF","ZF_SERIE","ZF_EMISSAO","ZF_CLIENTE","ZF_LOJA","ZF_NOME","ZF_ITEMNF"}

// Vetor com os campos que poderao ser alterados
Local aAlter       	:= {""}
Local nSuperior    	:= C(045)           // Distancia entre a MsNewGetDados e o extremidade superior do objeto que a contem
Local nEsquerda    	:= C(010)           // Distancia entre a MsNewGetDados e o extremidade esquerda do objeto que a contem
Local nInferior    	:= C(156)           // Distancia entre a MsNewGetDados e o extremidade inferior do objeto que a contem
Local nDireita     	:= C(380)           // Distancia entre a MsNewGetDados e o extremidade direita  do objeto que a contem

// Posicao do elemento do vetor aRotina que a MsNewGetDados usara como referencia  
Local nOpc         	:= GD_INSERT+GD_DELETE+GD_UPDATE
Local cLinhaOk     	:= "AllwaysTrue"    // Funcao executada para validar o contexto da linha atual do aCols
Local cTudoOk      	:= "AllwaysTrue"    // Funcao executada para validar o contexto geral da MsNewGetDados (todo aCols)
Local cIniCpos     	:= ""               // Nome dos campos do tipo caracter que utilizarao incremento automatico.
Local nFreeze      	:= 000              // Campos estaticos na GetDados.
Local nMax         	:= 5000             // Numero maximo de linhas permitidas. Valor padrao 99
Local cCampoOk     	:= "AllwaysTrue"    // Funcao executada na validacao do campo
Local cSuperApagar 	:= ""               // Funcao executada quando pressionada as teclas <Ctrl>+<Delete>
Local cApagaOk     	:= "AllwaysTrue"    // Funcao executada para validar a exclusao de uma linha do aCols

// Objeto no qual a MsNewGetDados sera criada
Local oWnd          := _oDlg

aHead       := {}               // Array a ser tratado internamente na MsNewGetDados como aHeader
aCol		:= {}               // Array a ser tratado internamente na MsNewGetDados como aCols

// Carrega aHead
DbSelectArea("SX3")
SX3->(DbSetOrder(2)) // Campo
For nX := 1 to Len(aCpoGDa)
	If SX3->(DbSeek(aCpoGDa[nX]))
		Aadd(aHead,{ AllTrim(X3Titulo()),;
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
Next nX

// Carregue aqui a Montagem da sua aCol
aAux := {}
For nX := 1 to Len(aCpoGDa)
	If DbSeek(aCpoGDa[nX])
		Aadd(aAux,CriaVar(SX3->X3_CAMPO))
	Endif
Next nX
Aadd(aAux,.F.)
Aadd(aCol,aAux)

// Carrega os dados
// Acessa a tabela de amarracao romaneio X nota fiscal
Dbselectarea("SZF")
Dbsetorder(10)
Dbgotop()
If Dbseek(xFilial("SZF")+cRomaneio)
	nQtdNota	:= 0
     
	While ! Eof() .And. ZF_NUMROM == cRomaneio 
        
		If Len(aCol) == 1 .And. Alltrim(Str(aCol[1,1])) == "0"
             
        	aCol[1,1]	:= ZF_NUMSER
        	aCol[1,2]	:= ZF_PRODUTO
        	aCol[1,3]	:= ZF_DESC
        	aCol[1,4]	:= ZF_NF
        	aCol[1,5]	:= ZF_SERIE
        	aCol[1,6]	:= ZF_EMISSAO
        	aCol[1,7]	:= ZF_CLIENTE
        	aCol[1,8]	:= ZF_LOJA
        	aCol[1,9]	:= ZF_NOME
        	aCol[1,10]  := ZF_ITEMNF
        	
        	if alltrim(cProduto) # alltrim(szf->zf_produto)
        		if !empty(szf->zf_itemnf)
	        		nQtdNota	+= posicione('SD2',3,xfilial('SD2')+ZF_NF+ZF_SERIE+ZF_CLIENTE+ZF_LOJA+ZF_PRODUTO+ZF_ITEMNF,'D2_QUANT')
	        	else
	        		nQtdNota	+= posicione('SD2',3,xfilial('SD2')+ZF_NF+ZF_SERIE+ZF_CLIENTE+ZF_LOJA+ZF_PRODUTO,'D2_QUANT')
	        	endif
	        	cProduto	:= alltrim(szf->zf_produto)
	        	if !empty(szf->zf_itemnf)
		        	cItem		:= szf->zf_itemnf
		        else
		        	cItem		:= sd2->d2_item
		        endif
		        aCol[1,10]	:= cItem
	        endif
        Else
        	AADD(aCol,{ZF_NUMSER,ZF_PRODUTO,ZF_DESC,ZF_NF,ZF_SERIE,ZF_EMISSAO,ZF_CLIENTE,ZF_LOJA,ZF_NOME,ZF_ITEMNF,.F.})
        
        	if alltrim(cProduto) # alltrim(szf->zf_produto) .or. cItem # szf->zf_itemnf
	        	if !empty(szf->zf_itemnf)
	        		nQtdNota	+= posicione('SD2',3,xfilial('SD2')+ZF_NF+ZF_SERIE+ZF_CLIENTE+ZF_LOJA+ZF_PRODUTO+ZF_ITEMNF,'D2_QUANT')
	        	else
	        		nQtdNota	+= posicione('SD2',3,xfilial('SD2')+ZF_NF+ZF_SERIE+ZF_CLIENTE+ZF_LOJA+ZF_PRODUTO,'D2_QUANT')
	        	endif
	        	cProduto	:= alltrim(szf->zf_produto)
	        	if !empty(szf->zf_itemnf)
		        	cItem		:= szf->zf_itemnf
		        else
		        	cItem		:= sd2->d2_item
		        endif
		        aCol[len(aCol),10]	:= cItem
        	endif
        Endif
         
		Dbskip()
		
	Enddo    

Endif

// Efetua a criacao do GetDados
oGetD:= MsNewGetDados():New(nSuperior,nEsquerda,nInferior,nDireita,nOpc,cLinhaOk,cTudoOk,cIniCpos,;
                             aAlter,nFreeze,nMax,cCampoOk,cSuperApagar,cApagaOk,oWnd,aHead,aCol)

if alltrim (oGetD:aCols[1,1])  # ''
	nQtd	:= nQtdNota - len(oGetD:aCols)
else
	nQtd	:= nQtdNota - nQTD2
endif   

oSay1:Refresh()
_oDlg:Refresh()	

Return
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
± Programa = INCLUIR    												   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 05/11/14   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Rotina que efetua a inclusao de numero de serie no romaneio ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Nitere - PCP                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function Incluir
// Variaveis Private da Funcao
local oBtSair
Private cEdit1	:= Space(10)
Private oEdit1
Private _oDlg1				// Dialog Principal
Private bValid 	:= .T.

While bValid    

	cEdit1	 := Space(10)
	           
	// Confirmacao de dados 
	Confirmar(2)
	
	DEFINE MSDIALOG _oDlg1 TITLE "Seleção de NSE - Nitere" FROM C(276),C(314) TO C(427),C(850) PIXEL
	
		// Cria as Groups do Sistema
		@ C(002),C(004) TO C(052),C(263) LABEL "Seleção de NSE" PIXEL OF _oDlg1
	
		// Cria Componentes Padroes do Sistema
		@ C(012),C(011) Say "Esta rotna tem por objetivo efetuar a amarracao do numero de serie com o romaneio......" Size C(246),C(008) COLOR CLR_BLACK PIXEL OF _oDlg1
		@ C(030),C(011) Say "Informe o numero de serie " Size C(087),C(008) COLOR CLR_BLACK PIXEL OF _oDlg1
		@ C(057),C(225) Button oBtSair prompt "Sair" Size C(037),C(012) PIXEL OF _oDlg1 Action(Sair(@_oDlg1,1))
		@ C(029),C(100) MsGet oEdit1 Var cEdit1 Size C(154),C(009) Valid(InclNSE(val(cEdit1),1,@oEdit1)) COLOR CLR_BLACK PIXEL OF _oDlg1
	
		//oBtSair:bGotFocus 	:= {|| oEdit1:SetFocus() }
		oEdit1:SetFocus()
	
	ACTIVATE MSDIALOG _oDlg1 CENTERED 
	
Enddo  

Return Nil
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
± Programa = INCLUIR    												   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 19/10/15   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Rotina que efetua a inclusao de numero de serie no romaneio ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Nitere - PCP                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function Incluir_L
local lExec		:= .f.
local lEnd		:= .f.
// Variaveis Private da Funcao
Private cEdit1	:= Space(10)
Private oEdit1

Private cEdit2	:= Space(10)
Private oEdit2

Private _oDlg2				// Dialog Principal
Private bValid 	:= .T.

While bValid    

	cEdit1	 := Space(10)
	cEdit2	 := Space(10)
	           
	// Confirmacao de dados 
	Confirmar(2)
	lExec	:= .f.
	
	DEFINE MSDIALOG _oDlg2 TITLE "Seleção de NSE - Nitere" FROM C(276),C(314) TO C(427),C(850) PIXEL
	
		// Cria as Groups do Sistema
		@ C(002),C(004) TO C(052),C(263) LABEL "Seleção de NSE" PIXEL OF _oDlg2
	
		// Cria Componentes Padroes do Sistema
		@ C(012),C(011) Say "Esta rotna tem por objetivo efetuar a amarracao do numero de serie com o romaneio......" Size C(246),C(008) COLOR CLR_BLACK PIXEL OF _oDlg2
		@ C(030),C(011) Say "Informe o numero de serie " Size C(087),C(008) COLOR CLR_BLACK PIXEL OF _oDlg2
		@ C(057),C(185) Button "Confirmar" 	Size C(037),C(012) PIXEL OF _oDlg2 Action(lExec	:= .t.,Sair(@_oDlg2,2))
		@ C(057),C(225) Button "Sair" 		Size C(037),C(012) PIXEL OF _oDlg2 Action(lExec	:= .f.,Sair(@_oDlg2,1))
		@ C(029),C(100) MsGet oEdit1 Var cEdit1 Size C(054),C(009) COLOR CLR_BLACK PIXEL OF _oDlg2
		@ C(029),C(180) MsGet oEdit2 Var cEdit2 Size C(054),C(009) COLOR CLR_BLACK PIXEL OF _oDlg2
	
		oEdit1:SetFocus()
	
	ACTIVATE MSDIALOG _oDlg2 CENTERED 
	
	if lExec
		
		MsAguarde({|lEnd| RunProc(@lEnd,cEdit1,cEdit2)},"Aguarde...","Procurando Seriais...",.T.)
	
	endif
	
Enddo  

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³APONTNSE  ºAutor  ³Microsiga           º Data ³  10/26/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION RunProc(lEnd,cSerIni,cSerFim)
local aSerial	:= {}

// Acessa a tabela de numero de serie
Dbselectarea("SZF")
Dbsetorder(2)
Dbgotop()
If Dbseek(xFilial("SZF")+cSerIni)
	
	While ! Eof() .And. szf->ZF_NUMSER >= val(cSerIni) .and. szf->ZF_NUMSER <= val(cSerFim)

        If Alltrim(szf->ZF_NUMROM) == ''
        	aadd(aSerial,szf->ZF_NUMSER)
        endif

		Dbskip()
		
	Enddo

endif

if len(aSerial) # 0
	for t:=1 to len(aSerial)
		InclNSE(aSerial[t],2,nil)
	next
else
	msgalert('Numeros já vinvulados ao romaneio...')
endif
return lEnd
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
± Programa = EXCLUIR    												   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 05/11/14   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Rotina que efetua a exclusaodo numero de serie no romaneio  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Nitere - PCP                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/          
Static Function Excluir
// Declaracao de varivael 
Local nPos 		:= oGetD:Nat
Local cProduto	:= oGetD:Acols[nPos,2]
Local cNota		:= oGetD:Acols[nPos,4]
Local cSerie	:= oGetD:Acols[nPos,5]
Local cNumSer	:= oGetD:Acols[nPos,1]
local cItemNF	:= oGetD:Acols[nPos,10]
Local aArea		:= GetArea()

oGetD:Acols[nPos][10] := .T.

// Acessa tabela itens da nota fiscal
Dbselectarea("SD2")
Dbsetorder(3) 
Dbgotop()
If Dbseek(xFilial("SD2")+cNota+cSerie)
     
	While ! Eof() .And. cNota+cSerie == sd2->(D2_DOC+D2_SERIE)
	
		If sd2->(D2_COD+d2_item) == cProduto + cItemNF

			Reclock("SD2",.F.)
	
				sd2->D2_QTDNSE 	:= sd2->D2_QTDNSE - 1
				sd2->D2_NUMROM	:= ""

			Msunlock()
			
			nQtdNota	:= sd2->d2_quant
			
			DBGoBottom()
			Dbskip()		
		
		Endif 	
	     
		Dbskip()
		
	Enddo 

Endif                     

nQtd	:= nQtdNota - len(oGetD:aCols)

RestArea(aArea) 
oGetD:Refresh()
_oDlg:Refresh()
Return Nil
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
± Programa = INCLNSE    												   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 05/11/14   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Rotina que efetua a inlusao do numero de serie no romaneio  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Nitere - PCP                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function InclNSE(nNSE,nOpc,oGet)
// Declaracao de varivael 
Local aArea 	:= GetArea()      
Local cProduto	:= ""
Local cNota 	:= ""
Local cSerie  	:= ""
Local cCliente	:= ""
Local cLoja		:= ""
Local dEmissao	:= ""
Local cNomCli	:= ""
Local aNotas 	:= {}
Local cDescri	:= ""
local cItemNf	:= ''
local cMsg		:= ''  

// Alterado por Leandro em 05/04/2011
Local nQuantNFE := 0
Local nQuantNSE	:= 0 

If Alltrim(str(nNSE)) == "0"
          
	Return

Endif

// Acessa a tabela de numero de serie
Dbselectarea("SZF")
Dbsetorder(10)
Dbgotop()
dbseek(xfilial('SZF')+Alltrim(cRomaneio))
While ! Eof() .And. Alltrim(ZF_NUMROM) == Alltrim(cRomaneio)
	
	nQuantNSE += 1
	Dbskip()	
	
Enddo

Dbsetorder(2)
Dbgotop()
If Dbseek(xFilial("SZF")+Str(nNSE,10,0))

	While ! Eof() .And. nNSE == ZF_NUMSER 

        If Alltrim(ZF_NUMROM) == Alltrim(cRomaneio)

			RestArea(aArea) 
			Aviso("Atenção","Numero de serie ja processado neste romaneio...",{"Ok"},2)
			oGetD:Refresh()
			//_oDlg1:End()
						
            Return Nil
        
        Endif 
        
        If Alltrim(ZF_NF) <> "" 

		    RestArea(aArea) 
			Aviso("Atenção","Numero de serie não disponivel para apontamento. O mesmo ja se encontra apontado em outra NF...",{"Ok"},2)	
			oGetD:Refresh()
			//_oDlg1:End()
			
        	Return Nil
        
        Endif

        If Alltrim(Dtos(ZF_DTAPO)) == "" 

		    RestArea(aArea) 
			Aviso("Atenção","Numero de serie não disponivel para apontamento. O mesmo ainda nao foi apontado como produzido...",{"Ok"},2)	
			oGetD:Refresh()
			//_oDlg1:End()			
			
        	Return Nil    
        
        Endif

       	cProduto := ZF_PRODUTO	
         
		Dbskip()
		
	Enddo    

	// Acessa tabela de romaneio X nota fiscal
	Dbselectarea("SZH")
	Dbsetorder(1)
	Dbgotop()
	If Dbseek(xFilial("SZH")+cRomaneio)
		     
		While ! Eof() .And. ZH_NUMROM == cRomaneio 
		        
			AADD(aNotas,{ZH_NOTA,ZH_SERIE})
				         
			Dbskip()
				
		Enddo    
		
	Endif
		
	If Len(aNotas) == 0
		     
		RestArea(aArea)
		Aviso("Atenção","Não ha nenhuma nota fiscal apontada nesse romaneio...",{"Ok"},2)		
		oGetD:Refresh()
		//_oDlg1:End()
		
		Return Nil
		
	Endif        
		
	For nCont := 1 To Len(aNotas)
		    
		// Acessa tabela de itens da nota fiscal
		Dbselectarea("SD2")
		Dbsetorder(1)
		Dbgotop()
		If Dbseek(xFilial("SD2")+cProduto)
			    
			While ! Eof() .And. cProduto == D2_COD
				
				If D2_DOC+D2_SERIE == aNotas[nCont,1]+aNotas[nCont,2]
					
					if D2_QTDNSE < D2_QUANT 
						//
						nQuantNFE	:= D2_QUANT 
						
						cNota 		:= D2_DOC
						cSerie  	:= D2_SERIE
						cCliente	:= D2_CLIENTE
						cLoja		:= D2_LOJA
						dEmissao	:= D2_EMISSAO
						cNomCli		:= POSICIONE("SA1",1,xFilial("SA1")+D2_CLIENTE+D2_LOJA,"A1_NOME")
						cDescri		:= POSICIONE("SB1",1,xFilial("SB1")+cProduto,"B1_DESC")
						cItemNf		:= D2_ITEM
						
						Reclock("SD2",.F.)
							
							D2_QTDNSE 	:= D2_QTDNSE + 1
							D2_NUMROM	:= cRomaneio
	
						Msunlock()

						DBGoBottom()
						Dbskip()
						nCont := Len(aNotas) + 100 
						
					endif

				Endif 

				Dbskip()
					
			Enddo
		
		Endif
	
	Next
		
	RestArea(aArea)
		
	If nQuantNFE == nQuantNSE // Alterado por Leandro em 05/04/2011 Fonte original cNota + cSerie  == ""
	
		//Aviso("Atenção","Produto referente a este numero de serie nao se encontra nas notas fiscais apontadas neste romaneio ou ja esta totalmente apontado para todas as nota fiscais...",{"Ok"},2)
		cMsg	:= 'Produto referente a este numero de serie nao se' +chr(13)+chr(10)
		cMsg	+= 'encontra nas notas fiscais apontadas neste ' +chr(13)+chr(10)
		cMsg	+= 'romaneio ou ja esta totalmente apontado para' +chr(13)+chr(10)
		cMsg	+= 'todas as nota fiscais...' +chr(13)+chr(10)+chr(13)+chr(10)
		cMsg	+= 'Deseja incluir este numero ao romaneio ?'
		
		if msgyesno(cMsg,"Atenção")
		
			cMsg		:= 'Inclusão de numero de serie na nota fiscal.' +chr(13)+chr(10)+chr(13)+chr(10)
			cMsg		+= 'Deseja realmente incluir este numero ao romaneio ?'
			
			if msgyesno(cMsg,"Atenção")

				if !u_val_user()
					msgalert('Senha incorreta ou cancelamento do usuario !')
				else
					//
					Dbselectarea("SZH")
					Dbsetorder(1)
					Dbgotop()
					Dbseek(xFilial("SZH")+cRomaneio)

					// Acessa tabela de itens da nota fiscal
					Dbselectarea("SD2")
					Dbsetorder(3)
					Dbgotop()
					Dbseek(xFilial("SD2")+szh->(zh_nota+zh_serie))

					nQuantNFE	:= Sd2->D2_QUANT 
					
					cNota 		:= Sd2->D2_DOC
					cSerie  	:= Sd2->D2_SERIE
					cCliente	:= Sd2->D2_CLIENTE
					cLoja		:= Sd2->D2_LOJA
					dEmissao	:= Sd2->D2_EMISSAO
					cNomCli		:= POSICIONE("SA1",1,xFilial("SA1")+Sd2->(D2_CLIENTE+D2_LOJA),"A1_NOME")
					cDescri		:= POSICIONE("SB1",1,xFilial("SB1")+cProduto,"B1_DESC")
					cItemNf		:= SD2->D2_ITEM
					
					Reclock("SD2",.F.)
						D2_QTDNSE 	:= D2_QTDNSE + 1
						D2_NUMROM	:= cRomaneio
					Msunlock()
					
					AADD(oGetD:aCols,{Val(nNSE),cProduto,cDescri,cNota,cSerie,dEmissao,cCliente,cLoja,cNomCli,cItemNF,.F.})				
					nQtd := nQtdNota - len(oGetD:aCols)

				endif
			
			endif
		
		endif
		
		oGetD:Refresh()
		//_oDlg1:End()
		
		Return Nil		
		
	Else
		
		For nCont := 1 To Len(oGetD:aCols)
			    
			If oGetD:aCols[nCont,2] + Alltrim(Str(oGetD:aCols[nCont,1])) == cProduto+Alltrim(Str(nNSE)) .And. (!oGetD:aCols[nCont,len(aHead)+1])    
				
				Aviso("Atenção","Numero de serie ja processado neste romaneio...",{"Ok"},2) 
				
				Dbselectarea("SD2")
				Dbsetorder(1)
				Dbgotop()
				If Dbseek(xFilial("SD2")+cProduto)
					    
					While ! Eof() .And. cProduto == sd2->D2_COD
						
						If sd2->(D2_DOC+D2_SERIE) == cNota+cSerie
						
							if sd2->D2_QTDNSE < sd2->d2_quant
								Reclock("SD2",.F.)
										
									sd2->D2_QTDNSE 	:= sd2->D2_QTDNSE - 1
			
								Msunlock()
										
								DBGoBottom()
								Dbskip()
								nCont := Len(aNotas) + 100 
							endif
							
						Endif 
							
						Dbskip()
							
					Enddo
				
				Endif
				
				oGetD:Refresh()
				//_oDlg1:End()
					
               	Return Nil
                				    
		    Endif
			
		Next
			
		If Len(oGetD:aCols) == 1 .And. Alltrim(Str(oGetD:aCols[1,1])) == "0"
		
			oGetD:aCols[1,1]	:= nNSE
			oGetD:aCols[1,2]	:= cProduto 
			oGetD:aCols[1,3]	:= cDescri 
			oGetD:aCols[1,4]	:= cNota 
			oGetD:aCols[1,5]	:= cSerie
			oGetD:aCols[1,6]	:= dEmissao
			oGetD:aCols[1,7]	:= cCliente
			oGetD:aCols[1,8]	:= cLoja
			oGetD:aCols[1,9]	:= cNomCli 
			oGetD:aCols[1,10]	:= cItemNf
			
		Else
				 
			AADD(oGetD:aCols,{nNSE,cProduto,cDescri,cNota,cSerie,dEmissao,cCliente,cLoja,cNomCli,cItemNf,.F.})				
			nQtd := nQtdNota - len(oGetD:aCols)
		Endif 
		
		
	Endif
                                               
Else
    
    If Alltrim(str(nNSE)) == ""
  	
  		RestArea(aArea) 
		oGetD:Refresh()
		//_oDlg1:End()
		
  		Return Nil                    
	
	Else

	    RestArea(aArea) 
		Aviso("Atenção","Numero de serie não encontrado no sistema...",{"Ok"},2)
	
	Endif
	
Endif

nQtd := nQtdNota - len(oGetD:aCols)

oGetD:Refresh()
oSay1:Refresh()

if nOpc == 1
	cEdit1	 := Space(10)
	oGet:setfocus()
endif

Return   
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
± Programa = Confirmar    												   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 05/11/14   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Rotina que efetua a confirmacao do apontamento              ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Nitere - PCP                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/                    
Static Function Confirmar(nCh)
// Declaracao de variaveis locais
Local aArea 	:= GetArea() 
Local aAreaSD2  
    
// Acessa a tabela de amarracoes romaneio X nota
Dbselectarea("SZF")
Dbsetorder(11)	// filial + produto + num. serie

// Percorre a acols  
If !(Len(oGetD:aCols) == 1 .And. Alltrim(Str(oGetD:aCols[1,1])) == "0")

	For nCont := 1 To Len(oGetD:aCols)
	
		IF oGetD:aCols[nCont,LEN(aHead)+1]

			Dbgotop()            
			
			If Dbseek(xFilial("SZF")+oGetD:aCols[nCont,2]+Alltrim(Str(oGetD:aCols[nCont,1])))
			     
				Reclock("SZF",.F.)
				
					ZF_NF 		:= ""
					ZF_SERIE 	:= ""
					ZF_EMISSAO  := Ctod("  /  /  ")
					ZF_CLIENTE	:= ""
					ZF_LOJA		:= ""
					ZF_NOME 	:= ""
					ZF_NUMROM	:= ""
					ZF_ITEMNF	:= ''
					
				Msunlock()
				 
				aAreaSD2 := GetArea() 
				
				Dbselectarea("SD2")
				Dbsetorder(1)
				Dbgotop()
				If Dbseek(xFilial("SD2")+oGetD:aCols[nCont,2])
					    
					While ! Eof() .And. oGetD:aCols[nCont,2] == D2_COD
						
						If D2_DOC+D2_SERIE+D2_ITEM == oGetD:aCols[nCont,4]+oGetD:aCols[nCont,5]+oGetD:aCols[nCont,10]
								
							Reclock("SD2",.F.)
									
								D2_QTDNSE 	:= D2_QTDNSE - 1
		                    	D2_NUMROM	:= ""
		                    	
							Msunlock()
									
							DBGoBottom()
							Dbskip()
																		
						Endif 
							
						Dbskip()
							
					Enddo
				
				Endif
				
				RestArea(aAreaSD2)
		
			Endif
		
		Else
		
			Dbgotop()            
			
			If Dbseek(xFilial("SZF")+oGetD:aCols[nCont,2]+Alltrim(Str(oGetD:aCols[nCont,1])))
			     
				Reclock("SZF",.F.)
				
					ZF_NF 		:= oGetD:aCols[nCont,4]
					ZF_SERIE 	:= oGetD:aCols[nCont,5] 		
					ZF_EMISSAO  := oGetD:aCols[1,6]
					ZF_CLIENTE	:= oGetD:aCols[1,7]
					ZF_LOJA		:= oGetD:aCols[1,8]
					ZF_NOME 	:= oGetD:aCols[1,9]
					ZF_NUMROM	:= cRomaneio
					ZF_ITEMNF	:= oGetD:aCols[nCont,10]
					
				Msunlock()
		
			Endif
			
		Endif
	
	Next                                                                                                                 

Endif 

If nCh == 1   

	_oDlg:eND()

else

	nQtdNota	:= 0
	
	Dbselectarea("SZH")
	Dbsetorder(1)
	If Dbseek(xFilial("SZH")+cRomaneio)
	     
		While ! Eof() .And. ZH_NUMROM == cRomaneio 
	        
			Dbselectarea("SD2")
			Dbsetorder(3)  // filial + doc + serie + CLIENTE + LOJA + PRODUTO + ITEM
			If Dbseek(xFilial("SD2")+szh->(ZH_NOTA+ZH_SERIE))
				    
				While ! Eof() .And. sd2->(d2_doc+d2_serie) == szh->(ZH_NOTA+ZH_SERIE)
				
					nQtdNota	+= sd2->d2_quant
					
					dbskip()
					
				enddo
            endif
			
			dbselectarea('SZH')
			Dbskip()
			
		Enddo    
	endif
	
Endif	
	
Return
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³   C()   ³ Autores ³ Norbert/Ernani/Mansano ³ Data ³10/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Funcao responsavel por manter o Layout independente da       ³±±
±±³           ³ resolucao horizontal do Monitor do Usuario.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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
±± Programa = Sair     													   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 05/11/14   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Funcao responsavel por fechar a tela de apontamento         ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Nitere - PCP                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function Sair(xObj,nOpc)
// Fecha a tela de apontamento
xObj:End() 
if nOpc == 1
	bValid := .F.
endif
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Val_User ºAutor  ³Roberto Zaniboni    º Data ³  05/16/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
user function Val_User()
local lRet		:= .f.
Local cEdit1	:= Space(50)
local cSnh		:= alltrim(getmv('MV_#LIBROM'))
local lExec		:= .f.

// Variaveis Private da Funcao
Private _oDlg_				// Dialog Principal

DEFINE MSDIALOG _oDlg_ TITLE "Validação de Usuario." FROM 178,181 TO 295,651 PIXEL

	// Cria as Groups do Sistema
	@ 006,012 TO 053,231 LABEL "" PIXEL OF _oDlg_

	// Cria Componentes Padroes do Sistema
	@ 020,038 Say "Senha" Size 017,008 COLOR CLR_BLACK PIXEL OF _oDlg_
	@ 020,061 MsGet cEdit1 Size 142,009 PASSWORD COLOR CLR_BLACK PIXEL OF _oDlg_
	@ 044,143 Button "Confirma" Size 037,012 PIXEL OF _oDlg_ action(lExec := .t.,_oDlg_:end())
	@ 044,187 Button "Sair" Size 037,012 PIXEL OF _oDlg_ action(lExec := .f.,_oDlg_:end())

ACTIVATE MSDIALOG _oDlg_ CENTERED

if lExec

	if cSnh == alltrim(cEdit1)
		msgalert('Processo liberado !')
		lRet	:= .t.
	else         
		msgalert('Senha incorreta!')
	endif
	
endif

return lRet