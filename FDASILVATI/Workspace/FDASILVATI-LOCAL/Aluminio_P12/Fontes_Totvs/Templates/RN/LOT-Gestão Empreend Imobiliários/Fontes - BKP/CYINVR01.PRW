#include "rwmake.ch"
#INCLUDE "SET.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CYINVR01 ³ Autor ³ Ricardo Beraldo       ³ Data ³ 26/05/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao do contrato de compra e venda                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³AP7                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³O programa trata contratos como (Empresas, Pessoa Fisica,   ³±±
±±³          ³Conjuge, Amasiado, Menores).                                ³±±
±±³          ³A logica consiste em enquadar o titular como pessoa juridica³±±
±±³          ³ou fisica, caso seja fisica verifica se existe conjuge ou   ³±±
±±³          ³amasiado, e se o tiular e menor. Com base nisso e dado carga³±±
±±³          ³em uma matrix respeitando o texto de cada caso.             ³±±
±±³Dica      ³A ligacao dos compradores se faz por uma variarel da matrix ³±±
±±³          ³chamada _cLIGACAO[?]                                        ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe da³CALLCRYS(<creport>,<cparam>,<copcoes>) onde                 ³±±
±±³funcao    ³<creport>= Nome do relatório Crystal,localizado no diretório³±±
±±³CALLCRYS  ³          apontado por MV_CRYSTAL, sem a extensão e path.   ³±±
±±³          ³<cparam> = Parƒmetros passados para o Crystal em vez de usar³±±
±±³          ³          o SX1, separados por vírgula ou ponto e vírgula.  ³±±
±±³          ³<copcoes>= Conjunto de opções para nao mostrar a tela da    ³±±
±±³          ³           SetPrint, composta por x;y;z;w, onde             ³±±
±±³          ³                         x = vídeo(1) ou impressora(3)      ³±±
±±³          ³                         y = Atualiza(0) ou não(1) os dados ³±±
±±³          ³                         z = Número de cópias               ³±±
±±³          ³                         w = Título do repo                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template FUNCTION CYINVR01(_xProposta)

Private _cTPCOMP,_cTRGCAS,_cTDTCAS,_cCCTit,_cLJCCTit,_cTipoTit,_nIdadeTit,_cSexoTit
Private _nQTDSOL,_nQTDFILHO,_nReg,_cModelo
Private CO1_EMPREEND,CO1_VEMPRESA,CO1_VCIDADE,CO1_VESTADO,CO1_VENDERECO,CO1_VCGC,CO1_ETAPA,CO1_QTDLOTES,CO1_LCARTORIO,CO1_LCIDADE,CO1_LESTADO,CO1_LREGCART,CO1_LDTREG,CO1_VLRVISTA,CO1_VLRPRAZO,CO1_IDC,CO1_IDCALT,CO1_JUROS,CO1_TEMMELHO,CO1_MELHORIA,CO1_VLRCONTRA,CO1_DATABASE,CO1_TXTCOMP,CO1_TPCOMP,CO1_DTVENDA

/**********************************************/
/* TIPO DE RELACAO DO SOLIDARIO COM O TITULAR */
/**********************************************/
Private _cAMA := "AMASIA"
Private _cCON := "CONJUG"
Private _cFIL := "FILHO"
Private _cIRM := "IRMAO"
Private _cMAE := "MAE"
Private _cPAI := "PAI"
Private _cOUT := "OUT"
Private _cMEN := "MENOR"

/***************************************/
//* DESCRICAO DOS REGIMES DE CASAMENTO */
/***************************************/
// Nao foi usado a X5 por motivo de acentuacao.
_cDESCRGCAS	:= Array(6)
_cDESCRGCAS[1] := "comunhão parcial de bens"
_cDESCRGCAS[2] := "separação legal de bens"
_cDESCRGCAS[3] := "separação de bens com pacto antinupcial"
_cDESCRGCAS[4] := "separação absoluta de bens com pacto antnupcial"
_cDESCRGCAS[5] := "participação final nos aquestos com pacto antinupcial"
_cDESCRGCAS[6] := "comunhão universal de bens com pacto antinupcial"
                                                         
Private _aSolProc := {}	// Matrix de solidario processados
Private _cCaminho, _cProposta
Private _xPar := "", _xConf := ""
                              
_cProposta := _xProposta

CRIAARQ()		// Cria se necessario 4 arquivos temporarios para geracao do relatorio.
CHKUSER()		// Verifica se ja existem registros para este usuario 
EMPREEND()		// Dados do Empreendimento
EMPRESA()		// Dados da Empresa
VALORES()		// Valor a vista e valor a prazo
INDICES()		// Indices do contrato
LOTES()			// Lotes vendidos no contrato
FORMAPGTO()		// Formas de pagamento do contrato
COMPRADORES() 	// Monta a lista de compradores
FINALIZA()		// Fecha os arquivos e chama o relatorio em Crystal

Return



// ----------------------------------------------------------------------------------------------------------//
// FINALIZA O RELATORIO                                      
// ----------------------------------------------------------------------------------------------------------//
Static Function FINALIZA()

CO1->(dbCloseArea())
CO2->(dbCloseArea())
CO3->(dbCloseArea())
CO4->(dbCloseArea())

_xPar := '"' + alltrim(CUSERNAME) + "," + '' + alltrim(_cProposta) + '"'

_xConf := "1;0;1;Contrato de Compra e Venda"

if !Empty(_cModelo)
	CALLCRYS(_cModelo,_xPar,_xConf)
else 
	Alert("Não foi encontrado um modelo de contrato para este empreendimento. Informe no cadastro de imóveis pasta contrato.")
endif

Return



// ----------------------------------------------------------------------------------------------------------//
// CRIA SE NECESSARIO TABELAS TEMPORARIAS                    
// ----------------------------------------------------------------------------------------------------------//
Static Function CRIAARQ()
                   
_cCaminho := "Contrato\"

//***********************************
//* Cria tabela temporaria CO1.DBF  *
//***********************************

_cArquivo := _cCaminho+"CO1"

IF !File(_cArquivo+".DBF")

	_aStruct := {}
	AAdd(_aStruct,{"USUARIO","C",20,0}) 	// Codigo do usuario do sistema
	AAdd(_aStruct,{"PROPOSTA","C",6,0})   	// Numero da proposta de venda
	AAdd(_aStruct,{"EMPREEND","C",60,0})	// Nome do empreendimento (Cabecalho)
	AAdd(_aStruct,{"VEMPRESA","C",40,0})	// Razao da empresa vendedora (I)
    AAdd(_aStruct,{"VCIDADE","C",20,0})	// Cidade da empresa vendedora (I)
	AAdd(_aStruct,{"VESTADO","C",30,0})	// Estado da empresa vendedora (I)
	AAdd(_aStruct,{"VENDERECO","C",30,0})	// Endereco da empresa vendedora (I)
	AAdd(_aStruct,{"VCGC","C",18,0})		// CGC da empresa vendedora (I)
    AAdd(_aStruct,{"ETAPA","C",30,0})		// Etapa que se encontra o empreendimento (III)
    AAdd(_aStruct,{"QTDLOTES","N",8,0})	// Qtd de lotes do contrado 
    AAdd(_aStruct,{"LCARTORIO","C",40,0})	// Nome do cartorio de registro (IV)
    AAdd(_aStruct,{"LCIDADE","C",40,0})	// Cidade onde se localiza o cartorio (IV)
    AAdd(_aStruct,{"LESTADO","C",30,0})	// Estado onde se localiza o cartorio (IV)
    AAdd(_aStruct,{"LREGCART","C",40,0})	// Referente ao registro no cartorio (V)
    AAdd(_aStruct,{"LDTREG","D",8,0})		// Data de registro no cartorio (V)
    AAdd(_aStruct,{"VLRVISTA","M",10,0})	// Valor a Vista (String) (VII)
    AAdd(_aStruct,{"VLRPRAZO","M",10,0})	// Valor a Prazo (String) (VII)
    AAdd(_aStruct,{"IDC","M",10,0})		// Indice utilizado para reajuste de preco (VIII)
    AAdd(_aStruct,{"IDCALT","M",10,0})		// Indices alternativos, caso seja extinto o indice indicado (IX)
    AAdd(_aStruct,{"JUROS","M",10,0})		// Percentual de Juros (X)		
    AAdd(_aStruct,{"TEMMELHO","C",1,0})	// Tem melhorias no Empreendimento [S]im ou [N]ao (XI)
    AAdd(_aStruct,{"MELHORIA","M",10,0})	// Melhorias Referente a Etapa do Empreendimento (XI)
    AAdd(_aStruct,{"VLRCONTRA","M",10,0})	// Valor do Contrato (XII)
    AAdd(_aStruct,{"DATABASE","C",20,0})	// Data Base (VIII) e (IX)
    AAdd(_aStruct,{"TXTCOMP","M",10,0})		// Texto completo dos Compradores (I)
	AAdd(_aStruct,{"TPCOMP","C",15,0})		// Tipo do comprador (Comprador, Compradora, Compradores ou Compradoras)	
	AAdd(_aStruct,{"DTVENDA","D",8,0})		// Data da venda    
	    
    dbCreate(_cArquivo,_aStruct)             
    
EndIF                      

dbUseArea(.T.,,_cArquivo,"CO1",.T.,.F.)


//***********************************
//* Cria tabela temporaria CO2.DBF  *
//***********************************

_cArquivo := _cCaminho+"CO2"

IF !File(_cArquivo+".DBF")

	_aStruct := {}
	AAdd(_aStruct,{"USUARIO","C",20,0}) 	// Codigo do usuario do sistema
	AAdd(_aStruct,{"PROPOSTA","C",6,0})   	// Numero da proposta de venda 
	AAdd(_aStruct,{"TPCOMP","C",15,0})		// Tipo do comprador (Comprador, Compradora, Compradores ou Compradoras)	
	AAdd(_aStruct,{"NATCOMP","C",60,0})		// Natureza do comprador (Comprador, Compradora ou Representante)
	AAdd(_aStruct,{"NOME","C",40,0})	 	// Nome do comprador (II)
    AAdd(_aStruct,{"ESTCIVIL","C",55,0})	// Estado Civil do comprador (II)
    AAdd(_aStruct,{"NACIONAL","C",55,0})	// Nacionalidade do comprador (II)
	AAdd(_aStruct,{"PROFISSAO","C",55,0})	// Profissao do comprador (II)    
	AAdd(_aStruct,{"PRERG","C",100,0})		// Pre texto do RG (II)           
	AAdd(_aStruct,{"RG","C",18,0})			// Numero do RG (II)
 	AAdd(_aStruct,{"ORGEXP","C",5,0})		// Orgao expeditor (II)
    AAdd(_aStruct,{"DATAEXP","D",8,0})		// Data de expedicao do RG (II)
	AAdd(_aStruct,{"PRECPF","C",100,0})		// Pre texto do CPF (II)           
    AAdd(_aStruct,{"CPF","C",18,0})			// Numero do CPF (II)                
	AAdd(_aStruct,{"PREEND","C",100,0})		// Pre texto do endereco (II)           
    AAdd(_aStruct,{"ENDERECO","M",10,0})	// Endereco do comprador (II)             
    AAdd(_aStruct,{"LIGACAO","C",250,0})	// Texto que liga um comprador e outro (II)
    AAdd(_aStruct,{"ASSINA","C",1,0})		// Identifica se o comprador assina ou nao o contrato (II)
      
    dbCreate(_cArquivo,_aStruct) 
    
EndIF                      

dbUseArea(.T.,,_cArquivo,"CO2",.T.,.F.)

//**********************************
//* Cria tabela temporaria CO3.DBF *
//**********************************

_cArquivo := _cCaminho+"CO3"

IF !File(_cArquivo+".DBF")

	_aStruct := {}
	AAdd(_aStruct,{"USUARIO","C",20,0}) 	// Codigo do usuario do sistema
	AAdd(_aStruct,{"PROPOSTA","C",6,0})   	// Numero da proposta de venda
	AAdd(_aStruct,{"QUADRA","C",50,0})		// Numero da Quadrar (IV)
	AAdd(_aStruct,{"LOTE","C",50,0})	 	// Numero do Lote (IV)
    AAdd(_aStruct,{"DESCRICAO","M",10,0})	// Descricao dos Lote (IV)
    AAdd(_aStruct,{"TEMMELHO","C",1,0})		// Tem melhorias no Empreendimento [S]im ou [N]ao (XI)
    AAdd(_aStruct,{"MELHORIAS","M",10,0})	// Melhorias do Lote (IV)
        
    dbCreate(_cArquivo,_aStruct)
    
EndIF                      

dbUseArea(.T.,,_cArquivo,"CO3",.T.,.F.)

//***********************************
//* Cria tabela temporaria CO4.DBF  *
//***********************************

_cArquivo := _cCaminho+"CO4"

IF !File(_cArquivo+".DBF")

	_aStruct := {}
	AAdd(_aStruct,{"USUARIO","C",20,0}) 	// Codigo do usuario do sistema
	AAdd(_aStruct,{"PROPOSTA","C",6,0})   // Numero da proposta de venda
    AAdd(_aStruct,{"DESCRICAO","M",10,0})	// Descicao da forma de pagamento (VII)
    
    dbCreate(_cArquivo,_aStruct)

EndIF                      

