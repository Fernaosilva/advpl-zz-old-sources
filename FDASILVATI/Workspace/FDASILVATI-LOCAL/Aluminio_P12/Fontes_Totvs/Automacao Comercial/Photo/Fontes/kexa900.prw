#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TBICONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ KEXA900  ³Autor  ³ Marcelo L. Hruschka   ³      | 08/08/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Servidor de aplica‡Ao para Microterminais - Gradual        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Trabalha em conjunto com o Sigaloja                        ³±±
±±³          ³ Espec¡fico para a Kodak.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracoes³ Marcelo L. Hruschka - 23/01/2002                           ³±±
±±³          ³ Colocado verificacao da quantidade de estacoes para liberar³±±
±±³          ³ ou nao o uso da rotina. (Login / Logoff).                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
                                                                                   
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Defines para os acessos indexados as vari veis gerenciais da rede ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#define POS    posicao [terminal+1]	// Posicao de execucao do programa
#define SOURCE SourceCa[terminal+1]	// Origem da chamada
#define KPIC   pikture [terminal+1]	// Picture de teclado
#define KBD    teclado [terminal+1]	// Variavel com input de teclado
#define WAITT  waitkbd [terminal+1]	// Flag de aguardo de entrada de dados
#define PPIC   pospic  [terminal+1]	// Posicao a receber na pictm10l79 teclado
#define PPRN   pprinter[terminal+1]
#define SPRN   sprinter[terminal+1]
#define PINP   pinpos  [terminal+1]
#define PINS   sinpos  [terminal+1]
#define POUTP  poutpos [terminal+1]
#define POUTS  soutpos [terminal+1]
#define DESVIO nDesvio [terminal+1]
#define DESDEL nDesdel [terminal+1]
#define SEGANT aSegAnt [terminal+1]	// Segundos anteriores
#define DELAY  NumDelay[terminal+1]	// N£mero de segundos que deseja-se esperar
#define PICANT aPicAnt [terminal+1]	// Picture anterior

#define ESC    27
#define BKSP    8
#define SUBTOT 81					// Tecla Q
#define FINVDA 87					// Tecla W

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ #DEFINES para uso da aplica‡ao.                                         ³
//³ Uma conven‡ao adotada ‚ que toda a vari vel que conter um I no final do ³
//³ nome possui o controle de itens, ou seja, ‚ um array bi-dimensional.    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#define _sOpcao   _aOpcao  [terminal+1] 		 // Opcao escolhida pelo usuario
#define _lOk      _aOk     [terminal+1]        // Armazena retorno do dbSeek
#define _sI       _aI      [terminal+1]        // variavel utilizada no for 
#define _sCodVen  _aCodVen [terminal+1]        // C¢digo do vendedor
#define _sEnvelo  _aEnvelo [terminal+1]        // Envelope
#define _sClient  _aClient [terminal+1]        // Cliente
#define _sNomCli  _aNomCli [terminal+1]        // Cliente - Nome temporario
#define _sCliTab  _aCliTab [terminal+1]        // Cliente - Tabela de preco
#define _sTipCli  _aTipCli [terminal+1]        // Cliente - Tipo
#define _sTelCli  _aTelCli [terminal+1]        // Cliente - Telefone        
#define _sQtdPro  _aQtdPro [terminal+1]        // Quantidade do produto
#define _sCodPro  _aCodPro [terminal+1]        // Codigo do produto
#define _sCodPr2  _aCodPr2 [terminal+1]        // Codigo do produto
#define _sQtdPr2  _aQtdPr2 [terminal+1]        // Codigo do produto
#define _sItePro  _aItePro [terminal+1]        // Item do Produto  
#define _sProTmp  _aProTmp [terminal+1]        // Produto temporario
#define _sIteTmp  _aIteTmp [terminal+1]        // Item temporario
#define _sQtdTmp  _aQtdTmp [terminal+1]        // Quantidade temporario
#define _sDesPro  _aDesPro [terminal+1]        // Descricao do Produto
#define _sTesPro  _aTesPro [terminal+1]        // TES do produto        
#define _sCfoPro  _aCfoPro [terminal+1]        // CFO do produto        
#define _sUniPro  _aUniPro [terminal+1]        // Unidade do produto   
#define _sLocPro  _aLocPro [terminal+1]        // Local padrao do produto
#define _sVlrTmp  _aVlrTmp [terminal+1]        // Valor unitario temporario
#define _sPOSVLR  _aPosVlr [terminal+1]        // Posicao para calculo do preco kit
#define _sVlrPro  _aVlrPro [terminal+1]        // Valor unitario temporario
#define _sMiniLa  _aMiniLa [terminal+1]        // Codigo do Minilab
#define _sConRev  _aConRev [terminal+1]        // Contador de Revelacao inicial
#define _sConImp  _aConImp [terminal+1]        // Contador de Impressao inicial
#define _sRevFim  _aRevFim [terminal+1]        // Revecao final do dia anterior
#define _sImpFim  _aImpFim [terminal+1]        // Impressao final do dia anterior
#define _sStaEnv  _aStaEnv [terminal+1]        // Status do Envelope
#define _sStaDes  _aStaDes [terminal+1]        // Descricao do Status
#define _sQtdPre  _aQtdPre [terminal+1]        // Quantidade precificada
#define _sHistor  _aHistor [terminal+1]        // Grava ou nao o historico na precificacao
#define _sSubTot  _aSubTot [terminal+1]        // SubTotal temporario
#define _sSubTmp  _aSubTmp [terminal+1]        // SubTotal TXT
#define _sVlrEnv  _aVlrEnv [terminal+1]        // Valor do Envelope Temporario
#define _sStaAnt  _aStaAnt [terminal+1]        // Status anterior
#define _sStaDep  _aStaDep [terminal+1]        // Status depois  
#define _sFatCli  _aFatCli [terminal+1]        // Tipo de faturamento do Cliente.
#define _sNumSL1  _aNumSl1 [terminal+1]        // Numero do SL1
#define _sGrvNum  _aGrvNum [terminal+1]        // Encontrou o numero do SL1
#define _sRevQtd  _aRevQtd [terminal+1]        // Quantidade de Revelacoes
#define _sCopQtd  _aCopQtd [terminal+1]        // Quantidade de Copias
#define _sTipGer  _aTipGer [terminal+1]        // Tipo de Geral
#define _sTipPro  _aTipPro [terminal+1]        // Tipo do Produto
#define _sProTem  _aProTem [terminal+1]        // Promocao
#define _sBriTem  _aBriTem [terminal+1]        // Brinde
#define _sBriCod  _aBriCod [terminal+1]        // Brinde
#define _sBriQtd  _aBriQtd [terminal+1]        // Brinde
#define _sBriIte  _aBriIte [terminal+1]        // Brinde
#define _sBriVlr  _aBriVlr [terminal+1]        // Brinde

Function KEXA900(cEmp,cFilTrab)

LOCAL   Mv_MicTerm, lUsaTerm, cNumTer, cDelay, cPorta, aParam, nI, nHandle
PRIVATE lLista    // Ativa ou nao a opcao de Lista   ][
/* Variaves utilizadas pelo KRMS/Microterminal */
   Private _lGrCont   := .T.   // Variavel que contralo acesso ao KEXA450, contadores de minilab
   Private _lGrFatB   := .T.   // Variavel que controla acesso ao KEXA310, faturamento em batch
   Private _lGrItem   := .T.   // Variavel que controla acesso ao KEXA310, faturamento em batch   
   Private _lGrEnve   := .T.   // Variavel que controla acesso ao KEXA310, faturamento em batch   
   Private _lGrProm   := .T.
   Private _lGrCabe   := .T.
   Private _lHisPre   := .T.
   Private _lGrPrec   := .T.
   Private _lBriDel   := .T.   
   Private _lRetPreco := .T.   // Variavel que controla rotina de retorno de preco
   Private _mvCliPad  
   Private _mvVendPad  
   Private _mvFatKits
   Private _mvTabPad 
   Private _mvAutenti
   Private _mvMictAut
   Private _mvMictPim
   Private _mvMictPro
	Private _cImpInicial
	Private _cImpFinal
	Private _lTrunca
   Private _nTerLog := 0  // Qtd de microterminais "logados"
   Private _nTotLog := 10 // Val(Substr(GetNewPar("MV_MICTERM","F/32/400/1/T"),3,2)) // 10  // Qtd total de acessos simultaneos, permitidos
   Private _nRemLog := 0  // Qtd de remotes/estacoes abertas no momento.
/* Fim das variaveis */


FErase("LJMICTER.FIM") // Apaga arquivo de finalização pendente
If File("LJMICTER.WRK")
   ConOut("Controle de Microterminal ja estava rodando")
   Return .F.
EndIf

nHandle := FCreate("LJMICTER.WRK")
If nHandle == -1
   ConOut("Nao consegui criar o arquivo LJMICTER.WRK para iniciar o Controle de Microterminais")
   Return (.F.)
EndIf
FWrite(nHandle,"Controle de Microterminais iniciado.")
FClose(nHandle)

// Se a empresa esta vazia, entÆo o default ‚ 99
If cEmp == Nil
   cEmp := "99"
EndIf

// Se a filial estiver vazia, entÆo o default ‚ 01
If cFilTrab == NIL
   cFilTrab := "01"
EndIf

ConOut ( "Iniciando Controle de Terminais...")  

PREPARE ENVIRONMENT EMPRESA cEmp FILIAL cFilTrab TABLES   "SB0" , "SB1" ,;
"SA1" , "SA3" , "PA1" , "PA2" , "PA5" , "SLK" , "PB5" , "PB7" , "PB8", "PC6",;
"SC5" , "SC6" , "SC9" , "SF4"


Mv_MicTerm := GetNewPar("MV_MICTERM","F/32/400/1/T")
lUsaterm   := If(Substr(Mv_MicTerm,1,1)=="T", .T., .F.)

If !lUsaTerm 
   FErase("LJMICTER.WRK")
   Return (.F.)
EndIf
aParam := {}


If ! Right(Mv_MicTerm,1) == "/"
	Mv_MicTerm += "/"
EndIf

For nI := 1 to 4
	Mv_MicTerm := Substr(Mv_MicTerm,At("/",Mv_MicTerm)+1,Len(Mv_MicTerm))
	aAdd(aParam, Substr(Mv_MicTerm,1,At("/",Mv_MicTerm)-1))
Next nI

cNumTer := aParam[1]
cDelay  := aParam[2]
cPorta  := aParam[3]
lLista  := IIf(aParam[4]=="T", .T., .F.) 

PRIVATE Mv_LjPorIm  := GetMv("MV_LJPORIM") // Porta para impressao do cupom
PRIVATE Mv_LjDcMax  := GetMv("MV_LJDCMAX") // Desconto maximo permitido
//Private cTerBal     := GetMV("MV_TERBAL")
PRIVATE nNumTer     := Val(cNumTer)
PRIVATE lMostrou    := .F.
PRIVATE lGetSxeNum  := .F.

/* GetMv utilizado no TER00 */
   _mvCliPad  := GetMv("MV_CLIPAD")
   _mvVendPad := GetMv("MV_VENDPAD")
   _mvFatKits := GetMv("MV_FATKITS")
   _mvTabPad  := GetMv("MV_TABPAD")
   _mvAutenti := GetMv("MV_AUTENTI")
   _mvMictAut := GetNewPar("MV_MICTAUT","99/99")
   _mvMictPim := GetNewPar("MV_MICTPIM","PARALELA")      
   _mvMictPro := GetNewPar("MV_MICTPRO",.F.)         
	_cImpInicial  := Alltrim(GetNewPar("MV_MICTINI",""))	//Comando inicial para habilitar autenticacao
	_cImpFinal 	  := Alltrim(GetNewPar("MV_MICTFIM",""))	//Comando final para desabilitar autenticacao   
	_lTrunca  := GetNewPar("MV_KTRUNCA",.F.)		//Parametro que define se ira truncar o calculo do desconto. Ex: 0,525 - truncado para 0,52   
/* fim */



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa vari veis para uso da rede de microterminais ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
waitkbd  := array(32)    // Flag de aguardando entrada de teclado
teclado  := array(32)    // Buffer de teclado
pikture  := array(32)    // Picture de teclado
pospic   := array(32)    // Posicao na picture de teclado
posicao  := array(32)    // Posicao na execucao do programa
SourceCa := array(32)    // Origem da chamada
pprinter := array(32)    // Area para armazenamento de impressao paralela
sprinter := array(32)    // area para armazenamento de impressao serial
pinpos   := array(32)    // Posicao de entrada no array impressao paralela
sinpos   := array(32)    // Posicao de entrada no array impressao serial
poutpos  := array(32)    // Posicao de saida no array impressao paralela
soutpos  := array(32)    // Posicao de saida no array impressao serial
nDesvio  := array(32)    // N£mero da pr¢xima POS que o fluxo deve ser desviado
nDesdel  := array(32)    // N£mero da pr¢xima POS, caso seja precionado DEL    
aSegAnt  := array(32)    // Segundos anteriores
NumDelay := array(32)    // N£mero de segundos que deseja-se esperar
aPicAnt  := array(32)    // Picture anterior

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari veis utilizadas pelas procedures ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_aOpcao  := array(32)          // Opcao do menu escolhida
_aOk     := array(32)          // Retorno do dbseek       
_aI      := array(32)          // Controle do For         
_aCodVen := array(32)          // Codigo Vendedor
_aEnvelo := array(32)          // Envelope
_aClient := array(32)          // Codigo Cliente
_aNomCli := array(32)          // Nome do Cliente (temporario)
_aCliTab := array(32)          // Tabela de Preco do Cliente (temporario)
_aTipCli := array(32)          // Tipo do cliente
_aTelCli := array(32)          // Telefone do Cliente
_aProTmp := array(32)          // Produto temporario
_aQtdTmp := array(32)          // Quantidade temporario
_aVlrTmp := array(32)          // Valor Unitario temporario
_aItePro := array(32)          // Item produto
_aQtdPro := array(32)          // Quantidade
_aCodPro := array(32)          // Codigo Produto
_aCodPr2 := array(32)          // Codigo Produto
_aQtdPr2 := array(32)          // Codigo Produto
_aMiniLa := array(32)          // Item produto
_aConRev := array(32)          // Quantidade
_aConImp := array(32)          // Codigo Produto
_aRevFim := array(32)          // Quantidade
_aImpFim := array(32)          // Codigo Produto
_aStaEnv := array(32)			// Status
_aStaDes := array(32)			// Descricao do Status
_aQtdPre := array(32)			// Quantidade precificada
_aHistor := array(32)			// Quantidade precificada
_aSubTot := array(32)			// SubTotal temporario
_aVlrEnv := array(32)			// Valor do Envelope temporario
_aSubTmp := array(32)			// SubTotal txt
_aStaAnt := array(32)			// Status anterior
_aStaDep := array(32)			// Status depois
_aFatCli := array(32)			// Tipo de Faturamento do cliente
_aPosVlr := array(32)			// Preco Zerado no Kit
_aNumSl1 := array(32)          // Numero do SL1
_aGrvNum := array(32)          // Gerou o numero
_aDesPro := array(32)			// Descricao do produto
_aTesPro := array(32)          // TES do produto
_aCfoPro := array(32)          // CFO do produto
_aUniPro := array(32)			// Unidade
_aLocPro := array(32)			// Local Pradrao
_aVlrPro := array(32)			// Valor unitario do produto
_aRevQtd := array(32)          // Qtd Revelacao
_aCopQtd := array(32)          // Qtd Copias
_aTipGer := array(32)          // Tipo da precificacao
_aTipPro := array(32)          // Tipo do produto
_aIteTmp := array(32)          // Item temporario
_aProGrv := array(32)          // Promocao
_aProTem := array(32)          // Promocao
_aBriTem := array(32)          // Brinde
_aBriCod := array(32)          // Brinde
_aBriQtd := array(32)          // Brinde
_aBriIte := array(32)          // Brinde
_aBriVlr := array(32)          // Brinde

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari vel que indica o terminal que est  sendo tratado a cada instante. ³ 
//³ Se for usada como vari vel para indexa‡ao dos vetores, permitir  que a ³ 
//³ programa‡ao fique mais simples e que nao haja mistura dos dados entre  ³ 
//³ os terminais.                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Terminal := 0           

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Rotinas de inicializa‡ao da estrutura de controle da rede de terminais ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

