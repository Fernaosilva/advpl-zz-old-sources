#INCLUDE "plsxaut.ch"
#include "PROTHEUS.CH"
#include "PLSMCCR.CH"
#include "PLSMGER.CH"
#include "TOPCONN.CH"

STATIC __aNiveis
STATIC __bRetErr  := { |cNivCri,cChaveAut| {.F.,aCodCri,cNivCri,cChaveAut} }
STATIC __bRetAut  := { |cAutoriza,cNivAut,cChaveAux| {.T.,cAutoriza,cNivAut,cChaveAux} }
STATIC __bErrXML  := { |aCodCri| cNvCriXML := PL973PATH(aCodCri)}
STATIC aCodCri    := {}
STATIC nItensBrw  := 0

#define __aCdCri049 {"020",STR0161}//"O valor contratato e diferente do valor informado/apresentado."
#define __aCdCri096 {"060",STR0056}//"Operadora do usuario bloqueada para atendimento em intercambio."
#define __aCdCri098 {"062",STR0057}//"Procedimento não existente na liberação de origem."
#define __aCdCri099 {"063",STR0133}//"Participacao de servico informada invalida."
#define __aCdCri100 {"064",STR0058}//"Credenciado bloqueado no subcontrato do usuario."
#define __aCdCri101 {"065",STR0059}//"Credenciado bloqueado no produto do usuario."
#define __aCdCri104 {"705",STR0060}//"Rede de atendimento de Alto Custo"
#define __aCdCri122 {"069",STR0063}//"Quantidade de diarias pre-autorizadas diferente da quantidade de diarias contidas na guia."
#define __aCdCri123 {"070",STR0064}//"Codigo de diaria contido na guia nao localizado na autorizacao de origem."
#define __aCdCri124 {"071",STR0065}//"Dente/Regiao nao autorizado(a) a ser selecionado(a) para este procedimento."}
#define __aCdCri125 {"072",STR0061}//"Localidade não é permitida para este usuário"
#define __aCdCri126 {"552",STR0066}//"Tipo de Admissão Inválida"
#define __aCdCri127 {"553",STR0067}//"Tipo de Contrato Inválido"
#define __aCdCri128 {"554",STR0068}//"Tipo de Atendimento Inválido"
#define __aCdCri135 {"073",STR0064}//"Não foram selecionadas todas as faces necessárias para o dente "
#define __aCdCri136 {"074",STR0070}//"Não é permitido Selecionar faces não autorizadas para o dente "
#define __aCdCri137 {"075",STR0071}//"Não há seleção válida para este procedimento. "
#define __aCdCri138 {"076",STR0069}//"Não foram selecionadas todas as faces necessárias para o dente "
#define __aCdCri139 {"077",STR0074}//"Quantidade solicitada nao permitida devido ao grupo de quantidade cadastrado."
#define __aCdCri140 {"078",STR0119}//"Quantidade maior/menor que o limite permitido na parametrização na tabela padrão."
#define __aCdCri141 {"079",STR0120}//"Item da liberação não solicitado"
#define __aCdCri144 {"082",STR0121}//"Item da liberação já executado"
#define __aCdCri145 {"083",STR0122}//"Item com quantidade maior que a solicitada"
#define __aCdCri146 {"084",STR0123}//"Resumo de internação sem previa Solicitação"
#define __aCdCri152 {"560",STR0167}//"Para a solicitação referente a esta internacao ja consta data de alta"
#define __aCdCri153 {"561",STR0168}//"Incompatibilidade de informação entre tipo de faturamento e data de alta"
#define __aCdCri154 {"562",STR0126}//"Honorário prestador não importado"
#define __aCdCri155 {"563",STR0127}//"Equipe informada no resumo de internação para guia com honorário prestador"
#define __aCdCri160 {"089",STR0088}//"Tipo de procedimento invalido para o procedimento informado"
#define __aCdCri161 {"090",STR0089}//"Procedimento com periodicidade em relação à outro procedimento já realizado."
#define __aCdCri162 {"564",STR0103}//"Quantidade de procedimentos maior que a quantidade restante autorizada"
#define __aCdCri163 {"091",STR0128}//"Solicitação (Resumo/Honorario) não encontrada para este usuário."
#define __aCdCri164 {"092",STR0129}//"Item da internação não encontrado na importação do Resumo de internação"
#define __aCdCri167 {"095",STR0130}//"Resumo de Internação - Rede de Atendimento não informada"
#define __aCdCri168 {"096",STR0169}//"Profissional de Saúde não informado"
#define __aCdCri170 {"565",STR0132}//"Nota não encontrada na base de dados"
#define __aCdCri174 {"09A",STR0135}//"Participação já informada para este item"
#define __aCdCri175 {"581",STR0170}//"Participacao informada nao existe para este procedimento ou o procedimento nao possui nenhum participacao cadastrada."
#define __aCdCri176 {"09C",STR0134}//"Item nao encontrado ou participação ja definida"
#define __aCdCri177 {"566",STR0139}//"Procedimento incompativel com um dos procedimentos da guia - Criticar"
#define __aCdCri178 {"567",STR0140}//"Procedimento incompativel com um dos procedimentos da guia - Auditar"
#define __aCdCri179 {"568",STR0142}//"Pre-requisito nao encontrado dentro do periodo maximo exigido."
#define __aCdCri181 {"09H",STR0141}//"Procedimento bloqueado na sub-especialidade de Rede de atendimento."
#define __aCdCri182 {"570",STR0148}//"O limite de US foi atingido."
#define __aCdCri183 {"09I",STR0147}//"Esta Guia será Glosada, pois, está duplicada."
#define __aCdCri184 {"09J",STR0157}//"Atendimento domiciliar necessita liberação atenção a saude."
#define __aCdCri185 {"09K",STR0158}//"A Rede Nao Referenciada executante é uma RDA que permite solicitar/executar"
#define __aCdCri186 {"09L","Procedimento já existente no pacote."} //exixte no PLSMCCR.CH, mas ainda assim causava erro de variavel não exixstente
#define __aCdCri187 {"573",STR0154}//"Demanda por requerimento"
#define __aCdCri190 {"569",STR0143}//"Pre-requisito nao cumpriu periodo minimo exigido."
#define __aCdCri191 {"09M",STR0159}//"Não permite Reembolso para o Usuário!"
#define __aCdCri193 {"571",STR0153}//"Procedimento incompativel com um dos procedimentos da guia - Reduzir a UCO"
#define __aCdCri194 {"574",STR0156}//"Auditoria Participativa"
#define __aCdCri195 {"09N",STR0160}//"Data de entrega fora do prazo"
#define __aCdCri197 {"09P",STR0165}//"Habilita checagem de regra para procedimentos incompatíveis!"
#define __aCdCri09Z {"09Z",STR0166}//"Guia Juridica - Esta guia não será submetida aos critérios de validação do sistema!"
#define __aCdCri204 {"0AA",STR0171} //"Quantidade de procedimentos é superior a quantidade permitida"
#define __aCdCri003 {"002",STR0172}//"Procedimento em carencia para este usuario"
#define __aCdCri09W {"09W",STR0173}//"Data da realização do evento ou da guia superior a data do sistema"
#define __aCdCri205 {"09R",STR0174}//"Codigo de procedimento enviado em Guia de Consulta, nao reconhecido como uma consulta pela operadora"
#define __aCdCri207 {"09V",STR0175}//"Paciente ja esta internado"
#define __aCdCri209 {"09T",STR0176}//"Evento generico não pode ser solicitado no Portal para atendimento de intercâmbio."
#define __aCdCri09U {"09U",STR0185}//"Guia possui cobranca de participacao nao prevista na composicao do evento"
#define __aCdCri210 {"906",STR0186}//"Matrícula intercâmbio inválida, rever cadastro beneficiário"
#define __aCdCri211 {"0A1",STR0177}//"RDA Bloqueada na data do procedimento"
#define __aCdCriRMB {"0RB",STR0178} //"Existe um reembolso já pago ao beneficiário sobre o procedimento/honorário"
#define __aCdCri214 {"0A2",STR0182}//"RDA Bloqueada nas exceções do Produto x RDA´s (Redes referenciadas para Cooperativas)."
#define __aCdCri216 {"0A3",STR0183}//"RDA não encontrada na Rede Referenciada deste Produto (Cooperaticas Médicas)."
#define __aCdCriPTS {"0TS",STR0184} //"Apenas um procedimento pode ser executado para a mesma data de execução, prestador e beneficiario."
#define __aCdCri213 {"584",STR0181} //"Procedimento fora da Data de Internação e Data de alta"}
#define __aCdCri585 {"585","Quantidade de diarias Solicitadas diferente do Configurado na Tabela Padrao"} //"Quantidade de diarias Solicitadas diferente do Configurado na Tabela Padrao"}
#define __aCdCri208 {"0TT","Valor cobrado da despesa diferente do valor negociado."} //"Quantidade de diarias Solicitadas diferente do Configurado na Tabela Padrao"}

/*/{Protheus.doc} PLSAUTP
Autorizacao de Procedimentos
@type function
@author tuliocesar
@since 20.04.00
@param cOpeUsr , caracter, Operadora Usuario
@param cMatrUsr, caracter, Matricula do Usuario
@param dData   , data    , Data Procedimento
@param cHora   , caracter, Hora Procedimento
@param cOpeRDA , caracter, Operadora RDA
@param cCodRDA , caracter, Codigo RDA
@param cCodLoc , caracter, Cod LOCAL RDA
@param cLOCAL  , caracter, LOCAL atendimento
@param cCodEsp , caracter, Codigo da Especialidade
@param cCdTbPd , caracter, Codigo Tab Padrao
@param cCodPro , caracter, Codigo Procedimento
@param nQtd    , numerico, Quantidade
@param aDadUsr , caracter, Dados do Usuario
@version 1.0
/*/
Function PLSAUTP(dData,cHora,cCdTbPd,cCodPro,nQtd,aDadUsr,nRegBD6,aDadRDA,cTipo,;
				lTratRDA,cCid,lTratUsr,cLOCALExec,lTratSolic,cOpeSol,cCodPRFSol,cAno,cMes,;
				cPadInt,cPadCon,cRegAte,lValorGC,cCodPRFExe,cProRel,nPrPrRl,cOpeExe,aValAcu,cAteRNA,;
				cGuiaOpe,cGuiaEmp,cSequen,cNumeroGuia,lRegPagAto,cTpLocExec,cFaces,lMudFase,cSenhaAut,;
				cTipPreGui,cGrpInt,aObsolet,cRdaEDI,cChavLib,cAreaAbr,aDiarGui,aDiarPre,cDente,aFaces,;
				lRecursivo,lTratExe,lTratPagRda,cTipoProc,cCodEsp,aQtdBrow,aVldGen,cCodLoc,cChavGui,;
				lReembolso,cTpProc,lRpc,cAliasCab,cRegInt,cTipAte,lNProPac,lBK6BAU,cFinAte,cGrauPa,lElegibil,;
				cGuiJur,aBD7,cEspSol,cEspExe,dDatCab,lCriDatSup,cTipGuia,cStProc,aCritCab,lVerWeb,lCid,lPtuOnline,lInter,aRetAudPTU,cTabCrit,;
		        cValorApr,aDiarGlo, lNovaLib, nQTD078, cStatItem)
	
	LOCAL nRecBAX		:= 0
	LOCAL nQtdX			:= 1
	LOCAL i:=1
	LOCAL nOrdBAX       := 0
	LOCAL nFor          := 0
	LOCAL nQtdCH       	:= 0
	LOCAL nLimCH        := 0
	LOCAL nPos          := 0
	LOCAL nI       		:= 0
	LOCAL nPos1    		:= 0
	LOCAL nPos2    		:= 0
	LOCAL nPos3			:= 0
	LOCAL nRecBAU 		:= BAU->(Recno())
	LOCAL nOrdBAU 		:= BAU->(IndexOrd())
	LOCAL nOrdBA0      	:= BA0->(IndexOrd())
	LOCAL nRecBA0      	:= BA0->(Recno())
	LOCAL nOrdBEA  		:= BEA->(IndexOrd())
	LOCAL nRecBEA  		:= BEA->(Recno())
	LOCAL nOrdBE2  		:= BE2->(IndexOrd())
	LOCAL nRecBE2  		:= BE2->(Recno())
	LOCAL nY	   		:= 1
	LOCAL nDiasCar 		:= 0
	LOCAL nP	   		:= 0
	LOCAL nA	   		:= 0
	LOCAL nOrdBA1       := 0
	LOCAL nRecBA1       := 0
	LOCAL nOrdBA3       := 0
	LOCAL nRecBA3       := 0
	LOCAL cAcePar		:= "0"
	LOCAL cOpeRDA   	:= ""
	LOCAL cCodRDA       := ""
	LOCAL cLOCAL        := ""
	LOCAL cSubEsp       := ""
	LOCAL cTrtExe    	:= ""
	LOCAL cSenhaOpe  	:= ""
	LOCAL cMatPTUONL    := ""
	LOCAL cCodTab       := ""
	LOCAL cMatOri  		:= ""
	LOCAL cTipPreRDA    := ""
	LOCAL cCodOpeRDA    := ""
	LOCAL cDesCri49		:= ""
	LOCAL cCdProCon     := ""
	LOCAL cNoSeApli		:= GetNewPar("MV_PLSNAPL","XX")
	LOCAL cOpeOri    	:= Iif(Len(aDadUsr)>=45,aDadUsr[45],"")
	LOCAL cOpeUsr 		:= Iif(Len(aDadUsr)>=37,aDadUsr[37],"")
	LOCAL cMatrUsr 		:= Iif(Len(aDadUsr)>=38,aDadUsr[38],"")
	LOCAL cMatric    	:= Iif(Len(aDadUsr)>=2,aDadUsr[2],"")
	LOCAL cViaCartao 	:= Iif(Len(aDadUsr)>=53,StrZero(aDadUsr[53],2),"")
	LOCAL cMatAnt    	:= Iif(Len(aDadUsr)>=3,AllTrim(aDadUsr[3]),"")
	LOCAL cCodPla 		:= Iif(Len(aDadUsr)>=11,aDadUsr[11],"")
	LOCAL cVersao       := Iif(Len(aDadUsr)>=12,aDadUsr[12],"")
	LOCAL cCodCon  		:= GETMV("MV_PLSCDCO")
	LOCAL cDesGenPtu    := GetNewPar("MV_PLMEDPT","")+"-"+GetNewPar("MV_PLMATPT","")+"-"+GetNewPar("MV_PLTAXPT","")+"-"+GetNewPar("MV_PLOPMPT","")
	LOCAL aRetPro 		:= {.T.}
	LOCAL aRet    		:= {.T.}
	LOCAL aRetAbr		:= {}
	LOCAL aVetTab		:= {}
	LOCAL aRetMed		:= {}
	LOCAL aRetProc      := {}
	LOCAL aValor        := {}
	LOCAL aRetAnoMes 	:= {}
	LOCAL aOldRet       := {}
	LOCAL aRdas      	:= {}
	LOCAL aRetIntOL  	:= {}
	LOCAL aCompo        := {}
	LOCAL aProdVinc     := {}
	LOCAL aAux          := {}
	LOCAL aRetOpe       := {}
	LOCAL aAuxRetPro    := {}
	LOCAL aQtd    	 	:= {}
	LOCAL aPerio   		:= {}
	LOCAL aSlvaCri 		:= {}
	LOCAL aRetPtoEnt    := {}
	LOCAL aMatric  		:= {}
	LOCAL aRetCar  		:= {}
	LOCAL aNewCri  		:= {}
	LOCAL aRetOLD		:= {}
	LOCAL aRetAux		:= {}
	LOCAL aVlrEVE       := {}
	LOCAL aVlrCON       := {}
	LOCAL lUnimeds   	:= If(AllTrim(GETNEWPAR("MV_PLSUNI","1"))=="1",.T.,.F.)
	LOCAL lUsrInt 		:= If(AllTrim(GetNewPar("MV_PLSGEIN",""))== BA1->BA1_CODEMP,.T.,.F.)
	LOCAL lConsulta  	:= PLSISCON(cCdTbPd,cCodPro)
	LOCAL lChkExec      := .F.
	LOCAL lOnline      	:= .F.
	LOCAL lAutorizado   := .F.
	LOCAL lValCob       := .T.
	LOCAL lFim     		:= .F.
	LOCAL lMatMed  		:= .F.
	LOCAL lFoundBEA 	:= .F.
	LOCAL lIntEve       := .F.
	LOCAL lRepasse 		:= .F.
	LOCAL lOpeOnline    := .F.
	LOCAL cNil	   		:= Eval( { || Iif( BR8->( IndexOrd() ) <> 1,BR8->( DbSetOrder(1) ),NIL),BR8->( MsSeek( xFilial("BR8")+cCdTbPd+cCodPro ) ) } )
	LOCAL bRest    		:= { || BEA->(DbSetOrder(nOrdBEA)),BEA->(DbGoTo(nRecBEA)),BE2->(DbSetOrder(nOrdBE2)),BE2->(DbGoTo(nRecBE2))}
	LOCAL lAudUnim      := If(AllTrim(GETNEWPAR("MV_PLSUNCR","0"))== "1",.T.,.F.) // Verifica se Valida Auditoria para usuario Intercambio UNIMED
	LOCAL cChvBE2Aux    := ""
	LOCAL j				:=0
	LOCAL lVldPrIn      := .T. //Por padrao, o sistema vai checar procedimentos incompativeis para todos os eventos, vou usar essa variavel para via PE tratar a execao, ou seja, mantem a critica ativa mas so chama o funcao no procedimento do PE
	LOCAL nLimProc      := GETNEWPAR("MV_QTDPROC",0)
	LOCAL cCritAux		:= ""
	LOCAL lVldRda 		:= .T.
	Local nCompo        	:= 0
	LOCAL nCri09U       	:= 0
	LOCAL aCri09U			:= {}
	LOCAL cTissVer		:= PLSTISSVER()//PLSRETDAD(aItens[nFor2],"TISSVER","")
	Local lCallTiss		:= ( GetRemoteType() == -1 .Or. Type("oMainWnd") == "U" )
	Local lLibera 		:= Iif(FunName() = "PLSA094A" .And. Type("M->BE1_NUMLIB") == "C" .And. !Empty(M->BE1_NUMLIB),.T.,.F.)
	Local cBA1DATCAR    := ""
	Local aClasSeri		:= {}
	Local cAliasPro		:= ""
	Local nTS			:= 0
	Local aLib          := {}
	Local cGuiPri		:= ""
	Local cGuiRef		:= ""
	Local aguiRef		:= {}
	Local nIz			:= 0
	Local lOkAnx		:= .F.
	Local aProcAnx		:= {}
	Local lPasDiret		:= .f.
	
	DEFAULT aCritCab		:= {}
	DEFAULT nPrPrRl     	:= 0
	DEFAULT nRegBD6		:= 0
	DEFAULT cPadInt     	:= ""
	DEFAULT cPadCon     	:= ""
	DEFAULT cRegAte     	:= "1"
	DEFAULT cLOCALExec  	:= "1"
	DEFAULT cAno        	:= ""
	DEFAULT cMes        := ""
	DEFAULT cCodPRFExe  := ""
	DEFAULT cProRel     := ""
	DEFAULT cGuiaOpe    := ""
	DEFAULT cGuiaEmp    := ""
	DEFAULT cSequen     := ""
	DEFAULT cNumeroGuia := ""
	DEFAULT cAteRNA     := "0" //Nao e atendimento recen nascido
	DEFAULT cTpLocExec  := ""
	DEFAULT cSenhaAut   := ""
	DEFAULT cFaces		:= ""
	DEFAULT cTipPreGui  := ""
	DEFAULT cGrpInt     := ""
	DEFAULT cRdaEDI     := ""
	DEFAULT cChavLib	:= ""
	DEFAULT cAreaAbr	:= Iif(Len(aDadUsr)>=65,aDadUsr[65],"")
	DEFAULT cDente		:= ""
	DEFAULT cTipoProc   := ""
	DEFAULT cCodEsp     := ""
	DEFAULT cCodLoc     := ""
	DEFAULT cChavGui    := ""
	DEFAULT cAliasCab	:= ""
	DEFAULT cRegInt		:= ""
	DEFAULT cTipAte		:= ""
	DEFAULT cTpProc		:= BR8->BR8_TPPROC
	DEFAULT lTratRDA    := .T.
	DEFAULT lTratUsr    := .T.
	DEFAULT lTratSolic  := .F.
	DEFAULT lValorGC    := .F.
	DEFAULT lRegPagAto  := .T.
	DEFAULT lReembolso	:= .F.
	DEFAULT lMudFase    := .F.
	DEFAULT lRecursivo	:= .F.
	DEFAULT lTratExe    := .F.
	DEFAULT lTratPagRda := .T.
	DEFAULT lNProPac	:= .F.
	DEFAULT lRpc		:= .T.
	DEFAULT cOpeExe     := PLSINTPAD()
	DEFAULT aValAcu     := {}
	DEFAULT aDiarGui	:= {}
	DEFAULT aDiarPre    := {}
	DEFAULT aDiarGlo    := {}
	DEFAULT aFaces		:= {}
	DEFAULT aQtdBrow	:= {}
	DEFAULT aDadRDA		:= {}
	DEFAULT aVldGen		:= {}
	DEFAULT lBK6BAU		:= .F.
	DEFAULT cFinAte		:= ""
	DEFAULT cGrauPa		:= ""
	DEFAULT lElegibil	:= .F.
	DEFAULT cGuiJur		:= ""
	DEFAULT aBD7		:= {}
	DEFAULT cEspSol		:= ''
	DEFAULT cEspExe		:= ''
	DEFAULT dDatCab		:= ctod('')
	DEFAULT lCriDatSup  := .T.
	DEFAULT cTipGuia	:= ""
	DEFAULT cStProc		:= "S"
	DEFAULT lVerWeb     := .F.
	DEFAULT lCid		:= .T.
	DEFAULT lPtuOnline  := .F.
	DEFAULT lInter      := .F.
	DEFAULT aRetAudPTU  := {}
	DEFAULT cTabCrit    := ""
	DEFAULT cValorApr   := ""
	DEFAULT lNovaLib    := .F.
	Default nQtd078		:= 0 //variável para ajustes na regra quantidade mínima/máxima
	DEFAULT cStatItem   := "" 
	
	aCodCri := {} //Variavel static
	
	cTipPreRDA 	:= IiF(lTratRDA,( IiF(Len(aDadRda)>=27,aDadRda[27],"" ) ),"")
	cCodOpeRDA 	:= IiF(lTratRDA,( IiF(Len(aDadRda)>=28 .And. !Empty(aDadRda[28]) ,aDadRda[28],IiF(Len(aDadRda)>14,aDadRda[14],""))),"")
	cCodRda 	:= IiF(lTratRDA,( IiF(Len(aDadRda)>=2,aDadRda[2],"" ) ),"")
	
	//retorna variável que define se todas ou apenas algumas validações devem ser verificadas na guias de atendimento do portal
	If FindFunction("PLSRETVAR")
		aLib := ACLONE(PLSRETVAR())
	EndIf
	
	// Seta variaveis se for necessario validar a rede de atendimento...
	If lTratRDA .And. Len(aDadRda) >= 15
		If Empty(cCodLoc)
			cCodLoc := aDadRda[12]
		EndIf
		If Empty(cLocal)
			cLocal := aDadRda[13]
		EndIf
		
		If Empty(cCodEsp)
			cCodEsp := aDadRda[15]
		Else
			cCodEsp := Subs(cCodEsp,1,3)
			If cCodEsp<> aDadRda[15]// CASO SEJA DIFERENTE PRECISO RECARREGAR O ADARDA POIS ELE IRA PASSAR POR VARIAS VALIDAÇÕES E CASO ESTEJA COM ESPECIALIDADE ERRADA O SISTEMA IRA APRESENTAR CRITICAS ERRADAS
				aDadRda[15]:=cCodEsp
			Endif
		Endif
		
	Endif
	
	If IsInCallStack("PLSXMUDFAS")
		aCodCri := {}
	ElseIf nQtd >= 1
		aCodCri := {}
	Else
		If ValType(nItensBrw) == "N" .OR. SUBSTR(readvar(),7,7) $ "_CODPRO" // ESSA TRATATIVA SE DÁ PARA VERIFICAR SE É UM ITEM NOVO NA GUIA OU UM JA EXISTENTE PARA QUE NÃO ACOMULE CRITICAS DE OUTROS ITENS E OU ZERA AS CRITICAS DO ITEM CORRENTE
			If nItensBrw <> Val(cSequen) .OR. SUBSTR(readvar(),7,7) $ "_CODPRO"
				nItensBrw 	:= Val(cSequen)
				aCodCri 	:= {}
			Endif
		Endif
	Endif
	
	If !lTratUsr
		aRet := {.T.,"","NTU",nil}
	Endif
	// se for atendimento ao recen nascido nao tratar rda
	If cAteRNA == "1"
		lTratRDA := .F.
		aadd(aVldGen,nil)
		aadd(aVldGen,nil)
		aadd(aVldGen,nil)
		aadd(aVldGen,nil)
		aadd(aVldGen,.T.)
	Endif
	
	lChkExec := (cOpeExe == PLSINTPAD())
	// Monta matriz de apoio __aNiveis...
	__aNiveis := PLSESPNIV(cCdTbPd)
	// PE para realizar validacoes iniciais customizadas pelo cliente
	If ExistBlock("PLVLPROAUT")
		aRetCri  := ExecBlock("PLVLPROAUT",.F.,.F.,{cCdTbPd,cCodPro,cDente,cFaces,nQtd,dData,cHora,cSequen,aDadRDA,cLOCALExec,cTpLocExec})
		If !aRetCri[1]
			Eval(bRest)
			Return(aRetCri)
		EndIf
	EndIf
	
	If (EMPTY(aLib) .OR. aLib[1][1] /*lWeb*/ .AND. !aLib[1][2]/*lAprovLib*/) .OR. (!EMPTY(aLib) .AND. !aLib[1][1]) .OR. ; 
	    (EMPTY(cStatItem) .OR. cStatItem == "0")  
		
		//Começa aqui a verificação sobre reembolso (Guia Mista)
		//-----------------------------------------
		If lMudFase
			If PLSPOSGLO(PLSINTPAD(),__aCdCriRMB[1],__aCdCriRMB[2],cLOCALExec,'1')
				if (PLSVRRCM())
					AaDd(aCodCri,{__aCdCriRMB[1],__aCdCriRMB[2],"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
					
					// Alias e caminho da critica.
					PLSCOMPCRI(aCodCri,"B44")
					
					//eval(bRest)
					Return(eval(__bRetErr,"B44",cCdTbPd + cCodPro))
				EndIf
			EndIf
		EndIf

		//Termina aqui a verificação sobre reembolso (Guia Mista)
		//Verifica se a RDA estava bloqueada na data
		If !A360CHEBLO(cCodRda,dData,.T.,TIME())
			If PLSPOSGLO(PLSINTPAD(),__aCdCri211[1],__aCdCri211[2],cLOCALExec,'1',cTpLocExec)
				AaDd(aCodCri,{__aCdCri211[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
				
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,"BAU")
				
				//eval(bRest)
				Return(eval(__bRetErr,"BAU",cCdTbPd + cCodPro))
			EndIf
		Endif
		// Verifica se o procedimento informado e existente na tabela padrao...
		aRetProc := PLSVLDPTP(cCdTbPd,cCodPro,cLOCALExec,cTpLocExec)
		If ! aRetProc[1]
			Eval(bRest)
			Return(aRetProc)
		EndIf
		// Conforme a especialidade valida parametrizacao do tipo de rede de atendimento e produto.
		If Len(aCritCab) > 0
			For nP:=1 to len(aCritCab)
				If Ascan(aCritcab[nP],{|x| x[1] == __aCdCri074[1]}) >0
					lVldRda :=.F. // ja validou no cabecalho
				Endif
				exit
			Next
			
		Endif
		// Verifica se e item generico PTU solicitado pelo Portal
		If lUnimeds .And. lVerWeb .And. cOpeOri <> PLSINTPAD() .And. Alltrim(cCodPro) $ cDesGenPtu
			If PLSPOSGLO(PLSINTPAD(),__aCdCri209[1],__aCdCri209[2],cLOCALExec,'1',cTpLocExec)
				AaDd(aCodCri,{__aCdCri209[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
				
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,"BA0")
				
				//eval(bRest)
				Return(eval(__bRetErr,"BAO",cCdTbPd + cCodPro))
			EndIf
		Endif
		// Verifica se e PTU Online pelo Portal com Matricula sem 17 caracteres
		If lUnimeds .And. lVerWeb .And. cOpeOri <> PLSINTPAD() .And. len(Alltrim(aDadUsr[3])) <> 17
			If PLSPOSGLO(PLSINTPAD(),__aCdCri210[1],__aCdCri210[2],cLOCALExec,"1",cTpLocExec,,.T.)
				AaDd(aCodCri,{__aCdCri210[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
				
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,"BA0")
				
				//eval(bRest)
				Return(eval(__bRetErr,"BAO",cCdTbPd + cCodPro))
			EndIf
		Endif
		
		If lVldRda
			aRet := PLSVLDRDA(cLOCALExec,cCdTbPd,cCodPro)
			if !aRet[1]
				AaDd(aCodCri,{__aCdCri074[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
				
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,iif(aDadUsr[24]=="1","BBI","BBK"))
				
				
				//Tratamento para informar aonde esta configurada a co-participação
				
				aCobertPro  := PLSAUTPDIR(cOpeOri,SubStr(aDadUsr[2],5,12),cCdTbPd,cCodPro,aDadUsr,dData,cHora,nil,nil,.F.,nil,nQtd,nil,nil,nil,;
											cGuiaOpe,cGuiaEmp,aDadUsr[11],aDadUsr[12],.T.,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,;
											{.F.,.F.,.F.,.F.,.T.,.T.,.T.,.F.,.F.,.F.,.F.})//rodo para pegar o nivel de cobertura, vou precisar para calcular a co participacao
				
				eval(bRest)
				return(eval(__bRetErr,iif(aDadUsr[24]=="1","BBI","BBK"),If(ValType(aCobertPro) == "A" .and.  Len(aCobertPro) > 0,aCobertPro[4],cCdTbPd + cCodPro)))
			endIf
		Endif
		// Verifica se o procedimento informado e obrigatorio informar a Cid...
		If lCid
			aRetProc := PLSVLDOCD(cCdTbPd,cCodPro,cLOCALExec,cCid,(nQtd + nQtd078),lTratSolic,lTratExe,cTpLocExec,cTipoProc,cChavGui)
			If !aRetProc[1]
				//Tratamento para informar aonde esta configurada a co-participação
				aCobertPro  := PLSAUTPDIR(cOpeOri,SubStr(aDadUsr[2],5,12),cCdTbPd,cCodPro,aDadUsr,dData,cHora,nil,nil,.F.,nil,nQtd,nil,nil,nil,;
										cGuiaOpe,cGuiaEmp,aDadUsr[11],aDadUsr[12],.T.,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,;
										{.F.,.F.,.F.,.F.,.T.,.T.,.T.,.F.,.F.,.F.,.F.})//rodo para pegar o nivel de cobertura, vou precisar para calcular a co participacao
				
				eval(bRest)
				return(eval(__bRetErr,iif(ValType(aCobertPro) == "A" .and.  Len(aCobertPro) > 0,aCobertPro[3],"BR8"),If(ValType(aCobertPro) == "A" .and.  Len(aCobertPro) > 0,aCobertPro[4],cCdTbPd + cCodPro)))
			Endif
		Else
			aRetProc := {.T.}
		EndIf
		
		//TODO rever -  cTipGuia == '02'
		// Verifica se o procedimento autorizado consta na liberacao de origem
		If ! empty(cChavLib) .and. cTipGuia == '02'
		
			If PLSPOSGLO(PLSINTPAD(),__aCdCri098[1],__aCdCri098[2],cLOCALExec,'1',cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri098[1]} )
				
				BEA->( DbSetOrder(12) ) //BEA_FILIAL+BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI+BEA_ORIMOV
				
				If ! BEA->(MsSeek( xFilial("BEA") + cChavLib ))
				
					BEA->(DbSetOrder(1)) //BEA_FILIAL+BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT+DTOS(BEA_DATPRO)+BEA_HORPRO
					BEA->(MsSeek( xFilial("BEA") + cChavLib ))
					
				Endif
				
				If BEA->(found())
					
					BE2->(DbSetOrder(6)) //BE2_FILIAL+BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT+BE2_CODPAD+BE2_CODPRO+BE2_DENREG+BE2_FADENT
					cChvBE2Aux := BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT) + cCdTbPd + allTrim(cCodPro) + space( TamSx3("BE2_CODPRO")[1] - len(allTrim(cCodPro)) )  + allTrim(cDente) + space( TamSx3("BE2_DENREG")[1] - len(allTrim(cDente)) ) + allTrim(cFaces) + space( TamSx3("BE2_FADENT")[1] - len(allTrim(cFaces)) )
					
					If !BE2->(MsSeek( xFilial("BE2") + cChvBE2Aux))
						/*
						ESTE PARAMETRO TAMBEM EH USADO NA IMPORTACAO XML e no PLSXMOV
						Exemplo:
						Se a operadora quer barrar um evento que nao esteja na pre-autorizacao ela deve
						criar o parametro MV_PLSOPMM, sem o codigo em questao.
						Por exemplo, se somente as 'Orteses e Proteses' exigirem pre-autorizacao a operadora devera
						criar o parametro MV_PLSOPMM com o conteudo "0,1,2,3,4,6,7,8,9" (sem o nro 5)
						
						cTpProc := "0" 	//Procedimento
						cTpProc := "1" 	//Material
						cTpProc := "2" 	//Medicamento
						cTpProc := "3" 	//Taxas
						cTpProc := "4" 	//Diarias
						cTpProc := "5" 	//Ortese/Protese
						cTpProc := "6" 	//Pacote
						cTpProc := "7" 	//Gases Medicinais
						cTpProc := "8" 	//Alugueis
						cTpProc := "9" 	//Outros
						*/
						
						
						If Empty(cTpProc) .or. (!Empty(cTpProc) .and. !(AllTrim(cTpProc) $ AllTrim( GetNewPar("MV_PLSOPMM","0,1,2,3,4,5,6,7,8,9"))))
							
							AaDd(aCodCri,{__aCdCri098[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
							
							// Alias e caminho da critica.
							PLSCOMPCRI(aCodCri,"BEA")
							Eval(bRest)
							Return(Eval(__bRetErr,"BEA",cCdTbPd + cCodPro))
							
						Endif
					//TODO - REVER - cTipGuia != '03'	
					ElseIf BE2->(FieldPos("BE2_SALDO")) > 0 .and. cTipGuia != '03'
						
						nSaldo := 0
						While !BE2->(Eof()) .and. xFilial("BE2")+cChvBE2Aux == BE2->(BE2_FILIAL+BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT+BE2_CODPAD+BE2_CODPRO+BE2_DENREG+BE2_FADENT)
							nSaldo += BE2->BE2_SALDO
							BE2->(DbSkip())
						Enddo
						
						If nQtd > nSaldo
						
							PLSPOSGLO(PLSINTPAD(),__aCdCri162[1],__aCdCri162[2],cLOCALExec,'1',cTpLocExec)

							aadd(aCodCri,{__aCdCri162[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
							aadd(aCodCri,{""   ,STR0030, Str(nSaldo, 6)       , "","",cCdTbPd,cCodPro}) //"Quantidade permitida para o procedimento foi excedida"
							aadd(aCodCri,{""   ,STR0033, Str(nQtd, 6)		  , "","",cCdTbPd,cCodPro}) //"Quantidade solicitada"
							aadd(aCodCri,{""   ,STR0034, Str(nQtd - nSaldo ,6), "","",cCdTbPd,cCodPro})	//"Quantidade Ultrapassada pelo usuario"
							
							// Alias e caminho da critica.
							PLSCOMPCRI(aCodCri,"BEA")
							
							Eval(bRest)
							Return( Eval(__bRetErr,"BEA",cCdTbPd + cCodPro) )
						Else
							
							If lTratExe
								aRet := PLSTratExe(cCdTbPd,cCodPro,lTratRDA,lTratUsr,lChkExec,cLOCALExec,cCodPRFExe,;
													aRetPro,aDadRda,aDadUsr,,dData,cCodEsp,cCodLoc,cOpeExe,nil,aBD7,cEspSol,cEspExe)
							Endif
							
							If lTratSolic
								aRet := PLSTratSol(cOpeSol,cCdTbPd,cCodPro,aDadRda,aDadUsr,cLOCALExec,cCodLoc,lTratSolic,@aRet,cCodPRFSol,lTratRDA,dData,cCodEsp)
							Endif
							
						EndIf
					EndIf
					
				Endif
				
			Endif
			
		Endif
		
		If nLimProc > 0
		
			If Len(aQtdBrow) >= nLimProc .and. PLSPOSGLO(PLSINTPAD(),__aCdCri204[1],__aCdCri204[2],cLOCALExec,'1',cTpLocExec)
				AaDd(aCodCri,{__aCdCri204[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
				aRet := Eval(__bRetErr,"BA0",cOpeOri)
			EndIf
			
		EndIf
		
		//verifica se tem mais participacao do que o previsto - CodPad,CodPro,Sequen,{aCompo},{Unm's}
		If lMudFase .And. nRegBD6 > 0 .And. GetNewPar("MV_PLPGPAN",.F.) .And. PLSPOSGLO(PlsIntPad(),__aCdCri09U[1],__aCdCri09U[2])
			
			BD6->(dbGoTo(nRegBD6))
			
			aAdd(aCri09U,{BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,{},{}})
			
			aCri09U[Len(aCri09U),4] := PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO,BD6->BD6_TIPGUI,.F.,.F.,"","","","","0",{})
			
			dbSelectArea("BD7")
			BD7->(dbSetOrder(2))
			BD7->(msSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_CODPAD+BD6_CODPRO)))
			
			While !BD7->(Eof()) .And. BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_CODPAD+BD7_CODPRO) == BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_CODPAD+BD6_CODPRO)
				aAdd(aCri09U[Len(aCri09U),5],{BD7->BD7_CODUNM})
				BD7->(dbSkip())
			EndDo
			
			BD7->(dbCloseArea())
			
			If Len(aCri09U) > 0
				
				For nCri09U := 1 TO Len(aCri09U)
					
					nPos    := 0
					cUnmMed := ""
					
					If Len(aCri09U[nCri09U,5]) >= Len(aCri09U[nCri09U,4])
						
						For nCompo := 1 TO Len(aCri09U[nCri09U,5])
							
							nPos := aScan(aCri09U[nCri09U,4],{|x| x[1] == aCri09U[nCri09U,5,nCompo,1]})
							If nPos == 0
								cUnmMed := aCri09U[nCri09U,5,nCompo,1]
							EndIf
							
						Next nCompo
						
						If !Empty(cUnmMed)
							aadd(aCodCri,{__aCdCri09U[1],__aCdCri09U[2],"",BCT->BCT_NIVEL,BCT->BCT_TIPO,aCri09U[nCri09U,1],aCri09U[nCri09U,2],aCri09U[nCri09U,3],cUnmMed})
							PLSCOMPCRI(aCodCri,"BD4")
						EndIf
						
					EndIf
					
				Next nCri09U
				
			EndIf
			
		EndIf
		
		//Inclusão da Critica de data de procedimento se a mesma for maior que a database
		If ( (dData > dDataBase .and. !Empty(dData)) .or. (dDatCab > dDataBase .and. !Empty(dDatCab)) ) .And. lCriDatSup
			
			If PLSPOSGLO(PLSINTPAD(),__aCdCri09W[1],__aCdCri09W[2],cLocalExec,'1',cTpLocExec)
				AaDd(aCodCri,{__aCdCri09W[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
				aRet := Eval(__bRetErr,"BA0",cOpeOri)
			Endif
			
		Endif
		
		// Se for matmed atualizo a variavel
		lMatMed := cTpProc $ '1,2'
		
		// Eventual
		lIntEve  := ( lUnimeds ) .And. ( cOpeOri <> PLSINTPAD() )
		
		// Repasse
		If Len(aDadUsr) >= 43
			lRepasse := If(AllTrim(aDadUsr[43])=='02',.T.,.F.)
		Endif
		
		// Ponto de entrada para avaliar a troca da operadora origem...
		If ExistBlock("PLSCHGOO")
			aRetPtoEnt := ExecBlock("PLSCHGOO",.F.,.F.,{cOpeOri,lIntEve})
			lIntEve := aRetPtoEnt[1]
			cOpeOri := aRetPtoEnt[2]
		EndIf
		
		// Analisar caso de usuario de outra operadora...
		If lIntEve .And. !lRepasse .And. Len(aDadUsr) > 0
		
			// Tratamento para bloqueio de atendimento de usuarios de outras operadoras |
			BA0->(DbSetOrder(1))
			If BA0->(FieldPos("BA0_BLOINO")) > 0 .And. BA0->(MsSeek(xFilial("BA0")+cOpeOri)) .And. PLSPOSGLO(PLSINTPAD(),__aCdCri096[1],__aCdCri096[2],cLOCALExec,nil,cTpLocExec) .And. BA0->BA0_BLOINO == '1'
				
				AaDd(aCodCri,{__aCdCri096[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
				
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,"BA0")
				
				BA0->(DbSetOrder(nOrdBA0))
				BA0->(DbGoTo(nRecBA0))
				
				aRet := Eval(__bRetErr,"BA0",cOpeOri)
				lFim := .T.
			
			// Usuario nao esta bloqueado
			Else
				BA0->(DbSetOrder(nOrdBA0))
				BA0->(DbGoTo(nRecBA0))
				// Antes de chacar qualquer regra verifica se for consulta o tempo de retorn
				aPerio 	:= PlRetPaPer("BR8")
				aRet 	:= PLSTratPer(cMatric,dData,cHora,cCdTbPd,cCodPro,nQtd,0,"",cLOCALExec,aDadRda,nRegBD6,cCid,lTratRda,;
									"1",aDadUsr,cFaces,aQtd,aPerio,"",cRdaEDI,cDente,aFaces,nil,nil,nil,aQtdBrow,cChavGui,nil,nil,nil,cSequen,,cEspExe)
				If !aRet[1]
					PLSINCRI(aCodCri,aRet[2])
					aRet := Eval(__bRetErr,"INT","")
					lFim := .T.
				Else
					// Tratar o executante p/ usuario d intercambio...
					If lTratExe
						
						aRet := PLSTratExe(cCdTbPd,cCodPro,lTratRDA,lTratUsr,lChkExec,cLOCALExec,cCodPRFExe,;
											aRetPro,aDadRda,aDadUsr,,dData,cCodEsp,cCodLoc,cOpeExe,,aBD7,cEspSol,cEspExe)
						
						If !aRet[1]
							PLSINCRI(aCodCri,aRet[2])
							aRet := Eval(__bRetErr,"BBM",PLSINTPAD()+cCodEsp+cCdTbPd+cCodPro)
							lFim := .T.
						EndIf
						
					EndIf
					
					// Tratar o solicitante p/ usuario d intercambio...
					If lTratSolic
						aRet := PLSTratSol(cOpeSol,cCdTbPd,cCodPro,aDadRda,aDadUsr,cLOCALExec,cCodLoc,lTratSolic,@aRet,cCodPRFSol,lTratRDA,dData,cCodEsp,cTipoProc)
						
						BA0->(DbSetOrder(1))//BA0_FILIAL+BA0_CODIDE+BA0_CODINT
						If BA0->(DbSeek(xFilial("BA0")+cOpeOri)) .And. BA0->BA0_ONLINE == "1"
							lOpeOnline := .T.
						EndIf
					EndIf
					
					// Chacar regra dos 300 chs...
					If PLSPOSGLO(PLSINTPAD(),__aCdCri069[1],__aCdCri069[2],cLOCALExec,nil,cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri069[1]} ) .And. Empty(cGuiaOpe) .and. !lMatMed .And. !lOpeOnline
						
						aRetOpe := PLSRtLimCH(cOpeOri,dData)
						nLimCH  := aRetOpe[1]
						cCodTab := aRetOpe[2]
						
						nQtdCH  := PLSRtQtdCH(cCodTab,cCdTbPd,cCodPro,PLSINTPAD(),dData,cProRel,nPrPrRl,.T.,cAno,cMes)[1]
						
						If nQTDCH > nLimCH
							
							AaDd(aCodCri,{__aCdCri069[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
							AaDd(aCodCri,{""   ,STR0001,AllTrim(Str(nLimCH)),"","",cCdTbPd,cCodPro}) //"Limite por procedimento"
							AaDd(aCodCri,{""   ,STR0002,AllTrim(Str(nQtdCH)),"","",cCdTbPd,cCodPro}) //"Quantidade/Valor do procedimento"
							AaDd(aCodCri,{""   ,STR0003,AllTrim(Str(nQtdCH-nLimCH)),"","",cCdTbPd,cCodPro}) //"Diferenca ultrapassada"
							
							// Alias e caminho da critica.
							PLSCOMPCRI(aCodCri,"BA0")
							
							aRet := Eval(__bRetErr,"BA0",cOpeOri)
							lFim := .T.
						Else
							
							aOldCodCri  := aClone(aCodCri)
							aCodCri	 	:= {}
							// rodo para pegar o nivel de cobertura, vou precisar para calcular a co participacao
							aAuxRetPro  := PLSAUTPDIR(cOpeUsr,cMatrUsr,cCdTbPd,cCodPro,aDadUsr,dData,cHora,nil,nil,.F.,nil,nQtd,cLOCALExec,nil,nil,;
													cGuiaOpe,cGuiaEmp,cCodPla,cVersao,.T.,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,;
													{.F.,.F.,.F.,.F.,.T.,.T.,.T.,.F.,.F.,lAudUnim,.F.},nil,lTratSolic,lTratExe,aBD7,cEspSol,cEspExe)
							
							aCodCri := aClone(aOldCodCri)
							
							If !aAuxRetPro[1] //o conteudo de erro que esta nesta matriz nunca e retornado
								
								If lAudUnim //Retorna o que ja ESTAVA na acodcri
									AaDd(aCodCri,{__aCdCri051[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
									
									// Alias e caminho da critica.
									PLSCOMPCRI(aCodCri,aAuxRetPro[3])
									
									aRet := aClone(Eval(__bRetErr,aAuxRetPro[3],aAuxRetPro[4]))
									lFim := .T.
								Else
									aRet := Eval(__bRetAut,BR8->BR8_AUTORI,"BR8",BR8->(BR8_CODPAD+BR8_CODPSA)) //Apaga tudo que esta no aRet
									lFim := .T.
								EndIf
							Else
								aRet := aClone(aAuxRetPro) //Apaga tudo que esta no aRet
								lFim := .T.
							EndIf
							
						EndIf
						
					Else
					
						aOldCodCri  := aClone(aCodCri)
						aCodCri	 := {}
						
						// rodo para pegar o nivel de cobertura, vou precisar para calcular a co participacao
						aAuxRetPro  := PLSAUTPDIR(cOpeUsr,cMatrUsr,cCdTbPd,cCodPro,aDadUsr,dData,cHora,nil,nil,.F.,nil,nQtd,cLOCALExec,nil,nil,;
													cGuiaOpe,cGuiaEmp,cCodPla,cVersao,.T.,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,;
													{.F.,.F.,.F.,.F.,.T.,.T.,.T.,.F.,.F.,lAudUnim,.F.},nil,nil,nil,aBD7,cEspSol,cEspExe)
						
						aCodCri     := aClone(aOldCodCri)
						
						If !aAuxRetPro[1]
							
							If lAudUnim
								
								AaDd(aCodCri,{__aCdCri051[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
								
								// Alias e caminho da critica.
								PLSCOMPCRI(aCodCri,aAuxRetPro[3])
								
								aRet := aClone(Eval(__bRetErr,aAuxRetPro[3],aAuxRetPro[4]))
								lFim := .T.
							Else
								aRet := Eval(__bRetAut,BR8->BR8_AUTORI,"BR8",BR8->(BR8_CODPAD+BR8_CODPSA))
								lFim := .T.
							EndIf
						Else
							aRet := aClone(Iif(!aRetProc[1], aRetProc, aAuxRetPro))
							lFim := .T.
						EndIf
						
					EndIf
					// Tratamento de abrangencia no intercambio
					aRetAbr := PLSABRANG(cAreaAbr,cLocalExec,cTpLocExec,cCdTbPd,cCodPro,aDadUsr,aDadRda)
					If !aRetAbr[1]
						PLSINCRI(aCodCri,aRetAbr[2])
						aRet := Eval(__bRetErr,"BIA",cAreaAbr+cCdTbPd+cCodPro)
						lFim := .T.
					EndIf
					
				EndIf
				
			EndIf
			
			If !aRetProc[1]
				
				aRet := aRetProc
				PLSCOMPCRI(aRet[2],"BR8")
				Eval(bRest)
				Return(Eval(__bRetErr,"BR8",cCdTbPd + cCodPro))
				
			EndIf
			
		Else
			
			If ( lUnimeds ) .And. ( cTipPreRDA == GetNewPar("MV_PLSTPIN","OPE") ) .And. !lRepasse
			
				// Verificacao solicitacao normal
				If lMudFase .And. !lPtuOnline
			
					If ( empty(cSenhaAut) .or. val(cSenhaAut) == 0 )
			
						// Antes de checar qualquer regra verifica se for consulta o tempo de retorn
						aRet := PLSTratPer(cMatric,dData,cHora,cCdTbPd,cCodPro,nQtd,0,"",cLOCALExec,aDadRda,nRegBD6,cCid,lTratRda,"1",aDadUsr,;
											cFaces,aQtd,aPerio,"",cRdaEDI,cDente,aFaces,nil,nil,nil,aQtdBrow,cChavGui,nil,nil,nil,cSequen,cEspExe)
						If !aRet[1]
							PLSINCRI(aCodCri,aRet[2])
							
							aRet := Eval(__bRetErr,"INT","")
							lFim := .T.
						Else
							// Checar regra dos 300 chs...
							aRetOpe := PLSRtLimCH(cCodOpeRDA,dData)
							nLimCH  := aRetOpe[1]
							cCodTab := aRetOpe[2]
							
							nQtdCH  := PLSRtQtdCH(cCodTab,cCdTbPd,cCodPro,PLSINTPAD(),dData,cProRel,nPrPrRl,.T.,cAno,cMes)[1]
							
							If PLSPOSGLO(PLSINTPAD(),__aCdCri069[1],__aCdCri069[2],cLOCALExec,nil,cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri069[1]} ) .And. nQTDCH > nLimCH .and. !lMatMed
								
								AaDd(aCodCri,{__aCdCri069[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
								AaDd(aCodCri,{""   ,STR0001,AllTrim(Str(nLimCH)),"","",cCdTbPd,cCodPro}) 			//"Limite por procedimento"
								AaDd(aCodCri,{""   ,STR0002,AllTrim(Str(nQtdCH)),"","",cCdTbPd,cCodPro}) 			//"Quantidade/Valor do procedimento"
								AaDd(aCodCri,{""   ,STR0003,AllTrim(Str(nQtdCH-nLimCH)),"","",cCdTbPd,cCodPro}) 	//"Diferenca ultrapassada"
								
								// Alias e caminho da critica.
								PLSCOMPCRI(aCodCri,"BA0")
								aRet 	:= Eval(__bRetErr,"BA0",cOpeOri)
								lValCob := .F.
								lFim := .T.
							EndIf
							// Tratamento de abrangencia no intercambio
							// O tratamento anterior nao atendia a demanda de mercado para MULTI-Opera
							// doras, por isso o linha abaixo devera ser descontinuada na versao 9
							// Daher 21/08/2006
							aRetAbr := PLSABRANG(cAreaAbr,cLocalExec,cTpLocExec,cCdTbPd,cCodPro,aDadUsr,aDadRda)
							If !aRetAbr[1]
								PLSINCRI(aCodCri,aRetAbr[2])
								aRet := Eval(__bRetErr,"BIA",cAreaAbr+cCdTbPd+cCodPro)
								lValCob := .F.
								lFim := .T.
							EndIf
							// Se nao tem criticas ate aqui entra na validacao de cobertura
							If lValCob
								aOldCodCri	:= aClone(aCodCri)
								aCodCri	 	:= {}
								// rodo para pegar o nivel de cobertura
								aAuxRetPro  := PLSAUTPDIR(cOpeUsr,cMatrUsr,cCdTbPd,cCodPro,aDadUsr,dData,cHora,nil,nil,.F.,nil,nQtd,cLOCALExec,nil,nil,;
															cGuiaOpe,cGuiaEmp,cCodPla,cVersao,.T.,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,;
															{.F.,.F.,.F.,.F.,.T.,.T.,.T.,.F.,.F.,.F.,.F.},nil,nil,nil,aBD7,cEspSol,cEspExe)
								
								aCodCri	:= aClone(aOldCodCri)
								
								If !aAuxRetPro[1]
									aRet := Eval(__bRetAut,BR8->BR8_AUTORI,"BR8",BR8->(BR8_CODPAD+BR8_CODPSA))
									lFim := .T.
								Else
									aRet := aClone(aAuxRetPro)
									lFim := .T.
								EndIf
							EndIf
						EndIf
					EndIf
				
				// a guia existe, e muda de fase e existe a senha, nao existe motivo p glosar autoriza...
				Else
				
					aOldCodCri  := aClone(aCodCri)
					aCodCri	 	:= {}
				
					// Rodo para pegar o nivel de cobertura
					aAuxRetPro  := PLSAUTPDIR(cOpeUsr,cMatrUsr,cCdTbPd,cCodPro,aDadUsr,dData,cHora,nil,nil,.F.,nil,nQtd,cLOCALExec,nil,nil,;
												cGuiaOpe,cGuiaEmp,cCodPla,cVersao,.T.,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,;
												{.F.,.F.,.F.,.F.,.T.,.T.,.T.,.F.,.F.,.F.,.F.},,lTratSolic,lTratExe,aBD7,cEspSol,cEspExe)
					
					aCodCri     := aClone(aOldCodCri)
					
					// Atencao - se negar vai autorizar pq ja tem senha/muda fase/a guia ja existe
					If !aAuxRetPro[1]
						aRet := Eval(__bRetAut,BR8->BR8_AUTORI,"BR8",BR8->(BR8_CODPAD+BR8_CODPSA))
						lFim := .T.
					Else
						aRet := aClone(aAuxRetPro)
						lFim := .T.
					EndIf
				EndIf

			// Verificacao recebimento de solicitacao PTU Online
			// a.1) A Unimed Origem devera responder "autorizado" ou "negado" e nao
			// podera colocar com status de "em estudo" os procedimentos com valor
			// menor ou igual a seis consultas medicas eletivas. Nestes casos apenas
			// checara as seguintes informacoes: situacao cadastral (beneficiario ativo
			// ou nao); mensalidade em dia (ou nao); carencia se houver; abrangencia
			// contratual do plano; e tipo de acomodacao. Com ressalva dos procedimentos
			// com limite tecnico e dos constantes dos itens b2 e b3 que poderao ser
			// respondido "em estudo". Nao pode ocorrer negativa com a justificativa de
			// limite tecnico. Neste caso, a Unimed Executora informara ao prestador que
			// a solicitacao esta "em estudo".
			ElseIf lPtuOnline .And. !lInter
				
				cCdProCon := GetNewPar("MV_PLPTUCE","")
				
				If !Empty(cCdProCon)
					
					aVlrCON := PLSCALCEVE(Substr(cCdProCon,1,2),Substr(cCdProCon,3,len(cCdProCon)),cAno,cMes,PlsIntPad(),cCodRda,cCodEsp,aDadRda[21],cCodLoc,nQtd,;
						dData,aDadUsr[48],cPadInt,cRegAte,0,aDadUsr,cPadCon,{},Nil,Nil,Nil,Nil,cHora,,Nil,Nil,Nil,;
						{},Nil,Nil,Nil,{},Nil,.F.,0,{},Nil,Nil,Nil,"","",nQtd,0,)
					
					
					aVlrEVE := PLSCALCEVE(cCdTbPd,cCodPro,cAno,cMes,PlsIntPad(),cCodRda,cCodEsp,aDadRda[21],cCodLoc,nQtd,;
						dData,aDadUsr[48],cPadInt,cRegAte,0,aDadUsr,cPadCon,{},Nil,Nil,Nil,Nil,cHora,,Nil,Nil,Nil,;
						{},Nil,Nil,Nil,{},Nil,.F.,0,{},Nil,Nil,Nil,"","",nQtd,0,)
					
					// LOG para procedimentos sem valor, sera realizada verificacao normal
					If len(aVlrEVE) > 1 .And. aVlrEVE[2] == 0
						PlsPtuLog(cCdTbPd+"-"+cCodPro+" -> Procedimento com valor zerado, sera realizada a verificação de regras normais.")
					EndIf
					
					// LOG para procedimentos com valor superior a 6 consultas
					If len(aVlrCON) > 1 .And. aVlrCON[2] >0  .And. len(aVlrEVE) > 1 .And. aVlrEVE[2] > 0 .And. (aVlrEVE[2] >= (aVlrCON[2] * 6))
						
						PlsPtuLog(cCdTbPd+"-"+cCodPro+" -> Verificação de regras para procedimento com valor superior a 6 consultas eletivas.")
						PlsPtuLog("Valor procedimento -> R$ "+Alltrim(Transform(aVlrEVE[2], "@E 999,999,999.99")))
						PlsPtuLog("Valor 6 consultas  -> R$ "+Alltrim(Transform(aVlrCON[2] * 6, "@E 999,999,999.99")))
						
						// Verifica se o procedimento solicitado custa menos que o valor de 6 consultas |
					ElseIf len(aVlrCON) > 1 .And. aVlrCON[2] >0  .And. len(aVlrEVE) > 1 .And. aVlrEVE[2] > 0 .And. (aVlrEVE[2] < (aVlrCON[2] * 6))
						
						lFim := .T.
						PlsPtuLog(cCdTbPd+"-"+cCodPro+" -> Verificação de regras para procedimento com valor inferior a 6 consultas eletivas.")
						PlsPtuLog("Valor procedimento -> R$ "+Alltrim(Transform(aVlrEVE[2], "@E 999,999,999.99")))
						PlsPtuLog("Valor 6 consultas  -> R$ "+Alltrim(Transform(aVlrCON[2] * 6, "@E 999,999,999.99")))
						
						// Tratamento de abrangencia no intercambio
						aRetAbr := PLSABRANG(cAreaAbr,cLocalExec,cTpLocExec,cCdTbPd,cCodPro,aDadUsr,aDadRda)
						
						If !aRetAbr[1]
							PLSINCRI(aCodCri,aRetAbr[2])
							aRet := Eval(__bRetErr,"BIA",cAreaAbr+cCdTbPd+cCodPro)
							aRetAudPTU := {.T.,"0"}//Forca para nao ir a auditoria
						EndIf
						
						// Verifica se ha critica financeira
						If aRet[1]
							aRetAux := PLSVLDFIN(cMatric,dData,cCdTbPd,cCodPro,cLocalExec,aDadUsr,nil,nil,nil,cTpLocExec)
							If !aRetAux[1]
								PLSINCRI(aCodCri,aRetAux[2])
								aRet := Eval(__bRetErr,"ONL",cCdTbPd+cCodPro)
								aRetAudPTU := {.T.,"0"}//Forca para nao ir a auditoria
							EndIf
						EndIf
						
						// Valida a parte contratual
						If aRet[1]
							aRetAux := PLSVLDCON(cMatric,dData,cCdTbPd,cCodPro,cLocalExec,nil,nil,cCodRda,nil,nil,cTpLocExec)
							If !aRetAux[1]
								PLSINCRI(aCodCri,aRetAux[2])
								aRet := Eval(__bRetErr,"ONL",cCdTbPd+cCodPro)
								aRetAudPTU := {.T.,"0"}//Forca para nao ir a auditoria
							EndIf
						EndIf
						
						// Verifica carencia do evento, limite de quantidade, periodicidade
						If aRet[1]
							aRet := PLLibPTLi6(aDadUsr,aVldGen,dData,cHora,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,;
								cCID,cLOCALExec,cCodEsp,cOpeRda,aDadRda,cOpeSol,cCodPRFSol,lTratRda,nQtd,;
								cRdaEDI,cFaces,cDente,aQtdBrow,cChavGui,cSequen,aFaces,cTpLocExec)
							
							If len(aRet) > 5
								aRetAudPTU := {aRet[5],aRet[6]}
							EndIf
							
						EndIf
						
					EndIf
					
				EndIf
				
			EndIf
			
		EndIf
		
		// Ponto de entrada apos checar regras de cobertura e direitos de execucao do prestador e solicitante
		// Obs: existe uma documentacao dizendo os parametros recebidos e os de retorno.
		If lUnimeds .And. lUsrInt
			
			If ExistBlock("PLSAUT03")
				// aDadRDA[02] - cCodRDA
				//	aDadRDA[12] - cCodLoc
				//	aDadRDA[13] - cLOCAL
				//	aDadRDA[14] - cOpeRDA
				//	aDadRDA[15] - cCodEsp
				If Len(aRet) == 2
					aadd(aRet," ")
					aadd(aRet," ")
					
				Endif
				aRet := ExecBlock("PLSAUT03",.F.,.F.,{aRet,dData,cHora,cCdTbPd,cCodPro,nQtd,cCid,cLOCALExec,cOpeSol,cCodPRFSol,;
													IIf(Len(aDadRDA)>=14,aDadRDA[14],""),IIf(Len(aDadRDA)>=2,aDadRDA[02],""),;
													IIf(Len(aDadRDA)>=12,aDadRDA[12],""),IIf(Len(aDadRDA)>=13,aDadRDA[13],""),;
													IIf(Len(aDadRDA)>=15,aDadRDA[15],""),cOpeUsr,cMatrUsr,cPadInt,aDadUsr,aDadRda,;
													cTpLocExec,cTipPreRDA,cRdaEDI,cAteRNA})
			EndIf
		Endif
		
		// Retorno quando a critica de solicitacao PTU Online
		If  lFim
			Return(aRet)
		EndIf
		
		// Guia Juridica - A guia juridica concede ao beneficiário o direito de executar aquilo que está solicitando,
		// por meio de liminar judicial apresentada à operadora.
		// Por isso, as regras a seguir não poderão ser aplicadas.
		If cGuiJur == "1"
			aRet := {.T.,"","JUR",nil}
			
			Return(aRet)
		Endif
		
		// Tratar Situacao Adversa x Regra
		If PLSALIASEXI("B52") .And. FindFunction("PLSA268A") .And. aRet[1]
		
			aRet := PLSREGSIT(cCdTbPd,cCodPro,cCodOpeRDA,cCodRda,cCodPRFSol,cCodPRFExe,cChavLib,cTpProc,lRpc)
			
			If 	!aRet[1]
				PLSINCRI(aCodCri,aRet[2])
				
				aRet := Eval(__bRetErr,"B51",cTpProc+cCdTbPd+cCodPro)
			EndIf
			
		EndIf
		
		// Seta variaveis se for necessario validar a rede de atendimento...
		If lTratRDA
			cOpeRDA  := aDadRda[14]
			cCodRDA  := aDadRda[02]
			cCodLoc  := aDadRda[12]
			cLOCAL   := aDadRda[13]
			
			If Empty(cCodEsp)
				cCodEsp  := aDadRda[15]
			EndIf
			
			cSubEsp  := aDadRda[21]
			cTrtExe  := aDadRda[24]
			// Se nao foi passado o ano e mes como parametro monto ele ...
			If Empty(cAno) .or. Empty(cMes)
				aRetAnoMes 	:= PLSXVLDCAL(dData,cOpeRda,.F.,cCdTbPd,cCodPro)
				cAno		:= aRetAnoMes[4]
				cMes 		:= aRetAnoMes[5]
			EndIf
			
		EndIf
		
		// Primeiro passo. Verificar se usuario tem direito...
		If lTratUsr .and. Len(aDadUsr) >= 56
			
			aProdVinc := aDadUsr[56]
			cCodPla   := aDadUsr[11]
			cVersao   := aDadUsr[12]
			cOpeUsr   := aDadUsr[37]
			cMatrUsr  := aDadUsr[38]
			
			//TODO - REVER
			//Serve para verificar se o procedimento foi liberado ou não pela auditoria. Se sim, libera o procedimento
			if !empty(cChavLib)
			
				B53->(DbSetOrder(1))
			
				If ( B53->(dbSeek(xFilial("B53")+cChavLib)) )
			
					B72->(DbSetOrder(1))
					If ( B72->(DbSeek(XFILIAL("B72") + B53->(B53_ALIMOV + B53_RECMOV))) )
						lPasDiret := IIF(B72->B72_PARECE == "0" .AND. AllTrim(cCodPro) == AllTrim(B72->B72_CODPRO) .AND. AllTrim(cCdTbPd) == AllTrim(B72->B72_CODPAD), .T., .F.)
					EndIf							
				EndIf
			EndIf
			
			aRetPro   := PLSAUTPDIR(cOpeUsr,cMatrUsr,cCdTbPd,cCodPro,aDadUsr,dData,cHora,nRegBD6,aDadRda,;
									lTratRDA,cCid,nQtd,cLOCALExec,cOpeSol,cCodPRFSol,cGuiaOpe,cGuiaEmp,;
									cCodPla,cVersao,.T.,nil,nil,cSequen,cNumeroGuia,cTpLocExec,cFaces,;
									cGrpInt,aObsolet,cRdaEDI,cAreaAbr,cDente,aFaces,cCodEsp,aQtdBrow,;
									aVldGen,cChavGui,lTratSolic,lTratExe,aBD7,cEspSol,cEspExe)
			
			aRet := aClone(aRetPro)
			
			If ! aRet[1] .And. Len(aRet[2]) > 0
				
				aAux 		:= aClone(aRet[2])
				aSlvaCri 	:= aClone(aCodCri)
				
				If Ascan(aAux,{|x| x[1] == __aCdCri001[1]}) > 0
					
					For nFor := 1 To Len(aProdVinc)
						cCodPla  := aProdVinc[nFor,1]
						cVersao  := aProdVinc[nFor,2]
						
						aAuxRetPro  := PLSAUTPDIR(cOpeUsr,cMatrUsr,cCdTbPd,cCodPro,aDadUsr,dData,cHora,nRegBD6,aDadRda,;
													lTratRDA,cCid,nQtd,cLOCALExec,cOpeSol,cCodPRFSol,cGuiaOpe,cGuiaEmp,;
													cCodPla,cVersao,.F.,aProdVinc,nFor,cSequen,cNumeroGuia,cTpLocExec,cFaces,;
													cGrpInt,aObsolet,cRdaEDI,cAreaAbr,cDente,aFaces,cCodEsp,aQtdBrow,aVldGen,;
													cChavGui,lTratSolic,lTratExe,aBD7,cEspSol,cEspExe)
						
						If aAuxRetPro[1]
							aRet    	:= aClone(aAuxRetPro)
							aRetPro 	:= aClone(aRet)
							Exit
							
						Else
						
							If (nI := aScan(aCodCri,{|x| x[1] == __aCdCri051[1] })) > 0 .And. aScan(aSlvaCri,{|x|  x[1] == __aCdCri051[1] }) == 0 .And. ;
										aScan(aCodCri,{|x|  x[1] == __aCdCri001[1] }) > 0 .And. PLSPOSGLO(PLSINTPAD(),__aCdCri051[1],__aCdCri051[2],cLOCALExec,nil,cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri051[1]} )
								
								AaDd(aCodCri,{__aCdCri051[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
								
								// Alias e caminho da critica.
								PLSCOMPCRI(aCodCri,"BI3")
								
								aRet := aClone(Eval(__bRetErr,"BI3",cOpeUsr+cCodPla+cVersao))
								EXIT
							EndIf
							
						EndIf
						
					Next
					
				EndIf
				
			EndIf
			
		EndIf
		
		If cLOCALExec == "1" .and. cTpLocExec == "4"
			// Verifica se ha critica financeira
			If aRet[1]
				aRetAux := PLSVLDFIN(cMatric,dData,cCdTbPd,cCodPro,cLocalExec,aDadUsr,nil,.T.,nil,cTpLocExec)
				If !aRetAux[1]
					PLSINCRI(aCodCri,aRetAux[2])
					aRet := Eval(__bRetErr,"FIN",cCdTbPd+cCodPro)
				EndIf
			EndIf
			
		EndIf
		
		// Passo recursivo - vou tratar as situacoes de usuários transferidos
		// Se teve critica de carencia, vou verificar a carencia cumprida de todos os
		// usuários transferidos
		If !aRet[1] .And. Len(aDadUsr) >= 74 .And. ( ( ( nP := aScan( aCodCri,{|x| x[1] == __aCdCri003[1] } ) ) > 0 ) .Or. ( ( nA:=aScan(aCodCri,{|x|  x[1] == __aCdCri018[1] } ) ) > 0 ) ) .And. !lRecursivo
		
			// guardo as posicoes mais criticas
			aSlvCri := aClone(aCodCri)
			
			nOrdBA1 := BA1->(IndexOrd())
			nRecBA1 := BA1->(Recno())
			nOrdBA3 := BA3->(IndexOrd())
			nRecBA3 := BA3->(Recno())
			nOrdBEA := BEA->(IndexOrd())
			nRecBEA := BEA->(Recno())
			nOrdBE2 := BE2->(IndexOrd())
			nRecBE2 := BE2->(Recno())
			nOrdBAU := BAU->(IndexOrd())
			nRecBAU := BAU->(Recno())
			
			cMatOri := AllTrim(aDadUsr[76])
			
			cBA1DATCAR := BA1->BA1_DATCAR
			//Pego todas as matriculas
			BA1->(DbSetOrder(2))
			While !Empty(cMatOri) .and. BA1->(MsSeek(xFilial("BA1")+cMatOri))
				
				AaDd(aMatric,{BA1->(BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO),BA1->(Recno())})
				
				If AllTrim(cMatOri) <> AllTrim(BA1->BA1_TRAORI)
					cMatOri := alltrim(BA1->BA1_TRAORI)
				Else
					cMatOri := ""
				EndIf
			EndDo
			
			//para cada matricula vou verificar se a carencia jah foi cumprida para o procedimento
			For nY:=1 to Len(aMatric)
			
				//zero os arrays que sao criticos
				aCodCri := {}
			
				//carga no aDadUsr, observe que eu nao altero o aDadUsr que eh estatico, pois passo para a funcao o nono parametro .F.
				aSlvUsr := PLSDADUSR(aMatric[nY][1],"1",.F.,dData,nil,nil,nil,nil,.F.)
				
				If aSlvUsr[1]
			
					//se a data base de carencia foi migrada na transferencia, nao peciso descontar os dias ja cumprido, pois a base eh a mesma
					If cBA1DATCAR == aSlvUsr[28]
						Loop
					EndIf
			
					//primeiro verifica se o beneficiário tinha direito de fazer o procedimento
					aRetCar :=  PLSAUTP(dData,cHora,cCdTbPd,cCodPro,nQtd,aSlvUsr,nRegBD6,aDadRda,cTipo,;
										.F.,cCid,.T.,cLOCALExec,.F.,cOpeSol,cCodPRFSol,cAno,cMes,cPadInt,;
										cPadCon,cRegAte,nil,nil,nil,nil,nil,nil,nil,nil,nil,cSequen,;
										cNumeroGuia,nil,cTpLocExec,cFaces,lMudFase,cSenhaAut,nil,cGrpInt,nil,;
										nil,nil,nil,nil,nil,nil,nil,.T.,,,,,,,,,,,,,cRegInt)
					
					//no plano antigo o beneficiario tinha direito
					If aScan(aCodCri,{|x|  x[1] == __aCdCri001[1] }) == 0
						//carencia jah cumprida - data que foi transferido - data base de carencia
						nDiasCar += aSlvUsr[18]-aSlvUsr[28]
					EndIf
					
				EndIf
			Next
			
			//se ja teve carencia cumprida
			If nDiasCar > 0
				
				If nA > 0
					
					If (val(aSlvCri[nA+4][3]) - nDiasCar) > 0
						
						aSlvCri[nA+3][3] := alltrim(str((val(strtran(aSlvCri[nA+3][3],STR0014,""))+nDiasCar)))+STR0014
						aSlvCri[nA+4][3] := alltrim(str((val(aSlvCri[nA+4][3]) - nDiasCar)))
						aSlvCri[nA+5][3] := dtoc(ctod(subs(alltrim(aSlvCri[nA+5][3]),1,10))- nDiasCar)
						
						aCodCri := aClone(aSlvCri)
						aRet[2] := aClone(aSlvCri)
					Else
						For nY:=1 to len(aSlvCri)
							If (nY <> nA) .and. (nY <> nA+1) .and. (nY <> nA+2) .and. (nY <> nA+3) .and. (nY <> nA+4) .and. (nY <> nA+5)
								AaDd(aNewCri,aSlvCri[nY])
							Endif
						Next
						aCodCri := aClone(aNewCri)
						If Len(aCodCri) > 0
							aRet[2] := aClone(aNewCri)
						Else
							aRet := {.T.,{},aRet[3],aRet[4]}
						EndIf
					EndIf
					
				ElseIf nP > 0
				
					If len(aSlvCri) > 3
						
						If (val(aSlvCri[nP+3][3]) - nDiasCar) > 0
							
							aSlvCri[nP+2][3] := AllTrim(Str((val(StrTran(aSlvCri[nP+2][3],STR0014,""))+nDiasCar)))+STR0014
							aSlvCri[nP+3][3] := AllTrim(Str((val(aSlvCri[nP+3][3]) - nDiasCar)))
							aSlvCri[nP+4][3] := DtoC(CToD(Subs(AllTrim(aSlvCri[nP+4][3]),1,10)) - nDiasCar)
							
							aCodCri := aClone(aSlvCri)
							aRet[2] := aClone(aSlvCri)
						Else
							For nY:=1 to len(aSlvCri)
								If (nY <> nP) .And. (nY <> nP+1) .And. (nY <> nP+2) .And. (nY <> nP+3) .And. (nY <> nP+4) .And. (nY <> nP+5)  .And. (nY <> nP+6)
									AaDd(aNewCri,aSlvCri[nY])
								EndIf
							Next
							
							aCodCri := aClone(aNewCri)
							If Len(aCodCri) > 0
								aRet[2] := aClone(aNewCri)
							Else
								If aRet[1] // caso eu tenha criticas eu nao posso autorizar
									aRet := {.T.,{},aRet[3],aRet[4]}
								Endif
							EndIf
						EndIf
						
					EndIf
				EndIf
				
			Else
				aCodCri := aClone(aSlvCri)
			EndIf
			//restauro o que faltou
			BA1->(DbSetOrder(nOrdBA1))
			BA1->(DbGoTo(nRecBA1))
			BA3->(DbSetOrder(nOrdBA3))
			BA3->(DbGoTo(nRecBA3))
			BEA->(DbSetOrder(nOrdBEA))
			BEA->(DbGoTo(nRecBEA))
			BE2->(DbSetOrder(nOrdBE2))
			BE2->(DbGoTo(nRecBE2))
			BAU->(DbSetOrder(nOrdBAU))
			BAU->(DbGoTo(nRecBAU))
		EndIf
		// Segundo passo - Vou tratar as diarias liberadas e as diarias contidas nas guias se existem diarias informadas na guia
		
		nPos3 := aScan(aDiarGlo,{|x| alltrim(x[1]+x[2]) == alltrim(cCdTbPd+cCodPro)})
		
		If Len(aDiarGui) > 0 .and. !lElegibil .and. nPos3 = 0
			lAutorizado := aRet[1]
			// esse aqui sempre tem q ser maior que zero...
			nPos1 := aScan(aDiarGui,{|x| alltrim(x[1]+x[2]) == alltrim(cCdTbPd+cCodPro) })
			nPos2 := aScan(aDiarPre,{|x| alltrim(x[1]+x[2]) == alltrim(cCdTbPd+cCodPro) })
			
			If nPos1 > 0
				If nPos2 == 0
					If PLSPOSGLO(PLSINTPAD(),__aCdCri123[1],__aCdCri123[2],cLOCALExec,'1',cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri123[1]} )
						
						If lAutorizado
							AaDd(aCodCri,{__aCdCri123[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro,cSequen})
							// Alias e caminho da critica.
							PLSCOMPCRI(aCodCri,"BE4")
							aRet := aClone(Eval(__bRetErr,"BE4",cNumeroGuia+cSequen+cCdTbPd+cCodPro))
						Else
							AaDd(aRet[2],{__aCdCri123[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro,cSequen})
						EndIf
						
					EndIf
				Else
					
					aDiarPre[nPos2][3] -= nQtd
					
					If aDiarPre[nPos2][3] < 0
						If PLSPOSGLO(PLSINTPAD(),__aCdCri122[1],__aCdCri122[2],cLOCALExec,'1',cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri122[1]} )
							
							If lAutorizado
								AaDd(aCodCri,{__aCdCri122[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro,cSequen})
								
								// Alias e caminho da critica.
								PLSCOMPCRI(aCodCri,"BE4")
								
								aRet := aClone(Eval(__bRetErr,"BE4",cNumeroGuia+cSequen+cCdTbPd+cCodPro))
							Else
								AaDd(aRet[2],{__aCdCri122[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro,cSequen})
							EndIf
							
						EndIf
					EndIf
					
				EndIf
			EndIf
			
		elseIf Len(aDiarGlo) > 0 .and. !lElegibil .and. nPos3 > 0
			lAutorizado := aRet[1]
			If PLSPOSGLO(PLSINTPAD(),__aCdCri122[1],__aCdCri122[2],cLOCALExec,'1',cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri122[1]} )
				
				If lAutorizado
					AaDd(aCodCri,{__aCdCri122[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro,cSequen})
					
					// Alias e caminho da critica.
					PLSCOMPCRI(aCodCri,"BE4")
					
					aRet := aClone(Eval(__bRetErr,"BE4",cNumeroGuia+cSequen+cCdTbPd+cCodPro))
				Else
					AaDd(aRet[2],{__aCdCri122[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro,cSequen})
				EndIf
				
			EndIf
		EndIf
		
		// Terceiro passo. Verificar se a rede de atendimento pode executar...
		If lTratExe	.and. !lElegibil
			// Salva aret
			aRetOLD := aClone(aRet)
			// Trata executante
			PLSTratExe(cCdTbPd,cCodPro,lTratRDA,lTratUsr,lChkExec,cLOCALExec,cCodPRFExe,;
						aRetPro,aDadRda,aDadUsr,@aRet,dData,cCodEsp,cCodLoc,cOpeExe,cAliasCab,aBD7,cEspSol,cEspExe,@cCritAux)
			
			
			
			
			If Len(aRet[2]) == 0
				aRet := aRetOld
			EndIf
			// Rede nao Referencida cadastrada tambem como RDA
			If lBK6BAU .And. lReembolso
				// Se for reembolso e a rda pode executar eu nego
				If aRet[1] .Or. ( Len(aRet[2]) > 0 .And. aScan(aRet[2],{|x| x[1] == "006" } ) == 0)
					
					If PLSPOSGLO(PLSINTPAD(),__aCdCri185[1],__aCdCri185[2],cLOCALExec,'0',cTpLocExec)
						
						AaDd(aCodCri,{__aCdCri185[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
						
						// Alias e caminho da critica.
						PLSCOMPCRI(aCodCri,"B44")
						
						aRet :=  Eval(__bRetErr,"B44",cTpProc+cCdTbPd+cCodPro)
						
					EndIf
				Else
					aRet := aClone(aRetOLD)
				EndIf
			EndIf
		EndIf
		
		// Quarto passo. Verificar se a o solicitante pode executar...
		If lTratSolic .and. !lElegibil
			aRet := PLSTratSol(cOpeSol,cCdTbPd,cCodPro,aDadRda,aDadUsr,cLOCALExec,cCodLoc,lTratSolic,@aRet,cCodPRFSol,lTratRDA,dData,cCodEsp,cTipoProc,cEspSol)
		EndIf
		
		If Len(aRet) == 0
			aRet := {.T.,{},"",""}
		EndIf
		
		// Quinto passo. Verifico se neste caso ele deveria pagar no ato sim/nao...
		If (lTratPagRda .And. (aRet[1] .Or. ( Valtype(aRet[2]) == "A" .And. Len(aRet[2]) > 0 .And. aRet[2][1][1] $ "025")) .And. !lElegibil) .Or. (!lTratPagRda .And. lRegPagAto)
			
			PLSTratPgA(cCodEsp,cOpeRda,cCodRda,cCdTbPd,cCodPro,cCodPRFExe,cCodLoc,cSequen,cMes,cAno,;
						cSubEsp,dData,nQtd,cGrpInt,aDadUsr,cPadInt,cRegAte,lValorGC,cHora,aRdas,cProRel,nPrPrRl,aValAcu,;
						@aRet,cCid,cPadCon,lTratRDA,lTratUsr,lRegPagAto,cTipPreGui,cLOCAL,lRpc,cRegInt,cFinAte,cDente,cFaces,cTipGuia)
		EndIf
		
		// Verifico a regra de LocalidadexRegiaoxRede Credenciada...
		If SuperGetMv("MV_VLDREGI") == "1" .and. !lElegibil
			PLSTratReg(aRetPro,aDadRDA,aDadUsr,@aRet,cLocalExec,cTpLocExec,cCdTbPd,cCodPro)
		EndIf
		
		// Verifico a regra de procedimentos incompativeis...
		If ExistBlock("PLAUTPRI")
			lVldPrIn := ExecBlock("PLAUTPRI",.F.,.F.,{cCodRda,cCdTbPd,cCodPro})
		EndIf
		
		If  !lElegibil .and. PLSPOSGLO(PLSINTPAD(),__aCdCri197[1],__aCdCri197[2],cLOCALExec,'1',cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri197[1]} ) .And. lVldPrIn ///*aRet[1] .And.* esse item foi retirado devido ja estar vindo com critcas e nao entrado nos incompativeis a regra e mostrar todas as criticas./
			lVerIncomp	:=.F.    // verificando se o procedimento e um  incompativel antes de chamar a função
			lTemB26		:=.F.
			lTemBJ4		:=.F.
			
			cSQL := "SELECT BJ4_FILIAL,BJ4_CODIGO,BJ4_CODPAD,BJ4_CODPSA "
			cSql += "FROM "+RetSqlName("BJ4")+" WHERE "
			cSQL += "BJ4_FILIAL = '"+xFilial("BJ4")+"' AND "
			cSQL += "(BJ4_CODIGO = '"+cCdTbPd+cCodPro+"' OR (BJ4_CODPAD = '"+cCdTbPd+"' AND BJ4_CODPSA = '"+cCodPro+"' )) AND  "
			cSQL += RetSqlName("BJ4")+".D_E_L_E_T_ <> '*' "
			
			PLSQuery(cSQL,"PLSVLDPRI")
			
			While !PLSVLDPRI->(Eof())
				lVerIncomp	:=.T.
				lTemBJ4		:=.T.
				Exit
			Enddo
			PLSVLDPRI->(DbCloseArea())
			
			If !lVerIncomp
				cSQL := "SELECT B26_FILIAL, B26_AUXPSA,B26_AUXPAD,B26_CODPAD,B26_CODPSA "
				cSql += "FROM "+RetSqlName("B26")+" WHERE "
				cSQL += "B26_FILIAL = '"+xFilial("B26")+"' AND "
				cSQL += "B26_CODRDA = '"+cCodRDA+"' AND "
				cSQL += "((B26_AUXPAD = '"+cCdTbPd+"' AND "
				cSQL += "B26_AUXPSA = '"+cCodPro+"' ) AND "
				cSQL += "(B26_CODPAD = '"+cCdTbPd+"' AND "
				cSQL += "B26_CODPSA = '"+cCodPro+"' )) AND "
				cSQL += RetSqlName("B26")+".D_E_L_E_T_ <> '*' "
				PLSQuery(cSQL,"PLSVLDPRI")
				
				While !PLSVLDPRI->(Eof())
					lVerIncomp	:=.T.
					lTemB26		:=.T.
					Exit
				Enddo
				PLSVLDPRI->(DbCloseArea())
			Endif
			
			If !Empty(cDente)
				lVerIncomp := .T.
			Endif
			
			
			If lVerIncomp
				PLSVLDPRI(cCid,cLOCALExec,aQtdBrow,aDadUsr,dData,lRpc,cCodOpeRDA,cCodRda,cCdTbPd,cCodPro,cSequen,@aRet,cFaces,cDente,nRegBD6,cNumeroGuia,cProRel,nPrPrRl,cCritAux,lTemB26,lTemBJ4)
			Endif
		Endif
		
		// Verifico a regra de procedimentos pre-requisitos...
		If !lElegibil
			PLSVLDPRE(cCid,cLOCALExec,aQtdBrow,aDadUsr,dData,lRpc,cCodOpeRDA,cCodRda,cCdTbPd,cCodPro,cSequen,@aRet,cFaces,cDente,nRegBD6,cNumeroGuia,cProRel,nPrPrRl)
		Endif
		
		// Valida procedimentos quantidade de us
		If !lElegibil
			PLSVLDLUS(cCid,"1",aQtdBrow,aDadUsr,dData,lRpc,cCodOpeRDA,cCodRda,cCdTbPd,cCodPro,cSequen,@aRet,cFaces,cDente,nRegBD6,cNumeroGuia,cProRel,nPrPrRl,;
						cAno, cMes, cSubEsp, nQtd, cPadInt, cCodEsp, cCodLoc, cRegAte, nPrPrRl, aValAcu, cHora, aDadRda, cTipo, cPadCon,;
						aRdas, aQtdBrow)
		Endif
		
		// Regime de Atendimento
		If PLSPOSGLO(PLSINTPAD(),__aCdCri184[1],__aCdCri184[2],,"0",,"1") .And. ( cRegInt == "3" .Or. cTipAte == "06" ) .and. !lElegibil
			AaDd(aCodCri,{__aCdCri184[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro} )
			
			// Alias e caminho da critica.
			PLSCOMPCRI(aCodCri,"BEA")
			
			aRet := Eval(__bRetErr,"BEA",cTpProc+cCdTbPd+cCodPro)
		EndIf
		
		// Valida tipo de procedimento com o procedimento informado
		If PLSPOSGLO(PLSINTPAD(),__aCdCri160[1],__aCdCri160[2]) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri160[1]} ) .And. cTpProc <> BR8->BR8_TPPROC .And. !Empty(BR8->BR8_TPPROC) .and. !lElegibil
			
			AaDd(aCodCri,{__aCdCri160[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro} )
			// Alias e caminho da critica.
			PLSCOMPCRI(aCodCri,"BR8")
			
			aRet := Eval(__bRetErr,"BR8",cTpProc+cCdTbPd+cCodPro)
		EndIf
		
		// Verifica se o procedimento eh por requerimento
		If BR8->(FieldPos("BR8_REQUER")) > 0 .And. BR8->BR8_REQUER == "1" .And. !lReembolso .and. !lElegibil .AND. PLSPOSGLO(PLSINTPAD(),__aCdCri187[1],__aCdCri187[2],,,,'1')
			
			AaDd(aCodCri,{__aCdCri187[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro} )
			
			// Alias e caminho da critica.
			PLSCOMPCRI(aCodCri,"BR8")
			
			aRet := Eval(__bRetErr,"BR8",cTpProc+cCdTbPd+cCodPro)
		EndIf
		
		If cTipGuia =="01"
			If PLSPOSGLO(PLSINTPAD(),__aCdCri205[1],__aCdCri205[2],,"1") .And. !PLSISCON(cCdTbPd,cCodPro)
				AaDd(aCodCri,{__aCdCri205[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro} )
				PLSCOMPCRI(aCodCri,"BR8")
				aRet := Eval(__bRetErr,"BR8",cTpProc+cCdTbPd+cCodPro)
			Endif
		Endif
		
		// Verifica se a rda aceita auditoria participativa
		If !lElegibil
			cAcePar := IiF( Len(aDadRda)>=33,aDadRda[33],"0" )
			If BR8->(FieldPos("BR8_PARTIC")) > 0 .And. BR8->BR8_PARTIC == "1" .And.  cAcePar == "2" .And. !lReembolso .and.	PLSPOSGLO(PLSINTPAD(),__aCdCri194[1],__aCdCri194[2],,,,'1')
				
				AaDd(aCodCri,{__aCdCri194[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro} )
				
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,"BAU")
				
				aRet := Eval(__bRetErr,"BAU",cTpProc+cCdTbPd+cCodPro)
			EndIf
		Endif
		
		// Nego procedimento informado no browse ja contido no pacote.
		If lNProPac .and. !lElegibil .and. PLSPOSGLO(PLSINTPAD(),__aCdCri186[1],__aCdCri186[2],,"0")
			
			AaDd(aCodCri,{__aCdCri186[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro} )
			
			// Alias e caminho da critica.
			PLSCOMPCRI(aCodCri,cTabCrit)
			
			aRet := Eval(__bRetErr,cTabCrit,cTpProc+cCdTbPd+cCodPro)
		EndIf
		
		// Se o contrato ou quando pessoa fisica a familia permite reembolso
		If PLSPOSGLO(PLSINTPAD(),__aCdCri191[1],__aCdCri191[2],,"0") .And. lReembolso .And. !Iif( Len(aDadUsr)>=87,aDadUsr[87],.T. ) .and. !lElegibil
			AaDd(aCodCri,{__aCdCri191[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro} )
			// Alias e caminho da critica
			PLSCOMPCRI(aCodCri,"BEA")
			
			aRet := Eval(__bRetErr,"BEA",cTpProc+cCdTbPd+cCodPro)
		EndIf
		
		// Verifica data de entrega
		If PLSPOSGLO(PLSINTPAD(),__aCdCri195[1],__aCdCri195[2],,"0") .And. dData + GetNewPar("MV_PLSDIRE",60) < Date() .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri195[1]} ).And. !lElegibil
			AaDd(aCodCri,{__aCdCri195[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro} )
			// Alias e caminho da critica
			PLSCOMPCRI(aCodCri,"BEA")
			
			aRet := Eval(__bRetErr,"BEA",cTpProc+cCdTbPd+cCodPro)
		EndIf
		
		// Valida adadrda
		If Len(aDadRDA) > 0 .and. !lElegibil
			PLSDUPGUI(cCdTbPd,cCodPro,aDadUsr,nRegBD6,aDadRDA,cOpeUsr,@aRet,dData,cCodEsp,NIL,NIL,lLibera)
		EndIf
		
	EndIf
	
	// Valida se o valor apresentado e maior que o contratado
	If !lMudFase .and. cTpProc $ getNewPar("MV_PLSTPGV","") .and. PLSPOSGLO(PLSINTPAD(),__aCdCri049[1],__aCdCri049[2],cLocalExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri049[1]} )
		
		If !lElegibil .and. cTipoProc $ 'S,E,0' .and. ( (cAliasCab $ "BE1,BE4") .or. (empty(cAliasCab) .and. cTipGuia $ "01,02,03") )
			
			//Consulta e SADT
			If empty(cAliasCab) .AND. cTipGuia $ "01,02"
				
				cAliasCab := "BE1"
				
			ElseIf empty(cAliasCab) .AND. cTipGuia == "03"
				
				cAliasCab := "BE4"
			EndIf
			
			cDesCri49 	:= PLSBCTDESC()
			aRetAux 	:= PLSVLDAPG( cAliasCab,cMes,cAno,PlsIntPad(),cCodRda,cCodEsp,cCodLoc,cCdTbPd,cCodPro,nQtd,dData,cHora,;
										aDadRda,aDadUsr,cPadInt,cRegAte,cPadCon,aRdas,cRegInt,cFinAte,If(lVerWeb .and. !lMudFase .or. lRpc .and. !lMudFase, .T.,.F.),cValorApr, lMudFase,cTipGuia)
			
			If aRetAux[1]
				
				AaDd(aCodCri,{__aCdCri049[1],cDesCri49,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
				
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,aRetAux[2])
				
				aRet :=  Eval(__bRetErr,aRetAux[2],cTpProc+cCdTbPd+cCodPro)
				
			EndIf
			
		EndIf
		
	EndIf
	
	//aqui estou pegando as novas criticas da nova tabela BXV, que pode estar alimentada por alguma rotina
	If  PLSALIASEXI("BXV") .and. !Empty(cChavGui) .and. EMPTY(aLib) .or. PLSALIASEXI("BXV") .and. !Empty(cChavGui) .and. aLib[1][1] /*lWeb*/ .and. !aLib[1][2] /*lAprovLib*/
		
		xChavGui := substr(cChavGui,1,Len(BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
		
		BXV->(DbSetOrder(2))
		
		lEntrou := .F.
		
		//pego as criticas do iten
		If BXV->(MsSeek(xChavGui+cCdTbPd+cCodPro))
			
			while !BXV->(Eof()) .and. Alltrim(BXV->(BXV_FILIAL+BXV_CHVGUI+BXV_CODPAD+BXV_CODPRO)) == AllTrim(xChavGui+cCdTbPd+cCodPro)
				
				If !Empty(BXV->BXV_CODGLO) .or. !Empty(BXV->BXV_DESGLO)
					
					AaDd(aCodCri,{BXV->BXV_CODGLO,BXV->BXV_DESGLO,"",If(!Empty(BXV->BXV_CODGLO),'2',''),If(!Empty(BXV->BXV_CODGLO),'1',''),cCdTbPd,cCodPro,cSequen,'1'})
					lEntrou := .t.
					
				Endif
				
				BXV->(DbSkip())
			Enddo
			
		Endif
		
		//pego as criticas do cabecalho
		If BXV->(MsSeek(xChavGui+space(tamsx3('BXV_CODPAD')[1])+space(tamsx3('BXV_CODPRO')[1])))
			
			while !BXV->(Eof()) .and. Alltrim(BXV->(BXV_FILIAL+BXV_CHVGUI+BXV_CODPAD+BXV_CODPRO)) == AllTrim(xChavGui+space(tamsx3('BXV_CODPAD')[1])+space(tamsx3('BXV_CODPRO')[1]))
				
				If !Empty(BXV->BXV_CODGLO) .or. !Empty(BXV->BXV_DESGLO)
					AaDd(aCodCri,{BXV->BXV_CODGLO,BXV->BXV_DESGLO,"",If(!Empty(BXV->BXV_CODGLO),'2',''),If(!Empty(BXV->BXV_CODGLO),'1',''),cCdTbPd,cCodPro,cSequen,'1'})
					lEntrou := .t.
				Endif
				BXV->(DbSkip())
			Enddo
			
		Endif
		
		If lEntrou
			aRet := Eval(__bRetErr,"BXV",xChavGui)
		Endif
		
	Endif
	
	// Valida se o Procedimento fora da Data de Internação e Data de alta                   "
	If PLSPOSGLO(PLSINTPAD(),__aCdCri213[1],__aCdCri213[2],cLOCALExec,'1',cTpLocExec)
		
		aAreaIntBE4 := BE4->(GetArea())
		
		If !Empty(cSenhaAut)
		
			//O regime de atendimento deve ser Internação
			If cTipGuia $ "02|06" .AND. BD5->BD5_REGATE == "1"
				
				If !Empty(BD5->BD5_GUIINT)
					
					BE4->(dbSetOrder(1))
					
					If BE4->(DbSeek(xFilial("BE4")+BD5->BD5_GUIINT))
						
						If  ! (Len(PLSPACINT(cMatric,dData,.F., .T., ,AllTrim(BD6->BD6_HORPRO))) > 0)
							
							AaDd(aCodCri,{__aCdCri213[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
							
							// Alias e caminho da critica.
							PLSCOMPCRI(aCodCri,"BE4")
							aRet := Eval(__bRetErr,"BE4",cOpeOri)
						Endif
						
					Endif
					
				Else
					
					BE4->(dbSetOrder(7))
					If BE4->(DbSeek(xFilial("BE4")+cSenhaAut))
						
						If ! (PLSPACINT(cMatric,dData,.F., , , AllTrim(BD6->BD6_HORPRO)))
							
							AaDd(aCodCri,{__aCdCri213[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
							
							// Alias e caminho da critica.
							PLSCOMPCRI(aCodCri,"BE4")
							aRet := Eval(__bRetErr,"BE4",cOpeOri)
						Endif
						
					Endif
					
				Endif
				
			Else
				
				BE4->(dbSetOrder(7))
				If BE4->(DbSeek(xFilial("BE4")+cSenhaAut)) .and. cTipGuia $ "03|05"
					
					If !(PLSPACINT(cMatric,dData,.F., , ,AllTrim(BD6->BD6_HORPRO)))
						
						AaDd(aCodCri,{__aCdCri213[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
						
						// Alias e caminho da critica.
						PLSCOMPCRI(aCodCri,"BE4")
						
						aRet := Eval(__bRetErr,"BE4",cOpeOri)
					Endif
					
				Endif
				
			Endif
			
		EndIf
		
		RestArea(aAreaIntBE4)
		
	EndIf
	//Verifico se existe classe do tipo tratamento seriado e aplico a regra de tratamento seriado
	//onde um procedimento não pode ser executado mais de uma vez na mesma data, para o mesmo beneficiário,
	//executado pelo mesmo prestador.
	If PLSPOSGLO(PLSINTPAD(),__aCdCriPTS[1],__aCdCriPTS[2],cLOCALExec)
		
		BJE->(DbSetOrder(5))
		
		If BJE->(MsSeek(xFilial("BJE") + PLSINTPAD() + "2")) //2 = tipo seriado
			
			aClasSeri := PLCLASERI("2")
			
			//garantir o posicionamneto na BR8
			aAreaBR8z := {}
			aAreaBR8z := BR8->(GetArea())
			BR8->(DbSetOrder(1))
			BR8->(MsSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO))) //.AND. Ascan(aClasSeri, BR8->BR8_CLASSE) > 0
			
			If !lVerWeb
				
				If !EMPTY(cDente) .AND. cAliasCab == "BE1"
					
					cTipGuia := "1"
					cAliasCab := "BEA"
					
				ElseIf  cAliasCab == "BE1"
					
					cTipGuia  := "2"
					cAliasCab := "BEA"
					
				Elseif cTipGuia == "03"
					
					cTipGuia := "3"
				EndIf
			Else
				
				If cTipGuia  == "2"
					
					cAliasCab := "BEA"
				ElseIf cTipGuia  == "3"
					
					cAliasCab := "BE4"
				ElseIf cTipGuia  == "4"
					
					cAliasCab := "B0D"
				EndIf
			EndIf
			
			If LEN(aDadRda) >= 2
				//Verifica se a regra se aplica das guias de atendimento
				If !PLVALPRSE(cCodPro, aDadRda[2], cMatric, dData, aClasSeri, cTipGuia, cCdTbPd, lReembolso)
					
					AaDd(aCodCri,{__aCdCriPTS[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
					
					// Alias e caminho da critica.
					PLSCOMPCRI(aCodCri,cAliasCab)
					
					If lReembolso
						cAliasCab := "B44"
					EndIf
					
					If LEN(aRet) != 4
						aRet := Eval(__bRetErr,cAliasCab,cCodPro)
					Else
						aRet[2] := ACLONE(aCodCri)
					EndIf
					//Verifica se a regra se aplica no nível do processamento de contas (BD6)
				ElseIf PLSEXIBD6(cMatric, dData, cCdTbPd, cCodPro, aDadRda[2], BD6->(BD6_CODOPE + BD6_CODPEG + BD6_CODLDP + BD6_NUMERO))
					
					AaDd(aCodCri,{__aCdCriPTS[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
					
					// Alias e caminho da critica.
					PLSCOMPCRI(aCodCri,"BD6")
					
					If LEN(aRet) != 4
						aRet := Eval(__bRetErr,"BD6",cCodPro)
					Else
						aRet[1] := .F.
						aRet[2] := ACLONE(aCodCri)
					EndIf
				EndIf
			EndIf
			//Limpa o array _aDadProc utilizado na função PLVALPRSE
			PLIMPAVAR()
			RestArea(aAreaBR8z)
		EndIf
	EndIf
	
	//Crítica para validar o valor apresentado com o valor negociado na auditoria
	If lMudFase
		
		If PLSPOSGLO(PLSINTPAD(),__aCdCri208[1],__aCdCri208[2])
			
			aRetAnx := PlGetaAnex()
			
			If EmpTy(aRetAnx)
				
				If cTipGuia  == "02"
					cGuiPri := AllTrim(BD5->BD5_GUIPRI)
				ElseIf cTipGuia  == "05"
					cGuiPri := AllTrim(BE4->BE4_GUIINT)
				EndIf
				
				aGuiRef	:= PLS790VGOP(cTipGuia, cGuiPri)
				
				B53->(DbSetOrder(1)) //B53_FILIAL+B53_NUMGUI+B53_ORIMOV
				For nIz := 1 To Len(aGuiRef)
					
					If B53->(DbSeek(xFilial("B53")+aGuiRef[nIz]))
						
						B72->(DbSetOrder(1)) //B72_FILIAL+B72_ALIMOV+B72_RECMOV+B72_SEQPRO+B72_CODGLO+B72_CODPAD+B72_CODPRO
						If B72->(DbSeek(xFilial("B72")+B53->B53_ALIMOV + AllTrim(B53->B53_RECMOV)))
							lOkAnx := .T.
							While !B72->(Eof()) .And. xFilial("B72") + B53->(B53_ALIMOV + B53_RECMOV) == B72->(B72_FILIAL + B72_ALIMOV + B72_RECMOV)
								If B72->B72_PARECE == "0"
									aadd(aProcAnx, {B72->B72_CODPRO, B72->B72_CODPAD, B72->B72_VLRAUT})
								EndIf
								
								B72->(DbSkip())
							End
						EndIf
					EndIf
				Next
				aRetAnx := {lOkAnx, aProcAnx}
				PlSetaAnex(aRetAnx)
			EndIf
			
			If aRetAnx[1]
				For nIz := 1 To Len(aRetAnx[2])
					If cCodPro == aRetAnx[2][nIz][1] .AND. cCdTbPd == aRetAnx[2][nIz][2] .AND. BD6->BD6_VLRAPR <> aRetAnx[2][nIz][3]
						AaDd(aCodCri,{__aCdCri208[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
						// Alias e caminho da critica.
						PLSCOMPCRI(aCodCri,"B72")
						aRet := Eval(__bRetErr,"B72",cCdTbPd + cCodPro)
						Exit
					EndIf
				Next
			EndIf
		EndIf
	EndIf
	
	//TODO - REVER ESTE PONTO - lPasDiret e cTipGuia != '03'
	//Atenção - este ajuste foi efetuado para pode aprovar procedimentos que não estão na cobertura - BRV, mas que foram aprovados pela 
	//Auditoria, como em casos de Ordem Judicial. Será necessário rever o fonte para prever essa situação e realizar ajuste
	//definitivo, considerando essa situação. O saldo foi implementado, para controle do saldo.
	if (!aRet[1] .and. lPasDiret) .and. cTipGuia != '03'
		
		aRet[1] := .t.
		aRet[2] := {}
		
		if BE2->(fieldPos("BE2_SALDO")) > 0
		
			nSaldo := 0
			BE2->(dbSetOrder(6))
			
			if BE2->(dbSeek(xFilial ("BE2") + cChavLib + cCdTbPd + cCodPro))  
				nSaldo := BE2->BE2_SALDO
			endIf
			
			if nQtd > nSaldo
			
				PLSPOSGLO(PLSINTPAD(),__aCdCri162[1],__aCdCri162[2],cLOCALExec,'1',cTpLocExec)
				
				aadd(aCodCri,{__aCdCri162[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
				aadd(aCodCri,{""   ,STR0030, Str(nSaldo, 6)       , "","",cCdTbPd,cCodPro}) //"Quantidade permitida para o procedimento foi excedida"		 			
				aadd(aCodCri,{""   ,STR0033, Str(nQtd, 6)		  , "","",cCdTbPd,cCodPro}) //"Quantidade solicitada"
				aadd(aCodCri,{""   ,STR0034, Str(nQtd - nSaldo ,6), "","",cCdTbPd,cCodPro})	//"Quantidade Ultrapassada pelo usuario" 
			   			
			   	// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,"BEA")
			
				Eval(bRest)
				return( Eval(__bRetErr,"BEA",cCdTbPd + cCodPro) )
			endIf
			
		endIf
		
	endIf
	
	// Ponto de entrada apos checar regras de cobertura e direitos de execucao do prestador e solicitante
	// Obs: existe uma documentacao dizendo os parametros recebidos e os de retorno.
	If ExistBlock("PLSAUT02")
		
		//aDadRDA[02] - cCodRDA
		//aDadRDA[12] - cCodLoc
		//aDadRDA[13] - cLOCAL
		//aDadRDA[14] - cOpeRDA
		//aDadRDA[15] - cCodEsp
		aRet := ExecBlock("PLSAUT02",.F.,.F.,{aRet,dData,cHora,cCdTbPd,cCodPro,nQtd,cCid,cLOCALExec,cOpeSol,cCodPRFSol,;
												IIf(Len(aDadRDA)>=14,aDadRDA[14],""),IIf(Len(aDadRDA)>=2,aDadRDA[02],""),;
												IIf(Len(aDadRDA)>=12,aDadRDA[12],""),IIf(Len(aDadRDA)>=13,aDadRDA[13],""),;
												IIf(!Empty(cCodEsp),cCodEsp,IIf(Len(aDadRDA)>=15,aDadRDA[15],"")),cOpeUsr,cMatrUsr,cPadInt,aDadUsr,aDadRda,;
												cTpLocExec,cAteRNA,cTipGuia})
		
	EndIf
	
	// Restaura posicionamento
	Eval(bRest)
	
Return(aRet)

/*/{Protheus.doc} PLSAUTPDIR
Verifica se usuario tem direito a um determinado proc.
@type function
@author tuliocesar
@since 20.04.00
cMatrUsr, caracter, Matricula do Usuario
cCdTbPd , caracter, Codigo Tab Padrao
cCodPro , caracter, Codigo Procedimento
aDadusr , array   , Dados do Usuario
@version 1.0
/*/
Function PLSAUTPDIR(cOpeUsr,cMatrUsr,cCdTbPd,cCodPro,aDadUsr,dData,cHora,nRegBD6,aDadRDA,lTratRDA,cCid,;
					nQtd,cLOCALExec,cOpeSol,cCodPRFSol,cGuiaOpe,cGuiaEmp,cCodPla,cVersao,lProdPr,aProdVinc,nIndPV,cSequen,;
					cNumeroGuia,cTpLocExec,cFaces,cGrpInt,aObsolet,cRdaEDI,cAreaAbr,cDente,aFaces,cCodEsp,aQtdBrow,aVldGen,;
					cChavGui,lTratSolic,lTratExe,aBD7,cEspSol,cEspExe)

LOCAL cSexo     	:= aDadUsr[25]
LOCAL nIdade    	:= aDadUsr[27]
LOCAL cTipCEmp  	:= aDadUsr[08]
LOCAL cConEmp   	:= aDadUsr[09]
LOCAL dDatCar   	:= aDadUsr[28]
LOCAL cVerCon   	:= aDadUsr[39]
LOCAL cSubCon   	:= aDadUsr[41]
LOCAL cOpeRda   	:= IF(lTratRDA,aDadRDA[14],"")
LOCAL cCodRda   	:= IF(lTratRDA,aDadRDA[02],"")
LOCAL cVerSub   	:= aDadUsr[42]
LOCAL cConsPad      := ""
LOCAL cDesDen		:= ""
LOCAL nNiveis
LOCAL nInd		    := 1
LOCAL nI			:= 1
LOCAL nX			:= 1
LOCAL bAddCriPad	:= { || PLSPOSGLO(PLSINTPAD(),__aCdCri001[1],__aCdCri001[2],cLOCALExec,nil,cTpLocExec),  aadd(aCodCri,{__aCdCri001[1],PLSBCTDESC(),cCdTbPd+"-"+cCodPro,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro}) }
LOCAL aRetFun
LOCAL cCodInt   	:= Subs(cOpeUsr+cMatrUsr,atCodOpe[1],atCodOpe[2])
LOCAL cCodEmp   	:= Subs(cOpeUsr+cMatrUsr,atCodEmp[1],atCodEmp[2])
LOCAL cMatric   	:= Subs(cOpeUsr+cMatrUsr,atMatric[1],atMatric[2])
LOCAL cTipoReg  	:= Subs(cOpeUsr+cMatrUsr,atTipReg[1],atTipReg[2])
LOCAL cFilBAQ   	:= xFilial("BAQ")
LOCAL lCobProd
LOCAL lCobGCP
LOCAL cChave        := ""
LOCAL cAliCri		:= ""
LOCAL lFlag         := .T.
LOCAL lEntrou 		:= .F.
LOCAL aPerio        := {}
LOCAL aQtd		    := {}
LOCAL aOldRet		:= {}
Local lCrSexIda     := .F.
Local aRetRDA       := { "" }
Local cAnaGlo       := GetNewPar("MV_PLSGLAN","035")
DEFAULT lTratRDA    := .T.
DEFAULT cOpeSol     := ""
DEFAULT cCodPRFSol  := ""
DEFAULT cGuiaOpe    := ""
DEFAULT cGuiaEmp    := ""
DEFAULT cCodPla     := ""
DEFAULT cVersao     := ""
DEFAULT lProdPr     := .T.
DEFAULT cSequen     := ""
DEFAULT cNumeroGuia := ""
DEFAULT cTpLocExec  := ""
DEFAULT cFaces		:= ""
DEFAULT cGrpInt		:= ""
DEFAULT aObsolet 	:= {}
DEFAULT cRdaEDI     := ""
DEFAULT cAreaAbr	:= ""
DEFAULT cDente	    := ""
DEFAULT aFaces		:= {}
DEFAULT cCodEsp     := ""
DEFAULT aQtdBrow	:= {}
DEFAULT aVldGen  	:= {}
DEFAULT cChavGui    := ""
DEFAULT lTratSolic  := .T.
DEFAULT lTratExe    := .F.
DEFAULT aBD7		:= {}
DEFAULT cEspSol		:= ''
DEFAULT cEspExe		:= ''
DEFAULT cHora		:= ''

If Empty(cCodEsp)
	cCodEsp  := IF(lTratRDA,aDadRDA[15],"")
Endif

If lProdPr
	lCobProd := aDadUsr[34] == "1"
	lCobGCP  := aDadUsr[35] == "1"
	cConsPad := aDadUsr[49]
Else
	lCobProd := aProdVinc[nIndPV,3]=="1"
	lCobGCP  := aProdVinc[nIndPV,4]=="1"
	cConsPad := aProdVinc[nIndPV,5]
Endif

// Monta variaveis de apoio...
__aNiveis := PLSESPNIV(cCdTbPd)
nNiveis   := (__aNiveis[1]+1)

//Posiciona na glosa...
if ! PLSPOSGLO(PLSINTPAD(),__aCdCri001[1],__aCdCri001[2],cLOCALExec,nil,cTpLocExec,iif(__aCdCri001[1]$cAnaGlo,'1','0')) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri001[1]} )
	
	coNout('Niveis nao validados B1E|BAQ|BFG|BFE|BFD|BFC|BT8|BT7|BB2|BRV|BR8|BAQ')
	
	return(Eval(__bRetAut,BR8->BR8_AUTORI,"BR8",BR8->(BR8_CODPAD+BR8_CODPSA)))
endIf

// Niveis a serem verificados e suas ordens de prioridade...
// 0o.  - B1E - Odontologico
// 1o.  - BAQ - Cabecalho Especialidade (Idade Minima/Maximo e Sexo)
// 2o.  - BFG - Cobertura Usuario
// 3o.  - BFE - Grupo Cobertura Usuario
// 4o.  - BFD - Cobertura Familia
// 5o.  - BFC - Grupo Cobertura Familia
// 6o.  - BT8 - Cobertura Grupo/Empresa...
// 7o.  - BT7 - Grupo Cobertura Grupo/Empresa
// 8o.  - BB2 - Cobertura do Produto
// 9o.  - BRV - Grupo Cobertura Produto
// 10o. - BR8 - Tabela Padrao (somente se BI3_TODOS estiver sim)
// 11o. - BAQ - Cabecalho Especialidade (Idade Minima/Maxima e Sexo)

If lTratRDA
	
	BAQ->(DbSetOrder(1))
	If ! BAQ->(MsSeek(cFilBAQ+cOpeRda+cCodEsp))
		Conout(STR0081+" ["+cFilBAQ+cOpeRda+cCodEsp+"] "+STR0082) //"PLS - Chave"###"nao localizado no cadastro de especialidade"
	Else
		
		aRetRDA := PlsRetRDA(cOpeRda,cCodEsp,aDadRDA)
		
		// quando estiver =1 iremos fazer a validação na funcao PLSTratExe para que seja analisado no executante que o sistema aprovou
		// tambem testo o !lTratExe pois o tratamento do PLSVLDESP quando "MV_PLSCTES" == 0 so ocorre na plstratexe
		If GetNewPar("MV_PLSCTES","0") == "0"  .or. !lTratExe
			//[1]	   - Alias
			//[2][1] - Idade Minima
			//[2][2] - Idade Maxima
			//[2][3] - Sexo Perm.
			aRetFun := PLSVLDESP( nIdade,aRetRDA[2][1],aRetRDA[2][2],aRetRDA[2][3],cSexo,cLOCALExec,cCdTbPd,cCodPro,;
								BAQ->BAQ_CODESP,BAQ->BAQ_DESCRI,aRetRDA[1],lTratSolic,lTratExe,aDadUsr[43]<>'99',cDente,cFaces,aRetRDA)
			If ! aRetFun[1]
				
				For nInd := 1 To Len(aRetFun[2])
					AaDd(aCodCri,{aRetFun[2,nInd,1],aRetFun[2,nInd,2],aRetFun[2,nInd,3],aRetFun[2,nInd,4],aRetFun[2,nInd,5],cCdTbPd,cCodPro})
				Next
				// Liga flag para que nas proximas validacoes, caso nao haja mais critica,
				// possa identificar que houve critica de idade/sexo e retornar erro.
				lCrSexIda := .T.
			Endif
		Endif
	Endif
Endif

// (BOR) - Subcontrato x rede de atendimento
If  cTipCEmp == "2"
	
	If PLSALIASEX("BOR") .And. BOR->(FieldPos("BOR_BLOCOP")) > 0 .and. BOR->(FieldPos("BOR_PERM")) > 0
		
		BOR->(DbSetOrder(1))
		If !Empty(cCodRDA) .and. BOR->(MsSeek(xFilial("BOR")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodRDA))
			
			If 	BOR->BOR_PERM == "1" .And. PLSPOSGLO(PLSINTPAD(),__aCdCri100[1],__aCdCri100[2],cLOCALExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri100[1]} )
				AaDd(aCodCri,{__aCdCri100[1],__aCdCri100[2],"","","",cCdTbPd,cCodPro})
				
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,"BOR")
				
				Return(Eval(__bRetErr,"BOR",cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodRDA))
			Endif
			
		Endif
		
		If !Empty(cRdaEDI) .and. BOR->(MsSeek(xFilial("BOR")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+alltrim(cRdaEDI)))
			
			If 	BOR->BOR_PERM == "1" .and. PLSPOSGLO(PLSINTPAD(),__aCdCri100[1],__aCdCri100[2],cLOCALExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri100[1]} )
			
				aadd(aCodCri,{__aCdCri100[1],__aCdCri100[2],"","","",cCdTbPd,cCodPro})
				
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,"BOR")
				
				Return(Eval(__bRetErr,"BOR",cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cRdaEDI))
			Endif
		Endif
		
	Endif
Endif

//BFG - Cobertura Usuario...
If aDadUsr[29] == "1"
	
	aRetFun := PLSVLDGEN(__aNiveis,nNiveis,"BFG",cCodInt+cCodEmp+cMatric+cTipoReg+cCdTbPd,cCodPro,cSexo,cCodInt,;
						dData,cHora,dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,;
						cLOCALExec,aDadRda,nIdade,cOpeSol,cCodPRFSol,lTratRda,cGuiaOpe,cGuiaEmp,cCodPla,;
						cVersao,cNumeroGuia,cTpLocExec,cFaces,nil,nil,cRdaEDI,cAreaAbr,cDente,aFaces,aQtdBrow,;
						aVldGen,cChavGui,cSequen,aBD7,cEspSol,cEspExe)
	
	If aRetFun[1]
		// Nao houve criticas neste nivel, mas houve critica de idade/sexo
		If aRetFun[2,1] .And. lCrSexIda
			Return(Eval(__bRetErr,aRetRDA[1],cCodInt+cCodesp))
		Else
			Return(aRetFun[2])
		EndIf
	Endif
Endif

//BFE - Grupo Cobertura Usuario...
If aDadUsr[30] == "1"
	
	aRetFun := PLSVLDGRU("BFE",cCodInt+cCodEmp+cMatric+cTipoReg,cSexo,cCodInt,dData,cHora,dDatCar,cCdTbPd,cCodPro,;
						nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,cLOCALExec,aDadRda,nIdade,cOpeSol,cCodPRFSol,lTratRda,;
						cGuiaOpe,cGuiaEmp,cCodPla,cVersao,cNumeroGuia,cTpLocExec,cFaces,cAreaAbr,cDente,aFaces,aQtdBrow,;
						aVldGen,cChavGui,cRdaEdi,cSequen,aBD7,cEspSol,cEspExe)
	
	If aRetFun[1]
		If aRetFun[2,1] .And. lCrSexIda // Nao houve criticas neste nivel, mas houve critica de idade/sexo
			Return(Eval(__bRetErr,aRetRDA[1],cCodInt+cCodesp))
		Else
			Return(aRetFun[2])
		EndIf
	Endif
Endif

//BFD - Cobertura Familia...
If aDadUsr[32] == "1"
	
	aRetFun := PLSVLDGEN(__aNiveis,nNiveis,"BFD",cCodInt+cCodEmp+cMatric+cCdTbPd,cCodPro,cSexo,cCodInt,;
						dData,cHora,dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,;
						cLOCALExec,aDadRda,nIdade,cOpeSol,cCodPRFSol,lTratRda,cGuiaOpe,cGuiaEmp,cCodPla,;
						cVersao,cNumeroGuia,cTpLocExec,cFaces,nil,nil,cRdaEDI,cAreaAbr,cDente,aFaces,aQtdBrow,;
						aVldGen,cChavGui,cSequen,aBD7,cEspSol,cEspExe)
	If aRetFun[1]
		If aRetFun[2,1] .And. lCrSexIda // Nao houve criticas neste nivel, mas houve critica de idade/sexo
			Return(Eval(__bRetErr,aRetRDA[1],cCodInt+cCodesp))
		Else
			Return(aRetFun[2])
		EndIf
	Endif
Endif

//BFC - Grupo Cobertura Familia...
If aDadUsr[33] == "1"
	
	aRetFun := PLSVLDGRU("BFC",cCodInt+cCodEmp+cMatric,cSexo,cCodInt,dData,cHora,dDatCar,cCdTbPd,cCodPro,;
						nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,cLOCALExec,aDadRda,nIdade,cOpeSol,cCodPRFSol,lTratRda,;
						cGuiaOpe,cGuiaEmp,cCodPla,cVersao,cNumeroGuia,cTpLocExec,cFaces,cAreaAbr,cDente,aFaces,aQtdBrow,;
						aVldGen,cChavGui,cRdaEdi,cSequen,aBD7,cEspSol,cEspExe)
	
	If aRetFun[1]
		If aRetFun[2,1] .And. lCrSexIda // Nao houve criticas neste nivel, mas houve critica de idade/sexo
			Return(Eval(__bRetErr,aRetRDA[1],cCodInt+cCodesp))
		Else
			Return(aRetFun[2])
		EndIf
	Endif
Endif

//BT8 - Cobertura Subcontrato x Produto
If  cTipCEmp == "2"
	
	If aDadUsr[50] == "1"
		
		aRetFun := PLSVLDGEN(__aNiveis,nNiveis,"BT8",cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPla+cVersao+cCdTbPd,cCodPro,;
							cSexo,cCodInt,dData,cHora,dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,;
							cLOCALExec,aDadRda,nIdade,cOpeSol,cCodPRFSol,lTratRda,cGuiaOpe,cGuiaEmp,cCodPla,cVersao,;
							cNumeroGuia,cTpLocExec,cFaces,nil,nil,cRdaEDI,cAreaAbr,cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cSequen,aBD7,cEspSol,cEspExe)
		If aRetFun[1]
			If aRetFun[2,1] .And. lCrSexIda // Nao houve criticas neste nivel, mas houve critica de idade/sexo
				Return(Eval(__bRetErr,aRetRDA[1],cCodInt+cCodesp))
			Else
				Return(aRetFun[2])
			EndIf
		Endif
	Endif
	
	//BT7 - Grupo Cobertura Subcontrato x Produto
	If aDadUsr[51] == "1"
		
		aRetFun := PLSVLDGRU("BT7",cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPla+cVersao,cSexo,cCodInt,dData,cHora,;
							dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,cLOCALExec,aDadRda,;
							nIdade,cOpeSol,cCodPRFSol,lTratRda,cGuiaOpe,cGuiaEmp,cCodPla,cVersao,cNumeroGuia,;
							cTpLocExec,cFaces,cAreaAbr,cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cRDAEdi,cSequen,aBD7,cEspSol,cEspExe)
		
		If aRetFun[1]
			If aRetFun[2,1] .And. lCrSexIda // Nao houve criticas neste nivel, mas houve critica de idade/sexo
				Return(Eval(__bRetErr,aRetRDA[1],cCodInt+cCodesp))
			Else
				Return(aRetFun[2])
			EndIf
		Endif
	Endif
	
Endif

//(BT4) - rede de referenciada
If  cTipCEmp <> "2" //pessoa fisica
	
	If PLSALIASEX("BT4") .and. BT4->(FieldPos("BT4_PERM")) > 0
		
		BT4->(DbSetOrder(1))
		
		If !Empty(cCodRDA) .and. BT4->(MsSeek(xFilial("BT4")+cCodInt+cCodPla+cVersao+cCodRDA))
			
			If 	BT4->BT4_PERM == "1" .And. PLSPOSGLO(PLSINTPAD(),__aCdCri101[1],__aCdCri101[2],cLOCALExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri101[1]} )
				aadd(aCodCri,{__aCdCri101[1],__aCdCri101[2],"","","",cCdTbPd,cCodPro})
				
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,"BT4")
				
				Return(Eval(__bRetErr,"BT4",cCodInt+cCodPla+cVersao+cCodRDA))
			Endif
			
		Endif
		
		If !Empty(cRdaEDI) .and. BT4->(MsSeek(xFilial("BT4")+cCodInt+cCodPla+cVersao+alltrim(cRdaEDI)))
			
			If 	BT4->BT4_PERM == "1" .And. PLSPOSGLO(PLSINTPAD(),__aCdCri101[1],__aCdCri101[2],cLOCALExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri101[1]} )
				
				aadd(aCodCri,{__aCdCri101[1],__aCdCri101[2],"","","",cCdTbPd,cCodPro})
				
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,"BT4")
				
				Return(Eval(__bRetErr,"BT4",cCodInt+cCodPla+cVersao+cRdaEDI))
			Endif
			
		Endif
	Endif
Endif

//BB2 - Cobertura Produto...
If lCobProd
	
	// Grupo de Internacao Produto...
	SIX->(DbSetOrder(1))
	If SIX->(MsSeek("BYK7")) .And. BYK->(FieldPos("BYK_BENUTL")) > 0 .And. BYK->(FieldPos("BYK_CODPSA")) > 0 .And. BYK->(FieldPos("BYK_CODDOE")) > 0
		
		// Verifico se o produto NAO oferece cobertura a alguns tipos de internacoes|
		BYK->(DbSetOrder(7))
		cChave := xFilial("BYK")+cCodInt+cCodPla+cVersao+cGrpInt+"0"
		
		If  BYK->(MsSeek(cChave)) .and. !empty(cGrpInt)
			
			lFlag := .T. // por enquanto ele tem direito
			While !BYK->(Eof()) .and. BYK->(BYK_FILIAL+BYK_CODIGO+BYK_VERSAO+BYK_GRPINT+BYK_TIPINT+BYK_BENUTL) == cChave
				
				If  Empty(BYK->BYK_CODPSA) .And. Empty(BYK->BYK_CODDOE)
					lFlag := .F. // nao tem direito
					Exit
				Endif
				
				BYK->(DbSkip())
			Enddo
			
			If !lFlag
				PLSPOSGLO(PLSINTPAD(),__aCdCri085[1],__aCdCri085[2])
				aadd(aCodCri,{__aCdCri085[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
				
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,"BYK")
				
				Return(Eval(__bRetErr,"BYK",cCodInt+cCodPla+cVersao))
			Endif
		Endif
	Endif
	
	aRetFun := PLSVLDGEN(__aNiveis,nNiveis,"BB2",cCodInt+cCodPla+cVersao+cCdTbPd,cCodPro,;
						cSexo,cCodInt,dData,cHora,dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,;
						cLOCALExec,aDadRda,nIdade,cOpeSol,cCodPRFSol,lTratRda,cGuiaOpe,cGuiaEmp,cCodPla,cVersao,cNumeroGuia,;
						cTpLocExec,cFaces,nil,nil,cRdaEDI,cAreaAbr,cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cSequen,aBD7,cEspSol,cEspExe)
	If aRetFun[1]
		If aRetFun[2,1] .And. lCrSexIda // Nao houve criticas neste nivel, mas houve critica de idade/sexo
			Return(Eval(__bRetErr,aRetRDA[1],cCodInt+cCodesp))
		Else
			Return(aRetFun[2])
		EndIf
	Endif
Endif

//BRV - Grupo Cobertura Produto...
If lCobGCP
	
	aRetFun := PLSVLDGRU("BRV",cCodInt+cCodPla+cVersao,cSexo,cCodInt,dData,cHora,;
						dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,cLOCALExec,aDadRda,;
						nIdade,cOpeSol,cCodPRFSol,lTratRda,cGuiaOpe,cGuiaEmp,cCodPla,cVersao,cNumeroGuia,;
						cTpLocExec,cFaces,cAreaAbr,cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cRdaEDI,cSequen,aBD7,cEspSol,cEspExe)
	
	If aRetFun[1]
		If aRetFun[2,1] .And. lCrSexIda // Nao houve criticas neste nivel, mas houve critica de idade/sexo
			Return(Eval(__bRetErr,aRetRDA[1],cCodInt+cCodesp))
		Else
			Return(aRetFun[2])
		EndIf
	Endif
Endif

//Ultimo Nivel - Tabela Padrao (sempre pesquisa no item)
If BR8->BR8_BENUTL == "1" .And. cConsPad <> "0"
	
	// Testa Idade Maxima/Minima, Sexo...
	aQtd    	:= PlRetPaQtd("BR8")
	aPerio	 	:= PlRetPaPer("BR8")
	nPerioPer 	:= BR8->BR8_PERIOD
	cUniPerio 	:= BR8->BR8_UNPERI
	
	//Se a periodicidade varia por idade
	
	If BR8->BR8_DIFIDA = '1'
		cChavePer := BR8->(BR8_FILIAL+BR8_CODPAD+BR8_CODPSA)
		aRetIdade := PLBUSDIFID("BR8",cChavePer,aDadUsr[26],nPerioPer,cUniPerio)
		nPerioPer := aRetIdade[1]
		cUniPerio := aRetIdade[2]
	End If
	
	aRetFun := PLSVLDAut(nIdade,BR8->BR8_IDAMIN,BR8->BR8_IDAMAX,BR8->BR8_SEXO,cSexo,;
						{BR8->BR8_UNCAR,BR8->BR8_CARENC,"1",BR8->BR8_CLACAR,cCodInt,dDatCar,.F.},dData,cHora,dDatCar,;
						cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,BR8->BR8_NIVEL,;
						BR8->BR8_QTD,BR8->BR8_UNCA,nPerioPer,cUniPerio,BR8->BR8_AUTORI,;
						cLOCALExec,aDadRDA,cOpeSol,cCodPRFSol,lTratRda,cGuiaOpe,cGuiaEmp,cCodPla,cVersao,cNumeroGuia,cTpLocExec,;
						cFaces,"BR8",BR8->(BR8_FILIAL+BR8_CODPAD+BR8_CODPSA),aQtd,aPerio,cRdaEDI,cAreaAbr,cDente,aFaces,aQtdBrow,;
						aVldGen,cChavGui,cSequen,aBD7,cEspSol,cEspExe,Iif(BR8->(FieldPos('BR8_UNIMIN')) > 0,BR8->BR8_UNIMIN,''),;
						Iif(BR8->(FieldPos('BR8_UNIMAX')) > 0,BR8->BR8_UNIMAX,''))
	
	If ! aRetFun[1]
		For nInd := 1 To Len(aRetFun[2])
			If !PLSCHKExi(aCodCri,aRetFun[2,nInd,1]+cCodPro)
				aadd(aCodCri,{aRetFun[2,nInd,1],aRetFun[2,nInd,2],aRetFun[2,nInd,3],aRetFun[2,nInd,4],aRetFun[2,nInd,5],cCdTbPd,cCodPro,If(Len(aRetFun[2,nInd])>=8,aRetFun[2,nInd,8],'')})
			EndIf
		Next
		Return(Eval(__bRetErr,"BR8",BR8->(BR8_CODPAD+BR8_CODPSA)))
	Endif
	
	// Procedimento autorizado...
	If lCrSexIda // Nao houve criticas neste nivel, mas houve critica de idade/sexo
		Return(Eval(__bRetErr,aRetRDA[1],cCodInt+cCodesp))
	Else
		Return(Eval(__bRetAut,BR8->BR8_AUTORI,"BR8",BR8->(BR8_CODPAD+BR8_CODPSA)))
	EndIf
	
ElseIf Len(aOldRet) > 0
	
	Return(aOldRet)

ElseIf cConsPad == "0"
	
	If PLSCHKCRI( {'BAU',cCodRda,__aCdCri001[1]} )
		
		If aScan(aCodCri,{|x|  x[1] == __aCdCri001[1] }) == 0
			Eval(bAddCriPad)
			
			// Alias e caminho da critica.
			PLSCOMPCRI(aCodCri,"BI3")
		Endif
		
		Return(Eval(__bRetErr,"BI3",BI3->(BI3_CODINT+BI3_CODIGO+BI3_VERSAO)))
	Else
		Return(Eval(__bRetAut,BR8->BR8_AUTORI,"BR8",BR8->(BR8_CODPAD+BR8_CODPSA)))
	Endif
	
ElseIf cConsPad <> "0" .And. BR8->BR8_BENUTL == "0"
	
	If PLSCHKCRI( {'BAU',cCodRda,__aCdCri001[1]} )
		
		If aScan(aCodCri,{|x|  x[1] == __aCdCri001[1] }) == 0
			Eval(bAddCriPad)
			// Alias e caminho da critica.
			PLSCOMPCRI(aCodCri,"BR8")
		Endif
		
		Return(Eval(__bRetErr,"BR8",BR8->(BR8_CODPAD+BR8_CODPSA)))
	Else
		Return(Eval(__bRetAut,BR8->BR8_AUTORI,"BR8",BR8->(BR8_CODPAD+BR8_CODPSA)))
	Endif
	
Endif

// Caso nao autorize retorna o erro de nao autorizado padrao...
Eval(bAddCriPad)

// Alias e caminho da critica.
PLSCOMPCRI(aCodCri,"BR8")
	
Return(Eval(__bRetErr,"BR8",BR8->(BR8_CODPAD+BR8_CODPSA)))

/*/{Protheus.doc} PLSGRUCOB
Tratamento para cobertura dentro de um Grupo de Cobertura
@type function
@author tuliocesar
@since 20.04.00
@version 1.0
/*/
Function PLSGRUCOB(cCodInt,cCodGru,cCdTbPd,cCodPro,nIdade,cSexo,dData,cHora,dDatCar,nRegBD6,cOpeUsr,cMatrUsr,;
		aDadUsr,cCid,nQtd,cLOCALExec,aDadRda,cOpeSol,cCodPRFSol,lTratRda,cGuiaOpe,cGuiaEmp,cCodPla,;
		cVersao,cNumeroGuia,cTpLocExec,cFaces,cAlias,cChaveAux,cAreaAbr,cDente,aFaces,aQtdBrow,aVldGen,;
		cChavGui,cRdaEDI,cSequen,aBD7,cEspSol,cEspExe,lMenorNiv)
	
	LOCAL bRest     := { || If(!Empty(cOldAlias),(DbSelectArea(cOldAlias),DbSetOrder(nOldOrdem),DbGoTo(nOldRecno)),nil) }
	LOCAL cOldAlias := Alias()
	LOCAL nOldOrdem := IndexOrd()
	LOCAL nOldRecno := Recno()
	LOCAL lSeekVin
	LOCAL nNiveis   := (__aNiveis[1]+1)
	LOCAL cGruVin
	LOCAL aRetFun
	LOCAL bAddCriPad:= { || PLSPOSGLO(PLSINTPAD(),__aCdCri001[1],__aCdCri001[2],cLOCALExec,nil,cTpLocExec), aadd(aCodCri,{__aCdCri001[1],PLSBCTDESC(),cCdTbPd+"-"+cCodPro,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro}) }
	
	DEFAULT lTratRda := .T.
	DEFAULT cGuiaOpe := ""
	DEFAULT cGuiaEmp := ""
	DEFAULT cCodPLa  := ""
	DEFAULT cVersao  := ""
	DEFAULT cNumeroGuia := ""
	DEFAULT cTpLocExec  := ""
	DEFAULT cFaces		:= ""
	DEFAULT cAlias      := ""
	DEFAULT cChaveAux   := ""
	DEFAULT cAreaAbr	:= ""
	DEFAULT cDente		:= ""
	DEFAULT aFaces      := {}
	DEFAULT aQtdBrow	:= {}
	DEFAULT aVldGen		:= {}
	DEFAULT cChavGui	:= ""
	DEFAULT cRdaEDI     := ""
	DEFAULT cSequen		:= ""
	DEFAULT aBD7		:= {}
	DEFAULT cEspSol 	:= ''
	DEFAULT cEspExe		:= ''
	DEFAULT lMenorNiv	:=.F.
	// Valida no grupo de cobertura...
	aRetFun := PLSVLDGEN(__aNiveis,nNiveis,"BG8",cCodInt+cCodGru+cCdTbPd,cCodPro,;
		cSexo,cCodInt,dData,cHora,dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,;
		cLOCALExec,aDadRda,nIdade,cOpeSol,cCodPRFSol,lTratRda,cGuiaOpe,cGuiaEmp,cCodPla,cVersao,;
		cNumeroGuia,cTpLocExec,cFaces,cAlias,cChaveAux,cRdaEDI,cAreaAbr,cDente,aFaces,aQtdBrow,aVldGen,cChavGui,;
		cSequen,aBD7,cEspSol,cEspExe,@lMenorNiv)
	If aRetFun[1]
		Eval(bRest)
		Return(aRetFun[2])
	Endif
	// Procura na TDE...
	BG7->(DbSetOrder(1))
	BG7->(MsSeek(xFilial("BG7")+cCodInt+cCodGru))
	
	If BG7->(Found())
		lSeekVin := ! Empty(BG7->BG7_GRUVIN)
		cGruVin  := BG7->BG7_GRUVIN
		// Procura no Grupo Vinculado...
		If lSeekVin
			// Valida no grupo de cobertura...
			aRetFun := PLSVLDGEN(__aNiveis,nNiveis,"BG8",cCodInt+cGruVin+cCdTbPd,cCodPro,;
				cSexo,cCodInt,dData,cHora,dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,;
				cLOCALExec,aDadRda,nIdade,cOpeSol,cCodPRFSol,lTratRda,cGuiaOpe,cGuiaEmp,cCodPla,cVersao,;
				cNumeroGuia,cTpLocExec,cFaces,cAlias,cChaveAux,cRdaEDI,cAreaAbr,cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cSequen,aBD7,cEspSol,cEspExe,lMenorNiv)
			If aRetFun[1]
				Eval(bRest)
				Return(aRetFun[2])
			Endif
		Endif
	Endif
	
	Eval(bRest)
Return("NCR") //Nao checado regras para este grupo de cobertura

/*/{Protheus.doc} PLSVLDAUT
Valida Idade, Sexo, Carencia, etc...
@type function
@author tuliocesar
@since 20.04.00
@version 1.0
/*/
Function PLSVLDAut(nIdade,nIdaMin,nIdaMax,cSexoSis,cSexoUsr,aCarencia,;
		dDatPro,cHora,dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,;
		cCid,nQtd,cNivel,nQtdPer,cUniPer,nPerioPer,cUniPerio,cAutori,cLOCALExec,aDadRDA,cOpeSol,cCodPRFSol,;
		lTratRda,cGuiaOpe,cGuiaEmp,cCodPla,cVersao,cNumeroGuia,cTpLocExec,cFaces,cAliasAut,cChaveAut,;
		aQtd,aPerio,cRdaEDI,cAreaAbr,cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cSequen,aBD7,cEspSol,cEspExe,;
		cUniMin,cUniMax)
	
	LOCAL lVldIda     := Eval({ || ( ( nIdade >= nIdaMin .And. nIdade <= nIdaMax ) .Or. ( nIdaMin == 0 .And. nIdaMax == 0 ) .Or. (!Empty(aDadUsr[45]) .And. aDadUsr[45] <> cOpeUsr) ) })
	LOCAL lVldSex     := Eval( { || cSexoSis $ "3, " .Or. cSexoUsr == cSexoSis .Or. Empty(cSexoUsr) } )
	LOCAL aRetPad     := {.T.,{}}
	LOCAL aSlvPad	   	:= {}
	LOCAL aCriticas   := {}
	LOCAL bRest       	:= { || If(!Empty(cOldAlias),(DbSelectArea(cOldAlias),DbSetOrder(nOldOrdem),DbGoTo(nOldRecno)),nil) }
	LOCAL cOldAlias   := Alias()
	LOCAL nOldOrdem   := IndexOrd()
	LOCAL nOldRecno   := Recno()
	LOCAL cCodEsp     	:= ""
	LOCAL cOpeRda     	:= ""
	LOCAL lFlag       	:= .F.
	LOCAL lQtdBYl	   	:= .F.
	LOCAL lQtdB05	   	:= .F.
	LOCAL lPerBYl	   	:= .F.
	LOCAL lVldAbr     	:= .T.
	LOCAL lTratQtd    := .T.
	LOCAL lTratPer    := .T.
	LOCAL lTratCar    := .T.
	LOCAL lTratGrpQd 	:= .T.
	LOCAL lNaoVldIda  := .F.
	LOCAL lNaoVldSex  := .F.
	LOCAL lNaoVldAbr  := .F.
	LOCAL lValGuiOpe  := .T.
	LOCAL lValGuiEmp  := .T.
	LOCAL lValGuiAud  := .T.
	LOCAL lAvalContr  := .T.
	LOCAL cAbrOpeRDA  := ""
	LOCAL cListAbrUsr  := ""
	LOCAL cCodRda	   := ""
	LOCAL nI 		   := 1
	LOCAL nForFac	   := 1
	LOCAL aGrpQtd	   := {0,0,{}}
	LOCAL nY		   := 1
	LOCAL cVldMatVid   := GetNewPar("MV_PLSMTVD", "1")
	LOCAL nDiasMax		:= 0
	LOCAL nQtdFaces    	:= 0
	LOCAL nQtdFSol		:= 0
	LOCAL nQtdFHis		:= 0
	LOCAL nQtdFGui		:= 0
	LOCAL nPerdQtd  	:= 0
	LOCAL cPerdUni  	:= ""
	LOCAL cConsPer		:= ""
	LOCAL lConsidPer  	:= (B05->( FieldPos("B05_CONPER") ) > 0 .AND. BYL->( FieldPos("BYL_CONPER") ) > 0)
	LOCAL lAutori		:= .F.
	LOCAL cChave		:= ""
	LOCAL lAte			:= Iif(IsInCallStack("PLSA090"),.T.,.F.)
	
	DEFAULT aDadRDA    := {}
	DEFAULT cOpeSol    := ""
	DEFAULT cCodPRFSol := ""
	DEFAULT lTratRDA   := .T.
	DEFAULT cGuiaOpe   := ""
	DEFAULT cGuiaEmp   := ""
	DEFAULT cCodPla    := ""
	DEFAULT cVersao    := ""
	DEFAULT cNumeroGuia:= ""
	DEFAULT cTpLocExec := ""
	DEFAULT cFaces     := ""
	DEFAULT cAliasAut  := ""
	DEFAULT cChaveAut  := ""
	DEFAULT aQtd       := {}
	DEFAULT aPerio	   := {}
	DEFAULT cRdaEDI    := ""
	DEFAULT cAreaAbr   := ""
	DEFAULT cDente	   := ""
	DEFAULT aFaces     := {}
	DEFAULT aQtdBrow   := {}
	DEFAULT aVldGen    := {}
	DEFAULT cChavGui   := ""
	DEFAULT cSequen	   := ""
	DEFAULT aBd7	   := {}
	DEFAULT cEspSol	   := ''
	DEFAULT cEspExe	   := ''
	DEFAULT cUniMin    := ''
	DEFAULT cUniMax    := ''
	// Existiam clientes que possuiam os campos BR8_UNIMIN E BR8_UNIMX na sua base preenchidos...
	// Estes campos são de quando o sistema foi iniciado... por isso precisavam de tratamento
	If !Empty(cUniMin) .and. nIdaMin > 0
		If cUniMin == '0'//dias
			nIdaMin := round(nIdaMin/365,2)
		Elseif cUniMin == '1'//meses
			nIdaMin := round(nIdaMin/12,2)
		Endif
		lVldIda     := Eval({ || ( ( nIdade >= nIdaMin .And. nIdade <= nIdaMax ) .Or. ( nIdaMin == 0 .And. nIdaMax == 0 ) .Or. (!Empty(aDadUsr[45]) .And. aDadUsr[45] <> cOpeUsr) ) })
	Endif
	
	If !Empty(cUniMax) .and. nIdaMax > 0
		If cUniMax == '0'//dias
			nIdaMax := round(nIdaMax/365,2)
		Elseif cUniMax == '1'//meses
			nIdaMax := round(nIdaMax/12,2)
		Endif
		lVldIda     := Eval({ || ( ( nIdade >= nIdaMin .And. nIdade <= nIdaMax ) .Or. ( nIdaMin == 0 .And. nIdaMax == 0 ) .Or. (!Empty(aDadUsr[45]) .And. aDadUsr[45] <> cOpeUsr) ) })
	Endif
	
	// Codigo da Rda
	cCodRda := IiF(lTratRDA,( IiF(Len(aDadRda)>2,aDadRda[2],"" ) ),"")
	// seto as variaveis que vao identificar quais regras eu devo checar na funcao generica de validacoes
	If Len(aVldGen) >= 1 .and. aVldGen[1] != nil
		lTratQtd     := aVldGen[1] //indica se devo checar a regra de quandtidade
	Endif
	If Len(aVldGen) >= 2 .and. aVldGen[2] != nil
		lTratPer     := aVldGen[2]//indica se devo checar a regra de periodicidade
	Endif
	If Len(aVldGen) >= 3 .and. aVldGen[3] != nil
		lTratCar     := aVldGen[3]//indica se devo checar a regra de carencia
	Endif
	If Len(aVldGen) >= 4 .and. aVldGen[4] != nil
		lTratGrpQd   := aVldGen[4]//indica se devo checar a regra de grupo de quantidade
	Endif
	If Len(aVldGen) >= 5 .and. aVldGen[5] != nil
		lNaoVldIda   := aVldGen[5]//indica se eu nao devo validar a Idade
	Endif
	If Len(aVldGen) >= 6 .and. aVldGen[6] != nil
		lNaoVldSex   := aVldGen[6]//indica se eu nao devo validar o sexo
	Endif
	If Len(aVldGen) >= 7 .and. aVldGen[7] != nil
		lNaoVldAbr   := aVldGen[7]//indica se eu nao devo validar a abrangencia
	Endif
	If Len(aVldGen) >= 8 .and. aVldGen[8] != nil
		lValGuiOpe   := aVldGen[8]//indica se seu devo chegar a regra de guia na operadora
	Endif
	If Len(aVldGen) >= 9 .and. aVldGen[9] != nil
		lValGuiEmp   := aVldGen[9]//indica se seu devo chegar a regra de guia na empresa
	Endif
	If Len(aVldGen) >= 10 .and. aVldGen[10] != nil
		lValGuiAud   := aVldGen[10]//indica se seu devo chegar a regra de guia auditada
	Endif
	If Len(aVldGen) >= 11 .and. aVldGen[11] != nil
		lAvalContr   := aVldGen[11]//indica se seu devo chegar a regra de avaliacao contratual
	Endif
	
	If PLSALIASEX("BYL") .And. BYL->( FieldPos("BYL_AUTORI") ) > 0 .AND. !Empty(cDente) .and. !Empty(cFaces)
		
		cSQL := "SELECT BYL_AUTORI "
		
		cSQL += " FROM "+RetSqlName("BYL")+" WHERE "
		cSQL += "BYL_FILIAL = '"+xFilial("BYL")+"' 	AND "
		cSQL += "BYL_CODPAD = '"+cCdTbPd+"' 		AND "
		cSQL += "BYL_CODPSA = '"+allTrim(cCodPro)+"' 	AND "
		cSQL += "BYL_CODIGO = '"+alltrim(cDente)+"' 	AND "
		cSQL += "BYL_FACE   = '"+alltrim(cFaces)+"' 	AND "
		cSQL += "D_E_L_E_T_ <> '*'"
		PLSQuery(cSQL,"PLSTratQtd")
		
		If !PLSTratQtd->(Eof())
			If BYL->( FieldPos("BYL_AUTORI") ) > 0 .AND. !Empty(PLSTratQtd->BYL_AUTORI)
				cAutori := PLSTratQtd->BYL_AUTORI
				lAutori := .T.
			Endif
		Endif
		
		PLSTratQtd->( dbCloseArea() )
	Endif
	
	// Tratamento odontologico
	If PLSALIASEX("B05") .And. !Empty(cDente) .and. !lAutori
		
		cSQL := "SELECT B05_IDAMAX, B05_IDAMIN "
		
		// Campo de tipo de autorização no nivel de dente.
		If B05->( FieldPos("B05_AUTORI") ) > 0
			cSQL += ", B05_AUTORI "
		Endif
		
		cSQL += "FROM "+RetSqlName("B05")+" WHERE "
		cSQL += "B05_FILIAL = '"+xFilial("B05")+"' 	AND "
		cSQL += "B05_CODPAD = '"+cCdTbPd+"' 			AND "
		cSQL += "B05_CODPSA = '"+allTrim(cCodPro)+"' 	AND "
		cSQL += "B05_CODIGO = '"+alltrim(cDente)+"' 	AND "
		cSQL += "D_E_L_E_T_ <> '*'"
		PLSQuery(cSQL,"PLSTratIda")
		
		If ! PLSTratIda->(Eof())
			If PLSTratIda->B05_IDAMAX > 0
				nIdaMin   := PLSTratIda->B05_IDAMIN
				nIdaMax   := PLSTratIda->B05_IDAMAX
			Endif
			
			If B05->( FieldPos("B05_AUTORI") ) > 0 .AND. !Empty(PLSTratIda->B05_AUTORI)
				cAutori := PLSTratIda->B05_AUTORI
			Endif
		Endif
		lVldIda      := Eval({ || ( ( nIdade >= nIdaMin .And. nIdade <= nIdaMax ) .Or. ( nIdaMin == 0 .And. nIdaMax == 0 ) ) })
		
		PLSTratIda->(DbCloseArea())
		Eval(bRest)
	EndIf
	
	If Len(aDadRda) > 0
		cCodEsp := aDadRda[15]
		cOpeRda := aDadRda[14]
	Else
		If lTratRda .And. Len(aDadRda) == 0
			Conout(STR0083+" ["+FunName()+"]") //"PLSVLDAUT aDadRda Invalido"
		Endif
		cCodEsp := ""
		cOpeRda := PLSINTPAD()
	Endif
	// Abrangencia
	If Empty(cAreaAbr) .and. Len(aDadUsr) >= 65 .and. !Empty(aDadUsr[65])
		cAreaAbr := aDadUsr[65]
	Endif
	
	//Seek necessário pois nesse ponto existia uma função que posicionava na BR8
	//e esse posicionamento era utilizado em outras funçõs, como a função foi retirada
	//o registro ficou desposicionado.
	BR8->(dbSetOrder(1))
	BR8->(MsSeek(xFilial("BR8") + cCdTbPd + cCodPro))
	
	// Se a autorizacao for 0 - Dispensa autorizacao nao checa nada...
	If cAutori <> "0" //zero, nao checa regra nenhuma.
		
		If ! Empty(aCarencia[4]) //a classe de carencia esta preenchida...
			PlsClasCar(aCarencia,aDadUsr,cCdTbPd,cCodPro,cOpeUsr,cCodPla,cVersao,.T.,cAliasAut,cChaveAut)
			
			If Len(aCarencia) >= 6 .And. ! Empty(aCarencia[6])
				dDatCar := aCarencia[6]
			EndIf
			
		EndIf
		
		If ! lVldIda .And. !lNaoVldIda
			If PLSPOSGLO(PLSINTPAD(),__aCdCri002[1],__aCdCri002[2],cLOCALExec,nil,cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri002[1]} )
				aadd(aCriticas,{__aCdCri002[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
				aadd(aCriticas,{""   ,STR0006,AllTrim(Str(nIdaMin)),"","",cCdTbPd,cCodPro}) //"Idade Minima"
				aadd(aCriticas,{""   ,STR0007,AllTrim(Str(nIdaMax)),"","",cCdTbPd,cCodPro}) //"Idade Maxima"
				aadd(aCriticas,{""   ,STR0008,AllTrim(Str(nIdade)),"","",cCdTbPd,cCodPro}) //"Idade Usuario"
				If !Empty(cDente)
					aadd(aCriticas,{""   ,STR0086, allTrim(cDente), "","",cCdTbPd,cCodPro}) //"Dente"
				Endif
				If !Empty(cFaces)
					aadd(aCriticas,{""   ,STR0076, allTrim(cFaces), "","",cCdTbPd,cCodPro}) //"Faces"
				Endif
				
				PLSCOMPCRI(aCriticas,cAliasAut,cChaveAut)
			Else
				lVldIda := .T.
			EndIf
		EndIf
		//se forco a nao validacao da idade seto sempre true
		If lNaoVldIda
			lVldIda := .T.
		Endif
		
		If ! lVldSex  .And. !lNaoVldSex
			If PLSPOSGLO(PLSINTPAD(),__aCdCri004[1],__aCdCri004[2],cLOCALExec,nil,cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri004[1]} ) .And. !PLSCHKExi(aCodCri,__aCdCri004[1]+cCodPro)
				aadd(aCriticas,{__aCdCri004[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
				aadd(aCriticas,{""   ,STR0009            	  ,X3COMBO("BR8_SEXO",AllTrim(cSexoSis)),"","",cCdTbPd,cCodPro}) //"Sexo do Procedimento"
				aadd(aCriticas,{""   ,STR0010                 ,X3COMBO("BR8_SEXO",AllTrim(cSexoUsr)),"","",cCdTbPd,cCodPro}) //"Sexo Usuario"
				If !Empty(cDente)
					aadd(aCriticas,{""   ,STR0086, allTrim(cDente), "","",cCdTbPd,cCodPro}) //"Dente"
				Endif
				If !Empty(cFaces)
					aadd(aCriticas,{""   ,STR0076, allTrim(cFaces), "","",cCdTbPd,cCodPro}) //"Faces"
				Endif
				
				PLSCOMPCRI(aCriticas,cAliasAut,cChaveAut)
			Else
				lVldSex := .T.
			EndIf
		EndIf
		// se forco a nao validacao do sexo seto sempre true
		If lNaoVldSex
			lVldSex := .T.
		Endif
		// Tratamento de abrangencia
		// O tratamento anterior nao atendia a demanda de mercado para MULTI-Opera
		// doras, por isso o linha abaixo devera ser descontinuada na versao 9
		// Daher 21/08/2006
		If !lNaoVldAbr
			lVldAbr := PLSABRANG(cAreaAbr,cLocalExec,cTpLocExec,cCdTbPd,cCodPro,aDadUsr,aDadRda,aCriticas)[1]
		EndIf
		// se forco a nao validacao da abrangencia seto sempre true
		If lNaoVldAbr
			lVldAbr := .T.
		Endif
		// Trata carencia e preexistencia...
		If lTratCar
			aRetPad := PLSTRATCar(aCarencia[1],aCarencia[2],aCarencia[3],dDatPro,cHora,dDatCar,cCdTbPd,cCodPro,;
				nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,cLOCALExec,cCodEsp,cOpeRda,aDadRda,cOpeSol,;
				cCodPRFSol,lTratRda,aCriticas,cAliasAut)
		Else
			If Len(aCriticas) >0
				aRetPad := {.F.,aCriticas}
			Endif
		EndIf
		// Trata Quantidade permitida ...
		// Tratamento odontologico
		If PLSALIASEX("BYL") .And. !Empty(cDente) .And. !Empty(cFaces)
			
			cSQL := "SELECT BYL_QTD, BYL_UNCA,  BYL_PERIOD, BYL_UNPERI, BYL_TIPO "
			If lConsidPer
				cSQL += ",BYL_CONPER "
			endif
			
			cSQL += ",BYL_DIFIDA "
			
			cSQL += " FROM "+RetSqlName("BYL")+" WHERE "
			cSQL += "BYL_FILIAL = '"+xFilial("BYL")+"' 	AND "
			cSQL += "BYL_CODPAD = '"+cCdTbPd+"' 		AND "
			cSQL += "BYL_CODPSA = '"+allTrim(cCodPro)+"' 	AND "
			cSQL += "BYL_CODIGO = '"+alltrim(cDente)+"' 	AND "
			cSQL += "BYL_FACE   = '"+alltrim(cFaces)+"' 	AND "
			cSQL += "D_E_L_E_T_ <> '*'"
			PLSQuery(cSQL,"PLSTratQtd")
			
			If ! PLSTratQtd->(Eof()) .And. PLSTratQtd->BYL_QTD > 0
				// Referente a quantidade.
				nQtdPer   := PLSTratQtd->BYL_QTD
				cUniPer   := PLSTratQtd->BYL_UNCA
				
				// NOVO: Referente a periodicidade para quantidade.
				nPerdQtd  := PLSTratQtd->BYL_PERIOD
				cPerdUni  := PLSTratQtd->BYL_UNPERI
				
				//Se a periodicidade varia por idade
				If PLSTratQtd->BYL_DIFIDA = '1'
					cChavePer := xFilial("BYL")+allTrim(cCdTbPd)+allTrim(cCodPro)+allTrim(cDente)+PLSTratQtd->BYL_TIPO+allTrim(cFaces)
					aRetIdade := PLBUSDIFID("BYL",cChavePer,aDadUsr[26],nPerdQtd,cPerdUni)
					nPerdQtd := aRetIdade[1]
					cPerdUni   := aRetIdade[2]
				End If
				// NOVO: Considera periodicidade para quantidade ?
				If lConsidPer
					cConsPer  := PLSTratQtd->BYL_CONPER
				Endif
				
				aQtd      	:= PlRetPaQtd("BYL")
				lQtdBYl	:= .T.
			Endif
			
			PLSTratQtd->(DbCloseArea())
			Eval(bRest)
		EndIf
		
		// Tratamento odontologico - Dente
		If PLSALIASEX("B05") .And. !Empty(cDente) .and. !lQtdBYl
			
			cSQL := "SELECT B05_QTD, B05_UNCA, B05_PERIOD, B05_UNPERI, B05_TIPO "
			
			If lConsidPer
				cSQL += ",B05_CONPER "
			endif
			cSQL += ",B05_DIFIDA "
			
			cSQL += " FROM "+RetSqlName("B05")+" WHERE "
			cSQL += "B05_FILIAL = '"+xFilial("B05")+"' 	AND "
			cSQL += "B05_CODPAD = '"+cCdTbPd+"' 			AND "
			cSQL += "B05_CODPSA = '"+allTrim(cCodPro)+"' 	AND "
			cSQL += "B05_CODIGO = '"+alltrim(cDente)+"' 	AND "
			cSQL += "D_E_L_E_T_ <> '*'"
			PLSQuery(cSQL,"PLSTratQtd")
			
			If ! PLSTratQtd->(Eof()) .And. PLSTratQtd->B05_QTD > 0
				// Referente a quantidade.
				nQtdPer   := PLSTratQtd->B05_QTD
				cUniPer   := PLSTratQtd->B05_UNCA
				
				// NOVO: Referente a periodicidade para quantidade.
				nPerdQtd  := PLSTratQtd->B05_PERIOD
				cPerdUni  := PLSTratQtd->B05_UNPERI
				
				//Se a periodicidade varia por idade
				If PLSTratQtd->B05_DIFIDA = '1'
					cChavePer := xFilial("B05")+cCdTbPd+allTrim(cCodPro)+allTrim(cDente)+PLSTratQtd->B05_TIPO
					aRetIdade := PLBUSDIFID("B05",cChavePer,aDadUsr[26],nPerdQtd,cPerdUni)
					nPerdQtd := aRetIdade[1]
					cPerdUni   := aRetIdade[2]
				End If
				// NOVO: Considera periodicidade para quantidade ?
				If lConsidPer
					cConsPer  := PLSTratQtd->B05_CONPER
				Endif
				
				aQtd      := PlRetPaQtd("B05")
				lQtdB05   := .T.
			Endif
			
			PLSTratQtd->(DbCloseArea())
			Eval(bRest)
		EndIf
		
		If nQtdPer > 0 .And. PLSPOSGLO(PLSINTPAD(),__aCdCri046[1],__aCdCri046[2],cLOCALExec,nil,cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri046[1]} ) .And. lTratQtd
			
			// Trata quantidade convencional.s
			aRetPad := PlsTratQtd(aDadUsr[2],dDatPro,cHora,cCdTbPd,cCodPro,nQtd,nQtdPer,cUniPer,;
				cLOCALExec,nRegBD6,cNivel,aQtd,aPerio,aDadRDA,cCid,aDadUsr,;
				cAliasAut,cRdaEDI,cFaces,cDente,aFaces,aRetPad,aQtdBrow,cChavGui,;
				nPerdQtd,cPerdUni,cConsPer,cSequen,,cEspExe)
			
		EndIf
		// Depois de tratar a quantidade convencional, trata novo conceito de tratamento de quantidade...
		// novo conceito de quantidade para tratar restaurações: Neste caso, existe mais de um procedimento que devem ser aglutinados
		// A soma dessa aglutinação não pode ser maior que a quantidade permitida.
		
		// Verifica na tabela padrão, a quantidae de faces que o procedimento contempla em caso de restauração.
		B04->( dbSetorder(01) )
		If 	BR8->( FieldPos("BR8_QTDFAC") ) > 0 .and. B04->( FieldPos("B04_QTDFAC") ) > 0 .and. !Empty(cDente) .and.;
				B04->( dbSeek(xFilial("B04")+cDente))
			
			// Reposiciona tabela padrao.
			If (cCdTbPd+cCodPro) <> BR8->(BR8_CODPAD+BR8_CODPSA)
				// Reposiciona Tabela
				BR8->( dbSetorder(01) )
				BR8->( dbSeek(xFilial("BR8")+cCdTbPd+cCodPro) )
			EndIf
			
			// Se a quantidade de faces for maior que zero, entra na regra...
			If B04->B04_QTDFAC > 0 .and. BR8->BR8_QTDFAC > 0
				
				// Reinicia as variaveis
				nQtdFaces	:= 0
				nQtdFSol	:= 0
				nQtdFHis	:= 0
				nQtdFGui	:= 0
				
				// Primeiro: Quantidade de faces baseado na quantidade solicitada.
				nQtdFSol := (nQtd * BR8->BR8_QTDFAC)
				
				// Segundo: Quantidade de faces baseado no historico do paciente.
				cSQL := "Select BR8_CODPAD, BR8_CODPSA, BR8_QTDFAC FROM "+RetSqlName("BR8")+" WHERE "
				cSQL += "BR8_FILIAL = '"+xFilial("BR8")+"' 	AND "
				cSQL += "BR8_QTDFAC > 0 AND "
				cSQL += "D_E_L_E_T_ <> '*'"
				PLSQuery(cSQL,"PLSTratQtd")
				
				// Vou pegar todos os procedimentos que se enquadram na mesma regra.
				aProcs := {}
				While !PLSTratQtd->( Eof() )
					Aadd(aProcs, {PLSTratQtd->BR8_CODPAD, PLSTratQtd->BR8_CODPSA, PLSTratQtd->BR8_QTDFAC} )
					
					PLSTratQtd->( dbSkip() )
				Enddo
				PLSTratQtd->(DbCloseArea())
				
				// Ja sei quais são os procedimentos que se enquadram na mesma regra.
				// Agora vou buscar esses procedimentos no historico do usuario, para saber o quanto ele ja executou.
				For nY := 1 To Len(aProcs)
					//Periodo maximo em dias que o historico pode ser consultado para verificação de pre-requisitos.
					nDiasMax 	:= PLSCalcDia(B04->B04_PERIOD,B04->B04_UNIDAD)
					
					// Consulta ao historico do paciente...
					cSQL := "SELECT BD6_QTDPRO "	
					
					If cVldMatVid == "2"	// Utiliza matricua da vida.
						cSql += "FROM "+RetSqlName("BD6")+","+RetSqlName("BA1")+" WHERE "
					Else
						cSql += "FROM "+RetSqlName("BD6")+" WHERE "
					Endif
					
					If cVldMatVid == "2"	// Utiliza matricua da vida.
						cSQL += "BA1_FILIAL = BD6_FILIAL AND "
						cSQL += "BA1_CODINT = BD6_OPEUSR AND "
						cSQL += "BA1_CODEMP = BD6_CODEMP AND "
						cSQL += "BA1_MATRIC = BD6_MATRIC AND "
						cSQL += "BA1_TIPREG = BD6_TIPREG AND "
						cSQL += "BA1_MATVID = '"+aDadUsr[5]+"' AND "
						
					Else	// Utiliza verificação pela matricula do contrato.
						cSQL += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
						cSQL += "BD6_OPEUSR = '"+Subs(aDadUsr[2],atCodOpe[1],atCodOpe[2])+"' AND "
						cSQL += "BD6_CODEMP = '"+Subs(aDadUsr[2],atCodEmp[1],atCodEmp[2])+"' AND "
						cSQL += "BD6_MATRIC = '"+Subs(aDadUsr[2],atMatric[1],atMatric[2])+"' AND "
						cSQL += "BD6_TIPREG = '"+Subs(aDadUsr[2],atTipReg[1],atTipReg[2])+"' AND "
						cSQL += "BD6_DIGITO = '"+Subs(aDadUsr[2],atDigito[1],atDigito[2])+"' AND "
						
					Endif
					cSQL += "BD6_CODPAD = '"+aProcs[nY][1]+"' AND "
					cSQL += "BD6_CODPRO = '"+aProcs[nY][2]+"' AND "
					cSQL += "BD6_DENREG = '"+cDente+"' AND "
					
					// Se nDiasMax == 0 significa que deve olhar para todos historico, sem limitecao de periodo.
					If nDiasMax > 0
						cSQL += "BD6_DATPRO > '"+dtos(dDatPro-nDiasMax)+"' AND "
					Endif
					
					cSQL += "( BD6_FASE = '3' OR BD6_FASE = '4') AND "
					If ExistBlock("PLPERSIT")
						cSQL += ExecBlock("PLPERSIT",.F.,.F.)
						cSQL += " AND  "
					Else
						cSQL += "( ( BD6_SITUAC = '1' ) OR ( BD6_SITUAC = '3' AND BD6_LIBERA = '1') )  AND BD6_STATUS <> '0' AND  "
					EndIf
					
					If FindFunction("PlReChvEst")
						aRetAux  := PlReChvEst("BD6",.T.,.F.,.T.,.F.)
						cSQL     += aRetAux[1]
					Endif
					cSQL += RetSqlName("BD6")+".D_E_L_E_T_ <> '*' "
					PLSQuery(cSQL,"PLSHIS")
					
					While !PLSHIS->( Eof() )
						// Multiplica a quantidade de vezes que o procedimento foi encontrado no historico pela quantidade de faces
						// que ele abrange.
						nQtdFHis += (PLSHIS->BD6_QTDPRO * aProcs[nY][3])
						
						PLSHIS->( dbSkip() )
					Enddo
					PLSHIS->( dbCloseArea() )
					
					// Terceiro: Quantidade de faces baseado nos itens ja digitados na guia.
					If Len(aQtdBrow) > 0
						Aeval(aQtdBrow, {|x| If( (x[1] == aProcs[nY][1] .And.;
							x[2] == aProcs[nY][2] .And.;
							x[6] == cDente), nQtdFGui += (x[3] * aProcs[nY][3]), nil)})
					EndIf
				Next
				// Soma as faces...
				nQtdFaces := (nQtdFSol+nQtdFHis+nQtdFGui)
				// Se a quantidade de faces ja executadas no dente, for maior que a permitida, critica.
				If nQtdFaces > B04->B04_QTDFAC
					// Valida existencia da critica...
					PLSPOSGLO(PLSINTPAD(),__aCdCri046[1],__aCdCri046[2],cLOCALExec)
					
					aRetPad[1] := .F.
					
					aadd(aRetPad[2],{__aCdCri046[1],PLSBCTDESC(),"", BCT->BCT_TIPO, BCT->BCT_NIVEL,cCdTbPd,cCodPro})
					aadd(aRetPad[2],{""   ,STR0030 + STR0031, Str(B04->B04_QTDFAC, 6),"","",cCdTbPd,cCodPro}) 	//"Quantidade permitida para o procedimento foi excedida"
					aadd(aRetPad[2],{""   ,STR0032, Str(nQtdFHis, 6), "","",cCdTbPd,cCodPro}) 					//"Quantidade ja executada pelo usuario"
					aadd(aRetPad[2],{""   ,STR0033, Str(nQtdFSol+nQtdFGui, 6), "","",cCdTbPd,cCodPro}) 			//"Quantidade solicitada"
					aadd(aRetPad[2],{""   ,STR0034, Str(Abs((nQtdFSol+nQtdFGui+nQtdFHis)-B04->B04_QTDFAC),6)   , "","",cCdTbPd,cCodPro})					 //"Quantidade Ultrapassada pelo usuario"
					
					If !Empty(cDente)
						aadd(aRetPad[2],{""   ,STR0086, AllTrim(cDente), "","",cCdTbPd,cCodPro}) 				//"Dente"
					Endif
					
					PLSCOMPCRI(aRetPad[2],cAliasAut,cChaveAut)
				Endif
			EndIf
			
		EndIf
		// Trata Periodicidade permitida ...
		// Tratamento odontologico
		If PLSALIASEX("BYL") .And. !Empty(cDente) .and. !Empty(cFaces)
			
			cSQL := "SELECT BYL_PERIOD, BYL_UNPERI, BYL_CODPAD, BYL_CODPSA, BYL_CODIGO, BYL_TIPO  "
			If lConsidPer
				cSQL += ",BYL_CONPER "
			endif
			cSQL += ",BYL_DIFIDA "
			cSQL += "FROM "+RetSqlName("BYL")+" WHERE "
			cSQL += "BYL_FILIAL = '"+xFilial("BYL")+"' 	AND "
			cSQL += "BYL_CODPAD = '"+cCdTbPd+"' 			AND "
			cSQL += "BYL_CODPSA = '"+allTrim(cCodPro)+"' 	AND "
			cSQL += "BYL_CODIGO = '"+alltrim(cDente)+"' 	AND "
			cSQL += "BYL_FACE   = '"+alltrim(cFaces)+"' 	AND "
			cSQL += "D_E_L_E_T_ <> '*'"
			PLSQuery(cSQL,"PLSTratPer")
			
			If ! PLSTratPer->(Eof()) .And. PLSTratPer->BYL_PERIOD > 0
				nPerioPer   := PLSTratPer->BYL_PERIOD
				cUniPerio   := PLSTratPer->BYL_UNPERI
				cChave		:= PLSTratPer->(BYL_CODPAD+BYL_CODPSA+BYL_CODIGO)
				//Se a periodicidade varia por idade
				If PLSTratPer->BYL_DIFIDA = '1'
					cChavePer := xFilial("BYL")+allTrim(cCdTbPd)+allTrim(cCodPro)+allTrim(cDente)+PLSTratQtd->BYL_TIPO+allTrim(cFaces)
					aRetIdade := PLBUSDIFID("BYL",cChavePer,aDadUsr[26],nPerioPer,cUniPerio)
					nPerioPer := aRetIdade[1]
					cUniPerio   := aRetIdade[2]
				End If
				aPerio		:= PlRetPaPer("BYL",cChave)
				
				// NOVO: Considera periodicidade para quantidade ?
				If lConsidPer
					cConsPer  := PLSTratPer->BYL_CONPER
				Endif
				
				lPerBYl		:= .T.
			Endif
			
			PLSTratPer->(DbCloseArea())
			Eval(bRest)
		EndIf
		// Tratamento odontologico
		If PLSALIASEX("B05") .And. !Empty(cDente) .And. !lPerBYl
			
			cSQL := "SELECT B05_PERIOD, B05_UNPERI, B05_CODPAD, B05_CODPSA, B05_CODIGO, B05_TIPO "
			If lConsidPer
				cSQL += ",B05_CONPER "
			endif
			
			cSQL += ",B05_DIFIDA "
			
			cSQL += " FROM "+RetSqlName("B05")+" WHERE "
			cSQL += "B05_FILIAL = '"+xFilial("B05")+"' 	AND "
			cSQL += "B05_CODPAD = '"+cCdTbPd+"' 			AND "
			cSQL += "B05_CODPSA = '"+allTrim(cCodPro)+"' 	AND "
			cSQL += "B05_CODIGO = '"+alltrim(cDente)+"' 	AND "
			cSQL += "D_E_L_E_T_ <> '*'"
			PLSQuery(cSQL,"PLSTratPer")
			
			If ! PLSTratPer->(Eof()) .And. PLSTratPer->B05_PERIOD > 0
				nPerioPer   := PLSTratPer->B05_PERIOD
				cUniPerio   := PLSTratPer->B05_UNPERI
				cChave		:= PLSTratPer->(B05_CODPAD+B05_CODPSA+B05_CODIGO)
				//Se a periodicidade varia por idade
				If PLSTratPer->B05_DIFIDA = '1'
					cChavePer := xFilial("B05")+cCdTbPd+allTrim(cCodPro)+allTrim(cDente)+PLSTratQtd->B05_TIPO
					aRetIdade := PLBUSDIFID("B05",cChavePer,aDadUsr[26],nPerioPer,cUniPerio)
					nPerioPer := aRetIdade[1]
					cUniPerio   := aRetIdade[2]
				End If
				aPerio	    := PlRetPaPer("B05",cChave)
				
				// NOVO: Considera periodicidade para quantidade ?
				If lConsidPer
					cConsPer  := PLSTratPer->B05_CONPER
				Endif
				
			Endif
			
			PLSTratPer->(DbCloseArea())
			Eval(bRest)
		EndIf
		
		If PLSPOSGLO(PLSINTPAD(),__aCdCri047[1],__aCdCri047[2],cLOCALExec,nil,cTpLocExec) .And.;
				PLSCHKCRI( {'BAU',cCodRda,__aCdCri047[1]} ) .And. lTratPer .and. cConsPer <> "1"
			
			aRetPad := PlsTratPer(aDadUsr[2],dDatPro,cHora,cCdTbPd,cCodPro,nQtd,nPerioPer,cUniPerio,cLOCALExec,aDadRDA,nRegBD6,;
				cCid,lTratRda,cNivel,aDadUsr,cFaces,aQtd,aPerio,cAliasAut,cRdaEDI,cDente,aFaces,aRetPad,nil,;
				nil,aQtdBrow,cChavGui,nil,nil,cChaveAut,cSequen,,cEspExe)
		EndIf
		// Trata o grupo de quantidade
		If PLSPOSGLO(PLSINTPAD(),__aCdCri139[1],__aCdCri139[2],cLOCALExec,nil,cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri139[1]} ) .And. lTratGrpQd
			aRetPad := PLSGrpQtd(cCdTbPd,cCodPro,aDadUsr,aRetPad,nQtd,dDatPro,nRegBD6,cHora,cLOCALExec)
		EndIf
	EndIf
	// Se der tudo ok ou nao eu vejo se pode ser liberado direto...
	If cAutori $ "2,3,4,5,6" // se estiver com alguns desses ja sei que vai haver critica
		
		//joga no aCriticas criticas que ja podem ter existido...
		If !aRetPad[1]
			aCriticas := aClone(aRetPad[2])
		Endif
		
		lFlag := .F.
		
		If cAutori == "2" .And. Empty(cGuiaOpe) .And. PLSPOSGLO(PLSINTPAD(),__aCdCri050[1],__aCdCri050[2],cLOCALExec,nil,cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri050[1]} ) .And. lValGuiOpe  // Guia Operadora
			aadd(aCriticas,{__aCdCri050[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
			
			PLSCOMPCRI(aCriticas,cAliasAut,cChaveAut)
			lFlag := .T.
			
		ElseIf cAutori == "3" .And. PLSPOSGLO(PLSINTPAD(),__aCdCri051[1],__aCdCri051[2],cLOCALExec,nil,cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri051[1]} ) .And. lValGuiAud .AND. (PlsBypGlo("025")) .And. VlAnexAud(cNumeroGuia, cCodPro, cCdTbPd)

			aadd(aCriticas,{__aCdCri051[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
			
			PLSCOMPCRI(aCriticas,cAliasAut,cChaveAut)
			lFlag := .T.
			
		ElseIf cAutori == "4" .And. Empty(cGuiaEmp) .And. PLSPOSGLO(PLSINTPAD(),__aCdCri052[1],__aCdCri052[2],cLOCALExec,nil,cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri052[1]} ) .And. lValGuiEmp// Guia Empresa
			aadd(aCriticas,{__aCdCri052[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
			
			PLSCOMPCRI(aCriticas,cAliasAut,cChaveAut)
			lFlag := .T.
			
		ElseIf cAutori == "5" .And. Empty(cGuiaOpe) .And. Empty(cGuiaEmp) .And. PLSPOSGLO(PLSINTPAD(),__aCdCri053[1],__aCdCri053[2],cLOCALExec,nil,cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri053[1]} ) .And. lValGuiOpe .and. lValGuiEmp // Guia Empresa / Operadora
			aadd(aCriticas,{__aCdCri053[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
			
			PLSCOMPCRI(aCriticas,cAliasAut,cChaveAut)
			lFlag := .T.
			
		ElseIf cAutori == "6" .And. PLSPOSGLO(PLSINTPAD(),__aCdCri054[1],__aCdCri054[2],cLOCALExec,nil,cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri054[1]} ) .And. lAvalContr// Avaliacao Contratual
			aadd(aCriticas,{__aCdCri054[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
			
			PLSCOMPCRI(aCriticas,cAliasAut,cChaveAut)
			lFlag := .T.
		Endif
		
		If lFlag
			aRetPad := {.F.,aCriticas}
		Endif
		
	Endif
	
	Eval(bRest)
Return(aRetPad)

/*/{Protheus.doc} PLSTRATCAR
Valida carencia
@type function
@author tuliocesar
@since 20.04.00
@version 1.0
/*/
Function PLSTRATCar(cUnCar,nDiasCar,cNivCar,dDatPro,cHora,dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,;
		aDadUsr,cCID,cLOCALExec,cCodEsp,cOpeRda,aDadRda,cOpeSol,cCodPRFSol,lTratRda,aCriticas,cAliasAut)
	LOCAL dAux
	LOCAL nDiasFT
	LOCAL lOK		  	:= .T.
	LOCAL aRetCri   	:= {}
	LOCAL nDias
	LOCAL cSQL
	LOCAL cNameBF3  	:= RetSQLName("BF3")
	LOCAL cNameBYY  	:= RetSQLName("BYY")
	LOCAL cFilBF3   	:= xFilial("BF3")
	Local aArea     	:= GetArea()
	
	LOCAL cCodDoe   	:= ""
	LOCAL cDesDoe   	:= ""
	LOCAL lDoenca   	:= .F.
	LOCAL nCarCmp		:= 0
	
	LOCAL nRecBAU
	LOCAL nOrdBAU
	
	LOCAL nRecBR8
	LOCAL nOrdBR8
	
	LOCAL cCodInt   	:= Subs(cOpeUsr+cMatrUsr,atCodOpe[1],atCodOpe[2])
	LOCAL cCodEmp   	:= Subs(cOpeUsr+cMatrUsr,atCodEmp[1],atCodEmp[2])
	LOCAL cMatric   	:= Subs(cOpeUsr+cMatrUsr,atMatric[1],atMatric[2])
	LOCAL cTipoReg  	:= Subs(cOpeUsr+cMatrUsr,atTipReg[1],atTipReg[2])
	LOCAL cCodRda 		:= IiF( Len(aDadRda)>2,aDadRda[2],"" )
	
	LOCAL lGloDoe   	:= PLSPOSGLO(PLSINTPAD(),__aCdCri018[1],__aCdCri018[2],cLOCALExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri018[1]} )
	LOCAL cDsDoe    	:= PLSBCTDESC()
	LOCAL lUsrInt       := If(AllTrim(GetNewPar("MV_PLSGEIN",""))== cCodEmp,.T.,.F.)
	LOCAL lGloCar   	:= PLSPOSGLO(PLSINTPAD(),__aCdCri003[1],__aCdCri003[2],cLOCALExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri003[1]} ) .And. !lUsrInt
	LOCAL cTpCar    	:= BCT->BCT_TIPO
	LOCAL cNvCar    	:= BCT->BCT_NIVEL
	LOCAL aSubSid
	LOCAL aRetSub   	:= {}
	LOCAL lCritDet  	:= .F.
	LOCAL aOldCrit
	LOCAL aOldCadCri
	LOCAL lCpoBF3   	:= .F.
	
	LOCAL cCodPadCon
	LOCAL cCodProCon
	LOCAL cAliasTrb	:= GetNextAlias()
	
	DEFAULT cCodEsp 	:= ""
	DEFAULT cOpeRda 	:= ""
	DEFAULT nDiasCar	:= 0
	DEFAULT cNivCar  	:= ""
	DEFAULT lTratRda 	:= .T.
	DEFAULT aCriticas 	:= {}
	DEFAULT cAliasAut	:= ""
	// Verififa PRE-Existencia no usuario...
	If aDadUsr[31] == "1" .And. ! Empty(cCid)
		
		BRW->(DbSetOrder(1))
		If ( GetNewPar("MV_PLSPREE","1") == "2" ) .Or. ;
				( BRW->(MsSeek(xFilial("BRW")+BR8->(BR8_CODROL))) .And. BRW->BRW_COMPLE == "1" )
			cSQL := "SELECT BF3_CODDOE, BF3_MESAGR, BF3_UNAGR ,BF3_CODPAD ,BF3_CODPSA "
			
			lCpoBF3 := BF3->(FieldPos("BF3_DATCPT")) > 0
			If lCpoBF3
				cSQL += ", BF3_DATCPT "
			Endif
			cSQL += "FROM "
			cSQL += cNameBF3+" WHERE "
			cSQL += "BF3_FILIAL = '"+cFilBF3+"' AND "
			cSQL += "BF3_CODINT = '"+cCodInt+"' AND "
			cSQL += "BF3_CODEMP = '"+cCodEmp+"' AND "
			cSQL += "BF3_MATRIC = '"+cMatric+"' AND "
			cSQL += "BF3_TIPREG = '"+cTipoReg+"' AND "
			cSQL += "BF3_CODDOE = '"+cCid+"' AND "
			cSQL += "((BF3_CODPAD = '"+cCdTbPd+"' AND BF3_CODPSA = '"+cCodPro+"')"
			cSQL += " OR (BF3_CODPAD = ' ' AND BF3_CODPSA= ' ')) AND "
			cSQL += "BF3_PAGAGR <> '1' AND "
			cSQL += "D_E_L_E_T_ = '' "
			
			PLSQuery(cSQL,"PLSTRATCar") //OTIMIZADA
			
			If ! PLSTRATCar->(Eof())
				If BA9->BA9_CODDOE <> PLSTRATCar->BF3_CODDOE
					BA9->(DbSetOrder(1)) ; BA9->(MsSeek(xFilial("BA9")+PLSTRATCar->BF3_CODDOE))
				Endif
				
				cCodDoe  := AllTrim(PLSTRATCar->BF3_CODDOE)
				cDesDoe  := BA9->BA9_DOENCA
				nDiasCar := PLSTRATCar->BF3_MESAGR
				cUnCar   := PLSTRATCar->BF3_UNAGR
				
				If Empty(PLSTRATCar->BF3_CODPAD) .OR. Empty(PLSTRATCar->BF3_CODPSA)
					
					cSQL := "SELECT BYY_CODDOE, BYY_CARENC, BYY_UNIDAD "
					cSQL += "FROM "
					cSQL += cNameBYY + " WHERE "
					cSQL += "BYY_CODDOE = '"+cCodDoe+"' AND "
					cSQL += "BYY_CODPAD = '"+cCdTbPd+"' AND "
					cSQL += "BYY_CODPRO = '"+cCodPro+"' AND "
					cSQL += "D_E_L_E_T_ = '' "
					
					PLSQuery(cSQL,"PLSCARBYY") // VERIFICA SE EXISTE CARENCIA NA TABELA BYY
					
					nDiasCar := PLSCARBYY->BYY_CARENC
					cUnCar   := PLSCARBYY->BYY_UNIDAD
					
					PLSCARBYY->(DbCloseArea())
				EndIf
				
				
				cDesDoe  := BA9->BA9_DOENCA
				
				lDoenca  := .T.
				If lCpoBF3 .And. ! Empty(PLSTRATCar->BF3_DATCPT)
					dDatCar := PLSTRATCar->BF3_DATCPT
				Endif
			Endif
			PLSTRATCar->(DbCloseArea())
			RestArea(aArea)
		Endif
	Endif
	// Testa se existe carencia a ser verificada...
	If nDiasCar == 0 .And. cNivCar <> "1"
		If Len(aCriticas) >0
			Return( {.F.,aCriticas} )
		Else
			Return( {.T.,{}} )
		EndIf
	Endif
	
	If     cUnCar $ "2,3,4" // Dias,Meses,Anos
		nDias 	:= PLSCarDias(nDiasCar,cUnCar) // Calcula em dias
		dAux	:= dDatCar+nDias
		
		If dtos(dDatPro) < dtos(dAux)
			
			nDiasFT := dAux - dDatPro
			nCarCmp := nDias-nDiasFT
			If nCarCmp < 1
				nCarCmp := 0
			Endif
			
			If ! lDoenca .And. lGloCar
				lOK	:= .F.
				aadd(aCriticas,{__aCdCri003[1],__aCdCri003[2]            ,"",cTpCar,cNvCar,cCdTbPd,cCodPro})
				lCritDet := .T.
			ElseIf lDoenca .And. lGloDoe
				lOK	:= .F.
				aadd(aCriticas,{__aCdCri018[1],cDsDoe                 ,"",cTpCar,cNvCar,cCdTbPd,cCodPro})
				aadd(aCriticas,{"" , STR0011,cCodDoe+" - "+cDesDoe,"","",cCdTbPd,cCodPro}) //"Doenca Preexistente do usuario"
				lCritDet := .T.
			Endif
			
			If lCritDet
				aadd(aCriticas,{""   ,STR0012 + Dtoc(dDatCar) + ")", AllTrim(str(nDiasCar))+" "+X3COMBO("BR8_UNCAR",cUnCar),"","",cCdTbPd,cCodPro}) //"Carencia do procedimento ("
				aadd(aCriticas,{""   ,STR0013+dtoc(dDatPro),AllTrim(Str(nCarCmp))+STR0014,"","",cCdTbPd,cCodPro}) //"Carencia cumprida ate a data do procedimento "###" Dias"
				aadd(aCriticas,{""   ,STR0015                  ,AllTrim(Str(nDiasFT)),"","",cCdTbPd,cCodPro}) //"Quantidade restante de dias ate a utilizacao"
				aadd(aCriticas,{""   ,STR0016                ,dtoc(dAux)+" ("+PLSDIASEM(dAux)+")","","",cCdTbPd,cCodPro}) //"Data em que podera ser realizado o procedimento"
			Endif
			
			If Len(aCriticas) > 0
				PLSCOMPCRI(aCriticas,cAliasAut)
			Endif
		Endif
	ElseIf cUnCar == "1"   // Horas
		BeginSql Alias cAliasTrb
			SELECT * FROM %table:BX1% BX1
			WHERE BX1.BX1_FILIAL = %exp:xFilial("BX1")% AND  BX1_RECNO = %exp:StrZero(BA1->(RECNO()),TamSX3("BX1_RECNO")[2])%  AND BX1_DATA= %exp:BA1->BA1_DATINC%  AND  BX1_TIPO='I' AND BX1.%notDel%
		Endsql
		
		aRetPeri:=PlsEntrePeri(BA1->BA1_DATINC,(cAliasTrb)->BX1_HORA,MsDate(),Time(),nDiasCar)
		
		nHora:=0
		
		If aRetPeri[1] > 0 //em Dias
			nHora += (aRetPeri[1]*24)
		Endif
		
		If aRetPeri[2] > 0 //em horas
			nHora += aRetPeri[2]
		Endif
		
		If (nDiasCar > nHora )
			
			lOK	:= .F.
			aadd(aCriticas,{__aCdCri003[1],__aCdCri003[2] ,"",cTpCar,cNvCar,cCdTbPd,cCodPro})
			aadd(aCriticas,{""   ,"Carencia do procedimento hora/data de Inicio ( "+If(!Empty((cAliasTrb)->BX1_HORA),(Substr((cAliasTrb)->BX1_HORA,1,5)+"  /  "+ dToc(stod((cAliasTrb)->BX1_DATA)))," Não há registro de inclusão na BX1") + " ) ", AllTrim(str(nDiasCar))+" "+X3COMBO("BR8_UNCAR",cUnCar),"","",cCdTbPd,cCodPro}) //"Carencia do procedimento ("
			aadd(aCriticas,{""   ,"Hora em que podera ser realizado o procedimento ("+aRetPeri[6]+"  /  "+ Dtoc(Stod((cAliasTrb)->BX1_DATA)+aRetPeri[5])+")","","",cCdTbPd,cCodPro}) //"Data em que podera ser realizado o procedimento"
			lCritDet := .T.
		Endif
		
		
		
		(cAliasTrb)->(DbCloseArea())
	Endif
	// Caso esteja em carencia vou verificar exames subsidiarios na especialidade
	If ! lOK  .And. lTratRda
		nRecBAU    	:= BAU->(Recno())
		nOrdBAU    	:= BAU->(IndexOrd())
		
		nRecBR8    	:= BR8->(Recno())
		nOrdBR8    	:= BR8->(IndexOrd())
		aOldCrit   	:= aClone(aCriticas)
		aOldCadCri 	:= aClone(aCodCri)
		aCriticas  	:= {}
		aCodCri		:= {}
		
		BAU->(DbSetOrder(5))
		If BAU->(MsSeek(xFilial("BAU")+cCodPRFSol))
			BBF->(DbSetOrder(1))
			If BBF->(MsSeek(xFilial("BBF")+BAU->BAU_CODIGO))
				While ! BBF->(Eof()) .And. BBF->(BBF_FILIAL+BBF_CODIGO) == xFilial("BBF")+BAU->BAU_CODIGO
					
					aSubSid := PLSTRATSUB(cOpeSol,BBF->BBF_CDESP,cCdTbPd,cCodPro,__aNiveis)
					
					If aSubSid[1] // verificar a carencia da consulta...
						cCodPadCon := Subs(GETMV("MV_PLSCDCO"),1,2)
						cCodProCon := Subs(GETMV("MV_PLSCDCO"),3,16)
						
						cCodProCon := cCodProCon+Space(16-Len(cCodProCon))
						
						aRetSub := PLSAUTP(dDatPro,cHora,cCodPadCon,cCodProCon,1,aDadUsr,nRegBD6,aDadRDA,"1",;
							.F.,cCid,.T.,cLOCALExec,.F.,"","","","","","","",nil,nil)
						
						If ( aRetSub[1] ) .Or. ( ( ! aRetSub[1] ) .And. ( ! aRetSub[2,1,1] $ __aCdCri003[1]+","+__aCdCri018[1] ) )
							lOK       := .T.
						Endif
					Endif
					
					BBF->(DbSkip())
				Enddo
			Endif
		Endif
		aCriticas := aClone(aOldCrit)
		aCodCri   := aClone(aOldCadCri)
		BAU->(DbSetOrder(nOrdBAU))
		BAU->(DbGoTo(nRecBAU))
		BR8->(DbSetOrder(nOrdBR8))
		BR8->(DbGoTo(nRecBR8))
	Endif
	// Retorno da funcao...
	If ! lOK
		aRetCri := {.F.,aCriticas}
	Else
		If Len(aCriticas) > 0
			aRetCri := {.F.,aCriticas}
		Else
			aRetCri := {.T.,{}}
		Endif
		
	endif
	
Return(aRetCri)

/*/{Protheus.doc} PLSAUTPMDD

Verifica se o Médico tem permissão para solicitar/executar o procedimento

Criticas validadas:
__aCdCri020,__aCdCri021,__aCdCri039,__aCdCri044,__aCdCri062,__aCdCri083
__aCdCri104,__aCdCri126,__aCdCri127,__aCdCri128,__aCdCri177,__aCdCri181

@type function
@author tuliocesar
@param cOpeRDA  , caracter, Operadora Rede de Atendimento
@param cMatrRDA , caracter, Codigo Rede de Atendimento
@param cCdTbPd  , caracter, Codigo Tab Padrao
@param cCodPro  , caracter, Codigo Procedimento
@param aDadRDA  , array,    Dados da Rede de Atendimento
@param cTipo    , caracter, 1 - Execucao
2 - Solicitacao
@param cOrdPes  , caracter, 1 - Primeiro:Procedimentos nao autorizados
Segundo :Procedimentos autorizados
2 - Primeiro:Procedimentos autorizados
Segundo :Procedimentos nao autorizados
@param aBD7, Array, Array bi-dimensional com informações de especialidade do Prestador, Solicitante e Executante
[1] - Unidade da composição
[2] - Contratado,Especialidade,Local,Tipo de Pessoa,Flag tipo Profissional - PRESTADOR
[3] - Contratado,Especialidade,Local,Tipo de Pessoa,Flag tipo Profissional - EXECUTANTE
[4] - Contratado,Especialidade,Local,Tipo de Pessoa,Flag tipo Profissional - SOLICITANTE
@since 20.04.00
@version 1.0
/*/
Function PLSAUTPMDD(cOpeRDA,cCodRDA,cCdTbPd,cCodPro,aDadRDA,cTipo,aDadUsr,cLOCALExec,cCodEsp,cCodLoc,lSolicitante,aLocais,dDatPro,aBD7,cEspSol,cEspExe,lTiss,lTLocal,lLimpCri,cEspCri,lVldXML)
	
	LOCAL nNiveis    	:= 0
	LOCAL nIdade     	:= 0
	LOCAL cSexo      	:= ""
	LOCAL cCodPla  	 	:= ""
	LOCAL cVersao  	 	:= ""
	LOCAL cCodGru  	 	:= ""
	Local aArea      	:= BAX->(GetArea())
	LOCAL lAltCus    	:= Iif(Len(aDadRda)>=30,Iif(aDadRda[30]=="1",.T.,.F.),.F.)
	LOCAL cDado      	:= ""
	LOCAL cSQL       	:= ""
	LOCAL nFor       	:= 0
	LOCAL nInd       	:= 1
	LOCAL cMV_PLSREGE	:= GetNewPar("MV_PLSREGE","1")
	LOCAL aRetGeral  	:= {}
	LOCAL lTratarEsp	:= .T.
	LOCAL cNomRda	 	:= Iif(BAU->BAU_CODIGO <> cCodRDA,Posicione("BAU",1,xFilial("BAU")+cCodRDA,'BAU_NOME'),BAU->BAU_NOME)
	LOCAL bAddCriPad	:= { |cAlias| If(!PLSCHKExi(aCodCri,If(!lSolicitante,__aCdCri020[1],__aCdCri039[1])+cCodPro),;
		(aadd(aCodCri,{If(!lSolicitante,__aCdCri020[1],__aCdCri039[1]),IF(!lSolicitante,cDes20,cDes39);
		,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro}),PLSCOMPCRI(aCodCri,cAlias)), ) }
	LOCAL cNameBBM		:= RetSQLName("BBM")
	LOCAL cFilBBM   	:= xFilial("BBM")
	LOCAL cNameBC0  	:= RetSQLName("BC0")
	LOCAL cFilBC0   	:= xFilial("BC0")
	LOCAL cNameBBN  	:= RetSQLName("BBN")
	LOCAL cFilBBN   	:= xFilial("BBN")
	LOCAL lGlo20 		:= PLSPOSGLO(PLSINTPAD(),__aCdCri020[1],__aCdCri020[2],cLOCALExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri020[1]} )
	LOCAL cDes20 		:= PLSBCTDESC()//RDA nao autorizada a executar o procedimento (Campo Executa/Solicita/Ambos
	LOCAL lGlo39 		:= PLSPOSGLO(PLSINTPAD(),__aCdCri039[1],__aCdCri039[2],cLOCALExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri039[1]} )
	LOCAL cDes39 		:= PLSBCTDESC()//Solicitante nao autorizado a solicitar este procedimento (Campo Executa/Solicita/Ambos)
	LOCAL lGlo21 		:= PLSPOSGLO(PLSINTPAD(),__aCdCri021[1],__aCdCri021[2],cLOCALExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri021[1]} )
	LOCAL cDes21 		:= PLSBCTDESC()//Procedimento bloqueado na especialidade de Rede de atendimento.
	LOCAL lGlo103 		:= PLSPOSGLO(PLSINTPAD(),__aCdCri104[1],__aCdCri104[2],cLOCALExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri104[1]} )
	LOCAL cDes103 		:= PLSBCTDESC()//Rede de atendimento de Alto Custo
	LOCAL cVarAux		:= ""
	LOCAL lGlo181 		:= PLSPOSGLO(PLSINTPAD(),__aCdCri181[1],__aCdCri181[2],cLOCALExec)
	LOCAL cDes181 		:= PLSBCTDESC()//Procedimento bloqueado na sub-especialidade de Rede de atendimento
	LOCAL lGlo177 		:= PLSPOSGLO(PLSINTPAD(),__aCdCri177[1],__aCdCri177[2],cLOCALExec)//Cobranca bloqueada devido ao Parcelamento
	LOCAL nOrdBAX  		:= BAX->(IndexOrd())
	LOCAL nRecBAX  		:= BAX->(Recno())
	LOCAL bOrdBAX 		:= { || Iif(BAX->(IndexOrd()) <> nOrdBAX,BAX->(DbSetOrder(nOrdBAX)),) }
	LOCAL bRecBAX 		:= { || Iif(BAX->(Recno()) <> nRecBAX,BAX->(dbGoTo(nRecBAX)),)}
	LOCAL cOrdPes  		:= "1"
	LOCAL cChave   		:= ""
	LOCAL ni       		:= 0
	LOCAL lCond	    	:= .F.
	LOCAL cFilLog   	:= "PLSTREXE.LOG"
	LOCAL lLogExe   	:= PLSLGEXE()
	LOCAL lGrupo    	:= .F.
	LOCAL lFoundBC0 	:= .F.
	LOCAL nForBE9   	:= 1
	LOCAL lFoundBE9 	:= .F.
	LOCAL cNameBE9  	:= RetSqlName("BE9")
	LOCAL lTrtSubEsp 	:=.F.
	LOCAL lPrcOutEsp 	:=.f.
	LOCAL lContinua  	:= .T.
	LOCAL lBC0_VIGDE  	:= BC0->(FieldPos("BC0_VIGDE")) > 0
	LOCAL lBC0_VIGATE 	:= BC0->(FieldPos("BC0_VIGATE")) > 0
	LOCAL lBC0_DATBLO 	:= BC0->(FieldPos("BC0_DATBLO")) > 0
	LOCAL lBFP_DATVAL 	:= BFP->(FieldPos("BFP_DATVAL")) > 0
	LOCAL lBBM_DATVAL 	:= BBM->(FieldPos("BBM_DATVAL")) > 0
	LOCAL lAutorB3Z         := .F.
	LOCAL lAutorB0G         := .F.
	LOCAL aAreaBI3          := {}
	LOCAL cWhile			:= ""
	Local nTry				:= 0
	
	DEFAULT cCodEsp     := aDadRDA[15]
	DEFAULT cCodLoc     := Subs(aDadRDA[12],1,3)
	DEFAULT lSolicitante:= .F.
	DEFAULT aLocais  	:= {}
	DEFAULT dDatPro     := dDataBase
	DEFAULT aBD7		:= {}
	DEFAULT cEspSol	  	:= ''
	DEFAULT cEspExe		:= ''
	DEFAULT lTiss		:= .F.
	DEFAULT lTLocal		:= .f.
	DEFAULT lLimpCri    := .F.
	DEFAULT lVldXML		:= .F.
	//Preventiva de erros caso o aDadUser esteja vazio
	If Type("aDadUsr") <> "U"
		aDadUsr := PLSGETUSR()
	Endif
	
	If Len(aDadUsr) >= 71
		cCodPla	:= aDadUsr[11]
		cVersao	:= aDadUsr[12]
		cSexo 	:= aDadUsr[25]
		nIdade	:= aDadUsr[27]
		cCodGru	:= aDadUsr[71]
	Endif
	
	If Len(Alltrim(cCodLoc)) > 3 // Tratamento para chamadas com a localidade para nao dar problema no indice
		cCodLoc := Subs(cCodLoc,1,3) // pego apenas o local
	EndIf
	
	__aNiveis := PLSESPNIV(cCdTbPd)
	nNiveis   := (__aNiveis[1]+1)
	
	Eval(bOrdBAX)
	
	If lTiss
		aLocais := PLSLOCRDA(cCodRda,cOpeRda)//o alocais nao vem preenchido quando eh tiss
	Endif
	
	If !lTiss
		
		lCriti83 := .F.
		
		If BAX->(MsSeek(xFilial("BAX")+cCodRda+cOpeRda+cCodLoc+cCodEsp))
			
			If BAX->(FieldPos("BAX_ORDPES")) > 0 .And. BAX->BAX_ORDPES == "2"
				cOrdPes := "2"
			Endif
			
			If BAX->BAX_CONESP <> "0"
				lTratarEsp := .T.
			Else
				lTratarEsp := .F.
			EndIf
			
			//se o aLocais estiver preenchido eu tenho que varrer todos os locais, pois eu vou checar em todos os locais daquele prestador
			If Len(aLocais) > 1
				For nI:=1 to Len(aLocais)
					If BAX->(MsSeek(xFilial("BAX")+cCodRda+cOpeRda+aLocais[nI][1]+cCodEsp))
						If ( dDatpro >= BAX->BAX_DATBLO) .and. !Empty(BAX->BAX_DATBLO) .and. !lCriti83
							lCriti83 := .T.
						Else
							lCriti83 := .F.
							exit
						Endif
					Endif
				Next
			Else
				If ( dDatpro >= BAX->BAX_DATBLO) .and. !Empty(BAX->BAX_DATBLO)
					lCriti83 := .T.
				Else
					lCriti83 := .F.
				Endif
			Endif
			//Verifica a data de bloqueio da especialidade
			If PLSPOSGLO(PLSINTPAD(),__aCdCri083[1],__aCdCri083[2]) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri083[1]} ).and.( dDatpro >= BAX->BAX_DATBLO) .and. !Empty(BAX->BAX_DATBLO)
				
				aadd(aCodCri,{__aCdCri083[1],PLSBCTDESC(),"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro})
				aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
				aadd(aCodCri,{"","Especialidade",cCodEsp+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cCodEsp,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
				
				PLSCOMPCRI(aCodCri,"BAX")
				// Alimenta o caminho no log do XML.
				if Type("cNvCriXML") <> "U" .And. lVldXml
					Eval(__bErrXML,aCodCri)
				endif
				
				Return(Eval(__bRetErr,"BAX",cCodRda+cOpeRda+cCodLoc+cCodEsp))
			Endif
			// Fatores que levam a liberacao direto, sem nem checar regras...
			If BAX->(FieldPos("BAX_LIMATM")) > 0 .And. ;	// se existe o campo
				BAX->BAX_LIMATM == "1" .And. ;           	// se libera material e medicamento
				!(BR8->BR8_TPPROC $ "0/4/6") .And. ;		 	// o procedimento eh material e medicamento
				!Empty(BR8->BR8_TPPROC)				     	// o procedimento eh material e medicamento
				
				BAX->(RestArea(aArea))
				Return(Eval(__bRetAut,"0","BAX",BAX->(BAX_CODIGO+BAX_CODINT+BAX_CODLOC+BAX_CODESP)))    // 0 -> Dispensa autorizacao
				
			Endif
			
		Endif
		
		Eval(bOrdBAX)
		Eval(bRecBAX)
		
		If ! lSolicitante .And. ! lGlo20 .And. ! lGlo21
			
			BAX->(RestArea(aArea))
			Return(Eval(__bRetAut,"0","BAQ",cOpeRDA+cCodEsp)) // 0 -> Dispensa autorizacao
			
		ElseIf ! lGlo39 .And. ! lGlo21
			
			BAX->(RestArea(aArea))
			Return(Eval(__bRetAut,"0","BAQ",cOpeRDA+cCodEsp))
			
		Endif
		// Niveis a serem verificados e suas ordens de prioridade...
		//
		// 1o. - BAU - Redes de Atendimento se e de alto custo ou nao
		// 2o. - BBI - Produtos que ele pode ou nao atender...
		// 3o. - BBN - Procedimentos nao autorizados...
		// 4o. - BC0 - Procedimentos Autorizados...
		// 5o. - BBM - Especialidade X Procecimentos...
		
		// 1o. BAU - Redes de Atendimento se e de alto custo ou nao
		If ! lSolicitante .And. lAltCus .And. lGlo103
			
			If !PLSCHKExi(aCodCri,__aCdCri104[1]+cCodPro)
				
				AaDd(aCodCri,{__aCdCri104[1],cDes103,"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro})
				aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
				aadd(aCodCri,{"","Especialidade",cCodEsp+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cCodEsp,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,"BAU")
				
				// Alimenta o caminho no log do XML.
				if Type("cNvCriXML") <> "U" .And. lVldXml
					Eval(__bErrXML,aCodCri)
				endif
				
			Endif
			
			BAX->(RestArea(aArea))
			Return(Eval(__bRetErr,"BAU",cCodRda+cOpeRda+cCodLoc+cCodEsp+cCodPla+cVersao))
			
		Endif
	Endif
	// 2o. BBI - Produtos que ele pode ou nao atender...
	If (! lSolicitante .Or. GetNewPar("MV_CRPLSOL",.F.)) .And. PLSPOSGLO(PLSINTPAD(),__aCdCri062[1],__aCdCri062[2],cLOCALExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri062[1]} )
		
		If !Empty(cCodGru)
			BBI->(DbSetOrder(2))
			lCond := BBI->(MsSeek(xFilial("BBI")+cCodRda+cOpeRda+cCodLoc+cCodEsp+cCodGru))
		Endif
		
		If !lCond
			BBI->(DbSetOrder(1))
			lCond := BBI->(DbSeek(xFilial("BBI")+cCodRda+cOpeRda+cCodLoc+cCodEsp+cCodPla+cVersao))
		Endif
		
		//quando for xml tiss checa em todos os locais
		if Len(aLocais) > 0 .and. ((!lCond) .or. (lCond .And. BBI->BBI_ATIVO == "0"))//quando eh importacao xml eu tenho que checar todos os locais
			
			nRecnoBBI 	:= BBI->(recno())
			
			for nI := 1 to len(aLocais)
				
				cCodLoc := aLocais[nI,1]
				
				if BBI->( DbSeek( xFilial("BBI") + cCodRda + cOpeRda + cCodLoc + cCodEsp + cCodPla + cVersao) )
					
					if BBI->BBI_ATIVO <> "0"
						lCond := .t.
						exit
					endIf
					
				endIf
				
			next
			
			if !lCond
				BBI->(DbGoTo(nRecnoBBI))
			endIf
			
		endIf
		
		
		If lCond .And. BBI->BBI_ATIVO <> "0" .And. PLSINTVAL("BBI","BBI_VIGDE","BBI_VIGATE",dDatPro) .and. !lTiss
			
			BE9->(DbSetOrder(1))//BE9_FILIAL+BE9_CODIGO+BE9_CODINT+BE9_CODLOC+BE9_CODESP+BE9_CODPLA+BE9_CODPAD+BE9_CODPRO
			
			If !BE9->(DbSeek(xFilial("BE9")+cCodRda+cOpeRda+Subs(cCodLoc,1,3)+cCodEsp+cCodPla+cCdTbPd+cCodPro))
				
				For nForBE9 := 1 To nNiveis
					
					If nForBE9 == 1
						cCodAux := cCodPro
						cChave  := xFilial("BE9")+cCodRda+cOpeRda+Subs(cCodLoc,1,3)+cCodEsp+cCodPla+cCdTbPd+cCodPro
						cWhile	 := "BE9->(BE9_FILIAL+BE9_CODIGO+BE9_CODINT+BE9_CODLOC+BE9_CODESP+BE9_CODPLA+BE9_CODPAD+BE9_CODPRO)"
					Else
						cCodAux := Subs(cCodPro,__aNiveis[2,(nForBE9-1),1],__aNiveis[2,(nForBE9-1),2])
						cCodAux := cCodAux+Space(Len(BE9->BE9_CDNV01)-Len(cCodAux))+__aNiveis[2,(nForBE9-1),3]
						cChave  := xFilial("BE9")+cCodRda+cOpeRda+Subs(cCodLoc,1,3)+cCodEsp+cCodPla+cCdTbPd+cCodAux
						cWhile	 := "BE9->(BE9_FILIAL+BE9_CODIGO+BE9_CODINT+BE9_CODLOC+BE9_CODESP+BE9_CODPLA+BE9_CODPAD+BE9_CODPRO)"
					Endif
					
					BE9->(DbSetOrder(nForBE9))
					BE9->(DbSeek(cChave))
					
					If BE9->(Found())
						lFoundBE9:= .T.
						Exit
					Endif
					
				Next
				
			Else
				lFoundBE9:= .T.
				cChave   := xFilial("BE9")+cCodRda+cOpeRda+Subs(cCodLoc,1,3)+cCodEsp+cCodPla+cCdTbPd+cCodPro
				cWhile	 := "BE9->(BE9_FILIAL+BE9_CODIGO+BE9_CODINT+BE9_CODLOC+BE9_CODESP+BE9_CODPLA+BE9_CODPAD+BE9_CODPRO)"
			EndIf
			
			If !lFoundBE9 .and. !Empty(cCodGru)
				
				BE9->(DbSetOrder(11))//BE9_FILIAL+BE9_CODINT+BE9_CODIGO+BE9_CODLOC+BE9_CODESP+BE9_CODGRU+BE9_CODPLA+BE9_CODTAB+BE9_CODPAD+BE9_CODPRO
				
				If BE9->(MsSeek(xFilial("BE9")+cOpeRda+cCodRda+Subs(cCodLoc,1,3)+cCodEsp+cCodGru))
					lFoundBE9:= .T.
					cChave   := xFilial("BE9")+cOpeRda+cCodRda+Subs(cCodLoc,1,3)+cCodEsp+cCodGru
					cWhile	 := "BE9->(BE9_FILIAL+BE9_CODINT+BE9_CODIGO+BE9_CODLOC+BE9_CODESP+BE9_CODGRU)"
				EndIf
				
			Endif
			
			While &(cWhile) == cChave .And. !BE9->(Eof())
				If (BE9->BE9_VIGDE <= dDatPro .And. BE9->BE9_VIGATE >= dDatPro) .Or. BE9->BE9_VIGATE == CtoD(Space(TamSx3("BE9_VIGATE")[1]))
					Exit
				EndIf
				BE9->(DbSkip())
			EndDo
			
			If lFoundBE9 .And. BE9->BE9_ATIVO <> "0"  .And. PLSINTVAL("BE9","BE9_VIGDE","BE9_VIGATE",dDatPro)
				
				If PLSPOSGLO(PLSINTPAD(),__aCdCri126[1],__aCdCri126[2],cLOCALExec) .and. BEA->BEA_TIPADM == "6" .AND. BE9->BE9_URGEN == "1".AND. BE9->BE9_ELET == "0"
					
					aadd(aCodCri,{__aCdCri126[1],PLSBCTDESC(),"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro}) //552###"Tipo de Admissão Inválida"
					aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
					aadd(aCodCri,{"","Especialidade",cCodEsp+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cCodEsp,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
					// Alias e caminho da critica.
					PLSCOMPCRI(aCodCri,"BE9")
					// Alimenta o caminho no log do XML.
					if Type("cNvCriXML") <> "U" .And. lVldXml
						Eval(__bErrXML,aCodCri)
					endif
					Return(Eval(__bRetErr,"BE9",cChave))
					
				EndIf
				
				If PLSPOSGLO(PLSINTPAD(),__aCdCri126[1],__aCdCri126[2],cLOCALExec) .and. BEA->BEA_TIPADM == "5" .AND. BE9->BE9_ELET == "1".AND. BE9->BE9_URGEN == "0"
					
					aadd(aCodCri,{__aCdCri126[1],PLSBCTDESC(),"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro}) //552###"Tipo de Admissão Inválida"
					aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
					aadd(aCodCri,{"","Especialidade",cCodEsp+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cCodEsp,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
					// Alias e caminho da critica.
					PLSCOMPCRI(aCodCri,"BE9")
					// Alimenta o caminho no log do XML.
					if Type("cNvCriXML") <> "U" .And. lVldXml
						Eval(__bErrXML,aCodCri)
					endif
					Return(Eval(__bRetErr,"BE9",cChave))
					
				EndIf
				
				If PLSPOSGLO(PLSINTPAD(),__aCdCri127[1],__aCdCri127[2],cLOCALExec) .And. Len(aDadUsr)>=41 .And. Empty(Alltrim(aDadUsr[41])) .AND. BE9->BE9_PF == "0"
					
					aadd(aCodCri,{__aCdCri127[1],PLSBCTDESC(),"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro}) //"553"###"Tipo de Contrato Inválido"
					aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
					aadd(aCodCri,{"","Especialidade",cCodEsp+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cCodEsp,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
					// Alias e caminho da critica.
					PLSCOMPCRI(aCodCri,"BE9")
					// Alimenta o caminho no log do XML.
					if Type("cNvCriXML") <> "U" .And. lVldXml
						Eval(__bErrXML,aCodCri)
					endif
					Return(Eval(__bRetErr,"BE9",cChave))
					
				EndIf
				
				If PLSPOSGLO(PLSINTPAD(),__aCdCri127[1],__aCdCri127[2],cLOCALExec) .And. Len(aDadUsr)>=41 .And. !Empty(Alltrim(aDadUsr[41])) .AND. BE9->BE9_PJ == "0"
					
					aadd(aCodCri,{__aCdCri127[1],PLSBCTDESC(),"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro}) //"553"###"Tipo de Contrato Inválido"
					aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
					aadd(aCodCri,{"","Especialidade",cCodEsp+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cCodEsp,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
					// Alias e caminho da critica.
					PLSCOMPCRI(aCodCri,"BE9")
					// Alimenta o caminho no log do XML.
					if Type("cNvCriXML") <> "U" .And. lVldXml
						Eval(__bErrXML,aCodCri)
					endif
					
					Return(Eval(__bRetErr,"BE9",cChave))
					
				EndIf
				
				If PLSPOSGLO(PLSINTPAD(),__aCdCri128[1],__aCdCri128[2],cLOCALExec) .and. BE9->BE9_ATEINT == "0" .AND. BE9->BE9_ATEEXT == "1"
					
					aadd(aCodCri,{__aCdCri128[1],PLSBCTDESC(),"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro}) //"554"###"Tipo de Atendimento Inválido"
					aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
					aadd(aCodCri,{"","Especialidade",cCodEsp+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cCodEsp,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
					// Alias e caminho da critica.
					PLSCOMPCRI(aCodCri,"BE9")
					// Alimenta o caminho no log do XML.
					if Type("cNvCriXML") <> "U" .And. lVldXml
						Eval(__bErrXML,aCodCri)
					endif
					
					Return(Eval(__bRetErr,"BE9",cChave))
					
				EndIf
				
			ElseIf BE9->BE9_ATIVO == "0" .Or. ; //Se estiver inativo
				(BE9->BE9_ATIVO <> "0" .And. !PLSINTVAL("BE9","BE9_VIGDE","BE9_VIGATE",dDatPro))//Ativo fora da vigencia
				
				If PLSPOSGLO(PLSINTPAD(),__aCdCri044[1],__aCdCri044[2],cLOCALExec)
					
					If 	!PLSCHKExi(aCodCri,__aCdCri044[1]+cCodPro)         //não monta se já existir a critica
						aadd(aCodCri,{__aCdCri044[1],PLSBCTDESC(),"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro})
						aadd(aCodCri,{"","Procedimento",cCdTbPd+"-"+cCodPro,"","",cCdTbPd,cCodPro})
						aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
						aadd(aCodCri,{"","Especialidade",cCodEsp+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cCodEsp,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
						
						
						
						// Alias e caminho da critica.
						PLSCOMPCRI(aCodCri,"BE9")
						// Alimenta o caminho no log do XML.
						if Type("cNvCriXML") <> "U" .And. lVldXml
							Eval(__bErrXML,aCodCri)
						endif
						
					Endif
					BAX->(RestArea(aArea))
					
					If lLogExe
						PlsLogFil("",cFilLog)
						PlsLogFil("PLSAUTPMDD - "+STR0090+" [5] BE9",cFilLog) //"Retorno na posição"
						PlsLogFil("",cFilLog)
					Endif
					
					Return(Eval(__bRetErr,"BE9",cCodRda+cOpeRda+cCodLoc+cCodEsp+cCodPla+cVersao))
					
				EndIf
				
			EndIf
			
		ElseIf lCond .And. BBI->BBI_ATIVO == "0" .Or. ;//Se estiver inativo
			(lCond .And. BBI->BBI_ATIVO <> "0" .And. !PLSINTVAL("BBI","BBI_VIGDE","BBI_VIGATE",dDatPro))//Ativo fora da vigencia
			
			If PLSPOSGLO(PLSINTPAD(),__aCdCri062[1],__aCdCri062[2],cLOCALExec)
				
				If !lTiss
					
					if !PLSCHKExi(aCodCri,__aCdCri062[1]+cCodPro)
						aadd(aCodCri,{__aCdCri062[1],PLSBCTDESC(),"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro})
						aadd(aCodCri,{""   ,STR0017,cCodPla+cVersao,"","",cCdTbPd,cCodPro}) //"Produto do Usuario"
						aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
						aadd(aCodCri,{"","Especialidade",cCodEsp+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cCodEsp,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
						// Alias e caminho da critica.
						PLSCOMPCRI(aCodCri,"BBI")
						// Alimenta o caminho no log do XML.
						if Type("cNvCriXML") <> "U" .And. lVldXml
							Eval(__bErrXML,aCodCri)
						endif
						BAX->(RestArea(aArea))
						
						If lLogExe
							PlsLogFil("",cFilLog)
							PlsLogFil("PLSAUTPMDD - "+STR0090+" [5] BBI",cFilLog) //"Retorno na posição"
							PlsLogFil("",cFilLog)
						Endif
					endIf
					
					Return(Eval(__bRetErr,"BBI",cCodRda+cOpeRda+cCodLoc+cCodEsp+cCodPla+cVersao))
					
				Else
					Return(.F.)
				Endif
			EndIf
			
		Endif
		
	EndIf
	// Este for trata a regra de quem eu vou checar primeiro, ou seja, se sao
	// os procedimentos autorizados ou os nao autorizados
	While nInd <= 2
		
		If (nInd == 1 .and. cOrdPes == "1") .or. (nInd == 2 .and. cOrdPes == "2")
			// 3o. BBN - Procedimentos nao autorizados...
			BBN->(DbSetOrder(1))
			If BBN->(MsSeek(cFilBBN+cCodRDA+cOpeRDA+cCodLoc+cCodEsp))
				
				If ! lSolicitante .or. getNewPar("MV_PLEXSL", .f.)
				
					// 1 Grupo, 2 Sub-Grupo e 3 Item...
					For nFor := 1 To nNiveis
						
						cSQL := "SELECT BBN_FILIAL FROM "+cNameBBN+" WHERE "
						cSQL += "BBN_FILIAL = '"+cFilBBN+"' AND "
						cSQL += "BBN_CODIGO = '"+cCodRDA+"' AND "
						cSQL += "BBN_CODINT = '"+cOpeRDA+"' AND "
						cSQL += "BBN_CODLOC = '"+cCodLoc+"' AND "
						cSQL += "BBN_CODESP = '"+cCodEsp+"' AND "
						cSQL += "BBN_CODPAD = '"+cCdTbPd+"' AND "
						If nFor == 1
							cSQL += "BBN_CODPSA = '"+AllTrim(cCodPro)+"' AND "
						Else
							cSQL += "BBN_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])+"' AND "
							cSQL += "BBN_NIVEL = '"+__aNiveis[2,(nFor-1),3]+"' AND "
						Endif
						cSQL +=  cNameBBN+".D_E_L_E_T_ = ''"
						
						BBN->(PLSQuery(cSQL,"PLSAUTPMDD"))      //100% de custo
						If ! PLSAUTPMDD->(Eof())
							// Procedimento autorizado...
							PLSPOSGLO(PLSINTPAD(),__aCdCri044[1],__aCdCri044[2],cLOCALExec)
							If !PLSCHKExi(aCodCri,__aCdCri044[1]+cCodPro)
								
								aadd(aCodCri,{__aCdCri044[1],PLSBCTDESC(),"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro})
								aadd(aCodCri,{"","Procedimento",cCdTbPd+"-"+cCodPro,"","",cCdTbPd,cCodPro})
								aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
								aadd(aCodCri,{"","Especialidade",cCodEsp+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cCodEsp,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
								// Alias e caminho da critica.
								PLSCOMPCRI(aCodCri,"BBN")
								// Alimenta o caminho no log do XML.
								if Type("cNvCriXML") <> "U" .And. lVldXml
									Eval(__bErrXML,aCodCri)
								endif
								
							Else
								aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
								aadd(aCodCri,{"","Especialidade",cCodEsp+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cCodEsp,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
							Endif
							
							PLSAUTPMDD->(DbCloseArea())
							BAX->(RestArea(aArea))
							
							if lTiss
								Return .F.
							else
								Return(Eval(__bRetErr,"BBN",cCodRDA+cOpeRDA+cCodLoc+cCodEsp+cCdTbPd+cCodPro))
							EndIf
						EndIf
						
						PLSAUTPMDD->(DbCloseArea())
						BAX->(RestArea(aArea))
						
					Next//For nFor := 1 To nNiveis
					
				Endif
				
			Endif
			
		Endif
		
		If (nInd == 2 .and. cOrdPes == "1")  .or. (nInd == 1 .and. cOrdPes == "2")
			// 4o. BC0 - Procedimentos Autorizados...
			// 1 Grupo, 2 Sub-Grupo e 3 Item...
			BC0->(DbSetOrder(1))
			// Quando eh solicitante eu tenho que olhar os BC0 dele independentemente
			// do local ou a especialidade
			If ExistBlock("PLSESP01")
				lContinua :=  ExecBlock("PLSESP01" ,.F.,.F.,{cCdTbPd,cCodPro,aDadRDA,aDadUsr,cCodEsp,cCodLoc,dDatpro})
			Endif
			
			If  !lSolicitante
				cChave    := cCodLoc+cCodEsp
				lFoundBC0 := BC0->(MsSeek(cFilBC0+cCodRDA+cOpeRDA+cChave))
			Else
				
				cChave    := cCodLoc
				lFoundBC0 := BC0->(MsSeek(cFilBC0+cCodRDA+cOpeRDA+cChave))
				
				If !lFoundBC0 .and. Len(aLocais) >= 1
					
					For nI := 1 to Len(aLocais)
						
						cChave := aLocais[nI][1]
						lFoundBC0 := BC0->(MsSeek(cFilBC0+cCodRDA+cOpeRDA+cChave))
						If lFoundBC0
							exit
						Endif
						
					Next
					
				Endif
				
			Endif
			
			If lFoundBC0
				
				For nFor := 1 To nNiveis
					
					cSQL := "SELECT BC0_TIPO FROM "+cNameBC0+" WHERE "
					cSQL += "BC0_FILIAL = '"+cFilBC0+"' AND "
					cSQL += "BC0_CODIGO = '"+cCodRDA+"' AND "
					cSQL += "BC0_CODINT = '"+cOpeRDA+"' AND "
					// se o solicitante tem mais de um local eu tenho que pesquisar em todos
					If Len(aLocais) >= 1 .and. lSolicitante
						For nI := 1 to Len(aLocais)
							
							If nI == 1
								cSQL += "("
							Endif
							cSQL += "BC0_CODLOC = '"+aLocais[nI][1]+"'  "
							If nI <> Len(aLocais)
								cSQL += " OR "
							Else
								cSQL += ") AND "
							Endif
						Next//For nI := 1 to Len(aLocais)
					Else
						cSQL += "BC0_CODLOC = '"+cCodLoc+"' AND "
					Endif
					cSQL += "BC0_CODESP = '"+cCodEsp+"' AND "
					cSQL += "BC0_CODPAD = '"+cCdTbPd+"' AND "
					If nFor == 1
						cSQL += "BC0_CODOPC = '"+AllTrim(cCodPro)+"' AND "
					Else
						cSQL += "BC0_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])+"' AND "
						cSQL += "BC0_NIVEL = '"+__aNiveis[2,(nFor-1),3]+"' AND "
					Endif
					// Tratamento do novo campo vigencia criado, no futuro o else fieldpos tem q ser apagado.
					If lBC0_VIGDE .and. lBC0_VIGATE
						cSQL += "( '"+dtos(dDatPro)+"' >= BC0_VIGDE  OR BC0_VIGDE = '' ) AND "
						cSQL += "( '"+dtos(dDatPro)+"' <= BC0_VIGATE OR BC0_VIGATE = '' ) AND "
					Endif
					If lBC0_DATBLO
						cSQL += "(BC0_DATBLO = ''  OR BC0_DATBLO > '"+dtos(dDatPro)+"' ) AND "
					Endif
					cSQL += cNameBC0+".D_E_L_E_T_ = ''"
					PLSQuery(cSQL,"PLSAUTPMDD") //100% de custo
					
					lAutorizou := .F.
					If ! PLSAUTPMDD->(Eof())
						//Quando o aLocais esta preenchido com mais de um local eu tenho que varrer todos os locais se em pelo menos um local o prestador
						//puder executar eu libero a execução, esta regra é equivalente a do executante.. se em pelo menos um local ele pode fazer.. eu libero..
						While ! PLSAUTPMDD->(Eof())
							If PLSAUTPMDD->BC0_TIPO == "3" .Or. PLSAUTPMDD->BC0_TIPO == cTipo
								lAutorizou := .T.
								exit
							Endif
							PLSAUTPMDD->(DbSkip())
						Enddo
						// Procedimento autorizado...
						If lAutorizou
							
							PLSAUTPMDD->(DbCloseArea())
							BAX->(RestArea(aArea))
							
							If ltiss
								return .T.
							else
								Return(Eval(__bRetAut,"0","BC0",cCodRDA+cOpeRda+cCodLoc+cCodEsp+cCdTbPd+cCodPro))
							EndIf
							
						Else
							
							PLSAUTPMDD->(DbCloseArea())
							BAX->(RestArea(aArea))
							Eval(bAddCriPad,"BC0")
							
							aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
							aadd(aCodCri,{"","Especialidade",cCodEsp+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cCodEsp,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
							
							if lTiss
								return .F.
							else
								Return(Eval(__bRetErr,"BC0",cCodRDA+cOpeRda+cCodLoc+cCodEsp+cCdTbPd+cCodPro))
							EndIf
							
						Endif
						
					Else
						
						PLSAUTPMDD->(DbCloseArea())
						BAX->(RestArea(aArea))
						
					Endif
					
				Next//For nFor := 1 To nNiveis
				
			Endif
			
		EndIf
		
		nInd++
		
	Enddo
	// 4.1o. B3Z - Excecoes Rede Atendimento PTU
	If AllTrim(GETNEWPAR("MV_PLRDREF","0")) == "1" .And. AllTrim(GETNEWPAR("MV_PLSUNI","0")) == "1"
		B3Z->(DbSetOrder(1))//B3Z_FILIAL+B3Z_CODIGO+B3Z_VERSAO+B3Z_CODRDA
		If B3Z->(DbSeek(xFilial("B3Z")+cOpeRDA+cCodPla+cVersao+cCodRDA))
			//Aqui nego diretamente
			If B3Z->B3Z_INDEXC == "2"
				cChave := cOpeRDA+cCodPla+cVersao+cCodRDA
				PLSPOSGLO(PLSINTPAD(),__aCdCri214[1],__aCdCri214[2],cLOCALExec)
				aadd(aCodCri,{__aCdCri214[1],PLSBCTDESC(),"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro})
				aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,"B3Z")
				// Alimenta o caminho no log do XML.
				if Type("cNvCriXML") <> "U" .And. lVldXml
					Eval(__bErrXML,aCodCri)
				endif
				Return(Eval(__bRetErr,"B3Z",cChave))
				
				//Aqui autorizo diretamente
			ElseIf B3Z->B3Z_INDEXC == "1"
				lAutorB3Z := .T.
			EndIf
		EndIf
		// 4.2o. B0G - Rede Referenciada PTU
		If !lAutorB3Z
			aAreaBI3	:= BI3->(GetArea())
			BI3->(DbSetOrder(1))//BI3_FILIAL+BI3_CODINT+BI3_CODIGO+BI3_VERSAO
			If BI3->(DbSeek(xFilial("BI3")+cOpeRDA+cCodPla+cVersao)) .And. !Empty(BI3->BI3_REDEDI)
				B0G->(DbSetOrder(1))//B0G_FILIAL+B0G_CODRDA
				If B0G->(DbSeek(xFilial("B0G")+cCodRDA))
					While xFilial("B0G")+cCodRDA == B0G->(B0G_FILIAL+B0G_CODRDA) .And. !B0G->(Eof())
						If Alltrim(BI3->BI3_REDEDI) == Alltrim(B0G->B0G_ABRRED)+Alltrim(B0G->B0G_CODREF)
							lAutorB0G := .T.
							Exit
						EndIf
						B0G->(DbSkip())
					EndDo
				EndIf
			Else
				//Se nao foi informado a Rede Referenciada no Produto nao valido
				lAutorB0G := .T.
			EndIf
			
			RestArea(aAreaBI3)
			
			If !lAutorB0G
				cChave := cOpeRDA+cCodPla+cVersao
				PLSPOSGLO(PLSINTPAD(),__aCdCri216[1],__aCdCri216[2],cLOCALExec)
				aadd(aCodCri,{__aCdCri216[1],PLSBCTDESC(),"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro})
				aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,"B0G")
				// Alimenta o caminho no log do XML.
				if Type("cNvCriXML") <> "U" .And. lVldXml
					Eval(__bErrXML,aCodCri)
				endif
				Return(Eval(__bRetErr,"B0G",cChave))
			EndIf
		EndIf
	EndIf
	// 5o. BFP - Sub-Especialidade X Procedimento...
	If !lTiss
		If BAX->(BAX_FILIAL+BAX_CODIGO+BAX_CODINT+BAX_CODLOC+BAX_CODESP) <> xFilial("BAX")+cCodRda+cOpeRda+cCodLoc+cCodEsp
			BAX->(DbSetOrder(1))
			lTratarEsp := BAX->(MsSeek(xFilial("BAX")+cCodRda+cOpeRda+cCodLoc+cCodEsp)) .And. BAX->BAX_CONESP <> "0"
		EndIf
		If !lTratarEsp .and. Len(aLocais) >= 1 .and. lSolicitante //quando eh solicitante eu tenho que verificar em todos os locais dele
			For nI := 1 to Len(aLocais)
				cLocTmp := aLocais[nI][1]
				lTratarEsp := BAX->(MsSeek(xFilial("BAX")+cCodRda+cOpeRda+cLocTmp+cCodEsp)) .And. BAX->BAX_CONESP <> "0"
				If lTratarEsp
					exit
				Endif
			Next
		Endif
		lTrtSubEsp :=!EmpTy(BAX->BAX_CODSUB) // Trata subs Especialidade
		
		If lTrtSubEsp .And. lGlo181 .And. !(cCodEsp $ GETNewPar("MV_PLSESPL","000"))
			
			BFP->(DbSetOrder(1))
			If BFP->(MsSeek(xFilial("BFP")+cOpeRda+cCodEsp+BAX->BAX_CODSUB))
				// 1 Grupo, 2 Sub-Grupo e 3 Item...
				For nFor := 1 To nNiveis
					
					cSQL := "SELECT BFP_TIPO, BFP_ATIVO FROM "+ RetSqlName("BFP")+" WHERE "
					cSQL += "BFP_FILIAL = '"+xFilial("BFP")+"' AND "
					cSQL += "BFP_CODINT = '"+cOpeRDA+"' AND "
					cSQL += "BFP_CODESP = '"+cCodEsp+"' AND "
					cSQL += "BFP_CODSUB = '"+BAX->BAX_CODSUB+"' AND "
					cSQL += "BFP_CODPAD = '"+cCdTbPd+"' AND "
					If lBFP_DATVAL
						cSQL += "( '"+dtos(dDatPro)+"' <= BFP_DATVAL OR BFP_DATVAL = '"+Space(10)+"' )   AND "
					Endif
					If nFor == 1
						cSQL += "BFP_CODPSA = '"+AllTrim(cCodPro)+"' AND "
					Else
						cSQL += "BFP_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])+"' AND "
						cSQL += "BFP_NIVEL = '"+__aNiveis[2,(nFor-1),3]+"' AND "
					Endif
					cSQL +=  " D_E_L_E_T_ = ''"
					PLSQuery(cSQL,"PLSAUTPMDD") //conferida
					
					If ! PLSAUTPMDD->(Eof())
						// Procedimento autorizado...
						If PLSAUTPMDD->BFP_ATIVO == "1"
							
							If PLSAUTPMDD->BFP_TIPO == "3" .Or. PLSAUTPMDD->BFP_TIPO == cTipo
								
								cVarAux := PLSAUTPMDD->BFP_TIPO
								PLSAUTPMDD->(DbCloseArea())
								BAX->(RestArea(aArea))
								
								Return(Eval(__bRetAut,"0","BFP",(cOpeRda+cCodEsp+cCdTbPd+cCodPro)))
								
							Else
								
								PLSAUTPMDD->(DbCloseArea())
								BAX->(RestArea(aArea))
								
								if (!lGlo181 .and. !lSolicitante) .or. (!lGlo39 .and. lSolicitante)
									
									Return(Eval(__bRetAut,"0","BFP",(cOpeRda+cCodEsp+cCdTbPd+cCodPro)))
									
								else
									
									Eval(bAddCriPad,"BFP")
									
									aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
									aadd(aCodCri,{"","Especialidade",cCodEsp+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cCodEsp,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
									
									Return(Eval(__bRetErr,"BFP",(cOpeRda+cCodEsp+cCdTbPd+cCodPro)))
									
								endif
								
							Endif
							
						Else
							
							If (!lSolicitante) .And. !PLSCHKExi(aCodCri,__aCdCri181[1]+cCodPro)
								
								aadd(aCodCri,{__aCdCri181[1],cDes181,"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro})
								aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
								aadd(aCodCri,{"","Especialidade",cCodEsp+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cCodEsp,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
								// Alias e caminho da critica.
								PLSCOMPCRI(aCodCri,"BFP")
								// Alimenta o caminho no log do XML.
								if Type("cNvCriXML") <> "U" .And. lVldXml
									Eval(__bErrXML,aCodCri)
								endif
								
							ElseIf !PLSCHKExi(aCodCri,__aCdCri039[1]+cCodPro) .And. !PLSCHKExi(aCodCri,__aCdCri021[1]+cCodPro)
								
								aadd(aCodCri,{__aCdCri039[1],cDes39,"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro})
								aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
								aadd(aCodCri,{"","Especialidade",cCodEsp+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cCodEsp,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
								// Alias e caminho da critica.
								PLSCOMPCRI(aCodCri,"BFP")
								// Alimenta o caminho no log do XML.
								if Type("cNvCriXML") <> "U" .And. lVldXml
									Eval(__bErrXML,aCodCri)
								endif
								
							Endif
							
							PLSAUTPMDD->(DbCloseArea())
							BAX->(RestArea(aArea))
							
							Return(Eval(__bRetErr,"BFP",(cOpeRda+cCodEsp+cCdTbPd+cCodPro)))
							
						Endif
						
					Else
						PLSAUTPMDD->(DbCloseArea())
						BAX->(RestArea(aArea))
					Endif
					
				Next//For nFor := 1 To nNiveis
				
			Endif
			
		Endif
	Endif
	// 6o. BBM - Especialidade X Procedimento...
	If BAX->(BAX_FILIAL+BAX_CODIGO+BAX_CODINT+BAX_CODLOC+BAX_CODESP) <> xFilial("BAX")+cCodRda+cOpeRda+cCodLoc+cCodEsp
		BAX->(DbSetOrder(1))
		lTratarEsp := BAX->(MsSeek(xFilial("BAX")+cCodRda+cOpeRda+cCodLoc+cCodEsp)) .And. BAX->BAX_CONESP <> "0"
	EndIf
	If !lTratarEsp .and. Len(aLocais) >= 1 .and. lSolicitante //quando eh solicitante eu tenho que verificar em todos os locais dele
		For nI := 1 to Len(aLocais)
			cLocTmp := aLocais[nI][1]
			lTratarEsp := BAX->(MsSeek(xFilial("BAX")+cCodRda+cOpeRda+cLocTmp+cCodEsp)) .And. BAX->BAX_CONESP <> "0"
			If lTratarEsp
				exit
			Endif
		Next
	Endif
	
	Eval(bOrdBAX)
	Eval(bRecBAX)
	If lTratarEsp .And. lGlo21 .And. !(cCodEsp $ GETNewPar("MV_PLSESPL","000"))
		
		BBM->(DbSetOrder(1))
		If BBM->(MsSeek(cFilBBM+cOpeRda+cCodEsp))
			// 1 Grupo, 2 Sub-Grupo e 3 Item...
			For nFor := 1 To nNiveis
				
				cSQL := "SELECT BBM_TIPO, BBM_ATIVO FROM "+cNameBBM+" WHERE "
				cSQL += "BBM_FILIAL = '"+cFilBBM+"' AND "
				cSQL += "BBM_CODINT = '"+cOpeRDA+"' AND "
				cSQL += "BBM_CODESP = '"+cCodEsp+"' AND "
				cSQL += "BBM_CODPAD = '"+cCdTbPd+"' AND "
				If lBBM_DATVAL
					cSQL += "( '"+dtos(dDatPro)+"' <= BBM_DATVAL OR BBM_DATVAL = '"+Space(10)+"' )   AND "
				Endif
				If nFor == 1
					cSQL += "BBM_CODPSA = '"+AllTrim(cCodPro)+"' AND "
				Else
					cSQL += "BBM_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])+"' AND "
					cSQL += "BBM_NIVEL = '"+__aNiveis[2,(nFor-1),3]+"' AND "
				Endif
				cSQL +=  cNameBBM+".D_E_L_E_T_ = ''"
				PLSQuery(cSQL,"PLSAUTPMDD") //conferida
				
				If ! PLSAUTPMDD->(Eof())
					// Procedimento autorizado...
					If PLSAUTPMDD->BBM_ATIVO == "1"  //.and. lContinua
						
						lPrcOutEsp := .T.
						If PLSAUTPMDD->BBM_TIPO == "3" .Or. PLSAUTPMDD->BBM_TIPO == cTipo
							cVarAux := PLSAUTPMDD->BBM_TIPO
							PLSAUTPMDD->(DbCloseArea())
							BAX->(RestArea(aArea))
							
							if lTiss
								return .T.
							else
								Return(Eval(__bRetAut,"0","BBM",(cOpeRda+cCodEsp+cCdTbPd+cCodPro)))
							EndIf
							
						Else
							
							PLSAUTPMDD->(DbCloseArea())
							BAX->(RestArea(aArea))
							
							if (!lGlo20 .and. !lSolicitante) .or. (!lGlo39 .and. lSolicitante)
								
								if lTiss
									return .T.
								else
									Return(Eval(__bRetAut,"0","BBM",(cOpeRda+cCodEsp+cCdTbPd+cCodPro)))
								EndIf
								
							else
								
								
								
								aadd(aCodCri,{__aCdCri021[1],cDes21,"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro})
								aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
								aadd(aCodCri,{"","Especialidade",cCodEsp+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cCodEsp,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
								
								If !lTiss
									Return(Eval(__bRetErr,"BBM",(cOpeRda+cCodEsp+cCdTbPd+cCodPro)))
								else
									return .F.
								EndIf
								
							endif
							
						Endif
						
					Else
						
						If ! lSolicitante .And. !PLSCHKExi(aCodCri,__aCdCri021[1]+cCodPro)
							
							aadd(aCodCri,{__aCdCri021[1],cDes21,"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro})
							aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
							aadd(aCodCri,{"","Especialidade",cCodEsp+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cCodEsp,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
							// Alias e caminho da critica.
							PLSCOMPCRI(aCodCri,"BBM")
							// Alimenta o caminho no log do XML.
							if Type("cNvCriXML") <> "U" .And. lVldXml
								Eval(__bErrXML,aCodCri)
							endif
							
						ElseIf !PLSCHKExi(aCodCri,__aCdCri039[1]+cCodPro) .And. !PLSCHKExi(aCodCri,__aCdCri021[1]+cCodPro)
							
							aadd(aCodCri,{__aCdCri039[1],cDes39,"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro})
							aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
							aadd(aCodCri,{"","Especialidade",cCodEsp+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cCodEsp,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
							// Alias e caminho da critica.
							PLSCOMPCRI(aCodCri,"BBM")
							// Alimenta o caminho no log do XML.
							if Type("cNvCriXML") <> "U" .And. lVldXml
								Eval(__bErrXML,aCodCri)
							endif
							
						Endif
						
						PLSAUTPMDD->(DbCloseArea())
						BAX->(RestArea(aArea))
						
						if lTiss
							return .F.
						else
							Return(Eval(__bRetErr,"BBM",(cOpeRda+cCodEsp+cCdTbPd+cCodPro)))
						EndIf
					Endif
					
				Else
					
					PLSAUTPMDD->(DbCloseArea())
					BAX->(RestArea(aArea))
					
					nTry++
				Endif
				
			Next//For nFor := 1 To nNiveis
			
			if nTry == nNiveis //Não achou na BBM
				if lTiss
					return .F.
				EndIf
			EndIf
		Endif
		
	Endif
	
	If !lTiss
		// Parametro MV_PLSREGE conteudo padrao 1
		//
		// 1 - Somente sera considerado o que estiver negado ou autorizado na
		//     especialidade. Caso tenha um procedimento que nao esteja
		//     parametrizado o sistema vai criticar o direito de execucao da rda
		//
		// 2 - Caso nao tenha parametrizado na especialidade o sistema vai autorizar
		//     E a excessao do caso acima
		//
		If !(cCodEsp $ GETNewPar("MV_PLSESPL","000"))
			
			If cMV_PLSREGE == "1"
				
				If ! lSolicitante .And. !PLSCHKExi(aCodCri,__aCdCri021[1]+cCodPro)
					
					If PLSPOSGLO(PLSINTPAD(),__aCdCri021[1],__aCdCri021[2],cLOCALExec,'1')
						aadd(aCodCri,{__aCdCri021[1],cDes21,"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro})
						aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
						aadd(aCodCri,{"","Especialidade",cCodEsp+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cCodEsp,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
						// Alias e caminho da critica.
						PLSCOMPCRI(aCodCri,"BAQ")
						// Alimenta o caminho no log do XML.
						if Type("cNvCriXML") <> "U" .And. lVldXml
							Eval(__bErrXML,aCodCri)
						endif
					Endif
					
				ElseIf !PLSCHKExi(aCodCri,__aCdCri039[1]+cCodPro) .And. !PLSCHKExi(aCodCri,__aCdCri021[1]+cCodPro)
					If PLSPOSGLO(PLSINTPAD(),__aCdCri039[1],__aCdCri039[2],cLOCALExec,'1')
						aadd(aCodCri,{__aCdCri039[1],cDes39,"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro})
						aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
						aadd(aCodCri,{"","Especialidade",cCodEsp+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cCodEsp,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
						// Alias e caminho da critica.
						PLSCOMPCRI(aCodCri,"BAQ")
						// Alimenta o caminho no log do XML.
						if Type("cNvCriXML") <> "U" .And. lVldXml
							Eval(__bErrXML,aCodCri)
						endif
					Endif
					
				Endif
				
				
				If Len(aCodCri)>0
					aRetGeral := Eval(__bRetErr,"BAQ",cOpeRDA+cCodEsp)
				Else
					aRetGeral := Eval(__bRetAut,"0","BAQ",cOpeRDA+cCodEsp)
				Endif
				
			Else
				aRetGeral := Eval(__bRetAut,"0","BAQ",cOpeRDA+cCodEsp)
			Endif
		Else
			aRetGeral := Eval(__bRetAut,"0","BAQ",cOpeRDA+cCodEsp)
		Endif
	EndIf
	// Caso nao autorize retorna o erro de nao autorizado padrao...
	If !lTiss
		If !lLimpCri
			Return(aRetGeral)
		Else
			If aRetGeral[1]
				
				aRetGeral := {}
				Return(.T.)
			Else
				aRetGeral := {}
				Return(.F.)
			EndIf
		EndIf
	Else
		Return(.T.)
	Endif
	
	/*/{Protheus.doc} PLSVLDESP
	Valida Idade e sexo da especialidade
	@type function
	@author tuliocesar
	@since 20.04.00
	@version 1.0
	/*/
Function PLSVLDESP(nIdade,nIdaMin,nIdaMax,cSexoSis,cSexoUsr,cLOCALExec,cCdTbPd,;
		cCodPro,cCodEsp,cDesEsp,cAlias,lTratSolic,lTratExe,lInterc,;
		cDente,cFaces,aRetRda)
	
	LOCAL lVldIda   := Eval({ || ( ( nIdade >= nIdaMin .And. nIdade <= nIdaMax ) .Or. ( nIdaMin == 0 .And. nIdaMax == 0 ) ) })
	LOCAL lVldSex   := .F.
	LOCAL aRetPad   := {.T.,{}}
	LOCAL aCriticas := {}
	LOCAL nI 		:= 1
	LOCAL _lVldSex  := .F.
	LOCAL _lVldIda	:= .F.
	DEFAULT cAlias  := "BAQ"
	DEFAULT lInterc := .F.
	DEFAULT cDente  := ''
	DEFAULT cFaces  := ''
	DEFAULT aRetRda := {}
	// Quando e cadastrado um usuario de intercambio eventual atraves do Portal
	// o sexo nao e informado, assim, a verificacao nao sera realizada se for
	// um usuario de intercambio com o sexo em branco
	lVldSex   := (cSexoSis $ "3, ") .Or. (cSexoUsr == cSexoSis) .Or. (Empty(cSexoUsr) .And. lInterc)
	
	If Len(aRetRda) >= 2 .and. (!lVldSex .or. !lVldIda)
		If cCodEsp == "009"
			_nIdaMin	:= aRetRda[2][1]
			_nIdaMax	:= aRetRda[2][2]
			_cSexoSis	:= aRetRda[2][3]
			_lVldSex	:= (_cSexoSis $ "3, ") .Or. (cSexoUsr == _cSexoSis) .Or. (Empty(cSexoUsr) .And. lInterc) .or. lVldSex
			_lVldIda	:= ( nIdade >= _nIdaMin .And. nIdade <= _nIdaMax ) .Or. ( _nIdaMin == 0 .And. _nIdaMax == 0 ) .or. lVldIda
		EndIf
		If Len(aRetRda) >= 3 .and. (!lVldSex .or. !lVldIda).And. cCodEsp != "009"
			For nI:= 3 To Len(aRetRda)
				_nIdaMin	:= aRetRda[nI][1]
				_nIdaMax	:= aRetRda[nI][2]
				_cSexoSis	:= aRetRda[nI][3]
				_lVldSex	:= (_cSexoSis $ "3, ") .Or. (cSexoUsr == _cSexoSis) .Or. (Empty(cSexoUsr) .And. lInterc) .or. lVldSex
				_lVldIda	:= ( nIdade >= _nIdaMin .And. nIdade <= _nIdaMax ) .Or. ( _nIdaMin == 0 .And. _nIdaMax == 0 ) .or. lVldIda
			Next
			lVldIda := lVldIda .AND. _lVldIda
			lVldSex := lVldSex .AND. _lVldSex
		EndIf
	Endif
	
	If ! lVldIda .And. PLSPOSGLO(PLSINTPAD(),__aCdCri022[1],__aCdCri022[2],cLOCALExec)
		aadd(aCriticas,{__aCdCri022[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
		aadd(aCriticas,{""   ,STR0018,cCodEsp+" - "+cDesEsp,"","",cCdTbPd,cCodPro}) //"Especialidade"
		aadd(aCriticas,{""   ,STR0006,AllTrim(Str(nIdaMin)),"","",cCdTbPd,cCodPro}) //"Idade Minima"
		aadd(aCriticas,{""   ,STR0007,AllTrim(Str(nIdaMax)),"","",cCdTbPd,cCodPro}) //"Idade Maxima"
		aadd(aCriticas,{""   ,STR0008,AllTrim(Str(nIdade)),"","",cCdTbPd,cCodPro}) //"Idade Usuario"
		If !Empty(cDente)
			aadd(aCriticas,{""   ,STR0086, allTrim(cDente), "","",cCdTbPd,cCodPro}) //"Dente"
		Endif
		If !Empty(cFaces)
			aadd(aCriticas,{""   ,STR0076, allTrim(cFaces), "","",cCdTbPd,cCodPro}) //"Faces"
		Endif
		
		// Alias e caminho da critica.
		PLSCOMPCRI(aCriticas,cAlias)
	Endif
	
	If ! lVldSex .And. PLSPOSGLO(PLSINTPAD(),__aCdCri023[1],__aCdCri023[2],cLOCALExec) .and. (lTratSolic .or. lTratExe)
		aadd(aCriticas,{__aCdCri023[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
		aadd(aCriticas,{""   ,STR0018,cCodEsp+" - "+cDesEsp,"","",cCdTbPd,cCodPro}) //"Especialidade"
		aadd(aCriticas,{""   ,STR0019,X3COMBO(cAlias+"_SEXO",AllTrim(cSexoSis)),"","",cCdTbPd,cCodPro}) //"Sexo da Especialidade"
		aadd(aCriticas,{""   ,STR0010,X3COMBO(cAlias+"_SEXO",AllTrim(cSexoUsr)),"","",cCdTbPd,cCodPro}) //"Sexo Usuario"
		If !Empty(cDente)
			aadd(aCriticas,{""   ,STR0086, allTrim(cDente), "","",cCdTbPd,cCodPro}) //"Dente"
		Endif
		If !Empty(cFaces)
			aadd(aCriticas,{""   ,STR0076, allTrim(cFaces), "","",cCdTbPd,cCodPro}) //"Faces"
		Endif
		// Alias e caminho da critica.
		PLSCOMPCRI(aCriticas,cAlias)
	Endif
	
	If Len(aCriticas)>0 .and. (! LVldIda .Or. ! lVldSex .and. (lTratSolic .or. lTratExe))
		aRetPad := { .f.,aCriticas,cAlias,cCodEsp }
	Endif
	
Return(aRetPad)

/*/{Protheus.doc} PLSXANASAD
Trata a situacao adversa
@type function
@author tuliocesar
@since 18.03.03
@version 1.0
/*/
Function PLSXANASAD(lHelp, dData)
	LOCAL aDadUsr  		:= PLSGETUsr()
	LOCAL cOpeUsr  		:= aDadUsr[37]
	LOCAL cMatrUsr 		:= cOpeUsr+aDadUsr[38]
	LOCAL cCodPro  		:= aDadUsr[11]
	LOCAL cVerPro  		:= aDadUsr[12]
	LOCAL cCodEmp  		:= Subs(cMatrUsr,atCodEmp[1],atCodEmp[2])
	LOCAL cMatric  		:= Subs(cMatrUsr,atMatric[1],atMatric[2])
	LOCAL cTipReg  		:= Subs(cMatrUsr,atTipReg[1],atTipReg[2])
	LOCAL cConEmp  		:= aDadUsr[09]
	LOCAL cVerCon  		:= aDadUsr[39]
	LOCAL cSubCon  		:= aDadUsr[41]
	LOCAL cVerSub  		:= aDadUsr[42]
	LOCAL aSituac  		:= {}
	
	Default dData := dDataBase
	// Busva as situacoes adversas informadas no produto...
	BGX->(DbSetOrder(1))
	
	BGZ->(DbSetOrder(1))
	If BGZ->(MsSeek(xFilial("BGZ")+cOpeUsr+cCodPro+cVerPro))
		While ! BGZ->( Eof() ) .And. BGZ->(BGZ_FILIAL+BGZ_CODINT+BGZ_CODIGO+BGZ_VERSAO) == xFilial("BGZ")+cOpeUsr+cCodPro+cVerPro
			
			If BGX->( MsSeek(xFilial("BGX")+BGZ->(BGZ_CODINT+BGZ_CODSAD)) ) .And. PLSINTVAL("BGZ","BGZ_VIGDE","BGZ_VIGATE",dData)
				
				AaDd(aSituac,{BGX->BGX_CODSAD,BGX->BGX_DESCRI})
				
				If !Empty(BGX->BGX_OBS1)
					AaDd(aSituac,{"",BGX->BGX_OBS1})
				EndIf
				
				If !Empty(BGX->BGX_OBS2)
					AaDd(aSituac,{"",BGX->BGX_OBS2})
				EndIf
				
				If !Empty(BGX->BGX_OBS3)
					AaDd(aSituac,{"",BGX->BGX_OBS3})
				EndIf
				
				If !Empty(BGX->BGX_OBS4)
					AaDd(aSituac,{"",BGX->BGX_OBS4})
				EndIf
				
				If !Empty(BGX->BGX_OBS5)
					AaDd(aSituac,{"",BGX->BGX_OBS5})
				EndIf
				
				If !Empty(BGX->BGX_OBS6)
					AaDd(aSituac,{"",BGX->BGX_OBS6})
				EndIf
			Endif
			
			BGZ->(DbSkip())
		Enddo
	Endif
	// controlar se já passou no while devido o campo versão de produto não estar no índice
	lFirst:=.T.
	// Busva as situacoes adversas informadas no subcontrato...
	BHN->(DbSetOrder(1))
	If BHN->(MsSeek(xFilial("BHN")+cOpeUsr+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPro))
		
		While BHN->( !Eof() ).And. xFilial("BHN")+cOpeUsr+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPro == ;
				BHN->(BHN_FILIAL + BHN_CODINT + BHN_CODIGO + BHN_NUMCON + BHN_VERCON + BHN_SUBCON + BHN_VERSUB + BHN_CODPRO)
			
			If BHN->BHN_VERPRO <> cVerPro
				BHN->(DbSkip())
				Loop
			Endif
			
			If BGX->(MsSeek(xFilial("BGX")+BHN->(BHN_CODINT+BHN_CODSAD))) .And. PLSINTVAL("BHN","BHN_VIGDE","BHN_VIGATE",dData)
				
				If lFirst
					aSituac:={}
					lFirst := .F.
				Endif
				
				AaDd(aSituac,{BGX->BGX_CODSAD,BGX->BGX_DESCRI})
				
				If !Empty(BGX->BGX_OBS1)
					AaDd(aSituac,{"",BGX->BGX_OBS1})
				EndIf
				
				If !Empty(BGX->BGX_OBS2)
					AaDd(aSituac,{"",BGX->BGX_OBS2})
				EndIf
				
				If !Empty(BGX->BGX_OBS3)
					AaDd(aSituac,{"",BGX->BGX_OBS3})
				EndIf
				
				If !Empty(BGX->BGX_OBS4)
					AaDd(aSituac,{"",BGX->BGX_OBS4})
				EndIf
				
				If !Empty(BGX->BGX_OBS5)
					AaDd(aSituac,{"",BGX->BGX_OBS5})
				EndIf
				
				If !Empty(BGX->BGX_OBS6)
					AaDd(aSituac,{"",BGX->BGX_OBS6})
				EndIf
			EndIf
			
			BHN->(DbSkip())
		EndDo
		
	Endif
	
	lFirst:=.T.
	// Busva as situacoes adversas do usuario...
	BHH->( DbSetOrder(1) )
	If BHH->(MsSeek(xFilial("BHH")+cOpeUsr+cCodEmp+cMatric+cTipReg))
		
		While ! BHH->(Eof()) .And. BHH->(BHH_FILIAL + BHH_CODINT + BHH_CODEMP + BHH_MATRIC + BHH_TIPREG) == ;
				xFilial("BHH")+cOpeUsr+cCodEmp+cMatric+cTipReg
			
			If BGX->(MsSeek(xFilial("BGX")+BHH->(BHH_CODINT+BHH_CODSAD))) .And. PLSINTVAL("BHH","BHH_VIGDE","BHH_VIGATE",dData)
				
				If lFirst
					aSituac := {}
					lFirst  := .F.
				Endif
				
				AaDd(aSituac,{BGX->BGX_CODSAD,BGX->BGX_DESCRI})
				
				If !Empty(BHH->BHH_OBS1)
					AaDd(aSituac,{"",BHH->BHH_OBS1})
				EndIf
				
				If !Empty(BHH->BHH_OBS2)
					AaDd(aSituac,{"",BHH->BHH_OBS2})
				EndIf
				
				If !Empty(BHH->BHH_OBS3)
					AaDd(aSituac,{"",BHH->BHH_OBS3})
				EndIf
				
				If !Empty(BHH->BHH_OBS4)
					AaDd(aSituac,{"",BHH->BHH_OBS4})
				EndIf
				
				If !Empty(BHH->BHH_OBS5)
					AaDd(aSituac,{"",BHH->BHH_OBS5})
				EndIf
				If !Empty(BHH->BHH_OBS6)
					AaDd(aSituac,{"",BHH->BHH_OBS6})
				EndIf
				
			EndIf
			
			BHH->(DbSkip())
		EndDo
	EndIf
	// Exibe msg caso exista...
	If Len(aSituac) > 0 .And. lHelp
		PLSCRIGEN(aSituac,{ {STR0020,"@C",30} , {STR0021,"@C",50 } },STR0022) //"Codigo"###"Descricao"###"Situacoes Adversas"
	Endif
Return(aSituac)

/*/{Protheus.doc} PLSTratQtd
Verifica se o usuario tem permissao para efetuar Qtd Sol.
@type function
@author tuliocesar
@since 12.06.03
@param cMatrUsr, caracter, Matricula do Usuario
@param dData   , data    , Data para verificacao da quantidade
@param cHora   , caracter, Hora para verificacao
@param cCdTbPd , caracter, Tabela Padrao Saude
@param cCodPro , caracter, Codigo Procedimento
@param nQtdSoli, numerico, Quantidade sendo solicitada p/verificacao
@param nNivel  , numerico, Nivel que esta sendo analisado
@version 1.0
/*/
Function PLSTratQtd(cMatrUsr,dData,cHora,cCdTbPd,cCodPro,nQtdSoli,;
		nQtdPer,cUniPer,cLOCALExec,nRegBD6,cNivel,aQtd,aPerio,;
		aDadRDA,cCid,aDadUsr,cAlias,cRdaEDI,cFaces,cDente,aFaces,;
		aRet,aQtdBrow,cChavGui, nPerdQtd, cPerdUni, cConsPer,cSequen,nQtd,cEspExe)
	LOCAL cSQL		:= ""
	LOCAL cOldAlias := Alias()
	LOCAL cCampos 	:= ""
	LOCAL cCodNiv	:= ""
	LOCAL nAux1     := 0
	LOCAL nAux2     := 0
	LOCAL nGravi    := 1
	LOCAL nOldOrdem := IndexOrd()
	LOCAL nOldRecno := Recno()
	LOCAL i         := 1
	LOCAL nNiveis   := 0
	
	LOCAL aNiveis   := PLSESPNIV(cCdTbPd)
	LOCAL aDias     := {STR0023,STR0024,STR0025,STR0026,STR0027,STR0028,STR0029} //"Domingo"###"Segunda"###"Terca"###"Quarta"###"Quinta"###"Sexta"###"Sabado"
	LOCAL dDataSe
	LOCAL bRest     := { || If(!Empty(cOldAlias),(DbSelectArea(cOldAlias),DbSetOrder(nOldOrdem),DbGoTo(nOldRecno)),nil) }
	LOCAL cOpeUsr   := Subs(cMatrUsr,atCodOpe[1],atCodOpe[2])
	LOCAL cCodEmp   := Subs(cMatrUsr,atCodEmp[1],atCodEmp[2])
	LOCAL cMatric   := Subs(cMatrUsr,atMatric[1],atMatric[2])
	LOCAL cTipReg   := Subs(cMatrUsr,atTipReg[1],atTipReg[2])
	LOCAL cDigito   := Subs(cMatrUsr,atDigito[1],atDigito[2])
	LOCAL cCodEsp	:= ""
	LOCAL cCodRda	:= ""
	LOCAL aRetAux	:= {}
	LOCAL nQtdEve   := 0
	LOCAL nOrdBD6
	LOCAL nRecBD6
	LOCAL dDatInc   	:= ctod("")
	LOCAL dDatAnaIni
	LOCAL cTipPre   	:= ""
	LOCAL nI
	LOCAL nX
	LOCAL nK
	LOCAL cFilGui   	:= ""
	LOCAL cCodOpe   	:= ""
	LOCAL cCodLDP   	:= ""
	LOCAL cCodPeg   	:= ""
	LOCAL cNumero   	:= ""
	LOCAL cOrimov   	:= ""
	LOCAL nSlvSol   	:= nQtdSoli
	LOCAL nSlvQtEv  	:= 0
	LOCAL cTipCon		:= ""
	LOCAL lTipCon		:= .F.
	LOCAL lConsidPer  := (B05->( FieldPos("B05_CONPER") ) > 0 .AND. BYL->( FieldPos("BYL_CONPER") ) > 0)
	LOCAL nDias		:= 0
	LOCAL dUltimo   	:= ""
	LOCAL cUltimo   	:= ""
	LOCAL cProximo  	:= ""
	LOCAL dPrimeiro 	:= cTod("")
	LOCAL cVldMatVid    := GetNewPar("MV_PLSMTVD", "1")
	LOCAL lTratLib    	:= GetNewPar("MV_PLSTRLB", .T.)
	LOCAL lPtuOnline	:= IsInCallStack("u_PlsTrtPtu")
	LOCAL lBD6_QTDDEN	:= BD6->(FieldPos("BD6_QTDDEN")) > 0
	LOCAL aPacotes		:={}
	LOCAL lEspExe			:= .F.
	
	DEFAULT nRegBD6 	:= 0
	DEFAULT cNivel  	:= BR8->BR8_NIVEL
	DEFAULT aQtd    	:= {}
	DEFAULT aPerio  	:= {}
	DEFAULT cCid		:= ""
	DEFAULT aDadRDA 	:= {}
	DEFAULT aDadUsr 	:= {}
	DEFAULT cAlias		:= ""
	DEFAULT cRdaEDI 	:= ""
	DEFAULT cFaces  	:= ""
	DEFAULT cDente  	:= ""
	DEFAULT aRet    	:= { .T., {} }
	DEFAULT aFaces  	:= {}
	DEFAULT aQtdBrow	:= {}
	DEFAULT cChavGui	:= ""
	DEFAULT cConsPer 	:= ""
	DEFAULT nPerdQtd 	:= 0
	DEFAULT cPerdUni 	:= ""
	DEFAULT cSequen 	:= ""
	DEFAULT nQtd      := 0
	DEFAULT cEspExe 	:= ""
	
	If !Empty(cChavGui)
		cFilGui   := subs(cChavGui,1,len(xFilial("BA1")))
		
		nStart := (Len(cFilGui))
		cCodOpe   := subs(cChavGui,nStart+1,4)
		
		nStart := (nStart + Len(cCodOpe))
		cCodLDP   := subs(cChavGui,nStart+1,4)
		
		nStart := (nStart + Len(cCodLDP))
		cCodPeg   := subs(cChavGui,nStart+1,8)
		
		nStart := (nStart + Len(cCodPeg))
		cNumero   := subs(cChavGui,nStart+1,8)
		
		nStart := (nStart + Len(cNumero))
		cOrimov   := subs(cChavGui,nStart+1,1)
		
		nStart := (nStart + Len(cOrimov))
		cSequen   := subs(cChavGui,nStart+1,3)
	Endif
	
	If Len(aDadUsr) >= 66
		dDatInc := aDadUsr[66]
	Else
		dDatInc := BA1->BA1_DATINC //Caso nao esteja com o plsmfun atualizado, que foi incluido a posicao 66 com o datinc pego o do posicionado
	Endif
	
	If Len(aDadRDA) >= 27
		cCodEsp := aDadRDA[15]
		cCodRda := aDadRDA[2]
		cTippre := aDadRda[27]
	Endif
	// Tratamento item,subgrupo,grupo
	// Pego o nome do campo referente ao nivel que me foi passado na funcao
	// Depois pego o maior nivel possivel existente
	If Len(aNiveis) > 0
		nNiveis := (aNiveis[1]+1)
		While i <= Len(aNiveis[2])
			if aNiveis[2,i,3] == cNivel
				cCodNiv := aNiveis[2,i,4]
				nGravi  := i
			EndIf
			i++
		EndDo
	Else
		PLSPOSGLO(PLSINTPAD(),__aCdCri075[1],__aCdCri075[2],cLOCALExec)
		aRet := { .F.,   { {__aCdCri075[1],PLSBCTDESC(),"", BCT->BCT_TIPO, BCT->BCT_NIVEL,cCdTbPd,cCodPro} } }
		Eval(bRest)
		Return aRet
	EndIf
	// Vejo quantos procedimentos jah foram autorizados no browse
	// Essa regra só pode ser aplicada durante o atendimento. Ela verifica itens já digitados na guia e que ainda estão em memoria.
	// Durante a mudança de fase não pode ser aplicada porque o item no aQtdBrw é o mesmo que chega por parametro e a contagem é duplicada.
	If Empty(cChavGui) .or. Funname()=="PLSA498" // Tratamento para os caso na mudança de fase o sistema deve verificar a browse tb
		If val(cNivel) == nNiveis
			For nI:=1 to Len(aQtdBrow)
				If alltrim(aQtdBrow[nI][1]+aQtdBrow[nI][2]) == alltrim(cCdTbPd+cCodPro)
					If !Empty(cDente)
						If Len(aQtdBrow[nI]) > 6 .and. alltrim(aQtdBrow[nI][6]) == alltrim(cDente)
							If !Empty(cFaces)
								If alltrim(aQtdBrow[nI][7]) == alltrim(cFaces)
									nQtd += aQtdBrow[nI][3]
								Endif
							Else
								nQtd += aQtdBrow[nI][3]
							Endif
						Endif
					Else
						If aQtdBrow[nI][8] < cSequen
							nQtd += aQtdBrow[nI][3]
						Endif
					Endif
				Endif
			Next
		Else
			For nI:=1 to Len(aQtdBrow)
				If alltrim(aQtdBrow[nI][1]+Subs(aQtdBrow[nI][2],aNiveis[2,nGravi,1],aNiveis[2,nGravi,2])) == alltrim(cCdTbPd+Subs(cCodPro,aNiveis[2,nGravi,1],aNiveis[2,nGravi,2]))
					If !Empty(cDente)
						If Len(aQtdBrow[nI]) > 6 .and. alltrim(aQtdBrow[nI][6]) == alltrim(cDente)
							If !Empty(cFaces)
								If alltrim(aQtdBrow[nI][7]) == alltrim(cFaces)
									nQtd += aQtdBrow[nI][3]
								Endif
							Else
								nQtd += aQtdBrow[nI][3]
							Endif
						Endif
					Else
						If aQtdBrow[nI][8] < cSequen
							nQtd += aQtdBrow[nI][3]
						Endif
					Endif
				Endif
			Next
		Endif
	Endif
	
	// Monta query de acesso...
	If nQtdSoli <= nQtdPer
		
		cSQL :=  "SELECT BD6_QTDPRO, BD6_DATPRO, BD6_HORPRO , BD6_ESPEXE"
		If BD6->(FieldPos("BD6_QTDDEN")) > 0
			cSQL +=  " ,BD6_QTDDEN "
		Endif
		
		If PLSALIASEX("BYT") .and. !Empty(cDente)
			If cVldMatVid == "2"
				cSQL += "FROM "+RetSqlName("BD6")+","+RetSqlName("BYT")+","+RetSqlName("BA1")+" WHERE "
			Else
				cSQL += "FROM "+RetSqlName("BD6")+","+RetSqlName("BYT")+" WHERE "
			EndIf
			cSQL += "BYT_FILIAL = BD6_FILIAL AND "
			cSQL += "BYT_CODOPE = BD6_OPEUSR AND "
			cSQL += "BYT_CODLDP = BD6_CODLDP AND "
			cSQL += "BYT_CODPEG = BD6_CODPEG AND "
			cSQL += "BYT_NUMERO = BD6_NUMERO AND "
			cSQL += "BYT_CODPAD = BD6_CODPAD AND "
			cSQL += "BYT_CODPSA = BD6_CODPRO AND "
			cSQL += "BYT_CODIGO = BD6_DENREG AND "
			cSQL += "BYT_CODIGO = '"+alltrim(cDente)+"' AND "
			If !Empty(cFaces)
				cSQL += "BYT_FACES = BD6_FADENT AND "
				cSQL += "BYT_FACES = '"+alltrim(cFaces)+"' 	AND "
			Endif
			cSQL += RetSqlName("BYT")+".D_E_L_E_T_ <> '*' AND "
		Else
			If cVldMatVid == "2"
				cSQL += "FROM "+RetSqlName("BD6")+","+RetSqlName("BA1")+" WHERE "
			Else
				cSQL += "FROM "+RetSqlName("BD6")+" WHERE "
			Endif
		Endif
		If cVldMatVid == "2"	// Utiliza matricua da vida.
			cSQL += "BA1_FILIAL = BD6_FILIAL AND "
			cSQL += "BA1_CODINT = BD6_OPEUSR AND "
			cSQL += "BA1_CODEMP = BD6_CODEMP AND "
			cSQL += "BA1_MATRIC = BD6_MATRIC AND "
			cSQL += "BA1_TIPREG = BD6_TIPREG AND "
			cSQL += "BA1_MATVID = '"+aDadUsr[5]+"' AND "
			
		Else	// Utiliza verificação pela matricula do contrato.
			cSQL += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
			cSQL += "BD6_OPEUSR = '"+cOpeUsr+"' AND "
			cSQL += "BD6_CODEMP = '"+cCodEmp+"' AND "
			cSQL += "BD6_MATRIC = '"+cMatric+"' AND "
			cSQL += "BD6_TIPREG = '"+cTipReg+"' AND "
			cSQL += "BD6_DIGITO = '"+cDigito+"' AND "
		Endif
		
		If !lTratLib
			cSQL += "BD6_LIBERA = '0' AND "	//Criado o parametro MV_PLSTRLB para que as liberacoes tbm sejam levadas em consideracao ao checar regras de periodicidade e quantidade
		Endif
		
		If     cUniPer $ "1,2" //Por hora(1) ou por dia(2)
			cSQL += "BD6_DATPRO = '" + Dtos(dData) + "' AND "
		ElseIf cUniPer = "3" .OR. cUniPer = "6"   //Por Mes ou por Semana
			cSQL += "SUBSTRING(BD6_DATPRO,1,4) = '" + Str(Year(dData), 4) + "' AND SUBSTRING(BD6_DATPRO,5,2) = '" + StrZero(Month(dData), 2) + "' AND "
		ElseIf cUniPer = "4"   //Por Ano
			
			If BI3->(FieldPos("BI3_TPCONT")) > 0
				lTipCon := .T.
				If Len(aDadUsr) >= 86
					cTipCon := aDadUsr[86]
				EndIf
			EndIf
			
			If (lTipCon .And. cTipCon == "1") .Or.;
					(lTipCon .And. Empty(cTipCon).And. GetNewPar("MV_PLSRQTD","1") == "1").Or.;
					(!lTipCon .And. GetNewPar("MV_PLSRQTD","1") == "1")//por ano civil
				
				cSQL += "SUBSTRING(BD6_DATPRO,1,4) = '" + Str(Year(dData), 4) + "' AND "
			Else //Por ano contratual
				
				// Considerar data inclusao contrato BA3_DATBAS (se PF) ou BQC_DATCON (se PJ)?
				If GetNewPar("MV_PLSQTDC","0") == "1".And. Len(aDadUsr) >= 89
					dDatInc := aDadUsr[89]
				Endif
				
				dDatAnaIni := ctod(subs(dtos(dDatInc),7,2)+"/"+subs(dtos(dDatInc),5,2)+"/"+Str(Year(dData), 4))
				
				If dData < dDatAnaIni
					dDatAnaIni := ctod(subs(dtos(dDatInc),7,2)+"/"+subs(dtos(dDatInc),5,2)+"/"+Str(Year(dData)-1, 4))
				EndIf
				
				//dia que usr entrou   +     mes que usr entrou     +           ano anterior do evento
				cSQL += "BD6_DATPRO >= '"+dtos(dDatAnaIni)+"' AND BD6_DATPRO <= '"+dtos(dDatAnaIni+365)+"' AND "
			Endif
		Endif
		
		//antencao eu somente trato essa regra se tiver o indice 2, ao contrario nem entro aqui, pois eh um ponto critico do sistema.
		If GetNewPar('MV_PLTRTPM','0') == '1' .and. SIX->(MsSeek("BLE2"))
			BLE->(DbSetOrder(2))
			If BLE->(Msseek(xFilial("BLE")+cOpeUsr+cCdTbPd+cCodPro))
				While !BLE->(Eof())	 .and. BLE->(BLE_FILIAL+BLE_CODINT+BLE_CPADOC+BLE_CODOPC) == xFilial("BLE")+cOpeUsr+cCdTbPd+cCodPro
					Aadd(aPacotes, {BLE->BLE_CODPAD, BLE->BLE_CODPRO})
					BLE->(dbSkip())
				Enddo
			Endif
		Endif
		
		If Len(aPacotes) > 0
			
			cSQL += "(( "
			
			If ! ExistBlock("PLSQD6CT")
				cSQL += "BD6_CODPAD = '"+cCdTbPd+"' AND "
			Else
				cSQL += ExecBlock("PLSQD6CT",.F.,.F.,{cCdTbPd})
			Endif
			
			// Tratamento item,subgrupo,grupo
			If ! ExistBlock("PLSQD6CP")
				If val(cNivel) == nNiveis .Or. GetNewPar("MV_PLCONI1","0") == "1"
					cSQL += "BD6_CODPRO = '"+AllTrim(cCodPro)+"') OR "
				Else
					cSQL += "BD6_"+cCodNiv + " = '"+Subs(cCodPro,aNiveis[2,nGravi,1],aNiveis[2,nGravi,2])+"') OR "
				Endif
			Else
				cSQL += ExecBlock("PLSQD6CP",.F.,.F.,{cNivel,nNiveis,cCodNiv,nGravi,aNiveis,cCdTbPd,cCodPro})
			Endif
			
			For nI:=1 to Len(aPacotes)
				cSQL += "(BD6_CODPAD = '"+AllTrim(aPacotes[nI][1])+"' AND "
				cSQL += " BD6_CODPRO = '"+AllTrim(aPacotes[nI][2])+"') "
				
				If nI <> Len(aPacotes)
					cSQL += " OR "
				Else
					cSQL += " ) AND "
				Endif
			Next
			
		Else
			If ! ExistBlock("PLSQD6CT")
				cSQL += "BD6_CODPAD = '"+cCdTbPd+"' AND "
			Else
				cSQL += ExecBlock("PLSQD6CT",.F.,.F.,{cCdTbPd})
			Endif
			// Tratamento item,subgrupo,grupo
			If ! ExistBlock("PLSQD6CP")
				If val(cNivel) == nNiveis .Or. GetNewPar("MV_PLCONI1","0") == "1"
					cSQL += "BD6_CODPRO = '"+AllTrim(cCodPro)+"' AND "
				Else
					cSQL += "BD6_"+cCodNiv + " = '"+Subs(cCodPro,aNiveis[2,nGravi,1],aNiveis[2,nGravi,2])+"' AND "
				Endif
			Else
				cSQL += ExecBlock("PLSQD6CP",.F.,.F.,{cNivel,nNiveis,cCodNiv,nGravi,aNiveis,cCdTbPd,cCodPro})
			Endif
		Endif
		
		If !Empty(cChavGui)
			cSQL += " ( ( BD6_FASE = '2' OR  BD6_FASE = '3' OR BD6_FASE = '4') OR "
			cSQL += " ( BD6_FILIAL = '"+cFilGui+"' AND BD6_CODOPE = '"+cCodOpe+"' AND BD6_CODLDP = '"+cCodLDP+"' AND BD6_CODPEG = '"+cCodPeg+"' AND BD6_NUMERO = '"+cNumero+"' AND BD6_ORIMOV = '"+cOrimov+"' AND BD6_SEQUEN < '"+cSequen+"' AND BD6_FASE = '1' )) AND "
		Else
			If cUniPer == "5"  // por vida
				If !lTratLib//Criado o parametro MV_PLSTRLB para que as liberacoes tbm sejam levadas em consideracao ao checar regras de periodicidade e quantidade
					cSQL += " ( BD6_FASE = '2' OR BD6_FASE = '3' OR BD6_FASE = '4' OR  (BD6_SITUAC = '1' AND BD6_LIBERA = '0' AND BD6_FASE = '1')) AND "
				Else
					cSQL += " ( BD6_FASE = '2' OR BD6_FASE = '3' OR BD6_FASE = '4' OR  (BD6_SITUAC <> '2' AND BD6_LIBERA <> '0' AND BD6_FASE = '1')) AND "
				Endif
			Else // Esse item foi comentando pois nao podemos contar com uma guia em fase de digitaçõa e que não é uma liberação
				//cSQL += " ( BD6_FASE = '2' OR BD6_FASE = '3' OR BD6_FASE = '4' OR  (BD6_SITUAC = '1' AND BD6_LIBERA <> '1' AND BD6_FASE = '1')) AND "
				
				cSQL += " ( BD6_FASE = '2' OR BD6_FASE = '3' OR BD6_FASE = '4' ) AND "
				
			Endif
		Endif
		
		If ExistBlock("PLQTDSIT")
			cSQL += ExecBlock("PLQTDSIT",.F.,.F.)
			cSQL += " AND  "
		Else
			If lPtuOnline
				cSQL += "(  BD6_SITUAC = '1'  OR  BD6_SITUAC = '3'  ) AND BD6_STATUS <> '0' AND "
			Else
				cSQL += "( ( BD6_SITUAC = '1' ) OR ( BD6_SITUAC = '3' AND BD6_LIBERA = '1') )  AND BD6_STATUS <> '0' AND  "
			Endif
		EndIf
		
		aRetAux  := PlReForBD6("2",aQtd,aPerio,cCodEsp,cCodRda,cCid,cAlias,cTipPre,cRdaEDI,cEspExe)
		cSQL     += aRetAux[4]
		// Funcao generica que trata campos do estorno
		If FindFunction("PlReChvEst")
			aRetAux  := PlReChvEst("BD6",.T.,.F.,.T.,.F.)
			cSQL     += aRetAux[1]
		Endif
		
		cSQL += " BD6_TIPGUI <> '06' AND " //excluo as guias de honorario individual
		
		cSQL += RetSqlName("BD6")+".D_E_L_E_T_ = '' "
		
		If nRegBD6 > 0
			// Se veio da liberacao retira
			cSQL += " AND "+PLRELIBI(nRegBD6)
			// Retira o proprio item
			cSQL += RetSqlName("BD6")+".R_E_C_N_O_ <> "+AllTrim(Str(nRegBD6))
		Endif
		// Tratamento das guias nao pagas e nao cobradas
		// Pois se a guia nao tem valor de pagamento nem de cobranca ela de fato
		// nao foi realizada
		If GetNewPar("MV_PLVALSO","1")=="1"
			If GetNewPar("MV_PLTGPCO","1") == "1"
				nQtd:=0 // zero o que foi encontrado
				cSQL += " AND ((BD6_BLOCPA <> '1' AND BD6_VLRTPF > 0 ) OR ( SELECT COUNT(*) FROM "+ RetSqlName("BD7") +" WHERE "
				cSQL += " BD6_FILIAL = BD7_FILIAL AND "
				cSQL += " BD6_CODOPE = BD7_CODOPE AND "
				cSQL += " BD6_CODLDP = BD7_CODLDP AND "
				cSQL += " BD6_CODPEG = BD7_CODPEG AND "
				cSQL += " BD6_NUMERO = BD7_NUMERO AND "
				cSQL += " BD6_ORIMOV = BD7_ORIMOV AND "
				cSQL += " BD6_SEQUEN = BD7_SEQUEN AND "
				cSQL += RetSqlName("BD7")+".D_E_L_E_T_ = '' AND "
				cSQL += " (BD7_BLOPAG <> '1') "
				cSQL += ") > 0  "
				If !Empty(cChavGui)
					cSQL += " OR (BD6_FILIAL = '"+cFilGui+"' AND BD6_CODOPE = '"+cCodOpe+"' AND BD6_CODLDP = '"+cCodLDP+"' AND BD6_CODPEG = '"+cCodPeg+"' AND BD6_NUMERO = '"+cNumero+"' AND BD6_ORIMOV = '"+cOrimov+"' AND BD6_SEQUEN < '"+cSequen+"' AND BD6_FASE = '1' )) "
				Else
					cSQL += " ) "
				Endif
			Endif
		Endif
		// Ordena por data.
		cSql += " ORDER BY BD6_DATPRO "
		
		PLSQuery(cSQL,"PLSVERQTD") //conferida
		
		nSlvSol := nQtdSoli
		
		If nRegBD6 > 0
			nOrdBD6 := BD6->(IndexOrd())
			nRecBD6 := BD6->(Recno())
			BD6->(DbGoTo(nRegBD6))
			If  BD6->(FieldPos("BD6_QTDDEN")) > 0 .and. BD6->BD6_QTDDEN > 0
				nQtdEve  := BD6->BD6_QTDPRO / BD6->BD6_QTDDEN
				nQtdSoli := 0
				nSlvQtEv := nQtdEve
			Else
				nQtdEve  := BD6->BD6_QTDPRO
				nQtdSoli := 0
				nSlvQtEv := nQtdEve
			EndIf
			BD6->(DbGoTo(nRecBD6))
			BD6->(DbSetOrder(nOrdBD6))
		Endif
		
		If ! PLSVERQTD->(Eof())
			While ! PLSVERQTD->(Eof())
				If     cUniPer == "1" .And. LEFT(PLSVERQTD->BD6_HORPRO, 2) = Left(cHora, 2)
					If lBD6_QTDDEN .AND. PLSVERQTD->BD6_QTDDEN > 0
						nQtd += (PLSVERQTD->BD6_QTDPRO / PLSVERQTD->BD6_QTDDEN) + nQtdEve
						nQtdEve := 0
					Else
						nQtd += PLSVERQTD->BD6_QTDPRO + nQtdEve
						nQtdEve := 0
					EndIf
					// tratamento da quantidade por semana ...
				ElseIf cUniPer == "6"
					dDataSe := PLSVERQTD->BD6_DATPRO
					// soh vou pegar a quantidade de execucoes dentro da semana que ele estah
					// observe q pode entrar nesse if mesmo estando em semanas diferentes
					if (dData - dDataSe) <= 6
						// Posicao do dia da semana no vetor de dias da semana...
						// nAux1 := Dia da semana em que esta se solicitando o procedimento
						// nAux2 := Dia da semana em que foi realizado um procedimento qualquer
						nAux1 := aScan(aDias,{ |a| a == PLSDIASEM(dData)})
						nAux2 := aScan(aDias,{ |a| a == PLSDIASEM(PLSVERQTD->BD6_DATPRO)})
						// ele encontra-se na mesma semana ?
						if nAux1 >= nAux2
							If lBD6_QTDDEN .AND. PLSVERQTD->BD6_QTDDEN > 0
								nQtd += (PLSVERQTD->BD6_QTDPRO / PLSVERQTD->BD6_QTDDEN) + nQtdEve
								nQtdEve := 0
							Else
								nQtd += PLSVERQTD->BD6_QTDPRO + nQtdEve
								nQtdEve := 0
							EndIf
						endif
					endif
				ElseIf cUniPer == " " .AND. lConsidPer .and. cConsPer == '1' //NOVO: Periodicidade ser'a usada em conjuto com a quantidade.
					nDias 	:= PLSCalcDia(nPerdQtd,cPerdUni,"2") // Calcula em dias
					
					// Considera o proprio dia ao retroceder a data.
					If dTos(PLSVERQTD->BD6_DATPRO) >= dtos(dData-(nDias-1))	.and. dTos(PLSVERQTD->BD6_DATPRO) <= dTos(dData) // Analisa validade da regra.
						nQtd += PLSVERQTD->BD6_QTDPRO + nQtdEve
						nQtdEve := 0
						
						// Obtem a data do primeiro evento realizado dentro do periodo.
						// A data que o proximo podera ser realizado ser calculada por ela.
						If Empty(dPrimeiro)
							dPrimeiro := dTos(PLSVERQTD->BD6_DATPRO)
						Endif
						
					Endif
					
				ElseIf cUniPer <> "1" .AND. cUniPer <> "6"
					If lBD6_QTDDEN .AND. PLSVERQTD->BD6_QTDDEN > 0
						nQtd += (PLSVERQTD->BD6_QTDPRO / PLSVERQTD->BD6_QTDDEN) + nQtdEve
						nQtdEve := 0
					Else
						nQtd += PLSVERQTD->BD6_QTDPRO + nQtdEve
						nQtdEve := 0
						// Obtem a data do primeiro evento realizado dentro do periodo.
						// A data que o proximo podera ser realizado ser calculada por ela.
						If Empty(dPrimeiro)
							dPrimeiro := dTos(PLSVERQTD->BD6_DATPRO)
						Endif
					EndIf
				Endif
				
				PLSVERQTD->(DbSkip())
			Enddo
		Else
			nQtd += nQtdEve
			nQtdEve := 0
		Endif
		PLSVERQTD->(DbCloseArea())
		Eval(bRest)
	Endif
	// Testa se passou o limite...
	If nQtdPer > 0 .And. nQtdSoli + nQtd > nQtdPer
		//NOVO: Linha que informa quando podera ser executado novamente. Apenas quando existir combinacao de quantidade + periodicidade.
		If cUniPer == " " .AND. lConsidPer .and. cConsPer == '1' .and. !Empty(dPrimeiro)
			aRet := PLSCALCPER(cPerdUni,dData,dPrimeiro,nPerdQtd,@cUltimo,@cProximo)
		Endif
		
		If !aRet[1]
			aadd(aRet[2],{__aCdCri046[1],PLSBCTDESC(),"", BCT->BCT_TIPO, BCT->BCT_NIVEL,cCdTbPd,cCodPro,cSequen})
			aadd(aRet[2],{""   ,STR0030 + X3COMBO("BR8_UNCA",cUniPer) + STR0031, Str(nQtdPer, 6),"","",cCdTbPd,cCodPro,cSequen}) //"Quantidade permitida para o procedimento "###" foi excedida"
			aadd(aRet[2],{""   ,STR0032, Str(nQtd-nSlvQtEv, 6), "","",cCdTbPd,cCodPro,cSequen}) //"Quantidade ja executada pelo usuario"
			aadd(aRet[2],{""   ,STR0033, Str(nSlvSol, 6), "","",cCdTbPd,cCodPro,cSequen}) //"Quantidade solicitada"
			aadd(aRet[2],{""   ,STR0034, Str(Abs(nQtd+nQtdSoli-nQtdPer),6)   , "","",cCdTbPd,cCodPro,cSequen})					 //"Quantidade Ultrapassada pelo usuario"
			
			If cUniPer == " " .AND. lConsidPer .and. cConsPer == '1' .and. !Empty(dPrimeiro)
				aadd(aRet[2],{""   ,STR0096, cProximo, "","",cCdTbPd,cCodPro})  //"O procedimento poderá ser realizado somente em "
			Endif
			
			If !Empty(cDente)
				aadd(aRet[2],{""   ,STR0086, allTrim(cDente), "","",cCdTbPd,cCodPro,cSequen}) //"Dente"
			Endif
			If !Empty(cFaces)
				aadd(aRet[2],{""   ,STR0076, allTrim(cFaces), "","",cCdTbPd,cCodPro,cSequen}) //"Faces"
			Endif
			
		Else
			aRet := {.F., 	{ {__aCdCri046[1],PLSBCTDESC(),"", BCT->BCT_TIPO, BCT->BCT_NIVEL,cCdTbPd,cCodPro,cSequen},;
				{""   ,STR0030 + X3COMBO("BR8_UNCA",cUniPer) + STR0031, Str(nQtdPer, 6),"","",cCdTbPd,cCodPro,cSequen},; //"Quantidade permitida para o procedimento "###" foi excedida"
			{""   ,STR0032, Str(nQtd-nSlvQtEv, 6), "","",cCdTbPd,cCodPro,cSequen},; //"Quantidade ja executada pelo usuario"
			{""   ,STR0033, Str(nSlvSol, 6), "","",cCdTbPd,cCodPro,cSequen},; //"Quantidade solicitada"
			{""   ,STR0034, Str(Abs(nQtd+nQtdSoli-nQtdPer),6)   , "","",cCdTbPd,cCodPro,cSequen}} }					 //"Quantidade Ultrapassada pelo usuario"
			
			If cUniPer == " " .AND. lConsidPer .and. cConsPer == '1' .and. !Empty(dPrimeiro)
				aadd(aRet[2],{""   ,STR0096, cProximo, "","",cCdTbPd,cCodPro})  //"O procedimento poderá ser realizado somente em "
			Endif
			If !Empty(cDente)
				aadd(aRet[2],{""   ,STR0086, allTrim(cDente), "","",cCdTbPd,cCodPro,cSequen}) //"Dente"
			Endif
			If !Empty(cFaces)
				aadd(aRet[2],{""   ,STR0076, allTrim(cFaces), "","",cCdTbPd,cCodPro,cSequen}) //"Faces"
			Endif
			
		Endif
	Endif
	// ponto de entrada para checar regra especifica periodicidade...
	If ExistBlock("PLSTratQ")
		aParaPnt := {cMatrUsr,dData,cHora,cCdTbPd,cCodPro,nQtdSoli,cLOCALExec,aDadRDA,nRegBD6,cCid,aRet,cDente,cFaces}
		aRetPnt  := ExecBlock("PLSTratQ",.F.,.F.,aParaPnt)
		
		If     aRetPnt[1] == "1" //devo continuar tratando, o ponto de entrada nao fez nada
			//continua normalmente...
		ElseIf aRetPnt[1] == "0" //o ponto de entrada criticou e devolveu a critica, nao pode autorizar...
			If !aRet[1]
				For nK:=1 to Len(aRetPnt[2])
					aadd(aRet[2],aRetPnt[2][nK])
				Next
			Else
				aRet := {.F.,aClone(aRetPnt[2])}
			Endif
			Eval(bRest)
			Return(aRet)
		ElseIf aRetPnt[1] == "2" //o ponto de entrada analisou e autorizou...
			aRet := {.T.}
			Eval(bRest)
			Return(aRet)
		Endif
	Endif
	// Restaura area...
	Eval(bRest)
Return aRet

/*/{Protheus.doc} PLSTratPer
Verifica se o usuario tem permissao para efetuar Per Sol.
cMatrUsr   -> Matricula do Usuario
dData      -> Data para verificacao da periodicidade
cHora      -> Hora para verificacao
cCdTbPd    -> Tabela Padrao Saude
cCodPro    -> Codigo Procedimento
nQtdSoli   -> Quantidade sendo solicitada p/verificacao
nNivel     -> Nivel que esta sendo analisado
nQtdPer    -> Quantidade permitida para determinado tipo
cUniPer    -> Unidade (1=Hora,2=Dia,3=Mes,4=Ano,5=Vida)
@type function
@author Wagner Mobile Costa
@since 18.06.03
@version 1.0
/*/
Function PLSTratPer(cMatrUsr,dData,cHora,cCdTbPd,cCodPro,nQtdSoli,;
		nPerioPer, cUniPer,cLOCALExec,aDadRDA,nRegBD6,;
		cCid,lTratRda,cNivel,aDadUsr,cFaces,aQtd,aPerio,;
		cAlias,cRdaEDI,cDente,aFaces,aRet,cCodEsp,cCodRda,;
		aQtdBrow,cChavGui,lPeriod,cCodProExc,cChaveAut,cSequen,lConsideraRDA,cEspExe)
	LOCAL bRest      := { || If(!Empty(cOldAlias),(DbSelectArea(cOldAlias),DbSetOrder(nOldOrdem),DbGoTo(nOldRecno)),nil) }
	LOCAL cOldAlias  := Alias()
	LOCAL nOldOrdem  := IndexOrd()
	LOCAL nOldRecno  := Recno()
	LOCAL aRetAux 	 := {}
	LOCAL nQtd       := 0
	LOCAL aUltimo    := {}
	LOCAL cUltimo    := ""
	LOCAL cProximo   := ""
	LOCAL dUltimo    := ""
	LOCAL cNumImp    := ""
	LOCAL cChaveNota := ""
	LOCAL cOriMovNota:= ""
	LOCAL dPeriOk
	LOCAL cHorPOk
	LOCAL nMes
	LOCAL nAno
	LOCAL nPeriodo
	LOCAL lDiaOk
	LOCAL lMesOk
	LOCAL cSQL       := ""
	LOCAL nFor
	LOCAL aNiveis    := PLSESPNIV(cCdTbPd)
	LOCAL cOpeRda    := ""
	LOCAL nNiveis    := (aNiveis[1]+1)
	LOCAL cNameBBM   := RetSQLName("BBM")
	LOCAL aParaPnt
	LOCAL aRetPnt
	LOCAL cCodNiv	 := ""
	LOCAL i          := 1
	LOCAL j 		 := 1
	LOCAL nGravi     := 1
	LOCAL nK		 := 1
	LOCAL cOpeUsr    := Subs(cMatrUsr,atCodOpe[1],atCodOpe[2])
	LOCAL cCodEmp    := Subs(cMatrUsr,atCodEmp[1],atCodEmp[2])
	LOCAL cMatric    := Subs(cMatrUsr,atMatric[1],atMatric[2])
	LOCAL cTipReg    := Subs(cMatrUsr,atTipReg[1],atTipReg[2])
	LOCAL cDigito    := Subs(cMatrUsr,atDigito[1],atDigito[2])
	LOCAL cGruOpe    := ""
	LOCAL cTipPre    := ""
	LOCAL cFacRea    := ""
	LOCAL lInterc    := .F.
	LOCAL lFound     := .F.
	LOCAL lPerB06    := .F.
	LOCAL cCodPro1   := ""
	LOCAL cCdTbPd1   := ""
	LOCAL nPerioPer1 := 0
	LOCAL cUniPer1   := ""
	LOCAL cNivel1    := ""
	LOCAL cGuiLibera := ""
	LOCAL cChaveBD6  := ""
	LOCAL cFilGui   	:= ""
	LOCAL cCodOpe   	:= ""
	LOCAL cCodLDP   	:= ""
	LOCAL cCodPeg   	:= ""
	LOCAL cNumero   	:= ""
	LOCAL cOrimov   	:= ""
	LOCAL lCritica	 := .F.
	LOCAL lPtuOnline	:= IsInCallStack("u_PlsTrtPtu")
	LOCAL nI
	LOCAL nX
	LOCAL aCodPro   	:= {}
	LOCAL nPosProc  	:= 0
	LOCAL aCalcPer	 	:= {}
	LOCAL aRecBD6   	:= {}
	LOCAL aArea     	:= {}
	LOCAL aPacotes		:= {}
	LOCAL lAutIni	   := .T. // Guarda a Autorização Inicial
	LOCAL cVldMatVid    := GetNewPar("MV_PLSMTVD", "1")
	LOCAL lTratLib    	:= GetNewPar("MV_PLSTRLB", .T.)
	LOCAL lEspExe		:= .F.
	
	DEFAULT lTratRDA := .T.
	DEFAULT nRegBD6  := 0
	DEFAULT cCid     := ""
	DEFAULT cFaces   := ""
	DEFAULT cNivel   := BR8->BR8_NIVEL
	DEFAULT aDadUsr  := PLSGETUSR()
	DEFAULT aQtd	 := {}
	DEFAULT aPerio   := {}
	DEFAULT aDadRDA  := {}
	DEFAULT cAlias 	 := ""
	DEFAULT cRdaEDI  := ""
	DEFAULT cDente   := ""
	DEFAULT aRet     := { .T., {} }
	DEFAULT aFaces	 := {}
	DEFAULT cCodEsp  := ""
	DEFAULT cCodRda  := ""
	DEFAULT aQtdBrow := {}
	DEFAULT cChavGui := ""
	DEFAULT lPeriod  := .F.
	DEFAULT cCodProExc := ""
	DEFAULT cChaveAut := ""
	DEFAULT cSequen   	:= ""
	DEFAULT lConsideraRDA := .F.
	DEFAULT cEspExe		:= ""
	
	If !Empty(cChavGui)
		cFilGui   := subs(cChavGui,1,len(xFilial("BA1")))
		
		nStart := (Len(cFilGui))
		cCodOpe   := subs(cChavGui,nStart+1,4)
		
		nStart := (nStart + Len(cCodOpe))
		cCodLDP   := subs(cChavGui,nStart+1,4)
		
		nStart := (nStart + Len(cCodLDP))
		cCodPeg   := subs(cChavGui,nStart+1,8)
		
		nStart := (nStart + Len(cCodPeg))
		cNumero   := subs(cChavGui,nStart+1,8)
		
		nStart := (nStart + Len(cNumero))
		cOrimov   := subs(cChavGui,nStart+1,1)
		
		nStart := (nStart + Len(cOrimov))
		cSequen   := subs(cChavGui,nStart+1,3)
	Endif
	lAutIni 	:= aRet[1]
	cFaces 	:= alltrim(cFaces)
	
	If Len(aDadUsr) >= 52 .And. Len(aDadRda) >= 27
		cGruOpe := aDadUsr[52]
		cOpeOri := aDadUsr[45]
		cTippre := aDadRda[27]
		lInterc := (cTipPre == GetNewPar("MV_PLSTPIN","OPE")) .Or. cOpeOri <> PLSINTPAD()
	EndIf
	// Tratamento item,subgrupo,grupo
	// Pego o nome do campo referente ao nivel que me foi passado na funcao
	// Depois pego o maior nivel possivel existente
	If Len(aNiveis) > 0
		nNiveis := (aNiveis[1]+1)
		While i <= len(aNiveis[2])
			if aNiveis[2,i,3] == cNivel
				cCodNiv := aNiveis[2,i,4]
				nGravi  := i
			endif
			i++
		EndDo
	Else
		PLSPOSGLO(PLSINTPAD(),__aCdCri075[1],__aCdCri075[2],cLOCALExec)
		aRet := { .F.,   { {__aCdCri075[1],PLSBCTDESC(),"", BCT->BCT_TIPO, BCT->BCT_NIVEL,cCdTbPd,cCodPro} } }
		Eval(bRest)
		Return aRet
	EndIf
	
	// ponto de entrada para checar regra especifica periodicidade...
	If ExistBlock("PLSTRATP")
		aParaPnt := {cMatrUsr,dData,cHora,cCdTbPd,cCodPro,nQtdSoli,nPerioPer,cUniPer,cLOCALExec,aDadRDA,nRegBD6,cCid,cAlias,aRet,cDente,cFaces}
		aRetPnt  := ExecBlock("PLSTRATP",.F.,.F.,aParaPnt)
		// o ponto de entrada criticou e devolveu a critica, nao pode autorizar...
		If aRetPnt[1] == "0"
			If !aRet[1]
				For nK:=1 to Len(aRetPnt[2])
					AaDd(aRet[2],aRetPnt[2][nK])
				Next
			Else
				aRet := {.F.,aClone(aRetPnt[2])}
			EndIf
			Eval(bRest)
			Return(aRet)
			// o ponto de entrada analisou e autorizou...
		ElseIf aRetPnt[1] == "2"
			aRet := {.T.}
			Eval(bRest)
			Return(aRet)
		Endif
	EndIf
	
	If Len(aDadRDA) == 0
		If Empty(cCodEsp)
			cCodEsp := ""
			If lTratRda
				Conout(STR0084) //"PLS - Passagem de parametros para PLSTRATPER invalida"
			Endif
		Endif
	Else
		cCodEsp := aDadRDA[15]
		cOpeRda := aDadRDA[14]
		cCodRda := aDadRDA[2]
		If ! lInterc
			// Grupo Periodicidade/ Procedimento
			If PLSALIASEX("B06") .And. !lPeriod .And. PLSPOSGLO(PLSINTPAD(),__aCdCri161[1],__aCdCri161[2],cLOCALExec,"0") .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri161[1]} )
				
				cCodPro1   := cCodPro
				cCdTbPd1   := cCdTbPd
				nPerioPer1 := nPerioPer
				cUniPer1   := cUniPer
				cNivel1    := cNivel
				
				cSQL := "SELECT B06_CODTAB,B06_CODPRO,B06_NIVEL, B06_CDNV01, B06_CDNV02, B06_CDNV03, B06_CDNV04, B06_PERIOD, B06_UNPERI "
				
				cSQL += ", B06_DIFIDA "
				
				cSQL += " FROM "+RetSqlName("B06")+" WHERE "
				cSQL += "B06_FILIAL = '"+xFilial("B06")+"' AND "
				cSQL += "B06_CODPAD = '"+cCdTbPd+"' AND "
				cSQL += "B06_CODPSA = '"+AllTrim(cCodPro)+"' AND "
				cSQL +=  RetSqlName("B06")+".D_E_L_E_T_ = ''"
				cSQL +=  " GROUP BY B06_FILIAL,B06_CODPAD,B06_CODPSA,B06_CODTAB,B06_CODPRO,B06_NIVEL, B06_CDNV01, B06_CDNV02, B06_CDNV03, B06_CDNV04, B06_PERIOD, B06_UNPERI "
				cSQL += ", B06_DIFIDA "
				cSQL +=  " ORDER BY  B06_NIVEL DESC"
				
				PLSQuery(cSQL,"PLSPerB06")
				
				while ! PLSPerB06->(Eof()) .And. (PLSPerB06->B06_PERIOD > 0  .OR. PLSPerB06->B06_DIFIDA = '1')
					nPerAux := nPerioPer
					cUniAux := cUniPer
					cCodPro   := PLSPerB06->B06_CODPRO
					cCdTbPd   := PLSPerB06->B06_CODTAB
					nPerioPer := PLSPerB06->B06_PERIOD
					cUniPer   := PLSPerB06->B06_UNPERI
					cNivel    := PLSPerB06->B06_NIVEL
					lPerB06   := .T.
					//Se a periodicidade varia por idade
					If (PLSPerB06->B06_DIFIDA = '1')
						cChavePer := xFilial("B06")+ cCdTbPd + AllTrim(cCodPro)+PLSPerB06->(B06_CODTAB+B06_CODPRO+B06_NIVEL)
						aRetIdade := PLBUSDIFID("B06",cChavePer,aDadUsr[26],nPerioPer,cUniPer)
						
						If aRetIdade[3] //Diz se encontrou a regra variavel por idade
							nPerioPer := aRetIdade[1]
							cUniPer   := aRetIdade[2]
						ElseIf PLSTratPer->B06_PERIOD = 0 // se não encontrou, volta a regra antiga.
							// que era ver se a BBM tinha periodicidade cadastrada. Qndo = 0 volta pro valor antes da minha validação.
							nPerioPer := nPerAux
							cUniPer := cUniAux
						End If
						
					End If
					// se eh um item
					If AllTrim(cNivel) = AllTrim(Str((aNiveis[1]+1)))
						aAdd(aCodPro,cCodPro)
					Else
						//Qdo Grupo/SubGrupo, olhar a regra, menos para os itens especificamente parametrizados
						If Len(aCodPro) > 0
							nPosProc := Ascan(aNiveis[2],{|x| x[3] == PLSPerB06->B06_NIVEL})
							For nI:= 1 to Len(aCodPro)
								If SUBSTR(aCodPro[nI],aNiveis[2,nPosProc,1],aNiveis[2,nPosProc,2]) = Substr(PLSPerB06->B06_CODPRO,aNiveis[2,nPosProc,1],aNiveis[2,nPosProc,2])
									If !Empty(cCodProExc)
										cCodProExc += ", "
									Endif
									cCodProExc += "'"+AllTRIM(aCodPro[nI])+"'"
								Endif
							Next nI
						Endif
						
					Endif
					
					aRet := PlsTratPer(cMatrUsr,dData,cHora,cCdTbPd,cCodPro,nQtdSoli,nPerioPer,cUniPer,cLOCALExec,aDadRDA,nRegBD6,;
						cCid,lTratRda,cNivel,aDadUsr,cFaces,aQtd,aPerio,cAlias,cRdaEDI,cDente,aFaces,aRet,nil,;
						nil,aQtdBrow,cChavGui,lPerB06,cCodProExc,,,,cEspExe)
					
					PLSPerB06->(DbSkip())
				Enddo
				
				PLSPerB06->(DbCloseArea())
				Eval(bRest)
				
				If ! aRet[1] .and. Len(aRet[2]) > 0
					
					
					//Esse item foi retirado para que o sistema apresente outras criticas junto
					
					//	Return aRet
					
					
				Else// se o procedimento não tiverem em periodicidade
					//continua verificando outros niveis abaixo
					cCodPro   := cCodPro1
					cCdTbPd   := cCdTbPd1
					nPerioPer := nPerioPer1
					cUniPer   := cUniPer1
					cNivel    := cNivel1
					lPeriod   := .F.
				Endif
			EndIf
			
			// Especialidade x Procedimento...
			If BBM->(FieldPos("BBM_PERIOD")) > 0 .And. !lPeriod
				nFor := 1
				While nFor <= nNiveis
					cSQL := "SELECT BBM_PERIOD, BBM_UNPER, BBM_CODPSA, BBM_NIVEL, BBM_TIPO, BBM_ATIVO"
					
					cSQL += ",BBM_DIFIDA "
					
					cSQL += " FROM "+cNameBBM+" WHERE "
					cSQL += "BBM_FILIAL = '"+xFilial("BBM")+"' AND "
					cSQL += "BBM_CODINT = '"+cOpeRDA+"' AND "
					cSQL += "BBM_CODESP = '"+cCodEsp+"' AND "
					cSQL += "BBM_CODPAD = '"+cCdTbPd+"' AND "
					If nFor == 1
						cSQL += "BBM_CODPSA = '"+AllTrim(cCodPro)+"' AND "
					Else
						cSQL += "BBM_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])+"' AND "
						cSQL += "BBM_NIVEL = '"+aNiveis[2,(nFor-1),3]+"' AND "
					Endif
					
					cSQL +=  cNameBBM+".D_E_L_E_T_ = ''"
					PLSQuery(cSQL,"PLSTratPer")
					
					If ! PLSTratPer->(Eof()) .And. (PLSTratPer->BBM_PERIOD > 0 .OR. PLSTratPer->BBM_DIFIDA = '1')
						nPerAux := nPerioPer
						cUniAux := cUniPer
						
						nPerioPer := PLSTratPer->BBM_PERIOD
						cUniPer   := PLSTratPer->BBM_UNPER
						//Se a periodicidade varia por idade
						If PLSTratPer->BBM_DIFIDA = '1'
							cChavePer := xFilial("BBM")+cOpeRDA+cCodEsp+cCdTbPd+PLSTratPer->(BBM_CODPSA+BBM_NIVEL+BBM_TIPO+BBM_ATIVO)
							aRetIdade := PLBUSDIFID("BBM",cChavePer,aDadUsr[26],nPerioPer,cUniPer)
							If aRetIdade[3] //Diz se encontrou a regra variavel por idade
								nPerioPer := aRetIdade[1]
								cUniPer   := aRetIdade[2]
							ElseIf PLSTratPer->BBM_PERIOD = 0 //se não encontrou, volta a regra antiga.
								// que era ver se a BBM tinha periodicidade cadastrada. Qndo = 0 volta pro valor antes da minha validação.
								nPerioPer := nPerAux
								cUniPer := cUniAux
							End If
						End If
						PLSTratPer->(DbCloseArea())
						Eval(bRest)
						Exit
					Endif
					PLSTratPer->(DbCloseArea())
					Eval(bRest)
					nFor ++
				Enddo
			Endif
		Else
			If PLSPosGOpe(cGruOpe,dData) //Funcao que posiciona no grupo de operadora na vigencia correta...
				If PLSISCON(cCdTbPd,cCodPro,.T.)
					If BGH->(FieldPos("BGH_PERCON")) > 0 .And. BGH->(FieldPos("BGH_UNPERI")) > 0 .And. ;
							(BGH->BGH_PERCON > 0 .OR. BGH->BGH_DIFIDA = '1')
						
						nPerAux := nPerioPer
						cUniAux := cUniPer
						
						nPerioPer := BGH->BGH_PERCON
						cUniPer   := BGH->BGH_UNPERI
						
						//Se a periodicidade varia por idade
						If BGH->BGH_DIFIDA = '1'
							cChavePer := BGH->(BGH_FILIAL+BGH_GRUOPE+BGH_CODSEQ)
							aRetIdade := PLBUSDIFID("BGH",cChavePer,aDadUsr[26],nPerioPer,cUniPerio)
							If aRetIdade[3] //Diz se encontrou a regra variavel por idade
								nPerioPer := aRetIdade[1]
								cUniPer   := aRetIdade[2]
							ElseIf BGH->BGH_PERCON = 0 //se não encontrou, volta a regra antiga.
								// que era ver se a BBM tinha periodicidade cadastrada. Qndo = 0 volta pro valor antes da minha validação.
								nPerioPer := nPerAux
								cUniPer := cUniAux
							End If
						End If
					Else
						nPerioPer := GetNewPar("MV_PLSPEIN",15)
						cUniPer   := "2" //Dias
					Endif
				Endif
			Endif
		Endif
	Endif
	
	If nPerioPer == 0 .and. !lPeriod
		Eval(bRest)
		Return aRet
	Endif
	
	If     cUniPer = "1"
		cSQL := "SELECT BD6_DATPRO+BD6_HORPRO ULTIMO, BD6_NUMIMP, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, "+IIf(lPtuOnline,"BD6_SITUAC, BD6_LIBERA, ","") + "BD6_ESPEXE, " + RetSqlName("BD6")+".R_E_C_N_O_ RECNO "
	Else
		cSQL := "SELECT BD6_DATPRO ULTIMO, BD6_NUMIMP, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, "+IIf(lPtuOnline,"BD6_SITUAC, BD6_LIBERA, ","") + "BD6_ESPEXE, " + RetSqlName("BD6")+".R_E_C_N_O_ RECNO "
	Endif
	
	If !empty(cFaces)
		cSQL += ", BD6_FACES "
	Endif
	
	// Verifica se a guia que esta mudando a fase e oriunda de uma libercao e a descarta da verificacao
	If !Empty(cChavGui)
		aArea:= GetArea()
		nRecBD5:=BD5->(Recno())
		nRecBD6:=BD6->(Recno())
		
		DbSelectArea("BD6")
		BD6->(DbSetOrder(1))
		If BD6->(DbSeek(cChavGui))     //mudanca de fase
			DbSelectArea("BD5")
			//Acha BD5 correspondente ao BD6 que esta sendo verificado
			BD5->(DbSetOrder(1))
			If BD5->(DBSeek(BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_SITUAC+BD6_FASE+Dtos(BD6_DATPRO)+BD6_OPERDA+BD6_CODRDA)))
				cGuiLibera := BD5->BD5_NRLBOR
				DbSelectArea("BEA")
				//Procura na BEA a guia de liberacao correspondente
				BEA->(DbSetOrder(1))
				If BEA->(DBSeek(xFilial("BEA")+cGuiLibera))
					//Procura BD6s da Guia de liberacao
					If BD6->(DBSeek(xFilial("BD6")+BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI)))
						cChaveBD6 := BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
						//Verifica qual o BD6 corresponde ao procedimento analisado e marca o seu RECNO
						While BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO) == cChaveBD6 .And. !BD6->(Eof())
							If BD6->BD6_CODPAD == cCdTbPd .And. Alltrim(BD6->BD6_CODPRO) == Alltrim(cCodPro)
								Aadd(aRecBD6,{BD6->(Recno())})
							EndIf
							BD6->(DbSkip())
						EndDo
					EndIf
				EndIf
			EndIf
		EndIf
		RestArea(aArea)
		BD5->(DbGoto(nRecBD5))
		BD6->(DbGoto(nRecBD6))
	ElseIf Type("M->BE1_NUMLIB") <> 'U'
		aArea:= GetArea()
		cGuiLibera := M->BE1_NUMLIB
		DbSelectArea("BEA")
		//Procura na BEA a guia de liberacao correspondente
		BEA->(DbSetOrder(1))
		If BEA->(DBSeek(xFilial("BEA")+cGuiLibera))
			//Procura BD6s da Guia de liberacao
			If BD6->(DBSeek(xFilial("BD6")+BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI)))
				cChaveBD6 := BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
				//Verifica qual o BD6 corresponde ao procedimento analisado e marca o seu RECNO
				While BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO) == cChaveBD6 .And. !BD6->(Eof())
					If BD6->BD6_CODPAD == cCdTbPd .And. Alltrim(BD6->BD6_CODPRO) == Alltrim(cCodPro)
						Aadd(aRecBD6,{BD6->(Recno())})
					EndIf
					BD6->(DbSkip())
				EndDo
			EndIf
		EndIf
		RestArea(aArea)
	EndIf
	
	If 	PLSALIASEX("BYT") .And. !lPeriod .and. !Empty(cDente)
		If cVldMatVid == "2"
			cSQL += ", BYT_CODIGO , BYT_FACES FROM "+RetSqlName("BD6")+","+RetSqlName("BYT")+","+RetSqlName("BA1")+"  WHERE "
		Else
			cSQL += ", BYT_CODIGO , BYT_FACES FROM "+RetSqlName("BD6")+","+RetSqlName("BYT")+"  WHERE "
		EndIf
		cSQL += "BYT_FILIAL = BD6_FILIAL AND "
		cSQL += "BYT_CODOPE = BD6_OPEUSR AND "
		cSQL += "BYT_CODLDP = BD6_CODLDP AND "
		cSQL += "BYT_CODPEG = BD6_CODPEG AND "
		cSQL += "BYT_NUMERO = BD6_NUMERO AND "
		cSQL += "BYT_CODPAD = BD6_CODPAD AND "
		cSQL += "BYT_CODPSA = BD6_CODPRO AND "
		cSQL += "BYT_CODIGO = BD6_DENREG AND "
		cSQL += "BYT_CODIGO = '"+alltrim(cDente)+"' AND "
		If !Empty(cFaces)
			cSQL += "BYT_FACES = BD6_FADENT AND "
			cSQL += "BYT_FACES = '"+alltrim(cFaces)+"' 	AND "
		Endif
		cSQL +=  RetSqlName("BYT")+".D_E_L_E_T_ = '' AND "
	Else
		If cVldMatVid == "2"
			cSQL += "FROM "+RetSqlName("BD6")+","+RetSqlName("BA1")+" WHERE "
		Else
			cSQL += "FROM "+RetSqlName("BD6")+" WHERE "
		EndIf
	EndIf
	If cVldMatVid == "2"	// Utiliza matricua da vida.
		cSQL += "BA1_FILIAL = BD6_FILIAL AND "
		cSQL += "BA1_CODINT = BD6_OPEUSR AND "
		cSQL += "BA1_CODEMP = BD6_CODEMP AND "
		cSQL += "BA1_MATRIC = BD6_MATRIC AND "
		cSQL += "BA1_TIPREG = BD6_TIPREG AND "
		cSQL += "BA1_MATVID = '"+aDadUsr[5]+"' AND "
		
	Else	// Utiliza verificação pela matricula do contrato.
		cSQL += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
		cSQL += "BD6_OPEUSR = '"+cOpeUsr+"' AND "
		cSQL += "BD6_CODEMP = '"+cCodEmp+"' AND "
		cSQL += "BD6_MATRIC = '"+cMatric+"' AND "
		cSQL += "BD6_TIPREG = '"+cTipReg+"' AND "
		cSQL += "BD6_DIGITO = '"+cDigito+"' AND "
	Endif
	If !lTratLib
		cSQL += "BD6_LIBERA = '0' AND "	//Criado o parametro MV_PLSTRLB para que as liberacoes tbm sejam levadas em consideracao ao checar regras de periodicidade e quantidade
	Endif
	
	//antencao eu somente trato essa regra se tiver o indice 2, ao contrario nem entro aqui, pois eh um ponto critico do sistema.
	If GetNewPar('MV_PLTRTPM','0') == '1' .and. SIX->(MsSeek("BLE2"))
		BLE->(DbSetOrder(2))
		If BLE->(Msseek(xFilial("BLE")+cOpeUsr+cCdTbPd+cCodPro))
			While !BLE->(Eof())	 .and. BLE->(BLE_FILIAL+BLE_CODINT+BLE_CPADOC+BLE_CODOPC) == xFilial("BLE")+cOpeUsr+cCdTbPd+cCodPro
				Aadd(aPacotes, {BLE->BLE_CODPAD, BLE->BLE_CODPRO})
				BLE->(dbSkip())
			Enddo
		Endif
	Endif
	
	If Len(aPacotes) > 0
		
		cSQL += "(( "
		
		If ! ExistBlock("PLSQD6CT")
			cSQL += "BD6_CODPAD = '"+cCdTbPd+"' AND "
		Else
			cSQL += ExecBlock("PLSQD6CT",.F.,.F.,{cCdTbPd})
		Endif
		// Tratamento item,subgrupo,grupo
		If ! ExistBlock("PLSQD6CP")
			If val(cNivel) == nNiveis .Or. GetNewPar("MV_PLCONI1","0") == "1"
				cSQL += "BD6_CODPRO = '"+AllTrim(cCodPro)+"') OR "
			Else
				cSQL += "BD6_"+cCodNiv + " = '"+Subs(cCodPro,aNiveis[2,nGravi,1],aNiveis[2,nGravi,2])+"') OR "
			Endif
			// não verifica os procedimentos já analisados( trata B06 )
			If !Empty(cCodProExc)
				cSQL += "BD6_CODPRO NOT IN ("+cCodProExc+")) OR "
			EndIf
		Else
			cSQL += ExecBlock("PLSQD6CP",.F.,.F.,{cNivel,nNiveis,cCodNiv,nGravi,aNiveis,cCdTbPd,cCodPro})
		Endif
		For nI:=1 to Len(aPacotes)
			cSQL += "(BD6_CODPAD = '"+AllTrim(aPacotes[nI][1])+"' AND "
			cSQL += " BD6_CODPRO = '"+AllTrim(aPacotes[nI][2])+"') "
			If nI <> Len(aPacotes)
				cSQL += " OR "
			Else
				cSQL += " ) AND "
			Endif
		Next
	Else
		
		If ! ExistBlock("PLSQD6CT")
			cSQL += "BD6_CODPAD = '"+cCdTbPd+"' AND "
		Else
			cSQL += ExecBlock("PLSQD6CT",.F.,.F.,{cCdTbPd})
		Endif
		
		If ! ExistBlock("PLSQD6CP")
			If val(cNivel) == nNiveis .Or. GetNewPar("MV_PLCONI1","0") == "1"
				cSQL += "BD6_CODPRO = '"+AllTrim(cCodPro)+"' AND "
			Else
				cSQL += "BD6_"+cCodNiv + " = '"+Subs(cCodPro,aNiveis[2,nGravi,1],aNiveis[2,nGravi,2])+"' AND "
			Endif
			// não verifica os procedimentos já analisados( trata B06 )
			If !Empty(cCodProExc)
				cSQL += "BD6_CODPRO NOT IN ("+cCodProExc+") AND "
			EndIf
		Else
			cSQL += ExecBlock("PLSQD6CP",.F.,.F.,{cNivel,nNiveis,cCodNiv,nGravi,aNiveis,cCdTbPd,cCodPro})
		Endif
	Endif
	// Aqui vou tratar todos aqueles campinhos do BR8, por exemplo:
	// BR8_PTRCRE,BR8_PTRESP,BR8_PTRMED,BR8_PTRPAT,BR8_PTRGEN,BR8_PTRSOL
	// BR8_UNQSOL,BR8_APOSPE,BR8_APPESO que dizem se a peridoicade cadastrada eh|
	// valida por patologia,medico,especialidade....
	aRetAux  := PlReForBD6("1",aQtd,aPerio,cCodEsp,cCodRda,cCid,cAlias,cTipPre,cRdaEDI,cEspExe)
	cSQL     += aRetAux[4]
	// Funcao generica que trata campos do estorno
	If FindFunction("PlReChvEst")
		aRetAux  := PlReChvEst("BD6",.T.,.F.,.T.,.F.)
		cSQL     += aRetAux[1]
	Endif
	// Exclui a propria do consulta e verifica se veio de uma liberacao
	If nRegBD6 > 0
		// Exclui o proprio registro
		cSQL += RetSqlName("BD6")+".R_E_C_N_O_ <> "+AllTrim(Str(nRegBD6))+" AND "
		// Se veio da liberacao retira
		cSQL += PLRELIBI(nRegBD6)
	EndIf
	
	cSQL += "(BD6_DATPRO <= '"+Dtos(dData)+ "'  OR  BD6_DATPRO >= '"+Dtos(dData)+"' AND  BD6_DATPRO <= '"+Dtos(dData+nPerioPer)+"') AND "
	
	// esse tratamento se faz necessario devido que nesse momento ainda nao foi gravado a fase para a Guia corrente somente a nivel de autorização ou rejeição
	If     cUniPer = "1"
		cSQL += "( BD6_FASE = '2' OR BD6_FASE = '3' OR BD6_FASE = '4' OR  (BD6_FASE = '1' AND BD6_CHVNIV <> ' ')) AND "
	Else
		If lTratLib
			cSQL += "( BD6_FASE = '2' OR BD6_FASE = '3' OR BD6_FASE = '4' OR ( BD6_FASE='1' AND BD6_SITUAC = '3' AND BD6_LIBERA = '1') ) AND "
		Else
			cSQL += "( BD6_FASE = '2' OR BD6_FASE = '3' OR BD6_FASE = '4') AND "
		Endif
	Endif
	If ExistBlock("PLPERSIT")
		cSQL += ExecBlock("PLPERSIT",.F.,.F.)
		cSQL += " AND  "
	Else
		If lPtuOnline
			cSQL += "( ( BD6_SITUAC = '1' ) OR ( BD6_SITUAC = '3' ) )  AND BD6_STATUS <> '0' AND  "
		Else
			cSQL += "( ( BD6_SITUAC = '1' ) OR ( BD6_SITUAC = '3' AND BD6_LIBERA = '1') )  AND BD6_STATUS <> '0' AND  "
		Endif
	EndIf
	//excluo as guias de honorario individual
	cSQL += " BD6_TIPGUI <> '06' AND "
	
	//Verifica se pra considerar a
	If lConsideraRDA
		cSQL += " BD6_CODRDA = '"+cCodRDA+"' AND "
	Endif
	
	cSQL += RetSqlName("BD6")+".D_E_L_E_T_ = '' "
	// Tratamento das guias nao pagas e nao cobradas
	// Pois se a guia nao tem valor de pagamento nem de cobranca ela de fato
	// nao foi realizada
	If GetNewPar("MV_PLVALSO","0")=="1"
		If GetNewPar("MV_PLTGPCO","1") == "1"
			cSQL += " AND ((BD6_BLOCPA <> '1' ) OR ( SELECT COUNT(*) FROM "+ RetSqlName("BD7") +" WHERE "
			cSQL += "BD6_FILIAL = BD7_FILIAL AND "
			cSQL += "BD6_CODOPE = BD7_CODOPE AND "
			cSQL += "BD6_CODLDP = BD7_CODLDP AND "
			cSQL += "BD6_CODPEG = BD7_CODPEG AND "
			cSQL += "BD6_NUMERO = BD7_NUMERO AND "
			cSQL += "BD6_ORIMOV = BD7_ORIMOV AND "
			cSQL += "BD6_SEQUEN = BD7_SEQUEN AND "
			cSQL += RetSqlName("BD7")+".D_E_L_E_T_ = '' AND "
			cSQL += " (BD7_BLOPAG <> '1' ) ) > 0) "
		Endif
	Endif
	cSQL += " ORDER BY BD6_FILIAL,BD6_OPEUSR,BD6_CODEMP,BD6_MATRIC,BD6_TIPREG,BD6_DIGITO,BD6_DATPRO"
	
	If cUniPer == "1"
		cSQL += ",BD6_HORPRO"
	Endif
	
	PLSQuery(cSQL,"PLSVERPER")
	// Vejo quantos procedimentos jah foram autorizados no browse
	
	// Essa regra só pode ser aplicada durante o atendimento. Ela verifica itens já digitados na guia e que ainda estão em memoria.
	// Durante a mudança de fase não pode ser aplicada porque o item no aQtdBrw é o mesmo que chega por parametro e a contagem é duplicada.
	If Empty(cChavGui).or. FunName()=='PLSA498'
		If val(cNivel) == nNiveis
			For nI:=1 to Len(aQtdBrow)
				If alltrim(aQtdBrow[nI][1]+aQtdBrow[nI][2]) == alltrim(cCdTbPd+cCodPro)
					If !Empty(cDente)
						If Len(aQtdBrow[nI]) > 6 .and. alltrim(aQtdBrow[nI][6]) == alltrim(cDente)
							If !Empty(cFaces)
								If alltrim(aQtdBrow[nI][7]) == alltrim(cFaces)
									If aQtdBrow[nI][8] < cSequen
										dUltimo := if(cUniPer=="1",dtos(aQtdBrow[nI][4])+aQtdBrow[nI][5],dtos(aQtdBrow[nI][4]))
									Endif
								Endif
							Else
								dUltimo := if(cUniPer=="1",dtos(aQtdBrow[nI][4])+aQtdBrow[nI][5],dtos(aQtdBrow[nI][4]))
							Endif
						Endif
					Else
						If aQtdBrow[nI][8] < cSequen
							dUltimo := if(cUniPer=="1",dtos(aQtdBrow[nI][4])+aQtdBrow[nI][5],dtos(aQtdBrow[nI][4]))
						Endif
					Endif
				EndIf
			Next
		Else
			For nI:=1 to Len(aQtdBrow)
				If alltrim(aQtdBrow[nI][1]+Subs(aQtdBrow[nI][2],aNiveis[2,nGravi,1],aNiveis[2,nGravi,2])) == alltrim(cCdTbPd+Subs(cCodPro,aNiveis[2,nGravi,1],aNiveis[2,nGravi,2]))
					If !Empty(cDente)
						If Len(aQtdBrow[nI]) > 6 .and. alltrim(aQtdBrow[nI][6]) == alltrim(cDente)
							If !Empty(cFaces)
								If alltrim(aQtdBrow[nI][7]) == alltrim(cFaces)
									dUltimo := if(cUniPer=="1",dtos(aQtdBrow[nI][4])+aQtdBrow[nI][5],dtos(aQtdBrow[nI][4]))
								Endif
							Else
								dUltimo := if(cUniPer=="1",dtos(aQtdBrow[nI][4])+aQtdBrow[nI][5],dtos(aQtdBrow[nI][4]))
							Endif
						Endif
					Else
						If aQtdBrow[nI][8] < cSequen
							dUltimo := if(cUniPer=="1",dtos(aQtdBrow[nI][4])+aQtdBrow[nI][5],dtos(aQtdBrow[nI][4]))
						Endif
					Endif
				EndIf
			Next
		Endif
	Endif
	
	//se estou no contas medicas, e estou executando mais que um evento no mesmo BD6
	//isso significa que a data do ultimo procedimento realizado eh a propria data
	//do evento
	If !Empty(cChavGui) .and. Empty(dUltimo) .and. nQtdSoli > 1
		BD6->(DbSetOrder(1))
		If BD6->(DbSeek(cChavGui)) .and. len(aRecBD6) == 0 // se nao tem uma liberacao envolvida
			dUltimo := dtos(dData)
		Elseif nQtdSoli > 1
			dUltimo := dtos(dData)
		Endif
	Endif
	
	If (!PLSVERPER->(Eof()) .or. !Empty(dUltimo))
		While !PLSVERPER->(Eof())
			// Verifica BD6s da liberacao origem e desconsidera-os da verificacao
			If aScan(aRecBD6,{|x| x[1] == PLSVERPER->RECNO}) > 0
				PLSVERPER->(DbSkip())
				Loop
			EndIf
			// Ptu Online, verifica se a guia e proveniente de Ptu quando LIBERA = 0
			If lPtuOnline .And. PLSVERPER->BD6_SITUAC == '3' .And. PLSVERPER->BD6_LIBERA == '0'
				BEA->(DbSetOrder(12))//BEA_FILIAL+BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI+BEA_ORIMOV
				If BEA->(DbSeek(xFilial("BEA")+PLSVERPER->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
					If BEA->BEA_COMUNI <> "1" .Or. Empty(BEA->BEA_NRTROL) //Se a guia nao e oriunda Ptu Online desconsidera
						PLSVERPER->(DbSkip())
						Loop
					EndIf
				Else //Nao achou o atendimento na BEA desconsidera
					PLSVERPER->(DbSkip())
					Loop
				EndIf
			EndIf
			If Empty(cDente) .And. PLSVERPER->ULTIMO > dUltimo
				cChaveNota  := PLSVERPER->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
				cOriMovNota := PLSVERPER->(BD6_ORIMOV)
				cNumImp     := PLSVERPER->(BD6_NUMIMP)
				dUltimo     := PLSVERPER->ULTIMO
				
				// Odonto em nivel de face.
			ElseIf PLSALIASEX("BYT") .and. !Empty(cDente) .And. !Empty(cFaces) .And. PLSVERPER->ULTIMO > dUltimo
				If alltrim(PLSVERPER->BYT_CODIGO) == alltrim(cDente) .and. alltrim(PLSVERPER->BYT_FACES) == alltrim(cFaces)
					cChaveNota  := PLSVERPER->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
					cOriMovNota := PLSVERPER->(BD6_ORIMOV)
					cNumImp     := PLSVERPER->(BD6_NUMIMP)
					dUltimo     := PLSVERPER->ULTIMO
				Endif
				
				// Odonto em nivel de dente.
			ElseIf PLSALIASEX("BYT") .and. !Empty(cDente) .And. Empty(cFaces) .And. PLSVERPER->ULTIMO > dUltimo
				If alltrim(PLSVERPER->BYT_CODIGO) == alltrim(cDente)
					cChaveNota  := PLSVERPER->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
					cOriMovNota := PLSVERPER->(BD6_ORIMOV)
					cNumImp     := PLSVERPER->(BD6_NUMIMP)
					dUltimo     := PLSVERPER->ULTIMO
				Endif
			Endif
			
			PLSVERPER->(DbSkip())
		Enddo
		
		aCalcPer := PLSCALCPER(cUniPer,dData,dUltimo,nPerioPer,@cUltimo,@cProximo,cHora)
		If Len(aCalcPer) > 0
			aRet[1]  := aCalcPer[1]
			lCritica := aCalcPer[2]
		EndIf
	Endif
	PLSVERPER->(DbCloseArea())
	
	
	
	If GetNewPar("MV_PLSPEAG","0") == "1" .And. FunName() == "PLSA300"
		If aRet[1] .And. !lCritica
			
			cSQL := "SELECT BBD_DATA,BBD_TIPO,BBD_CID,BBD_HORA FROM "+RetSQLName("BBD")
			cSQL += " WHERE BBD_FILIAL = '"+xFilial("BBD")+"' AND "
			cSQL += "BBD_CODPAC = '"+cMatrUsr+"' AND "
			cSQL += "BBD_CODESP = '"+aDadRDA[15]+"' AND "
			cSQL += "BBD_DATA  >= '"+dUltimo+"' AND "
			cSQL += "BBD_CODIGO = '"+aDadRDA[2]+"' AND "
			cSQL += "BBD_CODINT = '"+SubStr(cMatrUsr,1,4)+"' AND "
			cSQL += "BBD_CODCAN = ' ' AND "
			
			If GetNewPar("MV_PLBBDPR","0") == "1"
				cSQL += "BBD_CODPRO = '" +cCodPro+"' AND "
			EndIf
			
			//Define se o CID sera considerado na regra de periodicidade. 1=Sim ou 0=Nao
			If GetNewPar("MV_PLSVCID","0") == "1"
				cSQL += " BBD_CID <> '"+Space(Len(BBD->BBD_CID))+"' AND "
			EndIf
			
			cSQL += "D_E_L_E_T_ = ' '"
			cSQL += "ORDER BY BBD_DATA, BBD_HORA"
			
			cSQL := ChangeQuery(cSQL)
			dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"QRYBBD",.F.,.T.)
			TcSetField("QRYBBD","BDD_DATA","D",8,0)
			
			While !QRYBBD->(Eof())
				// tratamento da revisão
				If QRYBBD->BBD_TIPO <>"2"
					aCalcPer := PLSCALCPER( cUniPer, dData, IIF(cUniPer<>"1",QRYBBD->BBD_DATA,QRYBBD->BBD_DATA+" "+StrTran(QRYBBD->BBD_HORA, ":", "")), ;
						nPerioPer, @cUltimo, @cProximo, IIF( cUniPer<>"1",NIL, ;
						IIf (ValType(aHorAge) == "A" .AND. ValType(oHorarios)<>"U", StrTran(aHorAge[oHorarios:nAt,2],":",""),Subs(StrTran(Time(),":",""),1,4)) ) )
					If !aRet[1] .And. aRet[2] //lCritica
						Exit
					EndIf
					dUltimo := QRYBBD->BBD_DATA
				EndIf
				QRYBBD->(dbSkip())
			EndDo
			QRYBBD->(dbCloseArea())
			If Len(aCalcPer) > 0
				aRet[1]  := aCalcPer[1]
				lCritica := aCalcPer[2]
			EndIf
		EndIf
	EndIf
	
	Eval(bRest)
	
	
	
	If lCritica .and. !aRet[1]
		
		If lPeriod
			PLSPOSGLO(PLSINTPAD(),__aCdCri161[1],__aCdCri161[2],cLOCALExec)
			aadd(aRet[2],{__aCdCri161[1],PLSBCTDESC(),"B06", BCT->BCT_TIPO, BCT->BCT_NIVEL,cCdTbPd,cCodPro})
			aadd(aRet[2],{""   ,STR0104 + X3COMBO("BR8_UNPERI",cUniPer), Str(nPerioPer, 6),"","",cCdTbPd,cCodPro})  //"Existe periodicidade para realizar este procedimento de "
			If AllTrim(cNivel) = AllTrim(Str((aNiveis[1]+1)))
				aadd(aRet[2],{""   ,STR0105+"   "+Alltrim(cCodPro)+"   "+STR0094, cUltimo, "","",cCdTbPd,cCodPro})  //"Devido a realização de outro procedimento "###"em "
			Else
				aadd(aRet[2],{""   ,STR0095+"   "+Alltrim(cCodPro)+"   "+STR0094, cUltimo, "","",cCdTbPd,cCodPro})  //"Devido procedimento realizado do Grupo/SubGrupo "###"em "
			Endif
			aadd(aRet[2],{""   ,STR0096, cProximo, "","",cCdTbPd,cCodPro})  //"O procedimento poderá ser realizado somente em "
			If !Empty(cOriMovNota)
				aadd(aRet[2],{""   ,STR0106+If(cOriMovNota$" ,1",STR0107,STR0041)+STR0042, TransForm(cChaveNota,"@R !!!!.!!!!.!!!!!!!!-!!!!!!!!"), "","",cCdTbPd,cCodPro}) //"Numero da Conta de "###"Sadt/Consulta"###"Internacao"###" Gerada " //"Numero da Conta de "###"Sadt/Consulta/Odontológica"###"Internacao"###" Gerada "
			Endif
			If !Empty(cNumImp)
				aadd(aRet[2],{""   ,STR0108, cNumImp, "","",cCdTbPd,cCodPro}) //"Impresso "	 					  	 //"Numero do Impresso"
			Endif
			If !Empty(cDente)
				aadd(aRet[2],{""   ,STR0086, allTrim(cDente), "","",cCdTbPd,cCodPro}) //"Ultimo procedimento executado foi em " //"Dente"
			Endif
			If !Empty(cFaces)
				aadd(aRet[2],{""   ,STR0087, cFaces, "","",cCdTbPd,cCodPro}) //"Faces"
			Endif
			
			// Alias e caminho da critica.
			PLSCOMPCRI(aRet[2],cAlias,cChaveAut)
		Else
			PLSPOSGLO(PLSINTPAD(),__aCdCri047[1],__aCdCri047[2],cLOCALExec)
			aadd(aRet[2],{__aCdCri047[1],PLSBCTDESC(),"", BCT->BCT_TIPO, BCT->BCT_NIVEL,cCdTbPd,cCodPro,cSequen})
			aadd(aRet[2],{""   ,STR0036 + X3COMBO("BR8_UNPERI",cUniPer) + STR0031, Str(nPerioPer, 6),"","",cCdTbPd,cCodPro,cSequen}) //"A periodicidade permitida para o procedimento "###" foi excedida"
			aadd(aRet[2],{""   ,STR0037, cUltimo, "","",cCdTbPd,cCodPro,cSequen}) //"Ultimo procedimento executado foi em "
			aadd(aRet[2],{""   ,STR0038, cProximo, "","",cCdTbPd,cCodPro,cSequen}) //"Proximo procedimento podera ser executado em "
			If !Empty(cOriMovNota)
				aadd(aRet[2],{""   ,STR0106+If(cOriMovNota$" ,1",STR0107,STR0041)+STR0042, TransForm(cChaveNota,"@R !!!!.!!!!.!!!!!!!!-!!!!!!!!"), "","",cCdTbPd,cCodPro,cSequen}) //"Numero da Conta de "###"Sadt/Consulta"###"Internacao"###" Gerada " //"Numero da Conta de "###"Sadt/Consulta/Odontológica"###"Internacao"###" Gerada "
			Endif
			If !Empty(cNumImp)
				aadd(aRet[2],{""   ,STR0108, cNumImp, "","",cCdTbPd,cCodPro,cSequen}) //"Numero do Impresso"
			Endif
			If !Empty(cDente)
				aadd(aRet[2],{""   ,STR0086, allTrim(cDente), "","",cCdTbPd,cCodPro,cSequen}) //"Ultimo procedimento executado foi em " //"Dente"
			Endif
			If !Empty(cFaces)
				aadd(aRet[2],{""   ,STR0087, cFaces, "","",cCdTbPd,cCodPro,cSequen}) //"Faces"
			Endif
			
			
			// Alias e caminho da critica.
			PLSCOMPCRI(aRet[2],cAlias,cChaveAut)
		EndIf
	Endif
	
	Eval(bRest)
	
	// Para quando aRet[1] correspondente a autorização vier falso no início da
	// função, continuará falso para poder criticar corretamente.
	If !lAutIni .AND. aRet[1]
		aRet[1] := lAutIni
	EndIf
Return aRet

/*/{Protheus.doc} PLSClasCar
Verifica se tem classe de carencia e retorna
@type function
@author Wagner Mobile Costa
@since 20.06.03
@param aCarencia, array, 	[1] = Unidade de contagem da carencia
[2] = Quantidade de carencia da unidade acima
[3] = Nivel da Classe de Carencia
[4] = Classe da carencia informada
[5] = Codigo da Operadora
[6] = Data base de carencia
[7] = Existia regra sim ou nao (novo)
@version 1.0
/*/
Function PlsClasCar(aCarencia,aDadUsr,cCdTbPd,cCodPro,cOpeUsr,cCodPla,cVersao,lVerBDL,cAliasAut,cChaveAut)
	
	LOCAL cAlias
	LOCAL cClasCar  := aCarencia[4]
	LOCAL cTipoUsr  := aDadUsr[8]
	LOCAL lOK       := .F.
	LOCAL cCodEmp   := Subs(aDadUsr[2],5,4)
	LOCAL cConEmp   := aDadUsr[9]
	LOCAL cVerCon   := aDadUsr[39]
	LOCAL cSubCon   := aDadUsr[41]
	LOCAL cVerSub   := aDadUsr[42]
	LOCAL cMatricU  := aDadUsr[2]
	LOCAL cMatric   := Subs(cMatricU,atMatric[1],atMatric[2])
	LOCAL cTipoReg  := Subs(cMatricU,atTipReg[1],atTipReg[2])
	LOCAL aRetCla	:= {}
	LOCAL lCond		:= .T.
	DEFAULT cCodPla   := aDadUsr[11]
	DEFAULT cVersao   := aDadUsr[12]
	DEFAULT lVerBDL   := .T.
	DEFAULT cAliasAut := ""
	DEFAULT cChaveAut := ""
	
	cAlias := Alias()
	
	If ExistBlock("PLCLACAR")
		aRetCla   := ExecBlock("PLCLACAR",.F.,.F.,{aCarencia,lOK,aDadUsr,cCdTbPd,cCodPro,cOpeUsr,cCodPla,cVersao,lVerBDL,cAliasAut,cChaveAut})
		aCarencia := aClone(aRetCla[1])
		lOK       := aRetCla[2]
	Endif
	
	//Verifica usuario
	BFO->(DbSetOrder(1))
	If BFO->(MsSeek(xFilial("BFO")+cOpeUsr+cCodEmp+cMatric+cTipoReg+cClasCar))
		aCarencia[1] := BFO->BFO_UNICAR
		aCarencia[2] := BFO->BFO_CARENC
		If Len(aCarencia) >= 6 .And. BFO->(FieldPos("BFO_DATCAR")) > 0 .And. ! Empty(BFO->BFO_DATCAR)
			aCarencia[6] := BFO->BFO_DATCAR
		Endif
		lOK := .T.
	Endif
	
	//Verifica no grupo de cobertura do usuario
	If ! lOK .And. cAliasAut == "BFE"
		BVI->(DbSetOrder(1))
		If BVI->(MsSeek(xFilial("BVI")+cChaveAut))
			aCarencia[1] := BVI->BVI_UNCAR
			aCarencia[2] := BVI->BVI_QTDCAR
			If Len(aCarencia) >= 6 .And. BVI->(FieldPos("BVI_DATCAR")) > 0 .And. ! Empty(BVI->BVI_DATCAR)
				aCarencia[6] := BVI->BVI_DATCAR
			Endif
			lOK := .T.
		Endif
	Endif
	
	//Verifica familia
	If ! lOK
		BFJ->(DbSetOrder(1))
		If BFJ->(MsSeek(xFilial("BFJ")+cOpeUsr+cCodEmp+cMatric+cClasCar))
			aCarencia[1] := BFJ->BFJ_UNICAR
			aCarencia[2] := BFJ->BFJ_CARENC
			lOK := .T.
		Endif
	Endif
	
	If ! lOK .And. cTipoUsr == "2"
		//Verifica no subcontrato
		BA6->(DbSetOrder(1))
		
		lCond := BA6->(MsSeek(xFilial("BA6")+cOpeUsr+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPla+cVersao+cClasCar))
		
		If lCond
			aCarencia[1] := BA6->BA6_UNICAR
			aCarencia[2] := BA6->BA6_CARENC
			lOK := .T.
		Endif
	Endif
	
	//Verifica no produto do usuario
	If ! lOK
		BAN->(DbSetOrder(1))
		If BAN->(MsSeek(xFilial("BAN")+cOpeUsr+cCodPla+cVersao+cClasCar))
			aCarencia[1] := BAN->BAN_UNCAR
			aCarencia[2] := BAN->BAN_QTDCAR
			lOK := .T.
		Endif
	Endif
	
	If ! lOK .and. lVerBDL   // quando eh chamada pela rotina de Grupo  de Carencia, nao verifica o nivel BDL-Classe de Carencia
		DbSelectArea("BDL")
		DbSetOrder(1)
		If MsSeek(xFilial("BDL") + aCarencia[5] + aCarencia[4])
			aCarencia[1] := BDL->BDL_UNCAR
			aCarencia[2] := BDL->BDL_CARENC
		Endif
	Endif
	
	If Len(aCarencia) >= 7
		aCarencia[7] := lOK  //Somente pode estar lOK se existe nivel especifico (que sao todos menos o BDL)
	Endif
	
	If ! Empty(cAlias)
		DbSelectArea(cAlias)
	Endif
	
Return aCarencia

/*/{Protheus.doc} PLSVLDPTP
Valida a existencia do procedimento na tabela padrao
@type function
@author tuliocesar
@since 20.04.00
@version 1.0
/*/
Function PLSVLDPTP(cCdTbPd,cCodPro,cLOCALExec,cTpLocExec)
	LOCAL cNivel
	LOCAL cDesPro
	LOCAL aRet
	LOCAL lRet
	DEFAULT cTpLocExec := ""
	// Verifica se existe o procedimento...
	BR8->( DbSetOrder(1) )
	BR8->( MsSeek(xFilial("BR8")+cCdTbPd+cCodPro) )
	
	If ! BR8->( Found() )
		lRet := .F.
		PLSPOSGLO(PLSINTPAD(),__aCdCri055[1],__aCdCri055[2],cLOCALExec,nil,cTpLocExec)
		
		AaDd(aCodCri,{__aCdCri055[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
		AaDd(aCodCri,{"",STR0047,cCodPro,"","",cCdTbPd,cCodPro}) //"Procedimento Informado"
		// Alias e caminho da critica.
		PLSCOMPCRI(aCodCri,"BR8")
		
		aRet := {.F.,aCodCri,"BR8","",.F.}
	Else
		If     BR8->(FieldPos("BR8_PROBLO")) >0 .And. BR8->BR8_PROBLO == "1"
			lRet := .F.
			PLSPOSGLO(PLSINTPAD(),__aCdCri060[1],__aCdCri060[2],cLOCALExec,nil,cTpLocExec)
			
			AaDd(aCodCri,{__aCdCri060[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
			AaDd(aCodCri,{"",STR0047,cCodPro,"","",cCdTbPd,cCodPro}) //"Procedimento Informado"
			
			// Alias e caminho da critica.
			PLSCOMPCRI(aCodCri,"BR8")
			aRet := {.F.,aCodCri,"BR8","",.F.}
		ElseIf BR8->BR8_ANASIN <> "1"
			lRet := .F.
			PLSPOSGLO(PLSINTPAD(), __aCdCri068[1],__aCdCri068[2],cLOCALExec,nil,cTpLocExec)
			
			AaDd(aCodCri,{__aCdCri068[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
			AaDd(aCodCri,{"",STR0047,cCodPro,"","",cCdTbPd,cCodPro}) //"Procedimento Informado"
			// Alias e caminho da critica.
			PLSCOMPCRI(aCodCri,"BR8")
			
			aRet := {.F.,aCodCri,"BR8","",.F.}
		Else
			cDesPro := BR8->BR8_DESCRI
			cNivel  := BR8->BR8_NIVEL
			aRet := {.T.}
		Endif
	Endif
	
	If ExistBlock("PLSVLDP1")
		aRet := ExecBlock("PLSVLDP1",.F.,.F.,{cCdTbPd,cCodPro,cLOCALExec,aRet})
	Endif
	
Return(aRet)

/*/{Protheus.doc} PLSVLDGEN
Realiza uma validacao generica
@type function
@author tuliocesar
@since 17.01.04
@version 1.0
/*/
Function PLSVLDGEN(__aNiveis,nNiveis,cAlias,cChaveAux,cChavePro,cSexo,cCodInt,dData,cHora,dDatCar,cCdTbPd,cCodPro,;
		nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,cLOCALExec,aDadRda,nIdade,cOpeSol,cCodPRFSol,lTratRda,;
		cGuiaOpe,cGuiaEmp,cCodPla,cVersao,cNumeroGuia,cTpLocExec,cFaces,cAliasAut,cChaveAut,cRdaEDI,cAreaAbr,;
		cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cSequen,aBD7,cEspSol,cEspExe,lMenorNiv)
	Local nInd
	LOCAL nFor
	LOCAL cChave
	LOCAL bChaveProc:= { || If(nFor == 1,cCodPro,Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])) }
	LOCAL aRetGer   := {.F.}
	LOCAL bRest     := { || If(!Empty(cOldAlias),(DbSelectArea(cOldAlias),DbSetOrder(nOldOrdem),DbGoTo(nOldRecno)),nil) }
	LOCAL cOldAlias := Alias()
	LOCAL nOldOrdem := IndexOrd()
	LOCAL nOldRecno := Recno()
	LOCAL cFilSeek  := xFilial(cAlias)
	LOCAL lAchou
	LOCAL bAddCriPad:= { || PLSPOSGLO(PLSINTPAD(),__aCdCri001[1],__aCdCri001[2],cLOCALExec), aadd(aCodCri,{__aCdCri001[1],PLSBCTDESC(),cCdTbPd+"-"+cCodPro,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro}) }
	LOCAL dDatCarEsp:= ctod("")
	LOCAL aQtd      := {}
	LOCAL aPerio    := {}
	LOCAL nPos      := 0
	LOCAL nPerioPer	:= 0
	
	LOCAL cCodRda   := IIF(lTratRDA,( IiF(Len(aDadRda)>2,aDadRda[2],"" ) ),"")
	LOCAL cNivCalc	:=""
	LOCAL cUniPerio	:=""
	LOCAL aCarencia := {"","","","",cCodInt,dDatCarEsp,.F.}
	
	DEFAULT lTratRda    := .T.
	DEFAULT cGuiaOpe    := ""
	DEFAULT cGuiaEmp    := ""
	DEFAULT cCodPla     := ""
	DEFAULT cVersao     := ""
	DEFAULT cNumeroGuia := ""
	DEFAULT cTpLocExec  := ""
	DEFAULT cFaces      := ""
	DEFAULT cAliasAut   := cAlias
	DEFAULT cChaveAut   := cChaveAux
	DEFAULT cRdaEDI     := ""
	DEFAULT cAreaAbr	:= ""
	DEFAULT cDente		:= ""
	DEFAULT aFaces      := {}
	DEFAULT aQtdBrow	:= {}
	DEFAULT aVldGen		:= {}
	DEFAULT cChavGui    := ""
	DEFAULT cSequen		:= ""
	DEFAULT aBd7		:= {}
	DEFAULT cEspSol		:= ''
	DEFAULT	cEspExe		:= ''
	DEFAULT lMenorNiv	:=.F.
	// Checagem do nivel
	For nFor := 1 To nNiveis
		
		cChave := cFilSeek+cChaveAux+Eval(bChaveProc)
		
		DbSelectArea(cAlias)
		DbSetOrder(nFor)
		MsSeek(cChave)
		
		If Found()
			If nFor == 1
				lAchou := .T.
				lMenorNiv	:= .T.
			Else
				lAchou := (__aNiveis[2,(nFor-1),3] == &(cAlias+"->"+cAlias+"_NIVEL"))
			Endif
		Else
			lAchou := .F.
		Endif
		If lAchou .and. lMenorNiv .and.  nFor > 1
			//Esse tratamento se dá para os casos onde foi encontrando o procedimento no nivel 4 no menor nivel,
			//o sistema nao pode subir o nivel, e fazer outra autorização, pois temos casos em que após encontrado
			// no nivel 4 e para enviar para auditoria o sistema nao pode subir o nivel e autorizar o procedimento
			lAchou := .F.
		Endif
		// Se achou e esta ativo
		If lAchou .And. &(cAlias+"->"+cAlias+"_BENUTL") == "1"
			
			dDatCarEsp := dDatCar
			If FieldPos(cAlias+"_DATCAR") > 0
				If ! Empty(&(cAlias+"->"+cAlias+"_DATCAR"))
					dDatCarEsp := &(cAlias+"->"+cAlias+"_DATCAR")
				Endif
			Endif
			// Testa Idade Maxima/Minima, Sexo...
			aQtd    := PlRetPaQtd(cAlias)
			aPerio  := PlRetPaPer(cAlias)
			
			//Se a periodicidade varia por idade
			If &(cAlias+"->"+cAlias+"_DIFIDA") = '1'
				//As chaves na tabela de Period. dif. por idade são baseadas nos indices 1 de cada alias...
				//Se for criada uma chave diferente do indice, deve-se inclui-la como exceção nesta parte que busca a chave
				DbSelectArea("SIX")
				DbSetOrder(1) //INDICE+ORDEM
				If MsSeek(cAlias+"1")
					cChavePer := &(cAlias+ "->(" + AllTrim(SIX->CHAVE) + ")")
				End If
				aRetIdade := PLBUSDIFID(cAlias,cChavePer,aDadUsr[26],nPerioPer,cUniPerio)
				nPerioPer := aRetIdade[1]
				cUniPerio   := aRetIdade[2]
			Else
				nPerioPer := &(cAlias+"->"+cAlias+"_PERIOD")
				cUniPerio   := &(cAlias+"->"+cAlias+"_UNPERI")
			End If
			//Verifica se existe carencia parametrizada no nivel de grupos determinados do subcontrato
			If cAliasAut == "BT7" .And. !Empty(&(cAliasAut+"->"+cAliasAut+"_UNCAR"))
				aCarencia := {BT7->BT7_UNCAR,BT7->BT7_CARENC,"","",cCodInt,dDatCarEsp,.F.}
			Else
				aCarencia := {&(cAlias+"->"+cAlias+"_UNCAR"),&(cAlias+"->"+cAlias+"_CARENC"),&(cAlias+"->"+cAlias+"_NIVCAR"), &(cAlias+"->"+cAlias+"_CLACAR"),cCodInt,dDatCarEsp,.F.}
			EndIf
			
			aRetFun := PLSVLDAut(nIdade,&(cAlias+"->"+cAlias+"_IDAMIN"),&(cAlias+"->"+cAlias+"_IDAMAX"),;
								&(cAlias+"->"+cAlias+"_SEXO"),cSexo,aCarencia,dData,cHora,dDatCarEsp,;
								cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,&(cAlias+"->"+cAlias+"_NIVEL"),;
								&(cAlias+"->"+cAlias+"_QTD"),&(cAlias+"->"+cAlias+"_UNCA"),nPerioPer,;
								cUniPerio,&(cAlias+"->"+cAlias+"_AUTORI"),cLOCALExec,aDadRDA,cOpeSol,;
								cCodPRFSol,lTratRda,cGuiaOpe,cGuiaEmp,cCodPla,cVersao,cNumeroGuia,;
								cTpLocExec,cFaces,cAliasAut,cChaveAut,aQtd,aPerio,cRdaEDI,cAreaAbr,;
								cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cSequen,aBD7,cEspSol,cEspExe)
			
			Eval(bRest)
			If ! aRetFun[1]
				
				For nInd := 1 To Len(aRetFun[2])
					nPos := Ascan(aCodCri,{|x| 	(x[1] == aRetFun[2,nInd,1]) .and. ;
						(x[2] == aRetFun[2,nInd,2]) .and. ;
						(x[3] == aRetFun[2,nInd,3]) .and. ;
						(x[4] == aRetFun[2,nInd,4]) .and. ;
						(x[5] == aRetFun[2,nInd,5]) .and. ;
						(x[6] == cCdTbPd) 			.and. ;
						(x[7] == cCodPro) })
					
					If nPos == 0
						AaDd(aCodCri,{aRetFun[2,nInd,1],aRetFun[2,nInd,2],aRetFun[2,nInd,3],aRetFun[2,nInd,4],aRetFun[2,nInd,5],cCdTbPd,cCodPro,If(Len(aRetFun[2,nInd])>=8,aRetFun[2,nInd,8],'')})
					Endif
					
				Next
				
				aRetGer := {.T.,Eval(__bRetErr,cAliasAut,cChaveAuT)}
				Return(aRetGer)
				
			EndIf
			// Procedimento autorizado...
			aRetGer := {.T.,Eval(__bRetAut,&(cAlias+"->"+cAlias+"_AUTORI"),cAliasAut,cChave)}
			Return(aRetGer)
			// Se achou e nao esta ativo
		ElseIf lAchou .And. &(cAlias+"->"+cAlias+"_BENUTL") == "0"
			// Verifica se a critica por rda
			If PLSCHKCRI( {'BAU',cCodRda,__aCdCri001[1]} )
				Eval(bRest)
				If Ascan(aCodCri,{|x| x[1] == __aCdCri001[1]}) == 0
					Eval(bAddCriPad)
					// Alias e caminho da critica.
					PLSCOMPCRI(aCodCri,cAliasAut)
				Endif
				aRetGer := { .T.,Eval(__bRetErr,cAliasAut,cChaveAut) }
				Return(aRetGer)
			Else
				aRetGer := {.T.,Eval(__bRetAut,&(cAlias+"->"+cAlias+"_AUTORI"),cAliasAut,cChaveAut)}
				Return(aRetGer)
			EndIf
		EndIf
	Next
Return(aRetGer)

/*/{Protheus.doc} PLSVLDGRU
Valida o grupo de cobertura em um determinado nivel
@type function
@author tuliocesar
@since 17.01.04
@version 1.0
/*/
Function PLSVLDGRU(cAlias,cChaveAux,cSexo,cCodInt,dData,cHora,dDatCar,cCdTbPd,cCodPro,;
		nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,cLOCALExec,aDadRda,nIdade,cOpeSol,cCodPRFSol,lTratRda,;
		cGuiaOpe,cGuiaEmp,cCodPla,cVersao,cNumeroGuia,cTpLocExec,cFaces,cAreaAbr,cDente,aFaces,aQtdBrow,;
		aVldGen,cChavGui,cRdaEDI,cSequen,aBD7,cEspSol,cEspExe)
	LOCAL aRetGer   := {.F.}
	LOCAL aRetFun
	LOCAL bRest     := { || If(!Empty(cOldAlias),(DbSelectArea(cOldAlias),DbSetOrder(nOldOrdem),DbGoTo(nOldRecno)),nil) }
	LOCAL cOldAlias := Alias()
	LOCAL nOldOrdem := IndexOrd()
	LOCAL nOldRecno := Recno()
	LOCAL cFilSeek  := xFilial(cAlias)
	LOCAL lAchou
	LOCAL nLenChave := Len(cFilSeek+cChaveAux)
	LOCAL lNegado   := .F.
	LOCAL aCriSlv
	LOCAL dDatCarEsp
	LOCAL cCodGruNeg    := ""
	LOCAL lMenorNiv		:= .F. // Caso ele ache em menor nivel e esta para auditoria ele nao pode subir o nivel e autorizar sem ir para auditoria e ou como ele ja ahou em menor nivel nao precisa subir
	Private lConcat		:= .T. //Variável para que, caso o ponto de entrada PLSGCOBA seja utilizado e já retorne a chave com o
	//Código do grupo, o desenvolovedor possa impedir que o sistema concatene novamente o _CODGRU da tabela na chave.
	
	DEFAULT lTratRda    := .T.
	DEFAULT cGuiaOpe    := ""
	DEFAULT cGuiaEmp    := ""
	DEFAULT cCodPla     := ""
	DEFAULT cVersao     := ""
	DEFAULT cNumeroGuia := ""
	DEFAULT cTpLocExec  := ""
	DEFAULT cFaces		:= ""
	DEFAULT cAreaAbr 	:= ""
	DEFAULT cDente		:= ""
	DEFAULT aFaces      := {}
	DEFAULT aQtdBrow	:= {}
	DEFAULT aVldGen     := {}
	DEFAULT cChavGui    := ""
	DEFAULT cRdaEDI     := ""
	DEFAULT cSequen		:= ""
	DEFAULT aBd7		:= {}
	DEFAULT cEspSol 	:= ''
	DEFAULT cEspExe		:= ''
	
	//Ponto de Entrada
	If ExistBlock("PLSGCOBA")
		cChaveAux := ExecBlock("PLSGCOBA",.F.,.F.,{cAlias,cFilSeek,cChaveAux,cCdTbPd,cCodPro,cMatrUsr,cNumeroGuia,dData,cCodInt,aDadRda,nQtd})
		nLenChave := Len(cFilSeek+cChaveAux) 
	Endif
	
	DbSelectArea(cAlias)
	DbSetOrder(1)
	If MsSeek(cFilSeek+cChaveAux)
		While ! Eof() .And. Subs((&(IndexKey())),1,nLenChave) == Subs(cFilSeek+cChaveAux,1,nLenChave)
			
			dDatCarEsp := dDatCar
			If FieldPos(cAlias+"_DATCAR") > 0
				If ! Empty(&(cAlias+"->"+cAlias+"_DATCAR"))
					dDatCarEsp := &(cAlias+"->"+cAlias+"_DATCAR")
				Endif
			Endif
			
			aRetFun := PLSGRUCOB(cCodInt,&(cAlias+"->"+cAlias+"_CODGRU"),cCdTbPd,cCodPro,nIdade,cSexo,dData,cHora,dDatCarEsp,;
				nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,cLOCALExec,aDadRda,cOpeSol,cCodPRFSol,lTratRda,;
				cGuiaOpe,cGuiaEmp,cCodPla,cVersao,cNumeroGuia,cTpLocExec,cFaces,cAlias,cChaveAux,cAreaAbr,;
				cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cRdaEDI,cSequen,aBD7,cEspSol,cEspExe,@lMenorNiv)
			
			If ValType(aRetFun) == "A"
				If   aRetFun[1]
					Eval(bRest)
					If lConcat
						aRetGer := {.T.,Eval(__bRetAut,aRetFun[2],cAlias,cChaveAux+&(cAlias+"->"+cAlias+"_CODGRU"))}
					else
						aRetGer := {.T.,Eval(__bRetAut,aRetFun[2],cAlias,cChaveAux)}
					EndIf
					Return(aRetGer)
				Else
					cCodGruNeg := &(cAlias+"->"+cAlias+"_CODGRU")
					lNegado    := .T.
					aCriSlv    := aClone(aRetFun[2])
				Endif
			Endif
			DbSkip()
		Enddo
		
		If lNegado
			Eval(bRest)
			aCodCri := aClone(aCriSlv)
			If lConcat
				aRetGer := {.T.,Eval(__bRetErr,cAlias,cChaveAux+cCodGruNeg)}
			else
				aRetGer := {.T.,Eval(__bRetErr,cAlias,cChaveAux)}
			EndIf
			Return(aRetGer)
		Endif
		
	Endif
	
	Eval(bRest)
Return(aRetGer)

/*/{Protheus.doc} PLSVLDGLC
Realiza uma validacao generica
@type function
@author tuliocesar
@since 17.01.04
@version 1.0
/*/
Function PLSVLDGLC(__aNiveis,nNiveis,cAlias,cChaveAux,cCodPro,lTrtRdaAte,cTipoRdaAte)
	LOCAL nFor
	LOCAL cChave
	LOCAL bChaveProc:= { || If(nFor == 1,cCodPro,Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])) }
	LOCAL aRetGer   := {.F.}
	LOCAL bRest     := { || If(!Empty(cOldAlias),(DbSelectArea(cOldAlias),DbSetOrder(nOldOrdem),DbGoTo(nOldRecno)),nil) }
	LOCAL cOldAlias := Alias()
	LOCAL nOldOrdem := IndexOrd()
	LOCAL nOldRecno := Recno()
	LOCAL cFilSeek  := xFilial(cAlias)
	LOCAL lAchou    := .F.
	DEFAULT lTrtRdaAte := .F.
	
	For nFor := 1 To nNiveis
		
		cChave := cFilSeek+cChaveAux+Eval(bChaveProc)
		
		DbSelectArea(cAlias)
		DbSetOrder(nFor)
		MsSeek(cChave)
		
		If Found()
			lAchou := .T.
			
			If lTrtRdaAte
				If &(cAlias+"->"+cAlias+"_TIPO") == "3" .Or. &(cAlias+"->"+cAlias+"_TIPO")  == cTipoRdaAte
					Exit
				Else
					lAchou := .F.
					Exit
				Endif
			Else
				Exit
			Endif
		Endif
	Next
	
	aRetGer := {If(lAchou,.T.,.F.)}
	
Return(aRetGer)


/*/{Protheus.doc} PLSTRATSUB
@type function
@author tuliocesar
@since 21/03/12
@version 1.0
/*/
Function PLSTRATSUB(cOpeRda,cCodEsp,cCdTbPd,cCodPro,__aNiveis)
	LOCAL nFor
	LOCAL cSQL
	LOCAL cNameBBM := RetSQLName("BBM")
	LOCAL cFilBBM  := xFilial("BBM")
	LOCAL lOK      := .F.
	LOCAL nNiveis   := (__aNiveis[1]+1)
	Local aArea    := GetArea()
	
	For nFor := 1 To nNiveis
		
		cSQL := "SELECT BBM_TIPO FROM "+cNameBBM+" WHERE "
		cSQL += "BBM_FILIAL = '"+cFilBBM+"' AND "
		cSQL += "BBM_CODINT = '"+cOpeRDA+"' AND "
		cSQL += "BBM_CODESP = '"+cCodEsp+"' AND "
		cSQL += "BBM_CODPAD = '"+cCdTbPd+"' AND "
		
		If nFor == 1
			cSQL += "BBM_CODPSA = '"+AllTrim(cCodPro)+"' AND "
		Else
			cSQL += "BBM_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])+"' AND "
			cSQL += "BBM_NIVEL = '"+__aNiveis[2,(nFor-1),3]+"' AND "
		Endif
		
		cSQL += "BBM_SUBSID = '1' AND "
		
		cSQL +=  cNameBBM+".D_E_L_E_T_ = ''"
		
		PLSQuery(cSQL,"PLSTRATSUB")
		
		If ! PLSTRATSUB->(Eof())
			lOK := .T.
			PLSTRATSUB->(DbCloseArea())
			RestArea(aArea)
			Exit
		Endif
		PLSTRATSUB->(DbCloseArea())
		RestArea(aArea)
	Next
	
Return({lOK})

/*/{Protheus.doc} PLSVLDPRI
Valida procedimentos incompativeis e cid imcompativel
@type function
@author tuliocesar
@since 20.04.00
@version 1.0
/*/
Function PLSVLDPRI(	cCid,cLOCALExec,aCodsProcs,aDadUsr,dDatPro,lRPC,cOpeRDA,cCodRDA,cCodPad,;
		cCodProc,cSequen,aRet,cFace,cDenReg,nRegBD6,cNumeroGuia,cProRel,nPrPrRl,cCritAux,lTemB26,lTemBJ4)
	LOCAL __aNiveis
	LOCAL nNiveis
	LOCAL nFor
	LOCAL nAux 		:=1  // iniciando como 1 como default
	LOCAL nInd
	LOCAL lRet      := .T.
	LOCAL cSQL
	LOCAL cNameBJ4  := RetSQLName("BJ4")
	LOCAL cFilBJ4   := xFilial("BJ4")
	LOCAL cNameBAA  := RetSQLName("BAA")
	LOCAL cFilBAA   := xFilial("BAA")
	LOCAL lExiste   := .F.
	LOCAL lFlag     := .F.
	LOCAL aProcInc  := {}
	LOCAL cCdTbPd   := ""
	LOCAL cCodPro   := ""
	LOCAL cCodProd  := ""
	lOCAL cCdTabPd  := ""
	LOCAL cTissVer  := PLSTISSVER()
	LOCAL _cCdTbPd  := ""
	LOCAL _cCodPro  := ""
	LOCAL _cDenReg  := ""
	LOCAL _cFace    := ""
	LOCAL cCodAux   := ""
	LOCAL cChave    := ""
	LOCAL cChave2   := ""
	LOCAL nOrdBA0   := BA0->(IndexOrd())
	LOCAL nRecBA0   := BA0->(Recno())
	LOCAL nOrdBR8   := BR8->(IndexOrd())
	LOCAL nRecBR8   := BR8->(Recno())
	LOCAL nOrdBA9   := BA9->(IndexOrd())
	LOCAL nRecBA9   := BA9->(Recno())
	LOCAL bRest     := { || BR8->(DbSetOrder(nOrdBR8)), BR8->(DbGoTo(nRecBR8)), BA9->(DbSetOrder(nOrdBA9)), BA9->(DbGoTo(nRecBA9)), BA0->(DbSetOrder(nOrdBA0)), BA0->(DbGoTo(nRecBA0)) }
	LOCAL nPos
	LOCAL cTratLim
	LOCAL nLimCH
	LOCAL aCompo
	LOCAL nQtdCH     := 0
	LOCAL cCodTab 	 := ""
	LOCAL cAno    	 := ""
	LOCAL cMes    	 := ""
	LOCAL cOpeMov 	 := PLSINTPAD()
	LOCAL nQtd  	 := 1
	LOCAL nDias		 := 0
	LOCAL cChave3    := ""
	LOCAL cChave4    := ""
	LOCAL cCodCri	 := ""
	LOCAL lFieldsB08 := PLSALIASEX("B08") .And. (B08->( FieldPos("B08_QUANTI") ) > 0 .and. B08->( FieldPos("B08_UNIDAD") ) > 0)
	LOCAL lCposB08   := PLSALIASEX("B08") .And. (B08->( FieldPos("B08_EXCETO") ) > 0 .and. B08->( FieldPos("B08_PERIOD") ) > 0)
	LOCAL lCposB87   := PLSALIASEX("B87") .And. (B87->( FieldPos("B87_EXCETO") ) > 0 .and. B87->( FieldPos("B87_PERIOD") ) > 0)
	LOCAL cVldMatVid := GetNewPar("MV_PLSMTVD", "1")
	LOCAL cSentido 	 := GetNewPar("MV_PLSSENT", "1")
	LOCAL cAliasCrit := ""
	LOCAL cNumImp    := ""
	LOCAL aRangeDt   := {}
	LOCAL lCri       := .F.
	LOCAL nD	     := 0
	LOCAL lWeb			:=(Funname()=="RPC")
	DEFAULT dDatPro  := dDataBase
	DEFAULT lRPC	 := .F.
	DEFAULT cOpeRDA  := ""
	DEFAULT cCodRDA  := ""
	DEFAULT cCodPad  := ""
	DEFAULT cCodProc := ""
	DEFAULT cSequen  := ""
	DEFAULT aRet	 := {.T.}
	DEFAULT cFace	 := ""
	DEFAULT	cDenReg  := ""
	DEFAULT cProRel  := ""
	DEFAULT nPrPrRl  := 0
	DEFAULT nRegBD6	 := 0
	DEFAULT cNumeroGuia := ""
	DEFAULT cCritAux	:= ""
	DEFAULT lTemB26	 :=.F.
	DEFAULT lTemBJ4	 :=.F.
	
	// cVldMatVid: Variavel que contem a definição do parametro MV_PLSMTVD e que determina se a
	// verificação da incompatibilidade sera feita pela matricula do usuario ou se sera feita pela vida dele.
	
	// cSentido: Variavel que contem a definição do parametro MV_PLSSENT se a verificação será nos dois sentidos, ou se será de sentido unico.
	// Sentido Duplo: Quando informar um procedimento incompativel, nao importa qual dois dois for executado primeiro, ao executar o segundo o sistema ira criticar.
	// Sentido Unico: Nesse caso, o sistema ira verificar na sequencia cadastrada.
	
	
	// Ajusta o tamanho da variavel de procedimento. Ela tem que ter o mesmo tamanho do campo BR8_CODPSA, caso contrario,
	// Todas as chaves de busca por DBSEEK falham.
	cCodProc := Alltrim(cCodProc)+Space( (TamSX3("BR8_CODPSA")[1]-Len(Alltrim(cCodProc))) )
	
	aProcInc	:= PLLimpCCri(.T.)
	
	If Empty(dDatPro)
		dDatPro := dDataBase
	Endif
	// Se for usuario de intercambio nao faz nada
	If Len(aDadUsr)>1 .And. Len(aDadUsr)>=45 .And. aDadUsr[45] != PlsIntPaD()
		Return(aRet)
	EndIf
	
	// Se o Registro ja foi auditado, nao verifica novamente...
	If nRegBD6 > 0
		If BD6->(FieldPos("BD6_AUDITA")) > 0
			If !Empty(cNumeroGuia) .and. BD6->BD6_AUDITA == "1"
				Return(aRet)
			Endif
		Endif
	Endif
	
	// verificar procedimentos incompativeis...
	// vou procurar no historico do usuario
	If (IIF(Len(aDadUsr)>=1, aDadUsr[1], .F.)) .and. BR8->(MsSeek(xFilial("BR8")+cCodPad+cCodProc))  .And. (BR8->BR8_ODONTO == '1' .or. GetNewPar("MV_PLSPRIM",.F.))
		
		// Nivel de procedimentos incompativeis.
		lFlag     := .F.
		cCdTbPd   := cCodPad
		cCodPro   := cCodProc
		
		// Incompatibilidade no nivel de procedimento
		//TODO
		If lTemBJ4
			
			cHoraInicio:= Time()
			cHoraGer   := Time()
			cSQL := "SELECT BD6_CODPAD,BD6_CODPRO,BD6_DENREG,BD6_CODOPE,BD6_CODLDP,BD6_CODPEG,BD6_NUMERO "
			
			If cVldMatVid == "2"	// Utiliza matricua da vida.
				cSql += "FROM "+RetSqlName("BJ4")+","+RetSqlName("BD6")+","+RetSqlName("BA1")+" WHERE "
			Else
				cSql += "FROM "+RetSqlName("BJ4")+","+RetSqlName("BD6")+" WHERE "
			Endif
			
			cSQL += "BJ4_FILIAL = '"+xFilial("BJ4")+"' AND "
			cSQL += "BJ4_CODIGO = '"+cCdTbPd+cCodPro+"' AND "
			
			If cVldMatVid == "2"	// Utiliza matricua da vida.
				cSQL += "BA1_FILIAL = BD6_FILIAL AND "
				cSQL += "BA1_CODINT = BD6_OPEUSR AND "
				cSQL += "BA1_CODEMP = BD6_CODEMP AND "
				cSQL += "BA1_MATRIC = BD6_MATRIC AND "
				cSQL += "BA1_TIPREG = BD6_TIPREG AND "
				//cSQL += "BA1_DIGITO = BD6_DIGITO AND "
				cSQL += "BA1_MATVID = '"+aDadUsr[5]+"' AND "
				
			Else	// Utiliza verificação pela matricula do contrato.
				cSQL += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
				cSQL += "BD6_OPEUSR = '"+Subs(aDadUsr[2],atCodOpe[1],atCodOpe[2])+"' AND "
				cSQL += "BD6_CODEMP = '"+Subs(aDadUsr[2],atCodEmp[1],atCodEmp[2])+"' AND "
				cSQL += "BD6_MATRIC = '"+Subs(aDadUsr[2],atMatric[1],atMatric[2])+"' AND "
				cSQL += "BD6_TIPREG = '"+Subs(aDadUsr[2],atTipReg[1],atTipReg[2])+"' AND "
				cSQL += "BD6_DIGITO = '"+Subs(aDadUsr[2],atDigito[1],atDigito[2])+"' AND "
				
			Endif
			cSQL += "BD6_DATPRO > '"+dtos(dDatPro-GetNewPar("MV_PLLIMID",360))+"' AND "
			
			cSQL += "((BD6_FASE = '3' OR BD6_FASE = '4') "
			
			cSQL += "OR  (  BD6_CODPEG = '"+BD6->BD6_CODPEG+"'AND BD6_FASE = '1'))  AND " // VERIFICANDO ITEM NA MESMA GUIA
			If ExistBlock("PLPERSIT")
				cSQL += ExecBlock("PLPERSIT",.F.,.F.)
				cSQL += " AND  "
			Else
				cSQL += "( ( BD6_SITUAC = '1' ) OR ( BD6_SITUAC = '3' AND BD6_LIBERA = '1') )  AND BD6_STATUS <> '0' AND  "
			EndIf
			If FindFunction("PlReChvEst")
				aRetAux  := PlReChvEst("BD6",.T.,.F.,.T.,.F.)
				cSQL     += aRetAux[1]
			Endif
			cSQL += "BD6_FILIAL = BJ4_FILIAL AND "
			cSQL += "BD6_CODPAD = BJ4_CODPAD AND "//ainda nao estou tratando grupo/subgupo/item
			cSQL += "BD6_CODPRO = BJ4_CODPSA AND "
			cSQL += RetSqlName("BD6")+".D_E_L_E_T_ <> '*' AND "
			cSQL += RetSqlName("BJ4")+".D_E_L_E_T_ <> '*' "
			PLSQuery(cSQL,"PLSVLDPRI")
			While !PLSVLDPRI->(Eof())
				lExiste  := .T.
				lFlag    := .T.
				aadd(aProcInc,{cCdTbPd,;
					cCodPro,;
					PLSVLDPRI->BD6_CODPAD,;
					PLSVLDPRI->BD6_CODPRO,;
					"",;
					"",;
					PLSVLDPRI->(BD6_CODOPE+"."+BD6_CODLDP+"."+BD6_CODPEG+"."+BD6_NUMERO),;
					"",;
					"",;
					cSequen,;
					"",;
					"BJ4",;
					""})
				
				PLSVLDPRI->(DbSkip())
			Enddo
			PLSVLDPRI->(DbCloseArea())
			
			If !lFlag .and. cSentido = "2"   .and. !lExiste
				// Incompatibilidade no nivel de procedimento
				//TODO
				
				//ÚÄÄÄÄÄÄÄÄÄ¿
				//Inicio
				//BJ4 X BD6
				//ÀÄÄÄÄÄÄÄÄÄÙ
				cSQL := "SELECT BD6_CODPAD,BD6_CODPRO,BD6_DENREG,BD6_CODOPE,BD6_CODLDP,BD6_CODPEG,BD6_NUMERO "
				
				If cVldMatVid == "2"	// Utiliza matricua da vida.
					cSql += "FROM "+RetSqlName("BJ4")+","+RetSqlName("BD6")+","+RetSqlName("BA1")+" WHERE "
				Else
					cSql += "FROM "+RetSqlName("BJ4")+","+RetSqlName("BD6")+" WHERE "
				Endif
				cSQL += "BJ4_FILIAL = '"+xFilial("BJ4")+"' AND "
				cSQL += "BJ4_CODPAD = '"+cCdTbPd+"' AND "
				cSQL += "BJ4_CODPSA = '"+cCodPro+"' AND "
				
				If cVldMatVid == "2"	// Utiliza matricua da vida.
					cSQL += "BA1_FILIAL = BD6_FILIAL AND "
					cSQL += "BA1_CODINT = BD6_OPEUSR AND "
					cSQL += "BA1_CODEMP = BD6_CODEMP AND "
					cSQL += "BA1_MATRIC = BD6_MATRIC AND "
					cSQL += "BA1_TIPREG = BD6_TIPREG AND "
					cSQL += "BA1_MATVID = '"+aDadUsr[5]+"' AND "
					
				Else	// Utiliza verificação pela matricula do contrato.
					cSQL += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
					cSQL += "BD6_OPEUSR = '"+Subs(aDadUsr[2],atCodOpe[1],atCodOpe[2])+"' AND "
					cSQL += "BD6_CODEMP = '"+Subs(aDadUsr[2],atCodEmp[1],atCodEmp[2])+"' AND "
					cSQL += "BD6_MATRIC = '"+Subs(aDadUsr[2],atMatric[1],atMatric[2])+"' AND "
					cSQL += "BD6_TIPREG = '"+Subs(aDadUsr[2],atTipReg[1],atTipReg[2])+"' AND "
					cSQL += "BD6_DIGITO = '"+Subs(aDadUsr[2],atDigito[1],atDigito[2])+"' AND "
				Endif
				
				cSQL += "BD6_DATPRO > '"+dtos(dDatPro-GetNewPar("MV_PLLIMID",360))+"' AND "
				cSQL += "((BD6_FASE = '3' OR BD6_FASE = '4') "
				
				cSQL += "OR  (  BD6_CODPEG = '"+BD6->BD6_CODPEG+"'AND BD6_FASE = '1'))  AND " // VERIFICANDO ITEM NA MESMA GUIA
				If ExistBlock("PLPERSIT")
					cSQL += ExecBlock("PLPERSIT",.F.,.F.)
					cSQL += " AND  "
				Else
					cSQL += "( ( BD6_SITUAC = '1' ) OR ( BD6_SITUAC = '3' AND BD6_LIBERA = '1') )  AND BD6_STATUS <> '0' AND  "
				EndIf
				If FindFunction("PlReChvEst")
					aRetAux  := PlReChvEst("BD6",.T.,.F.,.T.,.F.)
					cSQL     += aRetAux[1]
				Endif
				cSQL += "BD6_FILIAL = BJ4_FILIAL AND "
				
				iF TcGetDb() $ "DB2*ORACLE"
					cSQL += "BD6_CODPAD || BD6_CODPRO = BJ4_CODIGO AND "
				Else
					cSQL += "BD6_CODPAD + BD6_CODPRO = BJ4_CODIGO AND "
				Endif
				cSQL += RetSqlName("BD6")+".D_E_L_E_T_ <> '*' AND "
				cSQL += RetSqlName("BJ4")+".D_E_L_E_T_ <> '*' "
				PLSQuery(cSQL,"PLSVLDPRI")
				While !PLSVLDPRI->(Eof())
					lExiste  := .T.
					lFlag    := .T.
					
					aadd(aProcInc,{cCdTbPd,;
						cCodPro,;
						PLSVLDPRI->BD6_CODPAD,;
						PLSVLDPRI->BD6_CODPRO,;
						"",;
						"",;
						PLSVLDPRI->(BD6_CODOPE+"."+BD6_CODLDP+"."+BD6_CODPEG+"."+BD6_NUMERO),;
						"",;
						"",;
						cSequen,;
						"",;
						"BJ4",;
						""})
					
					PLSVLDPRI->(DbSkip())
				Enddo
				PLSVLDPRI->(DbCloseArea())
			Endif
		Endif
		//FIM
		//BJ4 X BD6
		
		
		//Inicio
		//B26 X BD6
		If lTemB26
			// Nivel de procedimentos incompativeis da RDA.
			If PLSALIASEX("B26")
				If !lFlag   .and. !lExiste
					cCdTbPd   := cCodPad
					cCodPro   := cCodProc
					lFlag     := .F.
					
					// Incompatibilidade no nivel de procedimento da RDA.
					//TODO
					cSQL := "SELECT B26_QUANTI, B26_UNIDAD, B26_TPACAO, B26_VIGINI, B26_VIGFIN, BD6_DATPRO, BD6_CODPAD,BD6_CODPRO, "
					cSQL += "BD6_DENREG,BD6_CODOPE,BD6_CODLDP,BD6_CODPEG,BD6_NUMERO "
					
					If cVldMatVid == "2"	// Utiliza matricua da vida.
						cSql += " FROM "+RetSqlName("B26")+","+RetSqlName("BD6")+","+RetSqlName("BA1")+" WHERE "
						
					Else
						cSql += " FROM "+RetSqlName("B26")+","+RetSqlName("BD6")+" WHERE "
						
					Endif
					
					cSQL += "B26_FILIAL = '"+xFilial("B26")+"' AND "
					cSQL += "B26_CODRDA = '"+cCodRDA+"' AND "
					cSQL += "B26_AUXPAD = '"+cCdTbPd+"' AND "
					cSQL += "B26_AUXPSA = '"+cCodPro+"' AND "
					
					If cVldMatVid == "2"	// Utiliza matricua da vida.
						cSQL += "BA1_FILIAL = BD6_FILIAL AND "
						cSQL += "BA1_CODINT = BD6_OPEUSR AND "
						cSQL += "BA1_CODEMP = BD6_CODEMP AND "
						cSQL += "BA1_MATRIC = BD6_MATRIC AND "
						cSQL += "BA1_TIPREG = BD6_TIPREG AND "
						cSQL += "BA1_MATVID = '"+aDadUsr[5]+"' AND "
						
					Else	// Utiliza verificação pela matricula do contrato.
						cSQL += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
						cSQL += "BD6_OPEUSR = '"+Subs(aDadUsr[2],atCodOpe[1],atCodOpe[2])+"' AND "
						cSQL += "BD6_CODEMP = '"+Subs(aDadUsr[2],atCodEmp[1],atCodEmp[2])+"' AND "
						cSQL += "BD6_MATRIC = '"+Subs(aDadUsr[2],atMatric[1],atMatric[2])+"' AND "
						cSQL += "BD6_TIPREG = '"+Subs(aDadUsr[2],atTipReg[1],atTipReg[2])+"' AND "
						cSQL += "BD6_DIGITO = '"+Subs(aDadUsr[2],atDigito[1],atDigito[2])+"' AND "
						
					Endif
					
					cSQL += "(BD6_FASE = '3' OR BD6_FASE = '4') AND "
					If ExistBlock("PLPERSIT")
						cSQL += ExecBlock("PLPERSIT",.F.,.F.)
						cSQL += " AND  "
					Else
						cSQL += "( ( BD6_SITUAC = '1' ) OR ( BD6_SITUAC = '3' AND BD6_LIBERA = '1') )  AND BD6_STATUS <> '0' AND  "
					EndIf
					If FindFunction("PlReChvEst")
						aRetAux  := PlReChvEst("BD6",.T.,.F.,.T.,.F.)
						cSQL     += aRetAux[1]
					Endif
					cSQL += "BD6_FILIAL = B26_FILIAL AND "
					cSQL += "BD6_CODPAD = B26_CODPAD AND "//ainda nao estou tratando grupo/subgupo/item
					cSQL += "BD6_CODPRO = B26_CODPSA AND "
					cSQL += RetSqlName("BD6")+".D_E_L_E_T_ <> '*' AND "
					cSQL += RetSqlName("B26")+".D_E_L_E_T_ <> '*' "
					PLSQuery(cSQL,"PLSVLDPRI")
					
					While !PLSVLDPRI->(Eof())
						nDias 	:= PLSCalcDia(PLSVLDPRI->B26_QUANTI,PLSVLDPRI->B26_UNIDAD) // Calcula em dias
						
						If dTos(PLSVLDPRI->BD6_DATPRO) >= dtos(dDatPro-nDias) .and.;	// Analisa validade da regra.
							PLSINTVAL("B26","B26_VIGINI","B26_VIGFIN",dDatPro)	// Analisa Vigencia
							
							lExiste  := .T.
							lFlag    := .T.
							aadd(aProcInc,{cCdTbPd,;
								cCodPro,;
								PLSVLDPRI->BD6_CODPAD,;
								PLSVLDPRI->BD6_CODPRO,;
								"",;
								"",;
								PLSVLDPRI->(BD6_CODOPE+"."+BD6_CODLDP+"."+BD6_CODPEG+"."+BD6_NUMERO),;
								"",;
								"",;
								cSequen,;
								PLSVLDPRI->B26_TPACAO,;
								"B26",;
								""})
						Endif
						PLSVLDPRI->(DbSkip())
					Enddo
					PLSVLDPRI->(DbCloseArea())
					
					If !lFlag .and. cSentido = "2" .and. !lExiste
						// Incompatibilidade no nivel de procedimento
						//TODO
						cSQL := "SELECT B26_VIGINI,B26_VIGFIN,B26_QUANTI,B26_UNIDAD,B26_TPACAO,BD6_DATPRO,BD6_CODPAD,BD6_CODPRO, "
						cSql += "BD6_DENREG,BD6_CODOPE,BD6_CODLDP,BD6_CODPEG,BD6_NUMERO "
						
						If cVldMatVid == "2"	// Utiliza matricua da vida.
							cSql += " FROM "+RetSqlName("B26")+","+RetSqlName("BD6")+","+RetSqlName("BA1")+" WHERE "
							
						Else
							cSql += " FROM "+RetSqlName("B26")+","+RetSqlName("BD6")+" WHERE "
							
						Endif
						
						cSQL += "B26_FILIAL = '"+xFilial("B26")+"' AND "
						cSQL += "B26_CODRDA = '"+cCodRDA+"' AND "
						cSQL += "B26_CODPAD = '"+cCdTbPd+"' AND "
						cSQL += "B26_CODPSA = '"+cCodPro+"' AND "
						
						If cVldMatVid == "2"	// Utiliza matricua da vida.
							cSQL += "BA1_FILIAL = BD6_FILIAL AND "
							cSQL += "BA1_CODINT = BD6_OPEUSR AND "
							cSQL += "BA1_CODEMP = BD6_CODEMP AND "
							cSQL += "BA1_MATRIC = BD6_MATRIC AND "
							cSQL += "BA1_TIPREG = BD6_TIPREG AND "
							cSQL += "BA1_MATVID = '"+aDadUsr[5]+"' AND "
							
						Else	// Utiliza verificação pela matricula do contrato.
							cSQL += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
							cSQL += "BD6_OPEUSR = '"+Subs(aDadUsr[2],atCodOpe[1],atCodOpe[2])+"' AND "
							cSQL += "BD6_CODEMP = '"+Subs(aDadUsr[2],atCodEmp[1],atCodEmp[2])+"' AND "
							cSQL += "BD6_MATRIC = '"+Subs(aDadUsr[2],atMatric[1],atMatric[2])+"' AND "
							cSQL += "BD6_TIPREG = '"+Subs(aDadUsr[2],atTipReg[1],atTipReg[2])+"' AND "
							cSQL += "BD6_DIGITO = '"+Subs(aDadUsr[2],atDigito[1],atDigito[2])+"' AND "
							
						Endif
						
						cSQL += "((BD6_FASE = '3' OR BD6_FASE = '4') "
						cSQL += "OR  (  BD6_CODPEG = '"+BD6->BD6_CODPEG+"'AND BD6_FASE = '1'))  AND " // VERIFICANDO ITEM NA MESMA GUIA
						If ExistBlock("PLPERSIT")
							cSQL += ExecBlock("PLPERSIT",.F.,.F.)
							cSQL += " AND  "
						Else
							cSQL += "( ( BD6_SITUAC = '1' ) OR ( BD6_SITUAC = '3' AND BD6_LIBERA = '1') )  AND BD6_STATUS <> '0' AND  "
						EndIf
						If FindFunction("PlReChvEst")
							aRetAux  := PlReChvEst("BD6",.T.,.F.,.T.,.F.)
							cSQL     += aRetAux[1]
						Endif
						cSQL += "BD6_FILIAL = B26_FILIAL AND "
						cSQL += "BD6_CODPAD = B26_AUXPAD AND "//ainda nao estou tratando grupo/subgupo/item
						cSQL += "BD6_CODPRO = B26_AUXPSA AND "
						cSQL += RetSqlName("BD6")+".D_E_L_E_T_ <> '*' AND "
						cSQL += RetSqlName("B26")+".D_E_L_E_T_ <> '*' "
						PLSQuery(cSQL,"PLSVLDPRI")
						
						While !PLSVLDPRI->(Eof())
							nDias 	:= PLSCalcDia(PLSVLDPRI->B26_QUANTI,PLSVLDPRI->B26_UNIDAD) // Calcula em dias
							
							If dTos(PLSVLDPRI->BD6_DATPRO) >= dtos(dDatPro-nDias) .and.;	// Analisa validade da regra.
								PLSINTVAL("B26","B26_VIGINI","B26_VIGFIN",dDatPro)	// Analisa Vigencia
								
								lExiste  := .T.
								lFlag    := .T.
								aadd(aProcInc,{cCdTbPd,;
									cCodPro,;
									PLSVLDPRI->BD6_CODPAD,;
									PLSVLDPRI->BD6_CODPRO,;
									"",;
									"",;
									PLSVLDPRI->(BD6_CODOPE+"."+BD6_CODLDP+"."+BD6_CODPEG+"."+BD6_NUMERO),;
									"",;
									"",;
									cSequen,;
									PLSVLDPRI->B26_TPACAO,;
									"B26",;
									""})
							Endif
							
							PLSVLDPRI->(DbSkip())
						Enddo
						PLSVLDPRI->(DbCloseArea())
					Endif
				Endif
			Endif
		Endif
	Endif
	// Incompatibilidade ODONTO
	// Especificos odontologico.
	If !lFlag .and. PLSALIASEXI("B05") .and. PLSALIASEXI("B08") .and. (IIF(Len(aDadUsr)>=1, aDadUsr[1], .F.)) .AND. !lExiste
		cCdTbPd   := cCodPad
		cCodPro   := cCodProc
		lFlag     := .F.
		// Incompatibilidade no nivel de procedimento
		BR8->(DbSetOrder(1))
		If BR8->(FieldPos("BR8_ODONTO")) > 0 .and. BR8->(MsSeek(xFilial("BR8")+cCdTbPd+cCodPro))  .and. BR8->BR8_ODONTO == '1'
			
			// Incompatibilidade no nivel de dente
			If !lFlag .and. !Empty(cDenReg) .and. !lExiste
				//OK - VALIDADO!
				cSQL := "SELECT BD6_CODRDA, BD6_DATPRO,BD6_CODPAD,BD6_CODPRO,BD6_DENREG,BD6_CODOPE,BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6_NUMIMP"
				
				If lFieldsB08
					cSQL += ", B08_QUANTI, B08_UNIDAD "
				Endif
				
				If lCposB08
					cSQL += ", B08_EXCETO, B08_PERIOD "
				Endif
				If B08->( FieldPos("B08_CONRDA") ) > 0
					cSQL += ", B08_CONRDA "
				Endif
				
				If cVldMatVid == "2"	// Utiliza matricua da vida.
					cSQL += " FROM "+RetSqlName("BD6")+","+RetSqlName("B08")+","+RetSqlName("BA1")+" WHERE "
					
				Else
					cSQL += " FROM "+RetSqlName("BD6")+","+RetSqlName("B08")+" WHERE "
					
				Endif
				cSQL += "B08_FILIAL = '"+xFilial("B08")+"' AND "
				cSQL += "B08_CODPAD = '"+cCdTbPd+"' AND "
				cSQL += "B08_CODPSA = '"+cCodPro+"' AND "
				cSQL += "B08_DENREG = '"+Alltrim(cDenReg)+"' AND "
				
				If cVldMatVid == "2"	// Utiliza matricua da vida.
					cSQL += "BA1_FILIAL = BD6_FILIAL AND "
					cSQL += "BA1_CODINT = BD6_OPEUSR AND "
					cSQL += "BA1_CODEMP = BD6_CODEMP AND "
					cSQL += "BA1_MATRIC = BD6_MATRIC AND "
					cSQL += "BA1_TIPREG = BD6_TIPREG AND "
					cSQL += "BA1_MATVID = '"+aDadUsr[5]+"' AND "
					
				Else	// Utiliza verificação pela matricula do contrato.
					cSQL += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
					cSQL += "BD6_OPEUSR = '"+Subs(aDadUsr[2],atCodOpe[1],atCodOpe[2])+"' AND "
					cSQL += "BD6_CODEMP = '"+Subs(aDadUsr[2],atCodEmp[1],atCodEmp[2])+"' AND "
					cSQL += "BD6_MATRIC = '"+Subs(aDadUsr[2],atMatric[1],atMatric[2])+"' AND "
					cSQL += "BD6_TIPREG = '"+Subs(aDadUsr[2],atTipReg[1],atTipReg[2])+"' AND "
					cSQL += "BD6_DIGITO = '"+Subs(aDadUsr[2],atDigito[1],atDigito[2])+"' AND "
					
				Endif
				
				cSQL += "( BD6_FASE = '3' OR BD6_FASE = '4') AND "
				If ExistBlock("PLPERSIT")
					cSQL += ExecBlock("PLPERSIT",.F.,.F.)
					cSQL += " AND  "
				Else
					cSQL += "( ( BD6_SITUAC = '1' ) OR ( BD6_SITUAC = '3' AND BD6_LIBERA = '1') )  AND BD6_STATUS <> '0' AND  "
				EndIf
				
				If FindFunction("PlReChvEst")
					aRetAux  := PlReChvEst("BD6",.T.,.F.,.T.,.F.)
					cSQL     += aRetAux[1]
				Endif
				
				cSQL += "BD6_FILIAL = B08_FILIAL AND "
				cSQL += "BD6_CODPAD = B08_CHVPAD AND "//ainda nao estou tratando grupo/subgupo/item
				cSQL += "BD6_CODPRO = B08_CHVPSA AND "
				cSQL += "BD6_DENREG = B08_CHVREG AND "
				cSQL += RetSqlName("BD6")+".D_E_L_E_T_ <> '*' AND "
				cSQL += RetSqlName("B08")+".D_E_L_E_T_ <> '*' "
				cSQL += "ORDER BY BD6_DATPRO "
				PLSQuery(cSQL,"PLSVLDPRI")
				If !lFieldsB08 .And. !lCposB08 .And. B08->( FieldPos("B08_CONRDA") ) > 0
					While !PLSVLDPRI->(Eof()) .And. !lCri
						lExiste	:= .T.
						lFlag		:= .T.
						lCri		:= .T.
						
						aadd(aProcInc,{	cCdTbPd,;
							cCodPro,;
							PLSVLDPRI->BD6_CODPAD,;
							PLSVLDPRI->BD6_CODPRO,;
							PLSVLDPRI->BD6_DENREG,;
							cDenReg,;
							PLSVLDPRI->(BD6_CODOPE+"."+BD6_CODLDP+"."+BD6_CODPEG+"."+BD6_NUMERO),;
							"",;
							"",;
							cSequen,;
							"",;
							"B08",;
							PLSVLDPRI->BD6_NUMIMP})
					EndDo
				EndIf
				
				While !PLSVLDPRI->(Eof()) .And. lFieldsB08 .And. lCposB08
					If PLSVLDPRI->B08_EXCETO > 0 .And. !Empty(PLSVLDPRI->B08_PERIOD)
						dCalcDt := CProcInc(PLSVLDPRI->BD6_DATPRO,PLSVLDPRI->B08_QUANTI,PLSVLDPRI->B08_UNIDAD,PLSVLDPRI->B08_EXCETO,PLSVLDPRI->B08_PERIOD)
						aadd(aRangeDt,{PLSVLDPRI->BD6_DATPRO,dCalcDt})
					Else
						Exit
					EndIf
					
					PLSVLDPRI->(DbSkip())
				Enddo
				
				PLSVLDPRI->(dbGoTop())
				While !PLSVLDPRI->(Eof()) .And. !lCri
					If B08->(FieldPos("B08_CONRDA")) == 0 .Or. PLSVLDPRI->B08_CONRDA <> '1' .Or. (PLSVLDPRI->B08_CONRDA == '1' .and. PLSVLDPRI->BD6_CODRDA == cCodRda)
						If lFieldsB08 .And. lCposB08
							If 	Len(aRangeDt) > 0 .And. PLSVLDPRI->B08_QUANTI <> 0 .And. !Empty(PLSVLDPRI->B08_UNIDAD) .And.;
									PLSVLDPRI->B08_EXCETO <> 0 .And. !Empty(PLSVLDPRI->B08_PERIOD)
								
								For nD := 1 To Len(aRangeDt)
									If lCri
										Exit
									ElseIf(dTos(dDataBase) >= dTos(aRangeDt[nD][1]) .And. dTos(dDataBase) <= dTos(aRangeDt[nD][2]))
										lCri := .T.
									EndIf
								Next nD
								
								If  lCri
									lExiste  := .T.
									lFlag	 := .T.
									aadd(aProcInc,{	cCdTbPd,;
										cCodPro,;
										PLSVLDPRI->BD6_CODPAD,;
										PLSVLDPRI->BD6_CODPRO,;
										PLSVLDPRI->BD6_DENREG,;
										cDenReg,;
										PLSVLDPRI->(BD6_CODOPE+"."+BD6_CODLDP+"."+BD6_CODPEG+"."+BD6_NUMERO),;
										"",;
										"",;
										cSequen,;
										"",;
										"B08",;
										PLSVLDPRI->BD6_NUMIMP})
								Endif
							Else
								lExiste  := .T.
								lFlag	 := .T.
								aadd(aProcInc,{	cCdTbPd,;
									cCodPro,;
									PLSVLDPRI->BD6_CODPAD,;
									PLSVLDPRI->BD6_CODPRO,;
									PLSVLDPRI->BD6_DENREG,;
									cDenReg,;
									PLSVLDPRI->(BD6_CODOPE+"."+BD6_CODLDP+"."+BD6_CODPEG+"."+BD6_NUMERO),;
									"",;
									"",;
									cSequen,;
									"",;
									"B08",;
									PLSVLDPRI->BD6_NUMIMP})
								Exit
							Endif
						Endif
						
						If Len(aRangeDt) == 0
							nDias 	:= Iif (lFieldsB08, PLSCalcDia(PLSVLDPRI->B08_QUANTI,PLSVLDPRI->B08_UNIDAD), 0) 	// Calcula em dias
							
							If lFieldsB08 .And. nDias > 0 .And. (dTos(PLSVLDPRI->BD6_DATPRO) >= dtos(dDatPro-nDias))	// Analisa validade da regra.
								lExiste  := .T.
								lFlag	 := .T.
								aadd(aProcInc,{	cCdTbPd,;
									cCodPro,;
									PLSVLDPRI->BD6_CODPAD,;
									PLSVLDPRI->BD6_CODPRO,;
									PLSVLDPRI->BD6_DENREG,;
									cDenReg,;
									PLSVLDPRI->(BD6_CODOPE+"."+BD6_CODLDP+"."+BD6_CODPEG+"."+BD6_NUMERO),;
									"",;
									"",;
									cSequen,;
									"",;
									"B08",;
									PLSVLDPRI->BD6_NUMIMP})
								
							Endif
						Endif
					EndIf
					PLSVLDPRI->(DbSkip())
				Enddo
				PLSVLDPRI->(DbCloseArea())
			Endif
			
			// Inverte a posicao do procedimento...
			If !lFlag .and. !Empty(cDenReg) .and. cSentido <> "2" .and. !lExiste
				cSQL := "SELECT BD6_CODRDA, BD6_DATPRO, BD6_CODPAD,BD6_CODPRO,BD6_DENREG,BD6_CODOPE,BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6_NUMIMP"
				If lFieldsB08
					cSQL += ", B08_QUANTI, B08_UNIDAD"
				Endif
				
				If lCposB08
					cSQL += ", B08_EXCETO, B08_PERIOD "
				Endif
				If B08->( FieldPos("B08_CONRDA") ) > 0
					cSQL += ", B08_CONRDA "
				Endif
				
				If cVldMatVid == "2"	// Utiliza matricua da vida.
					cSQL += " FROM "+RetSqlName("BD6")+","+RetSqlName("B08")+","+RetSqlName("BA1")+" WHERE "
					
				Else
					cSQL += " FROM "+RetSqlName("BD6")+","+RetSqlName("B08")+" WHERE "
					
				Endif
				
				cSQL += "B08_FILIAL = '"+xFilial("B08")+"' AND "
				cSQL += "B08_CHVPAD = '"+cCdTbPd+"' AND "
				cSQL += "B08_CHVPSA = '"+cCodPro+"' AND "
				cSQL += "B08_CHVREG = '"+cDenReg+"' AND "
				
				If cVldMatVid == "2"	// Utiliza matricua da vida.
					cSQL += "BA1_FILIAL = BD6_FILIAL AND "
					cSQL += "BA1_CODINT = BD6_OPEUSR AND "
					cSQL += "BA1_CODEMP = BD6_CODEMP AND "
					cSQL += "BA1_MATRIC = BD6_MATRIC AND "
					cSQL += "BA1_TIPREG = BD6_TIPREG AND "
					cSQL += "BA1_MATVID = '"+aDadUsr[5]+"' AND "
					
				Else	// Utiliza verificação pela matricula do contrato.
					cSQL += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
					cSQL += "BD6_OPEUSR = '"+Subs(aDadUsr[2],atCodOpe[1],atCodOpe[2])+"' AND "
					cSQL += "BD6_CODEMP = '"+Subs(aDadUsr[2],atCodEmp[1],atCodEmp[2])+"' AND "
					cSQL += "BD6_MATRIC = '"+Subs(aDadUsr[2],atMatric[1],atMatric[2])+"' AND "
					cSQL += "BD6_TIPREG = '"+Subs(aDadUsr[2],atTipReg[1],atTipReg[2])+"' AND "
					cSQL += "BD6_DIGITO = '"+Subs(aDadUsr[2],atDigito[1],atDigito[2])+"' AND "
					
				Endif
				
				cSQL += "( BD6_FASE = '3' OR BD6_FASE = '4') AND "
				If ExistBlock("PLPERSIT")
					cSQL += ExecBlock("PLPERSIT",.F.,.F.)
					cSQL += " AND  "
				Else
					cSQL += "( ( BD6_SITUAC = '1' ) OR ( BD6_SITUAC = '3' AND BD6_LIBERA = '1') )  AND BD6_STATUS <> '0' AND  "
				EndIf
				
				If FindFunction("PlReChvEst")
					aRetAux  := PlReChvEst("BD6",.T.,.F.,.T.,.F.)
					cSQL     += aRetAux[1]
				Endif
				
				cSQL += "BD6_FILIAL = B08_FILIAL AND "
				cSQL += "BD6_CODPAD = B08_CODPAD AND "//ainda nao estou tratando grupo/subgupo/item
				cSQL += "BD6_CODPRO = B08_CODPSA AND "
				cSQL += "BD6_DENREG = CASE "
				cSQL += "WHEN B08_DENREG = '' THEN BD6_DENREG ELSE B08_DENREG END AND "
				cSQL += RetSqlName("BD6")+".D_E_L_E_T_ <> '*' AND "
				cSQL += RetSqlName("B08")+".D_E_L_E_T_ <> '*' "
				cSQL += "ORDER BY BD6_DATPRO "
				PLSQuery(cSQL,"PLSVLDPRI")
				
				While !PLSVLDPRI->(Eof()) .And. lFieldsB08 .And. lCposB08
					If PLSVLDPRI->B08_EXCETO > 0 .And. !Empty(PLSVLDPRI->B08_PERIOD)
						dCalcDt := CProcInc(PLSVLDPRI->BD6_DATPRO,PLSVLDPRI->B08_QUANTI,PLSVLDPRI->B08_UNIDAD,PLSVLDPRI->B08_EXCETO,PLSVLDPRI->B08_PERIOD)
						aadd(aRangeDt,{PLSVLDPRI->BD6_DATPRO,dCalcDt})
					Else
						Exit
					EndIf
					PLSVLDPRI->(DbSkip())
				Enddo
				
				PLSVLDPRI->(dbGoTop())
				While !PLSVLDPRI->(Eof()) .And. !lCri
					If lFieldsB08 .And. lCposB08
						If B08->(FieldPos("B08_CONRDA")) == 0 .or.;
								PLSVLDPRI->B08_CONRDA <> '1' .or. (PLSVLDPRI->B08_CONRDA == '1' .and. PLSVLDPRI->BD6_CODRDA == cCodRda)
							
							If Len(aRangeDt) > 0
								For nD := 1 To Len(aRangeDt)
									If lCri
										Exit
									ElseIf(dTos(dDataBase) >= dTos(aRangeDt[nD][1]) .And. dTos(dDataBase) <= dTos(aRangeDt[nD][2]))
										lCri := .T.
									EndIf
								Next nD
								
								If  lCri
									lExiste  := .T.
									lFlag	 := .T.
									aadd(aProcInc,{	cCdTbPd,;
										cCodPro,;
										PLSVLDPRI->BD6_CODPAD,;
										PLSVLDPRI->BD6_CODPRO,;
										PLSVLDPRI->BD6_DENREG,;
										cDenReg,;
										PLSVLDPRI->(BD6_CODOPE+"."+BD6_CODLDP+"."+BD6_CODPEG+"."+BD6_NUMERO),;
										"",;
										"",;
										cSequen,;
										"",;
										"B08",;
										PLSVLDPRI->BD6_NUMIMP})
								Endif
							Endif
						Endif
						
						If Len(aRangeDt) == 0
							nDias 	:= Iif (lFieldsB08, PLSCalcDia(PLSVLDPRI->B08_QUANTI,PLSVLDPRI->B08_UNIDAD), 0) 	// Calcula em dias
							
							
							If !lFieldsB08 .or. nDias == 0 .or. (dTos(PLSVLDPRI->BD6_DATPRO) >= dtos(dDatPro-nDias))	// Analisa validade da regra.
								lExiste  := .T.
								lFlag	 := .T.
								aadd(aProcInc,{	cCdTbPd,;
									cCodPro,;
									PLSVLDPRI->BD6_CODPAD,;
									PLSVLDPRI->BD6_CODPRO,;
									PLSVLDPRI->BD6_DENREG,;
									cDenReg,;
									PLSVLDPRI->(BD6_CODOPE+"."+BD6_CODLDP+"."+BD6_CODPEG+"."+BD6_NUMERO),;
									"",;
									"",;
									cSequen,;
									"",;
									"B08",;
									PLSVLDPRI->BD6_NUMIMP})
							Endif
						Endif
					Endif
					PLSVLDPRI->(DbSkip())
				Enddo
				PLSVLDPRI->(DbCloseArea())
			Endif
			
			// Incompatibilidade no nivel de face
			
			If PLSALIASEXI("B87") .and. !lExiste
				B05->(DbSetOrder(1))
				If 	!lFlag .and. !Empty(cFace) .and. !Empty(cDenReg) .and.;
						B05->(MsSeek(xFilial("B05")+cCdTbPd+cCodPro+cDenReg)) //.and. B05->B05_VERFAC == '1'
					
					cSQL := "SELECT BD6_CODRDA, BD6_DATPRO, BD6_CODPAD,BD6_CODPRO,BD6_DENREG,BD6_CODOPE,BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6_NUMIMP,BD6_FADENT"
					cSQL += ", B87_QUANTI, B87_UNIDAD, B87_CONRDA "
					
					If lCposB87
						cSQL += ", B87_EXCETO, B87_PERIOD "
					Endif
					If cVldMatVid == "2"	// Utiliza matricua da vida.
						cSQL += " FROM "+RetSqlName("BD6")+","+RetSqlName("B87")+","+RetSqlName("BA1")+" WHERE "
						
					Else
						cSQL += " FROM "+RetSqlName("BD6")+","+RetSqlName("B87")+" WHERE "
						
					Endif
					cSQL += "B87_FILIAL = '"+xFilial("B87")+"' AND "
					cSQL += "B87_CODPAD = '"+cCdTbPd+"' AND "
					cSQL += "B87_CODPSA = '"+cCodPro+"' AND "
					cSQL += "B87_DENREG = '"+cDenReg+"' AND "
					cSQL += "B87_FACINC = '"+cFace+"'   AND "
					
					If cVldMatVid == "2"	// Utiliza matricua da vida.
						cSQL += "BA1_FILIAL = BD6_FILIAL AND "
						cSQL += "BA1_CODINT = BD6_OPEUSR AND "
						cSQL += "BA1_CODEMP = BD6_CODEMP AND "
						cSQL += "BA1_MATRIC = BD6_MATRIC AND "
						cSQL += "BA1_TIPREG = BD6_TIPREG AND "
						cSQL += "BA1_MATVID = '"+aDadUsr[5]+"' AND "
						
					Else	// Utiliza verificação pela matricula do contrato.
						cSQL += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
						cSQL += "BD6_OPEUSR = '"+Subs(aDadUsr[2],atCodOpe[1],atCodOpe[2])+"' AND "
						cSQL += "BD6_CODEMP = '"+Subs(aDadUsr[2],atCodEmp[1],atCodEmp[2])+"' AND "
						cSQL += "BD6_MATRIC = '"+Subs(aDadUsr[2],atMatric[1],atMatric[2])+"' AND "
						cSQL += "BD6_TIPREG = '"+Subs(aDadUsr[2],atTipReg[1],atTipReg[2])+"' AND "
						cSQL += "BD6_DIGITO = '"+Subs(aDadUsr[2],atDigito[1],atDigito[2])+"' AND "
						
					Endif
					
					cSQL += "( BD6_FASE = '3' OR BD6_FASE = '4') AND "
					If ExistBlock("PLPERSIT")
						cSQL += ExecBlock("PLPERSIT",.F.,.F.)
						cSQL += " AND  "
					Else
						cSQL += "( ( BD6_SITUAC = '1' ) OR ( BD6_SITUAC = '3' AND BD6_LIBERA = '1') )  AND BD6_STATUS <> '0' AND  "
					EndIf
					
					If FindFunction("PlReChvEst")
						aRetAux  := PlReChvEst("BD6",.T.,.F.,.T.,.F.)
						cSQL     += aRetAux[1]
					Endif
					
					cSQL += "BD6_FILIAL = B87_FILIAL AND "
					cSQL += "BD6_CODPAD = B87_CHVPAD AND "//ainda nao estou tratando grupo/subgupo/item
					cSQL += "BD6_CODPRO = B87_CHVPSA AND "
					cSQL += "BD6_DENREG = B87_CHVREG AND "
					cSQL += "BD6_FADENT = B87_FACE AND "
					cSQL += RetSqlName("BD6")+".D_E_L_E_T_ <> '*' AND "
					cSQL += RetSqlName("B87")+".D_E_L_E_T_ <> '*' "
					cSQL += "ORDER BY BD6_DATPRO "
					PLSQuery(cSQL,"PLSVLDPRI")
					
					While !PLSVLDPRI->(Eof()) .And. lCposB87
						If PLSVLDPRI->B87_EXCETO > 0 .And. !Empty(PLSVLDPRI->B87_PERIOD)
							dCalcDt := CProcInc(PLSVLDPRI->BD6_DATPRO,PLSVLDPRI->B87_QUANTI,PLSVLDPRI->B87_UNIDAD,PLSVLDPRI->B87_EXCETO,PLSVLDPRI->B87_PERIOD)
							aadd(aRangeDt,{PLSVLDPRI->BD6_DATPRO,dCalcDt})
						Else
							Exit
						EndIf
						PLSVLDPRI->(DbSkip())
					Enddo
					
					PLSVLDPRI->(dbGoTop())
					While !PLSVLDPRI->(Eof()) .And. !lCri
						If PLSVLDPRI->B87_CONRDA <> '1' .or. (PLSVLDPRI->B87_CONRDA == '1' .and. PLSVLDPRI->BD6_CODRDA == cCodRda)
							If lCposB87
								If Len(aRangeDt) > 0
									For nD := 1 To Len(aRangeDt)
										If lCri
											Exit
										ElseIf(dTos(dDataBase) >= dTos(aRangeDt[nD][1]) .And. dTos(dDataBase) <= dTos(aRangeDt[nD][2]))
											lCri := .T.
										EndIf
									Next nD
									
									If  lCri
										lExiste  := .T.
										lFlag	 := .T.
										aadd(aProcInc,{cCdTbPd,;
											cCodPro,;
											PLSVLDPRI->BD6_CODPAD,;
											PLSVLDPRI->BD6_CODPRO,;
											PLSVLDPRI->BD6_DENREG,;
											cDenReg,;
											PLSVLDPRI->(BD6_CODOPE+"."+BD6_CODLDP+"."+BD6_CODPEG+"."+BD6_NUMERO),;
											cFace,;
											PLSVLDPRI->BD6_FADENT,;
											cSequen,;
											"",;
											"B87",;
											PLSVLDPRI->BD6_NUMIMP})
									Endif
								Endif
							Endif
							
							If Len(aRangeDt) == 0
								nDias 	:= PLSCalcDia(PLSVLDPRI->B87_QUANTI,PLSVLDPRI->B87_UNIDAD) 	// Calcula em dias
								
								
								If nDias == 0 .or. (dTos(PLSVLDPRI->BD6_DATPRO) >= dtos(dDatPro-nDias))	// Analisa validade da regra.
									lExiste  := .T.
									lFlag	 := .T.
									aadd(aProcInc,{cCdTbPd,;
										cCodPro,;
										PLSVLDPRI->BD6_CODPAD,;
										PLSVLDPRI->BD6_CODPRO,;
										PLSVLDPRI->BD6_DENREG,;
										cDenReg,;
										PLSVLDPRI->(BD6_CODOPE+"."+BD6_CODLDP+"."+BD6_CODPEG+"."+BD6_NUMERO),;
										cFace,;
										PLSVLDPRI->BD6_FADENT,;
										cSequen,;
										"",;
										"B87",;
										PLSVLDPRI->BD6_NUMIMP})
								Endif
							Endif
						Endif
						
						PLSVLDPRI->(DbSkip())
					Enddo
					PLSVLDPRI->(DbCloseArea())
					
					// Inverte a posicao do procedimento...
					If !lFlag .and. cSentido <> "2" .and. !lExiste
						
						cSQL := "SELECT BD6_CODRDA, BD6_DATPRO, BD6_CODPAD,BD6_CODPRO,BD6_DENREG,BD6_CODOPE,BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6_NUMIMP,BD6_FADENT"
						cSQL += ", B87_QUANTI, B87_UNIDAD, B87_CONRDA "
						
						If lCposB87
							cSQL += ", B87_EXCETO, B87_PERIOD "
						Endif
						If cVldMatVid == "2"	// Utiliza matricua da vida.
							cSQL += " FROM "+RetSqlName("BD6")+","+RetSqlName("B87")+","+RetSqlName("BA1")+" WHERE "
							
						Else
							cSQL += " FROM "+RetSqlName("BD6")+","+RetSqlName("B87")+" WHERE "
							
						Endif
						
						cSQL += "B87_FILIAL = '"+xFilial("B87")+"' AND "
						cSQL += "B87_CHVPAD = '"+cCdTbPd+"' AND "
						cSQL += "B87_CHVPSA = '"+cCodPro+"' AND "
						cSQL += "B87_CHVREG = '"+cDenReg+"' AND "
						cSQL += "B87_FACE   = '"+cFace+"'   AND "
						
						If cVldMatVid == "2"	// Utiliza matricua da vida.
							cSQL += "BA1_FILIAL = BD6_FILIAL AND "
							cSQL += "BA1_CODINT = BD6_OPEUSR AND "
							cSQL += "BA1_CODEMP = BD6_CODEMP AND "
							cSQL += "BA1_MATRIC = BD6_MATRIC AND "
							cSQL += "BA1_TIPREG = BD6_TIPREG AND "
							cSQL += "BA1_MATVID = '"+aDadUsr[5]+"' AND "
							
						Else	// Utiliza verificação pela matricula do contrato.
							cSQL += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
							cSQL += "BD6_OPEUSR = '"+Subs(aDadUsr[2],atCodOpe[1],atCodOpe[2])+"' AND "
							cSQL += "BD6_CODEMP = '"+Subs(aDadUsr[2],atCodEmp[1],atCodEmp[2])+"' AND "
							cSQL += "BD6_MATRIC = '"+Subs(aDadUsr[2],atMatric[1],atMatric[2])+"' AND "
							cSQL += "BD6_TIPREG = '"+Subs(aDadUsr[2],atTipReg[1],atTipReg[2])+"' AND "
							cSQL += "BD6_DIGITO = '"+Subs(aDadUsr[2],atDigito[1],atDigito[2])+"' AND "
							
						Endif
						
						cSQL += "( BD6_FASE = '3' OR BD6_FASE = '4') AND "
						If ExistBlock("PLPERSIT")
							cSQL += ExecBlock("PLPERSIT",.F.,.F.)
							cSQL += " AND  "
						Else
							cSQL += "( ( BD6_SITUAC = '1' ) OR ( BD6_SITUAC = '3' AND BD6_LIBERA = '1') )  AND BD6_STATUS <> '0' AND  "
						EndIf
						
						If FindFunction("PlReChvEst")
							aRetAux  := PlReChvEst("BD6",.T.,.F.,.T.,.F.)
							cSQL     += aRetAux[1]
						Endif
						
						cSQL += "BD6_FILIAL = B87_FILIAL AND "
						cSQL += "BD6_CODPAD = B87_CODPAD AND "//ainda nao estou tratando grupo/subgupo/item
						cSQL += "BD6_CODPRO = B87_CODPSA AND "
						cSQL += "BD6_DENREG = B87_DENREG AND "
						cSQL += "BD6_FADENT = B87_FACINC AND "
						cSQL += RetSqlName("BD6")+".D_E_L_E_T_ <> '*' AND "
						cSQL += RetSqlName("B87")+".D_E_L_E_T_ <> '*' "
						cSQL += "ORDER BY BD6_DATPRO "
						PLSQuery(cSQL,"PLSVLDPRI")
						
						While !PLSVLDPRI->(Eof()) .And. lCposB87
							If PLSVLDPRI->B87_EXCETO > 0 .And. !Empty(PLSVLDPRI->B87_PERIOD)
								dCalcDt := CProcInc(PLSVLDPRI->BD6_DATPRO,PLSVLDPRI->B87_QUANTI,PLSVLDPRI->B87_UNIDAD,PLSVLDPRI->B87_EXCETO,PLSVLDPRI->B87_PERIOD)
								aadd(aRangeDt,{PLSVLDPRI->BD6_DATPRO,dCalcDt})
							Else
								Exit
							EndIf
							PLSVLDPRI->(DbSkip())
						Enddo
						
						PLSVLDPRI->(dbGoTop())
						While !PLSVLDPRI->(Eof()) .and. !lCri
							If PLSVLDPRI->B87_CONRDA <> '1' .or. (PLSVLDPRI->B87_CONRDA == '1' .and. PLSVLDPRI->BD6_CODRDA == cCodRda)
								If lCposB87
									If Len(aRangeDt) > 0
										For nD := 1 To Len(aRangeDt)
											If lCri
												Exit
											ElseIf(dTos(dDataBase) >= dTos(aRangeDt[nD][1]) .And. dTos(dDataBase) <= dTos(aRangeDt[nD][2]))
												lCri := .T.
											EndIf
										Next nD
										
										If  lCri
											lExiste  := .T.
											lFlag	 := .T.
											aadd(aProcInc,{cCdTbPd,;
												cCodPro,;
												PLSVLDPRI->BD6_CODPAD,;
												PLSVLDPRI->BD6_CODPRO,;
												PLSVLDPRI->BD6_DENREG,;
												cDenReg,;
												PLSVLDPRI->(BD6_CODOPE+"."+BD6_CODLDP+"."+BD6_CODPEG+"."+BD6_NUMERO),;
												cFace,;
												PLSVLDPRI->BD6_FADENT,;
												cSequen,;
												"",;
												"B87",;
												PLSVLDPRI->BD6_NUMIMP})
										Endif
									Endif
								Endif
								
								If Len(aRangeDt) == 0
									nDias 	:= PLSCalcDia(PLSVLDPRI->B87_QUANTI,PLSVLDPRI->B87_UNIDAD) 	// Calcula em dias
									
									If nDias == 0 .or. (dTos(PLSVLDPRI->BD6_DATPRO) >= dtos(dDatPro-nDias))	// Analisa validade da regra.
										lExiste  := .T.
										lFlag	 := .T.
										aadd(aProcInc,{cCdTbPd,;
											cCodPro,;
											PLSVLDPRI->BD6_CODPAD,;
											PLSVLDPRI->BD6_CODPRO,;
											PLSVLDPRI->BD6_DENREG,;
											cDenReg,;
											PLSVLDPRI->(BD6_CODOPE+"."+BD6_CODLDP+"."+BD6_CODPEG+"."+BD6_NUMERO),;
											cFace,;
											PLSVLDPRI->BD6_FADENT,;
											cSequen,;
											"",;
											"B87",;
											PLSVLDPRI->BD6_NUMIMP})
									Endif
								Endif
							Endif
							PLSVLDPRI->(DbSkip())
						Enddo
						
						PLSVLDPRI->(DbCloseArea())
					Endif
				Endif
			Endif
		Endif
	Endif
	
	// vou procurar os procedimentos em uma mesma guia
	// la em cima eu procuro os procedimentos incompativeis no historico do
	// usuario (BD6)
	
	
	If !lExiste
		
		cCdTbPd   := cCodPad
		cCodPro   := cCodProc
		__aNiveis := PLSESPNIV(cCdTbPd)
		nNiveis   := (__aNiveis[1]+1)
		
		BR8->(DbSetOrder(1))
		If BR8->(FieldPos("BR8_ODONTO")) > 0 .and. BR8->(MsSeek(xFilial("BR8")+cCdTbPd+cCodPro))  .and. BR8->BR8_ODONTO == '1'
			If !Empty(cDenReg) .and. PLSALIASEXI("B05") .and. PLSALIASEXI("B08")
				For nInd := 1 To Len(aCodsProcs)
					
					_cSequen   := aCodsProcs[nInd,8]
					_cCdTbPd   := aCodsProcs[nInd,1]
					_cCodPro   := aCodsProcs[nInd,2]
					_cDenReg   := If(Len(aCodsProcs[nInd])>=6,aCodsProcs[nInd,6],"")
					_cFace     := If(Len(aCodsProcs[nInd])>=7,aCodsProcs[nInd,7],"")
					
					If cTissVer >= "3"
						//Faz o De-Para
						cCodProd := AllTrim(PLSVARVINC(_cCdTbPd,'BR8', _cCodPro))//PLSGETVINC("BTU_CDTERM", "BR8", .F., "", ::ProDad:CodPro )
						//cCdTabPd := _cCdTbPd//AllTrim(PLSVARVINC('87','BR4', _cCdTbPd))//PLSGETVINC("BTU_CDTERM", "BR4", .F., "", ::ProDad:CodPad )
						cCdTabPd := AllTrim(PLSVARVINC('87','BR4', _cCdTbPd))//Retornado a função para fazer o de x para corretamente.
						lFlag	   := .F.
					EndIf
					
					If _cSequen == cSequen
						Loop
					Endif
					
					//Ajusto as variaveis com o tamnho dos campos, prenchendo com espacos a direita, pois se nao tiver os espacos o seek falha
					nTamDenReg := tamsx3("B08_DENREG")[1]
					nTamCodPsa := tamsx3("B08_CODPSA")[1]
					cCodPro  := padr(cCodPro, nTamCodPsa)
					cDenReg  := padr(cDenReg, nTamDenReg)
					_cCodPro := padr(_cCodPro, nTamCodPsa)
					_cDenReg := padr(_cDenReg, nTamDenReg)
					cCodProd := padr(cCodProd, nTamCodPsa)
					
					For nFor := 1 To nNiveis
						
						If nFor == 1
							If cTissVer >= "3"   //Se tem tiss 3 tem que fazer a busca com o codigo do de-para 'cCodProd'
								cChave  := xFilial("B08")+cCdTbPd + cCodPro + cDenReg + cCdTabPd+ cCodProd+alltrim(str(nNiveis))+_cDenReg
								cChave2 := xFilial("B08")+cCdTbPd + cCodPro + cDenReg + cCdTabPd+ cCodProd+alltrim(str(nNiveis))+Space(nTamDenReg)//tem que ter o espaco senao o seek acha parte da chave
								cChave3 := xFilial("B08")+cCdTabPd+ cCodProd+ _cDenReg+ cCdTbPd + cCodPro +alltrim(str(nNiveis))+cDenReg
								cChave4 := xFilial("B08")+cCdTabPd+ cCodProd+ _cDenReg+ cCdTbPd + cCodPro +alltrim(str(nNiveis))+Space(nTamDenReg)//tem que ter o espaco senao o seek acha parte da chave
							Else
								cChave  := xFilial("B08")+cCdTbPd + cCodPro + cDenReg + _cCdTbPd+ _cCodPro+alltrim(str(nNiveis))+_cDenReg
								cChave2 := xFilial("B08")+cCdTbPd + cCodPro + cDenReg + _cCdTbPd+ _cCodPro+alltrim(str(nNiveis))+Space(nTamDenReg)//tem que ter o espaco senao o seek acha parte da chave
								cChave3 := xFilial("B08")+_cCdTbPd+ _cCodPro+ _cDenReg+ cCdTbPd + cCodPro +alltrim(str(nNiveis))+cDenReg
								cChave4 := xFilial("B08")+_cCdTbPd+ _cCodPro+ _cDenReg+ cCdTbPd + cCodPro +alltrim(str(nNiveis))+Space(nTamDenReg)//tem que ter o espaco senao o seek acha parte da chave
							EndIf
						Else
							cCodAux := Subs(_cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])
							cCodAux := cCodAux+Space(Len(B08->B08_CDNV01)-Len(cCodAux))
							cCodAux1 := Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])
							cCodAux1 := cCodAux+Space(Len(B08->B08_CDNV01)-Len(cCodAux))
							cChave  := xFilial("B08")+cCdTbPd +cCodPro +cDenReg +_cCdTbPd+cCodAux +__aNiveis[2,(nFor-1),3]+_cDenReg
							cChave2 := xFilial("B08")+cCdTbPd +cCodPro +cDenReg +_cCdTbPd+cCodAux +__aNiveis[2,(nFor-1),3]+Space(nTamDenReg)//tem que ter o espaco senao o seek acha parte da chave
							cChave3 := xFilial("B08")+_cCdTbPd+_cCodPro+_cDenReg+cCdTbPd +cCodAux1+__aNiveis[2,(nFor-1),3]+cDenReg
							cChave4 := xFilial("B08")+_cCdTbPd+_cCodPro+_cDenReg+cCdTbPd +cCodAux1+__aNiveis[2,(nFor-1),3]+Space(nTamDenReg)//tem que ter o espaco senao o seek acha parte da chave
						Endif
						
						B08->(DbSetOrder(nFor))
						If (B08->(MsSeek(cChave)) .or.;
								(B08->(MsSeek(cChave2)) .and. (Empty(B08->B08_DENREG) .or. alltrim(_cDenReg) == alltrim(cDenReg) ))) .or.;
								(B08->(MsSeek(cChave3)) .or.;
								(B08->(MsSeek(cChave4)) .and. (Empty(B08->B08_DENREG) .or. alltrim(_cDenReg) == alltrim(cDenReg) )))
							
							If lCposB08
								If B08->B08_EXCETO > 0 .And. !Empty(B08->B08_PERIOD) .And. B08->B08_QUANTI > 0 .And. !Empty(B08->B08_UNIDAD)
									lExiste  := .F.
								Else
									lExiste  := .T.
								EndIf
							Else
								lExiste  := .T.
							EndIf
							lFlag	 := .T.
							
							aadd(aProcInc,{cCdTbPd,;
								cCodPro,;
								_cCdTbPd,;
								_cCodPro,;
								_cDenReg,;
								cDenReg,;
								"",;
								"",;
								"",;
								cSequen,;
								"",;
								"B08",;
								""})
							
						Endif
					Next
					// Trata na face...
					If !lFlag .and.;
							alltrim(_cDenReg) == alltrim(cDenReg) .and.;
							!Empty(cFace) .and. !Empty(_cFace) // Trata cadastro de incompatibilidade generico.
						
						B10->(DbSetOrder(1))
						If (B10->(MsSeek(xFilial("B10")+cFace+_cFace))) .or. (B10->(MsSeek(xFilial("B10")+_cFace+cFace)))
							lExiste  := .T.
							aadd(aProcInc,{cCdTbPd,;
								cCodPro,;
								_cCdTbPd,;
								_cCodPro,;
								_cDenReg,;
								cDenReg,;
								"",;
								cFace,;
								_cFace,;
								cSequen,;
								"",;
								"B10",;
								""})
						Endif
					Endif
					
					If !lExiste .and. PLSALIASEXI("B87") //Se nao achou, trata o novo cadastro.
						cSQL := "SELECT * FROM "+RetSqlName("B87")+" WHERE "
						cSQL += "B87_FILIAL = '"+xFilial("B87")+"' AND "
						cSQL += "B87_CODPAD = '"+cCdTbPd+"' AND "
						cSQL += "B87_CODPSA = '"+cCodPro+"' AND "
						cSQL += "B87_DENREG = '"+cDenReg+"' AND "
						cSQL += "B87_FACINC = '"+cFace+"'   AND "
						cSQL += "B87_CHVPAD = '"+_cCdTbPd+"' AND "
						cSQL += "B87_CHVPSA = '"+_cCodPro+"' AND "
						cSQL += "B87_CHVREG = '"+_cDenReg+"' AND "
						cSQL += "B87_FACE   = '"+_cFace+"' AND "
						cSQL += RetSqlName("B87")+".D_E_L_E_T_ <> '*' "
						PLSQuery(cSQL,"PLSVLDPRI")
						
						If PLSVLDPRI->( Eof() )
							// Nao encontrou! Refaz a query invertendo a combinacao!
							PLSVLDPRI->( dbCloseArea() )
							
							cSQL := "SELECT * FROM "+RetSqlName("B87")+" WHERE "
							cSQL += "B87_FILIAL = '"+xFilial("B87")+"' AND "
							cSQL += "B87_CODPAD = '"+_cCdTbPd+"' AND "
							cSQL += "B87_CODPSA = '"+_cCodPro+"' AND "
							cSQL += "B87_DENREG = '"+_cDenReg+"' AND "
							cSQL += "B87_FACINC = '"+_cFace+"'   AND "
							
							cSQL += "B87_CHVPAD = '"+cCdTbPd+"' AND "
							cSQL += "B87_CHVPSA = '"+cCodPro+"' AND "
							cSQL += "B87_CHVREG = '"+cDenReg+"' AND "
							cSQL += "B87_FACE   = '"+cFace+"' AND "
							cSQL += RetSqlName("B87")+".D_E_L_E_T_ <> '*' "
							PLSQuery(cSQL,"PLSVLDPRI")
							
							If !PLSVLDPRI->( Eof() )
								If lCposB87
									If PLSVLDPRI->B87_EXCETO > 0 .And. !Empty(PLSVLDPRI->B87_PERIOD) .And.;
											PLSVLDPRI->B87_QUANTI > 0 .And. !Empty(PLSVLDPRI->B87_UNIDAD)
										lExiste := .F.
									Else
										lExiste := .T.
									Endif
								Else
									lExiste := .T.
								Endif
							Endif
							
						ElseIf lCposB87
							If PLSVLDPRI->B87_EXCETO > 0 .And. !Empty(PLSVLDPRI->B87_PERIOD) .And.;
									PLSVLDPRI->B87_QUANTI > 0 .And. !Empty(PLSVLDPRI->B87_UNIDAD)
								lExiste := .F.
							Else
								lExiste := .T.
							Endif
						Endif
						
						// Encerra area de trabalho.
						PLSVLDPRI->( dbCloseArea() )
						If lExiste
							aadd(aProcInc,{cCdTbPd,;
								cCodPro,;
								_cCdTbPd,;
								_cCodPro,;
								_cDenReg,;
								cDenReg,;
								"",;
								cFace,;
								_cFace,;
								cSequen,;
								"",;
								"B87",;
								""})
						Endif
					Endif
				Next
			Endif
		Endif
	Endif
	// FIM DA INCOMPATIBILIDADE DE ODONTO
	
	If !lExiste .And. lTemBJ4
		For nInd := 1 To Len(aCodsProcs)
			_cSequen := aCodsProcs[nInd,8]
			_cCdTbPd := aCodsProcs[nInd,1]
			_cCodPro := aCodsProcs[nInd,2]
			
			If _cSequen == cSequen
				Loop
			Endif
			
			For nFor := 1 To nNiveis
				
				cSQL := "SELECT BJ4_CODPAD,BJ4_CODPSA FROM "+cNameBJ4+" WHERE "
				cSQL += "BJ4_FILIAL = '"+cFilBJ4+"' AND "
				cSQL += "( BJ4_CODIGO = '"+_cCdTbPd+_cCodPro+"' AND "
				cSQL += "BJ4_CODPAD = '"+cCdTbPd+"' AND "
				If nFor == 1
					cSQL += "BJ4_CODPSA = '"+AllTrim(cCodPro)+"' "
				Else
					cSQL += "BJ4_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])+"' AND "
					cSQL += "BJ4_NIVEL = '"+__aNiveis[2,(nFor-1),3]+"' "
				Endif
				cSQL += " )"
				If cSentido = "2"
					cSQL += " OR ( BJ4_CODIGO = '"+cCdTbPd+cCodPro+"' AND "
					cSQL += "BJ4_CODPAD = '"+_cCdTbPd+"' AND "
					If nFor == 1
						cSQL += "BJ4_CODPSA = '"+AllTrim(_cCodPro)+"' "
					Else
						cSQL += "BJ4_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(_cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])+"' AND "
						cSQL += "BJ4_NIVEL = '"+__aNiveis[2,(nFor-1),3]+"' "
					Endif
					cSQL += " ) "
				Endif
				cSQL +=  "AND D_E_L_E_T_ <> '*'"
				PLSQuery(cSQL,"PLSVLDPRI")
				
				If ! PLSVLDPRI->(Eof())
					lExiste  := .T.
					aadd(aProcInc,{cCdTbPd,;
						cCodPro,;
						_cCdTbPd,;
						_cCodPro,;
						"",;
						"",;
						"",;
						"",;
						"",;
						cSequen,;
						"",;
						"BJ4",;
						""})
					
					PLSVLDPRI->(DbCloseArea())
					Eval(bRest)
					Exit
				Endif
				PLSVLDPRI->(DbCloseArea())
				Eval(bRest)
			Next
		Next
	Endif
	
	// Se existir, aplica a critica.
	If lExiste
		lRet := .F.
		BR8->(DbSetOrder(1))
		For nFor := 1 To Len(aProcInc)
			If nFor == 1
				// Criticas utilizadas pela regra de procedimentos incompativeis.
				If aProcInc[nFor][11] == "1"
					// Critica utilizada quando o proc. incompativel estiver cadastrado no B26 - Proc. Incom. da RDA e o tipo de ação for "Criticar"
					If PLSPOSGLO(PLSINTPAD(),__aCdCri177[1],__aCdCri177[2],cLOCALExec,,iIf(lWeb,"2",""))
						cCodCri := __aCdCri177[1]
					Endif
					
				Elseif aProcInc[nFor][11] == "2"
					// Critica utilizada quando o proc. incompativel estiver cadastrado no B26 - Proc. Incom. da RDA e o tipo de ação for "Auditar"
					If PLSPOSGLO(PLSINTPAD(),__aCdCri178[1],__aCdCri178[2],cLOCALExec,NIL,iIf(lWeb,"2",""),"1")
						cCodCri := __aCdCri178[1]
					Endif
					
				Elseif aProcInc[nFor][11] == "3"
					// Critica utilizada quando o proc. incompativel estiver cadastrado no B26 - Proc. Incom. da RDA e o tipo de ação for "Reduzir a UCO"
					// Para redução da UCO, o procedimento será enviado para a auditoria e la, as providencias para reduzir a UCO serão tomadas.
					If PLSPOSGLO(PLSINTPAD(),__aCdCri193[1],__aCdCri193[2],cLOCALExec,NIL,iIf(lWeb,"2",""),"1")
						cCodCri := __aCdCri193[1]
					Endif
					
				Else
					// Critica utilizada quando o procedimento incompativel estiver cadastrado no BJ4 - Cadastro de Proc. Incompativeis.
					If PLSPOSGLO(PLSINTPAD(),__aCdCri057[1],__aCdCri057[2],cLOCALExec,,iIf(lWeb,"2",""))
						cCodCri := __aCdCri057[1]
					Endif
					
				Endif
				
				If !Empty(cCodCri)
					If Ascan(aCodCri,{|x| x[1] == cCodCri}) = 0 // Tratamaneto para não repetir a mesmas criticas
						aadd(aCodCri,{cCodCri,PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,aProcInc[nFor][1],aProcInc[nFor][2],aProcInc[nFor][10]})
						BR8->(MsSeek(xFilial("BR8")+aProcInc[nFor,1]+aProcInc[nFor,2]))
						If Len(aProcInc[nFor])>=8 .and. !Empty(aProcInc[nFor][8])
							B09->(DbSetORder(1))
							B09->(MsSeek(xFilial("B09")+aProcInc[nFor][8]))
							aadd(aCodCri,{"",STR0109+alltrim(aProcInc[nFor,6])+") - Face ("+allTrim(aProcInc[nFor][8])+")",Alltrim(aProcInc[nFor,2])+"-"+AllTrim(BR8->BR8_DESCRI),"","",aProcInc[nFor,1],aProcInc[nFor,2],aProcInc[nFor][10]})
							
						ElseIf !Empty(aProcInc[nFor,6])
							aadd(aCodCri,{""   ,STR0110+allTrim(BR8->BR8_CODPSA)+STR0144+alltrim(aProcInc[nFor,6])+")",AllTrim(BR8->BR8_DESCRI),"","",aProcInc[nFor,1],aProcInc[nFor,2],aProcInc[nFor][10]})
						Else
							aadd(aCodCri,{""   ,STR0110+allTrim(BR8->BR8_CODPSA)+")",AllTrim(BR8->BR8_DESCRI),"","",aProcInc[nFor,1],aProcInc[nFor,2],aProcInc[nFor][10]})
						Endif
						
						BR8->(MsSeek(xFilial("BR8")+aProcInc[nFor,3]+aProcInc[nFor,4]))
						If Len(aProcInc[nFor])>=9 .and. !Empty(aProcInc[nFor][9])
							B09->(DbSetORder(1))
							B09->(MsSeek(xFilial("B09")+aProcInc[nFor][9]))
							aadd(aCodCri,{""   ,STR0111+allTrim(aProcInc[nFor,5])+") - Face ("+allTrim(aProcInc[nFor][9])+")",AllTrim(B09->B09_FACDES),"","",aProcInc[nFor,1],aProcInc[nFor,2],aProcInc[nFor][10]})
						ElseIf !Empty(aProcInc[nFor,5])
							aadd(aCodCri,{""   ,STR0112+allTrim(aProcInc[nFor,4])+STR0113+allTrim(aProcInc[nFor,5])+")",AllTrim(BR8->BR8_DESCRI),"","",aProcInc[nFor,1],aProcInc[nFor,2],aProcInc[nFor][10]})
						Else
							aadd(aCodCri,{""   ,STR0112+allTrim(aProcInc[nFor,4])+")",AllTrim(BR8->BR8_DESCRI),"","",aProcInc[nFor,1],aProcInc[nFor,2],aProcInc[nFor][10]})
						Endif
						
						If !Empty(aProcInc[nFor,7])
							aadd(aCodCri,{""   ,STR0114+allTrim(aProcInc[nFor,7])+")",allTrim(aProcInc[nFor,7]),"","",aProcInc[nFor,1],aProcInc[nFor,2],aProcInc[nFor][10]})
						Endif
						
						If Len(aProcInc[nFor]) > 11 .and. Empty(cAliasCrit)
							cAliasCrit := aProcInc[nFor][12]
						Endif
						
						If Len(aProcInc[nFor]) > 12 .and. !Empty(aProcInc[nFor][13])
							aadd(aCodCri,{""   ,"Numero do Impresso", aProcInc[nFor][13], "","",aProcInc[nFor,1],aProcInc[nFor,2]}) //"Numero do Impresso"
						Endif
						
						If Len(aProcInc[nFor]) > 12 .and. !Empty(aProcInc[nFor][13])
							aadd(aCodCri,{""   ,"", "", "","",aProcInc[nFor,1],aProcInc[nFor,2]}) //"Numero do Impresso"
						Endif
						
						// Alias e caminho da critica.
						PLSCOMPCRI(aCodCri,Iif(!Empty(cAliasCrit),cAliasCrit,"BJ4"))
					Endif
					
				Endif
			Endif
		Next
	Endif
	
	// Monta array de critica, se houver critica.
	//If Len(aCodCri) > 0.and. aCodCri[1][1] <> __aCdCri051[1]
	/*------------------------------------------------------------------
	Foi retirado o aCodCri[1][1] <> __aCdCri051[1], pois não fazia
	sentido a forma como foi colocado, pois o sistema só não entraria
	quando a primeira posição do array fosse a crítica 028
	mas o problema é que não entra quando a critica 025
	------------------------------------------------------------------*/
	If Len(aCodCri) > 0
		aRet := {.F.,aCodCri,IIF(EMPTY(cAliasCrit),cCritAux,cAliasCrit),cCodPad+cCodProc}
	Endif
	
	Eval(bRest)
	// verificar cid incompativel...
	If ! lExiste .And. ! Empty(cCid)
		cCdTbPd   := cCodPad
		cCodPro   := cCodProc
		__aNiveis := PLSESPNIV(cCdTbPd)
		nNiveis   := (__aNiveis[1]+1)
		
		BAA->(DbSetOrder(1))
		If BAA->(MsSeek(xFilial("BAA")+AllTrim(cCid)))
			For nFor := 1 To nNiveis
				
				cSQL := "SELECT BAA_CODPAD, BAA_CODPRO FROM "+cNameBAA+" WHERE "
				cSQL += "BAA_FILIAL = '"+cFilBAA+"' AND "
				cSQL += "BAA_CODDOE = '"+cCid+"' AND "
				
				cSQL += "BAA_CODPAD = '"+cCdTbPd+"' AND "
				If nFor == 1
					cSQL += "BAA_CODPRO = '"+AllTrim(cCodPro)+"' AND "
				Else
					cSQL += "BAA_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])+"' AND "
					cSQL += "BAA_NIVEL = '"+__aNiveis[2,(nFor-1),3]+"' AND "
				Endif
				
				cSQL +=  cNameBAA+".D_E_L_E_T_ = ''"
				
				PLSQuery(cSQL,"PLSVLDPRI")
				
				If ! PLSVLDPRI->(Eof())
					lExiste  := .T.
					aadd(aProcInc,{PLSVLDPRI->BAA_CODPAD,PLSVLDPRI->BAA_CODPRO})
					PLSVLDPRI->(DbCloseArea())
					Eval(bRest)
					Exit
				Endif
				PLSVLDPRI->(DbCloseArea())
				Eval(bRest)
			Next
		Endif
		
		If lExiste
			lRet := .F.
			PLSPOSGLO(PLSINTPAD(),__aCdCri058[1],__aCdCri058[2],cLOCALExec)
			If !PLSCHKExi(aCodCri,__aCdCri058[1]+cCodPro)
				aadd(aCodCri,{__aCdCri058[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro,cSequen})
				BR8->(DbSetOrder(1))
				BA9->(DbSetOrder(1))
				For nFor := 1 To Len(aProcInc)
					BR8->(MsSeek(xFilial("BR8")+aProcInc[nFor,1]+aProcInc[nFor,2]))
					aadd(aCodCri,{""   ,STR0048+allTrim(BR8->BR8_CODPSA)+" )",AllTrim(BR8->BR8_CODPSA)+" - "+AllTrim(BR8->BR8_DESCRI),"","",cCdTbPd,cCodPro,cSequen})    //"Procedimento ( "
					BA9->(MsSeek(xFilial("BA9")+cCid))
					aadd(aCodCri,{""   ,STR0050+allTrim(cCid)+" )",AllTrim(cCid)+" - "+AllTrim(BA9->BA9_DOENCA),"","",cCdTbPd,cCodPro,cSequen})    //"Incompativel com o CID ( "
				Next
				
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,"BA9")
			EndIf
			Eval(bRest)
			aRet := {.F.,aCodCri,"BA9",cCodPad+cCodProc}
		Endif
	Endif
	
	// Analisa a quantidade maxima de CH por guia...
	If ! lExiste
		cTratLim := IIF(Len(aDadUsr)>=15, aDadUsr[15],"")
		nLimCH   := IIF(Len(aDadUsr)>=16, aDadUsr[16],"")
		If cTratLim == "1"
			BA0->(DbSetOrder(1))
			If BA0->(MsSeek(xFilial("BA0")+aDadUsr[45]))
				cCodTab := BA0->BA0_CODTAB
				BA0->(DbGoTo(nRecBA0))
				BA0->(DbSetOrder(nOrdBA0))
			Endif
			
			nUSMensal := 0
			nQtdCH    := 0
			aRetAux := PLSXVLDCAL(dDatPro,PLSINTPAD(),.T.,"","",lRPC)
			If Len(aRetAux) >= 4
				cAno   := aRetAux[4]
				cMes   := aRetAux[5]
			Endif
			BFM->(DbSetOrder(1))
			If BFM->(DbSeek(xFilial("BFM")+cOpeMov+cAno+cMes))
				nUSMensal := BFM->BFM_VALRDA
			Endif
			
			cCdTbPd := cCodPad
			cCodPro := cCodProc
			If Len(aCodsProcs)	> 0 .and. nAux< Len(aCodsProcs)
				nQtd := aCodsProcs[nAux,3]
			EndIf
			
			If Empty(cProRel)
				aCompo  := PLSCOMEVE(cCodTab,cCdTbPd,cCodPro,PlsIntPad(),dDatPro)
			Else
				aCompo  := PLSCOMEVE(cCodTab,cCdTbPd,cProRel,PlsIntPad(),dDatPro)
			Endif
			
			nQtdCH2 := 0
			For nFor := 1 To Len(aCompo)
				If     AllTrim(aCompo[nFor,6]) $ "PLSRETCH"
					
					If Empty(aCompo[nFor,12]) // Nao e em porte medico (CBHPM)
						If Empty(cProRel)
							nQtdCH  += aCompo[nFor,3] * nQtd
						Else
							nQtdCH  += Round((aCompo[nFor,3]*nPrPrRl,2)/100,2) * nQtd
						Endif
					Else
						If Empty(cCodTab)
							cCodTab := aCompo[nFor,15]
						Endif
						
						BW4->(DbSetOrder(1))
						If BW4->(DbSeek(xFilial("BW4")+cOpeMov+cCodTab+aCompo[nFor,12]))
							If (BW4->( FieldPos("BW4_VIGINI") ) > 0 .And. BW4->( FieldPos("BW4_VIGFIN") ) > 0)
								
								While BW4->BW4_CODOPE == cOpeMov .And. BW4->BW4_CODTAB == cCodTab .And. BW4->BW4_PORTE == aCompo[nFor,12]
									
									If ( ( dtos(dDatPro) >= dtos(BW4->BW4_VIGINI) ) .And. ;
											( dtos(dDatPro) <= dtos(BW4->BW4_VIGFIN) .Or. Empty(BW4->BW4_VIGFIN) ) ) .Or. ;
											( !Empty(BW4->BW4_VIGINI) .And. !Empty(BW4->BW4_VIGFIN) )
										
										If PLSINTVAL("BW4",'BW4_VIGINI','BW4_VIGFIN',dDatPro)
											If nPrPrRl == 0
												nQtdCH  += Round(BW4->BW4_VLRREA/nUSMensal,2) * nQtd
											Else
												nQtdCH  += Round(((BW4->BW4_VLRREA/nUSMensal,2)*nPrPrRl)/100,2) * nQtd
											Endif
										Endif
									ElseIf  BW4->BW4_VIGINI == CTOD(" / / ") .And. BW4->BW4_VIGFIN == CTOD(" / / ")
										If nPrPrRl == 0
											nQtdCH  += Round(BW4->BW4_VLRREA/nUSMensal,2) * nQtd
										Else
											nQtdCH  += Round(((BW4->BW4_VLRREA/nUSMensal,2)*nPrPrRl)/100,2) * nQtd
										Endif
									Endif
									BW4->(dbSkip())
								EndDo
							Else
								If nPrPrRl == 0
									nQtdCH  += Round(BW4->BW4_VLRREA/nUSMensal,2) * nQtd
								Else
									nQtdCH  += Round(((BW4->BW4_VLRREA/nUSMensal,2)*nPrPrRl)/100,2) * nQtd
								Endif
							Endif
						Endif
					Endif
				ElseIf AllTrim(aCompo[nFor,6]) $ "PLSRETREA,PLSCALRCC"
					If Empty(cProRel)
						nQtdCH  += Round(aCompo[nFor,3]/nUSMensal,2) * nQtd
					Else
						nQtdCH  += Round(((aCompo[nFor,3]/nUSMensal,2)*nPrPrRl)/100,2) * nQtd
					Endif
				ElseIf AllTrim(aCompo[nFor,6]) $ "PLSRETPA"
					cSQL := "SELECT BKF_COEFIC "
					
					If  BKF->( FieldPos("BKF_VIGINI") ) > 0 .And. BKF->( FieldPos("BKF_VIGFIN") ) > 0
						cSQL += ", BKF_VIGINI, BKF_VIGFIN "
					Endif
					
					cSQL += " FROM " + RetSqlName("BKF") + " WHERE "
					cSQL += "    BKF_FILIAL = '" + xFilial("BKF") + "'"
					cSQL += "AND BKF_CODINT = '" + cOpeMov + "'"
					cSQL += "AND BKF_CODTAB = '" + aCompo[nFor,15] + "'"
					cSQL += "AND BKF_SEQPOR =  " + AllTrim(Str(aCompo[nFor,3]))
					cSQL += " AND " + RetSqlName("BKF") + ".D_E_L_E_T_ = ''"
					PLSQuery(cSQL,"PLSBKF")
					
					If !PLSBKF->(Eof())
						
						// Novo Tratamento de vigencia.
						If  BKF->( FieldPos("BKF_VIGINI") ) > 0 .And. BKF->( FieldPos("BKF_VIGFIN") ) > 0
							
							While !PLSBKF->(Eof())
								If PLSINTVAL("PLSBKF",'BKF_VIGINI','BKF_VIGFIN',dDatAnalise)
									nQtdCH += PLSBKF->BKF_COEFIC * nQtd
								Endif
								
								PLSBKF->( dbSkip() )
							Enddo
						Else
							nQtdCH += PLSBKF->BKF_COEFIC * nQtd
							
						Endif
					Else
						Conout(STR0138 + " " + aCompo[nFor,15] + " - " + cCodPro + " - " + STR0137)
					EndIf
					PLSBKF->(dbCloseArea())
				ElseIf AllTrim(aCompo[nFor,6]) $ "PLSRETCRR,PLSCALDP,PLSRETIN,PLSRETTCR,PLSRETUCO,PLSRETM2,PLSRETAUX"
					//Nao foi elaborado ainda uma forma de achar a quantidade de CH a partir dessas unidades
				Endif
			Next
			
			If nQtdCH > nLimCH
				lRet := .F.
				PLSPOSGLO(PLSINTPAD(),__aCdCri061[1],__aCdCri061[2],cLOCALExec)
				If !PLSCHKExi(aCodCri,__aCdCri061[1]+cCodPro)
					aadd(aCodCri,{__aCdCri061[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro,cSequen})
					aadd(aCodCri,{""   ,STR0051,STR(nLimCH),"","",cCdTbPd,cCodPro,cSequen})    //"Limite parametrizado no subcontrato"
					aadd(aCodCri,{""   ,STR0052,STR(nQtdCH),"","",cCdTbPd,cCodPro,cSequen})    //"Quantidade de CH na guia atual solicitada"
					aadd(aCodCri,{""   ,STR0053,STR(nQtdCH-nLimCH),"","",cCdTbPd,cCodPro,cSequen})    //"Limite ultrapassado"
					
					// Alias e caminho da critica.
					PLSCOMPCRI(aCodCri,"BQC")
				EndIf
				Eval(bRest)
				aRet := {.F.,aCodCri,"BQC",cCodPad+cCodProc}
			Endif
		ENdif
	Endif
	
	// Ponto de entrada apos checar regras de procedimentos incompativeis
	If lRet .and. ExistBlock("PLSPROIN")
		aRet := ExecBlock("PLSPROIN",.F.,.F.,{cCid,cLOCALExec,aCodsProcs,aDadUsr,dDatPro,cCodPad,cCodProc,cSequen})
		If  !aRet[1]
			aRet := {.F.,aRet[2],"1",cCodPad+cCodProc}
		Endif
	Endif
	
	
	Eval(bRest)
Return(aRet)

/*/{Protheus.doc} PLSVLDCSIP
Valida uma cobertura para um usuario para uso no SIP
@type function
@author tuliocesar
@since 17.06.04
@version 1.0
/*/
Function PLSVLDCSIP(cMatricUsr,dDataEve,cHoraEve,cCodPad,cCodPro,cCodPla,cVersao)
	LOCAL aRet
	LOCAL aDadUsr := PLSDADUSR(cMatricUsr,"1",.T.,dDataEve)
	LOCAL cCritica:= ""
	LOCAL lOK     := .F.
	LOCAL dDataEve1 := dDataEve
	LOCAL cHoraEve1 := cHoraEve
	LOCAL cCodPad1  := cCodPad
	LOCAL cCodPro1  := cCodPro
	LOCAL cCodOpe   := subs(cMatricUsr,1,4)
	LOCAL cMatric   := subs(cMatricUsr,5,13)
	LOCAL nRegBD6 := 0
	LOCAL cLOCALExec :=""
	// Veririca se o usuario e valido...
	If aDadUsr[1]
		// Verifica se o procedimento tem direito...
		aRet  := PLSAUTPDIR(cCodOpe,cMatric,cCodPad1,cCodPro1,aDadUsr,dDataEve1,cHoraEve1,nRegBD6,nil,;
			.F.,nil,1,cLOCALExec,nil,nil,nil,nil,;
			cCodPla,cVersao,.T.,nil,nil,nil,nil,nil,nil,;
			nil,nil,nil)
		
		If aRet[1]
			lOK      := .T.
		Else
			//estamos colocando as criticas abaixo como as que nao vamos dar direito (olhar plsmccr.ch)
			//__aCdCri001 {"501","Usuario nao possui cobertura para este procedimento."}
			//__aCdCri055 {"026","Procedimento informado nao existe na tabela padrao."}
			//__aCdCri068 {"034","Procedimento invalido para lancamentos como eventos (analitico/sintetico)"}
			If aRet[2,1,1] $ __aCdCri001[1]+__aCdCri055[1]+__aCdCri068[1]
				cCritica := STR0054                 //"2-Usuario nao possui cobertura para o procedimento informado"
			Else
				lOK      := .T.
			Endif
		Endif
	Else
		cCritica := STR0055 //"1-Usuario invalido"
	Endif
Return({lOK,cCritica})

/*/{Protheus.doc} PLSTratSol
@type function
@author tuliocesar
@since 27.04.05
@version 1.0
/*/
Function PLSTratSol(cOpeSol,cCdTbPd,cCodPro,aDadRDA,aDadUsr,cLOCALExec,cCodLoc,lTratSolic,aRet,cCodPRFSol,lTratRDA,dData,cCodEsp,cTipoProc,cEspSol)
	LOCAL lRegraSol   := ( BR8->(FieldPos("BR8_TRRGSL")) == 0 ) .Or. (  BR8->(FieldPos("BR8_TRRGSL")) > 0 .and. BR8->BR8_TRRGSL $ ", 1" )
	LOCAL lAutorizado := aRet[1]
	LOCAL lCheck	  := .T.
	LOCAL cTipo		  := "2"
	LOCAL cTipPreRDA  := If( lTratRDA, Iif(Len(aDadRda)>27,aDadRda[27],""), "")
	LOCAL nRecBAU     := BAU->( Recno() )
	LOCAL nOrdBAU     := BAU->( IndexOrd() )
	LOCAL aLocais     := {}
	LOCAL aSlvCri	  := aClone(aCodCri)
	LOCAL aRetAux	  := {}
	LOCAL cOpeRDA 	  := ""
	LOCAL aOldRet     := aClone(aRet)
	Local lGo		  := .F.
	Local lPLEXSL	  := (getNewPar("MV_PLEXSL", .F.))
	Local aBkpCdCri	  := aclone(aCodCri)
	
	DEFAULT dData     := dDataBase
	DEFAULT cCodEsp	  := ""
	DEFAULT cTipoProc := ""
	DEFAULT cEspSol	  := ""
	
	// Nao trata se for ope
	If cTipPreRDA == GetNewPar("MV_PLSTPIN","OPE")
		lRegraExe := .F.
	Endif
	
	// Regra
	If lRegraSol .And. lTratSolic .And. !Empty(cCodPRFSol) .And. lTratRDA
		
		// Rda do Profissional
		If !lPLEXSL
			BAU->( DbSetOrder(5) )//BAU_FILIAL + BAU_CODBB0
			If BAU->( MsSeek(xFilial("BAU")+cCodPRFSol) )
				lGo := .T.
			EndIf
		else
			BAU->(DbSetOrder(1))
			IF BAU->(MsSeek(xFilial("BAU") + aDadRda[2]))
				lGo := .T.
			EndIf
		EndIf
		
		If lGo
		
			// Pegando os Locais de atendimentos da rda do solicitante
			aLocais := PLSLOCRDA(BAU->BAU_CODIGO,cOpeSol,cCodLoc)
			
			// Se Informada a Especialidade
			BBF->( DbSetOrder(1) )//BBF_FILIAL + BBF_CODIGO + BBF_CODINT + BBF_CDESP
			If PlsAliasExi("BQ1")
				BQ1->(DbSetOrder(1))
			Endif
			
			If !lPLEXSL .and. !empty(cEspSol) .and. PlsAliasExi("BQ1") .and. BQ1->(msSeek(xFilial("BQ1")+cCodPRFSol+cEspSol))
				
				If BBF->( MsSeek(xFilial("BBF")+BAU->BAU_CODIGO+cOpeSol+cEspSol) )
					
					If !(dData >= BBF->BBF_DATBLO) .Or. Empty(BBF->BBF_DATBLO)
						//se a RDA solicitante é diferente da RDA contratada, eu tenho que varrer todos os locais do solicitante
						If BAU->BAU_CODIGO <> aDadRda[2]
							aLocais := PLSLOCRDA(BAU->BAU_CODIGO,cOpeSol)//para solicitante com especilidade especifica eu tenho que considerar todos locais
						Endif
						
						PLSLOCESP(cOpeSol,BAU->BAU_CODIGO,cCdTbPd,cCodPro,aDadRDA,cTipo,aDadUsr,cLOCALExec,cEspSol,cCodLoc,lCheck,aLocais,dData,lAutorizado,@aRet,@aOldRet,,.t.)
						
					EndIf
				Else
					
					If ExistBlock("PLVLDSOL")
						aRet := ExecBlock("PLVLDSOL",.F.,.F.,{cTipoProc,cOpeSol,BAU->BAU_CODIGO,cCdTbPd,cCodPro,aDadRDA,cTipo,aDadUsr,cLOCALExec,cEspSol,cCodLoc,lCheck,aLocais,dData,lAutorizado,aRet,aOldRet})
					EndIf
					
				EndIf
				
			ElseIf !Empty(cCodEsp)
				
				If ExistBlock("PLVLDSOL")
					aRet := ExecBlock("PLVLDSOL",.F.,.F.,{cTipoProc,cOpeSol,BAU->BAU_CODIGO,cCdTbPd,cCodPro,aDadRDA,cTipo,aDadUsr,cLOCALExec,cCodEsp,cCodLoc,lCheck,aLocais,dData,lAutorizado,aRet,aOldRet})
				Else
					
					aRetAux  := aClone(aRet)
					aOldRet  := aClone(aRetAux)
					cOpeRDA  := aDadRDA[14]
					
					BAX->(DbSetORder(1)) //BAX_FILIAL+BAX_CODIGO+BAX_CODINT+BAX_CODLOC+BAX_CODESP+BAX_CODSUB
					If BAX->(DbSeek(xFilial("BAX")+BAU->BAU_CODIGO))
						
						while !BAX->(eof()) .and. BAU->BAU_CODIGO == BAX->BAX_CODIGO
							
							if (BAX->BAX_CODESP <> cCodEsp .and. !(GetNewPar("MV_PLSCTES","0") == "1") .Or. ( Empty(cCodPRFSol) .And. lTratSolic == "1" ))
								BAX->(DbSkip())
								loop
							endIf
							
							If ( !(dData >= BAX->BAX_DATBLO) .Or. Empty(BAX->BAX_DATBLO) )
								
								lNegado := !PLSLOCESP(cOpeRDA,BAU->BAU_CODIGO,cCdTbPd,cCodPro,{},cTipo,aDadUsr,cLocalExec,;
													  BAX->BAX_CODESP,BAX->BAX_CODLOC,lCheck,nil,dData,lAutorizado,@aRetAux,@aOldRet)
								
								//REGRA: SE EM AO MENOS UMA DAS ESPECIALIDADES DO SOLICITANTE EXISTIR POSSIBILIDADE DE EXECUCAO, PERMITO.
								If !lNegado
									aCodCri := aClone(aBkpCdCri)
									Exit
								Endif
								
							Endif
							
							BAX->(DbSkip())
						Enddo
					Endif
					
				Endif
				
			Else
				
				If BBF->( MsSeek(xFilial("BBF")+BAU->BAU_CODIGO) )
					// Verificando as especialidades da rda do profissional
					While ! BBF->( Eof() ) .And. BBF->(BBF_FILIAL+BBF_CODIGO) == xFilial("BBF")+BAU->BAU_CODIGO
						
						If !(dData >= BBF->BBF_DATBLO) .Or. Empty(BBF->BBF_DATBLO)
							
							If PLSLOCESP(cOpeSol,BAU->BAU_CODIGO,cCdTbPd,cCodPro,aDadRDA,cTipo,aDadUsr,cLOCALExec,BBF->BBF_CDESP,cCodLoc,lCheck,aLocais,dData,lAutorizado,@aRet,@aOldRet,,.t.)
								Exit
							EndIf
							
						EndIf
						
						BBF->( DbSkip() )
						
					Enddo
					
				EndIf
				
			EndIf
		EndIf
		BAU->(DbSetOrder(nOrdBAU))
		BAU->(DbGoTo(nRecBAU))
		
	EndIf
	
	//Ajuste para nao apagar o conteudo de criticas anteriores...
	If Len(aRetAux) == 0
		aRetAux:= aClone(aRet)
		If Len(aRetAux) == 0
			aRetAux := {.t.,{},"",""}
			aRet := aClone(aRetAux)
		Endif
	EndIf
	
	If !aRetAux[1]
		aRet := aClone(aRetAux)
	Else
		aCodCri := aClone(aSlvCri)
	Endif
	
	if Len(aRet) == 0
		aRet := {.t.,{},"",""}
	Endif
	
Return(aRet)

/*/{Protheus.doc} PLSTratExe
@type function
@author tuliocesar
@since 27.04.05
@version 1.0
/*/
Function PLSTratExe(cCdTbPd,cCodPro,lTratRDA,lTratUsr,lChkExec,cLocalExec,cCodPRFExe,;
		aRetPro,aDadRDA,aDadUsr,aRet,dData,cCodEspExe,cCodLocExe,cCodOpeExe,;
		cAliasCab,aBD7,cEspSol,cEspExe,cCritAux,lVldXml)
	LOCAL lAutorizado
	Local nfor
	LOCAL aRetMed	:= {}
	LOCAL aOldRet	:= {}
	LOCAL aSlvCri 	:= aClone(aCodCri)
	LOCAL nRecBAX
	LOCAL nOrdBAX
	LOCAL nRecBAU
	LOCAL nOrdBAU
	LOCAL nPos
	LOCAL cOpeRDA
	LOCAL cCodRDA
	LOCAL cCodLoc
	LOCAL cLOCAL
	LOCAL cCodEsp
	LOCAL cSubEsp
	LOCAL cTrtExe
	LOCAL cTipo			:= "1"
	LOCAL lCheck		:= .F.
	LOCAL lFlagAut      := .F.
	LOCAL lRegraExe   	:= .T.
	LOCAL lOk 			:= .F.
	LOCAL cTipPreRDA  	:= If(lTratRDA, Iif(Len(aDadRda)>27,aDadRda[27],"" ), "")
	LOCAL cFilLog  		:= "PLSTREXE.LOG"
	LOCAL lLogExe  		:= PLSLGEXE()
	LOCAL aRdaAux		:= {}
	LOCAL aProfPes		:= {}
	LOCAL lContinua		:= .T.
	LOCAL lEspecAtende	:= .T. // indica que na verredura das especialidades com o paramentro MV_PLSCTES ativado ele entrou um proceidmento em outra especialidade que pode atender
	LOCAL nPos007		:= 0
	LOCAL nPosCri		:= 0
	LOCAL aRetAux		:= {}
	LOCAL aEspBus 		:= {}
	LOCAL lEntrou 		:= .F.
	LOCAL xCodPrEx 		:= ''
	LOCAL xTpPf			:= ''
	LOCAL xCodUnd		:= ''
	LOCAL xTpAtd		:= ''
	LOCAL xCodEsEx 		:= ''
	LOCAL xCodLoEx 		:= ''
	LOCAL nK			:= 1
	LOCAL nH			:= 1
	LOCAL nInd 			:= 1
	LOCAL nOrBAX		:= 1
	LOCAL cSeekBAX		:= ''
	LOCAL cWhile		:= ''
	LOCAL i				:=0
	DEFAULT dData 	  	:= dDataBase
	DEFAULT aRetPro   	:= {}
	DEFAULT aRet      	:= {.T.,{}}
	DEFAULT cCodEspExe	:= ""//trata a especialidade do execuante
	DEFAULT cCodLocExe	:= ""//trata o local de atendimento do execuante
	DEFAULT cCodOpeExe	:= PLSINTPAD()//trata a operadora do execunate
	DEFAULT cAliasCab   := ""
	DEFAULT aBD7		:= {}
	DEFAULT cEspSol     := ''
	DEFAULT cEspExe		:= ''
	DEFAULT cCritAux	:= ""
	DEFAULT lVldXml		:= .F.
	
	// Novo conceito aBD7
	// Na TISS sao enviada participacoes distintas por membro de equipe, ou seja|
	// o PRESTADOR A fez o HM, o PRESTADOR B fez o AUX, o PRESTADOR C fez o PA
	// Isso so ocorre quando vem uma importacao XML, pois ate entao nao sabemos |
	// isso... sendo assim tudo que existe aqui continua valendo quando nao eh
	// informada a especialidade do SOLCIITANTE ou do EXECUNTANTE. Quando eh
	// informado isso e o EXECUTANTE ou o SOLICITANTE eh uma RDA da operadora
	// eu tenho que checar se aquele cara pode executar ou solicitar um evento
	// Os novos campos criados sao BE4_,BD5_,BD6_,BD7_ESPSOL e
	// BE4_,BD5_,BD6_,BD7_ESPEXE - daher
	//
	// Essas variaveis cEspSol e cEspExe devem ser alimentadas somente quando
	// nao existir o aBD7 - por exemplo na autorizacao SADT/Liberacao etc
	// Nao trata se for ope
	If BR8->(FieldPos("BR8_TRRGEX")) > 0
		If BR8->BR8_TRRGEX == "0"
			lRegraExe := .F.
		EndIf
	EndIf
	// Indices
	BBF->( DbSetOrder(1) ) //BBF_FILIAL + BBF_CODIGO + BBF_CODINT + BBF_CDESP
	BB8->( DbSetOrder(1) ) //BB8_FILIAL + BB8_CODIGO + BB8_CODINT + BB8_CODLOC + BB8_LOCAL
	// Checa regra
	If lTratRDA .And. lRegraExe
		
		cTrtExe := aDadRDA[24]
		cOpeRDA := aDadRDA[14]
		cCodRDA := aDadRDA[02]
		cSubEsp	:= aDadRda[21]
		cLOCAL	:= aDadRDA[13]
		cCodLoc	:= Iif( !Empty(cCodLocExe),cCodLocExe,aDadRDA[12] )
		cCodEsp := Iif( !Empty(cCodEspExe),cCodEspExe,aDadRDA[15] )
		// TratUsr
		If lTratUsr
			
			lAutorizado := If(Len(aRetPro)>=1,aRetPro[1],.F.)
			lNegado 	:= .f.
			// verifico a partir da especialidade da RDA
			If ( ! lChkExec ) .Or. ( Empty(cCodPRFExe) ) .Or. ( ! Empty(cCodPRFExe) .And. cTrtExe == "0" )
				// Novo tratamento de especialidade por BD7 - TISS  - Daher
				If PlsAliasExi("BQ1")
					//aqui eu trato o seguinte:
					//la no portal ou na tela de autorizaSADT, por exemplo, o aBD7 vem vazio, pois nem existe BD7 ainda
					//mas lá tem o campo de EXECUTANTE e tem o campo de ESPECIALIDADE do executante - campo novo
					//dai essa variavel vai trazer essa especialidade cEspExe
					If Len(aBD7) == 0 .and. !Empty(cEspExe) .and. !Empty(cCodPRFExe) .And. !lVldXml
						aadd(aBd7,{'HM'})											  													  //[1] - UNIDADE
						aadd(aBd7[Len(aBd7)],{cCodRDA	 	,aDadRDA[15] 	,aDadRDA[12]	,aDadRDA[8]	,'C'}) //[2] - CONTRATADO e ESPECIALIDADE e LOCAL e TIPO F/J e FLAG CONTRATADO
						aadd(aBd7[Len(aBd7)],{cCodPRFExe	,cEspExe	  	,''		   		,'F'		  	,'E'}) //[3] - EXECUTANTE e ESPECIALIDADE e LOCAL e TIPO F/J e FLAG EXECUTANTE
						aadd(aBd7[Len(aBd7)],{''	  	 		,''		  		,''		   		,'F'		  	,'S'}) //[4] - SOLICITANTE e ESPECIALIDADE e LOCAL  e TIPO F/J e FLAG SOLICITANTE
					ElseIf lVldXml .And. !Empty(cEspExe) .And. !Empty(cCodRDA)
						aadd(aBd7,{'HM'})											  //[1] - UNIDADE
						aadd(aBd7[Len(aBd7)],{cCodRDA	 	,cEspExe 	,aDadRDA[12]	,aDadRDA[8]	,'C'})	//[2] - SE FOR VLDXML TRATA COM A ESPECIALIDADE DO EXECUTANTE.
					Endif
					
					//aqui eu inicio o tratamento mesmo do prexecutante
					For nk:=1 to Len(aBD7)
						
						If Len(aBd7[nK]) >= 3 .Or. lVldXml
							
							For nH:=1 to Len(aBD7[nK])
								
								If valType(aBd7[nK][nH]) == 'C'
									xCodUnd	 := aBd7[nK][nH]
								ElseIf valType(aBd7[nK][nH]) == 'A'
									xCodPrEx := aBd7[nK][nH][1]
									xCodEsEx := aBd7[nK][nH][2]
									xCodLoEx := aBd7[nK][nH][3]
									xTpPf	 := aBd7[nK][nH][4]
									xTpAtd	 := aBd7[nK][nH][5]
									
									//Se o tratamento para executante estiver ligado, exibo no complemento da critica a especialidade do Executante.
									If cTrtExe == "1" .And. !lVldXml
										cEspCri := aBd7[nK][3][2]
									Else
										cEspCri := aBd7[nK][nH][2]
									EndIf
									
									If !Empty(xCodPrEx) .and. !Empty(xCodEsEx) .and. (aScan(aProfPes,{|x| x == xCodPrEx}) == 0) .and. xTpAtd $ "C,E"
										
										If ExistBlock("PLSESP01")
											lContinua :=  ExecBlock("PLSESP01" ,.F.,.F.,{cCdTbPd,cCodPro,aDadRDA,aDadUsr,BAX->BAX_CODESP,cCodLoc,dData})
										Endif
										
										If xTpPf == 'J'
											
											BAU->(DbSetOrder(1))
											BBF->(DbSetOrder(1))
											BQ1->(DbSetOrder(1))
											
											If (GetNewPar("MV_PLSCTES","0") == "1" .Or. ( Empty(cCodPRFExe) .And. cTrtExe == "1" )) .And. lContinua .And. !lVldXml
												lOk 		:= BAU->( MsSeek(xFilial("BAU")+xCodPrEx) ) .and. BBF->( MsSeek(xFilial("BBF")+BAU->BAU_CODIGO) )
												nOrBAX 		:= 1
												cSeekBAX	:= 'BAX->(MsSeek(xFilial("BAX")+BAU->BAU_CODIGO+PLSIntPad()))'
												cWhile		:= 'xFilial("BAX")+PLSIntPad()+BAU->BAU_CODIGO == BAX->(BAX_FILIAL+BAX_CODINT+BAX_CODIGO)'
											Else
												lOk 		:= BAU->( MsSeek(xFilial("BAU")+xCodPrEx) ) .and. BBF->( MsSeek(xFilial("BBF")+BAU->BAU_CODIGO+cOpeRda+xCodEsEx) )
												nOrBAX 		:= 3
												cSeekBAX	:= 'BAX->(MsSeek(xFilial("BAX")+BBF->BBF_CODESP+BAU->BAU_CODIGO))'
												cWhile		:= 'xFilial("BAX")+BBF->BBF_CODESP+BAU->BAU_CODIGO == BAX->(BAX_FILIAL+BAX_CODINT+BAX_CODESP+BAX_CODIGO)'
											Endif
											
										else
											If xTpAtd $ 'C'//no contratado eu pego o BD6_CODRDA entao eu tenho que dar o seek pelo BAU_CODIGO
												BAU->(DbSetOrder(1))
											Else
												BAU->(DbSetOrder(5))
											Endif
											
											BBF->(DbSetOrder(1))
											BQ1->(DbSetOrder(1))
											
											
											If ExistBlock("PLSESP01")
												lContinua :=  ExecBlock("PLSESP01" ,.F.,.F.,{cCdTbPd,cCodPro,aDadRDA,aDadUsr,BAX->BAX_CODESP,cCodLoc,dData})
											Endif
											
											If (GetNewPar("MV_PLSCTES","0") == "1" .Or. ( Empty(cCodPRFExe) .And. cTrtExe == "1" )) .And. lContinua .And. !lVldXml
												lOk 		:= BAU->( MsSeek(xFilial("BAU")+xCodPrEx) ) .and. BQ1->(MsSeek(xFilial("BQ1")+BAU->BAU_CODBB0)) .and. BBF->( MsSeek(xFilial("BBF")+BAU->BAU_CODIGO) )
												nOrBAX		:= 1
												cSeekBAX	:= 'BAX->(MsSeek(xFilial("BAX")+BAU->BAU_CODIGO+PLSIntPad()))'
												cWhile		:= 'xFilial("BAX")+PLSIntPad()+BAU->BAU_CODIGO == BAX->(BAX_FILIAL+BAX_CODINT+BAX_CODIGO)'
											Else
												lOk 		:= BAU->( MsSeek(xFilial("BAU")+xCodPrEx) ) .and. BQ1->(MsSeek(xFilial("BQ1")+BAU->BAU_CODBB0+xCodEsEx)) .and. BBF->( MsSeek(xFilial("BBF")+BAU->BAU_CODIGO+cOpeRda+xCodEsEx) )
												nOrBAX 		:= 3
												cSeekBAX	:= 'BAX->(MsSeek(xFilial("BAX")+BBF->BBF_CODESP+BAU->BAU_CODIGO))'
												cWhile		:= 'xFilial("BAX")+BBF->BBF_CODESP+BAU->BAU_CODIGO == BAX->(BAX_FILIAL+BAX_CODINT+BAX_CODESP+BAX_CODIGO)'
											Endif
											//se o profissional eh uma pessoa fisica eu somente valido a regra de execucao se a unidade a que se refere a compiscao
											//eh um honorario, por ex.: HM,PA,PPM.. se for um COP eu nao checo pois uma PF nao faz um Custo Operacional ou Filme
											If lOk
												lOk := alltrim(xCodUnd) $ PLSUnHM()
											Endif
										Endif
										
										If lOk
											
											aRetAux  := aClone(aRetMed)
											aOldRet  := aClone(aRetAux)
											
											BAX->(DbSetORder(nOrBAX))
											If &(cSeekBAX)
												While !BAX->(Eof()) .and. &(cWhile)
													
													If !Empty(xCodLoEx) .and. xCodLoEx <> BAX->BAX_CODLOC .And. !(GetNewPar("MV_PLSCTES","0") == "1" .Or. ( Empty(cCodPRFExe) .And. cTrtExe == "1" )) .And. !lVldXml
														BAX->(DbSkip())
														loop
													Endif
													
													If ( !(dData >= BAX->BAX_DATBLO) .Or. Empty(BAX->BAX_DATBLO) )
														
														lNegado := !PLSLOCESP(cOpeRda,BAU->BAU_CODIGO,cCdTbPd,cCodPro,{},cTipo,aDadUsr,cLOCALExec,;
																			  BAX->BAX_CODESP,BAX->BAX_CODLOC,lCheck,nil,dData,lAutorizado,@aRetAux,@aOldRet,NIL,NIL,NIL,lVldXML)
														
														If ExistBlock("PLSESP01")
															lContinua :=  ExecBlock("PLSESP01" ,.F.,.F.,{cCdTbPd,cCodPro,aDadRDA,aDadUsr,BAX->BAX_CODESP,cCodLoc,dData})
															
															If !lContinua
																Exit
															Endif
															
														Endif
														
														//A REGRA EH BEM CLARA SE EM PELO MENOS UMA ESPECIALIDADE O CARA PODE FAZER EU SAIO DA ROTINA
														If !lNegado
															exit
														Endif
													Endif
													BAX->(DbSkip())
												Enddo
											Endif
											
											lEntrou := .T.
											
											If !lNegado
												Exit
											Endif
											
										Endif
										
										aadd(aProfPes,xCodPrEx)
										
									Endif
								Endif
								//se foi negado e eu estou validando o contratado eu saio da rotina
								//na verdade se o contratado nao pode fazer, o sistema tem que criticar...
								//por exemplo se uma clinica(CONTRATADO) nao pode fazer um parto, e tiver um obstetra (EXECUTANTE)
								//la dentro o sistema tem que criticar
								//mesmo o obstetra estando autorizado a fazer o parto
								If lNegado .and. xTpAtd == 'C'
									exit
								Endif
							Next
							If !lNegado
								exit
							Endif
						Endif
					Next
				Endif
				
				If !lEntrou
					
					aadd(aEspBus,cCodEsp)
					
					aSlvCri := aClone(aCodCri)
					
					aRetRDA := PlsRetRDA(cOpeRda,cCodEsp,aDadRDA)
					aRetMed := PLSVLDESP(aDadUsr[27],aRetRDA[2][1],aRetRDA[2][2],aRetRDA[2][3],aDadUsr[25],cLOCALExec,cCdTbPd,cCodPro,BAQ->BAQ_CODESP,BAQ->BAQ_DESCRI,aRetRDA[1],.T.,.T.,aDadUsr[43]<>'99',nil,nil,aRetRDA)
					
					if aRetMed[1]
						
						aRetMed := PLSAUTPMDD(cOpeRDA,cCodRDA,cCdTbPd,cCodPro,aDadRDA,"1",aDadUsr,cLocalExec,cCodEsp,Subs(cCodLoc,1,3),.F.,nil,dData,,,,,,,,lVldXML)
						
						If ! aRetMed[1]
							cCritAux := aRetMed[3]
						else
							aRetAux  := aClone(aRetMed)
							aOldRet  := aClone(aRetAux)
						endIf
						
					endIf
					// "1" - Executando
					If ! aRetMed[1]
						// Caso nao autorize, procuro em todas as especialidades da rda e local...
						lFlagAut := .F.
						
						If GetNewPar("MV_PLSCTES","0") == "1" .Or. ( Empty(cCodPRFExe) .And. cTrtExe == "1" ) .And. !lVldXml
							
							
							
							lFlagAut := lAutorizado
							aRetAux  := aClone(aRetMed)
							aOldRet  := aClone(aRetAux)
							
							nRecBAX  := BAX->(Recno())
							nOrdBAX  := BAX->(IndexOrd())
							// Especialidades do local de atendimento
							If BAX->( MsSeek(xFilial("BAX")+cCodRda+cOpeRda+cCodLoc) )
								
								while ! BAX->(eof()) .and. BAX->(BAX_FILIAL+BAX_CODIGO+BAX_CODINT+BAX_CODLOC) == xFilial("BAX")+cCodRda+cOpeRda+cCodLoc
									
									if aScan(aEspBus,{|x| alltrim(x) == alltrim(BAX->BAX_CODESP)}) == 0 .And. ( !(dData >= BAX->BAX_DATBLO) .Or. Empty(BAX->BAX_DATBLO) )
										
										aadd(aEspBus,BAX->BAX_CODESP)
										
										if ExistBlock("PLSESP01")
											
											lContinua :=  ExecBlock("PLSESP01" ,.F.,.F.,{cCdTbPd,cCodPro,aDadRDA,aDadUsr,BAX->BAX_CODESP,cCodLoc,dData})
											
											if !lContinua
												Exit
											endIf
											
										endIf
										
										lFlagAut := .F.
										
										If PLSLOCESP(cOpeRda,cCodRDA,cCdTbPd,cCodPro,aDadRDA,cTipo,aDadUsr,cLOCALExec,BAX->BAX_CODESP,cCodLoc,lCheck,nil,dData,lAutorizado,@aRetAux,@aOldRet,@aRetMed,.T.,,lVldXML)
											// Atualiza a especialidade em memoria caso seja diferente Regra valida todas as especialidades
											if aDadRda[15] <> BAX->BAX_CODESP
												PLSPUTRDA(15,BAX->BAX_CODESP)
												PLSPUTRDA(17,BAQ->(posicione("BAQ",1,xFilial("BAQ")+cOpeRda+BAX->BAX_CODESP,"BAQ_DESCRI")))
											endIf
											
											aCodCri  := aClone(aSlvCri)
											
											lEspecAtende :=.T.
											aRetAux[1]   := len(aCodCri) == 0
											aRetAux[2]   := aClone(aCodCri)
											
											aRetRDA := PlsRetRDA(cOpeRda,BAQ->BAQ_CODESP,aDadRDA)
											aRetFun := PLSVLDESP(aDadUsr[27],aRetRDA[2][1],aRetRDA[2][2],aRetRDA[2][3],aDadUsr[25],cLOCALExec,cCdTbPd,cCodPro,BAQ->BAQ_CODESP,BAQ->BAQ_DESCRI,aRetRDA[1],.T.,.T.,aDadUsr[43]<>'99',nil,nil,aRetRDA)
											
											if PLSPOSGLO(PLSINTPAD(),__aCdCri022[1],__aCdCri022[2],cLOCALExec)
												
												if !aRetFun[1]
													
													for nInd := 1 To Len(aRetFun[2])
														AaDd(aCodCri,{aRetFun[2,nInd,1],aRetFun[2,nInd,2],aRetFun[2,nInd,3],aRetFun[2,nInd,4],aRetFun[2,nInd,5],cCdTbPd,cCodPro})
													next
													
													aRetAux[1]   := Len(aCodCri) == 0
													aRetAux[2]   := aClone(aCodCri)
												endIf
												
											endIf
											
											Exit
										Else
											//Tratamento para que no momomento de não achar na
											//especialidade o procedimento vai  acumulando as criticas até
											//achar, caso não achar ele exibe a critica.
											
											If PLSPOSGLO(PLSINTPAD(),__aCdCri021[1],__aCdCri021[2],cLOCALExec)
												If aScan(aRetMed[2],{|x| x[1] == __aCdCri021[1] })=0
													lEspecAtende:=.F. // Aqui definimos se sera exibo a critica 007
												Endif
											EndIf
										EndIf
									EndIf
									BAX->( DbSkip() )
								EndDo
							EndIf
							
							BAX->( DbGoTo(nRecBAX) )
							BAX->( DbSetOrder(nOrdBAX) )
							
							If !lEspecAtende
								If PLSPOSGLO(PLSINTPAD(),__aCdCri021[1],__aCdCri021[2],cLOCALExec)
									If aScan(aRetAux[2],{|x| x[1] == __aCdCri021[1] })=0
										AaDd(aCodCri,{__aCdCri021[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro,""})
										PLSCOMPCRI(aCodCri,"BAX")
										// Alimenta o caminho no log do XML.
										if Type("cNvCriXML") <> "U" .And. lVldXml
											Eval(__bErrXML,aCodCri)
										endif
									Endif
								EndIf
								
							Endif
							
							If lFlagAut
								aRetAux := aClone(aRetMed)
								aOldRet := aClone(aRetAux)
								//caso o parametro para checar todas especialidades estej ativo eu preciso checar se o prestador pode atender
								//naquela especialidade uma determianda idade
								If GetNewPar("MV_PLSCTES","0") == "1" .And. !lVldXml
									
									aRetRDA := PlsRetRDA(cOpeRda,cCodEsp,aDadRDA)
									
									aRetFun := PLSVLDESP(aDadUsr[27],aRetRDA[2][1],aRetRDA[2][2],aRetRDA[2][3],aDadUsr[25],cLOCALExec,cCdTbPd,cCodPro,cCodEsp,BAQ->BAQ_CODESP,aRetRDA[1],.T.,.T.,aDadUsr[43]<>'99',nil,nil,aRetRDA)
									
									If PLSPOSGLO(PLSINTPAD(),__aCdCri022[1],__aCdCri022[2],cLOCALExec)
										
										If ! aRetFun[1]
											
											For nInd := 1 To Len(aRetFun[2])
												AaDd(aCodCri,{aRetFun[2,nInd,1],aRetFun[2,nInd,2],aRetFun[2,nInd,3],aRetFun[2,nInd,4],aRetFun[2,nInd,5],cCdTbPd,cCodPro})
											Next
											
											aRetAux[1]   := Len(aCodCri) == 0
											aRetAux[2]   := aClone(aCodCri)
											
										Endif
									Endif
								Endif
							EndIf
							
						Else
							If lAutorizado
								aRetAux := aClone(aRetMed)
							ElseIf Len(aRetAux)>0
								aRetAux[1] := .F.
								
								For nFor:=1 To Len(aRetMed[2])
									nPos := Ascan(aRetAux[2],{|x| x[1] == aRetMed[2,nFor,1]})
									If nPos == 0
										AaDd(aRetAux[2],aRetMed[2,nFor])
									EndIf
								Next
							EndIf
						EndIf
					Endif
					
				EndIf
			Else
				nRecBAU := BAU->( Recno() )
				nOrdBAU := BAU->( IndexOrd() )
				aOldRet := aClone(aRetAux)
				lNegado := .F.
				// MDD
				If PlsAliasExi("BQ1")
					//aqui eu trato o seguinte:
					//la no portal ou na tela de autorizaSADT, por exemplo, o aBD7 vem vazio, pois nem existe BD7 ainda
					//mas lá tem o campo de EXECUTANTE e tem o campo de ESPECIALIDADE do executante - campo novo
					//dai essa variavel vai trazer essa especialidade cEspExe
					If Len(aBD7) == 0 .and. !Empty(cEspExe) .and. !Empty(cCodPRFExe)
						aadd(aBd7,{	'HM'})											  						//[1] - UNIDADE
						aadd(aBd7[Len(aBd7)],{cCodRDA	 ,aDadRDA[15] ,aDadRDA[12],aDadRDA[8]	,'C'})	 	//[4] - CONTRATADO  e ESPECIALIDADE e LOCAL e TIPO F/J e FLAG CONTRATADO
						aadd(aBd7[Len(aBd7)],{cCodPRFExe,cEspExe	  ,''		   ,'F'			,'E'})  	//[2] - EXECUTANTE  e ESPECIALIDADE e LOCAL  e TIPO F/J e FLAG EXECUTANTE
						aadd(aBd7[Len(aBd7)],{''	  	 ,''		  ,''		   ,'F',		,'S'}) 		//[3] - SOLICITANTE e ESPECIALIDADE e LOCAL e TIPO F/J e FLAG SOLICITANTE
					Endif
					
					//aqui eu inicio o tratamento mesmo do prexecutante
					For nk:=1 to Len(aBD7)
						
						If Len(aBd7[nK]) >= 3
							
							For nH:=1 to Len(aBD7[nK])
								
								If valType(aBd7[nK][nH]) == 'C'
									xCodUnd	 := aBd7[nK][nH]
								ElseIf valType(aBd7[nK][nH]) == 'A'
									
									xCodPrEx := aBd7[nK][nH][1]
									xCodEsEx := aBd7[nK][nH][2]
									xCodLoEx := aBd7[nK][nH][3]
									xTpPf	 := aBd7[nK][nH][4]
									xTpAtd	 := aBd7[nK][nH][5]
									
									//Se o tratamento para executante estiver ligado, exibo no complemento da critica a especialidade do Executante.
									If cTrtExe == "1" .And. !lVldXml
										cEspCri := aBd7[nK][3][2]
									Else
										cEspCri := aBd7[nK][nH][2]
									EndIf
									
									If !Empty(xCodPrEx) .and. !Empty(xCodEsEx) .and. (aScan(aProfPes,{|x| x == xCodPrEx}) == 0) .and. xTpAtd $ "C,E"
										
										If xTpPf == 'J'
											BAU->(DbSetOrder(1))
											BBF->(DbSetOrder(1))
											BQ1->(DbSetOrder(1))
											If GetNewPar("MV_PLSCTES","0") == "1" .Or. ( Empty(cCodPRFExe) .And. cTrtExe == "1" ) .And. !lVldXml
												lOk 		:= BAU->( MsSeek(xFilial("BAU")+xCodPrEx) ) .and. BBF->( MsSeek(xFilial("BBF")+BAU->BAU_CODIGO) )
												nOrBAX 		:= 1
												cSeekBAX	:= 'BAX->(MsSeek(xFilial("BAX")+BAU->BAU_CODIGO+PLSIntPad()))'
												cWhile		:= 'xFilial("BAX")+PLSIntPad()+BAU->BAU_CODIGO == BAX->(BAX_FILIAL+BAX_CODINT+BAX_CODIGO)'
											Else
												lOk 		:= BAU->( MsSeek(xFilial("BAU")+xCodPrEx) ) .and. BBF->( MsSeek(xFilial("BBF")+BAU->BAU_CODIGO+cOpeRda+xCodEsEx) )
												nOrBAX 		:= 3
												cSeekBAX	:= 'BAX->(MsSeek(xFilial("BAX")+BBF->BBF_CODESP+BAU->BAU_CODIGO))'
												cWhile		:= 'xFilial("BAX")+BBF->BBF_CODESP+BAU->BAU_CODIGO == BAX->(BAX_FILIAL+BAX_CODINT+BAX_CODESP+BAX_CODIGO)'
											Endif
										Else
											If xTpAtd $ 'C'//no contratado eu pego o BD6_CODRDA entao eu tenho que dar o seek pelo BAU_CODIGO
												BAU->(DbSetOrder(1))
											Else
												BAU->(DbSetOrder(5))
											Endif
											
											BBF->(DbSetOrder(1))
											BQ1->(DbSetOrder(1))
											
											If GetNewPar("MV_PLSCTES","0") == "1" .Or. ( Empty(cCodPRFExe) .And. cTrtExe == "1" ) .And. !lVldXml
												//se eh para checar todas especialidades eu nao
												//preciso checar a especialidade especifica na bq1
												lOk 		:= BAU->( MsSeek(xFilial("BAU")+xCodPrEx) ) .and. BQ1->(MsSeek(xFilial("BQ1")+BAU->BAU_CODBB0)) .and. BBF->( MsSeek(xFilial("BBF")+BAU->BAU_CODIGO) )
												nOrBAX		:= 1
												cSeekBAX	:= 'BAX->(MsSeek(xFilial("BAX")+BAU->BAU_CODIGO+PLSIntPad()))'
												cWhile		:= 'xFilial("BAX")+PLSIntPad()+BAU->BAU_CODIGO == BAX->(BAX_FILIAL+BAX_CODINT+BAX_CODIGO)'
											Else
												lOk 		:= BAU->( MsSeek(xFilial("BAU")+xCodPrEx) ) .and. BQ1->(MsSeek(xFilial("BQ1")+BAU->BAU_CODBB0+xCodEsEx)) .and. BBF->( MsSeek(xFilial("BBF")+BAU->BAU_CODIGO+cOpeRda+xCodEsEx) )
												nOrBAX 		:= 3
												cSeekBAX	:= 'BAX->(MsSeek(xFilial("BAX")+BBF->BBF_CODESP+BAU->BAU_CODIGO))'
												cWhile		:= 'xFilial("BAX")+BBF->BBF_CODESP+BAU->BAU_CODIGO == BAX->(BAX_FILIAL+BAX_CODINT+BAX_CODESP+BAX_CODIGO)'
											Endif
											
											//se o profissional eh uma pessoa fisica eu somente valido a regra de execucao se a unidade a que se refere a compiscao
											//eh um honorario, por ex.: HM,PA,PPM.. se for um COP eu nao checo pois uma PF nao faz um Custo Operacional ou Filme
											If lOk
												lOk := alltrim(xCodUnd) $ PLSUnHM()
											Endif
										Endif
										
										If lOk
											
											aRetAux  := aClone(aRetMed)
											aOldRet  := aClone(aRetAux)
											
											BAX->(DbSetORder(nOrBAX))
											
											If &(cSeekBAX)
												
												While !BAX->(Eof()) .and. &(cWhile)
													
													If !Empty(xCodLoEx) .and. xCodLoEx <> BAX->BAX_CODLOC .And. !(GetNewPar("MV_PLSCTES","0") == "1" .Or. ( Empty(cCodPRFExe) .And. cTrtExe == "1" ))
														BAX->(DbSkip())
														loop
													Endif
													
													If ( !(dData >= BAX->BAX_DATBLO) .Or. Empty(BAX->BAX_DATBLO) )
														
														lNegado := !PLSLOCESP(cOpeRda,BAU->BAU_CODIGO,cCdTbPd,cCodPro,{},cTipo,aDadUsr,cLOCALExec,BAX->BAX_CODESP,BAX->BAX_CODLOC,lCheck,nil,dData,lAutorizado,@aRetAux,@aOldRet,,,,lVldXML)
														
														//A REGRA EH BEM CLARA SE EM PELO MENOS UMA ESPECIALIDADE O CARA PODE FAZER EU SAIO DA ROTINA
														If !lNegado
															
															If len(aCodCri) > 0
																// Esse tramento se da quando apos terminar while na bax e estiver ainda com critica o sistema agrupa as critias QUE VEIO
																// antes de entrada mv_Plsctes com o acodcri depois que entro no plsCtes isso se da para os casos da critica 007/006
																
																aOldRet   := {.f.,{}}
																lAnterior := .f.
																
																For i := 1 to Len(aCodCri)
																
																	If !Empty(aCodCri[i,1])
																	
																		If !PLSCHKExi(aOldRet[2],aCodCri[i,1]+aCodCri[i,7]) .and. !aCodCri[i,1] $ "006|007" // Preciso retirar a 007 pois o plsctes esta ativado e no final preciso exibir as outras critias
																			lAnterior := .t.
																			aadd(aOldRet[2],aCodCri[i])
																		Else
																			lAnterior := .f.
																		Endif
																	Else
																		If lAnterior
																			aadd(aOldRet[2],aCodCri[i])
																		Endif
																	Endif
																Next i
																aCodCri		 := aClone(aOldRet[2])
															Endif
															
															exit
														Endif
													Endif
													BAX->(DbSkip())
												Enddo
											Endif
											lEntrou := .T.
											If !lNegado
												exit
											Endif
											
										Endif
										aadd(aProfPes,xCodPrEx)
									Endif
								Endif
								//se foi negado e eu estou validando o contratado eu saio da rotina
								//na verdade se o contrato nao pode fazer, o sistema tem que criticar...
								//por exemplo se uma clinica(CONTRATADO) nao pode fazer um parto, e tiver um obstetra (EXECUTANTE)
								//la dentro o sistema tem que criticar
								//mesmo o obstetra estando autorizado a fazer o parto
								If lNegado .and. xTpAtd == 'C'
									exit
								Endif
								
							Next
							
							If !lNegado
								exit
							Endif
						Endif
					Next
				Endif
				
				If !lEntrou
					
					aadd(aEspBus,cCodEsp)
					
					aSlvCri := aClone(aCodCri)
					
					aRetRDA := PlsRetRDA(cOpeRda,cCodEsp,aDadRDA)
					aRetMed := PLSVLDESP(aDadUsr[27],aRetRDA[2][1],aRetRDA[2][2],aRetRDA[2][3],aDadUsr[25],cLOCALExec,cCdTbPd,cCodPro,BAQ->BAQ_CODESP,BAQ->BAQ_DESCRI,aRetRDA[1],.T.,.T.,aDadUsr[43]<>'99',nil,nil,aRetRDA)
					
					if aRetMed[1]
						
						aRetMed := PLSAUTPMDD(cOpeRDA,cCodRDA,cCdTbPd,cCodPro,aDadRDA,"1",aDadUsr,cLocalExec,cCodEsp,Subs(cCodLoc,1,3),.F.,nil,dData,,,,,,,,lVldXML)
						
						If ! aRetMed[1]
							cCritAux := aRetMed[3]
						else
							aRetAux  := aClone(aRetMed)
							aOldRet  := aClone(aRetAux)
						endIf
						
					endIf
					// "1" - Executando
					If !aRetMed[1]
						// Caso nao autorize, procuro em todas as especialidades da rda e local...
						lFlagAut := .F.
						
						If GetNewPar("MV_PLSCTES","0") == "1" .Or. ( Empty(cCodPRFExe) .And. cTrtExe == "1" ) .And. !lVldXml
							
							
							
							lFlagAut := lAutorizado
							aRetAux  := aClone(aRetMed)
							aOldRet  := aClone(aRetAux)
							
							nRecBAX  := BAX->(Recno())
							nOrdBAX  := BAX->(IndexOrd())
							// Especialidades do local de atendimento
							If BAX->( MsSeek(xFilial("BAX")+cCodRda+cOpeRda+cCodLoc) )
								
								while ! BAX->(eof()) .and. BAX->(BAX_FILIAL+BAX_CODIGO+BAX_CODINT+BAX_CODLOC) == xFilial("BAX")+cCodRda+cOpeRda+cCodLoc
									
									if aScan(aEspBus,{|x| alltrim(x) == alltrim(BAX->BAX_CODESP)}) == 0 .And. ( !(dData >= BAX->BAX_DATBLO) .Or. Empty(BAX->BAX_DATBLO) )
										
										aadd(aEspBus,BAX->BAX_CODESP)
										
										if ExistBlock("PLSESP01")
											
											lContinua :=  ExecBlock("PLSESP01" ,.F.,.F.,{cCdTbPd,cCodPro,aDadRDA,aDadUsr,BAX->BAX_CODESP,cCodLoc,dData})
											
											if !lContinua
												Exit
											endIf
											
										endIf
										
										lFlagAut := .F.
										
										If PLSLOCESP(cOpeRda,cCodRDA,cCdTbPd,cCodPro,aDadRDA,cTipo,aDadUsr,cLOCALExec,BAX->BAX_CODESP,cCodLoc,lCheck,nil,dData,lAutorizado,@aRetAux,@aOldRet,@aRetMed,.T.,,lVldXML)
											// Atualiza a especialidade em memoria caso seja diferente Regra valida todas as especialidades
											if aDadRda[15] <> BAX->BAX_CODESP
												PLSPUTRDA(15,BAX->BAX_CODESP)
												PLSPUTRDA(17,BAQ->(posicione("BAQ",1,xFilial("BAQ")+cOpeRda+BAX->BAX_CODESP,"BAQ_DESCRI")))
											endIf
											
											aCodCri := aClone(aSlvCri)
											
											lEspecAtende := .T.
											aRetAux[1]   := len(aCodCri) == 0
											aRetAux[2]   := aClone(aCodCri)
											
											aRetRDA := PlsRetRDA(cOpeRda,BAQ->BAQ_CODESP,aDadRDA)
											aRetFun := PLSVLDESP(aDadUsr[27],aRetRDA[2][1],aRetRDA[2][2],aRetRDA[2][3],aDadUsr[25],cLOCALExec,cCdTbPd,cCodPro,BAQ->BAQ_CODESP,BAQ->BAQ_DESCRI,aRetRDA[1],.T.,.T.,aDadUsr[43]<>'99',nil,nil,aRetRDA)
											
											if PLSPOSGLO(PLSINTPAD(),__aCdCri022[1],__aCdCri022[2],cLOCALExec)
												
												if !aRetFun[1]
													
													for nInd := 1 To Len(aRetFun[2])
														AaDd(aCodCri,{aRetFun[2,nInd,1],aRetFun[2,nInd,2],aRetFun[2,nInd,3],aRetFun[2,nInd,4],aRetFun[2,nInd,5],cCdTbPd,cCodPro})
													next
													
													aRetAux[1]   := Len(aCodCri) == 0
													aRetAux[2]   := aClone(aCodCri)
												endIf
												
											endIf
											
											Exit
										Else
											//Tratamento para que no momomento de não achar na
											//especialidade o procedimento vai  acumulando as criticas até
											//achar, caso não achar ele exibe a critica.
											
											If PLSPOSGLO(PLSINTPAD(),__aCdCri021[1],__aCdCri021[2],cLOCALExec)
												If aScan(aRetMed[2],{|x| x[1] == __aCdCri021[1] })=0
													lEspecAtende := .F. // Aqui definimos se sera exibo a critica 007
												Endif
											EndIf
										EndIf
									EndIf
									BAX->( DbSkip() )
								EndDo
							EndIf
							
							BAX->( DbGoTo(nRecBAX) )
							BAX->( DbSetOrder(nOrdBAX) )
							
							If !lEspecAtende
								If PLSPOSGLO(PLSINTPAD(),__aCdCri021[1],__aCdCri021[2],cLOCALExec)
									If aScan(aRetAux[2],{|x| x[1] == __aCdCri021[1] })=0
										AaDd(aCodCri,{__aCdCri021[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro,""})
										PLSCOMPCRI(aCodCri,"BAX")
										// Alimenta o caminho no log do XML.
										if Type("cNvCriXML") <> "U" .And. lVldXml
											Eval(__bErrXML,aCodCri)
										endif
									Endif
								EndIf
								
							Endif
							
							If lFlagAut
								aRetAux := aClone(aRetMed)
								aOldRet := aClone(aRetAux)
								//caso o parametro para checar todas especialidades estej ativo eu preciso checar se o prestador pode atender
								//naquela especialidade uma determianda idade
								If GetNewPar("MV_PLSCTES","0") == "1" .And. !lVldXml
									
									aRetRDA := PlsRetRDA(cOpeRda,cCodEsp,aDadRDA)
									
									aRetFun := PLSVLDESP(aDadUsr[27],aRetRDA[2][1],aRetRDA[2][2],aRetRDA[2][3],aDadUsr[25],cLOCALExec,cCdTbPd,cCodPro,cCodEsp,BAQ->BAQ_CODESP,aRetRDA[1],.T.,.T.,aDadUsr[43]<>'99',nil,nil,aRetRDA)
									
									If PLSPOSGLO(PLSINTPAD(),__aCdCri022[1],__aCdCri022[2],cLOCALExec)
										
										If ! aRetFun[1]
											
											For nInd := 1 To Len(aRetFun[2])
												AaDd(aCodCri,{aRetFun[2,nInd,1],aRetFun[2,nInd,2],aRetFun[2,nInd,3],aRetFun[2,nInd,4],aRetFun[2,nInd,5],cCdTbPd,cCodPro})
											Next
											
											aRetAux[1]   := Len(aCodCri) == 0
											aRetAux[2]   := aClone(aCodCri)
											
										Endif
									Endif
								Endif
							EndIf
							
						Else
							If lAutorizado
								aRetAux := aClone(aRetMed)
							ElseIf Len(aRetAux)>0
								aRetAux[1] := .F.
								
								For nFor:=1 To Len(aRetMed[2])
									nPos := Ascan(aRetAux[2],{|x| x[1] == aRetMed[2,nFor,1]})
									If nPos == 0
										AaDd(aRetAux[2],aRetMed[2,nFor])
									EndIf
								Next
							EndIf
						EndIf
					Endif
					
				EndIf
				
			EndIf
		EndIf
	EndIf
	
	// * Realizado ajuste para inserir as criticas e autorizacoes em um array auxiliar
	//   para nao deletar autorizacoes encontradas em niveis mais especificos ou criticas
	//   efetuadas antes de tratar o executante.
	If Len(aRetAux) == 0
		If GetNewPar("MV_PLSCTES","0") == "0" // Tratamento para carregar as criticas apos  executar PLSAUTPMDD.
			aRetAux:= aClone(aRetMed)
		Else
			aRetAux:= aClone(aRet)
		Endif
		
		if len(aRetAux) == 0
			aRetAux := {.t.,{},"",""}
			aRet := aClone(aRetAux)
		endif
	EndIf
	
	If !aRetAux[1]
		aRet:= aClone(aRetAux)
	Else
		aCodCri := aClone(aSlvCri)
	Endif
	
	if Len(aRet) == 0
		aRet := {.t.,{},"",""}
	Endif
Return(aRetAux)

/*/{Protheus.doc} PLSTratPgA
Trata a regra do pagamento no ato
@type function
@author tuliocesar
@since 27.04.05
@version 1.0
/*/
Function PLSTratPGA(cCodEsp,cOpeRda,cCodRda,cCdTbPd,cCodPro,cCodPRFExe,cCodLoc,;
		cSequen,cMes,cAno,cSubEsp,dData,nQtd,cGrpInt,aDadUsr,cPadInt,;
		cRegAte,lValorGC,cHora,aRdas,cProRel,nPrPrRl,aValAcu,;
		aRet,cCid,cPadCon,lTratRDA,lTratUsr,lRegPagAto,cTipPreGui,cLOCAL,lRpc,;
		cRegInt,cFinAte,cDente,cFaces,cTipoGuia,lForcou)
	LOCAL nRecBAU
	LOCAL nOrdBAU
	LOCAL aValor
	LOCAL lCompra
	DEFAULT cTipPreGui := ""
	DEFAULT cCodRda := ""
	DEFAULT cOpeRda := ""
	DEFAULT aRdas 	:= {}
	DEFAULT cCodLoc := ""
	DEFAULT cCodEsp := ""
	DEFAULT cSubEsp := ""
	DEFAULT cLOCAL  := ""
	DEFAULT lRpc	:= .T.
	DEFAULT cRegInt := ""
	DEFAULT cFinAte	:= ""
	DEFAULT cDente  := ""
	DEFAULT cFaces  := ""
	DEFAULT cTipoGuia := ''
	DEFAULT lForcou	:= .F.
	
	if Len(aRet) >= 1 .And. valType(aRet[1]) == "L"
		lCompra := !aRet[1]
		
		If lRegPagAto .and. Len(aRet[2])>0 .And. ValType(aRet[2])="A" .and. !lForcou// Ha Criticas porem temos um pagamento no ato se a criticar for para forçar o sistema nao calculo o pagto no ato
			lCompra := aRet[1]
		Endif
		
		if lCompra
			// Quando o procedimento vai para auditoria ele tem que preencher o valor
			// da compra, pq quem vai gerar o titulo eh o plsa790
			lCompra := !(ascan(aCodCri,{|x| x[1] == __aCdCri051[1]}) > 0)
		endif
	endif
	
	if lTratUsr .And. lRegPagAto
		// Corrigi matriz
		if len(aRet) <= 2
			aadd(aRet,"") 		//3
			aadd(aRet,"") 		//4
		endIf
		
		if len(aRet) <= 3
			aadd(aRet,"") 		//4
		endIf
		
		nRecBAU := BAU->(recno())
		nOrdBAU := BAU->(IndexOrd())
		BAU->(dbSetOrder(5))
		If BAU->(MsSeek(xFilial("BAU")+cCodPRFExe))
			
			aRdas := PLS720IBD7("0",0,cCdTbPd,cCodPro,"",;
				cOpeRda,cCodRda,;
				BAU->BAU_CONREG,BAU->BAU_SIGLCR,BAU->BAU_ESTCR,;
				BAU->BAU_CODBB0,cCodEsp,cCodLoc+cLOCAL,"3",cSequen,"1","02",dData)
		endIf
		BAU->(dbGoTo(nRecBAU))
		BAU->(dbSetOrder(nOrdBAU))
		
		aValor := PLSCALCCOP(cCdTbPd,cCodPro,cMes,cAno,;
			cCodRda,cCodEsp,cSubEsp,;
			cCodLoc,nQtd,dData,.T.,;
			"",0,cGrpInt,aDadUsr,cPadInt,cPadCon,;
			{},cRegAte,0,lValorGC,lCompra,cHora,aRdas,cOpeRda,cTipPreGui,cProRel,nPrPrRl,aValAcu,;
			If(((aRet[1] .or. (Ascan(aCodCri,{|x| x[1] == __aCdCri051[1]}) > 0)) .and. Len(aRet) >= 3) .OR. (Len(aRet) >= 3 .And. lCompra).OR. (Len(aRet) >= 3 .And. !lCompra .And. !aRet[1]),aRet[3],''),;//se autorizou ou se vai pra auditoria
		If ((Len(aRet)>=4 .And. (aRet[1] .or. (Ascan(aCodCri,{|x| x[1] == __aCdCri051[1]}) > 0))) .Or.;
				(Len(aRet)>=4 .And. lCompra).Or. (Len(aRet)>=4 .And. !lCompra .And. !aRet[1]),aRet[4],""),;
				nil,nil,cCid,,cTipoGuia,,,,,,,,,,,,,,,,,cRegInt,cFinAte,,,,cDente,cFaces)
			
			// Verifica se tem valor para pagamento no ato. OK, deve ser paga no ato
			if aValor[1] .And. aValor[16] == "1"
				
				PLSPOSGLO(PLSINTPAD(),__aCdCri056[1],__aCdCri056[2],"1")
				AaDd(aRet,.T. ) 								//5
				AaDd(aRet,aValor)								//6
				AaDd(aRet,{__aCdCri056[1],PLSBCTDESC()} ) 	//7
				
				//Se for pagamento no ato mais o parametro estiver desligado nega
				If !lRpc .And. GetNewPar("MV_PLSWNAT",.F.)
					
					AaDd(aCodCri,{__aCdCri056[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro,cSequen})
					
					// Alias e caminho da critica.
					PLSCOMPCRI(aCodCri,"ATO")
					
					aRet := aClone( Eval(__bRetErr, "ATO", cCdTbPd+cCodPro) )
				EndIf
				
			elseIf aValor[1]
				aadd(aRet,.F.) 		//5
				aadd(aRet,{})			//6
				aadd(aRet,{"",""})	//7
				aadd(aRet,aValor[5]) //8
				aadd(aRet,aValor[9])	//9
			endIf
		endIf
		
		return(aRet)
		
/*/{Protheus.doc} PLSCHKExi
Verifica se existe alguma critica na matriz
@type function
@author tuliocesar
@since 01.08.05
@version 1.0
/*/
Function PLSCHKExi(aMat,cCampo)
Return(Ascan( aMat,{|x| x[1]+x[7] == cCampo } ) > 0)

/*/{Protheus.doc} PlRetPaQtd
Retorna a prametrizacao da quantidade por nivel de cobertura
@type function
@author tuliocesar
@since 01.08.05
@version 1.0
/*/
Function PlRetPaQtd(cAlias)
	LOCAL aRet := {}
	
	If  &(cAlias)->(FieldPos(cAlias+"_QTDESP"))  > 0 .and.;
			&(cAlias)->(FieldPos(cAlias+"_QTDMED"))  > 0 .and.;
			&(cAlias)->(FieldPos(cAlias+"_QTDPAT" )) > 0
		
		aadd(aRet,{&(cAlias)->(&(cAlias+"_QTDESP"))})
		aadd(aRet,{&(cAlias)->(&(cAlias+"_QTDMED"))})
		aadd(aRet,{&(cAlias)->(&(cAlias+"_QTDPAT"))})
	Endif
	
Return aRet

/*/{Protheus.doc} PlRetPaPer
Retorna a prametrizacao da peridicidade p nivel de cobert.
@type function
@author tuliocesar
@since 01.08.05
@version 1.0
/*/
Function PlRetPaPer(cAlias,cChave)
	LOCAL aRet := {}
	
	If !Empty(cChave)
		
		dbSelectArea(cAlias)
		dbSetOrder(1)
		DbSeek(xFilial(cAlias)+cChave)
		
	EndIf
	
	If  &(cAlias)->(FieldPos(cAlias+"_PTRESP"))  > 0 .and.;
			&(cAlias)->(FieldPos(cAlias+"_PTRMED"))  > 0 .and.;
			&(cAlias)->(FieldPos(cAlias+"_PTRPAT"))  > 0
		
		
		aadd(aRet,{&(cAlias)->(&(cAlias+"_PTRESP"))})
		aadd(aRet,{&(cAlias)->(&(cAlias+"_PTRMED"))})
		aadd(aRet,{&(cAlias)->(&(cAlias+"_PTRPAT"))})
	Endif
	// Indica rotinas q nao considera a Patologia
	If FunName() == "PLSA300" .And. len(aRet) > 0
		aRet[3][1] := "0"
	EndIf
	
Return aRet

/*/{Protheus.doc} PlReForBD6
Retorna a parametrizacao da peridicidade p nivel de cobert.
A pergunta que se deve fazer no momento de preencher aqueles campos referentes
a parametros de Quantidade e Periodicidade é simples, para melhor
entendimento, por exemplo, no momento de se preencher o campo CID, para
uma periodicidade igual a 20, pergunta-se EH VINTE POR CID ? se tiver
vazio EH, caso estiver preenchido segue a regra do preenchimento
@type function
@author tuliocesar
@param cTipo, caracter, 1 -> Periodicidade
2 -> Quantidade
@since 01.08.05
@version 1.0
/*/
Function PlReForBD6(cTipo,aQtd,aPerio,cCodEsp,cCodRda,cCid,cAlias,cTipPre,cRdaEDI,cEspExe)
	
	LOCAL cSQL			:= ""
	LOCAL lEspecia 	:= .T.
	LOCAL lRedeAte 	:= .F.
	LOCAL lPatolog 	:= .T.
	LOCAL cSim			:= "1"
	DEFAULT cAlias	:= ""
	DEFAULT cTipPre	:= ""
	DEFAULT cRdaEDI	:= ""
	DEFAULT cEspExe	:= ""
	
	If cTipo == "1" .and. Len(aPerio) > 0
		lEspecia := If(Empty(aPerio[1][1]),.F.,If(aPerio[1][1]==cSim,.T.,.F.))
		lRedeAte := If(Empty(aPerio[2][1]),.F.,If(aPerio[2][1]==cSim,.T.,.F.))
		lPatolog := If(Empty(aPerio[3][1]),.F.,If(aPerio[3][1]==cSim,.T.,.F.))
	Elseif cTipo == "2" .and. Len(aQtd) > 0
		lEspecia := If(Empty(aQtd[1][1]),.F.,If(aQtd[1][1]==cSim,.T.,.F.))
		lRedeAte := If(Empty(aQtd[2][1]),.F.,If(aQtd[2][1]==cSim,.T.,.F.))
		lPatolog := If(Empty(aQtd[3][1]),.F.,If(aQtd[3][1]==cSim,.T.,.F.))
	ElseIf cTipo == "2" .and. Len(aQtd) == 0
		lEspecia := .F.
		lRedeAte := .F.
		lPatolog := .F.
	Endif
	
	SX6->(DbSetOrder(1))
	
	If cTipo == "1"
		// tratar a especialidade
		If lEspecia .And. ! Empty(cCodEsp)
			If !Empty(cEspExe)
				cSQL += " (( BD6_ESPEXE <> ' ' AND BD6_ESPEXE = '"+cEspExe+"' ) OR ( BD6_ESPEXE = ' ' AND BD6_CODESP = '"+cEspExe+"' )) AND "
			Else
				cSQL += " BD6_CODESP = '"+cCodEsp+"' AND "
			EndIf
		Endif
		
		If BD6->(FieldPos("BD6_RDAEDI")) > 0 .And. cTipPre == GetNewPar("MV_PLSTPIN","OPE") .And. !Empty(cRdaEDI)
			cSQL += " BD6_RDAEDI = '"+cRdaEDI+"' AND "
		Else
			If lRedeAte .Or. GetNewPar("MV_PLSPRDA","0") == "1"
				cSQL += " BD6_CODRDA = '"+cCodRda+"' AND "
			EndIf
		Endif
		
		If lPatolog .Or. GetNewPar("MV_PLSVCID","0") == "1"
			If ! Empty(cCid)
				lPatolog := .T.
				cSQL += " BD6_CID = '"+cCid+"' AND "
			Else
				lPatolog := .F.
				cSQL += " BD6_CID = '"+Space(Len(BD6->BD6_CID))+"' AND "
			Endif
		Endif
		
	Elseif cTipo == "2"
		
		If lEspecia  .And. ! Empty(cCodEsp)
			If !Empty(cEspExe)
				cSQL += " (( BD6_ESPEXE <> ' ' AND BD6_ESPEXE = '"+cEspExe+"' ) OR ( BD6_ESPEXE = ' ' AND BD6_CODESP = '"+cEspExe+"' )) AND "
			Else
				cSQL += " BD6_CODESP = '"+cCodEsp+"' AND "
			EndIf
		Endif
		
		If BD6->(FieldPos("BD6_RDAEDI")) > 0 .And. cTipPre == GetNewPar("MV_PLSTPIN","OPE") .And. !Empty(cRdaEDI)
			cSQL += " BD6_RDAEDI = '"+cRdaEDI+"' AND "
		Else
			If lRedeAte
				cSQL += " BD6_CODRDA = '"+cCodRda+"' AND "
			Endif
		Endif
		If lPatolog  .Or. GetNewPar("MV_PLSVCID","0") == "1"
			If ! Empty(cCid)
				cSQL += " BD6_CID = '"+cCid+"' AND "
			Else
				lPatolog := .F.
				cSQL += " BD6_CID = '"+Space(Len(BD6->BD6_CID))+"' AND "
			Endif
		Endif
	Endif
	
Return {lEspecia,lRedeAte,lPatolog,cSQL}


/*/{Protheus.doc} PLSRTABROP
//TODO - Esta funcao devera sair do sistema na versao 9
@type function
@author tuliocesar
@since 21/03/12
@version 1.0
/*/
Function PLSRTABROP(cCodOpeDes)
	LOCAL nOrdBA0 := BA0->(IndexOrd())
	LOCAL nRecBA0 := BA0->(Recno())
	LOCAL cCodAbr := ""
	
	BA0->(DbSetOrder(1))
	If BA0->(DbSeek(xFilial("BA0")+cCodOpeDes))
		If BA0->(FieldPos("BA0_ABRANG")) > 0
			cCodAbr := BA0->BA0_ABRANG
		Endif
	Endif
	
	BA0->(DbSetOrder(nOrdBA0))
	BA0->(DbGoTo(nRecBA0))
	
Return(cCodAbr)

/*/{Protheus.doc} PLSRTABRRL
//TODO - Esta funcao devera sair do sistema na versao 9
@type function
@author tuliocesar
@since 21/03/12
@version 1.0
/*/
Function PLSRTABRRL(aDadUsr,cAbra)
	LOCAL cAbrProduto := aDadUsr[65]
	LOCAL nOrdBF7     := BF7->(IndexOrd())
	LOCAL nRecBF7     := BF7->(Recno())
	LOCAL cAbrRel     := ""
	
	BF7->(DbSetOrder(1))
	If BF7->(DbSeek(xFilial("BF7")+cAbrProduto))
		If BF7->(FieldPos("BF7_ABRREL")) > 0
			cAbrRel := BF7->BF7_ABRREL+","+BF7->BF7_CODORI
		Endif
	Endif
	
	BF7->(DbSetOrder(nOrdBF7))
	BF7->(DbGoTo(nRecBF7))
	
	If ExistBlock("PLSRTABR")
		cAbrRel := ExecBlock("PLSRTABR",.F.,.F.,{aDadUsr,cAbrRel})
	Endif
	
Return(cAbrRel)

/*/{Protheus.doc} PlsRetRDA
Retorna parametros de atendimento especiais para RDA
@type function
@author tuliocesar
@since 01.08.05
@version 1.0
/*/
Function PlsRetRDA(cOpeRda,cCodEsp,aDadRDA)
	LOCAL aRet 	   := {'',{0,0,''}}
	LOCAL cCodRDA  := aDadRDA[02]
	LOCAL aVet	   := {}
	LOCAL nI       := 1
	
	BAQ->(DbSetOrder(1))
	BBF->(DbSetOrder(1))
	
	If ! BAQ->(MsSeek(xFilial("BAQ")+cOpeRda+cCodEsp))
		Conout(STR0081+" ["+xFilial("BAQ")+cOpeRda+cCodEsp+"] "+STR0082) //"PLS - Chave"###"nao localizado no cadastro de especialidade"
		aRet[1]	   := "BAQ"
	Else
		aRet := {"BAQ",{BAQ->BAQ_IDAMIN,BAQ->BAQ_IDAMAX,BAQ->BAQ_SEXO}}
		
		//so preencho se eu tiver que varrer todas especialidades
		If GetNewPar("MV_PLSCTES","0") == "1"
			If BBF->(MsSeek(xFilial("BBF")+cCodRDA+cOpeRDA))
				While !BBF->(Eof()) .and. xFilial("BBF")+cCodRDA == BBF->(BBF_FILIAL+BBF_CODIGO)
					If BBF->BBF_CODESP <> cOpeRDA+cCodEsp
						If BBF->(FieldPos("BBF_IDAMIN")) > 0 .and. BBF->(FieldPos("BBF_IDAMAX")) > 0 .and. BBF->(FieldPos("BBF_SEXO"))   > 0 .and. Empty(BBF->BBF_DATBLO)
							aadd(aVet,{BBF->BBF_IDAMIN,BBF->BBF_IDAMAX,BBF->BBF_SEXO})
						Endif
					Endif
					BBF->(DbSkip())
				Enddo
			Endif
		Endif
		
		If BBF->(MsSeek(xFilial("BBF")+cCodRDA+cOpeRDA+cCodEsp)) .and. ;
				BBF->(FieldPos("BBF_IDAMIN")) > 0			 		 .and. ;
				BBF->(FieldPos("BBF_IDAMAX")) > 0             		 .and. ;
				BBF->(FieldPos("BBF_SEXO"))   > 0             		 .and. ;
				Empty(BBF->BBF_DATBLO)
			
			
			If BBF->BBF_IDAMAX > 0 .OR. !Empty(BBF->BBF_SEXO)
				aRet[1]	   := "BBF"
				aRet[2][1] := BBF->BBF_IDAMIN
				aRet[2][2] := BBF->BBF_IDAMAX
				aRet[2][3] := BBF->BBF_SEXO
			Endif
			If Len(aVet) > 0
				For nI:=1 to Len(aVet)
					aadd(aRet,aClone(aVet[nI]))
				Next
			Endif
		Endif
	Endif
	
Return aRet

/*/{Protheus.doc} PLSTratReg
Trata a regra da  localidade x regiao x rede credenciada.
@type function
@author tuliocesar
@since 29.11.06
@version 1.0
/*/
Function PLSTratReg(aRetPro,aDadRDA,aDadUsr,aRet,cLocalExec,cTpLocExec,cCdTbPd,cCodPro)
	LOCAL lAutorizado	:= .F.
	Local lRet			:= .T.
	LOCAL cMatVid		:= aDadUsr[5]
	LOCAL cCodPla		:= aDadUsr[11]
	LOCAL cVersao		:= aDadUsr[12]
	LOCAL cCodOpe		:= __CUSERID
	LOCAL aRegiao		:= {}
	LOCAL I
	LOCAL nOrdBEA		:= BEA->(IndexOrd())
	LOCAL nRecBEA		:= BEA->(Recno())
	LOCAL nOrdBE2		:= BE2->(IndexOrd())
	LOCAL nRecBE2		:= BE2->(Recno())
	LOCAL bRest       := { || BEA->(DbSetOrder(nOrdBEA)),BEA->(DbGoTo(nRecBEA)),;
		BE2->(DbSetOrder(nOrdBE2)),BE2->(DbGoTo(nRecBE2))}
	
	DbSelectArea("BY8")
	DbSetOrder(1)
	If DbSeek(xFilial("BY8")+PlsIntPad()+cCodOpe)
		While BY8->(!EOF()) .AND. BY8_CODOPE == cCodOpe
			AaDd(aRegiao,BY8->BY8_CODREG)
			BY8->(DbSkip())
		End
	EndIf
	
	For i:=1 to Len(aRegiao)
		DbSelectArea("BTS")
		DbSetOrder(1)
		DbSeek(xFilial("BTS")+cMatvid)
		cCepUsr := BTS->BTS_CEPUSR
		cMunic  := BTS->BTS_CODMUN
		DbSelectArea("BY9")
		DbSetOrder(1)
		If DbSeek(xFilial("BY9")+PlsIntPad()+cCodPla+cVersao)
			While BY9->(!EOF()) .AND. BY9->(BY9_FILIAL+BY9_CODIGO+BY9_VERSAO)== xFilial("BY9")+PlsIntPad()+cCodPla+cVersao
				If BY9->BY9_CODREG == aRegiao[i]
					DbSelectArea("BIB")
					DbSetOrder(1)
					If DbSeek(xFilial("BIB")+PLSINTPAD()+aRegiao[i])
						DbSelectArea("BB8")
						DbSetOrder(1)
						If DbSeek(xFilial("BB8")+aDadRDA[2]+aDadRDA[14]+aDadRDA[18])
							If BB8->(FIELDPOS("BB8_REGMUN"))== 0
								lAutorizado:= .T.
							Else
								If BB8->BB8_REGMUN == aRegiao[i]
									If (BIB->BIB_TIPO == "1" .OR. BIB->BIB_TIPO == "3")
										DbSelectArea("BIC")
										DbSetOrder(1)
										If !DbSeek(xFilial("BIC")+PLSINTPAD()+cMunic)
											DbSelectArea("BY7")
											DbSetOrder(1)
											If DbSeek(xFilial("BY7")+PLSINTPAD()+aRegiao[i],.T.)
												While BY7->(!EOF()) .AND. BY7->BY7_CODREG == aRegiao[i]
													If cCepUsr >= BY7->BY7_CEPDE .AND. cCepUsr <= BY7->BY7_CEPATE
														lAutorizado := .T.
														Exit
													EndIf
													BY7->(DbSkip())
												End
											EndIf
										Else
											lAutorizado := .T.
										EndIf
									EndIf
								EndIf
							EndIf
						Else
							DbSelectArea("BY7")
							DbSetOrder(1)
							If DbSeek(xFilial("BY7")+PLSINTPAD()+cCepUsr,.T.)
								lAutorizado := .T.
							EndIf
						EndIf
					EndIf
				EndIf
				BY9->(DbSkip())
			End
		EndIf
	Next
	If !lAutorizado .And. PLSPOSGLO(PLSINTPAD(),__aCdCri125[1],__aCdCri125[2],cLOCALExec,'0',cTpLocExec) .And. PLSCHKCRI( {'BAU',aDadRda[2],__aCdCri125[1]} )
		
		aRet := aClone(aRetPro)
		aadd(aCodCri,{__aCdCri125[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro}) //Localidade não é permitida para este usuário
		
		// Alias e caminho da critica.
		PLSCOMPCRI(aCodCri,"BAU")
		
		aRet := {.F.,aCodCri,"BAU",.F.}
	EndIf
	
	Eval(bRest)
	
Return(aRet)

/*/{Protheus.doc} PLSVLDOCD
Valida se o CID sera obrigatorio ou nao...
@type function
@author tuliocesar
@since 20.04.07
@version 1.0
/*/
Function PLSVLDOCD(cCdTbPd,cCodPro,cLOCALExec,cCid,nQtd,lTratSolic,lTratExe,cTpLocExec,cTipoProc,cChavGui)
	LOCAL lRet			:= .F.
	LOCAL aRet 			:= {.T.,{},"","",.F.}
	LOCAL cMVPLSRAC078  := GetNewPar("MV_PLSRC78","3")
	
	DEFAULT nQtd 		:= 0
	DEFAULT lTratSolic 	:= .F.
	DEFAULT lTratExe   	:= .F.
	DEFAULT cTpLocExec 	:= ""
	DEFAULT cTipoProc  	:= ""
	DEFAULT cChavGui    := ""
	
	If FunName() == "RPC"
		
		If 	Empty(cCid) .And. BR8->( FieldPos("BR8_CIDOBR") ) > 0 .And.;
				PLSPOSGLO(PLSINTPAD(),__aCdCri040[1],__aCdCri040[2],cLOCALExec,'1',cTpLocExec) .And. ;
				BR8->BR8_CIDOBR == "1" .And. !IsInCallStack("PLVLDPRE")
			
			lRet := .F.
			aadd(aCodCri,{__aCdCri040[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro,Substr(cChavGui,34,3)}) //nelson inclui a ultima posicao do array
			
			// Alias e caminho da critica.
			PLSCOMPCRI(aCodCri,"BR8")
			
			aRet := {.F.,aCodCri,"BR8","",.F.}
			
		Endif
	Else
		If 	Empty(cCid) .And. BR8->( FieldPos("BR8_CIDOBR") ) > 0 .And.;
				PLSPOSGLO(PLSINTPAD(),__aCdCri040[1],__aCdCri040[2],cLOCALExec,'1',cTpLocExec) .And. ;
				BR8->BR8_CIDOBR == "1"
			
			lRet := .F.
			aadd(aCodCri,{__aCdCri040[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro,Substr(cChavGui,34,3)}) //nelson inclui a ultima posicao do array
			
			// Alias e caminho da critica.
			PLSCOMPCRI(aCodCri,"BR8")
			
			aRet := {.F.,aCodCri,"BR8","",.F.}
			
		Endif
	Endif
	
	If ( cMVPLSRAC078 == "3" ) .Or. ;
			( cMVPLSRAC078 == "1" .And. cTipoProc == "S" ) .Or. ;
			( cMVPLSRAC078 == "2" .And. cTipoProc == "E" )
		
		If BR8->(FieldPos("BR8_QTMAAU")) > 0 .And. BR8->(FieldPos("BR8_QTMIAU")) > 0 .And. BR8->BR8_QTMAAU > 0 .And. ;
				PLSPOSGLO(PLSINTPAD(),__aCdCri140[1],__aCdCri140[2],cLOCALExec,'1',cTpLocExec) .And. ;
				( nQtd < BR8->BR8_QTMIAU .Or. (nQtd >= BR8->BR8_QTMIAU .And. nQtd > BR8->BR8_QTMAAU) )
			
			If BR8->BR8_AUTORI == "3" .And. PLSPOSGLO(PLSINTPAD(),__aCdCri051[1],__aCdCri051[2],cLOCALExec,nil,cTpLocExec) .and. !PLSCHKExi(aCodCri,__aCdCri051[1]+cCodPro)
				// ESSE ITEM FOI ADICIONADO DEVIDO QUE ACODCRI PARA AUDITORIA JA FOI CARREGADO NO MOMENTO DE DIGITAR O PROCEDIMENTO
				//AGORA ESTAMOS DIGITANDO A QUANTIDADE E O ACODCRI ESTA VAZIO E PRECISAMOS REALIMENTAR PARA QUE SEJA EXIBIDO NA AUDITORIA
				aadd(aCodCri,{__aCdCri051[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
				PLSCOMPCRI(aCodCri,"BR8")
			Endif
			
			
			lRet := .F.
			If PLSPOSGLO(PLSINTPAD(),__aCdCri140[1],__aCdCri140[2],cLOCALExec,'1',cTpLocExec) .And. !PLSCHKExi(aCodCri,__aCdCri140[1]+cCodPro)
				aadd(aCodCri,{__aCdCri140[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro,Substr(cChavGui,34,3)})
				If cTipoProc == "S"
					aadd(aCodCri,{""   ,STR0101,"","","",cCdTbPd,cCodPro,Substr(cChavGui,34,3)})          //"Solicitação"
				Else
					aadd(aCodCri,{""   ,STR0102,"","","",cCdTbPd,cCodPro,Substr(cChavGui,34,3)})                //"Execução"
				Endif
				aadd(aCodCri,{""   ,STR0117,AllTrim(Str(BR8->BR8_QTMIAU)),"","",cCdTbPd,cCodPro,Substr(cChavGui,34,3)})  //"Quantidade minima permitida"
				aadd(aCodCri,{""   ,STR0118,AllTrim(Str(BR8->BR8_QTMAAU)),"","",cCdTbPd,cCodPro,Substr(cChavGui,34,3)})  //"Quantidade máxima permitida"
				
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,"BR8")
				
			EndIf
			aRet := {.F.,aCodCri,"BR8","",.F.}
		Endif
	Endif
	
Return(aRet)

/*/{Protheus.doc} PlsGrpQtd
Verifica a regra do grupo de quantidade
@type function
@author tuliocesar
@since 12.05.07
@version 1.0
/*/
Function PLSGrpQtd(cCdTbPd,cCodPro,aDadUsr,aRet,nQtdSoli,dData,nRegBD6,cHora,cLOCALExec)
	
	LOCAL cMatrUsr	  := aDadUsr[2]
	LOCAL cOpeUsr   := Subs(cMatrUsr,atCodOpe[1],atCodOpe[2])
	LOCAL cCodEmp   := Subs(cMatrUsr,atCodEmp[1],atCodEmp[2])
	LOCAL cMatric   := Subs(cMatrUsr,atMatric[1],atMatric[2])
	LOCAL cTipReg   := Subs(cMatrUsr,atTipReg[1],atTipReg[2])
	LOCAL cDigito   := Subs(cMatrUsr,atDigito[1],atDigito[2])
	LOCAL cNumCon   := aDadUsr[9]
	LOCAL cVerCon   := aDadUsr[39]
	LOCAL cSubCon   := aDadUsr[41]
	LOCAL cVerSub   := aDadUsr[42]
	LOCAL cCodPla   := aDadUsr[11]
	LOCAL cUniPer   := ""
	LOCAL cCodAux   := ""
	LOCAL cChave    := ""
	LOCAL cSQL		:= ""
	LOCAL cCodNiv   := ""
	LOCAL cOldAlias := Alias()
	LOCAL dDatAnaIni:= ctod("")
	LOCAL dDatInc   := aDadUsr[66]
	LOCAL dDataSe	:= ctod("")
	LOCAL nGravi    := 1
	LOCAL nRecBD6 	:= 0
	LOCAL nQtdEve	:= 0
	LOCAL nAux1 	:= 0
	LOCAL nAux2 	:= 0
	LOCAL nQtd		:= 0
	LOCAL nQtdPer   := 0
	LOCAL nI		:= 0
	LOCAL nJ		:= 0
	LOCAL nNiveis   := 0
	LOCAL nOldOrdem := IndexOrd()
	LOCAL nOldRecno := Recno()
	LOCAL aNiveis   := PLSESPNIV(cCdTbPd)
	LOCAL aGrupos   := {}
	LOCAL aRetAux	:= {}
	LOCAL aProcs	:= {0,"",{},""}
	LOCAL bRest     := { || If(!Empty(cOldAlias),(DbSelectArea(cOldAlias),DbSetOrder(nOldOrdem),DbGoTo(nOldRecno)),nil) }
	LOCAL cTipCon	:= ""
	LOCAL lTipCon	:= .F.
	LOCAL lCid		:= .F.		// Variavel para controlar se o cadastro esta utilizando CID ou nao
	LOCAL cCid		:= ""		// Caso o sistema esteja utilizando o CID no grupo de quantidade, os mesmo eh guardado para verificacao na query do BD6
	LOCAL cCidAte	:= ""		// Guarda o CID utilizando no atendimento
	LOCAL lBW2		:= .F.		// Variavel utilizada para verificacao da existencia dos novos campos da tabela BW2
	LOCAL lTratNiv	:= .F.
	// Verifica a existencia do campo na base
	If BW2->(FieldPos("BW2_CODDOE")) > 0
		lBW2 := .T.
	EndIf
	
	// Tratamento item,subgrupo,grupo
	// Pego o nome do campo referente ao nivel que me foi passado na funcao
	// Depois pego o maior nivel possivel existente
	If len(aNiveis) > 0
		nNiveis := (aNiveis[1]+1)
	Else
		PLSPOSGLO(PLSINTPAD(),__aCdCri075[1],__aCdCri075[2],cLOCALExec)
		aRet := { .F.,   { {__aCdCri075[1],PLSBCTDESC(),"", BCT->BCT_TIPO, BCT->BCT_NIVEL,cCdTbPd,cCodPro} } }
		Eval(bRest)
		Return aRet
	Endif
	// Pega o CID do atendimento ou liberacao, para verificacao da configuracao |
	// no grupo de quantidade.
	If FunName() == "PLSA094A" .Or. FunName() == "PLSA094B"
		cCidAte := M->BE1_CID
	EndIf
	// Sequencia da pesquisa
	// BW9 - Grupo Quantidade x Usuario
	// BW7 - Grupo Quantidade x Familia
	// BW5 - Grupo Quantidade x Produto x Subcontrato
	If aProcs[1] == 0 .and. Empty(aProcs[2])
		BW9->(DbSetOrder(1))
		If BW9->(MsSeek(xFilial("BW9")+cOpeUsr+cCodEmp+cMatric+cTipReg))
			While !BW9->(Eof()) .and. BW9->(BW9_FILIAL + BW9_CODINT + BW9_CODEMP + BW9_MATRIC + BW9_TIPREG) == xFilial("BW9")+cOpeUsr+cCodEmp+cMatric+cTipReg .and.;
					aProcs[1] == 0 .and. Empty(aProcs[2])
				//pesquiso o cabecalho
				BW2->(DbSetOrder(1))
				If BW2->(MsSeek(xFilial("BW2")+BW9->(BW9_CODINT+BW9_CODGRU))) .and. aProcs[1] == 0 .and. Empty(aProcs[2])
					//Verifica se o CID esta preenchido, se siim guarda o mesmo
					//para ser utilizado na query do BD6.
					//Se existir CID, o sistema não vai consultar os procedimentos.
					lCid := !Empty(BW2->BW2_CODDOE)
					cCid := BW2->BW2_CODDOE
					If lCid .And. lBW2
						If cCid == cCidAte
							aProcs[1] := BW2->BW2_QTD
							aProcs[2] := BW2->BW2_UNCA
							aProcs[4] := BW2->BW2_CODGRU
						Endif
					Else
						For nJ := 1 To nNiveis
							If nJ == 1
								cChave  := xFilial("BW3")+BW2->(BW2_CODINT+BW2_CODGRU)+cCdTbPd+cCodPro
							Else
								cCodAux := Subs(cCodPro,aNiveis[2,(nJ-1),1],aNiveis[2,(nJ-1),2])
								cCodAux := cCodAux+Space(Len(BE9->BE9_CDNV01)-Len(cCodAux))+aNiveis[2,(nJ-1),3]
								cChave  := xFilial("BW3")+BW2->(BW2_CODINT+BW2_CODGRU)+cCdTbPd+cCodAux
							Endif
							//pesquiso o procedimento
							BW3->(DbSetOrder(nJ))
							If BW3->(MsSeek(cChave))
								aProcs[1] := BW2->BW2_QTD
								aProcs[2] := BW2->BW2_UNCA
								aProcs[4] := BW2->BW2_CODGRU
								//dou um seek no começo da tabela para iniciar do topo
								If BW3->(MsSeek(xFilial("BW3")+BW2->(BW2_CODINT+BW2_CODGRU)))
									While !BW3->(Eof()) .and. xFilial("BW3")+BW2->(BW2_CODINT+BW2_CODGRU) == BW3->(BW3_FILIAL+BW3_CODINT+BW3_CODGRU)
										nI := aScan(aNiveis[2],{|x| x[3] == BW3->BW3_NIVEL})//este nI sempre tem que ser > 0
										If nI <> 0
											cCodNiv := aNiveis[2,nI,4]
											nGravi  := nI
										Else
											cCodNiv := ""
											nGravi  := 1
										Endif
										aadd(aProcs[3],{BW3->BW3_CODPAD,BW3->BW3_CODPSA,BW3->BW3_NIVEL,cCodNiv,nGravi})
										BW3->(DbSkip())
									Enddo
									Exit
								Endif
							Endif
						Next
					EndIf
				Endif
				
				BW9->(DbSkip())
			Enddo
		Endif
	Endif
	
	If aProcs[1] == 0 .and. Empty(aProcs[2])
		BW7->(DbSetOrder(1))
		If BW7->(MsSeek(xFilial("BW7")+cOpeUsr+cCodEmp+cMatric))
			While !BW7->(Eof()) .and. BW7->(BW7_FILIAL + BW7_CODINT + BW7_CODEMP + BW7_MATRIC) == xFilial("BW7")+cOpeUsr+cCodEmp+cMatric .and. ;
					aProcs[1] == 0 .and. Empty(aProcs[2])
				
				BW2->(DbSetOrder(1))
				If BW2->(MsSeek(xFilial("BW2")+BW7->(BW7_CODINT+BW7_CODGRU))) .and. aProcs[1] == 0 .and. Empty(aProcs[2])
					//Verifica se o CID esta preenchido, se siim guarda o mesmo
					//para ser utilizado na query do BD6.
					//Se existir CID, o sistema não vai consultar os procedimentos.
					lCid := !Empty(BW2->BW2_CODDOE)
					cCid := BW2->BW2_CODDOE
					If lCid .And. lBW2
						If cCid == cCidAte
							aProcs[1] := BW2->BW2_QTD
							aProcs[2] := BW2->BW2_UNCA
							aProcs[4] := BW2->BW2_CODGRU
						Endif
					Else
						For nJ := 1 To nNiveis
							If nJ == 1
								cChave  := xFilial("BW3")+BW2->(BW2_CODINT+BW2_CODGRU)+cCdTbPd+cCodPro
							Else
								cCodAux := Subs(cCodPro,aNiveis[2,(nJ-1),1],aNiveis[2,(nJ-1),2])
								cCodAux := cCodAux+Space(Len(BE9->BE9_CDNV01)-Len(cCodAux))+aNiveis[2,(nJ-1),3]
								cChave  := xFilial("BW3")+BW2->(BW2_CODINT+BW2_CODGRU)+cCdTbPd+cCodAux
							Endif
							//pesquiso o procedimento
							BW3->(DbSetOrder(nJ))
							If BW3->(MsSeek(cChave))
								aProcs[1] := BW2->BW2_QTD
								aProcs[2] := BW2->BW2_UNCA
								aProcs[4] := BW2->BW2_CODGRU
								//dou um seek no começo da tabela para iniciar do topo
								If BW3->(MsSeek(xFilial("BW3")+BW2->(BW2_CODINT+BW2_CODGRU)))
									While !BW3->(Eof()) .and. xFilial("BW3")+BW2->(BW2_CODINT+BW2_CODGRU) == BW3->(BW3_FILIAL+BW3_CODINT+BW3_CODGRU)
										nI := aScan(aNiveis[2],{|x| x[3] == BW3->BW3_NIVEL})//se for igual a zero eh do tipo procedimento
										If nI <> 0
											cCodNiv := aNiveis[2,nI,4]
											nGravi  := nI
										Else
											cCodNiv := ""
											nGravi := 1
										Endif
										aadd(aProcs[3],{BW3->BW3_CODPAD,BW3->BW3_CODPSA,BW3->BW3_NIVEL,cCodNiv,nGravi})
										BW3->(DbSkip())
									Enddo
									Exit
								Endif
							Endif
						Next
					EndIf
				Endif
				
				BW7->(DbSkip())
			Enddo
		Endif
	Endif
	
	If aProcs[1] == 0 .and. Empty(aProcs[2])
		BW5->(DbSetOrder(1))
		If BW5->(MsSeek(xFilial("BW5")+cOpeUsr+cCodEmp+cNumCon+cVerCon+cSubCon+cVerSub+cCodPla))
			While !BW5->(Eof()) .and. BW5->(BW5_FILIAL + BW5_CODINT + BW5_CODIGO + BW5_NUMCON + BW5_VERCON + BW5_SUBCON + BW5_VERSUB + BW5_CODPRO) == xFilial("BW5")+cOpeUsr+cCodEmp+cNumCon+cVerCon+cSubCon+cVerSub+cCodPla .and.;
					aProcs[1] == 0 .and. Empty(aProcs[2])
				
				BW2->(DbSetOrder(1))
				If BW2->(MsSeek(xFilial("BW2")+BW5->(BW5_CODINT+BW5_CODGRU))) .and. aProcs[1] == 0 .and. Empty(aProcs[2])
					//Verifica se o CID esta preenchido, se siim guarda o mesmo
					//para ser utilizado na query do BD6.
					//Se existir CID, o sistema não vai consultar os procedimentos.
					lCid := !Empty(BW2->BW2_CODDOE)
					cCid := BW2->BW2_CODDOE
					If lCid .And. lBW2
						If cCid == cCidAte
							aProcs[1] := BW2->BW2_QTD
							aProcs[2] := BW2->BW2_UNCA
							aProcs[4] := BW2->BW2_CODGRU
						Endif
					Else
						For nJ := 1 To nNiveis
							If nJ == 1
								cChave  := xFilial("BW3")+BW2->(BW2_CODINT+BW2_CODGRU)+cCdTbPd+cCodPro
							Else
								cCodAux := Subs(cCodPro,aNiveis[2,(nJ-1),1],aNiveis[2,(nJ-1),2])
								cCodAux := cCodAux+Space(Len(BE9->BE9_CDNV01)-Len(cCodAux))+aNiveis[2,(nJ-1),3]
								cChave  := xFilial("BW3")+BW2->(BW2_CODINT+BW2_CODGRU)+cCdTbPd+cCodAux
							Endif
							//pesquiso o procedimento
							BW3->(DbSetOrder(nJ))
							If BW3->(MsSeek(cChave))
								aProcs[1] := BW2->BW2_QTD
								aProcs[2] := BW2->BW2_UNCA
								aProcs[4] := BW2->BW2_CODGRU
								//dou um seek no começo da tabela para iniciar do topo
								If BW3->(MsSeek(xFilial("BW3")+BW2->(BW2_CODINT+BW2_CODGRU)))
									While !BW3->(Eof()) .and. xFilial("BW3")+BW2->(BW2_CODINT+BW2_CODGRU) == BW3->(BW3_FILIAL+BW3_CODINT+BW3_CODGRU)
										nI := aScan(aNiveis[2],{|x| x[3] == BW3->BW3_NIVEL})//este nI sempre tem que ser > 0
										If nI <> 0
											cCodNiv := aNiveis[2,nI,4]
											nGravi  := nI
										Else
											cCodNiv := ""
											nGravi := 1
										Endif
										aadd(aProcs[3],{BW3->BW3_CODPAD,BW3->BW3_CODPSA,BW3->BW3_NIVEL,cCodNiv,nGravi})
										BW3->(DbSkip())
									Enddo
									Exit
								Endif
							Endif
						Next
					EndIf
				Endif
				
				BW5->(DbSkip())
			Enddo
		Endif
	Endif
	// Monta query de acesso...
	nQtdPer := aProcs[1]
	cUniPer := aProcs[2]
	
	If nQtdSoli <= nQtdPer
		
		cSQL := "SELECT BD6_QTDPRO,BD6_DATPRO,BD6_HORPRO "
		cSQL += "FROM "+RetSqlName("BD6")+" WHERE "
		cSQL += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
		cSQL += "BD6_OPEUSR = '"+cOpeUsr+"' AND "
		cSQL += "BD6_CODEMP = '"+cCodEmp+"' AND "
		cSQL += "BD6_MATRIC = '"+cMatric+"' AND "
		cSQL += "BD6_TIPREG = '"+cTipReg+"' AND "
		cSQL += "BD6_DIGITO = '"+cDigito+"' AND "
		If lCid .And. lBW2		//Se o cadastro da quantidade for por CID, o mesmo eh utilizado na query
			cSQL += "BD6_CID = '"+cCid+"' AND "
		EndIf
		
		If     cUniPer $ "1,2" //Por hora(1) ou por dia(2)
			cSQL += "BD6_DATPRO = '" + Dtos(dData) + "' AND "
		ElseIf cUniPer = "3" .OR. cUniPer = "6"   //Por Mes ou por Semana
			cSQL += "SUBSTRING(BD6_DATPRO,1,4) = '" + Str(Year(dData), 4) + "' AND SUBSTRING(BD6_DATPRO,5,2) = '" + StrZero(Month(dData), 2) + "' AND "
		ElseIf cUniPer = "4"   //Por Ano
			
			If BI3->(FieldPos("BI3_TPCONT")) > 0
				lTipCon := .T.
				If Len(aDadUsr) >= 86
					cTipCon := aDadUsr[86]
				EndIf
			EndIf
			
			If (lTipCon .And. cTipCon == "1") .Or.;
					(lTipCon .And. Empty(cTipCon).And. GetNewPar("MV_PLSRQTD","1") == "1").Or.;
					(!lTipCon .And. GetNewPar("MV_PLSRQTD","1") == "1")//por ano civil
				
				cSQL += "SUBSTRING(BD6_DATPRO,1,4) = '" + Str(Year(dData), 4) + "' AND "
			Else //Por ano contratual
				//dia que usr entrou      +   mes que usr entrou    +  ano do evento
				
				dDatAnaIni := ctod(subs(dtos(dDatInc),7,2)+"/"+subs(dtos(dDatInc),5,2)+"/"+Str(Year(dData), 4))
				
				If dData < dDatAnaIni
					dDatAnaIni := ctod(subs(dtos(dDatInc),7,2)+"/"+subs(dtos(dDatInc),5,2)+"/"+Str(Year(dData)-1, 4))
				EndIf
				
				cSQL += "BD6_DATPRO >= '"+dtos(dDatAnaIni)+"' AND BD6_DATPRO <= '"+dtos(dDatAnaIni+365)+"' AND "
			Endif
		Endif
		
		
		cSQL += " ( "
		
		cSQL += "BD6_CODPAD || BD6_CODPRO IN (SELECT BW3_CODPAD || BW3_CODPSA FROM "+RetSqlName("BW3")+" WHERE BW3_FILIAL = '" + xFilial("BW3") + "' AND BW3_CODPAD = '" + cCdTbPd + "' AND BW3_CODGRU = '" + aProcs[4] + "') "
		
		For nI:=1 To Len(aProcs[3])
			
			// Tratamento item,subgrupo,grupo
			aNiveis   := PLSESPNIV(aProcs[3][nI][1])
			If len(aNiveis) > 0
				nNiveis := (aNiveis[1]+1)
			EndIf
			
			If Val(aProcs[3][nI][3]) <> nNiveis .And. Len(aNiveis[2]) >= aProcs[3][nI][5]
				
				If ! lTratNiv
					cSQL += " OR ( "
					lTratNiv := .T.
				Else
					cSQL += " ) OR ( "
				Endif
				
				If ! ExistBlock("PLSQD6CT")
					cSQL += "BD6_CODPAD = '"+aProcs[3][nI][1]+"' AND "
				Else
					cSQL += ExecBlock("PLSQD6CT",.F.,.F.,{aProcs[3][nI][1]})
				Endif
				
				cSQL += "BD6_"+aProcs[3][nI][4] + " = '"+Subs(aProcs[3][nI][2],aNiveis[2,aProcs[3][nI][5],1],aNiveis[2,aProcs[3][nI][5],2])+"' AND "
				cSQL += "BD6_NIVEL" + " >= '"+aProcs[3][nI][3]+"' "
				
			Endif
			
		Next
		
		If lTratNiv
			cSQL += " ) "
		Endif
		
		cSQL += ") AND "
		cSQL += "( BD6_FASE = '3' OR BD6_FASE = '4') AND "
		cSQL += "( ( BD6_SITUAC = '1' ) OR ( BD6_SITUAC = '3' AND BD6_LIBERA = '1') )  AND  "
		
		// Funcao generica que trata campos do estorno
		If FindFunction("PlReChvEst")
			aRetAux  := PlReChvEst("BD6",.T.,.F.,.T.,.F.)
			cSQL     += aRetAux[1]
		Endif
		
		cSQL += RetSqlName("BD6")+".D_E_L_E_T_ = '' "
		
		If nRegBD6 > 0
			cSQL += "AND "+ RetSqlName("BD6")+".R_E_C_N_O_ <> "+AllTrim(Str(nRegBD6))+""
		Endif
		// Tratamento das guias nao pagas e nao cobradas
		// Pois se a guia nao tem valor de pagamento nem de cobranca ela de fato
		// nao foi realizada
		cSQL += " AND ((BD6_BLOCPA <> '1' AND BD6_VLRTPF > 0) OR ( SELECT COUNT(*) FROM "+ RetSqlName("BD7") +" WHERE "
		cSQL += " BD6_FILIAL = BD7_FILIAL AND "
		cSQL += " BD6_CODLDP = BD7_CODLDP AND "
		cSQL += " BD6_CODPEG = BD7_CODPEG AND "
		cSQL += " BD6_NUMERO = BD7_NUMERO AND "
		cSQL += " BD6_ORIMOV = BD7_ORIMOV AND "
		cSQL += " BD6_SEQUEN = BD7_SEQUEN AND "
		cSQL += RetSqlName("BD7")+".D_E_L_E_T_ = '' AND "
		cSQL += " (BD7_BLOPAG <> '1' AND BD7_VLRPAG > 0) "
		cSQL += ") > 0)  "
		
		cSQL := ChangeQuery(cSQL)
		TCQUERY cSQL NEW Alias "PLSVERQTD"
		
		While ! PLSVERQTD->(Eof())
			If     cUniPer == "1" .And. LEFT(PLSVERQTD->BD6_HORPRO, 2) = Left(cHora, 2)
				nQtd += PLSVERQTD->BD6_QTDPRO
				// tratamento da quantidade por semana ...
			ElseIf cUniPer == "6"
				dDataSe := PLSVERQTD->BD6_DATPRO
				// soh vou pegar a quantidade de execucoes dentro da semana que ele estah
				// observe q pode entrar nesse if mesmo estando em semanas diferentes
				if (dData - dDataSe) <= 6
					// Posicao do dia da semana no vetor de dias da semana...
					// nAux1 := Dia da semana em que esta se solicitando o procedimento
					// nAux2 := Dia da semana em que foi realizado um procedimento qualquer
					nAux1 := aScan(aDias,{ |a| a == PLSDIASEM(dData)})
					nAux2 := aScan(aDias,{ |a| a == PLSDIASEM(PLSVERQTD->BD6_DATPRO)})
					// ele encontra-se na mesma semana ?
					if nAux1 >= nAux2
						nQtd += PLSVERQTD->BD6_QTDPRO
					endif
				endif
			ElseIf cUniPer <> "1" .AND. cUniPer <> "6"
				nQtd += PLSVERQTD->BD6_QTDPRO
			Endif
			
			PLSVERQTD->(DbSkip())
		Enddo
		PLSVERQTD->(DbCloseArea())
		Eval(bRest)
	Endif
	// Testa se passou o limite...
	If nQtdPer > 0 .and. nQtdSoli + nQtd > nQtdPer .and. Len(aProcs[3]) > 0
		
		If !aRet[1]
			aadd(aRet[2],{__aCdCri139[1],PLSBCTDESC(),"", BCT->BCT_TIPO, BCT->BCT_NIVEL,cCdTbPd,cCodPro})
			aadd(aRet[2],{""   ,STR0030 + X3COMBO("BR8_UNCA",cUniPer) + STR0031, Str(nQtdPer, 6),"","",cCdTbPd,cCodPro}) //"Quantidade permitida para o procedimento "###" foi excedida"
			aadd(aRet[2],{""   ,STR0032, Str(nQtd, 6), "","",cCdTbPd,cCodPro}) //"Quantidade ja executada pelo usuario"
			aadd(aRet[2],{""   ,STR0033, Str(nQtdSoli, 6), "","",cCdTbPd,cCodPro}) //"Quantidade solicitada"
			aadd(aRet[2],{""   ,STR0034, Str(Abs(nQtd+nQtdSoli-nQtdPer),6)   , "","",cCdTbPd,cCodPro})					 //"Quantidade Ultrapassada pelo usuario"
		Else
			aRet := {.F., 	{ {__aCdCri139[1],PLSBCTDESC(),"", BCT->BCT_TIPO, BCT->BCT_NIVEL,cCdTbPd,cCodPro},;
				{""   ,STR0030 + X3COMBO("BR8_UNCA",cUniPer) + STR0031, Str(nQtdPer, 6),"","",cCdTbPd,cCodPro},; //"Quantidade permitida para o procedimento "###" foi excedida"
			{""   ,STR0032, Str(nQtd, 6), "","",cCdTbPd,cCodPro},; //"Quantidade ja executada pelo usuario"
			{""   ,STR0033, Str(nQtdSoli, 6), "","",cCdTbPd,cCodPro},; //"Quantidade solicitada"
			{""   ,STR0034, Str(Abs(nQtd+nQtdSoli-nQtdPer),6)   , "","",cCdTbPd,cCodPro} } }					 //"Quantidade Ultrapassada pelo usuario"
		Endif
	ElseIf lCid .And. lBW2		// Caso o sistema esteja utilzando CID, nao verifica o Len do aProcs
		If nQtdPer > 0 .and. nQtdSoli + nQtd > nQtdPer
			If !aRet[1]
				aadd(aRet[2],{__aCdCri139[1],PLSBCTDESC(),"", BCT->BCT_TIPO, BCT->BCT_NIVEL,cCdTbPd,cCodPro})
				aadd(aRet[2],{""   ,STR0030 + X3COMBO("BR8_UNCA",cUniPer) + STR0031, Str(nQtdPer, 6),"","",cCdTbPd,cCodPro}) //"Quantidade permitida para o procedimento "###" foi excedida"
				aadd(aRet[2],{""   ,STR0032, Str(nQtd, 6), "","",cCdTbPd,cCodPro}) //"Quantidade ja executada pelo usuario"
				aadd(aRet[2],{""   ,STR0033, Str(nQtdSoli, 6), "","",cCdTbPd,cCodPro}) //"Quantidade solicitada"
				aadd(aRet[2],{""   ,STR0034, Str(Abs(nQtd+nQtdSoli-nQtdPer),6)   , "","",cCdTbPd,cCodPro})					 //"Quantidade Ultrapassada pelo usuario"
			Else
				aRet := {.F., 	{	{__aCdCri139[1],PLSBCTDESC(),"", BCT->BCT_TIPO, BCT->BCT_NIVEL,cCdTbPd,cCodPro},;
					{""   ,STR0030 + X3COMBO("BR8_UNCA",cUniPer) + STR0031, Str(nQtdPer, 6),"","",cCdTbPd,cCodPro},; //"Quantidade permitida para o procedimento "###" foi excedida"
				{""   ,STR0032, Str(nQtd, 6), "","",cCdTbPd,cCodPro},; //"Quantidade ja executada pelo usuario"
				{""   ,STR0033, Str(nQtdSoli, 6), "","",cCdTbPd,cCodPro},; //"Quantidade solicitada"
				{""   ,STR0034, Str(Abs(nQtd+nQtdSoli-nQtdPer),6)   , "","",cCdTbPd,cCodPro} } }					 //"Quantidade Ultrapassada pelo usuario"
			Endif
		EndIf
	Endif
	
	Eval(bRest)
Return aRet

/*/{Protheus.doc} PLSLGEXE
@type function
@author tuliocesar
@since 21/03/12
@version 1.0
/*/
Function PLSLGEXE()
	Static lRet := NIL
	If lRet == NIL
		lRet := (GetNewPar("MV_PLSXEXE","0")=="1")
	EndIf
Return lRet

/*/{Protheus.doc} PLLimpCCri
Funcao generica para manipular aCodCri
@type function
@author tuliocesar
@since 12.05.07
@version 1.0
/*/
Function PLLimpCCri(lLimpa,lSubst,aNewCri)
	DEFAULT lLimpa  := .T. //indica se eh para limpar o aCodCri
	DEFAULT lSubst  := .F. //indica se eh para substituir o aCodCri pelo aNewCri
	DEFAULT aNewCri := {}
	
	If lLimpa
		aCodCri    := {}
	Endif
	
	If lSubst
		aCodCri := aClone(aNewCri)
	Endif
	
Return aClone(aCodCri)

/*/{Protheus.doc} PlsLimOdo
Funcao generica para Apuração de Limite de Valores Odont.
@type function
@author tuliocesar
@since 01.04.08
@version 1.0
/*/
Function PlsLimOdo(cOrig,oBrwEven,oBrwPro,aBd6,cChaveGui)
	//cOrig = 1 Autorização Odonto (PLSA090OD)
	//cOrig = 2 Mudança de Fase    (PLSA720)
	LOCAL 	aEven	:= {}
	LOCAL	aDadLim	:= {}
	LOCAL	nValRef := 0
	LOCAL 	nPos	:= 0
	LOCAL	nFor	:= 0
	
	DbSelectArea("BYO")
	BYO->(DbSetOrder(1))
	DbSelectArea("BD4")
	BD4->(DbSetOrder(1))
	
	If cOrig == "1"
		aEven := oBrwEven:aCols
	ElseIf cOrig == "2"
		aEven := aBd6
	EndIf
	
	For nFor:= 1 to Len(aEven)
		
		If cOrig == "1"
			
			nPosPro := Ascan(oBrwPro:aCols, {|x| x[PLRETPOS("BE2_SEQUEN",oBrwPro:aHeader)] = oBrwEven:aCols[nFor][PLRETPOS("BYS_SEQUEN",oBrwEven:aHeader)]})
			
			If nPosPro > 0 .and.;
					oBrwPro:aCols[nPosPro][PLRETPOS("BE2_STATUS",oBrwPro:aHeader)] = "1" .AND.;
					BR8->(Msseek(xFilial("BR8")+oBrwEven:aCols[nFor][PLRETPOS("BYS_CODPAD",oBrwEven:aHeader)]+oBrwEven:aCols[nFor][PLRETPOS("BYS_CODPSA",oBrwEven:aHeader)])) .and.;
					BR8->BR8_LIMODO = "1" .AND.;
					BYO->(MsSeek(xFilial("BYO")+BR8->BR8_GRPLIM))
				
				nPos := Ascan(aDadLim,{|x|	x[1] = oBrwEven:aCols[nFor][PLRETPOS("BYS_CODIGO",oBrwEven:aHeader)] .AND.;
					x[2] = BR8->BR8_GRPLIM})
				
				If BD4->(MsSeek(xFilial("BD4")+PlsIntPad()+BYO->BYO_TABCOM+BR8->(BR8_CODPAD+BR8_CODPSA)+BYO->BYO_UNICOM))
					nValRef := BD4->BD4_VALREF
				Else
					nValRef := 0
				EndIf
				
				If nPos > 0
					
					aadd(aDadLim[nPos][3],{oBrwEven:aCols[nFor][PLRETPOS("BYS_CODPAD",oBrwEven:aHeader)]+oBrwEven:aCols[nFor][PLRETPOS("BYS_CODPSA",oBrwEven:aHeader)],;
						nValRef*oBrwPro:aCols[nPosPro][PLRETPOS("BE2_QTDPRO",oBrwPro:aHeader)]} )
					
				Else
					
					aadd(aDadLim,{	oBrwEven:aCols[nFor][PLRETPOS("BYS_CODIGO",oBrwEven:aHeader)],;
						BR8->BR8_GRPLIM,;
						{{	oBrwEven:aCols[nFor][PLRETPOS("BYS_CODPAD",oBrwEven:aHeader)]+oBrwEven:aCols[nFor][PLRETPOS("BYS_CODPSA",oBrwEven:aHeader)],;
						nValRef*oBrwPro:aCols[nPosPro][PLRETPOS("BE2_QTDPRO",oBrwPro:aHeader)]}}})
					
				EndiF
				
			EndIf
			
		ElseIf cOrig == "2"
			
			BD6->(DbGoTo(aBD6[nFor,1]))
			
			BYT->(DbSetOrder(1))
			If BYT->(MsSeeK(xFilial("BYT")+SubStr(cChaveGui,1,24)+aBD6[nFor,2]))
				While !BYT->(Eof()) .and.	BYT->(BYT_FILIAL + BYT_CODOPE + BYT_CODLDP + BYT_CODPEG + BYT_NUMERO + BYT_SEQUEN) ==;
						xFilial("BYT")+SubStr(cChaveGui,1,24)+aBD6[nFor,2]
					
					BR8->(DbSetOrder(1))
					BYO->(DbSetOrder(1))
					If 	BR8->(Msseek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO))) .and. BR8->BR8_LIMODO = "1" .AND. BYO->(MsSeek(xFilial("BYO")+BR8->BR8_GRPLIM))
						
						nPos := Ascan(aDadLim,{|x|	x[1] = BYT->BYT_CODIGO .And. x[2] = BR8->BR8_GRPLIM})
						
						If BD4->(MsSeek(xFilial("BD4")+PlsIntPad()+BYO->BYO_TABCOM+BR8->(BR8_CODPAD+BR8_CODPSA)+BYO->BYO_UNICOM))
							nValRef := BD4->BD4_VALREF
						Else
							nValRef := 0
						EndIf
						
						If  nPos > 0
							
							aadd(aDadLim[nPos][3],{BD6->(BD6_CODPAD+BD6_CODPRO),;
								nValRef*BD6->BD6_QTDPRO})
						Else
							aadd(aDadLim,{	BYT->BYT_CODIGO,;
								BR8->BR8_GRPLIM,;
								{{	BD6->(BD6_CODPAD+BD6_CODPRO),;
								nValRef*BD6->BD6_QTDPRO}}})
						Endif
					EndIf
					BYT->(DbSkip())
				Enddo
			EndIf
			
		EndIf
		
	Next
	
Return(aDadLim)

/*/{Protheus.doc} PLSABRANG
Verifica Abrangencia
@type function
@author daher
@since 06.12.07
@version 1.0
/*/
Function PLSABRANG(cAreaAbr,cLocalExec,cTpLocExec,cCdTbPd,cCodPro,aDadUsr,aDadRda,aCriticas)
	LOCAL nOrdBIA 		:= 0
	LOCAL nRecBIA 		:= 0
	LOCAL cCodRda 		:= ""
	LOCAL cAbrOpeRDA  	:= ""
	LOCAL cListAbrUsr 	:= ""
	LOCAL lRet	  		:= .T.
	LOCAL cOpeRda		:= PlsIntPad()
	LOCAL cAbranI 		:= ""
	LOCAL cAbranII	 	:= ""
	DEFAULT aCriticas 	:= {}
	DEFAULT aDadRda		:= {}
	
	cCodRda := IiF( Len(aDadRda) > 2 , aDadRda[2],"" )
	// Tratamento da abrangencia
	If !Empty(cAreaAbr) .And. PLSPOSGLO(PLSINTPAD(),__aCdCri026[1],__aCdCri026[2],cLocalExec,"0",cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri026[1]} )
		// Verifica se a area esta aberta
		If Select("BF7") == 0
			DbSelectArea("BF7")
		EndIf
		// Verifico se a dadrda foi informada
		If Len(aDadRda) >= 29 .And. !Empty(aDadRda[28])
			cOpeRda := aDadRda[28]
		EndIf
		
		nOrdBIA := BIA->( IndexOrd() )
		nRecBIA := BIA->( Recno() )
		
		If BIA->(FieldPos("BIA_OPEREL")) == 0 .Or. !SIX->(MsSeek("BIA2")) .Or. BIA->(FieldPos("BIA_OPEREL")) == 0 .Or. ;
				BIA->(FieldPos("BIA_ABRREL")) == 0
			
			If Len(aDadUsr) >= 65 .And. BA0->(FieldPos("BA0_ABRANG")) > 0 .And. BF7->(FieldPos("BF7_ABRREL")) > 0
				
				cAbrOpeRDA  := PLSRTABROP(cOpeRda)
				cListAbrUsr := PLSRTABRRL(aDadUsr)
				
				If !Empty(cAbrOpeRDA) .And. ! Empty(cListAbrUsr) .And. !(cAbrOpeRDA $ cListAbrUsr)
					lRet := .F.
					AaDd(aCriticas,{__aCdCri026[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
					AaDd(aCriticas,{"" ,STR0004,cListAbrUsr,"","",cCdTbPd,cCodPro})
					AaDd(aCriticas,{"" ,STR0005,cAbrOpeRDA+" - "+BF7->(Posicione("BF7",1,xFilial("BF7")+cAbrOpeRDA,"BF7_DESORI")),"","",cCdTbPd,cCodPro})
					
					// Alias e caminho da critica.
					PLSCOMPCRI(aCriticas,"BF7")
				EndIf
			EndIf
		Else
			If Len(aDadUsr) >= 65
				// meu usuario indo ate outra operadora ate outra operadora
				// a pessoa pode cadastrar a regra tanto na operadora que ele foi qto na operadora do usuario
				BIA->( DbSetOrder(2) )
				
				If BIA->( MsSeek( xFilial("BIA")+aDadUsr[37]+cOpeRda ) ) .Or. BIA->( MsSeek( xFilial("BIA")+aDadUsr[45]+cOpeRda ) ) .And. !Empty(BIA->BIA_ABRREL) .And. (Empty(BA1->BA1_DATREP) .or. ddatabase <=BA1->BA1_DATREP)
					cAbranI := BIA->BIA_ABRREL
				EndIf
				If BIA->( MsSeek( xFilial("BIA")+cOpeRda+aDadUsr[37] ) ) .Or. BIA->( MsSeek( xFilial("BIA")+cOpeRda+aDadUsr[45] ) ) .And. !Empty(BIA->BIA_ABRREL) .And. (Empty(BA1->BA1_DATREP) .or. ddatabase <=BA1->BA1_DATREP)
					cAbranII := BIA->BIA_ABRREL
				EndIf
				
				If ( !( AllTrim(cAreaAbr) $ cAbranI ) .And. !Empty(cAbranI) ) .Or. ( !( AllTrim(cAreaAbr) $ cAbranII ) .And. !Empty(cAbranII) )
					lRet := .F.
					AaDd(aCriticas,{__aCdCri026[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
					AaDd(aCriticas,{"",STR0004,cAreaAbr,"","",cCdTbPd,cCodPro})
					AaDd(aCriticas,{"",STR0005,BIA->BIA_ABRREL,"","",cCdTbPd,cCodPro})
					
					// Alias e caminho da critica.
					PLSCOMPCRI(aCriticas,"BIA")
				EndIf
				
			EndIf
		EndIf
		
		BIA->( DbSetOrder(nOrdBIA) )
		BIA->( DbGoTo(nRecBIA) )
	EndIf
Return( { lRet,aCriticas } )

/*/{Protheus.doc} PLSLOCRDA
Pegar os locais de atendimento da rda
@type function
@author alexander
@since 11.09.08
@version 1.0
/*/
Function PLSLOCRDA(cCodRda,cOpeSol,cCodLoc)
	LOCAL aLocais := {}
	DEFAULT cCodLoc	:= ""
	// Pegando os Locais de atendimentos da rda do solicitante
	BB8->( DbSetOrder(1) )//BB8_FILIAL + BB8_CODIGO + BB8_CODINT + BB8_CODLOC + BB8_LOCAL
	
	If !empty(cCodLoc) .and. BB8->( MsSeek(xFilial("BB8")+cCodRda+cOpeSol+cCodLoc) )
		
		AaDd(aLocais,{BB8->BB8_CODLOC,BB8->BB8_LOCAL})
		
	ElseIf BB8->( MsSeek(xFilial("BB8")+cCodRda) )
		
		While ! BB8->(Eof()) .And. BB8->(BB8_FILIAL+BB8_CODIGO) == xFilial("BB8")+cCodRda
			
			AaDd(aLocais,{BB8->BB8_CODLOC,BB8->BB8_LOCAL})
			
			BB8->(DbSkip())
			
		Enddo
	Endif
Return(aLocais)

/*/{Protheus.doc} PLSLOCESP
Verifica Local e Especialidade da Rda (Profissional)
@type function
@author tuliocesar
@since 11.09.08
@version 1.0
/*/
Function PLSLOCESP(cOpeRda,cCodRda,cCdTbPd,cCodPro,aDadRDA,cTipo,aDadUsr,cLOCALExec,;
		cCodEsp,cCodLoc,lCheck,aLocais,dData,lAutorizado,aRet,aOldRet,;
		aRetMed,lFlag,cEspCri,lVldXML )
	LOCAL nFor		:= 0
	LOCAL nPos 		:= 0
	LOCAL lRet		:= .F.
	LOCAL I			:= 0
	DEFAULT aRet	:= {}
	DEFAULT lFlag   := .F.
	DEFAULT aRetMed := {}
	DEFAULT aOldRet := {}
	DEFAULT cEspCri	:= ""
	DEFAULT lVldXML	:= .F.
	
	
	// Validacao na MDD
	aRetMed := PLSAUTPMDD(cOpeRda,cCodRda,cCdTbPd,cCodPro,aDadRDA,cTipo,aDadUsr,cLOCALExec,cCodEsp,cCodLoc,lCheck,aLocais,dData,NIL,NIL,NIL,NIL,NIL,,cEspCri,lVldXML)
	
	If !aRetMed[1]
		If lAutorizado
			aRet := aClone(aRetMed)
		Else
			// Se o aRet estiver vazio, assume o retorno da PLSAUTPMDD
			aRet := aClone(aRetMed)
			If len(aRet) > 0
				For nFor:=1 To Len(aRetMed[2])
					nPos := Ascan(aRet[2],{|x| x[1]+x[2]+x[7] == aRetMed[2,nFor,1]+aRetMed[2,nFor,2]+aRetMed[2,nFor,7]})
					If nPos == 0
						AaDd(aRet[2],aRetMed[2,nFor])
					EndIf
				Next
			Else
				aRet := aClone(aRetMed)
			Endif
			
		EndIf
	Else
		If lFlag
			If !aRet[1]
				//Ja existem criticas vinda de outros niveis não posso apaga-las
				If  !aRetMed[1]
					For i:=1 to Len(aRetMed[2])
						AaDD(aRet[2],aRetMed[2,i])
					Next i
				Endif
			EndIf
		Else
			aRet := aClone(aOldRet)
		EndIf
		If Len(aCodCri)>0 .AND. GetNewPar("MV_PLSCTES","0") == "1"
			// Esse tramento se faz necessario devido o parametro MV_PLSCTES esta ativado foi feito a liberação porem o acriticas de especialidasde anteriores coninua e preciso limpa-las
			aOldRet  := {.F.,{}}
			lAnterior:=.F.
			
			For i:=1 to Len(aCodCri)
				If !Empty(aCodCri[i,1])
					If !PLSCHKExi(aOldRet[2],aCodCri[i,1]+aCodCri[i,7]) .and. !aCodCri[i,1] $ "006|007" // Preciso retirar a 007 pois o plsctes esta ativado e no final preciso exibir as outras critias
						lAnterior:=.T.
						aadd(aOldRet[2],aCodCri[i])
					Else
						lAnterior:=.F.
					Endif
				Else
					If lAnterior
						aadd(aOldRet[2],aCodCri[i])
					Endif
				Endif
			Next i
			aCodCri		 := aClone(aOldRet[2])
		Endif
		
		lRet := .T.
	EndIf
Return( lRet )

/*/{Protheus.doc} PLRELIBI
Veririfica se veio de uma liberacao e retira no sql
@type function
@author tuliocesar
@since 10.10.09
@version 1.0
/*/
Function PLRELIBI(nRegBD6)
	LOCAL cSQL 		 := ""
	LOCAL cChvBE2Aux := ""
	LOCAL nRecBD6 := BD6->( Recno() )
	LOCAL nRecBEA := BEA->( Recno() )
	// Se veio de uma liberacao exclui o item da liberacao
	BD6->( DbGoto(nRegBD6) )
	If BD6->(FieldPos("BD6_NRLBOR")) > 0
		BEA->( DbSetOrder(1) ) //BEA_FILIAL + BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT
		If BEA->( MsSeek( xFilial("BEA")+BD6->BD6_NRLBOR ) )
			
			BE2->(DbSetOrder(6)) //BE2_FILIAL + BE2_OPEMOV + BE2_ANOAUT + BE2_MESAUT + BE2_NUMAUT + BE2_CODPAD + BE2_CODPRO
			cChvBE2Aux := BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT) + BD6->BD6_CODPAD + BD6->BD6_CODPRO
			If At('BE2_DENREG',BE2->(IndexKey()) ) > 0 .And. At('BE2_FADENT',BE2->(IndexKey()) ) > 0
				cChvBE2Aux += BD6->BD6_DENREG + Space( TamSx3("B05_CODIGO")[1]-Len(BD6->BD6_DENREG) ) + BD6->BD6_FADENT
			EndIf
			If BE2->(MsSeek( xFilial("BE2") + cChvBE2Aux))
				cSQL += "BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_CODPAD+BD6_CODPRO <> '"+AllTrim(BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI)+BE2->(BE2_CODPAD+BE2_CODPRO))+"' AND "
			Endif
		EndIf
	EndIf
	BD6->( DbGoto(nRecBD6) )
	BEA->( DbGoto(nRecBEA) )
Return(cSQL)

/*/{Protheus.doc} PLVLDRESHO
Validacoes do Resumo
@type function
@author tuliocesar
@since 17.07.20
@version 1.0
/*/
Function PLVLDRESHO(cNumPeg,cLocalExec,cTipoGrv,dDtAlta,cTipFat,lHonor,cMatric,cOrigem,;
		cLibEsp,cAuditoria,cNumImp,dDatPro,aItens,aMatBd6,aEventosAut,aEventosNeg,;
		aCriticas,aDadIte,PLSFLOGX,lDetalhe,cCodRda, cCodEsp, cSubEsp, cCodLoc, cLocal, cOpeOri, cCodPla)

	LOCAL nFor2   		:= 0
	LOCAL nFor	  		:= 0
	LOCAL nPos			:= 0
	LOCAL cCodCri 		:= ""
	LOCAL cSeqMov 		:= ""
	LOCAL cCodPad 		:= ""
	LOCAL cCodPro 		:= ""
	LOCAL lEquipe 		:= .F.
	LOCAL lRet	  		:= .F.
	LOCAL cCodTab   	:= ""
	LOCAL cAliasTab 	:= ""
	LOCAL cOpeMov 		:= PlsIntPad()

	DEFAULT cLibEsp		:= "0"
	DEFAULT cAuditoria	:= "0"
	DEFAULT cNumImp		:= ""
	DEFAULT PLSFLOGX 	:= ""
	DEFAULT dDatPro		:= cTod("")
	DEFAULT aEventosAut := {}
	DEFAULT aEventosNeg := {}
	DEFAULT aCriticas   := {}
	DEFAULT aDadIte		:= {}
	DEFAULT aMatBd6		:= {}
	DEFAULT lDetalhe	:= .T.
	DEFAULT cCodEsp		:= ""
	DEFAULT cSubEsp		:= ""
	DEFAULT cCodLoc		:= ""
	DEFAULT cLocal		:= ""
	
	// aItens
	For nFor2 := 1 To Len(aItens)
		cSeqMov := PLSRETDAD(aItens[nFor2],"SEQMOV")
		cCodPad := PLSRETDAD(aItens[nFor2],"CODPAD")
		cCodPro := PLSRETDAD(aItens[nFor2],"CODPRO")
		aTpPIte	:= PLSRETDAD(aItens[nFor2],"ATPPAR",{})
		cDente 	:= PLSRETDAD(aItens[nFor2],"DENTE","")
		cFace  	:= PLSRETDAD(aItens[nFor2],"FACE","")
		cTissVer	:= PLSTISSVER()//PLSRETDAD(aItens[nFor2],"TISSVER","")
		
		// Se tem equipe no item do resumo
		lEquipe := Len(aTpPIte)>0
		If lEquipe
			
			aVetTab := PLSRETTAB(cCodPad,cCodPro,dDatPro,cOpeMov,cCodRda,cCodEsp,cSubEsp,cCodLoc + cLocal,dDatPro,"1",cOpeOri,cCodPla,"2","1")
			
			If aVetTab[1]
				cAliasTab := aVetTab[4]
				aCompo := PLSCOMEVE(aVetTab[3],cCodPad,cCodPro,cOpeMov,dDatPro)
				cCodTab   := aCompo[1][15]
			Endif
			
			lPart := .F.
			For nFor := 1 To Len(aTpPIte)
			
				If cTissVer < "3" .AND. Empty(aTpPIte[nFor,1]) .And. PLSPOSGLO(cOpeMov,__aCdCri099[1],__aCdCri099[2],cLOCALExec)
					cCodCri := __aCdCri099[1]
					lPart := .T.
					exit
				EndIf
				
				If !Empty(aTpPIte[nFor,1]).AND. PLSPOSGLO(cOpeMov,__aCdCri175[1],__aCdCri175[2],cLOCALExec)

					If !Empty(cCodTab) .and. PLSCHKGPA(cOpeMov,cCodTab,cCodPad,cCodPro,alltrim(aTpPIte[nFor][1]),,dToc(Date()))
						lPart := .T.
					Endif
					
				Else
					lPart := .T.
				Endif
				
				If !lPart .AND. PLSCHKCRI({'BAU',cCodRDA,__aCdCri175[1]})
					cCodCri := __aCdCri175[1]
				Endif
				
				If !Empty(cCodCri)
					AaDd( aCriticas,{cSeqMov,cCodCri,PLSBCTDESC(),cCodPad,cCodPro,cDente,cFace} )
					cCodCri := ""
				EndIf
				
				If lHonor
					lPart := .F.
				EndIf
			Next
			
		EndIf
		
	Next
	
	If Len(aCriticas) == 0
		lRet := .T.
	Endif
	
Return( {lRet,nPos,cSeqMov} )

/*/{Protheus.doc} PLSCALCPER
Faz o calculo da periodicidade de acordo com os parametros
@type function
@author tuliocesar
@since 26.03.10
@version 1.0
/*/
Function PLSCALCPER(cUniPer,dData,dUltimo,nPerioPer,cUltimo,cProximo,cHora)
	Local lCritica		:= .F.
	Local lRet 			:= .T.
	Local dPeriOk		:= CtoD("")
	Local cHorPOk		:= ""
	Local nAno			:= 0
	Local nMes			:= 0
	Local lDiaOk      	:= .F.
	Local nResult		:= 0
	DEFAULT cUniPer 	:= ""
	DEFAULT dData		:= CtoD("")
	DEFAULT dUltimo 	:= ""
	DEFAULT nPerioPer	:= 0
	DEFAULT cUltimo 	:= ""
	DEFAULT cProximo 	:= ""
	DEFAULT	cHora		:= ""
	
	if len(dUltimo)==14
		dUltimo := left(dUltimo,12)
	endIf
	
	
	If cUniPer = "1"
		
		If !(FunName() == "PLSA300" .AND. cHora < StrTran(cHorPOk, ":", ""))
			dPeriOk := Stod(Left(dUltimo, 8))
			cHorPOk := Right(dUltimo, 4)
			
			SomaDiaHor(@dPeriOk,@cHorPOk,nPerioPer)
			
			if dtos(dData)+left(StrTran(cHora, ":", ""),4) <= dtos(dPeriOk)+StrTran(cHorPOk, ":", "")
				cUltimo  := Dtoc(Stod(Left(dUltimo, 8))) + " - " +;
					Trans(Right(dUltimo, 4), "@R 99:99")
				cProximo := Dtoc(dPeriOk) + " - " + cHorPOk
				lRet	  := .F.
				lCritica := .T.
			Endif
		Else
			// Caso a chamada vier do PLSA300 e a hora selecionada for menor	que a
			// ultima hora que houve um agendamento medico, validaremos a hora no
			// sentido inverso.
			SomaDiaHor(@dPeriOk,@cHorPOk,(nPerioPer*-1))
			if dtos(dData)+left(StrTran(cHora, ":", ""),4) <= dtos(dPeriOk)+StrTran(cHorPOk, ":", "")
				cUltimo  := Dtoc(Stod(Left(dUltimo, 8))) + " - " +;
					Trans(Right(dUltimo, 4), "@R 99:99")
				cProximo := Dtoc(dPeriOk) + " - " + cHorPOk
				lRet	  := .F.
				lCritica := .T.
			Endif
		EndIf
	ElseIf cUniPer = "2"
		nResult := (dData - Stod(dUltimo))
		If nResult < nPerioPer
			IF !(FunName() == "PLSA300" .AND. nResult < 0)
				cUltimo  := Dtoc(Stod(dUltimo))
				cProximo := Dtoc(Stod(dUltimo) + nPerioPer)
				lRet  := .F.
				lCritica := .T.
			Else
				// Caso a chamada vier do PLSA300 e a diferenca for negativa, corresponde
				// que houve um agendamento médico posterior a data que está sendo trata_
				// da. Logo a validação fica invertida para tras.
				nResult := (nResult * -1) // Transforma nResult em Positivo
				If nResult < nPerioPer
					cUltimo  := Dtoc(Stod(dUltimo) - nPerioPer)
					cProximo := Dtoc(Stod(dUltimo))
					lRet  := .F.
					lCritica := .T.
				EndIf
			EndIf
		Endif
		
	ElseIf cUniPer = "3"
		
		IF !(FunName() == "PLSA300" .AND. DToS(dData) < dUltimo)
			nMes := Val(Subs(dUltimo, 5, 2)) + nPerioPer
			nAno := Val(Left(dUltimo, 4))
			If nMes > 12
				nAno += Int(nMes / 12)
				nPeriodo := 12	// Comeco em 12 pois o mes passara de 12
				While .T.
					nPeriodo += 12	// Somo 12 para ir ao proximo ano
					If nMes < nPeriodo	// Caso o mes seja menor que esse periodo calculo a diferenca
						nMes := 12 - (nPeriodo - nMes)
						Exit
					Endif
				EndDo
			Endif
			
			// Tratamento caso a data para execucao do proximo procedimento (periodicidade) seja no Mes 12 e Ano |
			// diferente do ano da data base. Isso impedira o retorno de data invalida gerada pelo calculo acima |
			If nMes == 0
				nMes := 12
				nAno := nAno - 1
			EndIf
			
			cProximo := AjusDiaPer(Right(AllTrim(dUltimo), 2),StrZero(nMes, 2),Str(nAno, 4)  )
			
			lDiaOk := .T.
			If nAno = Year(dData) .And. Month(dData) <= nMes
				lDiaOk := Day(dData) >= Val(Right(AllTrim(dUltimo), 2))
			Endif
			If PLSDIFANOS(	Left(dUltimo, 4),Subs(dUltimo, 5, 2),;
					Left(Dtos(dData), 4),StrZero(Month(dData), 2),"M") < nPerioPer .Or.;
					! lDiaOk
				cUltimo := Dtoc(Stod(dUltimo))
				lRet 	:= .F.
				lCritica:= .T.
			Endif
		Else
			// Caso a chamada vier do PLSA300 e a data selecionada for menor	que a
			// ultima data que houve um agendamento medico, validaremos o Mes no
			// sentido inverso.
			nMes := Val(Subs(dUltimo, 5, 2)) - nPerioPer
			nAno := Val(Left(dUltimo, 4))
			If nMes < 1
				nAno -= Int( ((12-Val(Subs(dUltimo, 5, 2)))+nPerioPer)/12 )
				nPeriodo := 12	// Comeco em 12 pois o mes passara de 12
				While .T.
					nPeriodo -= 12	// Somo 12 para ir ao proximo ano
					If nMes < nPeriodo .OR. nMes == 0	// Caso o mes seja menor que esse periodo calculo a diferenca
						nMes := 12 - (nPeriodo - nMes)
						Exit
					Endif
				EndDo
			Endif
			cProximo := Right(AllTrim(dUltimo), 2) + "/" + StrZero(nMes, 2) + "/" + Str(nAno, 4)
			
			lDiaOk := .T.
			If nAno = Year(dData) .And. Month(dData) <= nMes
				lDiaOk := Day(dData) <= Val(Right(AllTrim(dUltimo), 2))
			Endif
			If (PLSDIFANOS(	Left(dUltimo, 4),Subs(dUltimo, 5, 2),;
					Left(Dtos(dData), 4),StrZero(Month(dData), 2),"M")*-1) < nPerioPer .Or.;
					! lDiaOk
				cProximo := Dtoc(Stod(dUltimo))
				cUltimo 	:= Right(AllTrim(dUltimo), 2) + "/" + StrZero(nMes, 2) + "/" + Str(nAno, 4)
				lRet 		:= .F.
				lCritica	:= .T.
			Endif
		EndIf
		
	ElseIf cUniPer = "4"
		lDiaOk   := .T.
		lMesOk   := .T.
		IF !(FunName() == "PLSA300" .AND. DToS(dData) < dUltimo)
			cProximo := Right(AllTrim(dUltimo), 2) + "/" +;
				Subs(AllTrim(dUltimo), 5, 2) + "/" +;
				Str(Val(Left(dUltimo, 4)) + nPerioPer, 4)
			If Month(dData) <= Val(Subs(cProximo, 5, 2)) .And.;
					Year(dData) = Val(Right(cProximo, 4))
				lDiaOk := Day(dData) >= Val(Right(AllTrim(dUltimo), 2))
				lMesOk := Month(dData) = Val(Subs(AllTrim(dUltimo), 5, 2))
			Endif
			If (Year(dData) - Val(Left(dUltimo, 4))) < nPerioPer .Or. (! lDiaOk .Or. ! lMesOk)
				cUltimo := Dtoc(Stod(dUltimo))
				lRet	:= .F.
				lCritica:= .T.
			Endif
		Else
			// Caso a chamada vier do PLSA300 e a data selecionada for menor	que a
			// ultima data que houve um agendamento medico, validaremos o Ano no
			// sentido inverso.
			cProximo := Right(AllTrim(dUltimo), 2) + "/" +;
				Subs(AllTrim(dUltimo), 5, 2) + "/" +;
				Str(Val(Left(dUltimo, 4)) - nPerioPer, 4)
			If Month(dData) >= Val(Subs(cProximo, 5, 2)) .And.;
					Year(dData) == Val(Right(cProximo, 4))
				lDiaOk := Day(dData) <= Val(Right(AllTrim(dUltimo), 2))
				lMesOk := Month(dData) <= Val(Subs(AllTrim(dUltimo), 5, 2))
			Endif
			If (Val(Left(dUltimo, 4)) - Year(dData)) < nPerioPer .Or. (! lDiaOk .Or. ! lMesOk)
				cProximo := Dtoc(Stod(dUltimo))
				cUltimo := Right(AllTrim(dUltimo), 2) + "/" + Subs(AllTrim(dUltimo), 5, 2) + "/" + Str(Val(Left(dUltimo, 4)) - nPerioPer, 4)
				lRet	:= .F.
				lCritica:= .T.
			Endif
		EndIf
	ElseIf ! Empty(dUltimo)
		cUltimo 	:= Dtoc(Stod(dUltimo))
		cProximo 	:= STR0035 //"Sem Permissao"
		lRet		:= .F.
		lCritica 	:= .T.
	Endif
	
Return({lRet,lCritica})

/*/{Protheus.doc} PLSCarDias
Calcula os dias de acordo com carencia e unidade...
@type function
@author tuliocesar
@since 07.07.01
@version 1.0
/*/
Static Function PLSCalcDia(nQuanti,cUnid,cTipo)
	LOCAL nDias := 0
	DEFAULT cTipo := '1'
	
	// Testa unidade...
	If cTipo == "1"
		If     cUnid == "1" //Dia
			nDias := nQuanti
			
		ElseIf cUnid == "2" //Mes
			nDias := 30 * nQuanti
			
		ElseIf cUnid == "3" //Ano
			nDias := 365 * nQuanti
			
		Endif
	Elseif cTipo == "2"
		If     cUnid == "1" .or. cUnid =="2" //Dia ou horas
			nDias := nQuanti
			
		ElseIf cUnid == "3" //Mes
			nDias := 30 * nQuanti
			
		ElseIf cUnid == "3" //Ano
			nDias := 365 * nQuanti
			
		Endif
	Endif
	
Return(nDias)

/*/{Protheus.doc} PLSVLDPRI
Valida procedimentos pre-requisitados...
@type function
@author tuliocesar
@since 24/11/10
@version 1.0
/*/
Function PLSVLDPRE(	cCid,cLOCALExec,aCodsProcs,aDadUsr,dDatPro,lRPC,cOpeRDA,cCodRDA,cCodPad,;
		cCodProc,cSequen,aRet,cFace,cDenReg,nRegBD6,cNumeroGuia,cProRel,nPrPrRl)
	LOCAL __aNiveis
	LOCAL nNiveis
	LOCAL nFor
	LOCAL nAux
	LOCAL nInd
	LOCAL lRet      := .T.
	LOCAL cSQL
	LOCAL lExiste   := .F.
	LOCAL lFlag     := .F.
	LOCAL aProcInc  := {}
	LOCAL cCdTbPd   := ""
	LOCAL cCodPro   := ""
	LOCAL _cCdTbPd  := ""
	LOCAL _cCodPro  := ""
	LOCAL _cDenReg  := ""
	LOCAL _cFace    := ""
	LOCAL cCodAux   := ""
	LOCAL cChave    := ""
	LOCAL cChave2   := ""
	LOCAL nOrdBA0   := BA0->(IndexOrd())
	LOCAL nRecBA0   := BA0->(Recno())
	LOCAL nOrdBR8   := BR8->(IndexOrd())
	LOCAL nRecBR8   := BR8->(Recno())
	LOCAL nOrdBA9   := BA9->(IndexOrd())
	LOCAL nRecBA9   := BA9->(Recno())
	LOCAL bRest     := { || BR8->(DbSetOrder(nOrdBR8)), BR8->(DbGoTo(nRecBR8)), BA9->(DbSetOrder(nOrdBA9)), BA9->(DbGoTo(nRecBA9)), BA0->(DbSetOrder(nOrdBA0)), BA0->(DbGoTo(nRecBA0)) }
	LOCAL nPos
	LOCAL cTratLim
	LOCAL nLimCH
	LOCAL aCompo
	LOCAL nQtdCH    := 0
	LOCAL cCodTab 	:= ""
	LOCAL cAno    	:= ""
	LOCAL cMes    	:= ""
	LOCAL cOpeMov 	:= PLSINTPAD()
	LOCAL nQtd  	:= 1
	LOCAL nDias		:= 0
	LOCAL cChave3   := ""
	LOCAL cChave4   := ""
	LOCAL cCodCri	:= ""
	LOCAL cVldMatVid := GetNewPar("MV_PLSMTVD", "1")
	LOCAL lPreReq   := .F.
	LOCAL nP 		:= 0
	DEFAULT dDatPro := dDataBase
	DEFAULT lRPC	:= .F.
	DEFAULT cOpeRDA := ""
	DEFAULT cCodRDA := ""
	DEFAULT cCodPad := ""
	DEFAULT cCodProc:= ""
	DEFAULT cSequen := ""
	DEFAULT aRet	:= {.T.}
	DEFAULT cFace	:= ""
	DEFAULT	cDenReg := ""
	DEFAULT cProRel := ""
	DEFAULT nPrPrRl := 0
	DEFAULT nRegBD6	:= 0
	DEFAULT cNumeroGuia := ""
	
	If Empty(dDatPro)
		dDatPro := dDataBase
	Endif
	// Se for usuario de intercambio nao faz nada
	If Len(aDadUsr)>1 .And. Len(aDadUsr)>=45 .And. aDadUsr[45] != PlsIntPaD()
		Return(aRet)
	EndIf
	
	// Se o Registro ja foi auditado, nao verifica novamente...
	If nRegBD6 > 0
		If BD6->(FieldPos("BD6_AUDITA")) > 0
			If !Empty(cNumeroGuia) .and. BD6->BD6_AUDITA == "1"
				Return(aRet)
			Endif
		Endif
	Endif
	
	// Especificos odontologico.
	If !lFlag .and. PLSALIASEXI("B05") .and. PLSALIASEXI("B0N") .and. Iif(Len(aDadUsr)>=1,aDadUsr[1],.F.)
		cCdTbPd   := cCodPad
		cCodPro   := cCodProc
		lFlag     := .F.
		
		// Incompatibilidade no nivel de procedimento
		BR8->(DbSetOrder(1))
		If BR8->(FieldPos("BR8_ODONTO")) > 0 .and. BR8->(MsSeek(xFilial("BR8")+cCdTbPd+cCodPro))  .and. BR8->BR8_ODONTO == '1'
			
			// Seleciona os pre-requisitos do procedimento atual.
			If !lFlag .and. !Empty(cDenReg)
				cSQL := "SELECT B0N_CODPAD, B0N_CODPSA, B0N_DENREG, B0N_QTDMIN, B0N_UNIMIN, B0N_QTDMAX, B0N_UNIMAX "
				If B0N->(FieldPos("B0N_PRERGU")) > 0
					cSQL += ", B0N_PRERGU "
				EndIf
				
				CSQL += "FROM "+RetSqlName("B0N")+" WHERE "
				cSQL += "B0N_FILIAL = '"+xFilial("B0N")+"' AND "
				cSQL += "B0N_CHVPAD = '"+cCdTbPd+"' AND "
				cSQL += "B0N_CHVPSA = '"+cCodPro+"' AND "
				cSQL += "B0N_CHVREG = '"+cDenReg+"' AND "
				
				cSQL += RetSqlName("B0N")+".D_E_L_E_T_ <> '*' "
				PLSQuery(cSQL,"PLSVLDPRE")
				
				While !PLSVLDPRE->(Eof())
					
					If Len(aCodsProcs) > 0
						For nP := 1 To Len(aCodsProcs)
							If B0N->(FieldPos("B0N_PRERGU")) > 0 .And. PLSVLDPRE->B0N_PRERGU == "1"
								If aCodsProcs[nP][1]+aCodsProcs[nP][2] == PLSVLDPRE->B0N_CODPAD+PLSVLDPRE->B0N_CODPSA
									lPreReq := .T.
									Exit
								Else
									lPreReq := .F.
								EndIf
							Else
								lPreReq := .F.
							EndIf
						Next nP
					EndIf
					
					If !lPreReq
						//Periodo maximo em dias que o historico pode ser consultado para verificação de pre-requisitos.
						nDiasMax 	:= PLSCalcDia(PLSVLDPRE->B0N_QTDMAX,PLSVLDPRE->B0N_UNIMAX)
						
						// Verifica os pre-requisitos foram executados dentro dos prazos previstos.
						cSQL := "SELECT BD6_DATPRO, BD6_CODPAD,BD6_CODPRO,BD6_DENREG,BD6_CODOPE,BD6_CODLDP,BD6_CODPEG,BD6_NUMERO "
						cSQL += "FROM "+RetSqlName("BD6")+" WHERE "
						cSQL += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
						cSQL += "BD6_OPEUSR = '"+Subs(aDadUsr[2],atCodOpe[1],atCodOpe[2])+"' AND "
						
						If cVldMatVid == "2"	// Utiliza matricua da vida.
							cSQL += "BD6_MATVID = '"+aDadUsr[5]+"' AND "
							
						Else	// Utiliza verificação pela matricula do contrato.
							cSQL += "BD6_CODEMP = '"+Subs(aDadUsr[2],atCodEmp[1],atCodEmp[2])+"' AND "
							cSQL += "BD6_MATRIC = '"+Subs(aDadUsr[2],atMatric[1],atMatric[2])+"' AND "
							cSQL += "BD6_TIPREG = '"+Subs(aDadUsr[2],atTipReg[1],atTipReg[2])+"' AND "
							cSQL += "BD6_DIGITO = '"+Subs(aDadUsr[2],atDigito[1],atDigito[2])+"' AND "
							
						Endif
						cSQL += "BD6_CODPAD = '"+PLSVLDPRE->B0N_CODPAD+"' AND "
						cSQL += "BD6_CODPRO = '"+PLSVLDPRE->B0N_CODPSA+"' AND "
						cSQL += "BD6_DENREG = '"+PLSVLDPRE->B0N_DENREG+"' AND "
						
						// Se nDiasMax == 0 significa que deve olhar para todos historico, sem limitecao de periodo.
						If nDiasMax > 0
							cSQL += "BD6_DATPRO > '"+dtos(dDatPro-nDiasMax)+"' AND "
						Endif
						
						cSQL += "( BD6_FASE = '3' OR BD6_FASE = '4') AND "
						If ExistBlock("PLPERSIT")
							cSQL += ExecBlock("PLPERSIT",.F.,.F.)
							cSQL += " AND  "
						Else
							cSQL += "( ( BD6_SITUAC = '1' ) OR ( BD6_SITUAC = '3' AND BD6_LIBERA = '1') )  AND BD6_STATUS <> '0' AND  "
						EndIf
						
						If FindFunction("PlReChvEst")
							aRetAux  := PlReChvEst("BD6",.T.,.F.,.T.,.F.)
							cSQL     += aRetAux[1]
						Endif
						cSQL += RetSqlName("BD6")+".D_E_L_E_T_ <> '*' "
						PLSQuery(cSQL,"PLSVLDGUI")
						
						// Se nao encontrou o procedimento no historio, significa que o pre-requisito nao foi atendido.
						// Adiciona o procedimento na matriz de criticas.
						If PLSVLDGUI->(Eof())
							Aadd(aProcInc,{	cCdTbPd,;
								cCodPro,;
								PLSVLDPRE->B0N_CODPAD,;
								PLSVLDPRE->B0N_CODPSA,;
								PLSVLDPRE->B0N_DENREG,;
								cDenReg,;
								"",;
								"",;
								"",;
								cSequen,;
								"1"})	// Nao encontrado dentro do periodo maximo
						Else
							// Encontrou no historico dentro do periodo maximo. Agora preciso verificar se esta dentro do periodo minimo.
							While !PLSVLDGUI->(Eof())
								nDiasMin 	:= PLSCalcDia(PLSVLDPRE->B0N_QTDMIN,PLSVLDPRE->B0N_UNIMIN) 	// Calcula em dias
								
								If (dTos(PLSVLDGUI->BD6_DATPRO) > dtos(dDatPro-nDiasMin)) // Analisa validade da regra.
									aadd(aProcInc,{	cCdTbPd,;
										cCodPro,;
										PLSVLDGUI->BD6_CODPAD,;
										PLSVLDGUI->BD6_CODPRO,;
										PLSVLDGUI->BD6_DENREG,;
										cDenReg,;
										PLSVLDGUI->BD6_DATPRO+nDiasMin,;
										"",;
										"",;
										cSequen,;
										"2"})	// Nao atende ao periodo minimo.
								Endif
								
								PLSVLDGUI->( dbSkip() )
							Enddo
						Endif
						
						// Fecha area de trabalho temporaria.
						PLSVLDGUI->( dbCloseArea() )
					Endif
					PLSVLDPRE->( dbSkip() )
				Enddo
				
				PLSVLDPRE->(DbCloseArea())
			Endif
		Endif
	Endif
	
	// Se nao encontrar os pre-requisitos, aplica a critica.
	If Len(aProcInc) > 0
		lRet := .F.
		BR8->(DbSetOrder(1))
		For nFor := 1 To Len(aProcInc)
			If aProcInc[nFor][11] == "1" // Não encontrou no periodo maximo.
				// Este procedimento pre-requisito não foi encontrado dentro do periodo maximo exigido.
				PLSPOSGLO(PLSINTPAD(),__aCdCri179[1],__aCdCri179[2],cLOCALExec)
				cCodCri := __aCdCri179[1]
				
			Elseif aProcInc[nFor][11] == "2"
				// Este procedimento pre-requisito não foi encontrado dentro do periodo minimo exigido.
				PLSPOSGLO(PLSINTPAD(),__aCdCri190[1],__aCdCri190[2],cLOCALExec,NIL,NIL,"1")
				cCodCri := __aCdCri190[1]
				
				// Inserir texto " @data
			Endif
			aadd(aCodCri,{cCodCri,AllTrim(PLSBCTDESC()) + " [" + AllTrim(aProcInc[nFor][4]) + "]","",BCT->BCT_NIVEL,BCT->BCT_TIPO,aProcInc[nFor][1],aProcInc[nFor][2],aProcInc[nFor][10],aProcInc[nFor]})
			
			BR8->(MsSeek(xFilial("BR8")+aProcInc[nFor,1]+aProcInc[nFor,2]))
			If !Empty(aProcInc[nFor,6])
				aadd(aCodCri,{""   ,STR0110+allTrim(BR8->BR8_CODPSA)+STR0144+alltrim(aProcInc[nFor,6])+")" + " [" + AllTrim(aProcInc[nFor][4]) + "]",AllTrim(BR8->BR8_DESCRI),"","",aProcInc[nFor,1],aProcInc[nFor,2],aProcInc[nFor][10],aProcInc[nFor]})
			Else
				aadd(aCodCri,{""   ,STR0110+allTrim(BR8->BR8_CODPSA)+")" + " [" + AllTrim(aProcInc[nFor][4]) + "]",AllTrim(BR8->BR8_DESCRI),"","",aProcInc[nFor,1],aProcInc[nFor,2],aProcInc[nFor][10],aProcInc[nFor]})
			Endif
			
			BR8->(MsSeek(xFilial("BR8")+aProcInc[nFor,3]+aProcInc[nFor,4]))
			If !Empty(aProcInc[nFor,5])
				aadd(aCodCri,{""   ,STR0145+allTrim(aProcInc[nFor,4])+STR0113+allTrim(aProcInc[nFor,5])+")",AllTrim(BR8->BR8_DESCRI),"","",aProcInc[nFor,1],aProcInc[nFor,2],aProcInc[nFor][10],aProcInc[nFor]})
			Else
				aadd(aCodCri,{""   ,STR0145+allTrim(aProcInc[nFor,4])+")",AllTrim(BR8->BR8_DESCRI),"","",aProcInc[nFor,1],aProcInc[nFor,2],aProcInc[nFor][10],aProcInc[nFor]})
			Endif
			
			// Se for critica pelo periodo minimo, exibe quando podera ser feita.
			If aProcInc[nFor][11] == "2"
				aadd(aCodCri,{""   ,STR0146,dtoc(aProcInc[nFor][7]),"","",aProcInc[nFor,1],aProcInc[nFor,2],aProcInc[nFor][10],aProcInc[nFor]})
			Endif
		Next
		Eval(bRest)
		aRet := {.F.,aCodCri,"1",cCodPad+cCodProc}
	Endif
	
	Eval(bRest)
Return(aRet)

/*/{Protheus.doc} PLSVLDLUS
Valida procedimentos quantidade de us
@type function
@author tuliocesar
@since 24/11/10
@version 1.0
/*/
Function PLSVLDLUS( cCid,cLOCALExec,aCodsProcs,aDadUsr,dDatPro,lRPC,cOpeRDA,cCodRDA,cCodPad,;
		cCodProc,cSequen,aRet,cFace,cDenReg,nRegBD6,cNumeroGuia,cProRel,nPrPrRl,;
		cAno, cMes, cSubEsp, nQtd, cPadInt, cCodEsp, cCodLoc, cRegAte, nPrPrRl,;
		aValAcu, cHora, aDadRda, cTipo, cPadCon, aRdas)
	LOCAL nFor
	LOCAL nAux
	LOCAL lRet      := .T.
	LOCAL cSQL
	LOCAL aProcInc  := {}
	LOCAL _cCdTbPd  := ""
	LOCAL _cCodPro  := ""
	LOCAL _cDenReg  := ""
	LOCAL _cFace    := ""
	LOCAL nOrdBA0   := BA0->(IndexOrd())
	LOCAL nRecBA0   := BA0->(Recno())
	LOCAL nOrdBR8   := BR8->(IndexOrd())
	LOCAL nRecBR8   := BR8->(Recno())
	LOCAL nOrdBA9   := BA9->(IndexOrd())
	LOCAL nRecBA9   := BA9->(Recno())
	LOCAL bRest     := { || BR8->(DbSetOrder(nOrdBR8)), BR8->(DbGoTo(nRecBR8)), BA9->(DbSetOrder(nOrdBA9)), BA9->(DbGoTo(nRecBA9)), BA0->(DbSetOrder(nOrdBA0)), BA0->(DbGoTo(nRecBA0)) }
	LOCAL cChave3   := ""
	LOCAL cChave4   := ""
	LOCAL cCodCri	:= ""
	
	// Reinicia a variavel
	Local nQtdUsHis := 0
	Local nQtdUsGui := 0
	Local nQtdUSPrm	:= ""
	Local nQtdPerUs := ""
	Local cUndPerUs	:= ""
	Local nDiasMax
	Local aPacote 	:= {0,0,{},""}
	Local aUnidsBlo := {}
	Local aVlBloq	:= {}
	Local lCirurgico := .F.
	Local aQtdPer 	:= {}
	Local aValor 	:= {}
	LOCAL nX
	LOCAL cVldMatVid   := GetNewPar("MV_PLSMTVD", "1")
	aRetCPag		:= {}
	
	If Empty(dDatPro)
		dDatPro := dDataBase
	Endif
	// Se for usuario de intercambio nao faz nada
	If Len(aDadUsr) < 1 .or. Len(aDadUsr) < 85
		Return(aRet)
	EndIf
	
	// Garante integridade do array.
	If Len(aDadUsr) >= 83
		// aDadUsr
		nQtdUSPrm	:= aDadUsr[83]	// Quantidade de US permitida
		nQtdPerUs 	:= aDadUsr[84]	// Periodo a considerar para busca no historico
		cUndPerUs	:= aDadUsr[85]	// Unidade de medida do periodo.
		
		// So executa a regra se for definido no cadastro que existe controle de quantidade de US executada.
		If BQC->(FieldPos("BQC_QTDUS")) > 0 .and. nQtdUSPrm > 0
			//Periodo maximo em dias que o historico pode ser consultado para verificação de pre-requisitos.
			nDiasMax 	:= PLSCalcDia(nQtdPerUs,cUndPerUs)
			
			// Seleciona os pre-requisitos do procedimento atual.
			cCodInt := Subs(aDadUsr[2],atCodOpe[1],atCodOpe[2])
			
			cSQL := "SELECT BD7_REFTDE "
			
			If cVldMatVid == "2"	// Utiliza matricua da vida.
				cSql += "FROM "+RetSqlName("BD7")+","+RetSqlName("BD6")+","+RetSqlName("BA1")+" WHERE "
			Else
				cSql += "FROM "+RetSqlName("BD7")+","+RetSqlName("BD6")+" WHERE "
			Endif
			
			// Monta o final da query, identico a qualquer cTipoCon
			cSQL += "BD7_FILIAL = '"+xFilial("BD7")+"' AND "
			cSQL += "BD7_CODOPE = BD6_CODOPE AND "
			cSQL += "BD7_CODLDP = BD6_CODLDP AND "
			cSQL += "BD7_CODPEG = BD6_CODPEG AND "
			cSQL += "BD7_NUMERO = BD6_NUMERO AND "
			cSQL += "BD7_ORIMOV = BD6_ORIMOV AND "
			cSQL += "BD7_SEQUEN = BD6_SEQUEN AND "
			
			If cVldMatVid == "2"	// Utiliza matricua da vida.
				cSQL += "BA1_FILIAL = BD6_FILIAL AND "
				cSQL += "BA1_CODINT = BD6_OPEUSR AND "
				cSQL += "BA1_CODEMP = BD6_CODEMP AND "
				cSQL += "BA1_MATRIC = BD6_MATRIC AND "
				cSQL += "BA1_TIPREG = BD6_TIPREG AND "
				cSQL += "BA1_MATVID = '"+aDadUsr[5]+"' AND "
				
			Else	// Utiliza verificação pela matricula do contrato.
				cSQL += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
				cSQL += "BD6_OPEUSR = '"+Subs(aDadUsr[2],atCodOpe[1],atCodOpe[2])+"' AND "
				cSQL += "BD6_CODEMP = '"+Subs(aDadUsr[2],atCodEmp[1],atCodEmp[2])+"' AND "
				cSQL += "BD6_MATRIC = '"+Subs(aDadUsr[2],atMatric[1],atMatric[2])+"' AND "
				cSQL += "BD6_TIPREG = '"+Subs(aDadUsr[2],atTipReg[1],atTipReg[2])+"' AND "
				cSQL += "BD6_DIGITO = '"+Subs(aDadUsr[2],atDigito[1],atDigito[2])+"' AND "
				
			Endif
			cSQL += "BD6_DATPRO > '"+dtos(dDatPro-nDiasMax)+"' AND "
			cSQL += "( BD6_FASE = '3' OR BD6_FASE = '4') AND "
			
			If ExistBlock("PLPERSIT")
				cSQL += ExecBlock("PLPERSIT",.F.,.F.)
				cSQL += " AND  "
			Else
				cSQL += "( ( BD6_SITUAC = '1' ) OR ( BD6_SITUAC = '3' AND BD6_LIBERA = '1') )  AND BD6_STATUS <> '0' AND  "
			EndIf
			cSQL += RetSQLName("BD6")+".D_E_L_E_T_ = '' AND "
			cSQL += RetSQLName("BD7")+".D_E_L_E_T_ = ''"
			
			
			PLSQuery(cSQL,"PLSQTDUS")
			
			// Faz o levantamento do total de US baseado no historico do BD7.
			nQtdUsHis := 0
			PLSQTDUS->( dbEval({|| nQtdUsHis += PLSQTDUS->BD7_REFTDE}) )
			PLSQTDUS->( dbCloseArea() )
			
			// Faz o levantamento do total de US da guia atual.
			nQtdUsGui := 0
			
			// Primeiro os procedimentos que ja foram alculados...
			For nAux := 1 To Len(aCodsProcs)
				_cSequen   := aCodsProcs[nAux,8]
				_cCdTbPd   := aCodsProcs[nAux,1]
				_cCodPro   := aCodsProcs[nAux,2]
				
				BR8->(DbSetOrder(1))
				If BR8->(MsSeek(xFilial("BR8")+_cCdTbPd+_cCodPro))
					// Verifica se eh um procedimento cirurgico...
					lCirurgico := If(BR8->BR8_TIPEVE$"2,3",.T.,.F.)
					
					// Regras de quantidade...
					aQtdPer := PlMonQtPer(_cSequen,_cCdTbPd,_cCodPro,nQtd,.F.,"",dDataBase)
					
					// Valoriza o procedimento para obter a quantidade de US.
					aValor := PLSCALCEVE(_cCdTbPd,_cCodPro,cMes,cAno,cCodInt,cCodRDA,cCodEsp,cSubEsp,cCodLoc,nQtd,dDataBase,aDadUsr[48],;
						cPadInt,cRegAte,0,aDadUsr,cPadCon,aQtdPer,nil,nil,nil,nil,cHora,aRdas,nil,cProRel,;
						nPrPrRl,{},nil,dDataBase,cHora,aUnidsBlo,cTipo,.F.,0,aVlBloq,nil,lCirurgico,1,;
						"1","1",nQtd,nQtd,aPacote,"",cSequen)
					
					// Pega da matriz apenas o necessario
					aValor := aClone(aValor[1])
					
					// Soma a quantidade de US do procedimento...
					For nX := 1 To Len(aValor)
						If 	Alltrim(aValor[nX][1]) $ GetNewPar("MV_PLSCAUX","AUX") .or.;
								Alltrim(aValor[nX][1]) $ GetNewPar("MV_PLSCRCC","RCC")
							nQtdUsGui += aValor[nX,9]
							
						ElseIf Alltrim(aValor[nX][1]) $ GetNewPar("MV_PLSCPA","PA")
							nQtdUsGui += aValor[nX,5,1,1]
							
						ElseIf Alltrim(aValor[nX][1]) $ "PPM"  //nao necessario criar mais um parametro no sistema
							nQtdUsGui += aValor[nX,5,1,1]
							
						Else
							nQtdUsGui += aValor[nX,9]
							
						Endif
					Next
				Endif
				
			Next
			
			// Depois o procedimento que esta sendo solicitado.
			
			// Verifica se eh um procedimento cirurgico...
			lCirurgico := If(BR8->BR8_TIPEVE$"2,3",.T.,.F.)
			
			// Regras de quantidade...
			aQtdPer := PlMonQtPer(cSequen,cCodPad,cCodProc,nQtd,.F.,"",dDataBase)
			
			// Valoriza o procedimento para obter a quantidade de US.
			aValor := PLSCALCEVE(cCodPad,cCodProc,cMes,cAno,cCodInt,cCodRDA,cCodEsp,cSubEsp,cCodLoc,nQtd,dDataBase,aDadUsr[48],;
				cPadInt,cRegAte,0,aDadUsr,cPadCon,aQtdPer,nil,nil,nil,nil,cHora,aRdas,nil,cProRel,;
				nPrPrRl,{},nil,dDataBase,cHora,aUnidsBlo,cTipo,.F.,0,aVlBloq,nil,lCirurgico,1,;
				"1","1",nQtd,nQtd,aPacote,"",cSequen)
			
			// Pega da matriz apenas o necessario
			aValor := aClone(aValor[1])
			
			// Soma a quantidade de US do procedimento...
			For nX := 1 To Len(aValor)
				If 	Alltrim(aValor[nX][1]) $ GetNewPar("MV_PLSCAUX","AUX") .or.;
						Alltrim(aValor[nX][1]) $ GetNewPar("MV_PLSCRCC","RCC")
					nQtdUsGui += aValor[nX,9]
					
				ElseIf Alltrim(aValor[nX][1]) $ GetNewPar("MV_PLSCPA","PA")
					nQtdUsGui += aValor[nX,5,1,1]
					
				ElseIf Alltrim(aValor[nX][1]) $ "PPM"  //nao necessario criar mais um parametro no sistema
					nQtdUsGui += aValor[nX,5,1,1]
					
				Else
					nQtdUsGui += aValor[nX,9]
					
				Endif
			Next
			
			// Se a quantidade do historico, somada a quantidade da guia atual for maior que a quantidade permitida no contrato... critica!
			If (nQtdUsHis+nQtdUsGui) > nQtdUSPrm
				// Critica
				aadd(aProcInc,{	cCodPad,;
					cCodProc,;
					"",;
					"",;
					"",;
					cDenReg,;
					"",;
					"",;
					"",;
					cSequen,;
					""})	// Nao atende ao periodo minimo.
			Endif
		Endif
	Endif
	
	// O limite foi excedido.
	If Len(aProcInc) > 0
		lRet := .F.
		BR8->(DbSetOrder(1))
		For nFor := 1 To Len(aProcInc)
			// Este procedimento pre-requisito não foi encontrado dentro do periodo maximo exigido.
			If PLSPOSGLO(PLSINTPAD(),__aCdCri182[1],__aCdCri182[2],cLOCALExec)
				cCodCri := __aCdCri182[1]
				
				aadd(aCodCri,{cCodCri,PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,aProcInc[nFor][1],aProcInc[nFor][2],aProcInc[nFor][10]})
				
				//Quebra em duas linhas para caber na tela de criticas do portal.
				aadd(aCodCri,{""   ,STR0149+Alltrim(Transform(nQtdUSPrm, PesqPict( "BQC","BQC_QTDUS"))),"","","",aProcInc[nFor,1],aProcInc[nFor,2],aProcInc[nFor][10]})
				aadd(aCodCri,{""   ,STR0150+Iif(aDadUsr[08]=="2",STR0151, STR0152)+STR0162,"","","",aProcInc[nFor,1],aProcInc[nFor,2],aProcInc[nFor][10]})
			Endif
		Next
		
		// Monta array de criticas.
		If Len(aCodCri) > 0
			Eval(bRest)
			aRet := {.F.,aCodCri,Iif(aDadUsr[08]=="2","BQC", "BI3"),cCodPad+cCodProc}
		Endif
	Else
		// Se estiver dentro do limite definido no subcontrato, testa o limite definido pra RDA.
		// Garante integridade do array.
		If BAU->(FieldPos("BAU_QTDUS")) > 0 .and.  Len(aProcInc) == 0 .and. Len(aDadRDA) >= 34
			
			// aDadUsr
			nQtdUSPrm	:= aDadRDA[34]	// Quantidade de US permitida
			
			If nQtdUSPrm > 0
				
				//O Periodo de verifica'cao eh a competencia de pagamento da guia.
				aRetCPag := PLSXVLDCAL(dDataBase,PLSINTPAD(),.T.,"","")
				
				// Seleciona os pre-requisitos do procedimento atual.
				cCodInt := Subs(aDadUsr[2],atCodOpe[1],atCodOpe[2])
				
				cSQL := "SELECT BD7_REFTDE "
				cSql += "FROM "+RetSqlName("BD7")+","+RetSqlName("BD6")+" WHERE "
				
				// Monta o final da query, identico a qualquer cTipoCon
				cSQL += "BD7_FILIAL = '"+xFilial("BD7")+"' AND "
				cSQL += "BD7_CODOPE = BD6_CODOPE AND "
				cSQL += "BD7_CODLDP = BD6_CODLDP AND "
				cSQL += "BD7_CODPEG = BD6_CODPEG AND "
				cSQL += "BD7_NUMERO = BD6_NUMERO AND "
				cSQL += "BD7_ORIMOV = BD6_ORIMOV AND "
				cSQL += "BD7_SEQUEN = BD6_SEQUEN AND "
				cSQL += "BD6_CODRDA = '"+cCodRDA+"' AND "
				cSQL += "BD6_ANOPAG = '"+aRetCPag[4]+"' AND "
				cSQL += "BD6_MESPAG = '"+aRetCPag[5]+"' AND "
				cSQL += "( BD6_FASE = '3' OR BD6_FASE = '4') AND "
				
				If ExistBlock("PLPERSIT")
					cSQL += ExecBlock("PLPERSIT",.F.,.F.)
					cSQL += " AND  "
				Else
					cSQL += "( ( BD6_SITUAC = '1' ) OR ( BD6_SITUAC = '3' AND BD6_LIBERA = '1') )  AND BD6_STATUS <> '0' AND  "
				EndIf
				cSQL += RetSQLName("BD6")+".D_E_L_E_T_ = '' AND "
				cSQL += RetSQLName("BD7")+".D_E_L_E_T_ = ''"
				
				PLSQuery(cSQL,"PLSQTDUS")
				// Faz o levantamento do total de US baseado no historico do BD7.
				nQtdUsHis := 0
				PLSQTDUS->( dbEval({|| nQtdUsHis += PLSQTDUS->BD7_REFTDE}) )
				PLSQTDUS->( dbCloseArea() )
				
				// Faz o levantamento do total de US da guia atual.
				nQtdUsGui := 0
				
				// Primeiro os procedimentos que ja foram alculados...
				For nAux := 1 To Len(aCodsProcs)
					_cSequen   := aCodsProcs[nAux,8]
					_cCdTbPd   := aCodsProcs[nAux,1]
					_cCodPro   := aCodsProcs[nAux,2]
					
					BR8->(DbSetOrder(1))
					If BR8->(MsSeek(xFilial("BR8")+_cCdTbPd+_cCodPro))
						// Verifica se eh um procedimento cirurgico...
						lCirurgico := If(BR8->BR8_TIPEVE$"2,3",.T.,.F.)
						
						// Regras de quantidade...
						aQtdPer := PlMonQtPer(_cSequen,_cCdTbPd,_cCodPro,nQtd,.F.,"",dDataBase)
						
						// Valoriza o procedimento para obter a quantidade de US.
						aValor := PLSCALCEVE(_cCdTbPd,_cCodPro,cMes,cAno,cCodInt,cCodRDA,cCodEsp,cSubEsp,cCodLoc,nQtd,dDataBase,aDadUsr[48],;
							cPadInt,cRegAte,0,aDadUsr,cPadCon,aQtdPer,nil,nil,nil,nil,cHora,aRdas,nil,cProRel,;
							nPrPrRl,{},nil,dDataBase,cHora,aUnidsBlo,cTipo,.F.,0,aVlBloq,nil,lCirurgico,1,;
							"1","1",nQtd,nQtd,aPacote,"",cSequen)
						
						// Pega da matriz apenas o necessario
						aValor := aClone(aValor[1])
						
						// Soma a quantidade de US do procedimento...
						For nX := 1 To Len(aValor)
							If 	Alltrim(aValor[nX][1]) $ GetNewPar("MV_PLSCAUX","AUX") .or.;
									Alltrim(aValor[nX][1]) $ GetNewPar("MV_PLSCRCC","RCC")
								nQtdUsGui += aValor[nX,9]
								
							ElseIf Alltrim(aValor[nX][1]) $ GetNewPar("MV_PLSCPA","PA")
								nQtdUsGui += aValor[nX,5,1,1]
								
							ElseIf Alltrim(aValor[nX][1]) $ "PPM"  //nao necessario criar mais um parametro no sistema
								nQtdUsGui += aValor[nX,5,1,1]
								
							Else
								nQtdUsGui += aValor[nX,9]
								
							Endif
						Next
					Endif
				Next
				
				// Depois o procedimento que esta sendo solicitado.
				// Verifica se eh um procedimento cirurgico...
				lCirurgico := If(BR8->BR8_TIPEVE$"2,3",.T.,.F.)
				
				// Regras de quantidade...
				aQtdPer := PlMonQtPer(cSequen,cCodPad,cCodProc,nQtd,.F.,"",dDataBase)
				
				// Valoriza o procedimento para obter a quantidade de US.
				aValor := PLSCALCEVE(cCodPad,cCodProc,cMes,cAno,cCodInt,cCodRDA,cCodEsp,cSubEsp,cCodLoc,nQtd,dDataBase,aDadUsr[48],;
					cPadInt,cRegAte,0,aDadUsr,cPadCon,aQtdPer,nil,nil,nil,nil,cHora,aRdas,nil,cProRel,;
					nPrPrRl,{},nil,dDataBase,cHora,aUnidsBlo,cTipo,.F.,0,aVlBloq,nil,lCirurgico,1,;
					"1","1",nQtd,nQtd,aPacote,"",cSequen)
				
				// Pega da matriz apenas o necessario
				aValor := aClone(aValor[1])
				
				// Soma a quantidade de US do procedimento...
				For nX := 1 To Len(aValor)
					If 	Alltrim(aValor[nX][1]) $ GetNewPar("MV_PLSCAUX","AUX") .or.;
							Alltrim(aValor[nX][1]) $ GetNewPar("MV_PLSCRCC","RCC")
						nQtdUsGui += aValor[nX,9]
						
					ElseIf Alltrim(aValor[nX][1]) $ GetNewPar("MV_PLSCPA","PA")
						nQtdUsGui += aValor[nX,5,1,1]
						
					ElseIf Alltrim(aValor[nX][1]) $ "PPM"  //nao necessario criar mais um parametro no sistema
						nQtdUsGui += aValor[nX,5,1,1]
						
					Else
						nQtdUsGui += aValor[nX,9]
						
					Endif
				Next
				
				// Se a quantidade do historico, somada a quantidade da guia atual for maior que a quantidade permitida no contrato... critica!
				If (nQtdUsHis+nQtdUsGui) > nQtdUSPrm
					// Critica
					aadd(aProcInc,{	cCodPad,;
						cCodProc,;
						"",;
						"",;
						"",;
						cDenReg,;
						"",;
						"",;
						"",;
						cSequen,;
						""})	// Nao atende ao periodo minimo.
				Endif
			Endif
		Endif
		
		// O limite foi excedido.
		If Len(aProcInc) > 0
			lRet := .F.
			BR8->(DbSetOrder(1))
			For nFor := 1 To Len(aProcInc)
				// Este procedimento pre-requisito não foi encontrado dentro do periodo maximo exigido.
				If PLSPOSGLO(PLSINTPAD(),__aCdCri182[1],__aCdCri182[2],cLOCALExec)
					cCodCri := __aCdCri182[1]
					
					aadd(aCodCri,{cCodCri,PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,aProcInc[nFor][1],aProcInc[nFor][2],aProcInc[nFor][10]})
					
					//Quebra em duas linhas para caber na tela de criticas do portal.
					aadd(aCodCri,{""   ,STR0149+Alltrim(Transform(nQtdUSPrm, PesqPict( "BAU","BAU_QTDUS"))),"","","",aProcInc[nFor,1],aProcInc[nFor,2],aProcInc[nFor][10]})
					aadd(aCodCri,{""   ,STR0163+STR0164,"","","",aProcInc[nFor,1],aProcInc[nFor,2],aProcInc[nFor][10]})
				Endif
			Next
			
			// Monta array de criticas.
			If Len(aCodCri) > 0
				Eval(bRest)
				aRet := {.F.,aCodCri,"BAU",cCodPad+cCodProc}
			Endif
		Endif
	Endif
	
	
	Eval(bRest)
Return(aRet)

/*/{Protheus.doc} PLSDUPGUI
Desc. Funcao para verificar a existencia de guias duplicadas.
@type function
@author tuliocesar
@since 16/12/10
@version 1.0
/*/
Function PLSDUPGUI(cCdTbPd,cCodPro,aDadUsr,nRegBD6,aDadRDA,cOpeUsr,aRet,dData,cCodEsp,lContab,cNrLbor,lLibera)
	Local cCodEmp 	:= Iif(Len(aDadUsr)>=2,SubStr(aDadUsr[2],5,4),"")
	Local cMatric 	:= Iif(Len(aDadUsr)>=2,SubStr(aDadUsr[2],9,6),"")
	Local cTipReg 	:= Iif(Len(aDadUsr)>=2,SubStr(aDadUsr[2],15,2),"")
	Local cCodRda 	:= aDadRda[2]
	Local cCodLoc 	:= aDadRda[12]
	Local aTipBD7  := {}
	Local i			:=0
	Default lContab 	:= .F.
	DeFault cNrLbor 	:= " "
	Default lLibera	:= .F.
	
	If lContab .or. ( PLSPOSGLO(PLSINTPAD(),__aCdCri183[1],__aCdCri183[2],nil,"0") .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri183[1]} ))
		aAreaBkBD6      	:= BD6->(GetArea())
		aAreaBkBD7      	:= BD7->(GetArea())
		
		cSQL := " SELECT COUNT( R_E_C_N_O_)  AS QTD,BD6_FILIAL, BD6_CODOPE, BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG,  "
		cSQL += " BD6_DATPRO, BD6_CODPAD, BD6_CODPRO, BD6_CODESP, BD6_CODRDA, BD6_CODLOC, BD6_LOCAL, "
		cSQL += " BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_FASE, R_E_C_N_O_ As nRec, COUNT(*) AS QTD "
		cSQL += " FROM "+RetSqlName("BD6")
		cSQL += " WHERE "
		cSQL += " BD6_FILIAL = '"+xFilial("BD6")+"'	AND "
		cSQL += " BD6_OPEUSR = '"+cOpeUsr+"'    	AND "
		cSQL += " BD6_CODEMP = '"+cCodEmp+"' 		AND "
		cSQL += " BD6_MATRIC = '"+cMatric+"'	 	AND "
		cSQL += " BD6_TIPREG = '"+cTipReg+"'		AND "
		cSQL += " BD6_DATPRO = '"+DTOS(dData)+"' 	AND "
		cSQL += " BD6_CODPAD = '"+cCdTbPd+"' 		AND "
		cSQL += " BD6_CODPRO = '"+cCodPro+"' 		AND "
		cSQL += " BD6_CODRDA = '"+cCodRda+"'	 	AND "
		cSQL += " BD6_CODLOC = '"+cCodLoc+"' 		AND "
		cSQL += " BD6_CODESP = '"+cCodEsp+"' 		AND "
		cSQL += " BD6_NRLBOR = '"+cNrLbor+"'    	AND "
		cSQL += "( ( BD6_SITUAC = '1' ) OR ( BD6_SITUAC = '3' AND BD6_LIBERA = '1') )  AND  "
		If !lContab
			cSQL += " BD6_FASE <> '1'	AND "
			
			If FindFunction("PlReChvEst")
				aRetAux  := PlReChvEst("BD6",.T.,.F.,.T.,.F.)
				cSQL     += aRetAux[1]
			Endif
			
		Endif
		If nRegBD6 > 0
			cSQL += " R_E_C_N_O_ <> "+cValToChar(nRegBD6)+" 		AND "
		Endif
		
		cSQL += " D_E_L_E_T_ = ' '"
		cSQL += "	GROUP BY R_E_C_N_O_,BD6_FILIAL,BD6_CODOPE,BD6_OPEUSR,BD6_CODEMP,BD6_MATRIC,BD6_TIPREG,BD6_DATPRO,BD6_CODPAD,BD6_CODPRO,BD6_CODESP,BD6_CODRDA,BD6_CODLOC,BD6_LOCAL,BD6_CODLDP, BD6_CODPEG,BD6_NUMERO,BD6_ORIMOV, BD6_FASE "
		
		If Select("PLSBD6") > 0
			PLSBD6->(dbCloseArea())
		Endif
		
		cSQL := ChangeQuery(cSQL)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"PLSBD6",.F.,.T.)
		
		If !PLSBD6->( Eof() )  .and. PLSBD6->(QTD) >= 1 .And. !lLibera
			//Esse item se faz necessario devido que mesmo se for mesmo procedimento temos que ver se é o mesmo tipo de participação
			// caso não for não pode criticar pois a cobrança pode ser de diferentes tipos de participações, como e o caso da guia de honorarios
			BD6->(DbGoto(PLSBD6->(NREC)))
			BD7->(DbSetOrder(1))
			If BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
				
				While !BD7->(Eof()) .AND.  BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)== BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
					aadd(aTipBD7,{BD7->BD7_CODUNM,BD7->BD7_CODTPA})
					BD7->(DbSkip())
				Enddo
			Endif
			If nRegBD6 > 0 .and. Len(aTipBD7)>0
				BD6->(DbGoto(nRegBD6))
				If BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
					While !BD7->(Eof()) .AND.  BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)== BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
						If (aScan(aTipBD7,{|x| Alltrim(x[1]+x[2]) == Alltrim(BD7->BD7_CODUNM+BD7->BD7_CODTPA)}))> 0
							AaDd(aCodCri,{__aCdCri183[1],PLSBCTDESC(),PLSBD6->(BD6_CODOPE),BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
						Endif
						BD7->(DbSkip())
					Enddo
				Endif
			Endif
			
			// Alias e caminho da critica.
			PLSCOMPCRI(aCodCri,"BD6")
			
			aRet := Eval(__bRetErr,"BD6",PLSBD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)+cCdTbPd+cCodPro,aCodCri)
		EndIf
		
		//Tratamento para verificar os itens digitados no Reembolso se ja foi pago anteriormente
		// Se faz necessario refazer a query devido a RDA e especialidade sao genericos no protocolo de reeembolso
		
		
		If nRegBD6 = 0 .and. IsInCallStack("Plsa001a")
			
			
			If Select("PLSBD6") > 0
				PLSBD6->(dbCloseArea())
			Endif
			
			If(B1N->(MsSeek(xFilial("BOW")+BOW->BOW_PROTOC)))
				
				
				aTipBD7:={}
				
				cSQL := " SELECT COUNT( R_E_C_N_O_)  AS QTD,BD6_FILIAL, BD6_CODOPE, BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG,  "
				cSQL += " BD6_DATPRO, BD6_CODPAD, BD6_CODPRO, BD6_CODESP, BD6_CODRDA, BD6_CODLOC, BD6_LOCAL, "
				cSQL += " BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_FASE, R_E_C_N_O_ As nRec, COUNT(*) AS QTD "
				cSQL += " FROM "+RetSqlName("BD6")
				cSQL += " WHERE "
				cSQL += " BD6_FILIAL = '"+xFilial("BD6")					+"'		AND "
				cSQL += " BD6_OPEUSR = '"+cOpeUsr							+"'   	AND "
				cSQL += " BD6_CODEMP = '"+cCodEmp							+"' 	AND "
				cSQL += " BD6_MATRIC = '"+SUBSTR(B1N->B1N_MATRIC,09,6)	+"'	 	AND "
				cSQL += " BD6_TIPREG = '"+SUBSTR(B1N->B1N_MATRIC,15,2)	+"'		AND "
				cSQL += " BD6_DATPRO = '"+DTOS(M->B45_DATPRO)				+"' 	AND "
				cSQL += " BD6_CODPAD = '"+cCdTbPd							+"' 	AND "
				cSQL += " BD6_CODPRO = '"+cCodPro							+"' 	AND "
				cSQL += " BD6_CODLOC = '"+cCodLoc							+"' 	AND "
				cSQL += " BD6_NRLBOR = '"+cNrLbor							+"'   	AND "
				cSQL += "( ( BD6_SITUAC = '1' ) OR ( BD6_SITUAC = '3' AND BD6_LIBERA = '1') )  AND  "
				cSQL += " BD6_FASE <> '1'	AND "
				cSQL += " D_E_L_E_T_ = ' '"
				cSQL += "	GROUP BY R_E_C_N_O_,BD6_FILIAL,BD6_CODOPE,BD6_OPEUSR,BD6_CODEMP,BD6_MATRIC,BD6_TIPREG,BD6_DATPRO,BD6_CODPAD,BD6_CODPRO,BD6_CODESP,BD6_CODRDA,BD6_CODLOC,BD6_LOCAL,BD6_CODLDP, BD6_CODPEG,BD6_NUMERO,BD6_ORIMOV, BD6_FASE "
				
				cSQL := ChangeQuery(cSQL)
				dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"PLSBD6",.F.,.T.)
				
				If !PLSBD6->( Eof() )  .and. PLSBD6->(QTD) >= 1
					//Esse item se faz necessario devido que mesmo se for mesmo procedimento temos que ver se é o mesmo tipo de participação
					// caso não for não pode criticar pois a cobrança pode ser de diferentes tipos de participações, como e o caso da guia de honorarios
					
					BD6->(DbGoto(PLSBD6->(NREC)))
					BD7->(DbSetOrder(1))
					If BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
						
						aCompo  := PLSCOMEVE(BD6->BD6_CODTAB,cCdTbPd,cCodPro,PlsIntPad(),date())
						For i:=0 to len(aCompo)
							aadd(aTipBD7,{aCompo[1,1],aCompo[1,16]})
						Next i
						
					Endif
					If Len(aTipBD7)>0
						If BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
							While !BD7->(Eof()) .AND.  BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)== BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
								If Type("M->B45_GRAUPA")<>"U"
									If !Empty(M->B45_GRAUPA)
										If BD7->BD7_CODTPA == M->B45_GRAUPA
											AaDd(aCodCri,{__aCdCri183[1],PLSBCTDESC(),PLSBD6->(BD6_CODOPE),BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
										Endif
									Else
										AaDd(aCodCri,{__aCdCri183[1],PLSBCTDESC(),PLSBD6->(BD6_CODOPE),BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
										Exit
									Endif
									
								Else
									AaDd(aCodCri,{__aCdCri183[1],PLSBCTDESC(),PLSBD6->(BD6_CODOPE),BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
								Endif
								BD7->(DbSkip())
							Enddo
						Endif
					Endif
					If Len(aCodCri)> 0
						// Alias e caminho da critica.
						PLSCOMPCRI(aCodCri,"BD6")
						aRet := Eval(__bRetErr,"BD6",PLSBD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)+cCdTbPd+cCodPro,aCodCri)
					Endif
				EndIf
			Endif
		Endif
		RestArea(aAreaBkBD6 )
		RestArea(aAreaBkBD7 )
		
	EndIf
	
	
Return

/*/{Protheus.doc} PLSSITADV
Valida Situaçao Adversa BD6_CODPRO...
@type function
@author tuliocesar
@since 28/12/10
@version 1.0
/*/
Function PLSSITADV(cCdTbPd,cCodPro,nRecnoBd6)
	Local cCodOpeRDA := ""
	Local cCodRda    := ""
	Local cCodPRFSol := ""
	Local cCodPRFExe := ""
	Local cChavLib   := ""
	Local aSituac    := {}
	Local aCriticas  := {}
	Local nX         := 0
	Local nI         := 0
	Default nRecnoBd6:= 0
	
	If PLSALIASEXI("B50") .And. FindFunction("PLSA268A")
		// Tratar Situacao Adversa x Regra no Contas Medicas
		BD6->(DbGoto(nRecnoBd6))
		
		cCodOpeRDA := BD6->BD6_OPERDA
		cCodRda    := BD6->BD6_CODRDA
		cCodPRFSol := BD6->BD6_REGSOL
		cCodPRFExe := BD6->BD6_REGEXE
		cChavLib   := BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
		// PLSA268A - Retorna array com Sit. Adversa / Criticas caso exista.
		aCriticas := PLSA268A(cCdTbPd,cCodPro,cCodOpeRDA,cCodRda,cCodPRFSol,cCodPRFExe,cChavLib)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		// Descricao do Array aCriticas
		//--------------------------------------------------------------------------
		// aCriticas[n][01] - CODIGO DA CRITICA [B51->B51_PROPRI+B51->B51_CODCRI]
		// aCriticas[n][02] - DESCRICAO DA CRITICA
		// aCriticas[n][03] - TIPO DA ACAO [ALERTA \ GLOSA \ REVERSAO]
		// aCriticas[n][04] - CODIGO DA SITUACAO ADVERSA
		// aCriticas[n][05] - DESCRICAO DA SITUACAO ADVERSA
		// aCriticas[n][06] - OBSERVACAO 01
		// aCriticas[n][07] - OBSERVACAO 02
		// aCriticas[n][08] - OBSERVACAO 03
		// aCriticas[n][09] - OBSERVACAO 04
		// aCriticas[n][10] - OBSERVACAO 05
		// aCriticas[n][11] - OBSERVACAO 06
		// aCriticas[n][12] - OBSERVACAO 07
		// aCriticas[n][13] - OBSERVACAO 08
		// aCriticas[n][14] - OBSERVACAO 09
		// aCriticas[n][15] - OBSERVACAO 10
		// aCriticas[n][16] - OBSERVACAO 11
		// aCriticas[n][17] - OBSERVACAO 12
		
		// Trata Somente Situacao Adversa e nao Glosa -TIPO DA ACAO [ALERTA]
		If Len(aCriticas) > 0
			For nX:= 1 to Len(aCriticas)
				If aCriticas[nX][3] == "1"
					AaDd(aSituac,{aCriticas[nX][4],aCriticas[nX][5]})
					// Observacoes da situacao adversa
					For nI:= 6 to 17
						If !Empty(aCriticas[nX][nI])
							AaDd(aSituac,{"",aCriticas[nX][nI]})
						EndIf
					Next nI
				EndIf
			Next nX
			// Exibe
			If Len(aSituac) > 0
				PLSCRIGEN(aSituac,{ {STR0020,"@C",30} , {STR0021,"@C",50 } },STR0022) //"Codigo"###"Descricao"###"Situacoes Adversas"
			Endif
		EndIf
	Endif
Return .T.

/*/{Protheus.doc} PLSREGSIT
Regra da Situacao Adversa
@type function
@author tuliocesar
@since 28/12/10
@version 1.0
/*/
Function PLSREGSIT(cCdTbPd,cCodPro,cCodOpeRDA,cCodRda,cCodPRFSol,cCodPRFExe,cChavLib,cTpProc,lRpc)
	LOCAL aSituac		:= {}
	LOCAL aCriticas	    := {}
	LOCAL nI,nX,nJ	    := 0
	LOCAL aRet        	:= {}
	LOCAL xaRet		    := {}
	LOCAL nPosX         := 0
	LOCAL cPriori       := "4"// Ordem Prioridade
	DEFAULT cTpProc     := ""
	DEFAULT lRpc    	:= .T.
	// PLSA268A - Retorna array com Sit. Adversa / Criticas caso exista.
	aCriticas:= PLSA268A(cCdTbPd,cCodPro,cCodOpeRDA,cCodRda,cCodPRFSol,cCodPRFExe,cChavLib)
	// 1 - Judicial | 2 - Administrativo | 3 - Tecnico     <- Ordem de prioridade
	// Caso os niveis sejam iguais, tem prioridade o que foi cadastrado primeiro
	// Descricao do Array aCriticas
	//--------------------------------------------------------------------------
	// aCriticas[n][01] - CODIGO DA CRITICA [B51->B51_PROPRI+B51->B51_CODCRI]
	// aCriticas[n][02] - DESCRICAO DA CRITICA
	// aCriticas[n][03] - TIPO DA ACAO [ALERTA \ GLOSA \ REVERSAO]
	// aCriticas[n][04] - CODIGO DA SITUACAO ADVERSA
	// aCriticas[n][05] - DESCRICAO DA SITUACAO ADVERSA
	// aCriticas[n][06] - OBSERVACAO 01
	// aCriticas[n][07] - OBSERVACAO 02
	// aCriticas[n][08] - OBSERVACAO 03
	// aCriticas[n][09] - OBSERVACAO 04
	// aCriticas[n][10] - OBSERVACAO 05
	// aCriticas[n][11] - OBSERVACAO 06
	// aCriticas[n][12] - OBSERVACAO 07
	// aCriticas[n][13] - OBSERVACAO 08
	// aCriticas[n][14] - OBSERVACAO 09
	// aCriticas[n][15] - OBSERVACAO 10
	// aCriticas[n][16] - OBSERVACAO 11
	// aCriticas[n][17] - OBSERVACAO 12
	If !Empty(aCriticas)
		For nX:= 1 to Len(aCriticas)
			// diferente Alerta
			If aCriticas[nX][3] <> "1"
				// Verifica se e Glosa e se a critica ainda nao foi incluida
				If aCriticas[nX][3] == "2"
					
					cPriori := aCriticas[nX][18]
					
					If Len(aRet) > 0
						nPosX := Ascan(aRet,{|x| x[1] == aCriticas[nX][1]})
					Endif
					
					If nPosX == 0 .And. PLSPOSGLO(PLSINTPAD(),aCriticas[nX][1],aCriticas[nX][2])
						AaDd(aRet,{aCriticas[nX][1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro} )
						AaDd(aRet,{"",aCriticas[nX][5],aCriticas[nX][4]+" ","","",cCdTbPd,cCodPro} )
						// Observacoes da situacao adversa
						For nJ:= 6 to 17
							If !Empty(aCriticas[nX][nJ])
								AaDd(aRet,{"",aCriticas[nX][nJ],"","","",cCdTbPd,cCodPro})
							EndIf
						Next nJ
					EndIf
					// 3 - Reversao
				Else
					
					If aCriticas[nX][18] > cPriori
						Loop
					EndIf
					// Se nao tiver glosa amarrada, reverto todas as Glosas
					If Empty(aCriticas[nX][1])
						aRet :={}
					Else
						If Len(aRet) > 0
							// Verifico se encontro a Glosa, se encontrar retiro ela
							nPosX := Ascan(aRet,{|x| x[1] == aCriticas[nX][1]})
						EndIf
						
						If nPosX > 0
							
							xaRet:= {}
							lSkip	:=.T.
							
							For nI:= 1 To Len(aRet)
								
								If Empty(aRet[nI][1]) .And. lSkip
									Loop
								Else
									If !Empty(aRet[nI][1]) .And. aRet[nI][1]==aCriticas[nX][1]
										lSkip:=.T.
										Loop
									Else
										lSkip:=.F.
										Aadd(xaRet,aRet[nI])
									Endif
								Endif
							Next nI
							aRet := aClone(xaRet)
						Endif
					Endif
				Endif
			Else
				AaDd(aSituac,{aCriticas[nX][4],aCriticas[nX][5]})
				// Observacoes da situacao adversa
				For nI:= 6 to 17
					If !Empty(aCriticas[nX][nI])
						AaDd(aSituac,{"",aCriticas[nX][nI]})
					EndIf
				Next nI
			Endif
		Next nX
		// Caso tenha situacao Adversa - Exibir
		If ! lRpc .And. Len(aSituac) > 0
			PLSCRIGEN(aSituac,{ {STR0020,"@C",30} , {STR0021,"@C",50 } },STR0022) //"Codigo"###"Descricao"###"Situacoes Adversas"
		Endif
	EndIf
Return( { (Len(aRet) == 0) , aRet} )

/*/{Protheus.doc} PLSCHKGPA
Tratamento do campo 45a
@type function
@author tuliocesar
@since 20/01/11
@version 1.0
/*/
Function PLSCHKGPA(cCodOpe,cCodTab,cCodPad,cCodPro,cGrauPa,cTisVer,cDatAnalise,lTryAUX)
	LOCAL aArea 			 := GetArea()
	LOCAL lRet    			 := .F.
	LOCAL cNoSeApli 		 := GetNewPar("MV_PLSNAPL","O")
	LOCAL dDatAnalise		 := ctod('')
	LOCAL cSlvGra 			 := ''
	
	Local nCompTmp		:= 1
	Local y				:= 1
	Local arrayHue		:= {}
	Local aVetAux  		:= {}
	Local cMatAtual		:= ""
	
	DEFAULT cTisVer 		 := PlsTissVer()
	DEFAULT cDatAnalise	 := ''
	
	Default lTryAux		:= .F.
	
	If !Empty(cDatAnalise)
		dDatAnalise := PLSAJUDAT(cDatAnalise)
	Endif
	
	cCodPro := padr(cCodPro,TamSx3("BD4_CODPRO")[1])
	// Posiciona no BD4
	//BD4_FILIAL + BD4_CODTAB + BD4_CDPADP + BD4_CODPRO + BD4_CODTPA
	//If PlsTissVer() < '3'
	If cTisVer < '3'
		If !(alltrim(cGrauPa) $ GetNewPar('MV_PARAUXI',"1,2,3,4"))
			BD4->( DbSetOrder(3) )
			If BD4->( MsSeek( xFilial("BD4")+cCodOpe+cCodTab+cCodPad+cCodPro+cGrauPa ) )
				lRet := .T.
			Else
				If BD4->( MsSeek( xFilial("BD4")+cCodOpe+cCodTab+cCodPad+cCodPro ) ) .and. Empty(BD4->BD4_CODTPA) .and. AllTrim(cGrauPa) == cNoSeApli
					lRet := .T.
				Else
					//o sistema so tem que ir no nivel acima se o cara nao preencheu o campo codigo da participacao-daher
					If BD4->( MsSeek( xFilial("BD4")+cCodOpe+cCodTab+cCodPad+cCodPro ) )
						While !lRet .and. !BD4->(Eof()) .and. BD4->(BD4_FILIAL + BD4_CODTAB + BD4_CDPADP + BD4_CODPRO) == xFilial("BD4")+cCodOpe+cCodTab+cCodPad+cCodPro
							If Empty(BD4->BD4_CODTPA)
								BKC->(DbSetOrder(1))
								If BKC->(Dbseek(xFilial("BKC")+BD4->BD4_CODIGO+cCodOpe+cGrauPa))
									lRet	:= .T.
								Endif
							Endif
							BD4->(DbSkip())
						enddo
					Endif
				Endif
			Endif
		Else
			BD4->( DbSetOrder(3) )
			If BD4->( MsSeek( xFilial("BD4")+cCodOpe+cCodTab+cCodPad+cCodPro))
				While !lRet .and. !BD4->(Eof()) .and. BD4->(BD4_FILIAL + BD4_CODTAB + BD4_CDPADP + BD4_CODPRO) == xFilial("BD4")+cCodOpe+cCodTab+cCodPad+cCodPro
					If (AllTrim(BD4->BD4_CODIGO) $ GetNewPar("MV_PLSCAUX","AUX"))
						If !Empty(BD4->BD4_CODTPA)
							If val(BD4->BD4_CODTPA)  >= val(cGrauPa)
								lRet	:= .T.
							Endif
						Else
							If BKC->(Dbseek(xFilial("BKC")+BD4->BD4_CODIGO+cCodOpe+cGrauPa))
								lRet	:= .T.
							Endif
						Endif
					Else
						If BKC->(Dbseek(xFilial("BKC")+BD4->BD4_CODIGO+cCodOpe+cGrauPa))
							lRet	:= .T.
						Endif
						
					Endif
					BD4->(DbSkip())
				enddo
			Endif
		Endif
	Else
		cSql := "SELECT BWT_CODPAR FROM "+RetSqlName('BWT')
		cSql += " WHERE BWT_FILIAL = '"+xFilial('BWT')+"'"
		cSql += " AND BWT_CODOPE = '"+cCodOpe+"'"
		cSql += " AND BWT_CODEDI = '"+cGrauPa+"'"
		cSql += " AND D_E_L_E_T_ = ' '"
		PlsQuery(cSql,'TrbBWT2')
		while !TrbBWT2->(Eof()) .and. !lRet
			cSlvGra := cGrauPa
			cGrauPa := TrbBWT2->BWT_CODPAR
			If !(alltrim(cGrauPa) $ GetNewPar('MV_PARAUXI',"1,2,3,4"))
				BD4->( DbSetOrder(3) )
				If BD4->( MsSeek( xFilial("BD4")+cCodOpe+cCodTab+cCodPad+cCodPro+cGrauPa ) )
					While !lRet .and. !BD4->(Eof()) .and. BD4->(BD4_FILIAL + BD4_CODTAB + BD4_CDPADP + BD4_CODPRO + BD4_CODTPA) == xFilial("BD4")+cCodOpe+cCodTab+cCodPad+cCodPro+cGrauPa
						If (( ( dtos(dDatAnalise) >= dtos(BD4->BD4_VIGINI) ) .And. ;
								( dtos(dDatAnalise) <= dtos(BD4->BD4_VIGFIM) .Or. Empty(BD4->BD4_VIGFIM) ) ) .Or. ;
								( Empty(BD4->BD4_VIGINI) .And. Empty(BD4->BD4_VIGFIM) ))
							lRet := .T.
						Endif
						BD4->(DbSkip())
					Enddo
					
				Else
					//o sistema so tem que ir no nivel acima se o cara nao preencheu o campo codigo da participacao-daher
					If BD4->( MsSeek( xFilial("BD4")+cCodOpe+cCodTab+cCodPad+cCodPro ) )
						While !lRet .and. !BD4->(Eof()) .and. BD4->(BD4_FILIAL + BD4_CODTAB + BD4_CDPADP + BD4_CODPRO) == xFilial("BD4")+cCodOpe+cCodTab+cCodPad+cCodPro
							If Empty(BD4->BD4_CODTPA) .and. ;
									(( ( dtos(dDatAnalise) >= dtos(BD4->BD4_VIGINI) ) .And. ;
									( dtos(dDatAnalise) <= dtos(BD4->BD4_VIGFIM) .Or. Empty(BD4->BD4_VIGFIM) ) ) .Or. ;
									( Empty(BD4->BD4_VIGINI) .And. Empty(BD4->BD4_VIGFIM) ))
								BKC->(DbSetOrder(1))
								If BKC->(Dbseek(xFilial("BKC")+BD4->BD4_CODIGO+cCodOpe+cGrauPa))
									lRet	:= .T.
								Endif
							Endif
							BD4->(DbSkip())
						enddo
					Endif
					
				Endif
			Else
				BD4->( DbSetOrder(3) )
				If BD4->( MsSeek( xFilial("BD4")+cCodOpe+cCodTab+cCodPad+cCodPro))
					While !lRet .and. !BD4->(Eof()) .and. BD4->(BD4_FILIAL + BD4_CODTAB + BD4_CDPADP + BD4_CODPRO) == xFilial("BD4")+cCodOpe+cCodTab+cCodPad+cCodPro
						If (( ( dtos(dDatAnalise) >= dtos(BD4->BD4_VIGINI) ) .And. ;
								( dtos(dDatAnalise) <= dtos(BD4->BD4_VIGFIM) .Or. Empty(BD4->BD4_VIGFIM) ) ) .Or. ;
								( Empty(BD4->BD4_VIGINI) .And. Empty(BD4->BD4_VIGFIM) ))
							If (AllTrim(BD4->BD4_CODIGO) $ GetNewPar("MV_PLSCAUX","AUX"))
								If !Empty(BD4->BD4_CODTPA)
									If val(BD4->BD4_CODTPA)  >= val(cGrauPa)
										lRet	:= .T.
									Endif
								Else
									If BKC->(Dbseek(xFilial("BKC")+BD4->BD4_CODIGO+cCodOpe+cGrauPa))
										lRet	:= .T.
									Endif
								Endif
							Else
								If BKC->(Dbseek(xFilial("BKC")+BD4->BD4_CODIGO+cCodOpe+cGrauPa))
									lRet	:= .T.
								Endif
								
							Endif
						Endif
						BD4->(DbSkip())
					enddo
				Endif
			Endif
			TrbBWT2->(DbSkip())
		Enddo
		TrbBWT2->(DbCloseArea())
	Endif

	If !lRet .AND. lTryAux//Verificação se não é um auxiliar da regra 5 da CBHPM
		BR8->(DbSetOrder(1))
		If ( BR8->(MsSeek(xFilial("BR8")+cCodPad+cCodPro)) .AND. BR8->BR8_TIPEVE == "2" )
		
			cMatAtual := aDadosUnic[(aScan( aDadosUnic, {|x| x[1]=="NUMEROCARTEIRA"})),3]

			x := Len(aMapGuia)
			While x > 0 .AND. !(lRet)

				//Devido à ordem das tags no XML, pra ter um array completo no final
				for y := aMapGuia[x][1] To IIF( x >= Len(aMapGuia), Len(aDados), aMapGuia[x+1][1])
					If aDados[y][1] == "NUMEROCARTEIRA"
						xMatric := aDados[y][3]
					elseIf aDados[y][1] == "DATAEXECUCAO"
						xData := PLSAJUDAT(aDados[y][3])
					elseIf aDados[y][1] == "CODIGOTABELA"
						xTab := aDados[y][3]
					elseIF aDados[y][1] == "CODIGOPROCEDIMENTO"
						xProc := aDados[y][3]
						Aadd(arrayHue, {xData, xTab, xProc, xMatric})
					EndIf
				Next	

				//Procuro nos itens gravados da guia
				for y := 1 To Len(arrayHue)
					aVetAux  := {}
					
					//Se não for do mesmo beneficiário e na mesma data
					If cMatAtual <> arrayHue[y][4] .OR. dDatAnalise <> arrayHue[y][1]
						Loop
					EndIf

					aCompTmp := PLSCOMEVE(cCodTab,arrayHue[y][2],arrayHue[y][3],cCodOpe,arrayHue[y][1])//Carrego a composicao do evento
					
					For nCompTmp := 1 TO Len(aCompTmp)
						
						If aCompTmp[nCompTmp,1] == "AUX"//Guardo os auxilizares encontrados na composicao
							aAdd(aVetAux,aCompTmp[nCompTmp,16])//Grau de participação
						EndIf
						
					Next nCompTmp
					
					If Len(aVetAux) > 0 .AND. aScan(aVetAux, cGrauPa)//Se teve AUX, vejo se o Grau de participação é o enviado
						lRet := .T.
						Exit
					EndIf
				Next	
				x--
			EndDo

		EndIf
	EndIf
	
	RestArea(aArea)
Return lRet

/*/{Protheus.doc} PLSVLDGPA
Valida Grau Participacao
@type function
@author tuliocesar
@since 12/05/11
@version 1.0
/*/
Function PLSVLDGPA(cAliasCab,cCodPad,cCodPro,cGrauPa)
	LOCAL aArea		:= GetArea()
	LOCAL lRet		:= .F.
	LOCAL cAlias    := ""
	LOCAL cNumLib   := ""
	LOCAL cChaveBD7 := ""
	// Rotina que esta chamando
	If cAliasCab == "B0K"
		cAlias 	:= "BE4"
		cNumLib	:= M->B0I_NUMINT
	ElseIf cAliasCab == "B0D"
		cAlias 	:= "BE4"
		cNumLib	:= M->B0D_NUMINT
	ElseIf cAliasCab == "BE1"
		cAlias 	:= "BEA"
		cNumLib	:= M->BE1_NUMLIB
	EndIf
	// Monta chave conforme alias
	If cAlias == "BE4"
		BE4->( DbsetOrder(2) ) //BE4_FILIAL + BE4_CODOPE + BE4_ANOINT + BE4_MESINT + BE4_NUMINT
		cChaveDin	:= cAlias+"_OPEPEG+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMERO+"+cAlias+"_ORIMOV"
	ElseIf cAlias == "BEA"
		BEA->( DbsetOrder(1) )//BEA_FILIAL + BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT + DTOS(BEA_DATPRO) + BEA_HORPRO
		cChaveDin	:= cAlias+"_OPEPEG+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMGUI+"+cAlias+"_ORIMOV"
	EndIf
	// Verifica se ainda existe saldo
	If !Empty(cNumLib)
		// Posiciona na liberacao
		If (cAlias)->( MsSeek( xFilial(cAlias)+cNumLib ) )
			
			cChaveBD7 := (cAlias)->&(cChaveDin)+cCodPad+cCodPro
			// Posiciona no bd7 saldo x grau
			BD7->( DbSetOrder(2) ) //BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_CODPAD + BD7_CODPRO + BD7_CODUNM + BD7_NLANC
			If BD7->( MsSeek(xFilial("BD7")+cChaveBD7) )
				
				While !BD7->( Eof() ) .And. BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_CODPAD+BD7_CODPRO) == cChaveBD7
					
					If BD7->BD7_CODTPA == cGrauPa .And. BD7->BD7_SALDO > 0
						lRet := .T.
						Exit
					EndIf
					
					BD7->( DbSkip() )
				EndDo
			EndIf
		EndIf
	Else
		lRet := .T.
	EndIf
	
	RestArea(aArea)
Return lRet

/*/{Protheus.doc} PLSVLDAPG
Valida se o valor apresentado e maior que o calculado
@type function
@author tuliocesar
@since 10/08/11
@version 1.0
/*/
Function PLSVLDAPG( cAliasCab,cMes,cAno,cCodInt,cCodRda,cCodEsp,cCodLoc,cCodPad,cCodPro,nQtd,dData,cHora,;
		aDadRda,aDadUsr,cPadInt,cRegAte,cPadCon,aRdas,cRegInt,cFinAte, lWeb, cValorApr, lMudaFase, cTipoGuia)
	LOCAL aArea     := getArea()
	LOCAL nJ		:= 1
	LOCAL lRet		:= .F.
	LOCAL lCirurgico:= .F.
	LOCAL cAliasIte := Iif( cAliasCab == 'BE1' , 'BE2' , 'BEJ' )
	LOCAL cTipGui   := ""
	LOCAL nVlrApr	:= 0
	LOCAL nPerVia	:= 0
	LOCAL cRegPag	:= ''
	LOCAL cRegCob	:= ''
	LOCAL cNivel	:= ''
	LOCAL aPacote 	:= {0,0,{},""}
	LOCAL aRetB43 	:= {}
	LOCAL aValor	:= {}
	LOCAL nCompo	:= 1
	Local cTipAdm	:= "" //Sem essa variável, pode ocorrer problemas com a crítica 020 em situações que tem horário especial
	
	DEFAULT lWeb      := .f.
	DEFAULT cValorApr := ""
	DEFAULT lMudaFase := .f.
	DEFAULT cTipoGuia := ""
	
	If lMudaFase
		
		cAliasIte := "BD6"
		
	elseIf cAliasCab == 'BE1'
		
		cAliasIte := "BE2"
		
	elseIf cAliasCab == 'BE4'
		
		cAliasIte := 'BEJ'
		
	endIf
	
	if Empty(cTipoGuia)
		cTipGui := iIf(cAliasCab == 'BE1', '02', '03')
	else
		//Utiliza o cTipoGuia por parâmetro (caso seja fornecido)
		cTipGui := cTipoGuia
	endif
	
	If !lWeb .AND. !lMudaFase
		
		// Valida se esta em memoria pois o F12 (consulta) nao tem este campo em memoria
		If Type("M->"+cAliasIte+"_VLRAPR") == 'U'
			Return( { lRet,cNivel } )
		EndIf
		
		// Pega os valores da memoria
		nVlrApr	:= M->&(cAliasIte+"_VLRAPR")
		nPerVia	:= M->&(cAliasIte+"_PERVIA")
		cRegPag	:= M->&(cAliasIte+"_REGPAG")
		cRegCob	:= M->&(cAliasIte+"_REGCOB")
		cTipAdm	:= M->&( IIF(cAliasCab == "BE4", "BE4", "BE1") +"_TIPADM")
		
	ElseIf (!lWeb .and. lMudaFase)
		
		nVlrApr	:= &(cAliasIte+"->"+cAliasIte+"_VLRAPR")
		nPerVia	:= &(cAliasIte+"->"+cAliasIte+"_PERVIA")
		cRegPag	:= &(cAliasIte+"->"+cAliasIte+"_REGPAG")
		cRegCob	:= &(cAliasIte+"->"+cAliasIte+"_REGCOB")
		cTipAdm	:= &(IIF(cAliasCab == "BE4", "BE4", "BD5")+"->"+( IIF(cAliasCab == "BE4", "BE4", "BD5") +"_TIPADM"))
		
	ElseIf lWeb
		nVlrApr	:= iIf(!empty(cValorApr), Val(StrTran(StrTran(cValorApr,".",""),",",""))/100 , 0)
		nPerVia	:= 0
	EndIf
	
	If nVlrApr > 0
		
		// Verifica se eh um procedimento cirurgico...
		BR8->( DbSetOrder(1) )
		If BR8->(MsSeek(xFilial("BR8")+cCodPad+cCodPro))
			
			lCirurgico := If(BR8->BR8_TIPEVE$"2,3",.T.,.F.)
			
			// Monta pacote
			If PLSALIASEXI("B43")
				
				aRetB43 := PlRetPac(aDadRda[14],cCodRda,cCodPad,cCodPro,nil,dData)
				
				For nJ := 1 To Len(aRetB43)
					
					AaDd( aPacote[3],{aRetB43[nJ][1],aRetB43[nJ][2],aRetB43[nJ][5],aRetB43[nJ][4],aRetB43[nJ][6],aRetB43[nJ][9]})
					
					aPacote[1] += aRetB43[nJ][4]
					aPacote[2] += aRetB43[nJ][5]
					aPacote[4] := aRetB43[nJ][10]
					
				Next
				
			EndIf
			
		EndIf
		
		// Calcula o valor do procedimento
		aValor := PLSCALCEVE(cCodPad,cCodPro,cMes,cAno,cCodInt,cCodRda,cCodEsp,aDadRda[21],cCodLoc,nQtd,;
							dData,aDadUsr[48],cPadInt,cRegAte,nVlrApr,aDadUsr,cPadCon,;
							{},Nil,Nil,Nil,Nil,cHora,{},Nil,Nil,Nil,;
							{},Nil,dData,cHora,{},cTipGui,.F.,nVlrApr,{},Nil,;
							lCirurgico,nPerVia,cRegPag,cRegCob,nQtd,nVlrApr,aPacote,,,,,cRegInt,cFinAte,,,,,,cTipAdm)
		
		//TODO - verificar foi retirado a verificacao que tinha aqui
		if (nVlrApr <> aValor[2])
			lRet 	:= .T.
			cNivel := aValor[4]
		endif
		
	EndIf
	
	RestArea(aArea)
	
Return( { lRet,cNivel } )

/*/{Protheus.doc} PLSBLOITE
(long_description)
@type function
@author tuliocesar
@since 26.05.07
@version 1.0
/*/
Static Function PLSBLOITE(cChave,cCodCri,cDesCri,aMat)
	LOCAL nI:=0
	// Bloqueiando do bd7 e bd6
	if FindFunction("PLBLD6D7")
		For nI:=1 To Len(aMat)
			If Empty(aMat[nI,1])
				BD6->( DbGoTo( aMat[nI,8] ) )
				PLBLD6D7(cChave+aMat[nI,2],cCodCri,cDesCri)
			EndIf
		Next
	endIf
Return

/*/{Protheus.doc} PLSBIND
@type function
@author tuliocesar
@since 28.03.13
@version 1.0
/*/
Function PLSBUIND(cAlias,cDescInd)
	Local nOrdem:= 0
	
	DbSelectArea("SIX")
	DbSetOrder(1) //INDICE+ORDEM
	DbSeek(cAlias)
	
	While !EOF()  .And.  alltrim(SIX->INDICE )== alltrim(cAlias)
		
		If AllTrim(strtran(Upper(SIX->CHAVE),' ','')) == AllTrim(strtran(Upper(cDescInd),' ','')) .or. AllTrim(strtran(Upper(cDescInd),' ','')) $ AllTrim(strtran(Upper(SIX->CHAVE),' ',''))
			
			If Asc(SIX->ORDEM) < 65     // se for numerico o conteudo do ORDEM assume ele mesmo, senao calcula o numero do indice (ex: "A" => 10, "B" => 11, "C" => 12, etc)
				nOrdem:=Val(SIX->ORDEM)
			Else
				nOrdem:=Asc(SIX->ORDEM)-55
			EndIf
			
		Endif
		If nOrdem > 0
			exit
		Endif
		
		dbskip()
	Enddo
	
	
Return(nOrdem)

/*/{Protheus.doc} PlsEntrePeri
Função para calulo do periodo entre horas e datas
@type function
@author tuliocesar
@since 08/05/13
@version 1.0
@return array, 	//[1] dias
//[2] hora
//[3] segundos
//[4] formato hora
//[5] data calulada futuro
//[6] hora calculada futuro
//[7] Qtd Dias Fim
//[8] Qtd minutos Fim
/*/
Function PlsEntrePeri(dDataIni1,nHoraIni1,dDataFim2,nHoraFim2,nQtdHora)
	Local nDiasRet	:=0
	Local nHoraret	:=0
	Local nMinutos	:=0
	Local nDiasFut	:=0
	Local nHoraFut  :=0
	Local si:=iif(dDataFim2>dDataIni1 .or. (dDataFim2==dDataIni1 .and. nHoraFim2>nHoraIni1),1,0)
	Local 	dDtBkIni:=dDataIni1
	Local	nHrBkIni:=nHoraIni1
	Local   dDtFinal:=Date()
	Local   nHrFinal:=Time()
	
	Default nQtdHora:=1
	
	nHoraIni1:=(val(left(nHoraIni1,2))*60)+val(right(nHoraIni1,2))   //Transformado tudo em minutos
	nHoraFim2:=(val(left(nHoraFim2,2))*60)+val(right(nHoraFim2,2))   //Transformado tudo em minutos
	nMinutFut:=(nQtdHora*60) //Transformado tudo em minutos
	
	if si=1
		dDataFim2	:=((dDataFim2-dDataIni1)*1440)+nHoraFim2    // convertendo o periodo de datas em minutos
		dDataIni1	:= nHoraIni1
		nMinutos 	:= dDataFim2-dDataIni1
	else
		dDataIni1	:=	((dDataIni1-dDataFim2)*1440)+nHoraIni1 // convertendo o periodo de datas em minutos
		dDataFim2	:=	nHoraFim2
		nMinutos	:= 	dDataIni1-dDataFim2
	endif
	
	
	while .T.
		If nMinutos>59
			if (nMinutos/60)>24
				nDiasRet:=int((nMinutos/60)/24)
				nMinutos:=nMinutos-((nDiasRet*24)*60)
			else
				nHoraret := int(nMinutos/60)
				nMinutos:=nMinutos-(nHoraret*60)
				if nHoraret=24
					//	nHoraret:=0
					nDiasRet:= nDiasRet+1
				endif
			endif
		else
			exit
		endif
	enddo
	
	
	while .T.
		If nMinutFut>59
			if (nMinutFut/60)>24
				nDiasFut:=int(nMinutFut/60/24)
				nMinutFut:=nMinutFut-((nDiasFut*24)*60)
			else
				nHoraFut := int(nMinutFut/60)
				nMinutFut:=nMinutFut-(nHoraFut*60)
				if nHoraFut=24
					//	nHoraFut:=0
					nDiasFut:= nDiasFut+1
				endif
			endif
		else
			dDtFinal:=dDtBkIni+nDiasFut
			If (Val(Substr(nHrBkIni,1,2))+nHoraFut) > 24
				nHrFinal:=StrZero(((Val(Substr(nHrBkIni,1,2))+nHoraFut)-24),2)+Substr(nHrBkIni,3,3)
			Else
				nHrFinal:=StrZero(Val(Substr(nHrBkIni,1,2))+nHoraFut,2)+Substr(nHrBkIni,3,3)
			Endif
			exit
		endif
	enddo
	
Return({nDiasRet,nHoraret,nMinutos,StrZero(nHoraret,2)+":"+StrZero(nMinutos,2),dDtFinal,nHrFinal,nDiasFut,nHoraFut} )

/*/{Protheus.doc} PLSUnHM
Desc. unidades que fazem referencia a honorario medicos
@type function
@author tuliocesar
@since 08/05/13
@version 1.0
/*/
Function PLSUnHM()
	LOCAL cUnidades := "HM,HMR,PPM,RCC,CIR,PA,PAP,PAR,AUX,AUR,DOP,CRR,INC"
	
	If Existblock("PLXAUHM")
		cUnidades := Execblock("PLXAUHM",.F.,.F.,{cUnidades})
	Endif
	
return cUnidades

/*/{Protheus.doc} CProcInc
Funcao para calcular os periodos de procedimentos incompativeis
@type function
@author tuliocesar
@since 07/02/13
@version 1.0
/*/
Static Function CProcInc(dDatPro,nQuant,cUnid,cExc,cPer)
	Local nDias := 0
	Local nExc
	Local dDtAlt := 0
	
	If cUnid == "1" //Dia
		nDias := nQuant
	ElseIf cUnid == "2" //Mes
		nDias := 30 * nQuant
	ElseIf cUnid == "3" //Ano
		nDias := 365 * nQuant
	Endif
	
	If cExc > 0
		If cPer == '0' // Dias
			nExc  := cExc
		ElseIf cPer == '1' // Meses
			nExc := cExc * 30
		ElseIf cPer == '2' // Anos
			nExc := cExc * 365
		EndIf
	EndIf
	
	dDtAlt := (dDatPro + nDias) - nExc
	
Return (dDtAlt)

/*/{Protheus.doc} PLSLibAud
Funcao para verificar se a guia de liberacao/internacao carregada ja foi auditada.
@type function
@author tuliocesar
@since 25/11/13
@version 1.0
/*/
Function PLSLibAud(cCodPro,cCdTbPd)
	local lRet := .F.
Return lRet

/*/{Protheus.doc} AjusDiaPer
Ajusta dia correto para exibir no log da periodicidade
@type function
@author tuliocesar
@since 11/03/13
@version 1.0
/*/
Static Function AjusDiaPer(cDia,cMes,cAno)
	// Tratamento para meses com 30 dias e o dia disponivel cai no dia 31
	If cDia == "31" .And. cMes $ "04/06/09/11"
		cDia := "01"
		cMes := Strzero(Val(cMes) + 1,2)
		// Tratamento para fevereiro valida se e ano bissexto para liberar o dia 29
	ElseIf cMes == "02"
		If (cDia == "29" .And. Val(cAno) % 4 <> 0) .Or. (cDia >= "30")
			cDia := "01"
			cMes := "03"
		EndIf
	Endif
	
	cRet := cDia+"/"+cMes+"/"+cAno
	
Return(cRet)

/*/{Protheus.doc} PLLibPTLi6Autor
Funcao para verificar autorizacao de procedimentos solicitados pelo
PTU Online com valor inferior a 6 consultas eletivas
@type function
@author tuliocesar
@since 10/01/14
@version 1.0
/*/
Function PLLibPTLi6(aDadUsr,aVldGen,dData,cHora,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,cCID,cLOCALExec,cCodEsp,cOpeRda,aDadRda,;
					cOpeSol,cCodPRFSol,lTratRda,nQtd,cRdaEDI,cFaces,cDente,aQtdBrow,cChavGui,cSequen,aFaces,cTpLocExec)
	
	Local cCodInt      := Subs(cOpeUsr+cMatrUsr,atCodOpe[1],atCodOpe[2])
	Local cCodEmp      := Subs(cOpeUsr+cMatrUsr,atCodEmp[1],atCodEmp[2])
	Local cTipoReg     := Subs(cOpeUsr+cMatrUsr,atTipReg[1],atTipReg[2])
	Local cMatric      := Subs(cOpeUsr+cMatrUsr,atMatric[1],atMatric[2])
	Local cSexo        := aDadUsr[25]
	Local cTipCEmp     := aDadUsr[08]
	Local cConEmp      := aDadUsr[09]
	Local cVerCon      := aDadUsr[39]
	Local cSubCon      := aDadUsr[41]
	Local cVerSub      := aDadUsr[42]
	Local lCobProd     := aDadUsr[34] == "1"
	Local lCobGCP      := aDadUsr[35] == "1"
	Local cConsPad     := aDadUsr[49]
	Local dDatCar      := aDadUsr[28]
	Local cCodPla 	   := Iif(Len(aDadUsr)>=11,aDadUsr[11],"")
	Local cVersao      := Iif(Len(aDadUsr)>=12,aDadUsr[12],"")
	Local aRetFun      := {}
	Local bAddCriPad:= { || PLSPOSGLO(PLSINTPAD(),__aCdCri001[1],__aCdCri001[2],cLOCALExec,nil,cTpLocExec),  aadd(aCodCri,{__aCdCri001[1],PLSBCTDESC(),cCdTbPd+"-"+cCodPro,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro}) }
	
	// Niveis que serao verificados e suas ordens de prioridade para PTU
	// 1o.  - BFG - Cobertura Usuario
	// 2o.  - BFE - Grupo Cobertura Usuario
	// 3o.  - BFD - Cobertura Familia
	// 4o.  - BFC - Grupo Cobertura Familia
	// 5o.  - BT8 - Cobertura Grupo/Empresa
	// 6o.  - BT7 - Grupo Cobertura Grupo/Empresa
	// 7o.  - BB2 - Cobertura do Produto
	// 8o.  - BRV - Grupo Cobertura Produto
	// 9o.  - BR8 - Tabela Padrao
	
	// BFG - Cobertura Usuario...
	If aDadUsr[29] == "1"
		aRetFun := PLLibPTGen(aDadUsr,aVldGen,dData,cHora,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,cCID,cLOCALExec,cCodEsp,cOpeRda,aDadRda,;
							cOpeSol,cCodPRFSol,lTratRda,nQtd,cRdaEDI,cFaces,cDente,aQtdBrow,cChavGui,cSequen,aFaces,;
							"BFG",cCodInt+cCodEmp+cMatric+cTipoReg+cCdTbPd,cTpLocExec,cCodInt)
		
		If aRetFun[1]
			Return(aRetFun[2])
		Endif
	Endif
	// BFE - Grupo Cobertura Usuario...
	If aDadUsr[30] == "1"
		
		aRetFun := 	PLVLDGRPTU("BFE",cCodInt+cCodEmp+cMatric+cTipoReg,cSexo,cCodInt,dData,cHora,;
			dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,cLOCALExec,aDadRda,;
			cOpeSol,cCodPRFSol,lTratRda,cCodPla,cVersao,;
			cTpLocExec,cFaces,cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cRDAEdi,cSequen,cCodEsp,cOpeRda,cCodInt)
		
		If aRetFun[1]
			Return(aRetFun[2])
		Endif
	Endif
	// BFD - Cobertura Familia...
	If aDadUsr[32] == "1"
		aRetFun := PLLibPTGen(aDadUsr,aVldGen,dData,cHora,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,cCID,cLOCALExec,cCodEsp,cOpeRda,aDadRda,;
			cOpeSol,cCodPRFSol,lTratRda,nQtd,cRdaEDI,cFaces,cDente,aQtdBrow,cChavGui,cSequen,aFaces,;
			"BFD",cCodInt+cCodEmp+cMatric+cCdTbPd,cTpLocExec,cCodInt)
		
		If aRetFun[1]
			Return(aRetFun[2])
		Endif
	EndIf
	// BFC - Grupo Cobertura Familia...
	If aDadUsr[33] == "1"
		aRetFun := PLVLDGRPTU("BFC",cCodInt+cCodEmp+cMatric,cSexo,cCodInt,dData,cHora,;
			dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,cLOCALExec,aDadRda,;
			cOpeSol,cCodPRFSol,lTratRda,cCodPla,cVersao,;
			cTpLocExec,cFaces,cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cRDAEdi,cSequen,cCodEsp,cOpeRda,cCodInt)
		
		If aRetFun[1]
			Return(aRetFun[2])
		Endif
	Endif
	// BT8 - Cobertura Subcontrato x Produto
	If  cTipCEmp == "2"
		If aDadUsr[50] == "1"
			aRetFun := PLLibPTGen(aDadUsr,aVldGen,dData,cHora,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,cCID,cLOCALExec,cCodEsp,cOpeRda,aDadRda,;
				cOpeSol,cCodPRFSol,lTratRda,nQtd,cRdaEDI,cFaces,cDente,aQtdBrow,cChavGui,cSequen,aFaces,;
				"BT8",cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPla+cVersao+cCdTbPd,cTpLocExec,cCodInt)
			
			If aRetFun[1]
				Return(aRetFun[2])
			Endif
		Endif
		// BT7 - Grupo Cobertura Subcontrato x Produto
		If aDadUsr[51] == "1"
			
			aRetFun := PLVLDGRPTU("BT7",cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPla+cVersao,cSexo,cCodInt,dData,cHora,; //PLSVLDGRU
			dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,cLOCALExec,aDadRda,;
				cOpeSol,cCodPRFSol,lTratRda,cCodPla,cVersao,;
				cTpLocExec,cFaces,cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cRDAEdi,cSequen,cCodEsp,cOpeRda,cCodInt)
			
			If aRetFun[1]
				Return(aRetFun[2])
			Endif
		Endif
	Endif
	
	// BB2 - Cobertura Produto...
	If lCobProd
		
		aRetFun := PLLibPTGen(aDadUsr,aVldGen,dData,cHora,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,cCID,cLOCALExec,cCodEsp,cOpeRda,aDadRda,;
			cOpeSol,cCodPRFSol,lTratRda,nQtd,cRdaEDI,cFaces,cDente,aQtdBrow,cChavGui,cSequen,aFaces,;
			"BB2",cCodInt+cCodPla+cVersao+cCdTbPd,cTpLocExec,cCodInt)
		
		If aRetFun[1]
			Return(aRetFun[2])
		Endif
	EndIf
	// BRV - Grupo Cobertura Produto...
	If lCobGCP
		aRetFun := PLVLDGRPTU("BRV",cCodInt+cCodPla+cVersao,cSexo,cCodInt,dData,cHora,; //PLSVLDGRU
		dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,cLOCALExec,aDadRda,;
			cOpeSol,cCodPRFSol,lTratRda,cCodPla,cVersao,;
			cTpLocExec,cFaces,cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cRDAEdi,cSequen,cCodEsp,cOpeRda,cCodInt)
		
		If aRetFun[1]
			Return(aRetFun[2])
		Endif
	Endif
	// BR8 - Tabela padrao
	aRetFun := PLLibPTGen(aDadUsr,aVldGen,dData,cHora,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,cCID,cLOCALExec,cCodEsp,cOpeRda,aDadRda,;
		cOpeSol,cCodPRFSol,lTratRda,nQtd,cRdaEDI,cFaces,cDente,aQtdBrow,cChavGui,cSequen,aFaces,;
		"BR8",cCdTbPd,cTpLocExec,cCodInt)
	
	If aRetFun[1]
		Return(aRetFun[2])
	Endif
	
	// Caso nao autorize retorna o erro de nao autorizado padrao...
	Eval(bAddCriPad)
	// Alias e caminho da critica.
	PLSCOMPCRI(aCodCri,"BR8")
	
Return(Eval(__bRetErr,"BR8",BR8->(BR8_CODPAD+BR8_CODPSA)))

/*/{Protheus.doc} PLLibPTGen
Funcao para verificar autorizacao de procedimentos solicitados pelo
PTU Online com valor inferior a 6 consultas eletivas - Realiza validacoes genericas
@type function
@author tuliocesar
@since 12/01/14
@version 1.0
/*/
Function PLLibPTGen(aDadUsr,aVldGen,dData,cHora,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,cCID,cLOCALExec,cCodEsp,cOpeRda,aDadRda,;
		cOpeSol,cCodPRFSol,lTratRda,nQtd,cRdaEDI,cFaces,cDente,aQtdBrow,cChavGui,cSequen,aFaces,cAlias,cChaveAux,cTpLocExec,cCodInt)
	
	LOCAL cUniPer      := ""
	LOCAL cNivel       := ""
	LOCAL cAliasAut    := ""
	LOCAL nI           := 0
	LOCAL nFor         := 0
	LOCAL nQtdPer      := 0
	LOCAL __aNiveis    := PLSESPNIV(cCdTbPd)
	LOCAL nNiveis      := (__aNiveis[1]+1)
	LOCAL aNivCobPTU   := {}
	LOCAL bChaveProc   := { || If(nFor == 1,cCodPro,Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])) }
	LOCAL lAchou       := .F.
	LOCAL lTratCar     := .T.
	LOCAL lCriAudit    := .F. //Por padrao, todas as criticas nesse processo nao sao enviadas para Auditoria
	LOCAL aRet         := {.F.,{}}
	LOCAL aRetFun      := {}
	LOCAL aQtd         := {}
	LOCAL aPerio       := {}
	LOCAL aCarencia    := {}
	LOCAL bAddCriPad   := { || PLSPOSGLO(PLSINTPAD(),__aCdCri001[1],__aCdCri001[2],cLOCALExec,nil,cTpLocExec),  aadd(aCodCri,{__aCdCri001[1],PLSBCTDESC(),cCdTbPd+"-"+cCodPro,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro}) }
	LOCAL cCodRda 	     := IiF(lTratRDA,( IiF(Len(aDadRda)>=2,aDadRda[2],"" ) ),"")
	LOCAL dDatCar   	:= aDadUsr[28]
	LOCAL cCodPla 		:= Iif(Len(aDadUsr)>=11,aDadUsr[11],"")
	LOCAL cVersao      := Iif(Len(aDadUsr)>=12,aDadUsr[12],"")
	// Verifico se vou checar regra de carencia
	If Len(aVldGen) >= 3 .and. aVldGen[3] != nil
		lTratCar := aVldGen[3]//indica se devo checar a regra de carencia
	Endif
	
	conout("Procurando registro no Alias "+cAlias)
	For nFor := 1 To nNiveis
		
		cChave := xFilial(cAlias)+cChaveAux+Eval(bChaveProc)
		
		DbSelectArea(cAlias)
		DbSetOrder(nFor)
		MsSeek(cChave)
		
		If Found()
			If nFor == 1
				lAchou := .T.
			Else
				lAchou := (__aNiveis[2,(nFor-1),3] == &(cAlias+"->"+cAlias+"_NIVEL"))
			Endif
		Else
			lAchou := .F.
		Endif
		// Se achou e esta ativo
		If lAchou .And. &(cAlias+"->"+cAlias+"_BENUTL") == "1"
			nQtdPer    := &(cAlias+"->"+cAlias+"_QTD")
			cUniPer    := &(cAlias+"->"+cAlias+"_UNCA")
			cNivel     := &(cAlias+"->"+cAlias+"_NIVEL")
			aQtd       := PlRetPaQtd(cAlias)
			aPerio	   := PlRetPaPer(cAlias)
			cAliasAut  := cAlias
			// Verifico a carencia
			conout("******************************")
			conout(cAlias+" Recno -> "+ cValtoChar(&(cAlias+"->(Recno())")))
			conout(cAlias+"->"+cAlias+"_UNCAR -> " +&(cAlias+"->"+cAlias+"_UNCAR"))
			conout(cAlias+"->"+cAlias+"_CARENC -> "+cValToChar(&(cAlias+"->"+cAlias+"_CARENC")))
			If lTratCar
				aRet := PLSTRATCar(&(cAlias+"->"+cAlias+"_UNCAR")  ,&(cAlias+"->"+cAlias+"_CARENC") ,;
					"1",dData,cHora,aDadUsr[28] ,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,;
					aDadUsr,cCID,cLOCALExec,cCodEsp,cOpeRda,aDadRda,cOpeSol,cCodPRFSol,lTratRda)
				
				If !aRet[1]
					PLSINCRI(aCodCri,aRet[2])
					Exit
				EndIf
				// Verifico grupos de cobertura de carencia
				aCarencia := {&(cAlias+"->"+cAlias+"_UNCAR"),&(cAlias+"->"+cAlias+"_CARENC"),"1",&(cAlias+"->"+cAlias+"_CLACAR"),cCodInt,dDatCar,.F.}
				If !Empty(aCarencia[4]) //A classe de carencia deve estar preenchida
					PlsClasCar(aCarencia,aDadUsr,cCdTbPd,cCodPro,cOpeUsr,cCodPla,cVersao,.T.,cAliasAut,cAlias)
					
					aRet := PLSTRATCar(aCarencia[1],aCarencia[2],aCarencia[3],dData,cHora,aDadUsr[28] ,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,;
						aDadUsr,cCID,cLOCALExec,cCodEsp,cOpeRda,aDadRda,cOpeSol,cCodPRFSol,lTratRda)
					
					If !aRet[1]
						PLSINCRI(aCodCri,aRet[2])
						Exit
					EndIf
				EndIf
			EndIf
			// Verifico o limite de quantidade
			aRet := PlsTratQtd(aDadUsr[2],dData,cHora,cCdTbPd,cCodPro,nQtd,nQtdPer,cUniPer,;
				cLOCALExec,nRegBD6,cNivel,aQtd,aPerio,aDadRDA,cCid,aDadUsr,;
				cAliasAut,cRdaEDI,cFaces,cDente,aFaces,aRet,aQtdBrow,cChavGui,;
				/*nPerdQtd*/,/*cPerdUni*/,/*cConsPer*/,cSequen)
			
			If !aRet[1]
				PLSINCRI(aCodCri,aRet[2])
				Exit
			EndIf
			// Verifico a periodiciade
			//Se a periodicidade varia por idade
			If &(cAlias+"->"+cAlias+"_DIFIDA") = '1'
				
				//As chaves na tabela de Period. dif. por idade são baseadas nos indices 1 de cada alias...
				//Se for criada uma chave diferente do indice, deve-se inclui-la como exceção nesta parte que busca a chave
				DbSelectArea("SIX")
				DbSetOrder(1) //INDICE+ORDEM
				If MsSeek(cAlias+"1")
					cChavePer := &(cAlias+ "->(" + AllTrim(SIX->CHAVE) + ")")
				End If
				
				aRetIdade := PLBUSDIFID(cAlias,cChavePer,aDadUsr[26],nPerioPer,cUniPerio)
				nPerioPer := aRetIdade[1]
				cUniPerio   := aRetIdade[2]
			Else
				nPerioPer := &(cAlias+"->"+cAlias+"_PERIOD")
				cUniPerio   := &(cAlias+"->"+cAlias+"_UNPERI")
			End If
			aRet := PLSTratPer(cMatrUsr,dData,cHora,cCdTbPd,cCodPro,nQtd,;
				nPerioPer,cUniPerio,cLOCALExec,aDadRDA,nRegBD6,;
				cCid,lTratRda,cNivel,aDadUsr,cFaces,aQtd,aPerio,;
				cAlias,cRdaEDI,cDente,aFaces,aRet,cCodEsp,cCodRda,;
				aQtdBrow,cChavGui,/*lPeriod*/,/*cCodProExc*/,cChaveAux,cSequen)
			
			If !aRet[1]
				lCriAudit := .T.
				PLSINCRI(aCodCri,aRet[2])
				Exit
			EndIf
			nFor := nNiveis + 1 //Forco para sair do laco
			// Se achou e nao esta ativo adiciona a critica de falta de cobertura
		ElseIf lAchou
			nFor := nNiveis + 1 //Forco para sair do laco
			
			Eval(bAddCriPad)
			PLSCOMPCRI(aCodCri,cAlias)
		EndIf
	Next
	// Verifico se achei parametrizacao
	If lAchou
		If aRet[1]
			aRetGer := {.T.,Eval(__bRetAut,"1",cAlias,cChaveAux,)}
		Else
			aRetGer := {.T.,Eval(__bRetErr,cAlias,cChaveAux,) }
			// Indica se o item pode ser enviado ou nao para auditoria
			Aadd(aRetGer[2],.T.)
			Aadd(aRetGer[2],IIF(lCriAudit,"1","0"))
		EndIf
	Else
		aRetGer := {.F.,{}}
	EndIf
	
Return(aRetGer)

/*/{Protheus.doc} PLVLDGRPTU
Funcao para verificar autorizacao de procedimentos solicitados pelo
PTU Online com valor inferior a 6 consultas eletivas - Pre-validacao dos Grupos de Cobertura
@type function
@author tuliocesar
@since 12/01/14
@version 1.0
/*/
Function PLVLDGRPTU(cAlias,cChaveAux,cSexo,cCodInt,dData,cHora,dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,;
		cCid,nQtd,cLOCALExec,aDadRda,cOpeSol,cCodPRFSol,lTratRda,cCodPla,cVersao,cTpLocExec,cFaces,cDente,;
		aFaces,aQtdBrow,aVldGen,cChavGui,cRDAEdi,cSequen,cCodEsp,cOpeRda,cCodInt)
	
	LOCAL aRetGer       := {.F.}
	LOCAL aRetFun       := {}
	LOCAL bRest         := { || If(!Empty(cOldAlias),(DbSelectArea(cOldAlias),DbSetOrder(nOldOrdem),DbGoTo(nOldRecno)),nil) }
	LOCAL cOldAlias     := Alias()
	LOCAL nOldOrdem     := IndexOrd()
	LOCAL nOldRecno     := Recno()
	LOCAL cFilSeek      := xFilial(cAlias)
	LOCAL nLenChave     := Len(cFilSeek+cChaveAux)
	LOCAL lNegado       := .F.
	LOCAL aCriSlv       := {}
	LOCAL cCodGruNeg    := ""
	LOCAL dDatCarEsp
	DEFAULT lTratRda    := .T.
	DEFAULT cCodPla     := ""
	DEFAULT cVersao     := ""
	DEFAULT cTpLocExec  := ""
	DEFAULT cFaces		:= ""
	DEFAULT cDente		:= ""
	DEFAULT aFaces      := {}
	DEFAULT aQtdBrow	:= {}
	DEFAULT aVldGen     := {}
	DEFAULT cChavGui    := ""
	DEFAULT cRdaEDI     := ""
	DEFAULT cSequen		:= ""
	DEFAULT cCodInt      := ""
	
	DbSelectArea(cAlias)
	DbSetOrder(1)
	If MsSeek(cFilSeek+cChaveAux)
		While ! Eof() .And. Subs((&(IndexKey())),1,nLenChave) == Subs(cFilSeek+cChaveAux,1,nLenChave)
			
			dDatCarEsp := dDatCar
			If FieldPos(cAlias+"_DATCAR") > 0
				If ! Empty(&(cAlias+"->"+cAlias+"_DATCAR"))
					dDatCarEsp := &(cAlias+"->"+cAlias+"_DATCAR")
				Endif
			Endif
			
			aRetFun := PLGRCOBPTU(cCodInt,&(cAlias+"->"+cAlias+"_CODGRU"),cCdTbPd,cCodPro,cSexo,dData,cHora,dDatCarEsp,; //PLSGRUCOB
			nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,cLOCALExec,aDadRda,cOpeSol,cCodPRFSol,lTratRda,;
				cCodPla,cVersao,cTpLocExec,cFaces,cAlias,cChaveAux,;
				cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cRdaEDI,cSequen,cCodEsp,cOpeRda,aDadUsr,cCodInt)
			
			
			If ValType(aRetFun) == "A"
				If   aRetFun[1]
					Eval(bRest)
					aRetGer := {.T.,Eval(__bRetAut,aRetFun[2],cAlias,cChaveAux+&(cAlias+"->"+cAlias+"_CODGRU"))}
					// Indica que passou na regra de 6 consultas
					Aadd(aRetGer[2],.T.)
					
					Return(aRetGer)
				Else
					cCodGruNeg := &(cAlias+"->"+cAlias+"_CODGRU")
					lNegado    := .T.
					aCriSlv    := aClone(aRetFun[2])
				Endif
			Endif
			DbSkip()
		Enddo
		
		If lNegado
			Eval(bRest)
			aCodCri := aClone(aCriSlv)
			aRetGer := {.T.,Eval(__bRetErr,cAlias,cChaveAux+cCodGruNeg)}
			// Se houve resposta de auditoria pre-determinada, incrementa resposta
			If len(aRetFun) > 5
				Aadd(aRetGer[2],aRetFun[5])
				Aadd(aRetGer[2],aRetFun[6])
			EndIf
			
			Return(aRetGer)
		Endif
		
	Endif
	
	Eval(bRest)
Return(aRetGer)

/*/{Protheus.doc} PLGRCOBPTU
Funcao para verificar autorizacao de procedimentos solicitados pelo
PTU Online com valor inferior a 6 consultas eletivas - Valida Grupos de Cobertura
@type function
@author tuliocesar
@since 12/01/14
@version 1.0
/*/
Function PLGRCOBPTU(cCodInt,cCodGru,cCdTbPd,cCodPro,cSexo,dData,cHora,dDatCarEsp,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,cLOCALExec,;
		aDadRda,cOpeSol,cCodPRFSol,lTratRda,cCodPla,cVersao,cTpLocExec,cFaces,cAlias,cChaveAux,;
		cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cRdaEDI,cSequen,cCodEsp,cOpeRda,aDadUsr,cCodInt)
	
	LOCAL bRest      := { || If(!Empty(cOldAlias),(DbSelectArea(cOldAlias),DbSetOrder(nOldOrdem),DbGoTo(nOldRecno)),nil) }
	LOCAL cOldAlias  := Alias()
	LOCAL nOldOrdem  := IndexOrd()
	LOCAL nOldRecno  := Recno()
	LOCAL nNiveis    := (__aNiveis[1]+1)
	LOCAL bAddCriPad := { || PLSPOSGLO(PLSINTPAD(),__aCdCri001[1],__aCdCri001[2],cLOCALExec,nil,cTpLocExec), aadd(aCodCri,{__aCdCri001[1],PLSBCTDESC(),cCdTbPd+"-"+cCodPro,BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro}) }
	LOCAL cTipCEmp   := aDadUsr[08]
	LOCAL cConEmp    := aDadUsr[09]
	LOCAL cVerCon    := aDadUsr[39]
	LOCAL cSubCon    := aDadUsr[41]
	LOCAL cVerSub    := aDadUsr[42]
	LOCAL lCobProd   := aDadUsr[34] == "1"
	LOCAL lCobGCP    := aDadUsr[35] == "1"
	LOCAL cConsPad   := aDadUsr[49]
	LOCAL lSeekVin   := .F.
	LOCAL cGruVin    := ""
	LOCAL aRetFun    := {}
	
	// Valida no grupo de cobertura...
	aRetFun := PLLibPTGen(aDadUsr,aVldGen,dData,cHora,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,cCID,cLOCALExec,cCodEsp,cOpeRda,aDadRda,;
		cOpeSol,cCodPRFSol,lTratRda,nQtd,cRdaEDI,cFaces,cDente,aQtdBrow,cChavGui,cSequen,aFaces,;
		"BG8",cCodInt+cCodGru+cCdTbPd,cCodPro,cTpLocExec)
	If aRetFun[1]
		Eval(bRest)
		Return(aRetFun[2])
	Endif
	// Procura na TDE...
	BG7->(DbSetOrder(1))
	BG7->(MsSeek(xFilial("BG7")+cCodInt+cCodGru))
	
	If BG7->(Found())
		lSeekVin := ! Empty(BG7->BG7_GRUVIN)
		cGruVin  := BG7->BG7_GRUVIN
		// Procura no Grupo Vinculado...
		If lSeekVin
			// Valida no grupo de cobertura...
			aRetFun := PLLibPTGen(aDadUsr,aVldGen,dData,cHora,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,cCID,cLOCALExec,cCodEsp,cOpeRda,aDadRda,;
				cOpeSol,cCodPRFSol,lTratRda,nQtd,cRdaEDI,cFaces,cDente,aQtdBrow,cChavGui,cSequen,aFaces,;
				"BG8",cCodInt+cGruVin+cCdTbPd,cCodPro,cTpLocExec)
			
			If aRetFun[1]
				Eval(bRest)
				Return(aRetFun[2])
			Endif
		Endif
	Endif
	
	Eval(bRest)
Return("NCR") //Nao checado regras para este grupo de cobertura

/*/{Protheus.doc} PLBUSDIFID
Funcao para localizar a regra de periodicidade de acordo com a idade do beneficiario
@type function
@author tuliocesar
@since 22/10/15
@version 1.0
/*/
Function PLBUSDIFID(cAlias,cChave,dDataNasc,nPerioPer,cUniPerio)
	
	LOCAL aRet := {}
	LOCAL nPerioPerAux := nPerioPer
	LOCAL cUniPerioAux := cUniPerio
	
	DbSelectArea("B1Y")
	B1Y->(DbSetOrder(1))
	If B1Y->(MsSeek(xFilial("B1Y")+cAlias+cChave))
		While !B1Y->(Eof()) .and. xFilial("B1Y") == B1Y->B1Y_FILIAL .and. B1Y->B1Y_ALIAS == cAlias .and. alltrim(B1Y->B1Y_CHAVE) == alltrim(cChave)
			//Transformo a idade do beneficiario e a idade da regra em dias para compara-las
			nIdadeDias := PlsEntrePeri(dDataNasc,time(),Date(),time())[1]
			nPeriDias := PLSCalcDia(B1Y->B1Y_IDADE,B1Y->B1Y_TIDADE,"1")
			//Se a idade estiver dentro do critério, recupero a regra e saio da busca
			//Desta forma a primeira regra encontrada é a que valerá.
			If nIdadeDias <= nPeriDias
				aRet := {B1Y->B1Y_PERIOD,	B1Y->B1Y_UNPERI,.T.}
				Exit
			EndIf
			
			B1Y->(DbSkip())
		EndDo
		If Len(aRet) = 0
			aRet := {nPerioPerAux,	cUniPerioAux,.F.}
		EndIf
	Else
		aRet := {nPerioPerAux,	cUniPerioAux,.F.}
	EndIf
	
Return aRet

//Função para Verificar se há anexo OPME vinculado que já tenha o procedimento autorizado
//é necessario o Seek na BD5 devido o Digitação offline lá no portal, com isso garantimos o funcionamento 
//tanto na alteraão da guia, quanto no outras despesas.
Static function VlAnexAud(cGuiRef, cCodPro, cCdTbPd)
Local lAudita := .T.
Local aGuiaZ := {}
Local nIz		:= 0
Local aArea1	:= B72->(GetArea())
Local aArea2	:= B53->(GetArea())
Local aArea3	:= BD5->(GetArea())

If !empTy(cGuiRef)
	//Teste para o digitação offline -> Outras Despesas
	BD5->(DbSetOrder(17))
	IF BD5->(MsSeek(xfilial("BD5") + cGuiRef))
		cGuiref := AllTrim(BD5->BD5_GUIPRI)
	EndIf
	
	aGuiaZ := PLS790VGOP("", cGuiRef) //Buscamos as guias vinculadas
	
	If !EmpTy(aGuiaZ)
		B53->(DbSetOrder(1)) //B53_FILIAL+B53_NUMGUI+B53_ORIMOV
		For nIz := 1 To Len(aGuiaZ)
	
			If B53->(DbSeek(xFilial("B53")+aGuiaZ[nIz]))
	
				B72->(DbSetOrder(1)) //B72_FILIAL+B72_ALIMOV+B72_RECMOV+B72_SEQPRO+B72_CODGLO+B72_CODPAD+B72_CODPRO
				If B72->(DbSeek(xFilial("B72")+B53->B53_ALIMOV + AllTrim(B53->B53_RECMOV)))
	
					While !B72->(Eof()) .And. xFilial("B72") + B53->(B53_ALIMOV + B53_RECMOV) == B72->(B72_FILIAL + B72_ALIMOV + B72_RECMOV)		
						If B72->B72_PARECE == "0" .AND. AllTrim(B72->B72_CODPRO) == Alltrim(cCodPro) .AND. B72->B72_CODPAD == cCdTbPd
							lAudita := .F. //Se chegou aqui, está autorizado no anexo, então não vai criticar auditoria
							Exit
						EndIf								
	
						B72->(DbSkip())
					EndDo
				EndIf		
			EndIf
		Next
	EndIf
EndIf

restArea(aArea1)
restArea(aArea2)
restArea(aArea3)

Return lAudita