dbUseArea(.T.,,_cArquivo,"CO4",.T.,.F.)

Return



// ----------------------------------------------------------------------------------------------------------//
// VERIFICA SE EXISTEM REGISTROS NAS TABELAS TEMPORARIAS PARA ESTE USUARIO E REMOVE
// ----------------------------------------------------------------------------------------------------------//
Static Function CHKUSER()

DbSelectArea("CO1") // Contrato
CO1->(DbGotop())
While CO1->(!Eof())
   If alltrim(CO1->USUARIO) == alltrim(CUSERNAME)
      RecLock("CO1",.F.)                                 
      CO1->(DbDelete())
      CO1->(MsUnlock())
   endif
   CO1->(DbSkip())
EndDo

DbSelectArea("CO2") // Compradores
CO2->(DbGotop())
While CO2->(!Eof())
   If alltrim(CO2->USUARIO) == alltrim(CUSERNAME)
      RecLock("CO2",.F.)                                 
      CO2->(DbDelete())
      CO2->(MsUnlock())
   endif   
   CO2->(DbSkip())
EndDo

DbSelectArea("CO3") // Lotes
CO3->(DbGotop())
While CO3->(!Eof())
   If alltrim(CO3->USUARIO) == alltrim(CUSERNAME)
      RecLock("CO3",.F.)                                 
      CO3->(DbDelete())
      CO3->(MsUnlock())
   endif   
   CO3->(DbSkip())   
EndDo

DbSelectArea("CO4") // Forma de Pagto
CO4->(DbGotop())
While CO4->(!Eof())
   If alltrim(CO4->USUARIO) == alltrim(CUSERNAME)
      RecLock("CO4",.F.)                                 
      CO4->(DbDelete())
      CO4->(MsUnlock())
   endif   
   CO4->(DbSkip())   
EndDo

Return



// ----------------------------------------------------------------------------------------------------------//
// DADOS DO EMPREENDIMENTO, ETAPA, CARTORIO E MELHORIAS   
// ----------------------------------------------------------------------------------------------------------//
Static Function EMPREEND()

LEC->(dbSetOrder(1))
                                       
CO1_EMPREEND  := ""
CO1_ETAPA 	  := ""
CO1_LCARTORIO := ""
CO1_LREGCART  := ""
CO1_LCIDADE   := ""
CO1_LESTADO   := ""
CO1_LDTREG    := CTOD("")
CO1_TEMMELHO  := "N"
CO1_MELHORIA  := ""
CO1_DATABASE  := ""


_cModEmp 	:= ""	// Modelo no Empreendimento 
_cModelo	:= ""	// Modelo do Contrato


/******************/
/* Empreendimento */
/******************/
If LEC->(DbSeek(xFilial("LEC") + _cProposta))
   LE8->(dbSetOrder(1))
   If LE8->(DbSeek(xFilial("LE8") + Left(LEC->LEC_IMOVEL,1)+Space(Len(LEC->LEC_IMOVEL)-1) ) )   
      CO1_EMPREEND  := alltrim(LE8->LE8_DESC)
      CO1_LCIDADE	:= alltrim(LE8->LE8_CIDADE) 
              
      /**********/
      /* Modelo */
      /**********/
      _cModEmp		:= alltrim(LE8->LE8_MODCON)                        
      
      /**********************/
      /* Estado do Cartorio */
      /**********************/
	  SX5->(DbSetOrder(1))	
	  if SX5->(DbSeek(xfilial("SX5")+"12"+alltrim(LE8->LE8_UF)))		
	  	CO1_LESTADO := ALLTRIM(SX5->X5_DESCRI)
	  EndIf

   EndIf


   /*******/
   /* Etpa */
   /********/
   If LE8->(DbSeek(xFilial("LE8") + Left(LEC->LEC_IMOVEL,2)+Space(Len(LEC->LEC_IMOVEL)-2) ) )   
      CO1_ETAPA    := LE8->LE8_DESC
      
      /*************/
      /* Melhorias */
      /*************/
      CO1_MELHORIA := LE8->LE8_OBSERV

      /**********/
      /* Modelo */
      /**********/     
	  if !Empty(alltrim(LE8->LE8_MODCON))
      	  _cModelo	:= alltrim(LE8->LE8_MODCON)  
      Else
      	  _cModelo 	:= _cModEmp
	  EndIf
	  
//      if !Empty(CO1_MELHORIA)
//	      CO1_TEMMELHO := "S"
// 	  EndIf

      SetaCartorio()
   EndIf
EndIf             

CO1_DATABASE := "Data do Contrato"

Return



// ----------------------------------------------------------------------------------------------------------//
// DADOS DA EMPRESA
// ----------------------------------------------------------------------------------------------------------//

Static Function EMPRESA()

CO1_VEMPRESA  := ""
CO1_VCIDADE   := ""
CO1_VESTADO   := ""
CO1_VENDERECO := ""
CO1_VCGC      := ""


SM0->(dbSetOrder(1))
If SM0->(DbSeek(CNUMEMP))
   	CO1_VEMPRESA  := SM0->M0_NOMECOM
   	CO1_VCIDADE   := SM0->M0_CIDENT
   	CO1_VESTADO   := SM0->M0_ESTENT
   	CO1_VENDERECO := SM0->M0_ENDENT
   	CO1_VCGC      := Transform(SM0->M0_CGC,"@R 999.999.999/9999-99")
   
    
   	/*********************/
   	/* Estado da Empresa */
   	/*********************/
   	SX5->(DbSetOrder(1))	
   	if SX5->(DbSeek(xfilial("SX5")+"12"+alltrim(SM0->M0_ESTENT)))		
  		CO1_VESTADO := ALLTRIM(SX5->X5_DESCRI)
	EndIf

	IF EMPTY(SM0->M0_CGC)
		CO1_VEMPRESA  := "EMPRESA TESTE"
		CO1_VCIDADE   := "SAO PAULO"
		CO1_VESTADO   := "SP"
		CO1_VENDERECO := "AV BRAZ LEME, 1399"
		CO1_VCGC      := "123.456.789/0001-99"
    EndIf
   
EndIf


Return



// ----------------------------------------------------------------------------------------------------------//
// Valores (Vista e Prazo) e Valor do Contrato
// ----------------------------------------------------------------------------------------------------------//
Static Function VALORES()

CO1_VLRVISTA  := ""
CO1_VLRPRAZO  := ""
CO1_VLRCONTRA := ""

LEB->(DbSetOrder(1))
if LEB->(DbSeek(xfilial("LEB")+_cProposta))
	if !Empty(LEB->LEB_TOTAL)
		CO1_VLRCONTRA := "R$ " + ALLTRIM(Transform(LEB->LEB_TOTAL,"@E 9,999,999.99")) + " (" + lower(Extenso(LEB->LEB_TOTAL)) + ")"
		CO1_VLRVISTA  := "a) Valor a Vista: " + CO1_VLRCONTRA
    EndIf

  	if !Empty(LEB->LEB_PRICE)
		CO1_VLRPRAZO := "b) Valor a Prazo: R$ " + ALLTRIM(Transform(LEB->LEB_TOTAL+LEB->LEB_PRICE,"@E 9,999,999.99")) + " (" + lower(Extenso(LEB->LEB_TOTAL+LEB->LEB_PRICE)) + ")"
    EndIf
EndIf

Return



// ----------------------------------------------------------------------------------------------------------//
// Indice, Juros e Indices Alternativos 
// ----------------------------------------------------------------------------------------------------------//
Static Function INDICES()

Private _nMarcador := 97      

CO1_IDC    	:= ""
CO1_JUROS   := ""
CO1_IDCALT 	:= ""

LF8->(DbSetOrder(1))
if LF8->(DbSeek(xfilial("LF8")+_cProposta))
    While LF8->(!Eof()) .AND. LF8->LF8_PROPOS = _cProposta
		if !Empty(LF8->LF8_INDICE) .AND. Empty(CO1_IDC)
			CO1_IDC := LF8->LF8_INDICE
    	EndIf

		if !Empty(LF8->LF8_TAXAPR) .AND. LF8->LF8_TAXAPR > 0 .AND. Empty(CO1_JUROS)
			CO1_JUROS := ALLTRIM(Transform(LF8->LF8_TAXAPR,"@E 999.99%")) + " (" + lower(Extenso(LF8->LF8_TAXAPR,.T.)) + ")" 
    	EndIf
        LF8->(DbSkip())
    EndDo
EndIf
              

/************************/
/* Indices Alternativos */
/************************/
	
SX5->(DbSetOrder(1))	
if SX5->(DbSeek(xfilial("SX5")+"IZ"))		
	while SX5->(!Eof()) .AND. SX5->X5_TABELA == "IZ"
		CO1_IDCALT := CO1_IDCALT + CHR(_nMarcador) + ") " +  ALLTRIM(SX5->X5_DESCRI) + CHR(13)
		_nMarcador := _nMarcador + 1
		SX5->(Dbskip())
	EndDo                                              
EndIf

Return



// ----------------------------------------------------------------------------------------------------------//
// (CO3) Carrega Lotes 
// ----------------------------------------------------------------------------------------------------------//
Static Function LOTES()

CO1_QTDLOTES  := 0

LEC->(DbSetOrder(1))
if LEC->(DbSeek(xfilial("LEC")+_cProposta))
	while LEC->(!Eof()) .AND. LEC->LEC_PROPOS = _cProposta
		LE8->(DbSetOrder(1))
    	if LE8->(DbSeek(xfilial("LE8")+LEC->LEC_IMOVEL))
			Reclock("CO3",.T.)
			
			CO3->USUARIO   	:= CUSERNAME
			CO3->PROPOSTA  	:= _cProposta
			CO3->QUADRA    	:= substr(LE8->LE8_COD,5,2)
			CO3->LOTE      	:= substr(LE8->LE8_COD,9,4)
			CO3->DESCRICAO 	:= LE8->LE8_OBSERV
	                
			CO3->TEMMELHO := "N"
				                                       
		 	LFI->(DbSetOrder(1))
			if LFI->(DbSeek(xfilial("LFI")+LE8->LE8_MELHOR))
				CO3->MELHORIAS 	:= LFI->LFI_DESC
				if !Empty(LFI->LFI_DESC)
					CO3->TEMMELHO 	:= "S"
					CO1_TEMMELHO 	:= "S"
				EndIf				
			Else 
				CO3->MELHORIAS 	:= ""			
			EndIf
			
			
			CO3->(MsUnlock())

	    	CO1_QTDLOTES := CO1_QTDLOTES + 1
		EndIf

		LEC->(DbSkip())
	EndDo
EndIf

Return



// ----------------------------------------------------------------------------------------------------------//
// (CO4) FORMA DE PAGAMENTO  
// ----------------------------------------------------------------------------------------------------------//
Static Function FORMAPGTO()

Private _nMarcador, _cPlural

_nMarcador      := 97      