handle  := fopen( "gradevic", FO_READWRITE )
PRIVATE helpstr := "şT" + StrZero(Val(cDelay), 5, 0)	// Vari vel de apoio para a fun‡ao GFlushPrn
fwrite( handle, helpstr, Len(helpstr) )

// Seta qual a porta est  a comutadora
helpstr := "şP" + cPorta
fwrite( handle, helpstr, len(helpstr) )

CursorArrow()

Do While terminal < nNumTer
	
	POS   := 1             // Define a posi‡Æo inicial de entrada no programa
	WAITT := 0             // Inicializa o buffer de teclado
	PINP  := 0             // Inicializa entrada de impressÆo paralela
	PINS  := 0             // Inicializa entrada de impressÆo serial
	POUTS := 0             // Inicializa saida de impressao paralela
	POUTP := 0             // Inicializa saida de impressÆo serial
	PPRN  := ""            // Inicializa o vetor de paralela
	SPRN  := ""            // Inicializa o vetor de serial
	GClear()               // Envia dois apagamentos de display para que o
	GClear()               // Terminal possa ficar sincronizado com o PC
	lNumOrc := .F.         // NÆo pegou o N£mero do Or‡amento
	SEGANT  := "00"        // Zera vari vel de controle do Delay
	DELAY   := 0           // Zera o tempo de espera
	sNumOrc := Space(6)    // Zera o N£mero de Or‡amento
	
	Terminal ++
	
EndDo

While .T.

	If KillApp() .or. File("LJMICTER.FIM")
		If Finter()
			Exit
	 	EndIf
	EndIf
	Sleep(10)

	If !lGetSxeNum
		Terminais()
	Endif

End   

FErase("LJMICTER.FIM")
FErase("LJMICTER.WRK")

ConOut("Controle de Microterminais finalizado...")

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Terminais ³ Autor ³ F bio Pessoa / Gustavo³ Data ³ 02/11/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Processa a fun‡Æo principal para os 32 terminais           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaTer                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Terminais()
Local nCont

// Promove o Polling dos terminais
i := 0
Do While i < nNumTer
	TER00(i)
	i := i + 1
EndDo

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ Ter00    ³ Autor ³ Marcelo L. Hruschka   ³ Data ³ 02/11/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Programa principal, cont‚m 4 op‡oes:				          ³±±
±±³          ³ Envelope (Captacao e Precificacao) / Orcamento / Precos    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ter00( NumTerm )                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NumTerm - N£mero do Terminal                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ter00( NumTerm )

Local _iRet
Terminal := NumTerm
Gflushprn()             

Private VelhoSeg := ""
Private DELAY    := 0

If POS == 001
	
	gClear()
	gDisplay("L O G I N  -  Microterminais")
	gPosCur(1,0)
	gDisplay("            Tecle <ENTER> para continuar")
	GGet( "X@" )
	HelpStr := Time()
	POS     := 501
	DESVIO  := 002
	DESDEL  := 002
	
ElseIf POS == 002
	
	// Caculo do numero de estacoes / Permissao para continuar
	gClear() 
	gDisplay("Aguarde... Verificando Microterminais...")
	LoginTer()
	If _nTerLog + _nRemLog + 1 > _nTotLog    // _nTerLog (Total ate o momento)
		gClear()
		gDisplay("AVISO: Excesso de Estacoes.")
		gPosCur(1,0)
		gDisplay("Total: " + StrZero(_nTotLog,3) + " Remote: " + StrZero(_nRemLog,3) + " Microterminais: " + StrZero(_nTerLog,3) )
		gGet( "X@" )
		POS := 501
		DESVIO := 001
		DESDEL := 001
	Else
	   _nTerLog++
		POS := 011
	Endif
	
ElseIf POS == 005

	gClear()
	gDisplay("Aguarde... encerrando microterminal...")
	_nTerLog := _nTerLog - 1
	POS := 001
	
ElseIf POS == 011
	
	_sOpcao := ""				// Op‡ao escolhida pelo usu rio
	GClear()
	gDisplay( "Captacao  Precificacao  Orcamento  pReco" )
	gPosCur ( 1, 0 )
	gDisplay( "Logoff" )
	
	GGet( "X@" )
	HelpStr := Time()
	POS     := 012
	SOURCE  := 0
	
ElseIf POS == 012
	
	If GtrTecla()
		If KBD == CHR(ESC) .Or. KBD == ""
			POS := 011
		Else
			_sOpcao := KBD
			Do Case
				Case _sOpcao == "C"   // Captacao
					POS := 100
				Case _sOpcao == "P"   // Precificacao
					POS := 200
				Case _sOpcao == "I"   // Precificacao
					POS := 600
				Case _sOpcao == "O"   // Orcamento
					POS := 300
				Case _sOpcao == "R"   // Consulta de Precos
					POS := 400
				Case _sOpcao == "L"   // Consulta de Precos
					POS := 005
				OtherWise				 // Msg Erro opcao invalida
					POS := 013
			EndCase
		EndIf
	EndIf
	
ElseIf POS == 013      // Erro da opcao escolhida
	
	_sOpcao := ""				// Op‡ao escolhida pelo usu rio
	GClear()
	GDisplay( "Opcao escolhida foi invalida!!!  Utilize" )
	GPosCur ( 1,0 )
	GDisplay( "apenas (C/P/O/R/L). Tecle <ENTER>" )
	GGet( "X@" )
	HelpStr := Time()
	POS     := 501
	DESVIO  := 011
	DESDEL  := 011
	SOURCE  := 0
	
	
	
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Captacao de Envelopes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
ElseIf POS == 100
	
	_sOpcao := ""				// Op‡ao escolhida pelo usu rio
	GClear()
	GDisplay( "Envelope: " )
	GPosCur ( 0, 10 )
	GGet( "9999999999@" )
	POS     := 101
	SOURCE  := 0
	
ElseIf POS == 101
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 011
		ElseIf KBD == "" .or. Val(KBD) = 0
			POS := 100
		Else
			_sEnvelo := StrZero(Val(KBD),10)
			POS := 102
		Endif
	Endif
	
ElseIf POS == 102
	_sRevQtd	:= 0
	_sCopQtd := 0	
	GClear()
	GDisplay( "Envelope: " + _sEnvelo )
	GPosCur( 0, 23 )
	GDisplay( "Cliente: " )
	GGet( "XXXXXXXX@" )
	POS := 103
	
ElseIf POS == 103
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 100
		Else
			If Empty(KBD)
				_sClient := Trim(_mvCliPad) + "01"
			Else
				_sClient := Trim(KBD)
				If Len(_sClient) < 6
					_sClient := PadR(_sClient,6," ") + "01"
				ElseIf Len(Trim(_sClient)) == 6
					_sClient := _sClient + "01"
				Endif
			Endif
			GPosCur( 0,32 )
			GDisplay( _sClient )
			DbSelectArea("SA1")
			DbSetOrder(1)
			_lOk := dbSeek( xFilial("SA1") + _sClient )
			If _lOk
				gPosCur ( 1,0 )
				gDisplay ( SA1->A1_NOME )
				_sNomCli := SA1->A1_NOME
				_sCliTab := SA1->A1_TABELA
				_sTelCli := IIF(Empty(SA1->A1_TEL),"0",SA1->A1_TEL)
				POS := 501
				DESVIO := 104
				DESDEL := 102
				GPosCur( 1,39 )
				GGet("X@")
			Else
				gPosCur ( 1,0 )
				gDisplay ( "Cliente nao cadastrado!" )
				POS := 501
				DESVIO := 102
				DESDEL := 102
				GPosCur( 1,39 )
				GGet("X@")
			Endif
		Endif
	Endif
	
ElseIf POS == 104
	
	DbSelectArea("PA1")
	DbSetOrder(1)
	_lOk := DbSeek( xFilial("PA1") + _sEnvelo + _sClient )
	If _lOk
		gPosCur ( 1,0 )
		gDisplay ( "Envelope ja foi registrado !!!" )
		POS := 501
		DESVIO := 100
		DESDEL := 100
		GPosCur( 1,39 )
		GGet("X@")
	Else
		POS := 105
	Endif
	
	
ElseIf POS == 105
	
	GPosCur( 1,0 )
	GDisplay( "                                        " )
	GPosCur( 1,0 )
	GDisplay( "Vendedor: " )
	GGet( "XXXXXX@" )
	POS := 106
	
ElseIf POS == 106
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 102
		Else
			If Empty(KBD)
				_sCodVen := Trim(_mvVendPad)
				GPosCur ( 1,10 )
				GDisplay( _sCodVen )
			Else
				_sCodVen := Trim(KBD)
			Endif
			DbSelectArea("SA3")
			DbSetOrder(1)
			_lOk := dbSeek( xFilial("SA3") + _sCodVen )
			If _lOk
				gPosCur ( 1,17 )
				gDisplay ( "- " + Substr(SA3->A3_NOME,1,21))
				POS := 501
				DESVIO := 107
				DESDEL := 105
				GPosCur( 1,39 )
				GGet("X@")
			Else
				gPosCur ( 1,17 )
				gDisplay ( "- Vendedor inexistente!" )
				POS := 501
				DESVIO := 105
				DESDEL := 105
				GPosCur( 1,39 )
				GGet("X@")
			Endif
		Endif
	Endif
	
ElseIf POS == 107
	GPosCur( 1,0 )
	GDisplay( "                                        " )
	GPosCur( 1,0 )
	GDisplay( "Nome: " )
	GPosCur ( 1, 6 )
	GGet( "XXXXXXXXXXXXXXXX@" )
	POS := 108
	
ElseIf POS == 108
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 104
		Else
			If !Empty(KBD)
				_sNomCli := KBD
			Else
				GPosCur( 1,6 )
				GDisplay( Substr(_sNomCli,1,16) )
			Endif
			POS := 109
		Endif
	Endif
	
ElseIf POS == 109
	
	GPosCur( 1,23 )
	GDisplay( "Fone: " )
	GPosCur ( 1, 29 )
	GGet( "99999999999@" )
	POS     := 110
	
ElseIf POS == 110
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 107
		Else
			If ! Empty(KBD)
				_sTelCli := KBD
			Endif
			POS := 111
		Endif
	Endif
	
ElseIf POS == 111
	GrCabEnv()
	_sItePro := 0
	_sSubTot := 0
	POS := 112
	
ElseIf POS == 112
	
	GClear()
	GPosCur( 1,24 )
	_sSubTmp := Padl(Int(_sSubTot),6," ") + "," + Padr(Substr(AllTrim(Str(Round(_sSubTot-Int(_sSubTot),2))),3,2),2,"0")
	GDisplay( "Total: " + _sSubTmp )
	GPosCur( 0,0 )
	GDisplay("Quantidade: ")
	GGet( "999@" )
	POS     := 113
	
ElseIf POS == 113
	
	If GtrTecla()
		If KBD == CHR(ESC)
			gClear()
			POS := 100
		ElseIf Val(KBD) == 0 .or. KBD == ""
			POS := 112
		Else
			_sQtdPro := Val(KBD)
			POS := 114
		Endif
	Endif
	
ElseIf POS == 114
	
	GPosCur( 1,0 )
	GDisplay( "                                        " )
	GPosCur( 0,17 )
	GDisplay( "Codigo:                " )
	GPosCur( 0,25 )
	GGet( "XXXXXXXXXXXXXXX@" )
	POS     := 115
	
ElseIf POS == 115
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 112
		ElseIf Empty(KBD)
			POS := 114
		Else
			_sCodPro := KBD
			DbSelectArea("SB1")
			DbSetOrder(1)
			_lOk := DbSeek( xFilial("SB1") + _sCodPro )
			If _lOk
				GPosCur( 1,0 )
				GDisplay( SB1->B1_DESC )
				DESVIO := 116
				DESDEL := 114
				POS := 501
				GPosCur( 1,39 )
				GGet( "X@" )
			Else
				DbSelectArea("SLK")
				DbSetOrder(1)
				_lOk := DbSeek( xFilial("SLK") + _sCodPro )
				If _lOk
					_sCodPro := SLK->LK_CODIGO
					DbSelectArea("SB1")
					DbSetOrder(1)
					_lOk := DbSeek( xFilial("SB1") + _sCodPro )
					If _lOk
						GPosCur( 0,25 )
						GDisplay( _sCodPro )
						GPosCur( 1,0 )
						GDisplay( SB1->B1_DESC )
						DESVIO := 116
						DESDEL := 114
						POS := 501
						GPosCur( 1,39 )
						GGet( "X@" )
					Else
						gPosCur ( 1,0 )
						gDisplay ( "Produto nao cadastrado !!!" )
						DESVIO := 114
						DESDEL := 114
						POS := 501
						GPosCur( 1,39 )
						GGet( "X@" )
					Endif
				Else
					gPosCur ( 1,0 )
					gDisplay ( "Produto nao cadastrado !!!" )
					DESVIO := 114
					DESDEL := 114
					POS := 501
					GPosCur( 1,39 )
					GGet( "X@" )
				Endif
			Endif
		Endif
	Endif
	
ElseIf POS == 116  // Validacao do Preco de Venda
	
	DbSelectArea("PB5")
	DbSetOrder(1)
	_lOk := DbSeek( xFilial("PB5") + _sCodPro, .F.) .and. Upper(Trim(_mvFatKits)) == "S"
	If _lOk   // E' um kit
		// O Preco sera solicitado na gravacao caso for necessario
		POS := 120
	Else
		DbSelectArea("SB0")
		DbSetOrder(1)
		_lOk := DbSeek( xFilial("SB0") + _sCodPro )
		If _lOk
//			_sVlrPro := &("SB0->B0_PRV" + _mvTabPad)
            _sVlrPro := RetPreco()
		Else
			_sVlrPro := 0
		Endif
		If _sVlrPro == 0
			POS := 117
		Else
			POS := 120
		Endif
	Endif
	
ElseIf POS == 117
	
	GPosCur( 1,0 )
	GDisplay( "                                        " )
	GPosCur( 1,0 )
	GDisplay( "Produto com preco Zerado: ")
	GGet( "999999.99@" )
	POS := 118
	
ElseIF POS == 118
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 114
		ElseIf Empty(KBD) .or. Val(KBD) == 0
			POS := 117
		Else
			_sVlrPro := Val(KBD)
			POS := 120
		Endif
	Endif
	
	
ElseIf POS == 120
	If _lGrItem
		_lGrItem := .F.
		_sProTem := .F.
		GrIteEnv()
		_lGrItem := .T.
		POS := 112
	Else
		POS := 120
	Endif
	
	
	
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Precificacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
ElseIf POS == 200
	
	GClear()
	GDisplay( "Digite o codigo do Mini-Lab: " )
	GPosCur ( 0, 29 )
	GGet( "XXXXXX@" )
	POS     := 201
	
