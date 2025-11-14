#Include "Kexa210.ch"
#Include "FiveWin.ch"
#Include "Font.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Kexa210	³ Autor ³ Kelly Christine Lopes ³ Data ³ 18/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Transferencia de dados entre filiais	                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Kexa210(void)										                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja - Especifico Kodak								        ³±±
±±³    		 ³ Este Programa foi desenvolvido a partir do Proprio Fonte do³±±
±±³    		 ³ Protheus. O Programa Loja230.PRW foi copiado para  KEXA210.³±±
±±³    		 ³ PRW, e foram incluidos as Transferencias das Bases de Dados³±±
±±³    		 ³ Especificas da Kodak.         							        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracao | Ronaldo Ricardo - 08/01/2001     						        ³±±
±±³    		 ³ - Alterado para consolidacao.                              ³±±
±±³          |                                  						        ³±±
±±³Alteracao | Marcelo L. Hruschka - 27/06/2001							        ³±±
±±³    		 ³ - Incluido transferencia do SFC/SFB/SF5/PA9/PB1/PB2/PB3    ³±±
±±³          |                                  						        ³±±
±±³Alteracao | Marcelo L. Hruschka - 03/08/2001                           ³±±
±±³          | - Incluido transferencia dos parametros (SX6) MV_DOCSEQ e  ³±±
±±³    		 ³ MV_ULMES.                                                  ³±±
±±³          |                                  						        ³±±
±±³Alteracao | Fabio Fongaro - 16/04/2003                                 ³±±
±±³          | - Incluindo a exportacao do PD7 junto com o PA1, atraves   ³±±
±±³    		 ³ do MSEXP.                                                  ³±±
±±³          |                                  						        ³±±
±±³Alteracao | Fabio Fongaro - 17/04/2003                                 ³±±
±±³          | - Quando for transferencia por disquete, controlar a gra-  ³±±
±±³          ³ vacao em mais de um disquete se necessario.                ³±±
±±³          |                                  						        ³±±
±±³Alteracao | Fabio Fongaro - 15/05/2003                                 ³±±
±±³          | - Incluir a exportacao do arquivo SBM. Ocorrencia encontra-³±±
±±³          ³ da pelo cliente RPS Fotografias.                           ³±±
±±³          |                                                            ³±±
±±³Alteracao | Fabio Fongaro - 27/05/2003                                 ³±±
±±³          | - Ajustar problema com exportacao do SL4, pois nao estava  ³±±
±±³          ³ criando o indice para o arquivo "cArqL1".                  ³±±
±±³          | - Ajuste para exportar o PD7 apenas se existir no SX2      ³±±
±±³          | - Ajuste para a funcao K210TRB trabalhar corretamente      ³±±
±±³          |   quando utilizado o TopConnect. (comando Update)          ³±±
±±³          |                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Funcionamento:                       								           ³±±
±±³ - Padrao Microsiga (Extraido do Programa Fonte):  					     ³±±
±±³	Os Arquivos Padroes sao Exportados com a Extensao .TRF	 		     ³±±
±±³   - A Data para Filtragem dos Registros a Serem Exportados obedece os ³±±
±±³     seguintes Alias e Campos:										           ³±±
±±³     Alias	Campo Chave		                  						        ³±±
±±³		SB1		Apenas com os campos MSEXP             , alterados		  ³±±
±±³		SA1		Apenas com os campos MSEXP             , alterados		  ³±±
±±³		SA2  	   Apenas com os campos MSEXP             , alterados	  	  ³±±
±±³		SD3  	   D3_EMISSAO											  	           ³±±
±±³		SE2		Apenas com os campos MSEXP             , alterados		  ³±±
±±³		SE1  	   Apenas com os campos MSEXP             , alterados	  	  ³±±
±±³		SE5		Apenas com os campos MSEXP             , alterados		  ³±±
±±³		SEF		Apenas com os campos MSEXP             , alterados		  ³±±
±±³		SF1  	   F1_EMISSAO											              ³±±
±±³		SD1  	   D1_EMISSAO											              ³±±
±±³		SL1		L1_EMISSAO												           ³±±
±±³		SL2  	   L2_EMISSAO											              ³±±
±±³		SF2		F2_EMISSAO												           ³±±
±±³		SD2		D2_EMISSAO												           ³±±
±±³		SE3  	   Apenas com os campos MSEXP             , alterados	     ³±±
±±³	-	Outros:															              ³±±
±±³		Alias															                 ³±±
±±³      SB0	   Apenas com os campos MSEXP             , alterados		  ³±±
±±³      SBM	   Apenas com os campos MSEXP             , alterados		  ³±±
±±³      SG1	   Apenas com os campos MSEXP             , alterados		  ³±±
±±³																	                    ³±±
±±³- Especifico Kodak                                                     ³±±
±±³	Os Arquivos Especificos Exportados com a Extensao .TRE			     ³±±
±±³   - A Data para Filtragem dos Registros a Serem Exportados obedece os ³±±
±±³     seguintes Alias e Campos:										           ³±±
±±³     Alias	Campo Chave                  							           ³±±
±±³		PA1		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PA2		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PA3		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PA4		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PA5		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PA6		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		SLK		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PA8		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PB5		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PB6		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PB7		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PB8		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PC3		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PC4		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PC5		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PC6		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PC7		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PD2		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PD3		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PD5		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PD6		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PD7		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PE1		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PE2		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PE4		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PE5		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PE6		Apenas com os campos MSEXP              , alterados	  ³±±
±±³		PE7		Apenas com os campos MSEXP              , alterados	  ³±±
±±³	Os Arquivos Padroes sao Exportados com a Extensao .TRF		      ³±±
±±³		SB2		Todos os Registros sao Exportados.       			  ³±±
±±³		SA3		Apenas com os campos MSEXP             , alterados		  ³±±
±±³		SA6		Apenas com os campos MSEXP             , alterados		  ³±±
±±³		SLF		Apenas com os campos MSEXP             , alterados		  ³±±
±±³		SB9		Todos os Registros sao Exportados.       				     ³±±
±±³		SC1		Apenas com os campos MSEXP             , alterados		  ³±±
±±³		SC7		Apenas com os campos MSEXP             , alterados		  ³±±
±±³		SC5		Apenas com os campos MSEXP             , alterados		  ³±±
±±³		SC6		Apenas com os campos MSEXP             , alterados		  ³±±
±±³		SC9		Apenas com os campos MSEXP             , alterados		  ³±±
±±³		SF4		Apenas com os campos MSEXP             , alterados		  ³±±
±±³		SE4		Apenas com os campos MSEXP             , alterados		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Kexa210	³ Autor ³ Mario Angelo			³ Data ³ 21.12.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Transferencia de dados entre filiais		  				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Kexa210(void)								              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 									              ³±±
±±³  DATA    ³ BOPS ³Prograd.³ALTERACAO                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 18.08.99 ³PROTH ³Julio W.³ Corre‡„o no uso da RetIndex()              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Kexa210()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis 								                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca 	:= 0
Local oFont, oDlgRegua, oDlgTrans
Local oButton1,oButton2,oButton3
Local nX , nI 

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
Private oCheck49, oCheck50,oCheck51,oCheck52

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

//Se nao existir o parametro sai do programa
If _cMatriz == "2"
	Return
EndIf

MontaDir(OemToAnsi(STR0046))	// "\ENVIAR"

if lMV_GRAVA
	
	For nX:= 1 to nCHECKBOX
		aadd(aCheck,.F.)
	Next nX
	
	DbSelectArea("PE3")
	DbSetOrder(1)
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tela Principal                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//"Envio de Arquivos entre Filial/Matriz"
DEFINE MSDIALOG oDlgTrans FROM 1,20 TO 500,800 TITLE OemToAnsi(STR0072) PIXEL OF oMainWnd
DEFINE FONT oFont NAME "Ms Sans Serif" BOLD

@ 7, 130 TO 235, 385 LABEL STR0010 OF oDlgTrans 	PIXEL   // Arquivos
@ 7,   4 TO 107, 121 LABEL STR0011 OF oDlgTrans  	PIXEL   // Objetivo do Programa

@  15, 132 CHECKBOX oCheck1  VAR lCheck1  PROMPT OemToAnsi(STR0012) SIZE 80,10 ON CLICK valckeck(1) OF oDlgTrans PIXEL  // Produtos
@  27, 132 CHECKBOX oCheck2  VAR lCheck2  PROMPT OemToAnsi(STR0013) SIZE 80,10 ON CLICK valckeck(2) OF oDlgTrans PIXEL  // Clientes
@  39, 132 CHECKBOX oCheck3  VAR lCheck3  PROMPT OemToAnsi(STR0014) SIZE 80,10 ON CLICK valckeck(3) OF oDlgTrans PIXEL  // Fornecedores
@  51, 132 CHECKBOX oCheck4  VAR lCheck4  PROMPT OemToAnsi(STR0015) SIZE 80,10 ON CLICK valckeck(4) OF oDlgTrans PIXEL  // Contas a Pagar
@  63, 132 CHECKBOX oCheck5  VAR lCheck5  PROMPT OemToAnsi(STR0016) SIZE 80,10 ON CLICK valckeck(5) OF oDlgTrans PIXEL  // Contas a Receber
@  75, 132 CHECKBOX oCheck6  VAR lCheck6  PROMPT OemToAnsi(STR0017) SIZE 80,10 ON CLICK valckeck(6) OF oDlgTrans PIXEL  // Cadastro de Cheques
@  87, 132 CHECKBOX oCheck7  VAR lCheck7  PROMPT OemToAnsi(STR0018) SIZE 80,10 ON CLICK valckeck(7) OF oDlgTrans PIXEL  // Compras
@  99, 132 CHECKBOX oCheck8  VAR lCheck8  PROMPT OemToAnsi(STR0019) SIZE 80,10 ON CLICK valckeck(8) OF oDlgTrans PIXEL  // Vendas
@ 111, 132 CHECKBOX oCheck9  VAR lCheck9  PROMPT OemToAnsi(STR0020) SIZE 80,10 ON CLICK valckeck(9) OF oDlgTrans PIXEL  // Movimenta‡oes Banc ria
@ 123, 132 CHECKBOX oCheck10 VAR lCheck10 PROMPT OemToAnsi(STR0021) SIZE 80,10 ON CLICK valckeck(10) OF oDlgTrans PIXEL  // Comiss”es de Vendas
@ 135, 132 CHECKBOX oCheck11 VAR lCheck11 PROMPT OemToAnsi(STR0022) SIZE 80,10 ON CLICK valckeck(11) OF oDlgTrans PIXEL  // Movimentac”es Internas
@ 147, 132 CHECKBOX oCheck12 VAR lCheck12 PROMPT OemToAnsi(STR0038) SIZE 80,10 ON CLICK valckeck(12) OF oDlgTrans PIXEL  // Estrutura dos Produtos
@ 159, 132 CHECKBOX oCheck13 VAR lCheck13 PROMPT OemToAnsi(STR0039) SIZE 80,10 ON CLICK valckeck(13) OF oDlgTrans PIXEL  // Envelopes
@ 171, 132 CHECKBOX oCheck14 VAR lCheck14 PROMPT OemToAnsi(STR0040) SIZE 80,10 ON CLICK valckeck(14) OF oDlgTrans PIXEL  // Guias para Terceiros
@ 183, 132 CHECKBOX oCheck42 VAR lCheck42 PROMPT OemToAnsi(STR0078) SIZE 80,10 ON CLICK valckeck(42) OF oDlgtrans PIXEL  // Tipo de Movimento
@ 195, 132 CHECKBOX oCheck46 VAR lCheck46 PROMPT OemToAnsi(STR0094) SIZE 80,10 ON CLICK valckeck(46) OF oDlgTrans PIXEL  // "Cadastros das Metas"
@ 207, 132 CHECKBOX oCheck49 VAR lCheck49 PROMPT OemToAnsi(STR0124) SIZE 80,10  OF oDlgTrans PIXEL  WHEN IIF(cPaisLoc == "BRA",.F.,.T.) // "Recibo"
@ 219, 132 CHECKBOX oCheck52 VAR lCheck52 PROMPT OemToAnsi(STR0128) SIZE 80,10  OF oDlgTrans PIXEL  WHEN IIF(cPaisLoc != "SAL",.F.,.T.) // "Registro Fiscal"

