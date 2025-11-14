#include "BIXDefs.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
#include "BIXDefMsgRej.ch"
#include "BIXMsgRej.ch"

//-----------------------------------------------------------------------------------
// OBSERVAÇÃO: Somente deve ser criado um novo define de mensagem quando for possível 
// utilizar uma dimensão existente para realizar o lookup, apenas indentificando-a de
// outra forma, ou seja, quando forem utilizadas as dimensão virtual e o define serve 
// apenas para identificar a origem da informação.
// Por exemplo: As informações de região de transporte são validadas à partir da mesma
// dimensão, porém é necessário identificar se a região é de origem ou de destino.
//
// Os defines apresentados nesta rotina estão sendo mantidos por compatibilidade e 
// novos códigos devem respeitar a regra descrita acima.
//-----------------------------------------------------------------------------------

static __aMsgs

// --------------------------------------------------
/*/{Protheus.doc} CriaMsgs
Função que armazena as descrições das dimensões ou informações
reelevantes ao processo.

@protected
@author  BI TEAM
@version P12
@since   19/08/2011
/*/
// -------------------------------------------------
function CriaMsgs()

If __aMsgs == Nil
	__aMsgs := {}

	Aadd( __aMsgs, { ID_MSGREPRE   	, CHR(9) + STR0004 })	// Representante 
	Aadd( __aMsgs, { ID_MSGTRANS   	, CHR(9) + STR0006 })	// Transportadora [
	Aadd( __aMsgs, { ID_MSGCONPG   	, CHR(9) + STR0008 })	// Condição de Pagamento [
	Aadd( __aMsgs, { ID_MSGFAMCO   	, CHR(9) + STR0009 })	// Família Comercial [
	Aadd( __aMsgs, { ID_MSGITEM    	, CHR(9) + STR0010 })	// Item [
	Aadd( __aMsgs, { ID_MSGGRUES   	, CHR(9) + STR0011 })	// Grupo de Estoque [
	Aadd( __aMsgs, { ID_MSGFAMMA   	, CHR(9) + STR0012 })	// Família Material [
	Aadd( __aMsgs, { ID_MSGGRUCL   	, CHR(9) + STR0013 })	// Grupo de Cliente [
	Aadd( __aMsgs, { ID_MSGREGEO   	, CHR(9) + STR0014 })	// Região Geográfica [
	Aadd( __aMsgs, { ID_MSGCLIEN   	, STR0015 })			// Cliente [
	Aadd( __aMsgs, { ID_MSGCFOP    	, STR0017 })			// CFOP [
	Aadd( __aMsgs, { ID_MSGCEDCU   	, CHR(9) + STR0028 })	// Centro de Custo [
	Aadd( __aMsgs, { ID_MSGCATGP   	, CHR(9) + STR0031 })	// Categoria x Grupo do Produto [
	Aadd( __aMsgs, { ID_MSGDEPOS   	, CHR(9) + STR0034 })	// Depósito [
	Aadd( __aMsgs, { ID_MSGPRODU   	, CHR(9) + STR0035 })	// Produto [
	Aadd( __aMsgs, { ID_MSGSINDI   	, CHR(9) + STR0041 })	// Sindicato [
	Aadd( __aMsgs, { ID_MSGTURNO   	, CHR(9) + STR0042 })	// Turno [
	Aadd( __aMsgs, { ID_MSGMAOOB   	, CHR(9) + STR0043 })	// Mão de Obra [
	Aadd( __aMsgs, { ID_MSGCOLAB   	, CHR(9) + STR0044 })	// Colaborador [
	Aadd( __aMsgs, { ID_MSGCATSA   	, CHR(9) + STR0045 })   // Categoria Salarial [
	Aadd( __aMsgs, { ID_MSGCARGO   	, CHR(9) + STR0046 })	// Cargo [
	Aadd( __aMsgs, { ID_MSGESTCI   	, CHR(9) + STR0047 })	// Estado Civil [
	Aadd( __aMsgs, { ID_MSGGRINS   	, CHR(9) + STR0048 })	// Grau de Instrução [
	Aadd( __aMsgs, { ID_MSGRELTR   	, CHR(9) + STR0049 })	// Relação Trabalho [
	Aadd( __aMsgs, { ID_MSGINSTI   	, CHR(9) + STR0052 })	// Instituição [
	Aadd( __aMsgs, { ID_MSGINSTR   	, CHR(9) + STR0053 })	// Instrutor [
	Aadd( __aMsgs, { ID_MSGCURSO   	, CHR(9) + STR0054 })	// Curso [
	Aadd( __aMsgs, { ID_MSGTPCUR   	, CHR(9) + STR0055 })	// Tipo de Curso [
	Aadd( __aMsgs, { ID_MSGGRINS   	, CHR(9) + STR0056 })	// Grau de Instrução [
	Aadd( __aMsgs, { ID_MSGRELTR   	, CHR(9) + STR0057 })	// Relação Trabalho [
	Aadd( __aMsgs, { ID_MSGSITCO   	, CHR(9) + STR0060 })	// Situação do Colaborador [
	Aadd( __aMsgs, { ID_MSGFORNE   	, CHR(9) + STR0062 })	// Fornecedor [
	Aadd( __aMsgs, { ID_MSGORDCO   	, CHR(9) + STR0063 })	// Ordem de Compra [
	Aadd( __aMsgs, { ID_MSGMOEDA   	, CHR(9) + STR0064 })	// Moeda [
	Aadd( __aMsgs, { ID_MSGEMORD   	, CHR(9) + STR0066 })	// Emissao da Ordem [
	Aadd( __aMsgs, { ID_MSGITVNF   	, CHR(9) + STR0068 })	// Itens de Venda da Nota Fiscal [
	Aadd( __aMsgs, { ID_MSGSOLCO   	, CHR(9) + STR0069 })	// Solicitação de compra  [
	Aadd( __aMsgs, { ID_MSGITENF   	, CHR(9) + STR0070 })	// Itens da Nota fiscal [
	Aadd( __aMsgs, { ID_MSGCTCTB   	, CHR(9) + STR0086 })	// Conta Contábil [
	Aadd( __aMsgs, { ID_MSGPORTD   	, CHR(9) + STR0087 })	// Portador [
	Aadd( __aMsgs, { ID_MSGESPDC   	, CHR(9) + STR0088 })	// Espécie Documento [
	Aadd( __aMsgs, { ID_MSGMODLD   	, CHR(9) + STR0089 })	// Modalidade [
	Aadd( __aMsgs, { ID_MSGORIGM   	, CHR(9) + STR0097 })	// Origem [
	Aadd( __aMsgs, { ID_MSGCODFU   	, CHR(9) + STR0098 })	// Funcao [
	Aadd( __aMsgs, { ID_MSGCLSVL   	, CHR(9) + STR0099 })	// Classe de Valor [
	Aadd( __aMsgs, { ID_MSGITMCT   	, CHR(9) + STR0100 })	// Item Contábil [
	Aadd( __aMsgs, { ID_MSGGRUFR   	, CHR(9) + STR0101 })	// Grupo de Fornecedor [
	Aadd( __aMsgs, { ID_MSGINCOT   	, CHR(9) + STR0117 })	// Incoterm [
	Aadd( __aMsgs, { ID_MSGSTEXP   	, CHR(9) + STR0118 })	// Situação Exportação [
	Aadd( __aMsgs, { ID_MSGDESPE   	, CHR(9) + STR0119 })   // Despesa [
	Aadd( __aMsgs, { ID_MSGVIATR   	, CHR(9) + STR0120 })	// Via Transporte [
	Aadd( __aMsgs, { ID_MSGREGCO   	, CHR(9) + STR0121 })	// Região Comercial [
	Aadd( __aMsgs, { ID_MSGNATOP   	, CHR(9) + STR0122 })	// Natureza de Operação [
	Aadd( __aMsgs, { ID_MSGTABPR   	, CHR(9) + STR0123 })	// Tabela de Preço [
	Aadd( __aMsgs, { ID_MSGMICRE   	, CHR(9) + STR0124 })   // Microrregião [
	Aadd( __aMsgs, { ID_MSGCMPRD   	, CHR(9) + STR0125 })	// Comprador [
	Aadd( __aMsgs, { ID_MSGBANCO   	, CHR(9) + STR0126 })	// Banco [
	Aadd( __aMsgs, { ID_MSGPORIG   	, CHR(9) + STR0127 })   // País Origem [
	Aadd( __aMsgs, { ID_MSGSTIMP   	, CHR(9) + STR0128 })	// Situação Importação [
	Aadd( __aMsgs, { ID_MSGTPHRS   	, STR0134 })			// Tipo Horas [
	Aadd( __aMsgs, { ID_MSGSECAO   	, STR0135 })			// Seção [
	Aadd( __aMsgs, { ID_MSGEVENT   	, STR0136 })			// Evento [
	Aadd( __aMsgs, { ID_MSGTPSLD   	, CHR(9) + STR0141 })   // Tipo Saldo [
	Aadd( __aMsgs, { ID_MSGOPORC   	, CHR(9) + STR0142 })   // Operação Orçamentária [
	Aadd( __aMsgs, { ID_MSGCLORC   	, CHR(9) + STR0143 })   // Classe Orçamentária [
	Aadd( __aMsgs, { ID_MSGCTORC   	, CHR(9) + STR0144 })   // Conta Orçamentária [
	Aadd( __aMsgs, { ID_MSGENT05   	, CHR(9) + STR0145 })   // Entidade Orçamentária 05 [
	Aadd( __aMsgs, { ID_MSGENT06   	, CHR(9) + STR0146 })   // Entidade Orçamentária 06 [
	Aadd( __aMsgs, { ID_MSGENT07   	, CHR(9) + STR0147 })   // Entidade Orçamentária 07 [
	Aadd( __aMsgs, { ID_MSGENT08   	, CHR(9) + STR0148 })   // Entidade Orçamentária 08 [
	Aadd( __aMsgs, { ID_MSGENT09   	, CHR(9) + STR0149 })   // Entidade Orçamentária 09 [
	Aadd( __aMsgs, { ID_MSGVGDES   	, STR0151 })			// Parâmetro ativo no wizard para desabilitar processamento de visões gerenciais.
	Aadd( __aMsgs, { ID_MSGSINTE   	, STR0152 })			// é SINTÉTICA(O)
	Aadd( __aMsgs, { ID_MSGOPERA   	, STR0171 })	        // "Operação ["
	Aadd( __aMsgs, { ID_MSGUNITEM  	, STR0172 })	      	// "Unidade de Medida ["  
	Aadd( __aMsgs, { ID_MSGROTA   	, CHR(9) + STR0173 })	// "Rota:   
	Aadd( __aMsgs, { ID_MSGTIPTRA   , CHR(9) + STR0174 })	// Tipo de Transporte [	
	Aadd( __aMsgs, { ID_MSGTIPPEN   , CHR(9) + STR0175 })	// Tipo de Pendência [		
	Aadd( __aMsgs, { ID_MSGVEICLO   , CHR(9) + STR0176 })	// Veículo [  
	Aadd( __aMsgs, { ID_MSGREGTRA   , CHR(9) + STR0177 })	// Região de Transporte de Origem [		
	Aadd( __aMsgs, { ID_MSGSERTRA   , CHR(9) + STR0178 })	// Serviço de Transporte [	   
	Aadd( __aMsgs, { ID_MSGSEROPE   , CHR(9) + STR0179 })	// Serviço Operacional [	
	Aadd( __aMsgs, { ID_MSGTAREFA   , CHR(9) + STR0180 })	// Tarefa [     
	Aadd( __aMsgs, { ID_MSGATIVID   , CHR(9) + STR0181 })	// Atividade [ 
	Aadd( __aMsgs, { ID_MSGTIPOPE   , CHR(9) + STR0182 })	// Tipo Operação [ 
	Aadd( __aMsgs, { ID_MSGVIAGEM   , CHR(9) + STR0183 })	// Viagem [  
	Aadd( __aMsgs, { ID_MSGTIPOCO   , CHR(9) + STR0184 })	// Tipo de Ocorrência [   
	Aadd( __aMsgs, { ID_MSGFILORI   , CHR(9) + STR0185 })	// Filial de Origem [   
	Aadd( __aMsgs, { ID_MSGSTAENT   , CHR(9) + STR0186 })	// Status de EntregaStatus de Entrega [ 
	Aadd( __aMsgs, { ID_MSGTIPDOC   , CHR(9) + STR0187 })	// Tipo de Documento de Transporte [    
	Aadd( __aMsgs, { ID_MSGREGTDE   , CHR(9) + STR0188 })	// Região Transporte Destino [  
	Aadd( __aMsgs, { ID_MSGCLIREM   , CHR(9) + STR0189 })	// Cliente Remetente [   
	Aadd( __aMsgs, { ID_MSGCLIDES   , CHR(9) + STR0190 })	// Cliente Destinatário [   
	Aadd( __aMsgs, { ID_MSGCLIDEV   , CHR(9) + STR0191 })	// Cliente Devedor [ 
	Aadd( __aMsgs, { ID_MSGFILATV   , CHR(9) + STR0192 })	// Filial de Atividade [ 
	Aadd( __aMsgs, { ID_MSGFILBAS   , CHR(9) + STR0193 })	// Filias Base [   
	Aadd( __aMsgs, { ID_MSGATENDE   , CHR(9) + STR0200 })	// Atendente [    
	Aadd( __aMsgs, { ID_MSGPOSTO    , CHR(9) + STR0202 })	// Posto [   
	Aadd( __aMsgs, { ID_MSGCONTR    , CHR(9) + STR0203 })	// Contrato [      
	Aadd( __aMsgs, { ID_MSGTPCON    , CHR(9) + STR0204 })	// Tipo de Contrato [      
	Aadd( __aMsgs, { ID_MSGMIDIA	, CHR(9) + STR0217 })	// Mídia [    
	Aadd( __aMsgs, { ID_MSGOPVEND   , STR0208 })			// Oportunidade de Venda [
	Aadd( __aMsgs, { ID_MSGPRVEND   , STR0209 })			// Processo de Venda [
	Aadd( __aMsgs, { ID_MSGUNICOM   , STR0210 })			// Unidade Comercial [
	Aadd( __aMsgs, { ID_MSGEQUVEN   , STR0211 })			// Equipe de Venda [
	Aadd( __aMsgs, { ID_MSGUSUARI   , STR0212 })			// Usuário [
	Aadd( __aMsgs, { ID_MSGAREA	    , STR0213 })			// Área [
	Aadd( __aMsgs, { ID_MSPROSPEC   , STR0214 })			// Prospect [
        