ElseIf POS == 201
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 011
		ElseIf Empty(KBD)
			POS := 200
		Else
			_sMiniLa := Padr(Trim(KBD),6," ")
			DbSelectArea("PB7")
			DbSetOrder(1)
			_lOk := DbSeek( xFilial("PB7") + _sMiniLa )
			If _lOk
				DbSelectArea("PB8")
				DbSetOrder(2)
				_lOk := DbSeek( xFilial("PB8") + _sMiniLa + Dtos(dDataBase) )
				If _lOk
					If PB8->PB8_REVFIM > 0 .or. PB8->PB8_IMPFIM > 0 .or. !Empty(PB8->PB8_REFECH)
						gPosCur ( 1,0 )
						gDisplay ( "MiniLab ja foi fechado nesta data. Utilize outra Maquina MiniLab!!!" )
						DESVIO := 200
						DESDEL := 200
						POS := 501
						GPosCur( 1,39 )
						GGet( "X@" )
					Else
						POS := 208
					Endif
				Else
					gPosCur ( 1,0 )
					gDisplay ( "MiniLab fechado. Deseja abrir (S/N)? " )
					POS := 202
					GGet( "X@" )
				Endif
			Else
				gPosCur ( 1,0 )
				gDisplay ( "Maquina MiniLab nao cadastrada !!!" )
				DESVIO := 200
				DESDEL := 200
				POS := 501
				GPosCur( 1,39 )
				GGet( "X@" )
			Endif
		Endif
	Endif
	
ElseIf POS == 202
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 200
		ElseIf KBD == "S"
			DbSelectArea("PB8")
			Do While .T.
				If Bof()
					_sRevFim := NIL
					_sImpFim := NIL
					Exit
				Else
					DbSkip(-1)
					If _sMiniLa == PB8->PB8_NUMMAQ
						_sRevFim := PB8->PB8_REVFIM
						_sImpFim := PB8->PB8_IMPFIM
						Exit
					Endif
				Endif
			Enddo
			POS := 203
		Else
			POS := 200
		Endif
	Endif
	
ElseIf POS == 203
	
	GClear()
	GDisplay( "Abertura do MiniLab : " + _sMiniLa )
	GPosCur( 1,0 )
	GDisplay( "Rev.Inicial: " )
	GGet( "999999@" )
	POS := 204
	
ElseIf POS == 204
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 200
		Else
			_sConRev := Val(KBD)
			POS := 205
		Endif
	Endif
	
ElseIf POS == 205
	
	GPosCur( 1, 21 )
	GDisplay( "Imp.Inicial: " )
	GGet( "999999@" )
	POS := 206
	
ElseIf POS == 206
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 203
		Else
			_sConImp := Val(KBD)
			POS := 207
		Endif
	Endif
	
ElseIf POS == 207
	
	If _sRevFim <> NIL .and. _sImpFim <> NIL
		If _sConRev <> _sRevFim .or. _sConImp <> _sImpFim
			gClear()
			gDisplay("Houve uma diferenca entre o fechamento,")
			gPosCur( 1,0)
			gDisplay("e a abertura de hoje. Confirma (S/N)? ")
			gGet("X@")
			POS := 270
		Else
			POS := 271
		Endif
	Else
		POS := 271
	Endif
	
ElseIf POS == 270
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 200
		ElseIf Empty(KBD)
			POS := 207
		ElseIf KBD == "S"
			POS := 271
		Else
			POS := 200
		Endif
	Endif
	
ElseIf POS == 271
	
	DbSelectArea("PB8")
	RecLock("PB8",.T.)
	Replace PB8_FILIAL with xFilial("PB8")
	Replace PB8_NUMMAQ with _sMiniLa
	Replace PB8_NOMMAQ with PB7->PB7_NOMMAQ
	Replace PB8_REVINI with _sConRev
	Replace PB8_IMPINI with _sConImp
	Replace PB8_DATA   with dDataBase
	Replace PB8_REABER with "MICROTERMINAL " + StrZero(Terminal,2)
	PB8->(DbCommit())
	PB8->(MsUnlock())
	POS := 208
	
ElseIf POS == 208
	
	_sOpcao := ""				// Op‡ao escolhida pelo usu rio
	GClear()
	GDisplay( "Envelope: " )
	GPosCur ( 0, 10 )
	GGet( "9999999999@" )
	POS := 209
	SOURCE := 0
	_sRevQtd := 0
	_sCopQtd := 0
	_lHisPre := .T.
	
ElseIf POS == 209
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 011
		ElseIf KBD == "" .or. Val(KBD) = 0
			POS := 208
		Else
			_sEnvelo := StrZero(Val(KBD),10)
			POS := 210
		Endif
	Endif
	
ElseIf POS == 210
	
	GClear()
	GDisplay( "Envelope: " + _sEnvelo )
	GPosCur( 0, 23 )
	GDisplay( "Cliente: " )
	GGet( "XXXXXXXX@" )
	POS     := 211
	
ElseIf POS == 211
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 208
		Else
			If Empty(KBD)
				_sClient := Trim(_mvCliPad) + "01"
			Else
				_sClient := Trim(KBD)
				If Len(_sClient) < 6
					_sClient := PadR(_sClient,6," ") + "01"
				ElseIf Len(Trim(_sClient)) == 6
					_sClient := _sClient + "01"
				Endif
			Endif
			GPosCur( 0,32 )
			GDisplay( _sClient )
			DbSelectArea("SA1")
			DbSetOrder(1)
			_lOk := dbSeek( xFilial("SA1") + _sClient )
			If _lOk
				gPosCur ( 1,0 )
				gDisplay ( SA1->A1_NOME )
				_sFatCli := SA1->A1_FATBAT
				_sNomCli := SA1->A1_NOME
				_sCliTab := SA1->A1_TABELA
				_sTelCli := IIF(Empty(SA1->A1_TEL),"0",SA1->A1_TEL)
				POS := 501
				DESVIO := 212
				DESDEL := 210
				GPosCur( 1,39 )
				GGet("X@")
			Else
				gPosCur ( 1,0 )
				gDisplay ( "Cliente nao cadastrado!" )
				POS := 501
				DESVIO := 210
				DESDEL := 210
				GPosCur( 1,39 )
				GGet("X@")
			Endif
		Endif
	Endif
	
ElseIf POS == 212
	
	DbSelectArea("PA1")
	DbSetOrder(1)
	_lOk := DbSeek( xFilial("PA1") + _sEnvelo + _sClient )
	_sItePro := 0
	_sHistor := .T.
	_sSubTot := 0
	If _lOk
		POS := 213
	Else
		_sStaAnt := " "
		_sStaDep := "P"
		POS := 234
	Endif
	
ElseIf POS == 213
	
	If _lBriDel
		_lBriDel := .F.
		DelBrinde()
		GPosCur( 1,0 )
		GDisplay( "                                        " )
		GPosCur( 1,0 )
		_sNomCli := Substr(PA1->PA1_NOMCLI,1,16)
		GDisplay( "Nome: " + _sNomCli )
		GPosCur( 1,23 )
		_sTelCli := Substr(PA1->PA1_TELCLI,1,11)
		GDisplay( "Fone: " + _sTelCli )
		_sStaEnv := PA1->PA1_FLGSTA
		POS := 501
		DESVIO := 214
		DESDEL := 210
		GPosCur( 1,39 )
		GGet("X@")
		_lBriDel := .T.
	Endif
	
ElseIf POS == 214
	
	If _sStaEnv == "P"
		_sStaAnt := "P"
		_sStaDep := "P"
		POS := 232
	ElseIf _sStaEnv == "R"
		_sStaAnt := "R"
		_sStaDep := "P"
		POS := 216
	Else
		POS := 215
	Endif
	
ElseIf POS == 215
	
	GPosCur( 1,0 )
	GDisplay( "                                        " )
	GPosCur( 1,0 )
	DbSelectArea("PC6")
	DbSetOrder(1)
	_lOk := DbSeek( xFilial("PC6") + _sStaEnv )
	If _lOk
		_sStaDes := PC6->PC6_DESCRI
	Else
		_sStaDes := "SEM STATUS"
	Endif
	GDisplay( "Envelope esta " + Trim(_sStaDes) + " !!" )
	POS := 501
	DESVIO := 208
	DESDEL := 208
	GPosCur( 1,39 )
	GGet("X@")
	
ElseIf POS == 216
	
	GClear()
	DbSelectArea("PA2")
	DbSetOrder(1)
	_sItePro := _sItePro + 1
	_lOk := DbSeek( xFilial("PA2") + _sEnvelo + _sClient + StrZero(_sItePro,2) )
	If _lOk
		_sProTmp := PA2->PA2_PRODUT
		_sQtdTmp := Padl(Int(PA2->PA2_QUANT),3," ")
		_sVlrPro := PA2->PA2_VRUNIT
		DbSelectArea("SB1")
		DbSetOrder(1)
		_lOk := DbSeek( xFilial("SB1") + _sProTmp )
		If _lOk
			_sTipPro := SB1->B1_PROD
			_sCodPro := SB1->B1_COD
			GDisplay( "Prod.: " + _sProTmp + " - "  + SB1->B1_DESC )
			GPosCur( 1,0 )
			GDisplay( "Qtd.Captada: " + _sQtdTmp)
			GPosCur( 1,20 )
			GDisplay( "Qtd.Real: " )
			GGet( "999@" )
			POS := 217
		Else
			GDisplay( "Problemas com este envelope/produto!" )
			POS := 501
			DESVIO := 208
			DESDEL := 208
			GPosCur( 1,39 )
			GGet("X@")
		Endif
	Else
		_sItePro := _sItePro - 1
		If _sItePro > 1
			POS := 221
		Else
			POS := 223
		Endif
	Endif
	
ElseIf POS == 217
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 216
		ElseIf Empty(KBD)
			_sQtdPre := Val(_sQtdTmp)
			_sQtdPro := _sQtdPre
			POS := 218
		Else
			_sQtdPre := Val(KBD)
			_sQtdPro := _sQtdPro
			POS := 218
		Endif
	Endif
	
ElseIf POS == 218
	
	If _lGrCabe
		_lGrCabe := .F.
		GrCabe( .F. , "P" )
		If _lHisPre
			_lHisPre := .F.
			GrHist( "P" )
		Endif
		_lGrCabe := .T.
		POS := 219
	Endif
	
ElseIf POS == 219
	
	// Promocao / Brinde
	If _sFatCli == "S" .and. _mvMictPro
		If _lGrProm
			_lGrProm := .F.
			_sProRet := Promocao(_sVlrPro)
			// Tratamento da Promocao
			// Array _sProRet   ------>  "D", Valor , " " , %
			//				  			  "V", Valor , " " , 0
			// 						  "B", Valor , Produto, Quantidade
			// 						  "N", Zero  , " " , Zero
			If Len(_sProRet) == 0
				_sProTem := .F.
			Else
				_iRet := 0
				_sBriTem := .F.
				For _iRet := 1 To Len(_sProRet)
					If _sProRet[_iRet,1] == "N"
						_sProTem := .F.
						Exit
					Else
						// Variaveis para o Valor...
						If _sProRet[_iRet,1] == "D" .or. _sProRet[_iRet,1] == "V"
							If _sProRet[_iRet,2] > 0
								_sVlrPro := _sProRet[_iRet,2]
							Endif
						Endif
						If _sProRet[_iRet,1] == "B"   // Brinde
							_sBriTem := .T.
							_sBriVlr := _sProRet[_iRet,2]
							_sBriCod := _sProRet[_iRet,3]
							_sBriQtd := _sProRet[_iRet,4]
						Endif
						// Final da declaracao.
						_sProTem := .T.
					Endif
				Next
			Endif
			_lGrProm := .T.
			POS := 220
		Endif
	Else
		_sProTem := .F.
		POS := 220
	Endif
	
ElseIF POS == 220
	
	If _lGrPrec
		_lGrPrec := .F.
		GrPrec()
		_lGrPrec := .T.
		POS := 216
	Endif
	
ElseIf POS == 221
	
	GClear()
	GDisplay( "<ENTER> incluir mais itens, ou <DEL>" )
	GPosCur( 1,0 )
	GDisplay( "encerra precificacao." )
	GPosCur( 1,24 )
	_sSubTmp := Padl(Int(_sSubTot),6," ") + "," + Padr(Substr(AllTrim(Str(Round(_sSubTot-Int(_sSubTot),2))),3,2),2,"0")
	GDisplay( "Total: " + _sSubTmp )
	GPosCur( 1,39 )
	POS := 501
	DESVIO := 223
	DESDEL := 250
	GPosCur( 1,39 )
	GGet("X@")
	
ElseIf POS == 222
	
	GClear()
	GDisplay( "Nao existe itens neste Envelope. Tecle" )
	GPosCur( 1,0 )
	GDisplay( "<ENTER> para continuar/inserir." )
	GPosCur( 1,39 )
	POS := 501
	DESVIO := 223
	DESDEL := 223
	GPosCur( 1,39 )
	GGet("X@")
	
ElseIf POS == 223
	
	GClear()
	GPosCur( 1,24 )
	_sSubTmp := Padl(Int(_sSubTot),6," ") + "," + Padr(Substr(AllTrim(Str(Round(_sSubTot-Int(_sSubTot),2))),3,2),2,"0")
	GDisplay( "Total: " + _sSubTmp )
	GDisplay("Quantidade: ")
	GGet( "999@" )
	POS := 224
	
ElseIf POS == 224
	
	If GtrTecla()
		If KBD == CHR(ESC)
			If _sItePro > 0
				gClear()
				POS := 250
			Else
				gClear()
				gDisplay("Envelope sem itens, impossivel encerrar!")
				POS := 501
				DESVIO := 223
				DESDEL := 223
				GPosCur( 1,39 )
				GGet("X@")
			Endif
		ElseIf Val(KBD) == 0 .or. KBD == ""
			POS := 223
		Else
			_sQtdPro := Val(KBD)
			POS := 225
		Endif
	Endif
	
ElseIf POS == 225
	
	GPosCur( 1,0 )
	GDisplay( "                                        " )
	GPosCur( 0,17 )
	GDisplay( "Codigo:                " )
	GPosCur( 0,25 )
	GGet( "XXXXXXXXXXXXXXX@" )
	POS := 226
	
ElseIf POS == 226
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 223
		ElseIf Empty(KBD)
			POS := 225
		Else
			_sCodPro := KBD
			DbSelectArea("SB1")
			DbSetOrder(1)
			_lOk := DbSeek( xFilial("SB1") + _sCodPro )
			If _lOk
				_sTipPro := SB1->B1_PROD
				GPosCur( 1,0 )
				GDisplay( SB1->B1_DESC )
				DESVIO := 227
				DESDEL := 225
				POS := 501
				GPosCur( 1,39 )
				GGet( "X@" )
			Else
				DbSelectArea("SLK")
				DbSetOrder(1)
				_lOk := DbSeek( xFilial("SLK") + _sCodPro )
				If _lOk
					_sCodPro := SLK->LK_CODIGO
					DbSelectArea("SB1")
					DbSetOrder(1)
					_lOk := DbSeek( xFilial("SB1") + _sCodPro )
					If _lOk
						_sTipPro := SB1->B1_PROD
						GPosCur( 0,25 )
						GDisplay( _sCodPro )
						GPosCur( 1,0 )
						GDisplay( SB1->B1_DESC )
						DESVIO := 227
						DESDEL := 225
						POS := 501
						GPosCur( 1,39 )
						GGet( "X@" )
					Else
						gPosCur ( 1,0 )
						gDisplay ( "Produto nao cadastrado !!!" )
						DESVIO := 225
						DESDEL := 225
						POS := 501
						GPosCur( 1,39 )
						GGet( "X@" )
					Endif
				Else
					gPosCur ( 1,0 )
					gDisplay ( "Produto nao cadastrado !!!" )
					DESVIO := 225
					DESDEL := 225
					POS := 501
					GPosCur( 1,39 )
					GGet( "X@" )
				Endif
			Endif
		Endif
	Endif
	
ElseIf POS == 227
	
	// Validacao do Preco de Venda
	DbSelectArea("PB5")
	DbSetOrder(1)
	_lOk := DbSeek( xFilial("PB5") + _sCodPro, .F.) .and. Upper(Trim(_mvFatKits)) == "S"
	If _lOk   // E' um kit
		POS := 231
	Else
		DbSelectArea("SB0")
		DbSetOrder(1)
		_lOk := DbSeek( xFilial("SB0") + _sCodPro )
		If _lOk