@  15, 220 CHECKBOX oCheck15 VAR lCheck15 PROMPT OemToAnsi(STR0041) SIZE 74,10 ON CLICK valckeck(15) OF oDlgTrans PIXEL  // Historico de Envelopes
@  27, 220 CHECKBOX oCheck16 VAR lCheck16 PROMPT OemToAnsi(STR0042) SIZE 74,10 ON CLICK valckeck(16) OF oDlgTrans PIXEL  // Controle Inventario
@  39, 220 CHECKBOX oCheck17 VAR lCheck17 PROMPT OemToAnsi(STR0043) SIZE 74,10 ON CLICK valckeck(17) OF oDlgTrans PIXEL  // Codigo de Barras
@  51, 220 CHECKBOX oCheck18 VAR lCheck18 PROMPT OemToAnsi(STR0044) SIZE 74,10 ON CLICK valckeck(18) OF oDlgTrans PIXEL  // Saldos Estoque
@  63, 220 CHECKBOX oCheck19 VAR lCheck19 PROMPT OemToAnsi(STR0053) SIZE 74,10 ON CLICK valckeck(19) OF oDlgTrans PIXEL  // "Cadastro de Perdas"
@  75, 220 CHECKBOX oCheck20 VAR lCheck20 PROMPT OemToAnsi(STR0054) SIZE 74,10 ON CLICK valckeck(20) OF oDlgTrans PIXEL  // "Cadastro de Kits"
@  87, 220 CHECKBOX oCheck21 VAR lCheck21 PROMPT OemToAnsi(STR0055) SIZE 74,10 ON CLICK valckeck(21) OF oDlgTrans PIXEL  // "Batimento de Caixa"
@  99, 220 CHECKBOX oCheck22 VAR lCheck22 PROMPT OemToAnsi(STR0056) SIZE 74,10 ON CLICK valckeck(22) OF oDlgTrans PIXEL  // "Cadastro de Maquinas"
@ 111, 220 CHECKBOX oCheck23 VAR lCheck23 PROMPT OemToAnsi(STR0057) SIZE 74,10 ON CLICK valckeck(23) OF oDlgTrans PIXEL  // "Contadores do Minilab"
@ 123, 220 CHECKBOX oCheck24 VAR lCheck24 PROMPT OemToAnsi(STR0058) SIZE 74,10 ON CLICK valckeck(24) OF oDlgTrans PIXEL  // "Impressao de Envelope"
@ 135, 220 CHECKBOX oCheck25 VAR lCheck25 PROMPT OemToAnsi(STR0059) SIZE 74,10 ON CLICK valckeck(25) OF oDlgTrans PIXEL  // "Conversao de Unidade"
@ 147, 220 CHECKBOX oCheck26 VAR lCheck26 PROMPT OemToAnsi(STR0060) SIZE 74,10 ON CLICK valckeck(26) OF oDlgTrans PIXEL  // "Grupo de Vendedores"
@ 159, 220 CHECKBOX oCheck27 VAR lCheck27 PROMPT OemToAnsi(STR0061) SIZE 74,10 ON CLICK valckeck(27) OF oDlgTrans PIXEL  // "Situacao de Envelope"
@ 171, 220 CHECKBOX oCheck28 VAR lCheck28 PROMPT OemToAnsi(STR0062) SIZE 74,10 ON CLICK valckeck(28) OF oDlgTrans PIXEL  // "Especie de Produto"
@ 183, 220 CHECKBOX oCheck43 VAR lCheck43 PROMPT OemToAnsi(STR0079) SIZE 74,10 ON CLICK valckeck(43) OF oDlgTrans PIXEL  // Cadastro de Promocoes
@ 195, 220 CHECKBOX oCheck47 VAR lCheck47 PROMPT OemToAnsi(IIF(cPaisLoc=="SAL",STR0126,STR0102)) SIZE 74,10 ON CLICK valckeck(47) OF oDlgTrans PIXEL  // "Modelo NF por programa"
@ 207, 220 CHECKBOX oCheck50 VAR lCheck50 PROMPT OemToAnsi(STR0123) SIZE 74,10  OF oDlgTrans PIXEL  WHEN IIF(cPaisLoc == "BRA",.F.,.T.) // "Ordem de pago

@  15, 308 CHECKBOX oCheck29 VAR lCheck29 PROMPT OemToAnsi(STR0063) SIZE 74,10 ON CLICK valckeck(29) OF oDlgTrans PIXEL  // "Cadastro de Rotas"
@  27, 308 CHECKBOX oCheck30 VAR lCheck30 PROMPT IIf(cPaisLoc == "SAL",OemToAnsi(STR0127),OemToAnsi(STR0064)) SIZE 74,10 ON CLICK valckeck(30) OF oDlgTrans PIXEL  // "Ramo de Atividade"
@  39, 308 CHECKBOX oCheck31 VAR lCheck31 PROMPT OemToAnsi(STR0065) SIZE 74,10 ON CLICK valckeck(31) OF oDlgTrans PIXEL  // "Tipo do Filme"
@  51, 308 CHECKBOX oCheck32 VAR lCheck32 PROMPT OemToAnsi(STR0066) SIZE 74,10 ON CLICK valckeck(32) OF oDlgTrans PIXEL  // "Marca do Filme"
@  63, 308 CHECKBOX oCheck33 VAR lCheck33 PROMPT OemToAnsi(STR0067) SIZE 74,10 ON CLICK valckeck(33) OF oDlgTrans PIXEL  // "Saldos Iniciais"
@  75, 308 CHECKBOX oCheck34 VAR lCheck34 PROMPT OemToAnsi(STR0068) SIZE 74,10 ON CLICK valckeck(34) OF oDlgTrans PIXEL  // "Cadastro de Vendedores"
@  87, 308 CHECKBOX oCheck35 VAR lCheck35 PROMPT OemToAnsi(STR0069) SIZE 74,10 ON CLICK valckeck(35) OF oDlgTrans PIXEL  // "Cadastro de Bancos"
@  99, 308 CHECKBOX oCheck36 VAR lCheck36 PROMPT OemToAnsi(STR0070) SIZE 74,10 ON CLICK valckeck(36) OF oDlgTrans PIXEL  // "Cadastro de Caixas"
@ 111, 308 CHECKBOX oCheck37 VAR lCheck37 PROMPT OemToAnsi(STR0073) SIZE 74,10 ON CLICK valckeck(37) OF oDlgTrans PIXEL  // "Solicitacoes de Compra"
@ 123, 308 CHECKBOX oCheck38 VAR lCheck38 PROMPT OemToAnsi(STR0074) SIZE 74,10 ON CLICK valckeck(38) OF oDlgTrans PIXEL  // "Pedidos de Compra"
@ 135, 308 CHECKBOX oCheck39 VAR lCheck39 PROMPT OemToAnsi(STR0075) SIZE 74,10 ON CLICK valckeck(39) OF oDlgTrans PIXEL  // "Pedidos de Venda"
@ 147, 308 CHECKBOX oCheck40 VAR lCheck40 PROMPT OemToAnsi(STR0076) SIZE 74,10 ON CLICK valckeck(40) OF oDlgTrans PIXEL  // "Cadastro de TES"
@ 159, 308 CHECKBOX oCheck41 VAR lCheck41 PROMPT OemToAnsi(STR0077) SIZE 74,10 ON CLICK valckeck(41) OF oDlgTrans PIXEL  // "Condicoes de Pagto"
@ 171, 308 CHECKBOX oCheck44 VAR lCheck44 PROMPT OemToAnsi(STR0093) SIZE 74,10 OF oDlgTrans PIXEL  WHEN IIF(cPaisLoc == "BRA",.F.,.T.) // "Guias de Despacho"
@ 183, 308 CHECKBOX oCheck45 VAR lCheck45 PROMPT OemToAnsi(STR0095) SIZE 74,10 ON CLICK valckeck(45) OF oDlgTrans PIXEL  // "Cadastros da Fidelidade"
@ 195, 308 CHECKBOX oCheck48 VAR lCheck48 PROMPT OemToAnsi(STR0122) SIZE 74,10  OF oDlgTrans PIXEL  WHEN IIF(cPaisLoc == "BRA",.F.,.T.) // "Tipos de Titulos"
@ 207, 308 CHECKBOX oCheck51 VAR lCheck51 PROMPT OemToAnsi(STR0125) SIZE 74,10  OF oDlgTrans PIXEL  //"Cad. de Administradoras"

@ 110, 7  SAY STR0023 SIZE 48, 7 OF oDlgTrans PIXEL  // Data Inicial:
@ 125, 7  SAY STR0024 SIZE 48, 7 OF oDlgTrans PIXEL  // Data Final:
@ 111, 47 MSGET oDataIni Var dDataIni SIZE 36, 9 OF oDlgTrans PIXEL
@ 124, 47 MSGET oDataFim Var dDataFim SIZE 36, 9 OF oDlgTrans PIXEL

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


if lMV_GRAVA
	//	#define STR0085 "Config."
	@ 143,17   	BUTTON  oButton3 Prompt OemToAnsi(STR0085)  Size 25,15 Pixel ;
	Action config() of oDlgTrans // Configura arquivos somente administrador
Endif

@ 163,17   	BUTTON  oButton1 Prompt OemToAnsi(STR0047)  Size 25,15 Pixel ;
Action (K210Tip(1,oDlgTrans,oDlgRegua,nTipoExp := 1),oDlgTrans:END()) of oDlgTrans // Por Email

@ 163,47   	BUTTON  oButton2 Prompt OemToAnsi(STR0048)  Size 25,15 Pixel ;
Action (K210Tip(2,oDlgTrans,oDlgRegua,nTipoExp := 2),oDlgTrans:END()) of oDlgTrans // Disquete

DEFINE SBUTTON FROM 163,77 TYPE 2 ENABLE OF oDlgTrans ACTION (nOpcA := 2, oDlgTrans:End())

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
±±³Sintaxe	 ³ Kexa210(void)															  ³±±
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

Local   aDirect	:= {}
Local	lContinua := .T.
Local	 nAte	   := 0
Local   cDirect   := OemToAnsi(STR0046)
Local   cDeletar  := GetSrvProfString("RootPath","")+cDirect+"\"
Local   _cSX2Filtro := SX2->(DbFilter())
Local   x , I

//Limpa filtro do SX2
DbSelectArea("SX2")
Set Filter to

aDirect := Directory(cDiret+"*.*")

If Len(aDirect) > 0
	For x:=1 to Len(aDirect)
		If	csufixo $ aDirect[x,1]
			MsgInfo( STR0118 + STR0119 + STR0120 )
			Return .F.
		Endif
	Next
Endif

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
Regua210(oDlgTrans,oDlgRegua,)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametro - Parametro que sera executado   ³
//³Mensagem de Tela - Enquando executa        |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// #define STR0082 "Aguarde executando rotina do parametro MV_EXPBAT"

MvRotina("MV_EXPBAT",OemToAnsi(STR0082))

//Reabilita filtro do SX2
DbSelectArea("SX2")
Set Filter to &(_cSX2Filtro)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abre SX2 - Compartilhado                   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LjAbreCom()

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Regua210	³ Autor ³ Aline / Fernando 	  ³ Data ³ 15/10/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Desenha a Regua de processamento.								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³Kexa210																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Regua210(oDlgTrans,oDlgRegua,aMatriz)

