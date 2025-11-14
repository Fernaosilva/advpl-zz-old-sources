#include 'protheus.ch'
#include 'topconn.ch'
#include 'protheus.ch'
#include 'topconn.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSCTP01 
Busca dinamica da conta, conforme configuracao flexivel o arquivo BBH para contabilizar custo da guia.

Inicializa Parametros:                                            
MV_PLCT01 --> Classes de Procedimentos para Consultas            
MV_PLCT04 --> Codigo do RDA para o SUS                           
MV_PLCT06 --> Codigo de Consultas							    
MV_PLCT11 --> Classes de Procedimentos para HM                   
MV_PLCT12 --> Locais para Digitação de Guias de Intercâmbio      
MV_PLCT14 --> Codigo do Tipo de Prestador existente p/Operadoras.
Tabela padrao BR8- CAMPO BR8_CLASSE

@author  PLS TEAM
@version P12
@since   02.12.16
/*/
//-------------------------------------------------------------------
function PLSCTP01(lLog,cAliasCab,cTipCta,cChaCT5,cTipDC)
local aArea		:= getArea()
local aAreaCT5	:= CT5->(getArea())
local aAreaBD6	:= BD6->(getArea())
local aAreaBD7	:= BD7->(getArea())
local aAreaBD5	:= BD5->(getArea())
local cCtpl04 	:= GetNewPar('MV_PLCT04','SUS')
local cCtpl12 	:= GetNewPar('MV_PLCT12','0004')
local cCtpl14 	:= GetNewPar('MV_PLCT14','OPE')
local lUnimed 	:= GetNewPar('MV_PLSUNI','0') == '1'
local cGruOpe 	:= space(2)
local cRet		:= '' 
local cBusca	:= '' 
local cPatroc	:= '' 
local cTipoBG9	:= ''
local cBi3ModPag:= ''
local cBi3ApoSrg:= ''
local cBi3TipCon:= ''
local cBi3Tipo 	:= ''
local cBi3CodSeg:= ''
local cLog 		:= ''
local cLog1 	:= ''
local cPlano 	:= ''
local cBi3TpBen := ''
local lAchou	:= .f.
local cCodPad 	:= BD7->BD7_CODPAD
local cCodPro 	:= BD7->BD7_CODPRO
local cBauEst   := ""
local cBauTipPre:= ""
local cBauCopCre:= ""
local cBauRecPro:= ""
local cCodPla   := Space(4)
local cOpeOri	:= ""
local cSqlTmp	:= ""
local cCodRda 	:= ""                         
local cCompbus	:= ""   
local aRetPe    := {}              
local nInd 		:= 1
local cChvBen 	:= ""

default lLog		:= .F.
default cAliasCab  	:= 'BD5'
default cChaCT5	   	:= '' 
default cTipDC	   	:= 'D' 
default cTipCta 	:= "P"

BFA->(dbSetOrder(2)) //BFA_FILIAL+BFA_CODPSA+BFA_GRUGEN+BFA_CODIGO
BF0->(dbSetOrder(1)) //BF0_FILIAL+BF0_GRUGEN+BF0_CODIGO
BBH->(dbSetOrder(1)) //BBH_FILIAL+BBH_TPBENE+BBH_TPUNIM+BBH_TPPRES+BBH_MODCOB+BBH_TPATO+BBH_REGPLN+BBH_TPPLN+BBH_PATROC+BBH_SEGMEN+BBH_CODPRO+BBH_GRUOPE
CT5->(dbSetOrder(1)) //CT5_FILIAL+CT5_LANPAD+CT5_SEQUEN
BA1->(dbSetOrder(2)) //BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO
BA3->(dbSetOrder(1)) //BA3_FILIAL+BA3_CODINT+BA3_CODEMP+BA3_MATRIC+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB

if funName() == 'CTBA080'
	return('1')
endIf

if IsIncallStack("PLSCTB11") .OR. cAliasCab == "BD6"

	cCodRda := BD6->BD6_CODRDA   
  	cCodPad := BD6->BD6_CODPAD
   	cCodPro := BD6->BD6_CODPRO
	cChvBen := BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO) 
	
	BD7->(dbSetOrder(1))//BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODUNM+BD7_NLANC
	BD7->(MsSeek(xFilial("BD7") + BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))   	
   	
else

	cChvBen := BD7->(BD7_OPEUSR+BD7_CODEMP+BD7_MATRIC+BD7_TIPREG) 
	cCodRda := BD7->BD7_CODRDA

endIf

BA1->(dbSeek(xFilial("BA1")+BD7->BD7_CODOPE+BD7->BD7_CODEMP+BD7->BD7_MATRIC+BD7->BD7_TIPREG))
BA3->(dbSeek(xFilial("BA3")+BD7->BD7_CODOPE+BD7->BD7_CODEMP+BD7->BD7_MATRIC))

do case
	case cTipCta == "P"
		//custo total
		cCampoCtb := "BBH->BBH_CONTA"
	case cTipCta == "G"
		//Glosa
		cCampoCtb := "BBH->BBH_CGLOSA"
	case cTipCta == "R"       
		//Reembolso
		cCampoCtb := "BBH->BBH_CREEMB"
	case cTipCta == "CC"
		//Copart - Conta credito
		cCampoCtb := "BBH->BBH_CCOCRD"
	case cTipCta == "CD"       
		//Copart - Conta debito
		cCampoCtb := "BBH->BBH_CCODEB"
	case cTipCta == "GR"       
		//Reembolso
		cCampoCtb := "BBH->BBH_CGLREE"
endcase

//POSICIONAR PRODUTO - BUSCAR BI3           		
if Empty(BA1->BA1_CODPLA)
	cPlano	:= BA3->BA3_CODPLA+BA3->BA3_VERSAO
	cCodPla := BA3->BA3_CODPLA
	cOpeOri := BA3->BA3_CODINT
else
	cPlano	:= BA1->BA1_CODPLA+BA1->BA1_VERSAO
	cCodPla := BA1->BA1_CODPLA
	cOpeOri := BA1->BA1_OPEORI
endIf

if Select('TRBBI3') > 0
	TRBBI3->(dbCloseArea())
endIf

cSqlTmp	:= " SELECT BI3_MODPAG, BI3_APOSRG, BI3_TIPCON, BI3_TIPO, BI3_CODSEG, BI3_TPBEN "
cSqlTmp += "   FROM " + RetSqlName('BI3')
cSqlTmp	+= "  WHERE BI3_FILIAL = '" + xFilial('BI3') + "' " 
cSqlTmp	+= "    AND BI3_CODINT = '" + PLSINTPAD() 	 + "' "
csqlTmp	+= "    AND BI3_CODIGO = '" + cCodPla 		 + "' " 
csqlTmp	+= "    AND BI3_VERSAO = '" + subS(cPlano, len(cCodPla)+1 ) + "' "
cSqlTmp	+= "    AND D_E_L_E_T_ = ' ' "

cSqlTmp	:= changeQuery(cSqlTmp)

TcQuery cSqlTmp New Alias 'TRBBI3'

cBi3ModPag := TRBBI3->BI3_MODPAG
cBi3ApoSrg := TRBBI3->BI3_APOSRG
cBi3TipCon := TRBBI3->BI3_TIPCON
cBi3Tipo   := TRBBI3->BI3_TIPO
cBi3CodSeg := TRBBI3->BI3_CODSEG
cBi3TpBen  := TRBBI3->BI3_TPBEN

TRBBI3->(dbCloseArea())


//TIPO DO BENEFICIARIO                                                    
//Verifica conteudo do campo BG9_XTPBEN ( Char(1) ), especifico que indica
//o tipo de beneficiario do contrato. As opcoes sao:                      
//1 - BE - Beneficiario Exposto                                           
//2 - ENB - Exposto Nao Beneficiario                                      
//3 - BNE - Beneficiario Nao Exposto                                      
//4 - PS - Prestacao de Servicos
                                          
cBusca	:= cBi3TpBen //BI3->BI3_TPBEN			

//TIPO DO SERVICO 													   
//Este campo analisa condicoes para classificar o tipo de servico,    
//conforme descrito no PLSXFUN.PRW, função PlTpServ( ).               
if ( BD6->(fieldPos('BD6_TPEVCT')) > 0 .and. !empty(BD6->BD6_TPEVCT) )
	cBusca += BD6->BD6_TPEVCT
else
	cBusca := PlTpServ(@cBusca,cCodPad,cCodPro,cChvBen)
endIf	

//REDE DE ATENDIMENTO  -   BUSCAR DO BAU           
if Select('TRBBAU') > 0
	TRBBAU->(dbCloseArea())
endIf

cSqlTmp := "SELECT BAU_EST, BAU_TIPPRE, BAU_COPCRE, BAU_RECPRO " 
cSqlTmp += "  FROM " + retSqlName('BAU')
cSqlTmp += " WHERE BAU_FILIAL = '" + xFilial('BAU') + "' " 
cSqlTmp	+= "   AND BAU_CODIGO = '" + cCodRDA + "' "
cSqlTmp	+= "   AND D_E_L_E_T_ = ' ' "

TcQuery cSqlTmp New Alias 'TRBBAU'

cBauEst		:= TRBBAU->BAU_EST
cBauTipPre	:= TRBBAU->BAU_TIPPRE
cBauCopCre	:= TRBBAU->BAU_COPCRE
cBauRecPro	:= TRBBAU->BAU_RECPRO

TRBBAU->(dbCloseArea())

//TIPO DE PRESTADOR                                                          						
//Analisa o vinculo do prestador com a cooperativa e a classe do procedimento						
//executado. As opcoes sao:                                                  						
//0 - Nulo --> Para atendimento pelo SUS ou Exterior                         						
//1 - Proprio/Assalariado --> Para Funcionarios em atendimento a consultas   						
//2 - Cooperados --> Para Cooperados em atendimento a consultas              						
//3 - Nao Cooperados --> Para Nao Cooperados, qualquer atendimento           						
//4 - Rede Propria --> Para Cooperados, qualquer atendimento exceto consultas						
//5 - Rede Conveniada --> Para Credenciados, todos atendimentos 								 	
//6 - Intecambio --> Atendimento em Intercambio                              						
do case

	// Credenciados e não é recurso próprio
	case cBauCopCre $ '2' .and. cBauRecPro $ '0'
		cBusca	+= '5'

	// Intercambio
	case cBauTipPre $ cCtpl14
		cBusca	+= '6'

	// Nao Cooperados - Todas as classes...
	case cBauCopCre $ '4'
		cBusca	+= '3'

	// SUS e Exterior
	case AllTrim(BAU->BAU_CODIGO) $ cCtpl04 .or. cBauEst == 'EX'
		cBusca	+= '0'

	// Se Funcionarios ou Cooperados e Consultas
	case cBauCopCre $ '1/3' .and. PLSISCON(cCodPad,cCodPro)
		cBusca	+= Iif(cBauCopCre $ '3', '1', '2' ) 
		
	// Se Funcionarios ou Cooperados e Exames/Demais despesas
	case cBauCopCre $ '1/3'  .or. ( cBauCopCre $ '2' .and. cBauRecPro $ '1' ) 
		cBusca	+= '4'
		
	// Outras opcoes
	OtherWise
		cBusca	+= ' '
		
endcase

//MODALIDADE DE COBRANCA                                      
//Verifica se a modalidade eh Pre-Pagamento, senao classifica 
//direto em demais modalidades.                               
//1 - Pre-Pagamento                                           
//2 - Demais Modalidades                                      
cBusca	+= Iif( AllTrim(cBi3ModPag) $'1', '1', '2' )

//TIPO DE ATO                                                          
//Analisa os tipos de atos conforme o tipo de vinculo com a operadora. 
//Em definicao com a Minou (Tubarao) em 09/02/06, fica estabelecido    
//os seguintes criterios para classificacao contabil dos tipos de atos:
//1 - Ato Cooperativo Principal --> Quando a RDA for um Cooperado      
//ou um Funcionario.                                                   
//0 - Ato Cooperativo Auxiliar --> Quando a RDA for um Credenciado.    
//2 - Ato Nao Cooperativo --> Quando a RDA for Nao Cooperado.          
//                                                                     
//ATENCAO: EM CASOS DE INTERCAMBIO, SERA MANTIDO O TIPO DE ATO PROVE-  
//NIENTE DO ARQUIVO DE INTERCAMBIO INFORMADO NA OPERADORA ORIGEM VIA   
//PTU A500, GRAVADO NO CAMPO BD6_CODATO.                               
//                                                                     
//   ** VALIDAR ESTA REGRA COM A OPERADORA QUE FOR IMPLANTAR **        
//                                                                     
//04/09/12- Padronização do tipo de ato conforme o restante do produto.
//                                                                     
do case

	// Se não for cooperativas (Unimeds) classifica como Ato Nao Cooperativo
	case !lUnimed
		cBusca	+= '2'	

	// Intercambio digitado manualmente
	case cBauTipPre $ cCtpl14 .and. BD6->BD6_CODLDP $ cCtpl12
		do case
			case cBauCopCre $ '1,3'
				cBusca	+= '1'
			case cBauCopCre $ '2'
				cBusca	+= '0'
			case cBauCopCre $ '4'
				cBusca	+= '2'
			OtherWise
				cBusca	+= ' '
		endcase
		
	// Intercambio
	case cBauTipPre $ cCtpl14
		
		//Inclusão de ponto de entrada para definição específica de 
		//tratamento a tipo de ato. Envia variável cBusca e espera  
		//retorno desta, classificando o tipo de ato, que pode ser: 
		//1 - Ato Cooperativo Principal                             
		//0 - Ato Cooperativo Auxiliar                              
		//2 - Ato Não Cooperativo		                                 
		if  Empty(BD6->BD6_CODATO) .and. ExistBlock("PLSCTP20")
			cBusca := ExecBlock("PLSCTP20",.F.,.F., {cBusca} )
		else
			// Necessário conversão do preenchimento do BD6_CODATO: 1=Ato Cooperativo Principal;2=Ato Cooperativo Acessorio;3=Ato Nao Cooperativo
			cBusca += Iif(BD6->BD6_CODATO == '2', '0', Iif(BD6->BD6_CODATO == '3', '2', BD6->BD6_CODATO) )
		endIf
	
	// Cooperados e funcionarios OU Credenciados e Recursos Próprios
	case cBauCopCre $ '1,3' .or. ( cBauCopCre $ '2' .and. cBauRecPro $ '1' )
		cBusca	+= '1'
	
	// Credenciados
	case cBauCopCre $ '2'
		cBusca	+= '0'
	
	// Nao Cooperados
	case cBauCopCre $ '4'
		cBusca	+= '2'
	
	// Opcoes nao previstas
	OtherWise
		cBusca	+= ' '
endcase

//PLANO REGULAMENTADO                                   
//Analisa se o plano do usuario e regulamentado. Opcoes:
//0 - Nao                                               
//1 - Sim                                               
cBusca	+= Iif( cBi3ApoSrg == '1', '1', '0' )

//TIPO DE PLANO / CONTRATO                                     
//Analisa o tipo de plano / contrato do usuario. As opcoes sao:
//1 - Individual / Familiar                                    
//2 - Coletivo Empresarial                                     
//3 - Coletivo por Adesáo                                      

//BI3_TIPO => 1=Pessoa Fisica;2=Pessoa Juridica;3=Ambas | 1 - Individual / Familiar
if cBi3Tipo == "1"	
	cBusca	+= "1"	
else

	if Select('TRBBII') > 0
		TRBBII->(dbCloseArea())
	endIf
	
	cSqlTmp := " SELECT BII_TIPPLA "
	cSqlTmp += "   FROM " + retSqlName('BII')
	cSqlTmp += "  WHERE BII_FILIAL = '" + xFilial('BII') + "' "
	cSqlTmp	+= "    AND BII_CODIGO = '" + cBi3TipCon + "' "
	cSqlTmp	+= "    AND D_E_L_E_T_ = ' ' "
	
    cSqlTmp	:= ChangeQuery(cSqlTmp)
    
	TcQuery cSqlTmp New Alias 'TRBBII'
	
	// 1=Individual/familiar;2=Coletivo Empresarial;3=Coletivo Adesao
	cBusca	+= TRBBII->BII_TIPPLA		

	TRBBII->(dbCloseArea())
endIf

cPatroc	:= BQC->BQC_PATROC
cTipoBG9:= BG9->BG9_TIPO

//PATROCINIO                                              
//Analisa se o plano tem patrocinio ou nao. As opcoes sao:
//0 - Sem patrocinio                                      
//1 - Com patrocinio                                      
//Plano tipo Ambos e contrato Pessoa Fisica ou produto Individual/Familiar nunca tera patrocinio
if ( cBi3Tipo == "3" .and. cTipoBG9 == "1" ) .or. cBi3Tipo == '1'
	cBusca	+= "0"
else
	// Plano coletivo, forca que o campo esteja preenchido ou retorna sem patrocinio
	cBusca	+= Iif( cPatroc == '1', '1', '0' )
endIf

//SEGMENTACAO                                                
//Segue a segmentacao conforme o cadastro no proprio produto.
cBusca	+= cBi3CodSeg

//Tratamento ao Grupo de Operadoras.
//Valido somente para Tipo de Beneficiario igual a
//Exposto Nao Beneficiario (2) ou Prestacao de Servicos (4).
//RC - 06/08/07

dbSelectArea('BBH')

lAchou	 := .F.
lRetNick := .F.

//Ponto de entrada para complementar a busca
if existBlock("PCTP01COM")

	aRetPE := execBlock("PCTP01COM",.F.,.F.)
	
	if valtype(aRetPE) == "A"
		
		cCompbus := aRetPE[1]
		nInd     := aRetPE[2]
		
		BBH->(dbSetOrder(nInd))
		
	endIf
	
endIf

if !cBi3TpBen $ '2/4'
	cOpeOri := PLSINTPAD()
endIf

if Select('TRBBA0') > 0
	TRBBA0->(dbCloseArea())
endIf

cSqlTmp := " SELECT BA0_GRUOPE "
cSqlTmp	+= "   FROM " + retSqlName('BA0') 
cSqlTmp	+= "  WHERE BA0_FILIAL = '" + xFilial('BA0') 	+ "' "
cSqlTmp	+= "    AND BA0_CODIDE = '" + subs(cOpeOri,1,1)	+ "' "
cSqlTmp	+= "    AND BA0_CODINT = '" + subs(cOpeOri,2,3)	+ "' " 
cSqlTmp	+= "    AND D_E_L_E_T_ = ' ' "

cSqlTmp	:= changeQuery(cSqlTmp)

TcQuery cSqlTmp New Alias 'TRBBA0'

cGruOpe	:= TRBBA0->BA0_GRUOPE

TRBBA0->(dbCloseArea())
	
//Procura combinacao com Grupo de Operadora
if BBH->(dbSeek(xFilial('BBH')+cBusca+cCodPla+cGruOpe+cCompbus, .F.))

	cRet    := if(Empty(&(cCampoCtb)), 'C->'+cBusca, &(cCampoCtb))
	lAchou  := .T.
	
else

	if BBH->(dbSeek(xFilial('BBH')+cBusca+Space(4)+cGruOpe+cCompbus, .F.))
		cRet    := if(Empty(&(cCampoCtb)), 'C->'+cBusca, &(cCampoCtb))
		lAchou  := .T.
	endIf
	
endIf


//Se não achou, procura combinacao sem Grupo de Operadora
if !lAchou

	if BBH->(dbSeek(xFilial('BBH')+cBusca+cCodPla+space(2)+cCompbus, .F.))
	
		cRet := Iif(Empty(&(cCampoCtb)), 'C->'+cBusca+cCodPla, &(cCampoCtb))
		
	elseIf BBH->(dbSeek(xFilial('BBH')+cBusca+Space(6)+cCompbus, .F.))
	
		cRet := Iif(Empty(&(cCampoCtb)), 'C->'+cBusca, &(cCampoCtb))
		
	//BUSCA SEM SEGMENTAÇÃO	
	elseIf BBH->(dbSeek(xFilial('BBH')+Substr(cBusca,1,9)+Space(9)+cCompbus, .F.)) 
	
		cRet := Iif(Empty(&(cCampoCtb)), 'C->'+Substr(cBusca,1,9), &(cCampoCtb))
		
	else
	
		if ' ' $ cBusca
			cRet := 'L->'+cBusca+cCodPla
		else
			cRet := 'N->'+cBusca+cCodPla
		endIf
		
	endIf
	
endIf

//Solicitado em 29/03/06 incluir verificacao quanto ao campo BQC_CONTAC,
//se este estiver preenchido, considera a conta nele cadastrada, caso   
//contrario sera feita a busca nas combinaçoes. Roger Cangianeli.       
//Modificado posicao para gravar log quando retornar conta do contrato, 
//conforme solicitacao da Minou em 07/08/06. Roger C.                   
//Mantido nesta posicao devido aos dados do log. 07/08/07. Roger C.     
//Pessoa Juridica com conta cadastrada
if BG9->BG9_TIPO == "2" .and. !empty(BQC->BQC_CONTAC)		
	cRet := BQC->BQC_CONTAC
endIf

// Grava em memoria o procedimento     
if IsInCallStack("PLSCTB11")
	cProc	:= BD6->BD6_CODPAD+'/'+BD6->BD6_CODPRO
else	
	cProc	:= BD7->BD7_CODPAD+'/'+BD7->BD7_CODPRO
endIf

// Aciona gravacao de Log 
if ISINCALLSTACK('PLSCTB11')

	cLog := 'Chave:'+cBusca+cCodPla+cGruOpe+cCompbus+'|Conta:'+cRet+'|Imp:'+BD6->BD6_NUMIMP+'|LDP:'+BD6->BD6_CODLDP+'|PEG:'+BD6->BD6_CODPEG+'|Guia:'+BD6->BD6_NUMERO+"|Proc:"+cProc+"|Proc.Contab:"+cCodPro+"|Comp:"+BD6->BD6_MESPAG+"/"+BD6->BD6_ANOPAG
	
else

	if cAliasCab == 'BD5'
	
		cLog := 'Chave:'+cBusca+cCodPla+cGruOpe+cCompbus+'|Conta:'+cRet+'|Imp:'+BD5->BD5_NUMIMP+'|LDP:'+BD5->BD5_CODLDP+'|PEG:'+BD5->BD5_CODPEG+'|Guia:'+BD5->BD5_NUMERO+"|Proc:"+cProc+"|Proc.Contab:"+cCodPro+"|Comp:"+BD5->BD5_MESPAG+"/"+BD5->BD5_ANOPAG
		
	elseIf cAliasCab == 'BD7'
	
		cLog := 'Chave:'+cBusca+cCodPla+cGruOpe+cCompbus+'|Conta:'+cRet+'|Imp:'+BD7->BD7_NUMIMP+'|LDP:'+BD7->BD7_CODLDP+'|PEG:'+BD7->BD7_CODPEG+'|Guia:'+BD7->BD7_NUMERO+"|Proc:"+cProc+"|Proc.Contab:"+cCodPro+"|Comp:"+BD7->BD7_MESPAG+"/"+BD7->BD7_ANOPAG
		
	elseIf cAliasCab == 'BE4'
	
		cLog := 'Chave:'+cBusca+cCodPla+cGruOpe+cCompbus+'|Conta:'+cRet+'|Int:'+BE4->BE4_NUMINT+'|LDP:'+BE4->BE4_CODLDP+'|PEG:'+BE4->BE4_CODPEG+'|Guia:'+BE4->BE4_NUMERO+"|Proc:"+cProc+"|Proc.Contab:"+cCodPro+"|Comp:"+BE4->BE4_MESPAG+"/"+BE4->BE4_ANOPAG
		
	endIf
	
endIf

// Adicao dos campos Valor, Codigo Novo e Antigo do Usuario, Plano, Grupo Empresa, Contrato e Subcontrato
// conforme solicitacao de Minou em 27/03/06 - Roger / Raquel
// Adicao da cod da natureza que esta na posicao 2 da variavel Cbusca a pedido da minou em 15/06
if !CT5->(CT5_LANPAD+CT5_SEQUEN) == cChaCT5 .and. !empty(cChaCT5)

	CT5->(MsSeek(xFilial("CT5")+cChaCT5))
	 
endIf

if !Empty(cChaCT5) .and. CT5->(Found())

	cCT5Vlr := CT5->CT5_VLR01
	
else

	cCT5Vlr := 'BD7->BD7_VLRPAG'
	
endIf
 
cLog1	:= '|Valor:|' 			+ stuff( StrZero(&cCT5Vlr,14,2), AT('.',StrZero(&cCT5Vlr,14,2)), 1, ',' )
cLog1	+= '|Matric:' 			+ BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)
cLog1	+= '|MatAnt:' 			+ BA1->BA1_MATANT
cLog1	+= '|Cod.Plano:' 		+ BI3->BI3_CODIGO+'/'+BI3->BI3_VERSAO
cLog1	+= '|Cod.RDA:' 	 		+ cCodRDA
cLog1	+= '|Centro de Custo:' 	+ iif(BA3->BA3_TIPOUS=="1",BI3->BI3_CC,(Iif(EMPTY(BT6->BT6_CC),BI3->BI3_CC,BT6->BT6_CC)))
cLog1	+= '|Cod.Grupo Ct:'    	+ SUBSTRING(cBusca,2,2)

//Pessoa Fisica
if BG9->BG9_TIPO == "1" 

	cLog1	+= '|Grp.Fis:' + BG9->BG9_CODIGO

else

	cLog1	+= '|Grp.Emp:' + BG9->BG9_CODIGO+'|Contr:'+BT5->BT5_NUMCON+'/'+BT5->BT5_VERSAO
	cLog1	+= '|Subcont:' + BQC->BQC_SUBCON+'/'+BQC->BQC_VERSUB

endIf

if Subs(cRet,1,1) $ 'CLN'

	if Subs(cRet,1,1) $ 'C'
		cLog1	+= '|Falta Conta para Combinacao'
	elseIf Subs(cRet,1,1) $ 'N'
		cLog1	+= '|Falta Combinacao'
	else
		cLog1	+= '|Combinacao Invalida'
	endIf
	
	// Grava log de registro com problema
	PlGrvLog(cLog+cLog1,Iif(cTipDC=="C","CRD/EVT","DEB/EVT") )
	
elseIf lLog

	// Grava registro ok
	PlGrvLgB(cLog+cLog1,Iif(cTipDC=="C","CRD/EVT","DEB/EVT") )
	
endIf

CT5->(restArea(aAreaCT5))
BD5->(restArea(aAreaBD5))
BD6->(restArea(aAreaBD6))
BD7->(restArea(aAreaBD7))
restArea(aArea)

Return(cRet)