//			_sVlrPro := &("SB0->B0_PRV" + _mvTabPad)
           _sVlrPro := RetPreco()			
		Else
			_sVlrPro := 0
		Endif
		If _sVlrPro == 0
			POS := 228
		Else
			POS := 230
		Endif
	Endif
	
ElseIf POS == 228
	
	GPosCur( 1,0 )
	GDisplay( "                                        " )
	GPosCur( 1,0 )
	GDisplay( "Produto com preco Zerado: ")
	GGet( "999999.99@" )
	POS := 229
	
ElseIF POS == 229
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 225
		ElseIf Empty(KBD) .or. Val(KBD) == 0
			POS := 227
		Else
			_sVlrPro := Val(KBD)
			POS := 230
		Endif
	Endif
	
ElseIf POS == 230
	
	// Promocao / Brinde
	If _sFatCli == "S" .and. _mvMictPro
		If _lGrProm
			_lGrProm := .F.
			_sProRet := Promocao(_sVlrPro)
			// Tratamento da Promocao
			// Array _sProRet   ------>  "D", Valor , " " , %
			//				  			  "V", Valor , " " , 0
			// 						  "B", Valor , Produto, Quantidade
			// 						  "N", Zero  , " " , Zero
			If Len(_sProRet) == 0
				_sProTem := .F.
			Else
				_iRet := 0
				_sBriTem := .F.
				For _iRet := 1 To Len(_sProRet)
					If _sProRet[_iRet,1] == "N"
						_sProTem := .F.
						Exit
					Else
						// Variaveis para o Valor...
						If _sProRet[_iRet,1] == "D" .or. _sProRet[_iRet,1] == "V"
							If _sProRet[_iRet,2] > 0
								_sVlrPro := _sProRet[_iRet,2]
							Endif
						Endif
						If _sProRet[_iRet,1] == "B"   // Brinde
							_sBriTem := .T.
							_sBriVlr := _sProRet[_iRet,2]
							_sBriCod := _sProRet[_iRet,3]
							_sBriQtd := _sProRet[_iRet,4]
						Endif
						// Final da declaracao.
						_sProTem := .T.
					Endif
				Next
			Endif
			_lGrProm := .T.
			POS := 231
		Endif
	Else
		_sProTem := .F.
		POS := 231
	Endif
	
ElseIf POS == 231
	
	If _lGrItem
		_lGrItem := .F.
		GrCabe( .T. , "P" )
		If _sHistor
			_sHistor := .F.
			GrHist( "P" )
		Endif
		GrIteEnv()
		POS := 223
		_lGrItem := .T.
	Endif
	
ElseIf POS == 232
	
	GClear()
	GDisplay("Este Envelope ja foi precificado. Deseja")
	GPosCur( 1,0 )
	GDisplay("precifica-lo novamente (S/N)? ")
	POS := 233
	GGet( "X@" )
	
ElseIf POS == 233
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 208
		ElseIf Empty(KBD)
			POS := 232
		ElseIf KBD == "S"
			POS := 216
		Else
			POS := 208
		Endif
	Endif
	
ElseIf POS == 234
	
	GPosCur( 1,0 )
	GDisplay( "                                        " )
	GPosCur( 1,0 )
	GDisplay( "Vendedor: " )
	GPosCur ( 1, 10 )
	GGet( "XXXXXX@" )
	POS     := 235
	
ElseIf POS == 235
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 210
		Else
			If Empty(KBD)
				_sCodVen := Trim(_mvVendPad)
				GPosCur ( 1,10 )
				GDisplay( _sCodVen )
			Else
				_sCodVen := Trim(KBD)
			Endif
			DbSelectArea("SA3")
			DbSetOrder(1)
			_lOk := dbSeek( xFilial("SA3") + _sCodVen )
			If _lOk
				gPosCur ( 1,17 )
				gDisplay ( "- " + Substr(SA3->A3_NOME,1,21))
				POS := 501
				DESVIO := 236
				DESDEL := 234
				GPosCur( 1,39 )
				GGet("X@")
			Else
				gPosCur ( 1,17 )
				gDisplay ( "- Vendedor inexistente!" )
				POS := 501
				DESVIO := 234
				DESDEL := 234
				GPosCur( 1,39 )
				GGet("X@")
			Endif
		Endif
	Endif
	
ElseIf POS == 236
	GPosCur( 1,0 )
	GDisplay( "                                        " )
	GPosCur( 1,0 )
	GDisplay( "Nome: " )
	GPosCur ( 1, 6 )
	GGet( "XXXXXXXXXXXXXXXX@" )
	POS := 237
	
ElseIf POS == 237
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 234
		Else
			If !Empty(KBD)
				_sNomCli := KBD
			Else
				GPosCur( 1,6 )
				GDisplay( Substr(_sNomCli,1,16) )
			Endif
			POS := 238
		Endif
	Endif
	
ElseIf POS == 238
	
	GPosCur( 1,23 )
	GDisplay( "Fone: " )
	GPosCur ( 1, 29 )
	GGet( "99999999999@" )
	POS := 239
	
ElseIf POS == 239
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 236
		Else
			If ! Empty(KBD)
				_sTelCli := KBD
			Endif
			GrCabEnv()
			POS := 223
		Endif
	Endif
	
	
	
	
	
	
ElseIf POS == 250
	
	gClear()
	gDisplay( "Aguarde... gravando contadores.")
	If _lGrCont
		_lGrCont := .F.
		KEXA450( _sStaAnt, _sEnvelo, Substr(_sClient,1,6), Substr(_sClient,7,2), _sStaDep )
		_lGrCont := .T.
		POS := 251
	Endif
	
ElseIf POS == 251
	If _sFatCli == "S"
		gClear()
		gDisplay( "Aguarde... gravando pedido.")
		If _lGrFatB
			_lGrFatB := .F.
			KEXA310( _sEnvelo, Substr(_sClient,1,6), Substr(_sClient,7,2), _sStaDep )
			_lGrFatB := .T.
			POS := 252
		Endif
	Else
		POS := 252
	Endif
	
ElseIf POS == 252
	If _mvAutenti == "A"
      If _sRevQtd > 0 .and. _sCopQtd > 0
	      _sTipGer := "&"
      ElseIf _sRevQtd == 0  .and. _sCopQtd > 0
	      _sTipGer := "C"
      ElseIf _sRevQtd > 0  .and. _sCopQtd == 0
	      _sTipGer := "R"
      Else
	      _sTipGer := " "
      Endif

      If StrZero(Terminal,2) $ _mvMictAut
	      _sContAut := Substr(_sNomCli,1,14) + " " + StrZero(Day(dDataBase),2) + "/" + ;
	      StrZero(Month(dDataBase),2)+ " " + _sEnvelo + " " +;
	      TransForm(_sRevQtd,"@e 999") + "R" +;
	      TransForm(_sCopQtd,"@e 9999") + "C" +;
	      TransForm(_sSubTot,"@e 9,999.99") + "  " + _sTipGer
			_sContAut := IIF(EMPTY(_cImpInicial),"",&(_cImpInicial))+_sContAut+IIF(EMPTY(_cImpFinal),"",&(_cImpFinal))		   
		   If Upper(_mvMictPim) == "SERIAL"
		      gPrintS( _sContAut, Terminal )
		      gPrintS( CHR(10)+CHR(13), Terminal )
	      ElseIf Upper(_mvMictPim) == "PARALELA"
		      gPrintP( _sContAut, Terminal )
		      gPrintP( CHR(10)+CHR(13), Terminal )
	      Endif
	      GFlushPrn()
	      GFlushPrn()
	      GFlushPrn()
	      GFlushPrn()
      Endif
      POS := 253
	Else
		POS := 208
	Endif
                
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Checar se deseja nova autenticacao ³
  //³ by Fabio Fongaro - 13/03/02        ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
ElseIf POS = 253	
    gClear()
    gDisplay( "[ENTER] Nova autenticacao  -  [DEL] Continua")
    gPosCur ( 1, 0 )
    GGet( "X@" )
    POS := 254  

ElseIf POS = 254				
    If GtrTecla()
       If KBD == CHR(ESC)
          POS := 208
       Else
          POS := 252
       EndIf
    EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄ¿
	//³Orcamento³
	//ÀÄÄÄÄÄÄÄÄÄÙ   

ElseIf POS == 300
	
	GClear()
	GDisplay( "Cliente: " )
	GGet( "XXXXXXXX@" )
	_sSubTot := 0
	_sItePro := 0
	_sGrvNum := .T.
	POS := 301
	
ElseIf POS == 301
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 1
		Else
			If Empty(KBD)
				_sClient := Trim(_mvCliPad) + "01"
			Else
				_sClient := Trim(KBD)
				If Len(_sClient) < 6
					_sClient := PadR(_sClient,6," ") + "01"
				ElseIf Len(Trim(_sClient)) == 6
					_sClient := _sClient + "01"
				Endif
			Endif
			GPosCur( 0,9 )
			GDisplay( _sClient )
			DbSelectArea("SA1")
			DbSetOrder(1)
			_lOk := dbSeek( xFilial("SA1") + _sClient )
			If _lOk
				gPosCur ( 1,0 )
				gDisplay ( SA1->A1_NOME )
				_sFatCli := SA1->A1_FATBAT
				_sNomCli := SA1->A1_NOME
				_sCliTab := SA1->A1_TABELA
				_sTipCli := SA1->A1_TIPO
				_sTelCli := IIF(Empty(SA1->A1_TEL),"0",SA1->A1_TEL)
				POS := 501
				DESVIO := 302
				DESDEL := 300
				GPosCur( 1,39 )
				GGet("X@")
			Else
				gPosCur ( 1,0 )
				gDisplay ( "Cliente nao cadastrado!" )
				POS := 501
				DESVIO := 300
				DESDEL := 300
				GPosCur( 1,39 )
				GGet("X@")
			Endif
		Endif
	Endif
	
ElseIf POS == 302
	
	GClear()
	GDisplay( "Vendedor: " )
	GGet( "XXXXXX@" )
	POS := 303
	
ElseIf POS == 303
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 300
		Else
			If Empty(KBD)
				_sCodVen := Trim(_mvVendPad)
				GPosCur ( 0,10 )
				GDisplay( _sCodVen )
			Else
				_sCodVen := Trim(KBD)
			Endif
			DbSelectArea("SA3")
			DbSetOrder(1)
			_lOk := dbSeek( xFilial("SA3") + _sCodVen )
			If _lOk
				gPosCur ( 1,0 )
				gDisplay ( SA3->A3_NOME )
				POS := 501
				DESVIO := 304
				DESDEL := 302
				GPosCur( 1,39 )
				GGet("X@")
			Else
				gPosCur ( 1,0 )
				gDisplay ( "Vendedor inexistente!" )
				POS := 501
				DESVIO := 302
				DESDEL := 302
				GPosCur( 1,39 )
				GGet("X@")
			Endif
		Endif
	Endif
	
ElseIf POS == 304
	
	GClear()
	GPosCur( 1,24 )
	_sSubTmp := Padl(Int(_sSubTot),6," ") + "," + Padr(Substr(AllTrim(Str(Round(_sSubTot-Int(_sSubTot),2))),3,2),2,"0")
	GDisplay( "Total: " + _sSubTmp )
	GPosCur( 0,0 )
	GDisplay( "Codigo: " )
	GPosCur( 0,8 )
	GGet( "XXXXXXXXXXXXXXX@" )
	POS := 305
	
ElseIf POS == 305
	
	If GtrTecla()
		If KBD == CHR(ESC)
			If _sItePro > 0
				POS := 310
			Else
				POS := 306
			Endif
		ElseIf Empty(KBD)
			POS := 304
		ElseIf Substr(KBD,1,1) == "."
			POS := 312
		Else
			_sCodPro := KBD
			DbSelectArea("SB1")
			DbSetOrder(1)
			_lOk := DbSeek( xFilial("SB1") + _sCodPro )
			If _lOk
				_sTipPro := SB1->B1_PROD
				GPosCur( 1,0 )
				GDisplay( "                                        " )
				GPosCur( 1,0 )
				GDisplay( SB1->B1_DESC )
				_sDesPro := SB1->B1_DESC
				_sTesPro := IIf(Empty(SB1->B1_TS),GetMv("MV_TESSAI"),SB1->B1_TS)
				DbSelectArea("SF4")
				_sCfoPro := IIf(DbSeek(xFilial("SF4")+_sTesPro),SF4->F4_CF,"   ")
				DbSelectArea("SB1")
				_sUniPro := SB1->B1_UM
				_sLocPro := SB1->B1_LOCPAD
				DESVIO := 320
				DESDEL := 304
				POS := 501
				GPosCur( 1,39 )
				GGet( "X@" )
			Else
				DbSelectArea("SLK")
				DbSetOrder(1)
				_lOk := DbSeek( xFilial("SLK") + _sCodPro )
				If _lOk
					_sCodPro := SLK->LK_CODIGO
					DbSelectArea("SB1")
					DbSetOrder(1)
					_lOk := DbSeek( xFilial("SB1") + _sCodPro )
					If _lOk
						GPosCur( 1,0 )
						GDisplay( "                                        " )
						GPosCur( 1,0 )
						GDisplay( SB1->B1_DESC )
						_sDesPro := SB1->B1_DESC
						_sTesPro := IIf(Empty(SB1->B1_TS), GetMv("MV_TESSAI"), SB1->B1_TS )
						DbSelectArea("SF4")
						_sCfoPro := IIf(DbSeek(xFilial("SF4")+_sTesPro),SF4->F4_CF,"   ")
						DbSelectArea("SB1")
						_sUniPro := SB1->B1_UM
						_sLocPro := SB1->B1_LOCPAD
						DESVIO := 320
						DESDEL := 304
						POS := 501
						GPosCur( 1,39 )
						GGet( "X@" )
					Else
						gPosCur ( 1,0 )
						GDisplay( "                                        " )
						GPosCur ( 1,0 )
						gDisplay ( "Produto nao cadastrado !!!" )
						DESVIO := 304
						DESDEL := 304
						POS := 501
						GPosCur( 1,39 )
						GGet( "X@" )
					Endif
				Else
					gPosCur ( 1,0 )
					GDisplay( "                                        " )
					GPosCur ( 1,0 )
					gDisplay ( "Produto nao cadastrado !!!" )
					DESVIO := 304
					DESDEL := 304
					POS := 501
					GPosCur( 1,39 )
					GGet( "X@" )
				Endif
			Endif
		Endif
	Endif
	
ElseIf POS == 306
	
	gClear()
	gDisplay("Nao foi digitado nenhum item. Orcamento")
	gPosCur( 1,0 )
	gDisplay("foi cancelado. Reinicie o processo.")
	DESVIO := 300
	DESDEL := 300
	POS := 501
	GPosCur( 1,39 )
	GGet( "X@" )
	
ElseIf POS == 307
	
	GPosCur( 0,20 )
	GDisplay("Qtde: ")
	GGet( "999@" )
	POS := 308
	
ElseIf POS == 308
	
	If GtrTecla()
		If KBD == CHR(ESC)
			gClear()
			POS := 304
		ElseIf Val(KBD) == 0 .or. KBD == ""
			POS := 307
		Else
			_sQtdPro := Val(KBD)
			POS := 331
		Endif
	Endif
	
ElseIf POS == 309
	
	If _sGrvNum
		_sGrvNum := .F.
		While .T.
			_sNumSL1 := GetSx8Num("SL1","L1_NUM")
			ConfirmSx8()
			DbSelectArea("SL1")
			_lOk := DbSeek( xFilial("SL1") + _sNumSL1 )
			If !_lOk
				Exit
			Endif
		End
	Endif
	GravaSL2()
	GravaSL1()
	POS := 304
	
ElseIf POS == 310
	
	GClear()
	GDisplay("Numero do Pedido Gerado: " + _sNumSL1)
	DESVIO := 300
	DESDEL := 300
	POS := 501
	GGet( "X@" )
	
