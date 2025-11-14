#INCLUDE "plsxaut.ch"

STATIC __aNiveis
STATIC __bRetErr 	:= { |cNivCri,cChaveAut| {.F.,aCodCri,cNivCri,cChaveAut} }
STATIC __bRetAut 	:= { |cAutoriza,cNivAut,cChaveAux| {.T.,cAutoriza,cNivAut,cChaveAux} }
STATIC __bErrXML	:= { |aCodCri| cNvCriXML := PL973PATH(aCodCri)}
STATIC aCodCri   	:= {}
STATIC nItensBrw 	:= 0

#include "PROTHEUS.CH"
#include "PLSMCCR.CH"
#include "PLSMGER.CH"
#include "TOPCONN.CH"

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
#define __aCdCri09U {"09U",STR0179}//"Guia possui cobranca de participacao nao prevista na composicao do evento"
#define __aCdCri210 {"906",STR0180}//"Matrícula intercâmbio inválida, rever cadastro beneficiário"
#define __aCdCri211 {"0A1",STR0177}//"RDA Bloqueada na data do procedimento"
#define __aCdCri213 {"584",STR0181}//"Procedimento fora da Data de Internação e Data de alta"
#define __aCdCri214 {"0A2",STR0182}//"RDA Bloqueada nas exceções do Produto x RDA´s (Redes referenciadas para Cooperativas)."
#define __aCdCri216 {"0A3",STR0183}//"RDA não encontrada na Rede Referenciada deste Produto (Cooperaticas Médicas)."

/*/{Protheus.doc} PLSAUTP
//Autorizacao de Procedimentos
@author tulio cesar
@since 20/04/2000
@param dData, data
@param cHora, caracter
@param cCdTbPd, caracter
@param cCodPro, caracter
@param nQtd, numeric
@param aDadUsr, array
@param nRegBD6, numeric
@param aDadRDA, array
@param cTipo, caracter
@param lTratRDA, logical
@param cCid, caracter
@param lTratUsr, logical
@param cLOCALExec, caracter, "1" - Autorizacao/"2" - Processamento de Conta
@param lTratSolic, logical
@param cOpeSol, caracter
@param cCodPRFSol, caracter
@param cAno, caracter
@param cMes, caracter
@param cPadInt, caracter
@param cPadCon, caracter
@param cRegAte, caracter
@param lValorGC, logical
@param cCodPRFExe, caracter
@param cProRel, caracter
@param nPrPrRl, numeric
@param cOpeExe, caracter
@param aValAcu, array
@param cAteRNA, caracter
@param cGuiaOpe, caracter
@param cGuiaEmp, caracter
@param cSequen, caracter
@param cNumeroGuia, caracter
@param lRegPagAto, logical
@param cTpLocExec, caracter
@param cFaces, caracter
@param lMudFase, logical
@param cSenhaAut, caracter
@param cTipPreGui, caracter
@param cGrpInt, caracter
@param aObsolet, array
@param cRdaEDI, caracter
@param cChavLib, caracter
@param cAreaAbr, caracter
@param aDiarGui, array
@param aDiarPre, array
@param cDente, caracter
@param aFaces, array
@param lRecursivo, logical
@param lTratExe, logical
@param lTratPagRda, logical
@param cTipoProc, caracter
@param cCodEsp, caracter
@param aQtdBrow, array
@param aVldGen, array
@param cCodLoc, caracter
@param cChavGui, caracter
@param lReembolso, logical
@param cTpProc, caracter
@param lRpc, logical
@param cAliasCab, caracter
@param cRegInt, caracter
@param cTipAte, caracter
@param lNProPac, logical
@param lBK6BAU, logical
@param cFinAte, caracter
@param cGrauPa, caracter
@param lElegibil, logical
@param cGuiJur, caracter
@param aBD7, array
@param cEspSol, caracter
@param cEspExe, caracter
@param dDatCab, data
@param lCriDatSup, logical
@param cTipGuia, caracter
@param cStProc, caracter
@param aCritCab, array
@param lVerWeb, logical
@param lCid, logical
@param lPtuOnline, logical
@param lInter, logical
@param aRetAudPTU, array
@return array, nivel de autorização ou o nivel de critica com seus respectivos complementos
/*/
Function PLSAUTP(dData,cHora,cCdTbPd,cCodPro,nQtd,aDadUsr,nRegBD6,aDadRDA,cTipo,;
				 lTratRDA,cCid,lTratUsr,cLOCALExec,lTratSolic,cOpeSol,cCodPRFSol,cAno,cMes,;
				 cPadInt,cPadCon,cRegAte,lValorGC,cCodPRFExe,cProRel,nPrPrRl,cOpeExe,aValAcu,cAteRNA,;
				 cGuiaOpe,cGuiaEmp,cSequen,cNumeroGuia,lRegPagAto,cTpLocExec,cFaces,lMudFase,cSenhaAut,;
				 cTipPreGui,cGrpInt,aObsolet,cRdaEDI,cChavLib,cAreaAbr,aDiarGui,aDiarPre,cDente,aFaces,;
				 lRecursivo,lTratExe,lTratPagRda,cTipoProc,cCodEsp,aQtdBrow,aVldGen,cCodLoc,cChavGui,;
				 lReembolso,cTpProc,lRpc,cAliasCab,cRegInt,cTipAte,lNProPac,lBK6BAU,cFinAte,cGrauPa,lElegibil,;
				 cGuiJur,aBD7,cEspSol,cEspExe,dDatCab,lCriDatSup,cTipGuia,cStProc,aCritCab,lVerWeb,lCid,lPtuOnline,lInter,aRetAudPTU)

LOCAL nRecBAX		:= 0
LOCAL nQtdX			:= 1
LOCAL i				:= 1
LOCAL nOrdBAX       := 0
LOCAL nFor          := 0
LOCAL nQtdCH       	:= 0
LOCAL nLimCH        := 0
LOCAL nPos          := 0
LOCAL nI       		:= 0
LOCAL nPos1    		:= 0
LOCAL nPos2    		:= 0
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
LOCAL cOpeOri    	:= aDadUsr[45]
LOCAL cOpeUsr 		:= Iif(Len(aDadUsr)>=37,aDadUsr[37],"")
LOCAL cMatrUsr 		:= Iif(Len(aDadUsr)>=38,aDadUsr[38],"")
LOCAL cMatric    	:= aDadUsr[2]
LOCAL cViaCartao 	:= StrZero(aDadUsr[53],2)
LOCAL cMatAnt    	:= AllTrim(aDadUsr[3])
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
LOCAL j				:= 0
LOCAL lVldPrIn      := .T. //Por padrao, o sistema vai checar procedimentos incompativeis para todos os eventos, vou usar essa variavel para via PE tratar a execao, ou seja, mantem a critica ativa mas so chama o funcao no procedimento do PE
LOCAL nLimProc      := GETNEWPAR("MV_QTDPROC",0)
LOCAL cCritAux		:= ""
LOCAL lVldRda 		:= .T.
Local nCompo        := 0
LOCAL nCri09U       := 0
LOCAL aCri09U		:= {}
LOCAL cTissVer		:= PLSTISSVER()
Local lCallTiss		:= ( GetRemoteType() == -1 .Or. Type("oMainWnd") == "U" )
Local lLibera 		:= Iif(FunName() = "PLSA094A" .And. Type("M->BE1_NUMLIB") == "C" .And. !Empty(M->BE1_NUMLIB),.T.,.F.)
Local cBA1DATCAR    := ""
Local aCodSCri		:= {}
Local aRetInc		:= {.T.,{},"",""}
LOCAL lBypGlo		:= GetNewPar("MV_PLBYGLO", .F.)
Local aRetDMB		:= {}

PRIVATE cHshLib		:= ""

DEFAULT aCritCab	:= {}
DEFAULT nPrPrRl     := 0
DEFAULT nRegBD6		:= 0
DEFAULT cPadInt     := ""
DEFAULT cPadCon     := ""
DEFAULT cRegAte     := "1"
DEFAULT cLOCALExec  := "1"
DEFAULT cAno        := ""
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
DEFAULT lTratExe    := .T.
DEFAULT lTratPagRda := .T.
DEFAULT lNProPac	:= .F.
DEFAULT lRpc		:= .T.
DEFAULT cOpeExe     := PLSINTPAD()
DEFAULT aValAcu     := {}
DEFAULT aDiarGui	:= {}
DEFAULT aDiarPre    := {}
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

cTipPreRDA 	:= IiF(lTratRDA,( IiF(Len(aDadRda)>=27,aDadRda[27],"" ) ),"")
cCodOpeRDA 	:= IiF(lTratRDA,( IiF(Len(aDadRda)>=28 .And. !Empty(aDadRda[28]) ,aDadRda[28],IiF(Len(aDadRda)>14,aDadRda[14],""))),"")
cCodRda 	:= IiF(lTratRDA,( IiF(Len(aDadRda)>=2,aDadRda[2],"" ) ),"")

//Verifica as criticas que ja foram verificadas na liberação
if lBypGlo
	PlsBypGlo(cTipGuia,cChavLib,cCdTbPd,cCodPro)
endif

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
      	aDadRda[15] := cCodEsp
      Endif
   Endif

Endif


If IsInCallStack("PLSXMUDFAS")
	aCodCri := {}
ElseIf nQtd >= 1
	aCodCri := {}
Else
	If ValType(nItensBrw) == "N" .OR. SUBSTR(readvar(),7,7) $ "_CODPRO" // ESSA TRATATIVA SE DÁ PARA VERIFICAR SE É UM ITEM NOVO NA GUIA OU UM JA EXISTENTE PARA QUE NÃO ACOMULE CRITICAS DE OUTROS ITENS E OU ZERA AS CRITICAS DO ITEM CORRENTE
		If nItensBrw<> Val(cSequen) .OR. SUBSTR(readvar(),7,7) $ "_CODPRO"
			nItensBrw := Val(cSequen)
			aCodCri   := {}
		Endif
	Endif
Endif

If !lTratUsr
   aRet := {.T.,"","NTU",nil}
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ se for atendimento ao recen nascido nao tratar rda
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If cAteRNA == "1"
   lTratRDA := .F.
   If Len(aVldGen) >= 5 
   	aVldGen[5] := .T.
   else
	   aadd(aVldGen,nil)
	   aadd(aVldGen,nil)
	   aadd(aVldGen,nil)
	   aadd(aVldGen,nil)
	   aadd(aVldGen,.T.)
    Endif	   
Endif

lChkExec := (cOpeExe == PLSINTPAD())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta matriz de apoio __aNiveis...                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
__aNiveis := PLSESPNIV(cCdTbPd)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PE para realizar validacoes iniciais customizadas pelo cliente           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PLVLPROAUT")
    aRetCri  := ExecBlock("PLVLPROAUT",.F.,.F.,{cCdTbPd,cCodPro,cDente,cFaces,nQtd,dData,cHora,cSequen,aDadRDA,cLOCALExec,cTpLocExec})
    If !aRetCri[1]
	    Eval(bRest)
        Return(aRetCri)
    EndIf