Local oBtnParar

Private oAliasTrf
Private cAliasTrf := ""

/*

Vem do #KEXA211
aMatriz[1]  // Da Filial
aMatriz[2]  // Para a Filial
aMatriz[3]  // Considerar Registro Filial

*/

aMatriz:=IIf(aMatriz ==nil,aMatriz:={},aMatriz)

DEFINE DIALOG oDlgRegua	FROM 0,0 TO 7, 40 STYLE nOr( DS_MODALFRAME, WS_POPUP )

//        #define STR0034 "Transferindo"
@	2,	1	SAY STR0034 OF oDlgRegua PIXEL
@	2, 35  Say oAliasTrf Var cAliasTrf SIZE 190, 20 OF oDlgRegua PIXEL

@ 1.9, 0.5	METER oMeter VAR nFile TOTAL 100 SIZE 150, 10 OF oDlgRegua	BARCOLOR GetSysColor(13),GetSysColor()
DEFINE SBUTTON oBtnParar FROM 40,127 TYPE 2 ENABLE OF oDlgRegua	ACTION (lAbort:=.f.,oDlgRegua:End())
SetKEY(27,oBtnParar:bAction)

nWidth := oDlgRegua:nRight - oDlgRegua:nLeft

oDlgRegua:bStart := {|| CursorWait(),LjChamaFun(oDlgTrans, oDlgRegua) ,CursorArrow(),oDlgRegua:End()}

ACTIVATE DIALOG oDlgRegua CENTER

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³LjChamaFun³ Autor ³ Fernando / Aline 	  ³ Data ³ 29/09/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Chama as funcoes de transferencia .								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³LjChamaFun() 															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LjChamaFun(oDlgTrans,oDlgRegua)

If lCheck1
	nOpcoes++
Endif
If lCheck2
	nOpcoes++
Endif
If lCheck3
	nOpcoes++
Endif
If lCheck4
	nOpcoes++
Endif
If lCheck5
	nOpcoes++
Endif
If lCheck6
	nOpcoes++
Endif
If lCheck7
	nOpcoes++
Endif
If lCheck8
	nOpcoes++
Endif
If lCheck9
	nOpcoes++
Endif
If lCheck10
	nOpcoes++
Endif
If lCheck11
	nOpcoes++
Endif
If lCheck12
	nOpcoes++
Endif
If lCheck13
	nOpcoes++
Endif
If lCheck14
	nOpcoes++
Endif
If lCheck15
	nOpcoes++
Endif
If lCheck16
	nOpcoes++
Endif
If lCheck17
	nOpcoes++
Endif
If lCheck18
	nOpcoes++
Endif
If lCheck19
	nOpcoes++
Endif
If lCheck20
	nOpcoes++
Endif
If lCheck21
	nOpcoes++
Endif
If lCheck22
	nOpcoes++
Endif
If lCheck23
	nOpcoes++
Endif
If lCheck24
	nOpcoes++
Endif
If lCheck25
	nOpcoes++
Endif
If lCheck26
	nOpcoes++
Endif
If lCheck27
	nOpcoes++
Endif
If lCheck28
	nOpcoes++
Endif
If lCheck29
	nOpcoes++
Endif
If lCheck30
	nOpcoes++
Endif
If lCheck31
	nOpcoes++
Endif
If lCheck32
	nOpcoes++
Endif
If lCheck33
	nOpcoes++
Endif
If lCheck34
	nOpcoes++
Endif
If lCheck35
	nOpcoes++
Endif
If lCheck36
	nOpcoes++
Endif
If lCheck37
	nOpcoes++
Endif
If lCheck38
	nOpcoes++
Endif
If lCheck39
	nOpcoes++
Endif
If lCheck40
	nOpcoes++
	If cPaisLoc # "BRA"		//Chile - Mexico - Venezuela
		nOpcoes++
		nOpcoes++
	Endif
Endif
If lCheck41
	nOpcoes++
Endif
If lCheck42
	nOpcoes++
Endif
If lCheck43
	nOpcoes++
	nOpcoes++
	nOpcoes++
	nOpcoes++
Endif
If lCheck44
	nOpcoes++
	nOpcoes++
Endif
If lCheck45
	nOpcoes++
	nOpcoes++
	nOpcoes++
Endif
If lCheck46
	nOpcoes++
	nOpcoes++
	nOpcoes++
Endif
If lCheck46
	nOpcoes++
Endif
If lCheck48
	nOpcoes++
Endif
If lCheck49
	nOpcoes++
Endif
If lCheck50
	nOpcoes++
Endif
If lCheck51
	nOpcoes++
EndIf
If lCheck52
	nOpcoes++
EndIf

// SX6 - MV_DOCSEQ e MV_ULMES
nOpcoes++
// Sempre vai efetuar a transferencia destes parametros


//Chama funcao para gerar o arquivo
If lCheck1 .and. lAbort
	if Alltrim(FunName()) == ("KEXA211")       // Rotina chamada do #KEXA211 - Tela Manutencao
		If _lImpProd	//Se deseja exportar os produtos
			K210TRB("SB1")
		Endif
	Else
		K210TRB("SB1")
	EndIf
EndIf
If lCheck1 .and. lAbort
	if Alltrim(FunName()) == ("KEXA211")       // Rotina chamada do #KEXA211 - Tela Manutencao
		If _lImpPreco	//Se deseja exportar os precos
			K210TRB("SB0")
		Endif
	Else
		K210TRB("SB0")
	Endif
EndIf
If lCheck1 .and. lAbort
	if Alltrim(FunName()) == ("KEXA211")       // Rotina chamada do #KEXA211 - Tela Manutencao
		If _lImpGrup	//Se deseja exportar os grupos de produtos
			K210TRB("SBM")
		Endif
	Else
		K210TRB("SBM")
	Endif
EndIf
If lCheck2 .and. lAbort
	K210TRB("SA1")
EndIf
If lCheck3 .and. lAbort
	K210TRB("SA2")
EndIf
If lCheck4 .and. lAbort
	K210TRB("SE2")
EndIf
If lCheck5 .and. lAbort
	K210TRB("SE1")
EndIf
If lCheck6 .and. lAbort
	K210TRB("SEF")
EndIf
If lCheck7 .and. lAbort
	K210SF1()
EndIf
If lCheck8 .and. lAbort
	K210SL1()
EndIf
If lCheck9 .and. lAbort
	K210TRB("SE5")
EndIf
If lCheck10 .and. lAbort
	K210TRB("SE3")
EndIf
If lCheck11 .and. lAbort
	K210SD3()
EndIf
If lCheck12 .and. lAbort
	K210TRB("SG1")
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Especificos Kodak      	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCheck13 .and. lAbort
	K210TRB("PA1")	// Envelopes
	IF lAbort
		K210TRB("PA2")	// Itens de Envelopes
	ENDIF
	IF lAbort .AND. !EMPTY(Posicione("SX2",1,"PD7","X2_CHAVE"))
		K210TRB("PD7")  // Cadastro de Rolos
	ENDIF
EndIf
If lCheck14 .and. lAbort
	K210TRB("PA3")	// Guias para Terceiros
	IF lAbort
		K210TRB("PA4")
	ENDIF
EndIf
If lCheck15 .and. lAbort
	K210TRB("PA5")	// Historico de Envelopes
EndIf
If lCheck16 .and. lAbort
	K210TRB("PA6")	// Controle de Inventario
EndIf
If lCheck17 .and. lAbort
	K210TRB("SLK")	// Codigo de Barras
EndIf
If lCheck18 .and. lAbort
	K210SB2()	// Saldos em Estoque
EndIf
If lCheck19 .and. lAbort
	K210TRB("PA8")	// Cadastro de Perdas
EndIf
If lCheck20 .and. lAbort
	K210TRB("PB5")	 // Cadastro de Kits
EndIf
If lCheck21 .and. lAbort
	//	K210PB6()	// Batimento de Caixa
	K210TRB("PB6")
EndIf
If lCheck22 .and. lAbort
	K210TRB("PB7")	 // Cadastro de Maquinas
EndIf
If lCheck23 .and. lAbort
	//	K210PB8()	// Contadores do Minilab
	K210TRB("PB8")
EndIf
If lCheck24 .and. lAbort
	K210TRB("PC3")	 // Impressao de Envelopes
EndIf
If lCheck25 .and. lAbort
	K210TRB("PC4")	// Conversao de Unidade
EndIf
If lCheck26 .and. lAbort
	K210TRB("PC5")	// Grupo de Vendedores
EndIf
If lCheck27 .and. lAbort
	K210TRB("PC6")	// Situacao de Envelope
EndIf
If lCheck28 .and. lAbort
	K210TRB("PC7")	// Especie de Produto
EndIf
If lCheck29 .and. lAbort
	K210TRB("PD2")	// Cadastro de Rotas
EndIf
If lCheck30 .and. lAbort
	K210TRB("PD3")	// Ramo de Atividade
EndIf
If lCheck31 .and. lAbort
	K210TRB("PD5")	// Tipo do Filme
EndIf
If lCheck32 .and. lAbort
	K210TRB("PD6")	// Marca do Filme
EndIf
If lCheck33 .and. lAbort
	K210TRB("SB9")
	//	K210SB9()	// Saldos Iniciais
EndIf
If lCheck34 .and. lAbort
	K210TRB("SA3")	// Cadastro de Vendedores
EndIf
If lCheck35 .and. lAbort
	K210TRB("SA6")	// Cadastro de Bancos
EndIf
If lCheck36 .and. lAbort
	K210TRB("SLF")	// Cadastro de Caixas
EndIf
If lCheck37 .and. lAbort
	K210TRB("SC1")	// Solicitacao de Compra
EndIf
If lCheck38 .and. lAbort
	K210TRB("SC7")	// Pedido de Compra
EndIf
If lCheck39 .and. lAbort
	K210TRB("SC5")	// Pedido de Venda
EndIf
If lCheck39 .and. lAbort
	K210TRB("SC6")	// Itens do Pedido de Venda
EndIf
If lCheck39 .and. lAbort
	K210TRB("SC9")	// Pedidos Liberados
EndIf
If lCheck40 .and. lAbort
	K210TRB("SF4")	// Cadastro de TES
	If cPaisLoc # "BRA"		//Chile - Mexico - Venezuela
		IF lAbort
			K210TRB("SFB")	// Cadastro de TES
		ENDIF
		IF lAbort
			K210TRB("SFC")	// Cadastro de TES
		ENDIF
	Endif
EndIf
If lCheck41 .and. lAbort
	K210TRB("SE4")	// Condicoes de Pagto
EndIf
If lCheck42 .and. lAbort
	K210TRB("SF5")	// Tipo de Movimento
EndIf
If lCheck43 .and. lAbort
	K210TRB("PA9")	// Cad. Promocoes
	IF lAbort
		K210TRB("PB1")	// Cad. Promocoes
	ENDIF
	IF lAbort
		K210TRB("PB2")	// Cad. Promocoes
	ENDIF
	IF lAbort
		K210TRB("PB3")	// Cad. Promocoes
	ENDIF
EndIf
If lCheck44 .and. lAbort
	K210RemSai()
	IF lAbort
		K210RemEnt()
	ENDIF
EndIf
If lCheck45 .and. lAbort
	K210TRB("PE1")	// Premiacao da Fidelidade
	IF lAbort
		K210TRB("PE2")	// Fidelidade por Total
	ENDIF
	IF lAbort
		K210TRB("PE4")	// Historico da Fidelidade
	ENDIF
EndIf
If lCheck46 .and. lAbort
	K210TRB("PE5")	// Metas por Loja
	IF lAbort
		K210TRB("PE6")	// Metas por Vendedor
	ENDIF
	IF lAbort
		K210TRB("PE7")	// Premio por Metas
	ENDIF