ElseIF POS == 312
	
	_sEnvelo := StrZero(Val(Substr(KBD,2,Len(KBD))),10)
	gClear()
	gDisplay( "Envelope: " + _sEnvelo )
	DbSelectArea("PA1")
	_lOk := DbSeek( xFilial("PA1") + _sEnvelo + _sClient )
	If _lOk
		_sStaEnv := PA1->PA1_FLGSTA
		If _sStaEnv $ "NP"
			GPosCur( 0,22 )
			DbSelectArea("PA2")
			DbSetOrder(1)
			_sVlrEnv := 0
			_lOk := DbSeek( xFilial("PA2") + _sEnvelo + _sClient )
			If _lOk
				Do while !Eof()
					If PA2->PA2_FILIAL <> xFilial("PA2") .OR. ;
						PA2->PA2_ENVELO <> _sEnvelo .OR. ;
						(PA2->PA2_CLIENT+PA2->PA2_LOJA) <> _sClient
						Exit
					Endif
					_sVlrEnv := _sVlrEnv + (PA2->PA2_QUANT * PA2->PA2_VRUNIT)
					PA2->( DbSkip() )
				Enddo
			Endif
			_sSubTmp := Padl(Int(_sVlrEnv),4," ") + "," + Padr(Substr(AllTrim(Str(Round(_sVlrEnv-Int(_sVlrEnv),2))),3,2),2,"0")
			GDisplay( "Valor Env: " + _sSubTmp )
			POS := 313
		Else
			DbSelectArea("PC6")
			_lOk := DbSeek( xFilial("PC6") + _sStaEnv )
			If _lOk
				_sStaDes := PC6->PC6_DESCRI
			Else
				_sStaDes := "SEM STATUS"
			Endif
			gPosCur( 1,0 )
			GDisplay( "Envelope esta " + Trim(_sStaDes) + " !!" )
			DESVIO := 304
			DESDEL := 304
			GPosCur( 1,39 )
			POS := 501
			gGet( "X@" )
		Endif
	Else
		gPosCur( 1,0 )
		GDisplay( "Envelope nao cadastrado !!" )
		DESVIO := 304
		DESDEL := 304
		GPosCur( 1,39 )
		POS := 501
		gGet( "X@" )
	Endif
	
ElseIF POS == 313
	
	gPosCur( 1,0 )
	gDisplay( "Confirma inclusao do envelope ? " )
	POS := 314
	gGet( "X@" )
	
ElseIf POS == 314
	
	If GtrTecla()
		If KBD == CHR(ESC) .or. KBD == "N"
			POS := 304
		ElseIF Empty(KBD) .or. KBD == "S"
			POS := 315
		Else
			POS := 313
		Endif
	Endif
	
ElseIf POS == 315
	
	gClear()
	gDisplay( "Aguarde... gravando envelope.")
	If _sGrvNum
		_sGrvNum := .F.
		_sNumSL1 := GetSx8Num("SL1","L1_NUM")
		ConfirmSx8()
	Endif
	If _lGrEnve
		_lGrEnve := .F.
		GrEnvOrc()
		_lGrEnve := .T.
	Endif
	POS := 304
	
	
ElseIf POS == 320  // Validacao do Preco de Venda
	
	DbSelectArea("PB5")
	DbSetOrder(1)
	_lOk := DbSeek( xFilial("PB5") + _sCodPro, .F.) .and. Upper(Trim(_mvFatKits)) == "S"
	If _lOk   // E' um kit
		// O Preco sera solicitado na gravacao caso for necessario
		POS := 307
	Else
		DbSelectArea("SB0")
		DbSetOrder(1)
		_lOk := DbSeek( xFilial("SB0") + _sCodPro )
		If _lOk
//			_sVlrTmp := &("SB0->B0_PRV" + _mvTabPad)
           _sVlrTmp := RetPreco()			
		Else
			_sVlrTmp := 0
		Endif
		If _sVlrTmp == 0
			POS := 321
		Else
			POS := 307
		Endif
	Endif
	
ElseIf POS == 321
	
	GPosCur( 1,0 )
	GDisplay( "                                        " )
	GPosCur( 1,0 )
	GDisplay( "Produto com preco Zerado: ")
	GGet( "999999.99@" )
	POS := 322
	
ElseIF POS == 322
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 304
		ElseIf Empty(KBD) .or. Val(KBD) == 0
			POS := 320
		Else
			_sVlrTmp := Val(KBD)
			POS := 307
		Endif
	Endif
	
ElseIf POS == 331
	
	DbSelectArea("PB5")
	DbSetOrder(1)
	_lOk := DbSeek( xFilial("PB5") + _sCodPro, .F.) .and. Upper(Trim(_mvFatKits)) == "S"
	If !_lOk   // E' um kit
		If _mvMictPro
			If _lGrProm
				_lGrProm := .F.
				_sVlrPro := _sVlrTmp
				_sProRet := Promocao(_sVlrPro)
				// Tratamento da Promocao
				// Array _sProRet   ------>  "D", Valor , " " , %
				//				  			  "V", Valor , " " , 0
				// 						  "B", Valor , Produto, Quantidade
				// 						  "N", Zero  , " " , Zero
				If Len(_sProRet) == 0
					_sProTem := .F.
				Else
					_iRet := 0
					_sBriTem := .F.
					For _iRet := 1 To Len(_sProRet)
						If _sProRet[_iRet,1] == "N"
							_sProTem := .F.
							Exit
						Else
							// Variaveis para o Valor...
							If _sProRet[_iRet,1] == "D" .or. _sProRet[_iRet,1] == "V"
								If _sProRet[_iRet,2] > 0
									_sVlrPro := _sProRet[_iRet,2]
									_sVlrTmp := _sProRet[_iRet,2]
								Endif
							Endif
							If _sProRet[_iRet,1] == "B"   // Brinde
								_sBriTem := .T.
								_sBriVlr := _sProRet[_iRet,2]
								_sBriCod := _sProRet[_iRet,3]
								_sBriQtd := _sProRet[_iRet,4]
							Endif
							// Final da declaracao.
							_sProTem := .T.
						Endif
					Next
				Endif
				_lGrProm := .T.
				POS := 309
			Endif
		Else
			_sProTem := .F.
			_sBriTem := .T.
			POS := 309
		Endif
	Else
		POS := 309
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Consulta de Precos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
ElseIf POS == 400
	
	gClear()
	GDisplay( "Codigo: " )
	GGet( "XXXXXXXXXXXXXXX@" )
	POS := 401
	
ElseIf POS == 401
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 011
		ElseIf Substr(KBD,1,1) == "."
			_sEnvelo := StrZero(Val(Substr(KBD,2,Len(KBD))),10)
			POS := 403
		ElseIf Empty(KBD)
			POS := 400
		Else
			_sCodPro := KBD
			DbSelectArea("SB1")
			DbSetOrder(1)
			_lOk := DbSeek( xFilial("SB1") + _sCodPro )
			If _lOk
				GPosCur( 1,0 )
				GDisplay( SB1->B1_DESC )
				POS := 402
			Else
				DbSelectArea("SLK")
				DbSetOrder(1)
				_lOk := DbSeek( xFilial("SLK") + _sCodPro )
				If _lOk
					_sCodPro := SLK->LK_CODIGO
					DbSelectArea("SB1")
					DbSetOrder(1)
					_lOk := DbSeek( xFilial("SB1") + _sCodPro )
					If _lOk
						gClear()
						GDisplay( "Codigo: " )
						GDisplay( _sCodPro )
						GPosCur( 1,0 )
						GDisplay( SB1->B1_DESC )
						POS := 402
					Else
						gPosCur ( 1,0 )
						gDisplay ( "Produto nao cadastrado !!!" )
						DESVIO := 400
						DESDEL := 400
						POS := 501
						GPosCur( 1,39 )
						GGet( "X@" )
					Endif
				Else
					gPosCur ( 1,0 )
					gDisplay ( "Produto nao cadastrado !!!" )
					DESVIO := 400
					DESDEL := 400
					POS := 501
					GPosCur( 1,39 )
					GGet( "X@" )
				Endif
			Endif
		Endif
	Endif
	
ElseIf POS == 402
	
	DbSelectArea("SB0")
	DbSetOrder(1)
	_lOk := DbSeek( xFilial("SB0") + _sCodPro )
	If _lOk
//		_sVlrTmp := &("SB0->B0_PRV" + _mvTabPad)
        _sVlrTmp := RetPreco()		
	Else
		_sVlrTmp := 0
	Endif
	gPosCur(0,24)
	gDisplay( "Preco: " )
	gDisplay( Padl(Int(_sVlrTmp),6," ") + "," + Padr(Substr(AllTrim(Str(Round(_sVlrTmp-Int(_sVlrTmp),2))),3,2),2,"0") )
	DESVIO := 400
	DESDEL := 400
	gPosCur( 1,39 )
	POS := 501
	gGet( "X@")
	
ElseIf POS == 403
	
	GClear()
	GDisplay( "Envelope: " + _sEnvelo )
	GPosCur( 0, 23 )
	GDisplay( "Cliente: " )
	GGet( "XXXXXXXX@" )
	POS := 404
	
ElseIf POS == 404
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := 400
		Else
			If Empty(KBD)
				_sClient := Trim(_mvCliPad) + "01"
			Else
				_sClient := Trim(KBD)
				If Len(_sClient) < 6
					_sClient := PadR(_sClient,6," ") + "01"
				ElseIf Len(Trim(_sClient)) == 6
					_sClient := _sClient + "01"
				Endif
			Endif
			GPosCur( 0,32 )
			GDisplay( _sClient )
			DbSelectArea("SA1")
			DbSetOrder(1)
			_lOk := dbSeek( xFilial("SA1") + _sClient )
			If _lOk
				gPosCur ( 1,0 )
				gDisplay ( SA1->A1_NOME )
				_sNomCli := SA1->A1_NOME
				_sCliTab := SA1->A1_TABELA
				_sTelCli := IIF(Empty(SA1->A1_TEL),"0",SA1->A1_TEL)
				POS := 501
				DESVIO := 405
				DESDEL := 403
				GPosCur( 1,39 )
				GGet("X@")
			Else
				gPosCur ( 1,0 )
				gDisplay ( "Cliente nao cadastrado!" )
				POS := 501
				DESVIO := 403
				DESDEL := 403
				GPosCur( 1,39 )
				GGet("X@")
			Endif
		Endif
	Endif
	
	
ElseIf POS == 405
	
	DbSelectArea("PA1")
	_lOk := DbSeek( xFilial("PA1") + _sEnvelo + _sClient )
	If _lOk
		_sStaEnv := PA1->PA1_FLGSTA
		DbSelectArea("PC6")
		_lOk := DbSeek( xFilial("PC6") + _sStaEnv )
		If _lOk
			_sStaDes := PC6->PC6_DESCRI
		Else
			_sStaDes := "SEM STATUS"
		Endif
		DbSelectArea("PA2")
		DbSetOrder(1)
		_sVlrEnv := 0
		_lOk := DbSeek( xFilial("PA2") + _sEnvelo + _sClient )
		If _lOk
			Do while !Eof()
				If PA2->PA2_FILIAL <> xFilial("PA2") .OR. ;
					PA2->PA2_ENVELO <> _sEnvelo .OR. ;
					(PA2->PA2_CLIENT+PA2->PA2_LOJA) <> _sClient
					Exit
				Endif
				_sVlrEnv := _sVlrEnv + (PA2->PA2_QUANT * PA2->PA2_VRUNIT)
				PA2->( DbSkip() )
			Enddo
		Endif
		_sSubTmp := Padl(Int(_sVlrEnv),4," ") + "," + Padr(Substr(AllTrim(Str(Round(_sVlrEnv-Int(_sVlrEnv),2))),3,2),2,"0")
		GPosCur( 1,0 )
		GDisplay( "Valor...: " + _sSubTmp )
		GPosCur( 1, 19 )
		GDisplay( _sStaDes )
	Else
		gPosCur( 1,0 )
		GDisplay( "Envelope nao cadastrado !!" )
	Endif
	DESVIO := 400
	DESDEL := 400
	GPosCur( 1,39 )
	POS := 501
	gGet( "X@" )
	
	
	
	
	
	
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Delay para espera de <ENTER>³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
ElseIf POS == 501
	
	If GtrTecla()
		If KBD == CHR(ESC)
			POS := DESDEL
		Else
			POS := DESVIO
		Endif
	EndIf
	
EndIf



Return( NIL )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GrCabEnv ³ Autor ³ Marcelo L. Hruschka   ³ Data ³ 08/08/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Grava o cabecalho de envelope PA1 e historico PA5          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GrCabEnv()

   	DbSelectArea("PA1")
   	RecLock("PA1",.T.)
   	Replace PA1_FILIAL with xFilial("PA1")
   	Replace PA1_ENVELO with _sEnvelo
   	Replace PA1_RESPON with "MICROTERMINAL " + StrZero(Terminal,2)
   	Replace PA1_DTAINC with dDataBase
   	Replace PA1_DTAPRE with dDataBase
   	Replace PA1_CODCLI with Substr(_sClient,1,6)
   	Replace PA1_NOMCLI with _sNomCli
   	Replace PA1_TELCLI with _sTelCli
   	Replace PA1_FLGSTA with "R"
   	Replace PA1_VEND   with _sCodVen
   	Replace PA1_LOJA   with Substr(_sClient,7,2)
   	Replace PA1_FLGACU with .F. 
   	Replace PA1_HRCAP  with Substr(Time(),1,5)
    PA1->( dbCommit() )
	PA1->( msUnlock() )

	GravaPA5(dDataBase,_sEnvelo,IIF(POS<200,"R","P"),"MICROTERMINAL " + StrZero(Terminal,2),;
				  Substr(_sClient,1,6),Substr(_sClient,7,2),xFilial("PA5"),Time())
				  
/*				  	    
    DbSelectArea("PA5")
    RecLock("PA5",.T.)
    Replace PA5_FILIAL with xFilial("PA5")
    Replace PA5_DATA   with dDataBase
    Replace PA5_ENVELO with _sEnvelo
    If POS < 200
       Replace PA5_STATUS with "R"
    Else
       Replace PA5_STATUS with "P"   
    Endif   
    Replace PA5_RESPON with "MICROTERMINAL " + StrZero(Terminal,2)
    Replace PA5_CLIENT with Substr(_sClient,1,6)
    Replace PA5_LOJA   with Substr(_sClient,7,2)
    PA5->( dbCommit() )
	PA5->( msUnlock() )    
*/    
    _sHistor := .F.
    
Return ( NIL )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GrIteEnv ³ Autor ³ Marcelo L. Hruschka   ³ Data ³ 08/08/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Grava os itens no PA2                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GrIteEnv()

   LOCAL _nSB1REC
   Local _iRet

   _sCodPr2 := _sCodPro
   _sQtdPr2 := _sQtdPro
   DbSelectArea("PB5")
   DbSetOrder(1)
   _lOk := DbSeek( xFilial("PB5") + _sCodPro, .F.) .and. Upper(Trim(_mvFatKits)) == "S"
   
   If _lOk   // E' um kit
      While !PB5->(EOF())   
         _sCodPro := _sCodPr2
         _sQtdPro := _sQtdPr2
         If PB5->PB5_CODKIT <> _sCodPro
            Exit
         Endif
         _sProTmp := PB5->PB5_CODPRO
         _sCodPro := _sProTmp
         _sQtdTmp := IIf( Upper(PB5->PB5_FIXVAR) == "V", PB5->PB5_QUANT * _sQtdPro, PB5->PB5_QUANT )
         _sQtdPro := _sQtdTmp          
         
		  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  //³ Verificar no SB1 se o produto (R)evelacao ou ³
		  //³ (C)opia para acumular na autenticacao        ³
		  //³ by Fabio Fongaro 13/03/02                    ³
		  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   

		   DbSelectArea("SB1")
		   DbSetOrder(1)
        	_lOk := DBSEEK( xFilial("SB1")+ _sProTmp )
        	If _lOk
        		_sTipPro := SB1->B1_PROD
         EndIf

         If _sTipPro == "R"
            _sRevQtd := _sRevQtd + _sQtdTmp                                        
         ElseIf _sTipPro == "C"   
            _sCopQtd := _sCopQtd + _sQtdTmp         
         Endif
         
         DbSelectArea("SB0")
         DbSetOrder(1)
         _lOk := DbSeek( xFilial("SB0") + _sProTmp )
         If _lOk