EndIf

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a RDA estava bloqueada na data³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
If !A360CHEBLO(cCodRda,dData,.T.)
	If PLSPOSGLO(PLSINTPAD(),__aCdCri211[1],__aCdCri211[2],cLOCALExec,'1',cTpLocExec)
		AaDd(aCodCri,{__aCdCri211[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})

		// Alias e caminho da critica.
		PLSCOMPCRI(aCodCri,"BAU")

		//eval(bRest)
		Return(eval(__bRetErr,"BAU",cCdTbPd + cCodPro))
	EndIf
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o procedimento informado e existente na tabela padrao...     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRetProc := PLSVLDPTP(cCdTbPd,cCodPro,cLOCALExec,cTpLocExec)
If ! aRetProc[1]
	Eval(bRest)
   	Return(aRetProc)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Conforme a especialidade valida parametrizacao do tipo de rede de atendimento e produto.
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If Len(aCritCab) > 0
	For nP:=1 to len(aCritCab)
		If Ascan(aCritcab[nP],{|x| x[1] == __aCdCri074[1]}) >0
			lVldRda :=.F. // ja validou no cabecalho
	    Endif
	    exit
	Next

Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se e item generico PTU solicitado pelo Portal                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUnimeds .And. lVerWeb .And. cOpeOri <> PLSINTPAD() .And. Alltrim(cCodPro) $ cDesGenPtu
	If PLSPOSGLO(PLSINTPAD(),__aCdCri209[1],__aCdCri209[2],cLOCALExec,'1',cTpLocExec)
		AaDd(aCodCri,{__aCdCri209[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})

		// Alias e caminho da critica.
		PLSCOMPCRI(aCodCri,"BA0")

		//eval(bRest)
		Return(eval(__bRetErr,"BAO",cCdTbPd + cCodPro))
	EndIf
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se e PTU Online pelo Portal com Matricula sem 17 caracteres     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento para informar aonde esta configurada a co-participação³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		aCobertPro  := PLSAUTPDIR(cOpeOri,SubStr(aDadUsr[2],5,12),cCdTbPd,cCodPro,aDadUsr,dData,cHora,nil,nil,.F.,nil,nQtd,nil,nil,nil,;
 					  cGuiaOpe,cGuiaEmp,aDadUsr[11],aDadUsr[12],.T.,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,;
					  {.F.,.F.,.F.,.F.,.T.,.T.,.T.,.F.,.F.,.F.,.F.})//rodo para pegar o nivel de cobertura, vou precisar para calcular a co participacao

		eval(bRest)
		return(eval(__bRetErr,iif(aDadUsr[24]=="1","BBI","BBK"),If(ValType(aCobertPro) == "A" .and.  Len(aCobertPro) > 0,aCobertPro[4],cCdTbPd + cCodPro)))
	endIf
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o procedimento informado e obrigatorio informar a Cid...     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCid
	aRetProc := PLSVLDOCD(cCdTbPd,cCodPro,cLOCALExec,cCid,nQtd,lTratSolic,lTratExe,cTpLocExec,cTipoProc,cChavGui)
	If !aRetProc[1]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento para informar aonde esta configurada a co-participação³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCobertPro  := PLSAUTPDIR(cOpeOri,SubStr(aDadUsr[2],5,12),cCdTbPd,cCodPro,aDadUsr,dData,cHora,nil,nil,.F.,nil,nQtd,nil,nil,nil,;
 					  cGuiaOpe,cGuiaEmp,aDadUsr[11],aDadUsr[12],.T.,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,;
					  {.F.,.F.,.F.,.F.,.T.,.T.,.T.,.F.,.F.,.F.,.F.})//rodo para pegar o nivel de cobertura, vou precisar para calcular a co participacao

		eval(bRest)
		return(eval(__bRetErr,iif(ValType(aCobertPro) == "A" .and.  Len(aCobertPro) > 0,aCobertPro[3],"BR8"),If(ValType(aCobertPro) == "A" .and.  Len(aCobertPro) > 0,aCobertPro[4],cCdTbPd + cCodPro)))
	Endif
Else
	aRetProc := {.T.}
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Verifica se o usuario esta internado
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if cTipGuia == '03'
	if PLSPOSGLO(PLSINTPAD(),__aCdCri207[1],__aCdCri207[2],cLOCALExec,'1',cTpLocExec)
		if PLSPACINT(cMatric,dDataBase,If(!Empty(cAliasCab),(&("M->"+cAliasCab+"_ATERNA")="1"),nil))
			AaDd(aCodCri,{__aCdCri207[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})

			// Alias e caminho da critica.
			PLSCOMPCRI(aCodCri,"BE4")

			eval(bRest)
			return(eval(__bRetErr,"BE4",cCdTbPd + cCodPro))
		endIf
	endIf
endIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o procedimento autorizado consta na liberacao de origem      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cChavLib) .And. cLOCALExec <> '2'
   If PLSPOSGLO(PLSINTPAD(),__aCdCri098[1],__aCdCri098[2],cLOCALExec,'1',cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri098[1]} )

	  	BEA->( DbSetOrder(12) )
		If ! BEA->(MsSeek( xFilial("BEA") + cChavLib ))
		   BEA->(DbSetOrder(1))
		   BEA->(MsSeek( xFilial("BEA") + cChavLib ))
		Endif
		If BEA->(Found())

		   BE2->(DbSetOrder(6))
		   cChvBE2Aux := BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT) + cCdTbPd + cCodPro +Space( TamSx3("BE2_CODPRO")[1]-Len(cCodPro) )  + cDente + Space( TamSx3("BE2_DENREG")[1]-Len(cDente) ) + cFaces + Space( TamSx3("BE2_FADENT")[1]-Len(cFaces) )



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
			   ElseIf BE2->(FieldPos("BE2_SALDO")) > 0

			        nSaldo := 0
			        While !BE2->(Eof()) .and. xFilial("BE2")+cChvBE2Aux == BE2->(BE2_FILIAL+BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT+BE2_CODPAD+BE2_CODPRO+BE2_DENREG+BE2_FADENT)
			        	nSaldo += BE2->BE2_SALDO
			        	BE2->(DbSkip())
			        Enddo
			        If nQtd > nSaldo
						PLSPOSGLO(PLSINTPAD(),__aCdCri162[1],__aCdCri162[2],cLOCALExec,'1',cTpLocExec)
						AaDd(aCodCri,{__aCdCri162[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})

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
	aAdd(aCri09U,{BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,{},{}})//CodPad,CodPro,Sequen,{aCompo},{Unm's}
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


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for matmed atualizo a variavel										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lMatMed := cTpProc $ '1,2'
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Eventual
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
lIntEve  := ( lUnimeds ) .And. ( cOpeOri <> PLSINTPAD() )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Repasse
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If Len(aDadUsr) >= 43
	lRepasse := If(AllTrim(aDadUsr[43])=='02',.T.,.F.)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para avaliar a troca da operadora origem...             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PLSCHGOO")
   aRetPtoEnt := ExecBlock("PLSCHGOO",.F.,.F.,{cOpeOri,lIntEve})
   lIntEve := aRetPtoEnt[1]
   cOpeOri := aRetPtoEnt[2]
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Analisar caso de usuario de outra operadora...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If lIntEve .And. !lRepasse
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Tratamento para bloqueio de atendimento de usuarios de outras operadoras |
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   BA0->(DbSetOrder(1))
   If BA0->(FieldPos("BA0_BLOINO")) > 0 .And. BA0->(MsSeek(xFilial("BA0")+cOpeOri)) .And. PLSPOSGLO(PLSINTPAD(),__aCdCri096[1],__aCdCri096[2],cLOCALExec,nil,cTpLocExec) .And. BA0->BA0_BLOINO == '1'

      	AaDd(aCodCri,{__aCdCri096[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})

    	// Alias e caminho da critica.
		PLSCOMPCRI(aCodCri,"BA0")

   		BA0->(DbSetOrder(nOrdBA0))
   		BA0->(DbGoTo(nRecBA0))

		aRet := Eval(__bRetErr,"BA0",cOpeOri)
		lFim := .T.
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   //³ Usuario nao esta bloqueado
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   Else
       BA0->(DbSetOrder(nOrdBA0))
       BA0->(DbGoTo(nRecBA0))
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Antes de chacar qualquer regra verifica se for consulta o tempo de retorn³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       aPerio 	:= PlRetPaPer("BR8")
	   aRet 	:= 	PLSTratPer(cMatric,dData,cHora,cCdTbPd,cCodPro,nQtd,0,"",cLOCALExec,aDadRda,nRegBD6,cCid,lTratRda,;
 	                    		"1",aDadUsr,cFaces,aQtd,aPerio,"",cRdaEDI,cDente,aFaces,nil,nil,nil,aQtdBrow,cChavGui,nil,nil,nil,cSequen)
       If !aRet[1]
 			PLSINCRI(aCodCri,aRet[2])
          	aRet := Eval(__bRetErr,"INT","")
       	    lFim := .T.
       Else
           	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
           	//³ Tratar o executante p/ usuario d intercambio...                          ³
           	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           	If lTratExe

			  aRet := PLSTratExe(cCdTbPd,cCodPro,lTratRDA,lTratUsr,lChkExec,cLOCALExec,cCodPRFExe,;
			  					 aRetPro,aDadRda,aDadUsr,,dData,cCodEsp,cCodLoc,cOpeExe,,aBD7,cEspSol,cEspExe)

              If !aRet[1]
					PLSINCRI(aCodCri,aRet[2])
   		         	aRet := Eval(__bRetErr,"BBM",PLSINTPAD()+cCodEsp+cCdTbPd+cCodPro)
   		         	lFim := .T.
              EndIf

           	EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Tratar o solicitante p/ usuario d intercambio...                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lTratSolic
				aRet := PLSTratSol(cOpeSol,cCdTbPd,cCodPro,aDadRda,aDadUsr,cLOCALExec,cCodLoc,lTratSolic,@aRet,cCodPRFSol,lTratRDA,dData,cCodEsp,cTipoProc)

                BA0->(DbSetOrder(1))//BA0_FILIAL+BA0_CODIDE+BA0_CODINT
                If BA0->(DbSeek(xFilial("BA0")+cOpeOri)) .And. BA0->BA0_ONLINE == "1"
                    lOpeOnline := .T.
                EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Chacar regra dos 300 chs...                                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					//³ rodo para pegar o nivel de cobertura, vou precisar para calcular a co participacao
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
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
						aRet := aClone(Iif(!aRet[1], aRet, aAuxRetPro)) //Se o aRet não tiver criticas, Apaga tudo que esta no aRet
						lFim := .T.
					EndIf

				EndIf
			Else
				aOldCodCri  := aClone(aCodCri)
				aCodCri	 := {}
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				//³ rodo para pegar o nivel de cobertura, vou precisar para calcular a co participacao
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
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
					aRet := aClone(Iif(!aRet[1], aRet, aAuxRetPro))
					lFim := .T.
				EndIf
			EndIf
           	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
           	//³ Tratamento de abrangencia no intercambio
           	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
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
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Verificacao solicitacao normal                                           ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       If lMudFase .And. !lPtuOnline
	      If ( Empty(cSenhaAut) .Or. Val(cSenhaAut) == 0 )
		        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		   		//³ Antes de chacar qualquer regra verifica se for consulta o tempo de retorn³
		   		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   		aRet := PLSTratPer(cMatric,dData,cHora,cCdTbPd,cCodPro,nQtd,0,"",cLOCALExec,aDadRda,nRegBD6,cCid,lTratRda,"1",aDadUsr,;
									cFaces,aQtd,aPerio,"",cRdaEDI,cDente,aFaces,nil,nil,nil,aQtdBrow,cChavGui,nil,nil,nil,cSequen)
	            If !aRet[1]
					PLSINCRI(aCodCri,aRet[2])

					aRet := Eval(__bRetErr,"INT","")
					lFim := .T.
				Else
			        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			        //³ Chacar regra dos 300 chs...                                              ³
			        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
			        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			        //³ Tratamento de abrangencia no intercambio
			        //| O tratamento anterior nao atendia a demanda de mercado para MULTI-Opera
			        //| doras, por isso o linha abaixo devera ser descontinuada na versao 9
			        //| Daher 21/08/2006
			        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		           	aRetAbr := PLSABRANG(cAreaAbr,cLocalExec,cTpLocExec,cCdTbPd,cCodPro,aDadUsr,aDadRda)
		           	If !aRetAbr[1]
					   PLSINCRI(aCodCri,aRetAbr[2])
	    	           aRet := Eval(__bRetErr,"BIA",cAreaAbr+cCdTbPd+cCodPro)
				       lValCob := .F.
				       lFim := .T.
		       	   	EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					//³ Se nao tem criticas ate aqui entra na validacao de cobertura
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					If lValCob
						aOldCodCri	:= aClone(aCodCri)
						aCodCri	 	:= {}
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
						//³ rodo para pegar o nivel de cobertura
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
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
	      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	      //³ a guia existe, e muda de fase e existe a senha, nao existe motivo p glosar autoriza...			       ³
	      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	      Else
				aOldCodCri  := aClone(aCodCri)
				aCodCri	 	:= {}
		        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		        //³ Rodo para pegar o nivel de cobertura
		        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				aAuxRetPro  := PLSAUTPDIR(cOpeUsr,cMatrUsr,cCdTbPd,cCodPro,aDadUsr,dData,cHora,nil,nil,.F.,nil,nQtd,cLOCALExec,nil,nil,;
											cGuiaOpe,cGuiaEmp,cCodPla,cVersao,.T.,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,;
											{.F.,.F.,.F.,.F.,.T.,.T.,.T.,.F.,.F.,.F.,.F.},,lTratSolic,lTratExe,aBD7,cEspSol,cEspExe)

				aCodCri     := aClone(aOldCodCri)
		        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		        //³ Atencao - se negar vai autorizar pq ja tem senha/muda fase/a guia ja existe
		        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				If !aAuxRetPro[1]
					aRet := Eval(__bRetAut,BR8->BR8_AUTORI,"BR8",BR8->(BR8_CODPAD+BR8_CODPSA))
					lFim := .T.
				Else
					aRet := aClone(aAuxRetPro)
					lFim := .T.
				EndIf
	      EndIf
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Verificacao recebimento de solicitacao PTU Online                        ³
	   //³																			³
	   //³ a.1) A Unimed Origem devera responder "autorizado" ou "negado" e nao		³
       //³ podera colocar com status de "em estudo" os procedimentos com valor 		³
       //³ menor ou igual a seis consultas medicas eletivas. Nestes casos apenas	³
       //³ checara as seguintes informacoes: situacao cadastral (beneficiario ativo ³
       //³ ou nao); mensalidade em dia (ou nao); carencia se houver; abrangencia	³
       //³ contratual do plano; e tipo de acomodacao. Com ressalva dos procedimentos³
       //³ com limite tecnico e dos constantes dos itens b2 e b3 que poderao ser 	³
       //³ respondido "em estudo". Nao pode ocorrer negativa com a justificativa de ³
       //³ limite tecnico. Neste caso, a Unimed Executora informara ao prestador que³
       //³ a solicitacao esta "em estudo".             								³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       ElseIf lPtuOnline .And. !lInter
           cCdProCon     := GetNewPar("MV_PLPTUCE","")

           If !Empty(cCdProCon)
	           aVlrCON := PLSCALCEVE(Substr(cCdProCon,1,2),Substr(cCdProCon,3,len(cCdProCon)),cAno,cMes,PlsIntPad(),cCodRda,cCodEsp,aDadRda[21],cCodLoc,nQtd,;
		                                dData,aDadUsr[48],cPadInt,cRegAte,0,aDadUsr,cPadCon,{},Nil,Nil,Nil,Nil,cHora,,Nil,Nil,Nil,;
		                                {},Nil,Nil,Nil,{},Nil,.F.,0,{},Nil,Nil,Nil,"","",nQtd,0,)


	           aVlrEVE := PLSCALCEVE(cCdTbPd,cCodPro,cAno,cMes,PlsIntPad(),cCodRda,cCodEsp,aDadRda[21],cCodLoc,nQtd,;
		                                dData,aDadUsr[48],cPadInt,cRegAte,0,aDadUsr,cPadCon,{},Nil,Nil,Nil,Nil,cHora,,Nil,Nil,Nil,;
		                                {},Nil,Nil,Nil,{},Nil,.F.,0,{},Nil,Nil,Nil,"","",nQtd,0,)

	           //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		       //³ LOG para procedimentos sem valor, sera realizada verificacao normal          |
			   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	           If len(aVlrEVE) > 1 .And. aVlrEVE[2] == 0
	               PlsPtuLog(cCdTbPd+"-"+cCodPro+" -> Procedimento com valor zerado, sera realizada a verificação de regras normais.")
	           EndIf
	           //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		       //³ LOG para procedimentos com valor superior a 6 consultas                      |
			   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			   If len(aVlrCON) > 1 .And. aVlrCON[2] >0  .And. len(aVlrEVE) > 1 .And. aVlrEVE[2] > 0 .And. ;
	              (aVlrEVE[2] >= (aVlrCON[2] * 6))
	               PlsPtuLog(cCdTbPd+"-"+cCodPro+" -> Verificação de regras para procedimento com valor superior a 6 consultas eletivas.")
			       PlsPtuLog("Valor procedimento -> R$ "+Alltrim(Transform(aVlrEVE[2], "@E 999,999,999.99")))
			       PlsPtuLog("Valor 6 consultas  -> R$ "+Alltrim(Transform(aVlrCON[2] * 6, "@E 999,999,999.99")))
			   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		       //³ Verifica se o procedimento solicitado custa menos que o valor de 6 consultas |
			   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			   ElseIf len(aVlrCON) > 1 .And. aVlrCON[2] >0  .And. len(aVlrEVE) > 1 .And. aVlrEVE[2] > 0 .And. ;
	              (aVlrEVE[2] < (aVlrCON[2] * 6))

		           lFim := .T.
			       PlsPtuLog(cCdTbPd+"-"+cCodPro+" -> Verificação de regras para procedimento com valor inferior a 6 consultas eletivas.")
			       PlsPtuLog("Valor procedimento -> R$ "+Alltrim(Transform(aVlrEVE[2], "@E 999,999,999.99")))
			       PlsPtuLog("Valor 6 consultas  -> R$ "+Alltrim(Transform(aVlrCON[2] * 6, "@E 999,999,999.99")))
			       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				   //³ Tratamento de abrangencia no intercambio									|
				   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				   aRetAbr := PLSABRANG(cAreaAbr,cLocalExec,cTpLocExec,cCdTbPd,cCodPro,aDadUsr,aDadRda)
				   If !aRetAbr[1]
				       PLSINCRI(aCodCri,aRetAbr[2])
				       aRet := Eval(__bRetErr,"BIA",cAreaAbr+cCdTbPd+cCodPro)
				       aRetAudPTU := {.T.,"0"}//Forca para nao ir a auditoria
				   EndIf
				   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				   //³ Verifica se ha critica financeira    									|
				   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				   If aRet[1]
				       aRetAux := PLSVLDFIN(cMatric,dData,cCdTbPd,cCodPro,cLocalExec,aDadUsr,nil,nil,nil,cTpLocExec)
					   If !aRetAux[1]
					       PLSINCRI(aCodCri,aRetAux[2])
					       aRet := Eval(__bRetErr,"ONL",cCdTbPd+cCodPro)
						   aRetAudPTU := {.T.,"0"}//Forca para nao ir a auditoria
					   EndIf
				   EndIf
				   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				   //³ Valida a parte contratual    								        	|
				   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				   If aRet[1]
				       aRetAux := PLSVLDCON(cMatric,dData,cCdTbPd,cCodPro,cLocalExec,nil,nil,cCodRda,nil,nil,cTpLocExec)
					   If !aRetAux[1]
					       PLSINCRI(aCodCri,aRetAux[2])
					       aRet := Eval(__bRetErr,"ONL",cCdTbPd+cCodPro)
					       aRetAudPTU := {.T.,"0"}//Forca para nao ir a auditoria
					   EndIf
				   EndIf
				   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				   //³ Verifica carencia do evento, limite de quantidade, periodicidade       	|
				   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada apos checar regras de cobertura e direitos de execucao do prestador e solicitante   ³
//³ Obs: existe uma documentacao dizendo os parametros recebidos e os de retorno.                        ³
//À------------------------------------------------------------------------------------------------------Ù
If lUnimeds .And. lUsrInt
	If ExistBlock("PLSAUT03")
		//Ú------------------------------------------------------------------------------------------------------¿
		//| aDadRDA[02] - cCodRDA            																	 ³
		//|	aDadRDA[12] - cCodLoc																				 |
		//|	aDadRDA[13] - cLOCAL																				 ³
		//|	aDadRDA[14] - cOpeRDA                                                                                |
		//|	aDadRDA[15] - cCodEsp                                                          	 					 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno quando a critica de solicitacao PTU Online                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  lFim

	//Verifica se a data do procedimento é maior que a data base. A função teve seu local alterado, pois independente da autorização, deve ser verificado essa crítica.
	//Por isso, é verificado se a crítica já está incluída no array de críticas. Se não, é colocada.
	If ( (dData > dDataBase .and. !Empty(dData)) .or. (dDatCab > dDataBase .and. !Empty(dDatCab)) ) .And. lCriDatSup
		If PLSPOSGLO(PLSINTPAD(),__aCdCri09W[1],__aCdCri09W[2],cLocalExec,'1',cTpLocExec)
			AaDd(aCodCri,{__aCdCri09W[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
			aRetDMB := Eval(__bRetErr,"BA0",cOpeOri)
		Endif
		
		If ( (Len(aRet[2]) == 1) .Or. (Ascan(aRet[2],{|y| y[1] == "09W" .And. AllTrim(y[6] == cCdTbPd .And. y[7] == cCodPro)}) == 0) )
			//Ou seja, não existe no array de retorno a crítica 09W, iremos pegar o retorno do aRetDMB, pois já retorna com as críticas existentes e procedimento não autorizado.
			aRet := aClone(aRetDMB)
		EndIf
			
	Endif

	Return(aRet)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Guia Juridica - A guia juridica concede ao beneficiário o direito de executar aquilo que está solicitando,
//³ por meio de liminar judicial apresentada à operadora.
//³ Por isso, as regras a seguir não poderão ser aplicadas.
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If cGuiJur == "1"
   aRet := {.T.,"","JUR",nil}

   Return(aRet)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratar Situacao Adversa x Regra 						  				 			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If PLSALIASEXI("B52") .And. FindFunction("PLSA268A") .And. aRet[1]
	aRet := PLSREGSIT(cCdTbPd,cCodPro,cCodOpeRDA,cCodRda,cCodPRFSol,cCodPRFExe,cChavLib,cTpProc,lRpc)

	If 	!aRet[1]
		PLSINCRI(aCodCri,aRet[2])

		aRet := Eval(__bRetErr,"B51",cTpProc+cCdTbPd+cCodPro)
    EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta variaveis se for necessario validar a rede de atendimento...        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Se nao foi passado o ano e mes como parametro monto ele ...              ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If Empty(cAno) .Or. Empty(cMes)
      aRetAnoMes := PLSXVLDCAL(dData,cOpeRda,.F.,cCdTbPd,cCodPro)
      cAno 		 := aRetAnoMes[4]
      cMes 		 := aRetAnoMes[5]
   EndIf

EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Primeiro passo. Verificar se usuario tem direito...                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTratUsr

   aProdVinc := aDadUsr[56]
   cCodPla   := aDadUsr[11]
   cVersao   := aDadUsr[12]
   cOpeUsr   := aDadUsr[37]
   cMatrUsr  := aDadUsr[38]

   aRetPro   := PLSAUTPDIR(	cOpeUsr,cMatrUsr,cCdTbPd,cCodPro,aDadUsr,dData,cHora,nRegBD6,aDadRda,;
   						   	lTratRDA,cCid,nQtd,cLOCALExec,cOpeSol,cCodPRFSol,cGuiaOpe,cGuiaEmp,;
   						   	cCodPla,cVersao,.T.,nil,nil,cSequen,cNumeroGuia,cTpLocExec,cFaces,;
   							cGrpInt,aObsolet,cRdaEDI,cAreaAbr,cDente,aFaces,cCodEsp,aQtdBrow,;
   							aVldGen,cChavGui,lTratSolic,lTratExe,aBD7,cEspSol,cEspExe,cChavLib)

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
               						   cChavGui,lTratSolic,lTratExe,aBD7,cEspSol,cEspExe,cChavLib)

             If aAuxRetPro[1]
                aRet    	:= aClone(aAuxRetPro)
                aRetPro 	:= aClone(aRet)
                Exit
             Else
                If (nI := aScan(aCodCri,{|x| x[1] == __aCdCri051[1] })) > 0 .And. ;
                	aScan(aSlvaCri,{|x|  x[1] == __aCdCri051[1] }) == 0 .And. ;
                	aScan(aCodCri,{|x|  x[1] == __aCdCri001[1] }) > 0 .And. ;
                	PLSPOSGLO(PLSINTPAD(),__aCdCri051[1],__aCdCri051[2],cLOCALExec,nil,cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri051[1]} )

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
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se ha critica financeira     									|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aRet[1]
		aRetAux := PLSVLDFIN(cMatric,dData,cCdTbPd,cCodPro,cLocalExec,aDadUsr,nil,.T.,nil,cTpLocExec)
		If !aRetAux[1]
			PLSINCRI(aCodCri,aRetAux[2])
			aRet := Eval(__bRetErr,"FIN",cCdTbPd+cCodPro)
		EndIf
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Passo recursivo - vou tratar as situacoes de usuários transferidos						 ³
//| Se teve critica de carencia, vou verificar a carencia cumprida de todos os               |
//| usuários transferidos				 													 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !aRet[1] .And. Len(aDadUsr) >= 74 .And.;
   ( ( ( nP := aScan( aCodCri,{|x| x[1] == __aCdCri003[1] } ) ) > 0 ) .Or. ( ( nA:=aScan(aCodCri,{|x|  x[1] == __aCdCri018[1] } ) ) > 0 ) ) .And.;
   !lRecursivo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ guardo as posicoes mais criticas
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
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
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³Pego todas as matriculas
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	BA1->(DbSetOrder(2))
	While !Empty(cMatOri) .and. BA1->(MsSeek(xFilial("BA1")+cMatOri))
		AaDd(aMatric,{BA1->(BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO),BA1->(Recno())})

		If AllTrim(cMatOri) <> AllTrim(BA1->BA1_TRAORI)
			cMatOri := alltrim(BA1->BA1_TRAORI)
		Else
			cMatOri := ""
		EndIf
	EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³para cada matricula vou verificar se a carencia jah foi cumprida para o procedimento
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
    For nY:=1 to Len(aMatric)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³zero os arrays que sao criticos
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	    aCodCri := {}
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³carga no aDadUsr, observe que eu nao altero o aDadUsr que eh estatico, pois passo para a funcao o nono parametro .F.
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	    aSlvUsr := PLSDADUSR(aMatric[nY][1],"1",.F.,dData,nil,nil,nil,nil,.F.)

	    If aSlvUsr[1]
			//se a data base de carencia foi migrada na transferencia, nao peciso descontar os dias ja cumprido, pois a base eh a mesma
			If cBA1DATCAR == aSlvUsr[28]
				Loop
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³primeiro verifica se o beneficiário tinha direito de fazer o procedimento
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		    aRetCar :=  PLSAUTP(dData,cHora,cCdTbPd,cCodPro,nQtd,aSlvUsr,nRegBD6,aDadRda,cTipo,;
							    .F.,cCid,.T.,cLOCALExec,.F.,cOpeSol,cCodPRFSol,cAno,cMes,cPadInt,;
							    cPadCon,cRegAte,nil,nil,nil,nil,nil,nil,nil,nil,nil,cSequen,;
							    cNumeroGuia,nil,cTpLocExec,cFaces,lMudFase,cSenhaAut,nil,cGrpInt,nil,;
							    nil,nil,nil,nil,nil,nil,nil,.T.,,,,,,,,,,,,,cRegInt)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³no plano antigo o beneficiario tinha direito
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			If aScan(aCodCri,{|x|  x[1] == __aCdCri001[1] }) == 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				//³carencia jah cumprida - data que foi transferido - data base de carencia
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				nDiasCar += aSlvUsr[18]-aSlvUsr[28]
			EndIf

		EndIf
    Next
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³se ja teve carencia cumprida
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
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
	    		    If Len(aNewCri) == 0
	    		    	aNewCri := aClone(aSlvCri)
	    		    EndIf
	    		    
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
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³restauro o que faltou
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Segundo passo - Vou tratar as diarias liberadas e as diarias contidas nas guias se existem diarias informadas na guia
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If Len(aDiarGui) > 0 .and. !lElegibil
 	lAutorizado := aRet[1]
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ esse aqui sempre tem q ser maior que zero...
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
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
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Terceiro passo. Verificar se a rede de atendimento pode executar...      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTratExe	.and. !lElegibil
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Salva aret
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	aRetOLD := aClone(aRet)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Trata executante
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	PLSTratExe(cCdTbPd,cCodPro,lTratRDA,lTratUsr,lChkExec,cLOCALExec,cCodPRFExe,;
			   aRetPro,aDadRda,aDadUsr,@aRet,dData,cCodEsp,cCodLoc,cOpeExe,cAliasCab,aBD7,cEspSol,cEspExe,@cCritAux)

	// Modificado, porque Len(aRet) nunca será igual a zero, já que no final da função
	// PLSTratExe se Len(aRet) == 0, aRet := {.t.,{},"",""}
	//If Len(aRet) == 0
	If Len(aRet[2]) == 0
		aRet := aRetOld
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Rede nao Referencida cadastrada tambem como RDA
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If lBK6BAU .And. lReembolso
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Se for reembolso e a rda pode executar eu nego
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Quarto passo. Verificar se a o solicitante pode executar...            	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTratSolic .and. !lElegibil
   aRet := PLSTratSol(cOpeSol,cCdTbPd,cCodPro,aDadRda,aDadUsr,cLOCALExec,cCodLoc,lTratSolic,@aRet,cCodPRFSol,lTratRDA,dData,cCodEsp,cTipoProc,cEspSol)
EndIf

If Len(aRet) == 0
	aRet := {.T.,{},"",""}
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Quinto passo. Verifico se neste caso ele deveria pagar no ato sim/nao...       						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (lTratPagRda .And. (aRet[1] .Or. ( Valtype(aRet[2]) == "A" .And. Len(aRet[2]) > 0 .And. aRet[2][1][1] $ "025")) .And. !lElegibil) .Or. (!lTratPagRda .And. lRegPagAto)

	PLSTratPgA(cCodEsp,cOpeRda,cCodRda,cCdTbPd,cCodPro,cCodPRFExe,cCodLoc,cSequen,cMes,cAno,;
				cSubEsp,dData,nQtd,cGrpInt,aDadUsr,cPadInt,cRegAte,lValorGC,cHora,aRdas,cProRel,nPrPrRl,aValAcu,;
				@aRet,cCid,cPadCon,lTratRDA,lTratUsr,lRegPagAto,cTipPreGui,cLOCAL,lRpc,cRegInt,cFinAte,cDente,cFaces,cTipGuia)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifico a regra de LocalidadexRegiaoxRede Credenciada...                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SuperGetMv("MV_VLDREGI") == "1" .and. !lElegibil
   PLSTratReg(aRetPro,aDadRDA,aDadUsr,@aRet,cLocalExec,cTpLocExec,cCdTbPd,cCodPro)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifico a regra de procedimentos incompativeis...                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PLAUTPRI")
	lVldPrIn := ExecBlock("PLAUTPRI",.F.,.F.,{cCodRda,cCdTbPd,cCodPro})
EndIf

If  GetNewPar("MV_PLINCOM",.F.) .and. !lElegibil .and. PLSPOSGLO(PLSINTPAD(),__aCdCri197[1],__aCdCri197[2],cLOCALExec,'1',cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri197[1]} ) .And. lVldPrIn .And. !IsInCallStack("PLSA090") ///*aRet[1] .And.* esse item foi retirado devido ja estar vindo com critcas e nao entrado nos incompativeis a regra e mostrar todas as criticas./
	
	//Criado o  parâmetro MV_PLINCOM e quando for ativado o sistema verifica os procedimentos incompatives utilizando o THashMap, assim havendo um ganho de performance na mudança de fase. 
	
	aCodSCri := aClone(aCodCri)

	aRetInc	:=	PLSRetIncomp(aDadUsr)
	
	If !aRetInc[1]
		aCodCri := aClone(aRetInc[2])
		aRet := Eval(__bRetErr,aRetInc[1],cTpProc+cCdTbPd+cCodPro)
	Endif	



ElseIf  !lElegibil .and. PLSPOSGLO(PLSINTPAD(),__aCdCri197[1],__aCdCri197[2],cLOCALExec,'1',cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri197[1]} ) .And. lVldPrIn ///*aRet[1] .And.* esse item foi retirado devido ja estar vindo com critcas e nao entrado nos incompativeis a regra e mostrar todas as criticas./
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
		aCodSCri := aClone(aCodCri)
		PLSVLDPRI(cCid,cLOCALExec,aQtdBrow,aDadUsr,dData,lRpc,cCodOpeRDA,cCodRda,cCdTbPd,cCodPro,cSequen,@aRet,cFaces,cDente,nRegBD6,cNumeroGuia,cProRel,nPrPrRl,cCritAux,lTemB26,lTemBJ4)
		If Len(aCodCri)==0 .And. len(aCodSCri)>0
			aCodCri := aClone(aCodSCri)
		EndIf
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifico a regra de procedimentos pre-requisitos...                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lElegibil
	PLSVLDPRE(cCid,cLOCALExec,aQtdBrow,aDadUsr,dData,lRpc,cCodOpeRDA,cCodRda,cCdTbPd,cCodPro,cSequen,@aRet,cFaces,cDente,nRegBD6,cNumeroGuia,cProRel,nPrPrRl)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Valida procedimentos quantidade de us
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !lElegibil
	PLSVLDLUS(cCid,"1",aQtdBrow,aDadUsr,dData,lRpc,cCodOpeRDA,cCodRda,cCdTbPd,cCodPro,cSequen,@aRet,cFaces,cDente,nRegBD6,cNumeroGuia,cProRel,nPrPrRl,;
	  	  cAno, cMes, cSubEsp, nQtd, cPadInt, cCodEsp, cCodLoc, cRegAte, nPrPrRl, aValAcu, cHora, aDadRda, cTipo, cPadCon,;
	  	  aRdas, aQtdBrow)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Regime de Atendimento
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If PLSPOSGLO(PLSINTPAD(),__aCdCri184[1],__aCdCri184[2],,"0",,"1") .And. ( cRegInt == "3" .Or. cTipAte == "06" ) .and. !lElegibil
	AaDd(aCodCri,{__aCdCri184[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro} )

   	// Alias e caminho da critica.
  	PLSCOMPCRI(aCodCri,"BEA")

    aRet := Eval(__bRetErr,"BEA",cTpProc+cCdTbPd+cCodPro)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida tipo de procedimento com o procedimento informado				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If PLSPOSGLO(PLSINTPAD(),__aCdCri160[1],__aCdCri160[2]) .And.;
	 PLSCHKCRI( {'BAU',cCodRda,__aCdCri160[1]} ) .And.;
	 cTpProc <> BR8->BR8_TPPROC .And.;
	 !Empty(BR8->BR8_TPPROC) .and.;
	 !lElegibil

	AaDd(aCodCri,{__aCdCri160[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro} )
   	// Alias e caminho da critica.
  	PLSCOMPCRI(aCodCri,"BR8")

    aRet := Eval(__bRetErr,"BR8",cTpProc+cCdTbPd+cCodPro)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Verifica se o procedimento eh por requerimento
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Verifica se a rda aceita auditoria participativa
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !lElegibil
	cAcePar := IiF( Len(aDadRda)>=33,aDadRda[33],"0" )
	If BR8->(FieldPos("BR8_PARTIC")) > 0 .And. BR8->BR8_PARTIC == "1" .And.  cAcePar == "2" .And. !lReembolso .and.	PLSPOSGLO(PLSINTPAD(),__aCdCri194[1],__aCdCri194[2],,,,'1')

		AaDd(aCodCri,{__aCdCri194[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro} )

	   	// Alias e caminho da critica.
  		PLSCOMPCRI(aCodCri,"BAU")

	    aRet := Eval(__bRetErr,"BAU",cTpProc+cCdTbPd+cCodPro)
	EndIf
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Nego procedimento informado no browse ja contido no pacote.
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If lNProPac .and. !lElegibil .and. PLSPOSGLO(PLSINTPAD(),__aCdCri186[1],__aCdCri186[2],,"0")

	AaDd(aCodCri,{__aCdCri186[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro} )

   	// Alias e caminho da critica.
  	PLSCOMPCRI(aCodCri,"BLY")

    aRet := Eval(__bRetErr,"BLY",cTpProc+cCdTbPd+cCodPro)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Se o contrato ou quando pessoa fisica a familia permite reembolso
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If PLSPOSGLO(PLSINTPAD(),__aCdCri191[1],__aCdCri191[2],,"0") .And. lReembolso .And. !Iif( Len(aDadUsr)>=87,aDadUsr[87],.T. ) .and. !lElegibil
	AaDd(aCodCri,{__aCdCri191[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro} )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Alias e caminho da critica
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
  	PLSCOMPCRI(aCodCri,"BEA")

    aRet := Eval(__bRetErr,"BEA",cTpProc+cCdTbPd+cCodPro)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Verifica data de entrega
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If PLSPOSGLO(PLSINTPAD(),__aCdCri195[1],__aCdCri195[2],,"0") .And. dData + GetNewPar("MV_PLSDIRE",60) < Date() .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri195[1]} ).And. !lElegibil
	AaDd(aCodCri,{__aCdCri195[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro} )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Alias e caminho da critica
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
  	PLSCOMPCRI(aCodCri,"BEA")

    aRet := Eval(__bRetErr,"BEA",cTpProc+cCdTbPd+cCodPro)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a guia esta duplicada										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aDadRDA) > 0 .And. !lElegibil .And. cLocalExec == "2"
	PLSDUPGUI(cCdTbPd,cCodPro,aDadUsr,nRegBD6,aDadRDA,cOpeUsr,@aRet,dData,cCodEsp,NIL,cChavLib,lLibera)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Valida se o valor apresentado e maior que o contratado
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If cTipoProc == 'S' .And. cAliasCab $ "BE1,BE4" .And. PLSPOSGLO(PLSINTPAD(),__aCdCri049[1],__aCdCri049[2],cLocalExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri049[1]} ) .and. !lElegibil

	cDesCri49 	:= PLSBCTDESC()
	aRetAux 	:= PLSVLDAPG( cAliasCab,cMes,cAno,PlsIntPad(),cCodRda,cCodEsp,cCodLoc,cCdTbPd,cCodPro,nQtd,dData,cHora,;
	  					   	   aDadRda,aDadUsr,cPadInt,cRegAte,cPadCon,aRdas,cRegInt,cFinAte)
	If aRetAux[1]
		AaDd(aCodCri,{__aCdCri049[1],cDesCri49,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})

	   	// Alias e caminho da critica.
  		PLSCOMPCRI(aCodCri,aRetAux[2])

		aRet :=  Eval(__bRetErr,aRetAux[2],cTpProc+cCdTbPd+cCodPro)
	EndIf
EndIf
//aqui estou pegando as novas criticas da nova tabela BXV, que pode estar alimentada por alguma rotina
If PLSALIASEXI("BXV") .and. !Empty(cChavGui)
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


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Valida se o Procedimento fora da Data de Internação e Data de alta                   "
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If PLSPOSGLO(PLSINTPAD(),__aCdCri213[1],__aCdCri213[2],cLOCALExec,'1',cTpLocExec)

	aAreaIntBE4     	:= BE4->(GetArea())

	If !Empty(cSenhaAut)
		If cTipGuia $ "02|06"
			If !Empty(BD5->BD5_GUIINT)
				BE4->(dbSetOrder(1))
				If BE4->(DbSeek(xFilial("BE4")+BD5->BD5_GUIINT))
					If !(dData>=BE4->BE4_DATPRO  .and. !(!Empty(BE4->BE4_DTALTA) .And. dData<=BE4->BE4_DTALTA))
						AaDd(aCodCri,{__aCdCri213[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
						// Alias e caminho da critica.
						PLSCOMPCRI(aCodCri,"BE4")
						aRet := Eval(__bRetErr,"BE4",cOpeOri)
					Endif
				Endif

			Else
				BE4->(dbSetOrder(7))
				If BE4->(DbSeek(xFilial("BE4")+cSenhaAut))
					If !(dData>=BE4->BE4_DATPRO  .and. !(!Empty(BE4->BE4_DTALTA) .And. dData<=BE4->BE4_DTALTA))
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
				If !(BE4->BE4_DATPRO >=dData .and. dData<=BE4->BE4_DTALTA )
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

//Verifica se a data do procedimento é maior que a data base. A função teve seu local alterado, pois independente da autorização, deve ser verificado essa crítica.
//Por isso, é verificado se a crítica já está incluída no array de críticas. Se não, é colocada.
If ( (dData > dDataBase .and. !Empty(dData)) .or. (dDatCab > dDataBase .and. !Empty(dDatCab)) ) .And. lCriDatSup
	If PLSPOSGLO(PLSINTPAD(),__aCdCri09W[1],__aCdCri09W[2],cLocalExec,'1',cTpLocExec)
		AaDd(aCodCri,{__aCdCri09W[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
		aRetDMB := Eval(__bRetErr,"BA0",cOpeOri)
	Endif

	If ( (Len(aRet[2]) == 1) .Or. (Ascan(aRet[2],{|y| y[1] == "09W" .And. AllTrim(y[6] == cCdTbPd .And. y[7] == cCodPro)}) == 0) )
		//Ou seja, não existe no array de retorno a crítica 09W, iremos pegar o retorno do aRetDMB, pois já retorna com as críticas existentes e procedimento não autorizado.
		aRet := aClone(aRetDMB)
	EndIf

Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada apos checar regras de cobertura e direitos de execucao do prestador e solicitante   ³
//³ Obs: existe uma documentacao dizendo os parametros recebidos e os de retorno.                        ³
//À------------------------------------------------------------------------------------------------------Ù
If ExistBlock("PLSAUT02")

	//Ú------------------------------------------------------------------------------------------------------¿
	//| aDadRDA[02] - cCodRDA            																	 ³
	//|	aDadRDA[12] - cCodLoc																				 |
	//|	aDadRDA[13] - cLOCAL																				 ³
	//|	aDadRDA[14] - cOpeRDA                                                                                |
	//|	aDadRDA[15] - cCodEsp                                                          	 					 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   aRet := ExecBlock("PLSAUT02",.F.,.F.,{aRet,dData,IIf(Empty(cHora), "", cHora),cCdTbPd,cCodPro,nQtd,cCid,cLOCALExec,cOpeSol,cCodPRFSol,;
   										 IIf(Len(aDadRDA)>=14,aDadRDA[14],""),IIf(Len(aDadRDA)>=2,aDadRDA[02],""),;
                                         IIf(Len(aDadRDA)>=12,aDadRDA[12],""),IIf(Len(aDadRDA)>=13,aDadRDA[13],""),;
                                         IIf(!Empty(cCodEsp),cCodEsp,IIf(Len(aDadRDA)>=15,aDadRDA[15],"")),cOpeUsr,cMatrUsr,cPadInt,aDadUsr,aDadRda,;
                                         cTpLocExec,cAteRNA})

EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Restaura posicionamento
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Eval(bRest)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSAUTPDIR ³ Autor ³ Tulio Cesar         ³ Data ³ 20.04.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifica se usuario tem direito a um determinado proc.     ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Parametros ³ cOpeUsr    -> Operadora Usuario                          ³±±±
±±³            ³ cMatrUsr   -> Matricula do Usuario                       ³±±±
±±³            ³ cCdTbPd    -> Codigo Tab Padrao                          ³±±±
±±³            ³ cCodPro    -> Codigo Procedimento                        ³±±±
±±³            ³ aDadusr    -> Dados do Usuario                           ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÁÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ 16.05.02 ³ xxxx ³ Tulio Cesar ³ Versao 7.10                           ³±±±
±±³ 17.01.04 ³ xxxx ³ Tulio Cesar ³ Otimizacao                            ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSAUTPDIR(cOpeUsr,cMatrUsr,cCdTbPd,cCodPro,aDadUsr,dData,cHora,nRegBD6,aDadRDA,lTratRDA,cCid,;
                    nQtd,cLOCALExec,cOpeSol,cCodPRFSol,cGuiaOpe,cGuiaEmp,cCodPla,cVersao,lProdPr,aProdVinc,nIndPV,cSequen,;
                    cNumeroGuia,cTpLocExec,cFaces,cGrpInt,aObsolet,cRdaEDI,cAreaAbr,cDente,aFaces,cCodEsp,aQtdBrow,aVldGen,;
                    cChavGui,lTratSolic,lTratExe,aBD7,cEspSol,cEspExe,cChavLib)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
DEFAULT lTratExe    := .T.
DEFAULT aBD7		:= {}
DEFAULT cEspSol		:= ''
DEFAULT cEspExe		:= ''
DEFAULT cChavLib	:= ''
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta variaveis de apoio...                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
__aNiveis := PLSESPNIV(cCdTbPd)
nNiveis   := (__aNiveis[1]+1)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona na glosa...                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! PLSPOSGLO(PLSINTPAD(),__aCdCri001[1],__aCdCri001[2],cLOCALExec,nil,cTpLocExec,iif(__aCdCri001[1]$cAnaGlo,'1','0')) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri001[1]} )
   Return(Eval(__bRetAut,BR8->BR8_AUTORI,"BR8",BR8->(BR8_CODPAD+BR8_CODPSA)))
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Niveis a serem verificados e suas ordens de prioridade...                ³
//³ 0o.  - B1E - Odontologico									             ³
//³ 1o.  - BAQ - Cabecalho Especialidade (Idade Minima/Maximo e Sexo)        ³
//³ 2o.  - BFG - Cobertura Usuario                                           ³
//³ 3o.  - BFE - Grupo Cobertura Usuario                                     ³
//³ 4o.  - BFD - Cobertura Familia                                           ³
//³ 5o.  - BFC - Grupo Cobertura Familia                                     ³
//³ 6o.  - BT8 - Cobertura Grupo/Empresa...                                  ³
//³ 7o.  - BT7 - Grupo Cobertura Grupo/Empresa                               ³
//³ 8o.  - BB2 - Cobertura do Produto                                        ³
//³ 9o.  - BRV - Grupo Cobertura Produto                                     ³
//³ 10o. - BR8 - Tabela Padrao (somente se BI3_TODOS estiver sim)            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ 1o. - BAQ - Cabecalho Especialidade (Idade Minima/Maxima e Sexo)         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
			 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			 //| Liga flag para que nas proximas validacoes, caso nao haja mais critica,  |
			 //| possa identificar que houve critica de idade/sexo e retornar erro.       |
			 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	         lCrSexIda := .T.
	      Endif
	  Endif
   Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ (BOR) - Subcontrato x rede de atendimento 								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ 2o. BFG - Cobertura Usuario...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aDadUsr[29] == "1"
    aRetFun := PLSVLDGEN(__aNiveis,nNiveis,"BFG",cCodInt+cCodEmp+cMatric+cTipoReg+cCdTbPd,cCodPro,cSexo,cCodInt,;
                         dData,cHora,dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,;
                         cLOCALExec,aDadRda,nIdade,cOpeSol,cCodPRFSol,lTratRda,cGuiaOpe,cGuiaEmp,cCodPla,;
                         cVersao,cNumeroGuia,cTpLocExec,cFaces,nil,nil,cRdaEDI,cAreaAbr,cDente,aFaces,aQtdBrow,;
                         aVldGen,cChavGui,cSequen,aBD7,cEspSol,cEspExe,,cChavLib)
    If aRetFun[1]
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	   //³ Nao houve criticas neste nivel, mas houve critica de idade/sexo
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
       If aRetFun[2,1] .And. lCrSexIda
			Return(Eval(__bRetErr,aRetRDA[1],cCodInt+cCodesp))
	   Else
			Return(aRetFun[2])
       EndIf
    Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ 3o. BFE - Grupo Cobertura Usuario...                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aDadUsr[30] == "1"

   aRetFun := PLSVLDGRU("BFE",cCodInt+cCodEmp+cMatric+cTipoReg,cSexo,cCodInt,dData,cHora,dDatCar,cCdTbPd,cCodPro,;
	                   nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,cLOCALExec,aDadRda,nIdade,cOpeSol,cCodPRFSol,lTratRda,;
	                   cGuiaOpe,cGuiaEmp,cCodPla,cVersao,cNumeroGuia,cTpLocExec,cFaces,cAreaAbr,cDente,aFaces,aQtdBrow,;
	                   aVldGen,cChavGui,cRdaEdi,cSequen,aBD7,cEspSol,cEspExe,cChavLib)

   If aRetFun[1]
      If aRetFun[2,1] .And. lCrSexIda // Nao houve criticas neste nivel, mas houve critica de idade/sexo
		    Return(Eval(__bRetErr,aRetRDA[1],cCodInt+cCodesp))
	  Else
			Return(aRetFun[2])
	  EndIf
   Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ 7o. BFD - Cobertura Familia...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aDadUsr[32] == "1"
    aRetFun := PLSVLDGEN(__aNiveis,nNiveis,"BFD",cCodInt+cCodEmp+cMatric+cCdTbPd,cCodPro,cSexo,cCodInt,;
                         dData,cHora,dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,;
                         cLOCALExec,aDadRda,nIdade,cOpeSol,cCodPRFSol,lTratRda,cGuiaOpe,cGuiaEmp,cCodPla,;
                         cVersao,cNumeroGuia,cTpLocExec,cFaces,nil,nil,cRdaEDI,cAreaAbr,cDente,aFaces,aQtdBrow,;
                         aVldGen,cChavGui,cSequen,aBD7,cEspSol,cEspExe,,cChavLib)
    If aRetFun[1]
       If aRetFun[2,1] .And. lCrSexIda // Nao houve criticas neste nivel, mas houve critica de idade/sexo
	       	Return(Eval(__bRetErr,aRetRDA[1],cCodInt+cCodesp))
	   Else
			Return(aRetFun[2])
	   EndIf
    Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ 8o. BFC - Grupo Cobertura Familia...                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aDadUsr[33] == "1"
  aRetFun := PLSVLDGRU("BFC",cCodInt+cCodEmp+cMatric,cSexo,cCodInt,dData,cHora,dDatCar,cCdTbPd,cCodPro,;
                   nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,cLOCALExec,aDadRda,nIdade,cOpeSol,cCodPRFSol,lTratRda,;
                   cGuiaOpe,cGuiaEmp,cCodPla,cVersao,cNumeroGuia,cTpLocExec,cFaces,cAreaAbr,cDente,aFaces,aQtdBrow,;
                   aVldGen,cChavGui,cRdaEdi,cSequen,aBD7,cEspSol,cEspExe,cChavLib)

   If aRetFun[1]
      If aRetFun[2,1] .And. lCrSexIda // Nao houve criticas neste nivel, mas houve critica de idade/sexo
	      	Return(Eval(__bRetErr,aRetRDA[1],cCodInt+cCodesp))
	  Else
			Return(aRetFun[2])
	  EndIf
   Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ 12o. BT8 - Cobertura Subcontrato x Produto                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  cTipCEmp == "2"
    If aDadUsr[50] == "1"
	    	aRetFun := PLSVLDGEN(__aNiveis,nNiveis,"BT8",cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPla+cVersao+cCdTbPd,cCodPro,;
	                            cSexo,cCodInt,;
	                            dData,cHora,dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,;
	                            cLOCALExec,aDadRda,nIdade,cOpeSol,cCodPRFSol,lTratRda,cGuiaOpe,cGuiaEmp,cCodPla,cVersao,;
	                            cNumeroGuia,cTpLocExec,cFaces,nil,nil,cRdaEDI,cAreaAbr,cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cSequen,aBD7,cEspSol,cEspExe,,cChavLib)
	    If aRetFun[1]
      		If aRetFun[2,1] .And. lCrSexIda // Nao houve criticas neste nivel, mas houve critica de idade/sexo
      			Return(Eval(__bRetErr,aRetRDA[1],cCodInt+cCodesp))
			Else
          		Return(aRetFun[2])
		    EndIf
       Endif
    Endif
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ 13o. BT7 - Grupo Cobertura Subcontrato x Produto                         ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If aDadUsr[51] == "1"

	   aRetFun := PLSVLDGRU("BT7",cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPla+cVersao,cSexo,cCodInt,dData,cHora,;
	                            dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,cLOCALExec,aDadRda,;
	                            nIdade,cOpeSol,cCodPRFSol,lTratRda,cGuiaOpe,cGuiaEmp,cCodPla,cVersao,cNumeroGuia,;
	                            cTpLocExec,cFaces,cAreaAbr,cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cRDAEdi,cSequen,aBD7,cEspSol,cEspExe,cChavLib)

       If aRetFun[1]
	      If aRetFun[2,1] .And. lCrSexIda // Nao houve criticas neste nivel, mas houve critica de idade/sexo
		      	Return(Eval(__bRetErr,aRetRDA[1],cCodInt+cCodesp))
	  	  Else
          		Return(aRetFun[2])
      	  EndIf
       Endif
    Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ (BT4) - rede de referenciada			 								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ 14o. BB2 - Cobertura Produto...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCobProd
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grupo de Internacao Produto...                                    		 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SIX->(DbSetOrder(1))
	If SIX->(MsSeek("BYK7")) .And. 			;
	   BYK->(FieldPos("BYK_BENUTL")) > 0 .And. ;
	   BYK->(FieldPos("BYK_CODPSA")) > 0 .And. ;
	   BYK->(FieldPos("BYK_CODDOE")) > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//| Verifico se o produto NAO oferece cobertura a alguns tipos de internacoes|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
                         cTpLocExec,cFaces,nil,nil,cRdaEDI,cAreaAbr,cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cSequen,aBD7,cEspSol,cEspExe,,cChavLib)
   If aRetFun[1]
      If aRetFun[2,1] .And. lCrSexIda // Nao houve criticas neste nivel, mas houve critica de idade/sexo
	      Return(Eval(__bRetErr,aRetRDA[1],cCodInt+cCodesp))
	  Else
	  	Return(aRetFun[2])
	  EndIf
   Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ 15o. BRV - Grupo Cobertura Produto...                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCobGCP
   aRetFun := PLSVLDGRU("BRV",cCodInt+cCodPla+cVersao,cSexo,cCodInt,dData,cHora,;
                        dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,cLOCALExec,aDadRda,;
                        nIdade,cOpeSol,cCodPRFSol,lTratRda,cGuiaOpe,cGuiaEmp,cCodPla,cVersao,cNumeroGuia,;
                        cTpLocExec,cFaces,cAreaAbr,cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cRdaEDI,cSequen,aBD7,cEspSol,cEspExe,cChavLib)

   If aRetFun[1]
      If aRetFun[2,1] .And. lCrSexIda // Nao houve criticas neste nivel, mas houve critica de idade/sexo
	      Return(Eval(__bRetErr,aRetRDA[1],cCodInt+cCodesp))
	  Else
		  Return(aRetFun[2])
	  EndIf
   Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ 20o. Ultimo Nivel - Tabela Padrao (sempre pesquisa no item)              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If BR8->BR8_BENUTL == "1" .And. cConsPad <> "0"
     //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
     //³ Testa Idade Maxima/Minima, Sexo...                                       ³
     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
     aQtd    := PlRetPaQtd("BR8")
     aPerio	 := PlRetPaPer("BR8")

     nPerioPer := BR8->BR8_PERIOD
     cUniPerio := BR8->BR8_UNPERI

     //Se a periodicidade varia por idade
     lDifIdade := BR8->(FieldPos("BR8_DIFIDA")) > 0

     If lDifIdade .and. BR8->BR8_DIFIDA = '1'
     	cChavePer := BR8->(BR8_FILIAL+BR8_CODPAD+BR8_CODPSA)
     	aRetIdade := PLBUSDIFID("BR8",cChavePer,aDadUsr[26],nPerioPer,cUniPerio)
		nPerioPer := aRetIdade[1]
		cUniPerio   := aRetIdade[2]
	  End If

     aRetFun := PLSVLDAut(nIdade,BR8->BR8_IDAMIN,BR8->BR8_IDAMAX,BR8->BR8_SEXO,cSexo,;
                          {BR8->BR8_UNCAR,BR8->BR8_CARENC,"1",BR8->BR8_CLACAR,cCodInt,dDatCar,.F.},dData,cHora,dDatCar,;
                          cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,BR8->BR8_NIVEL,;
                          BR8->BR8_QTD,BR8->BR8_UNCA,nPerioPer,cUniPerio,BR8->BR8_AUTORI,;
                          cLOCALExec,aDadRDA,cOpeSol,cCodPRFSol,lTratRda,cGuiaOpe,cGuiaEmp,cCodPla,cVersao,cNumeroGuia,cTpLocExec,;
                          cFaces,"BR8",BR8->(BR8_FILIAL+BR8_CODPAD+BR8_CODPSA),aQtd,aPerio,cRdaEDI,cAreaAbr,cDente,aFaces,aQtdBrow,;
                          aVldGen,cChavGui,cSequen,aBD7,cEspSol,cEspExe,Iif(BR8->(FieldPos('BR8_UNIMIN')) > 0,BR8->BR8_UNIMIN,''),;
                          Iif(BR8->(FieldPos('BR8_UNIMAX')) > 0,BR8->BR8_UNIMAX,''),cChavLib)

      If ! aRetFun[1]
	        For nInd := 1 To Len(aRetFun[2])
	            If !PLSCHKExi(aCodCri,aRetFun[2,nInd,1]+cCodPro)
	            aadd(aCodCri,{aRetFun[2,nInd,1],aRetFun[2,nInd,2],aRetFun[2,nInd,3],aRetFun[2,nInd,4],aRetFun[2,nInd,5],cCdTbPd,cCodPro,If(Len(aRetFun[2,nInd])>=8,aRetFun[2,nInd,8],'')})
	            EndIf
	        Next
	        Return(Eval(__bRetErr,"BR8",BR8->(BR8_CODPAD+BR8_CODPSA)))
      Endif
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Procedimento autorizado...                                               ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If lCrSexIda // Nao houve criticas neste nivel, mas houve critica de idade/sexo
	      Return(Eval(__bRetErr,aRetRDA[1],cCodInt+cCodesp))
	  Else
	      Return(Eval(__bRetAut,BR8->BR8_AUTORI,"BR8",BR8->(BR8_CODPAD+BR8_CODPSA)))
	  EndIf

ElseIf Len(aOldRet) > 0
		Return(aOldRet)
ElseIf cConsPad == "0"
		If PLSPOSGLO(PLSINTPAD(),__aCdCri001[1],__aCdCri001[2],cLOCALExec,nil,cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri001[1]} )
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
        If PLSPOSGLO(PLSINTPAD(),__aCdCri001[1],__aCdCri001[2],cLOCALExec,nil,cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri001[1]} )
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso nao autorize retorna o erro de nao autorizado padrao...             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Eval(bAddCriPad)

// Alias e caminho da critica.
PLSCOMPCRI(aCodCri,"BR8")

Return(Eval(__bRetErr,"BR8",BR8->(BR8_CODPAD+BR8_CODPSA)))
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSGRUCOB  ³ Autor ³ Tulio Cesar         ³ Data ³ 20.04.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Tratamento para cobertura dentro de um Grupo de Cobertura  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Parametros ³ cOpeUsr    -> Operadora Usuario                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÁÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ 16.05.02 ³ xxxx ³ Tulio Cesar ³ Versao 7.10                           ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSGRUCOB(cCodInt,cCodGru,cCdTbPd,cCodPro,nIdade,cSexo,dData,cHora,dDatCar,nRegBD6,cOpeUsr,cMatrUsr,;
                   aDadUsr,cCid,nQtd,cLOCALExec,aDadRda,cOpeSol,cCodPRFSol,lTratRda,cGuiaOpe,cGuiaEmp,cCodPla,;
                   cVersao,cNumeroGuia,cTpLocExec,cFaces,cAlias,cChaveAux,cAreaAbr,cDente,aFaces,aQtdBrow,aVldGen,;
                   cChavGui,cRdaEDI,cSequen,aBD7,cEspSol,cEspExe,lMenorNiv,cChavLib)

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
DEFAULT cChavLib	:= ''
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida no grupo de cobertura...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRetFun := PLSVLDGEN(__aNiveis,nNiveis,"BG8",cCodInt+cCodGru+cCdTbPd,cCodPro,;
                     cSexo,cCodInt,dData,cHora,dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,;
                     cLOCALExec,aDadRda,nIdade,cOpeSol,cCodPRFSol,lTratRda,cGuiaOpe,cGuiaEmp,cCodPla,cVersao,;
                     cNumeroGuia,cTpLocExec,cFaces,cAlias,cChaveAux,cRdaEDI,cAreaAbr,cDente,aFaces,aQtdBrow,aVldGen,cChavGui,;
                     cSequen,aBD7,cEspSol,cEspExe,@lMenorNiv,cChavLib)
If aRetFun[1]
   Eval(bRest)
   Return(aRetFun[2])
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Procura na TDE...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BG7->(DbSetOrder(1))
BG7->(MsSeek(xFilial("BG7")+cCodInt+cCodGru))

If BG7->(Found())
   lSeekVin := ! Empty(BG7->BG7_GRUVIN)
   cGruVin  := BG7->BG7_GRUVIN
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Procura no Grupo Vinculado...                                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If lSeekVin
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Valida no grupo de cobertura...                                          ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      aRetFun := PLSVLDGEN(__aNiveis,nNiveis,"BG8",cCodInt+cGruVin+cCdTbPd,cCodPro,;
                           cSexo,cCodInt,dData,cHora,dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,;
                           cLOCALExec,aDadRda,nIdade,cOpeSol,cCodPRFSol,lTratRda,cGuiaOpe,cGuiaEmp,cCodPla,cVersao,;
                           cNumeroGuia,cTpLocExec,cFaces,cAlias,cChaveAux,cRdaEDI,cAreaAbr,cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cSequen,aBD7,cEspSol,cEspExe,lMenorNiv,cChavLib)
      If aRetFun[1]
         Eval(bRest)
         Return(aRetFun[2])
      Endif
   Endif
Endif

Eval(bRest)
Return("NCR") //Nao checado regras para este grupo de cobertura
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSVLDAUT  ³ Autor ³ Tulio Cesar         ³ Data ³ 20.04.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Valida Idade, Sexo, Carencia, etc...                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ 16.05.02 ³ xxxx ³ Tulio Cesar ³ Versao 7.10                           ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSVLDAut(nIdade,nIdaMin,nIdaMax,cSexoSis,cSexoUsr,aCarencia,;
					 dDatPro,cHora,dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,;
					 cCid,nQtd,cNivel,nQtdPer,cUniPer,nPerioPer,cUniPerio,cAutori,cLOCALExec,aDadRDA,cOpeSol,cCodPRFSol,;
					 lTratRda,cGuiaOpe,cGuiaEmp,cCodPla,cVersao,cNumeroGuia,cTpLocExec,cFaces,cAliasAut,cChaveAut,;
					 aQtd,aPerio,cRdaEDI,cAreaAbr,cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cSequen,aBD7,cEspSol,cEspExe,;
					 cUniMin,cUniMax,cChavLib)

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
LOCAL lAuditada   := .F.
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
DEFAULT cChavLib   := ''
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Existiam clientes que possuiam os campos BR8_UNIMIN E BR8_UNIMX na sua base preenchidos...			³
//| Estes campos são de quando o sistema foi iniciado... por isso precisavam de tratamento				|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Codigo da Rda																						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCodRda := IiF(lTratRDA,( IiF(Len(aDadRda)>2,aDadRda[2],"" ) ),"")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ seto as variaveis que vao identificar quais regras eu devo checar na funcao generica de validacoes	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento odontologico										             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abrangencia																 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cAreaAbr) .and. Len(aDadUsr) >= 65 .and. !Empty(aDadUsr[65])
	cAreaAbr := aDadUsr[65]
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ verifica se ja foi auditada
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If BD6->(FieldPos("BD6_AUDITA")) > 0
	lAuditada := PLSLibAud(cCodPro,cCdTbPd,cChavLib)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se a autorizacao for 0 - Dispensa autorizacao nao checa nada...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ se forco a nao validacao do sexo seto sempre true
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If lNaoVldSex
		lVldSex := .T.
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Tratamento de abrangencia
	//| O tratamento anterior nao atendia a demanda de mercado para MULTI-Opera
	//| doras, por isso o linha abaixo devera ser descontinuada na versao 9
	//| Daher 21/08/2006
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If !lNaoVldAbr
		lVldAbr := PLSABRANG(cAreaAbr,cLocalExec,cTpLocExec,cCdTbPd,cCodPro,aDadUsr,aDadRda,aCriticas)[1]
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ se forco a nao validacao da abrangencia seto sempre true
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If lNaoVldAbr
		lVldAbr := .T.
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Trata carencia e preexistencia...                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lTratCar
		aRetPad := PLSTRATCar(aCarencia[1],aCarencia[2],aCarencia[3],dDatPro,cHora,dDatCar,cCdTbPd,cCodPro,;
								nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,cLOCALExec,cCodEsp,cOpeRda,aDadRda,cOpeSol,;
								cCodPRFSol,lTratRda,aCriticas,cAliasAut)
	Else
	    If Len(aCriticas) >0
    		aRetPad := {.F.,aCriticas}
    	Endif
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Trata Quantidade permitida ...                                           ³
	//³ Tratamento odontologico										           			  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If PLSALIASEX("BYL") .And. !Empty(cDente) .And. !Empty(cFaces)

		cSQL := "SELECT BYL_QTD, BYL_UNCA,  BYL_PERIOD, BYL_UNPERI, BYL_TIPO "
		If lConsidPer
			cSQL += ",BYL_CONPER "
		endif

		lDifIdade := BYL->(FieldPos("BYL_DIFIDA")) > 0

		If lDifIdade
			cSQL += ",BYL_DIFIDA "
		End If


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
			If lDifIdade .and. PLSTratQtd->BYL_DIFIDA = '1'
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

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tratamento odontologico - Dente								           		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If PLSALIASEX("B05") .And. !Empty(cDente) .and. !lQtdBYl

		cSQL := "SELECT B05_QTD, B05_UNCA, B05_PERIOD, B05_UNPERI, B05_TIPO "

		If lConsidPer
			cSQL += ",B05_CONPER "
		endif

		lDifIdade := B05->(FieldPos("B05_DIFIDA")) > 0

		If lDifIdade
			cSQL += ",B05_DIFIDA "
		End If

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
			If lDifIdade .and. PLSTratQtd->B05_DIFIDA = '1'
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
								nPerdQtd,cPerdUni,cConsPer,cSequen,cEspExe,cChavLib)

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
				cSQL := "SELECT BD6_QTDPRO "	//TODO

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
					Aeval(aQtdBrow, {	|x| If( (x[1] == aProcs[nY][1] .And.;
											   x[2] == aProcs[nY][2] .And.;
											   x[6] == cDente), nQtdFGui += (x[3] * aProcs[nY][3]), nil)})
				EndIf
			Next
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Soma as faces...
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			nQtdFaces := (nQtdFSol+nQtdFHis+nQtdFGui)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Se a quantidade de faces ja executadas no dente, for maior que a permitida, critica.
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			If nQtdFaces > B04->B04_QTDFAC
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				//³ Valida existencia da critica...
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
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
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Trata Periodicidade permitida ...
	//³ Tratamento odontologico
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If PLSALIASEX("BYL") .And. !Empty(cDente) .and. !Empty(cFaces)

		cSQL := "SELECT BYL_PERIOD, BYL_UNPERI, BYL_CODPAD, BYL_CODPSA, BYL_CODIGO, BYL_TIPO  "
		If lConsidPer
			cSQL += ",BYL_CONPER "
		endif

		lDifIdade := BYL->(FieldPos("BYL_DIFIDA")) > 0

		If lDifIdade
			cSQL += ",BYL_DIFIDA "
		End If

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
			If lDifIdade .and. PLSTratPer->BYL_DIFIDA = '1'
				cChavePer := xFilial("BYL")+allTrim(cCdTbPd)+allTrim(cCodPro)+allTrim(cDente)+PLSTratQtd->BYL_TIPO+allTrim(cFaces)
				aRetIdade := PLBUSDIFID("BYL",cChavePer,aDadUsr[26],nPerioPer,cUniPerio)
				nPerioPer := aRetIdade[1]
				cUniPerio   := aRetIdade[2]
			EndIf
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
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Tratamento odontologico
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If PLSALIASEX("B05") .And. !Empty(cDente) .And. !lPerBYl

		cSQL := "SELECT B05_PERIOD, B05_UNPERI, B05_CODPAD, B05_CODPSA, B05_CODIGO, B05_TIPO "
		If lConsidPer
			cSQL += ",B05_CONPER "
		endif

		lDifIdade := B05->(FieldPos("B05_DIFIDA")) > 0

		If lDifIdade
			cSQL += ",B05_DIFIDA "
		End If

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
			If lDifIdade .and. PLSTratPer->B05_DIFIDA = '1'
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
								nil,aQtdBrow,cChavGui,nil,nil,cChaveAut,cSequen,,cEspExe,cChavLib)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Trata o grupo de quantidade
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If PLSPOSGLO(PLSINTPAD(),__aCdCri139[1],__aCdCri139[2],cLOCALExec,nil,cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri139[1]} ) .And. lTratGrpQd
		aRetPad := PLSGrpQtd(cCdTbPd,cCodPro,aDadUsr,aRetPad,nQtd,dDatPro,nRegBD6,cHora,cLOCALExec)
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se der tudo ok ou nao eu vejo se pode ser liberado direto...             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

   ElseIf cAutori == "3" .And. ! lAuditada .And. PLSPOSGLO(PLSINTPAD(),__aCdCri051[1],__aCdCri051[2],cLOCALExec,nil,cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri051[1]} ) .And. lValGuiAud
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
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSTRATCAR ³ Autor ³ Tulio Cesar         ³ Data ³ 20.04.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Valida valida carencia...                                  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ 16.05.02 ³ xxxx ³ Tulio Cesar ³ Versao 7.10                           ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verififa PRE-Existencia no usuario...                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testa se existe carencia a ser verificada...                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso esteja em carencia vou verificar exames subsidiarios na especialidade   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da funcao...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
@author Tulio Cesar
@since 20/04/2000
@version 1.0