EndIf
If lCheck47 .and. lAbort
	K210TRB("PE8")	// Modelo NF/Programa
EndIf
If lCheck48 .and. lAbort
	K210TRB("SES")	// Tipos de Titulos
EndIf
If lCheck49 .and. lAbort
	K210TRB("SEL")	// Recibo
EndIf
If lCheck50 .and. lAbort
	K210TRB("SEK")	// Ordem de Pago
EndIf
If lCheck51 .and. lAbort
	K210TRB("SAE")	// Cadastro de Administradoras
EndIf
If lCheck52 .and. lAbort
	K210TRB("SLU")	// Registro Fiscal
EndIf

If lAbort
	If lCheck7 .Or. lCheck8 .Or. lCheck11
		K210SX6()  // MV_DOCSEQ e MV_ULMES
	EndIf
Endif

oDlgRegua:End()
//If lAbort
//	MsgInfo(OemToAnsi(STR0036))	// "Transferˆncia Conclu¡da"
//Else
//	MsgInfo(OemToAnsi(STR0037))	// "Transferˆncia Interrompida"
//EndIf

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³K210Regua ³ Autor ³ Mario Angelo		     ³ Data ³26.12.95  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Faz a Montagem da Regua de processamento					     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³Kexa210													              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function K210Regua(lProcessa,nTotalRegs,nRegAtual,oDlgRegua,lRemito)

Local cDesc:=""

DEFAULT lRemito  := .F.

If lAbort
	If Alias() == "SB1"
		cDesc:=STR0012
		nMeter++
	ElseIf Alias() == "SA1"
		cDesc:=STR0013
		nMeter++
	ElseIf Alias() == "SA2"
		cDesc:= STR0014
		nMeter++
	ElseIf Alias() == "SE2"
		cDesc:= STR0015
		nMeter++
	ElseIf Alias() == "SE1"
		cDesc:= STR0016
		nMeter++
	ElseIf Alias() == "SEF"
		cDesc:= STR0017
		nMeter++
	ElseIf Alias() == "SF1"
		If lRemito
			cDesc:= STR0121+GetDescRem()  //"Arquivo de "
		Else
			cDesc:= STR0018  //"Compras"
		EndIf
		nMeter++
	ElseIf Alias() == "SF2"
		cDesc:= STR0121+GetDescRem()    //"Arquivo de "
		nMeter++
	ElseIf Alias() == "SL1"
		cDesc:=STR0019
		nMeter++
	ElseIf Alias() == "SE5"
		cDesc:= STR0020
		nMeter++
	ElseIf Alias() == "SE3"
		cDesc:= STR0021
		nMeter++
	ElseIf Alias() == "SD3"
		cDesc:= STR0022
		nMeter++
	ElseIf Alias() == "SG1"
		cDesc:= STR0038
		nMeter++
	ElseIf Alias() == "PA1"
		cDesc:= STR0039
		nMeter++
	ElseIf Alias() == "PA3"
		cDesc:= STR0040
		nMeter++
	ElseIf Alias() == "PA5"
		cDesc:= STR0041
		nMeter++
	ElseIf Alias() == "PA6"
		cDesc:= STR0042
		nMeter++
	ElseIf Alias() == "SLK"
		cDesc:= STR0043
		nMeter++
	ElseIf Alias() == "SB2"
		cDesc:= STR0044
		nMeter++
	ElseIf Alias() == "PA8"
		cDesc:= STR0053  //"Cadastro de Perdas"
		nMeter++
	ElseIf Alias() == "PB5"
		cDesc:= STR0054  //"Cadastro de Kits"
		nMeter++
	ElseIf Alias() == "PB6"
		cDesc:= STR0055  //"Batimento de Caixa"
		nMeter++
	ElseIf Alias() == "PB7"
		cDesc:= STR0056  //"Cadastro de Maquinas"
		nMeter++
	ElseIf Alias() == "PB8"
		cDesc:= STR0057  //"Contadores do Minilab"
		nMeter++
	ElseIf Alias() == "PC3"
		cDesc:= STR0058  //"Impressao de Envelopes"
		nMeter++
	ElseIf Alias() == "PC4"
		cDesc:= STR0059  //"Conversao de Unidade"
		nMeter++
	ElseIf Alias() == "PC5"
		cDesc:= STR0060  //"Grupo de Vendedores"
		nMeter++
	ElseIf Alias() == "PC6"
		cDesc:= STR0061  //"Situacao de Envelope"
		nMeter++
	ElseIf Alias() == "PC7"
		cDesc:= STR0062  //"Especie de Produto"
		nMeter++
	ElseIf Alias() == "PD2"
		cDesc:= STR0063  //"Cadastro de Rotas"
		nMeter++
	ElseIf Alias() == "PD3"
		cDesc:= IIf(cPaisLoc == "SAL",STR0127,STR0064)  //"Ramo de Atividade"
		nMeter++
	ElseIf Alias() == "PD5"
		cDesc:= STR0065  //"Tipo do Filme"
		nMeter++
	ElseIf Alias() == "PD6"
		cDesc:= STR0066  //"Marca do Filme"
		nMeter++
	ElseIf Alias() == "SB9"
		cDesc:= STR0067  //"Saldos Iniciais"
		nMeter++
	ElseIf Alias() == "SA3"
		cDesc:= STR0068  //"Cadastro de Vendedores"
		nMeter++
	ElseIf Alias() == "SA6"
		cDesc:= STR0069  //"Cadastro de Bancos"
		nMeter++
	ElseIf Alias() == "SLF"
		cDesc:= STR0070  //"Cadastro de Caixas"
		nMeter++
	ElseIf Alias() == "SB0"
		cDesc:= STR0071  //"Tabela de Precos"
		nMeter++
	ElseIf Alias() == "SC1"
		cDesc:= STR0073	//"Solicitacoes de Compra"
		nMeter++
	ElseIf Alias() == "SC7"
		cDesc:= STR0074	//"Pedidos de Compra"
		nMeter++
	ElseIf Alias() == "SC5" .Or. Alias() == "SC6"  .Or. Alias() == "SC9"
		cDesc:= STR0075	//"Pedidos de Venda"
		nMeter++
	ElseIf Alias() == "SF4"
		cDesc:= STR0076	//"Cadastro de TES"
		nMeter++
	ElseIf Alias() == "SFB"
		cDesc:= STR0076	//"Cadastro de TES"
		nMeter++
	ElseIf Alias() == "SFC"
		cDesc:= STR0076	//"Cadastro de TES"
		nMeter++
	ElseIf Alias() == "SE4"
		cDesc:= STR0077	//"Condicoes de Pagto"
		nMeter++
	ElseIf Alias() == "SF5"
		cDesc:= STR0078	//"Tipo de Movimento"
		nMeter++
	ElseIf Alias() == "PA9"
		cDesc:= STR0079	//"Cadastro de Promocoes"
		nMeter++
	ElseIf Alias() == "PB1"
		cDesc:= STR0079	//"Cadastro de Promocoes"
		nMeter++
	ElseIf Alias() == "PB2"
		cDesc:= STR0079	//"Cadastro de Promocoes"
		nMeter++
	ElseIf Alias() == "PB3"
		cDesc:= STR0079	//"Cadastro de Promocoes"
		nMeter++
	ElseIf Alias() == "SX6"
		cDesc:= STR0080	 //"Parametros MV_DOCSEQ e MV_ULMES"
		nMeter++
	ElseIf Alias() == "PE1"
		cDesc:= STR0096	//"Premiacao da Fidelidade"
		nMeter++
	ElseIf Alias() == "PE2"
		cDesc:= STR0097	//"Fidelidade por Total"
		nMeter++
	ElseIf Alias() == "PE4"
		cDesc:= STR0098	//"Historico da Fidelidade"
		nMeter++
	ElseIf Alias() == "PE5"
		cDesc:= STR0099	//"Metas por Loja"
		nMeter++
	ElseIf Alias() == "PE6"
		cDesc:= STR0100	//"Metas por Vendedor"
		nMeter++
	ElseIf Alias() == "PE7"
		cDesc:= STR0101		//"Premio por Metas"
		nMeter++
	ElseIf Alias() == "PE8"
		cDesc:= IIF(cPaisLoc=="SAL",STR0126,STR0102)		//"Modelo NF por programa"
		nMeter++
	ElseIf Alias() == "SES"
		cDesc:= STR0122		//"Tipos de Titulos"
		nMeter++
	ElseIf Alias() == "SEL"
		cDesc:= STR0123    //"Recibo"
		nMeter++
	ElseIf Alias() == "SEK"
		cDesc:= STR0124    //"Ordem de Pago"
		nMeter++
	ElseIf Alias() == "SAE"
		cDesc:= STR0125		//"Cadastro de Administradoras"
		nMeter++
	ElseIf Alias() == "SLU"
		cDesc:= STR0128		//"Registro Fiscal"
		nMeter++
	EndIf
	
	cAliasTrf := Alias() + " - " +cDesc
	oAliasTrf:Refresh()
	
	
	nFile:= (nMeter / nOpcoes) *100
	oMeter:Set(nFile)
	SysRefresh()
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ K210SX6  ³ Autor ³ Marcelo L. Hruschka   ³ Data ³ 03.08.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava no arq. X6<FILIAL><DDMM> com o MV_DOCSEQ e MV_ULMES  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Kodak - Kexa210   										           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION K210SX6()
LOCAL cArqX6

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo Transferencia p/ SX6 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqX6 := KGeraArq("SX6")

DbSelectArea("SX6")
DbSetOrder(1)
K210Regua(.F.)

COPY STRUCTURE TO &cArqX6
USE &cArqX6 ALIAS cArqX6 NEW EXCLUSIVE
DbSelectArea("SX6")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava registros no arquivo temporario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF DBSEEK(SM0->M0_CODFIL+"MV_DOCSEQ")
	KNEWREG("SX6","cArqX6")
ENDIF

IF DBSEEK(SM0->M0_CODFIL+"MV_ULMES")
	KNEWREG("SX6","cArqX6")
ENDIF

// Executa Funcao de Fechamento rotina
K210Regis("cArqX6",cArqX6,"SX6")
RETURN

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ K210SD3  ³ Autor ³ F bio Rog‚rio Pereira ³ Data ³ 13.08.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava no arquivo D3<FILIAL><DDMM> registros do SD3.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Kexa210																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION K210SD3()
LOCAL cArqD3

// SET DELETED OFF
SET(11,"OFF")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo Transferencia p/ SD3								   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqD3 := KGeraArq("SD3")

// Abre o arquivo como exclusivo
DbSelectArea("SD3")
DBCLOSEAREA("SD3")
AbreExcl("SD3")
DbSelectArea("SD3")
DbSetOrder(6) // D3_FILIAL+DTOS(D3_EMISSAO)+D3_NUMSEQ+D3_CHAVE+D3_COD
K210Regua(.F.)

IF Alltrim(FunName()) <> "KEXA211"
	// Atualiza o campo de controle de exportacao
	DBSEEK(KFilial("SD3")+dTos(dDataIni),.T.)
	REPLACE D3_MSEXP WITH DTOS(dDataBase) FOR SD3->D3_FILIAL == KFilial("SD3") .AND. SD3->D3_EMISSAO <= dDataFim .AND. SD3->D3_EMISSAO >= dDataIni
ENDIF

// Gera o arquivo de exportacao
DBSEEK(KFilial("SD3")+DTos(dDataIni),.T.)
COPY TO &cArqD3 FOR SD3->D3_FILIAL == KFilial("SD3") .AND. SD3->D3_EMISSAO <= dDataFim .And. SD3->D3_EMISSAO >= dDataIni
USE &cArqD3 ALIAS cArqD3 NEW EXCLUSIVE