//          _sVlrTmp := &("SB0->B0_PRV" + _mvTabPad)
            _sVlrTmp := RetPreco()
         Else
            _sVlrTmp := 0
         Endif
         If _sVlrTmp == 0 
            _sPOSVLR := 001
            Do While .T.
               If _sPOSVLR == 001
                  GPosCur( 1,0 )
                  GDisplay( "                                        " )
                  GPosCur( 1,0 )
                  GDisplay( "Prod.: " + Alltrim(_sProTmp) + " com preco Zerado: ")
                  GGet( "999999.99@" )
                  _sPOSVLR := 002
               ElseIF _sPOSVLR == 002
                   If GtrTecla()
                      If KBD == CHR(ESC) .or. Empty(KBD) .or. Val(KBD) == 0 
                 	     _sPOSVLR := 001
                      Else
               	         _sVlrTmp := Val(KBD)
               	         Exit
                      Endif
                   Endif
               Endif
            Enddo
         Endif

         ////  Promocao / Brinde
         _sProTem := .F. 
         _sBriTem := .F. 
         If _sFatCli == "S" .and. _mvMictPro
            If _lGrProm
               _lGrProm := .F. 
               _sVlrPro := _sVlrTmp
               _sProRet := Promocao(_sVlrPro)
               // Tratamento da Promocao     
               // Array _sProRet   ------>  "D", Valor , " " , % 
               //				  			  "V", Valor , " " , 0
               // 						  "B", Valor , Produto, Quantidade
               // 						  "N", Zero  , " " , Zero
               If Len(_sProRet) == 0
                  _sProTem := .F.
               Else       
                  _iRet := 0   
                  _sBriTem := .F. 
                  For _iRet := 1 To Len(_sProRet)
                      If _sProRet[_iRet,1] == "N"
                         _sProTem := .F. 
                         Exit
                      Else 
                         // Variaveis para o Valor...
                         If _sProRet[_iRet,1] == "D" .or. _sProRet[_iRet,1] == "V"
                            If _sProRet[_iRet,2] > 0
                               _sVlrPro := _sProRet[_iRet,2]
                            Endif   
                         Endif   
                         If _sProRet[_iRet,1] == "B"   // Brinde
                            _sBriTem := .T.
                            _sBriVlr := _sProRet[_iRet,2]
                            _sBriCod := _sProRet[_iRet,3]
                            _sBriQtd := _sProRet[_iRet,4]
                         Endif   
                         // Final da declaracao.
                         _sProTem := .T.
                      Endif
                  Next  
                  _lGrProm := .T.
               Endif              
            Endif
         Endif

         DbSelectArea("PA2")
         _sItePro := _sItePro + 1
         RecLock("PA2",.T.)
         Replace PA2_FILIAL with xFilial("PA2")
         Replace PA2_ENVELO with _sEnvelo
         Replace PA2_ITEM   with StrZero(_sItePro,2)
         Replace PA2_PRODUT with _sProTmp
         Replace PA2_QUANT  with _sQtdTmp
         Replace PA2_VRUNIT with _sVlrTmp
         Replace PA2_CLIENT with Substr(_sClient,1,6)
         Replace PA2_LOJA   with Substr(_sClient,7,2)
         PA2->( dbCommit() )
         PA2->( msUnlock() )         
         If _sProTem .and. _sBriTem 
            _sBriIte := _sItePro
            _sItePro := _sItePro + 1
            _sSubTot := _sSubTot + (_sBriQtd * _sBriVlr)
            RecLock("PA2",.T.)
            Replace PA2_FILIAL with xFilial("PA2")
            Replace PA2_ENVELO with _sEnvelo
            Replace PA2_ITEM   with StrZero(_sItePro,2)
            Replace PA2_PRODUT with _sBriCod
            Replace PA2_QUANT  with _sBriQtd
            Replace PA2_VRUNIT with _sBriVlr
            Replace PA2_CLIENT with Substr(_sClient,1,6)
            Replace PA2_LOJA   with Substr(_sClient,7,2)
            Replace PA2_BRINDE with StrZero(_sBriIte,2)
            PA2->( dbCommit() )
            PA2->( msUnlock() )
         Endif
         _sSubTot := _sSubTot + (_sQtdTmp * _sVlrTmp)
         
         DbSelectArea("PB5")
         PB5->(DbSkip())
      End   
   Else
      If _sTipPro == "R"
         _sRevQtd := _sRevQtd + _sQtdPro
      ElseIf _sTipPro == "C"   
         _sCopQtd := _sCopQtd + _sQtdPro
      Endif
      DbSelectArea("PA2")                    
      _sItePro := _sItePro + 1
      RecLock("PA2",.T.)
      Replace PA2_FILIAL with xFilial("PA2")
      Replace PA2_ENVELO with _sEnvelo
      Replace PA2_ITEM   with StrZero(_sItePro,2)
      Replace PA2_PRODUT with _sCodPro
      Replace PA2_QUANT  with _sQtdPro
      Replace PA2_VRUNIT with _sVlrPro
      Replace PA2_CLIENT with Substr(_sClient,1,6)
      Replace PA2_LOJA   with Substr(_sClient,7,2)
      PA2->( dbCommit() )
      PA2->( msUnlock() )
      If _sProTem .and. _sBriTem
         _sBriIte := _sItePro
         _sItePro := _sItePro + 1
         _sSubTot := _sSubTot + (_sBriQtd * _sBriVlr)
         RecLock("PA2",.T.)
         Replace PA2_FILIAL with xFilial("PA2")
         Replace PA2_ENVELO with _sEnvelo
         Replace PA2_ITEM   with StrZero(_sItePro,2)
         Replace PA2_PRODUT with _sBriCod
         Replace PA2_QUANT  with _sBriQtd
         Replace PA2_VRUNIT with _sBriVlr
         Replace PA2_CLIENT with Substr(_sClient,1,6)
         Replace PA2_LOJA   with Substr(_sClient,7,2)
         Replace PA2_BRINDE with StrZero(_sBriIte,2)
         PA2->( dbCommit() )
         PA2->( msUnlock() )
      Endif
      _sSubTot := _sSubTot + (_sQtdPro * _sVlrPro)
   Endif
   
Return ( NIL )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GravaSL1 ³ Autor ³ Marcelo L. Hruschka   ³ Data ³ 14/08/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Progarama que realiza a gravacao da tabela SL1             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GRAVASL1                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GravaSL1()
	
	DbSelectArea("SL1") 
	DbSetOrder(1)
	_lOk := DbSeek( xFilial("SL1") + _sNumSL1 )
	
	If _lOk   
       RecLock("SL1",.F.)
       Replace L1_VLRTOT  with _sSubTot
	   Replace L1_VLRLIQ  with _sSubTot
	   Replace L1_VALBRUT with _sSubTot
	   Replace L1_VALMERC with _sSubTot
	   SL1->( dbCommit() )
	   SL1->( msUnlock() )	   
	Else
	   RecLock("SL1",.T.)
	   Replace L1_FILIAL  with xFilial("SL1")
       Replace L1_CLIENTE with Substr(_sClient,1,6)
       Replace L1_LOJA    with Substr(_sClient,7,2)
       Replace L1_TIPOCLI with _sTipCli
	   Replace L1_NUM     with _sNumSL1
       Replace L1_VEND    with _sCodVen
	   Replace L1_EMISSAO with dDataBase
	   Replace L1_DTLIM   with dDataBase
	   Replace L1_VALBRUT with _sSubTot
	   Replace L1_VALMERC with _sSubTot
	   Replace L1_VLRTOT  with _sSubTot
	   Replace L1_VLRLIQ  with _sSubTot
	   SL1->( dbCommit() )
	   SL1->( msUnlock() )	   
	EndIf
	
Return( NIL ) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GravaSL2 ³ Autor ³ Marcelo L. Hruschka   ³ Data ³ 14/08/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Progarama que realiza a gravacao da tabela SL2             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GRAVASL2                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GravaSL2() 

Local _iRet        

   DbSelectArea("PB5")
   DbSetOrder(1)                                                                           
   _sCodPr2 := _sCodPro
   _sQtdPr2 := _sQtdPro
   _lOk := DbSeek( xFilial("PB5") + _sCodPro, .F.) .and. Upper(Trim(_mvFatKits)) == "S"
   If _lOk   // E' um kit          
      While !PB5->(EOF())   
         _sCodPro := _sCodPr2
         _sQtdPro := _sQtdPr2
         If PB5->PB5_CODKIT <> _sCodPro
            Exit
         Endif
         _sProTmp := PB5->PB5_CODPRO
         _sCodPro := PB5->PB5_CODPRO
         _sQtdTmp := IIf( Upper(PB5->PB5_FIXVAR) == "V", PB5->PB5_QUANT * _sQtdPro, PB5->PB5_QUANT )
         _sQtdPro := _sQtdTmp
         DbSelectArea("SB1")
         DbSetOrder(1)
         _lOk := DbSeek( xFilial("SB1") + _sProTmp )
         If _lOk
            _sDesPro := SB1->B1_DESC
            _sTesPro := IIf(Empty(SB1->B1_TS), GetMv("MV_TESSAI"), SB1->B1_TS )
            DbSelectArea("SF4")
            _sCfoPro := IIf(DbSeek(xFilial("SF4")+_sTesPro),SF4->F4_CF,"   ") 
            DbSelectArea("SB1")
            _sUniPro := SB1->B1_UM
            _sLocPro := SB1->B1_LOCPAD
         Endif   
         DbSelectArea("SB0")
         DbSetOrder(1)
         _lOk := DbSeek( xFilial("SB0") + _sProTmp )
         If _lOk
//          _sVlrTmp := &("SB0->B0_PRV" + _mvTabPad)
            _sVlrTmp := RetPreco()            
         Else
            _sVlrTmp := 0
         Endif

         If _sVlrTmp == 0 
            _sPOSVLR := 001
            Do While .T.
               If _sPOSVLR == 001
                  GPosCur( 1,0 )
                  GDisplay( "                                        " )
                  GPosCur( 1,0 )
                  GDisplay( "Prod.: " + Alltrim(_sProTmp) + " com preco Zerado: ")
                  GGet( "999999.99@" )
                  _sPOSVLR := 002
               ElseIF _sPOSVLR == 002
                   If GtrTecla()
                      If KBD == CHR(ESC) .or. Empty(KBD) .or. Val(KBD) == 0 
                 	     _sPOSVLR := 001
                      Else
               	         _sVlrTmp := Val(KBD)
               	         Exit
                      Endif
                   Endif
               Endif
            Enddo
         Endif
         
         If _mvMictPro
            _sProTem := .F.         
            _sBriTem := .F.            
            If _lGrProm                     
               _lGrProm := .F. 
               _sVlrPro := _sVlrTmp         
               _sProRet := Promocao(_sVlrPro)
               // Tratamento da Promocao     
               // Array _sProRet   ------>  "D", Valor , " " , % 
               //				  			  "V", Valor , " " , 0
               // 						  "B", Valor , Produto, Quantidade
               // 						  "N", Zero  , " " , Zero
               If Len(_sProRet) == 0
                  _sProTem := .F.
               Else       
                  _iRet := 0   
                  _sBriTem := .F. 
                  For _iRet := 1 To Len(_sProRet)
                     If _sProRet[_iRet,1] == "N"
                        _sProTem := .F. 
                        Exit
                     Else 
                        // Variaveis para o Valor...
                        If _sProRet[_iRet,1] == "D" .or. _sProRet[_iRet,1] == "V"
                           If _sProRet[_iRet,2] > 0
                              _sVlrPro := _sProRet[_iRet,2]
                              _sVlrTmp := _sProRet[_iRet,2]
                           Endif   
                        Endif   
                        If _sProRet[_iRet,1] == "B"   // Brinde
                           _sBriTem := .T.
                           _sBriVlr := _sProRet[_iRet,2]
                           _sBriCod := _sProRet[_iRet,3]
                          _sBriQtd := _sProRet[_iRet,4]
                        Endif   
                        // Final da declaracao.
                        _sProTem := .T.
                     Endif
                  Next  
               Endif  
               _lGrProm := .T.
            Endif              
         Endif   

         DbSelectArea("SL2") 
         DbSetOrder(1)
         _sItePro := _sItePro + 1
         RecLock("SL2", .T.)
         Replace L2_FILIAL  with xFilial("SL2")
         Replace L2_NUM     with _sNumSL1
         Replace L2_ITEM    with StrZero(_sItePro,2)
         Replace L2_PRODUTO with _sProTmp
         Replace L2_DESCRI  with _sDesPro
	     Replace L2_TABELA  with _mvTabPad
	     Replace L2_VRUNIT  with _sVlrTmp
 	     Replace L2_PRCTAB  with _sVlrTmp
	     Replace L2_TES     with _sTesPro
	     Replace L2_CF      with _sCfoPro
	     Replace L2_EMISSAO with dDataBase
	     Replace L2_UM      with _sUniPro
	     Replace L2_LOCAL   with _sLocPro
	     Replace L2_DESCPRO with 0
	     Replace L2_QUANT   with _sQtdTmp
	     Replace L2_VLRITEM with Round(_sQtdPro * _sVlrTmp,2)
	     Replace L2_VEND    with _sCodVen
	     Replace L2_KIT     with "S"
	     SL2->( DbCommit() )
	     SL2->( MsUnlock() )	        
         If _sProTem .and. _sBriTem          
            DbSelectArea("SB1")
            DbSetOrder(1)
            _lOk := DbSeek( xFilial("SB1") + _sBriCod )
            If _lOk
               _sDesPro := SB1->B1_DESC
               _sTesPro := IIf(Empty(SB1->B1_TS), GetMv("MV_TESSAI"), SB1->B1_TS )
               DbSelectArea("SF4")
               _sCfoPro := IIf(DbSeek(xFilial("SF4")+_sTesPro),SF4->F4_CF,"   ") 
               DbSelectArea("SB1")
               _sUniPro := SB1->B1_UM
               _sLocPro := SB1->B1_LOCPAD
            Else   
               _sDesPro := "Desc. Brinde"
               _sTesPro := GetMv("MV_TESSAI")
               DbSelectArea("SF4")
               _sCfoPro := IIf(DbSeek(xFilial("SF4")+_sTesPro),SF4->F4_CF,"   ") 
               DbSelectArea("SB1")
               _sUniPro := "Bri"
               _sLocPro := "Br"
            Endif
            _sItePro := _sItePro + 1
            _sSubTot := _sSubTot + (_sBriQtd * _sBriVlr)
      	    RecLock("SL2", .T.)
            Replace L2_FILIAL  with xFilial("SL2")
            Replace L2_NUM     with _sNumSL1
            Replace L2_ITEM    with StrZero(_sItePro,2)
            Replace L2_PRODUTO with _sBriCod
            Replace L2_DESCRI  with _sDesPro
  	        Replace L2_TABELA  with _mvTabPad
  	        Replace L2_VRUNIT  with _sBriVlr
 	        Replace L2_PRCTAB  with _sBriVlr
	        Replace L2_TES     with _sTesPro
	        Replace L2_CF      with _sCfoPro
	        Replace L2_EMISSAO with dDataBase
	        Replace L2_UM      with _sUniPro
	        Replace L2_LOCAL   with _sLocPro
	        Replace L2_DESCPRO with 0
	        Replace L2_QUANT   with _sBriQtd
	        Replace L2_VLRITEM with Round(_sBriQtd * _sBriVlr,2)
	        Replace L2_VEND    with _sCodVen    
	        Replace L2_BRINDE  with _sCodPro
	        SL2->( DbCommit() )
	        SL2->( MsUnlock() )	     
         Endif
         _sSubTot := _sSubTot + (_sQtdTmp * _sVlrTmp)
         DbSelectArea("PB5")
         PB5->(DbSkip())
      End   
   Else                           
      DbSelectArea("SL2") 
	  DbSetOrder(1)
	  _sItePro := _sItePro + 1
      RecLock("SL2", .T.)
      Replace L2_FILIAL  with xFilial("SL2")
      Replace L2_NUM     with _sNumSL1
      Replace L2_ITEM    with StrZero(_sItePro,2)
      Replace L2_PRODUTO with _sCodPro
      Replace L2_DESCRI  with _sDesPro
	  Replace L2_TABELA  with _mvTabPad
	  Replace L2_VRUNIT  with _sVlrTmp
 	  Replace L2_PRCTAB  with _sVlrTmp
	  Replace L2_TES     with _sTesPro
	  Replace L2_CF      with _sCfoPro
	  Replace L2_EMISSAO with dDataBase
	  Replace L2_UM      with _sUniPro
	  Replace L2_LOCAL   with _sLocPro
	  Replace L2_DESCPRO with 0
	  Replace L2_QUANT   with _sQtdPro
	  Replace L2_VLRITEM with Round(_sQtdPro * _sVlrTmp,2)
	  Replace L2_VEND    with _sCodVen
	  SL2->( DbCommit() )
	  SL2->( MsUnlock() )	     
      If _sProTem .and. _sBriTem                 
         DbSelectArea("SB1")
         DbSetOrder(1)
         _lOk := DbSeek( xFilial("SB1") + _sBriCod )
         If _lOk
            _sDesPro := SB1->B1_DESC
            _sTesPro := IIf(Empty(SB1->B1_TS), GetMv("MV_TESSAI"), SB1->B1_TS )
            DbSelectArea("SF4")
            _sCfoPro := IIf(DbSeek(xFilial("SF4")+_sTesPro),SF4->F4_CF,"   ") 
            DbSelectArea("SB1")
            _sUniPro := SB1->B1_UM
            _sLocPro := SB1->B1_LOCPAD
         Else   
            _sDesPro := "Desc. Brinde"
            _sTesPro := GetMv("MV_TESSAI")
            DbSelectArea("SF4")
            _sCfoPro := IIf(DbSeek(xFilial("SF4")+_sTesPro),SF4->F4_CF,"   ") 
            DbSelectArea("SB1")
            _sUniPro := "Bri"
            _sLocPro := "Br"
         Endif
         _sItePro := _sItePro + 1
         _sSubTot := _sSubTot + (_sBriQtd * _sBriVlr)
  	     RecLock("SL2", .T.)
         Replace L2_FILIAL  with xFilial("SL2")
         Replace L2_NUM     with _sNumSL1
         Replace L2_ITEM    with StrZero(_sItePro,2)
         Replace L2_PRODUTO with _sBriCod
         Replace L2_DESCRI  with _sDesPro
	     Replace L2_TABELA  with _mvTabPad
	     Replace L2_VRUNIT  with _sBriVlr
 	     Replace L2_PRCTAB  with _sBriVlr
	     Replace L2_TES     with _sTesPro
	     Replace L2_CF      with _sCfoPro
	     Replace L2_EMISSAO with dDataBase
	     Replace L2_UM      with _sUniPro
	     Replace L2_LOCAL   with _sLocPro
	     Replace L2_DESCPRO with 0
	     Replace L2_QUANT   with _sBriQtd
	     Replace L2_VLRITEM with Round(_sBriQtd * _sBriVlr,2)
	     Replace L2_VEND    with _sCodVen    
	     Replace L2_BRINDE  with _sCodPro
	     SL2->( DbCommit() )
	     SL2->( MsUnlock() )	     
      Endif
      _sSubTot := _sSubTot + (_sQtdPro * _sVlrTmp)
 Endif

