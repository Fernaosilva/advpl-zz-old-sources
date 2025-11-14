#include "protheus.ch"
#include "font.ch"
#include "color.ch"
#include "vkey.ch"
#include "topconn.ch"
#include "KrmsAt.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKrmsAtalhoบ Autor ณ Ronaldo            บ Data ณ  16/10/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Programa para exibir os atalhos para consultas e processos บฑฑ
ฑฑบ          ณ nos botoes da venda rapidao ou balcao.					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑณ                         ATUALIZACOES SOFRIDAS                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ           Motivo da Alteracao            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณFabio Fonga-ณ19.07.05ณ083660ณa) Acionamento por teclas de atalho       ณฑฑ
ฑฑณro          ณ        ณ      |(de F4 at้ F12 para as 9 primeiras op็๕es)ณฑฑ 
ฑฑณ            ณ        ณ      |b) Se o usuแrio for "fiscal", habilitar asณฑฑ 
ฑฑณ            ณ        ณ      |fun็๕es: Cancelamento de Ultimo Cupom,    ณฑฑ 
ฑฑณ            ณ        ณ      |Leitura X e Redu็ใo Z (primeira op็ใo foi ณฑฑ                                        
ฑฑณ            ณ        ณ      |criada porque nใo existe a op็ใo na Venda ณฑฑ 
ฑฑณ            ณ        ณ      |Balcใo).                                  ณฑฑ 
ฑฑณ            ณ        ณ      |c) Possibilidade de inclusใo de 21 user   ณฑฑ
ฑฑณ            ณ        ณ      |functions com nome de KATALHO1, KATALHO2  ณฑฑ
ฑฑณ            ณ        ณ      |... consecutivamente. Isto ้ para manter  ณฑฑ
ฑฑณ            ณ        ณ      |compatibilidade com clientes que tem ERP eณฑฑ
ฑฑณ            ณ        ณ      |podem receber customiza็๕es.              ณฑฑ
ฑฑณ            ณ        ณ      |d) Criado o parโmetro MV_KRMSAT, tipo C,  ณฑฑ
ฑฑณ            ณ        ณ      |cujo conteudo indica se a op็ใo do atalho ณฑฑ
ฑฑณ            ณ        ณ      |deverแ estar disponํvel ou nใo. Como defa-ณฑฑ
ฑฑณ            ณ        ณ      |ult ele tem as 21 op็๕es habilitadas.     ณฑฑ
ฑฑณ            ณ        ณ      |Ao modificar qualquer posi็ใo para "N",   ณฑฑ
ฑฑณ            ณ        ณ      |a op็ใo nใo serแ apresentada no menu de   ณฑฑ
ฑฑณ            ณ        ณ      |atalhos. Se nenhuma op็ใo estiver habili- ณฑฑ
ฑฑณ            ณ        ณ      |tada, ao pressionar o atalho, o mesmo     ณฑฑ
ฑฑณ            ณ        ณ      |informa que a op็ใo nใo estแ disponํvel.  ณฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KrmsAtalho()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local _oDlg							// Objeto da Tela
Local _oBkpoGet						// Backup do objeto oGet
Local _oBckPgtos          			// Backup do objeto oPgtos, que deve ser recuperado apos a chamada dos atalhos

Local _aAreaOld    := GetArea() 	// 
Local _aKAtalho    := {}			// Relacao de atalhos que serao criados
Local _aBckImps    := {}			// Backup do arrary aImps
Local _aBkpBlock   := {}			// Backup dos Code Blocks das teclas F2 ate F12
Local _aAux        := {}			// Matriz de apoio

Local _bBlock      := {||}			// Code block generico

Local _cAtalho     := ""			// String para montar o nome dos atalhos
Local _cBlock      := ""			// String para nome da funcao a ser executada
Local _cLibAtalho  := ALLTRIM(GetNewPar("MV_KRMSAT",REPLICATE("S",21))) // Controla os atalhos permitidos - hoje limite 21
	
Local _nAux        := 0				// Numerico de apoio
Local _nAltBotao   := 18     		// Define a altura do botao 
Local _nCol        := 0				// Indica a coluna para posicionar o botao do atalho
Local _nExecBlock  := 0				// Controle o numero de Code Blocks das teclas F2 ate F12
Local _nHeight     := 0    			// Altura da janela de atalhos
Local _nIntBotao   := 10     		// Define o intervalo do botao
Local _nMaior      := 0      		// Define a maior string do nome do atalho
Local _nRow        := 0      		// Linha para posicionar o botao do atalho
Local _nLargBotao  := 0      		// Define a largura do botao
Local _nWidth      := 0    			// Largura da janela de atalhos
		
Local _lFiscal     := (SubStr(cStrAcesso,3,1)$"XS") // Verifica se e fiscal ou nao
Local _lReducaoZ   := (SubStr(cStrAcesso,6,1)$"S")	 // Verifica se tem acesso a reducao Z

Private _lKAtcEstoq  := ExistBlock("KAtEstq")   // substituicao do botao Estoque


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBOPS 77892 - Chile                                  ณ
//ณ                                                    ณ
//ณSe existir a variavel aImps, e paํs diferente de BRAณ
//ณguardar as informa็๕es de Impostos                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If cPaisLoc <> "BRA" .AND. Type("aImps") == "A" 
	_aBckImps := AClone(aImps)
EndIf	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGuardar o valor do objeto oGet quando nao forณ
//ณVenda Rแpida                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Alltrim(Upper(FunName())) # "LOJA220"
	_oBkpoGet  := oGet
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGuardar o valor do objeto oPgtos quando nao forณ
//ณVenda Balcao                                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Alltrim(Upper(FunName())) == "LOJA010"
   _oBckPgtos  := oPgtos   
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGuarda as chamadas de fun็ใo das teclas de atalho  ณ
//ณde F4 at้ F12, que serแ o limite da tela de atalhosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For _nAux := VK_F4 TO VK_F12
	AADD(_aBkpBlock,{_nAux,SetKey(_nAux)})
Next _nAux

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine as funcoes de atalho para o sistemaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AADD(_aKAtalho,{"[F4] "+OemToAnsi(STR0003),"Captacao()"		,VK_F4})		//"&Captacao"
AADD(_aKAtalho,{"[F5] "+OemToAnsi(STR0047),"Precificacao()",VK_F5})		//"&Precificacao"
AADD(_aKAtalho,{"[F6] "+OemToAnsi(STR0063),"ReutCort()"		,VK_F6})		//"Reutilizacao/Cortesia"
AADD(_aKAtalho,{"[F7] "+OemToAnsi(STR0004),"Envelopes()"	,VK_F7})		//"En&velopes"
AADD(_aKAtalho,{"[F8] "+OemToAnsi(STR0005),"Estoque()" 		,VK_F8})		//"&Estoque"
AADD(_aKAtalho,{"[F9] "+OemToAnsi(STR0006),"Precos()" 		,VK_F9})		//"P&recos"
AADD(_aKAtalho,{"[F10] "+OemToAnsi(STR0049),"BxCtaCorr()"	,VK_F10})		//"&Baixa Cta Corrente" 
AADD(_aKAtalho,{"[F11] "+OemToAnsi(STR0064),"BxTitCaixa()"	,VK_F11})		// "Baixa Titulo Caixa"
AADD(_aKAtalho,{"[F12] "+OemToAnsi(STR0065),"Sangria()"		,VK_F12})		// "Sangria"
		
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se o usuario atual e caixa fiscal. Caso contrarioณ
//ณ nao tem necessidade de abrir estas funcoes                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If _lFiscal
	AADD(_aKAtalho,{OemToAnsi(STR0048),"CancCupom()"	,0})		//"C&ancela Cupom"
	AADD(_aKAtalho,{OemToAnsi(STR0050),"Loja170()"		,0})		//"Leitura &X"
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica se o usuario caixa tem acesso a rotina de ณ
	//ณReducao Z                                           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If _lReducaoZ
		AADD(_aKAtalho,{OemToAnsi(STR0051),"Loja160()"		,0})		//"Reducao &Z" 
	EndIf
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se tem mais funcoes de usuario disponiveisณ
//ณpara os atalhos.                                   ณ
//ณ                                                   ณ
//ณSe existirem, farใo parte da janela.               ณ
//ณ                                                   ณ
//ณDeve ser passado como retorno do ponto de entrada  ณ
//ณuma matriz contendo:                               ณ
//ณ  [1] - Descricao da funcao                        ณ
//ณ  [2] - Nome da funcao                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For _nExecBlock := 1 TO 21-LEN(_aKAtalho)
	_cAtalho    := "KAtalho"+AllTrim(Str(_nExecBlock)) // 1, 2, 3...
	If ExistBlock(_cAtalho)
		_aAux := ExecBlock(_cAtalho)
		AADD(_aKAtalho,{_aAux[1],_aAux[2],0}) 
	EndIf