@param cTipo, Caracter, Tipo de validação
							"1" - Execução
							"2" - Solicitação
@param cLOCALExec, Caracter, Rotina de execução da Função
								"1" - Atendimento
								"2" - Digitação de Contas
@param aBD7, Array, Array bi-dimensional com informações de especialidade do Prestador, Solicitante e Executante
						[1] - Unidade da composição
						[2] - Contratado,Especialidade,Local,Tipo de Pessoa,Flag tipo Profissional - PRESTADOR
						[3] - Contratado,Especialidade,Local,Tipo de Pessoa,Flag tipo Profissional - EXECUTANTE
						[4] - Contratado,Especialidade,Local,Tipo de Pessoa,Flag tipo Profissional - SOLICITANTE

@param cEspCri, Caracter, 	Quando o parãmetro MV_PLSCTES está habilitado, o sistema acaba enviando sempre a primeira especialidade
								da BAX, gerando confusão na análise de glosas, pois caso todas as especialidades foram negadas o
								sistema ira apresentar a primeira especialidade invalida no complemento da critica,
								não sendo a que o prestador informou na guia

@return ,
/*/
Function PLSAUTPMDD(cOpeRDA,cCodRDA,cCdTbPd,cCodPro,aDadRDA,cTipo,aDadUsr,cLOCALExec,cCodEsp,cCodLoc,lSolicitante,aLocais,dDatPro,aBD7,cEspSol,cEspExe,lTiss,lTLocal,cEspCri,lVldXML)
LOCAL nNiveis    	:= 0
LOCAL nIdade     	:= 0
LOCAL cSexo      	:= ""
LOCAL cCodPla  	:= ""
LOCAL cVersao  	:= ""
LOCAL cCodGru  	:= ""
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
LOCAL cFilLog   		:= "PLSTREXE.LOG"
LOCAL lLogExe   		:= PLSLGEXE()
LOCAL lGrupo    		:= .F.
LOCAL lFoundBC0 	:= .F.
LOCAL nForBE9   	:= 1
LOCAL lFoundBE9 	:= .F.
LOCAL cNameBE9  	:= RetSqlName("BE9")
LOCAL lTrtSubEsp 	:= .F.
LOCAL lPrcOutEsp 	:= .F.
LOCAL lContinua  	:= .T.
LOCAL lBC0_VIGDE  	:= BC0->(FieldPos("BC0_VIGDE")) > 0
LOCAL lBC0_VIGATE 	:= BC0->(FieldPos("BC0_VIGATE")) > 0
LOCAL lBC0_DATBLO 	:= BC0->(FieldPos("BC0_DATBLO")) > 0
LOCAL lBFP_DATVAL 	:= BFP->(FieldPos("BFP_DATVAL")) > 0
LOCAL lBBM_DATVAL 	:= BBM->(FieldPos("BBM_DATVAL")) > 0
LOCAL cWhile			:= ""
LOCAL lAutorB3Z         := .F.
LOCAL lAutorB0G         := .F.
LOCAL aAreaBI3          := {}
DEFAULT cCodEsp     	:= aDadRDA[15]
DEFAULT cCodLoc     	:= Subs(aDadRDA[12],1,3)
DEFAULT lSolicitante	:= .F.
DEFAULT aLocais  		:= {}
DEFAULT dDatPro     	:= dDataBase
DEFAULT aBD7			:= {}
DEFAULT cEspSol	  	:= ''
DEFAULT cEspExe		:= ''
DEFAULT lTiss			:= .F.
DEFAULT lTLocal		:= .f.
DEFAULT cEspCri 		:= cCodEsp
DEFAULT lVldXML		:= .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preventiva de erros caso o aDadUsr esteja vazio     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("aDadUsr") <> "U"
	aDadUsr := PLSGETUSR()
Endif

If Len(aDadUsr) >= 71
	cCodPla	:= aDadUsr[11]
	cVersao	:= aDadUsr[12]
	cSexo 		:= aDadUsr[25]
	nIdade		:= aDadUsr[27]
	cCodGru	:= aDadUsr[71]
Endif

If Len(Alltrim(cCodLoc)) > 3 // Tratamento para chamadas com a localidade para nao dar problema no indice
	cCodLoc := Subs(cCodLoc,1,3) // pego apenas o local
EndIf

If PLSLGPLS()
	PlsLogFil("",__PLSFLOGX,.t.)
	PlsLogFil("PLSAUTPMDD - " + ;
	"cCodRda[" + cCodRda + "] " + ;
	"cOpeRda[" + cOpeRda + "] " + ;
	"cCodLoc[" + cCodLoc + "] " + ;
	"cCodEsp[" + cCodEsp + "] " + ;
	"cCodPla[" + cCodPla + "] " + ;
	"cVersao[" + cVersao + "] " + ;
	"cCdTbPd[" + cCdTbPd + "] " + ;
	"cCodPro[" + cCodPro + "] " + ;
	"Funcao["  + funname() + "]",__PLSFLOGX,.t.)
	PlsLogFil("",__PLSFLOGX,.t.)
Endif

If lLogExe
	PlsLogFil("",cFilLog)
	PlsLogFil("PLSAUTPMDD - " + ;
	"cCodRda[" + cCodRda + "] " + ;
	"cOpeRda[" + cOpeRda + "] " + ;
	"cCodLoc[" + cCodLoc + "] " + ;
	"cCodEsp[" + cCodEsp + "] " + ;
	"cCodPla[" + cCodPla + "] " + ;
	"cVersao[" + cVersao + "] " + ;
	"cCdTbPd[" + cCdTbPd + "] " + ;
	"cCodPro[" + cCodPro + "] " + ;
	"Funcao["  + funname() + "]",cFilLog)
	PlsLogFil("",cFilLog)
Endif

__aNiveis := PLSESPNIV(cCdTbPd)
nNiveis   := (__aNiveis[1]+1)

Eval(bOrdBAX)

If lTiss
	aLocais := PLSLOCRDA(cCodRda,cOpeRda)//o alocais nao vem preenchido quando eh tiss
Endif

If !lTiss

	lCriti83 := .F.
	BAX->(DbSetOrder(1))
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
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica a data de bloqueio da especialidade³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If PLSPOSGLO(PLSINTPAD(),__aCdCri083[1],__aCdCri083[2]) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri083[1]} ).and.( dDatpro >= BAX->BAX_DATBLO) .and. !Empty(BAX->BAX_DATBLO)

		aadd(aCodCri,{__aCdCri083[1],PLSBCTDESC(),"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro})
		aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
		aadd(aCodCri,{"","Especialidade",cEspCri+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cEspCri,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})

		PLSCOMPCRI(aCodCri,"BAX")
		// Alimenta o caminho no log do XML.
		if lVldXml
			Eval(__bErrXML,aCodCri)
		endif

		Return(Eval(__bRetErr,"BAX",cCodRda+cOpeRda+cCodLoc+cCodEsp))
   	Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Fatores que levam a liberacao direto, sem nem checar regras...		     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If BAX->(FieldPos("BAX_LIMATM")) > 0 .And. ;	// se existe o campo
			BAX->BAX_LIMATM == "1" .And. ;           	// se libera material e medicamento
			!(BR8->BR8_TPPROC $ "0/6") .And. ;		 	// o procedimento eh material e medicamento
			!Empty(BR8->BR8_TPPROC)				     	// o procedimento eh material e medicamento

			BAX->(RestArea(aArea))

			If lLogExe
				PlsLogFil("",cFilLog)
				PlsLogFil("PLSAUTPMDD - "+STR0090+" [1] - BAX",cFilLog) //"Retorno na posição"
				PlsLogFil("",cFilLog)
			Endif
			
			Eval(bOrdBAX)
			Return(Eval(__bRetAut,"0","BAX",BAX->(BAX_CODIGO+BAX_CODINT+BAX_CODLOC+BAX_CODESP)))    // 0 -> Dispensa autorizacao

		Endif

	Endif

	Eval(bOrdBAX)
	Eval(bRecBAX)

	If ! lSolicitante .And. ! lGlo20 .And. ! lGlo21

		BAX->(RestArea(aArea))

		If lLogExe

			PlsLogFil("",cFilLog)
			PlsLogFil("PLSAUTPMDD - "+STR0090+" [2]",cFilLog) //"Retorno na posição"
			PlsLogFil("",cFilLog)

		Endif

		Return(Eval(__bRetAut,"0","BAQ",cOpeRDA+cCodEsp)) // 0 -> Dispensa autorizacao

	ElseIf ! lGlo39 .And. ! lGlo21

		BAX->(RestArea(aArea))

		If lLogExe

			PlsLogFil("",cFilLog)
			PlsLogFil("PLSAUTPMDD - "+STR0090+" [3]",cFilLog) //"Retorno na posição"
			PlsLogFil("",cFilLog)

		Endif

		Return(Eval(__bRetAut,"0","BAQ",cOpeRDA+cCodEsp))

	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Niveis a serem verificados e suas ordens de prioridade...                ³
	//³                                                                          ³
	//³ 1o. - BAU - Redes de Atendimento se e de alto custo ou nao				 ³
	//³ 2o. - BBI - Produtos que ele pode ou nao atender...                      ³
	//³ 3o. - BBN - Procedimentos nao autorizados...                             ³
	//³ 4o. - BC0 - Procedimentos Autorizados...                                 ³
	//³ 5o. - BBM - Especialidade X Procecimentos...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 1o. BAU - Redes de Atendimento se e de alto custo ou nao                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ! lSolicitante .And. lAltCus .And. lGlo103

		If !PLSCHKExi(aCodCri,__aCdCri104[1]+cCodPro)

			AaDd(aCodCri,{__aCdCri104[1],cDes103,"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro})
			aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
			aadd(aCodCri,{"","Especialidade",cEspCri+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cEspCri,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
			// Alias e caminho da critica.
			PLSCOMPCRI(aCodCri,"BAU")

			// Alimenta o caminho no log do XML.
			if lVldXml
				Eval(__bErrXML,aCodCri)
			endif

		Endif

		BAX->(RestArea(aArea))

		If lLogExe

			PlsLogFil("",cFilLog)
			PlsLogFil("PLSAUTPMDD - "+STR0090+" [4] BAU",cFilLog) //"Retorno na posição"
			PlsLogFil("",cFilLog)

		Endif

		Return(Eval(__bRetErr,"BAU",cCodRda+cOpeRda+cCodLoc+cCodEsp+cCodPla+cVersao))

	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ 2o. BBI - Produtos que ele pode ou nao atender...                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
				aadd(aCodCri,{"","Especialidade",cEspCri+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cEspCri,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,"BE9")
				// Alimenta o caminho no log do XML.
				if lVldXml
					Eval(__bErrXML,aCodCri)
				endif
				Return(Eval(__bRetErr,"BE9",cChave))

			EndIf

			If PLSPOSGLO(PLSINTPAD(),__aCdCri126[1],__aCdCri126[2],cLOCALExec) .and. BEA->BEA_TIPADM == "5" .AND. BE9->BE9_ELET == "1".AND. BE9->BE9_URGEN == "0"

				aadd(aCodCri,{__aCdCri126[1],PLSBCTDESC(),"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro}) //552###"Tipo de Admissão Inválida"
				aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
				aadd(aCodCri,{"","Especialidade",cEspCri+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cEspCri,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,"BE9")
				// Alimenta o caminho no log do XML.
				if lVldXml
					Eval(__bErrXML,aCodCri)
				endif
				Return(Eval(__bRetErr,"BE9",cChave))

			EndIf

			If PLSPOSGLO(PLSINTPAD(),__aCdCri127[1],__aCdCri127[2],cLOCALExec) .And. Len(aDadUsr)>=41 .And. Empty(Alltrim(aDadUsr[41])) .AND. BE9->BE9_PF == "0"

				aadd(aCodCri,{__aCdCri127[1],PLSBCTDESC(),"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro}) //"553"###"Tipo de Contrato Inválido"
				aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
				aadd(aCodCri,{"","Especialidade",cEspCri+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cEspCri,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,"BE9")
				// Alimenta o caminho no log do XML.
				if lVldXml
					Eval(__bErrXML,aCodCri)
				endif
				Return(Eval(__bRetErr,"BE9",cChave))

			EndIf

			If PLSPOSGLO(PLSINTPAD(),__aCdCri127[1],__aCdCri127[2],cLOCALExec) .And. Len(aDadUsr)>=41 .And. !Empty(Alltrim(aDadUsr[41])) .AND. BE9->BE9_PJ == "0"

				aadd(aCodCri,{__aCdCri127[1],PLSBCTDESC(),"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro}) //"553"###"Tipo de Contrato Inválido"
				aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
				aadd(aCodCri,{"","Especialidade",cEspCri+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cEspCri,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,"BE9")
				// Alimenta o caminho no log do XML.
				if lVldXml
					Eval(__bErrXML,aCodCri)
				endif

				Return(Eval(__bRetErr,"BE9",cChave))

			EndIf

			If PLSPOSGLO(PLSINTPAD(),__aCdCri128[1],__aCdCri128[2],cLOCALExec) .and. BE9->BE9_ATEINT == "0" .AND. BE9->BE9_ATEEXT == "1"

				aadd(aCodCri,{__aCdCri128[1],PLSBCTDESC(),"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro}) //"554"###"Tipo de Atendimento Inválido"
				aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
				aadd(aCodCri,{"","Especialidade",cEspCri+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cEspCri,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,"BE9")
				// Alimenta o caminho no log do XML.
				if lVldXml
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
					aadd(aCodCri,{"","Especialidade",cEspCri+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cEspCri,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})



					// Alias e caminho da critica.
					PLSCOMPCRI(aCodCri,"BE9")
					// Alimenta o caminho no log do XML.
					if lVldXml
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
				aadd(aCodCri,{"","Especialidade",cEspCri+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cEspCri,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,"BBI")
				// Alimenta o caminho no log do XML.
				if lVldXml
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Este for trata a regra de quem eu vou checar primeiro, ou seja, se sao   |
//| os procedimentos autorizados ou os nao autorizados                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While nInd <= 2 .and. !ltiss

	If (nInd == 1 .and. cOrdPes == "1") .or. (nInd == 2 .and. cOrdPes == "2")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ 3o. BBN - Procedimentos nao autorizados...                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BBN->(DbSetOrder(1))
		If BBN->(MsSeek(cFilBBN+cCodRDA+cOpeRDA+cCodLoc+cCodEsp))

			If ! lSolicitante
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ 1 Grupo, 2 Sub-Grupo e 3 Item...                                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Procedimento autorizado...                                               ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						PLSPOSGLO(PLSINTPAD(),__aCdCri044[1],__aCdCri044[2],cLOCALExec)
						If !PLSCHKExi(aCodCri,__aCdCri044[1]+cCodPro)

							aadd(aCodCri,{__aCdCri044[1],PLSBCTDESC(),"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro})
							aadd(aCodCri,{"","Procedimento",cCdTbPd+"-"+cCodPro,"","",cCdTbPd,cCodPro})
							aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
							aadd(aCodCri,{"","Especialidade",cEspCri+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cEspCri,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
							// Alias e caminho da critica.
							PLSCOMPCRI(aCodCri,"BBN")
							// Alimenta o caminho no log do XML.
							if lVldXml
								Eval(__bErrXML,aCodCri)
							endif

						Else
							aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
							aadd(aCodCri,{"","Especialidade",cEspCri+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cEspCri,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
						Endif

						PLSAUTPMDD->(DbCloseArea())
						BAX->(RestArea(aArea))

						If lLogExe
							PlsLogFil("",cFilLog)
							PlsLogFil("PLSAUTPMDD - "+STR0090+" [6] BBN",cFilLog) //"Retorno na posição"
							PlsLogFil("",cFilLog)
						Endif

						Return(Eval(__bRetErr,"BBN",cCodRDA+cOpeRDA+cCodLoc+cCodEsp+cCdTbPd+cCodPro))

					EndIf

					PLSAUTPMDD->(DbCloseArea())
					BAX->(RestArea(aArea))

				Next//For nFor := 1 To nNiveis

			Endif

		Endif

	Endif

	If (nInd == 2 .and. cOrdPes == "1")  .or. (nInd == 1 .and. cOrdPes == "2")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ 4o. BC0 - Procedimentos Autorizados...                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ 1 Grupo, 2 Sub-Grupo e 3 Item...                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BC0->(DbSetOrder(1))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Quando eh solicitante eu tenho que olhar os BC0 dele independentemente   |
		//| do local ou a especialidade		                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ se o solicitante tem mais de um local eu tenho que pesquisar em todos    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Tratamento do novo campo vigencia criado, no futuro o else fieldpos tem q ser apagado.
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Procedimento autorizado...                                               ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lAutorizou

						PLSAUTPMDD->(DbCloseArea())
						BAX->(RestArea(aArea))
						If lLogExe
							PlsLogFil("",cFilLog)
							PlsLogFil("PLSAUTPMDD - "+STR0090+" [7] BC0",cFilLog) //"Retorno na posição"
							PlsLogFil("",cFilLog)
						Endif
						Return(Eval(__bRetAut,"0","BC0",cCodRDA+cOpeRda+cCodLoc+cCodEsp+cCdTbPd+cCodPro))

					Else

						PLSAUTPMDD->(DbCloseArea())
						BAX->(RestArea(aArea))
						Eval(bAddCriPad,"BC0")
						If lLogExe
							PlsLogFil("",cFilLog)
							PlsLogFil("PLSAUTPMDD - "+STR0090+" [8] BC0",cFilLog) //"Retorno na posição"
							PlsLogFil("",cFilLog)
						Endif

						aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
						aadd(aCodCri,{"","Especialidade",cEspCri+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cEspCri,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
						Return(Eval(__bRetErr,"BC0",cCodRDA+cOpeRda+cCodLoc+cCodEsp+cCdTbPd+cCodPro))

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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ 4.1o. B3Z - Excecoes Rede Atendimento PTU                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If AllTrim(GETNEWPAR("MV_PLRDREF","0")) == "1" .And. AllTrim(GETNEWPAR("MV_PLSUNI","0")) == "1" .And. PLSALIASEXI("B3Z")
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
			if lVldXml
				Eval(__bErrXML,aCodCri)
			endif
			Return(Eval(__bRetErr,"B3Z",cChave))

		//Aqui autorizo diretamente
		ElseIf B3Z->B3Z_INDEXC == "1"
			lAutorB3Z := .T.
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 4.2o. B0G - Rede Referenciada PTU                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
			if lVldXml
				Eval(__bErrXML,aCodCri)
			endif
			Return(Eval(__bRetErr,"B0G",cChave))
		EndIf
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ 5o. BFP - Sub-Especialidade X Procedimento...                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ 1 Grupo, 2 Sub-Grupo e 3 Item...                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Procedimento autorizado...                                               ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If PLSAUTPMDD->BFP_ATIVO == "1"

						If PLSAUTPMDD->BFP_TIPO == "3" .Or. PLSAUTPMDD->BFP_TIPO == cTipo

							cVarAux := PLSAUTPMDD->BFP_TIPO
							PLSAUTPMDD->(DbCloseArea())
							BAX->(RestArea(aArea))

							If lLogExe
								PlsLogFil("",cFilLog)
								PlsLogFil("PLSAUTPMDD - "+STR0090+" [9] BFP",cFilLog) //"Retorno na posição"
								PlsLogFil("PLSAUTPMDD - PLSAUTPMDD->BFP_TIPO ["+cVarAux+"]",cFilLog)
								PlsLogFil("PLSAUTPMDD - cTipo ["+cTipo+"]",cFilLog)
								PlsLogFil("",cFilLog)
							Endif

							Return(Eval(__bRetAut,"0","BFP",(cOpeRda+cCodEsp+cCdTbPd+cCodPro)))

						Else

							PLSAUTPMDD->(DbCloseArea())
							BAX->(RestArea(aArea))

							if (!lGlo181 .and. !lSolicitante) .or. (!lGlo39 .and. lSolicitante)

								If lLogExe
									PlsLogFil("",cFilLog)
									PlsLogFil("PLSAUTPMDD - "+STR0090+" [10] BFP",cFilLog) //"Retorno na posição"
									PlsLogFil("",cFilLog)
								Endif

								Return(Eval(__bRetAut,"0","BFP",(cOpeRda+cCodEsp+cCdTbPd+cCodPro)))

							else

								Eval(bAddCriPad,"BFP")
								If lLogExe
									PlsLogFil("",cFilLog)
									PlsLogFil("PLSAUTPMDD - "+STR0090+" [11] BFP",cFilLog) //"Retorno na posição"
									PlsLogFil("",cFilLog)
								Endif

								aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
								aadd(aCodCri,{"","Especialidade",cEspCri+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cEspCri,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})

								Return(Eval(__bRetErr,"BFP",(cOpeRda+cCodEsp+cCdTbPd+cCodPro)))

							endif

						Endif

					Else

						If !lSolicitante .And. !PLSCHKExi(aCodCri,__aCdCri181[1]+cCodPro)

							aadd(aCodCri,{__aCdCri181[1],cDes181,"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro})
							aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
							aadd(aCodCri,{"","Especialidade",cEspCri+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cEspCri,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
							// Alias e caminho da critica.
							PLSCOMPCRI(aCodCri,"BFP")
							// Alimenta o caminho no log do XML.
							if lVldXml
								Eval(__bErrXML,aCodCri)
							endif

						ElseIf !PLSCHKExi(aCodCri,__aCdCri039[1]+cCodPro) .And. !PLSCHKExi(aCodCri,__aCdCri021[1]+cCodPro)

							aadd(aCodCri,{__aCdCri039[1],cDes39,"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro})
							aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
							aadd(aCodCri,{"","Especialidade",cEspCri+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cEspCri,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
							// Alias e caminho da critica.
							PLSCOMPCRI(aCodCri,"BFP")
							// Alimenta o caminho no log do XML.
							if lVldXml
								Eval(__bErrXML,aCodCri)
							endif

						Endif

						PLSAUTPMDD->(DbCloseArea())
						BAX->(RestArea(aArea))

						If lLogExe
							PlsLogFil("",cFilLog)
							PlsLogFil("PLSAUTPMDD - "+STR0090+" [12] BFP",cFilLog) //"Retorno na posição"
							PlsLogFil("",cFilLog)
						Endif

						Return(Eval(__bRetErr,"BFP",(cOpeRda+cCodEsp+cCdTbPd+cCodPro)))

					Endif

				Else
					PLSAUTPMDD->(DbCloseArea())
					BAX->(RestArea(aArea))
				Endif

			Next//For nFor := 1 To nNiveis

		Endif

	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 6o. BBM - Especialidade X Procedimento...                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ 1 Grupo, 2 Sub-Grupo e 3 Item...                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Procedimento autorizado...                                               ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If PLSAUTPMDD->BBM_ATIVO == "1"  //.and. lContinua

						lPrcOutEsp := .T.
						If PLSAUTPMDD->BBM_TIPO == "3" .Or. PLSAUTPMDD->BBM_TIPO == cTipo
							cVarAux := PLSAUTPMDD->BBM_TIPO
							PLSAUTPMDD->(DbCloseArea())
							BAX->(RestArea(aArea))

							If lLogExe
								PlsLogFil("",cFilLog)
								PlsLogFil("PLSAUTPMDD - "+STR0090+" [9] BBM",cFilLog) //"Retorno na posição"
								PlsLogFil("PLSAUTPMDD - PLSAUTPMDD->BBM_TIPO ["+cVarAux+"]",cFilLog)
								PlsLogFil("PLSAUTPMDD - cTipo ["+cTipo+"]",cFilLog)
								PlsLogFil("",cFilLog)
							Endif

							Return(Eval(__bRetAut,"0","BBM",(cOpeRda+cCodEsp+cCdTbPd+cCodPro)))

						Else

							PLSAUTPMDD->(DbCloseArea())
							BAX->(RestArea(aArea))

							if (!lGlo20 .and. !lSolicitante) .or. (!lGlo39 .and. lSolicitante)

								If lLogExe
									PlsLogFil("",cFilLog)
									PlsLogFil("PLSAUTPMDD - "+STR0090+" [10] BBM",cFilLog) //"Retorno na posição"
									PlsLogFil("",cFilLog)
								Endif

								Return(Eval(__bRetAut,"0","BBM",(cOpeRda+cCodEsp+cCdTbPd+cCodPro)))

							else

								Eval(bAddCriPad,"BBM")

								If lLogExe
									PlsLogFil("",cFilLog)
									PlsLogFil("PLSAUTPMDD - "+STR0090+" [11] BBM",cFilLog) //"Retorno na posição"
									PlsLogFil("",cFilLog)
								Endif

								aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
								aadd(aCodCri,{"","Especialidade",cEspCri+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cEspCri,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})

								Return(Eval(__bRetErr,"BBM",(cOpeRda+cCodEsp+cCdTbPd+cCodPro)))

							endif

						Endif

					Else

						If ! lSolicitante .And. !PLSCHKExi(aCodCri,__aCdCri021[1]+cCodPro)

							aadd(aCodCri,{__aCdCri021[1],cDes21,"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro})
							aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
							aadd(aCodCri,{"","Especialidade",cEspCri+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cEspCri,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
							// Alias e caminho da critica.
							PLSCOMPCRI(aCodCri,"BBM")
							// Alimenta o caminho no log do XML.
							if lVldXml
								Eval(__bErrXML,aCodCri)
							endif

						ElseIf !PLSCHKExi(aCodCri,__aCdCri039[1]+cCodPro) .And. !PLSCHKExi(aCodCri,__aCdCri021[1]+cCodPro)

							aadd(aCodCri,{__aCdCri039[1],cDes39,"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro})
							aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
							aadd(aCodCri,{"","Especialidade",cEspCri+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cEspCri,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
							// Alias e caminho da critica.
							PLSCOMPCRI(aCodCri,"BBM")
							// Alimenta o caminho no log do XML.
							if lVldXml
								Eval(__bErrXML,aCodCri)
							endif

						Endif

						PLSAUTPMDD->(DbCloseArea())
						BAX->(RestArea(aArea))

						If lLogExe
							PlsLogFil("",cFilLog)
							PlsLogFil("PLSAUTPMDD - "+STR0090+" [12] BBM",cFilLog) //"Retorno na posição"
							PlsLogFil("",cFilLog)
						Endif

						Return(Eval(__bRetErr,"BBM",(cOpeRda+cCodEsp+cCdTbPd+cCodPro)))

					Endif

				Else
					PLSAUTPMDD->(DbCloseArea())
					RestArea(aArea)
				Endif

			Next

		Endif

	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Parametro MV_PLSREGE conteudo padrao 1                                   ³
	//³                                                                          ³
	//³ 1 - Somente sera considerado o que estiver negado ou autorizado na       ³
	//³     especialidade. Caso tenha um procedimento que nao esteja             ³
	//³     parametrizado o sistema vai criticar o direito de execucao da rda    ³
	//³                                                                          ³
	//³ 2 - Caso nao tenha parametrizado na especialidade o sistema vai autorizar³
	//³     E a excessao do caso acima                                           ³
	//
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(cCodEsp $ GETNewPar("MV_PLSESPL","000"))

		If cMV_PLSREGE == "1"

			If ! lSolicitante .And. !PLSCHKExi(aCodCri,__aCdCri021[1]+cCodPro)

				If PLSPOSGLO(PLSINTPAD(),__aCdCri021[1],__aCdCri021[2],cLOCALExec,'1')
					aadd(aCodCri,{__aCdCri021[1],cDes21,"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro})
					aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
					aadd(aCodCri,{"","Especialidade",cEspCri+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cEspCri,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
					// Alias e caminho da critica.
					PLSCOMPCRI(aCodCri,"BAQ")
					// Alimenta o caminho no log do XML.
					if lVldXml
						Eval(__bErrXML,aCodCri)
					endif
				Endif

			ElseIf !PLSCHKExi(aCodCri,__aCdCri039[1]+cCodPro) .And. !PLSCHKExi(aCodCri,__aCdCri021[1]+cCodPro)
				If PLSPOSGLO(PLSINTPAD(),__aCdCri039[1],__aCdCri039[2],cLOCALExec,'1')
					aadd(aCodCri,{__aCdCri039[1],cDes39,"",BCT->BCT_TIPO,BCT->BCT_NIVEL,cCdTbPd,cCodPro})
					aadd(aCodCri,{"","Rede de Atendimento",cCodRDA+" - "+cNomRda,"","",cCdTbPd,cCodPro})
					aadd(aCodCri,{"","Especialidade",cEspCri+" - "+Posicione("BAQ",1,xFilial("BAQ")+cOpeRda+cEspCri,"BAQ_DESCRI"),"","",cCdTbPd,cCodPro})
					// Alias e caminho da critica.
					PLSCOMPCRI(aCodCri,"BAQ")
					// Alimenta o caminho no log do XML.
					if lVldXml
						Eval(__bErrXML,aCodCri)
					endif
				Endif

			Endif

			If lLogExe

				PlsLogFil("",cFilLog)
				PlsLogFil("PLSAUTPMDD - "+STR0090+" [14]",cFilLog) //"Retorno na posição"
				PlsLogFil("PLSAUTPMDD - "+STR0091+" Len aCodCri "+AllTrim(Str(Len(aCodCri))),cFilLog) //"Tamanho"
				PlsLogFil("",cFilLog)

			Endif

			If Len(aCodCri)>0
				aRetGeral := Eval(__bRetErr,"BAQ",cOpeRDA+cCodEsp)
			Else
				aRetGeral := Eval(__bRetAut,"0","BAQ",cOpeRDA+cCodEsp)
			Endif

		Else

			If lLogExe
				PlsLogFil("",cFilLog)
				PlsLogFil("PLSAUTPMDD - "+STR0090+" [15]",cFilLog) //"Retorno na posição"
				PlsLogFil("",cFilLog)
			Endif

			aRetGeral := Eval(__bRetAut,"0","BAQ",cOpeRDA+cCodEsp)

		Endif

	Else

		If lLogExe

			PlsLogFil("",cFilLog)
			PlsLogFil("PLSAUTPMDD - "+STR0090+" [16]",cFilLog) //"Retorno na posição"
			PlsLogFil("",cFilLog)

		Endif

		aRetGeral := Eval(__bRetAut,"0","BAQ",cOpeRDA+cCodEsp)

	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso nao autorize retorna o erro de nao autorizado padrao...             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lTiss
	Return(aRetGeral)
Else
	Return(.T.)
Endif
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSVLDESP  ³ Autor ³ Tulio Cesar         ³ Data ³ 20.04.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Valida Idade e sexo da especialidade...                    ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ 16.05.02 ³ xxxx ³ Tulio Cesar ³ Versao 7.10                           ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Quando e cadastrado um usuario de intercambio eventual atraves do Portal ³
//³ o sexo nao e informado, assim, a verificacao nao sera realizada se for   ³
//³ um usuario de intercambio com o sexo em branco                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSXANASAD ³ Autor ³ Tulio Cesar         ³ Data ³ 18.03.03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Trata a situacao adversa                                   ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busva as situacoes adversas informadas no produto...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ controlar se já passou no while devido o campo versão de produto não estar no índice ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lFirst:=.T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busva as situacoes adversas informadas no subcontrato...                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busva as situacoes adversas do usuario...                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe msg caso exista...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aSituac) > 0 .And. lHelp
   PLSCRIGEN(aSituac,{ {STR0020,"@C",30} , {STR0021,"@C",50 } },STR0022) //"Codigo"###"Descricao"###"Situacoes Adversas"
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aSituac)

/*/{Protheus.doc} PLSTratQtd
Verifica se o usuario tem permissao para efetuar a quantidade solicitada.