LF8->(DbSetOrder(1))
if LF8->(DbSeek(xfilial("LF8")+_cProposta))
	
	while LF8->(!Eof()) .AND. LF8->LF8_PROPOS = _cProposta
		
		LFD->(DbSetOrder(1))
    	if LFD->(DbSeek(xfilial("LFD")+LF8->LF8_TIPO))
            
            if !Empty(LFD->LFD_PLURAL)
            	_cPlural := LFD->LFD_PLURAL
            else
            	_cPlural := "[?TpParcela(" + Alltrim(LF8->LF8_TIPO) + ")]"
            EndIf
            
            RecLock("CO4",.T.)

			CO4->USUARIO   	:= CUSERNAME
			CO4->PROPOSTA  	:= _cProposta
            
     		DO CASE
     		CASE LFD->LFD_TIPO = "S" 	// Tratamento de Sinal
				CO4->DESCRICAO := CHR(_nMarcador) + ") R$ "
				CO4->DESCRICAO := CO4->DESCRICAO + ALLTRIM(Transform(LF8->LF8_VALOR,"@E 99,999,999.99"))
				CO4->DESCRICAO := CO4->DESCRICAO + " (" + lower(Extenso(LF8->LF8_VALOR))
				CO4->DESCRICAO := CO4->DESCRICAO + ") recebidos a titulo de sinal e princípio de pagamento, cuja quitação ocorrerá automaticamente após a compensação e pagamento bancário."
		 		
		 		_nMarcador := _nMarcador + 1
		 		        	

     		CASE LFD->LFD_TIPO = "E" 	// Tratamento de Entrada
				CO4->DESCRICAO := CHR(_nMarcador) + ") R$ "
				CO4->DESCRICAO := CO4->DESCRICAO + ALLTRIM(Transform(LF8->LF8_VALOR,"@E 99,999,999.99"))
				CO4->DESCRICAO := CO4->DESCRICAO + " (" + lower(Extenso(LF8->LF8_VALOR))
				CO4->DESCRICAO := CO4->DESCRICAO + ") recebidos a titulo de entrada, cuja quitação ocorrerá automaticamente após a compensação e pagamento bancário."

		 		_nMarcador := _nMarcador + 1
		 	

     		CASE LFD->LFD_TIPO = "P" 	// Tratamento de Parcelamento
				CO4->DESCRICAO := CHR(_nMarcador) + ") R$ "
				CO4->DESCRICAO := CO4->DESCRICAO + ALLTRIM(Transform(LF8->LF8_VALOR,"@E 99,999,999.99"))
				CO4->DESCRICAO := CO4->DESCRICAO + " (" + lower(Extenso(LF8->LF8_VALOR)) + ") "
								 
				if LF8->LF8_QTDPAR = 1 // Uma parcela
					CO4->DESCRICAO := CO4->DESCRICAO + "que deverão ser pago em 1 (uma) prestação " + ;
									LFD->LFD_SING + 	", no valor de R$ "
	  
				    LF7->(DbSetOrder(3))
				    if LF7->(DbSeek(xfilial("LF7")+ LF8->LF8_PROPOS + LF8->LF8_SEQ + LF8->LF8_TIPO))
				    	CO4->DESCRICAO := CO4->DESCRICAO + ALLTRIM(Transform(LF7->LF7_VALOR,"@E 99,999,999.99"))
						CO4->DESCRICAO := CO4->DESCRICAO + " (" + lower(Extenso(LF7->LF7_VALOR))
						CO4->DESCRICAO := CO4->DESCRICAO + "), correspondente ao valor original de R$ "
			    	endif
				
					CO4->DESCRICAO := CO4->DESCRICAO + ALLTRIM(Transform((LF8->LF8_VALOR / LF8->LF8_QTDPAR),"@E 99,999,999.99"))
					CO4->DESCRICAO := CO4->DESCRICAO + " (" + lower(Extenso((LF8->LF8_VALOR / LF8->LF8_QTDPAR))) + ")"
													
					if LF8->LF8_PRICE = "S" 
						CO4->DESCRICAO := CO4->DESCRICAO + ", acrescida de juros Tabela Price "
						CO4->DESCRICAO := CO4->DESCRICAO + ALLTRIM(Transform(LF8->LF8_TAXAPR,"@E 999.99%")) + " a.a. ("
						CO4->DESCRICAO := CO4->DESCRICAO + lower(Extenso(LF8->LF8_TAXAPR,.T.)) + "porcento ao ano), vencendo-se em "
						CO4->DESCRICAO := CO4->DESCRICAO + DTOC(LF8->LF8_PRIMVE)
					EndIf
				
					CO4->DESCRICAO := CO4->DESCRICAO + "."	
				
		 		Endif

				if LF8->LF8_QTDPAR > 1 // Mais de uma parcela
					CO4->DESCRICAO := CO4->DESCRICAO + "que deverão ser pagos em "
					CO4->DESCRICAO := CO4->DESCRICAO + ALLTRIM(Transform(LF8->LF8_QTDPAR,"@E 9999")) + " ("
					CO4->DESCRICAO := CO4->DESCRICAO + lower(Extenso(LF8->LF8_QTDPAR,.T.))
					CO4->DESCRICAO := CO4->DESCRICAO + ") prestações " + ALLTRIM(_cPlural) + " e consecutivas, no valor de R$ "
	  
		  		    LF7->(DbSetOrder(3))
				    if LF7->(DbSeek(xfilial("LF7")+ LF8->LF8_PROPOS + LF8->LF8_SEQ + LF8->LF8_TIPO))
			    		CO4->DESCRICAO := CO4->DESCRICAO + ALLTRIM(Transform(LF7->LF7_VALOR,"@E 99,999,999.99"))
						CO4->DESCRICAO := CO4->DESCRICAO + " (" + lower(Extenso(LF7->LF7_VALOR))
						CO4->DESCRICAO := CO4->DESCRICAO + "), cada uma, correspondente ao valor original de R$ "
			 	   endif
				
					CO4->DESCRICAO := CO4->DESCRICAO + ALLTRIM(Transform((LF8->LF8_VALOR / LF8->LF8_QTDPAR),"@E 99,999,999.99")) + " (" 
					CO4->DESCRICAO := CO4->DESCRICAO + lower(Extenso((LF8->LF8_VALOR / LF8->LF8_QTDPAR))) + ")"
													
					if LF8->LF8_PRICE = "S" 
						CO4->DESCRICAO := CO4->DESCRICAO + ", acrescidas de juros Tabela Price "
						CO4->DESCRICAO := CO4->DESCRICAO + ALLTRIM(Transform(LF8->LF8_TAXAPR,"@E 999.99%")) + " a.a. ("
						CO4->DESCRICAO := CO4->DESCRICAO + lower(Extenso(LF8->LF8_TAXAPR,.T.))
						CO4->DESCRICAO := CO4->DESCRICAO + " porcento ao ano), vencendo-se a primeira delas em "
						CO4->DESCRICAO := CO4->DESCRICAO + DTOC(LF8->LF8_PRIMVE)
						CO4->DESCRICAO := CO4->DESCRICAO + " e as demais em igual dia dos meses subsequentes, com incidência de reajustamento monetário"
					EndIf
	                                                                                                          
					CO4->DESCRICAO := CO4->DESCRICAO + "."

		 		Endif
		 	
		 		_nMarcador := _nMarcador + 1

     		EndCase
     		
     		CO4->(MsUnlock())
		EndIf	
  
		LF8->(DbSkip())
	EndDo
EndIf

Return



// ----------------------------------------------------------------------------------------------------------//
// TRATA A LISTA DE COMPRADORES - TITULAR E SOLIDARIOS
// ----------------------------------------------------------------------------------------------------------//
STATIC FUNCTION COMPRADORES()
Local i := 0

                          
/************************/
/* VARIAVEIS DO TITULAR */
/************************/
_cTRGCAS  	:= "" 		// Regime de Casamento do Titular (1-Parcial, 2-Universal e 3-Legal)
_cTDTCAS  	:= CTOD("") // Data do Casamento do Titular
_cTit	 	:= "" 		// Codigo do Titular
_cLjTit  	:= "" 		// Loja do Titular
_cCCTit	 	:= "" 		// Conjuge ou Companheiro titular
_cLJCCTit  	:= "" 		// Loja do Conjuge ou Companheio do titular
_cCCSol 	:= ""		// Conjuge ou Companheiro do Solidario
_cLJCCSol   := ""		// Loja do Conjuge ou Companheiro do Solidario
_cTipoTit	:= "F"		// Tipo do Titular F=Fisico ou J=Juridico
_nIdadeTit	:= 0		// Idade do Titular 
_nIdadeMen	:= 0		// Idade do Solidario Menor
_cSexoTit	:= "M"		// Sexo do Titular
_nQtdAssMen	:= 0		// Quantidade de Menores Assistidos
_cTxtAssMen	:= ""		// Texto dos Menores Assistidos
_nQtdRepMen	:= 0		// Quantidade de Menores Representador
_cTxtRepMen	:= ""		// Texto dos Menores Representados

/************************/
/* VARIAVEIS AUXILIARES */
/************************/
_nQTDSOL	:= 0	// Qtd de Solidarios da proposta
_nQTDFILHO  := 0	// Qtd de Filhos do Titular (Uso Futuro)
_nReg		:= 0	// Controla o registro corrente do solidario
_cTPCOMP	:= ""	// Tipo de comprador. Ex Comprador, Compradores, Compradora, Compradoras


/********************/
/* CODIGO DO TILUAR */
/********************/
LEB->(DbSetOrder(1))
if LEB->(DbSeek(xfilial("LEB")+_cProposta))
	_cTit 	:= LEB->LEB_TITULA
	_cLjTit	:= LEB->LEB_LOJA
EndIf


/********************************/
/* VERIFICA A QTD DE SOLIDARIOS */
/********************************/
LEA->(DbSetOrder(1))
if LEA->(DbSeek(xfilial("LEA")+_cProposta))
	While LEA->(!Eof() .AND. LEA->LEA_PROPOS = _cProposta)
		_nQTDSOL := _nQTDSOL + 1	
		
		/*********************/		
		/* TIPO DE COMPRADOR */
		/*********************/
		if Empty(_cTPCOMP)
			SA1->(DbSetOrder(1))	
			if SA1->(DbSeek(xfilial("SA1")+LEA->LEA_CODSOL+LEA->LEA_LJSOLI))		
				if SA1->A1_CYSEXO = "M"
					_cTPCOMP := "Comprador"
				EndIf
			EndIf
        EndIF                  
        
		/*************************************/		
		/* CONJUGE OU COMPANHEIRO DO TITULAR */
		/*************************************/		

		if LEA->LEA_CONJU = _cTit .AND. LEA->LEA_LJCONJ = _cLjTit
			_cCCTit	 	:= LEA->LEA_CONJU
			_cLJCCTit  	:= LEA->LEA_LJCONJ
		EndIf 
		        
        LEA->(DbSkip())
	EndDo
EndIf


/*****************************************/
/* VARIAVEIS DE ARRAY PARA OS SOLIDARIOS */
/*****************************************/
_cNOME 		:= Array(_nQTDSOL+1) 	// Nome do comprador
_cNATCOMP	:= Array(_nQTDSOL+1) 	// Natureza do Comprador (Comprador, Compradora, Representante)
_cNACIONAL 	:= Array(_nQTDSOL+1) 	// Nacionalidade do comprador
_cESTCIVIL 	:= Array(_nQTDSOL+1)	// Estado civil do comprador
_cPROF		:= Array(_nQTDSOL+1) 	// Profissao do comprador
_cPRERG		:= Array(_nQTDSOL+1) 	// Texto que antecede o numero do RG, para efeito de concordancia
_cRG		:= Array(_nQTDSOL+1)	// Numero do RG do comprador
_cORGEXP	:= Array(_nQTDSOL+1) 	// Orgao expeditor do RG do comprador
_cDTEXP		:= Array(_nQTDSOL+1) 	// Data de expedicao do RG do comprador
_cPRECPF	:= Array(_nQTDSOL+1)	// Texto que antecede o numero do CPF, para efeito de concordancia
_cCPF		:= Array(_nQTDSOL+1)	// Numero do CPF do comprador
_cPREEND	:= Array(_nQTDSOL+1)	// Texto que antecede o endereco, para efeito de concordancia
_cEND		:= Array(_nQTDSOL+1)	// Endereco do comprador (Cidade + Estado + Rua + Bairro + CEP + Fone) caso exista tudo isso.
_cLIGACAO	:= Array(_nQTDSOL+1)	// Texto utilizado para ligar os compradores respeitando a concordancia, caso seja mais de um
_cASSINA 	:= Array(_nQTDSOL+1)	// Identifica se o solidario assina ou nao

for i := 1 to (_nQTDSOL+1)
	_cNOME[i]		:= ""
	_cNATCOMP[i]	:= ""
	_cNACIONAL[i]	:= ""
	_cESTCIVIL[i]	:= ""
	_cPROF[i]		:= ""
	_cPRERG[i]		:= ""
	_cRG[i]			:= ""
	_cORGEXP[i]		:= ""
	_cDTEXP[i]		:= ""
	_cPRECPF[i]		:= ""
	_cCPF[i]		:= ""
	_cPREEND[i]		:= ""
	_cEND[i]		:= ""
	_cLIGACAO[i]	:= ""
	_cASSINA[i]		:= ""
Next

CO1_DTVENDA := CTOD("")		// Data da venda

