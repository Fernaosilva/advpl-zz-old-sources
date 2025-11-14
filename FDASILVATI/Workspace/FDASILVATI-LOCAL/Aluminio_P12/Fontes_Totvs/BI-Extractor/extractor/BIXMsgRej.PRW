#include "BIXDefs.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"       
#include "BIXDefMsgRej.ch"
#include "BIXMsgRej.ch" 

static __aMsgs                                               

// --------------------------------------------------
//
// -------------------------------------------------
function CriaMsgs()

If __aMsgs == Nil
	__aMsgs := {}  
	Aadd( __aMsgs, { ID_MSGINIEXTR , STR0001 })				// Iniciando extração da tabela
	Aadd( __aMsgs, { ID_MSGANAPV   , STR0002 })				// Analisando Pedido de Venda:
	Aadd( __aMsgs, { ID_MSGANIPV   , STR0003 })				// Analisando Item do Pedido de Venda:    
	Aadd( __aMsgs, { ID_MSGREPRE   , CHR(9) + STR0004 })	    // Representante
	Aadd( __aMsgs, { ID_MSGNCADO   , STR0005 })				// ] não cadastrado.
	Aadd( __aMsgs, { ID_MSGTRANS   , CHR(9) + STR0006 })	    // Transportadora [
	Aadd( __aMsgs, { ID_MSGNCADA   , STR0007 })				// ] não cadastrada.	
	Aadd( __aMsgs, { ID_MSGCONPG   , CHR(9) + STR0008 })	    // Condição de Pagamento [
	Aadd( __aMsgs, { ID_MSGFAMCO   , CHR(9) + STR0009 })	    // Família Comercial [
	Aadd( __aMsgs, { ID_MSGITEM    , CHR(9) + STR0010 })	    // Item [    
	Aadd( __aMsgs, { ID_MSGGRUES   , CHR(9) + STR0011 })	    // Grupo de Estoque [
	Aadd( __aMsgs, { ID_MSGFAMMA   , CHR(9) + STR0012 })	    // Família Material [
	Aadd( __aMsgs, { ID_MSGGRUCL   , CHR(9) + STR0013 })	    // Grupo de Cliente [
	Aadd( __aMsgs, { ID_MSGREGEO   , CHR(9) + STR0014 })	    // Região Geográfica [
	Aadd( __aMsgs, { ID_MSGCLIEN   , STR0015 })				// Cliente [
	Aadd( __aMsgs, { ID_MSGELOJA   , STR0016 })				// ] e Loja [
	Aadd( __aMsgs, { ID_MSGCFOP    , STR0017 })				    // CFOP [
	Aadd( __aMsgs, { ID_MSGFAIPV   , STR0018 })				// Finalizando análise do Item do Pedido de Venda
	Aadd( __aMsgs, { ID_MSGFINET   , STR0019 })				// Finalizando extração da tabela
	Aadd( __aMsgs, { ID_MSGFIAPV   , STR0020 })				// Finalizando análise do Pedido de Venda     
	Aadd( __aMsgs, { ID_MSGANCLI   , STR0021 })				// Analisando Cliente: 
	Aadd( __aMsgs, { ID_MSGFIAOP   , STR0022 })				// Finalizando análise da Ordem de Produção
	Aadd( __aMsgs, { ID_MSGANNFS   , STR0023 })				// Analisando a Nota Fiscal de Saida:
	Aadd( __aMsgs, { ID_MSGFANFS   , STR0024 })				// Finalizando análise da Nota Fiscal de Saída
	Aadd( __aMsgs, { ID_MSGANAMV   , STR0025 })				// Analisando Meta de Vendas:	
	Aadd( __aMsgs, { ID_MSGDESCO   , CHR(9) + STR0026 })	    // Descrição do Produto [             
	Aadd( __aMsgs, { ID_MSGANCDC   , STR0027 })				// Analisando Centro de Custo:
	Aadd( __aMsgs, { ID_MSGCEDCU   , CHR(9) + STR0028 })	    // Centro de Custo [
	Aadd( __aMsgs, { ID_MSGFANCC   , STR0029 })				// Finalizando análise do Centro de Custo.
	Aadd( __aMsgs, { ID_MSGANPRO   , STR0030 })				// Analisando Produto: 
	Aadd( __aMsgs, { ID_MSGCATGP   , CHR(9) + STR0031 })	    // Categoria x Grupo do Produto [
	Aadd( __aMsgs, { ID_MSGFIAPR   , STR0032 })				// Finalizando análise do Produto.
	Aadd( __aMsgs, { ID_MSGAORPR   , STR0033 })				// Analisando Ordem de Produção:
	Aadd( __aMsgs, { ID_MSGDEPOS   , CHR(9) + STR0034 })	    // Depósito [
	Aadd( __aMsgs, { ID_MSGPRODU   , CHR(9) + STR0035 })	    // Produto [
	Aadd( __aMsgs, { ID_MSGAMOVI   , STR0036 })				// Analisando Movimento Interno:
	Aadd( __aMsgs, { ID_MSGFAMOI   , STR0037 })				// Finalizando análise do Movimento Interno.
	Aadd( __aMsgs, { ID_MSGANREE   , STR0038 })				// Analisando Requisições Empenhadas:
	Aadd( __aMsgs, { ID_MSGFAREE   , STR0039 })				// Finalizando Análise da Requisição Empenhada. 
	Aadd( __aMsgs, { ID_MSGANAMA   , STR0040 })				// Analisando Matrícula:
    Aadd( __aMsgs, { ID_MSGSINDI   , CHR(9) + STR0041 })	    // Sindicato [
    Aadd( __aMsgs, { ID_MSGTURNO   , CHR(9) + STR0042 })	    // Turno [
    Aadd( __aMsgs, { ID_MSGMAOOB   , CHR(9) + STR0043 })	    // Mão de Obra [
    Aadd( __aMsgs, { ID_MSGCOLAB   , CHR(9) + STR0044 })	    // Colaborador [
    Aadd( __aMsgs, { ID_MSGCATSA   , CHR(9) + STR0045 })      // Categoria Salarial [
    Aadd( __aMsgs, { ID_MSGCARGO   , CHR(9) + STR0046 })	    // Cargo [
    Aadd( __aMsgs, { ID_MSGESTCI   , CHR(9) + STR0047 })	    // Estado Civil [
    Aadd( __aMsgs, { ID_MSGGRINS   , CHR(9) + STR0048 })	    // Grau de Instrução [
    Aadd( __aMsgs, { ID_MSGRELTR   , CHR(9) + STR0049 })	    // Relação Trabalho [
    Aadd( __aMsgs, { ID_MSGFIAMAT  , STR0050 })				// Finalizando análise da Matrícula.
    Aadd( __aMsgs, { ID_MSGANTRE   , STR0051 })				// Analisando Treinamento:
    Aadd( __aMsgs, { ID_MSGINSTI   , CHR(9) + STR0052 })	    // Instituição [
    Aadd( __aMsgs, { ID_MSGINSTR   , CHR(9) + STR0053 })	    // Instrutor [                                                                                                                                                                                                                       
    Aadd( __aMsgs, { ID_MSGCURSO   , CHR(9) + STR0054 })	    // Curso [                                                                                                                                                                                                                            
    Aadd( __aMsgs, { ID_MSGTPCUR   , CHR(9) + STR0055 })	    // Tipo de Curso [                                                                                                                                                                                                             
    Aadd( __aMsgs, { ID_MSGGRINS   , CHR(9) + STR0056 })	    // Grau de Instrução [                                                                                                                                                                                                                    
    Aadd( __aMsgs, { ID_MSGRELTR   , CHR(9) + STR0057 })	    // Relação Trabalho [                                                                                                                                                                                                                      
    Aadd( __aMsgs, { ID_MSGFIATR   , STR0058 })				// Finalizando análise do Treinamento                                                                                                                                                                                                                                                    
    Aadd( __aMsgs, { ID_MSGANFUN   , STR0059 })				// Analisando Funcionário:                                                                                                                                                                                                                                                                        
    Aadd( __aMsgs, { ID_MSGSITCO   , CHR(9) + STR0060 })	    // Situação do Colaborador [                                                                                                                                                                                                                                                     
    Aadd( __aMsgs, { ID_MSGFIAFU   , STR0061 })				// Finalizando análise do Funcionário.                                                                                                                                                                                                                                                                                                                                                                                                  
    Aadd( __aMsgs, { ID_MSGFORNE   , CHR(9) + STR0062 })	    // Fornecedor [
	Aadd( __aMsgs, { ID_MSGORDCO   , CHR(9) + STR0063 })	    // Ordem de Compra [
	Aadd( __aMsgs, { ID_MSGMOEDA   , CHR(9) + STR0064 })	    // Moeda [
	Aadd( __aMsgs, { ID_MSGPERIO   , CHR(9) + STR0065 })	    // Periodo
	Aadd( __aMsgs, { ID_MSGEMORD   , CHR(9) + STR0066 })	    // Emissao da Ordem [   
	Aadd( __aMsgs, { ID_MSGANINF   , STR0067 })				// Analisando Itens da Nota Fiscal:
	Aadd( __aMsgs, { ID_MSGITVNF   , CHR(9) + STR0068 })	    // Itens de Venda da Nota Fiscal [
	Aadd( __aMsgs, { ID_MSGSOLCO   , CHR(9) + STR0069 })	    // Solicitação de compra  [
	Aadd( __aMsgs, { ID_MSGITENF   , CHR(9) + STR0070 })	    // Itens da Nota fiscal [
	Aadd( __aMsgs, { ID_MSGFIINF   , STR0071 })				// Finalizando análise dos Itens da Nota Fiscal.
	Aadd( __aMsgs, { ID_MSGANNFE   , STR0072 })				// Analisando Nota Fiscal de Entrada: 
	Aadd( __aMsgs, { ID_MSGFANFE   , STR0073 })				// Finalizando análise da Nota Fiscal de Entrada.                                                                                                                                                                                                                                                                                                                                                                                                                                                                   
	Aadd( __aMsgs, { ID_MSGANAPC   , STR0074 })				// Analisando Pedido de Compra: 
	Aadd( __aMsgs, { ID_MSGFIAPC   , STR0075 })				// Finalizando análise do Pedido de Compra.
	Aadd( __aMsgs, { ID_MSGAFEMK   , STR0076 })				// Analisando Funcão externa de materiais: KPIEstoque
	Aadd( __aMsgs, { ID_MSGFIAFE   , STR0077 })				// Finalizando análise de Funcão externa
	Aadd( __aMsgs, { ID_MSGANALE   , STR0078 })				// Analisando Laudo de Entrada: 									
	Aadd( __aMsgs, { ID_MSGFIALE   , STR0079 })				// Finalizando análise do Laudo de Entrega.									
	Aadd( __aMsgs, { ID_MSGANAEN   , STR0080 })				// Analisando Entrada: 									
	Aadd( __aMsgs, { ID_MSGFIAEN   , STR0081 })				// Finalizando análise de Entradas.										
	Aadd( __aMsgs, { ID_MSGECECU   , STR0082 })				// ] e Centro de Custo [
	Aadd( __aMsgs, { ID_MSGAFECG   , STR0083 })				// Analisando Função externa de controladoria: CtGerInd
	Aadd( __aMsgs, { ID_MSGAFECC   , STR0084 })				// Analisando Função externa de controladoria: CtCntIndC
	Aadd( __aMsgs, { ID_MSGAFECO   , STR0085 })				// Analisando Função externa de controladoria: CtCntIndO
	Aadd( __aMsgs, { ID_MSGCTCTB   , CHR(9) + STR0086 })	    // Conta Contábil [      
	Aadd( __aMsgs, { ID_MSGPORTD   , CHR(9) + STR0087 })	    // Portador [  
  	Aadd( __aMsgs, { ID_MSGESPDC   , CHR(9) + STR0088 })	    // Espécie Documento [ 
  	Aadd( __aMsgs, { ID_MSGMODLD   , CHR(9) + STR0089 })	    // Modalidade [
	Aadd( __aMsgs, { ID_MSGANCTR   , STR0090 })				// Analisando Contas a Receber:
	Aadd( __aMsgs, { ID_MSGFIACR   , STR0091 })				// Finalizando análise de Contas a Receber
	Aadd( __aMsgs, { ID_MSGANCPG   , STR0092 })				// Analisando Contas a Pagar: 
	Aadd( __aMsgs, { ID_MSGFIACP   , STR0093 })				// Finalizando análise de Contas a Pagar
	Aadd( __aMsgs, { ID_MSGANMOB   , STR0094 })				// Analisando Movimento Bancário
	Aadd( __aMsgs, { ID_MSGFIAMB   , STR0095 })				// Finalizando análise do Movimento Bancário
	Aadd( __aMsgs, { ID_MSGAFEFG   , STR0096 })		   		// Analisando Funcão externa de finanças: FinGerInd
	Aadd( __aMsgs, { ID_MSGORIGM   , CHR(9) + STR0097 })	    // Origem [	                                                                              
	Aadd( __aMsgs, { ID_MSGCODFU   , CHR(9) + STR0098 })	    // Funcao [
	Aadd( __aMsgs, { ID_MSGCLSVL   , CHR(9) + STR0099 })	    // Classe de Valor [
	Aadd( __aMsgs, { ID_MSGITMCT   , CHR(9) + STR0100 })	    // Item Contábil [
	Aadd( __aMsgs, { ID_MSGGRUFR   , CHR(9) + STR0101 })	    // Grupo de Fornecedor [
	Aadd( __aMsgs, { ID_MSGNALTO   , STR0102 })				// ] não é analítico.
	Aadd( __aMsgs, { ID_MSGNALTA   , STR0103 })				// ] não é analítica.	
	Aadd( __aMsgs, { ID_MSGNENCE   , STR0106 })				// ] não encontrado(a) em 	
	Aadd( __aMsgs, { ID_MSGFIMAN   , STR0107 })				// Fim da análise.
	Aadd( __aMsgs, { ID_MSGINVAL   , STR0108 })				// inválido (a)
	Aadd( __aMsgs, { ID_MSGANPRV   , STR0109 })				// Analisando Previsão de Vendas:
	Aadd( __aMsgs, { ID_MSGFIPRV   , STR0110 })				// Finalizando análise da Previsão de Vendas
	Aadd( __aMsgs, { ID_MSGANCTV   , STR0111 })				// Analisando Cotas de Vendas:
	Aadd( __aMsgs, { ID_MSGFICTV   , STR0112 })				// Finalizando análise das Cotas de Vendas
	Aadd( __aMsgs, { ID_MSGANEXF   , STR0113 })				// Analisando Exportação (Faturamento):
	Aadd( __aMsgs, { ID_MSGFIEXF   , STR0114 })				// Finalizando análise da Exportação (Faturamento).
	Aadd( __aMsgs, { ID_MSGANEXD   , STR0115 })				// Analisando Exportação (Despesas):
	Aadd( __aMsgs, { ID_MSGFIEXD   , STR0116 })				// Finalizando análise da Exportação (Despesas).
	Aadd( __aMsgs, { ID_MSGINCOT   , CHR(9) + STR0117 })    	// Incoterm [
	Aadd( __aMsgs, { ID_MSGSTEXP   , CHR(9) + STR0118 })	    // Situação Exportação [
	Aadd( __aMsgs, { ID_MSGDESPE   , CHR(9) + STR0119 })      // Despesa [
	Aadd( __aMsgs, { ID_MSGVIATR   , CHR(9) + STR0120 })	    // Via Transporte [
	Aadd( __aMsgs, { ID_MSGREGCO   , CHR(9) + STR0121 })	    // Região Comercial [
	Aadd( __aMsgs, { ID_MSGNATOP   , CHR(9) + STR0122 })	    // Natureza de Operação [
	Aadd( __aMsgs, { ID_MSGTABPR   , CHR(9) + STR0123 })	    // Tabela de Preço [  
	Aadd( __aMsgs, { ID_MSGMICRE   , CHR(9) + STR0124 })    	// Microrregião [  
	Aadd( __aMsgs, { ID_MSGCMPRD   , CHR(9) + STR0125 })	    // Comprador [
	Aadd( __aMsgs, { ID_MSGBANCO   , CHR(9) + STR0126 })	    // Banco [
	Aadd( __aMsgs, { ID_MSGPORIG   , CHR(9) + STR0127 })    	// País Origem [
	Aadd( __aMsgs, { ID_MSGSTIMP   , CHR(9) + STR0128 })	    // Situação Importação [  
	Aadd( __aMsgs, { ID_MSGANEPT   , STR0129 })				// Analisando Estoque - Poder Terceiro
	Aadd( __aMsgs, { ID_MSGANIMC   , STR0130 })				// Analisando Importação (Compras):
	Aadd( __aMsgs, { ID_MSGFIIMC   , STR0131 })				// Finalizando análise Importação (Compras).
	Aadd( __aMsgs, { ID_MSGANIMD   , STR0132 })				// Analisando Importação (Despesas):
	Aadd( __aMsgs, { ID_MSGFIIMD   , STR0133 })				// Finalizando análise Importação (Despesas).
	Aadd( __aMsgs, { ID_MSGTPHRS   , STR0134 })				// Tipo Horas [
	Aadd( __aMsgs, { ID_MSGSECAO   , STR0135 })				// Seção [
	Aadd( __aMsgs, { ID_MSGEVENT   , STR0136 })				// Evento [                      
	Aadd( __aMsgs, { ID_MSGANLCT   , STR0137 })				// Analisando Lançamentos Operacionais.
	Aadd( __aMsgs, { ID_MSGFILCT   , STR0138 })				// Finalizando Lançamentos Operacionais
	Aadd( __aMsgs, { ID_MSGINVGE   , STR0139 })				// Analisando Visões Gerenciais.
	Aadd( __aMsgs, { ID_MSGFIVGE   , STR0140 })				// Finalizando Visões Gerenciais.
	Aadd( __aMsgs, { ID_MSGTPSLD   , CHR(9) + STR0141 })	    // Tipo Saldo [
	Aadd( __aMsgs, { ID_MSGOPORC   , CHR(9) + STR0142 })    	// Operação Orçamentária [
	Aadd( __aMsgs, { ID_MSGCLORC   , CHR(9) + STR0143 })    	// Classe Orçamentária [
	Aadd( __aMsgs, { ID_MSGCTORC   , CHR(9) + STR0144 })    	// Conta Orçamentária [
	Aadd( __aMsgs, { ID_MSGENT05   , CHR(9) + STR0145 })    	// Entidade Orçamentária 05 [
	Aadd( __aMsgs, { ID_MSGENT06   , CHR(9) + STR0146 })	    // Entidade Orçamentária 06 [
	Aadd( __aMsgs, { ID_MSGENT07   , CHR(9) + STR0147 })	    // Entidade Orçamentária 07 [
	Aadd( __aMsgs, { ID_MSGENT08   , CHR(9) + STR0148 })	    // Entidade Orçamentária 08 [
	Aadd( __aMsgs, { ID_MSGENT09   , CHR(9) + STR0149 })	    // Entidade Orçamentária 09 [
	Aadd( __aMsgs, { ID_MSGVISIN   , CHR(9) + STR0150 })	    // Visão Gerencial [  
	Aadd( __aMsgs, { ID_MSGVGDES   , STR0151 })                // Parâmetro ativo no wizard para desabilitar processamento de visões gerenciais.
	Aadd( __aMsgs, { ID_MSGSINTE   , STR0152 })                // é SINTÉTICA(O)
	Aadd( __aMsgs, { ID_MSGSUPCC   , STR0153 })                 // Centro de custo superior a(ao)
	Aadd( __aMsgs, { ID_MSGSUPCB   , STR0154 })                 // Conta Contábil superior a(ao)
	Aadd( __aMsgs, { ID_MSGSUPIC   , STR0155 })                 // Item Contábil superior a(ao)
	Aadd( __aMsgs, { ID_MSGSUPCV   , STR0156 })                 // Classe de Valor superior a(ao)
	Aadd( __aMsgs, { ID_MSGPRRCN   , STR0157 })       			 // ] não está preenchida(o) - Recno: 
	Aadd( __aMsgs, { ID_MSGNSNTA   , STR0158 })       // ] não é sintética(o) - Recno: 
	Aadd( __aMsgs, { ID_MSGINDSP   , STR0159 })       // ] indicada(o) como superior a(ao) 
	Aadd( __aMsgs, { ID_MSGSUPCO   , STR0160 })       // Conta Orçamentaria superior a(ao)
	Aadd( __aMsgs, { ID_MSGSUPE5   , STR0161 })       // Entidade Orçamentária 05 superior a(ao)
	Aadd( __aMsgs, { ID_MSGSUPE6   , STR0162 })       // Entidade Orçamentária 06 superior a(ao)
	Aadd( __aMsgs, { ID_MSGSUPE7   , STR0163 })       // Entidade Orçamentária 07 superior a(ao)
	Aadd( __aMsgs, { ID_MSGSUPE8   , STR0164 })       // Entidade Orçamentária 08 superior a(ao)
	Aadd( __aMsgs, { ID_MSGSUPE9   , STR0165 })       // Entidade Orçamentária 09 superior a(ao)
	Aadd( __aMsgs, { ID_MSGSUPVG   , STR0166 })       // Visão Gerencial superior a(ao)
	Aadd( __aMsgs, { ID_MSGANINS   , STR0167 })				// Analisando Item da Nota Fiscal de Saida:
	Aadd( __aMsgs, { ID_MSGANINE   , STR0168 })				// Analisando Item da Nota Fiscal de Entrada:
	Aadd( __aMsgs, { ID_MSGNESPR   , STR0169 })				// "  não está preenchida."
	Aadd( __aMsgs, { ID_MSGOPERA   , STR0171 })	            // "Operação ["
	Aadd( __aMsgs, { ID_MSGUNITEM  , STR0172 })	      		// "Unidade de Medida ["
	Aadd( __aMsgs, { ID_MSGITMSUP  , STR0220 })				// "] identificados como superior, na hierarquia de itens contabeis,"
	Aadd( __aMsgs, { ID_MSGNSINT   , STR0221 }) 				// "não são sintéticos" 	
	Aadd( __aMsgs, { ID_MSGNATFIN  , STR0218 })	      		// "Natureza Financeira ["
	Aadd( __aMsgs, { ID_MSGSUPNF   , STR0222 })             // "] identificada(s) como superior na hierarquia natureza financeira não são sintéticas."
	Aadd( __aMsgs, { ID_MSGNATOPR  , STR0223 })				// "Natureza da Operação ["