Next _nExecBlock	
	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValida a permissao de uso de determinado atalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_aAux := {}
For _nAux := 1 TO LEN(_cLibAtalho)
	If LEN(_aKAtalho) >= _nAux
		If SubStr(_cLibAtalho,_nAux,1) == "S"
			AADD(_aAux,_aKAtalho[_nAux])
		EndIf
	Endif
Next _nAux
_aKAtalho := _aAux	
                                                    
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe nao houver atalhos, exibe mensagemณ
//ณde sem acesso aos atalhos            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If LEN(_aKAtalho) < 1
	MsgAlert(OemToAnsi(STR0041)) // "Acesso aos atalhos bloqueado!"
Else	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณDefine as variaveis para dimensionar as telas ณ
	//ณe botoes                                      ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	_nMaior := 0
	AEVAL(_aKAtalho,{|x| _nMaior := If(_nMaior<LEN(x[1]),LEN(x[1]),_nMaior) })
				
	_nLargBotao := _nMaior*3 // por calculo, 3x o tamanho da string fornece um botao correto
	_nWidth		:= (10+((_nLargBotao+10)*3))*2 // 10 pixels de cada lateral, e 3 botoes por linha, vezes 2
	_nAux       := (_nAltBotao + _nIntBotao)*2
	_nHeight    := (ROUND(LEN(_aKAtalho)/3,0)*(_nAux)) + _nAux
			
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Criacao da Interface ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	DEFINE MSDIALOG _oDlg FROM 0,0 TO _nHeight,_nWidth TITLE OemToAnsi(STR0001) PIXEL 
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณControle da posicao dos botoes ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	_nRow := 10
	_nCol := 10                
			
	// Cria os botoes na tela
	AEVAL(_aKAtalho,{|_aKAt,_nPos| CriaBotao(	_nPos,@_oDlg,@_nRow,@_nCol,;
											@_nLargBotao,@_nIntBotao,@_nAltBotao,;
											_aKAt[1],_aKAt[2]) })

	DEFINE SBUTTON FROM (INT(_nHeight/2)-20) ,INT(_nWidth/2)-38 TYPE 1 ENABLE OF _oDlg ACTION _oDlg:End()

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณHabilita as funcoes pelas teclas de atalhoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	AEVAL(_aKAtalho,{|_aKAt| If(_aKAt[3]>0,;
									(_bBlock := &("{ || "+_aKAt[2]+"  }"),SETKEY(_aKAt[3],_bBlock)),;
									"") })
		
	ACTIVATE MSDIALOG _oDlg CENTERED
EndIf
	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRetorna as funcoes das teclas de atalhoณ
//ณdefinidas no programa anterior         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AEVAL(_aBkpBlock,{|_aBkp| SetKey(_aBkp[1],_aBkp[2]) })

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRetorna o valor do objeto oGet ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Alltrim(Upper(FunName())) # "LOJA220"
	oGet := _oBkpoGet
EndIf
	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRetorna o valor do objeto oPgtos ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Alltrim(Upper(FunName())) == "LOJA010"
   oPgtos   := _oBckPgtos  
EndIf	
		
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Recupera o array de impostos ao voltar para a tela da venda ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If cPaisLoc <> "BRA" .AND. Type("aImps") == "A"
	aImps  := AClone(_aBckImps)
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Retorna a posicao da area habilitada ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RestArea(_aAreaOld)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCriaBotao บAutor  ณ Fabio Fongaro      บ Data ณ  06/20/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria os botoes na tela de dialogo                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CriaBotao(_nPos,_oDlg,_nRow,_nCol,_nLargBotao,_nIntBotao,_nAltBotao,_cPrompt,_cBlock) 
		@ _nRow,_nCol BUTTON OemToAnsi(_cPrompt) SIZE _nLargBotao,_nAltBotao OF _oDlg PIXEL ACTION &_cBlock
		
		// Controla a divisao de botoes de 3 em 3 na tela
		If Int(_nPos/3)*3 = _nPos
			_nRow += _nIntBotao + _nAltBotao
			_nCol := 10
		Else
			_nCol += _nLargBotao + 10
		EndIf	        