EndIf

Return __aMsgs

// --------------------------------------------------
/*/{Protheus.doc} GetMsg
Função que retorna a descrições das dimensões ou informações
reelevantes ao processo.

@protected
@author  BI TEAM
@version P12
@since   19/08/2011
@param xMsg			Código da dimensão ou número da mensagem a ser apresentada.
@param lClean		Define se será apresentado apenas o texto
@return cMessage	Texto a ser apresentado.
/*/
// -------------------------------------------------
function GetMsg( xMsg, lClean )      
	Local nAt 			:= 0
	Local nMsg			:= 0
	Local cMessage 	:= "BIXERROR - " + STR0170 // Mensagem não encontrada!!!
	
	Default lClean := .F.
	
	nMsg := nBIVal(xMsg)
	If nMsg > 0	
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
	Else
		cMessage := BIXDescrEnt( xMsg )
	EndIf
Return cMessage
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogMsgRej
Função descontinuada

@protected
@author  BI TEAM
@version P12
@since   19/08/2011
/*/
//-------------------------------------------------------------------
Static Function BIXLogMsgRej(cNomeExt,cLog)
//função descontinuada
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCriaArq
Função descontinuada

@protected
@author  BI TEAM
@version P12
@since   19/08/2011
/*/
//-------------------------------------------------------------------
Static Function BIXCriaArq(cNomeExt)
//função descontinuada
Return