EndIf

Return __aMsgs

// --------------------------------------------------
//
//
// -------------------------------------------------
function GetMsg( nMsg, lClean )      
	Local nAt 			:= 0
	Local cMessage 	:= "BIXERROR - " + STR0170 // Mensagem não encontrada!!!
	
	If __aMsgs == Nil
		CriaMsgs()
	EndIf
	
	nAt := Ascan(__aMsgs, {|x| x[1] == nMsg  })
	If nAt > 0 
		cMessage :=	__aMsgs[nAt][2]   
	EndIf

	cMessage := StrTran( cMessage, Chr(9), "" )

	If ( lClean )
		cMessage := StrTran( cMessage, "[", "" )	
		cMessage := AllTrim( cMessage )
	EndIf
Return cMessage

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogMsgRej
Gerador de arquivo de Log para o Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   19/08/2011
@param aParam, parâmetros necessário à execução deste extrator
	cNomeExt  -> nome do extrator
	cLog      -> mensagem a ser gravada
/*/
//-------------------------------------------------------------------
Function BIXLogMsgRej(cNomeExt,cLog)
/*
Local   cAux      := ""
Static  cHdlBIExt := ""
Static  nHdlBIExt := 0

Default cLog      := ""

// Se o parametro estiver como Falso - Aborta a rotina (não loga) 
//If !SuperGetMV("MV_LOGBI",,.T.)
//	Return
//EndIf

If Upper(Alltrim(cNomeExt)) != Upper(Alltrim(cHdlBIExt)) //.And. !Empty(cHdlBIExt)
	fClose(nHdlBIExt)
	nHdlBIExt  := 0
	_lExistDir := Nil
EndIf

If nHdlBIExt == 0 
	BIXCriaArq(cNomeExt)                                              
EndIf

cAux := DToC(Date()) + " - " + Time() + " - " + cLog + CRLF

If nHdlBIExt <> -1 .And. !Empty(cAux)
   fWrite(nHdlBIExt,cAux,Len(cAux))
Endif  
*/
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCriaArq
Cria arquivo de Log para o Projeto Extrator TOTVS B.I.