Return( NIL )




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GrEnvOrc ³ Autor ³ Marcelo L. Hruschka   ³ Data ³ 20/08/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Grava o envelope digitado no SL2/SL1 e altera o seu status ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GRENVORC                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GrEnvOrc()            
                       
Local _iRet

    // buscando os itens do envelope
    DbSelectArea("PA2")            
    DbSetOrder(1)
    _lOk := DbSeek( xFilial("PA2") + _sEnvelo + _sClient )
    Do While .T.
       If PA2->PA2_ENVELO <> _sEnvelo .or. PA2->PA2_FILIAL <> xFilial("PA2") .or. (PA2->PA2_CLIENT + PA2->PA2_LOJA) <> _sClient
          Exit
       Endif          
       _sProTmp := PA2->PA2_PRODUT
       _sCodPro := PA2->PA2_PRODUT
       _sVlrTmp := PA2->PA2_VRUNIT
       _sVlrPro := PA2->PA2_VRUNIT
       _sQtdPro := PA2->PA2_QUANT    
       _sIteTmp := PA2->PA2_ITEM
       DbSelectArea("SB1")
       DbSetOrder(1)
       _lOk := DbSeek( xFilial("SB1") + _sProTmp )
       If _lOk
          _sDesPro := _sEnvelo + "-" + SB1->B1_DESC
          _sTesPro := IIf(Empty(SB1->B1_TS), GetMv("MV_TESSAI"), SB1->B1_TS )
          DbSelectArea("SF4")
          _sCfoPro := IIf(DbSeek(xFilial("SF4")+_sTesPro),SF4->F4_CF,"   ") 
          DbSelectArea("SB1")
          _sUniPro := SB1->B1_UM
          _sLocPro := SB1->B1_LOCPAD
       Else
          Return
       Endif    
       
       // Promocao
       If _mvMictPro
          If _lGrProm                     
             _lGrProm := .F. 
             _sVlrPro := _sVlrTmp
             _sProRet := Promocao(_sVlrPro)
            // Tratamento da Promocao     
            // Array _sProRet   ------>  "D", Valor , " " , % 
            //				  			  "V", Valor , " " , 0
            // 						  "B", Valor , Produto, Quantidade
            // 						  "N", Zero  , " " , Zero
            If Len(_sProRet) == 0
              _sProTem := .F.
            Else       
              _iRet := 0   
              _sBriTem := .F. 
              For _iRet := 1 To Len(_sProRet)
                  If _sProRet[_iRet,1] == "N"
                     _sProTem := .F. 
                  Exit
                  Else 
                     // Variaveis para o Valor...
                     If _sProRet[_iRet,1] == "D" .or. _sProRet[_iRet,1] == "V"
                        If _sProRet[_iRet,2] > 0
                           _sVlrPro := _sProRet[_iRet,2]
                           _sVlrTmp := _sProRet[_iRet,2]
                        Endif   
                     Endif   
                     If _sProRet[_iRet,1] == "B"   // Brinde
                        _sBriTem := .T.
                        _sBriVlr := _sProRet[_iRet,2]
                        _sBriCod := _sProRet[_iRet,3]
                        _sBriQtd := _sProRet[_iRet,4]
                     Endif   
                     // Final da declaracao.
                     _sProTem := .T.
                  Endif
              Next  
            Endif  
            _lGrProm := .T.
            POS := 309
         Endif              
       Else
         _sProTem := .F. 
         _sBriTem := .T.
         POS := 309
       Endif   
       
       _sItePro := _sItePro + 1
       RecLock("SL2", .T.)
       Replace L2_FILIAL  with xFilial("SL2")
       Replace L2_NUM     with _sNumSL1
       Replace L2_ITEM    with StrZero(_sItePro,2)
       Replace L2_PRODUTO with _sProTmp
       Replace L2_DESCRI  with _sDesPro
       Replace L2_TABELA  with _mvTabPad
       Replace L2_VRUNIT  with _sVlrTmp
       Replace L2_PRCTAB  with _sVlrTmp
       Replace L2_TES     with _sTesPro
       Replace L2_CF      with _sCfoPro       
       Replace L2_EMISSAO with dDataBase
       Replace L2_UM      with _sUniPro
       Replace L2_LOCAL   with _sLocPro
       Replace L2_DESCPRO with 0
       Replace L2_QUANT   with _sQtdPro
       Replace L2_VLRITEM with Round(_sQtdPro * _sVlrTmp,2)
       Replace L2_VEND    with _sCodVen
       Replace L2_CLIENV  with Substr(_sClient,1,6)
       Replace L2_LOJENV  with Substr(_sClient,7,2)
       Replace L2_ENVELO  with _sEnvelo
       Replace L2_PA2ITEM with _sIteTmp
       SL2->( DbCommit() )
       SL2->( MsUnlock() )       

       If _sProTem .and. _sBriTem
          DbSelectArea("SB1")
          DbSetOrder(1)
          _lOk := DbSeek( xFilial("SB1") + _sBriCod )
          If _lOk
             _sDesPro := SB1->B1_DESC
             _sTesPro := IIf(Empty(SB1->B1_TS), GetMv("MV_TESSAI"), SB1->B1_TS )
             DbSelectArea("SF4")
             _sCfoPro := IIf(DbSeek(xFilial("SF4")+_sTesPro),SF4->F4_CF,"   ") 
             DbSelectArea("SB1")
             _sUniPro := SB1->B1_UM
             _sLocPro := SB1->B1_LOCPAD
          Else   
             _sDesPro := "Desc. Brinde"
             _sTesPro := GetMv("MV_TESSAI")
             DbSelectArea("SF4")
             _sCfoPro := IIf(DbSeek(xFilial("SF4")+_sTesPro),SF4->F4_CF,"   ") 
             DbSelectArea("SB1")
             _sUniPro := "Bri"
             _sLocPro := "Br"
          Endif
          _sBriIte := _sItePro
          _sItePro := _sItePro + 1
          _sSubTot := _sSubTot + (_sBriQtd * _sBriVlr)
   	      RecLock("SL2", .T.)
          Replace L2_FILIAL  with xFilial("SL2")
          Replace L2_NUM     with _sNumSL1      
          Replace L2_ITEM    with StrZero(_sItePro,2)
          Replace L2_PRODUTO with _sBriCod
          Replace L2_DESCRI  with _sDesPro
	      Replace L2_TABELA  with _mvTabPad
	      Replace L2_VRUNIT  with _sBriVlr
 	      Replace L2_PRCTAB  with _sBriVlr
	      Replace L2_TES     with _sTesPro
	      Replace L2_CF      with _sCfoPro
	      Replace L2_EMISSAO with dDataBase
	      Replace L2_UM      with _sUniPro
	      Replace L2_LOCAL   with _sLocPro
	      Replace L2_DESCPRO with 0
	      Replace L2_QUANT   with _sBriQtd
	      Replace L2_VLRITEM with Round(_sBriQtd * _sBriVlr,2)
	      Replace L2_VEND    with _sCodVen
	      Replace L2_BRINDE  with _sProTmp
	      SL2->( DbCommit() )
	      SL2->( MsUnlock() )	     
       Endif

       RecLock("PA2",.F.)
       Replace PA2_NOTA   with _sNumSL1
       PA2->( DbCommit() )
       PA2->( MsUnlock() )       

       _sSubTot := _sSubTot + ( _sQtdPro * _sVlrTmp )
       PA2->( DbSkip() )
    Enddo

    GravaSL1()

    DbSelectArea("PA1")
    DbSetOrder(1)
    _lOk := DbSeek( xFilial("PA1") + _sEnvelo + _sClient  )
    If _lOk
       RecLock("PA1",.F.)
       Replace PA1_FLGSTA with "O"
       Replace PA1_OPERAD with "MICROTERMINAL " + StrZero(Terminal,2)
       PA1->( DbCommit() )
       PA1->( MsUnlock() )       
    Endif   

	GravaPA5(dDataBase,_sEnvelo,"O","MICROTERMINAL " + StrZero(Terminal,2),;
				  Substr(_sClient,1,6),Substr(_sClient,7,2),xFilial("PA5"),Time())

/*				      
    DbSelectArea("PA5")
    RecLock("PA5",.T.)
    Replace PA5_FILIAL with xFilial("PA5")
    Replace PA5_DATA   with dDataBase
    Replace PA5_ENVELO with _sEnvelo
    Replace PA5_STATUS with "O"
    Replace PA5_RESPON with "MICROTERMINAL " + StrZero(Terminal,2)
    Replace PA5_CLIENT with Substr(_sClient,1,6)
    Replace PA5_LOJA   with Substr(_sClient,7,2)
    PA5->( dbCommit() )
	PA5->( msUnlock() )    
*/

Return

/////////////////////////////////////////

Static Function Gprintp( string, numterm )
	pinpos[numterm+1] := pinpos[numterm+1] + len( string )
	pprinter[numterm+1] := pprinter[numterm+1] + string
return	.T.

Static Function Gprints( string, numterm )
	sinpos[numterm+1] := sinpos[numterm+1] + len( string )
	sprinter[numterm+1] := sprinter[numterm+1] + string
//	Gdisplay(string)
return	.T.

/////////////////////////////////////////

Static Function Gflushprn
    helpstr:=chr(1)
	if PINS<>POUTS
		helpstr:=chr(254)+padl( ltrim( str(terminal,2,0) ), 2, "0" )+"R"+substr(SPRN,POUTS,1)
		fwrite( handle, helpstr, len(helpstr) )
		fread( handle, @helpstr, 2 )
		if substr( helpstr, 1, 1 )=chr(1)
			POUTS := POUTS + 1
		endif
	else
		SPRN:=""
		PINS:=1
		POUTS:=1
		helpstr:=chr(0)
	endif
    helpstr:=chr(1)
    do while substr( helpstr, 1, 1 )==chr(1)
	if PINP<>POUTP
		helpstr:=chr(254)+padl( ltrim( str(terminal,2,0) ), 2, "0" )+"I"+substr(PPRN,POUTP,1)
		fwrite( handle, helpstr, len(helpstr) )
		fread( handle, @helpstr, 2 )
		if substr( helpstr, 1, 1 )=chr(1)
			POUTP := POUTP + 1
		endif
	else
		PPRN:=""
		PINP:=1
		POUTP:=1
		helpstr:=chr(0)
	endif
    enddo
return     

/////////////////////////////////////////

Static Function Calcula_delay()
 	novahora:=time()
	novoseg:=substr( novahora, 7, 2 )
	if novoseg<>VELHOSEG
		DELAY:=DELAY-1
		if DELAY==0
			Gprints( chr(5), terminal )
			DELAY:=3
		endif
	endif
	VELHOSEG:=novoseg
Return

/////////////////////////////////////////

Static Function Promocao(_sPreAtu)

Local _iN

Private _sPromoc:= {}
Private _nPos := 0 

DbSelectArea("SA1")
DbSetOrder(1)
DbSeek(xFilial("SA1")+_sClient)

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1")+_sCodPro)