/********************/
/* DADOS DO TITULAR */
/********************/
LEB->(DbSetOrder(1))
if LEB->(DbSeek(xfilial("LEB")+_cProposta))

	CO1_DTVENDA := LEB->LEB_DTVEND

	SA1->(DbSetOrder(1))	
	if SA1->(DbSeek(xfilial("SA1")+LEB->LEB_TITULA+LEB->LEB_LOJA))		
     
		_cNOME[1]	:= SA1->A1_NOME
                                 
		/***********************/
		/* REGIME DE CASAMENTO */
		/***********************/
		if !Empty(SA1->A1_CYRGCAS) 		
			_cTRGCAS  	:= _cDESCRGCAS[VAL(SA1->A1_CYRGCAS)] // Nao foi usado a X5 por motivo de acentuacao.
		EndIf		                  
		
		_cTDTCAS  	:= SA1->A1_CYDTCAS

		if !Empty(SA1->A1_CARGO1)
			_cPROF[1]	 := SA1->A1_CARGO1 
		Else
			_cPROF[1]	 := SA1->A1_CARGO2 
		EndIf
		
		_cSexoTit := SA1->A1_CYSEXO
		
		if _cSexoTit = "M" 
			_cTPCOMP := "Comprador"
		EndIf                      
		
		_cTipoTit := SA1->A1_PESSOA
                                   
		/*********************************/
		/* CALCULO DE IDADE - PROVISORIO */
		/*********************************/
		if !Empty(SA1->A1_DTNASC)
			if SA1->A1_DTNASC < ctod("01/01/50")  
				_nIdadeTit := 21	        	
			Else
	        	_nIdadeTit := ((date() - SA1->A1_DTNASC) / 365)	         
	  		EndIf
    	Else
    	    _nIdadeTit := 21
    	EndIf

		/**********************************************************************************/	
		/* VERIFICA SE O TITULAR E CASADO OU TEM COMPANHEIRO E TRATA O TITULAR COMO MAIOR */
		/**********************************************************************************/

		if	SA1->A1_CYCIVIL = "C" .OR. SA1->A1_CYCIVIL = "O" // C-Casado, O-Companheiro
   	    	_nIdadeTit  := 21
        EndIf                           

		/*****************/        
		/* PESSOA FISICA */
		/*****************/
		if _cTipoTit = "F"
				
			_cRG[1]		:= SA1->A1_PFISICA
			_cORGEXP[1]	:= SA1->A1_CYEMIRG
			_cDTEXP[1]	:= DTOC(SA1->A1_CYDTEMI)
			_cCPF[1]	:= Transform(SA1->A1_CGC,"@R 999.999.999-99")
		    
			_cASSINA[1]		:= "S"		

			if SA1->A1_CYSEXO = "M"		// Maculino
				
				/**********************************************/
				/* TRATAMENTO DO _cTPCOMP (TIPO DE COMPRADOR) */
				/**********************************************/
				If _nQTDSOL > 0 
					if Empty(_cTPCOMP)
						_cTPCOMP := "Compradoras"
					Else 
						_cTPCOMP := "Compradores"	
					EndIf
				Else
					if Empty(_cTPCOMP)
						_cTPCOMP := "Compradora"	
					Else                            
						_cTPCOMP := "Comprador"	
					EndIf
				EndIf

				_cPRERG[1]	 := "portador da cédula de identidade RG n.º"
				_cPRECPF[1]	 := "inscrito no CPF/MF sob o n.º"
			                           

				/*************************/
				/* Busca a Nacionalidade */
				/*************************/
				LFH->(DbSetOrder(1))	
				if LFH->(DbSeek(xfilial("LFH")+"34"+SA1->A1_CYNACIO))		
					_cNACIONAL[1] := LFH->LFH_MASC  
				Else
					_cNACIONAL[1] := "[?Nacional(34/" + Alltrim(SA1->A1_CYNACIO) + ")]"				
				EndIf
                                      

		   		/************************/
				/* Busca o Estado Civil */
				/************************/
				LFH->(DbSetOrder(1))	
				if LFH->(DbSeek(xfilial("LFH")+"33"+SA1->A1_CYCIVIL))		
					_cESTCIVIL[1] := LFH->LFH_MASC
				Else
					_cESTCIVIL[1] := "[?EstCivil(33/" + Alltrim(SA1->A1_CYCIVIL) + ")]"
				EndIf


		   	 	/********************/
				/* MENOR DE 16 ANOS */
				/********************/
				if _nIdadeTit < 16

					_nQtdRepMen	:= _nQtdRepMen + 1
					_cTxtRepMen	:= "Representado"
                    
					If _nQTDSOL = 1
			        	_cTPCOMP 		:= "Comprador"	
					EndIf
					
					_cNATCOMP[1] 	:= "Representado"		        
		        	_cPREEND[1]		:= "menor impúbere, "
		        	_cASSINA[1]		:= "N"
		        	
					if !Empty(SA1->A1_DTNASC)
						_cPREEND[1]	 := _cPREEND[1] + "nascido em " + DTOC(SA1->A1_DTNASC) + ", residente e domiciliado na "
					EndIf
	                  
		   	 	/********************/
				/*  DE 16 a 18 ANOS */
				/********************/
				ElseIf _nIdadeTit < 18
                    
                    _nQtdAssMen	:= _nQtdAssMen + 1
					_cTxtAssMen	:= "Assistido"
					
					If _nQTDSOL = 1                      
						_cTPCOMP 		:= "Comprador"
					EndIf
					
					_cNATCOMP[1] 	:= "Comprador"
		        	_cPREEND[1]	 	:= "menor púbere, "
		        	
					if !Empty(SA1->A1_DTNASC)
						_cPREEND[1]	 := _cPREEND[1] + "nascido em " + DTOC(SA1->A1_DTNASC) + ", residente e domiciliado na "
					EndIf
					                
		   	 	/*************************/
				/* MAIOR DE 16 a 18 ANOS */
				/*************************/
				Else
					_cPREEND[1]		:= "residente e domiciliado na "				
					_cNATCOMP[1] 	:= "Comprador"
                EndIf

				
				If _nQTDSOL = 0 
					_cLIGACAO[1]	 := "doravante designado simplesmente " + ALLTRIM(_cTPCOMP) + "."
				EndIf                         
            
			else		// Feminino

				/**********************************************/
				/* TRATAMENTO DO _cTPCOMP (TIPO DE COMPRADOR) */
				/**********************************************/

				If _nQTDSOL > 0 
					if Empty(_cTPCOMP)
						_cTPCOMP := "Compradoras"
					Else 
						_cTPCOMP := "Compradores"	
					EndIf
				Else
					if Empty(_cTPCOMP)
						_cTPCOMP := "Compradora"	
					Else                            
						_cTPCOMP := "Comprador"	
					EndIf
				EndIf
				
				_cPRERG[1]	 := "portadora da cédula de identidade RG n.º"
				_cPRECPF[1]	 := "inscrita no CPF/MF sob o n.º"
			
							
				/*************************/
				/* Busca a Nacionalidade */
				/*************************/
				LFH->(DbSetOrder(1))	
				if LFH->(DbSeek(xfilial("LFH")+"34"+SA1->A1_CYNACIO))		
					_cNACIONAL[1] := ALLTRIM(LFH->LFH_FEM) 
				Else
					_cNACIONAL[1] := "[?Nacional(34/" + Alltrim(SA1->A1_CYNACIO) + ")]"				
				EndIf                     
		   	
				
           	 	/************************/
				/* Busca o Estado Civil */
				/************************/
				LFH->(DbSetOrder(1))	
				if LFH->(DbSeek(xfilial("LFH")+"33"+SA1->A1_CYCIVIL))		
					_cESTCIVIL[1] := ALLTRIM(LFH->LFH_FEM)
				Else
					_cESTCIVIL[1] := "[?EstCivil(33/" + Alltrim(SA1->A1_CYCIVIL) + ")]"
				EndIf



		   	 	/********************/
				/* MENOR DE 16 ANOS */
				/********************/
				if _nIdadeTit < 16
					
					_nQtdRepMen	:= _nQtdRepMen + 1
					if Empty(_cTxtRepMen) 
						_cTxtRepMen	:= "Representada"
					EndIf
					
					If _nQTDSOL = 1					
			        	_cTPCOMP 		:= "Compradora"
					EndIf
					
					_cNATCOMP[1] 	:= "Representada"
		        	_cPREEND[1]		:= "menor impúbere, "
		        	_cASSINA[1]		:= "N"
		        	
					if !Empty(SA1->A1_DTNASC)
						_cPREEND[1]	 := _cPREEND[1] + "nascida em " + DTOC(SA1->A1_DTNASC) + ", residente e domiciliada na "
					EndIf
	                  
		   	 	/********************/
				/*  DE 16 a 18 ANOS */
				/********************/
				ElseIf _nIdadeTit < 18
					
					_nQtdAssMen	:= _nQtdAssMen + 1
					if Empty(_cTxtAssMen) 
						_cTxtAssMen	:= "Assistida"
					EndIf

					If _nQTDSOL = 1								
						_cTPCOMP 		:= "Compradora"
					EndIf
					
		        	_cNATCOMP[1] 	:= "Compradora"
		        	_cPREEND[1]		:= "menor púbere, "
		        	
					if !Empty(SA1->A1_DTNASC)
						_cPREEND[1]	 := _cPREEND[1] + "nascida em " + DTOC(SA1->A1_DTNASC) + ", residente e domiciliada na "
					EndIf
					                
		   	 	/*************************/
				/* MAIOR DE 16 a 18 ANOS */
				/*************************/
				Else
					_cPREEND[1]	 := "residente e domiciliada na "				
				    _cNATCOMP[1] := "Compradora"
                EndIf       	
       	
				If _nQTDSOL = 0 
					_cLIGACAO[1]	 := "doravante designada simplesmente " + ALLTRIM(_cTPCOMP) + "."
				EndIf
	   		EndIf
        
        
      	  	/*************/
       	 	/* MUNICIPIO */
        	/*************/
			if !Empty(SA1->A1_MUN)
				_cEND[1] := _cEND[1] + "cidade de " + ALLTRIM(SA1->A1_MUN) + ", "
        	EndIf
       
                    
        	/**********/
			/* ESTADO */ 
			/**********/
 			if !Empty(SA1->A1_EST)
				SX5->(DbSetOrder(1))	
				if SX5->(DbSeek(xfilial("SX5")+"12"+SA1->A1_EST))		
					_cEND[1] := _cEND[1] + "estado de " + ALLTRIM(SX5->X5_DESCRI) + ", "
				EndIf
       	 	EndIf
       

       	 	/*******/
        	/* RUA */
        	/*******/
			if !Empty(SA1->A1_END)
				_cEND[1] := _cEND[1] + "na " + ALLTRIM(SA1->A1_END) + ", "
        	EndIf


        	/**********/
        	/* BAIRRO */
        	/**********/
			if !Empty(SA1->A1_BAIRRO)
				_cEND[1] := _cEND[1] + "no " + ALLTRIM(SA1->A1_BAIRRO) + ", "
       	 	EndIf


        	/*******/
        	/* CEP */
        	/*******/
			if !Empty(SA1->A1_CEP)
				_cEND[1] := _cEND[1] + "CEP " + ALLTRIM(SA1->A1_CEP) 
        	EndIf


        	/************/
        	/* TELEFONE */
        	/************/
			if !Empty(SA1->A1_TEL)
				_cEND[1] := _cEND[1] + ", telefone " + ALLTRIM(SA1->A1_TEL) 
        	EndIf
                        



		/*******************/        
		/* PESSOA JURIDICA */
		/*******************/
	   	Else                
	   	
			_cNATCOMP[1] 	:= "Compradora"
			_cTPCOMP 		:= "Compradora"	
			_cPREEND[1]		:= "com sede na "
			_cASSINA[1]		:= "S"		


      	  	/*************/
       	 	/* MUNICIPIO */
        	/*************/
			if !Empty(SA1->A1_MUN)
				_cEND[1] := _cEND[1] + "cidade de " + ALLTRIM(SA1->A1_MUN) + ", "
        	EndIf
       
                    
        	/**********/
			/* ESTADO */ 
			/**********/
 			if !Empty(SA1->A1_EST)
				SX5->(DbSetOrder(1))	
				if SX5->(DbSeek(xfilial("SX5")+"12"+SA1->A1_EST))		
					_cEND[1] := _cEND[1] + "estado de " + ALLTRIM(SX5->X5_DESCRI) + ", "
				EndIf
       	 	EndIf
       

       	 	/*******/
        	/* RUA */
        	/*******/
			if !Empty(SA1->A1_END)
				_cEND[1] := _cEND[1] + "na " + ALLTRIM(SA1->A1_END) + ", "
        	EndIf


        	/**********/
        	/* BAIRRO */
        	/**********/
			if !Empty(SA1->A1_BAIRRO)
				_cEND[1] := _cEND[1] + "no " + ALLTRIM(SA1->A1_BAIRRO) + ", "
       	 	EndIf


        	/*******/
        	/* CEP */
        	/*******/
			if !Empty(SA1->A1_CEP)
				_cEND[1] := _cEND[1] + "CEP " + ALLTRIM(SA1->A1_CEP) 
        	EndIf


        	/************/
        	/* TELEFONE */
        	/************/
			if !Empty(SA1->A1_TEL)
				_cEND[1] := _cEND[1] + ", telefone " + ALLTRIM(SA1->A1_TEL) 
        	EndIf

			_cRG[1]			:= ""
			_cPRERG[1]	 	:= ""
			_cORGEXP[1]		:= ""
			_cDTEXP[1]		:= ""
			_cPRECPF[1]	 	:= "inscrita no CNPJ/MF sob o n.º"
			_cCPF[1]	 	:= Transform(SA1->A1_CGC,"@R 999.999.999/9999-99")			                           
			_cPROF[1]	 	:= ""
			_cNACIONAL[1] 	:= ""
			_cESTCIVIL[1] 	:= ""
			
			_cLIGACAO[1]	 := "doravante designada simplesmente " + ALLTRIM(_cTPCOMP) + "."
		
	   	EndIf	   	
	    
	EndIf           

EndIf

_nReg := 2