@type function
@author victor.silva
@since 05/10/2016
@version 1.0
@param cMatrUsr  , caracter, Matricula do usuario
@param dData     , data    , Data de execução/solicitação do procedimento
@param cHora     , caracter, Horta de execução/solicitação do procedimento
@param cCdTbPd   , caracter, Codigo da Tabela
@param cCodPro   , caracter, Codigo do Procedimento
@param nQtdSoli  , numerico, Quantidade solicitada
@param nQtdPer   , numerico, Quantidade permitida/parametrizada
@param cUniPer   , caracter, Unidade da parametrização
@param cLOCALExec, caracter, Local de execução
@param nRegBD6   , numerico, Registro da BD6
@param cNivel    , caracter, Nivel da critica
@param aQtd      , array   , Array com as quantidades do evento
@param aPerio    , array   , Array com os periodos de execução
@param aDadRDA   , array   , Dados do Prestador
@param cCid      , caracter, Codigo da doença
@param aDadUsr   , array   , Dados do Beneficiario
@param cAlias    , caracter
@param cRdaEDI   , caracter
@param cFaces    , caracter, Face do procedimento caso odontologico
@param cDente    , caracter, Dente da Faces do procedimento caso odontologico
@param aFaces    , array   , Faces do procedimento
@param aRet      , array   , Array com a autorização/glosa utilizado no retorno da função
@param aQtdBrow  , array   , Quantidade de itens no browse (Oriundo do Portal)
@param cChavGui  , caracter, Chave da Guia
@param nPerdQtd  , numerico 
@param cPerdUni  , caracter 
@param cConsPer  , caracter 
@param cSequen   , caracter 
@param cEspExe   , caracter 
@return aRet, array, Informações de elegibilidade para executar o procedimento
/*/
Function PLSTratQtd(	cMatrUsr,dData,cHora,cCdTbPd,cCodPro,nQtdSoli,;
						nQtdPer,cUniPer,cLOCALExec,nRegBD6,cNivel,aQtd,aPerio,;
						aDadRDA,cCid,aDadUsr,cAlias,cRdaEDI,cFaces,cDente,aFaces,;
						aRet,aQtdBrow,cChavGui, nPerdQtd, cPerdUni, cConsPer,cSequen,cEspExe,cChavLib)
						
// Quebra a matricula para facilitar a consulta no BD
	LOCAL cOpeUsr   	:= Subs(cMatrUsr,atCodOpe[1],atCodOpe[2])
	LOCAL cCodEmp   	:= Subs(cMatrUsr,atCodEmp[1],atCodEmp[2])
	LOCAL cMatric   	:= Subs(cMatrUsr,atMatric[1],atMatric[2])
	LOCAL cTipReg   	:= Subs(cMatrUsr,atTipReg[1],atTipReg[2])
	LOCAL cDigito   	:= Subs(cMatrUsr,atDigito[1],atDigito[2])
	LOCAL cOldAlias 	:= Alias()
	LOCAL cVldMatVid    := GetNewPar("MV_PLSMTVD", "1")
	LOCAL cSQL			:= ""
	LOCAL cCampos 		:= ""
	LOCAL cCodNiv		:= ""
	LOCAL cCodEsp		:= ""
	LOCAL cCodRda		:= ""
	LOCAL cFilGui   	:= ""
	LOCAL cCodOpe   	:= ""
	LOCAL cCodLDP   	:= ""
	LOCAL cCodPeg   	:= ""
	LOCAL cNumero   	:= ""
	LOCAL cOrimov   	:= ""
	LOCAL dUltimo   	:= ""
	LOCAL cUltimo   	:= ""
	LOCAL cProximo  	:= ""
	LOCAL cTipPre   	:= ""
	LOCAL cTipCon		:= ""
	LOCAL nOldOrdem 	:= IndexOrd()
	LOCAL nOldRecno 	:= Recno()
	LOCAL nSlvSol   	:= nQtdSoli
	LOCAL nGravi    	:= 1
	LOCAL i         	:= 1
	LOCAL nQtdEve		:= 0
	LOCAL nOrdBD6		:= 0
	LOCAL nRecBD6		:= 0
	LOCAL nI			:= 0
	LOCAL nX			:= 0
	LOCAL nK			:= 0
	LOCAL nQtdLib		:= 0
	LOCAL nSlvQtEv  	:= 0
	LOCAL nAux1     	:= 0
	LOCAL nAux2     	:= 0
	LOCAL nNiveis   	:= 0
	LOCAL nQtd      	:= 0
	LOCAL nDias			:= 0
	LOCAL aNiveis   	:= PLSESPNIV(cCdTbPd)
	LOCAL aDias     	:= {STR0023,STR0024,STR0025,STR0026,STR0027,STR0028,STR0029} //"Domingo"###"Segunda"###"Terca"###"Quarta"###"Quinta"###"Sexta"###"Sabado"
	LOCAL aRetAux		:= {}
	LOCAL aPacotes		:= {}
	LOCAL dDataSe		:= StoD("")
	LOCAL dPrimeiro 	:= StoD("")
	LOCAL dDatInc   	:= StoD("")
	LOCAL dDatAnaIni	:= StoD("")
	LOCAL lConsidPer	:= (B05->( FieldPos("B05_CONPER") ) > 0 .AND. BYL->( FieldPos("BYL_CONPER") ) > 0)
	LOCAL lTratLib    	:= GetNewPar("MV_PLSTRLB", .T.) //Indica se as liberacoes seram levadas em consideracao na consulta
	LOCAL lPtuOnline	:= IsInCallStack("u_PlsTrtPtu")
	LOCAL lBD6_QTDDEN	:= BD6->(FieldPos("BD6_QTDDEN")) > 0
	LOCAL lEspExe			:= .F.
	LOCAL lTipCon			:= .F.
	LOCAL bRest     	:= {|| If(!Empty(cOldAlias),(DbSelectArea(cOldAlias),DbSetOrder(nOldOrdem),DbGoTo(nOldRecno)),nil) }
	LOCAL aArea			:= {} 
	LOCAL nRecBD5		:= 0
	LOCAL cGuiLibera	:= ""
	LOCAL aRecBD6		:= {}
	LOCAL __xRetPeri	:= {}
	LOCAL lTemObj		:= .F.
	LOCAL lTrataThr 	:=.F.
	LOCAL nSaldoPer	:= 0 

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
	DEFAULT cEspExe 	:= ""
	DEFAULT cChavLib 	:= ""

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

	// Verifica se a guia que esta mudando a fase e oriunda de uma libercao e a descarta da verificacao 
	If !Empty(cChavGui)
		aArea:= GetArea()
		nRecBD5:=BD5->(Recno())
		nRecBD6:=BD6->(Recno())

		BD6->(DbSetOrder(1))
		If BD6->(DbSeek(cChavGui))     //mudanca de fase

		//Acha BD5 correspondente ao BD6 que esta sendo verificado
			BD5->(DbSetOrder(1))
			If BD5->(DBSeek(BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_SITUAC+BD6_FASE+Dtos(BD6_DATPRO)+BD6_OPERDA+BD6_CODRDA)))

				cGuiLibera := BD5->BD5_NRLBOR

			//Procura na BEA a guia de liberacao correspondente
				BEA->(DbSetOrder(1))
				If BEA->(DBSeek(xFilial("BEA")+cGuiLibera))

				//Procura BD6s da Guia de liberacao
					If BD6->(DBSeek(xFilial("BD6")+BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI)))
						cChaveBD6 := BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)

					//Verifica qual o BD6 corresponde ao procedimento analisado e marca o seu RECNO
						While BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO) == cChaveBD6 .And. !BD6->(Eof())
							If BD6->BD6_CODPAD == cCdTbPd .And. Alltrim(BD6->BD6_CODPRO) == Alltrim(cCodPro)
								aAdd(aRecBD6,{BD6->(Recno())})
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
	
	ElseIf Type("M->BE1_NUMLIB") <> 'U' .Or. !Empty(cChavLib)
		
		aArea:= GetArea()
		
		if !Empty(cChavLib)
			cGuiLibera := cChavLib
		elseif Type("M->BE1_NUMLIB") <> 'U'
			cGuiLibera := M->BE1_NUMLIB
		endif
	
	//Procura na BEA a guia de liberacao correspondente
		BEA->(DbSetOrder(1))
		If BEA->(DBSeek(xFilial("BEA")+cGuiLibera))
		//Procura BD6s da Guia de liberacao
			If BD6->(DBSeek(xFilial("BD6")+BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI)))
				cChaveBD6 := BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)

			//Verifica qual o BD6 corresponde ao procedimento analisado e marca o seu RECNO
				While BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO) == cChaveBD6 .And. !BD6->(Eof())
					If BD6->BD6_CODPAD == cCdTbPd .And. Alltrim(BD6->BD6_CODPRO) == Alltrim(cCodPro)
						aAdd(aRecBD6,{BD6->(Recno())})
					EndIf
					BD6->(DbSkip())
				EndDo
			
			EndIf
		EndIf
		RestArea(aArea)
	
	EndIf


// Monta query de acesso...                                                 
	If nQtdSoli <= nQtdPer
		// Esse item se faz necessario devido ao paralelismo da threds na mudannça de fase em lote.
		If (IsInCallStack("PLSFASTBATH") .OR. IsInCallStack("PLSPEGBATH")) // CASO VENHA DA MUDANÇA DE FASE EM THREDS OU LOTE DE PEGS

			nRegBD6 := BD6->(rECNO())	
		
			GetGlbVars("__xRetPeri",@__xRetPeri)
			
			lTemObj := (Len(__xRetPeri) > 0) // verifico se o objeto ja esta carregado assim nao preciso montar a query novamente

			lTrataThr :=.T.
		Endif
	
		If !lTemObj
			cSQL :=  "SELECT BD6_QTDPRO, BD6_DATPRO, BD6_HORPRO , BD6_ESPEXE, "+RetSqlName("BD6")+".R_E_C_N_O_ RECNO"
			If BD6->(FieldPos("BD6_QTDDEN")) > 0
				cSQL +=  " ,BD6_QTDDEN "
			Endif
			
			If lTratLib
				cSQL +=  " ,BD6_LIBERA, BD6_SALDO "
			EndIf
		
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
						aAdd(aPacotes, {BLE->BLE_CODPAD, BLE->BLE_CODPRO})
						BLE->(dbSkip())
					Enddo
				Endif
			Endif
		
			If Len(aPacotes) > 0
				If ! ExistBlock("PLSQD6CT")
					cSQL += "((BD6_CODPAD = '"+cCdTbPd+"' AND "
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
						cSQL += "BD6_CODPRO = '"+AllTrim(cCodPro)+ If(!lTrataThr,"' AND ", "' OR ")
					Else
						cSQL += "BD6_"+cCodNiv + " = '"+Subs(cCodPro,aNiveis[2,nGravi,1],aNiveis[2,nGravi,2])+If(!lTrataThr,"' AND ", "' OR ")
					Endif
				Else
					cSQL += ExecBlock("PLSQD6CP",.F.,.F.,{cNivel,nNiveis,cCodNiv,nGravi,aNiveis,cCdTbPd,cCodPro})
				Endif
			Endif
		
			If !Empty(cChavGui)
				If lTrataThr
					// Como esta em threads eu preciso adicionar a Fase =1 devido o processamento ser todos ao mesmo tempo, o sistema nao estaca criticando,
					// assim eu preciso relacionar todos no range abaixo é efetuado o tratamento para esse
					cSQL += " ( "
				Else
					cSQL += " ( ( BD6_FASE = '2' OR  BD6_FASE = '3' OR BD6_FASE = '4') OR "
				Endif	
					
				cSQL += " ( BD6_FILIAL = '"+cFilGui+"' AND BD6_CODOPE = '"+cCodOpe+"' AND BD6_CODLDP = '"+cCodLDP+"' AND BD6_CODPEG = '"+cCodPeg+"' AND BD6_NUMERO = '"+cNumero+"' AND BD6_ORIMOV = '"+cOrimov+"' AND BD6_SEQUEN < '"+cSequen+"' AND BD6_FASE = '1' )) AND "
					
			Else
				If cUniPer == "5"  // por vida
					If !lTratLib
						cSQL += " ( BD6_FASE = '2' OR BD6_FASE = '3' OR BD6_FASE = '4' OR  (BD6_SITUAC = '1' AND BD6_LIBERA = '0' AND BD6_FASE = '1')) AND "
					Else
						cSQL += " ( BD6_FASE = '2' OR BD6_FASE = '3' OR BD6_FASE = '4' OR  (BD6_SITUAC <> '2' AND BD6_LIBERA <> '0' AND BD6_FASE = '1')) AND "
					Endif
				Else
					If !lTrataThr
						cSQL += " ( BD6_FASE = '2' OR BD6_FASE = '3' OR BD6_FASE = '4' ) AND "
					Endif	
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
		
			cSQL += " BD6_TIPGUI <> '06' AND " //Desconsidera guias de honorario individual
			
			If lTratLib
				cSQL += " ((BD6_LIBERA = '1' AND BD6_SALDO > 0) OR (BD6_LIBERA = '0')) AND " //Desconsidera Liberacoes encerradas
			EndIf
		
			cSQL += RetSqlName("BD6")+".D_E_L_E_T_ = '' "
		
			If nRegBD6 > 0 .and. !lTrataThr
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
					nQtd := 0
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
		
			
			If Select("PLSVERQTD") > 0
				DbSelectArea("PLSVERQTD")
				PLSVERQTD->(DbCloseArea())
			Endif
		
			PLSQuery(cSQL,"PLSVERQTD")
		
		
		Endif
		nSlvSol := nQtdSoli
			
		If !lTrataThr
			If ! PLSVERQTD->(Eof())
				If !lTemObj
					While ! PLSVERQTD->(Eof())
	
						// Verifica BD6s da liberacao origem e desconsidera-os da verificacao 	  
						If aScan(aRecBD6,{|x| x[1] == PLSVERQTD->RECNO}) > 0
							PLSVERQTD->(DbSkip())
							Loop
						EndIf
		
						If cUniPer == "1" .And. LEFT(PLSVERQTD->BD6_HORPRO, 2) = Left(cHora, 2)
							If lBD6_QTDDEN .AND. PLSVERQTD->BD6_QTDDEN > 0
								If lTratLib .And. PLSVERQTD->BD6_LIBERA == '1'
									nQtdLib += (PLSVERQTD->BD6_QTDPRO / PLSVERQTD->BD6_QTDDEN) + nQtdEve
									nQtdEve := 0
								Else
									nQtd += (PLSVERQTD->BD6_QTDPRO / PLSVERQTD->BD6_QTDDEN) + nQtdEve
									nQtdEve := 0
								EndIf
							Else
								If lTratLib .And. PLSVERQTD->BD6_LIBERA == '1'
									nQtdLib += PLSVERQTD->BD6_QTDPRO + nQtdEve
									nQtdEve := 0
								Else
									nQtd += PLSVERQTD->BD6_QTDPRO + nQtdEve
									nQtdEve := 0
								EndIf
							EndIf
					
							// Tratamento da quantidade por semana ...                   				 	 
						ElseIf cUniPer == "6"
							dDataSe := PLSVERQTD->BD6_DATPRO
						
							// So considera a quantidade de execucoes dentro da semana que ele esta
							if (dData - dDataSe) <= 6
							
								// Posicao do dia da semana no vetor de dias da semana...                   
								// nAux1 := Dia da semana em que esta se solicitando o procedimento         
								// nAux2 := Dia da semana em que foi realizado um procedimento qualquer     
								nAux1 := aScan(aDias,{ |a| a == PLSDIASEM(dData)})
								nAux2 := aScan(aDias,{ |a| a == PLSDIASEM(PLSVERQTD->BD6_DATPRO)})
							
								// Encontra-se na mesma semana ?                                      	 
								if nAux1 >= nAux2
									If lBD6_QTDDEN .AND. PLSVERQTD->BD6_QTDDEN > 0
										If lTratLib .And. PLSVERQTD->BD6_LIBERA == '1'
											nQtdLib += (PLSVERQTD->BD6_QTDPRO / PLSVERQTD->BD6_QTDDEN) + nQtdEve
											nQtdEve := 0
										Else
											nQtd += (PLSVERQTD->BD6_QTDPRO / PLSVERQTD->BD6_QTDDEN) + nQtdEve
											nQtdEve := 0
										EndIf
									Else
										If lTratLib .And. PLSVERQTD->BD6_LIBERA == '1'
											nQtdLib += PLSVERQTD->BD6_QTDPRO + nQtdEve
											nQtdEve := 0
										Else
											nQtd += PLSVERQTD->BD6_QTDPRO + nQtdEve
											nQtdEve := 0
										EndIf
									EndIf
								Endif
							Endif
						ElseIf cUniPer == " " .AND. lConsidPer .and. cConsPer == '1' //Periodicidade sera usada em conjuto com a quantidade.
							nDias 	:= PLSCalcDia(nPerdQtd,cPerdUni,"2") // Calcula em dias
		
							// Considera o proprio dia ao retroceder a data.
							If dTos(PLSVERQTD->BD6_DATPRO) >= dtos(dData-(nDias-1))	.and. dTos(PLSVERQTD->BD6_DATPRO) <= dTos(dData) // Analisa validade da regra.
								If lTratLib .And. PLSVERQTD->BD6_LIBERA == '1'
									nQtdLib += PLSVERQTD->BD6_QTDPRO + nQtdEve
									nQtdEve := 0
								Else
									nQtd += PLSVERQTD->BD6_QTDPRO + nQtdEve
									nQtdEve := 0
								EndIf
		
								// Obtem a data do primeiro evento realizado dentro do periodo.
								If Empty(dPrimeiro)
									// A data que o proximo podera ser realizado ser calculada por ela.
									dPrimeiro := dTos(PLSVERQTD->BD6_DATPRO)
								Endif
		
							Endif
		
						ElseIf cUniPer <> "1" .AND. cUniPer <> "6"
							If lBD6_QTDDEN .AND. PLSVERQTD->BD6_QTDDEN > 0
								If lTratLib .And. PLSVERQTD->BD6_LIBERA == '1'
									nQtdLib += (PLSVERQTD->BD6_QTDPRO / PLSVERQTD->BD6_QTDDEN) + nQtdEve
									nQtdEve := 0
								Else
									nQtd += (PLSVERQTD->BD6_QTDPRO / PLSVERQTD->BD6_QTDDEN) + nQtdEve
									nQtdEve := 0
								EndIf
							Else
								If lTratLib .And. PLSVERQTD->BD6_LIBERA == '1'
									nQtdLib += PLSVERQTD->BD6_QTDPRO + nQtdEve
									nQtdEve := 0
								Else
									nQtd += PLSVERQTD->BD6_QTDPRO + nQtdEve
									nQtdEve := 0
								EndIf
		
								// Obtem a data do primeiro evento realizado dentro do periodo.
								If Empty(dPrimeiro)
									// A data que o proximo podera ser realizado ser calculada por ela.
									dPrimeiro := dTos(PLSVERQTD->BD6_DATPRO)
								Endif
							EndIf
						Endif
		
						PLSVERQTD->(DbSkip())
					Enddo
				Else
					If lTratLib .And. PLSVERQTD->BD6_LIBERA == '1'
						nQtdLib += nQtdEve
						nQtdEve := 0
					Else
						nQtd += nQtdEve
						nQtdEve := 0
					EndIf
				Endif
			Endif	
				
			PLSVERQTD->(DbCloseArea())
				
		Else
			If !lTemObj
				While ! PLSVERQTD->(Eof())
	
					nSaldoPer	+=	PLSVERQTD->(BD6_QTDPRO)
	
					aadd(__xRetPeri,{ PLSVERQTD->(RECNO),nSaldoPer,PLSVERQTD->(BD6_QTDPRO)})
		
					PLSVERQTD->(DbSkip())
				Enddo
				PutGlbVars("__xRetPeri",__xRetPeri)
			Endif

			
			GetGlbVars("__xRetPeri",@__xRetPeri)
				
			nPosRet := Ascan(__xRetPeri,{|x| x[1] == nRegBD6} )
				
			If nPosRet >0
				
				nQtdSoli:=0
				nQtd := __xRetPeri[nPosRet,2]
			Else
				nQtd := 0 	
			Endif

		Endif	
		

		Eval(bRest)
	Endif			

	// Testa se passou o limite...                                              
	If nQtdPer > 0 .And. (nQtdSoli + nQtd + nQtdLib) > nQtdPer

		//Linha que informa quando podera ser executado novamente. Apenas quando existir combinacao de quantidade + periodicidade.
		If cUniPer == " " .AND. lConsidPer .and. cConsPer == '1' .and. !Empty(dPrimeiro)
			aRet := PLSCALCPER(cPerdUni,dData,dPrimeiro,nPerdQtd,@cUltimo,@cProximo)
		Endif

		If !aRet[1]
			aAdd(aRet[2],{__aCdCri046[1],PLSBCTDESC(),"", BCT->BCT_TIPO, BCT->BCT_NIVEL,cCdTbPd,cCodPro,cSequen}						)
			aAdd(aRet[2],{""   ,STR0030 + X3COMBO("BR8_UNCA",cUniPer) + STR0031, Str(nQtdPer, 6),"","",cCdTbPd,cCodPro,cSequen}	) //"Quantidade permitida para o procedimento "###" foi excedida"
			If nQtd > 0
				aAdd(aRet[2],{""   ,STR0032, Str(nQtd-nSlvQtEv, 6), "","",cCdTbPd,cCodPro,cSequen}												) //"Quantidade ja executada pelo usuario"
			EndIf
			If nQtdLib > 0
				aAdd(aRet[2],{""   ,STR0187, Str(nQtdLib-nSlvQtEv, 6), "","",cCdTbPd,cCodPro,cSequen}											) //"Quantidade ja liberada para o usuario"
			EndIf
			aAdd(aRet[2],{""   ,STR0033, Str(nSlvSol, 6), "","",cCdTbPd,cCodPro,cSequen}																) //"Quantidade solicitada"
			aAdd(aRet[2],{""   ,STR0034, Str(Abs(nQtd+nQtdLib+nQtdSoli-nQtdPer),6)   , "","",cCdTbPd,cCodPro,cSequen}				) //"Quantidade Ultrapassada pelo usuario"

			If cUniPer == " " .AND. lConsidPer .and. cConsPer == '1' .and. !Empty(dPrimeiro)
				aAdd(aRet[2],{""   ,STR0096, cProximo, "","",cCdTbPd,cCodPro}																				)  //"O procedimento poderá ser realizado somente em "
			Endif

			If !Empty(cDente)
				aAdd(aRet[2],{""   ,STR0086, allTrim(cDente), "","",cCdTbPd,cCodPro,cSequen}															) //"Dente"
			Endif
			If !Empty(cFaces)
				aAdd(aRet[2],{""   ,STR0076, allTrim(cFaces), "","",cCdTbPd,cCodPro,cSequen}															) //"Faces"
			Endif

		Else
			aRet := {.F.,{}}
	
			//Preenche o historico de Criticas
			aAdd(aRet[2],{__aCdCri046[1],PLSBCTDESC(),"", BCT->BCT_TIPO, BCT->BCT_NIVEL,cCdTbPd,cCodPro,cSequen}				)
			aAdd(aRet[2],{""   ,STR0030 + X3COMBO("BR8_UNCA",cUniPer) + STR0031, Str(nQtdPer, 6),"","",cCdTbPd,cCodPro,cSequen}	)//"Quantidade permitida para o procedimento "###" foi excedida"

			//Adiciona a quantidade Liberada no historico de Criticas
			If nQtdLib > 0
				aAdd(aRet[2],{""   ,STR0187, Str(nQtdLib-nSlvQtEv, 6), "","",cCdTbPd,cCodPro,cSequen}	 										)//"Quantidade ja liberada para o usuario"
			EndIf

			//Adiciona a quantidade Executada no historico de Criticas
			If nQtd > 0
				aAdd(aRet[2],{""   ,STR0032, Str(nQtd-nSlvQtEv, 6), "","",cCdTbPd,cCodPro,cSequen}	 											)//"Quantidade ja executada pelo usuario"
			EndIf

			aAdd(aRet[2],{""   ,STR0033, Str(nSlvSol, 6), "","",cCdTbPd,cCodPro,cSequen}		 														)//"Quantidade solicitada"
			aAdd(aRet[2],{""   ,STR0034, Str(Abs(nQtd+nQtdLib+nQtdSoli-nQtdPer),6)   , "","",cCdTbPd,cCodPro,cSequen}				)//"Quantidade Ultrapassada pelo usuario"

			If cUniPer == " " .AND. lConsidPer .and. cConsPer == '1' .and. !Empty(dPrimeiro)
				aAdd(aRet[2],{""   ,STR0096, cProximo, "","",cCdTbPd,cCodPro}																				)  //"O procedimento poderá ser realizado somente em "
			Endif

			If !Empty(cDente)
				aAdd(aRet[2],{""   ,STR0086, allTrim(cDente), "","",cCdTbPd,cCodPro,cSequen}															) //"Dente"
			Endif

			If !Empty(cFaces)
				aAdd(aRet[2],{""   ,STR0076, allTrim(cFaces), "","",cCdTbPd,cCodPro,cSequen}															) //"Faces"
			Endif

		Endif
	Endif


	// PE para checar regra especifica periodicidade...           
	If ExistBlock("PLSTratQ")
		aParaPnt := {cMatrUsr,dData,cHora,cCdTbPd,cCodPro,nQtdSoli,cLOCALExec,aDadRDA,nRegBD6,cCid,aRet,cDente,cFaces}
		aRetPnt  := ExecBlock("PLSTratQ",.F.,.F.,aParaPnt)

		If aRetPnt[1] == "0" //o ponto de entrada criticou e devolveu a critica, nao pode autorizar...
			If !aRet[1]
				For nK:=1 to Len(aRetPnt[2])
					aAdd(aRet[2],aRetPnt[2][nK])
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

@type function
@author victor.silva
@since 05/10/2016
@version 1.0
@param cMatrUsr     , caracter, Matricula do usuario
@param dData        , data    , Data de execução/solicitação do procedimento
@param cHora        , caracter, Horta de execução/solicitação do procedimento
@param cCdTbPd      , caracter, Codigo da Tabela
@param cCodPro      , caracter, Codigo do Procedimento
@param nQtdSoli     , numerico, Quantidade solicitada
@param nPerioPer    , numerico, Quantidade permitida/parametrizada
@param cUniPer      , caracter, Unidade da parametrização
@param cLOCALExec   , caracter, Local de execução
@param aDadRDA      , array   , Dados do Prestador
@param nRegBD6      , numerico, Numero da BD6
@param cCid         , caracter, Codigo da doença
@param lTratRda     , logico  , Indica se considera o prestador
@param cNivel       , caracter, Nivel da critica
@param aDadUsr      , array   , Dados do Beneficiario
@param cFaces       , caracter, Face do procedimento caso odontologico
@param aQtd         , array    
@param aPerio       , array    
@param cAlias       , caracter 
@param cRdaEDI      , caracter 
@param cDente       , caracter, Dente da Faces do procedimento caso odontologico
@param aFaces       , array   , Faces do procedimento
@param aRet         , array   , Array com a autorização/glosa utilizado no retorno da função
@param cCodEsp      , caracter 
@param cCodRda      , caracter 
@param aQtdBrow     , array    
@param cChavGui     , caracter, Chave da Guia
@param lPeriod      , logico   
@param cCodProExc   , caracter 
@param cChaveAut    , caracter 
@param cSequen      , caracter 
@param lConsPres	, logico   
@param cEspExe		, caracter 
/*/