K210Regis("cArqD3",cArqD3,"SD3")

SET(11,"ON") // SET DELETED ON
RETURN

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ K210SB2  ³ Autor ³ F bio Rog‚rio Pereira ³ Data ³ 13.08.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava no arquivo B2<FILIAL><DDMM> registros do SB2.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Kexa210																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION K210SB2()
LOCAL cArqB2

// SET DELETED OFF
SET(11,"OFF")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o arquivo Transferencia p/ SB2								   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqB2 := KGeraArq("SB2")

// Abre o arquivo como exclusivo
DbSelectArea("SB2")
DBCLOSEAREA("SB2")
AbreExcl("SB2")
DbSelectArea("SB2")
DbSetOrder(1)
K210Regua(.F.)

IF Alltrim(FunName()) <> "KEXA211"
	// Atualiza o campo de controle de exportacao
	DBSEEK(KFilial("SB2"))
	REPLACE B2_MSEXP WITH DTOS(dDataBase) FOR B2_FILIAL == KFilial("SB2")
ENDIF

// Gera o arquivo de exportacao
DBSEEK(KFilial("SB2"))
COPY TO &cArqB2 FOR B2_FILIAL == KFilial("SB2")
USE &cArqB2 ALIAS cArqB2 NEW EXCLUSIVE

K210Regis("cArqB2",cArqB2,"SB2")

SET(11,"ON") // SET DELETED ON
RETURN

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ K210SF1  ³ Autor ³ Mario Angelo			  ³ Data ³ 22.12.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava no arquivo F1<FILIAL><DDMM> registros do SF1.		  ³±±
±±³			 ³ Grava no arquivo D1<FILIAL><DDMM> registros do SD1.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Kexa210																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION K210SF1()
LOCAL cArqF1 , cArqD1

// SET DELETED OFF
SET(11,"OFF")

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Cria o arquivo Transferencia p/ SF1    						    ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqF1 := KGeraArq("SF1")

// Abre o arquivo como exclusivo
DbSelectArea("SF1")
DBCLOSEAREA("SF1")
AbreExcl("SF1")
DbSelectArea("SF1")
DbSetOrder(6) // F1_FILIAL+DTOS(F1_EMISSAO)
K210Regua(.F.)

IF Alltrim(FunName()) <> "KEXA211"
	// Atualiza o campo de controle de exportacao
	DBSEEK(KFilial("SF1")+DTOS(dDataIni),.T.)
	If cPaisLoc == "BRA"
		REPLACE F1_MSEXP WITH DTOS(dDataBase) FOR SF1->F1_FILIAL == KFilial("SF1") .AND. SF1->F1_EMISSAO <= dDataFim .AND. SF1->F1_EMISSAO >= dDataIni
	Else
		REPLACE F1_MSEXP WITH DTOS(dDataBase) FOR SF1->F1_FILIAL == KFilial("SF1") .AND. SF1->F1_EMISSAO <= dDataFim .AND. SF1->F1_EMISSAO >= dDataIni ;
		.And. !(AllTrim(SF1->F1_ESPECIE) $ "RCN|RCD|RCB")
	EndIf
ENDIF

// Gera o arquivo de exportacao
DBSEEK(KFilial("SF1")+DTOS(dDataIni),.T.)
If cPaisLoc == "BRA"
	COPY TO &cArqF1 FOR SF1->F1_FILIAL == KFilial("SF1") .AND. SF1->F1_EMISSAO <= dDataFim .And. SF1->F1_EMISSAO >= dDataIni
Else
	COPY TO &cArqF1 FOR SF1->F1_FILIAL == KFilial("SF1") .And. SF1->F1_EMISSAO <= dDataFim .AND. SF1->F1_EMISSAO >= dDataIni ;
	.And. !(AllTrim(SF1->F1_ESPECIE) $ "RCN|RCD|RCB")
EndIf
USE &cArqF1 ALIAS cArqF1 NEW EXCLUSIVE

// Executa Funcao de Fechamento rotina SF1
K210Regis("cArqF1",cArqF1,"SF1")

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Cria o arquivo Transferencia p/ SD1    						    ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqD1 := KGeraArq("SD1")

// Abre o arquivo como exclusivo
DbSelectArea("SD1")
DBCLOSEAREA("SD1")
AbreExcl("SD1")
DbSelectArea("SD1")
DbSetOrder(3) // D1_FILIAL+DTOS(D1_EMISSAO)+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA

IF Alltrim(FunName()) <> "KEXA211"
	// Atualiza o campo de controle de exportacao
	DBSEEK(KFilial("SD1")+DTOS(dDataIni),.T.)
	If cPaisLoc == "BRA"
		REPLACE D1_MSEXP WITH DTOS(dDataBase) FOR SD1->D1_FILIAL == KFilial("SD1") .AND. SD1->D1_EMISSAO <= dDataFim .AND. SD1->D1_EMISSAO >= dDataIni
	Else
		REPLACE D1_MSEXP WITH DTOS(dDataBase) FOR SD1->D1_FILIAL == KFilial("SD1") .AND. SD1->D1_EMISSAO <= dDataFim .AND. SD1->D1_EMISSAO >= dDataIni ;
		.And. !(AllTrim(SD1->D1_ESPECIE) $ "RCN|RCD|RCB")
	EndIf
ENDIF

// Gera o arquivo de exportacao
DBSEEK(KFilial("SD1")+DTOS(dDataIni),.T.)
If cPaisLoc == "BRA"
	COPY TO &cArqD1 FOR SD1->D1_FILIAL == KFilial("SD1") .AND. SD1->D1_EMISSAO <= dDataFim .And. SD1->D1_EMISSAO >= dDataIni
Else
	COPY TO &cArqD1 FOR SD1->D1_FILIAL == KFilial("SD1") .AND. SD1->D1_EMISSAO <= dDataFim  .AND. SD1->D1_EMISSAO >= dDataIni ;
	.And. !(AllTrim(SD1->D1_ESPECIE) $ "RCN|RCD|RCB")
EndIf
USE &cArqD1 ALIAS cArqD1 NEW EXCLUSIVE

// Executa Funcao de Fechamento rotina SD1
K210Regis("cArqD1",cArqD1,"SD1")

SET(11,"ON") // SET DELETED ON
RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³K210SL1   ºAutor  ³Mario Angelo        º Data ³  22-12-95   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava no arquivo L1<filial><ddmm> registros do SL1         º±±
±±º          ³ Grava no arquivo L2<filial><ddmm> registros do SL2         º±±
±±º          ³ Grava no arquivo L4<filial><ddmm> registros do SL4         º±±
±±º          ³ Grava no arquivo F2<filial><ddmm> registros do SF2         º±±
±±º          ³ Grava no arquivo D2<filial><ddmm> registros do SD2         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KEXA210                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION K210SL1()
LOCAL cArqL1  , cArqL2  , cArqL4 , cArqF2 , cArqD2

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Cria o arquivo Transferencia p/ SL1    						    ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqL1 := KGeraArq("SL1")

// Abre o arquivo como exclusivo
DbSelectArea("SL1")
DBCLOSEAREA("SL1")
AbreExcl("SL1")
DbSelectArea("SL1")
DbSetOrder(4) // L1_FILIAL+DtoS(L1_EMISSAO)
K210Regua(.F.)

IF Alltrim(FunName()) <> "KEXA211"
	// Atualiza o campo de controle de exportacao
	DBSEEK(KFilial("SL1")+DTOS(dDataIni),.T.)
	REPLACE L1_MSEXP WITH DTOS(dDataBase) FOR SL1->L1_FILIAL == KFilial("SL1") .AND. SL1->L1_EMISSAO <= dDataFim .AND. SL1->L1_EMISSAO >= dDataIni
ENDIF

// Gera o arquivo de exportacao
DBSEEK(KFilial("SL1")+DTOS(dDataIni),.T.)
COPY TO &cArqL1 FOR SL1->L1_FILIAL == KFilial("SL1") .AND. SL1->L1_EMISSAO <= dDataFim .And. SL1->L1_EMISSAO >= dDataIni
USE &cArqL1 ALIAS cArqL1 NEW EXCLUSIVE

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Cria o arquivo Transferencia p/ SL4                          ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIndex := CriaTrab(nil,.f.)
IndRegua("cArqL1",cIndex,"L1_FILIAL+L1_NUM",,,OemToAnsi(STR0032)+SPACE(1)+"cArqL1")

#IFNDEF TOP
	dbSetIndex(cIndex+OrdBagExt())
#ENDIF

DbSelectArea("cArqL1")
DbSetOrder(1)

cArqL4 := KGeraArq("SL4")

DbSelectArea("SL4")
DBCLOSEAREA("SL4")
AbreExcl("SL4")
DbSelectArea("SL4")
DbSetOrder(1) // L4_FILIAL+L4_NUM

IF Alltrim(FunName()) <> "KEXA211"
	// Atualiza o campo de controle de exportacao
	DBGOTOP()
	WHILE !EOF()
		DbSelectArea("cArqL1")
		IF DBSEEK(SL4->L4_FILIAL+SL4->L4_NUM)
			DbSelectArea("SL4")
			L4_MSEXP := DTOS(dDataBase)
		ENDIF
		DbSelectArea("SL4")
		DBSKIP()
	ENDDO
ENDIF

DBGOTOP()
//COPY TO &cArqL4 FOR cArqL1->(DBSEEK(SL4->L4_FILIAL+SL4->L4_NUM))
COPY STRUCTURE TO &cArqL4
USE &cArqL4 ALIAS cArqL4 NEW EXCLUSIVE

DbSelectArea("cArqL1")
DBGOTOP()
WHILE !EOF()
	DbSelectArea("SL4")
	DBSEEK(cArqL1->L1_FILIAL+cArqL1->L1_NUM)
	WHILE !EOF() .AND. SL4->L4_FILIAL==cArqL1->L1_FILIAL .AND. SL4->L4_NUM==cArqL1->L1_NUM
		KNewReg("SL4","cArqL4")
		DBSKIP()
	ENDDO
	DbSelectArea("cArqL1")
	DBSKIP()
ENDDO

DbSelectArea("SL4")

// Executa Funcao de Fechamento rotina SL4
K210Regis("cArqL4",cArqL4,"SL4")

// Executa Funcao de Fechamento rotina SL1
K210Regis("cArqL1",cArqL1,"SL1")

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Cria o arquivo Transferencia p/ SL2    						    ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqL2 := KGeraArq("SL2")

// Abre o arquivo como exclusivo
DbSelectArea("SL2")
DBCLOSEAREA("SL2")
AbreExcl("SL2")
DbSelectArea("SL2")

KCriaIndice("SL2","L2_FILIAL+DTOS(L2_EMISSAO)")

IF Alltrim(FunName()) <> "KEXA211"
	// Atualiza o campo de controle de exportacao
	DBSEEK(KFilial("SL2")+DTOS(dDataIni),.T.)
	REPLACE L2_MSEXP WITH DTOS(dDataBase) FOR SL2->L2_FILIAL == KFilial("SL2") .AND. SL2->L2_EMISSAO <= dDataFim .AND. SL2->L2_EMISSAO >= dDataIni
ENDIF

// Gera o arquivo de exportacao
DBSEEK(KFilial("SL2")+DTOS(dDataIni),.T.)
COPY TO &cArqL2 FOR SL2->L2_FILIAL == KFilial("SL2") .AND. SL2->L2_EMISSAO <= dDataFim .And. SL2->L2_EMISSAO >= dDataIni
USE &cArqL2 ALIAS cArqL2 NEW EXCLUSIVE

// Executa Funcao de Fechamento rotina SL2
K210Regis("cArqL2",cArqL2,"SL2")