/*****************************************************************************/
/* VERIFICA SE EXITE UM (CONJUGE) OU (AMASIADO) PARA O TITULAR PESSOA FISICA */
/*****************************************************************************/
if _nQTDSOL > 0 .AND. _cTipoTit = "F" .AND. _nIdadeTit >= 18

	LEA->(DbSetOrder(1))
	if LEA->(DbSeek(xfilial("LEA")+_cProposta))

		While LEA->(!Eof() .AND. LEA->LEA_PROPOS = _cProposta)

		    /********************************/
			/* DADOS DO CONJUGE OU AMASIADO */
			/********************************/			
			if LEA->LEA_CONJU = _cCCTit .AND. LEA->LEA_LJCONJ = _cLJCCTit
						            
				SA1->(DbSetOrder(1))	
				if SA1->(DbSeek(xfilial("SA1")+LEA->LEA_CODSOL+LEA->LEA_LJSOLI))		
     
					_cNOME[_nReg]	:= SA1->A1_NOME
					_cRG[_nReg]		:= SA1->A1_PFISICA
					_cORGEXP[_nReg]	:= SA1->A1_CYEMIRG
					_cDTEXP[_nReg]	:= DTOC(SA1->A1_CYDTEMI)
					_cCPF[_nReg]	:= Transform(SA1->A1_CGC,"@R 999.999.999-99")
 					_cASSINA[_nReg]	:= "S"
 
		 			_cCCTit  	:= SA1->A1_COD
					_cLJCCTit  	:= SA1->A1_LOJA
		 		
					if !Empty(SA1->A1_CARGO1)
						_cPROF[_nReg]	 := SA1->A1_CARGO1 
					Else
						_cPROF[_nReg]	 := SA1->A1_CARGO2  
					EndIf
				
					if SA1->A1_CYSEXO = "M"		// Maculino
			
						_cNATCOMP[_nReg]	:= "Comprador"
						_cPRERG[_nReg]	 	:= "portador da cédula de identidade RG n.º"
						_cPRECPF[_nReg]	 	:= "inscrito no CPF/MF sob o n.º"
							                           
					
						/*************************/
						/* Busca a Nacionalidade */
						/*************************/
						LFH->(DbSetOrder(1))	
						if LFH->(DbSeek(xfilial("LFH")+"34"+SA1->A1_CYNACIO))		
							_cNACIONAL[_nReg] := LFH->LFH_MASC 
						Else
							_cNACIONAL[_nReg] := "[?Nacional(34/" + Alltrim(SA1->A1_CYNACIO) + ")]"				
						EndIf
		                                          
		                 
						/************************/
						/* Busca o Estado Civil */
						/************************/
					//	LFH->(DbSetOrder(1))	
					//	if LFH->(DbSeek(xfilial("LFH")+"33"+SA1->A1_CYCIVIL))		
					//		_cESTCIVIL[_nReg] := LFH->LFH_MASC
					//	Else
					//		_cESTCIVIL[_nReg] := "[?EstCivil(33/" + Alltrim(SA1->A1_CYCIVIL) + ")]"
					//	EndIf
				            
					else		// Feminino               
					
						_cNATCOMP[_nReg]	:= "Compradora"
						_cPRERG[_nReg]	 	:= "portadora da cédula de identidade RG n.º"
						_cPRECPF[_nReg]	 	:= "inscrita no CPF/MF sob o n.º"
						
						/*************************/
						/* Busca a Nacionalidade */
						/*************************/
						LFH->(DbSetOrder(1))	
						if LFH->(DbSeek(xfilial("LFH")+"34"+SA1->A1_CYNACIO))		
							_cNACIONAL[_nReg] := ALLTRIM(LFH->LFH_FEM) 
						Else
							_cNACIONAL[_nReg] := "[?Nacional(34/" + Alltrim(SA1->A1_CYNACIO) + ")]"				
						EndIf
       		   	
       		   	
       		   			/************************/			
						/* Busca o Estado Civil */
       					/************************/
					 //	LFH->(DbSetOrder(1))	
					 //	if LFH->(DbSeek(xfilial("LFH")+"33"+SA1->A1_CYCIVIL))		
					 //		_cESTCIVIL[_nReg] := ALLTRIM(LFH->LFH_FEM)
					 //	Else
					 //		_cESTCIVIL[_nReg] := "[?EstCivil(33/" + Alltrim(SA1->A1_CYCIVIL) + ")]"
					 //	EndIf						

			  		EndIf
        
					_cPREEND[_nReg]	 := "ambos residentes e domiciliados na "
    				_cEND[_nReg]	 := _cEND[1]
					_cLIGACAO[_nReg] := "doravante designados simplesmente " + ALLTRIM(_cTPCOMP) + "."
				
    				_cEND[1]		:= ""
       				_cESTCIVIL[1] 	:= ""

		   		EndIf
		   		
				          
			    /***********/
				/* CONJUGE */
				/***********/			
				if LEA->LEA_CIVIL = "C"

	  	   			if _cSexoTit = "M" 
						_cLIGACAO[1]	:= "casado "
					else
						_cLIGACAO[1]	:= "casada "					
					EndIf
					
					if !Empty(_cTDTCAS)
						_cLIGACAO[1]	:= _cLIGACAO[1]	+ "em " + DTOC(_cTDTCAS) + ", "
					EndIf
               	
					if !Empty(_cTRGCAS)
						_cLIGACAO[1]	:= _cLIGACAO[1]	+ "sob o regime de " + _cTRGCAS + ", "
					EndIf
					
					_cLIGACAO[1]	:= _cLIGACAO[1]	+ "com "
                    
    				_nReg := _nReg + 1
    				
       				Exit
                    
		    	/***************/
				/* COMPANHEIRO */
				/***************/
				ElseIf LEA->LEA_CIVIL = "O"
           	         
   					if _cSexoTit = "M" 
						_cLIGACAO[1]	:= "e sua companheira, com quem declara viver em união estável, "
					else
						_cLIGACAO[1]	:= "e seu companheiro, com quem declara viver em união estável, "
					EndIf
 				
    				_nReg := _nReg + 1
    				
        			Exit
		   
				EndIf
			
			EndIf
			
			LEA->(DbSkip())

		EndDo                                          
		
	EndIf

EndIf


_nRecNo := 0	// Numero do registro interno do LEA