Function PLSTratPer(	cMatrUsr,dData,cHora,cCdTbPd,cCodPro,nQtdSoli,;
						nPerioPer, cUniPer,cLOCALExec,aDadRDA,nRegBD6,;
						cCid,lTratRda,cNivel,aDadUsr,cFaces,aQtd,aPerio,;
						cAlias,cRdaEDI,cDente,aFaces,aRet,cCodEsp,cCodRda,;
						aQtdBrow,cChavGui,lPeriod,cCodProExc,cChaveAut,cSequen,;
						lConsPres,cEspExe,cChavLib)

// Quebra a matricula para facilitar a consulta no BD
	LOCAL cOpeUsr    	:= Subs(cMatrUsr,atCodOpe[1],atCodOpe[2])
	LOCAL cCodEmp    	:= Subs(cMatrUsr,atCodEmp[1],atCodEmp[2])
	LOCAL cMatric    	:= Subs(cMatrUsr,atMatric[1],atMatric[2])
	LOCAL cTipReg    	:= Subs(cMatrUsr,atTipReg[1],atTipReg[2])
	LOCAL cDigito    	:= Subs(cMatrUsr,atDigito[1],atDigito[2])
	LOCAL cOldAlias  	:= Alias()
	LOCAL cVldMatVid    := GetNewPar("MV_PLSMTVD", "1")
	LOCAL cNameBBM   	:= RetSQLName("BBM")
	LOCAL cUltimo    	:= ""
	LOCAL cProximo   	:= ""
	LOCAL dUltimo    	:= ""
	LOCAL cNumImp    	:= ""
	LOCAL cChaveNota 	:= ""
	LOCAL cOriMovNota	:= ""
	LOCAL cHorPOk       := ""
	LOCAL cSQL       	:= ""
	LOCAL cOpeRda    	:= ""
	LOCAL cCodNiv	 	:= ""
	LOCAL cGruOpe    	:= ""
	LOCAL cTipPre    	:= ""
	LOCAL cFacRea    	:= ""
	LOCAL cCdTbPd1   	:= ""
	LOCAL cCodPro1   	:= ""
	LOCAL cUniPer1   	:= ""
	LOCAL cNivel1    	:= ""
	LOCAL cGuiLibera 	:= ""
	LOCAL cChaveBD6  	:= ""
	LOCAL cFilGui   	:= ""
	LOCAL cCodOpe   	:= ""
	LOCAL cCodLDP   	:= ""
	LOCAL cCodPeg   	:= ""
	LOCAL cNumero   	:= ""
	LOCAL cOrimov   	:= ""
	LOCAL nOldOrdem  	:= IndexOrd()
	LOCAL nOldRecno  	:= Recno()
	LOCAL aNiveis    	:= PLSESPNIV(cCdTbPd)
	LOCAL nNiveis    	:= (aNiveis[1]+1)
	LOCAL i          	:= 1
	LOCAL j 		 	:= 1
	LOCAL nGravi     	:= 1
	LOCAL nK		 	:= 1
	LOCAL nPerioPer1 	:= 0
	LOCAL nI			:= 0
	LOCAL nX         	:= 0
	LOCAL nPosProc  	:= 0
	LOCAL nQtd       	:= 0
	LOCAL nMes          := 0
	LOCAL nAno          := 0
	LOCAL nPeriodo      := 0
	LOCAL nFor			:= 0
	LOCAL aUltimo    	:= {}
	LOCAL aRetAux 	 	:= {}
	LOCAL aParaPnt		:= {}
	LOCAL aRetPnt       := {}
	LOCAL aCodPro   	:= {}
	LOCAL aCalcPer	 	:= {}
	LOCAL aRecBD6   	:= {}
	LOCAL aArea     	:= {}
	LOCAL aPacotes		:= {}
	LOCAL lTratLib    	:= GetNewPar("MV_PLSTRLB", .T.)
	LOCAL lPtuOnline	:= IsInCallStack("u_PlsTrtPtu")
	LOCAL lAutIni		:= .T. // Guarda a Autorização Inicial
	LOCAL lInterc    	:= .F.
	LOCAL lFound     	:= .F.
	LOCAL lPerB06    	:= .F.
	LOCAL lCritica	 	:= .F.
	LOCAL lEspExe		:= .F.
	LOCAL lQtdLib		:= .F.
	LOCAL dPeriOk		:= StoD("")
	LOCAL bRest      	:= {|| If(!Empty(cOldAlias),(DbSelectArea(cOldAlias),DbSetOrder(nOldOrdem),DbGoTo(nOldRecno)),nil) }
	LOCAL aAreaBD6	:= BD6->(GetArea())
	LOCAL __xRetPeri	:={}
	

	DEFAULT lTratRDA 	:= .T.
	DEFAULT nRegBD6  	:= 0
	DEFAULT cCid     	:= ""
	DEFAULT cFaces   	:= ""
	DEFAULT cNivel   	:= BR8->BR8_NIVEL
	DEFAULT aDadUsr  	:= PLSGETUSR()
	DEFAULT aQtd	 	:= {}
	DEFAULT aPerio   	:= {}
	DEFAULT aDadRDA  	:= {}
	DEFAULT cAlias 	 	:= ""
	DEFAULT cRdaEDI  	:= ""
	DEFAULT cDente   	:= ""
	DEFAULT aRet     	:= { .T., {} }
	DEFAULT aFaces	 	:= {}
	DEFAULT cCodEsp  	:= ""
	DEFAULT cCodRda  	:= ""
	DEFAULT aQtdBrow 	:= {}
	DEFAULT cChavGui 	:= ""
	DEFAULT lPeriod  	:= .F.
	DEFAULT cCodProExc	:= ""
	DEFAULT cChaveAut	:= ""
	DEFAULT cSequen   	:= ""
	DEFAULT lConsPres	:= .F.
	DEFAULT cEspExe		:= ""
	DEFAULT cChavLib	:= ""   
	DEFAULT nPerioPer   := 0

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
					aAdd(aRet[2],aRetPnt[2][nK])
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

	      	//Se a periodicidade varia por idade
				lDifIdade := B06->(FieldPos("B06_DIFIDA")) > 0

				If lDifIdade
					cSQL += ", B06_DIFIDA "
				End If

				cSQL += " FROM "+RetSqlName("B06")+" WHERE "
				cSQL += "B06_FILIAL = '"+xFilial("B06")+"' AND "
				cSQL += "B06_CODPAD = '"+cCdTbPd+"' AND "
				cSQL += "B06_CODPSA = '"+AllTrim(cCodPro)+"' AND "
				cSQL +=  RetSqlName("B06")+".D_E_L_E_T_ = ''"
				cSQL +=  " GROUP BY B06_FILIAL,B06_CODPAD,B06_CODPSA,B06_CODTAB,B06_CODPRO,B06_NIVEL, B06_CDNV01, B06_CDNV02, B06_CDNV03, B06_CDNV04, B06_PERIOD, B06_UNPERI "
				If lDifIdade
					cSQL += ", B06_DIFIDA "
				End If
				cSQL +=  " ORDER BY  B06_NIVEL DESC"

				PLSQuery(cSQL,"PLSPerB06")

				While ! PLSPerB06->(Eof()) .AND. (PLSPerB06->B06_PERIOD > 0 .OR. (lDifIdade .and. PLSPerB06->B06_DIFIDA = '1'))

					nPerAux := nPerioPer
					cUniAux := cUniPer

					cCodPro   := PLSPerB06->B06_CODPRO
					cCdTbPd   := PLSPerB06->B06_CODTAB
					nPerioPer := PLSPerB06->B06_PERIOD
					cUniPer   := PLSPerB06->B06_UNPERI
					//Se a periodicidade varia por idade
					If (lDifIdade .and. PLSPerB06->B06_DIFIDA = '1')
						cChavePer := xFilial("B06")+ cCdTbPd + AllTrim(cCodPro)+PLSPerB06->(B06_CODTAB+B06_CODPRO+B06_NIVEL)
						aRetIdade := PLBUSDIFID("B06",cChavePer,aDadUsr[26],nPerioPer,cUniPer)

						If aRetIdade[3] //Diz se encontrou a regra variavel por idade
							nPerioPer := aRetIdade[1]
							cUniPer   := aRetIdade[2]
						ElseIf PLSTratPer->B06_PERIOD = 0 //se não encontrou, volta a regra antiga.
							// que era ver se a BBM tinha periodicidade cadastrada. Qndo = 0 volta pro valor antes da minha validação.
							nPerioPer := nPerAux
							cUniPer := cUniAux
						End If

					End If

					cNivel    := PLSPerB06->B06_NIVEL
					lPerB06   := .T.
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
						nil,aQtdBrow,cChavGui,lPerB06,cCodProExc)

					PLSPerB06->(DbSkip())

				Enddo

				PLSPerB06->(DbCloseArea())
				Eval(bRest)

				cCdTbPd   := cCdTbPd1
				nPerioPer := nPerioPer1
				cUniPer   := cUniPer1
				cNivel    := cNivel1
				lPeriod   := .F.

			EndIf

      // Especialidade x Procedimento...                      
			If BBM->(FieldPos("BBM_PERIOD")) > 0 .And. !lPeriod
				nFor := 1
				While nFor <= nNiveis
					cSQL := "SELECT BBM_PERIOD, BBM_UNPER, BBM_CODPSA, BBM_NIVEL, BBM_TIPO, BBM_ATIVO"

					lDifIdade := BBM->(FieldPos("BBM_DIFIDA")) > 0

					If lDifIdade
						cSQL += ",BBM_DIFIDA "
					End If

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

					If ! PLSTratPer->(Eof()) .And. (PLSTratPer->BBM_PERIOD > 0 .OR. (lDifIdade .and. PLSTratPer->BBM_DIFIDA = '1'))
						nPerAux := nPerioPer
						cUniAux := cUniPer

						nPerioPer := PLSTratPer->BBM_PERIOD
						cUniPer   := PLSTratPer->BBM_UNPER

                  //Se a periodicidade varia por idade
						If lDifIdade .and. PLSTratPer->BBM_DIFIDA = '1'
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
					lDifIdade := BGH->(FieldPos("BGH_DIFIDA")) > 0
					If BGH->(FieldPos("BGH_PERCON")) > 0 .And. BGH->(FieldPos("BGH_UNPERI")) > 0 .And. ;
							(BGH->BGH_PERCON > 0 .OR. (lDifIdade .and. BGH->BGH_DIFIDA = '1'))

						nPerAux := nPerioPer
						cUniAux := cUniPer

						nPerioPer := BGH->BGH_PERCON
						cUniPer   := BGH->BGH_UNPERI

               //Se a periodicidade varia por idade
						If lDifIdade .and. BGH->BGH_DIFIDA = '1'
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

	If lTratLib
		cSQL += ", BD6_LIBERA "
	EndIf

// Verifica se a guia que esta mudando a fase e oriunda de uma libercao e a descarta da verificacao 
	If !Empty(cChavGui)
		aArea:= GetArea()
		nRecBD5:=BD5->(Recno())
		nRecBD6:=BD6->(Recno())

		BD6->(DbSetOrder(1))
		If BD6->(DbSeek(cChavGui))     //mudanca de fase

		//Acha BD5 correspondente ao BD6 que esta sendo verificado
			BD5->(DbSetOrder(1))
			If BD5->(DBSeek(BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_SITUAC+BD6_FASE+Dtos(BD6_DATPRO)+BD6_OPERDA+BD6_CODRDA)))

				cGuiLibera := BD5->BD5_NRLBOR

			//Procura na BEA a guia de liberacao correspondente
				BEA->(DbSetOrder(1))
				If BEA->(DBSeek(xFilial("BEA")+cGuiLibera))

				//Procura BD6s da Guia de liberacao
					If BD6->(DBSeek(xFilial("BD6")+BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI)))
						cChaveBD6 := BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)

					//Verifica qual o BD6 corresponde ao procedimento analisado e marca o seu RECNO
						While BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO) == cChaveBD6 .And. !BD6->(Eof())
							If BD6->BD6_CODPAD == cCdTbPd .And. Alltrim(BD6->BD6_CODPRO) == Alltrim(cCodPro)
								aAdd(aRecBD6,{BD6->(Recno())})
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
	
	ElseIf Type("M->BE1_NUMLIB") <> 'U' .Or. !Empty(cChavLib) 
		
		aArea:= GetArea()

		if !Empty(cChavLib)
			cGuiLibera := cChavLib
		elseif Type("M->BE1_NUMLIB") <> 'U'
			cGuiLibera := M->BE1_NUMLIB
		endif

	
	//Procura na BEA a guia de liberacao correspondente
		BEA->(DbSetOrder(1))
		If BEA->(DBSeek(xFilial("BEA")+cGuiLibera))
		//Procura BD6s da Guia de liberacao
			If BD6->(DBSeek(xFilial("BD6")+BEA->(BEA_OPEMOV+BEA_CODLDP+BEA_CODPEG+BEA_NUMGUI)))
				cChaveBD6 := BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)

			//Verifica qual o BD6 corresponde ao procedimento analisado e marca o seu RECNO
				While BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO) == cChaveBD6 .And. !BD6->(Eof())
					If BD6->BD6_CODPAD == cCdTbPd .And. Alltrim(BD6->BD6_CODPRO) == Alltrim(cCodPro)
						aAdd(aRecBD6,{BD6->(Recno())})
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
				aAdd(aPacotes, {BLE->BLE_CODPAD, BLE->BLE_CODPRO})
				BLE->(dbSkip())
			Enddo
		Endif
	Endif

	If Len(aPacotes) > 0

		If ! ExistBlock("PLSQD6CT")
			cSQL += "((BD6_CODPAD = '"+cCdTbPd+"' AND "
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

	If lTratLib
		cSQL += " ((BD6_LIBERA = '1' AND BD6_SALDO > 0) OR (BD6_LIBERA = '0')) AND " //Desconsidera Liberacoes encerradas
	EndIf

//Verifica se pra considerar a
	If lConsPres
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
	
	
	If (IsInCallStack("PLSFASTBATH") .OR. IsInCallStack("PLSPEGBATH")) // CASO VENHA DA MUDANÇA DE FASE EM THREDS OU LOTE DE PEGS
		If nRegBD6 = 0
			nRegBD6 := BD6->(recno())
		Endif	

		GetGlbVars("__xRetPeri",@__xRetPeri)
		nPosRet := Ascan(__xRetPeri,{|x| x[1] == nRegBD6} )
				
		If nPosRet >0
				
			nQtdSoli:= __xRetPeri[nPosRet,2]
		Else
			nQtdSoli:= 1 	
		Endif
	Endif	
	
	 

//se estou no contas medicas, e estou executando mais que um evento no mesmo BD6
//isso significa que a data do ultimo procedimento realizado eh a propria data
//do evento
	If !Empty(cChavGui) .and. Empty(dUltimo) .and. nQtdSoli > 1
		BD6->(DbSetOrder(1))
		If BD6->(DbSeek(cChavGui)) .and. len(aRecBD6) == 0 // se nao tem uma liberacao envolvida
			dUltimo := dtos(dData)
		Endif
	Elseif nQtdSoli > 1
		dUltimo := dtos(dData)
	Endif

	If (!PLSVERPER->(Eof()) .or. !Empty(dUltimo))
		While !PLSVERPER->(Eof())
		// Verifica BD6s da liberacao origem e desconsidera-os da verificacao 	  
			If aScan(aRecBD6,{|x| x[1] == PLSVERPER->RECNO}) > 0
				PLSVERPER->(DbSkip())
				Loop
			EndIf
		
		//Verifica se eh liberacao
			If lTratLib
				lQtdLib := .F.
				lQtdLib := PLSVERPER->BD6_LIBERA == '1'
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

	RestArea(aAreaBD6)

	If lCritica .and. !aRet[1]

		If lPeriod
			PLSPOSGLO(PLSINTPAD(),__aCdCri161[1],__aCdCri161[2],cLOCALExec)
			aAdd(aRet[2],{__aCdCri161[1],PLSBCTDESC(),"B06", BCT->BCT_TIPO, BCT->BCT_NIVEL,cCdTbPd,cCodPro})
			aAdd(aRet[2],{""   ,STR0104 + X3COMBO("BR8_UNPERI",cUniPer), Str(nPerioPer, 6),"","",cCdTbPd,cCodPro})  //"Existe periodicidade para realizar este procedimento de "
			If AllTrim(cNivel) = AllTrim(Str((aNiveis[1]+1)))
				If !lQtdLib
					aAdd(aRet[2],{""   ,STR0105+"   "+Alltrim(cCodPro)+"   "+STR0094, cUltimo, "","",cCdTbPd,cCodPro})  //"Devido a realização de outro procedimento "###"em "
				Else
					aAdd(aRet[2],{""   ,STR0189+"   "+Alltrim(cCodPro)+"   "+STR0094, cUltimo, "","",cCdTbPd,cCodPro})  //"Devido a liberação de outro procedimento "###"em "
				EndIf
			Else
				If !lQtdLib
					aAdd(aRet[2],{""   ,STR0095+"   "+Alltrim(cCodPro)+"   "+STR0094, cUltimo, "","",cCdTbPd,cCodPro})  //"Devido procedimento realizado do Grupo/SubGrupo "###"em "
				Else
					aAdd(aRet[2],{""   ,STR0190+"   "+Alltrim(cCodPro)+"   "+STR0094, cUltimo, "","",cCdTbPd,cCodPro})  //"Devido procedimento liberado do Grupo/SubGrupo "###"em "
				EndIf
			Endif
			aAdd(aRet[2],{""   ,STR0096, cProximo, "","",cCdTbPd,cCodPro})  //"O procedimento poderá ser realizado somente em "
			If !Empty(cOriMovNota)
				aAdd(aRet[2],{""   ,STR0106+If(cOriMovNota$" ,1",STR0107,STR0041)+STR0042, TransForm(cChaveNota,"@R !!!!.!!!!.!!!!!!!!-!!!!!!!!"), "","",cCdTbPd,cCodPro}) //"Numero da Conta de "###"Sadt/Consulta"###"Internacao"###" Gerada " //"Numero da Conta de "###"Sadt/Consulta/Odontológica"###"Internacao"###" Gerada "
			Endif
			If !Empty(cNumImp)
				aAdd(aRet[2],{""   ,STR0108, cNumImp, "","",cCdTbPd,cCodPro}) //"Impresso "	 					  	 //"Numero do Impresso"
			Endif
			If !Empty(cDente)
				aAdd(aRet[2],{""   ,STR0086, allTrim(cDente), "","",cCdTbPd,cCodPro}) //"Ultimo procedimento executado foi em " //"Dente"
			Endif
			If !Empty(cFaces)
				aAdd(aRet[2],{""   ,STR0087, cFaces, "","",cCdTbPd,cCodPro}) //"Faces"
			Endif

		// Alias e caminho da critica.
			PLSCOMPCRI(aRet[2],cAlias,cChaveAut)
		Else
			PLSPOSGLO(PLSINTPAD(),__aCdCri047[1],__aCdCri047[2],cLOCALExec)
			aAdd(aRet[2],{__aCdCri047[1],PLSBCTDESC(),"", BCT->BCT_TIPO, BCT->BCT_NIVEL,cCdTbPd,cCodPro,cSequen})
			aAdd(aRet[2],{""   ,STR0036 + X3COMBO("BR8_UNPERI",cUniPer) + STR0031, Str(nPerioPer, 6),"","",cCdTbPd,cCodPro,cSequen}) //"A periodicidade permitida para o procedimento "###" foi excedida"
		//Indica se foi liberado ou executado
			If !lQtdLib
				aAdd(aRet[2],{""   ,STR0037, cUltimo, "","",cCdTbPd,cCodPro,cSequen}) //"Ultimo procedimento executado foi em "
			Else
				aAdd(aRet[2],{""   ,STR0188, cUltimo, "","",cCdTbPd,cCodPro,cSequen}) //"Ultimo procedimento liberado foi em "
			EndIf
			aAdd(aRet[2],{""   ,STR0038, cProximo, "","",cCdTbPd,cCodPro,cSequen}) //"Proximo procedimento podera ser executado em "
			If !Empty(cOriMovNota)
				aAdd(aRet[2],{""   ,STR0106+If(cOriMovNota$" ,1",STR0107,STR0041)+STR0042, TransForm(cChaveNota,"@R !!!!.!!!!.!!!!!!!!-!!!!!!!!"), "","",cCdTbPd,cCodPro,cSequen}) //"Numero da Conta de "###"Sadt/Consulta"###"Internacao"###" Gerada " //"Numero da Conta de "###"Sadt/Consulta/Odontológica"###"Internacao"###" Gerada "
			Endif
			If !Empty(cNumImp)
				aAdd(aRet[2],{""   ,STR0108, cNumImp, "","",cCdTbPd,cCodPro,cSequen}) //"Numero do Impresso"
			Endif
			If !Empty(cDente)
				aAdd(aRet[2],{""   ,STR0086, allTrim(cDente), "","",cCdTbPd,cCodPro,cSequen}) //"Ultimo procedimento executado foi em " //"Dente"
			Endif
			If !Empty(cFaces)
				aAdd(aRet[2],{""   ,STR0087, cFaces, "","",cCdTbPd,cCodPro,cSequen}) //"Faces"
			Endif
		// Alias e caminho da critica.
			PLSCOMPCRI(aRet[2],cAlias,cChaveAut)
		EndIf
	Endif


// Para quando aRet[1] correspondente a autorização vier falso no início da 
// função, continuará falso para poder criticar corretamente.					  
	If !lAutIni .AND. aRet[1]
		aRet[1] := lAutIni
	EndIf

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSClasCar ³ Autor ³ Wagner Mobile Costa ³ Data ³ 20.06.03 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifica se tem classe de carencia e retorna               ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Parametros ³ aCarencia[1] = Unidade de contagem da carencia           ³±±±
±±³            ³ aCarencia[2] = Quantidade de carencia da unidade acima   ³±±±
±±³            ³ aCarencia[3] = Nivel da Classe de Carencia               ³±±±
±±³            ³ aCarencia[4] = Classe da carencia informada              ³±±±
±±³            ³ aCarencia[5] = Codigo da Operadora                       ³±±±
±±³            ³ aCarencia[6] = Data base de carencia                     ³±±±
±±³            ³ aCarencia[7] = Existia regra sim ou nao (novo)           ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÁÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ 20.06.03 ³ xxxx ³Wagner Mobile³ Versao 6.09                           ³±±±
±±³ 18.03.03 ³ xxxx ³ Tulio Cesar ³ Tratamento de novos niveis            ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSVLDPTP  ³ Autor ³ Tulio Cesar         ³ Data ³ 20.04.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Valida a existencia do procedimento na tabela padrao...    ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ 16.05.02 ³ xxxx ³ Tulio Cesar ³ Versao 7.10                           ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSVLDPTP(cCdTbPd,cCodPro,cLOCALExec,cTpLocExec)
LOCAL cNivel
LOCAL cDesPro
LOCAL aRet
LOCAL lRet
DEFAULT cTpLocExec := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe o procedimento...                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSVLDGEN  ³ Autor ³ Tulio Cesar         ³ Data ³ 17.01.04 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Realiza uma validacao generica                             ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSVLDGEN(__aNiveis,nNiveis,cAlias,cChaveAux,cChavePro,cSexo,cCodInt,dData,cHora,dDatCar,cCdTbPd,cCodPro,;
                   nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,cLOCALExec,aDadRda,nIdade,cOpeSol,cCodPRFSol,lTratRda,;
                   cGuiaOpe,cGuiaEmp,cCodPla,cVersao,cNumeroGuia,cTpLocExec,cFaces,cAliasAut,cChaveAut,cRdaEDI,cAreaAbr,;
                   cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cSequen,aBD7,cEspSol,cEspExe,lMenorNiv,cChavLib)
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
LOCAL dDatCarEsp:= CtoD("")
LOCAL aQtd      := {}
LOCAL aPerio    := {}
LOCAL nPos      := 0
LOCAL cCodRda   := IIF(lTratRDA,( IiF(Len(aDadRda)>2,aDadRda[2],"" ) ),"")
LOCAL cNivCalc  :=""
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
DEFAULT cAreaAbr		:= ""
DEFAULT cDente		:= ""
DEFAULT aFaces      	:= {}
DEFAULT aQtdBrow		:= {}
DEFAULT aVldGen		:= {}
DEFAULT cChavGui  	:= ""
DEFAULT cSequen		:= ""
DEFAULT aBd7			:= {}
DEFAULT cEspSol		:= ''
DEFAULT cEspExe		:= ''
DEFAULT lMenorNiv		:=.F.
DEFAULT cChavLib	:= ''
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Checagem do nivel
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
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
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Esse tratamento se dá para os casos onde foi encontrando o procedimento no nivel 4 no menor nivel,  ³
		//³o sistema nao pode subir o nivel, e fazer outra autorização, pois temos casos em que após encontrado ³
		//³ no nivel 4 e para enviar para auditoria o sistema nao pode subir o nivel e autorizar o procedimento³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	lAchou := .F.
    Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Se achou e esta ativo
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
    If lAchou .And. &(cAlias+"->"+cAlias+"_BENUTL") == "1"

           dDatCarEsp := dDatCar
           If FieldPos(cAlias+"_DATCAR") > 0
              If ! Empty(&(cAlias+"->"+cAlias+"_DATCAR"))
                 dDatCarEsp := &(cAlias+"->"+cAlias+"_DATCAR")
              Endif
           Endif
           //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
           //³ Testa Idade Maxima/Minima, Sexo...                                       ³
           //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           aQtd    := PlRetPaQtd(cAlias)
           aPerio  := PlRetPaPer(cAlias)

			nPerioPer := &(cAlias+"->"+cAlias+"_PERIOD")
			cUniPerio   := &(cAlias+"->"+cAlias+"_UNPERI")

			//Se a periodicidade varia por idade
			lDifIdade := &(cAlias+"->(FieldPos('" + cAlias + "_DIFIDA'))") > 0
			If lDifIdade .and. &(cAlias+"->"+cAlias+"_DIFIDA") = '1'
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
			EndIf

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
                                cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cSequen,aBD7,cEspSol,cEspExe,nil,nil,cChavLib)

			Eval(bRest)
			If ! aRetFun[1]
				aCodCri = PLLimpCCri(.T.)
				For nInd := 1 To Len(aRetFun[2])
					nPos := Ascan(aCodCri,{|x| (x[1] == aRetFun[2,nInd,1]) .and. ;
	              	  						     (x[2] == aRetFun[2,nInd,2]) .and. ;
	              	  						     (x[3] == aRetFun[2,nInd,3]) .and. ;
	              	  						     (x[4] == aRetFun[2,nInd,4]) .and. ;
	              	  						     (x[5] == aRetFun[2,nInd,5]) .and. ;
	              	  						     (x[6] == cCdTbPd) 			 .and. ;
	              	  						     (x[7] == cCodPro) })
					If nPos == 0
						AaDd(aCodCri,{aRetFun[2,nInd,1],aRetFun[2,nInd,2],aRetFun[2,nInd,3],aRetFun[2,nInd,4],aRetFun[2,nInd,5],cCdTbPd,cCodPro,If(Len(aRetFun[2,nInd])>=8,aRetFun[2,nInd,8],'')})
					Endif
              Next

				aRetGer := {.T.,Eval(__bRetErr,cAliasAut,cChaveAuT)}
				Return(aRetGer)

			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Procedimento autorizado...                                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRetGer := {.T.,Eval(__bRetAut,&(cAlias+"->"+cAlias+"_AUTORI"),cAliasAut,cChave)}
			Return(aRetGer)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Se achou e nao esta ativo
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
    ElseIf lAchou .And. &(cAlias+"->"+cAlias+"_BENUTL") == "0"
		   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		   //³ Verifica se a critica por rda
		   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
      	   If PLSPOSGLO(PLSINTPAD(),__aCdCri001[1],__aCdCri001[2],cLOCALExec,nil,cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri001[1]} )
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return(aRetGer)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSVLDGRU  ³ Autor ³ Tulio Cesar         ³ Data ³ 17.01.04 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Valida o grupo de cobertura em um determinado nivel        ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ 16.05.02 ³ xxxx ³ Tulio Cesar ³ Versao 7.10                           ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSVLDGRU(cAlias,cChaveAux,cSexo,cCodInt,dData,cHora,dDatCar,cCdTbPd,cCodPro,;
                   nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,cLOCALExec,aDadRda,nIdade,cOpeSol,cCodPRFSol,lTratRda,;
                   cGuiaOpe,cGuiaEmp,cCodPla,cVersao,cNumeroGuia,cTpLocExec,cFaces,cAreaAbr,cDente,aFaces,aQtdBrow,;
                   aVldGen,cChavGui,cRdaEDI,cSequen,aBD7,cEspSol,cEspExe,cChavLib)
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
LOCAL lMenorNiv		:=.F. // Caso ele ache em menor nivel e esta para auditoria ele nao pode subir o nivel e autorizar sem ir para auditoria e ou como ele ja ahou em menor nivel nao precisa subir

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
DEFAULT cChavLib	:= ''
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
		                    cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cRdaEDI,cSequen,aBD7,cEspSol,cEspExe,@lMenorNiv,cChavLib)

		If ValType(aRetFun) == "A"
			If   aRetFun[1]
				Eval(bRest)
				aRetGer := {.T.,Eval(__bRetAut,aRetFun[2],cAlias,cChaveAux+&(cAlias+"->"+cAlias+"_CODGRU"))}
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
		Return(aRetGer)
	Endif

Endif

Eval(bRest)
Return(aRetGer)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSVLDGLC  ³ Autor ³ Tulio Cesar         ³ Data ³ 17.01.04 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Realiza uma validacao generica                             ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSVLDPRI  ³ Autor ³ Tulio Cesar         ³ Data ³ 20.04.00 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Valida procedimentos incompativeis e cid imcompativel...   ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ 16.05.02 ³ xxxx ³ Tulio Cesar ³ Versao 7.10                           ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSVLDPRI(	cCid,cLOCALExec,aCodsProcs,aDadUsr,dDatPro,lRPC,cOpeRDA,cCodRDA,cCodPad,;
								cCodProc,cSequen,aRet,cFace,cDenReg,nRegBD6,cNumeroGuia,cProRel,nPrPrRl,cCritAux,lTemB26,lTemBJ4)