// SET DELETED OFF
SET(11,"OFF")

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Cria o arquivo Transferencia p/ SF2    						    ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqF2 := KGeraArq("SF2")

// Abre o arquivo como exclusivo
DbSelectArea("SF2")
DBCLOSEAREA("SF2")
AbreExcl("SF2")
DbSelectArea("SF2")
DbSetOrder(7) // F2_FILIAL+DTOS(F2_EMISSAO)
//		 DbOrderNickName("KEXSF22")  -- voltei o DbSetOrder porque deu uma nao conformidade com o use do DbOrderNickName neste programa
K210Regua(.F.)

IF Alltrim(FunName()) <> "KEXA211"
	// Atualiza o campo de controle de exportacao
	DBSEEK(KFilial("SF2")+DTOS(dDataIni),.T.)
	If cPaisLoc == "BRA"
		REPLACE F2_MSEXP WITH DTOS(dDataBase) FOR SF2->F2_FILIAL == KFilial("SF2") .AND. SF2->F2_EMISSAO <= dDataFim .AND. SF2->F2_EMISSAO >= dDataIni
	Else
		REPLACE F2_MSEXP WITH DTOS(dDataBase) FOR SF2->F2_FILIAL == KFilial("SF2") .AND. SF2->F2_EMISSAO <= dDataFim .AND. SF2->F2_EMISSAO >= dDataIni ;
		.And. !(AllTrim(SF2->F2_ESPECIE) $ "RFN|RFD|RFB")
	EndIf
ENDIF

// Gera o arquivo de exportacao
DBSEEK(KFilial("SF2")+DTOS(dDataIni),.T.)
If cPaisLoc == "BRA"
	COPY TO &cArqF2 FOR SF2->F2_FILIAL == KFilial("SF2") .AND. SF2->F2_EMISSAO <= dDataFim .AND. SF2->F2_EMISSAO >= dDataIni
Else
	COPY TO &cArqF2 FOR SF2->F2_FILIAL == KFilial("SF2") .AND. SF2->F2_EMISSAO <= dDataFim .AND. SF2->F2_EMISSAO >= dDataIni ;
	.And. !(AllTrim(SF2->F2_ESPECIE) $ "RFN|RFD|RFB")
EndIf
USE &cArqF2 ALIAS cArqF2 NEW EXCLUSIVE

// Executa Funcao de Fechamento SF2
K210Regis("cArqF2",cArqF2,"SF2")

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Cria o arquivo Transferencia p/ SD2    						    ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqD2 := KGeraArq("SD2")

// Abre o arquivo como exclusivo
DbSelectArea("SD2")
DBCLOSEAREA("SD2")
AbreExcl("SD2")
DbSelectArea("SD2")
DbSetOrder(5) // D2_FILIAL+DTOS(D2_EMISSAO)+D2_NUMSEQ

IF Alltrim(FunName()) <> "KEXA211"
	// Atualiza o campo de controle de exportacao
	DBSEEK(KFilial("SD2")+DTOS(dDataIni),.T.)
	If cPaisLoc == "BRA"
		REPLACE D2_MSEXP WITH DTOS(dDataBase) FOR SD2->D2_FILIAL == KFilial("SD2") .AND. SD2->D2_EMISSAO <= dDataFim .AND. SD2->D2_EMISSAO >= dDataIni
	Else
		REPLACE D2_MSEXP WITH DTOS(dDataBase) FOR SD2->D2_FILIAL == KFilial("SD2") .AND. SD2->D2_EMISSAO <= dDataFim .AND. SD2->D2_EMISSAO >= dDataIni ;
		.And. !(AllTrim(SD2->D2_ESPECIE) $ "RFN|RFD|RFB")
	EndIf
ENDIF

// Gera o arquivo de exportacao
DBSEEK(KFilial("SD2")+DTOS(dDataIni),.T.)
If cPaisLoc == "BRA"
	COPY TO &cArqD2 FOR SD2->D2_FILIAL == KFilial("SD2") .AND. SD2->D2_EMISSAO <= dDataFim .AND. SD2->D2_EMISSAO >= dDataIni
Else
	COPY TO &cArqD2 FOR SD2->D2_FILIAL == KFilial("SD2") .AND. SD2->D2_EMISSAO <= dDataFim .AND. SD2->D2_EMISSAO >= dDataIni ;
	.And. !(AllTrim(SD2->D2_ESPECIE) $ "RFN|RFD|RFB")
EndIf
USE &cArqD2 ALIAS cArqD2 NEW EXCLUSIVE

// Executa Funcao de Fechamento SD2
K210Regis("cArqD2",cArqD2,"SD2")

SET(11,"ON")      // SET DELETED ON - incluido por Sergio Morilo, 23/08/01
RETURN

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³K210Copia ³ Autor ³ Kelly Christine Lopes ³ Data ³ 19/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Copia os Arquivos Exportados para o Drive A: 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³Kexa210												      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Danilo    ³26.06.06³098536³Retirado nomes de arquivos referente a      ³±±
±±³          ³        ³      ³"KODAK" e substituido por "PHOTO".          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function K210Copia(cOrigem,cDestino)
LOCAL _cControle    := ""		
LOCAL _nEspacoLivre := 0		
LOCAL _nTamArq      := 0		
LOCAL _nHdl         := 0
LOCAL nDisco        := 1

// Verifica o tamanho do arquivo de origem
DBUSEAREA(.T.,,cOrigem,"TST")
//       _nTamArq      := INT((RECSIZE()*LASTREC())+HEADER()+500)
//BOPS 79.760 - funcao Header nao reconhecida
_nTamArq      := INT((RECSIZE()*LASTREC())+500)
DBCLOSEAREA()

// Checa se o arquivo cabe no disquete
WHILE lAbort
	_nEspacoLivre := DISKSPACE(1)
	IF _nEspacoLivre < _nTamArq
		_nHdl := FCREATE("A:\PHOTOENV.CON",0)
		FWRITE(_nHdl,OemToAnsi(STR0103)+STRZERO(nDisco+1,3)) //"CONTINUA "
		FCLOSE(_nHdl)
		
		IF !MsgYesNo(OemToAnsi(STR0104)+STRZERO(nDisco,3)+OemToAnsi(STR0105),OemToAnsi(STR0106)) // "Espaco no disco " " esgotado!!! Substitua o disco e confirme para continuar." "Falta de Espaco em Disco"
			lAbort := .F.
		ELSE
			nDisco ++
		ENDIF
	ELSE
		EXIT
	ENDIF
ENDDO

_cControle    := "A:\PHOTOENV."+STRZERO(nDisco,3)
IF !FILE(_cControle) .AND. lAbort
	// Verifica se ja nao e um disco utilizado no processo
	WHILE FILE("A:\PHOTOENV.*") .AND. lAbort
		IF !MsgYesNo(OemToAnsi(STR0107),OemToAnsi(STR0108)) // "Este disco ja foi utilizado no processo de exportacao. Substitua-o para continuar!!!" "Reutilizando o disco"
			lAbort := .F.
		ENDIF
	ENDDO
	
	// Grava o controle de numeracao do disquete
	WHILE lAbort
		_nHdl := FCREATE(_cControle,0)
		// Verifica se obteve exito na gravacao do controle
		IF FERROR() != 0
			IF !MsgYesNo(OemToAnsi(STR0109)+CHR(13)+; // "Nao foi possivel gravar no disquete!!! "
				OemToAnsi(STR0110)+CHR(13)+; // "Verifique se o mesmo esta protegido ou defeituoso e efetue sua substituicao!!!"
				OemToAnsi(STR0111),OemToAnsi(STR0112)) // "Deseja continuar?" "Erro de gravacao no disquete"
				lAbort := .F.
			ENDIF
		ELSE
			FWRITE(_nHdl,OemToAnsi(STR0113)+STRZERO(nDisco,3)) // "CONTROLE DE DISCO PARA EXPORTACAO DE ARQUIVOS "
			FCLOSE(_nHdl)
			EXIT
		ENDIF
	ENDDO
ENDIF

// Efetua a copia
IF lAbort
	IF __COPYFILE(cOrigem,cDestino) == .F.
		MsgInfo(OemToAnsi(STR0052),OemToAnsi(STR0050))
		lAbort := .F.
	ENDIF
ENDIF

IF !lAbort
	MsgAlert(OemToAnsi(STR0114)+cOrigem+OemToAnsi(STR0115)+CHR(13)+; // "O arquivo " " nao foi copiado para unidade A:\."
	OemToAnsi(STR0116)+CHR(13)+; // "Ele permanece gravado no diretorio \ENVIAR\."
	OemToAnsi(STR0117))
ENDIF
RETURN NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ K210PB6  ³ Autor ³ Ronaldo Ricardo       ³ Data ³ 05.01.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava no arquivo PB6<FILIAL><DDMM> registros do PB6.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ kexa210													  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION K210PB6()
LOCAL cArqPB6

// SET DELETED OFF
SET(11,"OFF")

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Cria o arquivo Transferencia p/ PB6    						    ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqPB6 := KGeraArq("PB6")

// Abre o arquivo como exclusivo
DbSelectArea("PB6")
DBCLOSEAREA("PB6")
AbreExcl("PB6")
DbSelectArea("PB6")
K210Regua(.F.)

// Cria o IndRegua apenas para o PA3
KCriaIndice("PB6","PB6_FILIAL+DTOS(PB6_DTFECH)")

IF Alltrim(FunName()) <> "KEXA211"
	// Atualiza o campo de controle de exportacao
	DBSEEK(KFilial("PB6")+DTOS(dDataIni),.T.)
	REPLACE PB6_MSEXP WITH DTOS(dDataBase) FOR PB6->PB6_FILIAL == KFilial("PB6") .AND. PB6->PB6_DTFECH <= dDataFim .AND. PB6->PB6_DTFECH >= dDataIni
ENDIF

// Gera o arquivo de exportacao
DBSEEK(KFilial("PB6")+DTOS(dDataIni),.T.)
COPY TO &cArqPB6 FOR PB6->PB6_FILIAL == KFilial("PB6") .AND. PB6->PB6_DTFECH <= dDataFim .AND. PB6->PB6_DTFECH >= dDataIni
USE &cArqPB6 ALIAS cArqPB6 NEW EXCLUSIVE

// Executa Funcao de Fechamento PB6
K210Regis("cArqPB6",cArqPB6,"PB6")

SET(11,"ON") // SET DELETED ON
RETURN

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ K210PB8  ³ Autor ³ Ronaldo Ricardo       ³ Data ³ 05.01.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava no arquivo PB8<FILIAL><DDMM> registros do PB8.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ kexa210													  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION K210PB8()
LOCAL cArqPB8

// SET DELETED OFF
SET(11,"OFF")

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Cria o arquivo Transferencia p/ PB8    						    ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqPB8 := KGeraArq("PB8")

// Abre o arquivo como exclusivo
DbSelectArea("PB8")
DBCLOSEAREA("PB8")
AbreExcl("PB8")
DbSelectArea("PB8")
DbSetOrder(1) // PB8_FILIAL+DTOS(PB8_DATA)+PB8_NUMMAQ
K210Regua(.F.)

IF Alltrim(FunName()) <> "KEXA211"
	// Atualiza o campo de controle de exportacao
	DBSEEK(KFilial("PB8")+DTOS(dDataIni),.T.)
	REPLACE PB8_MSEXP WITH DTOS(dDataBase) FOR PB8->PB8_FILIAL == KFilial("PB8") .AND. PB8->PB8_DATA <= dDataFim .AND. PB8->PB8_DATA >= dDataIni
ENDIF

// Gera o arquivo de exportacao
DBSEEK(KFilial("PB8")+DTOS(dDataIni),.T.)
COPY TO &cArqPB8 FOR PB8->PB8_FILIAL == KFilial("PB8") .AND. PB8->PB8_DATA <= dDataFim .AND. PB8->PB8_DATA >= dDataIni
USE &cArqPB8 ALIAS cArqPB8 NEW EXCLUSIVE