/***************************************/
/* VERIFICA SE EXITEM MAIS COMPRADORES */
/***************************************/
if _nQTDSOL > 0

	LEA->(DbSetOrder(1))
	if LEA->(DbSeek(xfilial("LEA")+_cProposta))

		While LEA->(!Eof() .AND. LEA->LEA_PROPOS = _cProposta)
			
			if (LEA->LEA_CODSOL <> _cCCTit .OR. LEA->LEA_LJSOLI <> _cLJCCTit)   .AND.; // NAO PROCESSA COJUGE NEM O COMPANHEIRO
			   (aScan(_aSolProc,{|x| Alltrim(x[1]) == Alltrim(LEA->LEA_CODSOL)}) = 0)  // NAO PROCESSA OU CONJUGE OU COMPANHEIRO DO SOLIDARIO

				AAdd(_aSolProc,{LEA->LEA_CODSOL, LEA->LEA_LJSOLI})
				
				/*****************/
				/* PESSOA FISICA */
				/*****************/
			    if _cTipoTit = "F"
					
					/*********/
					/* MENOR */
					/*********/
					If _nIdadeTit < 18						
					
						SA1->(DbSetOrder(1))	
						if SA1->(DbSeek(xfilial("SA1")+LEA->LEA_CODSOL+LEA->LEA_LJSOLI))		
                            
							if LEA->LEA_GRAU = _cMEN                        
							
								_nIdadeMen := 18
      						
      							/*********************************/
								/* CALCULO DE IDADE - PROVISORIO */
								/*********************************/
								if !Empty(SA1->A1_DTNASC)
									if SA1->A1_DTNASC < ctod("01/01/50")  
										_nIdadeMen := 21
									Else
						   	     		_nIdadeMen := ((date() - SA1->A1_DTNASC) / 365)	         
						  			EndIf
					   	 		Else
					    	    	_nIdadeMen := 18
					    		EndIf
    
								_cNOME[_nReg]	 := SA1->A1_NOME
								_cRG[_nReg]		 := SA1->A1_PFISICA
								_cORGEXP[_nReg]	 := SA1->A1_CYEMIRG
								_cDTEXP[_nReg]	 := DTOC(SA1->A1_CYDTEMI)
								_cCPF[_nReg]	 := Transform(SA1->A1_CGC,"@R 999.999.999-99")
	 		       	
				   		   		if !Empty(SA1->A1_CARGO1)
									_cPROF[_nReg]	 := SA1->A1_CARGO1 
								Else
									_cPROF[_nReg]	 := SA1->A1_CARGO2 
								EndIf

	 			   				_cASSINA[_nReg]		:= "S"
						
								if SA1->A1_CYSEXO = "M"		// Maculino
		               		
									_cNATCOMP[_nReg]	:= "Comprador"
									_cPRERG[_nReg]	 	:= "portador da cédula de identidade RG n.º"
									_cPRECPF[_nReg]	 	:= "inscrito no CPF/MF sob o n.º"
									_cPREEND[_nReg]	 	:= "residente e domiciliado na "                                                             
									
			           	
						   			/*************************/
									/* Busca a Nacionalidade */
									/*************************/
									LFH->(DbSetOrder(1))	
									if LFH->(DbSeek(xfilial("LFH")+"34"+SA1->A1_CYNACIO))		
										_cNACIONAL[_nReg] := LFH->LFH_MASC 
									Else
										_cNACIONAL[_nReg] := "[?Nacional(34/" + Alltrim(SA1->A1_CYNACIO) + ")]"				
									EndIf
	       	           	   	                         
	       	           	
				   		   			/****************/
									/* Estado Civil */
									/****************/
									LFH->(DbSetOrder(1))	
									if LFH->(DbSeek(xfilial("LFH")+"33"+SA1->A1_CYCIVIL))		
										_cESTCIVIL[_nReg] := LFH->LFH_MASC
									Else
										_cESTCIVIL[_nReg] := "[?EstCivil(33/" + Alltrim(SA1->A1_CYCIVIL) + ")]"
									EndIf
									
							   	 	/********************/
									/* MENOR DE 16 ANOS */
									/********************/									
									if _nIdadeMen < 16

										_nQtdRepMen	:= _nQtdRepMen + 1
										_cTxtRepMen	:= "Representado"

										If _nQTDSOL = 1			           				
					           				_cTPCOMP	:= "Comprador"
										EndIf
										
										_cNATCOMP[_nReg] 	:= "Representado"
		        						_cPREEND[_nReg]		:= "menor impúbere, "
		        						_cASSINA[_nReg]		:= "N"
		        	       	
										if !Empty(SA1->A1_DTNASC)
											_cPREEND[_nReg]	 := _cPREEND[_nReg] + "nascido em " + DTOC(SA1->A1_DTNASC) + ", residente e domiciliado na "
										EndIf
	                       	                              
	                       	 	 	/********************/
									/* MENOR DE 18 ANOS */
									/********************/
									ElseIf _nIdadeMen < 18
										
										_nQtdAssMen	:= _nQtdAssMen + 1
										_cTxtAssMen	:= "Assistido"
    									
    									If _nQTDSOL = 1
											_cTPCOMP 			:= "Comprador"
										EndIf
										
		        						_cNATCOMP[_nReg] 	:= "Comprador"
		        						_cPREEND[_nReg]		:= "menor púbere, "
		        	       	
			  							if !Empty(SA1->A1_DTNASC)
											_cPREEND[_nReg]	 := _cPREEND[_nReg] + "nascido em " + DTOC(SA1->A1_DTNASC) + ", residente e domiciliado na "
										EndIf					
						   	
									EndIf		   	           	     
		   	           	
		   	           	
				   		   		else		// Feminino 
				   			
									_cNATCOMP[_nReg]	:= "Compradora"
									_cPRERG[_nReg]	 	:= "portadora da cédula de identidade RG n.º"
									_cPRECPF[_nReg]	 	:= "inscrita no CPF/MF sob o n.º"
									_cPREEND[_nReg]	 	:= "residente e domiciliada na "                                                             						  
							   	                        
									/*************************/
									/* Busca a Nacionalidade */
									/*************************/
									LFH->(DbSetOrder(1))	
									if LFH->(DbSeek(xfilial("LFH")+"34"+SA1->A1_CYNACIO))		
										_cNACIONAL[_nReg] := ALLTRIM(LFH->LFH_FEM) 
									Else
										_cNACIONAL[_nReg] := "[?Nacional(34/" + Alltrim(SA1->A1_CYNACIO) + ")]"				
									EndIf
		   	           	       	
		   	                    
		   			   		   		/****************/
									/* Estado Civil */
									/****************/
									LFH->(DbSetOrder(1))	
									if LFH->(DbSeek(xfilial("LFH")+"33"+SA1->A1_CYCIVIL))		
										_cESTCIVIL[_nReg] := ALLTRIM(LFH->LFH_FEM)
									Else
										_cESTCIVIL[_nReg] := "[?EstCivil(33/" + Alltrim(SA1->A1_CYCIVIL) + ")]"
									EndIf

							   	 	/********************/
									/* MENOR DE 16 ANOS */
									/********************/                           	
									if _nIdadeMen < 16
                                       
										_nQtdRepMen	:= _nQtdRepMen + 1
										if Empty(_cTxtRepMen) 
											_cTxtRepMen	:= "Representada"
										EndIf
										
										If _nQTDSOL = 1				        
					           				_cTPCOMP 			:= "Compradora"
	    								EndIf
	    								
										_cNATCOMP[_nReg] 	:= "Representada"
		        						_cPREEND[_nReg]		:= "menor impúbere, "
		        						_cASSINA[_nReg]		:= "N"
		        	       	
										if !Empty(SA1->A1_DTNASC)
											_cPREEND[_nReg]	 := _cPREEND[_nReg] + "nascida em " + DTOC(SA1->A1_DTNASC) + ", residente e domiciliada na "
										EndIf             
										
							   	 	/********************/
									/* MENOR DE 18 ANOS */
									/********************/	                       	
									ElseIf _nIdadeMen < 18
										
										_nQtdAssMen	:= _nQtdAssMen + 1
										if Empty(_cTxtAssMen) 
											_cTxtAssMen	:= "Assistida"
										EndIf
										
										If _nQTDSOL = 1															
											_cTPCOMP 			:= "Compradora"
										EndIf
										
		        						_cNATCOMP[_nReg] 	:= "Compradora"
		        						_cPREEND[_nReg]		:= "menor púbere, "
		        	       	
			  							if !Empty(SA1->A1_DTNASC)
											_cPREEND[_nReg]	 := _cPREEND[_nReg] + "nascida em " + DTOC(SA1->A1_DTNASC) + ", residente e domiciliada na "
										EndIf					
						   	
									EndIf
              	       	
				   		 		EndIf

       			  				/*************/
		   	     				/* MUNICIPIO */
		   	     				/*************/
								if !Empty(SA1->A1_MUN)
									_cEND[_nReg] := _cEND[_nReg] + "cidade de " + ALLTRIM(SA1->A1_MUN) + ", "
		   		    	   	 	EndIf
              	       	   	

		   	  		  	  		/**********/
								/* ESTADO */ 
								/**********/
		 						if !Empty(SA1->A1_EST)
									SX5->(DbSetOrder(1))	
									if SX5->(DbSeek(xfilial("SX5")+"12"+SA1->A1_EST))		
										_cEND[_nReg] := _cEND[_nReg] + "estado de " + ALLTRIM(SX5->X5_DESCRI) + ", "
									EndIf
		 		   	    		EndIf
                   	       	

		  		   		  		/*******/
		   	   	 		 		/* RUA */
		   	   			  		/*******/
								if !Empty(SA1->A1_END)
									_cEND[_nReg] := _cEND[_nReg] + "na " + ALLTRIM(SA1->A1_END) + ", "
		   						EndIf
                   	

		           		   		/**********/
		        				/* BAIRRO */
		        				/**********/
								if !Empty(SA1->A1_BAIRRO)
									_cEND[_nReg] := _cEND[_nReg] + "no " + ALLTRIM(SA1->A1_BAIRRO) + ", "
		        				EndIf
                   	
	
		          	 	 		/*******/
		       			 		/* CEP */
		        				/*******/
								if !Empty(SA1->A1_CEP)
									_cEND[_nReg] := _cEND[_nReg] + "CEP " + ALLTRIM(SA1->A1_CEP)
		        				EndIf


		          		   		/************/
		       				 	/* TELEFONE */
		        				/************/
								if !Empty(SA1->A1_TEL)
									_cEND[_nReg] := _cEND[_nReg] + ", telefone " + ALLTRIM(SA1->A1_TEL) 
		        				EndIf
                        
                   		  		if _nReg = 2        
                   		 			_cLIGACAO[_nReg-1]	:= " em conjuto com "
                   			 	ElseIf _nReg > 2
                   	    			_cLIGACAO[_nReg-1] := "e com "
           						EndIf
                        
						  		_cLIGACAO[_nReg]	 := "doravante designados simplesmente " + ALLTRIM(_cTPCOMP) + "."
                           	
                	   			_nReg := _nReg + 1

							EndIf					
							
					  	EndIf

					
					/*********/
					/* MAIOR */
					/*********/
					Else                
	
						SA1->(DbSetOrder(1))	
						if SA1->(DbSeek(xfilial("SA1")+LEA->LEA_CODSOL+LEA->LEA_LJSOLI))		
    
							_cNOME[_nReg]	 := SA1->A1_NOME
							_cRG[_nReg]		 := SA1->A1_PFISICA
							_cORGEXP[_nReg]	 := SA1->A1_CYEMIRG
							_cDTEXP[_nReg]	 := DTOC(SA1->A1_CYDTEMI)
							_cCPF[_nReg]	 := Transform(SA1->A1_CGC,"@R 999.999.999-99")
	 		       	
				   			if !Empty(SA1->A1_CARGO1)
								_cPROF[_nReg]	 := SA1->A1_CARGO1 
							Else
								_cPROF[_nReg]	 := SA1->A1_CARGO2 
							EndIf

	 			   			_cASSINA[_nReg]		:= "S"
						
							if SA1->A1_CYSEXO = "M"		// Maculino
		               	
								_cNATCOMP[_nReg]	:= "Comprador"
								_cPRERG[_nReg]	 	:= "portador da cédula de identidade RG n.º"
								_cPRECPF[_nReg]	 	:= "inscrito no CPF/MF sob o n.º"
								_cPREEND[_nReg]	 	:= "residente e domiciliado na "                                                             
								
			           	
								/*************************/
								/* Busca a Nacionalidade */
								/*************************/
								LFH->(DbSetOrder(1))	
								if LFH->(DbSeek(xfilial("LFH")+"34"+SA1->A1_CYNACIO))		
									_cNACIONAL[_nReg] := LFH->LFH_MASC 
								Else
									_cNACIONAL[_nReg] := "[?Nacional(34/" + Alltrim(SA1->A1_CYNACIO) + ")]"				
								EndIf
	       	           	                            
	       	           	
				   				/****************/
								/* Estado Civil */
								/****************/
								LFH->(DbSetOrder(1))	
								if LFH->(DbSeek(xfilial("LFH")+"33"+SA1->A1_CYCIVIL))		
									_cESTCIVIL[_nReg] := LFH->LFH_MASC
								Else
									_cESTCIVIL[_nReg] := "[?EstCivil(33/" + Alltrim(SA1->A1_CYCIVIL) + ")]"
								EndIf
		   	           	
				   			else		// Feminino 
				   			
								_cNATCOMP[_nReg]	:= "Compradora"
								_cPRERG[_nReg]	 	:= "portadora da cédula de identidade RG n.º"
								_cPRECPF[_nReg]	 	:= "inscrita no CPF/MF sob o n.º"
								_cPREEND[_nReg]	 	:= "residente e domiciliada na "                                                             						  
							                           
								/*************************/
								/* Busca a Nacionalidade */
								/*************************/
								LFH->(DbSetOrder(1))	
								if LFH->(DbSeek(xfilial("LFH")+"34"+SA1->A1_CYNACIO))		
									_cNACIONAL[_nReg] := ALLTRIM(LFH->LFH_FEM) 
								Else
									_cNACIONAL[_nReg] := "[?Nacional(34/" + Alltrim(SA1->A1_CYNACIO) + ")]"				
								EndIf
		   	           	   
		   	                    
		   			   			/****************/
								/* Estado Civil */
								/****************/
								LFH->(DbSetOrder(1))	
								if LFH->(DbSeek(xfilial("LFH")+"33"+SA1->A1_CYCIVIL))		
									_cESTCIVIL[_nReg] := ALLTRIM(LFH->LFH_FEM)
								Else
									_cESTCIVIL[_nReg] := "[?EstCivil(33/" + Alltrim(SA1->A1_CYCIVIL) + ")]"
								EndIf
              	       	
				   			EndIf
             	       	

       			  			/*************/
		   	     			/* MUNICIPIO */
		   	     			/*************/
							if !Empty(SA1->A1_MUN)
								_cEND[_nReg] := _cEND[_nReg] + "cidade de " + ALLTRIM(SA1->A1_MUN) + ", "
		   		    	    EndIf
              	       	

		   	  		  	  	/**********/
							/* ESTADO */ 
							/**********/
		 					if !Empty(SA1->A1_EST)
								SX5->(DbSetOrder(1))	
								if SX5->(DbSeek(xfilial("SX5")+"12"+SA1->A1_EST))		
									_cEND[_nReg] := _cEND[_nReg] + "estado de " + ALLTRIM(SX5->X5_DESCRI) + ", "
								EndIf
		 		   	    	EndIf
                   	

		  		   			/*******/
		   	   	 		 	/* RUA */
		   	   			  	/*******/
							if !Empty(SA1->A1_END)
								_cEND[_nReg] := _cEND[_nReg] + "na " + ALLTRIM(SA1->A1_END) + ", "
		   					EndIf
                   	

		           			/**********/
		        			/* BAIRRO */
		        			/**********/
							if !Empty(SA1->A1_BAIRRO)
								_cEND[_nReg] := _cEND[_nReg] + "no " + ALLTRIM(SA1->A1_BAIRRO) + ", "
		        			EndIf
                   	
	
		          	 		/*******/
		       			 	/* CEP */
		        			/*******/
							if !Empty(SA1->A1_CEP)
								_cEND[_nReg] := _cEND[_nReg] + "CEP " + ALLTRIM(SA1->A1_CEP)
		        			EndIf


		          			/************/
		       			 	/* TELEFONE */
		        			/************/
							if !Empty(SA1->A1_TEL)
								_cEND[_nReg] := _cEND[_nReg] + ", telefone " + ALLTRIM(SA1->A1_TEL) 
		        			EndIf
                        
                   		  	if _nReg = 2        
                   		 		_cLIGACAO[_nReg-1]	:= " em conjuto com "
                   		 	ElseIf _nReg > 2
                   	    		_cLIGACAO[_nReg-1] := "e com "
           					EndIf
                        
							_cLIGACAO[_nReg]	 := "doravante designados simplesmente " + ALLTRIM(_cTPCOMP) + "."
                        
                	  		_nReg := _nReg + 1

					    EndIf

				    
					    /******************************************************/				    
				 		/* VERIFICA SE O SOLIDARIO TEM CONJUGE OU COMPANHEIRO */
				   	 	/******************************************************/
				   
						if	!Empty(LEA->LEA_CONJU) .AND. _nIdadeTit >= 18
                        
					   		_cCCSol 	:= LEA->LEA_CONJU
							_cLJCCSol	:= LEA->LEA_LJCONJ

                        
					  	  	_nRecNo	:= LEA->(recno())	// Guarda o ponteiro atual do LEA
				    
							LEA->(DbSetOrder(1))
							LEA->(DbGotop())
							if LEA->(DbSeek(xfilial("LEA")+_cProposta))
                       	
								While LEA->(!Eof() .AND. LEA->LEA_PROPOS = _cProposta)

						  		    /***********************************/
									/* DADOS DO CONJUGE OU COMPANHEIRO */
									/***********************************/			
									if LEA->LEA_CODSOL = _cCCSol .AND. LEA->LEA_LJSOLI = _cLJCCSol .and. ;
									   (aScan(_aSolProc,{|x| Alltrim(x[1]) == Alltrim(_cCCSol)}) = 0)								
                           	
										AAdd(_aSolProc,{_cCCSol,_cLJCCSol}) 	// Relacao de Solidario ja processados
                           	
										SA1->(DbSetOrder(1))	
										if SA1->(DbSeek(xfilial("SA1")+LEA->LEA_CODSOL+LEA->LEA_LJSOLI))		
                               	
											_cNOME[_nReg]	:= SA1->A1_NOME
											_cRG[_nReg]		:= SA1->A1_PFISICA
											_cORGEXP[_nReg]	:= SA1->A1_CYEMIRG
											_cDTEXP[_nReg]	:= DTOC(SA1->A1_CYDTEMI)
											_cCPF[_nReg]	:= Transform(SA1->A1_CGC,"@R 999.999.999-99")
 											_cASSINA[_nReg]	:= "S"
		 		           	
											if !Empty(SA1->A1_CARGO1)
												_cPROF[_nReg]	 := SA1->A1_CARGO1 
											Else
												_cPROF[_nReg]	 := SA1->A1_CARGO2  
											EndIf
				               	
											if SA1->A1_CYSEXO = "M"		// Maculino
			                   	
												_cNATCOMP[_nReg]	:= "Comprador"
												_cPRERG[_nReg]	 	:= "portador da cédula de identidade RG n.º"
												_cPRECPF[_nReg]	 	:= "inscrito no CPF/MF sob o n.º"
							   	                        
					
							   					/*************************/
												/* Busca a Nacionalidade */
												/*************************/
												LFH->(DbSetOrder(1))	
												if LFH->(DbSeek(xfilial("LFH")+"34"+SA1->A1_CYNACIO))		
													_cNACIONAL[_nReg] := LFH->LFH_MASC 
												Else
													_cNACIONAL[_nReg] := "[?Nacional(34/" + Alltrim(SA1->A1_CYNACIO) + ")]"				
												EndIf
		                       	                   
		                 
												/************************/
												/* Busca o Estado Civil */
												/************************/
												//	LFH->(DbSetOrder(1))	
												//	if LFH->(DbSeek(xfilial("LFH")+"33"+SA1->A1_CYCIVIL))		
												//		_cESTCIVIL[_nReg] := LFH->LFH_MASC
												//	Else
												//		_cESTCIVIL[_nReg] := "[?EstCivil(33/" + Alltrim(SA1->A1_CYCIVIL) + ")]"
												//	EndIf
				                   	
											else		// Feminino               
					               	
												_cNATCOMP[_nReg]	:= "Compradora"
												_cPRERG[_nReg]	 	:= "portadora da cédula de identidade RG n.º"
												_cPRECPF[_nReg]	 	:= "inscrita no CPF/MF sob o n.º"
						           	
												/*************************/
												/* Busca a Nacionalidade */
												/*************************/
												LFH->(DbSetOrder(1))	
												if LFH->(DbSeek(xfilial("LFH")+"34"+SA1->A1_CYNACIO))		
													_cNACIONAL[_nReg] := ALLTRIM(LFH->LFH_FEM) 
												Else
													_cNACIONAL[_nReg] := "[?Nacional(34/" + Alltrim(SA1->A1_CYNACIO) + ")]"				
												EndIf
       		   	                   	
       		   	
       		   		 							/************************/			
												/* Busca o Estado Civil */
       											/************************/
										 		//	LFH->(DbSetOrder(1))	
												//	if LFH->(DbSeek(xfilial("LFH")+"33"+SA1->A1_CYCIVIL))		
												//		_cESTCIVIL[_nReg] := ALLTRIM(LFH->LFH_FEM)
					 							//	Else
					 							//		_cESTCIVIL[_nReg] := "[?EstCivil(33/" + Alltrim(SA1->A1_CYCIVIL) + ")]"
					 							//	EndIf						
                                       	
			  								EndIf
        
									  		_cPREEND[_nReg]	 := "ambos residentes e domiciliados na "
    										_cEND[_nReg]	 := _cEND[_nReg-1]
											_cLIGACAO[_nReg] := "doravante designados simplesmente " + ALLTRIM(_cTPCOMP) + "."
				                   	
    										_cEND[_nReg-1]		:= ""
       										_cESTCIVIL[_nReg-1]	:= ""
                                   	
		   								EndIf
		   		
				          
			    				  		/***********/
										/* CONJUGE */
										/***********/			
										if LEA->LEA_CIVIL = "C" 

	  	   		   				  			if SA1->A1_CYSEXO = "M" 
												_cLIGACAO[_nReg-1]	:= "casada "
											else
												_cLIGACAO[_nReg-1]	:= "casado "					
											EndIf
					           	
											if !Empty(_cTDTCAS)
												_cLIGACAO[_nReg-1]	:= _cLIGACAO[_nReg-1]	+ "em " + DTOC(_cTDTCAS) + ", "
											EndIf
               	
								   			if !Empty(_cTRGCAS)
												_cLIGACAO[_nReg-1]	:= _cLIGACAO[_nReg-1]	+ "sob o regime de " + _cTRGCAS + ", "
											EndIf
					
							   				_cLIGACAO[_nReg-1]	:= _cLIGACAO[_nReg-1]	+ "com "
                               	
   				
    						   				_nReg := _nReg + 1
    				           	
       									
		    							/***************/
										/* COMPANHEIRO */
										/***************/
										ElseIf LEA->LEA_CIVIL = "O"
           	                   	
   											if SA1->A1_CYSEXO = "M" 
												_cLIGACAO[_nReg-1]	:= "e seu companheiro, com quem declara viver em união estável, "
											else
												_cLIGACAO[_nReg-1]	:= "e sua companheira, com quem declara viver em união estável, "
											EndIf
   				               	
    										_nReg := _nReg + 1
	                           	
										EndIf
			                   	
			               				LEA->(DBGOTO(_nRecNo))	// Reposiciona o ponteiro do laco principal do LEA
			                   	
			                   	     	Exit
			
									EndIf
			
									LEA->(DbSkip())
                           	
								EndDo                                          
		                	
							EndIf	    
		 
				   	 	EndIf    
				    
				    EndIf
				                     
				/*******************/
				/* PESSOA JURIDICA */
				/*******************/
				ElseIf _cTipoTit = "J"
                
 					_cASSINA[_nReg]		:= "N"
					_cNATCOMP[_nReg]	:= "Representante"
							 					
					SA1->(DbSetOrder(1))	
					if SA1->(DbSeek(xfilial("SA1")+LEA->LEA_CODSOL+LEA->LEA_LJSOLI))		
    
						_cNOME[_nReg]	 := SA1->A1_NOME
						_cRG[_nReg]		 := SA1->A1_PFISICA
						_cORGEXP[_nReg]	 := SA1->A1_CYEMIRG
						_cDTEXP[_nReg]	 := DTOC(SA1->A1_CYDTEMI)
						_cCPF[_nReg]	 := Transform(SA1->A1_CGC,"@R 999.999.999-99")
						
							 		
				   		if !Empty(SA1->A1_CARGO1)
							_cPROF[_nReg]	 := SA1->A1_CARGO1 
						Else
							_cPROF[_nReg]	 := SA1->A1_CARGO2 
						EndIf
					
						if SA1->A1_CYSEXO = "M"		// Maculino

							_cPRERG[_nReg]		:= "portador da cédula de identidade RG n.º"
							_cPRECPF[_nReg]		:= "inscrito no CPF/MF sob o n.º"
							_cPREEND[_nReg]		:= "residente e domiciliado na "                                                             						  
			
							/*************************/
							/* Busca a Nacionalidade */
							/*************************/
							LFH->(DbSetOrder(1))	
							if LFH->(DbSeek(xfilial("LFH")+"34"+SA1->A1_CYNACIO))		
								_cNACIONAL[_nReg] := LFH->LFH_MASC 
							Else
								_cNACIONAL[_nReg] := "[?Nacional(34/" + Alltrim(SA1->A1_CYNACIO) + ")]"				
							EndIf
	       	                                       
	       	
				   			/****************/
							/* Estado Civil */
							/****************/
							LFH->(DbSetOrder(1))	
							if LFH->(DbSeek(xfilial("LFH")+"33"+SA1->A1_CYCIVIL))		
								_cESTCIVIL[_nReg] := LFH->LFH_MASC
							Else
								_cESTCIVIL[_nReg] := "[?EstCivil(33/" + Alltrim(SA1->A1_CYCIVIL) + ")]"
							EndIf
		   	         
				   		else		// Feminino

							_cPRERG[_nReg]		:= "portadora da cédula de identidade RG n.º"
							_cPRECPF[_nReg]		:= "inscrita no CPF/MF sob o n.º"
							_cPREEND[_nReg]	 	:= "residente e domiciliada na "                                                             						  
						                           
							/*************************/
							/* Busca a Nacionalidade */
							/*************************/
							LFH->(DbSetOrder(1))	
							if LFH->(DbSeek(xfilial("LFH")+"34"+SA1->A1_CYNACIO))		
								_cNACIONAL[_nReg] := ALLTRIM(LFH->LFH_FEM) 
							Else
								_cNACIONAL[_nReg] := "[?Nacional(34/" + Alltrim(SA1->A1_CYNACIO) + ")]"				
							EndIf
		   	              
		   	                    
		   					/****************/
							/* Estado Civil */
							/****************/
							LFH->(DbSetOrder(1))	
							if LFH->(DbSeek(xfilial("LFH")+"33"+SA1->A1_CYCIVIL))		
								_cESTCIVIL[_nReg] := ALLTRIM(LFH->LFH_FEM)
							Else
								_cESTCIVIL[_nReg] := "[?EstCivil(33/" + Alltrim(SA1->A1_CYCIVIL) + ")]"
							EndIf
              	
				   		EndIf


						/*************/
		   	     		/* MUNICIPIO */
		   	     		/*************/
						if !Empty(SA1->A1_MUN)
							_cEND[_nReg] := _cEND[_nReg] + "cidade de " + ALLTRIM(SA1->A1_MUN) + ", "
		   		        EndIf
              	     

		   	  		    /**********/
						/* ESTADO */ 
						/**********/
		 				if !Empty(SA1->A1_EST)
							SX5->(DbSetOrder(1))	
							if SX5->(DbSeek(xfilial("SX5")+"12"+SA1->A1_EST))		
								_cEND[_nReg] := _cEND[_nReg] + "estado de " + ALLTRIM(SX5->X5_DESCRI) 
							EndIf
		 		       	EndIf           
		 		       		
                  	  	if _nReg = 2                                
                   	 		_cLIGACAO[_nReg-1]	:= " neste ato representada por "
	                    	_cLIGACAO[_nReg]	:= " com escritório na sede da empresa que ora representa, doravante designada simplesmente Compradora."
	                    	
                    	ElseIf _nReg > 2
                     		_cLIGACAO[_nReg-1] := "e por "
