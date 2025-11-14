#Include "Kexa211.ch"
#Include "FiveWin.ch"    
#Include "Font.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ KEXA211	³ Autor ³ Almeida               ³ Data ³ 15/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Transferencia de dados entre filiais-(Manutencao)          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ KEXA211(void)										            	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta a Tela para definir o Processamento                  ³±±
±±³    		 ³ Processamento efetuado pelo Kexa210.prw                    ³±±
±±³    		 ³ Diferenca basica e que foi acrescentado um novo parametro  ³±±
±±³    		 ³ na funcao Regua210(obj,obj,matriz) este parametro  e  uma  ³±±
±±³    		 ³ com as seguintes caracteristicas:                          ³±±
±±³    		 ³                                                            ³±±
±±³    		 ³ aMatriz[1][1] - Da Filial                                  ³±±
±±³    		 ³ aMatriz[1][2] - Para a Filial                              ³±±
±±³    		 ³ aMatriz[1][3] - Considerar Registro da Filial              ³±±
±±³    		 ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function KEXA211()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis 											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nOpca 	:= 0
Private oFont, oDlgRegua, oDlgTrans
Private oButton1,oButton2,oButton3
Private nX

Private oFilOri,oFilDes,oConsid
Private _CFILORI  := SPACE(2)
Private _CFILDES  := SPACE(2)
Private lConsid  := .F.
Private aMatriz  :={} 
Private oAllAcesso
Private lAllAcesso:=.F.
Private lMV_GRAVA:= GetNewPar("MV_KOCHECK",.F.) // Este parametro habilita as novas funcionalidades
Private lLibera  :=.f.                  // da versao 6.09 
Private aCheck   :={}
Private cExport  :="" 
Private cVariavel:="" 
Private nCHECKBOX:= 52                  // Esta variavel contem o total de CHECKBOX que estao na
                                         // Tela.
Private oVariavel
Private oCheck1 ,oCheck2 ,oCheck3 ,oCheck4 ,oCheck5 ,oCheck6 ,oCheck7 ,oCheck8
Private oCheck9 ,oCheck10,oCheck11,oCheck12,oCheck13,oCheck14,oCheck15,oCheck16
Private oCheck17,oCheck18,oCheck19,oCheck20,oCheck21,oCheck22,oCheck23,oCheck24
Private oCheck25,oCheck26,oCheck27,oCheck28,oCheck29,oCheck30,oCheck31,oCheck32
Private oCheck33,oCheck34,oCheck35,oCheck36,oCheck37,oCheck38,oCheck39,oCheck40
Private oCheck41,oCheck42,oCheck43,oCheck44,oCheck45,oCheck46,oCheck47,oCheck48
Private oCheck49,oCheck50,oCheck51,oCheck52

Private lCheck1  := .F.,lCheck2	 := .F.,lCheck3  := .F.,lCheck4	:= .F.,lCheck5  := .F.
Private lCheck6  := .F.,lCheck7	 := .F.,lCheck8  := .F.,lCheck9	:= .F.,lCheck10 := .F.
Private lCheck11 := .F.,lCheck12 := .F.,lCheck13 := .F.,lCheck14 := .F.,lCheck15 := .F.
Private lCheck16 := .F.,lCheck17 := .F.,lCheck18 := .F.,lCheck19 := .F.,lCheck20 := .F.
Private lCheck21 := .F.,lCheck22 := .F.,lCheck23 := .F.,lCheck24 := .F.,lCheck25 := .F.
Private lCheck26 := .F.,lCheck27 := .F.,lCheck28 := .F.,lCheck29 := .F.,lCheck30 := .F.
Private lCheck31 := .F.,lCheck32 := .F.,lCheck33 := .F.,lCheck34 := .F.,lCheck35 := .F.
Private lCheck36 := .F.,lCheck37 := .F.,lCheck38 := .F.,lCheck39 := .F.,lCheck40 := .F.
Private lCheck41 := .F.,lCheck42 := .F.,lCheck43 := .F.,lCheck44 := .F.,lCheck45 := .F.
Private lCheck46 := .F.,lCheck47 := .F.,lCheck48 := .F.,lCheck49 := .F.,lCheck50 := .F.
Private lCheck51 := .F.,lCheck52 := .F.