Return		

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCaptacao  บ Autor ณ Ronaldo            บ Data ณ  16/10/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Abre tela para captacao de envelopes						  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Captacao()
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Declaracao de Variaveis                                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Local _oDlgCap
		
		Local _aArea      := GetArea()
		Local _aAntCols   := {}
		local _aAntHeader := {}
		Local _aAntItVnd  := {}
		Local _aOldKey    := {}
	
		Local _nAnt       := 0
		Local _nOldKey    := 0

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Definicao de variaveis publicas e privadas ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Public cReg := "R"
		Public cCan := "C"
		Public cArq := " "
		Public cEnv := " "
		Public cMod := " "

		Private nPago := 0 // para guardar o valor total pago em $ do KEXF420

		If cPaisLoc <> "BRA"
   			Private cCalcImpV := "N"  //Usado na funcao Lj220ImpLoc(LOJA220A)
   			Private cSimbCheq := AllTrim(MVCHEQUE)  //Usado na funcao CalcCond(LOJA220B)
   			Private dDataCN	  := dDataBase  //Data utilizada como referencia durante utilizacao da Condicao Negociada
   			Private aDadosJur := {0,0,0,0,0,0,0,0,0}	   	
   			Private nVlrFSD   := 0
		EndIf

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Consistencias ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If FunName() $ "LOJA010|LOJA020|LOJA021"
			_nAnt       := N
			_aAntCols   := AClone(aCols)
			_aAntHeader := AClone(aHeader)	
		EndIf        
	
		If FunName() $ "LOJA220"
		   _aAntItVnd := AClone(aItensVenda)
		Endif

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Guarda as teclas de funcao utilizadas ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		For _nOldKey := VK_F4 TO VK_F12
			AADD(_aOldKey,{_nOldKey,SetKey(_nOldKey)})
		Next _nOldKey             
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Atribui as funcoes para teclas de atalho ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		SetKey(VK_F4,{|| KEXA020(cReg,cArq) }) 
		SetKey(VK_F5,{|| KEXA020(cCan,cArq) })
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Criacao da Interface ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DEFINE MSDIALOG _oDlgCap FROM 000,000 TO 120,280 TITLE OemToAnsi(STR0056) PIXEL // "Captacao de Envelopes"
		
		@ 005,005 TO 040,135 OF _oDlgCap PIXEL
		
		@ 015,015 BUTTON "[F4] "+OemToAnsi(STR0057) SIZE 50,18 OF _oDlgCap PIXEL ACTION KEXA020(cReg,cArq) // "&Registra"
		@ 015,075 BUTTON "[F5] "+OemToAnsi(STR0058) SIZE 50,18 OF _oDlgCap PIXEL ACTION KEXA020(cCan,cArq) // "&Estorna"
	
		DEFINE SBUTTON FROM 045,090 TYPE 1 ENABLE OF _oDlgCap ACTION _oDlgCap:End()
	
		ACTIVATE MSDIALOG _oDlgCap CENTERED
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Retorna as teclas de funcao ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		AEVAL(_aOldKey,{|_aOld| SetKey(_aOld[1],_aOld[2]) })

		If FunName() $ "LOJA010|LOJA020|LOJA021"
			N       := _nAnt
			aCols   := AClone(_aAntCols)
			aHeader := AClone(_aAntHeader)
		EndIf
	
		If FunName() $ "LOJA220"            
		   aItensVenda := AClone(_aAntItVnd)
		Endif
	
		RestArea(_aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPrecificacaoบAutorณ Fabio Fongaro      บ Data ณ  17/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Abre tela para precificacao de envelopes         		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Precificacao()
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Declaracao de Variaveis                                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Local _oDlgPre
		
		Local _aArea      := GetArea()
		Local _aAntCols   := {}
		local _aAntHeader := {}
		Local _aAntItVnd  := {}
		Local _aOldKey    := {}
	
		Local _nAnt       := 0
		Local _nOldKey    := 0

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Declara as variaveis publicas da precificacao ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Private lFilPA1     := .F.
		
		Public cCan         := "C" 			   	       
		Public cPre         := "P"
		Public cReg         := "R"
		Public cArq         := " "
		
		If FunName() $ "LOJA010|LOJA020|LOJA021"
			_nAnt   := N
			_aAntCols   := AClone(aCols)
			_aAntHeader := AClone(aHeader)	
		EndIf        
	
		If FunName() $ "LOJA220"
		   _aAntItVnd := AClone(aItensVenda)
		Endif

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Guarda as teclas de funcao utilizadas ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		For _nOldKey := VK_F4 TO VK_F12
			AADD(_aOldKey,{_nOldKey,SetKey(_nOldKey)})
		Next _nOldKey             
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Atribui as funcoes para teclas de atalho ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		SetKey(VK_F4,{|| KEXA020(cPre,cArq) }) 
		SetKey(VK_F5,{|| KEXA020(cCan,cArq) })
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Criacao da Interface ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DEFINE MSDIALOG _oDlgPre FROM 000,000 TO 120,280 TITLE OemToAnsi(STR0059) PIXEL // "Precificacao de Envelopes"
		
		@ 005,005 TO 040,135 OF _oDlgPre PIXEL
		
		@ 015,015 BUTTON "[F4] "+OemToAnsi(STR0060) SIZE 50,18 OF _oDlgPre PIXEL ACTION KEXA020(cPre,cArq) // "&Precifica"
		@ 015,075 BUTTON "[F5] "+OemToAnsi(STR0061) SIZE 50,18 OF _oDlgPre PIXEL ACTION KEXA020(cCan,cArq) // "&Estorna"
	
		DEFINE SBUTTON FROM 045,090 TYPE 1 ENABLE OF _oDlgPre ACTION _oDlgPre:End()
	
		ACTIVATE MSDIALOG _oDlgPre CENTERED
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Retorna as teclas de funcao ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		AEVAL(_aOldKey,{|_aOld| SetKey(_aOld[1],_aOld[2]) })
	
		If FunName() $ "LOJA010|LOJA020|LOJA021"
			N       := _nAnt
			aCols   := AClone(_aAntCols)
			aHeader := AClone(_aAntHeader)
		EndIf
	
		If FunName() $ "LOJA220"            
		   aItensVenda := AClone(_aAntItVnd)
		Endif

		RestArea(_aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEnvelopes บ Autor ณ Ronaldo            บ Data ณ  16/10/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Abre tela da consulta de envelopes						  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Envelopes()
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Declaracao de Variaveis                                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Local _aArea := GetArea()

		KEXA060()
	
		RestArea(_aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEstoque   บ Autor ณ Ronaldo            บ Data ณ  16/10/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Abre tela de consulta do Kardex para verificar o estoque   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Estoque()
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Declaracao de Variaveis                                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Local _aArea   := GetArea()
		Local _aOldKey := {}
		Local _nOldKey := 0

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Guarda as teclas de funcao utilizadas ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		For _nOldKey := VK_F4 TO VK_F12
			AADD(_aOldKey,{_nOldKey,SetKey(_nOldKey)})
		Next _nOldKey             


		If _lKAtcEstoq
		   KAtEstq() // executa o ponto de entrada do usuario
		Else
		   MATC030()   // chama a consulta do Kardex
		EndIf

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Retorna as teclas de funcao ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		AEVAL(_aOldKey,{|_aOld| SetKey(_aOld[1],_aOld[2]) })

		RestArea(_aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPrecos    บ Autor ณ Ronaldo            บ Data ณ  16/10/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Monta tela para informar o produto ou envelope que tera seuบฑฑ
ฑฑบ          ณ preco exibido para consulta								  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Precos()
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Declaracao de Variaveis                                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Local _oDlgPre
		Local _aArea := GetArea()
		Local _cCod  := Space(15)

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Criacao da Interface                                                ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DEFINE MSDIALOG _oDlgPre FROM 0,0 TO 250,350 TITLE OemToAnsi(STR0007) PIXEL // "Consulta de Preco"

		@ 05,10 TO 25,165 OF _oDlgPre PIXEL
		@ 12,15 SAY OemToAnsi(STR0008) SIZE LEN(STR0008)*3,07 OF _oDlgPre PIXEL // "Codigo : "
		@ 10,37 MSGET _cCod F3 "SB1" VALID MontaPrec(@_cCod) PICTURE "@K!" SIZE 60,07 OF _oDlgPre PIXEL                             

		@ 30,10 TO 100,165 OF _oDlgPre PIXEL
		@ 40,15 SAY OemToAnsi(STR0042) SIZE 150,07 OF _oDlgPre PIXEL // '   Esta rotina permite a consulta de pre็os de PRODUTOS e' 
		@ 50,15 SAY OemToAnsi(STR0043) SIZE 150,07 OF _oDlgPre PIXEL // ' ENVELOPES:' 
		@ 65,15 SAY OemToAnsi(STR0044) SIZE 150,07 OF _oDlgPre PIXEL // ' - Para PRODUTOS informe apenas o codigo.' 
		@ 75,15 SAY OemToAnsi(STR0045) SIZE 150,07 OF _oDlgPre PIXEL // ' - Para ENVELOPES informe "*" mais o numero do envelope' 
		@ 85,25 SAY OemToAnsi(STR0046) SIZE 150,07 OF _oDlgPre PIXEL // '   Ex: *305 - consulta o envelope 305' 

		DEFINE SBUTTON FROM 105,100 TYPE 1 ENABLE OF _oDlgPre ACTION MontaPrec(@_cCod)
		DEFINE SBUTTON FROM 105,135 TYPE 2 ENABLE OF _oDlgPre ACTION _oDlgPre:End()

		ACTIVATE MSDIALOG _oDlgPre CENTERED

		RestArea(_aArea)
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPrecEnv   บ Autor ณ Ronaldo            บ Data ณ  16/10/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Monta tela para consulta do preco de envelopes.			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function PrecEnv(_cCod,_cEnvelope,_cCliente,_cLoja,_dData,_cNome,_cTel,_cStatus,_nTotal)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Declaracao de Variaveis                                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Local _oDlgEnv
		Local _oFont14
		Local _oFont18      

		Local _cSimb := ALLTRIM(SuperGetMV("MV_SIMB1"))+SPACE(1)

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Criacao da Interface                                                ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DEFINE FONT _oFont14 NAME "Arial" SIZE 0,-14 BOLD
		DEFINE FONT _oFont18 NAME "Arial" SIZE 0,-18 BOLD
		
		DEFINE MSDIALOG _oDlgEnv FROM 000,000 TO 180,640 TITLE OemToAnsi(STR0009) PIXEL // "Consulta preco do envelope"   
	                   
		@ 005,005 TO 070,310 OF _oDlgEnv PIXEL 
		
		@ 010,010 SAY OemToAnsi(STR0010) SIZE 110,012 OF _oDlgEnv PIXEL FONT _oFont14 COLOR CLR_BLACK // "Envelope : "
		@ 010,110 SAY OemToAnsi(STR0013) SIZE 110,012 OF _oDlgEnv PIXEL FONT _oFont14 COLOR CLR_BLACK // "Data : "
		@ 010,175 SAY OemToAnsi(STR0016) SIZE 110,012 OF _oDlgEnv PIXEL FONT _oFont14 COLOR CLR_BLACK // "Situacao : "
		@ 025,010 SAY OemToAnsi(STR0011) SIZE 110,012 OF _oDlgEnv PIXEL FONT _oFont14 COLOR CLR_BLACK // "Cliente : "
		@ 040,010 SAY OemToAnsi(STR0015) SIZE 110,012 OF _oDlgEnv PIXEL FONT _oFont14 COLOR CLR_BLACK // "Telefone : "
		@ 055,010 SAY OemToAnsi(STR0017) SIZE 110,012 OF _oDlgEnv PIXEL FONT _oFont18 COLOR CLR_BLACK // "Total : "
		
		@ 010,055 SAY _cEnvelope 												SIZE 110,012 OF _oDlgEnv PIXEL FONT _oFont14 COLOR CLR_BLUE
		@ 010,135 SAY _dData 													SIZE 110,012 OF _oDlgEnv PIXEL FONT _oFont14 COLOR CLR_BLUE   
		@ 010,215 SAY _cStatus 													SIZE 110,012 OF _oDlgEnv PIXEL FONT _oFont14 COLOR CLR_BLUE
		@ 025,055 SAY _cCliente+" / "+_cLoja+" "+_cNome 						SIZE 250,012 OF _oDlgEnv PIXEL FONT _oFont14 COLOR CLR_BLUE
		@ 040,055 SAY _cTel 													SIZE 110,012 OF _oDlgEnv PIXEL FONT _oFont14 COLOR CLR_BLUE
		@ 055,055 SAY _cSimb+ALLTRIM(TRANSFORM(_nTotal,"@E 999,999,999.99"))	SIZE 110,012 OF _oDlgEnv PIXEL FONT _oFont18 COLOR CLR_RED
		
		DEFINE SBUTTON FROM 075,280 TYPE 1 ENABLE OF _oDlgEnv ACTION _oDlgEnv:End()
		
		ACTIVATE MSDIALOG _oDlgEnv CENTERED
		
		//_cCod := Space(15)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPrecProd  บ Autor ณ Ronaldo            บ Data ณ  16/10/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ MOnta tela para consulta do preco de produtos e servicos.  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function PrecProd(_cCod,_cDesc,_nDesc,_aTabelas)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Declaracao de Variaveis                                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Local _oDlgProd
		Local _oFont14
		Local _oFont18
	
		Local _cSimb := ALLTRIM(SuperGetMV("MV_SIMB1"))+SPACE(1)

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Criacao da Interface                                                ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DEFINE FONT _oFont14 NAME "Arial" SIZE 0,-14 BOLD
		DEFINE FONT _oFont18 NAME "Arial" SIZE 0,-18 BOLD

		DEFINE MSDIALOG _oDlgProd FROM 000,000 TO 290,545 TITLE OemToAnsi(STR0018) PIXEL  // "Precos"

		@ 005,005 TO 040,200 OF _oDlgProd PIXEL
		@ 005,205 TO 040,265 OF _oDlgProd PIXEL
		@ 045,005 TO 120,265 OF _oDlgProd PIXEL

		@ 010,010 SAY OemToAnsi(STR0008) SIZE 110,012 OF _oDlgProd PIXEL FONT _oFont14 COLOR CLR_BLACK // "Envelope : "
		@ 010,210 SAY OemToAnsi(STR0020) SIZE 110,012 OF _oDlgProd PIXEL FONT _oFont14 COLOR CLR_BLACK // "Desc.Maximo:"
		@ 025,010 SAY OemToAnsi(STR0019) SIZE 110,012 OF _oDlgProd PIXEL FONT _oFont14 COLOR CLR_BLACK // "Descricao : "

		@ 050,025 SAY OemToAnsi(STR0021) SIZE 110,012 OF _oDlgProd PIXEL FONT _oFont14 COLOR CLR_BLACK // "Tabela 1" 
		@ 050,120 SAY OemToAnsi(STR0022) SIZE 110,012 OF _oDlgProd PIXEL FONT _oFont14 COLOR CLR_BLACK // "Tabela 2" 
		@ 050,215 SAY OemToAnsi(STR0023) SIZE 110,012 OF _oDlgProd PIXEL FONT _oFont14 COLOR CLR_BLACK // "Tabela 3" 

		@ 075,025 SAY OemToAnsi(STR0024) SIZE 110,012 OF _oDlgProd PIXEL FONT _oFont14 COLOR CLR_BLACK // "Tabela 4" 
		@ 075,120 SAY OemToAnsi(STR0025) SIZE 110,012 OF _oDlgProd PIXEL FONT _oFont14 COLOR CLR_BLACK // "Tabela 5" 
		@ 075,215 SAY OemToAnsi(STR0026) SIZE 110,012 OF _oDlgProd PIXEL FONT _oFont14 COLOR CLR_BLACK // "Tabela 6" 

		@ 100,025 SAY OemToAnsi(STR0027) SIZE 110,012 OF _oDlgProd PIXEL FONT _oFont14 COLOR CLR_BLACK // "Tabela 7" 
		@ 100,120 SAY OemToAnsi(STR0028) SIZE 110,012 OF _oDlgProd PIXEL FONT _oFont14 COLOR CLR_BLACK // "Tabela 8" 
		@ 100,215 SAY OemToAnsi(STR0029) SIZE 110,012 OF _oDlgProd PIXEL FONT _oFont14 COLOR CLR_BLACK // "Tabela 9" 

		@ 010,060 SAY _cCod 						SIZE 110,012 OF _oDlgProd PIXEL FONT _oFont14 COLOR CLR_BLUE 
		@ 025,220 SAY TRANSFORM(_nDesc,"@E 99.99%")	SIZE 110,012 OF _oDlgProd PIXEL FONT _oFont18 COLOR CLR_RED
		@ 025,060 SAY _cDesc						SIZE 220,012 OF _oDlgProd PIXEL FONT _oFont14 COLOR CLR_BLUE

		@ 060,010 SAY _cSimb+TRANSFORM(_aTabelas[1],PesqPict("SB0","B0_PRV1",14,1)) SIZE 110,012 OF _oDlgProd PIXEL FONT _oFont14 COLOR CLR_RED
		@ 060,105 SAY _cSimb+TRANSFORM(_aTabelas[2],PesqPict("SB0","B0_PRV2",14,1)) SIZE 110,012 OF _oDlgProd PIXEL FONT _oFont14 COLOR CLR_RED
		@ 060,200 SAY _cSimb+TRANSFORM(_aTabelas[3],PesqPict("SB0","B0_PRV3",14,1)) SIZE 110,012 OF _oDlgProd PIXEL FONT _oFont14 COLOR CLR_RED

		@ 085,010 SAY _cSimb+TRANSFORM(_aTabelas[4],PesqPict("SB0","B0_PRV4",14,1)) SIZE 110,012 OF _oDlgProd PIXEL FONT _oFont14 COLOR CLR_RED
		@ 085,105 SAY _cSimb+TRANSFORM(_aTabelas[5],PesqPict("SB0","B0_PRV5",14,1)) SIZE 110,012 OF _oDlgProd PIXEL FONT _oFont14 COLOR CLR_RED
		@ 085,200 SAY _cSimb+TRANSFORM(_aTabelas[6],PesqPict("SB0","B0_PRV6",14,1)) SIZE 110,012 OF _oDlgProd PIXEL FONT _oFont14 COLOR CLR_RED

		@ 110,010 SAY _cSimb+TRANSFORM(_aTabelas[7],PesqPict("SB0","B0_PRV7",14,1)) SIZE 110,012 OF _oDlgProd PIXEL FONT _oFont14 COLOR CLR_RED
		@ 110,105 SAY _cSimb+TRANSFORM(_aTabelas[8],PesqPict("SB0","B0_PRV8",14,1)) SIZE 110,012 OF _oDlgProd PIXEL FONT _oFont14 COLOR CLR_RED
		@ 110,200 SAY _cSimb+TRANSFORM(_aTabelas[9],PesqPict("SB0","B0_PRV9",14,1)) SIZE 110,012 OF _oDlgProd PIXEL FONT _oFont14 COLOR CLR_RED

		DEFINE SBUTTON FROM 125,235 TYPE 1 ENABLE OF _oDlgProd ACTION _oDlgProd:End()

		ACTIVATE MSDIALOG _oDlgProd CENTERED

		//_cCod := Space(15)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMontaPrec บ Autor ณ Fabio Fongaro      บ Data ณ  16/10/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao para buscar os precos dos produtos.				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MontaPrec(_cCod)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Declara variaveis ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Local _oDlgPA1
		
		Local _aOldArea  := GetArea()
		Local _aPA1Area  := PA1->(GetArea())
		Local _aSB0Area  := SB0->(GetArea())
		Local _aTabelas  := {}
		
		Local _cDesc     := SPACE(30)
		Local _cEnvelope := SPACE(10)
		Local _cCliente  := SPACE(6)
		Local _cLoja     := SPACE(2)
		Local _cNome     := SPACE(40)
		Local _cTel      := SPACE(15)
		Local _cStatus   := SPACE(20)
		
		Local _dData     := CTOD("")

		Local _lValid := .T.
		
		Local _nTotal    := 0
		Local _nDesc     := 0.00
		Local _nAux      := 0

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica se a consulta e por envelope ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If Left(_cCod,1) == "*" 
		
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Verifica se nao foi informado o numero do envelope ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If ALLTRIM(_cCod) == "*"
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Cria Interface para procurar o envelope ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				DEFINE MSDIALOG _oDlgPA1 FROM 0,0 TO 100,220 TITLE OemToAnsi(STR0030) PIXEL // "Seleciona Envelopes"
		
				@ 05,10 TO 25,100 OF _oDlgPA1 PIXEL
				@ 12,15 SAY OemToAnsi(STR0010) SIZE LEN(STR0010)*3,07 OF _oDlgPA1 PIXEL // "Envelope :"
				@ 10,45 MSGET _cEnvelope F3 "PA1" PICTURE "@K 9999999999" SIZE 50,07 OF _oDlgPA1 PIXEL                             
		
				DEFINE SBUTTON FROM 035,035 TYPE 1 ENABLE OF _oDlgPA1 ACTION (_lValid:=.T.,_oDlgPA1:End())
				DEFINE SBUTTON FROM 035,070 TYPE 2 ENABLE OF _oDlgPA1 ACTION (_lValid:=.F.,_oDlgPA1:End())

				ACTIVATE MSDIALOG _oDlgPA1 CENTERED                                                        
            Else
            	_cEnvelope := ALLTRIM(SUBSTR(_cCod,2,LEN(_cCod)))
			EndIf

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Verifica se tem envelope duplicado ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If _lValid                  
				_cEnvelope := STRZERO(VAL(_cEnvelope),10)
				_lValid := KVEnvDup(@_cEnvelope,@_cCliente,@_cLoja)
			EndIf	
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Se encontrou o envelope , mostra os dados do mesmo ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If _lValid
			    _cCliente  := PA1->PA1_CODCLI
			    _cLoja     := PA1->PA1_LOJA
				_cNome     := PA1->PA1_NOMCLI
				_cTel      := PA1->PA1_TELCLI
				_cStatus   := Status(PA1->PA1_FLGSTA)
				_dData     := PA1->PA1_DTAINC
				_nTotal    := VerTot(@_cEnvelope,@_cCliente,@_cLoja)
				
				PrecEnv(@_cCod,@_cEnvelope,@_cCliente,@_cLoja,@_dData,@_cNome,@_cTel,@_cStatus,@_nTotal)				
				
			Else
				MsgAlert(STR0031+_cEnvelope) //,STR0000) //"Nao existe o envelope : " ###  "Atencao!"
			EndIF
			
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Procura os dados e precos do produto ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Else	
		
			DbSelectArea("SB1")
			DbSetOrder(1)
			If !MsSeek(xFilial("SB1")+_cCod)
				DbSelectArea("SLK")
				DbSetOrder(1)
				If !MsSeek(xFilial("SLK")+_cCod)
					MsgAlert(STR0032+_cCod) //,STR0000) //"Nao existe o produto : "  ### "Atencao!"
					_lValid := .F.
				Else                                 
					_cCod := SLK->LK_CODIGO
				
					DbSelectArea("SB1")
					DbSetOrder(1)
					MsSeek(xFilial("SB1")+_cCod)
				EndIf
			EndIf
			
			If Found()
				_cDesc := SB1->B1_DESC
				_nDesc := IIF(SB1->B1_PERMPRO<>"S",0.00,;
								IIF(EMPTY(SB1->B1_DESCMAX),99.99,SB1->B1_DESCMAX))
								
				_aTabelas := {}
				DbSelectArea("SB0")
				DbSetOrder(1)
				MsSeek(xFilial("SB0")+_cCod)
				
				For _nAux := 1 TO 9
					AADD(_aTabelas,FieldGet(FieldPos("B0_PRV"+STR(_nAux,1))))
				Next _nAux	                           
				
				PrecProd(@_cCod,@_cDesc,@_nDesc,@_aTabelas)
			EndIf
			
		EndIf

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Restaurando as areas utilizadas ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DbSelectArea("PA1")
		RestArea(_aPA1Area)
		DbSelectArea("SB0")
		RestArea(_aSB0Area)
		RestArea(_aOldArea)

Return(.F.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KVEnvDup บ Autor ณ Fabio Fongaro      บ Data ณ  16/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica se existem envelopes com o mesmo numero e         บฑฑ
ฑฑบ          ณ permite escolher qual o envelope selecionar.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KVEnvDup(_cEnvelope,_cCliente,_cLoja)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณDeclara as variavies ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Local _oDlgVEnv , _oArray
		
		Local _aEnvelope := {}
		Local _nOpc      := 0  
		Local _lRet      := .T.
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAjusta Variaveisณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		_cEnvelope := IIF(_cEnvelope==nil 	.OR. Empty(_cEnvelope)	,PA1->PA1_ENVELO	,_cEnvelope)
		_cCliente  := IIF(_cCliente==nil 	.OR. Empty(_cCliente)	,PA1->PA1_CODCLI	,_cCliente)
		_cLoja     := IIF(_cLoja==nil 		.OR. Empty(_cLoja)		,PA1->PA1_LOJA		,_cLoja)

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se existem outros envelopes com mesmo numeroณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DbSelectArea("PA1")
		DbSetOrder(1) // Filial + Envelope + Cliente + Loja
		_lRet := MsSeek(xFilial("PA1")+_cEnvelope)
		
		If _lRet 
			While !Eof() .AND. PA1->(PA1_FILIAL+PA1_ENVELO) == xFilial("PA1")+_cEnvelope
					AADD(_aEnvelope,{PA1->PA1_ENVELO,PA1->PA1_CODCLI,PA1->PA1_LOJA,;
									 PA1->PA1_NOMCLI,PA1->PA1_TELCLI,PA1->PA1_DTAINC})
					DbSkip()
			End
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSe existir, exibe tela para escolha do envelope desejadoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If LEN(_aEnvelope) > 1
			DEFINE MSDIALOG _oDlgVEnv FROM 0,0 TO 190,600 TITLE OemToAnsi(STR0040) PIXEL     
			
			@ 05,05 TO 075,295 OF _oDlgVEnv PIXEL
			@ 10,10 LISTBOX _oArray FIELDS HEADER 	OemToAnsi(STR0033),OemToAnsi(STR0034),OemToAnsi(STR0035),;
													OemToAnsi(STR0036),OemToAnsi(STR0037),OemToAnsi(STR0038) ;
													SIZE 280,060 OF _oDlgVEnv PIXEL
			_oArray:SetArray(_aEnvelope)
			_oArray:bLine := { || _aEnvelope[_oArray:nAt] }
			_oArray:bLDblClick := { || _nOpc:=_oArray:nAt,_oDlgVEnv:End() }

			DEFINE SBUTTON FROM 080,260 TYPE 1 ENABLE OF _oDlgVEnv ACTION (_nOpc:=_oArray:nAt,_oDlgVEnv:End())
	
			ACTIVATE MSDIALOG _oDlgVEnv CENTERED
		
			If _nOpc > 0
				_cEnvelope := _aEnvelope[_nOpc][1]
				_cCliente  := _aEnvelope[_nOpc][2]
				_cLoja     := _aEnvelope[_nOpc][3]
			EndIf
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณPosiciona o envelope no registro determinado e devolveณ
		//ณa ordem anterior                                      ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DbSelectArea("PA1")
		DbSetOrder(1)
		MsSeek(xFilial("PA1")+_cEnvelope+_cCliente+_cLoja)
RETURN _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVerTot    บ Autor ณ Ronaldo            บ Data ณ  16/10/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Rotina para montar o total do envelope					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function VerTot(_cEnvelope,_cCliente,_cLoja)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Declaracao de Variaveis                                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Local _aArea := GetArea()
		Local _nTot  := 0

		DbSelectArea("PA2")
		DbSetOrder(1)
		If MsSeek(xFilial("PA2")+_cEnvelope+_cCliente+_cLoja)
			While 	!PA2->(Eof()) .AND.;
					 PA2->(PA2_FILIAL+PA2_ENVELO+PA2_CLIENT+PA2_LOJA) == xFilial("PA2")+_cEnvelope+_cCliente+_cLoja 
		
				_nTot += (PA2->PA2_VRUNIT * PA2->PA2_QUANT)
				PA2->(DbSkip())
			End
		EndIf

		RestArea(_aArea)
Return(_nTot)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCancCupom บAutor  ณFabio Fongaro       บ Data ณ  06/20/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina para exclusao do ultimo cupom fiscal emitido        บฑฑ
ฑฑบ          ณ Funcionar apenas na Venda Balcao, pois na Venda Rapida     บฑฑ
ฑฑบ          ณ o conceito ja existe                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CancCupom()
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Declaracao de Variaveis                                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Local _aArea  := GetArea()
		Local _cDOC   := ""			// Guarda o valor do ultimo cupom fiscal
		Local _cSerie := ""			// Guarda o valor da ultima seria do cupom fiscal
		Local _nReg   := 0			// Guarda o valor do registro
		Local _cNum   := ""			// Guarda o numero do orcamento vinculado
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica se ้ Venda Balcao ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If Alltrim(Upper(FunName())) # "LOJA010"
			MsgAlert(OemToAnsi(STR0052)) // "Esta opcao somente deve ser utilizada na Venda Balcao. Na Venda Rapida, utilize o botao apropriado")

		Else
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Procura a ultima venda realizada pelo PDV ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			#IFNDEF TOP
				DbSelectArea("SL1")
				DbSetOrder(8) // Filial + PDV + DOC
				MsSeek(xFilial("SL1")+SLG->LG_PDV)
				While !EOF() .AND. SL1->(L1_FILIAL+L1_PDV) == xFilial("SL1")+SLG->LG_PDV
				
						//Procura o maior documento
						If SL1->L1_NUM > _cDoc .AND. SL1->L1_SERIE == SLG->LG_SERIE
					    	_cDOC   := SL1->L1_DOC
					    	_cSerie := SL1->L1_SERIE
					    	_cNum   := SL1->L1_NUM
					    	_nReg   := RecNo()
					 	EndIf
				    	DbSkip()
				End        
				DbSetOrder(1) // Filial + PDV + Doc
				DbGoto(_nReg)
			#ELSE
				_cQuery := "SELECT MAX(SL1.L1_DOC) as T_DOC, MAX(SL1.L1_SERIE) as T_SERIE, MAX(SL1.L1_NUM) as T_NUM"
				_cQuery += "	FROM "+RetSqlName("SL1")+" SL1"
				_cQuery += "	WHERE 	SL1.D_E_L_E_T_ <> '*' AND"
				_cQuery += "			SL1.L1_FILIAL = '" + xFilial("SL1")	+ "' AND"
				_cQuery += "			SL1.L1_PDV	  = '" + SLG->LG_PDV 	+ "' AND"
				_cQuery += "			SL1.L1_SERIE  = '" + SLG->LG_SERIE 	+ "'"    
				TCQUERY _cQuery NEW ALIAS "DOC"
				DOC->(DbGoTop())
				_cDoc   := DOC->T_DOC
				_cSerie := DOC->T_SERIE
				_cNum   := DOC->T_NUM
				DOC->(DbCloseArea())
				DbSelectArea("SL1")
				DbSetOrder(8) // Filial + PDV + Doc
				MsSeek(xFilial("SL1")+SLG->LG_PDV+_cDoc)
				_nReg := RecNo()
				DbSetOrder(1) // Filial + Num
			#ENDIF
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Chama a rotina para exclusao do cupom fiscal ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			Lj140Exc("SL1",,2)

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Obs: A rotina Lj140Exc do padrao, jแ deve chamar o pontoณ
			//ณde entrada KEXF680.PRW, que o proprio KRMS tem          ณ
			//ณpara cancelar o CUPOM FISCAL e retornar o status do      ณ
			//ณenvelope - Verificar                                     ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Retorna a posicao da area habilitada ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		RestArea(_aArea)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBxCtaCorr บAutor  ณ Fabio Fongaro      บ Data ณ  06/20/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function BxCtaCorr()
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Declaracao de Variaveis                                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Local _oDlgBx
		
		Local _aArea    := GetArea()         // Area Atual
		Local _aAreaSE1 := SE1->(GetArea())  // Guarda o posicionamento atual do SE1
		Local _aOldKey  := {}                // Controle atual das funcoes de atalho
		
		Local _nOldKey  := 0                // Controle atual das funcoes de atalho

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Declaracao de Variaveis Publicas ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Public cTipoI := "" // para evitar erro na tela de baixa do KEXA020B
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Guarda as teclas de funcao utilizadas ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		For _nOldKey := VK_F4 TO VK_F12
			AADD(_aOldKey,{_nOldKey,SetKey(_nOldKey)})
		Next _nOldKey                         
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Posiciona no primeiro registro do SE1 que sejaณ
		//ณ um titulo de conta corrente                   ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If PosicBxCta()
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Atribui as funcoes para teclas de atalho ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			SetKey(VK_F4,{|| If(PosicBxCta(),KEXA171("SE1",SE1->(RecNo()),2),"") }) 
			SetKey(VK_F5,{|| If(PosicBxCta(),KEXA171("SE1",SE1->(RecNo()),3),"") })
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Criacao da Interface ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			DEFINE MSDIALOG _oDlgBx FROM 000,000 TO 120,280 TITLE OemToAnsi(STR0053) PIXEL  // "Baixa de Conta Corrente" 
			
			@ 005,005 TO 040,135 OF _oDlgBx PIXEL
			
			@ 015,015 BUTTON "[F4] "+OemToAnsi(STR0054) SIZE 50,18 OF _oDlgBx PIXEL ACTION If(PosicBxCta(),KEXA171("SE1",SE1->(RecNo()),2),"") // "&Baixar"   
			@ 015,075 BUTTON "[F5] "+OemToAnsi(STR0055) SIZE 50,18 OF _oDlgBx PIXEL ACTION If(PosicBxCta(),KEXA171("SE1",SE1->(RecNo()),3),"") // "&Cancelar" 
		
			DEFINE SBUTTON FROM 045,090 TYPE 1 ENABLE OF _oDlgBx ACTION _oDlgBx:End()
		
			ACTIVATE MSDIALOG _oDlgBx CENTERED
		EndIf
			
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Retorna as teclas de funcao ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		AEVAL(_aOldKey,{|_aOld| SetKey(_aOld[1],_aOld[2]) })

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Retorna a posicao da area habilitada ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DbSelectArea("SE1")
		RestArea(_aAreaSE1)
		RestArea(_aArea)
Return  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPosicBxCtaบAutor  ณFabio Fongaro       บ Data ณ  06/21/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Posiciona o SE1 no primeiro titulo de conta corrente       บฑฑ
ฑฑฬออออออออออุอออออออออออออออหออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlteracao ณ89710 - Danilo บ Quanto trabalho com TOP, realiza a pesquisaบฑฑ
ฑฑบ          ณ               บ no SE1 por Query.                          บฑฑ
ฑฑบAlteracao ณ93354 - Danilo บ Retirado o "*" na Query, e informado campo บฑฑ
ฑฑบ          ณ               บ a campo a ser consulta. Isto eh devido que บฑฑ
ฑฑบ			 ณ				 บ em Oracle, se informar "*, CAMPO", retorna บฑฑ
ฑฑบ			 ณ				 บ ERROR.LOG								  บฑฑ
ฑฑฬออออออออออุอออออออออออออออสออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PosicBxCta()
Local _lResp 	:= .F.      //Retorna se existe Conta Corrente no SE1
Local cAliasNew := "SE1TRB" //Alias temporario
Local cQuery   	:= ""		//Variavel para uso de Query no AdvPl
Local aStruSE1  := {} 		//Array com a estrutura do SE1
Local nX 					//Variavel de controle de For
		
#IFDEF TOP

	If TcSrvType() <> "AS/400"

		aStruSE1  := SE1->(dbStruct())		    
		
		cQuery := "SELECT E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_NATUREZ, "
		cQuery += "E1_PORTADO, E1_AGEDEP, E1_CLIENTE, E1_LOJA, E1_NOMCLI, "
		cQuery += "E1_EMISSAO, E1_VENCTO, E1_VENCREA, E1_VALOR, E1_IRRF, "
		cQuery += "E1_ISS, E1_BAIXA, E1_EMIS1, E1_MOVIMEN, E1_SALDO, E1_VEND1, E1_VEND2, "
		cQuery += "E1_COMIS1, E1_COMIS2, E1_DESCONT, E1_MULTA, E1_JUROS, E1_CORREC, "
		cQuery += "E1_VALLIQ, E1_VENCORI, E1_CONTA, E1_VALJUR, E1_PORCJUR, E1_MOEDA, "
		cQuery += "E1_BASCOM1, E1_FATURA, E1_OK, E1_OCORREN, E1_VLCRUZ, E1_NUMNOTA, "
		cQuery += "E1_SERIE, E1_STATUS, E1_FLUXO, E1_VLRREAL, E1_FILORIG, E1_ENVELO, "
		cQuery += "E1_TXMOEDA, E1_CORRENT, SE1.D_E_L_E_T_, SE1.R_E_C_N_O_"
		cQuery += " FROM "
		cQuery += RetSqlName("SE1") + " SE1 "
		cQuery += " WHERE "
		cQuery += " SE1.D_E_L_E_T_ <> '*' AND "
		cQuery += "E1_FILIAL = '"  + xFilial( "SE1" ) + "' AND "
		cQuery += "E1_CORRENT = 'S'"    
	
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasNew,.F.,.T.)

		For nX := 1 To Len(aStruSE1)
			If aStruSE1[nX,2]<>"C"
				TcSetField(cAliasNew,aStruSE1[nX,1],aStruSE1[nX,2],aStruSE1[nX,3],aStruSE1[nX,4])
			EndIf
		Next nX
	
		dbSelectArea(cAliasNew)
		If !Eof()
			_lResp := .T.
		EndIf
	
		DbCloseArea()
		cQuery := ""
	
	Else
	
		DbSelectArea("SE1")
		DbOrderNickName("KEXSE14") // Filial + Corrente + Num
		_lResp := MsSeek(xFilial("SE1")+"S")
		
	EndIf
		
#ELSE		

	DbSelectArea("SE1")
	DbOrderNickName("KEXSE14") // Filial + Corrente + Num
	_lResp := MsSeek(xFilial("SE1")+"S")
			
#ENDIF
			
If !_lResp
	MsgAlert(OemToAnsi(STR0062)) // "Nao existem titulos do tipo Conta Corrente"
EndIf
		
Return _lResp

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReutCort  บ Autor ณ Fabio Fongaro      บ Data ณ  23/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Permite executar a opcao reutilizacao/cortesia             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function ReutCort()   
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Declaracao de Variaveis                                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Local _oDlgReut
		
		Local _aArea      := GetArea()
		Local _aOldKey    := {}
	
		Local _nOldKey    := 0

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Definicao de variaveis publicas e privadas ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Private lNovo

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Guarda as teclas de funcao utilizadas ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		For _nOldKey := VK_F4 TO VK_F12
			AADD(_aOldKey,{_nOldKey,SetKey(_nOldKey)})
		Next _nOldKey             
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Atribui as funcoes para teclas de atalho ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		SetKey(VK_F4,{|| KEXA400("R")}) 
		SetKey(VK_F5,{|| KEXA400("P")})
		SetKey(VK_F6,{|| KEXA400("B")})
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Criacao da Interface ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DEFINE MSDIALOG _oDlgReut FROM 000,000 TO 120,460 TITLE OemToAnsi(STR0066) PIXEL // "Reutilizacao / Cortesia"
		
		@ 005,005 TO 040,225 OF _oDlgReut PIXEL
		
		@ 015,015 BUTTON "[F4] "+OemToAnsi(STR0067) SIZE 60,18 OF _oDlgReut PIXEL ACTION KEXA400("R") // "Reutilizacao"
		@ 015,085 BUTTON "[F5] "+OemToAnsi(STR0068) SIZE 60,18 OF _oDlgReut PIXEL ACTION KEXA400("P") // "Producao"
		@ 015,155 BUTTON "[F6] "+OemToAnsi(STR0069) SIZE 60,18 OF _oDlgReut PIXEL ACTION KEXA400("B") // "Baixa/Cortesia"
	
		DEFINE SBUTTON FROM 045,185 TYPE 1 ENABLE OF _oDlgReut ACTION _oDlgReut:End()
	
		ACTIVATE MSDIALOG _oDlgReut CENTERED
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Retorna as teclas de funcao ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		AEVAL(_aOldKey,{|_aOld| SetKey(_aOld[1],_aOld[2]) })
	
		RestArea(_aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBxTitCaixaบ Autor ณ Fabio Fongaro      บ Data ณ  23/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Permite executar a opcao de baixa de titulos pelo caixa    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function BxTitCaixa()
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Declaracao de Variaveis                                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Local _aArea    := GetArea()         // Area Atual
		Local _aAreaSE1 := SE1->(GetArea())  // Guarda o posicionamento atual do SE1

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Declaracao de Variaveis Publicas                                    ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Chama a rotina de baixa de titulos no Caixa ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		KEXA172()
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Retorna a posicao da area habilitada ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DbSelectArea("SE1")
		RestArea(_aAreaSE1)
		RestArea(_aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSangria   บAutor  ณ Fabio Fongaro      บ Data ณ  06/20/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Permite efetuar o cancelar a sangria do caixa ativo        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Sangria()
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Declaracao de Variaveis                                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Local _oDlgSang
		
		Local _aArea    := GetArea()         // Area Atual
		Local _aAreaSE5 := SE5->(GetArea())  // Guarda o posicionamento atual do SE5
		Local _aOldKey  := {}                // Controle atual das funcoes de atalho
		
		Local _cCaixa   := xNumCaixa()
		Local _cAgencia := Posicione("SA6",1,xFilial("SA6")+_cCaixa,"A6_AGENCIA")
		Local _cForma   := CriaVar("X5_CHAVE")
		Local _cMotivo  := CriaVar("X5_CHAVE")
		
		Local _nOldKey  := 0                // Controle atual das funcoes de atalho

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Declaracao de Variaveis Publicas ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Private cCan       := "C"
		
		Private cCaixa     := CriaVar("A6_COD")
		Private cNomeCaixa := CriaVar("A6_NOME")
		Private cNomeNum   := CriaVar("X5_CHAVE")
		Private cNomeNum   := CriaVar("X5_DESCRI")
		Private cCodMot    := CriaVar("X5_CHAVE")
		Private cNomeMot   := CriaVar("X5_DESCRI")
		Private dDataSang  := dDataBase

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Guarda as teclas de funcao utilizadas ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		For _nOldKey := VK_F4 TO VK_F12
			AADD(_aOldKey,{_nOldKey,SetKey(_nOldKey)})
		Next _nOldKey                         
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Atribui as funcoes para teclas de atalho ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		SetKey(VK_F4,{|| Kx261Sang(0,.T.,_cCaixa,_cAgencia,,,_cForma,,_cMotivo,,dDatabase) })
		SetKey(VK_F5,{|| CancSangria() })

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Criacao da Interface ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DEFINE MSDIALOG _oDlgSang FROM 000,000 TO 120,280 TITLE OemToAnsi("Sangria do Caixa") PIXEL
			
		@ 005,005 TO 040,135 OF _oDlgSang PIXEL
			
		@ 015,015 BUTTON "[F4] "+OemToAnsi("Sangria") SIZE 50,18 OF _oDlgSang PIXEL ACTION Kx261Sang(0,.T.,_cCaixa,_cAgencia,,,_cForma,,_cMotivo,,dDatabase)
		@ 015,075 BUTTON "[F5] "+OemToAnsi("Estorna") SIZE 50,18 OF _oDlgSang PIXEL ACTION CancSangria()
		
		DEFINE SBUTTON FROM 045,090 TYPE 1 ENABLE OF _oDlgSang ACTION _oDlgSang:End()
		
		ACTIVATE MSDIALOG _oDlgSang CENTERED
			
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Retorna as teclas de funcao ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		AEVAL(_aOldKey,{|_aOld| SetKey(_aOld[1],_aOld[2]) })

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Retorna a posicao da area habilitada ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DbSelectArea("SE5")
		RestArea(_aAreaSE5)
		RestArea(_aArea)
Return  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCancSangriaบAutor ณFabio Fongaro       บ Data ณ  06/24/05   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua o estorno de uma sangria realizada no dia           บฑฑ
ฑฑบ          ณ para o caixa ativo                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CancSangria()
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Declaracao de Variaveis                                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Local _oDlgCanc , _oArray
		
		Local _aSangria   := {}
		Local _aRecNo     := {}   
		Local _aAux       := {}
		
		Local _cCaixa     := xNumCaixa()
		Local _cNatureza  := "SANGRIA/RENDICION"
		Local _cNumerario := ""
		
		Local _nOpc       := 0
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Procura as sangrias realizadas no dia ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DbSelectArea("SE5")
		DbSetOrder(1) // Filial + Data + Banco + Agencia + Conta + NumCheque
		MsSeek(xFilial("SE5")+DTOS(dDataBase)+_cCaixa)
		While !EOF() .AND. SE5->E5_FILIAL==xFilial("SE5") .AND. SE5->E5_DATA==dDataBase .AND. SE5->E5_BANCO==_cCaixa 
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Nao considerar movimentos ja cancelados       ณ
				//ณ Nao considerar movimentos que nao sao sangria ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If SE5->E5_SITUACA == "C" .OR. SE5->E5_TIPODOC <> "SG" .OR. !(ALLTRIM(SE5->E5_NATUREZ)$_cNatureza)
				   DbSkip()
				   Loop
				EndIf
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Armazena informacoes na Matriz ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				_aAux := {}
				
				AADD(_aRecNo	,RecNo())
				AADD(_aAux		,SE5->E5_DATA)
				AADD(_aAux		,TRANSFORM(SE5->E5_VALOR,PesqPict("SE5","E5_VALOR")))
				AADD(_aAux		,SE5->E5_BANCO)
				AADD(_aAux		,SE5->E5_AGENCIA)
				AADD(_aAux		,Posicione("SA6",1,xFilial("SA6")+SE5->E5_BANCO+SE5->E5_AGENCIA,"A6_NOME") )
				
				_cNumerario		:= IIf(cPaisLoc=="BRA",SE5->E5_MOEDA,SE5->E5_TIPO)

				DbSelectArea("SX5")
				MsSeek(xFilial("SX5")+"24"+_cNumerario)
				AADD(_aAux		,X5Descri())
				MsSeek(xFilial("SX5")+"K2"+SE5->E5_MOTSANG)
				AADD(_aAux		,X5Descri())

				DbSelectArea("SE5")
				AADD(_aSangria,_aAux)
				
				DbSkip()
		End
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica se tem registros para estorna ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If Len(_aSangria) > 0
			DEFINE MSDIALOG _oDlgCanc FROM 0,0 TO 190,600 TITLE OemToAnsi(STR0071) PIXEL // "Sangrias realizadas"
			
			@ 05,05 TO 075,295 OF _oDlgCanc PIXEL
			@ 10,10 LISTBOX _oArray FIELDS HEADER "Data","Valor","Caixa","Agencia","Nome","Numerario","Motivo" SIZE 280,060 OF _oDlgCanc PIXEL
			_oArray:SetArray(_aSangria)
			_oArray:bLine := { || _aSangria[_oArray:nAt] }
			_oArray:bLDblClick := { || _nOpc:=_oArray:nAt,EstornaSang(_nOpc,_aRecNo),_oDlgCanc:End() }

			DEFINE SBUTTON FROM 080,220 TYPE 1 ENABLE OF _oDlgCanc ACTION (_nOpc:=_oArray:nAt,EstornaSang(_nOpc,_aRecNo),_oDlgCanc:End())
			DEFINE SBUTTON FROM 080,260 TYPE 2 ENABLE OF _oDlgCanc ACTION (_nOpc:=0,_oDlgCanc:End())
	
			ACTIVATE MSDIALOG _oDlgCanc CENTERED
		Else
			MsgAlert(OemToAnsi(STR0070)) // "Nao existem sangrias registradas para este caixa no dia de hoje"
		EndIf
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEstornaSangบAutor ณ Fabio Fongaro      บ Data ณ  06/27/05   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Posiciona no registro do SE5 para ser excluido             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function EstornaSang(_nOpc,_aRecNo)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Chama a funcao de cancelamento de sangriaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DbSelectArea("SE5")
		DbGoTo(_aRecNo[_nOpc])
		Kx261Can("SE5",RecNo(),4)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKProcName บAutor  ณ Fabio Fongaro      บ Data ณ  06/21/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se determina funcao foi utilizada dentro          บฑฑ
ฑฑบ          ณ do processo ou nao                                         บฑฑ
ฑฑบ          ณ   _cFunc => Nome da funcao procurada                       บฑฑ
ฑฑบ          ณ   _cTipo => "E" verifica se .T. foi chamada ou .F. nao     บฑฑ
ฑฑบ          ณ             (valor padrao)                                 บฑฑ
ฑฑบ          ณ             "N" informa o numero do procname()             บฑฑ
ฑฑบ          ณ             "L" informa da rotina procurada onde a funcao  บฑฑ
ฑฑบ          ณ             chamou o processo atual                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KProcName(_cFunc,_cTipo)
		Local _lRet      := .F.
		Local _cMaster   := "SIGALOJA,SIGAADV"
		Local _cProcName := ""
		Local _nCheck    := 0                              
		Local _nProcLine := 0
		Local _uResp     := nil
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Ajusta variavel _cTipo ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		_cTipo := IIf(Empty(_cTipo) .OR. _cTipo==nil,"E",_cTipo)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica dentro do procname se a funcao procurada ณ
		//ณ foi chamada                                       ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If !Empty(_cFunc) .AND. _cFunc <> nil
		
			_cFunc := ALLTRIM(UPPER(_cFunc))
					
			For _nCheck := 0 TO 100
				_cProcName := ALLTRIM(UPPER(ProcName(_nCheck)))
				_nProcLine := ProcLine(_nCheck)
			
				// Se for a funcao SIGALOJA, e porque ja nao tem mais outras funcoes
				If _cProcName $ _cMaster     
				   Exit
				EndIf
				
				If _cProcName $ _cFunc
					_lRet := .T.
					Exit
				EndIf   
			Next _nCheck
		EndIf   
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Determina o retorno da funcao ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If _cTipo == "E"
			_uResp := _lRet
		ElseIf _cTipo == "N"
			_uResp := _nCheck
		ElseIf _cTipo == "L"
			_uResp := _nProcLine
		EndIf
Return _uResp		