//                     		_cLIGACAO[_nReg-1] := "e "
                       		
							if upper(_cTPCOMP) = "COMPRADOR" .OR. upper(_cTPCOMP) = "COMPRADORES"
	                    		_cLIGACAO[_nReg]	:= " todos com escritório na sede da empresa que ora representam, doravante designada simplesmente Compradora."
	      					else
								_cLIGACAO[_nReg]	:= " todas com escritório na sede da empresa que ora representam, doravante designada simplesmente Compradora."
							EndIf

           				EndIf
                        
                		_nReg := _nReg + 1

					EndIf
									
				EndIf

 	        EndIf
 	        
 			LEA->(DbSkip())
	
		EndDo
	
	EndIf

EndIf


/*******************************************************************/
/* VERIFICA SE EXITE UM REPRESENTANTE NO CASO DO TITULAR SER MENOR */
/*******************************************************************/
if _nQTDSOL > 0 .AND. _cTipoTit = "F" .AND. _nIdadeTit < 18

	LEA->(DbSetOrder(1))
	if LEA->(DbSeek(xfilial("LEA")+_cProposta))

		While LEA->(!Eof() .AND. LEA->LEA_PROPOS = _cProposta)

		    /***********************************/
			/* DADOS DO REPRESENTANTE DO MENOR */
			/***********************************/			
			if LEA->LEA_GRAU <> _cMEN
                
				SA1->(DbSetOrder(1))	
				if SA1->(DbSeek(xfilial("SA1")+LEA->LEA_CODSOL+LEA->LEA_LJSOLI))		
     
					_cNOME[_nReg]	:= SA1->A1_NOME
					_cRG[_nReg]		:= SA1->A1_PFISICA
					_cORGEXP[_nReg]	:= SA1->A1_CYEMIRG
					_cDTEXP[_nReg]	:= DTOC(SA1->A1_CYDTEMI)
					_cCPF[_nReg]	:= Transform(SA1->A1_CGC,"@R 999.999.999-99")
 					_cASSINA[_nReg]	:= "S"
 							 		
					if !Empty(SA1->A1_CARGO1)
						_cPROF[_nReg]	 := SA1->A1_CARGO1 
					Else
						_cPROF[_nReg]	 := SA1->A1_CARGO2  
					EndIf
				
					if SA1->A1_CYSEXO = "M"		// Maculino

						_cPRERG[_nReg]		:= "portador da cédula de identidade RG n.º"
						_cPRECPF[_nReg]		:= "inscrito no CPF/MF sob o n.º"
						_cPREEND[_nReg]		:= "residente e domiciliado na "	                           
					
						/*************************/
						/* Busca a Nacionalidade */
						/*************************/
						LFH->(DbSetOrder(1))	
						if LFH->(DbSeek(xfilial("LFH")+"34"+SA1->A1_CYNACIO))		
							_cNACIONAL[_nReg] := LFH->LFH_MASC 
						Else
							_cNACIONAL[_nReg] := "[?Nacional(34/" + Alltrim(SA1->A1_CYNACIO) + ")]"				
						EndIf
		                                          
		                 
						/************************/
						/* Busca o Estado Civil */
						/************************/
						LFH->(DbSetOrder(1))	
						if LFH->(DbSeek(xfilial("LFH")+"33"+SA1->A1_CYCIVIL))		
							_cESTCIVIL[_nReg] := LFH->LFH_MASC
						Else
							_cESTCIVIL[_nReg] := "[?EstCivil(33/" + Alltrim(SA1->A1_CYCIVIL) + ")]"
						EndIf
				            
					else		// Feminino
		                        
						_cPRERG[_nReg]		:= "portadora da cédula de identidade RG n.º"
						_cPRECPF[_nReg]		:= "inscrita no CPF/MF sob o n.º"                             
						_cPREEND[_nReg]		:= "residente e domiciliada na "						
						
						/*************************/
						/* Busca a Nacionalidade */
						/*************************/
						LFH->(DbSetOrder(1))	
						if LFH->(DbSeek(xfilial("LFH")+"34"+SA1->A1_CYNACIO))		
							_cNACIONAL[_nReg] := ALLTRIM(LFH->LFH_FEM) 
						Else
							_cNACIONAL[_nReg] := "[?Nacional(34/" + Alltrim(SA1->A1_CYNACIO) + ")]"				
						EndIf

       		   			/************************/			
						/* Busca o Estado Civil */
       					/************************/
						LFH->(DbSetOrder(1))	
						if LFH->(DbSeek(xfilial("LFH")+"33"+SA1->A1_CYCIVIL))		
							_cESTCIVIL[_nReg] := ALLTRIM(LFH->LFH_FEM)
						Else
							_cESTCIVIL[_nReg] := "[?EstCivil(33/" + Alltrim(SA1->A1_CYCIVIL) + ")]"
						EndIf

			  		EndIf             
			  		            
			  		
       				/*************/
		   	     	/* MUNICIPIO */
		   	     	/*************/
					if !Empty(SA1->A1_MUN)
						_cEND[_nReg] := _cEND[_nReg] + "cidade de " + ALLTRIM(SA1->A1_MUN) + ", "
		   	        EndIf
              	     

		   		    /**********/
					/* ESTADO */ 
					/**********/
		 			if !Empty(SA1->A1_EST)
						SX5->(DbSetOrder(1))	
						if SX5->(DbSeek(xfilial("SX5")+"12"+SA1->A1_EST))		
							_cEND[_nReg] := _cEND[_nReg] + "estado de " + ALLTRIM(SX5->X5_DESCRI) + ", "
						EndIf
		 	       	EndIf


		  			/*******/
		   	     	/* RUA */
		   	     	/*******/
					if !Empty(SA1->A1_END)
						_cEND[_nReg] := _cEND[_nReg] + "na " + ALLTRIM(SA1->A1_END) + ", "
		   			EndIf


		        	/**********/
		        	/* BAIRRO */
		        	/**********/
					if !Empty(SA1->A1_BAIRRO)
						_cEND[_nReg] := _cEND[_nReg] + "no " + ALLTRIM(SA1->A1_BAIRRO) + ", "
		        	EndIf

	
		        	/*******/
		        	/* CEP */
		        	/*******/
					if !Empty(SA1->A1_CEP)
						_cEND[_nReg] := _cEND[_nReg] + "CEP " + ALLTRIM(SA1->A1_CEP)
		        	EndIf


		        	/************/
		        	/* TELEFONE */
		        	/************/
					if !Empty(SA1->A1_TEL)
						_cEND[_nReg] := _cEND[_nReg] + ", telefone " + ALLTRIM(SA1->A1_TEL) 
		        	EndIf
                    
                    if _cSexoTit = "M" 
						_cLIGACAO[_nReg]	:= "doravante designado simplesmente " + ALLTRIM(_cTPCOMP) + "."
    				Else
						_cLIGACAO[_nReg]	:= "doravante designada simplesmente " + ALLTRIM(_cTPCOMP) + "."
					EndIf    					
                        

			   	 	/**********************/
					/* IDADE MENOR QUE 16 */
					/**********************/
					if _nIdadeTit < 16

						_cLIGACAO[_nReg-1]	:= " devidamente "
						_cNATCOMP[_nReg]	:= ALLTRIM(_cTPCOMP) + " "
						
						if _nQtdRepMen > 1
							_cLIGACAO[_nReg-1]	:= _cLIGACAO[_nReg-1] 	+ lower(_cTxtRepMen) + "s"
                        	_cNATCOMP[_nReg]	:= _cNATCOMP[_nReg] 	+ _cTxtRepMen + "s"    											
                        ElseIf _nQtdRepMen > 0                                                            
	                        _cLIGACAO[_nReg-1]	:= _cLIGACAO[_nReg-1] 	+ lower(_cTxtRepMen)
                        	_cNATCOMP[_nReg]	:= _cNATCOMP[_nReg] 	+ _cTxtRepMen
	      				EndIf
                             
						if _nQtdAssMen > 1
							_cLIGACAO[_nReg-1]	:= _cLIGACAO[_nReg-1] 	+ " e " + lower(_cTxtAssMen) + "s"
                           	_cNATCOMP[_nReg]	:= _cNATCOMP[_nReg] 	+ " e " + _cTxtAssMen + "s"    											
                        ElseIf _nQtdAssMen > 0                                                            
	                        _cLIGACAO[_nReg-1]	:= _cLIGACAO[_nReg-1] 	+ " e " + lower(_cTxtAssMen) 
                           	_cNATCOMP[_nReg]	:= _cNATCOMP[_nReg] 	+ " e " + _cTxtAssMen     											
	      				EndIf                        
						
						_cLIGACAO[_nReg-1]	:= _cLIGACAO[_nReg-1] 	+ " por, "
						_cNATCOMP[_nReg]	:= _cNATCOMP[_nReg] 	+ " por"    											
	
       					Exit
	                  
			   	 	/*************************/
					/* IDADE DE 16 a 18 ANOS */
					/*************************/
					ElseIf _nIdadeTit < 18

						_cLIGACAO[_nReg-1]	:= " devidamente "
						_cNATCOMP[_nReg]	:= ALLTRIM(_cTPCOMP) + " "
												
						if _nQtdAssMen > 1
							_cLIGACAO[_nReg-1]	:= _cLIGACAO[_nReg-1] 	+ lower(_cTxtAssMen) + "s"
                           	_cNATCOMP[_nReg]	:= _cNATCOMP[_nReg] 	+ _cTxtAssMen + "s"
                        ElseIf _nQtdAssMen > 0                                                            
	                        _cLIGACAO[_nReg-1]	:= _cLIGACAO[_nReg-1] 	+ lower(_cTxtAssMen)
                           	_cNATCOMP[_nReg]	:= _cNATCOMP[_nReg] 	+ _cTxtAssMen
	      				EndIf
                             
						if _nQtdRepMen > 1
							_cLIGACAO[_nReg-1]	:= _cLIGACAO[_nReg-1] 	+ " e " + lower(_cTxtRepMen) + "s"
							_cNATCOMP[_nReg]	:= _cNATCOMP[_nReg] 	+ " e " + _cTxtRepMen + "s"
                        ElseIf _nQtdRepMen > 0                                                            
	                        _cLIGACAO[_nReg-1]	:= _cLIGACAO[_nReg-1] 	+ " e " + lower(_cTxtRepMen)
	                        _cNATCOMP[_nReg]	:= _cNATCOMP[_nReg] 	+ " e " + _cTxtRepMen	                        
	      				EndIf                        
						
						_cLIGACAO[_nReg-1]	:= _cLIGACAO[_nReg-1] 	+ " por, "
						_cNATCOMP[_nReg]	:= _cNATCOMP[_nReg] 	+ " por"    											
													
       					Exit
		   
		   			EndIf
                	
		   		EndIf
		   		
			EndIf

			LEA->(DbSkip())	

		EndDo
	EndIf