lCheck44 := IIF(CPAISLOC == "BRA",.F.,lCheck44)

Private nFile	:= 0,		nMeter :=0,		nOpcoes:=0
Private lAbort := .T.
Private oMeter			
Private cDiret	:= OemToAnsi(STR0045) // "\ENVIAR\"
Private nTipoExp

Private dDataIni := dDataFim := MsDate()
Private cSufixo:=SM0->M0_CODIGO+SM0->M0_CODFIL+StrZero(Day(dDataBase),2,0)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis para montagem da Regua de Processamento - 26/12/95 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nTotRegs
Private cArq,cAlias,cIndex,cAlias1
Private _cCtrlFid := Upper(Alltrim(GetNewPar("MV_FIDLJMT","L")))  //Controle da Fidelidade pela Loja ou Matriz
Private _cMatriz  := KMatriz(.T.)  //verifica se esta Loja e a Matriz
Private _lImpPreco:= .F.
Private _lImpProd := .F.
Private _lImpGrup := .F.

//Se nao existir o parametro sai do programa
If _cMatriz == "2"
	Return
EndIf

MontaDir(OemToAnsi(STR0046))	// "\ENVIAR"
/*
if lMV_GRAVA	
	
	For nX:= 1 to nCHECKBOX
		aadd(aCheck,.F.)
	Next nX
	
	DbselectArea("PE3")
	Dbsetorder(1)
	IF DBSEEK(xFilial("PE3"))
		// Le os arquivos Exportados
		nArquivos := LEN(alltrim(PE3->PE3_EXPORT))
		cArquivos := alltrim(PE3->PE3_EXPORT)
		FOR nI = 0 TO nArquivos-1 STEP 3
			cArquivo:=substr(cArquivos,nI+1,3)
			cVariavel:="lCheck"+alltrim(str(val(cArquivo)))
			
			// Acertou o checks da tela
			&(cVariavel) := .T.
			// Acertou a matriz com as informacoes
			aCheck[val(cArquivo)]:=.T.
			
		Next
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define a situacao atual do parametro na tela                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX:= 1 to nCHECKBOX
		If !aCheck[nX]
			lAllAcesso:=.F.
			Exit
		endif
	Next
	
Endif
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tela Principal                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//"Envio de Arquivos entre Filial/Matriz"
DEFINE MSDIALOG oDlgTrans FROM 1,20 TO 500,800 TITLE OemToAnsi(STR0072) PIXEL OF oMainWnd
DEFINE FONT oFont NAME "Ms Sans Serif" BOLD

@ 7, 130 TO 235, 385 LABEL STR0010 OF oDlgTrans 	PIXEL   // Arquivos
@ 7,   4 TO 107, 121 LABEL STR0011 OF oDlgTrans  	PIXEL   // Objetivo do Programa

@  15, 132 CHECKBOX oCheck1  VAR lCheck1  PROMPT OemToAnsi(STR0012) SIZE 80,10  OF oDlgTrans PIXEL  // Produtos
@  27, 132 CHECKBOX oCheck2  VAR lCheck2  PROMPT OemToAnsi(STR0013) SIZE 80,10  OF oDlgTrans PIXEL  // Clientes
@  39, 132 CHECKBOX oCheck3  VAR lCheck3  PROMPT OemToAnsi(STR0014) SIZE 80,10  OF oDlgTrans PIXEL  // Fornecedores
@  51, 132 CHECKBOX oCheck4  VAR lCheck4  PROMPT OemToAnsi(STR0015) SIZE 80,10  OF oDlgTrans PIXEL  // Contas a Pagar
@  63, 132 CHECKBOX oCheck5  VAR lCheck5  PROMPT OemToAnsi(STR0016) SIZE 80,10  OF oDlgTrans PIXEL  // Contas a Receber
@  75, 132 CHECKBOX oCheck6  VAR lCheck6  PROMPT OemToAnsi(STR0017) SIZE 80,10  OF oDlgTrans PIXEL  // Cadastro de Cheques
@  87, 132 CHECKBOX oCheck7  VAR lCheck7  PROMPT OemToAnsi(STR0018) SIZE 80,10  OF oDlgTrans PIXEL // Compras
@  99, 132 CHECKBOX oCheck8  VAR lCheck8  PROMPT OemToAnsi(STR0019) SIZE 80,10  OF oDlgTrans PIXEL // Vendas
@ 111, 132 CHECKBOX oCheck9  VAR lCheck9  PROMPT OemToAnsi(STR0020) SIZE 80,10  OF oDlgTrans PIXEL  // Movimenta‡oes Banc ria
@ 123, 132 CHECKBOX oCheck10 VAR lCheck10 PROMPT OemToAnsi(STR0021) SIZE 80,10  OF oDlgTrans PIXEL  // Comiss”es de Vendas
@ 135, 132 CHECKBOX oCheck11 VAR lCheck11 PROMPT OemToAnsi(STR0022) SIZE 80,10  OF oDlgTrans PIXEL // Movimentac”es Internas
@ 147, 132 CHECKBOX oCheck12 VAR lCheck12 PROMPT OemToAnsi(STR0038) SIZE 80,10  OF oDlgTrans PIXEL  // Estrutura dos Produtos
@ 159, 132 CHECKBOX oCheck13 VAR lCheck13 PROMPT OemToAnsi(STR0039) SIZE 80,10  OF oDlgTrans PIXEL  // Envelopes
@ 171, 132 CHECKBOX oCheck14 VAR lCheck14 PROMPT OemToAnsi(STR0040) SIZE 80,10  OF oDlgTrans PIXEL  // Guias para Terceiros
@ 183, 132 CHECKBOX oCheck42 VAR lCheck42 PROMPT OemToAnsi(STR0078) SIZE 80,10  OF oDlgtrans PIXEL  // Tipo de Movimento
@ 195, 132 CHECKBOX oCheck46 VAR lCheck46 PROMPT OemToAnsi(STR0103) SIZE 80,10  OF oDlgTrans PIXEL  // "Cadastros das Metas"
@ 207, 132 CHECKBOX oCheck49 VAR lCheck49 PROMPT OemToAnsi(STR0123) SIZE 80,10  OF oDlgTrans PIXEL  WHEN IIF(cPaisLoc == "BRA",.F.,.T.) // "Recibo"
@ 219, 132 CHECKBOX oCheck52 VAR lCheck52 PROMPT OemToAnsi(STR0126) SIZE 80,10  OF oDlgTrans PIXEL  WHEN IIF(cPaisLoc != "SAL",.F.,.T.) // "Registro Fiscal"	    	    				

@  15, 220 CHECKBOX oCheck15 VAR lCheck15 PROMPT OemToAnsi(STR0041) SIZE 74,10  OF oDlgTrans PIXEL  // Historico de Envelopes
@  27, 220 CHECKBOX oCheck16 VAR lCheck16 PROMPT OemToAnsi(STR0042) SIZE 74,10  OF oDlgTrans PIXEL  // Controle Inventario
@  39, 220 CHECKBOX oCheck17 VAR lCheck17 PROMPT OemToAnsi(STR0043) SIZE 74,10  OF oDlgTrans PIXEL  // Codigo de Barras
@  51, 220 CHECKBOX oCheck18 VAR lCheck18 PROMPT OemToAnsi(STR0044) SIZE 74,10  OF oDlgTrans PIXEL // Saldos Estoque
@  63, 220 CHECKBOX oCheck19 VAR lCheck19 PROMPT OemToAnsi(STR0053) SIZE 74,10  OF oDlgTrans PIXEL  // "Cadastro de Perdas"
@  75, 220 CHECKBOX oCheck20 VAR lCheck20 PROMPT OemToAnsi(STR0054) SIZE 74,10  OF oDlgTrans PIXEL  // "Cadastro de Kits"
@  87, 220 CHECKBOX oCheck21 VAR lCheck21 PROMPT OemToAnsi(STR0055) SIZE 74,10  OF oDlgTrans PIXEL // "Batimento de Caixa"
@  99, 220 CHECKBOX oCheck22 VAR lCheck22 PROMPT OemToAnsi(STR0056) SIZE 74,10  OF oDlgTrans PIXEL  // "Cadastro de Maquinas"
@ 111, 220 CHECKBOX oCheck23 VAR lCheck23 PROMPT OemToAnsi(STR0057) SIZE 74,10  OF oDlgTrans PIXEL // "Contadores do Minilab"
@ 123, 220 CHECKBOX oCheck24 VAR lCheck24 PROMPT OemToAnsi(STR0058) SIZE 74,10  OF oDlgTrans PIXEL  // "Impressao de Envelope"
@ 135, 220 CHECKBOX oCheck25 VAR lCheck25 PROMPT OemToAnsi(STR0059) SIZE 74,10  OF oDlgTrans PIXEL  // "Conversao de Unidade"
@ 147, 220 CHECKBOX oCheck26 VAR lCheck26 PROMPT OemToAnsi(STR0060) SIZE 74,10  OF oDlgTrans PIXEL  // "Grupo de Vendedores"
@ 159, 220 CHECKBOX oCheck27 VAR lCheck27 PROMPT OemToAnsi(STR0061) SIZE 74,10  OF oDlgTrans PIXEL  // "Situacao de Envelope"
@ 171, 220 CHECKBOX oCheck28 VAR lCheck28 PROMPT OemToAnsi(STR0062) SIZE 74,10  OF oDlgTrans PIXEL  // "Especie de Produto"
@ 183, 220 CHECKBOX oCheck43 VAR lCheck43 PROMPT OemToAnsi(STR0079) SIZE 74,10  OF oDlgTrans PIXEL  // Cadastro de Promocoes
@ 195, 220 CHECKBOX oCheck47 VAR lCheck47 PROMPT OemToAnsi(STR0105) SIZE 74,10  OF oDlgTrans PIXEL  // "Modelo NF por programa"
@ 207, 220 CHECKBOX oCheck50 VAR lCheck50 PROMPT OemToAnsi(STR0122) SIZE 74,10  OF oDlgTrans PIXEL  WHEN IIF(cPaisLoc == "BRA",.F.,.T.) // "Ordem de Pago"

@  15, 308 CHECKBOX oCheck29 VAR lCheck29 PROMPT OemToAnsi(STR0063) SIZE 74,10  OF oDlgTrans PIXEL  // "Cadastro de Rotas"
@  27, 308 CHECKBOX oCheck30 VAR lCheck30 PROMPT IIf(cPaisLoc == "SAL",OemToAnsi(STR0125),OemToAnsi(STR0064)) SIZE 74,10  OF oDlgTrans PIXEL  // "Ramo de Atividade"
@  39, 308 CHECKBOX oCheck31 VAR lCheck31 PROMPT OemToAnsi(STR0065) SIZE 74,10  OF oDlgTrans PIXEL  // "Tipo do Filme"
@  51, 308 CHECKBOX oCheck32 VAR lCheck32 PROMPT OemToAnsi(STR0066) SIZE 74,10  OF oDlgTrans PIXEL  // "Marca do Filme"
@  63, 308 CHECKBOX oCheck33 VAR lCheck33 PROMPT OemToAnsi(STR0067) SIZE 74,10  OF oDlgTrans PIXEL  // "Saldos Iniciais"
@  75, 308 CHECKBOX oCheck34 VAR lCheck34 PROMPT OemToAnsi(STR0068) SIZE 74,10  OF oDlgTrans PIXEL  // "Cadastro de Vendedores"
@  87, 308 CHECKBOX oCheck35 VAR lCheck35 PROMPT OemToAnsi(STR0069) SIZE 74,10  OF oDlgTrans PIXEL  // "Cadastro de Bancos"
@  99, 308 CHECKBOX oCheck36 VAR lCheck36 PROMPT OemToAnsi(STR0070) SIZE 74,10  OF oDlgTrans PIXEL  // "Cadastro de Caixas"
@ 111, 308 CHECKBOX oCheck37 VAR lCheck37 PROMPT OemToAnsi(STR0073) SIZE 74,10  OF oDlgTrans PIXEL  // "Solicitacoes de Compra"
@ 123, 308 CHECKBOX oCheck38 VAR lCheck38 PROMPT OemToAnsi(STR0074) SIZE 74,10  OF oDlgTrans PIXEL  // "Pedidos de Compra"
@ 135, 308 CHECKBOX oCheck39 VAR lCheck39 PROMPT OemToAnsi(STR0075) SIZE 74,10  OF oDlgTrans PIXEL  // "Pedidos de Venda"
@ 147, 308 CHECKBOX oCheck40 VAR lCheck40 PROMPT OemToAnsi(STR0076) SIZE 74,10  OF oDlgTrans PIXEL  // "Cadastro de TES"
@ 159, 308 CHECKBOX oCheck41 VAR lCheck41 PROMPT OemToAnsi(STR0077) SIZE 74,10  OF oDlgTrans PIXEL  // "Condicoes de Pagto"
@ 171, 308 CHECKBOX oCheck44 VAR lCheck44 PROMPT GetDescRem()       SIZE 74,10  OF oDlgTrans PIXEL  WHEN IIF(cPaisLoc == "BRA",.F.,.T.) // "Guias de Despacho"
@ 183, 308 CHECKBOX oCheck45 VAR lCheck45 PROMPT OemToAnsi(STR0104) SIZE 74,10  OF oDlgTrans PIXEL  // "Cadastros da Fidelidade"          
@ 195, 308 CHECKBOX oCheck48 VAR lCheck48 PROMPT OemToAnsi(STR0121) SIZE 74,10  OF oDlgTrans PIXEL  WHEN IIF(cPaisLoc == "BRA",.F.,.T.) // "Tipos de Titulos"
@ 207, 308 CHECKBOX oCheck51 VAR lCheck51 PROMPT OemToAnsi(STR0124) SIZE 74,10  OF oDlgTrans PIXEL  //"Cad. de Administradoras"

@ 110, 7  SAY STR0023 SIZE 48, 7 OF oDlgTrans PIXEL  // Data Inicial:
@ 110+15, 7  SAY STR0024 SIZE 48, 7 OF oDlgTrans PIXEL  // Data Final:
@ 110-1, 47 MSGET oDataIni Var dDataIni SIZE 36, 9 OF oDlgTrans PIXEL
@ 110+15-1, 47 MSGET oDataFim Var dDataFim SIZE 36, 9 OF oDlgTrans PIXEL

//  		#define STR0094 "Da Filial:  "
//  		#define STR0095 "Para Filial:"
//  		#define STR0096 "Considerar Reg. Filial"
@ 140, 7  SAY OemToAnsi(STR0094) SIZE 48, 7 OF oDlgTrans PIXEL  
@ 140+15, 7  SAY OemToAnsi(STR0095) SIZE 48, 7 OF oDlgTrans PIXEL 

@ 140-1, 47 MSGET oFilOri Var _CFILORI PICTURE "XX" SIZE 10, 9 OF oDlgTrans PIXEL VALID vFilOri()
@ 140+15-1, 47 MSGET oFilDes Var _CFILDES PICTURE "XX" SIZE 10, 9 OF oDlgTrans PIXEL VALID vFildes()
@ 140+15+15, 07 CHECKBOX oConsid VAR lConsid PROMPT OemToAnsi(STR0096) SIZE 104, 8 OF oDlgTrans PIXEL  
                    

// Este programa consiste em gerar
// um jogo de arquivos definido pelo usu rio
// para possibilitar a transferˆncia entre filiais/matriz.

@ 19, 15 SAY OemToAnsi(STR0025 + STR0026 + STR0027 );
SIZE 100, 60 OF oDlgTrans PIXEL FONT oFont

// No quadro ao lado dever  ser informado quais arquivos
// ser„o gerados, seus nomes e datas iniciais e finais para filtragem
// (quando forem movimenta‡oes)

@ 60, 15 SAY OemToAnsi(STR0029 + STR0030+ STR0031) SIZE 100, 35 OF oDlgTrans PIXEL;
FONT oFont

//		#define STR0084 "Todos acessos a Exportacao"
@238,132 CHECKBOX oAllAcesso VAR lAllAcesso PROMPT oemtoAnsi(STR0084) SIZE 80, 09 PIXEL ; // Todos acessos
						ON CLICK  (MarkAll(lAllAcesso)) OF oDlgTrans 


//if lMV_GRAVA
//	//	#define STR0085 "Config."
//	@ 143,17   	BUTTON  oButton3 Prompt OemToAnsi(STR0085)  Size 25,15 Pixel ;
//	Action config() of oDlgTrans // Configura arquivos somente administrador
//Endif


@ 193,17   	BUTTON  oButton1 Prompt OemToAnsi(STR0047)  Size 25,15 Pixel ;
Action (K210Tip(1,oDlgTrans,oDlgRegua,nTipoExp := 1),oDlgTrans:END()) of oDlgTrans // Por Email

@ 193,47   	BUTTON  oButton2 Prompt OemToAnsi(STR0048)  Size 25,15 Pixel ;
Action (K210Tip(2,oDlgTrans,oDlgRegua,nTipoExp := 2),oDlgTrans:END()) of oDlgTrans // Disquete  

DEFINE SBUTTON FROM 193,77 TYPE 2 ENABLE OF oDlgTrans ACTION (nOpcA := 2, oDlgTrans:End())

ACTIVATE MSDIALOG oDlgTrans CENTERED

oFont:End()


Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ K210Tip	³ Autor ³ Kelly Christine Lopes ³ Data ³ 18/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica Tipo de Transferencia                     		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ KEXA211(void)															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja - Especifico Kodak										  ³±±
±±³    		 ³ Esta Funcao Verifica qual tipo de Exportacao sera Realiza- ³±± 
±±³    		 ³ da. Parametros: 1 - Por Email										  ³±± 
±±³    		 ³             	 2 - Por Disquete							        ³±± 
±±³    		 ³ Caso seja selecionado o Botao "Email", todos  os  arquivos ³±± 
±±³          ³ serao  gravados  na  Pasta \AP5\ENVIAR.                    ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function K210Tip(cParam,oDlgTrans,oDlgRegua)

Local   aDirect	  := {}
Local	lContinua := .T.
Local	nAte	  := 0
Local   cDirect   := OemToAnsi(STR0046)              
Local   cDeletar  := GetSrvProfString("RootPath","")+cDirect+"\"
Local   _cSX2Filtro := SX2->(DbFilter())
Local   x , I

//Limpa filtro do SX2
dbSelectArea("SX2")
Set Filter to

if Empty(_CFILORI) .or. Empty(_CFILDES)
  	//	#define STR0097 "Obrigatorio o Preechimento dos campos Filiais..."
   MsgInfo(STR0097)
   Return(.f.)
Endif   

If !MsgYesNo(STR0100+_CFILORI+CHR(13)+STR0101+_CFILDES+CHR(13)+IIF(lConsid,STR0102+_CFILDES,""))   
	//	#define STR0100 "Deseja realmente gerar os dados da filial : "
	//	#define STR0101 "Para a filial : "
	//	#define STR0102 "Considerando os registros existentes da filial : "
	Return(.F.)				 
EndIf				 

aDirect := Directory(cDiret+"*.*")

If Len(aDirect) > 0
   For x:=1 to Len(aDirect)
	   If	csufixo $ aDirect[x,1]
			MsgInfo( STR0118 + STR0119 + STR0120 )
			//"ATENCAO! Existem arquivos exportados hoje que ainda NAO foram "
			//"enviados para a Matriz / Loja. Por favor, providencie o envio "
			//"destes arquivos antes de gerar nova Exportacao!"
			Return .F.
		Endif
	Next
Endif

If lCheck1	//Se marcou o item produtos
   If MsgYesNO(STR0107) //"Deseja Exportar os Produtos ?"
		_lImpProd := .T.
   EndIf   
   If MsgYesNO(STR0106) //"Deseja Exportar os precos dos Produtos ?"
		_lImpPreco:= .T.
   EndIf
   If MsgYesNo(STR0108) // "Deseja Exportar os Grupos de Produtos ?"
        _lImpGrup := .T. 
   ENDIF
EndIf

If	cParam == 1 // Por Email

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A Exportacao Sera Gravada na Pasta \AP5\ENVIAR.     			  ³
	//³ Esta Pasta e utilizada para Envio de Emails.      			  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	MONTADIR(cDirect) 	// "\ENVIAR"
	
Else	// Por Disquete

   MsgInfo(OemToAnsi(STR0049),OemToAnsi(STR0050))		// "Insira um Disquete Vazio no Drive A: "
	If DiskSpace(1) <= 1440000
		MsgInfo(OemToAnsi(STR0051),OemToAnsi(STR0050)) // "Nao ha disquete no Drive A: ou o Disquete Nao Esta Vazio. Verifique")
	   Return Nil
	Endif

Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tenta Travar o SX2 Para a Manutencao       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ReclockX2()
   Return
Endif   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Deleta todos arquivos deste diretorio                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDirect := DIRECTORY(cDiret+"*.*")
For I := 1 to Len(aDirect)
    Delete File (cDiret+aDirect[I,1])
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa Rotina de Exportacao               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aMatriz:={}
cSufixo:=SM0->M0_CODIGO+_CFILDES+StrZero(Day(dDataBase),2,0)
Aadd(aMatriz,{_CFILORI,_CFILDES,lConsid}) 

Regua210(oDlgTrans,oDlgRegua,aMatriz)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametro - Parametro que sera executado   ³
//³Mensagem de Tela - Enquando executa        |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// #define STR0082 "Aguarde executando rotina do parametro MV_EXPBAT"

//MvRotina("MV_EXPBAT",OemToAnsi(STR0082))

//Reabilita filtro do SX2
DbSelectArea("SX2")
Set Filter to &(_cSX2Filtro)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abre SX2 - Compartilhado                   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LjAbreCom()

Return(nil)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MarkAll    ³ Autor ³ almeida             ³ Data ³17/07/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca e desmarca todos as permissoes                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MarkAll(lAll,aAcesso)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lAll  - Flag de status do CHECKBOX                         ³±±
±±³          ³ aAcesso  - Array dos acessos                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MarkAll(lAll, aAcesso)
Local x

For x := 1 To nCHECKBOX
	
	If 	(cPaisloc == "BRA" .And. !StrZero(X,2) $ "44|48|49|50|52") .or.;
		(!cPaisloc$  "BRA|SAL" .And. Str(X,2) # "52") .or.;
		(cPaisloc == "SAL" )
		
		cVariavel:="lCheck"+alltrim(str(X))
		&(cVariavel) := If(lAll,.T.,.F.)
		oVariavel:="oCheck"+alltrim(str(X))
		&(oVariavel):Refresh()
	endif
Next

Return(nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ 			  ³ Autor ³ almeida             ³ Data ³17/07/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcoes de validacao						                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ 																		     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION vFilOri() 

if Empty(_CFILORI) 
  	//	#define STR0098 "Favor Informar a Filial de Origem antes de continuar..."
   MsgInfo(STR0098)
   Return(.f.)
endif

Return(.t.)
********************   
STATIC FUNCTION vFildes() 

If lastkey() == 5
   return(.t.)
endif
   
if Empty(_CFILDES)
  	//	#define STR0099 "Favor Informar a Filial de Destino antes de continuar..."
   MsgInfo(STR0099)
   Return(.f.)
endif

Return(.t.)