// Executa Funcao de Fechamento PB8
K210Regis("cArqPB8",cArqPB8,"PB8")

SET(11,"ON") // SET DELETED ON
RETURN

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ K210TRB  ³ Autor ³ Ronaldo Ricardo		  ³ Data ³ 08.01.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava no arquivo 													     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Kexa210																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION K210TRB(cNomAlias)
LOCAL cArqTrb , cNomFilial , nTamUsr , cNomUsr
LOCAL _cUpd   , _nRet
Local lUsaMsFil  := .F.
Local _aEstruArq := {}
Local _lMsFil    := .F.
Local cArqMsFil := "SE1/SE2/SE5"  // arquivos que devem ser exportados usando o campo MSFIL
Local _nC

// SET DELETED OFF
SET(11,"OFF")

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Cria o arquivo Transferencia p/ TRB    						    ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTrb := KGeraArq(cNomAlias,"cArqTRB")

// Abre o arquivo como exclusivo
DbSelectArea(cNomAlias)
DBCLOSEAREA(cNomAlias)
AbreExcl(cNomAlias)
DbSelectArea(cNomAlias)
K210Regua(.F.)

// Cria o IndRegua apenas para o ALIAS selecionado
KCriaIndice(cNomAlias)

nTamUsr    := KTamUsr(cNomAlias)
cNomFilial := KNomUsr(cNomAlias,1)
cNomUsr    := KNomUsr(cNomAlias,2)

IF Alltrim(FunName()) <> "KEXA211"
	// Busca o primeiro registro com MSEXP em branco
	DBSEEK(KFilial(cNomAlias)+SPACE(nTamUsr))
	COPY TO &cArqTRB FOR (cNomAlias)->&cNomFilial == KFilial(cNomAlias) .AND. EMPTY((cNomAlias)->&cNomUsr)
	USE &cArqTRB ALIAS cArqTRB NEW EXCLUSIVE
	
	// Atualiza o controle do arquivo de origem
	
	#IFDEF TOP
		_cUpd := "UPDATE " + RetSqlName(cNomAlias) + " SET " + cNomUsr + "= '"+DTOS(dDatabase)+"' "
		_cUpd += "WHERE "  + cNomFilial + " = '" +KFILIAL(cNomAlias)+"' and "
		_cUpd += cNomUsr   + " = ''"
		_nRet := 0
		// Begin Transaction
		TCCommit(1)
		_nRet := TCSQLExec(_cUpd)
		IF _nRet < 0
			TCCommit(3) // Roll Back
		ELSE
			TCCommit(2) // Commit Transaction
		ENDIF
		TCCommit(4) // End Transaction
	#ELSE
		DbSelectArea(cNomAlias)
		DbSetOrder(0)
		DBGOTOP()
		REPLACE &cNomUsr WITH DTOS(dDataBase) FOR (cNomAlias)->&cNomFilial == KFilial(cNomAlias) .AND. EMPTY((cNomAlias)->&cNomUsr)
	#ENDIF
	
ELSE
	lUsaMsFil := Alltrim(cNomAlias) $ cArqMsFil  // verifica se importa via xfilial ou msfil
	_lMsFil   := .F.
	
	If lUsaMsFil
		// Pega a estrutura do Arquivo
		_aEstruArq := DbStruct()
		
		// Verifica se tabela tem o campo MSFIL
		For _nC := 1 To Len(_aEstruArq)
			If "MSFIL" $ AllTrim(_aEstruArq[_nC,1])
				_lMsFil := .T.
				if substr(cNomAlias,1,1)="P"
					cVarArq:= cNomAlias+"->"+cNomAlias+"_MSFIL"
				else
					cVarArq:= cNomAlias+"->"+SubStr(cNomAlias,2,2)+"_MSFIL"
				Endif
				
				exit
			Endif
		Next
	Endif	
	                                          
	If lUsaMsFil .and. _lMsFil //arquivo compatilhado e existe o campo msfil              
    	// Se deseja utilizar a filial de destino ou de origem
        COPY TO &cArqTRB FOR &cVarArq == Iif(aMatriz[1][3], aMatriz[1][2], aMatriz[1][1]) 
	Else
		// Copia todos os dados da filial escolhida
		DBSEEK(KFilial(cNomAlias))
		COPY TO &cArqTRB FOR (cNomAlias)->&cNomFilial == KFilial(cNomAlias)
	Endif                                                                  
	
	USE &cArqTRB ALIAS cArqTRB NEW EXCLUSIVE
	
ENDIF

// Atualiza o controle do arquivo de destino
DbSelectArea("cArqTRB")
DBGOTOP()
REPLACE ALL &cNomUsr WITH DTOS(dDataBase)

// Executa Funcao de Fechamento do TRB
K210Regis("cArqTRB",cArqTRB,cNomAlias)

SET(11,"ON")      // SET DELETED ON
RETURN

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³K210RemSai³ Autor ³ Almeida               ³ Data ³ 05.02.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava no arquivo SCN<FILIAL><DDMM> registros do SCN.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ kexa210													  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION K210RemSai()

LOCAL cArqSF2R, cArqSD2R

// SET DELETED OFF
SET(11,"OFF")

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Cria o arquivo Transferencia p/ SF2(Remito)         		 ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqSF2R := KGeraArq("SR1")  //Cabecalho do Remito de Saida  - nao condizente com o arquivo correspondente porque jah sao usados o SF2/SD2

// Abre o arquivo como exclusivo
DbSelectArea("SF2")
DBCLOSEAREA("SF2")
AbreExcl("SF2")
DbSelectArea("SF2")
DbSetOrder(7)     //F2_FILIAL+DTOS(F2_EMISSAO)
K210Regua(.F.)

IF Alltrim(FunName()) <> "KEXA211"
	// Atualiza o controle do campo de exportacao
	DBSEEK(KFilial("SF2")+DTOS(dDataIni),.T.)
	REPLACE F2_MSEXP WITH DTOS(dDataBase) FOR SF2->F2_FILIAL == KFilial("SF2") .AND. SF2->F2_EMISSAO <= dDataFim .AND. SF2->F2_EMISSAO >= dDataIni ;
	.And. AllTrim(SF2->F2_ESPECIE) $ "RFN|RFD|RFB"
ENDIF

// Gera o arquivo de exportacao
DBSEEK(KFilial("SF2")+DTOS(dDataIni),.T.)
COPY TO &cArqSF2R FOR SF2->F2_FILIAL == KFilial("SF2") .AND. SF2->F2_EMISSAO <= dDataFim .AND. SF2->F2_EMISSAO >= dDataIni ;
.And. AllTrim(SF2->F2_ESPECIE) $ "RFN|RFD|RFB"
USE &cArqSF2R ALIAS cArqSF2R NEW EXCLUSIVE

// Executa Funcao de Fechamento PB8
K210Regis("cArqSF2R",cArqSF2R,"SF2")

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Cria o arquivo Transferencia p/ SD2 - Itens do Remito        ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqSD2R := KGeraArq("SR2")  //Itens do Remito de Saida  - nao condizente com o arquivo correspondente porque jah sao usados o SF2/SD2

// Abre o arquivo como exclusivo
DbSelectArea("SD2")
DBCLOSEAREA("SD2")
AbreExcl("SD2")
DbSelectArea("SD2")
DbSetOrder(5)       //D2_FILIAL+DTOS(D2_EMISSAO)

IF Alltrim(FunName()) <> "KEXA211"
	// Atualiza o campo de controle de exportacao
	DBSEEK(KFilial("SD2")+DTOS(dDataIni),.T.)
	REPLACE D2_MSEXP WITH DTOS(dDataBase) FOR SD2->D2_FILIAL == KFilial("SD2") .AND. SD2->D2_EMISSAO <= dDataFim .AND. SD2->D2_EMISSAO >= dDataIni ;
	.And. AllTrim(SD2->D2_ESPECIE) $ "RFN|RFD|RFB"
ENDIF

// Gera o arquivo de exportacao
DBSEEK(KFilial("SD2")+DTOS(dDataIni),.T.)
COPY TO &cArqSD2R FOR SD2->D2_FILIAL == KFilial("SD2") .AND. SD2->D2_EMISSAO <= dDataFim .AND. SD2->D2_EMISSAO >= dDataIni ;
.And. AllTrim(SD2->D2_ESPECIE) $ "RFN|RFD|RFB"
USE &cArqSD2R ALIAS cArqSD2R NEW EXCLUSIVE

// Executa Funcao de Fechamento rotina SD2
K210Regis("cArqSD2R",cArqSD2R,"SD2")

SET(11,"ON") // SET DELETED ON

RETURN

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³K210RemEnt³ Autor ³ Almeida               ³ Data ³ 05.02.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava no arquivo SCN<FILIAL><DDMM> registros do SCN.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ kexa210													  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION K210RemEnt()
LOCAL cArqSF1R, cArqSD1R

// SET DELETED OFF
SET(11,"OFF")

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Cria o arquivo Transferencia p/ SF1 - Remito			     ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqSF1R := KGeraArq("SR3")  //Cabecalho do Remito de Entrada - nao condizente com o arquivo correspondente porque jah sao usados o SF1/SD1

// Abre o arquivo como exclusivo
DbSelectArea("SF1")
DBCLOSEAREA("SF1")
AbreExcl("SF1")
DbSelectArea("SF1")
DbSetOrder(6)   //F1_FILIAL+DTOS(F1_EMISSAO)
K210Regua(.F.,,,,.T.)

IF Alltrim(FunName()) <> "KEXA211"
	// Atualiza o campo de controle de exportacao
	DBSEEK(KFilial("SF1")+DTOS(dDataIni),.T.)
	REPLACE F1_MSEXP WITH DTOS(dDataBase) FOR SF1->F1_FILIAL == KFilial("SF1") .AND. SF1->F1_EMISSAO <= dDataFim .AND. SF1->F1_EMISSAO >= dDataIni ;
	.And. AllTrim(SF1->F1_ESPECIE) $ "RCN|RCD|RCB"
ENDIF

// Gera o arquivo de exportacao
DBSEEK(KFilial("SF1")+DTOS(dDataIni),.T.)
COPY TO &cArqSF1R FOR SF1->F1_FILIAL == KFilial("SF1") .AND. SF1->F1_EMISSAO <= dDataFim .AND. SF1->F1_EMISSAO >= dDataIni ;
.And. AllTrim(SF1->F1_ESPECIE) $ "RCN|RCD|RCB"
USE &cArqSF1R ALIAS cArqSF1R NEW EXCLUSIVE

// Executa Funcao de Fechamento PB8
K210Regis("cArqSF1R",cArqSF1R,"SF1")


// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Cria o arquivo Transferencia p/ SD1 - Itens do Remito        ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqSD1R := KGeraArq("SR4")  //Itens do Remito de Entrada - nao condizente com o arquivo correspondente porque jah sao usados o SF1/SD1

// Abre o arquivo como exclusivo
DbSelectArea("SD1")
DBCLOSEAREA("SD1")
AbreExcl("SD1")
DbSelectArea("SD1")
DbSetOrder(3)   //D1_FILIAL+DTOS(D1_EMISSAO)+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA

IF Alltrim(FunName()) <> "KEXA211"
	// Atualiza o campo de controle de exportacao
	DBSEEK(KFilial("SD1")+DTOS(dDataIni),.T.)
	REPLACE D1_MSEXP WITH DTOS(dDataBase) FOR SD1->D1_FILIAL == KFilial("SD1") .AND. SD1->D1_EMISSAO <= dDataFim .AND. SD1->D1_EMISSAO >= dDataIni ;
	.And. AllTrim(SD1->D1_ESPECIE) $ "RCN|RCD|RCB"