EndIf


/************************************/
/* GRAVA DADOS DO (CO2) Compradores */
/************************************/
         
DbSelectArea("CO2") // Compradores

For i := 1 to (_nQTDSOL+1)

	RecLock("CO2",.T.)                                 
         
	CO2->USUARIO   	:= CUSERNAME
	CO2->PROPOSTA  	:= _cProposta
	CO2->TPCOMP 	:= _cTPCOMP  		// Comprador, Compradora, Compradores ou Compradoras		
	CO2->NATCOMP	:= _cNATCOMP[i]		// Comprador, Compradora, Representante
	CO2->NOME		:= _cNOME[i]
    CO2->ESTCIVIL	:= _cESTCIVIL[i] 
    CO2->NACIONAL	:= _cNACIONAL[i] 
	CO2->PROFISSAO	:= _cPROF[i]	 
	CO2->PRERG		:= _cPRERG[i]	 
	CO2->RG     	:= _cRG[i]		 
 	CO2->ORGEXP		:= _cORGEXP[i]	 
    CO2->DATAEXP	:= CTOD(_cDTEXP[i])
	CO2->PRECPF		:= _cPRECPF[i]	 
    CO2->CPF  		:= _cCPF[i]	
   	CO2->PREEND		:= _cPREEND[i]	
    CO2->ENDERECO	:= _cEND[i]
    CO2->ASSINA		:= _cASSINA[i]    
    CO2->LIGACAO	:= _cLIGACAO[i]
	
	if i = (_nQTDSOL+1)
		CO2->LIGACAO	:= CO2->LIGACAO + "."
	EndIf
	
    CO2->(MsUnlock())
    
//	if _cTipoTit = "J"
//		Exit
//	EndIf
Next     

/*********************************/
/* GRAVA DADOS DO (CO1) Contrato */
/*********************************/
         
DbSelectArea("CO1") // Contrato

RecLock("CO1",.T.)                                 

/*******************************/
/* MONTA TEXTO DOS COMPRADORES */
/*******************************/

if _cTipoTit = "F"
         
	DO CASE                     
		CASE alltrim(Upper(_cTPCOMP)) == "COMPRADORA"
    		CO1->TXTCOMP	:= "de outro lado, como Outorgada Promissária Compradora, "
 		CASE alltrim(Upper(_cTPCOMP))  == "COMPRADOR" 
   		 	CO1->TXTCOMP	:= "de outro lado, como Outorgado Promissário Comprador, "
		CASE alltrim(Upper(_cTPCOMP))  == "COMPRADORES"
    		CO1->TXTCOMP	:= "de outro lado, como Outorgados Promissários Compradores, "
		CASE alltrim(Upper(_cTPCOMP))  == "COMPRADORAS" 
    		CO1->TXTCOMP	:= "de outro lado, como Outorgadas Promissárias Compradoras, "

	EndCase

Else 
	CO1->TXTCOMP	:= "de outro lado, como Outorgada Promissária Compradora, " 	
EndIf

CO1->USUARIO   	:= CUSERNAME
CO1->PROPOSTA  	:= _cProposta
CO1->EMPREEND	:= CO1_EMPREEND
CO1->VEMPRESA	:= CO1_VEMPRESA
CO1->VCIDADE	:= CO1_VCIDADE
CO1->VESTADO	:= CO1_VESTADO
CO1->VENDERECO	:= CO1_VENDERECO
CO1->VCGC		:= CO1_VCGC
CO1->ETAPA		:= CO1_ETAPA
CO1->QTDLOTES	:= CO1_QTDLOTES
CO1->LCARTORIO	:= CO1_LCARTORIO
CO1->LCIDADE	:= CO1_LCIDADE
CO1->LESTADO	:= CO1_LESTADO
CO1->LREGCART	:= CO1_LREGCART
CO1->LDTREG		:= CO1_LDTREG
CO1->VLRVISTA	:= CO1_VLRVISTA
CO1->VLRPRAZO	:= CO1_VLRPRAZO
CO1->IDC		:= CO1_IDC
CO1->IDCALT		:= CO1_IDCALT
CO1->JUROS		:= CO1_JUROS
CO1->TEMMELHO	:= CO1_TEMMELHO
CO1->MELHORIA	:= CO1_MELHORIA
CO1->VLRCONTRA	:= CO1_VLRCONTRA
CO1->DATABASE	:= CO1_DATABASE
CO1->TPCOMP		:= _cTPCOMP
CO1->DTVENDA    := CO1_DTVENDA                                           	

/*CO1->TXTCOMP := "<p ALIGN=" + '"' + "JUSTIFY" + '"' + ">" + CO1->TXTCOMP*/

For i := 1 to (_nQTDSOL+1)
	
	CO1->TXTCOMP := CO1->TXTCOMP + alltrim(_cNOME[i]) +  ", "
/*	CO1->TXTCOMP := CO1->TXTCOMP + "<B>" + alltrim(_cNOME[i]) + "</B>" + ", " */
	    
    if !Empty(_cESTCIVIL[i])
	    CO1->TXTCOMP	:= CO1->TXTCOMP + lower(alltrim(_cESTCIVIL[i])) + ", "
    EndIf

    if !Empty(_cNACIONAL[i])
    	CO1->TXTCOMP	:= CO1->TXTCOMP + lower(alltrim(_cNACIONAL[i])) + ", "
    EndIf

    if !Empty(_cPROF[i])
		CO1->TXTCOMP	:= CO1->TXTCOMP + lower(alltrim(_cPROF[i])) + ", "
    EndIf

    if !Empty(_cPRERG[i]) .AND. !Empty(_cRG[i])
		CO1->TXTCOMP	:= CO1->TXTCOMP + alltrim(_cPRERG[i]) + " " 	 
    EndIf

    if !Empty(_cRG[i])
		CO1->TXTCOMP    := CO1->TXTCOMP + alltrim(_cRG[i]) + ", "		 
 	EndIf
 	
   	if !Empty(_cORGEXP[i])
 		CO1->TXTCOMP	:= CO1->TXTCOMP + alltrim(_cORGEXP[i]) + ", "	 
 	EndIf
 	
    if len(alltrim(_cDTEXP[i])) >= 8
	    CO1->TXTCOMP	:= CO1->TXTCOMP + "expedido em " + alltrim(_cDTEXP[i]) + ", "
	EndIf

    if !Empty(_cPRECPF[i]) .AND. !Empty(_cCPF[i])
		CO1->TXTCOMP	:= CO1->TXTCOMP + alltrim(_cPRECPF[i]) + " "	 
    EndIf
    
    if !Empty(_cCPF[i])
	    CO1->TXTCOMP  	:= CO1->TXTCOMP + alltrim(_cCPF[i])	+ ", "
   	EndIf

    if !Empty(_cPREEND[i]) .AND. !Empty(_cEND[i])
	   	CO1->TXTCOMP	:= CO1->TXTCOMP + alltrim(_cPREEND[i]) + " "	
    EndIf

    if !Empty(_cEND[i])    
	    CO1->TXTCOMP	:= CO1->TXTCOMP + alltrim(_cEND[i])	+ ", "
    EndIf

    if !Empty(_cLIGACAO[i])    
	    CO1->TXTCOMP	:= CO1->TXTCOMP + _cLIGACAO[i]
	EndIf

Next

/*CO1->TXTCOMP := CO1->TXTCOMP + "</p>" */
	
CO1->(MsUnlock())

Return

// ----------------------------------------------------------------------------------------------------------//
// Verifica se e necessario setar o cartorio
// ----------------------------------------------------------------------------------------------------------//
Static Function SetaCartorio()   

If Empty(CO1_LCARTORIO)
	LEJ->(DbSetOrder(1))
	If LEJ->(DbSeek(xfilial()+AllTrim(LE8->LE8_CARTOR)))	
		CO1_LCARTORIO := ALLTRIM(LEJ->LEJ_NOME)
	EndIf
	/*/
	SX5->(DbSetOrder(1))	
	If SX5->(DbSeek(xfilial("SX5")+"IY"+alltrim(LE8->LE8_CARTOR)))		
		CO1_LCARTORIO := ALLTRIM(SX5->X5_DESCRI)
	EndIf
	/*/
EndIf   

if Empty(CO1_LREGCART) 
   	CO1_LREGCART := alltrim(LE8->LE8_REGIST) + " "
   	if !Empty(LE8->LE8_LIVRRE)
	   CO1_LREGCART := CO1_LREGCART  + "do Livro " + alltrim(LE8->LE8_LIVRRE)
    EndIf
EndIf

if Empty(CO1_LDTREG)
   CO1_LDTREG := LE8->LE8_DTREG
EndIf

Return   