LOCAL __aNiveis
LOCAL nNiveis
LOCAL nFor
LOCAL nAux 		:= 1  // iniciando como 1 como default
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
LOCAL lWeb		 :=(Funname()=="RPC")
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for usuario de intercambio nao faz nada								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aDadUsr)>1 .And. Len(aDadUsr)>=45 .And. aDadUsr[45] != PlsIntPaD()
	Return(aRet)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se o Registro ja foi auditado, nao verifica novamente...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nRegBD6 > 0
	If BD6->(FieldPos("BD6_AUDITA")) > 0
	   If !Empty(cNumeroGuia) .and. BD6->BD6_AUDITA == "1"
    	  Return(aRet)
	   Endif
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ verificar procedimentos incompativeis...               					 ³
//| vou procurar no historico do usuario									 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aDadUsr[1] .and. BR8->(MsSeek(xFilial("BR8")+cCodPad+cCodProc))  .And. (BR8->BR8_ODONTO == '1' .or. GetNewPar("MV_PLSPRIM",.F.))

	// Nivel de procedimentos incompativeis.
	lFlag     := .F.
	cCdTbPd   := cCodPad
	cCodPro   := cCodProc

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Incompatibilidade no nivel de procedimento								³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Incompatibilidade no nivel de procedimento								³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//TODO

			//ÚÄÄÄÄÄÄÄÄÄ¿
			//³Inicio   ³
			//³BJ4 X BD6³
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
	//ÚÄÄÄÄÄÄÄÄÄ¿
	//³FIM      ³
	//³BJ4 X BD6³
	//ÀÄÄÄÄÄÄÄÄÄÙ

	/*********************************************************************************************************/

	//ÚÄÄÄÄÄÄÄÄÄ¿
	//³FInicio   ³
	//³B26 X BD6³
	//ÀÄÄÄÄÄÄÄÄÄÙ

	If lTemB26
	// Nivel de procedimentos incompativeis da RDA.
		If PLSALIASEX("B26")
			If !lFlag   .and. !lExiste
				cCdTbPd   := cCodPad
				cCodPro   := cCodProc
				lFlag     := .F.

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Incompatibilidade no nivel de procedimento da RDA.						³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Incompatibilidade no nivel de procedimento								³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					//TODO
					cSQL := "SELECT B26_VIGINI,B26_VIGFIN,B26_QUANTI,B26_UNIDAD,B26_TPACAO,BD6_DATPRO,BD6_CODPAD,BD6_CODPRO,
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Incompatibilidade ODONTO                    								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Especificos odontologico.
If !lFlag .and. PLSALIASEXI("B05") .and. PLSALIASEXI("B08") .and. aDadUsr[1] .AND. !lExiste
	cCdTbPd   := cCodPad
	cCodPro   := cCodProc
	lFlag     := .F.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Incompatibilidade no nivel de procedimento								³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BR8->(DbSetOrder(1))
	If BR8->(FieldPos("BR8_ODONTO")) > 0 .and. BR8->(MsSeek(xFilial("BR8")+cCdTbPd+cCodPro))  .and. BR8->BR8_ODONTO == '1'

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Incompatibilidade no nivel de dente										³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
            // OK - REMOTE! OK - PORTAL!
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

		// Inverte a posicao do procedimento... // OK - REMOTE! OK - PORTAL!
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

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Incompatibilidade no nivel de face										³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If PLSALIASEXI("B87") .and. !lExiste  // OK - REMOTE! OK - PORTAL!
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

				// Inverte a posicao do procedimento... // OK - REMOTE! OK - PORTAL!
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| vou procurar os procedimentos em uma mesma guia                          |
//| la em cima eu procuro os procedimentos incompativeis no historico do      |
//| usuario (BD6)    													     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| FIM DA INCOMPATIBILIDADE DE ODONTO						                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ verificar cid incompativel...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Analisa a quantidade maxima de CH por guia...                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! lExiste
	cTratLim := aDadUsr[15]
	nLimCH   := aDadUsr[16]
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada apos checar regras de procedimentos incompativeis                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .and. ExistBlock("PLSPROIN")
	aRet := ExecBlock("PLSPROIN",.F.,.F.,{cCid,cLOCALExec,aCodsProcs,aDadUsr,dDatPro,cCodPad,cCodProc,cSequen})
	If  !aRet[1]
		aRet := {.F.,aRet[2],"1",cCodPad+cCodProc}
	Endif
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Eval(bRest)
Return(aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSVLDCSIP ³ Autor ³ Tulio Cesar         ³ Data ³ 17.06.04 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Valida uma cobertura para um usuario para uso no SIP       ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Criticas desta funcao

"1" - Usuario invalido

/*/
Function PLSVLDCSIP(cMatricUsr,dDataEve,cHoraEve,cCodPad,cCodPro,cCodPla,cVersao)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis da rotina...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Veririca se o usuario e valido...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aDadUsr[1]
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se o procedimento tem direito...                                ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return({lOK,cCritica})
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSTratSol ³ Autor ³ Tulio Cesar         ³ Data ³ 27.04.05 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Trata a regra do solicitante							      ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ 20.04.05 ³      ³ Daher       ³ Modularizacao				          ³±±±
±±³ 27.04.05 ³      ³ Daher       ³ Adquacao ao intercambio               ³±±±
±±³ 27.07.05 ³      ³ Daher       ³ Trata especialidade bloqueada         ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
LOCAL cOpeRDA := ""
LOCAL aOldRet     := aClone(aRet)
DEFAULT dData     := dDataBase
DEFAULT cCodEsp	  := ""
DEFAULT cTipoProc := ""
DEFAULT cEspSol	  := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao trata se for ope													 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipPreRDA == GetNewPar("MV_PLSTPIN","OPE")
	lRegraExe := .F.
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Regra																	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRegraSol .And. lTratSolic .And. !Empty(cCodPRFSol) .And. lTratRDA
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Rda do Profissional														 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BAU->( DbSetOrder(5) )//BAU_FILIAL + BAU_CODBB0
	If BAU->( MsSeek(xFilial("BAU")+cCodPRFSol) )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pegando os Locais de atendimentos da rda do solicitante				  	 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aLocais := PLSLOCRDA(BAU->BAU_CODIGO,cOpeSol,cCodLoc)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se Informada a Especialidade											 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BBF->( DbSetOrder(1) )//BBF_FILIAL + BBF_CODIGO + BBF_CODINT + BBF_CDESP
		If PlsAliasExi("BQ1")
			BQ1->(DbSetOrder(1))
		Endif

		If !Empty(cEspSol) .and. PlsAliasExi("BQ1") .and. BQ1->(MsSeek(xFilial("BQ1")+cCodPRFSol+cEspSol))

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

					While !BAX->(Eof()) .and. BAU->BAU_CODIGO == BAX->BAX_CODIGO

						If (BAX->BAX_CODESP <> cCodEsp .And. !(GetNewPar("MV_PLSCTES","0") == "1") .Or. ( Empty(cCodPRFSol) .And. lTratSolic == "1" ))
							BAX->(DbSkip())
							Loop
						Endif

						If ( !(dData >= BAX->BAX_DATBLO) .Or. Empty(BAX->BAX_DATBLO) )

							lNegado := !PLSLOCESP(	cOpeRDA,BAU->BAU_CODIGO,cCdTbPd,cCodPro,{},cTipo,aDadUsr,BAX->BAX_CODLOC,;
							 					   		BAX->BAX_CODESP,BAX->BAX_CODLOC,lCheck,nil,dData,lAutorizado,@aRetAux,@aOldRet)

							//REGRA: SE EM AO MENOS UMA DAS ESPECIALIDADES DO SOLICITANTE EXISTIR POSSIBILIDADE DE EXECUCAO, PERMITO.
							If !lNegado
								Exit
							Endif

						Endif

						BAX->(DbSkip())
					Enddo
				Endif

			Endif

		Else

			If BBF->( MsSeek(xFilial("BBF")+BAU->BAU_CODIGO) )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verificando as especialidades da rda do profissional					 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSTratExe ³ Autor ³ Tulio Cesar         ³ Data ³ 27.04.05 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Trata a regra do executante								  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ 20.04.05 ³      ³ Daher       ³ Modularizacao				          ³±±±
±±³ 27.04.05 ³      ³ Daher       ³ Adquacao ao intercambio               ³±±±
±±³ 27.07.05 ³      ³ Daher       ³ Trata especialidade bloqueada         ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSTratExe(	cCdTbPd,cCodPro,lTratRDA,lTratUsr,lChkExec,cLocalExec,cCodPRFExe,;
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
LOCAL cEspCri		:= ""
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
DEFAULT cCodEspExe	:= ""				//trata a especialidade do execuante
DEFAULT cCodLocExe	:= ""				//trata o local de atendimento do execuante
DEFAULT cCodOpeExe	:= PLSINTPAD()	//trata a operadora do execunate
DEFAULT cAliasCab   := ""
DEFAULT aBD7		:= {}
DEFAULT cEspSol     := ''
DEFAULT cEspExe		:= ''
DEFAULT cCritAux	:= ""
DEFAULT lVldXml		:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Novo conceito aBD7														 ³
//| Na TISS sao enviada participacoes distintas por membro de equipe, ou seja|
//| o PRESTADOR A fez o HM, o PRESTADOR B fez o AUX, o PRESTADOR C fez o PA  |
//| Isso so ocorre quando vem uma importacao XML, pois ate entao nao sabemos |
//| isso... sendo assim tudo que existe aqui continua valendo quando nao eh  |
//| informada a especialidade do SOLCIITANTE ou do EXECUNTANTE. Quando eh	 |
//| informado isso e o EXECUTANTE ou o SOLICITANTE eh uma RDA da operadora   |
//| eu tenho que checar se aquele cara pode executar ou solicitar um evento  |
//| Os novos campos criados sao BE4_,BD5_,BD6_,BD7_ESPSOL e 				 |
//| BE4_,BD5_,BD6_,BD7_ESPEXE - daher                                        |
//|                                                                          |
//| Essas variaveis cEspSol e cEspExe devem ser alimentadas somente quando 	 |
//| nao existir o aBD7 - por exemplo na autorizacao SADT/Liberacao etc		 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao trata se for ope													 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If BR8->(FieldPos("BR8_TRRGEX")) > 0
	If BR8->BR8_TRRGEX == "0"
		lRegraExe := .F.
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indices																	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BBF->( DbSetOrder(1) ) //BBF_FILIAL + BBF_CODIGO + BBF_CODINT + BBF_CDESP
BB8->( DbSetOrder(1) ) //BB8_FILIAL + BB8_CODIGO + BB8_CODINT + BB8_CODLOC + BB8_LOCAL
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Log																		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Iif(lLogExe,PLSLOGEXE(1,cFilLog,lRegraExe,lTratRDA,lTratUsr,lChkExec,cCdTbPd,cCodPro,cLOCALExec,;
						cCodPRFExe,cCodOpeExe,cCodLocExe,cCodEspExe),"")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Checa regra																 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTratRDA .And. lRegraExe

	cTrtExe := aDadRDA[24]
	cOpeRDA := aDadRDA[14]
	cCodRDA := aDadRDA[02]
	cSubEsp	:= aDadRda[21]
	cLOCAL	:= aDadRDA[13]
	cCodLoc	:= Iif( !Empty(cCodLocExe),cCodLocExe,aDadRDA[12] )
	cCodEsp := Iif( !Empty(cCodEspExe),cCodEspExe,aDadRDA[15] )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Log																		 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Iif(lLogExe,PLSLOGEXE(2,cFilLog,,,,,,,,,,,,cTrtExe,cOpeRDA,cCodRDA,cCodLoc,cLOCAL,cCodEsp,cSubEsp),"")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ TratUsr																	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lTratUsr

		lAutorizado := If(Len(aRetPro)>=1,aRetPro[1],.F.)
		lNegado 	:= .f.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ verifico a partir da especialidade da RDA							     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ( ! lChkExec ) .Or. ( Empty(cCodPRFExe) ) .Or. ( ! Empty(cCodPRFExe) .And. cTrtExe == "0" )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Novo tratamento de especialidade por BD7 - TISS  - Daher			  	 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
					aadd(aBd7,{'HM'})											  						 							//[1] - UNIDADE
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
											nOrBAX 	:= 1
											cSeekBAX	:= 'BAX->(MsSeek(xFilial("BAX")+BAU->BAU_CODIGO+PLSIntPad()))'
											cWhile		:= 'xFilial("BAX")+PLSIntPad()+BAU->BAU_CODIGO == BAX->(BAX_FILIAL+BAX_CODINT+BAX_CODIGO)'
										Else
											lOk 		:= BAU->( MsSeek(xFilial("BAU")+xCodPrEx) ) .and. BBF->( MsSeek(xFilial("BBF")+BAU->BAU_CODIGO+cOpeRda+xCodEsEx) )
											nOrBAX 	:= 3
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

													lNegado := !PLSLOCESP(cOpeRda,BAU->BAU_CODIGO,cCdTbPd,cCodPro,{},cTipo,aDadUsr,BAX->BAX_CODLOC,;
													 					   BAX->BAX_CODESP,BAX->BAX_CODLOC,lCheck,nil,dData,lAutorizado,@aRetAux,@aOldRet,NIL,NIL,cEspCri,lVldXML)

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

				aRetMed := PLSAUTPMDD(cOpeRDA,cCodRDA,cCdTbPd,cCodPro,aDadRDA,"1",aDadUsr,cLocalExec,cCodEsp,Subs(cCodLoc,1,3),.F.,nil,dData,,,,,,,lVldXML)

					If ! aRetMed[1]
						cCritAux := aRetMed[3]
					else
						aRetAux  := aClone(aRetMed)
						aOldRet  := aClone(aRetAux)
					endIf

				endIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ "1" - Executando														 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ! aRetMed[1]
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Caso nao autorize, procuro em todas as especialidades da rda e local...	 		³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					lFlagAut := .F.

					If GetNewPar("MV_PLSCTES","0") == "1" .Or. ( Empty(cCodPRFExe) .And. cTrtExe == "1" ) .And. !lVldXml

						Iif(lLogExe,PlsLogFil("PLSTratExe - parametro MV_PLSCTES ligado",cFilLog),"")
						
						lFlagAut := lAutorizado
						aRetAux  := aClone(aRetMed)
						aOldRet  := aClone(aRetAux)

						nRecBAX  := BAX->(Recno())
						nOrdBAX  := BAX->(IndexOrd())
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Especialidades do local de atendimento									 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Atualiza a especialidade em memoria caso seja diferente Regra valida todas as especialidades   ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³Tratamento para que no momomento de não achar na             ³
										//³especialidade o procedimento vai  acumulando as criticas até ³
										//³achar, caso não achar ele exibe a critica.                   ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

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
						  			if lVldXml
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
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ MDD																	  	 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

													lNegado := !PLSLOCESP(cOpeRda,BAU->BAU_CODIGO,cCdTbPd,cCodPro,{},cTipo,aDadUsr,BAX->BAX_CODLOC,BAX->BAX_CODESP,BAX->BAX_CODLOC,lCheck,nil,dData,lAutorizado,@aRetAux,@aOldRet,NIL,NIL,cEspCri,lVldXML)

													//A REGRA EH BEM CLARA SE EM PELO MENOS UMA ESPECIALIDADE O CARA PODE FAZER EU SAIO DA ROTINA
													If !lNegado

														If Len(aCodCri)>0
															// Esse tramento se da quando apos terminar while na bax e estiver ainda com critica o sistema agrupa as critias QUE VEIO
															// antes de entrada mv_Plsctes com o acodcri depois que entro no plsCtes isso se da para os casos da critica 007/006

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

					aRetMed := PLSAUTPMDD(cOpeRDA,cCodRDA,cCdTbPd,cCodPro,aDadRDA,"1",aDadUsr,cLocalExec,cCodEsp,Subs(cCodLoc,1,3),.F.,nil,dData,,,,,,,lVldXML)

					If ! aRetMed[1]
						cCritAux := aRetMed[3]
					else
						aRetAux  := aClone(aRetMed)
						aOldRet  := aClone(aRetAux)
					endIf

				endIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ "1" - Executando														 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !aRetMed[1]
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Caso nao autorize, procuro em todas as especialidades da rda e local...	 		³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					lFlagAut := .F.

					If GetNewPar("MV_PLSCTES","0") == "1" .Or. ( Empty(cCodPRFExe) .And. cTrtExe == "1" ) .And. !lVldXml

						Iif(lLogExe,PlsLogFil("PLSTratExe - parametro MV_PLSCTES ligado",cFilLog),"")

						lFlagAut := lAutorizado
						aRetAux  := aClone(aRetMed)
						aOldRet  := aClone(aRetAux)

						nRecBAX  := BAX->(Recno())
						nOrdBAX  := BAX->(IndexOrd())
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Especialidades do local de atendimento									 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Atualiza a especialidade em memoria caso seja diferente Regra valida todas as especialidades   ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³Tratamento para que no momomento de não achar na             ³
										//³especialidade o procedimento vai  acumulando as criticas até ³
										//³achar, caso não achar ele exibe a critica.                   ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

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
						  			if lVldXml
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ * Realizado ajuste para inserir as criticas e autorizacoes em um array auxiliar	   ³
//³   para nao deletar autorizacoes encontradas em niveis mais especificos ou criticas ³
//³   efetuadas antes de tratar o executante.										   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aRetAux)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSTratPgA ³ Autor ³ Tulio Cesar         ³ Data ³ 27.04.05 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Trata a regra do pagamento no ato						  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ 27.04.05 ³      ³ Daher       ³ Adquacao ao intercambio               ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSTratPGA(cCodEsp,cOpeRda,cCodRda,cCdTbPd,cCodPro,cCodPRFExe,cCodLoc,;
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
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Quando o procedimento vai para auditoria ele tem que preencher o valor   |
      //| da compra, pq quem vai gerar o titulo eh o plsa790                       ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lCompra := !(ascan(aCodCri,{|x| x[1] == __aCdCri051[1]}) > 0)
   endif
endif

if lTratUsr .And. lRegPagAto
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
    //³ Corrigi matriz
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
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
                        If((Len(aRet)>=4 .And. (aRet[1] .or. (Ascan(aCodCri,{|x| x[1] == __aCdCri051[1]}) > 0))) .Or. (Len(aRet)>=4 .And. lCompra).Or. (Len(aRet)>=4 .And. !lCompra .And. !aRet[1]),aRet[4],""),;
                    	  nil,nil,cCid,,cTipoGuia,,,,,,,,,,,,,,,,,cRegInt,cFinAte,,,,cDente,cFaces)
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   	//| Verifica se tem valor para pagamento no ato. OK, deve ser paga no ato
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   	if aValor[1] .And. aValor[16] == "1"
      PLSPOSGLO(PLSINTPAD(),__aCdCri056[1],__aCdCri056[2],"1")
	      AaDd(aRet,.T. ) 								//5
	      AaDd(aRet,aValor)								//6
	      AaDd(aRet,{__aCdCri056[1],PLSBCTDESC()} ) 	//7
	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  //³Se for pagamento no ato mais o parametro estiver desligado nega		 ³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSCHKExi  ³ Autor ³ Alexander           ³ Data ³ 01.08.05 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifica se existe alguma critica na matriz				  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSCHKExi(aMat,cCampo)
Return(Ascan( aMat,{|x| x[1]+x[7] == cCampo } ) > 0)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PlRetPaQtd ³ Autor ³ Daher	            ³ Data ³ 01.08.05 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Retorna a prametrizacao da quantidade por nivel de cobert. ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PlRetPaPer ³ Autor ³ Daher	            ³ Data ³ 01.08.05 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Retorna a prametrizacao da peridicidade p nivel de cobert. ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indica rotinas q nao considera a Patologia      						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FunName() == "PLSA300" .And. len(aRet) > 0
    aRet[3][1] := "0"
EndIf

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PlReForBD6 ³ Autor ³ Daher	            ³ Data ³ 01.08.05 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Retorna a prametrizacao da peridicidade p nivel de cobert. ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| cTipo == 1 -> periodicidade                                              |
//| cTipo == 2 -> quantidade                                        		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| a pergunta que se deve fazer no momento de preencher aqueles campos refer|
//| entes a parametros de Quantidade e Periodicidade é simples, para melhor  |
//| entendimento, por exemplo, no momento de se preencher o campo CID, para  |
//| uma periodicidade igual a 20, pergunta-se EH VINTE POR CID ? se tiver    |
//| vazio EH, caso estiver preenchido segue a regra do preenchimento         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Function PlReForBD6(cTipo,aQtd,aPerio,cCodEsp,cCodRda,cCid,cAlias,cTipPre,cRdaEDI,cEspExe)

LOCAL cSQL      := ""
LOCAL lEspecia  := .T.
LOCAL lRedeAte  := .F.
LOCAL lPatolog  := .T.
LOCAL cSim	    := "1"
DEFAULT cAlias  := ""
DEFAULT cTipPre := ""
DEFAULT cRdaEDI := ""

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
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//| tratar a especialidade                                                   |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Esta funcao devera sair do sistema na versao 9							 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| Esta funcao devera sair do sistema na versao 9							 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PlsRetRDA  ³ Autor ³ Daher	            ³ Data ³ 01.08.05 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Retorna parametros de atendimento especiais para RDA		  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//Retorno
//[1] - Idade Minima
//[2] - Idade Maxima
//[3] - Sexo Perm.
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
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSTratReg ³ Autor ³ Otacilio A. Junior  ³ Data ³ 29.11.06 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Trata a regra da  localidade x regiao x rede credenciada.  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ 29.11.06 ³114250³ Otacilio    ³ Inclusão da Regra			          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSVLDOCD  ³ Autor ³ Tulio Cesar         ³ Data ³ 20.04.07 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Valida se o CID sera obrigatorio ou nao...                 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ 16.05.02 ³ xxxx ³ Tulio Cesar ³ Versao 7.10                           ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PlsGrpQtd  ³ Autor ³ Daher			    ³ Data ³ 12.05.07 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifica a regra do grupo de quantidade 					  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento item,subgrupo,grupo											 ³
//| Pego o nome do campo referente ao nivel que me foi passado na funcao	 |
//| Depois pego o maior nivel possivel existente 					         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If len(aNiveis) > 0
	nNiveis := (aNiveis[1]+1)
Else
   PLSPOSGLO(PLSINTPAD(),__aCdCri075[1],__aCdCri075[2],cLOCALExec)
   aRet := { .F.,   { {__aCdCri075[1],PLSBCTDESC(),"", BCT->BCT_TIPO, BCT->BCT_NIVEL,cCdTbPd,cCodPro} } }
   Eval(bRest)
   Return aRet
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pega o CID do atendimento ou liberacao, para verificacao da configuracao |
//| no grupo de quantidade.                                                  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FunName() == "PLSA094A" .Or. FunName() == "PLSA094B"
	cCidAte := M->BE1_CID
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sequencia da pesquisa													 ³
//| BW9 - Grupo Quantidade x Usuario                                         |
//| BW7 - Grupo Quantidade x Familia                                         |
//| BW5 - Grupo Quantidade x Produto x Subcontrato							 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aProcs[1] == 0 .and. Empty(aProcs[2])
	BW9->(DbSetOrder(1))
	If BW9->(MsSeek(xFilial("BW9")+cOpeUsr+cCodEmp+cMatric+cTipReg))
		While !BW9->(Eof()) .and. BW9->(BW9_FILIAL + BW9_CODINT + BW9_CODEMP + BW9_MATRIC + BW9_TIPREG) == xFilial("BW9")+cOpeUsr+cCodEmp+cMatric+cTipReg .and.;
			   aProcs[1] == 0 .and. Empty(aProcs[2])
			//pesquiso o cabecalho
			BW2->(DbSetOrder(1))
			If BW2->(MsSeek(xFilial("BW2")+BW9->(BW9_CODINT+BW9_CODGRU))) .and. aProcs[1] == 0 .and. Empty(aProcs[2])
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se o CID esta preenchido, se siim guarda o mesmo    ³
				//³para ser utilizado na query do BD6.                          ³
				//³Se existir CID, o sistema não vai consultar os procedimentos.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se o CID esta preenchido, se siim guarda o mesmo    ³
				//³para ser utilizado na query do BD6.                          ³
				//³Se existir CID, o sistema não vai consultar os procedimentos.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se o CID esta preenchido, se siim guarda o mesmo    ³
				//³para ser utilizado na query do BD6.                          ³
				//³Se existir CID, o sistema não vai consultar os procedimentos.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta query de acesso...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³ Tratamento item,subgrupo,grupo											³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Funcao generica que trata campos do estorno								³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If FindFunction("PlReChvEst")
   		aRetAux  := PlReChvEst("BD6",.T.,.F.,.T.,.F.)
   		cSQL     += aRetAux[1]
   Endif

   cSQL += RetSqlName("BD6")+".D_E_L_E_T_ = '' "

   If nRegBD6 > 0
      cSQL += "AND "+ RetSqlName("BD6")+".R_E_C_N_O_ <> "+AllTrim(Str(nRegBD6))+""
   Endif
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Tratamento das guias nao pagas e nao cobradas							 |
   //| Pois se a guia nao tem valor de pagamento nem de cobranca ela de fato    |
   //| nao foi realizada														 |
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ tratamento da quantidade por semana ...                   				 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         ElseIf cUniPer == "6"
    	    dDataSe := PLSVERQTD->BD6_DATPRO
	        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	        //| soh vou pegar a quantidade de execucoes dentro da semana que ele estah   |
	        //| observe q pode entrar nesse if mesmo estando em semanas diferentes		 |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       		if (dData - dDataSe) <= 6
    	        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posicao do dia da semana no vetor de dias da semana...                   ³
				//| nAux1 := Dia da semana em que esta se solicitando o procedimento         |
				//| nAux2 := Dia da semana em que foi realizado um procedimento qualquer     |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		        nAux1 := aScan(aDias,{ |a| a == PLSDIASEM(dData)})
		        nAux2 := aScan(aDias,{ |a| a == PLSDIASEM(PLSVERQTD->BD6_DATPRO)})
           		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	         	//| ele encontra-se na mesma semana ?                                      	 |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testa se passou o limite...                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

Function PLSLGEXE()
Static lRet := NIL
If lRet == NIL
   lRet := (GetNewPar("MV_PLSXEXE","0")=="1")
EndIf
Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLLimpCCri ³ Autor ³ Daher			    ³ Data ³ 12.05.07 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Funcao generica para manipular aCodCri 					  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PlsLimOdo  ³ Autor ³ David			    ³ Data ³ 01.04.08 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Funcao generica para Apuração de Limite de Valores Odont.  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSABRANG³ Autor ³ Alexander/Daher       ³ Data ³ 06.12.07 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifica Abrangencia										  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Tratamento da abrangencia
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !Empty(cAreaAbr) .And. PLSPOSGLO(PLSINTPAD(),__aCdCri026[1],__aCdCri026[2],cLocalExec,"0",cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri026[1]} )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Verifica se a area esta aberta
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If Select("BF7") == 0
		DbSelectArea("BF7")
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifico se a dadrda foi informada										 |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ meu usuario indo ate outra operadora ate outra operadora 			                      ³
			//³ a pessoa pode cadastrar a regra tanto na operadora que ele foi qto na operadora do usuario³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return( { lRet,aCriticas } )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSLOCRDA³ Autor ³ Alexander		        ³ Data ³ 11.09.08 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Pegar os locais de atendimento da rda		  			  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSLOCRDA(cCodRda,cOpeSol,cCodLoc)
LOCAL aLocais := {}
DEFAULT cCodLoc	:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pegando os Locais de atendimentos da rda do solicitante				  	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BB8->( DbSetOrder(1) )//BB8_FILIAL + BB8_CODIGO + BB8_CODINT + BB8_CODLOC + BB8_LOCAL

If !empty(cCodLoc) .and. BB8->( MsSeek(xFilial("BB8")+cCodRda+cOpeSol+cCodLoc) )

	AaDd(aLocais,{BB8->BB8_CODLOC,BB8->BB8_LOCAL})

ElseIf BB8->( MsSeek(xFilial("BB8")+cCodRda) )

	While ! BB8->(Eof()) .And. BB8->(BB8_FILIAL+BB8_CODIGO) == xFilial("BB8")+cCodRda

		AaDd(aLocais,{BB8->BB8_CODLOC,BB8->BB8_LOCAL})

		BB8->(DbSkip())

	Enddo
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(aLocais)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSLOCESP³ Autor ³ Alexander			    ³ Data ³ 11.09.08 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifica Local e Especialidade da Rda (Profissional)		  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSLOCESP(	cOpeRda,cCodRda,cCdTbPd,cCodPro,aDadRDA,cTipo,aDadUsr,cLOCALExec,;
						cCodEsp,cCodLoc,lCheck,aLocais,dData,lAutorizado,aRet,aOldRet,;
						aRetMed,lFlag,cEspCri,lVldXML )
LOCAL nFor			:= 0
LOCAL nPos 		:= 0
LOCAL lRet			:= .F.
LOCAL I			:= 0
DEFAULT aRet		:= {}
DEFAULT lFlag   	:= .F.
DEFAULT aRetMed 	:= {}
DEFAULT aOldRet 	:= {}
DEFAULT cEspCri	:= ""
DEFAULT lVldXML	:= .F.


//Validacao na MDD
aRetMed := PLSAUTPMDD(cOpeRda,cCodRda,cCdTbPd,cCodPro,aDadRDA,cTipo,aDadUsr,cLOCALExec,cCodEsp,cCodLoc,lCheck,aLocais,dData,NIL,NIL,NIL,NIL,NIL,cEspCri,lVldXML)

If !aRetMed[1]
	If lAutorizado
		aRet := aClone(aRetMed)
	Else
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   		//³ Se o aRet estiver vazio, assume o retorno da PLSAUTPMDD					 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
 			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ja existem criticas vinda de outros niveis não posso apaga-las³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return( lRet )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSLOGEXE³ Autor ³ Alexander			    ³ Data ³ 11.09.08 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Log Exe													  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSLOGEXE(nTipo,cFilLog,lRegraExe,lTratRDA,lTratUsr,lChkExec,cCdTbPd,cCodPro,;
					cLOCALExec,cCodPRFExe,cCodOpeExe,cCodLocExe,cCodEspExe,cTrtExe,;
					cOpeRDA,cCodRDA,cCodLoc,cLOCAL,cCodEsp,cSubEsp)
DEFAULT lRegraExe 	:= .F.
DEFAULT lTratRDA 	:= .F.
DEFAULT lTratUsr 	:= .F.
DEFAULT lChkExec 	:= .F.
DEFAULT cCdTbPd     := ""
DEFAULT cCodPro		:= ""
DEFAULT cLOCALExec	:= ""
DEFAULT cCodPRFExe	:= ""
DEFAULT cCodOpeExe	:= ""
DEFAULT cCodLocExe	:= ""
DEFAULT cCodEspExe	:= ""
DEFAULT cTrtExe		:= ""
DEFAULT cOpeRDA		:= ""
DEFAULT cCodRDA		:= ""
DEFAULT cCodLoc		:= ""
DEFAULT cLOCAL	    := ""
DEFAULT cCodEsp		:= ""
DEFAULT cSubEsp		:= ""
If nTipo==1
	PlsLogFil("PLSTratExe - lRegraExe  ["+If(lRegraExe,STR0083,STR0084)+"]",cFilLog) //"Sim"###"Nao"
	PlsLogFil("PLSTratExe - lTratRDA   ["+If(lTratRDA,STR0083,STR0084)+"]",cFilLog) //"Sim"###"Nao"
	PlsLogFil("PLSTratExe - lTratUsr   ["+If(lTratUsr,STR0083,STR0084)+"]",cFilLog) //"Sim"###"Nao"
	PlsLogFil("PLSTratExe - lChkExec   ["+If(lChkExec,STR0083,STR0084)+"]",cFilLog) //"Sim"###"Nao"
	PlsLogFil("PLSTratExe - cCdTbPd    ["+cCdTbPd+"]",cFilLog)
	PlsLogFil("PLSTratExe - cCodPro    ["+cCodPro+"]",cFilLog)
	PlsLogFil("PLSTratExe - cLocalExec ["+cLOCALExec+"]",cFilLog)
	PlsLogFil("PLSTratExe - cCodPRFExe ["+cCodPRFExe+"]",cFilLog)
	PlsLogFil("PLSTratExe - cOpeExe    ["+cCodOpeExe+"]",cFilLog)
	PlsLogFil("PLSTratExe - cCodLocExe ["+cCodLocExe+"]",cFilLog)
	PlsLogFil("PLSTratExe - cCodEspExe ["+cCodEspExe+"]",cFilLog)
Else
	PlsLogFil("PLSTratExe - cTrtExe    ["+cTrtExe+"]",cFilLog)
	PlsLogFil("PLSTratExe - cOpeRDA    ["+cOpeRDA+"]",cFilLog)
	PlsLogFil("PLSTratExe - cCodRDA    ["+cCodRDA+"]",cFilLog)
	PlsLogFil("PLSTratExe - cCodLoc    ["+cCodLoc+"]",cFilLog)
	PlsLogFil("PLSTratExe - cLOCAL     ["+cLOCAL+"]",cFilLog)
	PlsLogFil("PLSTratExe - cCodEsp    ["+cCodEsp+"]",cFilLog)
	PlsLogFil("PLSTratExe - cSubEsp    ["+cSubEsp+"]",cFilLog)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return( lRet )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLRELIBI ³ Autor ³ Alexander			    ³ Data ³ 10.10.09 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Veririfica se veio de uma liberacao e retira no sql		  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLRELIBI(nRegBD6)
LOCAL cSQL 		 := ""
LOCAL cChvBE2Aux := ""
LOCAL nRecBD6 := BD6->( Recno() )
LOCAL nRecBEA := BEA->( Recno() )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se veio de uma liberacao exclui o item da liberacao						 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(cSQL)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLVLDRESHO ³ Autor ³ Alexander Santos     ³ Data ³ 17.07.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacoes do Resumo											 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLVLDRESHO(cNumPeg,cLocalExec,cTipoGrv,dDtAlta,cTipFat,lHonor,cMatric,cOrigem,;
					cLibEsp,cAuditoria,cNumImp,dDatPro,aItens,aMatBd6,aEventosAut,aEventosNeg,;
					aCriticas,aDadIte,PLSFLOGX,lDetalhe,cCodRda)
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
LOCAL cCodEsp		:= ""
LOCAL cCodLoc		:= ""
LOCAL cOpeMov 		:= PlsIntPad()
DEFAULT cLibEsp		:= "0"
DEFAULT cAuditoria	:= "0"
DEFAULT cNumImp		:= ""
DEFAULT PLSFLOGX 	:= ""
DEFAULT dDatPro		:= CToD("")
DEFAULT aEventosAut := {}
DEFAULT aEventosNeg := {}
DEFAULT aCriticas   := {}
DEFAULT aDadIte		:= {}
DEFAULT aMatBd6		:= {}
DEFAULT lDetalhe	:= .T.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ aItens																	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nFor2 := 1 To Len(aItens)
		cSeqMov := PLSRETDAD(aItens[nFor2],"SEQMOV")
		cCodPad := PLSRETDAD(aItens[nFor2],"CODPAD")
		cCodPro := PLSRETDAD(aItens[nFor2],"CODPRO")
		aTpPIte	:= PLSRETDAD(aItens[nFor2],"ATPPAR",{})
		cDente 	:= PLSRETDAD(aItens[nFor2],"DENTE","")
		cFace  	:= PLSRETDAD(aItens[nFor2],"FACE","")
		cTissVer	:= PLSTISSVER()//PLSRETDAD(aItens[nFor2],"TISSVER","")

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se tem equipe no item do resumo											 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lEquipe := Len(aTpPIte)>0
		If lEquipe

			aVetTab := PLSRETTAB(cCodPad,cCodPro,dDatPro,cOpeMov,cCodRDA,cCodEsp,NIL,;
   								 cCodLoc,dDatPro,NIL,NIL,NIL,nil,"2",NIL,NIL,NIL,NIL,NIL,nil,nil,NIL,NIL)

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
						//exit
					Endif
				Else
					lPart := .T.
				Endif
				If !lPart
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return( {lRet,nPos,cSeqMov} )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLSCALCPER| Autor ³ Microsiga			    ³ Data ³ 26.03.10 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Faz o calculo da periodicidade de acordo com os parametros ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso a chamada vier do PLSA300 e a hora selecionada for menor	que a 	³
		//³ ultima hora que houve um agendamento medico, validaremos a hora no 		³
		//³ sentido inverso.																			³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso a chamada vier do PLSA300 e a diferenca for negativa, corresponde	³
			//³ que houve um agendamento médico posterior a data que está sendo trata_	³
			//³ da. Logo a validação fica invertida para tras.									³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tratamento caso a data para execucao do proximo procedimento (periodicidade) seja no Mes 12 e Ano |
		//| diferente do ano da data base. Isso impedira o retorno de data invalida gerada pelo calculo acima |															   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso a chamada vier do PLSA300 e a data selecionada for menor	que a 	³
		//³ ultima data que houve um agendamento medico, validaremos o Mes no 		³
		//³ sentido inverso.																			³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso a chamada vier do PLSA300 e a data selecionada for menor	que a 	³
		//³ ultima data que houve um agendamento medico, validaremos o Ano no 		³
		//³ sentido inverso.																			³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSCarDias³ Autor ³ Tulio Cesar          ³ Data ³ 07.07.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Calcula os dias de acordo com carencia e unidade...        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSCalcDia(nQuanti,cUnid,cTipo)
LOCAL nDias := 0
DEFAULT cTipo := '1'

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testa unidade...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Return...                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Return(nDias)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSVLDPRI  ³ Autor ³ Geraldo Felix Jr.	³ Data ³ 24/11/10 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Valida procedimentos pre-requisitados...                   ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ 16.05.02 ³ xxxx ³ Tulio Cesar ³ Versao 7.10                           ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for usuario de intercambio nao faz nada								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aDadUsr)>1 .And. Len(aDadUsr)>=45 .And. aDadUsr[45] != PlsIntPaD()
	Return(aRet)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se o Registro ja foi auditado, nao verifica novamente...
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nRegBD6 > 0
	If BD6->(FieldPos("BD6_AUDITA")) > 0
	   If !Empty(cNumeroGuia) .and. BD6->BD6_AUDITA == "1"
    	  Return(aRet)
	   Endif
	Endif
Endif

// Especificos odontologico.
If !lFlag .and. PLSALIASEXI("B05") .and. PLSALIASEXI("B0N") .and. aDadUsr[1]
	cCdTbPd   := cCodPad
	cCodPro   := cCodProc
	lFlag     := .F.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Incompatibilidade no nivel de procedimento								³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BR8->(DbSetOrder(1))
	If BR8->(FieldPos("BR8_ODONTO")) > 0 .and. BR8->(MsSeek(xFilial("BR8")+cCdTbPd+cCodPro))  .and. BR8->BR8_ODONTO == '1'

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seleciona os pre-requisitos do procedimento atual.
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Eval(bRest)
Return(aRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSVLDLUS  ³ Autor ³ Geraldo Felix Jr.	³ Data ³ 24/11/10 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Valida procedimentos quantidade de us                      ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ 16.05.02 ³ xxxx ³ Tulio Cesar ³ Versao 7.10                           ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for usuario de intercambio nao faz nada								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seleciona os pre-requisitos do procedimento atual.
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cCodInt := Subs(aDadUsr[2],atCodOpe[1],atCodOpe[2])

		cSQL := "SELECT BD7_REFTDE "

		If cVldMatVid == "2"	// Utiliza matricua da vida.
			cSql += "FROM "+RetSqlName("BD7")+","+RetSqlName("BD6")+","+RetSqlName("BA1")+" WHERE "
		Else
			cSql += "FROM "+RetSqlName("BD7")+","+RetSqlName("BD6")+" WHERE "
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o final da query, identico a qualquer cTipoCon                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Seleciona os pre-requisitos do procedimento atual.
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cCodInt := Subs(aDadUsr[2],atCodOpe[1],atCodOpe[2])

			cSQL := "SELECT BD7_REFTDE "
			cSql += "FROM "+RetSqlName("BD7")+","+RetSqlName("BD6")+" WHERE "

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta o final da query, identico a qualquer cTipoCon                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Eval(bRest)
Return(aRet)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSDUPGUI ºAutor  ³Microsiga           º Data ³  16/12/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para verificar a existencia de guias duplicadas.    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PLSDUPGUI(cCdTbPd,cCodPro,aDadUsr,nRegBD6,aDadRDA,cOpeUsr,aRet,dData,cCodEsp,lContab,cNrLbor,lLibera)
Local cCodEmp 	:= SubStr(aDadUsr[2],5,4)
Local cMatric 	:= SubStr(aDadUsr[2],9,6)
Local cTipReg 	:= SubStr(aDadUsr[2],15,2)
Local cCodRda 	:= aDadRda[2]
Local cCodLoc 	:= aDadRda[12]
Local aTipBD7  := {}
Local i			:=0
Default lContab 	:= .F.
DeFault cNrLbor 	:= " "
Default lLibera	:= .F.

If ( PLSPOSGLO(PLSINTPAD(),__aCdCri183[1],__aCdCri183[2],'2',"0") .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri183[1]} ))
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
	
	if GetNewPar("MV_PLPRDPG",.T.)
		cSQL += " BD6_CODRDA = '"+cCodRda+"'	 	AND "
		cSQL += " BD6_CODLOC = '"+cCodLoc+"' 		AND "
		cSQL += " BD6_CODESP = '"+cCodEsp+"' 		AND "
	endif
	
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


	//Tratamento para verificar os itens digitados na iternação se tem no o Reembolso se ja foi pago anteriormente
	// Se faz necessario refazer a query devido a RDA e especialidade sao genericos no protocolo de reeembolso


	If nRegBD6 >= 0 .and. (IsInCallStack("Plsa092") .or. IsInCallStack("Plsa498"))


		If Select("PLSBD6") > 0
			PLSBD6->(dbCloseArea())
		Endif

		aTipBD7:={}

		cSQL := " SELECT COUNT( R_E_C_N_O_)  AS QTD,BD6_FILIAL, BD6_CODOPE, BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG,  "
		cSQL += " BD6_DATPRO, BD6_CODPAD, BD6_CODPRO, BD6_CODESP, BD6_CODRDA, BD6_CODLOC, BD6_LOCAL, "
		cSQL += " BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_FASE, R_E_C_N_O_ As nRec, COUNT(*) AS QTD "
		cSQL += " FROM "+RetSqlName("BD6")
		cSQL += " WHERE "
		cSQL += " BD6_FILIAL = '"+xFilial("BD6")					+"'		AND "
		cSQL += " BD6_OPEUSR = '"+cOpeUsr							+"'   	AND "
		cSQL += " BD6_CODEMP = '"+cCodEmp							+"' 	AND "
		cSQL += " BD6_MATRIC = '"+cMatric							+"'	 	AND "
		cSQL += " BD6_TIPREG = '"+cTipReg							+"'		AND "
		cSQL += " BD6_DATPRO = '"+DTOS(dData)						+"' 	AND "
		cSQL += " BD6_CODPAD = '"+cCdTbPd							+"' 	AND "
		cSQL += " BD6_CODPRO = '"+cCodPro							+"' 	AND "
		cSQL += " BD6_CODLOC = '"+cCodLoc							+"' 	AND "
		cSQL += " BD6_NRLBOR = '"+cNrLbor							+"'   	AND "
		cSQL += "( ( BD6_SITUAC = '1' ) OR ( BD6_SITUAC = '3' AND BD6_LIBERA = '1') )  AND  "
		cSQL += " BD6_FASE <> '1'	AND "

		If nRegBD6 > 0
			cSQL += " R_E_C_N_O_ <> "+cValToChar(nRegBD6)+" 		AND "
		Endif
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
	       			AaDd(aCodCri,{__aCdCri183[1],PLSBCTDESC(),PLSBD6->(BD6_CODOPE),BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro})
	       		Endif
			Endif
			If Len(aCodCri)> 0
				// Alias e caminho da critica.
				PLSCOMPCRI(aCodCri,"BD6")
				aRet := Eval(__bRetErr,"BD6",PLSBD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)+cCdTbPd+cCodPro,aCodCri)
			Endif
		EndIf
	Endif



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


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSSITADV  ³ Autor ³ Totvs					³ Data ³ 28/12/10 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Valida Situaçao Adversa BD6_CODPRO...	                  		³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tratar Situacao Adversa x Regra no Contas Medicas		  				 			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BD6->(DbGoto(nRecnoBd6))

	cCodOpeRDA := BD6->BD6_OPERDA
	cCodRda    := BD6->BD6_CODRDA
	cCodPRFSol := BD6->BD6_REGSOL
	cCodPRFExe := BD6->BD6_REGEXE
	cChavLib   := BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ PLSA268A - Retorna array com Sit. Adversa / Criticas caso exista.		 			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCriticas := PLSA268A(cCdTbPd,cCodPro,cCodOpeRDA,cCodRda,cCodPRFSol,cCodPRFExe,cChavLib)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Descricao do Array aCriticas                                             ³
	//³--------------------------------------------------------------------------³
	//³ aCriticas[n][01] - CODIGO DA CRITICA [B51->B51_PROPRI+B51->B51_CODCRI]   ³
	//³ aCriticas[n][02] - DESCRICAO DA CRITICA 							     ³
	//³ aCriticas[n][03] - TIPO DA ACAO [ALERTA \ GLOSA \ REVERSAO]              ³
	//³ aCriticas[n][04] - CODIGO DA SITUACAO ADVERSA 							 ³
	//³ aCriticas[n][05] - DESCRICAO DA SITUACAO ADVERSA 						 ³
	//³ aCriticas[n][06] - OBSERVACAO 01										 ³
	//³ aCriticas[n][07] - OBSERVACAO 02									     ³
	//³ aCriticas[n][08] - OBSERVACAO 03 										 ³
	//³ aCriticas[n][09] - OBSERVACAO 04 									     ³
	//³ aCriticas[n][10] - OBSERVACAO 05 										 ³
	//³ aCriticas[n][11] - OBSERVACAO 06 										 ³
	//³ aCriticas[n][12] - OBSERVACAO 07 										 ³
	//³ aCriticas[n][13] - OBSERVACAO 08 										 ³
	//³ aCriticas[n][14] - OBSERVACAO 09 									     ³
	//³ aCriticas[n][15] - OBSERVACAO 10 									     ³
	//³ aCriticas[n][16] - OBSERVACAO 11 									     ³
	//³ aCriticas[n][17] - OBSERVACAO 12 									     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Trata Somente Situacao Adversa e nao Glosa -TIPO DA ACAO [ALERTA]
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If Len(aCriticas) > 0
		For nX:= 1 to Len(aCriticas)
			If aCriticas[nX][3] == "1"
				AaDd(aSituac,{aCriticas[nX][4],aCriticas[nX][5]})
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				//³ Observacoes da situacao adversa
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				For nI:= 6 to 17
					If !Empty(aCriticas[nX][nI])
						AaDd(aSituac,{"",aCriticas[nX][nI]})
					EndIf
				Next nI
			EndIf
		Next nX
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Exibe
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If Len(aSituac) > 0
	   		PLSCRIGEN(aSituac,{ {STR0020,"@C",30} , {STR0021,"@C",50 } },STR0022) //"Codigo"###"Descricao"###"Situacoes Adversas"
	   	Endif
	EndIf
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSREGSIT  ³ Autor ³ Totvs				³ Data ³ 28/12/10 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Regra da Situacao Adversa				                  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ PLSA268A - Retorna array com Sit. Adversa / Criticas caso exista.
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aCriticas:= PLSA268A(cCdTbPd,cCodPro,cCodOpeRDA,cCodRda,cCodPRFSol,cCodPRFExe,cChavLib)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ 1 - Judicial | 2 - Administrativo | 3 - Tecnico     <- Ordem de prioridade
//³ Caso os niveis sejam iguais, tem prioridade o que foi cadastrado primeiro
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Descricao do Array aCriticas                                             ³
//³--------------------------------------------------------------------------³
//³ aCriticas[n][01] - CODIGO DA CRITICA [B51->B51_PROPRI+B51->B51_CODCRI]   ³
//³ aCriticas[n][02] - DESCRICAO DA CRITICA 							     ³
//³ aCriticas[n][03] - TIPO DA ACAO [ALERTA \ GLOSA \ REVERSAO]              ³
//³ aCriticas[n][04] - CODIGO DA SITUACAO ADVERSA 							 ³
//³ aCriticas[n][05] - DESCRICAO DA SITUACAO ADVERSA 						 ³
//³ aCriticas[n][06] - OBSERVACAO 01										 ³
//³ aCriticas[n][07] - OBSERVACAO 02									     ³
//³ aCriticas[n][08] - OBSERVACAO 03 										 ³
//³ aCriticas[n][09] - OBSERVACAO 04 									     ³
//³ aCriticas[n][10] - OBSERVACAO 05 										 ³
//³ aCriticas[n][11] - OBSERVACAO 06 										 ³
//³ aCriticas[n][12] - OBSERVACAO 07 										 ³
//³ aCriticas[n][13] - OBSERVACAO 08 										 ³
//³ aCriticas[n][14] - OBSERVACAO 09 									     ³
//³ aCriticas[n][15] - OBSERVACAO 10 									     ³
//³ aCriticas[n][16] - OBSERVACAO 11 									     ³
//³ aCriticas[n][17] - OBSERVACAO 12 									     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aCriticas)
	For nX:= 1 to Len(aCriticas)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ diferente Alerta
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If aCriticas[nX][3] <> "1"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				//³ Verifica se e Glosa e se a critica ainda nao foi incluida
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			    If aCriticas[nX][3] == "2"

			    	cPriori := aCriticas[nX][18]

			    	If Len(aRet) > 0
			    		nPosX := Ascan(aRet,{|x| x[1] == aCriticas[nX][1]})
			        Endif

			        If nPosX == 0 .And. PLSPOSGLO(PLSINTPAD(),aCriticas[nX][1],aCriticas[nX][2])
						AaDd(aRet,{aCriticas[nX][1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,cCdTbPd,cCodPro} )
					   	AaDd(aRet,{"",aCriticas[nX][5],aCriticas[nX][4]+" ","","",cCdTbPd,cCodPro} )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
						//³ Observacoes da situacao adversa
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
						For nJ:= 6 to 17
							If !Empty(aCriticas[nX][nJ])
								AaDd(aRet,{"",aCriticas[nX][nJ],"","","",cCdTbPd,cCodPro})
							EndIf
						Next nJ
					EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				//³ 3 - Reversao
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			    Else

			    	If aCriticas[nX][18] > cPriori
			    		Loop
			    	EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
					//³ Se nao tiver glosa amarrada, reverto todas as Glosas
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			    	If Empty(aCriticas[nX][1])
			        	aRet :={}
			        Else
			        	If Len(aRet) > 0
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
							//³ Verifico se encontro a Glosa, se encontrar retiro ela
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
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
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Observacoes da situacao adversa
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			For nI:= 6 to 17
				If !Empty(aCriticas[nX][nI])
					AaDd(aSituac,{"",aCriticas[nX][nI]})
				EndIf
			Next nI
		Endif
	Next nX
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Caso tenha situacao Adversa - Exibir
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If ! lRpc .And. Len(aSituac) > 0
  		PLSCRIGEN(aSituac,{ {STR0020,"@C",30} , {STR0021,"@C",50 } },STR0022) //"Codigo"###"Descricao"###"Situacoes Adversas"
   	Endif
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( { (Len(aRet) == 0) , aRet} )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLSCHKGPA  ³ Autor ³ Totvs			     ³ Data ³ 20/01/11 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Tratamento do campo 45a				 	            	   ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSCHKGPA(cCodOpe,cCodTab,cCodPad,cCodPro,cGrauPa,cTisVer,cDatAnalise)
LOCAL aArea 			 := GetArea()
LOCAL lRet    			 := .F.
LOCAL cNoSeApli 		 := GetNewPar("MV_PLSNAPL","O")
LOCAL dDatAnalise		 := ctod('')
LOCAL cSlvGra 			 := ''
DEFAULT cTisVer 		 := PlsTissVer()
DEFAULT cDatAnalise	 := ''

If !Empty(cDatAnalise)
	dDatAnalise := PLSAJUDAT(cDatAnalise)
Endif

cCodPro := padr(cCodPro,TamSx3("BD4_CODPRO")[1])
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Posiciona no BD4
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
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
     cSql += " AND (BWT_CODPAR = '"+cGrauPa+"' OR BWT_CODEDI = '"+cGrauPa+"')"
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
RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLSVLDGPA  ³ Autor ³ Microsiga		     ³ Data ³ 12/05/11 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Valida Grau Participacao				 	            	   ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSVLDGPA(cAliasCab,cCodPad,cCodPro,cGrauPa)
LOCAL aArea		:= GetArea()
LOCAL lRet		:= .F.
LOCAL cAlias    := ""
LOCAL cNumLib   := ""
LOCAL cChaveBD7 := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Rotina que esta chamando
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Monta chave conforme alias
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If cAlias == "BE4"
 	BE4->( DbsetOrder(2) ) //BE4_FILIAL + BE4_CODOPE + BE4_ANOINT + BE4_MESINT + BE4_NUMINT
	cChaveDin	:= cAlias+"_OPEPEG+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMERO+"+cAlias+"_ORIMOV"
ElseIf cAlias == "BEA"
	BEA->( DbsetOrder(1) )//BEA_FILIAL + BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT + DTOS(BEA_DATPRO) + BEA_HORPRO
	cChaveDin	:= cAlias+"_OPEPEG+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMGUI+"+cAlias+"_ORIMOV"
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Verifica se ainda existe saldo
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !Empty(cNumLib)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Posiciona na liberacao
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If (cAlias)->( MsSeek( xFilial(cAlias)+cNumLib ) )

		cChaveBD7 := (cAlias)->&(cChaveDin)+cCodPad+cCodPro
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Posiciona no bd7 saldo x grau
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLSVLDAPG  ³ Autor ³ Microsiga		     ³ Data ³ 10/08/11 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Valida se o valor apresentado e maior que o calculado   	   ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSVLDAPG( cAliasCab,cMes,cAno,cCodInt,cCodRda,cCodEsp,cCodLoc,cCodPad,cCodPro,nQtd,dData,cHora,;
					aDadRda,aDadUsr,cPadInt,cRegAte,cPadCon,aRdas,cRegInt,cFinAte)
LOCAL aArea     := GetArea()
LOCAL nJ		:= 1
LOCAL lRet		:= .F.
LOCAL lCirurgico:= .F.
LOCAL cAliasIte := Iif( cAliasCab == 'BE1' , 'BE2' , 'BEJ' )
LOCAL cTipGui   := Iif( cAliasCab == 'BE1' , '02' , '03' )
LOCAL nVlrApr	:= 0
LOCAL nPerVia	:= 0
LOCAL cRegPag	:= ''
LOCAL cRegCob	:= ''
LOCAL cNivel	:= ''
LOCAL aPacote 	:= {0,0,{},""}
LOCAL aRetB43 	:= {}
LOCAL aValor	:= {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Valida se esta em memoria pois o F12 (consulta) nao tem este campo em memoria
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If Type("M->"+cAliasIte+"_VLRAPR") == 'U'
	Return( { lRet,cNivel } )
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Pega os valores da memoria
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
nVlrApr	:= M->&(cAliasIte+"_VLRAPR")
nPerVia	:= M->&(cAliasIte+"_PERVIA")
cRegPag	:= M->&(cAliasIte+"_REGPAG")
cRegCob	:= M->&(cAliasIte+"_REGCOB")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Se tem valor apresentado
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If nVlrApr > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Verifica se eh um procedimento cirurgico...
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	BR8->( DbSetOrder(1) )
	If BR8->(MsSeek(xFilial("BR8")+cCodPad+cCodPro))

		lCirurgico := If(BR8->BR8_TIPEVE$"2,3",.T.,.F.)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Monta pacote
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	   	If PLSALIASEXI("B43")
			aRetB43 := PlRetPac(aDadRda[14],cCodRda,cCodPad,cCodPro,nil,dData)

			For nJ:=1 To Len(aRetB43)
				AaDd( aPacote[3],{aRetB43[nJ][1],aRetB43[nJ][2],aRetB43[nJ][5],aRetB43[nJ][4],aRetB43[nJ][6],aRetB43[nJ][9]})
				aPacote[1] += aRetB43[nJ][4]
	        	aPacote[2] += aRetB43[nJ][5]
				aPacote[4] := aRetB43[nJ][10]
			Next
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula o valor do procedimento										     |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aValor := PLSCALCEVE(cCodPad,cCodPro,cMes,cAno,cCodInt,cCodRda,cCodEsp,aDadRda[21],cCodLoc,nQtd,;
						 dData,aDadUsr[48],cPadInt,cRegAte,nVlrApr,aDadUsr,cPadCon,;
						 {},Nil,Nil,Nil,Nil,cHora,{},Nil,Nil,Nil,;
						 {},Nil,dData,cHora,{},cTipGui,.F.,nVlrApr,{},Nil,;
						 lCirurgico,nPerVia,cRegPag,cRegCob,nQtd,nVlrApr,aPacote,,,,,cRegInt,cFinAte)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Se contratado maior que apresentado critica
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If aValor[2] > 0 .And. nVlrApr > aValor[2]
		lRet 	:= .T.
		cNivel 	:= aValor[4]
	EndIf

EndIf

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return( { lRet,cNivel } )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSBLOITE  ³ Autor ³ Alexander Santos     ³ Data ³ 26.05.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Bloqueio do bd7 e bd6										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSBLOITE(cChave,cCodCri,cDesCri,aMat)
LOCAL nI:=0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Bloqueiando do bd7 e bd6												 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if FindFunction("PLBLD6D7")
	For nI:=1 To Len(aMat)
		If Empty(aMat[nI,1])
			BD6->( DbGoTo( aMat[nI,8] ) )
			PLBLD6D7(cChave+aMat[nI,2],cCodCri,cDesCri)
		EndIf
	Next
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSBIND  ³ Autor ³ 				     ³ Data ³ 28.03.2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca a ordem do indice										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsEntrePeriºAutor  ³Microsiga         º Data ³  08/05/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para calulo do periodo entre horas e datas          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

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




//[1] dias
//[2] hora
//[3] segundos
//[4] formato hora
//[5] data calulada futuro
//[6] hora calculada futuro
//[7] Qtd Dias Fim
//[8] Qtd minutos Fim

Return({nDiasRet,nHoraret,nMinutos,StrZero(nHoraret,2)+":"+StrZero(nMinutos,2),dDtFinal,nHrFinal,nDiasFut,nHoraFut} )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSUnHM	  ºAutor  ³Microsiga         º Data ³  08/05/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ unidades que fazem referencia a honorario medicos          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSUnHM()
LOCAL cUnidades := "HM,HMR,PPM,RCC,CIR,PA,PAP,PAR,AUX,AUR,DOP,CRR,INC"

If Existblock("PLXAUHM")
	cUnidades := Execblock("PLXAUHM",.F.,.F.,{cUnidades})
Endif

return cUnidades
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ CProcInc ºAutor  ³Microsiga           º Data ³  07/02/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Funcao para calcular os periodos de procediimentos        º±±
±±º          ³  incompativeis.                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³  SEGMENTO SAUDE                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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
@author PLS Team
@since 22/11/2013
@param cCodPro, characters, Codigo do procedimento
@param cCdTbPd, characters, Codigo da tabela
@param cChavLib, characters, Chave da liberacao
/*/
function PLSLibAud(cCodPro,cCdTbPd,cChavLib)
local lRet		:= .F.
local aAreaBEA	:= BEA->(GetArea())
local aAreaBE4	:= BE4->(GetArea())
local aAreaBD6	:= BD6->(GetArea())
local cKeyIte	:= ""
local cSeekBD6	:= ""
local cSenhaRef	:= Iif(Type("BD5->BD5_SENHA") <> "U", BD5->BD5_SENHA, "")

default cCodPro	:= ""
default cCdTbPd	:= ""
default cChavLib:= ""

//Seta a chave de busca
BEA->(DbSetOrder(1)) //BEA_FILIAL+BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT+DTOS(BEA_DATPRO)+BEA_HORPRO
BD6->(DbSetOrder(1)) //BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO
BE4->(DbSetOrder(2)) //BE4_FILIAL+BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT

//Procura primeiro na BE4 e depois na BEA
If !Empty(cChavLib) .And. BE4->(DBSeek(xFilial("BE4") + cChavLib))
	cSeekBD6	:= BE4->(BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_NUMERO)
ElseIf !Empty(cChavLib) .And. BEA->(DBSeek(xFilial("BEA") + cChavLib))
	cSeekBD6	:= BEA->(BEA_OPEMOV + BEA_CODLDP + BEA_CODPEG + BEA_NUMGUI)
Endif

// Caso nao achar e o Tratamento para Operadoras que não utilizam Liberação e sim a autorização estiver ativado
If Empty(cSeekBD6) .And. GetNewPar("MV_PLTRAUT",.F.) 
	BEA->(DbSetOrder(14)) //BEA_FILIAL+BEA_SENHA
	If !Empty(cSenhaRef) .And. BEA->(DBSeek(xFilial("BEA") + cSenhaRef))
		cSeekBD6	:= BEA->(BEA_OPEMOV + BEA_CODLDP + BEA_CODPEG + BEA_NUMGUI)
	EndIf
EndIf

If !Empty(cSeekBD6) .And. BD6->(DBSeek(xFilial("BD6") + cSeekBD6))
	cKeyIte := BD6->(BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO)
	//Verifica qual o BD6 corresponde ao procedimento analisado
	While !BD6->(Eof()) .And. BD6->(BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO) == cKeyIte
		If AllTrim(BD6->BD6_CODPAD) == AllTrim(cCdTbPd) .And. Alltrim(BD6->BD6_CODPRO) == Alltrim(cCodPro)
			//Campo BD6_AUDITA identifica se a guia ja foi auditada (somente verifica se ja foi submetida à auditoria, nao representa o parecer)
			lRet := BD6->BD6_AUDITA == "1"
			exit
		EndIf
		BD6->(DbSkip())
	EndDo
EndIf

RestArea(aAreaBEA)
RestArea(aAreaBE4)
RestArea(aAreaBD6)

return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AjusDiaPer º Autor ³ Microsiga         º Data ³  11/03/13  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Ajusta dia correto para exibir no log da periodicidade    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³  PLSXAUT                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjusDiaPer(cDia,cMes,cAno)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento para meses com 30 dias e o dia disponivel cai no dia 31		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cDia == "31" .And. cMes $ "04/06/09/11"
	cDia := "01"
	cMes := Strzero(Val(cMes) + 1,2)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento para fevereiro valida se e ano bissexto para liberar o dia 29 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cMes == "02"
   	If (cDia == "29" .And. Val(cAno) % 4 <> 0) .Or. (cDia >= "30")
   		cDia := "01"
	    cMes := "03"
   	EndIf
Endif

cRet := cDia+"/"+cMes+"/"+cAno

Return(cRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLLibPTLi6º Autor ³ Microsiga          º Data ³  10/01/14  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Funcao para verificar autorizacao de procedimentos        º±±
±±º          ³  solicitados pelo PTU Online com valor inferior a 6        º±±
±±º          ³  consultas eletivas                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³  PLSTRTPTU_SCS2                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Niveis que serao verificados e suas ordens de prioridade para PTU        ³
//³ 1o.  - BFG - Cobertura Usuario                                           ³
//³ 2o.  - BFE - Grupo Cobertura Usuario                                     ³
//³ 3o.  - BFD - Cobertura Familia                                    		 ³
//³ 4o.  - BFC - Grupo Cobertura Familia                                     ³
//³ 5o.  - BT8 - Cobertura Grupo/Empresa                               		 ³
//³ 6o.  - BT7 - Grupo Cobertura Grupo/Empresa                               ³
//³ 7o.  - BB2 - Cobertura do Produto                               		 ³
//³ 8o.  - BRV - Grupo Cobertura Produto                                     ³
//³ 9o.  - BR8 - Tabela Padrao                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ BFG - Cobertura Usuario...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aDadUsr[29] == "1"
    aRetFun := PLLibPTGen(aDadUsr,aVldGen,dData,cHora,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,cCID,cLOCALExec,cCodEsp,cOpeRda,aDadRda,;
					cOpeSol,cCodPRFSol,lTratRda,nQtd,cRdaEDI,cFaces,cDente,aQtdBrow,cChavGui,cSequen,aFaces,;
					"BFG",cCodInt+cCodEmp+cMatric+cTipoReg+cCdTbPd,cTpLocExec,cCodInt,cChavLib)

    If aRetFun[1]
    	Return(aRetFun[2])
    Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ BFE - Grupo Cobertura Usuario...                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aDadUsr[30] == "1"

	aRetFun := 	PLVLDGRPTU("BFE",cCodInt+cCodEmp+cMatric+cTipoReg,cSexo,cCodInt,dData,cHora,;
	                           dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,cLOCALExec,aDadRda,;
	                           cOpeSol,cCodPRFSol,lTratRda,cCodPla,cVersao,;
	                           cTpLocExec,cFaces,cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cRDAEdi,cSequen,cCodEsp,cOpeRda,cCodInt,cChavLib)

	If aRetFun[1]
		Return(aRetFun[2])
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ BFD - Cobertura Familia...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aDadUsr[32] == "1"
	aRetFun := PLLibPTGen(aDadUsr,aVldGen,dData,cHora,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,cCID,cLOCALExec,cCodEsp,cOpeRda,aDadRda,;
					cOpeSol,cCodPRFSol,lTratRda,nQtd,cRdaEDI,cFaces,cDente,aQtdBrow,cChavGui,cSequen,aFaces,;
					"BFD",cCodInt+cCodEmp+cMatric+cCdTbPd,cTpLocExec,cCodInt,cChavLib)

	If aRetFun[1]
    	Return(aRetFun[2])
    Endif
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ BFC - Grupo Cobertura Familia...                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aDadUsr[33] == "1"
  aRetFun := PLVLDGRPTU("BFC",cCodInt+cCodEmp+cMatric,cSexo,cCodInt,dData,cHora,;
	                           dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,cLOCALExec,aDadRda,;
	                           cOpeSol,cCodPRFSol,lTratRda,cCodPla,cVersao,;
	                           cTpLocExec,cFaces,cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cRDAEdi,cSequen,cCodEsp,cOpeRda,cCodInt,cChavLib)

	If aRetFun[1]
    	Return(aRetFun[2])
    Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ BT8 - Cobertura Subcontrato x Produto                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  cTipCEmp == "2"
    If aDadUsr[50] == "1"
		aRetFun := PLLibPTGen(aDadUsr,aVldGen,dData,cHora,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,cCID,cLOCALExec,cCodEsp,cOpeRda,aDadRda,;
					cOpeSol,cCodPRFSol,lTratRda,nQtd,cRdaEDI,cFaces,cDente,aQtdBrow,cChavGui,cSequen,aFaces,;
					"BT8",cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPla+cVersao+cCdTbPd,cTpLocExec,cCodInt,cChavLib)

	 	If aRetFun[1]
       		Return(aRetFun[2])
    	Endif
    Endif
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ BT7 - Grupo Cobertura Subcontrato x Produto                              ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ BB2 - Cobertura Produto...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCobProd

   aRetFun := PLLibPTGen(aDadUsr,aVldGen,dData,cHora,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,cCID,cLOCALExec,cCodEsp,cOpeRda,aDadRda,;
					cOpeSol,cCodPRFSol,lTratRda,nQtd,cRdaEDI,cFaces,cDente,aQtdBrow,cChavGui,cSequen,aFaces,;
					"BB2",cCodInt+cCodPla+cVersao+cCdTbPd,cTpLocExec,cCodInt,cChavLib)

   	If aRetFun[1]
   		Return(aRetFun[2])
   	Endif
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ BRV - Grupo Cobertura Produto...                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCobGCP
   aRetFun := PLVLDGRPTU("BRV",cCodInt+cCodPla+cVersao,cSexo,cCodInt,dData,cHora,; //PLSVLDGRU
	                            dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,cLOCALExec,aDadRda,;
	                            cOpeSol,cCodPRFSol,lTratRda,cCodPla,cVersao,;
	                            cTpLocExec,cFaces,cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cRDAEdi,cSequen,cCodEsp,cOpeRda,cCodInt,cChavLib)

	If aRetFun[1]
   		Return(aRetFun[2])
   	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ BR8 - Tabela padrao                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRetFun := PLLibPTGen(aDadUsr,aVldGen,dData,cHora,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,cCID,cLOCALExec,cCodEsp,cOpeRda,aDadRda,;
					cOpeSol,cCodPRFSol,lTratRda,nQtd,cRdaEDI,cFaces,cDente,aQtdBrow,cChavGui,cSequen,aFaces,;
					"BR8",cCdTbPd,cTpLocExec,cCodInt,cChavLib)

If aRetFun[1]
	Return(aRetFun[2])
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso nao autorize retorna o erro de nao autorizado padrao...             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Eval(bAddCriPad)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alias e caminho da critica.                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PLSCOMPCRI(aCodCri,"BR8")

Return(Eval(__bRetErr,"BR8",BR8->(BR8_CODPAD+BR8_CODPSA)))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLLibPTGen º Autor ³ Microsiga         º Data ³  12/01/14  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Funcao para verificar autorizacao de procedimentos        º±±
±±º          ³  solicitados pelo PTU Online com valor inferior a 6        º±±
±±º          ³  consultas eletivas - Realiza validacoes genericas         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³  PLSTRTPTU_SCS2                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLLibPTGen(aDadUsr,aVldGen,dData,cHora,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,cCID,cLOCALExec,cCodEsp,cOpeRda,aDadRda,;
					cOpeSol,cCodPRFSol,lTratRda,nQtd,cRdaEDI,cFaces,cDente,aQtdBrow,cChavGui,cSequen,aFaces,cAlias,cChaveAux,cTpLocExec,cCodInt,cChavLib)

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
LOCAL cCodRda 	   := IiF(lTratRDA,( IiF(Len(aDadRda)>=2,aDadRda[2],"" ) ),"")
LOCAL dDatCar      := aDadUsr[28]
LOCAL cCodPla 	   := Iif(Len(aDadUsr)>=11,aDadUsr[11],"")
LOCAL cVersao      := Iif(Len(aDadUsr)>=12,aDadUsr[12],"")
DEFAULT cChavLib   := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifico se vou checar regra de carencia      				             |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se achou e esta ativo   				         				         |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAchou .And. &(cAlias+"->"+cAlias+"_BENUTL") == "1"
		nQtdPer    := &(cAlias+"->"+cAlias+"_QTD")
		cUniPer    := &(cAlias+"->"+cAlias+"_UNCA")
		cNivel     := &(cAlias+"->"+cAlias+"_NIVEL")
		aQtd       := PlRetPaQtd(cAlias)
		aPerio	   := PlRetPaPer(cAlias)
		cAliasAut  := cAlias
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifico a carencia   				         				             |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifico grupos de cobertura de carencia      				             |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifico o limite de quantidade		         				        	 |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRet := PlsTratQtd(	aDadUsr[2],dData,cHora,cCdTbPd,cCodPro,nQtd,nQtdPer,cUniPer,;
							cLOCALExec,nRegBD6,cNivel,aQtd,aPerio,aDadRDA,cCid,aDadUsr,;
							cAliasAut,cRdaEDI,cFaces,cDente,aFaces,aRet,aQtdBrow,cChavGui,;
							/*nPerdQtd*/,/*cPerdUni*/,/*cConsPer*/,cSequen,,cChavLib)

		If !aRet[1]
			PLSINCRI(aCodCri,aRet[2])
			Exit
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifico a periodiciade 	         				                 	 |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		nPerioPer := &(cAlias+"->"+cAlias+"_PERIOD")
		cUniPerio   := &(cAlias+"->"+cAlias+"_UNPERI")

		//Se a periodicidade varia por idade
		lDifIdade := &(cAlias+"->(FieldPos('" + cAlias + "_DIFIDA'))") > 0
		If lDifIdade .and. &(cAlias+"->"+cAlias+"_DIFIDA") = '1'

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
		End If


		aRet := PLSTratPer(	cMatrUsr,dData,cHora,cCdTbPd,cCodPro,nQtd,;
							nPerioPer,cUniPerio,cLOCALExec,aDadRDA,nRegBD6,;
							cCid,lTratRda,cNivel,aDadUsr,cFaces,aQtd,aPerio,;
							cAlias,cRdaEDI,cDente,aFaces,aRet,cCodEsp,cCodRda,;
							aQtdBrow,cChavGui,/*lPeriod*/,/*cCodProExc*/,cChaveAux,;
							cSequen,,,cChavLib)

		If !aRet[1]
			lCriAudit := .T.
			PLSINCRI(aCodCri,aRet[2])
			Exit
		EndIf
		nFor := nNiveis + 1 //Forco para sair do laco
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se achou e nao esta ativo adiciona a critica de falta de cobertura       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf lAchou
		nFor := nNiveis + 1 //Forco para sair do laco

		Eval(bAddCriPad)
		PLSCOMPCRI(aCodCri,cAlias)
	EndIf
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifico se achei parametrizacao	         				        	 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAchou
    If aRet[1]
        aRetGer := {.T.,Eval(__bRetAut,"1",cAlias,cChaveAux,)}
    Else
   		aRetGer := {.T.,Eval(__bRetErr,cAlias,cChaveAux,) }
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Indica se o item pode ser enviado ou nao para auditoria               	 |
    	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	Aadd(aRetGer[2],.T.)
     	Aadd(aRetGer[2],IIF(lCriAudit,"1","0"))
   	EndIf
Else
    aRetGer := {.F.,{}}
EndIf

Return(aRetGer)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLVLDGRPTU º Autor ³ Microsiga         º Data ³  12/01/14  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para verificar autorizacao de procedimentos         º±±
±±º          ³ solicitados pelo PTU Online com valor inferior a 6         º±±
±±º          ³ consultas eletivas - Pre-validacao dos Grupos de Cobertura º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³  PLSTRTPTU_SCS2                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLVLDGRPTU(cAlias,cChaveAux,cSexo,cCodInt,dData,cHora,dDatCar,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,;
	                 cCid,nQtd,cLOCALExec,aDadRda,cOpeSol,cCodPRFSol,lTratRda,cCodPla,cVersao,cTpLocExec,cFaces,cDente,;
	                 aFaces,aQtdBrow,aVldGen,cChavGui,cRDAEdi,cSequen,cCodEsp,cOpeRda,cCodInt,cChavLib)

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
DEFAULT cCodInt     := ""
DEFAULT cChavLib	:= ""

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
		                    cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cRdaEDI,cSequen,cCodEsp,cOpeRda,aDadUsr,cCodInt,cChavLib)


		If ValType(aRetFun) == "A"
			If   aRetFun[1]
				Eval(bRest)
				aRetGer := {.T.,Eval(__bRetAut,aRetFun[2],cAlias,cChaveAux+&(cAlias+"->"+cAlias+"_CODGRU"))}
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Indica que passou na regra de 6 consultas                                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se houve resposta de auditoria pre-determinada, incrementa resposta      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If len(aRetFun) > 5
			Aadd(aRetGer[2],aRetFun[5])
			Aadd(aRetGer[2],aRetFun[6])
		EndIf

		Return(aRetGer)
	Endif

Endif

Eval(bRest)
Return(aRetGer)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLGRCOBPTU º Autor ³ Microsiga          º Data ³ 12/01/14  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Funcao para verificar autorizacao de procedimentos        º±±
±±º          ³  solicitados pelo PTU Online com valor inferior a 6        º±±
±±º          ³  consultas eletivas - Valida Grupos de Cobertura           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³  PLSTRTPTU_SCS2                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLGRCOBPTU(cCodInt,cCodGru,cCdTbPd,cCodPro,cSexo,dData,cHora,dDatCarEsp,nRegBD6,cOpeUsr,cMatrUsr,aDadUsr,cCid,nQtd,cLOCALExec,;
							aDadRda,cOpeSol,cCodPRFSol,lTratRda,cCodPla,cVersao,cTpLocExec,cFaces,cAlias,cChaveAux,;
		                    cDente,aFaces,aQtdBrow,aVldGen,cChavGui,cRdaEDI,cSequen,cCodEsp,cOpeRda,aDadUsr,cCodInt,cChavLib)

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
DEFAULT cChavLib := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida no grupo de cobertura...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRetFun := PLLibPTGen(aDadUsr,aVldGen,dData,cHora,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,cCID,cLOCALExec,cCodEsp,cOpeRda,aDadRda,;
					cOpeSol,cCodPRFSol,lTratRda,nQtd,cRdaEDI,cFaces,cDente,aQtdBrow,cChavGui,cSequen,aFaces,;
					"BG8",cCodInt+cCodGru+cCdTbPd,cCodPro,cTpLocExec,,cChavLib)
If aRetFun[1]
   Eval(bRest)
   Return(aRetFun[2])
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Procura na TDE...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BG7->(DbSetOrder(1))
BG7->(MsSeek(xFilial("BG7")+cCodInt+cCodGru))

If BG7->(Found())
   lSeekVin := ! Empty(BG7->BG7_GRUVIN)
   cGruVin  := BG7->BG7_GRUVIN
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Procura no Grupo Vinculado...                                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If lSeekVin
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Valida no grupo de cobertura...                                          ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      aRetFun := PLLibPTGen(aDadUsr,aVldGen,dData,cHora,cCdTbPd,cCodPro,nRegBD6,cOpeUsr,cMatrUsr,cCID,cLOCALExec,cCodEsp,cOpeRda,aDadRda,;
					cOpeSol,cCodPRFSol,lTratRda,nQtd,cRdaEDI,cFaces,cDente,aQtdBrow,cChavGui,cSequen,aFaces,;
					"BG8",cCodInt+cGruVin+cCdTbPd,cCodPro,cTpLocExec,,cChavLib)

      If aRetFun[1]
         Eval(bRest)
         Return(aRetFun[2])
      Endif
   Endif
Endif

Eval(bRest)
Return("NCR") //Nao checado regras para este grupo de cobertura


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLBUSDIFID º Autor ³Everton M Fernandesº Data ³  22/10/15  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para localizar a regra de periodicidade de acordo   º±±
±±º          ³ com a idade do beneficiario                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³  Validação de Periodicidade                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
		End If

		B1Y->(DbSkip())
	EndDo
	If Len(aRet) = 0
		aRet := {nPerioPerAux,	cUniPerioAux,.F.}
	End If
Else
	aRet := {nPerioPerAux,	cUniPerioAux,.F.}
End If

Return aRet
/*/{Protheus.doc} PLSRetIncomp
Retorna os procedientos que estejam incompativeis com procedimento corrente 

@type function
@author Totvs
@since 16/11/2016
@version 1.0
@return xRet: array contendo os procedimentos e os procedimento incompativeis dele
/*/
Function PLSRetIncomp(aDadUsr)
LOCAL cAliasTrb	:= ''
LOCAL aRtTab		:={}
LOCAL aCodCri		:={}
LOCAL lTemObj		:=.F.
LOCAL aRet := {.T.,{},"",""}


//Retorno da variavel
__xRetFun := P498RetHx(11)


lTemObj := PLSGetHash(BD6->BD6_CODPEG,@aRtTab,__xRetFun) // verifico se o objeto ja esta carregado


cChvHsh := BD6->BD6_CODPEG
cChvHsh += BD6->BD6_SEQUEN
cChvHsh += BD6->BD6_CODPRO


 
lGetHsh := PLSGetHash(cChvHsh,@aRtTab,__xRetFun) 

If !lGetHsh .AND. !lTemObj// objeto carregado zerado 
	
	cAliasTrb	:= GetNextAlias()
	
	If  GetNewPar("MV_PLSMTVD", "1") == "2"	// Utiliza matricua da vida.
		If AllTrim( TCGetDB() ) == "MSSQL"
			BeginSql Alias cAliasTrb
				SELECT DISTINCT BD6.BD6_FILIAL,BD6.BD6_CODOPE,BD6.BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6.BD6_ORIMOV,BD6.BD6_SEQUEN,BD6.BD6_CODPAD,BD6.BD6_CODPRO,BJ4.BJ4_CODIGO ,BJ4.BJ4_CODPSA,B26.B26_CODPSA, B26.B26_AUXPSA  
				FROM %table:BD6% BD6
				
				LEFT OUTER JOIN  %table:BJ4% BJ4 ON ( BD6.BD6_FILIAL = BJ4.BJ4_FILIAL  AND BD6.BD6_CODPAD = BJ4.BJ4_CODPAD AND ( BD6.BD6_CODPRO = BJ4.BJ4_CODPSA OR  BD6.BD6_CODPRO = SUBSTRING(BJ4.BJ4_CODIGO,3,8)) AND BJ4.%NotDel%  )
				LEFT OUTER JOIN  %table:B26% B26 ON ( BD6.BD6_FILIAL = B26.B26_FILIAL  AND BD6.BD6_CODPAD = B26.B26_CODPAD AND ( BD6.BD6_CODPRO = B26.B26_CODPSA OR  BD6.BD6_CODPRO = B26.B26_AUXPSA  AND B26.%NotDel% ))
				
				INNER JOIN  %table:BA1% BA1 ON   BD6.BD6_FILIAL = BA1.BA1_FILIAL AND  BD6.BD6_OPEUSR = BA1.BA1_CODINT AND  BD6.BD6_CODEMP= BA1.BA1_CODEMP AND BD6.BD6_MATRIC = BA1.BA1_MATRIC AND BD6.BD6_TIPREG = BA1.BA1_TIPREG AND BA1.BA1_MATVID = %exp:aDadUsr[5]% AND BA1.%NotDel%
				WHERE BD6_FILIAL 		= %exp:xFilial("BD6")%
				AND BD6_DATPRO 	> %exp:+dtos(BD6->BD6_DATPRO-GetNewPar("MV_PLLIMID",360))%
				AND ((BD6.BD6_FASE	= %exp:'3'% OR  BD6_FASE = %exp:'4'%) OR (BD6_CODPEG =  %exp:BD6->BD6_CODPEG% AND BD6_FASE = %exp:'1'%))
				AND ((BD6_SITUAC 		= %exp:'1'% ) OR (BD6_SITUAC = %exp:'3'%  AND BD6_LIBERA = %exp:'1'%))
				AND BD6_STATUS <> %exp:'0'%
		  		AND (BD6_CONMUS = %exp:'0'% OR BD6_CONMUS = %exp:' '%)
		  		
		  	
				AND BD6.%NotDel% 
				ORDER BY   BD6.BD6_FILIAL,BD6.BD6_CODOPE,BD6.BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6.BD6_ORIMOV,BD6.BD6_SEQUEN
			Endsql
		Else
			BeginSql Alias cAliasTrb
				SELECT DISTINCT BD6.BD6_FILIAL,BD6.BD6_CODOPE,BD6.BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6.BD6_ORIMOV,BD6.BD6_SEQUEN,BD6.BD6_CODPAD,BD6.BD6_CODPRO,BJ4.BJ4_CODIGO ,BJ4.BJ4_CODPSA,B26.B26_CODPSA, B26.B26_AUXPSA  
				FROM %table:BD6% BD6
				LEFT OUTER JOIN  %table:BJ4% BJ4 ON ( BD6.BD6_FILIAL = BJ4.BJ4_FILIAL  AND BD6.BD6_CODPAD = BJ4.BJ4_CODPAD AND ( BD6.BD6_CODPRO = BJ4.BJ4_CODPSA OR  BD6.BD6_CODPRO = SUBST(BJ4.BJ4_CODIGO,3,8)) AND BJ4.%NotDel%  )
				LEFT OUTER JOIN  %table:B26% B26 ON ( BD6.BD6_FILIAL = B26.B26_FILIAL  AND BD6.BD6_CODPAD = B26.B26_CODPAD AND ( BD6.BD6_CODPRO = B26.B26_CODPSA OR  BD6.BD6_CODPRO = B26.B26_AUXPSA  AND B26.%NotDel% ))
				INNER JOIN  %table:BA1% BA1 ON   BD6.BD6_FILIAL = BA1.BA1_FILIAL AND  BD6.BD6_OPEUSR = BA1.BA1_CODINT AND  BD6.BD6_CODEMP= BA1.BA1_CODEMP AND BD6.BD6_MATRIC = BA1.BA1_MATRIC AND BD6.BD6_TIPREG = BA1.BA1_TIPREG AND BA1.BA1_MATVID = %exp:aDadUsr[5]% AND BA1.%NotDel%
				WHERE BD6_FILIAL 		= %exp:xFilial("BD6")%
				AND BD6_DATPRO 	> %exp:+dtos(BD6->BD6_DATPRO-GetNewPar("MV_PLLIMID",360))%
				AND ((BD6.BD6_FASE	= %exp:'3'% OR  BD6_FASE = %exp:'4'%) OR (BD6_CODPEG =  %exp:BD6->BD6_CODPEG% AND BD6_FASE = %exp:'1'%))
				AND ((BD6_SITUAC 		= %exp:'1'% ) OR (BD6_SITUAC = %exp:'3'%  AND BD6_LIBERA = %exp:'1'%))
				AND BD6_STATUS <> %exp:'0'%
		  		AND (BD6_CONMUS = %exp:'0'% OR BD6_CONMUS = %exp:' '%)
		  	
				AND BD6.%NotDel% 
				
				ORDER BY   BD6.BD6_FILIAL,BD6.BD6_CODOPE,BD6.BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6.BD6_ORIMOV,BD6.BD6_SEQUEN
			Endsql
		Endif
	Else
	
		If AllTrim( TCGetDB() ) == "MSSQL"
			BeginSql Alias cAliasTrb
				SELECT DISTINCT BD6.BD6_FILIAL,BD6.BD6_CODOPE,BD6.BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6.BD6_ORIMOV,BD6.BD6_SEQUEN,BD6.BD6_CODPAD,BD6.BD6_CODPRO,BJ4.BJ4_CODIGO ,BJ4.BJ4_CODPSA,B26.B26_CODPSA, B26.B26_AUXPSA  
				FROM %table:BD6% BD6
				LEFT OUTER JOIN  %table:BJ4% BJ4 ON ( BD6.BD6_FILIAL = BJ4.BJ4_FILIAL  AND BD6.BD6_CODPAD = BJ4.BJ4_CODPAD AND ( BD6.BD6_CODPRO = BJ4.BJ4_CODPSA OR  BD6.BD6_CODPRO = SUBSTRING(BJ4.BJ4_CODIGO, 3,8)) AND BJ4.%NotDel%  )
				LEFT OUTER JOIN  %table:B26% B26 ON ( BD6.BD6_FILIAL = B26.B26_FILIAL  AND BD6.BD6_CODPAD = B26.B26_CODPAD AND ( BD6.BD6_CODPRO = B26.B26_CODPSA OR  BD6.BD6_CODPRO = B26.B26_AUXPSA  AND B26.%NotDel% ))
				WHERE BD6_FILIAL 	= %exp:xFilial("BD6")%
				
				AND BD6_OPEUSR 	=  %exp:BD6->BD6_OPEUSR%
				AND BD6_CODEMP 	=  %exp:BD6->BD6_CODEMP%
	  			AND BD6_MATRIC 	=  %exp:BD6->BD6_MATRIC%
	  			AND BD6_TIPREG 	=  %exp:BD6->BD6_TIPREG%
	  			AND BD6_DIGITO 	=  %exp:BD6->BD6_DIGITO%
				
				AND BD6_DATPRO	> 	%exp:+dtos(BD6->BD6_DATPRO-GetNewPar("MV_PLLIMID",360))%
				AND ((BD6.BD6_FASE	= %exp:'3'% OR  BD6_FASE = %exp:'4'%) OR (BD6_CODPEG =  %exp:BD6->BD6_CODPEG% AND BD6_FASE = %exp:'1'%))
				AND ((BD6_SITUAC 		= %exp:'1'% ) OR (BD6_SITUAC = %exp:'3'%  AND BD6_LIBERA = %exp:'1'%))
				AND BD6_STATUS 	<> %exp:'0'%
		  		AND (BD6_CONMUS 	= 	%exp:'0'% OR BD6_CONMUS = %exp:' '%)
		  		
				AND BD6.%NotDel% 
				ORDER BY   BD6.BD6_FILIAL,BD6.BD6_CODOPE,BD6.BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6.BD6_ORIMOV,BD6.BD6_SEQUEN
				
			Endsql
		Else
			BeginSql Alias cAliasTrb
				SELECT DISTINCT BD6.BD6_FILIAL,BD6.BD6_CODOPE,BD6.BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6.BD6_ORIMOV,BD6.BD6_SEQUEN,BD6.BD6_CODPAD,BD6.BD6_CODPRO,BJ4.BJ4_CODIGO ,BJ4.BJ4_CODPSA,B26.B26_CODPSA, B26.B26_AUXPSA  
				FROM %table:BD6% BD6
				LEFT OUTER JOIN  %table:BJ4% BJ4 ON ( BD6.BD6_FILIAL = BJ4.BJ4_FILIAL  AND BD6.BD6_CODPAD = BJ4.BJ4_CODPAD AND ( BD6.BD6_CODPRO = BJ4.BJ4_CODPSA OR  BD6.BD6_CODPRO = SUBSTR(BJ4.BJ4_CODIGO,3,8)) AND BJ4.%NotDel%  )
				LEFT OUTER JOIN  %table:B26% B26 ON ( BD6.BD6_FILIAL = B26.B26_FILIAL  AND BD6.BD6_CODPAD = B26.B26_CODPAD AND ( BD6.BD6_CODPRO = B26.B26_CODPSA OR  BD6.BD6_CODPRO = B26.B26_AUXPSA  AND B26.%NotDel% ))
				WHERE BD6_FILIAL 		= %exp:xFilial("BD6")%
				
				
				AND BD6_OPEUSR 	=  %exp:BD6->BD6_OPEUSR%
				AND BD6_CODEMP 	=  %exp:BD6->BD6_CODEMP%
	  			AND BD6_MATRIC 	=  %exp:BD6->BD6_MATRIC%
	  			AND BD6_TIPREG 	=  %exp:BD6->BD6_TIPREG%
	  			AND BD6_DIGITO 	=  %exp:BD6->BD6_DIGITO%
	
				
				AND BD6_DATPRO	> 	%exp:+dtos(BD6->BD6_DATPRO-GetNewPar("MV_PLLIMID",360))%
				AND ((BD6.BD6_FASE	= %exp:'3'% OR  BD6_FASE = %exp:'4'%) OR (BD6_CODPEG =  %exp:BD6->BD6_CODPEG% AND BD6_FASE = %exp:'1'%))
				AND ((BD6_SITUAC 		= %exp:'1'% ) OR (BD6_SITUAC = %exp:'3'%  AND BD6_LIBERA = %exp:'1'%))
				AND BD6_STATUS 	<> %exp:'0'%
		  		AND (BD6_CONMUS 	= 	%exp:'0'% OR BD6_CONMUS = %exp:' '%)
		  		
				AND BD6.%NotDel%

				ORDER BY   BD6.BD6_FILIAL,BD6.BD6_CODOPE,BD6.BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6.BD6_ORIMOV,BD6.BD6_SEQUEN 
				
			Endsql
		Endif
	
	Endif
	
	
	While !(cAliasTrb)->(Eof())
		
		
		If Empty((cAliasTrb)->(BJ4_CODIGO)) .and. Empty((cAliasTrb)->(BJ4_CODPSA)) .and. Empty((cAliasTrb)->(B26_CODPSA)) .and. Empty((cAliasTrb)->(B26_AUXPSA))
		
			(cAliasTrb)->(DbSkip())
			Loop
		Endif
		
		cChvHsh := (cAliasTrb)->(BD6_CODPEG)
		lGetHsh := PLSGetHash(cChvHsh,@aRtTab,__xRetFun)
		
		If !lGetHsh
			PLSSetHash(cChvHsh,aRtTab,@__xRetFun) //PARA FUTURA PESQUISA SE O OBJETO FOI CARREGADO
		Endif	
			
	
		cChvHsh := (cAliasTrb)->(BD6_CODPEG)
		cChvHsh += (cAliasTrb)->(BD6_SEQUEN)
		cChvHsh += (cAliasTrb)->(BD6_CODPRO)
			
		aRtTab := {(cAliasTrb)->(BD6_SEQUEN),(cAliasTrb)->(BD6_CODPRO),(cAliasTrb)->(BJ4_CODIGO),(cAliasTrb)->(BJ4_CODPSA),(cAliasTrb)->(B26_CODPSA),(cAliasTrb)->(B26_AUXPSA)}		
				
		PLSSetHash(cChvHsh,aRtTab,@__xRetFun)
					
		(cAliasTrb)->(DbSkip())
	Enddo
	(cAliasTrb)->(DbCloseArea())
	
	If PLSGetHash(BD6->(BD6_CODPEG+BD6_SEQUEN+BD6_CODPRO),@aRtTab,__xRetFun)
		
		If Len(aRtTab) > 0
			If !Empty(aRtTab[4])	 
				aadd(aCodCri,{__aCdCri197[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,'2'})
				aadd(aCodCri,{""   ,STR0110+allTrim(BR8->BR8_CODPSA)+")",AllTrim(BR8->BR8_DESCRI),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,'2'})
				aadd(aCodCri,{""   ,STR0112+If(Alltrim(aRtTab[2])==Substr(aRtTab[3],3,8),Alltrim(aRtTab[4]),aRtTab[3])+")",AllTrim(BR8->BR8_DESCRI),"",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_SEQUEN,'2'})
				PLSCOMPCRI(__aCdCri197[1],"BJ4")
				aRet := {.F.,aCodCri,'BJ4',BD6->BD6_CODPAD+BD6->BD6_CODPRO}
			Else

				aadd(aCodCri,{__aCdCri197[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,'2'})
				aadd(aCodCri,{""   ,STR0110+allTrim(BR8->BR8_CODPSA)+")",AllTrim(BR8->BR8_DESCRI),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_SEQUEN,'2'})
				aadd(aCodCri,{""   ,STR0112+If(Alltrim(aRtTab[2])==Alltrim(aRtTab[5]),Alltrim(aRtTab[5]),aRtTab[6])+")",AllTrim(BR8->BR8_DESCRI),"",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_SEQUEN,'2'})
				PLSCOMPCRI(__aCdCri197[1],"BJ4")
				aRet := {.F.,aCodCri,'B26',BD6->BD6_CODPAD+BD6->BD6_CODPRO}
			Endif	
		Endif
	Else
		PLSSetHash(BD6->BD6_CODPEG,{},@__xRetFun) //Registrando que essa peg nao tem nada de incomaptiveis		
	Endif
	

Else

		cChvHsh := BD6->BD6_CODPEG
		cChvHsh += BD6->BD6_SEQUEN
		cChvHsh += BD6->BD6_CODPRO

		//Gero um hash com a chave para que fique menor, assim é mais rapida a pesquisa no Get
		lGetHsh := PLSGetHash(cChvHsh,@aRtTab,__xRetFun)


	If lGetHsh
		If Len(aRtTab)>0
			If !Empty(aRtTab[4])	 
				aadd(aCodCri,{__aCdCri197[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,'2'})
				aadd(aCodCri,{""   ,STR0110+allTrim(BR8->BR8_CODPSA)+")",AllTrim(BR8->BR8_DESCRI),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,'2'})
				aadd(aCodCri,{""   ,STR0112+If(Alltrim(aRtTab[2])==Substr(aRtTab[3],3,8),Alltrim(aRtTab[4]),aRtTab[3])+")",AllTrim(BR8->BR8_DESCRI),"",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_SEQUEN,'2'})
				PLSCOMPCRI(__aCdCri197[1],"BJ4")
				aRet := {.F.,aCodCri,'BJ4',BD6->BD6_CODPAD+BD6->BD6_CODPRO}
			Else

				aadd(aCodCri,{__aCdCri197[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,'2'})
				aadd(aCodCri,{""   ,STR0110+allTrim(BR8->BR8_CODPSA)+")",AllTrim(BR8->BR8_DESCRI),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_SEQUEN,'2'})
				aadd(aCodCri,{""   ,STR0112+If(Alltrim(aRtTab[2])==Alltrim(aRtTab[5]),Alltrim(aRtTab[5]),aRtTab[6])+")",AllTrim(BR8->BR8_DESCRI),"",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_SEQUEN,'2'})
				PLSCOMPCRI(__aCdCri197[1],"BJ4")
				aRet := {.F.,aCodCri,'B26',BD6->BD6_CODPAD+BD6->BD6_CODPRO}
			Endif	

		Endif
	Else
		aRet := {.T.,{},"",""}
	Endif		


Endif

Return aRet 
/*/{Protheus.doc} PLSRetQtdPer
Retorna a quantidade e periodicidade, utilizado na mudança de fase em mult-threads devido o processamento das guias 
serem feitas ao mesmo tempo a query convencional nao estava pegando os item que ja tinham mudado de fase. 

@type function
@author Totvs
@since 16/11/2016
@version 1.0
@param nHashId, numerico, ID do Hash a ser retornado

/*/
Function PLSRetQtdPer(	nRegBD6,cChavGui,lTratLib,cVldMatVid,cUniPer,lTipCon,cCodOpe,cCodLDP,cCodRda,cTipPre,cRdaEDI,cEspExe,;
								cCodPeg,cNumero,cOrimov,cSequen,cCid,aQtd,aPerio,cOpeUsr,cCodEsp,aNiveis,cNivel,nNiveis,cCodNiv,nGravi,;
								cCodEmp,cMatric,cTipReg,cDigito,dData,cCdTbPd,cCodPro,aDadUsr,cDente,cFaces,cAlias,cFilGui,lPtuOnline)

Local cSQL			:=''
Local nI			:=0
Local aPacotes	:={}
Local nSaldo		:=0
Local __xRetPeri	:={}


cSQL :=  "SELECT BD6_QTDPRO, BD6_DATPRO, BD6_HORPRO , BD6_ESPEXE, "+RetSqlName("BD6")+".R_E_C_N_O_ REC"
If BD6->(FieldPos("BD6_QTDDEN")) > 0
	cSQL +=  " ,BD6_QTDDEN "
Endif
		
If lTratLib
	cSQL +=  " ,BD6_LIBERA, BD6_SALDO "
EndIf
	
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
			aAdd(aPacotes, {BLE->BLE_CODPAD, BLE->BLE_CODPRO})
			BLE->(dbSkip())
		Enddo
	Endif
Endif
	
If Len(aPacotes) > 0
	If ! ExistBlock("PLSQD6CT")
		cSQL += "((BD6_CODPAD = '"+cCdTbPd+"' AND "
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
	cSQL += " ( BD6_FILIAL = '"+xFilial("BD6")+"' AND BD6_CODOPE = '"+cCodOpe+"' AND BD6_CODLDP = '"+cCodLDP+"' AND BD6_CODPEG = '"+cCodPeg+"' AND BD6_NUMERO = '"+cNumero+"' AND BD6_ORIMOV = '"+cOrimov+"' AND BD6_SEQUEN < '"+cSequen+"' AND BD6_FASE = '1' )  "
	
	cSQL += "  OR ( BD6_FILIAL = '"+xFilial("BD6")+"' AND BD6_CODOPE = '"+cCodOpe+"' AND BD6_CODLDP = '"+cCodLDP+"' AND BD6_CODPEG = '"+cCodPeg+"' AND BD6_ORIMOV = '"+cOrimov+"' AND BD6_FASE = '1' )) AND "
Else
	If cUniPer == "5"  // por vida
		If !lTratLib
			cSQL += " (  BD6_FASE = '2' OR BD6_FASE = '3' OR BD6_FASE = '4' OR  (BD6_SITUAC = '1' AND BD6_LIBERA = '0' AND BD6_FASE = '1'))  AND"
		Else
			cSQL += " (  BD6_FASE = '2' OR BD6_FASE = '3' OR BD6_FASE = '4' OR  (BD6_SITUAC <> '2' AND BD6_LIBERA <> '0' AND BD6_FASE = '1'))   AND "
		Endif
	Else
		cSQL += " ( BD6_FASE = '2' OR BD6_FASE = '3' OR BD6_FASE = '4' )  AND "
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
	
cSQL += " BD6_TIPGUI <> '06' AND " //Desconsidera guias de honorario individual
		
If lTratLib
	cSQL += " ((BD6_LIBERA = '1' AND BD6_SALDO > 0) OR (BD6_LIBERA = '0')) AND " //Desconsidera Liberacoes encerradas
EndIf
	
cSQL += RetSqlName("BD6")+".D_E_L_E_T_ = '' "
	

// Tratamento das guias nao pagas e nao cobradas						    
// Pois se a guia nao tem valor de pagamento nem de cobranca ela de fato    
// nao foi realizada													 
If GetNewPar("MV_PLVALSO","1")=="1"
	If GetNewPar("MV_PLTGPCO","1") == "1"
		nQtd := 0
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
			cSQL += " OR (BD6_FILIAL = '"+xFilial("BD6")+"' AND BD6_CODOPE = '"+cCodOpe+"' AND BD6_CODLDP = '"+cCodLDP+"' AND BD6_CODPEG = '"+cCodPeg+"' AND BD6_NUMERO = '"+cNumero+"' AND BD6_ORIMOV = '"+cOrimov+"' AND BD6_SEQUEN < '"+cSequen+"' AND BD6_FASE = '1' )) "
		Else
			cSQL += " ) "
		Endif
	Endif
Endif
		
// Ordena por data.
cSql += " ORDER BY BD6_DATPRO "
	
cSQL := ChangeQuery(cSQL)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL),"PLSVERQTD")
	
While ! PLSVERQTD->(Eof())
	
	nSaldo+=PLSVERQTD->(BD6_QTDPRO)
	
	//PLSSetHash( PLSVERQTD->(REC),{nSaldo,PLSVERQTD->(BD6_QTDPRO)},@__xRetPeri)
	aadd(__xRetPeri,{ PLSVERQTD->(REC),nSaldo,PLSVERQTD->(BD6_QTDPRO)})
	
	PLSVERQTD->(DbSkip())
Enddo

PutGlbVars("__xRetPeri",__xRetPeri)

PLSVERQTD->(DbCloseArea())

Return