@author  BI TEAM
@version P11 
@since   19/08/2011
@param aParam, parâmetros necessário à execução deste extrator
	cNomeExt  -> nome do extrator
/*/
//-------------------------------------------------------------------
Function BIXCriaArq(cNomeExt)
/*
	Local cFile     	:= ""
	Local cCriadir  	:= ""
	Local cArea		:= BIXAreaRunning(.T.)
	Local cDataHoje 	:= Dtoc(Date())
	Local aDirs     	:= {}
	Local nX        	:= 0

	Static _cDirLog
	Static _cRootPath
	Static _lExistDir
	
	If (_lExistDir) == Nil
		
		Aadd(aDirs, "\LOGBI")                            // Diretório principal de Logs do Extrator
		Aadd(aDirs, "\Emp" + StrTran(cEmpAnt + cFilAnt, " ", "_"))	// Sub-Diretório para cada empresa/filial
		Aadd(aDirs, "\" + cArea)                      // Sub-Diretório contendo a área extraída
		Aadd(aDirs, "\" + StrTran(cDataHoje,"/","",3,))  // Sub-Diretório contendo a data da extração
	
		For nX := 1 To Len(aDirs)
			cCriaDir += aDirs[nX]
			If !File(cCriadir)
				MakeDir(cCriadir)
			EndIf
		Next nX
		
		_cDirLog   := cCriaDir + "\"	
		_lExistDir := .T.  
	
	EndIf
	
	cFile := _cDirLog + AllTrim(cNomeExt) + ".txt"
	
	nHdlBIExt := fCreate(cFile,0) // Sempre sobrescreve o arquivo
	cHdlBIExt := cNomeExt    
*/   	  
Return