dbSelectArea("PA9")
dbGoTop()
While !EOF()
      lVerCli := .F.
      lVerPro := .F.

	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  //³Verifica se existe promocao para o Cliente.       ³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³Verifica por data de Validade e Origem Venda      ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If (dDataBase >= PA9->PA9_DATA1 .and. dDataBase <= PA9->PA9_DATA2) ;
      	.And. (SM0->M0_CODFIL >= PA9->PA9_FIL1 .And. SM0->M0_CODFIL <= PA9->PA9_FIL2)
          // .and. (UPPER(PA9->PA9_TIPO)$cContempla)

           //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
           //³Caso o Cliente esteja em Branco                   ³
           //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           If Empty(PA9->PA9_CLI1) .and. Empty(PA9->PA9_CLI2)

              dbSelectArea("PB1")
              dbSetOrder(1)

              //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
              //³Verifica o cliente pelo intervalo                 ³
              //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
              If dbSeek(xFilial("PB1")+PA9->PA9_PROMO+SA1->A1_COD+SA1->A1_LOJA)
                 lVerCli := .T.
              Else

              //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
              //³Verifica o cliente por atividade                  ³
              //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                 If Empty(PA9->PA9_ATIV1) .And. Empty(PA9->PA9_ATIV2)
                    DbSelectArea("PB1")
                    DbSetOrder(2)
                    If DbSeek(xFilial("PB1")+PA9->PA9_PROMO+SA1->A1_ATIVIDA)
                       lVerCli := .T.
                    EndIf
                    RetIndex("PB1")

                 Else
    
                 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                 //³Verifica o cliente por intervalo de atividade     ³
                 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                    If (SA1->A1_ATIVIDA >= PA9->PA9_ATIV1 .And. SA1->A1_ATIVIDA <= PA9->PA9_ATIV2)
                       lVerCli := .T.
                    EndIf

                 EndIf

              EndIf

           Else

           //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
           //³Verifica pelo Cliente                             ³
           //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				  If (SA1->A1_COD+SA1->A1_LOJA >= PA9->PA9_CLI1+PA9->PA9_LOJA1  .and. ;
						SA1->A1_COD+SA1->A1_LOJA <= PA9->PA9_CLI2+PA9->PA9_LOJA2)
                 lVerCli := .T.
              EndIF

           EndIF

           If !lVerCli              // Promocao sobre Cliente
              dbSelectArea("PA9")
              dbSkip()
              Loop
           EndIf

           //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
           //³Verifica se o Produto esta cadastrado na promocao.³
           //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           If Empty(PA9->PA9_PROD1) .and. Empty(PA9->PA9_PROD2)

              //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
              //³Verifica se o Produto esta cadastrado no Intervalo³
              //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
              dbSelectArea("PB2")
              dbSetOrder(1)
              If dbSeek(xFilial("PB2")+PA9->PA9_PROMO+SB1->B1_COD)
                 lVerPro := .T.
              Else
                 IF Empty(PA9->PA9_GRUPO1) .and. Empty(PA9->PA9_GRUPO2)
                    dbSelectArea("PB2")
                    dbSetOrder(2)
                    If dbSeek(xFilial("PB2")+PA9->PA9_PROMO+SB1->B1_GRUPO)
                       lVerPro := .T.
                    EndIF
                 Else
                    If (SB1->B1_GRUPO >= PA9->PA9_GRUPO1  .and. SB1->B1_GRUPO <= PA9->PA9_GRUPO2)
                       lVerPro := .T.
                    EndIF
                 EndIf
              EndIf

           Else

              If (SB1->B1_COD >= PA9->PA9_PROD1  .and. SB1->B1_COD <= PA9->PA9_PROD2)
                 lVerPro := .T.
              EndIF

           EndIF

           //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
           //³Caso o registro nao seja uma promocao para o item ³
           //³vai para o proximo registro                       ³
           //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           If !lVerPro           // Promocao sobre Produto
              dbSelectArea("PA9")
              dbSkip()
              Loop
           EndIf

           dbSelectArea("PB3")
           dbSetOrder(1)

           If dbSeek(xFilial("PB3")+PA9->PA9_PROMO+_sCodPro)
              If PB3->PB3_QTDEPR > _sQtdPro
                 dbSelectArea("PA9")
                 dbSkip()
                 Loop
              Else

                 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                 //³Gravo em um arquivo temporario todos as promocoes ³
                 //³que Contemplam o produto.                         ³
                 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

                 AADD( _sPromoc, { PA9->PA9_PROMO, PA9->PA9_DESCRI, PB3->PB3_DESCON, PB3->PB3_VLUNIT, PB3->PB3_PRODBR, PB3->PB3_QTDEBR })

              Endif
           Else
              dbSelectArea("PA9")
              dbSkip()
              Loop
           EndIf
        EndIF
        dbSelectArea("PA9")
        dbSkip()

EndDO

   // Parametro MV_PROMTOD ou seja abre a tela em qualquer  
   // Instancia Independente do Numero de Promocoes 
   
   
If Len(_sPromoc) > 1 .or. (GetMv("MV_PROMTOD") .and. Len(_sPromoc) # 0)

   _nTmp := 1
   Do While .T. 
      
      If _nTmp == 1
         gClear()
         gDisplay("Produto: " + _sCodPro + Space(15-Len(_sCodPro)) + " Qtde.: " +  Alltrim(Str(Int(_sQtdPro))) )
         gPosCur( 1,0 )
         gDisplay("Digite o codigo da promocao: ")
   	     GGet( "XXXXXX@" )
   	     _nTmp := 2
	
      ElseIf _nTmp == 2
	     If GtrTecla()
	    	If KBD == CHR(ESC) 
	    	   _nPos := 0
	    	   Exit
            ElseIf Empty(KBD)
               _nTmp := 1
	    	Else
	    	   _nProDig := Val(KBD)
	    	   _lEncont := .F. 
	    	   For _iN := 1 To Len(_sPromoc)
	    	      If _nProDig == Val(_sPromoc[_iN,1])
	    	         _nPos := _iN
	    	         _lEncont := .T.
	    	         Exit
	    	      Endif
               Next
               If _lEncont
                  Exit
               Else   
                  _nTmp := 1
               Endif   
            Endif
         Endif   
      Endif

   Enddo

Else
   
  _nPos := 1 
  
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O array ja esta posicionado no 1 caso nao tenha   ³
//³outros itens ou no item escolhido.                ³
//³Agora o sistema ira calcular com base neste item  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRetPromo:={} 
If _nPos == 0
   Aadd(aRetPromo,{"N",0,"",0})                                     
Else   
   aRetPromo:=CalcPromo(_sCodPro,_sQtdPro,Substr(_sClient,1,6),Substr(_sClient,7,2),_sPreAtu)
Endif   

Return(aRetPromo)

//////////////////////////////

Static Function CalcPromo(cCodProd,nQuantPA2,cCliente,cLoja,nValorInf)

If Len(_sPromoc)#0  

   dbSelectArea("PB3")
   dbSetOrder(1)
   dbSeek(xFilial("PB3")+_sPromoc[_nPos,1]+cCodProd)

   dbSelectArea("SB1")
   dbSetOrder(1)
   dbSeek(xFilial("SB1")+PB3->PB3_PRODBR)
                       
   dbSelectArea("SB0")
   dbSetOrder(1)
   dbSeek(xFilial("SB0")+cCodProd)

   do case

        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³Calcula o Valor da Promocao utilizando o Desconto ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        Case  !Empty(PB3->PB3_DESCON)

              lPromo    := .T.
              nValInt   := nValorInf - (nValorInf * (PB3->PB3_DESCON/100))
              If _lTrunca
	              nValUni   := NoRound(nValInt,2)
	              nTotIt    := NoRound(nValUni,2) * nQuantPA2               
              Else
	              nValUni   := Round(nValInt,2)
	              nTotIt    := Round(nValUni,2) * nQuantPA2 
	           EndIf
              iF nTotit <= 0
                 nTotIt := .01
              Endif    

              nValUni   := nTotIt / nQuantPA2

              Aadd(aRetPromo,{"D",nValUni,"",PB3->PB3_DESCON})

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³Calcula o Valor unitario.                         ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      Case    !EMPTY(PB3->PB3_VLUNIT)
           
              lPromo    := .T.
              nValUni   := Round(PB3->PB3_VLUNIT,2)
              nTotIt    := Round(PB3->PB3_VLUNIT,2) * nQuantPA2 

              iF nTotit <= 0
                  nTotIt := .01
              Endif    

              nValUni   := Round(nTotIt / nQuantPA2,2)

              Aadd(aRetPromo,{"V",nValUni,"",0})

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³Calcula o Valor para Brinde.                      ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      Otherwise
              lPromo    :=.T.
              lBrinde   :=.T.
              nQtBrinde := Int(nQuantPA2/PB3->PB3_QTDEPR)
              If nQtBrinde > 0
                 nQtBrinde := nQtBrinde * PB3->PB3_QTDEBR
                 Aadd(aRetPromo,{"B",0.01,PB3->PB3_PRODBR,nQtBrinde})                                  
              EndIf

     Endcase

Endif

If Len(aRetPromo) == 0
   Aadd(aRetPromo,{"N",0,"",0})                                     
EndIf

Return(aRetPromo)

////////////////////

Static Function GrCabe( _lRecLock , _cStatus )

   If _cStatus == "P"
      DbSelectArea("PA1")
      DbSetOrder(1)
      _lOk := DbSeek( xFilial("PA1") + _sEnvelo + _sClient  )
      If _lOk
         RecLock("PA1", .F. )
         Replace PA1_FLGSTA with _cStatus
         Replace PA1_HRPRE  with Substr(Time(),1,5)
         Replace PA1_MAQUIN with _sMiniLa
         Replace PA1_OPERAD with "MICROTERMINAL " + StrZero(Terminal,2)
         Replace PA1_DTPREC with dDataBase
         PA1->(DbCommit())
         PA1->(MsUnlock())       
      Else
         DbSelectArea("PA1")
     	 RecLock("PA1", .T. )
   	     Replace PA1_FILIAL with xFilial("PA1")
   	     Replace PA1_ENVELO with _sEnvelo
   	     Replace PA1_RESPON with "MICROTERMINAL " + StrZero(Terminal,2)
   	     Replace PA1_DTAINC with dDataBase
   	     Replace PA1_DTAPRE with dDataBase
   	     Replace PA1_CODCLI with Substr(_sClient,1,6)
   	     Replace PA1_NOMCLI with _sNomCli
   	     Replace PA1_TELCLI with _sTelCli
   	     Replace PA1_FLGSTA with _cStatus
   	     Replace PA1_VEND   with _sCodVen
   	     Replace PA1_LOJA   with Substr(_sClient,7,2)
   	     Replace PA1_FLGACU with .F. 
   	     Replace PA1_HRCAP  with Substr(Time(),1,5)
	        Replace PA1_DTPREC with dDataBase   	     
         PA1->( dbCommit() )
	     PA1->( msUnlock() )
      Endif
   Endif
Return

Static Function GrHist( _cStatus )

	GravaPA5(dDataBase,_sEnvelo,_cStatus,"MICROTERMINAL " + StrZero(Terminal,2),;
				  Substr(_sClient,1,6),Substr(_sClient,7,2),xFilial("PA5"),Time())
/*	
   DbSelectArea("PA5")
   RecLock("PA5",.T.)
   Replace PA5_FILIAL with xFilial("PA5")
   Replace PA5_DATA   with dDataBase
   Replace PA5_ENVELO with _sEnvelo
   Replace PA5_STATUS with _cStatus
   Replace PA5_RESPON with "MICROTERMINAL " + StrZero(Terminal,2)
   Replace PA5_CLIENT with Substr(_sClient,1,6)
   Replace PA5_LOJA   with Substr(_sClient,7,2)
   PA5->( dbCommit() )
   PA5->( msUnlock() )          
*/

Return

Static Function GrPrec()
   
   DbSelectArea("PA2")
   DbSetOrder(1)
   _lOk := DbSeek( xFilial("PA2") + _sEnvelo + _sClient + StrZero(_sItePro,2) )
   If _lOk                 
      RecLock("PA2",.F.)
      Replace PA2_QUANT  with _sQtdPre
      Replace PA2_QTDANT with Val(_sQtdTmp)
      Replace PA2_VRUNIT with _sVlrPro
      _sSubTot := _sSubTot + (_sQtdPre * PA2_VRUNIT)       
      PA2->(DbCommit())
      PA2->(MsUnlock())       
   Endif
   If _sProTem .and. _sBriTem
      _sBriIte := _sItePro
      _sItePro := _sItePro + 1
      _sSubTot := _sSubTot + (_sBriQtd * _sBriVlr)
      RecLock("PA2",.T.)
      Replace PA2_FILIAL with xFilial("PA2")
      Replace PA2_ENVELO with _sEnvelo
      Replace PA2_ITEM   with StrZero(_sItePro,2)
      Replace PA2_PRODUT with _sBriCod
      Replace PA2_QUANT  with _sBriQtd
      Replace PA2_VRUNIT with _sBriVlr
      Replace PA2_CLIENT with Substr(_sClient,1,6)
      Replace PA2_LOJA   with Substr(_sClient,7,2)
      Replace PA2_BRINDE with StrZero(_sBriIte,2)
      PA2->( dbCommit() )
      PA2->( msUnlock() )
   Endif

Return

Static Function DelBrinde()

   If !_mvMictPro .or. _sFatCli <> "S"
      Return()
   Endif   
   
   DbSelectArea("PA2")  
   DbSetOrder(1)   
   DbGoTop()
   _lOk := DbSeek( xFilial("PA2") + _sEnvelo + _sClient )
   If _lOk
      
      // Apagando os brindes
      Do While .T.
         If Eof() .or. PA2->PA2_ENVELO <> _sEnvelo .or. ;
            (PA2->PA2_CLIENT + PA2->PA2_LOJA) <> _sClient
            Exit
         Endif            
         If !Empty(PA2->PA2_BRINDE)
            RecLock("PA2",.F.)
            Delete
            PA2->( DbCommit() )
            PA2->( MsUnLock() )
         Endif
         PA2->( DbSkip() )
      Enddo      
      
      // Acertando o PA2_ITEM
      DbSelectArea("PA2")     
      DbGoTop()
      _lOk := DbSeek( xFilial("PA2") + _sEnvelo + _sClient )
      _nIteTmp := 01
      If _lOk
         Do While .T.
            If Eof() .or. PA2->PA2_ENVELO <> _sEnvelo .or. ;
               (PA2->PA2_CLIENT + PA2->PA2_LOJA) <> _sClient
               Exit
            Endif   
            RecLock("PA2",.F.)
            Replace PA2_ITEM with StrZero( _nIteTmp, 2 )
            PA2->( DbCommit() )
            PA2->( MsUnlock() )
            _nIteTmp++
            PA2->( DbSkip() )
         Enddo   
      Endif
   Endif
   
Return

Static Function LoginTer()

   If _nRemLog <> 0
      _nRemLog := CheckStation(SubStr(M0_SEQUENC,10,1),SubStr(M0_SEQUENC,1,1))
   Endif
   
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ RetPreco º Autor ³ Kelly Christine    º Data ³  07/01/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Retorna o Preco de Venda de acordo com a Tabela.           º±±
±±º          ³ Baseando-se nos parametros MV_TABPAD e MV_CONFCLI.         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK - Adpatado do VERTAB() para MicroTerminal            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RetPreco()

     Local _cConfCli := GetMv("MV_CONFCLI")   // Indica se e' para utilizar a configuracao do cliente padrao na Venda.
						                         // S = Utiliza / N = Nao Utiliza
     Local _cTabPad  := Iif(GetMv("MV_TABPAD")$"1|2|3|4|5|6|7|8|9",GetMv("MV_TABPAD"),"1") //	Tabela de Preco Padrao para digitacao das Vendas
     Local _cTabPrc  := _cTabPad	// Tabela de Precos que sera utilizada
     Local _nVlrTab  := 0			// Preco da Tabela a ser utilizada

     While .T.   // Existe o While, pq somente um MT podera executar de cada vez, como o retorno e' rapido, nao ficara' lento.
        If _lRetPreco         
           _lRetPreco := .F.

	       If (_cConfCli == "S")	//	Utiliza a Configuracao do Cliente na Venda
		       _cTabPrc := If(!Empty(_sCliTab),_sCliTab,_cTabPad)
	       Else
		       _cTabPrc := _cTabPad
	       EndIf
              
           _nVlrTab := &("SB0->B0_PRV" + _cTabPrc)
              
           _lRetPreco := .T.
	       Return(_nVlrTab)                
        Endif
     End
	
Return(_nVlrTab)