ENDIF

// Gera o arquivo de exportacao
DBSEEK(KFilial("SD1")+DTOS(dDataIni),.T.)
COPY TO &cArqSD1R FOR SD1->D1_FILIAL == KFilial("SD1") .AND. SD1->D1_EMISSAO <= dDataFim .AND. SD1->D1_EMISSAO >= dDataIni ;
.And. AllTrim(SD1->D1_ESPECIE) $ "RCN|RCD|RCB"
USE &cArqSD1R ALIAS cArqSD1R NEW EXCLUSIVE

// Executa Funcao de Fechamento rotina SD1
K210Regis("cArqSD1R",cArqSD1R,"SD1")

SET(11,"ON") // SET DELETED ON
RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KNEWREG   ºAutor  ³Fabio Fongaro       º Data ³  10-23-02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Copias os dados de um ALIAS origem para outro destino.     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION KNEWREG(_cOrigem,_cDestino)
LOCAL _nCont     := 0
LOCAL _cCampo    := ""
LOCAL _cVal      := ""
LOCAL _nPos      := 0
LOCAL _cOldAlias := ALIAS() // grava o alias atual

// Apenas se foram informados os alias
IF !EMPTY(_cOrigem) .AND. !EMPTY(_cDestino)
	RECLOCK(_cDestino,.T.) // Novo registro no destino
	FOR _nCont := 1 TO FCOUNT()
		// Pega os dados do campo selecionado
		DbSelectArea(_cOrigem)
		_cCampo	 := FIELDNAME(_nCont)
		_cVal	    := FIELDGET(FIELDPOS(_cCampo))
		
		// Atualiza o campo de controle de exportacao
		IF "_MSEXP" $ _cCampo
			_cVal := DTOS(dDataBase)
			_nPos := FIELDPOS(_cCampo)
			RECLOCK(_cOrigem,.F.)
			FIELDPUT(_nPos,_cVal)
			MSUNLOCK()
		ENDIF
		
		// Grava os dados do campo selecionado
		DbSelectArea(_cDestino)
		_nPos	  := FIELDPOS(_cCampo)
		FIELDPUT(_nPos,_cVal)
	NEXT _nCont
	MSUNLOCK()
ENDIF

DbSelectArea(_cOldAlias) // restaura o alias atual
RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KGeraArq  ºAutor  ³Fabio Fongaro       º Data ³  10-23-02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera o arquivo de exportacao a partir de um ALIAS informa- º±±
±±º          ³ do e com a extensao passada pelo usuario.                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION KGeraArq(_cAlias)
LOCAL _cExt := IIF(SUBSTR(_cAlias,1,1)=="P",".TRE",".TRF")
LOCAL _cArq := cDiret+SUBSTR(_cAlias,2,2)+cSufixo+_cExt
/*
IF !EMPTY(_cAlias)
DbSelectArea(_cAlias)
DbSetOrder(1)
IF FILE(_cArq)
DELETE FILE (_cArq)
ENDIF
ENDIF
*/
RETURN _cArq

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³K210Regis ³ Autor ³ Fabio Fongaro  		  ³ Data ³10.23.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Executa o fechamento dos arquivos de trabalho e gera a     ³±±
±±³          ³ copia do arquivo paro drive A: se for a opcao escolhida    ³±±
±±³          ³                                             					  ³±±
±±³          ³                                             					  ³±±
±±³          ³ _cTrab  => ALIAS do arquivo de Exportacao    		        ³±±
±±³          ³ _cArq   => Diretorio e nome do arquivo de Exportacao       ³±±
±±³          ³ _cAlias => ALIAS do arquivo padrao          					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³Kexa210																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION K210Regis(_cTrab,_cArq,_cAlias)
LOCAL _cOrigem , _cDestino , _cFilial

// Variaveis
_cFilial := KNomUsr(_cAlias,1)

DbSelectArea(_cTrab)
DBGOTOP()

// Verifica se nao tem dados no arquivo gerado, e exclui o mesmo
IF EOF()
	DbSelectArea(_cTrab)
	DBCLOSEAREA(_cTrab)
	DELETE FILE (_cArq)
ELSE
	DbSelectArea(_cTrab)
	
	// Atualiza Filial
	IF Alltrim(FunName()) == "KEXA211" .AND. !EMPTY(KFILIAL(_cAlias))
		DBGOTOP()
		REPLACE ALL &_cFilial WITH aMatriz[1][2] // filial destino
	ENDIF
	
	// Fecha o arquivo de trabalho
	DbSelectArea(_cTrab)
	DBCLOSEAREA(_cTrab)
ENDIF

// Ajustes para o ALIAS principal
DbSelectArea(_cAlias)

// Verifica se foi criado um indice temporario
IF !EMPTY(cIndex)
	RETINDEX(_cAlias)
	DELETE FILE (cIndex)
	cIndex := ""
ENDIF

// Coloca na 1a. ordem do ALIAS
IF !("SX" $ _cAlias)
	DbSelectArea(_cAlias)
	DBCLOSEAREA(_cAlias)
	ChkFile(_cAlias) // Abre o arquivo no modo compartilhado
ENDIF
DbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Copia Arquivos para o Drive A:           						   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF nTipoExp == 2 .AND. FILE(_cArq) // Por Disquete
	_cOrigem  := _cArq
	_cDestino := "A:\" + ExtractFile(_cArq) // ExtractFile e uma funcao do Workflow, fonte WFSTD.PRW
	K210Copia(_cOrigem,_cDestino)
ENDIF
RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KCriaIndice ºAutor  ³ Fabio Fongaro    º Data ³  10-23-02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera o INDREGUA para o ALIAS especificado somando os       º±±
±±º          ³ campos MSEXP respectivos                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION KCriaIndice(_cAlias,_cChave)
LOCAL _cNomUsr

cIndex := CriaTrab(nil,.f.)

IF _cChave == NIL // se nao foi informada a chave
	IF Left(_cAlias,1) == "P"
		_cChave  := _cAlias+"_FILIAL"
		_cNomUsr := _cAlias+'_MSEXP'
	ELSE
		_cChave  := SubStr(_cAlias,2,2)+"_FILIAL"
		_cNomUsr := substr(_cAlias,2,2)+'_MSEXP'
	ENDIF
	_cChave += "+" + _cNomUsr
ENDIF

IndRegua(_cAlias,cIndex,_cChave,,,OemToAnsi(STR0032)+SPACE(1)+_cAlias)
nIndex := RETINDEX(_cAlias)

#IFNDEF TOP
	dbSetIndex(cIndex+OrdBagExt())
#ENDIF

DbSelectArea(_cAlias)
DbSetOrder(nIndex+1)
RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KTamUsr   ºAutor  ³ Fabio Fongaro      º Data ³  10-23-02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Devolve o tamanho do campo MSEXP              do ALIAS     º±±
±±º          ³ especificado                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION KTamUsr(_cAlias)
LOCAL _nCont     := 0
LOCAL _cCampo    := ""
LOCAL _nResp     := 0
LOCAL _cOldAlias := ALIAS()

DbSelectArea(_cAlias)

FOR _nCont  := 1 TO FCOUNT()
	_cCampo := FIELDNAME(_nCont)
	IF "_MSEXP"  $ _cCampo
		EXIT
	ENDIF
NEXT _nCont
_nResp := TamSX3(_cCampo)[1]

DbSelectArea(_cOldAlias)
RETURN _nResp

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KNomUsr   ºAutor  ³ Fabio Fongaro      º Data ³  10-23-02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Informa o nome dos campos FILIAL , MSEXP                   º±±
±±º          ³ de acordo com o ALIAS                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION KNomUsr(_cAlias,_nOpc)
LOCAL _nCont     := 0
LOCAL _cCampo    := ""
LOCAL _cOldAlias := ALIAS()

DbSelectArea(_cAlias)
FOR _nCont  := 1 TO FCOUNT()
	_cCampo := FIELDNAME(_nCont)
	
	// FILIAL
	IF _nOpc == 1 .AND. "_FILIAL" $ _cCampo
		EXIT
		// MSEXP
	ELSEIF _nOpc == 2 .AND. "_MSEXP"  $ _cCampo
		EXIT
	ENDIF
	_cCampo := ""
NEXT _nCont
RETURN _cCampo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KFILIAL   ºAutor  ³ Fabio Fongaro      º Data ³  10-23-02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Informa o xFilial dependendo se esta chamando pelo         º±±
±±º          ³ KEXA210 ou KEXA211.                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION KFILIAL(_cArea)
LOCAL _cResp  := SPACE(2)

_cArea := IIF( _cArea==NIL,ALIAS(),_cArea)

IF Alltrim(FunName()) == "KEXA211"
	IF !EMPTY(xFilial(_cArea)) // arquivo exclusivo
		IF aMatriz[1][3] // Se deseja utilizar a filial de destino
			_cResp := aMatriz[1][2]  // filial destino
		ELSE
			_cResp := aMatriz[1][1]  // filial origem
		ENDIF
	ENDIF
ELSE
	_cResp := xFilial(_cArea)
ENDIF
RETURN _cResp

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³valckeck³ Autor ³ Almeida               ³ Data ³ 18/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a utilizacao dos combos                     		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Kexa210(void)															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja - Especifico Kodak										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function valckeck(nChekAtu)
if !lMV_GRAVA
	Return(.T.)
Endif

If !lLibera       // Nao deixa ficar pedido a senha todas as vezes.
	//	#define STR0087 "Para alterar os arquivos que seram exportados a senha dever ser do Superior ou do Administrador"
	IF !KSENHAU(STR0087,.F.)
		cVariavel:="lCheck"+alltrim(str(nChekAtu))
		&(cVariavel) := If(&(cVariavel),.F.,.T.) // Altero o objeto
		oVariavel:="oCheck"+alltrim(str(nChekAtu))
		&(oVariavel):Refresh()
		RETURN(.f.)
	Else
		lLibera:=.T.
	Endif
Endif
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ config	³ Autor ³ Almeida               ³ Data ³ 18/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava as configuracoes solicitadas pelo Adm.         		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Kexa210(void)															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja - Especifico Kodak										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function config()
Local nX

//		#define STR0088 "Para gravar a configuracao a senha dever ser do Superior ou do Administrador"
IF !KSENHAU(STR0088,.F.)
	RETURN NIL
Endif

For nX= 1 to LEN(aCheck)
	cVariavel:="lCheck"+alltrim(str(nX))
	if &cVariavel
		cExport := cExport + strzero(nX,3)
	Endif
Next

DbSelectArea("PE3")
DbSetOrder(1)
IF DBSEEK(xFilial("PE3"))
	Reclock("PE3",.F.)   // Alterar
ELSE
	Reclock("PE3",.T.)   // Alterar
Endif
PE3->PE3_FILIAL:=XFILIAL("PE3")
PE3->PE3_EXPORT:=cExport
MsUnlock()

//	#define STR0089 "Nova Configuracao de arquivos a serem Exportados gravado"
//	#define STR0090 "com sucesso."
MsgInfo(STR0089+CHR(13)+STR0090)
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

If lMV_GRAVA
	If !lLibera       // Nao deixa ficar pedido a senha todas as vezes.
		//#define STR0087 "Para alterar os arquivos que seram exportados a senha dever ser do Superior ou do Administrador"
		IF !KSENHAU(STR0087,.F.)
			lAllAcesso := If(lAllAcesso,.F.,.T.) // Altero o objeto
			oAllAcesso:Refresh()
			RETURN(.f.)
		Else
			For x := 1 To nCHECKBOX
				oVariavel:="oCheck"+alltrim(str(X))
				&(oVariavel):Refresh()
			Next
			lLibera:=.T.
		Endif
	Endif
Endif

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

