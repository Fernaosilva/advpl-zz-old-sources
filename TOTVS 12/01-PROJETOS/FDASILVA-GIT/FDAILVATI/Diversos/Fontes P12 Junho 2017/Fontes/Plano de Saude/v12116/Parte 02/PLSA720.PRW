#include "PLSA720.ch"
#include "PLSMGER.CH"
#include "PROTHEUS.CH"

#define __aCdCri032 {"540",STR0001} //"Erro controlado SIGAPLS."
#define __aCdCri049 {"020",STR0002} //"O valor contratato e diferente do valor informado/apresentado."
#define __aCdCri051 {"025",STR0012} //"Para este procedimento necessita Auditoria."
#define __aCdCri070 {"536",STR0003} //"Existem campos obrigatorios que nao foram informados para esta GIH."
#define __aCdCri091 {"057",STR0007} //"Usuario importado invalido. Deve ser alterado o usuario para o correto ou glosada a nota."
#define __aCdCri097 {"061",STR0008} //"Glosa de taxa administrativa, devido a data limite para recebimento de faturas de intercambio."
#define __aCdCri09Z {"09Z",STR0132} //"Guia Juridica - Esta guia não será submetida aos critérios de validação do sistema!"
#define __aCdCri109 {"066",STR0009} //"Evento de alto custo. O valor a ser cobrado/pago deve ser analisado."
#define __aCdCri110 {"067",STR0010} //"Evento de alto custo. NF de Entrada nao foi localizada. O valor a ser cobrado/pago deve ser atualizado manualmente."
#define __aCdCri111 {"068",STR0011} //"Evento de alto custo. Valor ja foi pago atraves da NF de Entrada."
#define __aCdCri169 {"097",STR0114} //"Bloqueio de pagamento e cobrança, participação não informada"
#define __aCdCri098 {"062","Procedimento não existente na liberação de origem."}
#define __aCdCri178 {"09E",STR0118} //"Bloqueio de pagamento ou exclusao da composicao ao negar sub-item."
#define __aCdCri179 {"09F",STR0119} //"Bloqueio de pagamento, composicao nao autorizada no Atendimento...... "
#define __aCdCri162 {"564","Quantidade de procedimentos maior que a quantidade restante autorizada"}
#define __aCdCri226 {"591",STR0013} //"Bloq. em funcao de glosa pagto"
#define __aCdCri222 {"593",STR0140} //"Bloqueio de pagamento evento generico" 
#define __aCdCri223 {"590",STR0141} //"Unidade com bloqueio automático pela BD3."

#define K_Cancel   8
#define K_Bloqueio 9
#define K_Desbloq  10

#define MUDFASGUIA "1"
#define MUDFASEPEG "2"
#define RETORNAFASE "3"

#define DIGITACAO 	"1"
#define CONFERENC 	"2"
#define PRONTA 		"3"
#define FATURADA 	"4"

#define G_CONSULTA  "01"
#define G_SADT_ODON "02"
#define G_SOL_INTER "03"
#define G_REEMBOLSO "04"
#define G_RES_INTER "05"
#define G_HONORARIO "06"
#define G_ANEX_QUIM "07"
#define G_ANEX_RADI "07"
#define G_ANEX_OPME "09"
#define G_REC_GLOSA "10"
#define G_PROR_INTE "11"


static aVolBD7   := {}
static aCampBD7  := {'BD7_VLRBPF','BD7_VLRBPR','BD7_VLRGLO','BD7_VLRMAN','BD7_VLRPAG','BD7_VLRTPF'}
static aCampBD6  := {'BD6_VLRBPF','BD6_VLRBPR','BD6_VLRGLO','BD6_VLRMAN','BD6_VLRPAG','BD6_VLRPF','BD6_VLRTPF'}
static __aLanBXZ := {}
static __aLanFil := {}
static lMVPLPGPAN := .f.

/*/{Protheus.doc} PLSA720INI
@type function
@author tuliocesar
@since 15.08.02
@version 1.0
/*/
function PLSA720INI(aPar)
local cTipoGuia := aPar[1]
local cGuiRel   := aPar[2]
local cTipoTran := aPar[3]
local nOpc      := aPar[4]
local aDadRda   := PLSGETRDA()
local cCodRda
local cCodLoc
local cCodEsp
local aRetFun
local cAliasAux
local _dDatPro

//-------------------------------------------------
// testa se e algum processo externo via api...
//-------------------------------------------------
if (cTipoGuia $ "01,02,06,10" .Or. cGuiRel $ "01,02,06,10" ) .and. len(aDadRda) == 0 .and. nOpc == K_Visualizar
	aRetFun := PLSDADRDA(BD5->BD5_OPERDA,BD5->BD5_CODRDA,"1",BD5->BD5_DATPRO,BD5->BD5_CODLOC,BD5->BD5_CODESP,BD6->BD6_CODPAD,BD6->BD6_CODPRO)
	if aRetFun[1]
		aDadRDA := PLSGETRDA()
	endIf
endIf
//-------------------------------------------------
// Ponto de Entrada para alterar a Busca Padrao do campo BD5_LOCATE
//-------------------------------------------------
if existBlock("P720BPAD")
	aDadRda := execBlock("P720BPAD",.f.,.f.,{aDadRda})
endIf
//-------------------------------------------------
// Define valores default para os parametros...
//-------------------------------------------------
if ( cTipoGuia $ "01#02#06#10" .Or. cGuiRel $ "01#02#06#10" ) .and. ( nOpc == K_Incluir )
	M->BD5_LOCATE := aDadRda[18]
	M->BD5_CODESP := aDadRda[15]
	M->BD5_DESESP := aDadRda[17]
	M->BD5_CODLOC := aDadRda[18]
	M->BD5_LOCAL  := aDadRda[13]
	M->BD5_DESLOC := aDadRda[19]
	M->BD5_ENDLOC := aDadRda[20]
	M->BD5_CPFRDA := aDadRda[16]
endIf

if ( cTipoGuia $ "01" .Or. cGuiRel $ "01" ) .and. ( nOpc == K_Incluir )
	M->BD5_CODPAD := Subs(GETMV("MV_PLSCDCO"),1,2)
	M->BD5_CODPRO := Subs(GETMV("MV_PLSCDCO"),3,16)
endIf
//-------------------------------------------------
// Monta se necessario medico executante de forma automatica...
//-------------------------------------------------
if ( nOpc == K_Incluir ) .and. len(aDadRda) >= 23 .and. aDadRda[23] == "1"
	cCodRda := aDadRda[2]
	cCodLoc := aDadRda[12]
	cCodEsp := aDadRda[15]
	
	BC1->(dbSetOrder(1))
	if BC1->(msSeek(xFilial("BC1")+cCodRda+cCodLoc+cCodEsp))
		
		BC1->(dbSkip())
		
		if BC1->(BC1_FILIAL+BC1_CODIGO+BC1_CODLOC+BC1_CODESP) <> xFilial("BC1")+cCodRda+cCodLoc+cCodEsp
		
			BC1->(dbSkip(-1))
			
			cAliasAux := iIf(cTipoGuia$"03#05","BE4","BD5")
			
			if BC1->(fieldPos("BC1_DATBLO")) > 0
				
				if BD6->BD6_DATPRO == M->BD5_DATPRO
					_dDatPro := BD6->BD6_DATPRO
				else
					_dDatPro := M->BD5_DATPRO
				endIf
				
				if empty(BC1->BC1_DATBLO) .Or. BC1->BC1_DATBLO > _dDatPro
					BB0->(dbSetOrder(1))
					if BB0->(msSeek(xFilial("BB0")+BC1->BC1_CODPRF))
						&("M->"+cAliasAux+"_REGEXE") := BB0->BB0_NUMCR
						&("M->"+cAliasAux+"_NOMEXE") := BB0->BB0_NOME
						&("M->"+cAliasAux+"_CDPFRE") := BC1->BC1_CODPRF
						&("M->"+cAliasAux+"_ESTEXE") := BB0->BB0_ESTADO
					endIf
				endIf
			else
				BB0->(dbSetOrder(1))
				if BB0->(msSeek(xFilial("BB0")+BC1->BC1_CODPRF))
					&("M->"+cAliasAux+"_REGEXE") := BB0->BB0_NUMCR
					&("M->"+cAliasAux+"_NOMEXE") := BB0->BB0_NOME
					&("M->"+cAliasAux+"_CDPFRE") := BC1->BC1_CODPRF
					&("M->"+cAliasAux+"_ESTEXE") := BB0->BB0_ESTADO
				endIf
			endIf
		endIf
	endIf
endIf

return

/*/{Protheus.doc} PLSA720SAI
@type function
@author tuliocesar
@since 15/08/2002
@version 1.0
/*/
function PLSA720SAI(aPar)
local cTipoGuia		:= aPar[1]
local cSeekBD6		:= ""
local lRet      	:= .t.
local aDadRda   	:= PLSGETRDA()
local nPosCodPad	:= 0
local nPosCodPro	:= 0

//para guia de consulta,Guia de honorarios, ou procedimento de consulta em outras guias, nao precisa de solicitante
if cTipoGuia $ "02,03,04,05" .and. !PlsIsCon(oBrwBD6:aCols[oBrwBD6:oBrowse:NAT,aScan(oBrwBD6:aHeader,{|x| x[2] == "BD6_CODPAD"})],oBrwBD6:aCols[oBrwBD6:oBrowse:NAT,aScan(oBrwBD6:aHeader,{|x| x[2] == "BD6_CODPRO"})]) .and. GetNewPar("MV_PLSOSOL","0") == "1" .and. empty(M->BD5_REGSOL) .and. empty(M->BE4_REGSOL)
	msgAlert(STR0138)
	lRet := .f.
endIf

if len(aDadRda) > 0 .and. aDadRda[23] == "1" .and. empty(M->BD5_REGEXE)
	Help("",1,"PLSA090EXE")
	lRet := .f.
endIf

return(lRet)

/*/{Protheus.doc} PLSA720EDT
@type function
@author tuliocesar
@since 15/08/2002
@version 1.0
/*/
function PLSA720EDT()
return(.t.)

/*/{Protheus.doc} PLSA720GRV
@type function
@author tuliocesar
@since 15/08/2002
@version 1.0
/*/
function PLSA720GRV(aPar)
local nPosPad		:= 0
local nPosPro		:= 0
local nPosQtd		:= 0
local nPosDF		:= 0
local aCposPad		:= {}
local nForCpo		:= 0
local cMacro		:= ""
local cCampoOri		:= ""
local nPosQtd		:= 0
local aCpoNiv		:= {}
local nFor			:= 0
local nQtdPro		:= 0
local aCodTab		:= {}
local cCodPro		:= ""
local cCodPad		:= ""
local cTipAdm		:= getNewPar("MV_PLSTPAA","1")
local cDente		:= ""
local cDesDen   	:= ""
local cFace     	:= ""
local cDesFac   	:= ""
local cChaveBDH     := ""
local dDtAlta 		:= ''
local cHrAlta 		:= ''
local cTipFat 		:= ''
local cGuiInt 		:= ""
local aRetAux		:= {}
local aMatTOTBD7	:= {}
local nQtdTot  		:= 0
local _aColsBD7    	:= 0
local _nPosSeq     	:= 0
local _nPosUni     	:= 0
local _nPosLan     	:= 0
local nI		   	:= 0
local nPosBD6	   	:= 0
local nPrTxPag		:= 0
local nPerInss		:= 0
local nForHea 	   	:= 1
local cStatus	   	:= "1"
local cGrpEmpInt 	:= getNewPar("MV_PLSGEIN","0050")
local lAltUsr    	:= .f.
local cMatrOrig  	:= ""
local cMatrNova  	:= ""
local cMatrCNova 	:= ""
local cAnoMesBDH 	:= ""
local lDesBBD7   	:= .f.
local lAltBD7    	:= .f.
local aDadUsr    	:= PLSGETUSR()
local lCodProFound 	:= .f.
local aChaveGen	   	:= {}
local aUniAti 	   	:= {}
local nOpc      	:= aPar[1]
local cNumGui   	:= aPar[5]
local cAlias    	:= aPar[7]
local cTipoGuia 	:= aPar[8]
local cGuiRel   	:= aPar[9]
local cOriMov   	:= aPar[10]
local aItens       	:= if(len(aPar)>=11,aPar[11],{})
local aHeadItens   	:= if(len(aPar)>=12,aPar[12],{})
local aColsDF      	:= if(len(aPar)>=13,aPar[13],{})
local aHeaderDF    	:= if(len(aPar)>=14,aPar[14],{})
local aColsB47     	:= if(len(aPar)>=15,aPar[15],{})
local aHeadB47	   	:= if(len(aPar)>=16,aPar[16],{})
local cCodBlo	   	:= if(len(aPar)>=17,aPar[17],"")
local cDesBlo	   	:= if(len(aPar)>=18,aPar[18],"")
local cMotBlo      	:= if(len(aPar)>=19,aPar[19],"")
local aMatCom      	:= if(len(aPar)>=20,aPar[20],{})
local aPartic       := if(len(aPar)>=21,aPar[21],{})
local cCodPla    	:= if(len(aDadUsr)>=11,aDadUsr[11],BA3->BA3_CODPLA)
local cOpeOri    	:= if(len(aDadUsr)>=45,aDadUsr[45],BA1->BA1_OPEORI)
local cUrgEmer     	:= getNewPar("MV_PLSCDIU","4,5")
local cHorCir		:= ""
local cCodAti		:= ""
local cCodRda 		:= ""
local cCodInt 		:= ""
local cCodTab 		:= ""
local cChave		:= ""
local dDatAna		:= stod("")
local nPerHE		:= 0
local aCompo		:= {}
local nPosUnd		:= 0
local lAliaEx       := PLSALIASEXI("B0I")
local lBQC_CLAINS   := BQC->(fieldPos("BQC_CLAINS")) > 0
local lBQC_ENTFIL   := BQC->(fieldPos("BQC_ENTFIL")) > 0
local lBD5_TIPADM   := BD5->(fieldPos("BD5_TIPADM")) > 0

local lBD6_SEQIMP   := BD6->(fieldPos("BD6_SEQIMP")) > 0
local lBD6_MATCOB   := BD6->(fieldPos("BD6_MATCOB")) > 0
local lBD6_SALDO    := BD6->(fieldPos("BD6_SALDO")) > 0
local lBD6_TPEVCT   := BD6->(fieldPos("BD6_TPEVCT")) > 0
local lBD6_PRTXPG	:= BD6->(fieldPos("BD6_PRTXPG")) > 0
local lBD6_PEINPT	:= BD6->(fieldPos("BD6_PEINPT")) > 0
local lBD6_VLINPT	:= BD6->(fieldPos("BD6_VLINPT")) > 0

local lBD7_SEQIMP   := BD7->(fieldPos("BD7_SEQIMP")) > 0
local lBD7_CLAINS   := BD7->(fieldPos("BD7_CLAINS")) > 0
local lBD7_NOMUSR   := BD7->(fieldPos("BD7_NOMUSR")) > 0
local lBD7_ESPSOL   := BD7->(fieldPos("BD7_ESPSOL")) > 0
local lBD7_ESPEXE   := BD7->(fieldPos("BD7_ESPEXE")) > 0
local lBD7_TPEVCT   := BD7->(fieldPos("BD7_TPEVCT")) > 0
local lBD7_DTDIGI   := BD7->(fieldPos("BD7_DTDIGI")) > 0
local lBD7_PEINPT	:= BD7->(fieldPos("BD7_PEINPT")) > 0
local lBD7_VLINPT	:= BD7->(fieldPos("BD7_VLINPT")) > 0

local lBY5_VIGINI   := BY5->(fieldPos("BY5_VIGINI")) > 0
local lBY5_VIGFIN   := BY5->(fieldPos("BY5_VIGFIN")) > 0
local nPosNom		:= 0
local nPosMat		:= 0

//exclui movimento contabil
if  nOpc == K_Alterar
	
	cChave := BCI->( BCI_CODOPE + BCI_CODLDP + BCI_CODPEG ) +  (cAlias)->&( cAlias + "_NUMERO+" + cAlias + "_ORIMOV" )
			
	//exclui movimento contabil
	PLSEXMCTB("D", cChave )
	
endIf	

// Gravacao e atualizacao
if ( nOpc == K_Incluir .Or. nOpc == K_Alterar ) .and. ( cTipoGuia == "01" .Or. cGuiRel == "01" )

	if len(aItens) > 0

		nPosPad := PLRETPOS("BE2_CODPAD",aHeadItens,.f.)

		if nPosPad > 0

			cCodPad := aItens[1,nPosPad]

			nPosPro := PLRETPOS("BE2_CODPRO",aHeadItens,.f.)
			cCodPro := aItens[1,nPosPro]

			nPosQtd := PLRETPOS("BE2_QTDPRO",aHeadItens,.f.)
			nQtdPro := aItens[1,nPosQtd]
			
			// Dente e face quando e procedimento de consulta no odontologico
			nPosDF  := PLRETPOS("BE2_DENREG",aHeadItens,.f.)
			cDente	:= iIf(nPosDF > 0,aItens[1,nPosDF],"")
			nPosDF  := PLRETPOS("BE2_DESREG",aHeadItens,.f.)
			cDesDen := iIf(nPosDF > 0,aItens[1,nPosDF],"")

			nPosDF  := PLRETPOS("BE2_FADENT",aHeadItens,.f.)
			cFace   := iIf(nPosDF > 0,aItens[1,nPosDF],"")
			nPosDF  := PLRETPOS("BE2_FACDES",aHeadItens,.f.)
			cDesFac := iIf(nPosDF > 0,aItens[1,nPosDF],"")

			lCodProFound := .t.

		endIf

		nPosPad := PLRETPOS("BE2_STATUS",aHeadItens,.f.)

		if nPosPad > 0
			cStatus := aItens[1,nPosPad]
		endIf

	endIf

	if ! lCodProFound

		if Type('M->BD5_CODPRO') <> "C"
			cCodPro := Subs(GETMV("MV_PLSCDCO"),3,16)
		else
			cCodPro := M->BD5_CODPRO
		endIf

		if Type('M->BD5_CODPAD') <> "C"
			cCodPad := Subs(GETMV("MV_PLSCDCO"),1,2)
		else
			cCodPad := M->BD5_CODPAD
		endIf

	endIf

	cCodPro := cCodPro + Space(16-len(cCodPro))
	cCodPad := cCodPad + Space(02-len(cCodPad))

	aCpoNiv := PLSUpCpoNv(cCodPad,cCodPro,"BD6")

	if !(upper(allTrim(funName())) == "PLSA498" .and. nOpc == K_Alterar)

		//caso insira/altere manualmente uma guia Consulta no Digitação de Contas, a função acaba zerando os valores inseridos pelo usuário
		BD6->(dbSetOrder(1))

		if ! BD6->(msSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))

			BD6->(recLock("BD6",.t.))

		else

			BD6->(recLock("BD6",.f.))

			if BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG) <> &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")

				lAltUsr        := .t.
				cMatrOrig      := BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)
				cMatrNova      := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")
				cMatrCNova     := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_DIGITO")
				cAnoMesBDH     := BD6->(BD6_ANOPAG+BD6_MESPAG)

			endIf

			if cCodPad + cCodPro <> BD6->(BD6_CODPAD+BD6_CODPRO)
				lAltBD7 := .t.
			endIf

		endIf

		for nFor := 1 To len(aCpoNiv)
			&(aCpoNiv[nFor,1]) := (aCpoNiv[nFor,2])
		next

		BD6->BD6_FILIAL := xFilial("BD6")
		BD6->BD6_CODPLA := cCodPla
		BD6->BD6_SEQUEN := "001"
		BD6->BD6_CODPAD := cCodPad
		BD6->BD6_CODPRO := cCodPro

		// Dente e face quando e procedimento de consulta no odontologico
		if !empty(cDente)
			BD6->BD6_DENREG := cDente
			BD6->BD6_DESREG := cDesDen
		endIf

		if !empty(cFace)
			BD6->BD6_FADENT := cFace
			BD6->BD6_FACDES := cDesFac
		endIf

		BD6->BD6_DESPRO := BR8->(Posicione("BR8",1,xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO),"BR8_DESCRI"))

		BD6->BD6_QTDPRO := nQtdPro
		BD6->BD6_ORIMOV := BCL->BCL_CDORIT
		BD6->BD6_NIVEL  := BR8->BR8_NIVEL
		BD6->BD6_STATUS := cStatus
		BD6->BD6_MODCOB := BA3->BA3_MODPAG

		if BQC->(fieldPos("BQC_ENTFIL")) > 0
			BD6->BD6_TIPUSR := if(BG9->BG9_TIPO == "1",BA3->BA3_TIPOUS,iIf(BQC->BQC_ENTFIL == "1","3",BA3->BA3_TIPOUS))
		else
			BD6->BD6_TIPUSR := BA3->BA3_TIPOUS
		endIf

		if lAltUsr .and. BD6->(fieldPos("BD6_MATCOB")) > 0 .and. ! empty(BD6->BD6_MATCOB)

			BD6->BD6_MATCOB := cMatrCNova

			if BD6->BD6_MOTBPG == __aCdCri091[1]
				lDesBBD7        := .t.
				BD6->BD6_BLOPAG := "0"
				BD6->BD6_MOTBPG := ""
				BD6->BD6_DESBPG := ""
			endIf

		endIf

		if BD6->(fieldPos("BD6_REGPAG")) > 0 .and. BE2->(fieldPos("BE2_REGPAG")) > 0
			BD6->BD6_REGPAG := BE2->BE2_REGPAG
		endIf

		if BD6->(fieldPos("BD6_REGCOB")) > 0 .and. BE2->(fieldPos("BE2_REGCOB")) > 0
			BD6->BD6_REGCOB := BE2->BE2_REGCOB
		endIf

		//Campo de valor apresentado nas guias de consulta
		BD6->BD6_VLRAPR := iIf( UppEr(FunName()) == "PLSA498", BD6->BD6_VLRAPR, BE2->BE2_VLRAPR)

		aCposPad := eval( { || DbSelectArea(cAlias), DbStruct() })

		for nForCpo := 1 To len(aCposPad)
			cMacro := ("BD6->BD6_"+Subs(aCposPad[nForCpo,1],5,10))

			if cMacro $ "BD6->BD6_BLOPAG,BD6->BD6_MOTBPG,BD6->BD6_DESBPG"
				Loop
			endIf

			if allTrim(aCposPad[nForCpo,1]) $ PlRtCpoNGrv(nOpc,cAlias,cTipoGuia)
				Loop
			endIf

			if Type(cMacro) <> "U"
				cCampoOri := cAlias+"->"+cAlias+"_"+Subs(aCposPad[nForCpo,1],5,10)
				&(cMacro) := &(cCampoOri)
			endIf
		next

		BD6->BD6_OPEORI := cOpeOri
		BD6->BD6_CHVNIV := BE2->BE2_CHVNIV
		BD6->BD6_NIVAUT := BE2->BE2_NIVAUT
		BD6->BD6_INTERC := if(BA3->BA3_CODEMP==cGrpEmpInt,"1","0")
		BD6->BD6_TIPINT := if(BA3->BA3_CODEMP==cGrpEmpInt,BT5->BT5_TIPOIN,"0")

		aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,if(empty(BD6->BD6_DATPRO),&(cAlias+"->"+cAlias+"_DATPRO"),BD6->BD6_DATPRO),;
							BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,BD6->BD6_SUBESP,BD6->(BD6_CODLOC+BD6_LOCAL),;
							BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"1","1",nil,iIf(!empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(BD6->BD6_TIPGUI==G_REEMBOLSO))

		if aCodTab[1]
			BD6->BD6_CODTAB := aCodTab[3]
			BD6->BD6_ALIATB := aCodTab[4]
		endIf

		// forco a gravação destes campos, pois na guia de consulta nao faz sentido o usuario ter que altera-los
		BD6->BD6_NRAOPE := BD5->BD5_NRAOPE
		BD6->BD6_NRAEMP := BD5->BD5_NRAEMP

		//Verifica o Calculo do Horario Especial.
		if lBD5_TIPADM

			cHorCir := BD5->BD5_HORPRO
			dDatAna	:= BD5->BD5_DATPRO
			cTipAdm := BD5->BD5_TIPADM
			lHorEspec := getNewPar("MV_PLSHESP",.f.) //conceito para pagar horario especial so para urgencia e emergencia

			if !empty(cHorCir)

				BY5->(dbSetOrder(1)) //BY5_FILIAL, BY5_CODIGO, BY5_CODINT, BY5_CODHON, BY5_CODATI
				BF8->(dbSetOrder(1)) //BF8_FILIAL, BF8_CODINT, BF8_CODIGO
				BAS->(dbSetOrder(2))

				cCodAti := getNewPar("MV_PLSGHEP","001")
				cCodRda := BD5->BD5_CODRDA
				cCodInt := BD5->BD5_CODOPE
				cCodLoc := BD5->BD5_CODLOC
				cCodTab := BD6->BD6_CODPAD

				lFlag := .t.

				if lHorEspec

					lFlag := .f.

					if allTrim(cTipAdm) $ allTrim(cUrgEmer)
						lFlag := .t.
					endIf

				endIf

				if lFlag .and. BY5->(msSeek(xFilial("BY5")+cCodRda+cCodInt+cCodTab))

					if BY5->( fieldPos("BY5_VIGINI") ) > 0 .and. BY5->( fieldPos("BY5_VIGFIN") ) > 0

						while BY5->(eof()) .and. BY5->BY5_CODIGO ==  cCodRda .and. BY5->BY5_CODINT == cCodInt .and. allTrim(BY5->BY5_CODHON) == allTrim(cCodTab)

							if  ( (dtos(dDatAna) >= dtos( BY5->BY5_VIGINI )) .Or. empty( BY5->BY5_VIGINI )) .and. ( (dtos(dDatAna) <= dtos( BY5->BY5_VIGFIN )) .Or. empty( BY5->BY5_VIGFIN ))
								cCodAti		:= BY5->BY5_CODATI
								nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)
							endIf

							BY5->(dbSkip())
						endDo

					else
						cCodAti		:= BY5->BY5_CODATI
						nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)
					endIf

				elseIf lFlag .and. BF8->(msSeek(xFilial("BF8")+cCodInt+cCodTab)) .and. !empty(BF8->BF8_CODATI)

					cCodAti		:= BF8->BF8_CODATI
					nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)

				elseIf lFlag .and. BAS->(msSeek(xFilial("BAS")+cCodAti))

					nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)

				else
					nPerHE		:= 0

				endIf

				if existBlock("PLSHRESP")
					nPerHE		:= execBlock("PLSHRESP",.f.,.f.,{nPerHE,dDatAna,cHorCir,cCodTab,.f.,.f.,cCodPad,cCodPro,.f.})
				endIf

				//Caso haja incidencia de H.E. registra a % no campo.
				if nPerHE > 0
					BD6->BD6_PERHES := nPerHE
				endIf

			endIf

		endIf

		if BD6->BD6_STATUS <> '1' .and. !empty(cCodBlo) //Nao Autorizado
			
			BD6->BD6_BLOPAG := "1"
			BD6->BD6_MOTBPG := cCodBlo
			BD6->BD6_DESBPG := cDesBlo

			BD6->BD6_BLOCPA := "1"
			BD6->BD6_MOTBPF := cCodBlo
			BD6->BD6_DESBPF := cDesBlo

		endIf

		if IsInCallStack("PLSA500MOV")
			BD6->BD6_LIBERA := '0'
		endIf

		//tipo de servico
		if lBD6_TPEVCT
			BD6->BD6_TPEVCT := plTpServ(nil, cCodPad, cCodPro, nil,  BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG), BD6->BD6_CODOPE, BD6->BD6_TIPGUI, BD6->BD6_DATPRO, cAlias)
		endIf
		
		//taxa adm		
		nPrTxPag := getTxAdm(cAlias,aDadUsr)
		
		if lBD6_PRTXPG
			BD6->BD6_PRTXPG := nPrTxPag
		endIf

		//inss patronal
		nPerInss := plsPeInPt()
		
		if lBD6_PEINPT
			BD6->BD6_PEINPT := nPerInss
		endIf
		
		if empty(BD6->BD6_SEQIMP)
		
			BD6->BD6_VLTXAP := 0 
		
			if nPrTxPag > 0 .and. BD6->BD6_VLRAPR > 0
				BD6->BD6_VLTXAP := ( BD6->BD6_VLRAPR * nPrTxPag) / 100
			endIf

			if lBD6_VLINPT .and. nPerInss > 0 .and. BD6->BD6_VLRAPR > 0
				BD6->BD6_VLINPT := ( BD6->BD6_VLRAPR * nPerInss) / 100
			endIf
		
		endIf											

		BD6->(msUnLock())
	endIf
	
	if nOpc == K_Incluir .or. lAltBD7

		if lAltBD7

			BD7->(dbSetOrder(1))
			while BD7->(msSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))

				BD7->( recLock("BD7",.f.) )
					BD7->( DbDelete() )
				BD7->( msUnLock() )

			endDo

		endIf

		PLS720IBD7(&(cAlias+"->"+cAlias+"_PACOTE"),BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
					BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",BD6->BD6_SEQUEN,;
					BCL->BCL_CDORIT,BCL->BCL_TIPGUI,BD6->BD6_DATPRO,,,,,,,,aMatCom,aPartic)

	else

		BD7->(dbSetOrder(1))

		if BD7->(msSeek(xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))

			aCompo := PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO)

			while ! BD7->(eof()) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV) == xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))

				BD7->(recLock("BD7",.f.))
				BD7->BD7_OPEUSR := BD6->BD6_OPEUSR
				BD7->BD7_CODEMP := BD6->BD6_CODEMP
				BD7->BD7_MATRIC := BD6->BD6_MATRIC
				BD7->BD7_TIPREG := BD6->BD6_TIPREG
				BD7->BD7_CODEMP := BD6->BD6_CODEMP
				BD7->BD7_CODPLA := BD6->BD6_CODPLA
				BD7->BD7_INTERC := BD6->BD6_INTERC
				BD7->BD7_TIPINT := BD6->BD6_TIPINT
				BD7->BD7_USUINT := BD6->BD6_USUINT
				BD7->BD7_TIPUSR := BD6->BD6_TIPUSR
				BD7->BD7_MODCOB := BA3->BA3_MODPAG
				BD7->BD7_CODESP := BD6->BD6_CODESP
				BD7->BD7_DESESP := Posicione("BAQ",1,xFilial("BAQ")+BAX->BAX_CODINT+BD6->BD6_CODESP,"BAQ_DESCRI")
				BD7->BD7_DATPRO := BD6->BD6_DATPRO
				BD7->BD7_CC     := BD6->BD6_CC

				if lBD7_SEQIMP .and. lBD6_SEQIMP
					BD7->BD7_SEQIMP := BD6->BD6_SEQIMP
				endIf

				BD7->BD7_LOCATE := BD6->BD6_CODLOC + BD6->BD6_LOCAL
				BD7->BD7_CODLOC := BD6->BD6_CODLOC
				BD7->BD7_LOCAL  := BD6->BD6_LOCAL
				
				//Considera o BD6 posicionado!!!
				if lBD7_CLAINS .and. lBQC_CLAINS .and. FindFunction("PLSCLAINS")
					BD7->BD7_CLAINS := PLSCLAINS() 
				endIf

				if lBD7_NOMUSR
					BD7->BD7_NOMUSR := BD6->BD6_NOMUSR
				endIf

				if lDesBBD7
					BD7->BD7_BLOPAG := "0"
					BD7->BD7_MOTBLO := ""
					BD7->BD7_DESBLO := ""
				endIf

				// Se na composição a unidade de medida estiver configurado para calcular Hor. Especial...
				if (nPosUnd := Ascan(aCompo,{|x| allTrim(x[1]) == allTrim(BD7->BD7_CODUNM)})) > 0
				
					if aCompo[nPosUnd,10] == "1" .and. aCompo[nPosUnd,18]
						BD7->BD7_PERHES := BD6->BD6_PERHES
					else
						BD7->BD7_PERHES := 0
					endIf
					
				endIf
				
				if  BD7->BD7_PERCEN > 0  .and. empty(BD6->BD6_SEQIMP)
					BD7->BD7_VLRAPR := ( BD6->BD6_VLRAPR * BD7->BD7_PERCEN ) / 100
					BD7->BD7_VLTXAP := ( BD6->BD6_VLTXAP * BD7->BD7_PERCEN ) / 100
				endIf	
				BD7->BD7_PRTXPG := nPrTxPag
				
				if lBD7_PEINPT
					BD7->BD7_PEINPT := nPerInss
				endIf
				
				if lBD7_VLINPT .and. lBD6_VLINPT
					BD7->BD7_VLINPT := ( BD6->BD6_VLINPT * BD7->BD7_PERCEN ) / 100
				endIf
				
				//tipo de servico
				if lBD7_TPEVCT .and. lBD6_TPEVCT
					BD7->BD7_TPEVCT := BD6->BD6_TPEVCT
				endIf
				
				if lBD7_DTDIGI
					BD7->BD7_DTDIGI := BD6->BD6_DTDIGI
				endIf

				BD7->(msUnLock())
				
				//guarda total do bd7 para posterior conferencia
				if BD7->BD7_PERCEN > 0
					getTotBD7(aMatTOTBD7)
				endIf	

			BD7->(dbSkip())
			endDo

		endIf

	endIf

	if existBlock("P720GRVG")
		execBlock("P720GRVG",.f.,.f.,{xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")),nOpc,'1'})//de onde foi chamado o pto de entrada
	endIf
	
elseIf ( nOpc == K_Incluir .Or. nOpc == K_Alterar ) .and. ( cTipoGuia $ "02,03" .Or. cGuiRel $ "02,03" )

	DbSelectArea(cAlias)

	recLock(cAlias,.f.)

	if Type('oBrwBD6') == "O"

		nPosQtd := PLRETPOS("BD6_QTDPRO",oBrwBD6:aHeader)

		aEval(oBrwBD6:aCols,{|x| if(!x[len(oBrwBD6:aHeader)+1],nQtdTot += x[nPosQtd],nil) })

		&(cAlias+"->"+cAlias+"_QTDEVE") := nQtdTot

	elseIf Type('oBrwPro') == "O"

		nPosQtd := PLRETPOS("BE2_QTDPRO",oBrwPro:aHeader)

		aEval(oBrwPro:aCols,{|x| if(!x[len(oBrwPro:aHeader)+1],nQtdTot += x[nPosQtd],nil) })

		&(cAlias+"->"+cAlias+"_QTDEVE") := nQtdTot

	endIf

	msUnLock()

	//TODO - otimizar este passo... ele sempre deleta todos os BYT
	if len(aColsDF) > 0 .and. cTipoGuia == '02'

		BYT->( dbSetOrder(1) )
		BYT->(msSeek(xFilial("BYT")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)+cNumGui))

		while ! BYT->(eof()) .and. BYT->(BYT_FILIAL + BYT_CODOPE + BYT_CODLDP + BYT_CODPEG + BYT_NUMERO) == xFilial("BYT")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)+cNumGui

			BYT->(recLock("BYT",.f.))
				BYT->(DbDelete())
			BYT->(msUnLock())

			BYT->(dbSkip())
		endDo

		for nFor := 1 To len(aColsDF)

			if BD6->(msSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")+aColsDF[nFor,PLRETPOS("BYT_SEQUEN",aHeaderDF)])))

				if aColsDF[nFor][len(aColsDF[nFor])] == .f.

					BYT->( dbSetOrder(1) )

					if ! BYT->(msSeek(xFilial("BYT")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)+cNumGui+aColsDF[nFor,PLRETPOS("BYT_SEQUEN",aHeaderDF)]+aColsDF[nFor,PLRETPOS("BYT_CODIGO",aHeaderDF)] ))
						BYT->(recLock("BYT",.t.))
					else
						BYT->(recLock("BYT",.f.))
					endIf

					BYT->BYT_FILIAL := xFilial("BYT")
					BYT->BYT_CODOPE := aColsDF[nFor,PLRETPOS("BYT_CODOPE",aHeaderDF)]
					BYT->BYT_CODLDP := aColsDF[nFor,PLRETPOS("BYT_CODLDP",aHeaderDF)]
					BYT->BYT_CODPEG := aColsDF[nFor,PLRETPOS("BYT_CODPEG",aHeaderDF)]
					BYT->BYT_NUMERO := cNumGui
					BYT->BYT_SEQUEN := aColsDF[nFor,PLRETPOS("BYT_SEQUEN",aHeaderDF)]
					BYT->BYT_CODIGO := aColsDF[nFor,PLRETPOS("BYT_CODIGO",aHeaderDF)]
					BYT->BYT_DESCRI := aColsDF[nFor,PLRETPOS("BYT_DESCRI",aHeaderDF)]
					BYT->BYT_TIPO   := aColsDF[nFor,PLRETPOS("BYT_TIPO",aHeaderDF)]
					BYT->BYT_SEGMEN := aColsDF[nFor,PLRETPOS("BYT_SEGMEN",aHeaderDF)]
					BYT->BYT_DESSEG := aColsDF[nFor,PLRETPOS("BYT_DESSEG",aHeaderDF)]
					BYT->BYT_M_ARCO := aColsDF[nFor,PLRETPOS("BYT_M_ARCO",aHeaderDF)]
					BYT->BYT_DESARC := aColsDF[nFor,PLRETPOS("BYT_DESARC",aHeaderDF)]
					BYT->BYT_CODPAD := aColsDF[nFor,PLRETPOS("BYT_CODPAD",aHeaderDF)]
					BYT->BYT_CODPSA := aColsDF[nFor,PLRETPOS("BYT_CODPSA",aHeaderDF)]
					BYT->BYT_FACES  := aColsDF[nFor,PLRETPOS("BYT_FACES",aHeaderDF)]

					BYT->(msUnLock())

				endIf
			endIf
		next
	endIf

	if cTipoGuia $ "03#05"

		BE4->(recLock("BE4",.f.))
			BE4->BE4_CODOPE := BCI->BCI_CODOPE
			BE4->BE4_CODLDP := BCI->BCI_CODLDP
			BE4->BE4_CODPEG := BCI->BCI_CODPEG
			BE4->BE4_NUMERO := cNumGui
			BE4->BE4_ORIMOV := cOriMov
			BE4->BE4_SITUAC := iIf(lAliaEx,"3","1") // Se existir tela Nova Resumo - Bloqueia
		BE4->(msUnLock())

	endIf

	if PLSALIASEXI("B43") .and. Type('aColsB43') <> 'U' .and. Type('aHeaderB43') <> 'U' .and. Type('aVetTrabB43') <> 'U'

		aChaveGen := {}

		aadd(aChaveGen,{"B43_CODOPE",BCI->BCI_CODOPE})
		aadd(aChaveGen,{"B43_CODLDP",BCI->BCI_CODLDP})
		aadd(aChaveGen,{"B43_CODPEG",BCI->BCI_CODPEG})
		aadd(aChaveGen,{"B43_NUMERO",cNumGui})
		aadd(aChaveGen,{"B43_ORIMOV",cOriMov})

		PLUPTCOLS("B43",aColsB43,aHeaderB43,aVetTrabB43,nOpc,aChaveGen,.t.)

	endIf

	BD6->(dbSetOrder(1))
	if BD6->(msSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))

		if ! lAltUsr .and. BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG) <> &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")

			lAltUsr    := .t.

			cMatrOrig  := BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)

			cMatrNova  := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")
			cMatrCNova := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_DIGITO")

			cAnoMesBDH := BD6->(BD6_ANOPAG+BD6_MESPAG)

		endIf

		while ! BD6->(eof()) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))

			lDesBBD7 := .f.

			BR8->(dbSetOrder(1))
			BR8->(msSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO)))

			aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,if(empty(BD6->BD6_DATPRO),&(cAlias+"->"+cAlias+"_DATPRO"),BD6->BD6_DATPRO),;
								BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,"",BD6->(BD6_CODLOC+BD6_LOCAL),;
								iIf(empty(BD6->BD6_DATPRO),&(cAlias+"->"+cAlias+"_DATPRO"),BD6->BD6_DATPRO),"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"1","1",;
								nil,iIf(!empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(BD6->BD6_TIPGUI==G_REEMBOLSO))

			BD6->(recLock("BD6",.f.))

			aCposPad := eval( { || DbSelectArea(cAlias), DbStruct() })

			for nForCpo := 1 To len(aCposPad)

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_HORPRO"
					if ! empty(BD6->BD6_HORPRO)
						Loop
					endIf
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_QUACOB"
					Loop
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_GUIACO"
					Loop
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_BLOPAG"
					Loop
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_MOTBPG"
					Loop
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_DESBPG"
					Loop
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_VLRAPR"
					Loop
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_STATUS"
					if ! empty(BD6->BD6_STATUS)
						Loop
					endIf
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_DATPRO"
					if ! empty(BD6->BD6_DATPRO)
						Loop
					endIf
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_CODESP"
					if ! empty(BD6->BD6_CODESP)
						Loop
					endIf
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ PlRtCpoNGrv(nOpc,cAlias,cTipoGuia)
					Loop
				endIf

				cMacro := ("BD6->BD6_" + subs(aCposPad[nForCpo,1],5,10))

				if Type(cMacro) <> "U"
					cCampoOri := cAlias+"->" + cAlias + "_" + subs(aCposPad[nForCpo,1],5,10)
					&(cMacro) := &(cCampoOri)
				endIf

			next

			if lAltUsr .and. lBD6_MATCOB .and. ! empty(BD6->BD6_MATCOB)

				BD6->BD6_MATCOB := cMatrCNova

				if BD6->BD6_MOTBPG == __aCdCri091[1]

					lDesBBD7        := .t.

					BD6->BD6_BLOPAG := "0"
					BD6->BD6_MOTBPG := ""
					BD6->BD6_DESBPG := ""

				endIf
			endIf

			if aCodTab[1]
				BD6->BD6_CODTAB := aCodTab[3]
				BD6->BD6_ALIATB := aCodTab[4]
			endIf

			//Verifica o Calculo do Horario Especial.
			if lBD5_TIPADM

				cHorCir 	:= BD5->BD5_HORPRO
				dDatAna		:= BD5->BD5_DATPRO
				cTipAdm 	:= BD5->BD5_TIPADM
				lHorEspec 	:= getNewPar("MV_PLSHESP",.f.) //conceito para pagar horario especial so para urgencia e emergencia

				if !empty(cHorCir)

					BY5->(dbSetOrder(1)) //BY5_FILIAL, BY5_CODIGO, BY5_CODINT, BY5_CODHON, BY5_CODATI
					BF8->(dbSetOrder(1)) //BF8_FILIAL, BF8_CODINT, BF8_CODIGO
					BAS->(dbSetOrder(2))

					cCodAti := getNewPar("MV_PLSGHEP","001")
					cCodRda := BD5->BD5_CODRDA
					cCodLoc := BD5->BD5_CODLOC
					cCodInt := BD5->BD5_CODOPE
					cCodTab := BD6->BD6_CODTAB

					lFlag := .t.
					if lHorEspec
						lFlag := .f.
						if allTrim(cTipAdm) $ allTrim(cUrgEmer)
							lFlag := .t.
						endIf
					endIf

					if lFlag .and. BY5->(msSeek(xFilial("BY5")+cCodRda+cCodInt+cCodTab))

						if lBY5_VIGINI .and. lBY5_VIGFIN

							while BY5->BY5_CODIGO ==  cCodRda .and. BY5->BY5_CODINT == cCodInt .and. allTrim(BY5->BY5_CODHON) == allTrim(cCodTab)

								if  ( (dtos(dDatAna) >= dtos( BY5->BY5_VIGINI )) .Or. empty( BY5->BY5_VIGINI )) .and. ( (dtos(dDatAna) <= dtos( BY5->BY5_VIGFIN )) .Or. empty( BY5->BY5_VIGFIN ))
									cCodAti		:= BY5->BY5_CODATI
									nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)
								endIf
								BY5->(dbSkip())
							endDo
						else
							cCodAti		:= BY5->BY5_CODATI
							nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)
						endIf

					elseIf lFlag .and. BF8->(msSeek(xFilial("BF8")+cCodInt+cCodTab)) .and. !empty(BF8->BF8_CODATI)

						cCodAti		:= BF8->BF8_CODATI
						nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)

					elseIf lFlag .and. BAS->(msSeek(xFilial("BAS")+cCodAti))

						nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)

					else

						nPerHE		:= 0

					endIf

					if existBlock("PLSHRESP")
						nPerHE		:= execBlock("PLSHRESP",.f.,.f.,{nPerHE,dDatAna,cHorCir,cCodTab,.f.,.f.,cCodPad,cCodPro,.f.})
					endIf

					//Caso haja incidencia de H.E. registra a % no campo.
					if nPerHE > 0
						BD6->BD6_PERHES := nPerHE
					endIf

				endIf

			endIf

			BD6->BD6_MODCOB := BA3->BA3_MODPAG

			if lBQC_ENTFIL
				BD6->BD6_TIPUSR := if(BG9->BG9_TIPO=="1",BA3->BA3_TIPOUS,if(BQC->BQC_ENTFIL=="1","3",BA3->BA3_TIPOUS))
			else
				BD6->BD6_TIPUSR := BA3->BA3_TIPOUS
			endIf

			BD6->BD6_INTERC := if(BA3->BA3_CODEMP == cGrpEmpInt,"1","0")
			BD6->BD6_TIPINT := if(BA3->BA3_CODEMP == cGrpEmpInt,BT5->BT5_TIPOIN,"0")
			BD6->BD6_OPEORI := cOpeOri
			BD6->BD6_CODPLA := cCodPla

			if BD6->BD6_STATUS <> '1' .and. !empty(cCodBlo) //Nao Autorizado
				
				BD6->BD6_BLOPAG := "1"
				BD6->BD6_MOTBPG := cCodBlo
				BD6->BD6_DESBPG := cDesBlo

				BD6->BD6_BLOCPA := "1"
				BD6->BD6_MOTBPF := cCodBlo
				BD6->BD6_DESBPF := cDesBlo
				
			endIf

			if isInCallStack("PLSA500MOV")
				BD6->BD6_LIBERA := '0'
			endIf

			if lBD6_SALDO .and. BD6->BD6_LIBERA == '1'
				BD6->BD6_SALDO := BD6->BD6_QTDPRO
			endIf

			//tipo de servico
			if lBD6_TPEVCT
				BD6->BD6_TPEVCT := plTpServ(nil, BD6->BD6_CODPAD, BD6->BD6_CODPRO, nil,  BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG), BD6->BD6_CODOPE, BD6->BD6_TIPGUI, BD6->BD6_DATPRO, cAlias)
			endIf
			
			//taxa adm
			nPrTxPag := getTxAdm(cAlias,aDadUsr)
			
			if lBD6_PRTXPG
				BD6->BD6_PRTXPG := nPrTxPag
			endIf
			
			//inss patronal
			nPerInss := plsPeInPt()

			if lBD6_PEINPT
				BD6->BD6_PEINPT := nPerInss
			endIf
			
			if empty(BD6->BD6_SEQIMP)
			
				BD6->BD6_VLTXAP := 0 
			
				if nPrTxPag > 0 .and. BD6->BD6_VLRAPR > 0
					BD6->BD6_VLTXAP := ( BD6->BD6_VLRAPR * nPrTxPag) / 100
				endIf
				
				if lBD6_VLINPT .and. nPerInss > 0 .and. BD6->BD6_VLRAPR > 0
					BD6->BD6_VLINPT := ( BD6->BD6_VLRAPR * nPerInss) / 100
				endIf
				
			endIf						
			 
			BD6->(msUnLock())

			if nOpc == K_Incluir

				// so entra aqui uma vez, para fins de otimizacao
				if  Type('oBrwBD7') == "O" .and. len(aUniAti) == 0

					_aColsBD7 := oBrwBD7:RetAcols()
					_nPosSeq  := PLRETPOS("BD7_SEQUEN",oBrwBD7:aHeader,.f.)
					_nPosUni  := PLRETPOS("BD7_CODUNM",oBrwBD7:aHeader,.f.)
					_nPosLan  := PLRETPOS("BD7_NLANC" ,oBrwBD7:aHeader,.f.)

					if _nPosSeq > 0 .and. _nPosUni > 0 .and. _nPosLan > 0

						for nI := 1 to len(_aColsBD7)

							//se nao estah deletado
							if !_aColsBD7[nI][len(_aColsBD7[nI])]
								aadd(aUniAti,{_aColsBD7[nI][_nPosSeq],_aColsBD7[nI][_nPosUni],_aColsBD7[nI][_nPosLan]})
							endIf

						next

					endIf

				endIf

				PLS720IBD7(&(cAlias+"->"+cAlias+"_PACOTE"),BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
							BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",;
							BD6->BD6_SEQUEN,BCL->BCL_CDORIT,BCL->BCL_TIPGUI,BD6->BD6_DATPRO,nil,nil,aUniAti,nil,nil,nil,cCodpla,aMatCom,aPartic)
			else

				BD7->(dbSetOrder(1))

				if BD7->(msSeek(xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")+BD6->BD6_SEQUEN)))

					aCompo := PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO)

					while ! BD7->(eof()) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")+BD6->BD6_SEQUEN)

						BD7->(recLock("BD7",.f.))

						BD7->BD7_OPEUSR := BD6->BD6_OPEUSR
						BD7->BD7_CODEMP := BD6->BD6_CODEMP
						BD7->BD7_MATRIC := BD6->BD6_MATRIC
						BD7->BD7_TIPREG := BD6->BD6_TIPREG
						BD7->BD7_CODEMP := BD6->BD6_CODEMP
						BD7->BD7_CONEMP := BD6->BD6_CONEMP
						BD7->BD7_VERCON := BD6->BD6_VERCON
						BD7->BD7_SUBCON := BD6->BD6_SUBCON
						BD7->BD7_VERSUB := BD6->BD6_VERSUB
						BD7->BD7_CODPLA := BD6->BD6_CODPLA
						BD7->BD7_INTERC := BD6->BD6_INTERC
						BD7->BD7_TIPINT := BD6->BD6_TIPINT
						BD7->BD7_USUINT := BD6->BD6_USUINT
						BD7->BD7_TIPUSR := BD6->BD6_TIPUSR
						BD7->BD7_LIBERA := BD6->BD6_LIBERA
						BD7->BD7_MODCOB := BA3->BA3_MODPAG

						//ATENCAO!! TEM QUE SER ASSIM POIS O CARA PODE IR LA NO BD7 E MUDAR A ESPECIALIDADE DO PRESTADOR
						//NAO POSSO SEMPRE LIMPAR O BD7 POIS O VALOR DA US PODE ESTAR RELACIONADO A ESPECIALIADE
						//E EVENTUALMENTE O USUARIO VAI ALTERAR A ESPECIALIDADE
						//ANALISAR FUTURAMENTE

						if empty(BD7->BD7_CODESP)
							BD7->BD7_CODESP := BD6->BD6_CODESP
						endIf

						BD7->BD7_DESESP := Posicione("BAQ",1,xFilial("BAQ")+BAX->BAX_CODINT+BD7->BD7_CODESP,"BAQ_DESCRI")
						BD7->BD7_DATPRO := BD6->BD6_DATPRO
						BD7->BD7_CC     := BD6->BD6_CC

						if lBD7_SEQIMP .and. lBD6_SEQIMP
							BD7->BD7_SEQIMP := BD6->BD6_SEQIMP
						endIf

						if lBD7_CLAINS .and. lBQC_CLAINS .and. FindFunction("PLSCLAINS")
							BD7->BD7_CLAINS := PLSCLAINS() //Considera o BD6 posicionado!!!
						endIf

						if lBD7_NOMUSR
							BD7->BD7_NOMUSR := BD6->BD6_NOMUSR
						endIf

						BD7->BD7_LOCATE := BD6->BD6_CODLOC + BD6->BD6_LOCAL
						BD7->BD7_CODLOC := BD6->BD6_CODLOC
						BD7->BD7_LOCAL  := BD6->BD6_LOCAL

						if lDesBBD7
							BD7->BD7_BLOPAG := "0"
							BD7->BD7_MOTBLO := ""
							BD7->BD7_DESBLO := ""
						endIf

						if lBD7_ESPSOL
							BD7->BD7_ESPSOL := BD6->BD6_ESPSOL
						endIf

						if lBD7_ESPEXE .and. (empty(BD7->BD7_ESPEXE) .or. BD6->BD6_CDPFRE == BD7->BD7_CDPFPR)
							BD7->BD7_ESPEXE := BD6->BD6_ESPEXE
						endIf

						// Se na composição a unidade de medida estiver configurado para calcular Hor. Especial...
						if (nPosUnd := Ascan(aCompo,{|x| allTrim(x[1]) == allTrim(BD7->BD7_CODUNM)})) > 0

							if aCompo[nPosUnd,10] == "1" .and. aCompo[nPosUnd,18]
								BD7->BD7_PERHES := BD6->BD6_PERHES
							else
								BD7->BD7_PERHES := 0
							endIf

						endIf

						if BD7->BD7_PERCEN > 0 .and. empty(BD6->BD6_SEQIMP)
							BD7->BD7_VLRAPR := ( BD6->BD6_VLRAPR * BD7->BD7_PERCEN ) / 100
							BD7->BD7_VLTXAP := ( BD6->BD6_VLTXAP * BD7->BD7_PERCEN ) / 100
						endIf
						BD7->BD7_PRTXPG := nPrTxPag
						
						if lBD7_PEINPT
							BD7->BD7_PEINPT := nPerInss
						endIf
						
						if lBD7_VLINPT .and. lBD6_VLINPT
							BD7->BD7_VLINPT := ( BD6->BD6_VLINPT * BD7->BD7_PERCEN ) / 100
						endIf
					
						//tipo de servico
						if lBD7_TPEVCT .and. lBD6_TPEVCT
							BD7->BD7_TPEVCT := BD6->BD6_TPEVCT
						endIf

						if lBD7_DTDIGI
							BD7->BD7_DTDIGI := BD6->BD6_DTDIGI
						endIf

						BD7->(msUnLock())
						
						//guarda total do bd7 para posterior conferencia
						if BD7->BD7_PERCEN > 0
							getTotBD7(aMatTOTBD7)
						endIf	

					BD7->(dbSkip())
					endDo

				endIf
				
			endIf
			
			//verifica se o total do BD7 esta igual ao BD6 e ajusta
			if len(aMatTOTBD7) > 0
				setAjuGUI(aMatTOTBD7)
			endIf	

			if existBlock("P720GRVG")
				execBlock("P720GRVG",.f.,.f.,{xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")),nOpc,'2'})//de onde foi chamado o pto de entrada
			endIf

		BD6->(dbSkip())
		endDo

	endIf

elseIf nOpc == K_Excluir .and. ( cTipoGuia $ "01,02,03,04,05,06,10" .Or. cGuiRel $ "01,02,03,04,05,06,10" )


	BD6->(dbSetOrder(1))

	while BD6->(msSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+cNumGui+cOriMov)))
		BD6->(recLock("BD6",.f.))
		BD6->(DbDelete())
		BD6->(msUnLock())
	endDo

	BD7->(dbSetOrder(1))
	while BD7->(msSeek(xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+cNumGui+cOriMov)))
		BD7->(recLock("BD7",.f.))
		BD7->(DbDelete())
		BD7->(msUnLock())
	endDo

	if PlsAliasExi("B43")
		B43->(dbSetOrder(1))
		while B43->(msSeek(xFilial("B43")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+cNumGui+cOriMov)))
			B43->(recLock("B43",.f.))
			B43->(DbDelete())
			B43->(msUnLock())
		endDo
	endIf

	if PlsAliasExi("B11")
		B11->(dbSetOrder(1))
		while B11->(msSeek(xFilial("B11")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+cNumGui+cOriMov)))
			B11->(recLock("B11",.f.))
			B11->(DbDelete())
			B11->(msUnLock())
		endDo
	endIf

elseIf ( nOpc == K_Cancel .Or. nOpc == K_Desbloq .Or. nOpc == K_Bloqueio )
	

	cChaveBDH := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+;
				 &(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_ANOPAG")+&(cAlias+"->"+cAlias+"_MESPAG")+&(cAlias+"->"+cAlias+"_SEQPF")

	BDH->(dbSetOrder(3))
	if BDH->(DbSeek(xFilial("BDH")+cChaveBDH))
		
		PLSM180Del() //Se esta consolidado exclui todos as ligacoes de eventos relativos a esta consolidacao
		
		BDH->(recLock("BDH",.f.)) //Exclui a consolidacao referente a guia atual e a outras que estajam ligadas
			BDH->(DbDelete())
		BDH->(msUnLock())
		
	endIf

	if nOpc == K_Desbloq //Desbloqueio pode refazer competencia de guia...
	
		if getNewPar("MV_PLMDTPB","0") == "0"
			aRetAux := PLSXVLDCAL(dDataBase,PLSINTPAD(),.t.,"","")
		else
			aRetAux := PLSXVLDCAL(&(cAlias+"->"+cAlias+"_DATPRO"),PLSINTPAD(),.t.,"","")
		endIf
		
	endIf
	//------------------------------------------------
	// Ponto de Entrada para tratamento da data de competencia no momento do  desbloqueio
	//------------------------------------------------
	if existBlock("PL720COMPE")
		aRetAux := execBlock("PL720COMPE",.f.,.f.,{aRetAux,&(cAlias+"->"+cAlias+"_DATPRO"),&(cAlias+"->"+cAlias+"_ANOPAG"),&(cAlias+"->"+cAlias+"_MESPAG")})
	endIf
	
	DbSelectArea(cAlias)
	recLock(cAlias,.f.)

	if nOpc == K_Cancel
	
		&(cAlias+"->"+cAlias+"_SITUAC") := "2" //Cancelado
		
	elseIf nOpc == K_Desbloq
	
		&(cAlias+"->"+cAlias+"_SITUAC") := "1" //Ativo
		&(cAlias+"->"+cAlias+"_MOTBLO") := ""  // limpa codigo do bloqueio

	elseIf nOpc == K_Bloqueio
		&(cAlias+"->"+cAlias+"_SITUAC") := "3" //Bloqueado
	endIf

	if nOpc == K_Desbloq .and. aRetAux[1]
		&(cAlias+"->"+cAlias+"_ANOPAG") := aRetAux[4]
		&(cAlias+"->"+cAlias+"_MESPAG") := aRetAux[5]
	endIf

	if nOpc == K_Bloqueio .and. &(cAlias+"->(fieldPos('"+cAlias+"_MOTBLO'))") > 0
		&(cAlias+"->"+cAlias+"_MOTBLO") := cMotBlo
	endIf

	msUnLock()

	BD6->(dbSetOrder(1))
	if BD6->(msSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))
	
		while ! BD6->(eof()) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))
									
			BD6->(recLock("BD6",.f.))
			
			if nOpc == K_Cancel
			
				BD6->BD6_SITUAC := "2" //Cancelado
				
			elseIf nOpc == K_Desbloq
			
				BD6->BD6_SITUAC := "1" //Ativo
				
				if aRetAux[1]
					BD6->BD6_ANOPAG := aRetAux[4]
					BD6->BD6_MESPAG := aRetAux[5]
				endIf
				
			elseIf nOpc == K_Bloqueio
			
				BD6->BD6_SITUAC := "3" //Bloqueado
				
			endIf
			BD6->(msUnLock())

			//Retorna o saldo: 1=Digitacao;2=Conferencia;3=Pronta;4=Faturada
			if nOpc == K_Cancel .and. BD6->BD6_FASE == '3'
				setRetSaldo(cAlias, cTipoGuia, .t.)
			endIf	

		BD6->(dbSkip())
		endDo
	endIf

	BD7->(dbSetOrder(1))
	
	if BD7->(msSeek(xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))
	
		while ! BD7->(eof()) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV) == xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))

			BD7->(recLock("BD7",.f.))
			
			if nOpc == K_Cancel
			
				BD7->BD7_SITUAC := "2" //Cancelado
				
			elseIf nOpc == K_Desbloq
			
				BD7->BD7_SITUAC := "1" //Ativo
				
				if aRetAux[1]
				
					BD7->BD7_ANOPAG := aRetAux[4]
					BD7->BD7_MESPAG := aRetAux[5]
					
				endIf
				
			elseIf nOpc == K_Bloqueio
			
				BD7->BD7_SITUAC := "3" //Bloqueado
				
			endIf
			
			BD7->(msUnLock())

		BD7->(dbSkip())
		endDo
		
	endIf
	
	if (nOpc == K_Desbloq .OR. nOpc == K_Bloqueio) .and. getNewPar("MV_PLATIOD","0") == "1" .and. getNewPar("MV_PLADPAG","0") == "1"
	
		PLS90CRDB(	&(cAlias+"->"+cAlias+"_OPERDA"),&(cAlias+"->"+cAlias+"_CODRDA"),&(cAlias+"->"+cAlias+"_CODLDP"),&(cAlias+"->"+cAlias+"_CODPEG"),&(cAlias+"->"+cAlias+"_NUMERO"),;
					&(cAlias+"->"+cAlias+"_OPEUSR"),&(cAlias+"->"+cAlias+"_CODEMP"),&(cAlias+"->"+cAlias+"_MATRIC"),&(cAlias+"->"+cAlias+"_TIPREG"),&(cAlias+"->"+cAlias+"_CONEMP"),;
					&(cAlias+"->"+cAlias+"_VERCON"),getNewPar("MV_PLCDADD","900"),nOpc)
	endIf
	
	if BD5->(BD5_FILIAL+BD5_CODOPE+BD5_CODLDP+BD5_CODPEG) <> xFilial("BD5")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG)
		BD5->(dbSetOrder(3))//BD5_FILIAL+BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_SITUAC+BD5_FASE
		BD5->(msSeek(xFilial("BD5")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG)))
	endIf

elseIf ( nOpc == K_Incluir .Or. nOpc == K_Alterar ) .and. ( cTipoGuia $ "04" .Or. cGuiRel $ "04" )

	DbSelectArea(cAlias)

	recLock(cAlias,.f.)

	if Type('oBrwPro') == "O"

		nPosQtd := PLRETPOS("B45_QTDPRO",oBrwPro:aHeader)

		aEval(oBrwPro:aCols,{|x| if(!x[len(oBrwPro:aHeader)+1],nQtdTot += x[nPosQtd],nil) })

		&(cAlias+"->"+cAlias+"_QTDEVE") := nQtdTot

	endIf

	msUnLock()

	BD6->(dbSetOrder(1))
	if BD6->(msSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))

		if ! lAltUsr .and. BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG) <> &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")

			lAltUsr    := .t.
			cMatrOrig  := BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)
			cMatrNova  := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")
			cMatrCNova := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_DIGITO")
			cAnoMesBDH := BD6->(BD6_ANOPAG+BD6_MESPAG)

		endIf

		while ! BD6->(eof()) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))

			BR8->(dbSetOrder(1))
			BR8->(msSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO)))

			aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,;
								BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,"",BD6->(BD6_CODLOC+BD6_LOCAL),;
								BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"1","1",nil,iIf(!empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(BD6->BD6_TIPGUI==G_REEMBOLSO))

			BD6->(recLock("BD6",.f.))

			aCposPad := eval( { || DbSelectArea(cAlias), DbStruct() })

			for nForCpo := 1 To len(aCposPad)

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_HORPRO"
					if ! empty(BD6->BD6_HORPRO)
						Loop
					endIf
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_BLOPAG"
					Loop
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_MOTBPG"
					Loop
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_DESBPG"
					Loop
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_VLRAPR"
					Loop
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_DATPRO"
					if ! empty(BD6->BD6_DATPRO)
						Loop
					endIf
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ PlRtCpoNGrv(nOpc,cAlias,cTipoGuia)
					Loop
				endIf

				cMacro := ("BD6->BD6_"+Subs(aCposPad[nForCpo,1],5,10))

				if Type(cMacro) <> "U"
					cCampoOri := cAlias+"->"+cAlias+"_"+Subs(aCposPad[nForCpo,1],5,10)
					&(cMacro) := &(cCampoOri)
				endIf

			next

			if aCodTab[1]
				BD6->BD6_CODTAB := aCodTab[3]
				BD6->BD6_ALIATB := aCodTab[4]
			endIf

			BD6->BD6_MODCOB := BA3->BA3_MODPAG

			if lBQC_ENTFIL
				BD6->BD6_TIPUSR := if(BG9->BG9_TIPO=="1",BA3->BA3_TIPOUS,if(BQC->BQC_ENTFIL=="1","3",BA3->BA3_TIPOUS))
			else
				BD6->BD6_TIPUSR := BA3->BA3_TIPOUS
			endIf

			BD6->BD6_INTERC := if(BA3->BA3_CODEMP==cGrpEmpInt,"1","0")
			BD6->BD6_TIPINT := if(BA3->BA3_CODEMP==cGrpEmpInt,BT5->BT5_TIPOIN,"0")
			BD6->BD6_OPEORI := cOpeOri
			BD6->BD6_CODPLA := cCodPla

			if BD6->BD6_STATUS <> '1' .and. !empty(cCodBlo) //Nao Autorizado
				
				BD6->BD6_BLOPAG := "1"
				BD6->BD6_MOTBPG := cCodBlo
				BD6->BD6_DESBPG := cDesBlo

				BD6->BD6_BLOCPA := "1"
				BD6->BD6_MOTBPF := cCodBlo
				BD6->BD6_DESBPF := cDesBlo
				
			endIf

			if len(aItens) > 0
			
				nPosMat := PLRETPOS("B45_MATRIC",aHeadItens,.f.)
				
				if nPosMat > 0
				
					BD6->BD6_MATRIC := SubStr(aItens[1,nPosMat], 9, 6)
					
					BA1->( dbSetOrder(2) ) //BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO
					if BA1->( msSeek( xFilial("BA1")+aItens[1,nPosMat] ) )
						BD6->BD6_MATANT:=BA1->BA1_MATANT
					endIf
					
				endIf

				nPosNom := PLRETPOS("B45_NOMEBE",aHeadItens,.f.)

				if nPosNom > 0
					BD6->BD6_NOMUSR := aItens[1,nPosNom]
				endIf

			endIf

			//tipo de servico
			if lBD6_TPEVCT
				BD6->BD6_TPEVCT := plTpServ(nil, BD6->BD6_CODPAD, BD6->BD6_CODPRO, nil,  BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG), BD6->BD6_CODOPE, BD6->BD6_TIPGUI, BD6->BD6_DATPRO, cAlias)
			endIf
			
			//taxa adm
			nPrTxPag := getTxAdm(cAlias,aDadUsr)
			
			if lBD6_PRTXPG
				BD6->BD6_PRTXPG := nPrTxPag
			endIf

			//inss patronal
			nPerInss := plsPeInPt()
	
			if lBD6_PEINPT
				BD6->BD6_PEINPT := nPerInss
			endIf

			if empty(BD6->BD6_SEQIMP)
			
				BD6->BD6_VLTXAP := 0 
			
				if nPrTxPag > 0 .and. BD6->BD6_VLRAPR > 0
					BD6->BD6_VLTXAP := ( BD6->BD6_VLRAPR * nPrTxPag) / 100
				endIf
				
				if lBD6_VLINPT .and. nPerInss > 0 .and. BD6->BD6_VLRAPR > 0
					BD6->BD6_VLINPT := ( BD6->BD6_VLRAPR * nPerInss) / 100
				endIf
			
			endIf
			
			BD6->(msUnLock())

			if &(cAlias+"->(fieldPos('"+cAlias+"_REGATE'))") > 0 .and. &(cAlias+"->(fieldPos('"+cAlias+"_GUIINT'))") > 0 .and. &(cAlias+"->(fieldPos('"+cAlias+"_REGFOR'))") > 0

				cMatricUsr := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_DIGITO")

				_uVar := PLSUSRINTE(cMatricUsr,BD6->BD6_DATPRO,BD6->BD6_HORPRO,.t.,.f.,cAlias)

				aArea := getArea()
				DbSelectArea(cAlias)

				recLock(cAlias,.f.)

				if valType(_uVar) == "A"

					if len(_uVar) > 0
						&(cAlias+"->"+cAlias+"_REGATE") := iIf(_uVar[1],"1","2")
						if &(cAlias+"->"+cAlias+"_REGATE") == "1" .and. empty(&(cAlias+"->"+cAlias+"_GUIINT"))
							&(cAlias+"->"+cAlias+"_GUIINT") := _uVar[2]+_uVar[3]+_uVar[4]+_uVar[5]
						endIf
					else
						&(cAlias+"->"+cAlias+"_REGATE") := "2"
					endIf

				else

					&(cAlias+"->"+cAlias+"_REGATE") := iIf(_uVar,"1","2")

					if &(cAlias+"->"+cAlias+"_REGATE") == "1" .and. empty(&(cAlias+"->"+cAlias+"_GUIINT"))
						&(cAlias+"->"+cAlias+"_GUIINT") := "N/A"
					endIf

				endIf

				msUnLock()

				restArea(aArea)
			endIf

			// Grava os BD7 com base nos B47
			PLSB47BD7(aHeadB47,aColsB47,BD6->(BD6_CODPAD+BD6_CODPRO))

		BD6->(dbSkip())
		endDo

	endIf

elseIf ( nOpc == K_Incluir .Or. nOpc == K_Alterar ) .and. ( cTipoGuia $ "05" .Or. cGuiRel $ "05" )

	DbSelectArea(cAlias)

	recLock(cAlias,.f.)

	if Type('oBrwPro') == "O"

		nPosQtd := PLRETPOS("B0J_QTDPRO",oBrwPro:aHeader)

		aEval(oBrwPro:aCols,{|x| if(!x[len(oBrwPro:aHeader)+1],nQtdTot += x[nPosQtd],nil) })

		&(cAlias+"->"+cAlias+"_QTDEVE") := nQtdTot

	endIf

	msUnLock()

	nRecBE4 := BE4->(recno())
	nOrdBE4 := BE4->(indexOrd())
	dDtAlta := &(cAlias+"->"+cAlias+"_DTALTA")
	cTipAlt := &(cAlias+"->"+cAlias+"_TIPALT")
	cHrAlta := &(cAlias+"->"+cAlias+"_HRALTA")
	cTipFat := &(cAlias+"->"+cAlias+"_TIPFAT")
	cTipAl1 := Posicione('BIY',1,xFilial('BIY')+&(cAlias+"->"+cAlias+"_CODOPE")+&(cAlias+"->"+cAlias+"_TIPALT"),'BIY_MOTSAI')
	cGuiInt := ""

	if !empty(&(cAlias+"->"+cAlias+"_GUIINT"))

		//se eu estou digitando um resumo com tipo de faturamento total eu tenho que ir na solicitacao e fechar ela
		if cTipFat == 'T' .and. allTrim(cTipAl1) <> '31' //tabela de dominio tipo de saida por transferencia para outro estabelecimento

			cGuiInt := &(cAlias+"->"+cAlias+"_GUIINT")

			cSql := " SELECT R_E_C_N_O_ REC FROM "+retSqlName('BE4')
			cSql += " WHERE BE4_FILIAL = '"+xFilial('BE4')+"'"
			cSql += " AND BE4_CODOPE   = '"+substr(cGuiInt,1,4)+"'"
			cSql += " AND BE4_CODLDP   = '"+substr(cGuiInt,5,4)+"'"
			cSql += " AND BE4_CODPEG   = '"+substr(cGuiInt,9,8)+"'"
			cSql += " AND BE4_NUMERO   = '"+substr(cGuiInt,17,8)+"'"
			cSql += " AND D_E_L_E_T_   = ' '"

			PlsQuery(cSql,'TrbBe4d')

			if !TrbBe4d->(eof())

				BE4->(dbGoto(TrbBe4d->(REC)))

				BE4->(recLock("BE4",.f.))
				BE4->BE4_DTALTA := dDtAlta
				BE4->BE4_HRALTA := cHrAlta
				BE4->BE4_TIPFAT := cTipFat
				BE4->BE4_TIPALT := cTipAlt
				BE4->(msUnLock())

			endIf

			TrbBe4d->(DbCloseArea())
		endIf

	endIf

	BE4->(dbSetOrder(nOrdBE4))
	BE4->(dbGoto(nRecBE4))

	if PLSALIASEXI("B43") .and. Type('aColsB43') <> 'U' .and. Type('aHeaderB43') <> 'U' .and. Type('aVetTrabB43') <> 'U'

		aChaveGen := {}

		aadd(aChaveGen,{"B43_CODOPE",BCI->BCI_CODOPE})
		aadd(aChaveGen,{"B43_CODLDP",BCI->BCI_CODLDP})
		aadd(aChaveGen,{"B43_CODPEG",BCI->BCI_CODPEG})
		aadd(aChaveGen,{"B43_NUMERO",cNumGui})
		aadd(aChaveGen,{"B43_ORIMOV",cOriMov})

		PLUPTCOLS("B43",aColsB43,aHeaderB43,aVetTrabB43,nOpc,aChaveGen,.t.)

	endIf

	BD6->(dbSetOrder(1))
	if BD6->(msSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))

		if ! lAltUsr .and. BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG) <> &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")

			lAltUsr    := .t.

			cMatrOrig  := BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)

			cMatrNova  := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")
			cMatrCNova := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_DIGITO")

			cAnoMesBDH := BD6->(BD6_ANOPAG+BD6_MESPAG)

		endIf

		while ! BD6->(eof()) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))

			BR8->(dbSetOrder(1))
			BR8->(msSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO)))

			aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,;
								BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,"",BD6->(BD6_CODLOC+BD6_LOCAL),;
								BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"1","1",nil,iIf(!empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(BD6->BD6_TIPGUI==G_REEMBOLSO))

			BD6->(recLock("BD6",.f.))

			aCposPad := eval( { || DbSelectArea(cAlias), DbStruct() })

			for nForCpo := 1 To len(aCposPad)

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_HORPRO"
					if ! empty(BD6->BD6_HORPRO)
						Loop
					endIf
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_BLOPAG"
					Loop
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_MOTBPG"
					Loop
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_DESBPG"
					Loop
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_VLRAPR"
					Loop
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_DATPRO"
					if ! empty(BD6->BD6_DATPRO)
						Loop
					endIf
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ PlRtCpoNGrv(nOpc,cAlias,cTipoGuia)
					Loop
				endIf

				cMacro := ("BD6->BD6_"+Subs(aCposPad[nForCpo,1],5,10))

				if Type(cMacro) <> "U"
					cCampoOri := cAlias+"->"+cAlias+"_"+Subs(aCposPad[nForCpo,1],5,10)
					&(cMacro) := &(cCampoOri)
				endIf

			next

			if aCodTab[1]
				BD6->BD6_CODTAB := aCodTab[3]
				BD6->BD6_ALIATB := aCodTab[4]
			endIf

			BD6->BD6_MODCOB := BA3->BA3_MODPAG

			if lBQC_ENTFIL
				BD6->BD6_TIPUSR := if(BG9->BG9_TIPO=="1",BA3->BA3_TIPOUS,if(BQC->BQC_ENTFIL=="1","3",BA3->BA3_TIPOUS))
			else
				BD6->BD6_TIPUSR := BA3->BA3_TIPOUS
			endIf

			BD6->BD6_INTERC := if(BA3->BA3_CODEMP==cGrpEmpInt,"1","0")
			BD6->BD6_TIPINT := if(BA3->BA3_CODEMP==cGrpEmpInt,BT5->BT5_TIPOIN,"0")
			BD6->BD6_OPEORI := cOpeOri
			BD6->BD6_CODPLA := cCodPla

			if BD6->BD6_STATUS <> '1' .and. !empty(cCodBlo)//Nao Autorizado
				
				BD6->BD6_BLOPAG := "1"
				BD6->BD6_MOTBPG := cCodBlo
				BD6->BD6_DESBPG := cDesBlo
				
				BD6->BD6_BLOCPA := "1"
				BD6->BD6_MOTBPF := cCodBlo
				BD6->BD6_DESBPF := cDesBlo
				
			endIf

			//tipo de servico
			if lBD6_TPEVCT
				BD6->BD6_TPEVCT := plTpServ(nil, BD6->BD6_CODPAD, BD6->BD6_CODPRO, nil,  BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG), BD6->BD6_CODOPE, BD6->BD6_TIPGUI, BD6->BD6_DATPRO, cAlias)
			endIf
			
			//taxa adm
			nPrTxPag := getTxAdm(cAlias,aDadUsr)

			if lBD6_PRTXPG
				BD6->BD6_PRTXPG := nPrTxPag
			endIf
			
			//inss patronal
			nPerInss := plsPeInPt()

			if lBD6_PEINPT
				BD6->BD6_PEINPT := nPerInss
			endIf

			if empty(BD6->BD6_SEQIMP)
			
				BD6->BD6_VLTXAP := 0 
			
				if nPrTxPag > 0 .and. BD6->BD6_VLRAPR > 0
					BD6->BD6_VLTXAP := ( BD6->BD6_VLRAPR * nPrTxPag) / 100
				endIf
				
				if lBD6_VLINPT .and. nPerInss > 0 .and. BD6->BD6_VLRAPR > 0
					BD6->BD6_VLINPT := ( BD6->BD6_VLRAPR * nPerInss) / 100
				endIf
				
			endIf
			
			BD6->(msUnLock())

			// Grava os BD7
			if nOpc == K_Incluir

				// so entra aqui uma vez, para fins de otimizacao
				if  Type('oBrwBD7') == "O" .and. len(aUniAti) == 0

					_aColsBD7 := oBrwBD7:RetAcols()

					_nPosSeq  := PLRETPOS("BD7_SEQUEN",oBrwBD7:aHeader,.f.)
					_nPosUni  := PLRETPOS("BD7_CODUNM",oBrwBD7:aHeader,.f.)
					_nPosLan  := PLRETPOS("BD7_NLANC" ,oBrwBD7:aHeader,.f.)

					if _nPosSeq > 0 .and. _nPosUni > 0 .and. _nPosLan > 0

						for nI := 1 to len(_aColsBD7)

							//se nao estah deletado
							if !_aColsBD7[nI][len(_aColsBD7[nI])]
								aadd(aUniAti,{_aColsBD7[nI][_nPosSeq],_aColsBD7[nI][_nPosUni],_aColsBD7[nI][_nPosLan]})
							endIf

						next

					endIf

				endIf

				PLS720IBD7(	nil,BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
							BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",;
							BD6->BD6_SEQUEN,BCL->BCL_CDORIT,BCL->BCL_TIPGUI,BD6->BD6_DATPRO,nil,nil,aUniAti,nil,nil,nil,cCodpla,aMatCom,aPartic)

			else

				BD7->(dbSetOrder(1))
				if BD7->(msSeek(xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")+BD6->BD6_SEQUEN)))

					aCompo := PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO)

					while ! BD7->(eof()) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")+BD6->BD6_SEQUEN)

						BD7->(recLock("BD7",.f.))

						BD7->BD7_OPEUSR := BD6->BD6_OPEUSR
						BD7->BD7_CODEMP := BD6->BD6_CODEMP
						BD7->BD7_MATRIC := BD6->BD6_MATRIC
						BD7->BD7_TIPREG := BD6->BD6_TIPREG
						BD7->BD7_CODEMP := BD6->BD6_CODEMP
						BD7->BD7_CODPLA := BD6->BD6_CODPLA
						BD7->BD7_INTERC := BD6->BD6_INTERC
						BD7->BD7_TIPINT := BD6->BD6_TIPINT
						BD7->BD7_USUINT := BD6->BD6_USUINT
						BD7->BD7_TIPUSR := BD6->BD6_TIPUSR
						BD7->BD7_MODCOB := BA3->BA3_MODPAG

						//ATENCAO!! TEM QUE SER ASSIM POIS O CARA PODE IR LA NO BD7 E MUDAR A ESPECIALIDADE DO PRESTADOR
						//NAO POSSO SEMPRE LIMPAR O BD7 POIS O VALOR DA US PODE ESTAR RELACIONADO A ESPECIALIADE
						//E EVENTUALMENTE O USUARIO VAI ALTERAR A ESPECIALIDADE
						if empty(BD7->BD7_CODESP)
							BD7->BD7_CODESP := BD6->BD6_CODESP
						endIf

						BD7->BD7_DESESP := Posicione("BAQ",1,xFilial("BAQ")+BAX->BAX_CODINT+BD6->BD6_CODESP,"BAQ_DESCRI")
						BD7->BD7_DATPRO := BD6->BD6_DATPRO
						BD7->BD7_CC     := BD6->BD6_CC

						if lBD7_SEQIMP .and. lBD6_SEQIMP
							BD7->BD7_SEQIMP := BD6->BD6_SEQIMP
						endIf

						if lBD7_CLAINS .and. lBQC_CLAINS .and. FindFunction("PLSCLAINS")
							BD7->BD7_CLAINS := PLSCLAINS() //Considera o BD6 posicionado!!!
						endIf

						if lBD7_NOMUSR
							BD7->BD7_NOMUSR := BD6->BD6_NOMUSR
						endIf

						BD7->BD7_LOCATE := BD6->BD6_CODLOC + BD6->BD6_LOCAL
						BD7->BD7_CODLOC := BD6->BD6_CODLOC
						BD7->BD7_LOCAL  := BD6->BD6_LOCAL

						if lDesBBD7
							BD7->BD7_BLOPAG := "0"
							BD7->BD7_MOTBLO := ""
							BD7->BD7_DESBLO := ""
						endIf

						// Se na composição a unidade de medida estiver configurado para calcular Hor. Especial...
						if (nPosUnd := Ascan(aCompo,{|x| allTrim(x[1]) == allTrim(BD7->BD7_CODUNM)})) > 0

							if aCompo[nPosUnd,10] == "1" .and. aCompo[nPosUnd,18]
								BD7->BD7_PERHES := BD6->BD6_PERHES
							else
								BD7->BD7_PERHES := 0
							endIf

						endIf
						
						if lBD7_ESPSOL
							BD7->BD7_ESPSOL := BD6->BD6_ESPSOL
						endIf

						if lBD7_ESPEXE .and. (empty(BD7->BD7_ESPEXE) .or. BD6->BD6_CDPFRE == BD7->BD7_CDPFPR)
							BD7->BD7_ESPEXE := BD6->BD6_ESPEXE
						endIf

						if BD7->BD7_PERCEN > 0 .and. empty(BD6->BD6_SEQIMP)
							BD7->BD7_VLRAPR := ( BD6->BD6_VLRAPR * BD7->BD7_PERCEN ) / 100
							BD7->BD7_VLTXAP := ( BD6->BD6_VLTXAP * BD7->BD7_PERCEN ) / 100
						endIf	
						BD7->BD7_PRTXPG := nPrTxPag

						if lBD7_PEINPT
							BD7->BD7_PEINPT := nPerInss
						endIf
						
						if lBD7_VLINPT .and. lBD6_VLINPT
							BD7->BD7_VLINPT := ( BD6->BD6_VLINPT * BD7->BD7_PERCEN ) / 100
						endIf

						//tipo de servico
						if lBD7_TPEVCT .and. lBD6_TPEVCT
							BD7->BD7_TPEVCT := BD6->BD6_TPEVCT
						endIf
						
						if lBD7_DTDIGI
							BD7->BD7_DTDIGI := BD6->BD6_DTDIGI
						endIf
						
						BD7->(msUnLock())
				
						//guarda total do bd7 para posterior conferencia
						if BD7->BD7_PERCEN > 0
							getTotBD7(aMatTOTBD7)
						endIf	

					BD7->(dbSkip())
					endDo

				endIf

			endIf

			//verifica se o total do BD7 esta igual ao BD6 e ajusta
			if len(aMatTOTBD7) > 0
				setAjuGUI(aMatTOTBD7)
			endIf	

		BD6->(dbSkip())
		endDo
	endIf

elseIf ( nOpc == K_Incluir .Or. nOpc == K_Alterar ) .and. ( cTipoGuia $ "06,10" .Or. cGuiRel $ "06,10" )

	lHonor := .f.

	DbSelectArea(cAlias)

	recLock(cAlias,.f.)

	if Type('oBrwPro') == "O"

		nPosQtd := PLRETPOS("B0E_QTDPRO",oBrwPro:aHeader)
		aEval(oBrwPro:aCols,{|x| if(!x[len(oBrwPro:aHeader)+1],nQtdTot += x[nPosQtd],nil) })
		&(cAlias+"->"+cAlias+"_QTDEVE") := nQtdTot
	endIf

	msUnLock()

	BD6->(dbSetOrder(1))

	cChave := iIf(cAlias == 'B0D',BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+BE4->(BE4_NUMERO+BE4_ORIMOV)),BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")))

	if BD6->(msSeek(xFilial("BD6")+cChave))

		if ! lAltUsr .and. BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG) <> &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")

			lAltUsr    := .t.

			cMatrOrig  := BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)

			cMatrNova  := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")
			cMatrCNova := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_DIGITO")

			cAnoMesBDH := BD6->(BD6_ANOPAG+BD6_MESPAG)

		endIf

		while ! BD6->(eof()) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))

			BR8->(dbSetOrder(1))
			BR8->(msSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO)))

			aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,;
								BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,"",BD6->(BD6_CODLOC+BD6_LOCAL),;
								BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"1","1",nil,iIf(!empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(BD6->BD6_TIPGUI==G_REEMBOLSO))

			BD6->(recLock("BD6",.f.))

			aCposPad := eval( { || DbSelectArea(cAlias), DbStruct() })

			for nForCpo := 1 To len(aCposPad)

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_HORPRO"
					if ! empty(BD6->BD6_HORPRO)
						Loop
					endIf
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_BLOPAG"
					Loop
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_MOTBPG"
					Loop
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_DESBPG"
					Loop
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_VLRAPR"
					Loop
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ cAlias+"_DATPRO"
					if ! empty(BD6->BD6_DATPRO)
						Loop
					endIf
				endIf

				if allTrim(aCposPad[nForCpo,1]) $ PlRtCpoNGrv(nOpc,cAlias,cTipoGuia)
					Loop
				endIf

				cMacro := ("BD6->BD6_"+Subs(aCposPad[nForCpo,1],5,10))
				if Type(cMacro) <> "U"
					cCampoOri := cAlias+"->"+cAlias+"_"+Subs(aCposPad[nForCpo,1],5,10)
					&(cMacro) := &(cCampoOri)
				endIf

			next

			if aCodTab[1]
				BD6->BD6_CODTAB := aCodTab[3]
				BD6->BD6_ALIATB := aCodTab[4]
			endIf

			//Verifica o Calculo do Horario Especial.
			if lBD5_TIPADM

				cHorCir   := BD5->BD5_HORPRO
				dDatAna	  := BD5->BD5_DATPRO
				cTipAdm	  := BD5->BD5_TIPADM
				lHorEspec := getNewPar("MV_PLSHESP",.f.) //conceito para pagar horario especial so para urgencia e emergencia

				if !empty(cHorCir)

					BY5->(dbSetOrder(1)) //BY5_FILIAL, BY5_CODIGO, BY5_CODINT, BY5_CODHON, BY5_CODATI
					BF8->(dbSetOrder(1)) //BF8_FILIAL, BF8_CODINT, BF8_CODIGO
					BAS->(dbSetOrder(2))

					cCodAti := getNewPar("MV_PLSGHEP","001")
					cCodRda := BD5->BD5_CODRDA
					cCodLoc := BD5->BD5_CODLOC
					cCodInt := BD5->BD5_CODOPE
					cCodTab := BD6->BD6_CODTAB

					lFlag := .t.
					if lHorEspec

						lFlag := .f.

						if allTrim(cTipAdm) $ allTrim(cUrgEmer)
							lFlag := .t.
						endIf

					endIf

					if lFlag .and. BY5->(msSeek(xFilial("BY5")+cCodRda+cCodInt+cCodTab))

						if lBY5_VIGINI .and. lBY5_VIGFIN

							while !BY5->(eof()) .and. BY5->BY5_CODIGO ==  cCodRda .and. BY5->BY5_CODINT == cCodInt .and. allTrim(BY5->BY5_CODHON) == allTrim(cCodTab)

								if  ( (dtos(dDatAna) >= dtos( BY5->BY5_VIGINI )) .Or. empty( BY5->BY5_VIGINI )) .and. ( (dtos(dDatAna) <= dtos( BY5->BY5_VIGFIN )) .Or. empty( BY5->BY5_VIGFIN ))
									cCodAti := BY5->BY5_CODATI
									nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)
								endIf

							BY5->(dbSkip())
							endDo

						else
							cCodAti:= BY5->BY5_CODATI
							nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)
						endIf

					elseIf lFlag .and. BF8->(msSeek(xFilial("BF8")+cCodInt+cCodTab)) .and. !empty(BF8->BF8_CODATI)

						cCodAti := BF8->BF8_CODATI
						nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)

					elseIf lFlag .and. BAS->(msSeek(xFilial("BAS")+cCodAti))

						nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)

					else
						nPerHE := 0
					endIf

					if existBlock("PLSHRESP")
						nPerHE := execBlock("PLSHRESP",.f.,.f.,{nPerHE,dDatAna,cHorCir,cCodTab,.f.,.f.,cCodPad,cCodPro,.f.})
					endIf

					//Caso haja incidencia de H.E. registra a % no campo.
					if nPerHE > 0
						BD6->BD6_PERHES := nPerHE
					endIf

				endIf

			endIf

			BD6->BD6_MODCOB := BA3->BA3_MODPAG

			if lBQC_ENTFIL
				BD6->BD6_TIPUSR := if(BG9->BG9_TIPO=="1",BA3->BA3_TIPOUS,if(BQC->BQC_ENTFIL=="1","3",BA3->BA3_TIPOUS))
			else
				BD6->BD6_TIPUSR := BA3->BA3_TIPOUS
			endIf

			BD6->BD6_INTERC := if(BA3->BA3_CODEMP==cGrpEmpInt,"1","0")
			BD6->BD6_TIPINT := if(BA3->BA3_CODEMP==cGrpEmpInt,BT5->BT5_TIPOIN,"0")
			BD6->BD6_OPEORI := cOpeOri
			BD6->BD6_CODPLA := cCodPla

			if BD6->BD6_STATUS <> '1' .and. !empty(cCodBlo)//Nao Autorizado

				BD6->BD6_BLOPAG := "1"
				BD6->BD6_MOTBPG := cCodBlo
				BD6->BD6_DESBPG := cDesBlo
				
				BD6->BD6_BLOCPA := "1"
				BD6->BD6_MOTBPF := cCodBlo
				BD6->BD6_DESBPF := cDesBlo
				
			endIf

			//tipo de servico
			if lBD6_TPEVCT
				BD6->BD6_TPEVCT := plTpServ(nil, BD6->BD6_CODPAD, BD6->BD6_CODPRO, nil,  BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG), BD6->BD6_CODOPE, BD6->BD6_TIPGUI, BD6->BD6_DATPRO, cAlias)
			endIf
			
			//taxa adm
			nPrTxPag := getTxAdm(cAlias,aDadUsr)
			
			if lBD6_PRTXPG
				BD6->BD6_PRTXPG := nPrTxPag
			endIf
			
			//inss patronal
			nPerInss := plsPeInPt()

			if lBD6_PEINPT
				BD6->BD6_PEINPT := nPerInss
			endIf
		
			if empty(BD6->BD6_SEQIMP)
			
				BD6->BD6_VLTXAP := 0 
			
				if nPrTxPag > 0 .and. BD6->BD6_VLRAPR > 0
					BD6->BD6_VLTXAP := ( BD6->BD6_VLRAPR * nPrTxPag) / 100
				endIf
				
				if lBD6_VLINPT .and. nPerInss > 0 .and. BD6->BD6_VLRAPR > 0
					BD6->BD6_VLINPT := ( BD6->BD6_VLRAPR * nPerInss) / 100
				endIf
					
			endIf
						
			BD6->(msUnLock())

			// Grava os BD7
			if nOpc == K_Incluir

				// so entra aqui uma vez, para fins de otimizacao
				if  Type('oBrwBD7') == "O" .and. len(aUniAti) == 0

					_aColsBD7 := oBrwBD7:RetAcols()
					_nPosSeq  := PLRETPOS("BD7_SEQUEN",oBrwBD7:aHeader,.f.)
					_nPosUni  := PLRETPOS("BD7_CODUNM",oBrwBD7:aHeader,.f.)
					_nPosLan  := PLRETPOS("BD7_NLANC" ,oBrwBD7:aHeader,.f.)

					if _nPosSeq > 0 .and. _nPosUni > 0 .and. _nPosLan > 0

						for nI:=1 to len(_aColsBD7)

							//se nao estah deletado
							if !_aColsBD7[nI][len(_aColsBD7[nI])]
								aadd(aUniAti,{_aColsBD7[nI][_nPosSeq],_aColsBD7[nI][_nPosUni],_aColsBD7[nI][_nPosLan]})
							endIf

						next

					endIf

				endIf

				PLS720IBD7(nil,BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
							BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",;
							BD6->BD6_SEQUEN,BCL->BCL_CDORIT,BCL->BCL_TIPGUI,BD6->BD6_DATPRO,nil,nil,aUniAti,nil,nil,nil,cCodpla,aMatCom,aPartic,,lHonor)
			else

				BD7->(dbSetOrder(1))

				if BD7->(msSeek(xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")+BD6->BD6_SEQUEN)))

					aCompo 		:= PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO)
					cDesEspBD7 	:= Posicione("BAQ",1,xFilial("BAQ")+BAX->BAX_CODINT+BD6->BD6_CODESP,"BAQ_DESCRI")

					while ! BD7->(eof()) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")+BD6->BD6_SEQUEN)

						BD7->(recLock("BD7",.f.))

						BD7->BD7_OPEUSR := BD6->BD6_OPEUSR
						BD7->BD7_CODEMP := BD6->BD6_CODEMP
						BD7->BD7_MATRIC := BD6->BD6_MATRIC
						BD7->BD7_TIPREG := BD6->BD6_TIPREG
						BD7->BD7_CODEMP := BD6->BD6_CODEMP
						BD7->BD7_CODPLA := BD6->BD6_CODPLA
						BD7->BD7_INTERC := BD6->BD6_INTERC
						BD7->BD7_TIPINT := BD6->BD6_TIPINT
						BD7->BD7_USUINT := BD6->BD6_USUINT
						BD7->BD7_TIPUSR := BD6->BD6_TIPUSR
						BD7->BD7_MODCOB := BA3->BA3_MODPAG

						//ATENCAO!! TEM QUE SER ASSIM POIS O CARA PODE IR LA NO BD7 E MUDAR A ESPECIALIDADE DO PRESTADOR
						//NAO POSSO SEMPRE LIMPAR O BD7 POIS O VALOR DA US PODE ESTAR RELACIONADO A ESPECIALIADE
						//E EVENTUALMENTE O USUARIO VAI ALTERAR A ESPECIALIDADE
						if empty(BD7->BD7_CODESP)
							BD7->BD7_CODESP := BD6->BD6_CODESP
						endIf

						BD7->BD7_DESESP := cDesEspBD7
						BD7->BD7_DATPRO := BD6->BD6_DATPRO
						BD7->BD7_CC     := BD6->BD6_CC

						if lBD7_SEQIMP .and. lBD6_SEQIMP
							BD7->BD7_SEQIMP := BD6->BD6_SEQIMP
						endIf

						if lBD7_CLAINS .and. lBQC_CLAINS .and. FindFunction("PLSCLAINS")
							BD7->BD7_CLAINS := PLSCLAINS() //Considera o BD6 posicionado!!!
						endIf


						if lBD7_NOMUSR
							BD7->BD7_NOMUSR := BD6->BD6_NOMUSR
						endIf

						BD7->BD7_LOCATE := BD6->BD6_CODLOC + BD6->BD6_LOCAL
						BD7->BD7_CODLOC := BD6->BD6_CODLOC
						BD7->BD7_LOCAL  := BD6->BD6_LOCAL

						if lDesBBD7
							BD7->BD7_BLOPAG := "0"
							BD7->BD7_MOTBLO := ""
							BD7->BD7_DESBLO := ""
						endIf

						// Se na composição a unidade de medida estiver configurado para calcular Hor. Especial...
						if (nPosUnd := Ascan(aCompo,{|x| allTrim(x[1]) == allTrim(BD7->BD7_CODUNM)})) > 0

							if aCompo[nPosUnd,10] == "1" .and. aCompo[nPosUnd,18]
								BD7->BD7_PERHES := BD6->BD6_PERHES
							else
								BD7->BD7_PERHES := 0
							endIf

						endIf
						
						if BD7->BD7_PERCEN > 0 .and. empty(BD6->BD6_SEQIMP)
							BD7->BD7_VLRAPR := ( BD6->BD6_VLRAPR * BD7->BD7_PERCEN ) / 100
							BD7->BD7_VLTXAP := ( BD6->BD6_VLTXAP * BD7->BD7_PERCEN ) / 100
						endIf	
						BD7->BD7_PRTXPG := nPrTxPag
						
						if lBD7_PEINPT
							BD7->BD7_PEINPT := nPerInss
						endIf
				
						if lBD7_VLINPT .and. lBD6_VLINPT
							BD7->BD7_VLINPT := ( BD6->BD6_VLINPT * BD7->BD7_PERCEN ) / 100
						endIf
						
						//tipo de servico
						if lBD7_TPEVCT .and. lBD6_TPEVCT
							BD7->BD7_TPEVCT := BD6->BD6_TPEVCT
						endIf

						if lBD7_DTDIGI
							BD7->BD7_DTDIGI := BD6->BD6_DTDIGI
						endIf

						BD7->(msUnLock())
				
						//guarda total do bd7 para posterior conferencia
						if BD7->BD7_PERCEN > 0
							getTotBD7(aMatTOTBD7)
						endIf	

					BD7->(dbSkip())
					endDo
					
				endIf
				
			endIf
			
			//verifica se o total do BD7 esta igual ao BD6 e ajusta
			if len(aMatTOTBD7) > 0
				setAjuGUI(aMatTOTBD7)
			endIf
			
		BD6->(dbSkip())
		endDo
	endIf

endIf

// Se foi alteracao e teve mudanca de usuario ajustar BDH
if lAltUsr

	BDH->(dbSetOrder(1))
	if BDH->(DbSeek(xFilial("BDH")+cMatrOrig+cAnoMesBDH+"1") )

		while ! BDH->(eof()) .and. BDH->(BDH_FILIAL+BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT+BDH_STATUS) == xFilial("BDH")+cMatrOrig+cAnoMesBDH+"1"

			if FindFunction("PLSM180Del")

				PLSM180Del() //limpa seqpf a partir de um bdh

				BDH->(recLock("BDH",.f.))
				BDH->(DbDelete())
				BDH->(msUnLock())

			else
				Conout("SIGAPLS - "+STR0109+" !!! "+STR0015) //"Atualizar pat com fonte PLSM180." //"ATENCAO"
			endIf

		BDH->(dbSkip())
		endDo

	else
		LimSEQPFGU(cAlias)
	endIf

	BDH->(dbSetOrder(1))
	if BDH->(DbSeek(xFilial("BDH")+cMatrNova+cAnoMesBDH+"1"))

		while ! BDH->(eof()) .and. BDH->(BDH_FILIAL+BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT+BDH_STATUS) == xFilial("BDH")+cMatrNova+cAnoMesBDH+"1"

			if FindFunction("PLSM180Del")

				PLSM180Del() //limpa seqpf a partir de um bdh

				BDH->(recLock("BDH",.f.))
				BDH->(DbDelete())
				BDH->(msUnLock())
			else
				Conout("SIGAPLS - "+STR0109+" !!! "+STR0015) //"Atualizar pat com fonte PLSM180." //"ATENCAO"
			endIf

		BDH->(dbSkip())
		endDo

	else
		LimSEQPFGU(cAlias)
	endIf
endIf

return nil

/*/{Protheus.doc} getTxAdm
Retona taxa administrativa

@type function
@author PLS TEAM
@since 19.12.16
@version 1.0
/*/
static function getTxAdm(cAlias,aDadUsr) 
local nPrTxPag 		:= 0
local cFinAte		:= 0
local cPLSREGANVE	:= getNewPar("MV_PLSRADP","1")
local dDatAnalise  	:= stod("")

if BD6->BD6_VLRAPR > 0

	if existBlock("PLSDATAN")
	   cPLSREGANVE := execBlock("PLSDATAN",.f.,.f.,{BD6->BD6_TIPGUI,cPLSREGANVE})
	endIf 
	
	if cPLSREGANVE == "1" //data do evento
	
	   dDatAnalise := BD6->BD6_DATPRO
	   
	   if empty(dDatAnalise)
	      dDatAnalise := dDataBase
	   endIf
	   
	//data da mudanca de fase/valorizacao 
	else 
	   dDatAnalise := dDataBase
	endIf 

	if &(cAlias)->( fieldPos( cAlias + "_TIPPAC" ) ) > 0
	
		cFinAte := (cAlias)->&( cAlias + "_TIPPAC" )
		
	else
	
		cFinAte := getNewPar("MV_PLSTPAA","1")
		
	endIf

	nPrTxPag := PLSTXADM( (cAlias)->&(cAlias + "_TIPPRE"), BD6->BD6_CODPAD, BD6->BD6_CODPRO, (cAlias)->&(cAlias + "_CODESP"),;
						nil, nil, cFinAte, (cAlias)->&(cAlias + "_CODRDA"), nil, aDadUsr, dDatAnalise)
endIf

return(nPrTxPag) 			

/*/{Protheus.doc} PLSA720EVE
Calcula o valor do evento

@type function
@author tuliocesar
@since 13.06.00
@version 1.0
/*/
function PLSA720EVE(cTipoGuia,cGuiRel,lHelp,cAnoPag,cMesPag,cAlias,cChaveGui,aDadUsr,clocalExec,aDadRda,;
					lValorCobr,lValorPagto,lBD6Pos,lMsgProc,lProcRev,nDifUs,nVlrDifUs,aRetCom,lRotAudit,;
					aComEve,aMatCom,aPartic,cChaveLib,lAuditoria,lMudarFase,lRecGlo,lAnaGloCP)
local aArea			:= {}
local aAreaBD6		:= BD6->(getArea())
local cCodPad   	:= ""
local cCodPro   	:= ""
local cCodPla		:= ""
local cVerPla		:= ""
local cCodInt		:= ""
local cCodRDA		:= ""
local cEspec		:= ""
local cSubEsp		:= ""
local cCodLoc		:= ""
local cHorPro		:= ""
local cAliasEn   	:= ""
local cPgNoAto   	:= ""
local cPadInt    	:= ""
local cPadCon    	:= ""
local cRegInt	 	:= ""
local cRegAte    	:= ""
local cPacote		:= ""
local cGrpInt    	:= ""
local cCodTab		:= ""
local cAliasTab		:= ""
local cTipPreFor	:= ""
local cAutNiv	 	:= ""
local cChvNiv	 	:= ""
local cGuiaOpe	 	:= ""
local cGuiaEmp	 	:= ""
local cHorCir		:= ""
local cFinAte	 	:= ""
local cGuiInt 		:= ""
local cTipAdm 		:= ""
local cCodOpe		:= ""
local cHorPro6C 	:= ""
local cRegPag 	 	:= ""
local cRegCob    	:= ""
local cFranquia  	:= ""
local cCDTBRC		:= ""
local cNumeroGuia 	:= "" 
local cChaveAux		:= ""
local cTbCompara 	:= getNewPar("MV_PLTBCPA","")
local cUnCompara 	:= getNewPar("MV_PLUNCPA","")
local cOpeRDA    	:= &(cAlias+"->"+cAlias+"_OPERDA")
local cFilBD6    	:= xFilial("BD6")
local cFilBCL    	:= xFilial("BCL")
local cFilBR8    	:= xFilial("BR8")
local cFilBAU    	:= xFilial("BAU")
local cFilBC1    	:= xFilial("BC1")
local cMatricUsr 	:= &(cAlias+"->("+cAlias+"_OPEUSR+"+cAlias+"_CODEMP+"+cAlias+"_MATRIC+"+cAlias+"_TIPREG)")
local cMatricComp	:= &(cAlias+"->("+cAlias+"_OPEUSR+"+cAlias+"_CODEMP+"+cAlias+"_MATRIC+"+cAlias+"_TIPREG"+cAlias+"_DIGITO)")
local nQtd			:= 0
local nInd			:= 0
local nCont			:= 0
local nVlrBPR    	:= 0
local nVlrBPF    	:= 0
local nVlrPF     	:= 0
local nPerTAD    	:= 0
local nVlrTAD    	:= 0
local nVlrTPF    	:= 0
local nPerCop    	:= 0
local nVlrPac		:= 0
local nTotGuia   	:= 0
local nPercHEsp  	:= 0
local nPrCbHEsp  	:= 0
local nVlrPagLiq 	:= 0
local nVlrPagBru 	:= 0
local nOldPF     	:= 0
local nOldBPF    	:= 0
local nOldTAD    	:= 0
local nOldTPF    	:= 0
local nPrTxPag   	:= 0
local nPerInss   	:= 0
local nVlrTxPg	 	:= 0
local nLimFra    	:= 0
local nSlvBase   	:= 0
local nSlvPerc   	:= 0
local nSlvTx     	:= 0
local nSlvTotal  	:= 0
local nPerda     	:= 0
local nValCop    	:= 0
local nHorIni    	:= 0
local nVlrAprCob 	:= 0
local nPerVia   	:= 100
local nJ 		   	:= 1
local nTotBD7    	:= 0
local nRecBD7    	:= 0
local nRecBD6    	:= 0
local nPosUnd	 	:= 0
local nTbPg      	:= 0
local nRecBD5 		:= 0
local nRecBE4 		:= 0
local nRecBAU		:= 0
local nOrdBD5 		:= 0
local nOrdBE4 		:= 0
local nOrdBD7 		:= 0
local nOrdBD6 		:= 0
local nValCopF		:= 0
local nX			:= 0
local nDif			:= 0
local nOrdBCL    	:= BCL->(indexOrd())
local nRecBCL    	:= BCL->(recno())
local nRegBAU    	:= BAU->(recno())
local nOrdBAU    	:= BAU->(indexOrd())
local bRest      	:= { || BAU->(dbSetOrder(nOrdBAU)), BAU->(dbGoto(nRegBAU)) }
local aValor    	:= {}
local aRetAux		:= {}
local aAux       	:= {}
local aCri       	:= {}
local aQtdPer    	:= {}
local aRetFun    	:= {.t.,{}}
local aRdas      	:= {}
local aCompoPF		:= {}
local aValAcu    	:= {}
local aCobAcu    	:= {}
local aValAcu2   	:= {}
local aBDXSeAnGl 	:= {.f.,{}}
local aCobertPro 	:= {}
local aUnidsBlo  	:= {}
local aUnidsRPB  	:= {}
local aUndBloCob 	:= {}
local dDatPro		:= stod("")
local dDatCir		:= stod("")
local aPacote		:= {0,0,{},""}
local aRdaAux   	:= {}
local aDadBD6		:= {}
local aMatTOTCAB	:= {}
local lDoppler   	:= .f.
local lCirurgico 	:= .f.
local lRet       	:= .t.
local lCompra    	:= .f.
local lDesblBD7		:= .f.
local lTemNFE		:= .f.
local lTemCobr		:= .f.
local lBloqUnd   	:= .f.
local lCalcTX    	:= .t.
local lAchouCmp 	:= .f.
local lNovaCoP  	:= .f.
local lReembolso 	:= .f.
local lGet			:= .f.
local lBloPag	 	:= .f.
local lHabThasMap	:= getNewPar("MV_PLTHMP",.f.) //Habilita a criação de array utilizando o objeto HashMap na importação de arquivos TISS e na mudança de fase, assim otimizando tempo de execução.

local lBR8_QTDPER  	:= BR8->(fieldPos("BR8_QTDPER")) > 0
local lBD6_CHVNIV   := BD6->(fieldPos("BD6_CHVNIV")) > 0
local lBD5_PADINT 	:= BD5->(fieldPos("BD5_PADINT")) > 0
local lBD5_PADCON 	:= BD5->(fieldPos("BD5_PADCON")) > 0
local lBD6_REGPAG 	:= BD6->(fieldPos("BD6_REGPAG")) > 0
local lBD6_REGCOB 	:= BD6->(fieldPos("BD6_REGCOB")) > 0
local lBD6_NFE    	:= BD6->(fieldPos("BD6_NFE")) > 0
local lBD6_VLRACB 	:= BD6->(fieldPos("BD6_VLRACB")) > 0
local lBD6_DENREG 	:= BD6->(fieldPos("BD6_DENREG")) > 0
local lBD6_FADENT 	:= BD6->(fieldPos("BD6_FADENT")) > 0
local lBD6_CNTCOP 	:= BD6->(fieldPos("BD6_CNTCOP")) > 0
local lBD6_MAJORA 	:= BD6->(fieldPos("BD6_MAJORA")) > 0
local lBD6_CDTBRC 	:= BD6->(fieldPos("BD6_CDTBRC")) > 0
local lBD6_CONSFR 	:= BD6->(fieldPos("BD6_CONSFR")) > 0
local lBD6_PAGRDA 	:= BD6->(fieldPos("BD6_PAGRDA")) > 0
local lBD6_VRPRDA 	:= BD6->(fieldPos("BD6_VRPRDA")) > 0
local lBD6_PRTXPG 	:= BD6->(fieldPos("BD6_PRTXPG")) > 0
local lBD6_VLRGTX 	:= BD6->(fieldPos("BD6_VLRGTX")) > 0

local lBD7_PERVIA 	:= BD7->(fieldPos("BD7_PERVIA")) > 0
local lBD7_NFE    	:= BD7->(fieldPos("BD7_NFE")) > 0
local lBD7_CONSFT	:= BD7->(fieldPos("BD7_CONSFT")) > 0
local lBD7_CODLOC 	:= BD7->(fieldPos("BD7_CODLOC")) > 0
local lBD7_CODESP 	:= BD7->(fieldPos("BD7_CODESP")) > 0

local lBD3_CONSVA 	:= BD3->(fieldPos("BD3_CONSVA")) > 0
local lBR8_ALTCUS 	:= BR8->(fieldPos("BR8_ALTCUS")) > 0
local lBI3_CPFM   	:= BI3->(fieldPos("BI3_CPFM")) > 0
local lBT6_CPFM   	:= BT6->(fieldPos("BT6_CPFM")) > 0
local lBRJ_TPCOB  	:= BRJ->(fieldPos("BRJ_TPCOB")) > 0

private lGlosa 		:= IsInCallStack('PLSA500RCB') .or. IsInCallStack('PLSA500GML')
private nVlrPag 	:= 0

default cChaveLib	:= ""
default nDifUs 		:= 1
default nVlrDifUs	:= 0
default aRetCom		:= {}
default aComEve		:= {}
default aMatCom     := {}
default aPartic		:= {}
default lHelp       := .t.
default lValorCobr  := .t.
default lValorPagto := .t.
default lBD6Pos     := .f.
default lMsgProc    := .f.
default lProcRev    := .f.
default lRotAudit   := .f.
default lAuditoria	:= .f.
default lMudarFase  := .f.
default lRecGlo		:= .f.

aVolBD7 := {}

//verifica se esta contabilizado 
if lProcRev
	if PLCHKCTB('A',cChaveGui)
		return({.f.,{},{}})
	endIf
endIf

if !lBD6Pos

	BD6->(dbSetOrder(1))
	BD6->(msSeek(cFilBD6 + cChaveGui))
	
endIf
aAreaBD6 := BD6->(getArea())

if lValorCobr .and. lValorPagto .and. &(cAlias)->(fieldPos(cAlias+"_ERRO")) > 0 .and. &(cAlias+"->"+cAlias+"_ERRO") == "1"
	PLS720ZCB("3",cChaveGui,cAlias)
endIf

if BCL->BCL_TIPGUI <> BD6->BD6_TIPGUI
	BCL->(dbSetOrder(1))
	BCL->(msSeek(cFilBCL+BD6->(BD6_CODOPE+BD6_TIPGUI)))
endIf

cCodInt   := &(cAlias+"->"+cAlias+"_OPEUSR")
cCodRDA   := &(cAlias+"->"+cAlias+"_CODRDA")
cEspec    := &(cAlias+"->"+cAlias+"_CODESP")
cSubEsp   := &(cAlias+"->"+cAlias+"_SUBESP")
cCodLoc   := &(cAlias+"->"+cAlias+"_CODLOC")
dDatPro   := &(cAlias+"->"+cAlias+"_DATPRO")
cHorPro   := &(cAlias+"->"+cAlias+"_HORPRO")
cPacote   := &(cAlias+"->"+cAlias+"_PACOTE")
nVlrPac   := &(cAlias+"->"+cAlias+"_VLRPAC")
cGuiaOpe  := &(cAlias+"->"+cAlias+"_NRAOPE")
cGuiaEmp  := &(cAlias+"->"+cAlias+"_NRAEMP")

if &(cAlias)->(fieldPos(cAlias+"_TIPPAC")) > 0
	cFinAte := &(cAlias+"->"+cAlias+"_TIPPAC")
else
	cFinAte := getNewPar("MV_PLSTPAA","1")
endIf

cGrpInt := ""
if &(cAlias)->(fieldPos(cAlias+"_GRPINT")) > 0 .and. &(cAlias)->(fieldPos(cAlias+"_TIPINT")) > 0
	cGrpInt := &(cAlias+"->"+cAlias+"_GRPINT")+&(cAlias+"->"+cAlias+"_TIPINT")
endIf

cTipAdm := ""
if &(cAlias)->(fieldPos(cAlias+"_TIPADM")) > 0
	cTipAdm := &(cAlias+"->"+cAlias+"_TIPADM")
endIf

if cTipoGuia == G_REEMBOLSO
	lReembolso := .t.
endIf

//quando for guia de honorario individual eu tenho que pegar o tipo de admissao na guia de solicitacao
//pois no layout de guia de honoraroi nao existe a TAG CARATERDESOLICITACAO, logo nao consigo saber o tipo
//de admissao. Essa informacao eh importante no calculo do horario especial
if cTipoGuia == G_HONORARIO .and. &(cAlias+"->(fieldPos('"+cAlias+"_GUIINT'))") > 0 .and. !empty(&(cAlias+"->"+cAlias+"_GUIINT"))
	
	if BE4->(fieldPos("BE4_TIPADM")) > 0
		
		nRecBD5 := &(cAlias+"->(recno())")
		nOrdBD5 := &(cAlias+"->(indexOrd())")
		cGuiSol := &(cAlias+"->"+cAlias+"_GUIINT")
	
		BE4->(dbSetOrder(1))
		if BE4->(msSeek(xFilial('BE4')+cGuiSol))
			cTipAdm := BE4->BE4_TIPADM
		endIf
	
		&(cAlias+"->(dbGoto("+allTrim(str(nRecBD5))+"))")
		&(cAlias+"->(dbSetOrder("+allTrim(str(nOrdBD5))+"))")
		
	endIf
	
endIf

if &(cAlias)->(fieldPos(cAlias+"_TIPPRE")) > 0
	cTipPreFor := &(cAlias+"->"+cAlias+"_TIPPRE")
else
	cTipPreFor := ""
endIf

if empty(cTipPreFor)
	BAU->(dbSetOrder(1))
	BAU->(msSeek(xFilial("BAU")+cCodRDA))
	cTipPreFor := BAU->BAU_TIPPRE
	eval(bRest)
endIf

if &(cAlias+"->(fieldPos('"+cAlias+"_REGATE'))") > 0 .and. &(cAlias+"->(fieldPos('"+cAlias+"_GUIINT'))") > 0 .and. &(cAlias+"->(fieldPos('"+cAlias+"_REGFOR'))") > 0
	
	_uVar := PLSUSRINTE(cMatricUsr,dDatPro,cHorPro,.t.,.f.,cAlias)
	
	aArea := getArea()
	
	dbSelectArea(cAlias)
	recLock(cAlias,.f.)
	
	if valType(_uVar) == "A"
	
		if len(_uVar) > 0
	
			&(cAlias+"->"+cAlias+"_REGATE") := iIf(_uVar[1],"1","2")
	
			if &(cAlias+"->"+cAlias+"_REGATE") == "1"
	
				if empty(&(cAlias+"->"+cAlias+"_GUIINT")) .or. &(cAlias+"->"+cAlias+"_TIPGUI") <> G_HONORARIO
					&(cAlias+"->"+cAlias+"_GUIINT") := _uVar[2]+_uVar[3]+_uVar[4]+_uVar[5]
				endIf
				
			endIf
			
		else
			&(cAlias+"->"+cAlias+"_REGATE") := "2"
		endIf
	else
	
		&(cAlias+"->"+cAlias+"_REGATE") := iIf(_uVar,"1","2")
		
		if &(cAlias+"->"+cAlias+"_REGATE") == "1"
		
			if empty(&(cAlias+"->"+cAlias+"_GUIINT"))
				&(cAlias+"->"+cAlias+"_GUIINT") := "N/A"
			endIf
			
		endIf
		
	endIf
	
	// não podemos gravar guias de consulta em uma internação mesmo que esteja internado
	if  &(cAlias+"->"+cAlias+"_TIPGUI") == G_CONSULTA 
		&(cAlias+"->"+cAlias+"_GUIINT") := ''
	endif
		
	msUnLock()
	
	restArea(aArea)
endIf

//Inserido Tipo 10 para Guias de Recurso de Glosa
if cTipoGuia $  "01,02,06,10" 
	cRegAte := if(PLSUSRINTE(cMatricUsr,dDatPro,cHorPro,.f.,.t.,cAlias),"1","2")
else
	cRegAte := "1" //Guia de GIH estou em regime de internacao
endIf

//tem casos, como na mud de fase por lote, que o aDadUsr ainda nao esta carregado
if len(aDadUsr) == 0
	
	aRetAux := PLSDADUSR(cMatricComp,"1",.f.,dDatPro,BD6->BD6_CODPAD,BD6->BD6_CODPRO)
	
	if ! aRetAux[1]
		return({.f.,aRetAux[2],aBDXSeAnGl})
	else
		aDadUsr := PLSGETUSR()
	endIf
	
	if len(aDadUsr) > 12
		cVerPla := aDadUsr[12]
	endIf
	
endIf

BD6->(restArea(aAreaBD6))

while ! BD6->(eof()) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == cFilBD6 + cChaveGui
	
	If lHelp
		IncProc('Calculando pagamento e coparticipação.'+CHR(10)+CHR(13)+' Guia '+BD6->BD6_NUMERO+' evento '+BD6->BD6_SEQUEN)
		ProcessMessages()
	endIf
	
	aComEve  := PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO,BD6->BD6_TIPGUI,nil,nil,BD6->BD6_CODRDA,BD6->BD6_CODESP,BD6->BD6_SUBESP,BD6->BD6_CODLOC,'1')
	
	aComTmp := aClone(aComEve)
	
	BR8->(msSeek(cFilBR8+BD6->BD6_CODPAD+BD6->BD6_CODPRO))
	
	if getNewPar("MV_PLPGPAN",.f.) .and. !lMVPLPGPAN
		
		cQry := "SELECT BD7_CODUNM FROM " + retSqlName("BD7") + " WHERE BD7_FILIAL = '" + xFilial("BD7") + "' "
		cQry += "AND BD7_CODOPE = '" + Subs(cChaveGui,1,4) + "'"
		cQry += "AND BD7_CODLDP = '" + Subs(cChaveGui,5,4) + "'"
		cQry += "AND BD7_CODPEG = '" + Subs(cChaveGui,9,8) + "'"
		cQry += "AND BD7_NUMERO = '" + Subs(cChaveGui,17,8) + "'"
		cQry += "AND BD7_ORIMOV = '" + Subs(cChaveGui,25,1) + "'"
		cQry += "AND D_E_L_E_T_ = ' '"
		dbUseArea(.t.,"TOPCONN",tcGenQry(,,cQry),"TRBY7",.f.,.t.)
		
		lUnm := .f.
		while !TRBY7->(eof())
			
			if aScan(aComEve,{|x| x[1] == getNewPar("MV_PLUNMAN","PAP")}) > 0
				lUnm := .t.
			endIf
			
		TRBY7->(dbSkip())
		endDo
		
		TRBY7->(dbCloseArea())
		
		if !lUnm
			aUnmAUA := PLSUNMAUA(BD6->BD6_CODOPE,BD6->BD6_CODTAB,getNewPar("MV_PLUNMAN","PAP"),getNewPar("MV_PLSQPOR","3"),BD6->BD6_DATPRO,len(aComEve[1]))
			
			if len(aUnmAUA) > 0
				aadd(aComEve,aUnmAUA)
			endIf
			
		endIf
		
		lMVPLPGPAN := .t.
		
	endIf
	
	//Tratamento para os casos em que há dois ou mais procedimentos
	//cirurgicos na mesma Guia Devemos pegar o procedimento de maior
	//valor e verificar a quanti	dade de AUX  e aplicar aos outros procedimentos
	//que tenham menos AUX, para atender as normas da CBHPM.(CAPESSESP)
	// item (BR8->BR8_TIPEVE == "2")adicionado para que que ele vao vá ao while de bd6 e perca performane
	if getNewPar("MV_PLCAAUX","1") == "3" .and. !BD6->(eof()) .and. BR8->BR8_TIPEVE == "2"
		
		aCompTmp2 := {}
		aCompTmp2 := PLSDISTAUX(BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV),nil)
		
		if len(aCompTmp2) > 0
			PLEQUAAUX(aCompTmp2[1],aCompTmp2[2],aCompTmp2[3],aComEve,cCodPad,cCodPro)
		endIf
		
	endIf
	
	aCobertPro := {}
	
	//para utilizar quando for evento posicionado lBD6Pos = .t.
	nOldPF     	:= BD6->BD6_VLRPF
	nOldBPF    	:= BD6->BD6_VLRBPF
	nOldTAD    	:= BD6->BD6_VLRTAD
	nOldTPF    	:= BD6->BD6_VLRTPF
	
	cCodPad		:= BD6->BD6_CODPAD
	cCodPro		:= BD6->BD6_CODPRO
	nQtd		:= BD6->BD6_QTDPRO
	
	aRdas		:= {}
	nValCop		:= 0
	nVlrPagLiq	:= 0
	nVlrPagBru	:= 0
	
	// Criada essa variavel pois Vale dos Sinos solicitou o horario do evento
	// com 6 caracteres para o PE PLSRETCP e a funcao que trabalha com esse
	// PE nao tem tratativa de Alias, somente variaveis
	cHorPro6C   := BD6->BD6_HORPRO
	
	//em alguns clientes o horpro tem mais de 4 posicoes... mas todos os cadastro de horario especial so tem 4 ou seja eu forco ele ter 4...
	cHorPro		:= substr(strTran(BD6->BD6_HORPRO,':',''),1,4)
	aQtdPer		:= {}
	lCirurgico	:= .f.
	nPerVia		:= 100
	
	//se for doppler excluir bd7, recriar para recalcular novamente...
	lDoppler := ProcDop(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB)
	
	if lDoppler .and. ( !lValorPagto .or. !lValorCobr )
		
		getTotBD6(aMatTOTCAB)
		
		BD6->(dbSkip())
		loop
	endIf
	
	if lDoppler
		
		BD7->(dbSetOrder(1))
		if BD7->(msSeek(cFilBD6+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			
			while ! BD7->(eof()) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == cFilBD6+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
				
				BD7->(recLock("BD7",.f.))
					BD7->(DbDelete())
				BD7->(msUnLock())

			BD7->(dbSkip())
			endDo
			
		endIf
		
		PLS720IBD7(&(cAlias+"->"+cAlias+"_PACOTE"),BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
					BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",BD6->BD6_SEQUEN,;
					BCL->BCL_CDORIT,BCL->BCL_TIPGUI,BD6->BD6_DATPRO,,,,,,,,aMatCom,aPartic)
		
	endIf
	
	if BD6->BD6_PROCCI == "1"
	
		lCirurgico	:= .t.
	
		if lBD7_PERVIA .and. lBD3_CONSVA
			nPerVia	:= BD6->BD6_PERVIA
		endIf
		
	endIf
	
	if lBD6_REGPAG
		cRegPag := BD6->BD6_REGPAG
	endIf
	
	if lBD6_REGCOB
		cRegCob := BD6->BD6_REGCOB
	endIf
	
	if cTipoGuia $ "03,05" //internacao
	
		cPadInt := BE4->BE4_PADINT
		cPadCon := BE4->BE4_PADCON
		cRegInt := BE4->BE4_REGINT
		
		//regime atendimento
		cRegAte := "1" 
		
		dDatCir := BD6->BD6_DATPRO
		cHorCir := substr(strTran(BD6->BD6_HORPRO,':',""),1,4)
		
	else
	
		dDatCir := BD6->BD6_DATPRO
		cHorCir := substr(strTran(BD6->BD6_HORPRO,':',""),1,4)
		
		//eu so trato tipo de acomodacao quando o cara ta internado
		if cRegAte == '1' 
		
			if lBD5_PADINT
				cPadInt := BD5->BD5_PADINT
			endIf
			
			if lBD5_PADCON
				cPadCon := BD5->BD5_PADCON
			endIf
			
		endIf
		
	endIf
	
	//monta BD6_QTDX (1,2,3,4,5,6) se necessario
	aQtdPer := PlMonQtPer(BD6->BD6_SEQUEN,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_QTDPRO,;
						  .f.,cFilBD6 + cChaveGui,BD6->BD6_DATPRO,nil,nil,nil,nil,BD6->BD6_CODRDA,BD6->BD6_CODLOC)
	
	// O objetivo desta alteracao eh permitir que o valor pago pela opera-
	// dora pelo material/procedimento de alto custo (existe uma NF de En-
	// trada) nao seja pago a Rede de Atendimento e seja devidamente co-
	// brado do cliente (se for o caso).
	lDesblBD7  := .f.
	
	if cTipoGuia $ "03|05" .and. lBR8_ALTCUS .and. ;
	   PLSPOSGLO(PLSINTPAD(),__aCdCri109[1],__aCdCri109[2],clocalExec,"1") .and. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri109[1]} ) .and. ; // Critica "066" Ativa
	   PLSPOSGLO(PLSINTPAD(),__aCdCri110[1],__aCdCri110[2],clocalExec,"1") .and. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri110[1]} ) .and. ; // Critica "067" Ativa
	   PLSPOSGLO(PLSINTPAD(),__aCdCri111[1],__aCdCri111[2],clocalExec,"1") .and. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri111[1]} )         // Critica "068" Ativa

		// Mudanca de Fase e eh Material/Procedimento de Alto Custo
		if (lValorCobr .and. lValorPagto) .and. (BR8->BR8_ALTCUS == "1") .and. empty(BD6->BD6_SEQIMP)
			
			// Se eh PRE-PAGAMENTO com CO-PARTICIPACAO ou se nao eh PRE-PAGAMENTO, de-
			// ve cobrar o material/procedimento de alto custo.
			lTemCobr := (allTrim(BA3->BA3_MODPAG) <> "1") .or. (allTrim(BA3->BA3_MODPAG) == "1" .and. ;
						((BA3->BA3_TIPOUS == "1" .and. lBI3_CPFM .and. BI3->BI3_CPFM == "1") .or. ; 	// Co-participacao PF ou
						 (BA3->BA3_TIPOUS == "2" .and. lBT6_CPFM .and. BT6->BT6_CPFM == "1") )) 		// Co-participacao PJ
			
			// Pesquisa tabela de relacionamento entre NF Entrada x Guias Internacao
			B19->(dbSetOrder(2))
			
			lTemNFE := B19->(msSeek(xFilial("B19")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			
			// Se encontrou o relacionamento, busca a NF Entrada para obter o valor a cobrar/pagar
			if lTemNFE
				SD1->(dbSetOrder(1)) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
				lTemNFE := SD1->(msSeek(xFilial("SD1")+B19->(B19_DOC+B19_SERIE+B19_FORNEC+B19_LOJA+B19_COD+B19_ITEM)))
			endIf
			
			// Se encontrou NF de Entrada:
			// O valor a pagar/cobrar sera o valor da NF de Entrada e deve bloquear o
			// pagamento deste material/procedimento de alto custo.
			if lTemNFE
				
				// Se nao ha valor a pagar apresentado ou se deve cobrar do cliente (pre-
				// pagamento com co-participacao ou outras formas de cobranca) e nao ha
				// valor a cobrar apresentado, atualiza valor a pagar/cobrar apresentado
				// com o valor encontrado na nota fiscal de entrada e envia a guia para
				// conferencia para que o cliente confira/altere o valor a pagar/cobrar
				// do material/procedimento de alto custo.
				if (BD6->BD6_VLRAPR == 0) .or. (lTemCobr .and. BD6->BD6_VLRACB == 0)
					
					PLSPOSGLO(PLSINTPAD(),__aCdCri109[1],__aCdCri109[2],clocalExec,"1")
					
					// para nao calcular `n` vezes na valorizacao da guia
					nQtdPro := 1 / SD1->D1_QUANT
					
					BD6->(recLock("BD6", .f.))
						
						BD6->BD6_VLRAPR := iIf(getNewPar('MV_PLAPCUS','0') == '0', SD1->D1_TOTAL * nQtdPro, SD1->D1_CUSTO * nQtdPro)
						
						if lBD6_PRTXPG 
							BD6->BD6_VLTXAP := ( BD6->BD6_VLRAPR * BD6->BD6_PRTXPG) / 100
						endIf
						
						if lTemCobr
							BD6->BD6_VLRACB := BD6->BD6_VLRAPR
						endIf
						
						BD6->BD6_BLOPAG := "1"
						BD6->BD6_MOTBPG := __aCdCri109[1]
						BD6->BD6_DESBPG := PLSBCTDESC()
						
						if lBD6_NFE
							BD6->BD6_NFE := SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM)
						endIf
						
					BD6->(msUnLock())
					
				// Se ha valor a cobrar apresentado, ou valor a pagar apresentado, signi-
				// fica que a guia ja esteve em conferencia (em funcao do "if" acima) e o
				// sistema esta mudando novamente a fase da guia. Neste caso bloqueia pa-
				// gamento do material/procedimento de alto custo e nao envia novamente
				// para a conferencia.
				else
					
					PLSPOSGLO(PLSINTPAD(),__aCdCri111[1],__aCdCri111[2],clocalExec,"1")
					
					BD6->(recLock("BD6", .f.))
						BD6->BD6_BLOPAG := "1"
						BD6->BD6_MOTBPG := __aCdCri111[1]
						BD6->BD6_DESBPG := PLSBCTDESC()
						
					BD6->(msUnLock())
					
				endIf
				
			// Se nao encontrou NF Entrada:
			// O valor a pagar/cobrar devera ser informado (digitado pelo usuario).
			else
				
				// Se nao ha valor a pagar apresentado ou se deve cobrar do cliente (pre-
				// pagamento com co-participacao ou outras formas de cobranca) e nao ha
				// valor a cobrar apresentado, envia a guia para conferencia para forcar
				// a digitacao do valor a pagar/cobrar do material/procedimento de alto
				// custo.
				if (BD6->BD6_VLRAPR == 0) .or. (lTemCobr .and. BD6->BD6_VLRACB == 0)
					
					PLSPOSGLO(PLSINTPAD(),__aCdCri110[1],__aCdCri110[2],clocalExec,"1")
					
					BD6->(recLock("BD6", .f.))
					
						BD6->BD6_BLOPAG := "1"
						BD6->BD6_MOTBPG := __aCdCri110[1]
						BD6->BD6_DESBPG := PLSBCTDESC()
						
					BD6->(msUnLock())
					
				else
					
					// Se ha valor a cobrar apresentado, ou valor a pagar apresentado, signi-
					// fica que a guia ja esteve em conferencia (em funcao do "if" acima) e o
					// sistema esta mudando novamente a fase da guia. Neste caso conclui a mu-
					// danca de fase sem criticas/bloqueio de pagamento.
					BD6->(recLock("BD6", .f.))

						BD6->BD6_BLOPAG := "0"
						BD6->BD6_MOTBPG := ""
						BD6->BD6_DESBPG := ""
						
					BD6->(msUnLock())
					
					lDesblBD7 := .t.
				endIf
				
			endIf
			
		endIf
		
	endIf
	
	aUnidsBlo 	:= {}
	aUnidsRPB 	:= {}
	nTotBD7		:= 0
	aRdaAux   	:= {}
	
	BD7->(dbSetOrder(1))
	if BD7->(msSeek(cFilBD6+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		
		while ! BD7->(eof()) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == cFilBD6+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
			
			// Caso o pagamento tenha sido bloqueado para forcar a guia ir para a
			// conferencia, quando desbloqueia a guia (BD6_BLOPAG := "0"), o sis-
			// tema nao esta regravando o campo "BD7_BLOPAG".
			// Por isso, faz o desbloqueio neste momento.
			if lDesblBD7
				
				BD7->(recLock("BD7", .f.))
					BD7->BD7_BLOPAG := "0"
					BD7->BD7_MOTBLO := ""
					BD7->BD7_DESBLO := ""
				BD7->(msUnLock())
				
			elseIf BD6->BD6_MOTBPG $ "066/067/068"
				
				BD7->(recLock("BD7", .f.))
					BD7->BD7_BLOPAG := "1"
					BD7->BD7_MOTBLO := BD6->BD6_MOTBPG
					BD7->BD7_DESBLO := BD6->BD6_DESBLO
				BD7->(msUnLock())
				
			endIf
			
			if lBD6_NFE .and. lBD7_NFE .and. !empty(BD6->BD6_NFE)
				
				BD7->(recLock("BD7", .f.))
					BD7->BD7_NFE := BD6->BD6_NFE
				BD7->(msUnLock())
				
			endIf
			
			if len(aComEve) > 0
				
				nPosUnd := ascan(aComEve,{|x| x[1] == BD7->BD7_CODUNM})
				
				if nPosUnd > 0
					lBloqUnd :=  iIf(aComEve[nPosUnd,13] == '1',.t.,.f.)
				else
					lBloqUnd := .f.
				endIf
				
			else
				lBloqUnd := .f.
			endIf
			
			aadd(aUnidsRPB,{BD7->BD7_CODUNM,BD7->BD7_NLANC})

			if ( BD7->BD7_BLOPAG == "1" .or. lBloqUnd .or. BD6->BD6_BLOPAG == '1' )
				aadd(aUnidsBlo,{BD7->BD7_CODUNM,BD7->BD7_NLANC})
			endIf
			
			//checo depois se existe alguma unidade a ser paga
			nTotBD7 += 1
			
			if BAU->BAU_CODIGO <> BD7->BD7_CODRDA
				
				BAU->(dbSetOrder(1))
				BAU->(msSeek(cFilBAU+BD7->BD7_CODRDA))
				
				cCodRDA := BD7->BD7_CODRDA
				
			endIf
			
			if BD7->BD7_CODRDA == BD6->BD6_CODRDA .or. empty(BD6->BD6_CDPFRE)
				
				aadd(aRdas,{BD7->BD7_CODUNM,;
							BD7->BD7_CODRDA,;
							iIf(!empty(BD7->BD7_CODLOC) .and. (BD7->BD7_CODRDA <> BD6->BD6_CODRDA) ,BD7->BD7_CODLOC,BD6->BD6_CODLOC),;
							BD7->BD7_CODESP,;
							0,;
							BAU->BAU_TIPPRE,;
							BD7->BD7_VLRAPR,;
							iIf(lBD7_PERVIA .and. lCirurgico,BD7->BD7_PERVIA,0),;
							BD7->BD7_NLANC,;
							iIf( lBD7_CONSFT,BD7->BD7_CONSFT,"1")})
				
			else
				
				BC1->(dbSetOrder(1))
				if BC1->(msSeek(cFilBC1+BD6->(BD6_CODRDA+BD6_CODLOC+BD6_CODESP+BD6_CDPFRE)))
					
					aadd(aRdas,{BD7->BD7_CODUNM,;
								BD7->BD7_CODRDA,;
								BC1->BC1_CODLOC,;
								BC1->BC1_CODESP,;
								0,;
								BAU->BAU_TIPPRE,;
								BD7->BD7_VLRAPR,;
								iIf(lBD7_PERVIA .and. lCirurgico,BD7->BD7_PERVIA,0),;
								BD7->BD7_NLANC,;
								iIf(lBD7_CONSFT,BD7->BD7_CONSFT,"1")})
					
				else
					
					aadd(aRdas,{BD7->BD7_CODUNM,;
								BD7->BD7_CODRDA,;
								iIf(lBD7_CODLOC,BD7->BD7_CODLOC,BD6->BD6_CODLOC),;
								iIf(lBD7_CODESP,BD7->BD7_CODESP,BD6->BD6_CODESP),;
								0,;
								BAU->BAU_TIPPRE,;
								BD7->BD7_VLRAPR,;
								iIf(lBD7_PERVIA .and. lCirurgico,BD7->BD7_PERVIA,0),;
								BD7->BD7_NLANC,;
								iIf(lBD7_CONSFT,BD7->BD7_CONSFT,"1")})
					
				endIf
				
			endIf
			
			//Bloqueio pagamento conforme PE + parametro
			PLCrit063(cTipoGuia, clocalExec, nRecBD6, nRecBD7, @aBDXSeAnGl)
			
		BD7->(dbSkip())
		endDo
		
		if len(aUnidsRPB) == len(aUnidsBlo)
			lBloPag := .t.
		endIf
		
	endIf
	
	//verifica usuario generico, bloqueia e envia para conferencia
	setUsuGer()
	
	//se for uma guia de SADT ou GHI e tem AUXILIAR ou AUXILIAR DO ANESTESISTA e nao tem HONORARIO OU HONORARIO DO ANESTESITA
	//eu tenho que buscar aonde estao estes HONORARIOS para descobrir se eu paguei o honorario para uma RDA diferente
	if BD6->BD6_TIPGUI $ G_SADT_ODON +"|"+ G_HONORARIO .and. ;
			( (aScan(aRdas,{|x| x[1] $ "AUX,AUR" }) > 0 .and. aScan(aRdas,{|x| x[1] $ getNewPar("MV_PLSCHMP","HM,PPM,HMR") }) == 0) .or.;
			  (aScan(aRdas,{|x| x[1] $ "AUA"     }) > 0 .and. aScan(aRdas,{|x| x[1] $ getNewPar("MV_PLSCHMA","PA,PAP,PAR") }) == 0))
		
		aRdaAux := pBusAuGui(cAlias,lCirurgico,BD6->BD6_TIPGUI)
		
	endIf
	
	eval(bRest)
	
	// Busco o valor do pacote
	if PLSALIASEXI("B43")
		
		aPacote := {0,0,{},""}
		
		B43->(dbSetOrder(1))
		if B43->(msSeek(xFilial("B43") + cChaveGui + BD6->BD6_SEQUEN) )
			
			while !B43->(eof()) .and. B43->(B43_FILIAL+B43_CODOPE+B43_CODLDP+B43_CODPEG+B43_NUMERO+B43_ORIMOV+B43_SEQUEN) == xFilial("B43")+cChaveGui+BD6->BD6_SEQUEN
				
				aadd(aPacote[3],{B43->B43_CODPAD,B43->B43_CODPRO,B43->B43_VALFIX,B43->B43_VALCH,B43->B43_PRINCI,B43->B43_TIPO})
				
				aPacote[1] += B43->B43_VALFIX
				aPacote[2] += B43->B43_VALCH
				aPacote[4] := B43->B43_NIVPAC
				
			B43->(dbSkip())
			endDo
			
		endIf
		
	endIf
	
	lCalcTX := .t.
	
	//caso seja PTU verifica se e para considerar a taxa administrativa
	if !empty(BD6->BD6_SEQIMP) .and. lBRJ_TPCOB
		
		BRJ->(dbSetOrder(1))//BRJ_FILIAL+BRJ_CODIGO
		if BRJ->(dbSeek(xFilial("BRJ") + BD6->BD6_SEQIMP)) .and. BRJ->BRJ_TPCOB == '1'
			lCalcTX := .f.
		endIf
		
	endIf
	
	//valoracao do pagamento
	if lValorPagto
		
		if lHabThasMap
			
			//A objetivo deste bloco é verificar se a valoração de um determinado item já foi executada 
			//dentro de uma guia. Se sim, não preciso valorar
			//novamente, basta aproveitar o conteudo valorado anteriormente.
			//Todas as variaveis abaixo podem sofrer alteracao por procedimento dentro da mesma guia, então, 
			//impactam de alguma forma na valoração do evento.
			//As variaveis que estão comentadas precisam ser revisadas para ver o impacto.
			
			__oPlsCalcEv := PRetCalEve()
			
			cChavePar := cCodPad
			cChavePar += cCodPro
			cChavePar += allTrim(str(nQtd))
			cChavePar += dtos(BD6->BD6_DATPRO)
			cChavePar += allTrim(str(BD6->BD6_VLRAPR))
			
			if lBR8_QTDPER .and. BR8->BR8_QTDPER == "1"
				PlArrToS(aQtdPer,@cChavePar)
			endIf
			
			if len(aComEve) > 0
				cChavePar += iIf(aComEve[1,10] == '1',cHorPro,'')	//cHorPro ? Se nao calcula horario especial nao preciso considerar a hora
				cChavePar += iIf(aComEve[1,10] == '1',cHorCir,'') 	//Se o procedimento não tem horario especial eu nao preciso considerar a hora
			endIf
			
			PlArrToS(aRdas,@cChavePar)
			PlArrToS(aUnidsBlo,@cChavePar)
			
			cChavePar += allTrim(str(BD6->BD6_VLRAPR))
			cChavePar += iIf(lCirurgico,'1','0')
			cChavePar += allTrim(str(nPerVia))
			cChavePar += allTrim(str(BD6->BD6_QTDPRO))
			cChavePar += iIf(lCalcTX,'1','0')
			
			//Gero um hash com a chave para que fique menor, assim é mais rapida a pesquisa no ascan
			cChavePar := MD5( cChavePar, 2 )
			
			lGet := __oPlsCalcEv:get(cChavePar,@aValor)
			
		endIf
		
		//valor de pagamento		
		if !lGet
		
			aValor := PLSCALCEVE(cCodPad,cCodPro,cMesPag,cAnoPag,cCodInt,cCodRDA,cEspec,cSubEsp,;
								 cCodLoc,nQtd,BD6->BD6_DATPRO,aDadUsr[48],cPadInt,cRegAte,BD6->BD6_VLRAPR,aDadUsr,cPadCon,;
								 aQtdPer,nil,nil,nil,nil,cHorPro,aRdas,nil,BD6->BD6_PROREL,BD6->BD6_PRPRRL,;
								 aValAcu,lReembolso,dDatCir,cHorCir,{},cTipoGuia,.f.,BD6->BD6_VLRAPR,{},nil,;
								 lCirurgico,nPerVia,cRegPag,cRegCob,BD6->BD6_QTDPRO,nil,aPacote,cChaveGui,BD6->BD6_SEQUEN,;
								 nil,nil,cRegInt,cFinAte,cChaveLib,nil,nil,lCalcTX,aRdaAux,cTipAdm,aComEve,,BD6->BD6_RDAEDI)
			
			//Alimenta o HashMap com o retorno ja calculado para buscas posteriores do mesmo procedimento.
			if lHabThasMap
				__oPlsCalcEv:set(cChavePar,aValor)
			endIf
			
		endIf
		
		//Verifica se teve critica de tabela para pagamento de pacote nao encontrada
		for nTbPg := 1 to len(aValor[1])
			
			if len(aValor[1][nTbPg]) >= 1 .and. valType(aValor[1][nTbPg]) == "A" .and. valType(aValor[1][nTbPg,1]) == "A" .and. len(aValor[1][nTbPg,1]) >= 3 .and. valType(aValor[1][nTbPg,1,3]) == "L" .and. !aValor[1][nTbPg,1,3]
				
				lRet := .f.
				
				aadd(aRetCom,{{aValor[1][nTbPg,1,6],aValor[1][nTbPg,1,4],BD6->(BD6_CODPAD+"-"+BD6_CODPRO),"2","1",BD6->BD6_CODPAD,BD6->BD6_CODPRO}})
				
				Exit
			endIf
			
		next
		
		//TODO - rever este ponto executando a calceve novamente 
		if !empty(cTbCompara) .and. aValor[3] $ cTbCompara .and. !empty(BD6->BD6_PROREL) .or. (getNewPar("MV_PLCAAUX","1") = "3" .and. BR8->BR8_TIPEVE == "2") 
			
			PLS720IBD7(&(cAlias + "->" + cAlias + "_PACOTE"),BD6->BD6_VLPGMA,BD6->BD6_CDPDRC,BD6->BD6_PROREL,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
						BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",BD6->BD6_SEQUEN,;
						BCL->BCL_CDORIT,BCL->BCL_TIPGUI,BD6->BD6_DATPRO,nil, , nil, nil, .t., cUnCompara,,aMatCom,aPartic,,,,aComEve)
			
			aValor := PLSCALCEVE(cCodPad,cCodPro,cMesPag,cAnoPag,cCodInt,cCodRDA,cEspec,cSubEsp,;
								 cCodLoc,nQtd,BD6->BD6_DATPRO,aDadUsr[48],cPadInt,cRegAte,BD6->BD6_VLRAPR,aDadUsr,cPadCon,;
								 aQtdPer,nil,nil,nil,nil,cHorPro,aRdas,nil,BD6->BD6_PROREL,BD6->BD6_PRPRRL,;
								 aValAcu,lReembolso,dDatCir,cHorCir,{},cTipoGuia,.f.,BD6->BD6_VLRAPR,{},nil,;
								 lCirurgico,nPerVia,cRegPag,cRegCob,BD6->BD6_QTDPRO,nil,aPacote,cChaveGui,BD6->BD6_SEQUEN,;
								 .t.,cUnCompara,cRegInt,cFinAte,cChaveLib,nil,nil,lCalcTX,aRdaAux,cTipAdm,aComEve,,BD6->BD6_RDAEDI)
		endIf

		for nInd := 1 to len(aValor[1])
			
			if ! empty(aValor[1][nInd][4])
				
				aadd(aCri,{aValor[1][nInd][6],aValor[1][nInd][4],"","","",cCodPad,cCodPro,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
				
			endIf
			
		next
		
		nVlrBPR   := aValor[2]

		cCodTab   := aValor[3]
		cAliasTab := aValor[4]
		nPercHEsp := aValor[5]
		
		if len(aValor) >= 6
			nPrTxPag := aValor[6]
		endIf

		if len(aValor) >= 9
			nPerInss := aValor[9]
		endIf
		
		nTotGuia += nVlrBPR
		
		if nVlrBPR > 0

			aAux  := aClone(aValor[1])
			
			BD6->(recLock("BD6",.f.))
				BD6->BD6_CODTAB := cCodTab
				BD6->BD6_ALIATB := cAliasTab
				BD6->BD6_PERHES := nPercHEsp
			BD6->(msUnLock())
			
			aRetFun := PL720GPG(aAux, nVlrBPR, clocalExec, nPercHEsp, aUnidsBlo, nPrTxPag, aRetFun, nDifUs, nVlrDifUs, aBDXSeAnGl, lRecGlo, lBloPag, cTipoGuia, nPerInss)
			
			if len(aRetFun) >= 3
				
				nVlrPagBru := aRetFun[3]
				
				if len(aRetFun) >= 4
					nVlrTxPg := aRetFun[4]
				endIf
				
				if len(aRetFun) >= 5
					nVlrPagLiq := aRetFun[5]
				endIf
				
			endIf
			
			if nPrTxPag > 0
				PlTrtTxPa(nPrTxPag,nVlrPagBru,aDadUsr,nVlrTxPg,aRetFun,clocalExec)
			endIf
			
			if lRet .and. ! aRetFun[1]
				lRet := .f.
			endIf
			
		else
			
			aRetFun := PL720GPG({}, nVlrBPR, clocalExec, nPercHEsp, aUnidsBlo, nPrTxPag, aRetFun, nDifUs, nVlrDifUs, aBDXSeAnGl, lRecGlo, lBloPag, cTipoGuia, nPerInss)
			
			nVlrPagBru := aRetFun[3]
			
			if len(aRetFun) >= 4
				nVlrTxPg := aRetFun[4]
			endIf
			
			if len(aRetFun) >= 5
				nVlrPagLiq := aRetFun[5]
			endIf
			
			if lRet .and. ! aRetFun[1]
				lRet := .f.
			endIf

		endIf
		
	else
		
		aValor 		:= {}

		cCodTab   	:= ""
		cAliasTab 	:= ""
		nVlrBPR   	:= 0
		nPercHEsp 	:= 0
		nPrTxPag  	:= 0
		nPerInss	:= 0
		nVlrPagLiq 	:= 0
		nVlrPagBru 	:= 0
		
	endIf
	
	aadd(aValAcu,{BD6->BD6_CODPAD,BD6->BD6_CODPRO,aValor,BD6->BD6_DATPRO,cHorPro})
		
	//valoracao cobranca
	if lValorCobr

		// atualizo a variavel nVlrPagLiq quando revalorizar somente cobrança
		if !lValorPagto
			
			nVlrPagLiq	:= 0
			nVlrPagBru	:= 0
			
			//Se nao foi bloqueado
			cQrVlLq := " SELECT SUM(BD7_VLRMAN) BD7_VLRMAN, SUM(BD7_VLRPAG) BD7_VLRPAG "
			cQrVlLq += "   FROM " + retSqlName("BD7")
			cQrVlLq += "  WHERE BD7_FILIAL = '" + xFilial("BD7") + "' "
			cQrVlLq += "    AND BD7_CODOPE = '" + BD6->BD6_CODOPE + "' AND BD7_CODLDP = '" + BD6->BD6_CODLDP + "' "
			cQrVlLq += "    AND BD7_CODPEG = '" + BD6->BD6_CODPEG + "' AND BD7_NUMERO = '" + BD6->BD6_NUMERO + "' "
			cQrVlLq += "    AND BD7_ORIMOV = '" + BD6->BD6_ORIMOV + "' AND BD7_SEQUEN = '" + BD6->BD6_SEQUEN + "' "
			cQrVlLq += "    AND BD7_BLOPAG <> '1' AND D_E_L_E_T_ = ' '"
			
			cQrVlLq := changeQuery(cQrVlLq)
			
			dbUseArea(.t.,"TOPCONN",tcGenQry(,,cQrVlLq),"VLRLIQ",.f.,.t.)
			
			if !VLRLIQ->(eof())
				
				nVlrPagLiq := VLRLIQ->BD7_VLRMAN
				nVlrPagBru := VLRLIQ->BD7_VLRPAG
				
			endIf
			
			VLRLIQ->(dbCloseArea())
			
		endIf
	
		//TODO - necessario revista esta parte e a funcao setCOPATP -  inclusao do MV_PLCPBRU para tratamento futuro
		//SADT , Internação , Resumo
		if cTipoGuia $ "02,03,05" .and. getNewPar("MV_PLCPBRU","0") == "1" 
			
			setCOPATP(cTipoGuia, nVlrPagBru, @lValorCobr, @nValCopF, lAnaGloCP, @lNovaCoP, cMatricUsr)
			
		endIf
		
		aCompoPF := {}
		
		//for um usuario valido e nao a cobranca nao estiver bloqueada
		if aDadUsr[1] .and. BD6->BD6_BLOCPA <> '1'
			
			cAutNiv := BD6->BD6_NIVAUT
			
			if lBD6_CHVNIV
				cChvNiv := BD6->BD6_CHVNIV
			else
				cChvNiv := ""
			endIf
			
			lCompra := .f.
			
			//E uma guia comprada (BEA_GUIACO = '1') so que sabemos que pode ser tanto uma compra
			//normal ou uma co-participacao que deve ser paga no ato
			//por isso que somente deve ser considerado como compra se BEA_GUIACO e '1' E nao foi paga no ato
			if BD6->BD6_GUIACO == "1" .and. BD6->BD6_PAGATO <> "1"
				lCompra := .t.
			endIf
			
			//se nao for uma guia comprada
			if !lCompra .and. getNewPar("MV_PLSCPFB","0") == "0"
				aUndBloCob := aClone(aUnidsBlo)
			else
				aUndBloCob := {}
			endIf
			
			nVlrAprCob := 0
			
			if lBD6_VLRACB
				nVlrAprCob := BD6->BD6_VLRACB
			endIf
			
			// Se vier da auditoria, refaz a chamada de autorizacao para obter o nivel de autorizacao 
			//para poder revalorizar corretamente.
			if empty(cAutNiv) .or. lAuditoria
			
				//rodo para pegar o nivel de cobertura, vou precisar para calcular a co participacao
				aCobertPro := PLSAUTPDIR(cCodInt,SubStr(cMatricComp,5,12),cCodPad,cCodPro,aDadUsr,dDatPro,cHorPro,nil,nil,.f.,nil,nQtd,nil,nil,nil,;
										cGuiaOpe,cGuiaEmp,aDadUsr[11],aDadUsr[12],.t.,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,;
										{.f.,.f.,.f.,.f.,.t.,.t.,.t.,.f.,.f.,.f.,.f.})
				
				if aCobertPro[1]
					cAutNiv := aCobertPro[3]
					cChvNiv := aCobertPro[4]
				endIf
				
			endIf
			
			//TODO - REVER este ponto 
			if existBlock("PLSGCOBA") .and. funName() == "RPC"
				cNumeroGuia := BD5->(BD5_CODOPE+BD5_ANOAUT+BD5_MESAUT+BD5_NUMAUT) 
				cChaveAux	:= aDadUsr[37] + aDadUsr[11] + aDadUsr[12] //Codint + CodPla + VerPla
				cChvNiv 	:= execBlock("PLSGCOBA",.F.,.F.,{cAutNiv,xFilial(cAutNiv),cChaveAux,cCodPad,cCodPro,cMatricComp,cNumeroGuia,dDatPro,cCodInt,aDadRda,nQtd})
			endIf
					
			aValor := PLSCALCCOP(cCodPad,cCodPro,cMesPag,cAnoPag,cCodRDA,cEspec,cSubEsp,cCodLoc,nQtd,BD6->BD6_DATPRO,.f.,;
								"2",nVlrBPR,cGrpInt,aDadUsr,cPadInt,cPadCon,aQtdPer,cRegAte,nVlrAprCob,.t.,lCompra,cHorPro,aRdas,;
								cOpeRDA,cTipPreFor,BD6->BD6_PROREL,BD6->BD6_PRPRRL,aValAcu2,cAutNiv,cChvNiv,dDatCir,cHorCir,;
								BD6->BD6_CID,aUndBloCob,cTipoGuia,aCobAcu,BD6->BD6_VLRAPR,{},BD6->BD6_MODCOB,;
								nVlrPagBru,BD6->(recno()),lCirurgico,nPerVia,cRegPag,cRegCob,BD6->BD6_QTDPRO,nil,;
								aPacote,cChaveGui,BD6->BD6_SEQUEN,aRetCom,cRegInt,cFinAte,aValor,cChaveLib,lAuditoria,;
								iIf (lBD6_DENREG,BD6->BD6_DENREG,""),iIf(lBD6_FADENT,BD6->BD6_FADENT,""),lMudarFase,cHorPro6C,,;
								nVlrPagLiq)
			
			if aValor[1] .and. iIf(len(aValor) >= 27, !aValor[27],.t.)
				
				//base e valor da coparticipacao
				nPerCop   := aValor[05]
				nValCop   := aValor[09]
				
				nVlrBPF   := aValor[11]
				nVlrTPF   := aValor[12]
				nVlrPF    := aValor[13]
				
				//taxa
				nPerTAD   := aValor[07]
				nVlrTAD   := aValor[14]

				cAliasEn  := aValor[15]
				cPgNoAto  := aValor[16]
				aCompoPF  := aValor[17]
				
				cCDTBRC	  := iIf( len(aCompoPF) > 0, aCompoPF[3],"" )
				
				if len(aValor) >= 26
					nPrCbHEsp := if(len(aValor) >= 26,aValor[26],0)
				endIf

				//pagar coparticipacao para RDA somente com utilizacao do ponto de entrada PLSRETC2
				cPdDrRDA  := if(len(aValor) >= 18,aValor[18],"0")
				nLimFra   := if(len(aValor) >= 19,aValor[19],0)
				nSlvBase  := if(len(aValor) >= 20,aValor[20],0)
				nSlvPerc  := if(len(aValor) >= 21,aValor[21],0)
				nSlvTx    := if(len(aValor) >= 22,aValor[22],0)
				nSlvTotal := if(len(aValor) >= 23,aValor[23],0)
				nPerda    := if(len(aValor) >= 24,aValor[24],0)
				cFranquia := if(len(aValor) >= 25,aValor[25],"0")
				nPrCbHEsp := if(len(aValor) >= 26,aValor[26],0)
				nPerMaj	  := if(len(aValor) >= 29,aValor[29],0)
				
				 
				if nLimFra > 0
					setLimFra(nLimFra, nVlrTAD, @nVlrBPF, @nVlrTPF, @nVlrPF)
				endIf	

				//A funcao PlPagNaRDA nao deveria existir o calculo deve ser feito no PE -> PLSRETC2
				if cPdDrRDA == "1" .and. lValorCobr .and. lValorPagto
					PlPagNaRDA()
				endIf
				
			else
				
				aCompoPF := {}
				
				//Se nao houve co-participacao devo zerar dados de co-participacao do BD6XBD7
				//Este caso serve para situacoes onde existia co-participacao lancada e na revalorizacao
				//ela foi retirada. neste caso e executada a funcao generica para limpar dados do bd6 atual...
				if nVlrBPF > 0
				
					PLS720ZCB("1",cChaveGui,cAlias,.t.)
					
				else
				
					if lBD6_CNTCOP
					
						BD6->(recLock("BD6",.f.))
							BD6->BD6_CNTCOP := "1"
						BD6->(msUnLock())
						
					endIf
					
				endIf
				
				nPrCbHEsp := 0
				
			endIf
			
			aadd(aValAcu2,{BD6->BD6_CODPAD,BD6->BD6_CODPRO,aCompoPF,BD6->BD6_DATPRO,cHorPro})
			
			aadd(aCobAcu,{BD6->BD6_CODPAD,BD6->BD6_CODPRO,aValor})
			
			//coparticipacao encontrada
			if len(aCompoPF) > 0 
				
				PL720GCP(aCompoPF[1], nPerCop, nValCop, nVlrBPF, nVlrPF, nVlrTPF, nVlrTAD, nPerTAD,;
					 	 nPrCbHEsp, cAliasEn, cPgNoAto, nPerMaj, aCobertPro, cFranquia,;
					 	 nSlvTotal, nSlvBase, nLimFra, nPerda, nSlvTx, nSlvPerc, cPdDrRDA, cCDTBRC)	
					 	  
			endIf
			
		endIf

		//setCOPATP muda o valor da lNovaCoP
		if lNovaCoP
		
			aadd(aDadBD6,{	BD6->BD6_CODOPE,;
							BD6->BD6_CODLDP,;
							BD6->BD6_CODPEG,;
							BD6->BD6_NUMERO,;
							BD6->BD6_ORIMOV,;
							BD6->BD6_SEQUEN,;
							BD6->BD6_VLRPF,;
							BD6->BD6_PERTAD,;
							BD6->BD6_PERCOP})
		endIf
		
	endIf	

	//revaloracao pagamento, cobranca ou pagamento e cobranca
	//revica se tem glosa e considera
	if lProcRev
		
		//esta funcao se encontrar BDX muda a fase da guia.
		P720NewBDX(aRetFun,cAlias,@lHelp)
		
		lRet := aRetFun[1]
		
	endIf
	
	//totais para atualizar o cabecalho da guia
	getTotBD6(aMatTOTCAB)
	
	//somente para o evento posicionado
	if lBD6Pos
		exit
	endIf
	
BD6->(dbSkip())	
endDo

if existBlock("PLS720EV")
	
	aRetPto := execBlock("PLS720EV",.f.,.f.,{cTipoGuia,clocalExec,lValorCobr,lValorPagto,cAlias,cChaveGui,lRet,aRetFun})

	if valType(aRetPto) == "A"
		lRet    := aRetPto[1]
		aRetFun := aRetPto[2]
	endIf

endIf
	
//TODO - necessario rever esta funcao / alterando o valor de coparticipacao
//TODO - se a logica estiver correta necessario colocar no RETCOP para devolver o valor correto da coparticipacao
if len(aDadBD6) > 0
	setCOPBD6(aDadBD6, nValCopF)
endIf

//atualiza o cabecalho da guia
if !empty(aMatTOTCAB[1])

	PLSTOTGUI(cChaveGui, lRotAudit, lBD6Pos, aMatTOTCAB)
	
endIf	

if ! lRet
	
	aCri := aClone(aRetFun[2])
	
	if lHelp .and. len(aCri) > 0
		PLSXCRIGUI(aCri,"1","",BCL->BCL_ALIAS)
	endIf
	
endIf

BCL->(dbGoto(nRecBCL))
BCL->(dbSetOrder(nOrdBCL))

return({lRet,aCri,aBDXSeAnGl})


/*/{Protheus.doc} PlPagNaRDA
@type function
@author PLSTEAM
@since 20.02.06
@version 1.0
/*/
function PlPagNaRDA()
local nVlrTot   	:= 0
local nSomaPerc 	:= 0
local nRecBD7		:= 0
local lPagAlgum 	:= .f.
local lBD6_PAGRDA 	:= BD6->(fieldPos("BD6_PAGRDA")) > 0
local lBD6_VRPRDA 	:= BD6->(fieldPos("BD6_VRPRDA")) > 0

if lBD6_PAGRDA .and. lBD6_VRPRDA .and. BD6->BD6_PAGRDA == "1"

	nVlrTot 	:= 0
	lPagAlgum 	:= .f.
	
	BD7->(dbSetOrder(1))
	if BD7->(msSeek(xFilial("BD7") + BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
	
		while ! BD7->(eof()) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
				xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
			
			if BD7->BD7_VLRPAG > 0
			
				BD7->(recLock("BD7",.f.))
					BD7->BD7_VLRPAG := BD7->BD7_VLRPAG - ( (BD6->BD6_VRPRDA * BD7->BD7_PERCEN) / 100 )
					BD7->BD7_VLRGLO += ( (BD6->BD6_VRPRDA * BD7->BD7_PERCEN) / 100 )
				BD7->(msUnLock())
				
			endIf
			
			nVlrTot += BD7->BD7_VLRPAG
			
			if ! lPagAlgum .and. BD7->BD7_BLOPAG <> "1"
				lPagAlgum := .t.
			endIf
			
		BD7->(dbSkip())
		endDo
		
	endIf
	
endIf

return({nVlrTot,nSomaPerc,lPagAlgum})

/*/{Protheus.doc} PLSA720MF
Muda a fase

@type function
@author tuliocesar
@since 13.06.00
@version 1.0
/*/
function PLSA720MF(aPar)
local aArea     	:= getArea()
local aAreaBD6 		:= BD6->(getArea())
local aInfRed		:= {}
local nI			:= 0
local nJ        	:= 0
local nPos			:= 0
local lRet			:= .f.
local cChaveBD6 	:= ""
local nRecVBD7  	:= 0
local nVlrTxPg  	:= 0
local nPerCop		:= 0

local nBDX_VLRMAN 	:= 0
local nBDX_VLRPAG 	:= 0
local nBDX_VLTXPG 	:= 0
local nBDX_PERGLO 	:= 0
local nBDX_VLRGLO 	:= 0
local nBDX_VLRGTX 	:= 0
local lBDX_FOUND	:= .f.
local nPerGLO		:= 0
local nVlrBPF		:= 0

local lValido		:= .f.
local nOrdBCL   	:= BCL->(indexOrd())
local nRecBCL   	:= BCL->(recno())
local cAlias    	:= aPar[1]
local cTipo     	:= aPar[2]
local cCodOpe   	:= aPar[3]
local cTipoGuia 	:= aPar[4]
local cCpoFase  	:= aPar[5]
local cCodLDP   	:= aPar[6]
local cCodPEG   	:= aPar[7]
local cGuiRel   	:= aPar[8]
local lAutori  		:= aPar[09]
local dDatPro   	:= aPar[10]
local lHelp     	:= aPar[11]
local cAliasPri 	:= aPar[16]
local aItensGlo 	:= aPar[17]
local cChaveLib 	:= iIf( len(aPar)>=31,aPar[31],"")
local lNegProPac	:= iIf( len(aPar)>=32,aPar[32],.f.)
local lGetCri   	:= iIf( len(aPar)>=33,aPar[33],.f.)
local aFiltro		:= {}
local aDadRda   	:= PLSGETRDA()
local aDadUsr   	:= PLSGETUSR()
local cLocalExec	:= if(lAutori,"1","2")
local cNextFase		:= ""
local aRetAux   	:= aRetAux := {.f.,"",{}}
local cTipPre   	:= ""
local cNivel    	:= ""
local nMovMud   	:= 0
local nMovCri   	:= 0
local nMovErro  	:= 0
local cSQL      	:= ""
local aCritPEG  	:= {}
local aRet      	:= {}
local aMatTOTBD7	:= {}
local aMatTOTCAB	:= {}
local cChaveGui		:= ""
local cMatricUsr	:= &(cAlias+"->("+cAlias+"_OPEUSR+" + cAlias + "_CODEMP+" + cAlias + "_MATRIC+" + cAlias+"_TIPREG)")
local cPacote   	:= ""
local lReanaliza	:= .t.
local nVlrPagBru	:= 0
local aRetCobLiq	:= {}
local lVlrACB   	:= BD6->(fieldPos("BD6_VLRACB")) > 0 .and. BD6->BD6_VLRACB > 0
local nOrdBAU		:= 0
local nRecBAU   	:= 0
local lDoppler  	:= .f.
local cCodTabSlv	:= ""
local cNumLib		:= ""
local lModCTX      	:= getNewPar("MV_PLSMCTA","1") == "1"
local lValBruto		:= getNewPar("MV_PLCTXPG","1") == "1"
local oBrwIte		:= nil
local lProcRev 		:= .f.
local nIndRecBD6	:= 0
local nPerda		:= 0
local lCopPag   	:= .f.
local nTotEventos	:= 0
local aThreads		:= {}
local nCont			:= 0
local cNameBAU  	:= BAU->(retSqlName("BAU"))
local cFilBAU   	:= BAU->(xFilial("BAU"))
local cNameUser 	:= ""
local lSolicit  	:= .f.
local aPLS475   	:= if(len(aPar)>=29,aPar[29],{.f.,"",""})
local lPagAto   	:= if(len(aPar)>=30,aPar[30],.f.)
local lProtoc		:= if(len(aPar)>=34,aPar[34],.f.)
local lRecGlo		:= if(len(aPar)>=35,aPar[35],.f.)
local nIndMudFas    := 0
local nRecMudFas    := 0

local lBD5_PARCOP := BD5->(fieldPos("BD5_PARCOP")) > 0
local lBD5_NPARCE := BD5->(fieldPos("BD5_NPARCE")) > 0

local lBD6_DTANAL := BD6->(fieldPos("BD6_DTANAL")) > 0
local lBD6_MAJORA := BD6->(fieldPos("BD6_MAJORA")) > 0
local lBD6_PERDES := BD6->(fieldPos("BD6_PERDES")) > 0
local lBD6_CHVNIV := BD6->(fieldPos("BD6_CHVNIV")) > 0
local lBD6_NIVAUT := BD6->(fieldPos("BD6_NIVAUT")) > 0
local lBD6_CDTBRC := BD6->(fieldPos("BD6_CDTBRC")) > 0
local lBD6_PAGRDA := BD6->(fieldPos("BD6_PAGRDA")) > 0
local lBD6_VRPRDA := BD6->(fieldPos("BD6_VRPRDA")) > 0
local lBD6_VLTXPG := BD6->(fieldPos("BD6_VLTXPG")) > 0
local lBD6_VLRGTX := BD6->(fieldPos("BD6_VLRGTX")) > 0
local lBD6_BLOCPA := BD6->(fieldPos("BD6_BLOCPA")) > 0
local lBD6_DESBPF := BD6->(fieldPos("BD6_DESBPF")) > 0
local lBD6_CONSFR := BD6->(fieldPos("BD6_CONSFR")) > 0
local lBD6_F_VLPF := BD6->(fieldPos("BD6_F_VLPF")) > 0
local lBD6_CNTCOP := BD6->(fieldPos("BD6_CNTCOP")) > 0

local lBD6_PEINPT := BD6->(fieldPos("BD6_PEINPT")) > 0
local lBD6_VLINPT := BD6->(fieldPos("BD6_VLINPT")) > 0
local lBD6_GLINPT := BD6->(fieldPos("BD6_GLINPT")) > 0

local lBD7_VLTXPG := BD7->(fieldPos("BD7_VLTXPG")) > 0
local lBD7_VLRGTX := BD7->(fieldPos("BD7_VLRGTX")) > 0
local lBD7_DTANAL := BD7->(fieldPos("BD7_DTANAL")) > 0
local lBD7_DTCTBF := BD7->(fieldPos("BD7_DTCTBF")) > 0
local lBD7_DTDIGI := BD7->(fieldPos("BD7_DTDIGI")) > 0
local lBD7_VLINPT := BD7->(fieldPos("BD7_VLINPT")) > 0
local lBD7_GLINPT := BD7->(fieldPos("BD7_GLINPT")) > 0

local lBD7_PRCHES := BD7->(fieldPos("BD7_PRCHES")) > 0
local lBD7_VLRTAD := BD7->(fieldPos("BD7_VLRTAD")) > 0
local lBD7_CODUNC := BD7->(fieldPos("BD7_CODUNC")) > 0
local lBD7_RFTDEC := BD7->(fieldPos("BD7_RFTDEC")) > 0
local lBD7_VLRBPF := BD7->(fieldPos("BD7_VLRBPF")) > 0
local lBD7_VTXPCT := BD7->(fieldPos("BD7_VTXPCT")) > 0
local lBD7_PRTXPG := BD7->(fieldPos("BD7_PRTXPG")) > 0
local lBD7_REDCUS := BD7->(fieldPos("BD7_REDCUS")) > 0
local lBD7_MAJORA := BD7->(fieldPos("BD7_MAJORA")) > 0
local lBD7_SALDO  := BD7->(fieldPos("BD7_SALDO")) > 0

local lGlosado 	  := getNewPar("MV_PLGLOSA",.f.)
local lLmpCpo     := getNewPar("MV_PLLCRFA",.t.)
local lRcMF       := getNewPar("MV_PLSRCMF",.t.) //Se Redutor de Custo deve ser aplicado na MF
local lNLocDig    := .f.

if len(aDadUsr) == 0 .or. aDadUsr[2] != cMatricUsr + (cAlias)->&( cAlias + "_DIGITO" )  
	aDadUsr := PLSDADUSR(cMatricUsr + (cAlias)->&( cAlias + "_DIGITO" ),"1", .f., dDataBase)
endIf

// indica que deve calcular a co-participacao com base no valor pago ao prestador
lCopPag := iIf( len(aDadUsr) >= 72 , aDadUsr[72] == "1",.f.) 

// testa se e algum processo externo via api...
if (len(aDadRda) == 0)
	aRetFun := PLSDADRDA(BCI->BCI_OPERDA,BCI->BCI_CODRDA,"1",dDataBase)
	if aRetFun[1]
		aDadRDA := PLSGETRDA()
	endIf
endIf

if len(aPar) >= 19
	lReanaliza := aPar[19]
	if len(aPar) >= 21
		oBrwIte := aPar[21]
		if len(aPar) >= 22
			lProcRev := aPar[22]
			if len(aPar) >= 23
				nIndRecBD6 := aPar[23]
				if len(aPar) >= 28
					lSolicit := aPar[28]
				endIf
			endIf
		endIf
	endIf
endIf

if BCL->BCL_TIPGUI <> cTipoGuia
	BCL->(dbSetOrder(1))
	BCL->(msSeek(xFilial("BCL")+PLSINTPAD()+cTipoGuia))
endIf

if cTipo == RETORNAFASE
	cNextFase := aPar[12]
endIf

// Guia de reembolso jah entra faturada
if cTipoGuia == G_REEMBOLSO
	lReanaliza := .f.
endIf

// Tratamento para Movimentacao...
if cTipo == MUDFASGUIA
	
	// Guarda indice selecionado pelo usuario para restaurar no final
	nIndMudFas := &(cAlias+"->(indexOrd()) ")
	nRecMudFas := &(cAlias+"->(recno()) ")
	
	cChaveGui := &(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMERO+"+cAlias+"_ORIMOV)")
	
	// Executa funcao generica para validar a guia...
	if lReanaliza
		
		aRet 	:= PLSA720VMF(lAutori,dDatPro,cAlias,cChaveGui,cAliasPri,cLocalExec,cTipoGuia,cGuiRel,lHelp,lSolicit,cChaveLib,lNegProPac,lGetCri,cTipoGuia,lRecGlo)
		aRetAux := aRet[1]
		cNivel  := aRet[2]
		
		// Caso haja critica verifica se vai para conferencia ou continuar como dig.
		if !lSolicit .and. ! aRetAux[1]
			
			cNextFase := CONFERENC
			
			//analisar se houve erro controlado, se for o caso a proxima fase nao sera atribuido e sim continuara em digitacao
			if len(aRetAux) >= 2 .and. Ascan(aRetAux[2],{ |x| x[1] == __aCdCri032[1]}) > 0
				
				cNextFase := DIGITACAO
				
				//Gravar as criticas
				if lHelp .and. ! lAutori
					PLSXCRIGUI(aRetAux[2],"1",cNivel,BCL->BCL_ALIAS,STR0021) //"CRITICAS DE INTEGRIDADE!!! A MUDANCA DE FASE NAO PODE SER FEITA"
				endIf
				
			endIf
			
		else
			
			//nao houve critica passar para pronta
			if cTipoGuia == G_REEMBOLSO .and. !lProtoc
				cNextFase := FATURADA
			else
				cNextFase := PRONTA
			endIf
			
		endIf
		
	else
	
		//reembolso
		if cTipoGuia == G_REEMBOLSO .and. !lProtoc 
			cNextFase  := FATURADA
		else
			cNextFase := PRONTA
		endIf
		
	endIf
	
	// Verifica se tem critica que faz a glosa automatica
	// e coloca como pronta guias de intercambio PTU
	if !lSolicit .and. BD6->( fieldPos("BD6_ENVCON") ) > 0 .and. BD6->BD6_ENVCON <> '1' .and. len( aRetAux ) >= 2 .and. len( aRetAux[2] ) > 0 .and. !empty(BD6->BD6_SEQIMP)
		
		for nI := 1 To len( aRetAux[2] )
			
			if !empty(aRetAux[2,nI,1])
				
				if __aCdCri097[1] == aRetAux[2,nI,1]  
					
					lValido   := .t.
					
				else
					
					lValido   := .f.
					
					//for para acerto
					if valType(aVolBD7) == 'A'
						
						for nJ := 1 To len(aVolBD7)
							
							cChaveBD6 := aVolBD7[nJ,1]
							nRecVBD7  := aVolBD7[nJ,2]
							nVlrTxPg  := aVolBD7[nJ,3]
							
							BD7->( dbGoto(nRecVBD7) )
							
							//Ajusta valores
							BD7->( recLock("BD7",.f.) )
								BD7->BD7_VLTXPG := nVlrTxPg
								BD7->BD7_VLRPAG := BD7->BD7_VLRMAN + nVlrTxPg
								BD7->BD7_VLRGLO := BD7->BD7_VLRGLO - nVlrTxPg
							BD7->( msUnLock() )
							
						next
						
					endIf
					
					exit
				endIf
				
			endIf
			
		next
		
	endIf
	
	// Coloca como pronta
	if lValido
		cNextFase := PRONTA
	endIf
	
	// Parcelamento de Co-Participacao ...
	if &(cAlias)->(fieldPos(cAlias+"_PARCOP")) > 0 .and. &(cAlias)->(fieldPos(cAlias+"_NPARCE")) > 0 .and. &(cAlias+"->"+cAlias+"_PARCOP") == "1" .and. &(cAlias+"->"+cAlias+"_NPARCE") > 0
		PLSPARCOP(cTipo,cNextFase,cChaveGui,cMatricUsr)
	endIf
	
	// Inicia transacao se mudanca de fase foi aceita...
	if &(cAlias+"->"+cAlias+"_FASE") <> cNextFase .Or. lValido
		PL720GMF(cNextFase,cCpoFase,if(!aRetAux[1],aRetAux[2],{}),lAutori,cAlias,cChaveGui,lValido,lPagAto)
	endIf
	
	// Restaura indice e posicao selecionada pelo usuario
	&(cAlias+"->(dbSetOrder("+str(nIndMudFas)+")) ")
	&(cAlias+"->(dbGoto("+str(nRecMudFas)+")) ")
	
// Tratamento para PEGS
elseIf cTipo == MUDFASEPEG
	
	aFiltro     := aPar[18]
	cNameUser	:= if(len(aPar)>=27,aPar[27],"")
	nTotEventos	:= if(len(aPar)>=24,aPar[24],0)
	aThreads    := if(len(aPar)>=25,aPar[25],{})
	nCont       := if(len(aPar)>=26,aPar[26],0)
	
	// Navega por todo os lancamentos do PEG...
	cSQL := "SELECT "+retSqlName(cAliasPri)+".R_E_C_N_O_ AS REG FROM "+retSqlName(cAliasPri)+","+cNameBAU+" WHERE "
	cSQL += cAliasPri+"_FILIAL = '"+xFilial(cAliasPri)+"' AND "
	cSQL += cAliasPri+"_CODOPE = '"+BCI->BCI_CODOPE+"' AND "
	cSQL += cAliasPri+"_CODLDP = '"+BCI->BCI_CODLDP+"' AND "
	cSQL += cAliasPri+"_CODPEG = '"+BCI->BCI_CODPEG+"' AND "
	cSQL += "( "+cAliasPri+"_FASE = '1' ) AND "
	cSQL += "( "+cAliasPri+"_SITUAC = '1' ) AND "
	
	if len(aFiltro) >=2
		cSQL += "( "+cAliasPri+"_CODOPE >= '"+aFiltro[1]+"' AND "+cAliasPri+"_CODOPE <= '"+aFiltro[2]+"' ) AND "
	endIf
	
	if len(aFiltro) >=4
		cSQL += "( "+cAliasPri+"_CODEMP >= '"+aFiltro[3]+"' AND "+cAliasPri+"_CODEMP <= '"+aFiltro[4]+"' ) AND "
	endIf
	
	if len(aFiltro) >=6
		cSQL += "( "+cAliasPri+"_CONEMP >= '"+aFiltro[5]+"' AND "+cAliasPri+"_CONEMP <= '"+aFiltro[6]+"' ) AND "
	endIf
	
	if len(aFiltro) >=8
		cSQL += "( "+cAliasPri+"_SUBCON >= '"+aFiltro[7]+"' AND "+cAliasPri+"_SUBCON <= '"+aFiltro[8]+"' ) AND "
	endIf
	
	if len(aFiltro) >=14
		cSQL += "( "+cAliasPri+"_LOCAL >= '"+aFiltro[13]+"' AND "+cAliasPri+"_LOCAL <= '"+aFiltro[14]+"' ) AND "
	endIf
	
	if &(cAliasPri)->(fieldPos(cAliasPri+"_DTALTA")) > 0
		cSQL += cAliasPri+"_DTALTA <> '"+Space(8)+"' AND "
	endIf
	
	if &(cAliasPri)->(fieldPos(cAliasPri+"_STAFAT")) > 0
		cSQL += cAliasPri+"_STAFAT <> '0' AND "
	endIf
	
	if len(aFiltro) >= 15 .and. ! empty(allTrim(aFiltro[15]))
		cSQL += PLSQINSQL(cAliasPri,allTrim(aFiltro[15]))
	endIf
	
	cSQL += retSqlName(cAliasPri)+".D_E_L_E_T_ = ' ' AND "
	
	cSQL += "BAU_FILIAL = '"+cFilBAU+"' AND "
	cSQL += "BAU_CODIGO = "+cAliasPri+"_CODRDA AND "
	
	if len(aFiltro) >=17 .and. BAU->(fieldPos("BAU_GRPPAG")) > 0
		cSQL += "( BAU_GRPPAG >= '"+aFiltro[17]+"' AND BAU_GRPPAG <= '"+aFiltro[18]+"' ) AND "
	endIf
	
	// Verifica data de/ate do evento caso a rotina seja chamada pelo PLSA475
	if valType(aPLS475) == "A" .and. aPLS475[1]
		cSQL += cAliasPri+"_DATPRO >= '"+dtos(aPLS475[2])+"' AND " + cAliasPri+"_DATPRO <= '"+dtos(aPLS475[3])+"' AND "
	endIf
	
	cSQL += cNameBAU+".D_E_L_E_T_ = ' '"
	cSQL += "ORDER BY "+cAliasPri+"_FILIAL, "+cAliasPri+"_CODOPE, "+cAliasPri+"_CODLDP, "+cAliasPri+"_CODPEG, "+cAliasPri+"_FASE, "
	
	if getNewPar("MV_PLSDTMF", "0") == "1"	//	Ordem para processar a Mudança de Fase
		cSQL += cAliasPri+"_DATPRO, "+cAliasPri+"_NUMERO"	//	Data + Número
	else
		cSQL += cAliasPri+"_NUMERO, "+cAliasPri+"_DATPRO"	//	Número + Data
	endIf
	
	PLSQuery(cSQL,"TrbFase")
	
	while ! TrbFase->(eof())
		
		// Posicione no registro...
		dbSelectArea(cAliasPri)
		dbGoto(TrbFase->REG)
		
		cChaveGui  := &(cAliasPri+"->("+cAliasPri+"_CODOPE+"+cAliasPri+"_CODLDP+"+cAliasPri+"_CODPEG+"+cAliasPri+"_NUMERO+"+cAliasPri+"_ORIMOV)")
		
		// Ponto de entrada p bypassar uma nota com base em regra especifica
		// no processo de mudar a peg de uma PEG/Lote de Pegs
		if existBlock("PLS720VF")
			
			if ! execBlock("PLS720VF",.f.,.f.,{cAliasPri,cNameUser})
			
				if len(aThreads) > 0 .and. nCont > 0 .and. nTotEventos > 0
					PLSATUVGL(aThreads,nCont,nTotEventos,"2",&(cAliasPri+"->"+cAliasPri+"_QTDEVE"),"PLS720VF",cAliasPri,cChaveGui)
				endIf
			
				TrbFase->(dbSkip())
				Loop
			endIf
			
		endIf
		
		if &(cAliasPri)->(fieldPos(cAliasPri+"_DTALTA")) > 0 .and. empty(&(cAliasPri+"->"+cAliasPri+"_DTALTA"))
			
			if len(aThreads) > 0 .and. nCont > 0 .and. nTotEventos > 0
				PLSATUVGL(aThreads,nCont,nTotEventos,"2",&(cAliasPri+"->"+cAliasPri+"_QTDEVE"),"DTALTA",cAliasPri,cChaveGui)
			endIf
			
			TrbFase->(dbSkip())
			Loop
		endIf
		
		// Executa funcao generica para validar a guia...
		aRet    := PLSA720VMF(lAutori,&(cAliasPri+"->"+cAliasPri+"_DATPRO"),cAlias,cChaveGui,cAliasPri,cLocalExec,cTipoGuia,cGuiRel,lHelp,lSolicit,cChaveLib)
		
		aRetAux := aRet[1]
		cNivel  := aRet[2]
		
		if  ! aRetAux[1] .and. len(aRetAux) >= 2 .and. aRetAux[2,1,1] == "540"
			if len(aThreads) > 0 .and. nCont > 0 .and. nTotEventos > 0
				PLSATUVGL(aThreads,nCont,nTotEventos,"2",&(cAliasPri+"->"+cAliasPri+"_QTDEVE"),"PLSA720VMF "+if(len(aRetAux)>=3,aRetAux[3,1,2],""),cAliasPri,cChaveGui)
			endIf
		else
			if len(aThreads) > 0 .and. nCont > 0 .and. nTotEventos > 0
				PLSATUVGL(aThreads,nCont,nTotEventos,"1",&(cAliasPri+"->"+cAliasPri+"_QTDEVE"),"PLSA720MF",cAliasPri,cChaveGui)
			endIf
		endIf
		
		if ! aRetAux[1]
			aRetAux := {.f.,"",aRetAux[2]}
		else
			aRetAux := {.t.,cNextFase,{}}
		endIf
		
		// Caso haja critica verifica se vai para conferencia ou continuar como dig.
		if ! aRetAux[1]
		
			aadd(aCritPEG,{cChaveGui,aRetAux})
			
			if len(aRetAux) >= 3 .and. Ascan(aRetAux[3],{ |x| x[1] == __aCdCri032[1]}) > 0
				cNextFase := DIGITACAO
			else
				cNextFase := CONFERENC
			endIf
			
		else
			cNextFase := PRONTA
		endIf
		
		// Parcelamento de Co-Participacao ...
		if !(cTipoGuia $ G_SOL_INTER+"|"+G_RES_INTER +"|"+G_HONORARIO) .and. lBD5_PARCOP .and. lBD5_NPARCE .and. BD5->BD5_PARCOP == "1" .and. BD5->BD5_NPARCE > 0
			PLSPARCOP(cTipo,cNextFase,cChaveGui,cMatricUsr)
		endIf
		
		if cNextFase $ CONFERENC
			nMovCri ++
		elseIf cNextFase == PRONTA
			nMovMud ++
		elseIf cNextFase == DIGITACAO
			nMovErro ++
		endIf
		
		// Inicia transacao se mudanca de fase foi aceita...
		if &(cAliasPri+"->"+cAliasPri+"_FASE") <> cNextFase
			PL720GMF(cNextFase,cCpoFase,aRetAux[3],lAutori,cAliasPri,cChaveGui)
		endIf
		
		TrbFase->(dbSkip())
	endDo
	
	TrbFase->(DbCloseArea())
	restArea(aArea)
	
	// Trata o PEG...
	if nMovCri > 0 .Or. nMovMud > 0 .Or. nMovErro > 0
		
		if lHelp
			
			if nMovCri == 0 .and. nMovErro == 0
				msgInfo(STR0022) //"Mudanca de Fase do PEG concluida com sucesso"
			else
				
				msgInfo(STR0023+Chr(13)+Chr(13)+; //"Mudanca de Fase do PEG nao concluida completamente"
						STR0024+str(nMovMud)+Chr(13)+Chr(13)+; //"Movimentos com fase pronto "
						STR0025+str(nMovCri)+Chr(13)+Chr(13)+; //"Movimentos com fase conferencia "
						STR0026+str(nMovErro)) //"Movimentos com erro controlado de integridade "
				
			endIf
			
		endIf
		
	elseIf lHelp .and. PLChkPEG(cAlias)
		help("",1,"PLSA720MF")
	endIf
	
// Tratamento para somente mudar a fase...
elseIf cTipo == RETORNAFASE
	
	cChaveGui  := &(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMERO+"+cAlias+"_ORIMOV)")
	dbSelectArea(cAlias)

	//verifica se esta contabilizado 
	if PLCHKCTB('A',cChaveGui)
		return(aRetAux)
	endIf
	
	if !lProcRev
		
		recLock(cAlias,.f.)
		
			&(cAlias+"->"+cAlias+"_FASE") := cNextFase
			
			if cNextFase == PRONTA
				
				//Data da mudanca de fase da guia
				if &(cAlias+"->(fieldPos('"+cAlias+"_DTANAL'"+"))") > 0
					&(cAlias+"->"+cAlias+"_DTANAL") := dDataBase		
				endIf
				
				if BDX->BDX_VLRGLO == 0 .and. &(cAlias+"->"+cAlias+"_VLRGLO") > 0
					&(cAlias+"->"+cAlias+"_VLRGLO") := 0
				endIf
				
			elseIf cNextFase == DIGITACAO
				
				if BCI->(fieldPos('BCI_CODGLO')) > 0
					
					BCI->(recLock("BCI",.f.))
						BCI->BCI_CODGLO := ""
						BCI->BCI_VLRGLO := 0
					BCI->(msUnLock())
					
				endIf
				
				if &(cAlias+"->(fieldPos('"+cAlias+"_CODGLO'"+"))") > 0
					&(cAlias+"->"+cAlias+"_CODGLO") := ""
				endIf
				
				if &(cAlias+"->(fieldPos('"+cAlias+"_DTANAL'"+"))") > 0
					&(cAlias+"->"+cAlias+"_DTANAL") := stod("")		//Data da mudanca de fase da guia
				endIf
				
				&(cAlias+"->"+cAlias+"_VLRBPR") := 0
				&(cAlias+"->"+cAlias+"_VLRMAN") := 0
				&(cAlias+"->"+cAlias+"_VLRGLO") := 0
				&(cAlias+"->"+cAlias+"_VLRPAG") := 0
				
				&(cAlias+"->"+cAlias+"_VLRBPF") := 0
				&(cAlias+"->"+cAlias+"_VLRPF")  := 0
				&(cAlias+"->"+cAlias+"_VLRTAD") := 0
				&(cAlias+"->"+cAlias+"_VLRTPF") := 0
				
			endIf
		
		msUnLock()
		
	endIf
	
	lDoppler := .f.
	
	BD6->(dbSetOrder(1))
	if BD6->(msSeek(xFilial("BD6")+cChaveGui))
		
		while ! BD6->(eof()) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == xFilial("BD6")+cChaveGui
			
			if nIndRecBD6 <> 0 .and. nIndRecBD6 <> BD6->(recno())
				
				getTotBD6(aMatTOTCAB)
				
				BD6->(dbSkip())
				loop
			endIf
			
			//mudanca de fase e n
			if cNextFase == PRONTA
			
				nBDX_VLRMAN 	:= 0
				nBDX_VLRPAG 	:= 0
				nBDX_VLTXPG 	:= 0
				nBDX_PERGLO 	:= 0
				nBDX_VLRGLO 	:= 0
				nBDX_VLRGTX 	:= 0
				
				lBDX_FOUND		:= .f.
				
				nPos := ascan(aItensGlo,{ |x| x[1] == BD6->BD6_SEQUEN })
				
				if nPos > 0
				
					lBDX_FOUND	:= .t.
					nBDX_VLRMAN := aItensGlo[nPos,2] 
					nBDX_VLRGLO := aItensGlo[nPos,3]
					nBDX_VLRGTX	:= aItensGlo[nPos,5]
					nBDX_VLRPAG := aItensGlo[nPos,13]
					nBDX_PERGLO := aItensGlo[nPos,14]
					nBDX_VLTXPG := aItensGlo[nPos,15] 	
					
				endIf
				
			endIf
			
			nVlrPagBru	:= 0
			cCodTabSlv 	:= BD6->BD6_CODTAB
			lDoppler  	:= ProcDop(BD6->BD6_CODPAD,BD6->BD6_CODPRO,cCodTabSlv)

			BD6->(recLock("BD6",.f.))
			
				BD6->BD6_FASE := cNextFase
				
				if cNextFase == PRONTA 
				
					if !lProcRev
					
						//Data da mudanca de fase da guia
						if lBD6_DTANAL
							BD6->BD6_DTANAL := dDataBase	
						endIf
						
						//guia com glosa total bloqueia a cobranca de coparticipacao
						if nBDX_PERGLO == 100 .and. getNewPar("MV_PLSGCGP","0") == "1"
					
							PLSPOSGLO(PLSINTPAD(),__aCdCri226[1],__aCdCri226[2],"1")
							
							if lBD6_BLOCPA
								BD6->BD6_BLOCPA := "1"
								BD6->BD6_MOTBPF	:= __aCdCri226[1]
								BD6->BD6_DESBPF := PLSBCTDESC()
							endIf
						
						endIf
						
					endIf
						
					if lBDX_FOUND
					
						BD6->BD6_VLRGLO	:= nBDX_VLRGLO
						BD6->BD6_VLRMAN	:= nBDX_VLRMAN

						BD6->BD6_VLTXPG	:= nBDX_VLTXPG
						BD6->BD6_VLRPAG	:= nBDX_VLRPAG

						BD6->BD6_VLRGTX	:= nBDX_VLRGTX
						
						//inss patronal
						if lBD6_VLINPT .and. lBD6_GLINPT .and. lBD6_PEINPT .and. BD6->BD6_PEINPT > 0 

							BD6->BD6_VLINPT := (BD6->BD6_VLRPAG * BD6->BD6_PEINPT) / 100
							BD6->BD6_GLINPT := (BD6->BD6_VLRGLO * BD6->BD6_PEINPT) / 100
							
						endIf
						
						//Cobra o que paga somente se for coparticipacao
						if  BD6->BD6_TPPF == '1'

							if lCopPag
								BD6->BD6_VLRBPF := iIf( lValBruto, BD6->BD6_VLRPAG, BD6->BD6_VLRMAN )
								nVlrBPF			:= BD6->BD6_VLRBPF
							else
								//necessario refazer o percentual por conta do arredondamento
								if BD6->BD6_VLRMAN > 0
									nPerGLO	:= 100 - ( (nBDX_VLRGLO / BD6->BD6_VLRBPR) * 100 )
								else
									nPerGLO	:= 0
								endIf
									
								nVlrBPF	:= (BD6->BD6_VLRBPF * nPerGLO) / 100
							endIf
								 
							BD6->BD6_VLRPF 	:= ( nVlrBPF * BD6->BD6_PERCOP ) / 100
							BD6->BD6_VLRTAD	:= ( iIf(lModCTX, BD6->BD6_VLRPF, nVlrBPF) * BD6->BD6_PERTAD ) / 100 
							BD6->BD6_VLRTPF := BD6->BD6_VLRPF + BD6->BD6_VLRTAD

							//se tem limite de franquia 
							if BD6->BD6_F_VFRA > 0 .and. BD6->BD6_VLRTPF > 0 .and. BD6->BD6_VLRTPF > BD6->BD6_F_VFRA 
								
								//guarda os valores originais
								nPerda := 100 - ( ( BD6->BD6_F_VFRA / BD6->BD6_VLRTPF ) * 100 ) 
								
								if lBD6_F_VLPF .and. BD6->BD6_PERCOP > 0
									BD6->BD6_F_VLPF := (BD6->BD6_VLRTPF / BD6->BD6_PERCOP) * 100
								endIf
	
								BD6->BD6_F_PPER	:= nPerda
								BD6->BD6_F_VLOR := BD6->BD6_VLRPF
								BD6->BD6_F_TXOR := BD6->BD6_VLRTAD
								BD6->BD6_F_TOOR := BD6->BD6_VLRTPF
								
								//aplica a perda da franquia nos valores de coparticipacao
							   	BD6->BD6_VLRPF  -= ( BD6->BD6_VLRPF * nPerda ) / 100
							   	 
							   	if BD6->BD6_VLRTAD > 0 .and. getNewPar("MV_PLSFCFR","1") == "1"
							   		BD6->BD6_VLRTAD -= ( BD6->BD6_VLRTAD * nPerda ) / 100
							   	endIf	
							   	
							   	//ajusta a diferenca de arredondamento 
								BD6->BD6_VLRTAD += (BD6->BD6_F_VFRA - (BD6->BD6_VLRPF + BD6->BD6_VLRTAD) )
							   	 
							   	BD6->BD6_VLRTPF := BD6->BD6_VLRPF + BD6->BD6_VLRTAD
							   	 
							else
							
								if lBD6_F_VLPF
									BD6->BD6_F_VLPF := 0
								endIf
							
								BD6->BD6_F_PPER	:= 0
								BD6->BD6_F_VLOR := 0
								BD6->BD6_F_TXOR := 0
								BD6->BD6_F_TOOR := 0
								
							endIf	
							
						endIf
													
					endIf
					
				elseIf cNextFase == DIGITACAO
					
					//Data da mudanca de fase da guia
					if lBD6_DTANAL
						BD6->BD6_DTANAL := stod("")		
					endIf
					
					//pagamento
					BD6->BD6_VLRBPR := 0
					BD6->BD6_VLRMAN := 0
					BD6->BD6_VLRGLO := 0
					BD6->BD6_VLRPAG := 0

					if BD6->BD6_VLRAPR == 0
						BD6->BD6_VLTXAP := 0 
					endIf
					
					if lBD6_VLTXPG
						BD6->BD6_VLTXPG := 0
					endIf
					
					if lBD6_VLRGTX
						BD6->BD6_VLRGTX := 0
					endIf

					if lBD6_VLINPT .and. lBD6_PEINPT .and. BD6->BD6_PEINPT > 0 .and. BD6->BD6_VLRAPR > 0
						BD6->BD6_VLINPT := ( BD6->BD6_VLRAPR * BD6->BD6_PEINPT ) / 100
					endIf
					
					if lBD6_GLINPT
						BD6->BD6_GLINPT := 0
					endIf
					
					//coparticipacao					
					BD6->BD6_VLRBPF := 0
					BD6->BD6_VLRTPF := 0
					BD6->BD6_PERCOP := 0
					BD6->BD6_VLRPF  := 0
					BD6->BD6_PERTAD := 0
					BD6->BD6_VLRTAD := 0

					BD6->BD6_PERHES := 0
					BD6->BD6_ALIAPF := ""
					BD6->BD6_TPPF   := ""
					BD6->BD6_CODTAB := ""

					if lBD6_MAJORA
						BD6->BD6_MAJORA := 0
					endIf
					
					if lBD6_PERDES
						BD6->BD6_PERDES := 0
						BD6->BD6_VLRDES := 0
						BD6->BD6_TABDES := ""
					endIf
					
					if lBD6_CHVNIV
						BD6->BD6_CHVNIV := ""
					endIf
					
					if lBD6_NIVAUT
						BD6->BD6_NIVAUT := ""
					endIf
					
					if lBD6_CDTBRC
						BD6->BD6_CDTBRC := ""
					endIf
					
					BD6->BD6_ALIATB := ""
					
					if lBD6_PAGRDA .and. lBD6_VRPRDA
						BD6->BD6_PAGRDA := ""
						BD6->BD6_VRPRDA := 0
					endIf
					
					if lBD6_CONSFR
					
						if  lBD6_F_VLPF
							BD6->BD6_F_VLPF := 0
						endIf
						
						BD6->BD6_CONSFR := "0"
						BD6->BD6_F_VLOR := 0
						BD6->BD6_F_VFRA := 0
						BD6->BD6_F_PPER := 0
						BD6->BD6_F_TXOR := 0
						BD6->BD6_F_TOOR := 0
						BD6->BD6_F_POTX := 0
					endIf
					
					if lBD6_CNTCOP
						BD6->BD6_CNTCOP := ""
					endIf
					
					//desbloqueio a cobranca de coparticipacao
					if (lBD6_BLOCPA .and. lBD6_DESBPF .and. BD6->BD6_MOTBPF == __aCdCri226[1]) .or. lLmpCpo .or. BD6->BD6_MOTBPF  == __aCdCri223
						BD6->BD6_BLOCPA := "0"
						BD6->BD6_MOTBPF	:= ""
						BD6->BD6_DESBPF := ""
					endIf
					
					//desbloqueia o pagamento
					if BD6->BD6_MOTBPG == __aCdCri110[1] .or. lLmpCpo .or. BD6->BD6_MOTBPG  == __aCdCri223
						BD6->BD6_BLOPAG := "0"
						BD6->BD6_MOTBPG := ""
						BD6->BD6_DESBPG := ""
					endIf
					
					// Ponto de Entrada retorno de fase
					if existBlock("PLRFASBD6")
						execBlock("PLRFASBD6",.f.,.f.,{BD6 ->(recno())})
					endIf
				
				endIf	
				
			BD6->(msUnLock())
			
			//retorna a quantidade para o saldo
			if cNextFase == DIGITACAO
				setRetSaldo(cAlias, cTipoGuia, .t.)
			endIf	
			
			BD7->( dbSetOrder(1) )
			if BD7->(msSeek(xFilial("BD7") + cChaveGui + BD6->BD6_SEQUEN))
				
				while ! BD7->(eof()) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == xFilial("BD7")+cChaveGui+BD6->BD6_SEQUEN
					
					BD7->(recLock("BD7",.f.))

						BD7->BD7_FASE := cNextFase

						if cNextFase == DIGITACAO

							if ! lDoppler
								
								//pagamento
								BD7->BD7_VLRBPR := 0
								BD7->BD7_VLRMAN := 0
								BD7->BD7_VLRGLO := 0
								BD7->BD7_VLRPAG := 0

								if lBD7_VLTXPG
									BD7->BD7_VLTXPG := 0
								endIf
								
								if BD7->BD7_VLRAPR == 0
									BD7->BD7_VLTXAP := 0 
								endIf
								
								if lBD7_VTXPCT
									BD7->BD7_VTXPCT := 0
								endIf
								
								if lBD7_PRTXPG
									BD7->BD7_PRTXPG := 0
								endIf
								
								if lBD7_VLRGTX
									BD7->BD7_VLRGTX := 0
								endIf
								
								if lBD7_GLINPT
									BD7->BD7_GLINPT := 0
								endIf
								
								if lBD7_VLINPT .and. BD6->BD6_VLINPT > 0 
									BD7->BD7_VLINPT := (BD6->BD6_VLINPT * BD7->BD7_PERCEN) / 100
								endIf
								
								//coparticipacao
								if lBD7_VLRBPF
									BD7->BD7_VLRBPF := 0
								endIf

								BD7->BD7_VLRTPF := 0
								
								if lBD7_VLRTAD
									BD7->BD7_VLRTAD := 0
								endIf

								BD7->BD7_COEFUT := 0
								BD7->BD7_COEFPF := 0
								BD7->BD7_PERPF  := 0
								BD7->BD7_ALIAUS := ""
								BD7->BD7_TPCOPF := ""
								BD7->BD7_ALIPF  := ""
								BD7->BD7_FTMTPF := 0
								
								//Data da mudanca de fase da guia
								if lBD7_DTANAL
									BD7->BD7_DTANAL := stod("")
								endIf
								
								BD7->BD7_PDCGAU := 0
								BD7->BD7_VLCGAN := 0
								BD7->BD7_USCGAN := 0
								BD7->BD7_PERHES := 0
								
								if lBD7_PRCHES
									BD7->BD7_PRCHES := 0
								endIf
								
								BD7->BD7_DESCRI := ""
								BD7->BD7_DESERR := ""
								
								if lBD7_CODUNC
									BD7->BD7_CODUNC := ""
								endIf
								
								if lBD7_RFTDEC
									BD7->BD7_RFTDEC := 0
								endIf
								
								if lBD7_REDCUS .and. BD7->BD7_REDCUS == '1'
									BD7->BD7_REDCUS := '0'
								endIf
								
								if lBD7_MAJORA
									BD7->BD7_MAJORA := 0
								endIf
								
								if BD7->BD7_MOTBLO == __aCdCri110[1] .or. lLmpCpo .or. BD7->BD7_MOTBLO  == __aCdCri223
						
									BD7->BD7_BLOPAG := "0"
									BD7->BD7_MOTBLO := ""
									BD7->BD7_DESBLO := ""
								
								endIf
								
							else
								BD7->(DbDelete())
							endIf
							
						elseIf cNextFase == PRONTA 

							if !lProcRev
	
								//Data da mudanca de fase da guia
								if lBD7_DTANAL
									BD7->BD7_DTANAL := dDataBase	
								endIf
								
								if lBD7_DTDIGI .and. lBD7_DTCTBF .and. empty(BD7->BD7_DTCTBF)
									BD7->BD7_DTCTBF := iIf(empty(BD7->BD7_LAPRO),BD7->BD7_DTDIGI,date())	
								endIf
																	
							endIf
							
							BD7->BD7_VLRGLO := ( BD6->BD6_VLRGLO * BD7->BD7_PERCEN ) / 100
							BD7->BD7_VLRMAN := ( BD6->BD6_VLRMAN * BD7->BD7_PERCEN ) / 100
							BD7->BD7_VLRPAG := ( BD6->BD6_VLRPAG * BD7->BD7_PERCEN ) / 100
							
							if lBD7_VLTXPG .and. lBD7_VLRGTX
								BD7->BD7_VLTXPG := ( BD6->BD6_VLTXPG * BD7->BD7_PERCEN ) / 100
								BD7->BD7_VLRGTX := ( BD6->BD6_VLRGTX * BD7->BD7_PERCEN ) / 100
							endIf	

							//inss patronal
							if lBD7_VLINPT .and. lBD7_GLINPT 
	
								BD7->BD7_VLINPT := (BD6->BD6_VLINPT * BD7->BD7_PERCEN) / 100
								BD7->BD7_GLINPT := (BD6->BD6_GLINPT * BD7->BD7_PERCEN) / 100
								
							endIf

							if BD7->BD7_BLOPAG <> '1'	
								nVlrPagBru += BD7->BD7_VLRPAG
							endIf	
							
							//coparticipacao cobra o que paga
							if BD6->BD6_TPPF == '1'
								
								if lCopPag
									BD7->BD7_VLRBPF := ( BD6->BD6_VLRBPF * BD7->BD7_PERCEN ) / 100
								endIf
									 
								BD7->BD7_VLRTAD := ( BD6->BD6_VLRTAD * BD7->BD7_PERCEN ) / 100 
								BD7->BD7_VLRTPF := ( BD6->BD6_VLRTPF * BD7->BD7_PERCEN ) / 100 
								
							endIf
							
						endIf
						
					BD7->(msUnLock())
					
					//guarda total do bd7 para posterior conferencia
					if cNextFase == PRONTA 
						getTotBD7(aMatTOTBD7)
					endIf	
						
				BD7->(dbSkip())
				endDo
				
			endIf

			if !IsInCallStack('PLSA500ACT') .and. (existBlock("PLSCBVPG") .and. cNextFase == PRONTA .and. !lProcRev) .or. lGlosado 
				
				aAreaBD6 := BD6->(getArea())
				
				cTipPre := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_TIPPRE")
				
				if empty(cTipPre)
					nRecBAU := BAU->(recno())
					nOrdBAU := BAU->(indexOrd())
					
					BAU->(dbSetOrder(1))
					BAU->(msSeek(xFilial("BAU")+&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CODRDA")))
					cTipPre := BAU->BAU_TIPPRE
					
					BAU->(dbGoto(nRecBAU))
					BAU->(dbSetOrder(nOrdBAU))
				endIf
				
				aRetCobLiq := {.f.}
				
				if existBlock("PLSCBVPG")
					aRetCobLiq := execBlock("PLSCBVPG",.f.,.f.,{nVlrPagBru,if(lVlrACB,BD6->BD6_VLRACB,0),BD6->BD6_CODPAD,BD6->BD6_CODPRO,cTipPre,BD6->BD6_QTDPRO})
				endIf
				
				if aRetCobLiq[1] .or. lGlosado 
					
					PLS720ZCB("1",cChaveGui,BCL->BCL_ALIAS,.t.)
					
					PLSA720EVE(BCL->BCL_TIPGUI,BCL->BCL_GUIREL,.f.,&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_ANOPAG"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_MESPAG"),;
							   BCL->BCL_ALIAS,cChaveGui,{},cLocalExec,{},.t.,.f.,.t.,,,,,,,,{},{},cChaveLib,,.t.,lRecGlo)
				endIf

				BD6->(restArea(aAreaBD6))
				
			endIf
			
			if cNextFase == DIGITACAO .and. lDoppler
				
				PLS720IBD7(&(cAlias+"->"+cAlias+"_PACOTE"),BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
							BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",BD6->BD6_SEQUEN,;
							BCL->BCL_CDORIT,BCL->BCL_TIPGUI,BD6->BD6_DATPRO)
				
			endIf
			
			//verifica se o total do BD7 esta igual ao BD6 e ajusta
			if cNextFase == PRONTA 
				setAjuGUI(aMatTOTBD7)
			endIf	

			//totais para atualizar o cabecalho da guia
			getTotBD6(aMatTOTCAB)
			
		BD6->(dbSkip())
		endDo
		
	endIf
	
	// Parcelamento de Co-Participacao ...
	if !(cTipoGuia $ G_SOL_INTER+"|"+G_RES_INTER +"|"+G_HONORARIO) .and.((cNextFase == PRONTA .and. (nBDX_PERGLO <> 100 .or. (nBDX_PERGLO == 100 .and. getNewPar("MV_PLSGCGP","0")== "0"))) .Or.;
		(cTipo == "3" .and. cNextFase == DIGITACAO)) .and. lBD5_PARCOP .and. lBD5_NPARCE .and. BD5->BD5_PARCOP == "1" .and. BD5->BD5_NPARCE > 0
		
		PLSPARCOP(cTipo,cNextFase,cChaveGui,cMatricUsr)
		
	endIf
	
	//atualiza o cabecalho da guia
	if !empty(cChaveBD6)
	
		PLSTOTGUI(cChaveBD6)
		
	elseIf !empty(aMatTOTCAB[1])

		PLSTOTGUI(cChaveGui, nil, nil, aMatTOTCAB)
		
	endIf

	if !lProcRev .and. cNextFase == PRONTA

		if existBlock("PLS720AG")
			execBlock("PLS720AG",.f.,.f.,{cTipoGuia,cLocalExec,cChaveGui,aItensGlo,oBrwIte})
		endIf
		
	endIf
	
	if existBlock("PLS720FIM")
		execBlock("PLS720FIM",.f.,.f.,{cTipoGuia,cChaveGui})
	endIf
	
endIf

BCL->(dbGoto(nRecBCL))
BCL->(dbSetOrder(nOrdBCL))

//Executo Redução de Custo, caso parâmetro esteja true e a PEG/Guia Pronta e Ativa
lNLocDig := iIf( ( &(cAlias+"->"+cAlias+"_CODLDP") $ getNewPar("MV_PLSDIGP","9999") ) .or. ( &(cAlias+"->"+cAlias+"_CODLDP") $ iIf( PLSOBRPRDA( &(cAlias+"->"+cAlias+"_CODRDA") ),PLSRETLDP(9),getNewPar("MV_PLSPEGE","0000"))), .t., .f.)

if (lRcMF .and. !lNLocDig .and. ( &(cAlias+"->"+cAlias+"_FASE") == "3") .and. ( &(cAlias+"->"+cAlias+"_SITUAC") == "1") .and. cTipo $ '1,2,3'  )
	
	aadd(aInfRed, { &(cAlias+"->"+cAlias+"_CODRDA") })
	aadd(aInfRed, { &(cAlias+"->"+cAlias+"_CODOPE") })
	aadd(aInfRed, { iIf(cTipo == "1", &(cAlias+"->"+cAlias+"_CODEMP"),0) })
	aadd(aInfRed, { iIf(cTipo == "1", &(cAlias+"->"+cAlias+"_MATRIC"),0) })
	aadd(aInfRed, { iIf(cTipo == "1", &(cAlias+"->"+cAlias+"_TIPREG"),0) })
	aadd(aInfRed, { &(cAlias+"->"+cAlias+"_CODPEG") })
	aadd(aInfRed, { iIf(cTipo == "1", &(cAlias+"->"+cAlias+"_NUMERO"),0) })
	aadd(aInfRed, { iIf(cTipo == "1", &(cAlias+"->"+cAlias+"_DATPRO"),0)})
	
	PLSM250Pro("PLSM250   ", .t., "2", aInfRed, .f.)
	
endIf

if existblock("PL720FIMMF")
	execBlock("PL720FIMMF",.F.,.F.,{cTipoGuia,cChaveGui,cTipo})
endIf	

return(aRetAux)

/*/{Protheus.doc} CALCDIACAB
Retorna o total de diárias autorizadas para Internação/Prorrogação
@type function
@author Roberto Arruda
@since 21.09.16
@version 1.0
/*/
function CALCDIACAB(cChavInt)
local nQtdDiarias 	:= 0
local aArea			:= BE4->(getArea())
local aArea2		:= B4Q->(getArea())

//Pesquisando na Tabela de Internação BE4
BE4->(dbSetOrder(2))
if BE4->(msSeek(xFilial("BE4")+cChavInt))
	nQtdDiarias += BE4->BE4_DIASIN //Campo de Total de Diárias Autorizadas
endIf

B4Q->(dbSetOrder(1))
if B4Q->(msSeek(xFilial("B4Q")+cChavInt))
	nQtdDiarias += B4Q->B4Q_QTDADA //Campo de Total de Diárias Autorizadas
endIf

BE4->(restArea(aArea))
B4Q->(restArea(aArea2))

return nQtdDiarias

/*/{Protheus.doc} PLSA720VMF
Muda a fase
@type function
@author PLS TEAM
@since 13.06.00
@version 1.0
/*/
function PLSA720VMF(lAutori,dDataPro,cAlias,cChaveGui,cAliasPri,cLocalExec,cTipoGuia,cGuiRel,lMsgProc,lSolicit,cChaveLib,lNegProPac,lGetCri,cTipoGuia,lRecGlo)
local aAreaBD6 		:= BD6->(getArea())
local nAux          := 0
local nInd			:= 0
local nFor			:= 0
local nForL         := 0
local nValProc 		:= 0
local nValLim  		:= 0
local nHorIni    	:= 0
local nQtdPro		:= 0
local nI		 	:= 0
local nY		 	:= 0
local njx     		:= 0
local nPos			:= 0
local nDiarAut   	:= 0
local nDiarExec 	:= 0
local cGuiJur		:= ""
local cCTPRDIA    	:= getNewPar("MV_CTPRDIA","4")
local cTipGLo	 	:= "1"
local cNivel  		:= ""
local cChvNiv 		:= ""
local cCodCri		:= ""
local cCodVet       := ""
local cDesVet       := ""
local cValVet       := ""
local cNivcRI       := ""
local cTipo         := ""
local cAteRNA   	:= "0"
local cPadInt		:= ""
local cPadCon		:= ""
local cRegAte		:= ""
local cRegInt		:= ""
local cGrpInt   	:= ""
local cTipAte 		:= ""
local cFinAte		:= ""
local cSequen       := ""
local cOriMov   	:= ""
local cRdaEDI    	:= ""
local cCodGlo    	:= ""
local cFaces	 	:= ""
local cDente	 	:= ""
local cCodPad       := ""
local cCodPro   	:= ""
local cAliasCab		:= ""
local cChavLib   	:= ""
local cEspSol		:= ""
local cEspExe		:= ""
local cTipPe		:= ""
local dDatImp    	:= stod('')
local aRetAux 		:= {.t.,{},{}}
local aRetCom 		:= {}
local aDadLim 		:= {}
local aAux    		:= {}
local aAux2   		:= {}
local aRet			:= {}
local aPartic		:= {}
local aDadUsr   	:= {}
local aBD6      	:= {}
local aSuperRecno 	:= {}
local aCriBDX       := {}
local aDiarGui   	:= {}
local aDiarPre	 	:= {}
local aResDia 		:= {}
local aDiarGlo		:= {}
local aMatCri		:= {}
local aBDXSeAnGl 	:= {.t.,{}}
local aQtdBrow	 	:= {}
local aRetFx        := {}
local aBd7 			:= {}
local aItGeralPac 	:= {}
local lValido   	:= .t.
local lVldSalvo     := .f.
local lErroCont  	:= .f.
local lDiarProc     := .f.
local lDiarProcPror := .f.
local lDiariaNova	:= .f.
local lEncontrouPror:= .f.
local lCrit513 		:= .f. // define se caso o array aretcom estivem com a critica 513 o sistema apresentara a critica e tb efetuara os calculos para analise de glosa

local lBD6_QTDDEN 	:= BD6->(fieldPos("BD6_QTDDEN")) > 0 //BD6
local lBD6_NRAOPE 	:= BD6->(fieldPos("BD6_NRAOPE")) > 0
local lBD6_NRAEMP 	:= BD6->(fieldPos("BD6_NRAEMP")) > 0
local lBD6_PERDES 	:= BD6->(fieldPos("BD6_PERDES")) > 0
local lBD6_FADENT 	:= BD6->(fieldPos("BD6_FADENT")) > 0
local lBD6_DENREG 	:= BD6->(fieldPos("BD6_DENREG")) > 0
local lBD6_RDAEDI 	:= BD6->(fieldPos("BD6_RDAEDI")) > 0
local lBD6_ESPSOL 	:= BD6->(fieldPos('BD6_ESPSOL')) > 0

local lBD7_ESPSOL 	:= BD7->(fieldPos("BD7_ESPSOL")) > 0 //BD7
local lBD7_ESPEXE 	:= BD7->(fieldPos("BD7_ESPEXE")) > 0

local lBDX_QTDPRO 	:= BDX->(fieldPos("BDX_QTDPRO")) > 0 //BDX
local lBDX_DATPRO 	:= BDX->(fieldPos("BDX_DATPRO")) > 0
local lBDX_VLTXPG 	:= BDX->(fieldPos("BDX_VLTXPG")) > 0
local lBDX_VLTXAP 	:= BDX->(fieldPos("BDX_VLTXAP")) > 0

local lGet			:= .f.
local lHabThasMap	:= getNewPar("MV_PLTHMP",.f.) //Habilita a criação de array utilizando o objeto HashMap na importação de arquivos TISS e na mudança de fase, assim otimizando tempo de execução.
local lBypGlo		:= getNewPar("MV_PLBYGLO", .f.) .and. getNewPar("MV_PL790NE","0") == "1"
local cTabCrit		:= ""
local lCritIt		:= .f.
local nQtdCri		:= 0
local nRecnoRes		:= 0
local cAuditoria	:= ""
local cTpaten		:= ""
local aTrb			:= {}	
local aAreaAliasX	:= {}
	
default lMsgProc 	:= .f.
default lSolicit 	:= .f.
default cChaveLib	:= ""
default lNegProPac	:= .f.
default lGetCri		:= .f.
default cTipoGuia	:= ""
default lRecGlo		:= .f.

if cTipoGuia $ G_SOL_INTER+"|"+G_RES_INTER +"|"+G_HONORARIO .and. &(BCL->BCL_ALIAS+"->(fieldPos('"+BCL->BCL_ALIAS+"_GRPINT'))") > 0 .and. &(BCL->BCL_ALIAS+"->(fieldPos('"+BCL->BCL_ALIAS+"_TIPINT'))") > 0
	cGrpInt := &(cAlias+"->"+cAlias+"_GRPINT")+  &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_TIPINT")
endIf

cOriMov := &(cAlias+"->"+cAlias+"_ORIMOV")

// Guia Juridica.
if &(cAlias+"->(fieldPos('"+cAlias+"_GUIJUR'))") > 0

	cGuiJur := &(cAlias+"->"+cAlias+"_GUIJUR")
	
	if cGuiJur == "1"

		// Se a critica estiver desabilitada, despresa o conteudo da guia juridica e realiza as criticas.
		if !PLSPOSGLO(PLSINTPAD(),__aCdCri09Z[1],__aCdCri09Z[2],"1")
			cGuiJur := ""
		endIf
		
	endIf
	
endIf

if &(BCL->BCL_ALIAS+"->(fieldPos('"+BCL->BCL_ALIAS+"_SEQIMP'))") > 0

	BRJ->(dbSetOrder(1))
	if BRJ->(msSeek(xFilial("BRJ")+&(cAlias+"->"+cAlias+"_SEQIMP")))
		dDatImp := BRJ->BRJ_DATA
	endIf
	
endIf

aSuperRecno := {cAlias,&(cAlias)->(recno()),{},{}}

BR8->(dbSetOrder(1))
BD6->(dbSetOrder(1))
if BD6->(msSeek(xFilial("BD6") + cChaveGui))
	aAreaBD6 := BD6->(getArea())
endIf

// Estou na guia de internacao
// Busco as diarias pre-autorizadas
if cTipoGuia $ G_SOL_INTER + "|" + G_RES_INTER
	
	//posiciono na guia de solicitacao
	if &(cAlias+"->(fieldPos('"+cAlias+"_GUIINT'))") > 0 .and. !empty(&(cAlias+"->"+cAlias+"_GUIINT"))
	
		nRecBE4 := &(cAlias+"->(recno())")
		nOrdBE4 := &(cAlias+"->(indexOrd())")
		cGuiSol := &(cAlias+"->"+cAlias+"_GUIINT")
		
		&(cAlias+"->(dbSetOrder("+allTrim(str(1))+"))")
		&(cAlias+"->(msSeek('"+xFilial(cAlias)+cGuiSol+"'))")
		
		cChavInt := &(cAlias+"->"+cAlias+"_CODOPE")+&(cAlias+"->"+cAlias+"_ANOINT")+&(cAlias+"->"+cAlias+"_MESINT")+&(cAlias+"->"+cAlias+"_NUMINT")
		
		&(cAlias+"->(dbGoto("+allTrim(str(nRecBE4))+"))")
		&(cAlias+"->(dbSetOrder("+allTrim(str(nOrdBE4))+"))")
	else
		cChavInt := &(cAlias+"->"+cAlias+"_CODOPE")+&(cAlias+"->"+cAlias+"_ANOINT")+&(cAlias+"->"+cAlias+"_MESINT")+&(cAlias+"->"+cAlias+"_NUMINT")
	endIf
	
	BEJ->(dbSetOrder(1))
	if BEJ->(msSeek(xFilial("BEJ")+cChavInt))
		
		while !BEJ->( eof() ) .and. BEJ->(BEJ_FILIAL+BEJ_CODOPE+BEJ_ANOINT+BEJ_MESINT+BEJ_NUMINT) == xFilial("BEJ")+cChavInt
			
			BR8->(msSeek(xFilial("BR8")+BEJ->BEJ_CODPAD + BEJ->BEJ_CODPRO))
			
			if BR8->BR8_TPPROC $ cCTPRDIA
			
				if ( nI := aScan(aDiarPre,{|x| x[1] + x[2] == BEJ->BEJ_CODPAD + BEJ->BEJ_CODPRO}) ) == 0
					aadd(aDiarPre,{ BEJ->BEJ_CODPAD , BEJ->BEJ_CODPRO , BEJ->BEJ_QTDPRO ,  { BEJ->(recno()) } , BEJ->BEJ_SEQUEN, BR8->BR8_TPPROC } )
				else
					aDiarPre[nI][3] += BEJ->BEJ_QTDPRO
					aadd(aDiarPre[nI][4],BEJ->(recno()))
				endIf
				
			endIf
			
			if allTrim(BR8->BR8_TPPROC) = "4"
				lDiarProc := .t.
			endIf
			
		BEJ->(dbSkip())
		endDo
		
	endIf
	
	BQV->(dbSetOrder(1))
	if BQV->(msSeek(xFilial("BQV")+cChavInt))
		
		while !BQV->(eof()) .and. BQV->(BQV_FILIAL+BQV_CODOPE+BQV_ANOINT+BQV_MESINT+BQV_NUMINT) == xFilial("BQV")+cChavInt
			
			lEncontrouPror := .t.
			BR8->(msSeek(xFilial("BR8")+BQV->BQV_CODPAD + BQV->BQV_CODPRO))
			
			if BR8->BR8_TPPROC $ cCTPRDIA
			
				if ( nI := aScan(aDiarPre,{|x| x[1] + x[2] == BQV->BQV_CODPAD + BQV->BQV_CODPRO}) ) == 0
				
					aadd(aDiarPre,{ BQV->BQV_CODPAD , BQV->BQV_CODPRO , BQV->BQV_QTDPRO ,  { BQV->(recno()) } , BQV->BQV_SEQUEN, BR8->BR8_TPPROC } )
					
				else
					aDiarPre[nI][3] += BQV->BQV_QTDPRO
					aadd(aDiarPre[nI][4],BQV->(recno()))
				endIf
				
			endIf
			
			if allTrim(BR8->BR8_TPPROC) = "4"
				lDiarProcPror := .t.
			endIf
			
		BQV->(dbSkip())
		endDo
	endIf
	
	if (lDiarProc .and. lDiarProcPror)
		lDiariaNova := .f.
	elseIf (lDiarProc .and. !lDiarProcPror .and. !lEncontrouPror)
		lDiariaNova := .f.
	else
		lDiariaNova := .t.
	endIf
	
	//Indica que não achou nenhum procedimento de diária para a guia na qual está sendo solicitado o Resumo de Internação,
	if lDiariaNova 
	
		//por esse motivo irá criticar com base na quantidade de diárias do cabeçalho.
		nRecnoRes := BE4->(recno())
		nDiarAut  := CALCDIACAB(cChavInt)
		
		BE4->(dbGoto(nRecnoRes))
		
	endIf
	
	// Abatendo as diarias que ja estao em guias de resumo                      
	cAliasTrb	:= getNextAlias()
	
	BeginSql Alias cAliasTrb
		SELECT BD6.R_E_C_N_O_ FROM %table:BE4% BE4, %table:BD6% BD6
		WHERE BE4_FILIAL = %exp:xFilial("BE4")%
		AND BE4_GUIINT 	= %exp:BE4->BE4_GUIINT%
		AND BD6_FILIAL 	= %exp:xFilial("BD6")%
		AND BE4_CODOPE 	= BD6_CODOPE
		AND BE4_CODLDP 	= BD6_CODLDP
		AND BE4_CODPEG 	= BD6_CODPEG
		AND BE4_NUMERO 	= BD6_NUMERO
		AND BE4_CODRDA 	= BD6_CODRDA
		AND BD6_FASE 	= %exp:"3"%
		AND BE4.%NotDel%
		AND BD6.%NotDel%
	Endsql
	
	while !(cAliasTrb)->(eof())
	
		BD6->(dbGoto((cAliasTrb)->R_E_C_N_O_))
		
		for ni := 1 to len(aDiarPre)
		
			BR8->(msSeek(xFilial("BR8")+aDiarPre[ni,1]+aDiarPre[ni,2]))
			
			if BR8->BR8_TPPROC $ cCTPRDIA
			
				if ( nx := aScan(aDiarPre,{|x| x[1] + x[2] == BD6->BD6_CODPAD + BD6->BD6_CODPRO}) ) > 0
				
					aDiarPre[nI][3] -= BD6->BD6_QTDPRO
					
				endIf
				
			endIf
			
		next ni
		
		//Caso não tenha procedimento de diária solicitado, adiciona todos os procedimentos de diária que foram executados.
		if lDiariaNova  
		
			BR8->(msSeek(xFilial("BR8")+ BD6->BD6_CODPAD+BD6->BD6_CODPRO))
			
			if allTrim(BR8->BR8_TPPROC) = "4"
				nDiarExec := nDiarExec + BD6->BD6_QTDPRO
			endIf
			
		endIf
		
	(cAliasTrb)->(dbSkip())
	endDo
	
	(cAliasTrb)->(DbCloseArea())
	
	BD6->(restArea(aAreaBD6))
	
endIf

BD7->(dbSetOrder(1))
while ! BD6->(eof()) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == xFilial("BD6")+cChaveGui
	
	if lDiariaNova
	
		BR8->(msSeek(xFilial("BR8")+ BD6->BD6_CODPAD+BD6->BD6_CODPRO))
		
		if allTrim(BR8->BR8_TPPROC) = "4"
			aadd(aResDia, {BD6->BD6_CODPAD, BD6->BD6_CODPRO, BD6->BD6_QTDPRO, BD6->BD6_DATPRO})
		endIf
		
	endIf
	
	aadd(aBD6,{BD6->(recno()),BD6->BD6_SEQUEN,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_QTDPRO,BD6->BD6_HORPRO,iIf (lBD6_FADENT,BD6->BD6_FADENT,""),iIf(lBD6_DENREG,BD6->BD6_DENREG,""),{}})
	
	// Estou na guia de internacao, Busco as diarias que estão na guia
	if cTipoGuia $ G_SOL_INTER + "|" + G_RES_INTER
		
		BR8->(msSeek(xFilial("BR8")+BD6->BD6_CODPAD+BD6->BD6_CODPRO))
		
		if BR8->BR8_TPPROC $ cCTPRDIA
			
			if ( nI := aScan(aDiarGui,{|x| x[1] + x[2] == BD6->BD6_CODPAD + BD6->BD6_CODPRO}) ) == 0
				
				aadd(aDiarGui,{ BD6->BD6_CODPAD , BD6->BD6_CODPRO , BD6->BD6_QTDPRO ,{ BD6->(recno()) } , BD6->BD6_SEQUEN, BD6->BD6_DATPRO } )
			
			else
				aDiarGui[nI][3] += BD6->BD6_QTDPRO
				aadd(aDiarGui[nI][4],BD6->(recno()))
			endIf
			
		endIf
		
	endIf
	
	aadd(aSuperRecno[3],BD6->(recno()))
	
	if BD7->(DbSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		
		aBD7 := {}
		while ! BD7->(eof()) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
			
			aadd(aSuperRecno[4],BD7->(recno()))
			
			// Monta participacao para controle do saldo
			aadd(aPartic, {	BD7->BD7_CODTPA, BD7->BD7_SEQUEN, BD7->(BD7_CODPAD+BD7_CODPRO), BD6->BD6_VLRAPR,"","","",BD7->(recno()) } )
			
			if empty(cTipPe)
			
				nRecBAU := BAU->(recno())
				nOrdBAU := BAU->(indexOrd())
				
				BAU->(dbSetOrder(1))
				BAU->(msSeek(xFilial("BAU")+BD7->BD7_CODRDA))
				
				cTipPe := BAU->BAU_TIPPE
				
				BAU->(dbGoto(nRecBAU))
				BAU->(dbSetOrder(nOrdBAU))
				
			endIf
			
			if lBD7_ESPEXE
				
				//eu pego a especialidade do BD7_CODESP pois nem sempre no xml vem a especialidade do executante dai la no xaut ele so tava tratando o contratado		   	   															//[1] - UNIDADE
				aadd(aBd7,{	BD7->BD7_CODUNM})									
				aadd(aBd7[len(aBd7)],{BD7->BD7_CODRDA,iIf(empty(BD7->BD7_CODESP),BD6->BD6_CODESP,BD7->BD7_CODESP),iIf(empty(BD7->BD7_CODLOC),BD6->BD6_CODLOC,BD7->BD7_CODLOC)  ,cTipPe  ,	'C'}) 	   //[4] - CONTRATADO e ESPECIALIDADE e local e TIPO F/J
				aadd(aBd7[len(aBd7)],{BD7->BD7_CDPFPR,iIf(empty(BD7->BD7_ESPEXE),BD7->BD7_CODESP,BD7->BD7_ESPEXE),''			   											  ,'F'	   ,	'E'})	//[2] - EXECUTANTE e ESPECIALIDADE E local (ainda nao existe local do executante, na tiss 3.0 vai ter) e TIPO F/J
				aadd(aBd7[len(aBd7)],{BD6->BD6_CDPFSO,iIf(empty(BD7->BD7_ESPSOL),BD7->BD7_CODESP,BD7->BD7_ESPSOL),''			   											  ,'F'	   ,	'S'})	//[3] - SOLICITANTE e ESPECIALIDADE E local (ainda nao existe local do solicitante, na tiss 3.0 vai ter) e TIPO F/J
				
			endIf
			
		BD7->(dbSkip())
		endDo
		
		aBD6[len(aBD6),9] := aClone(aBD7)
		
	endIf
	
BD6->(dbSkip())
endDo

// Executa rotina de analise geral das guias...
if FindFunction("PLSAnaCM") .and. getNewPar("MV_PLSINTE","0") == "1"

	if len(aSuperRecno[3]) == 0
	
		PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec)
		
		aadd(aRetCom,{{__aCdCri032[1],STR0029,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,"","","",""}}) //"Nao existem eventos (BD6) para esta guia"
		
		lValido := .f.
		
	endIf

	if len(aSuperRecno[4]) == 0
	
		PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec)
		
		aadd(aRetCom,{{__aCdCri032[1],STR0030,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,"","","",""}}) //"Nao existem subitens (BD7) para esta guia"
		
		lValido := .f.
		
	endIf

	PLSAnaCM(aSuperRecno,.f.,.f.,Subs(cChaveGui,1,len(cChaveGui)-1),cOriMov,aRetCom)

	if len(aRetCom) > 0
		lErroCont := .t.
		lValido   := .f.
	endIf
	
endIf

if &(BCL->BCL_ALIAS+"->(fieldPos('"+BCL->BCL_ALIAS+"_ATERNA'))") > 0
	cAteRNA := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_ATERNA")
endIf

BD6->(restArea(aAreaBD6))

if len(aDadUsr) == 0 .Or. ( len(aDadUsr) >= 0 .and. aDadUsr[2] <> &(BCL->BCL_ALIAS+"->("+BCL->BCL_ALIAS+"_OPEUSR+"+BCL->BCL_ALIAS+"_CODEMP+"+BCL->BCL_ALIAS+"_MATRIC+"+BCL->BCL_ALIAS+"_TIPREG"+BCL->BCL_ALIAS+"_DIGITO)") )

	aRetAux := PLSDADUSR(&(BCL->BCL_ALIAS+"->("+BCL->BCL_ALIAS+"_OPEUSR+"+BCL->BCL_ALIAS+"_CODEMP+"+BCL->BCL_ALIAS+"_MATRIC+"+BCL->BCL_ALIAS+"_TIPREG"+BCL->BCL_ALIAS+"_DIGITO)"),"1",.f.,&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO"),BD6->BD6_CODPAD,BD6->BD6_CODPRO,nil,aBD6)

	if lValido
		lValido := aRetAux[1]
	endIf

	if ! aRetAux[1]
		aadd(aRetCom,aRetAux[2])
		cNivel := "USR"
	endIf

	aDadUsr := PLSGETUSR()

endIf

if ! lAutori

	if lValido
	
		aRetAux := PLSVLDFIN(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),dDataPro,BD6->BD6_CODPAD,BD6->BD6_CODPRO,cLocalExec,aDadUsr,aBD6)

		lValido := aRetAux[1]

		if ! aRetAux[1]
			cNivel := "USR"
			aadd(aRetCom,aRetAux[2])
		endIf
		
	endIf

	if lValido
	
		aRetAux := PLSVLDCON(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),dDataPro,;
							BD6->BD6_CODPAD,BD6->BD6_CODPRO,cLocalExec,BD6->BD6_DTDIGI,aBD6,;
							BD6->BD6_CODRDA,dDatImp)

		lValido := aRetAux[1]

		if ! aRetAux[1]
			cNivel := "USR"
			aadd(aRetCom,aRetAux[2])
		endIf
		
	endIf
	
endIf

lVldSalvo := lValido

BD6->(restArea(aAreaBD6))

// esse tratamento se da quando tipo de prestador for Exemplo: Laboratorio não vem a tag do executante e precisamos utilziar para verificação se pode fazer ou não o procedimento
// pois  para a RDA que será paga e não para o solicitate, isso se da prestador TIpo prestador LABORAtorio
if BCL->BCL_ALIAS == "BD5"

	aRetAux := PLSDADRDA(BD6->BD6_OPEUSR,&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CODRDA"),"1",;
						&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CODLOC"),;
						BD6->BD6_CODESP,BD6->BD6_CODPAD,BD6->BD6_CODPRO,aBD6)
else
	aRetAux := PLSDADRDA(BD6->BD6_OPEUSR,&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CODRDA"),"1",;
						&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CODLOC"),;
						&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CODESP"),BD6->BD6_CODPAD,BD6->BD6_CODPRO,aBD6)
endIf

lValido := aRetAux[1]

if !lValido

	// ESSE TRATAMENTO SE FAZ NECESSARIO PARA CRITICA 513 SE ELA NÃO CONTINUAR O SISTEMA NÃO IRA EXIBIR OS VALORES DE GLOSA.
	// E COM ISSO É EXIBIDO O VALOR APRESENTADO, CASO NÃO TENHA ESSE TRATAMENTO O SISTEMA NÃO APRESENTA OS VALORES.
	if len(aRetAux[2]) >0

		for nFor := 1 To len(aRetAux[2])

			if aRetAux[2,nFor,1]=="513"
			
				aadd(aRetCom,aRetAux[2])
				
				lCrit513 := .t.
				lValido  := .t.
				Exit
				
			endIf

		next nFor

	endIf

endIf

if ! lValido
	cNivel := "RDA"
	aadd(aRetCom,aRetAux[2])
	aDadRda := {}
else
	aDadRda := PLSGETRDA()
	lValido := lVldSalvo
endIf

// Valida a parte contratual...
if lValido .and. ! lAutori .and. cNivel <> "USR"

	BD6->(restArea(aAreaBD6))
	
	aRetAux := PLSVLDCON(aDadUsr[2],&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO"),BD6->BD6_CODPAD,BD6->BD6_CODPRO,"2",BD6->BD6_DTDIGI,aBD6,BD6->BD6_CODRDA,dDatImp)

	if ! aRetAux[1]
		aadd(aRetCom,aRetAux[2])
		cNivel := "CON"
	endIf

endIf

//Ordena o vetor por data de procedimento, depois vai preencher o vetor com itens que estão com a quantidade de diárias ultrapassadas.
if(len(aResDia) > 0 )

	aSort(aResDia,,,{|a,b| a[4] < b[4] })

	nTotalDiarias := nDiarAut - nDiarExec

	for nI := 1 to len(aResDia)

		nTotalDiarias := nTotalDiarias -  aResDia[nI][3]

		if nTotalDiarias < 0
			aadd(aDiarGlo, {aResDia[nI][1], aResDia[nI][2], aResDia[nI][3], aResDia[nI][4]})
		endIf

	next

endIf

// Valida a parte de cobertura e carencia...
// Nao estava checando a regra de cadastro de procedimentos ao mesmo tempo na mud de fase
if ! lErroCont .and. ! lAutori .and. len(aDadUsr) > 0 .and. len(aDadRDA) > 0 .Or. lGetCri

	if !lAutori

		if !(cTipoGuia $ G_SOL_INTER+"|"+G_RES_INTER+"|"+G_HONORARIO)

			if &(BCL->BCL_ALIAS+"->(fieldPos('"+BCL->BCL_ALIAS+"_REGATE'))") > 0 .and.; 
			   &(BCL->BCL_ALIAS+"->(fieldPos('"+BCL->BCL_ALIAS+"_GUIINT'))") > 0 .and.;
			   &(BCL->BCL_ALIAS+"->(FieldPos('"+BCL->BCL_ALIAS+"_REGFOR'))") > 0 .and. G_CONSULTA <> cTipoGuia

				_uVar := PLSUSRINTE(aDadUsr[2],&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_HORPRO"),.t.,.f.,BCL->BCL_ALIAS)

				aArea := getArea()
				
				DbSelectArea(BCL->BCL_ALIAS)
				
				recLock(BCL->BCL_ALIAS,.f.)

				if valType(_uVar) == "A"
				
					if len(_uVar) > 0
					
						&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_REGATE") := iIf(_uVar[1],"1","2")
						
						if &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_REGATE") == "1"
						
							if empty(&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_GUIINT")) .or. &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_TIPGUI") <> G_HONORARIO
								&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_GUIINT") := _uVar[2]+_uVar[3]+_uVar[4]+_uVar[5]
							endIf
							
						endIf
						
					else
						&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_REGATE") := "2"
					endIf
					
				// ele so vai entrar neste else quando o cliente tiver o pto de entrada "PLSUSRIN"
				else
				
					&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_REGATE") := iIf(_uVar,"1","2")
					
					if &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_REGATE") == "1"
					
						if empty(&(cAlias+"->"+cAlias+"_GUIINT"))
							&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_GUIINT") := "N/A"
						endIf
						
					endIf
					
				endIf

				msUnLock()
				restArea(aArea)
			endIf

			cRegAte := if(PLSUSRINTE(aDadUsr[2],&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_HORPRO"),.f.,.t.,BCL->BCL_ALIAS),"1","2")

		else
			cRegAte := "1" //Estou em regime de internacao
		endIf

		if cTipoGuia $ G_SOL_INTER + "|" + G_RES_INTER + "|" + G_HONORARIO
		
			cPadInt := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_PADINT")
			cPadCon := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_PADCON")
			cRegInt := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_REGINT")
			
		else
		
			cRegInt := ""

			if &(BCL->BCL_ALIAS+"->(fieldPos('"+BCL->BCL_ALIAS+"_PADINT'))") > 0
				cPadInt := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_PADINT")
			endIf
			
			if &(BCL->BCL_ALIAS+"->(fieldPos('"+BCL->BCL_ALIAS+"_PADCON'))") > 0
				cPadCon := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_PADCON")
			endIf

		endIf

		if BCL->( fieldPos( BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_TIPATE" ) ) > 0
			cTipAte := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_TIPATE")
		endIf

		if BCL->( fieldPos( BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_TIPPAC" ) ) > 0
			cFinAte := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_TIPPAC")
		endIf

		for nFor := 1 To len(aBD6)

			aadd(aQtdBrow,{	aBD6[nFor][3],;		//[01] - BD6_CODPAD
							aBD6[nFor][4],;		//[02] - BD6_CODPRO
							aBD6[nFor][5],;		//[03] - BD6_QTDPRO
							dDataPro,;			//[04] - BD6_DATPRO
							aBD6[nFor][6],;		//[05] - BD6_HORPRO
							aBD6[nFor][8],;		//[06] - BD6_DENREG
							aBD6[nFor][7],;		//[07] - BD6_FADENT
							aBD6[nFor][2] })	//[08] - BD6_SEQUEN
		next
		
        if lMsgProc
			procRegua(len(aBD6) * 2) //faço x2 pois vai repetir o loop na PLSA720EVE
		endIf 

		for nFor := 1 To len(aBD6)

			BD6->(dbGoto(aBD6[nFor,1]))
			
			if lMsgProc
				incProc('Processando guia '+BD6->BD6_NUMERO+'. Checando regras do evento: '+BD6->BD6_SEQUEN)
				processMessages()
			endIf
				
			//Se e uma execucao com base em uma liberacao pega o numero da liberacao
			if ! empty(BD6->BD6_GUIORI) .or. ! empty(BD6->BD6_NRLBOR)
				cChavLib := iIf( !empty(BD6->BD6_GUIORI), BD6->BD6_GUIORI, BD6->BD6_NRLBOR )
			endIf
			
			if BD6->BD6_GUIACO <> "1" .or. BD6->BD6_PAGATO == "1"

				if lBD6_RDAEDI
					cRdaEDI := BD6->BD6_RDAEDI
				else
					cRdaEDI := ""
				endIf

				if lBD6_FADENT .and. lBD6_DENREG
					cFaces	:= BD6->BD6_FADENT
					cDente	:= BD6->BD6_DENREG
				endIf

				// retorna as criticas da guia no momento da autorizacao
				cAliasCab := iIf(cTipoGuia $ G_CONSULTA+"|"+G_SADT_ODON ,'BEA', "")

				if !empty(cAliasCab)
					aMatCri := PLSGETCRI(cAliasCab,BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO),BD6->BD6_SEQUEN,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_QTDPRO)
				endIf

				// validacao
				if !lAutori
				
					if BR8->BR8_TPPROC == "6"

						aItensPac	:= {}
						aItensPac 	:= PlRetPac(PLSINTPAD(), BD6->BD6_CODRDA,BD6->BD6_CODPAD,BD6->BD6_CODPRO ,nil,	if(!empty(BD6->BD6_DATPRO),BD6->BD6_DATPRO,&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO")),lCritIt)
						nPos 		:= 0
						
						// È UM PACOTE ADICIONO NO ARRAY PARA FUTURAS CONSULTAS SE HA PROCEDIMENTOS NO PACOTE
						if len(aItensPac) > 0
							
							for njx := 1  to len(aItensPac)
							
								aadd(aItGeralPac,aItensPac[njx,2])
								
								nPos := Ascan(aQtdBrow,{|x| x[2] == aItensPac[njx,2]})
								
								if nPos > 0 .and.  aQtdBrow[nPos,8] < BD6->BD6_SEQUEN
								
									lNegProPac := .t.
									
									if len(aItensPac[njx,10]) > 0
									
										cTabCrit := aItensPac[njx,10]
										
									endIf
									
									lCritIt := aItensPac[njx,11]
								endIf
							next
						
						// ele e um procedimento e preciso ver se ele ta dentro do pacote
						else 
						
							if Ascan( aItGeralPac ,BD6->BD6_CODPRO) > 0 .and. !lCritIt
								lNegProPac := .t.
							else
								lNegProPac := .f.
							endIf
							
						endIf
						
					endIf
					
					//neste array devem estar todos os bd7 de um procedimento
					//isso porque lá no plsxaut eu vou tratar a regra de Executante e do Solicitante com base nestes caras - se eles forem uma rda
					//pois la no padrao tiss esta definido que a unica especialidade enviada eh do profissional executante e do profissional solicitante
					if lBD7_ESPSOL .and. lBD7_ESPEXE
						aBD7 := aBD6[nFor,9]
					endIf
					
					//se a na guia esta informada que eu nao devo considera-la para regra de quantidade/periodicidade eu nao vou fazer a checagem
					//quando eu estiver nela, pois se eu considera-la o sistema vai fazer x+1 dai vai dar a critica
					if BD6->BD6_CONMUS == '0'
						aVldGen:= {.f.,.f.,.t.,.t.,.t.,.t.,.t.,.t.,.t.,.t.,.t.}
					else
						aVldGen:= {}
					endIf

					//Armazena as variaveis de especialidade dos profissionais
					cEspSol := BD6->BD6_ESPSOL
					cEspExe	:= BD6->BD6_ESPEXE
					
					//Para garantir que não terá a guia desposicionada..
					aAreaAliasX := &(BCL->BCL_ALIAS + "->(getArea())") 
					
					//Caso a guia foi submetida a auditoria na liberacao, alimenta o objeto com as criticas que ja foram auditadas
					if lBypGlo
						PlsBypFas(cTipoGuia,BD6->BD6_CODTAB,BD6->BD6_CODPRO,BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV))
					endIf

					aRetAux := PLSAUTP(	if(!empty(BD6->BD6_DATPRO),BD6->BD6_DATPRO,&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO")),;
										iIf(!empty(BD6->BD6_HORPRO),BD6->BD6_HORPRO,&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_HORPRO")),;
										BD6->BD6_CODPAD,;
										BD6->BD6_CODPRO,;
										iIf(lBD6_QTDDEN .and. BD6->BD6_QTDDEN > 0,BD6->BD6_QTDPRO/BD6->BD6_QTDDEN,BD6->BD6_QTDPRO),;
										aDadUsr,;
										BD6->(recno()),;
										aDadRDA,;
										"1",;
										.t.,;
										&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CID"),;
										.t.,;
										"2",;
										.t.,;
										&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_OPESOL"),;
										&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CDPFSO"),;
										BD6->BD6_ANOPAG,;
										BD6->BD6_MESPAG,;
										cPadInt,;
										cPadCon,;
										cRegAte,;
										nil,;
										BD6->BD6_CDPFRE,;
										BD6->BD6_PROREL,;
										BD6->BD6_PRPRRL,;
										BD6->BD6_OPEEXE,;
										nil,;
										cAteRNA,;
										iIf(lBD6_NRAOPE,BD6->BD6_NRAOPE,""),;
										iIf(lBD6_NRAEMP,BD6->BD6_NRAEMP,""),;
										BD6->BD6_SEQUEN,;
										BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN),;
										.f.,; // 33 lRegPagAto
										"1",;
										cFaces,;
										.t.,; //lMudaFase
										&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_SENHA"),;
										nil,;
										cGrpInt,;
										nil,;
										cRdaEDI,;
										cChavLib,;
										nil,;
										aDiarGui,;
										aDiarPre,;
										cDente,;
										nil,;
										nil,;
										.t.,;
										.f.,; //50 lTratPagRda
										iIf(!lAutori,'E','S'),;//cTipoProc
										nil,;
										aQtdBrow,;
										aVldGen,;
										nil,;
										BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN),;
										nil,;
										nil,;
										nil,;
										nil,;
										cRegInt,;
										cTipAte,;
										lNegProPac,;
										nil,;
										cFinAte,;
										nil,;
										nil,;
										cGuiJur,;
										aBd7,;
										cEspSol,;
										cEspExe,;
										&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO"),;
										nil,;
										cTipoGuia,;
										nil,;
										nil,;
										nil,;
										nil,;
										nil,;
										nil,;
										nil,;
										cTabCrit,;
										nil,;
										aDiarGlo)
										
					if len(aRetAux) > 1
						aTrb := aRetAux[2]
					endIf
		
					if valType(aTrb) == "A"
						cAuditoria := iIf(Ascan( aTrb,{|x| x[1] == __aCdCri051[1] } ) > 0, "1", "0")
					else
						cAuditoria := ""
					endIf
					
					// Verifica se procedimento em auditoria se enquandra na exceção cadastrada
					// Caso esteja na exceção retira o procedimento da auditoria.
					if !empty(cAuditoria) .and. cAuditoria == "1"
		
						cTpAten := PLSRetAut()[1]
				     	
				     	//B1O_CODPRO+B1O_TPGUIA+B1O_IDADE+B1O_QTDPRO
						if PLSVLDEX(left( BD6->BD6_CODPRO + Space( TamSX3("B1O_CODPRO")[1] ), TamSX3("B1O_CODPRO")[1] )+cTpaten,aDadUsr[26],IIF(lBD6_QTDDEN .and. BD6->BD6_QTDDEN>0,BD6->BD6_QTDPRO/BD6->BD6_QTDDEN,BD6->BD6_QTDPRO))
		
							If len(aRetAux[2]) == 2
								cAuditoria := "0"
								aTrb := {}
		
								aRetAux[1] := .t.
								aRetAux[2] := {}
		
							else
								aRetAux[2][Ascan( aTrb,{|x| x[1] == "025"} )][1] := ""
							endIf
							
						endIf
						
					endIf
										
				else
					aRetAux := {.t.,"",cAliasCab,BD6->(BD6_CODPAD+BD6_CODPRO)}
				endIf
				
				//refaz o saldo da guia
				setRetSaldo(cAlias, cTipoGuia, .f.)
				
				//Retornamos a area em uso
				restArea(aAreaAliasX)
				BD6->(restArea(aAreaBD6))
				 
				if lValido
					lValido := aRetAux[1]
				endIf

				// Inclui criticas do momento da autorizacao que nao foram retornadas nesta validacao
				if len(aMatCri) > 0

					// Se autorizado mais tem critica do atendimento nega para ir para conferencia
					if valType(aRetAux[2])!='A'
						lValido		:= .f.
						aRetAux[1] 	:= lValido
						aRetAux[2] 	:= aClone(aMatCri)
					else
						// Retorno do plsautp
						for nI := 1 To len(aMatCri)

							cCodCri := aMatCri[nI,1]

							if empty(cCodCri)
								Loop
							endIf

							nPos := Ascan(aRetAux[2], {|x| x[1] = cCodCri})

							// Criticas da autorizacao
							if nPos == 0
							
								for nY := nI To len(aMatCri)
								
									if !empty(aMatCri[nY,1]) .and. aMatCri[nY,1] <> cCodCri
										Exit
									endIf
									
									aadd(aRetAux[2],aClone(aMatCri[nY]))
									
								next
								
							endIf
							
						next
						
					endIf
					
					aMatCri := {}
					
				endIf

				if len(aRetAux) >= 3 .and. valType(aRetAux[3]) == "C"
					cNivel  := aRetAux[3]
				else
					cNivel  := ""
				endIf

				if len(aRetAux) >= 4

					BD6->(recLock("BD6",.f.))

						if aRetAux[1]
							BD6->BD6_NIVAUT := cNivel
							BD6->BD6_NIVCRI := ""
						else
							BD6->BD6_NIVAUT := ""
							BD6->BD6_NIVCRI := cNivel
						endIf
						
						BD6->BD6_CHVNIV := if(len(aRetAux)>=4 .and. valType(aRetAux[4]) == "C",aRetAux[4],"")

					BD6->(msUnLock())
				endIf

				if ! aRetAux[1]
				
					if len(aRetAux[2]) > 0 .and. valType(aRetAux[2]) == 'A'
						aadd(aRetCom,aRetAux[2])
					endIf
					
				endIf

			endIf
			
		next
		
	endIf
	
endIf

// Valida a valorizacao caso o parametro do tipo de guia esteja setado...
if ! lErroCont .and. len(aDadRda) > 0 .and. len(aDadUsr) > 0 .and. (!lSolicit .or. getNewPar("MV_PLVALSO","1")=="1")//usuario e rda valido eu valorizo...

	BD6->(restArea(aAreaBD6))

	aRetAux := PLSA720EVE(cTipoGuia,cGuiRel,lMsgProc,&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_ANOPAG"),;
						  &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_MESPAG"),BCL->BCL_ALIAS,cChaveGui,;
						  aDadUsr,cLocalExec,aDadRda,nil,nil,nil,lMsgProc,nil,nil,nil,aRetCom,,,,,cChaveLib,,.t.,lRecGlo)

	if lValido
		lValido := aRetAux[1]
	endIf

	if !aRetAux[1]
		aadd(aRetCom,aRetAux[2])
		cNivel := "VEV"
	endIf

	if len(aRetAux) >= 3 .and. !aRetAux[3][1]
		aBDXSeAnGl[1] := aRetAux[3][1]
		aBDXSeAnGl[2] := aClone(aRetAux[3][2])
	endIf
	
endIf

// Valida a rede de atendimento...
if ! lAutori

	BD6->(restArea(aAreaBD6))
	
	aRetAux := PLSVLDRDA(cLocalExec,"","",aBD6)

	if lValido
		lValido := aRetAux[1]
	endIf

	if ! aRetAux[1]
		aadd(aRetCom,aRetAux[2])
		cNivel := "RD2"
	endIf

endIf

// Desconto
if lBD6_PERDES

	for nFor := 1 To len(aBD6)

		BD6->(dbGoto(aBD6[nFor,1]))

		// Desconto do procedimento
		aRetFx	:= RetFxDes(BD6->BD6_OPERDA, BD6->BD6_CODRDA, nil, BD6->BD6_CODPLA,;
							BD6->BD6_CODPAD, BD6->BD6_CODPRO, BD6->BD6_VLRPAG, nil,;
							BD6->BD6_CODLOC, dtos(BD6->BD6_DATPRO))

		// Grava o desconto
		BD6->(recLock("BD6",.f.))
			BD6->BD6_PERDES := aRetFx[3]
			BD6->BD6_VLRDES := aRetFx[1]
			BD6->BD6_TABDES := aRetFx[2]
		BD6->(msUnLock())
		
	next

	BD6->(restArea(aAreaBD6))

endIf

// Valida obrigatoriedade de campos da gih...
if !lAutori .and. cTipoGuia $ G_SOL_INTER+"|"+G_RES_INTER

	if empty(BE4->BE4_DATPRO) .Or. empty(BE4->BE4_HORPRO) .Or. empty(BE4->BE4_DTALTA) .Or. empty(BE4->BE4_HRALTA) .Or. empty(BE4->BE4_TIPALT)
		
		cNivel := "BE4"
		PLSPOSGLO(PLSINTPAD(),__aCdCri070[1],__aCdCri070[2],cLocalExec)
		
		aadd(aRetCom,{{__aCdCri070[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN}})
		
		lValido := .f.
		
	endIf

endIf

// Executa ponto de entrada para customizacoes em campo...
if existBlock("PLSMUDFS")
	execBlock("PLSMUDFS",.f.,.f.,{cTipoGuia,cLocalExec})
endIf

if BR8->(fieldPos("BR8_LIMODO")) > 0 .and. PlsAliasExi("BYT") .and. PlsAliasExi("BYO") .and. lValido

	DbSelectArea("BYO")
	BYO->(dbSetOrder(1))

	if FindFunction("PlsLimOdo")
		aDadLim := PlsLimOdo("2",nil,nil,aBD6,cChaveGui)
	endIf

	if len(aDadLim) > 0
	
		for nFor := 1 to len(aDadLim)

			for nForL := 1 TO len(aDadLim[nFor,3])

				nValProc += aDadLim[nFor,3,nForL,2]

				if BYO->(msSeek(xFilial("BYO")+aDadLim[nFor,2]))
					nValLim := BYO->BYO_VLRLIM
				else
					nValLim := 0
				endIf

				if nValLim > 0 .and. nValProc > nValLim

					nPosPro := Ascan(aBD6, {|x| x[3]+x[4] = aDadLim[nFor,3,nForL,1]})

					if PLSPOSGLO(PLSINTPAD(),__aCdCri051[1],__aCdCri051[2],cLocalExec) .and. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri051[1]} )
					
						//"Grupo de Limite de Vlr "
						aadd(aRetCom,{{__aCdCri051[1],__aCdCri051[2]+"("+STR0110+aDadLim[nFor,2]+")","",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,"",""}}) 
						
						cNivel := "BYO"

						// Alias e caminho da critica.
						PLSCOMPCRI(aRetCom,cNivel)

						lValido := .f.
						
					endIf

				endIf
			next
		next
	endIf

	nValProc := 0
endIf

// Validação Parcelamento de Co-Participacao ...
if  &(BCL->BCL_ALIAS+"->(fieldPos('"+BCL->BCL_ALIAS+"_PARCOP'))") > 0 .and. ;
	&(BCL->BCL_ALIAS+"->(fieldPos('"+BCL->BCL_ALIAS+"_NPARCE'))") > 0 .and. ;
	&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_PARCOP") == '1' .and. ;
	&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_NPARCE") > 0

	aRetCom := PLSVALPARC(aRetCom,@lValido,cLocalExec)

endIf

//caso está ativa devo voltar a variavel pois ja foram efetuados os calculo e tenho que exibir as criticas 513
if lCrit513   
	lValido := .f.
endIf

// Monta o acriticas de acordo com a estrutura pre-definida...
if ! lValido .and. len(aRetCom) > 0

	aAux := {}

	for nInd := 1 To len(aRetCom)

		aAux2 := aClone(aRetCom[nInd])

		__cCodPro := aAux2[1][6] + aAux2[1][7]
		
		if ascan(aAux,{|x| x[1] + x[6] + x[7] = aAux2[1][1] + __cCodPro}) > 0
			loop
		endIf
		
		for nAux := 1 To len(aAux2)
		
			cCodVet := aAux2[nAux,1]
			cDesVet := aAux2[nAux,2]
			cValVet := aAux2[nAux,3]
			
			if ! empty(cCodVet)
				cNivcRI := aAux2[nAux,4]
				cTipo   := aAux2[nAux,5]
			else
				cTipo   := ""
				cNivcRI := ""
			endIf
			
			//cSequen novo item criado nas criticas padroes
			if len(aAux2[nAux]) >= 8 
				cSequen := aAux2[nAux,8]
			else
				cSequen := ""
			endIf
			
			//Código PF. Novo item.
			if len(aAux2[nAux]) >= 9
				cGrauPa := aAux2[nAux,9]
			else
				cGrauPa := ""
			endIf
			
			//Quantidade apresentada para glosa.
			if len(aAux2[nAux]) >= 10
				nQtdPro := aAux2[nAux,10]
			else
				nQtdPro := 0
			endIf
			
			//Valor Apresentado para glosa.
			if len(aAux2[nAux]) >= 11
				nVlrApr := aAux2[nAux,11]
			else
				nVlrApr := 0
			endIf
			
			//Tipo da Glosa 1-Eletronica 2-Manual
			cTipGlo := '1'
			if len(aAux2[nAux]) >= 12
				cTipGlo := aAux2[nAux,12]
			endIf

			if len(aAux2[nAux]) >= 6
				aadd(aAux,{cCodVet,cDesVet,cValVet,cNivcRI,cTipo,aAux2[nAux,6],aAux2[nAux,7],cSequen,cGrauPa,nQtdPro,nVlrApr,cTipGlo})
			else
				aadd(aAux,{cCodVet,cDesVet,cValVet,cNivcRI,cTipo,'','',cSequen,cGrauPa,nQtdPro,nVlrApr,cTipGlo})			
			endIf
			
		next
		
	next
	
	aRetAux := {.f.,aClone(aAux)}

else

	if len(aRetAux) > 0
	
		aRetAux[1] := lValido
		
	else
	
		aRetAux := {.t.,{}}
		lValido := .t.
		
	endIf
	
endIf

BDX->(dbSetOrder(3))
if BDX->(DbSeek(xFilial("BDX")+cChaveGui))

	while ! BDX->(eof()) .and. BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV)==xFilial("BDX")+cChaveGui
		
		BDX->(recLock("BDX",.f.))
			BDX->(DbDelete())
		BDX->(msUnLock())
		
	BDX->(dbSkip())
	endDo
endIf

// conforme anotações acima caso ele entre aqui é gerado um bdx sem que va para a analise de glosa somente REGISTRA A glosa
if !aBDXSeAnGl[1] 

	for nInd := 1 To len(aBDXSeAnGl[2])

		if !empty(aBDXSeAnGl[2][nInd][1]) .and. aBDXSeAnGl[2][nInd][1] <> cCodGlo
			cCodGlo := aBDXSeAnGl[2][nInd][1]
		endIf
		
		cCodPad := aBDXSeAnGl[2][nInd][6]
		cCodPro := aBDXSeAnGl[2][nInd][7]

		if len(aBDXSeAnGl[2][nInd]) >= 8
			cSequen := aBDXSeAnGl[2][nInd][8]
		else
			cSequen := ""
		endIf

		if len(aBDXSeAnGl[2][nInd]) >= 9
			cDesPro := aBDXSeAnGl[2][nInd][9]
		else
			cDesPro := BR8->(Posicione("BR8",1,xFilial("BR8")+cCodPad+cCodPro,"BR8_DESCRI"))
		endIf

		BDX->(recLock("BDX",.t.))
		
			BDX->BDX_FILIAL := xFilial("BDX")
			BDX->BDX_IMGSTA := "BR_VERMELHO"

			BDX->BDX_CODOPE := &(cAlias+"->"+cAlias+"_CODOPE")
			BDX->BDX_CODLDP := &(cAlias+"->"+cAlias+"_CODLDP")
			BDX->BDX_CODPEG := &(cAlias+"->"+cAlias+"_CODPEG")
			BDX->BDX_NUMERO := &(cAlias+"->"+cAlias+"_NUMERO")
			BDX->BDX_ORIMOV := cOriMov

			BDX->BDX_NIVEL  := if(!empty(aBDXSeAnGl[2][nInd][1]),'1','')
			BDX->BDX_CODPAD := if(empty(cCodPad),BD6->BD6_CODPAD,cCodPad)
			BDX->BDX_CODPRO := if(empty(cCodPro),BD6->BD6_CODPRO,cCodPro)
			BDX->BDX_DESPRO := if(empty(cDesPro),BD6->BD6_DESPRO,cDesPro)
			BDX->BDX_SEQUEN := if(empty(cSequen),BD6->BD6_SEQUEN,cSequen)
			BDX->BDX_CODGLO := cCodGlo
			BDX->BDX_GLOSIS := cCodGlo
			BDX->BDX_DESGLO := aBDXSeAnGl[2][nInd][2]
			BDX->BDX_INFGLO := aBDXSeAnGl[2][nInd][3]
			
			//1=Eletronica;2=Manual
			BDX->BDX_TIPGLO := '1'
			
			//1=Principal;2=Descritivos
			BDX->BDX_TIPREG := '0'
			
			BD6->(dbSetOrder(1))
			if BD6->(msSeek(xFilial('BD6') + cChaveGui + cSequen))
				
				BDX->BDX_PERGLO := ( BD6->BD6_VLRGLO / ( BD6->BD6_VLRMAN + BD6->BD6_VLRGLO ) ) * 100
				BDX->BDX_VLRGLO := BD6->BD6_VLRGLO
				
				BDX->BDX_PERGTX := ( BD6->BD6_VLRGTX / ( BD6->BD6_VLTXPG + BD6->BD6_VLRGTX ) ) * 100
				BDX->BDX_VLRGTX := BD6->BD6_VLRGTX
				
				if lBDX_VLTXPG .and. lBDX_VLTXAP
					BDX->BDX_VLTXPG := BD6->BD6_VLTXPG
					BDX->BDX_VLTXAP := BD6->BD6_VLTXAP
				endIf	
				
				BDX->BDX_RESPAL := ""

				BDX->BDX_VLRPAG := BD6->BD6_VLRPAG
				BDX->BDX_VLRMAN := BD6->BD6_VLRMAN
				BDX->BDX_VLRBPR := BD6->BD6_VLRBPR
				BDX->BDX_VLRAPR := BD6->BD6_VLRAPR
				
				if lBDX_QTDPRO
					BDX->BDX_QTDPRO := BD6->BD6_QTDPRO
				endIf
				
				if lBDX_DATPRO
					BDX->BDX_DATPRO := BD6->BD6_DATPRO
				endIf
				
			endIf
			
			BDX->BDX_ACAO 	:= iIf(BDX->BDX_PERGLO == 100 .and. BDX->BDX_VLRGLO == 0, '2', iIf(BDX->BDX_PERGLO > 0, '1', '' ) )
			BDX->BDX_ACAOTX := iIf(BDX->BDX_PERGTX == 100 .and. BDX->BDX_VLRGTX == 0, '2', iIf(BDX->BDX_PERGTX > 0, '1', '' ) )
	
			if getNewPar("MV_PLSREGL",.f.)
			
				if !empty(BDX->BDX_NIVEL)
					BDX->BDX_VLRAP2 := BDX->BDX_VLRAPR
					BDX->BDX_PERGL2 := BDX->BDX_PERGLO
					BDX->BDX_VLRGL2 := BDX->BDX_VLRGLO
				endIf
				
			endIf
			
		BDX->(msUnLock())
	next
	
	BD6->(restArea(aAreaBD6))
	
endIf

// erro de critica integridade atualiza campo de erro integridade e gravar bdx p relatorio consistencia...
if ! aRetAux[1] .and. len(aRetAux) >= 2 .and. Ascan(aRetAux[2],{ |x| x[1] == __aCdCri032[1]}) > 0 .and. &(cAlias+"->(fieldPos('"+cAlias+"_ERRO'"+"))") > 0

	&(cAlias)->(recLock(cAlias,.f.))
		&(cAlias+"->"+cAlias+"_ERRO") := "1"
	&(cAlias)->(msUnLock())

	aCriBDX := aClone(aRetAux[2])
	
	for nInd := 1 To len(aCriBDX)
	
		cCodGlo := aCriBDX[nInd,1]
		cCodPad := aCriBDX[nInd,6]
		cCodPro := aCriBDX[nInd,7]

		if len(aCriBDX[nInd]) >= 8
			cSequen := aCriBDX[nInd,8]
		else
			cSequen := ""
		endIf

		if len(aCriBDX[nInd]) >= 9
			cDesPro := aCriBDX[nInd,9]
		else
			cDesPro := BR8->(Posicione("BR8",1,xFilial("BR8")+cCodPad+cCodPro,"BR8_DESCRI"))
		endIf

		BDX->(recLock("BDX",.t.))
			BDX->BDX_FILIAL := xFilial("BDX")
			BDX->BDX_IMGSTA := "BR_VERMELHO"
			BDX->BDX_CODOPE := &(cAlias+"->"+cAlias+"_CODOPE")
			BDX->BDX_CODLDP := &(cAlias+"->"+cAlias+"_CODLDP")
			BDX->BDX_CODPEG := &(cAlias+"->"+cAlias+"_CODPEG")
			BDX->BDX_NUMERO := &(cAlias+"->"+cAlias+"_NUMERO")
			BDX->BDX_NIVEL  := "1"
			BDX->BDX_CODPAD := cCodPad
			BDX->BDX_CODPRO := cCodPro
			BDX->BDX_DESPRO := cDesPro
			BDX->BDX_SEQUEN := cSequen
			BDX->BDX_CODGLO := cCodGlo
			BDX->BDX_GLOSIS := cCodGlo
			BDX->BDX_DESGLO := aCriBDX[nInd,2]
			BDX->BDX_INFGLO := aCriBDX[nInd,3]
			BDX->BDX_TIPGLO := "1"
			BDX->BDX_ORIMOV := cOriMov
		BDX->(msUnLock())
	next
	
else

	if &(cAlias+"->(fieldPos('"+cAlias+"_ERRO'"+"))") > 0
	
		&(cAlias)->(recLock(cAlias,.f.))
			&(cAlias+"->"+cAlias+"_ERRO") := "0"
		&(cAlias)->(msUnLock())
		
	endIf
	
endIf

//Verifico se todas as criticas encontradas (aRetAux[2]) estão configuradas
//para que a guia não entre em conferência, isto é, estão presentes no aBDXSeAnGl
if 	!aRetAux[1] .and. len(aRetAux[2]) > 0 .and. !aBDXSeAnGl[1] .and. len(aBDXSeAnGl[2]) > 0

	aRetAux[1] := VLDCRTSEGL(aRetAux,aBDXSeAnGl)
	
endIf

//libera da memoria
aBD6 := aSize(aBD6, 0)
aBD6 := nil

aBD7 := aSize(aBD7, 0)
aBD7 := nil

return({aRetAux,cNivel})

/*/{Protheus.doc} PLSA720GAT
Gatilho do campo BD6_CODPRO
@type function
@author tuliocesar
@since 13.02.03
@version 1.0
/*/
function PLSA720GAT()
local cMacro
local cAlias    := BCL->BCL_ALIAS
local cTipoGuia := BCL->BCL_TIPGUI
local cCodPla   := ""
local cOpeOri   := ""
local aCodTab
local cCodTab:= ""
local cRegExe:= ""
local cSigExe:= ""
local cEstExe:= ""
local cCdPfRe:= ""
local nFor
local nI
local aDadUsr := PLSGETUSR()
local dDatPro := iIf(empty(M->BD6_DATPRO), iIf(BR8->BR8_TPPROC != '6',dDataBase,&("M->"+cAlias+"_DATPRO")), M->BD6_DATPRO)
local cCodPro := M->BD6_CODPRO
local cCodPad := M->BD6_CODPAD
local cCodSeq := M->BD6_SEQUEN
local nQtdPro := M->BD6_QTDPRO
local nPos	  := 0
local nSize	  := 0
local nInd	  := 0
local aRetB43 := {}
local cSequen := M->BD6_SEQUEN
local lHonor  := .f.
local aPartic := {}
local cGraPa  := ""

if len(aDadUsr) >= 11
	cCodPla := aDadUsr[11]
endIf

if len(aDadUsr) >= 45
	cOpeOri := aDadUsr[45]
endIf

M->BD6_QTD1   := 0
M->BD6_PERC1  := 0
M->BD6_QTD2   := 0
M->BD6_PERC2  := 0
M->BD6_QTD3   := 0
M->BD6_PERC3  := 0
M->BD6_QTD4   := 0
M->BD6_PERC4  := 0
M->BD6_QTD5   := 0
M->BD6_PERC5  := 0
M->BD6_QTD6   := 0
M->BD6_PERC6  := 0

//-------------------------------------------------
// Procura a regra cadastrada no procedimento,subgrupo,gupo...
//| Por exemplo:
//| Quando solicitado mais de um exame na mesma guia, sera cobrado:
//| Ressonancia:
//| 	primeiro 100%
//| 	segundo  80 %
//|		terceiro 50 %
//|  Tomografia:
//| 	primeiro 100%
//| 	segundo  70 %
//| 	terceiro 50 %
//| Para se parametrizar deve-se cadastrar no subgrupo da
//|	tomografia (34.01.000-9) a regra:
//|
//| 	BL0_QTD (Quantidade) = 1   (hum)                                     |
//| 	BL0_PERC(Percentual) = 100 (cem)
//| 	BL0_TIPO(Tipo)		 = 1   (debito)
//|
//| 	BL0_QTD (Quantidade) = 2   (dois)
//| 	BL0_PERC(Percentual) = 70  (setenta)
//| 	BL0_TIPO(Tipo)		 = 1   (debito)
//|
//| 	BL0_QTD (Quantidade) = 3   (tres)
//| 	BL0_PERC(Percentual) = 50  (cinquenta)
//| 	BL0_TIPO(Tipo)		 = 1   (debito)
//|
//|	Idem para ressonancia...
//-------------------------------------------------
PlMonQtPer(cCodSeq,cCodPad,cCodPro,M->BD6_QTDPRO,.t.,nil,iIf(!empty (&("M->"+cAlias+"_DATPRO")),&("M->"+cAlias+"_DATPRO"),nil),,,,,BCI->BCI_CODRDA,,,,,)
//-------------------------------------------------
// Monta itens do pacote
//-------------------------------------------------
if ReadVar() == "M->BD6_CODPRO" .and. BR8->BR8_TPPROC == '6'
	if PLSALIASEXI("B43") .and. Type('aColsB43') <> 'U' .and. Type('aHeaderB43') <> 'U' .and. Type('aVetTrabB43') <> 'U'
		PlAliPac(M->BD6_CODPAD,M->BD6_CODPRO,nil,dDatPro,cAlias,aColsB43,aHeaderB43,aVetTrabB43,cSequen)
	endIf
endIf
//-------------------------------------------------
// Monta os subitens da conta...
//-------------------------------------------------
if  ReadVar() == "M->BD6_CODPRO" .and. cTipoGuia $ G_SADT_ODON+"|"+G_SOL_INTER+"|"+G_RES_INTER+"|"+G_HONORARIO+"|"+G_REC_GLOSA
	
	aCodTab := PLSRETTAB(M->BD6_CODPAD,M->BD6_CODPRO,if(empty(&("M->"+cAlias+"_DATPRO")),dDatPro,&("M->"+cAlias+"_DATPRO")),;
						&("M->"+cAlias+"_OPERDA"),&("M->"+cAlias+"_CODRDA"),;
						&("M->"+cAlias+"_CODESP"),"",&("M->"+cAlias+"_CODLOC"),;
						dDatPro,"1",cOpeOri,cCodPla,"1","1",nil,iIf(!empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(cTipoGuia==G_REEMBOLSO))
	
	if aCodTab[1]
		cCodTab := aCodTab[3]
	endIf
	
	if Type("M->"+cAlias+"_REGEXE") <> "U"
		cRegExe:= &("M->"+cAlias+"_REGEXE")
	endIf
	
	if Type("M->"+cAlias+"_SIGEXE") <> "U"
		cSigExe:= &("M->"+cAlias+"_SIGEXE")
	endIf
	
	if Type("M->"+cAlias+"_ESTEXE") <> "U"
		cEstExe:= &("M->"+cAlias+"_ESTEXE")
	endIf
	
	if Type("M->"+cAlias+"_CDPFRE") <> "U"
		cCdPfRe:= &("M->"+cAlias+"_CDPFRE")
	endIf
	
	if Type("M->"+cAlias+"_DATPRO") <> "U"
		dDatPro := &("M->"+cAlias+"_DATPRO")
	endIf
	
	if Type("M->"+cAlias+"_GRAPAR") <> "U"
		cGraPa := &("M->"+cAlias+"_GRAPAR")
		if ! empty(cGraPa)
			aadd(aPartic, {	cGraPa, cCodSeq, M->BD6_CODPAD+M->BD6_CODPRO, 0,cRegExe,cSigExe,cEstExe,0 } )
			lHonor := .t.
		endIf
	endIf
	
	PLS720IBD7("0",0,M->BD6_CODPAD,M->BD6_CODPRO,cCodTab,&("M->"+cAlias+"_OPERDA"),&("M->"+cAlias+"_CODRDA"),;
				cRegExe,cSigExe,cEstExe,;
				cCdPfRe,&("M->"+cAlias+"_CODESP"),&("M->"+cAlias+"_CODLOC+"+"M->"+cAlias+"_LOCAL"),"2",M->BD6_SEQUEN,BCL->BCL_CDORIT,BCL->BCL_TIPGUI,;
				iIf(empty(M->BD6_DATPRO),&("M->"+cAlias+"_DATPRO"),M->BD6_DATPRO),nil,nil,;
				nil,nil,nil,nil,cCodpla,nil,aPartic,nil,lHonor)
							
endIf

return(.t.)

/*/{Protheus.doc} PLSA720PRO
@type function
@author tuliocesar
@since 13.02.03
@version 1.0
/*/
function PLSA720PRO()
local cCodPro
local cCodPad
local cSequen

if cTipoGuia == G_CONSULTA

	cCodPad := M->BD5_CODPAD
	cCodPro := M->BD5_CODPRO
	cSequen := "001"

elseIf cTipoGuia $ G_SADT_ODON+"|"+G_SOL_INTER+"|"+G_RES_INTER+"|"+G_HONORARIO+"|"+G_REC_GLOSA

	cCodPad := oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPAD",oBrwBD6:aHeader)]
	cCodPro := oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPRO",oBrwBD6:aHeader)]
	cSequen := oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_SEQUEN",oBrwBD6:aHeader)]
	
endIf

return(cCodPad+cCodPro+cSequen)

/*/{Protheus.doc} PLS720IBD7
Grava os subitens das guias
@type function
@author tuliocesar
@since 13.02.03
@version 1.0
/*/
function PLS720IBD7(cPacote,nVlrInfA,cCodPad,cCodPro,cCodTab,cCodInt,cCodRDA,cRegExe,cSigExe,cEstExe,;
					cCodPrfExe,cCodEsp,cCodLoc,cTipo,cSequen,cOriMov,cTipoGuia,dDatPro,__aNiveis,aCompo,;
					aUniAti,oBrwComp,lCompara,cUnCompara,cCodpla,aMatCom,aPartic,aTipPart,lHonor,NAO2USADO,;
					NAOUSADO,lB7m,lWeb,lRecursada,lnInfEquip,lXmlOrigS,lAneste)

local aArea      	:= getArea()
local lFoundBD7  	:= .f.
local lNovo      	:= .t.
local lPagarItem 	:= .t.
local lBlocAte		:= .f.
local lCorpoCli  	:= if(empty(cRegExe),.f.,.t.)
local nInd  	 	:= 0
local nPos       	:= 0
local nPos2 	 	:= 0
local nPos3		 	:= 0
local nLinCols	 	:= 0
local nNiveis    	:= 0
local nForUnd	 	:= 0
local nPosPart		:= 0
local nI		 	:= 0
local nK			:= 1
local nJ			:= 1
local nRegBAU    	:= BAU->(recno())
local nOrdBAU    	:= BAU->(indexOrd())
local nRegBR8    	:= BR8->(recno())
local nOrdBR8    	:= BR8->(indexOrd())
local cNoSeApli		:= getNewPar("MV_PLSNAPL","O")
local lCompIHon		:= getNewPar("MV_CNDCOMP", .f.)  //Considera a composição igual Honorários, mesmo sendo SADT
local cCodEspExe 	:= ""
local cSQL		 	:= ""
local cTipoCorpo 	:= ""
local cChave     	:= ""
local cProBD7Ori 	:= ""
local cCodUnd    	:= ""
local cCodPrfSol 	:= ""
local cNomPrfExe 	:= ""
local cUnidPart		:= "COP|COR|UCO|FIL|DOP|CRR|INC|TCR|VDI|VMD|VMT|VTX"
local cNameBZB   	:= retSqlName("BZB")
local cFilialBZB 	:= xFilial("BZB")
local cCodRdaOri 	:= cCodRda
local cLocal 	 	:= if (len(cCodLoc) = 6 ,Subs(cCodLoc,4,3),"")
local aRetEspec	 	:= {}
local aUnidsProp 	:= {}
local aRdas      	:= {}
local aRetUnd    	:= {}
local aPosSeq	 	:= {}
local bRest      	:= { || BAU->(dbSetOrder(nOrdBAU)), BAU->(dbGoto(nRegBAU)) }
local bRest2     	:= { || BR8->(dbSetOrder(nOrdBR8)), BR8->(dbGoto(nRegBR8)) }
local cGrpEmpInt 	:= getNewPar("MV_PLSGEIN","0050")

local lBD6_SEQIMP   := BD6->(fieldPos("BD6_SEQIMP")) > 0
local lBD6_BLOPAG   := BD6->(fieldPos("BD6_BLOPAG")) > 0
local lBD6_TPEVCT   := BD6->(fieldPos("BD6_TPEVCT")) > 0
local lBD6_PRTXPG	:= BD6->(fieldPos("BD6_PRTXPG")) > 0
local lBD6_PEINPT 	:= BD6->(fieldPos("BD6_PEINPT")) > 0

local lBD7_BLOPAG   := BD7->(fieldPos("BD7_BLOPAG")) > 0
local lBD7_SEQIMP   := BD7->(fieldPos("BD7_SEQIMP")) > 0
local lBD7_LOTGUI   := BD7->(fieldPos("BD7_LOTGUI")) > 0
local lBD7_CLAINS   := BD7->(fieldPos("BD7_CLAINS")) > 0
local lBD7_NOMUSR   := BD7->(fieldPos("BD7_NOMUSR")) > 0
local lBD7_ESPSOL   := BD7->(fieldPos("BD7_ESPSOL")) > 0
local lBD7_ESPEXE   := BD7->(fieldPos("BD7_ESPEXE")) > 0
local lBD7_PROBD7   := BD7->(fieldPos("BD7_PROBD7")) > 0
local lBD7_TIPGUI   := BD7->(fieldPos("BD7_TIPGUI")) > 0
local lBD7_UNITDE   := BD7->(fieldPos("BD7_UNITDE")) > 0
local lBD7_CONMFT   := BD7->(fieldPos("BD7_CONMFT")) > 0
local lBD7_CONSFT   := BD7->(fieldPos("BD7_CONSFT")) > 0
local lBD7_REFTDE   := BD7->(fieldPos("BD7_REFTDE")) > 0
local lBD7_PROCCI   := BD7->(fieldPos("BD7_PROCCI")) > 0
local lBD7_CONEMP   := BD7->(fieldPos("BD7_CONEMP")) > 0
local lBD7_SUBCON   := BD7->(fieldPos("BD7_SUBCON")) > 0
local lBD7_VERSUB   := BD7->(fieldPos("BD7_VERSUB")) > 0
local lBD7_VERCON   := BD7->(fieldPos("BD7_VERCON")) > 0
local lBD7_SALDO    := BD7->(fieldPos("BD7_SALDO")) > 0
local lBD7_TPEVCT   := BD7->(fieldPos("BD7_TPEVCT")) > 0
local lBD7_PRTXPG	:= BD7->(fieldPos("BD7_PRTXPG")) > 0
local lBD7_DTDIGI	:= BD7->(fieldPos("BD7_DTDIGI")) > 0

local lBD7_PEINPT 	:= BD7->(fieldPos("BD7_PEINPT")) > 0
local lBD7_VLINPT	:= BD7->(fieldPos("BD7_VLINPT")) > 0
local lBD7_GLINPT 	:= BD7->(fieldPos("BD7_GLINPT")) > 0

local lBQC_CLAINS   := BQC->(fieldPos("BQC_CLAINS")) > 0
local aDadUsr       := PLSGETUSR()
local aUnidades 	:= {"COP","COR","UCO","FIL","DOP","CRR","INC","TCR","VDI","VMD","VMT","VTX","REA"}
local cAliRee		:= ""
local lMudaEstrutura:= .F. 

default cTipo 	   	:= "1" 	//1 - Atualizar na Base
//2 - Atualizar na getdados
//3 - Retornar matriz com aRdas
//4 - Gravar na B47 e retornar o aRdas
default cSequen    	:= ""
default __aNiveis  	:= PLSESPNIV(cCodPad)

default aUniAti    	:= {}
default oBrwComp   	:= nil
default lCompara   	:= .f.
default cUnCompara 	:= ""
default cCodPla    	:= ""
default aMatCom		:= {}
default aPartic		:= {}//participacao que o cara mandou na guia
default aTipPart	:= if(FindFunction('PlRConTPA'),PlRConTPA(),{})
default lHonor		:= .f.
default lRecursada 	:= .f.
default lB7m		:= .f.
default lWeb		:= .f.
default lAneste     := .f.
default aCompo     	:= PLSCOMEVE(cCodTab,cCodPad,cCodPro,cCodInt,dDatPro,cTipoGuia,,,,,,,,aPartic,lAneste)// Caso esse array venha preenchi é devido o  MV_PLCAAUX esta com valor 3 para tratamento de distribuicao de auxiliares nos procedimentos
default lnInfEquip	:= .f.
default lXmlOrigS	:= .f.
default NAOUSADO	:= nil

// Pega o codigo do profissional solicitante
if cTipoGuia == '03,05' .and. Type("M->BE4_CDPFSO") == "C"
	cCodPrfSol := M->BE4_CDPFSO
	cNomPrfExe := M->BE4_NOMEXE
elseIf Type("M->BD5_CDPFSO") == "C"
	cCodPrfSol := M->BD5_CDPFSO
	cNomPrfExe := M->BD5_NOMEXE
endIf

if lB7m
	cAliRee := "B7M"
else
	cAliRee := "B47"
endIf

cCodLoc := Subs(cCodLoc,1,3)
nNiveis := (__aNiveis[1]+1)

//Tratamento para o local, para evitar erro, pois o codloc pode vir com 3 posiões apenas
if empty(cLocal)
	BB8->(dbSetOrder(1))	//BB8_FILIAL + BB8_CODIGO + BB8_CODINT + BB8_CODLOC + BB8_LOCAL
	if BB8->( msSeek(xFilial("BB8")+cCodRda+cCodInt+cCodLoc) )
		cLocal := BB8->BB8_LOCAL
	endIf
endIf

//Se for informa o corpo clinico trato o desmenbrado...
if lCorpoCli
	
	BC1->(dbSetOrder(1))//BC1_FILIAL, BC1_CODIGO, BC1_CODLOC, BC1_CODESP, BC1_CODPRF
	if ! BC1->(msSeek(xFilial("BC1")+cCodRDA+cCodLoc+cCodEsp+cCodPrfExe)).or. (BC1->(fieldPos('BC1_CONSDV')) > 0 .and. BC1->BC1_CONSDV<>'1'.and. IsInCallStack("PLSA973"))
		lCorpoCli := .f.
	else
		if BC1->(fieldPos("BC1_DATBLO")) > 0
			if empty(BC1->BC1_DATBLO) .Or. BC1->BC1_DATBLO > dDatPro
				cTipoCorpo := BC1->BC1_TIPLAN
			endIf
		else
			cTipoCorpo := BC1->BC1_TIPLAN
		endIf
		
		BZB->(dbSetOrder(1))
		if BZB->(msSeek(xFilial("BZB")+cCodRDA+cCodInt+cCodLoc))
			
			//Checa na RDA X Especialidade X local Atendimento X Procedimento
			for nInd := 1 To nNiveis
				
				cSQL := "SELECT BZB_CODUNI, BZB_STATUS FROM "+cNameBZB+" WHERE "
				cSQL += "BZB_FILIAL = '"+cFilialBZB+"' AND "
				cSQL += "BZB_CODIGO = '"+cCodRDA+"' AND "
				cSQL += "BZB_CODINT = '"+cCodInt+"' AND "
				cSQL += "BZB_CODLOC = '"+cCodLoc+"' AND "
				cSQL += "BZB_CODESP = '"+cCodEsp+"' AND "
				cSQL += "BZB_CODTAB = '"+cCodTab+"' AND "
				
				if nInd == 1
					cSQL += "BZB_CODOPC = '"+allTrim(cCodPro)+"' AND "
				else
					cSQL += "BZB_CDNV0"+strZero(nInd-1,1)+" = '"+Subs(cCodPro,__aNiveis[2,(nInd-1),1],__aNiveis[2,(nInd-1),2])+"' AND "
					cSQL += "BZB_NIVEL = '"+__aNiveis[2,(nInd-1),3]+"' AND "
				endIf
				
				cSQL +=  cNameBZB+".D_E_L_E_T_ = ''"
				
				PLSQuery(cSQL,"PLS720IBD7")
				
				while ! PLS720IBD7->(eof())
					aadd(aUnidsProp,{PLS720IBD7->BZB_CODUNI,PLS720IBD7->BZB_STATUS})
					PLS720IBD7->(dbSkip())
				endDo
				
				PLS720IBD7->(DbCloseArea())
				restArea(aArea)
			next
		endIf
		
		//Checa agora na RDA X local de Atendimento
		BZA->(dbSetOrder(1))
		if BZA->(msSeek(xFilial("BZA")+cCodRDA+cCodInt+cCodLoc))
		
			while ! BZA->(eof()) .and. BZA->(BZA_FILIAL+BZA_CODIGO+BZA_CODINT+BZA_CODLOC) == xFilial("BZA")+cCodRDA+cCodInt+cCodLoc
				
				nPos := Ascan(aUnidsProp,{|x| x[1] == BZA->BZA_CODUNI })
				
				if nPos > 0
					if BZA->BZA_STATUS == "1" .and. aUnidsProp[nPos,2] == "0"
						aUnidsProp[nPos,2] := "0"
					endIf
				else
					aadd(aUnidsProp,{BZA->BZA_CODUNI,BZA->BZA_STATUS})
				endIf
				
				BZA->(dbSkip())
			endDo
			
		endIf
	endIf
endIf

if cTipo == "1"

	lPagarItem := PLSPRRDAP(BD6->BD6_CODRDA,BD6->BD6_OPERDA,BD6->BD6_CODLOC,BD6->BD6_CODESP,BD6->BD6_CODPLA,BD6->BD6_CODPAD,BD6->BD6_CODPRO)
	
elseIf cTipo == "2"
	
	//	Inserido Tipo 10 para Guias de Recurso de Glosa
	if cTipoGuia $ "01,02,06,10" 
	
		lPagarItem := PLSPRRDAP(BCI->BCI_CODRDA,BCI->BCI_CODOPE,M->BD5_CODLOC,M->BD5_CODESP,;
								iIf(cPaisLoc=="BRA",BA3->BA3_CODPLA,iIf(!empty(cCodPLa),cCodPLa,BD6->BD6_CODPLA)),;
								BD6->BD6_CODPAD,BD6->BD6_CODPRO)
	else
	
		lPagarItem := PLSPRRDAP(BCI->BCI_CODRDA,BCI->BCI_CODOPE,M->BE4_CODLOC,M->BE4_CODESP,;
								iIf(cPaisLoc=="BRA",BA3->BA3_CODPLA,iIf(!empty(cCodPLa),cCodPLa,BD6->BD6_CODPLA)),;
								BD6->BD6_CODPAD,BD6->BD6_CODPRO)
	endIf
	
else
	lPagarItem := .t.
endIf

cDesEspBD7 := BAQ->(Posicione("BAQ",1,xFilial("BAQ")+BD6->(BD6_OPERDA+BD6_CODESP),"BAQ_DESCRI"))

BR8->(dbSetOrder(1))
BR8->(msSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO)))

//Manipula array de composicoes de acordo com as composicoes selecionadas no protocolo de reembolso (caso tenha sido alterado).
if !empty(M->BOW_PROTOC) .and. !lB7m
	CompProtoc(@aCompo,M->BOW_PROTOC,cCodPad,cCodPro)
endIf

//Preciso verificar se foi informada alguma equipeSadt para o procedimento.
//Se não foi, ajusto o aPartic para pagar todas as unidades do procedimento para o executante da guia
if lnInfEquip .and. len(aPartic) > 0
	
	for nInd := 2 to len(aCompo)
		aadd(aPartic,aPartic[1])
	next nInd
	
endIf

BD7->(dbSetOrder(1))//BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODUNM+BD7_NLANC

//Composicao do procedimento
for nInd := 1 To len(aCompo)

	//Se nao tiver no array nao gravar participacao
	nPosPart := 0
	nJ		 := 0
	
	//la embaixo quando é honorario o sistema exclui o apartic
	//A mesma regra foi aplicada parea os casos de SADT que quiserem considerar igual honorário. aCompo foi adiconado para controle, pois procedimentos que não envolvem pessoal
	//não são colocados na GHI e o sistema precisa gravar a participação que consta no procedimento, conforme SADT normal.
	if ( lHonor .and. aCompo[nInd][1] $ cUnidPart ) .or. ( lHonor .and. len(aPartic) == 0 ) .or. ( lCompIHon .and. len(aPartic) == 0 .and. cTipoGuia == "02" .and. len(aCompo) > 1 .and. lXmlOrigS )
		loop
	endIf
	
	//Bloco de codigo utilizado na importacao xml
	if len(aPartic) > 0  .and. len( aCompo[nInd] ) >= 16
		
		//Estabelece o inicio do aScan para percorrer em todas as posicoes do aPartic
		nStart 		:= 1
		nPosPart 	:= 0
		
		//Verifica se o Procedimento esta no aPartic e inicia a estrutura de repeticao
		while (nPosProc := aScan(aPartic,{|x| (allTrim(x[3]) == allTrim(cCodPad+cCodPro))},nStart)) > 0
			
			//Incrementa a variavel de controle para o proximo item valido no aPartic caso a condicao nao seja atendida
			nStart++
			
			if !empty(aCompo[nInd,16])
			
				if strZero(val(allTrim(aPartic[nPosProc][1])),2) == strZero(val(allTrim(aCompo[nInd,16])),2)
				
					if len(aPartic[nPosProc]) >= 13 .and. len(aPartic[nPosProc][13]) >= 0

						if aScan(aPartic[nPosProc][13],{|x| allTrim(x) == allTrim(aCompo[nInd,1])}) > 0
							nPosPart := nPosProc
							exit
						endIf
						
					else
						nPosPart := nPosProc
						exit
					endIf
					
				endIf
				
			else
			
				//Para honorário não se cobra participaçõs que não são as realizados por ser humano
				if allTrim(aPartic[nPosProc][1]) == cNoSeApli .and. !lHonor 
				
					nPosPart := nPosProc
					exit
					
				elseIf len(aPartic[nPosProc]) >= 13 .and. len(aPartic[nPosProc][13]) >= 0

					if valType(aPartic[nPosProc][13]) == "C" .and. aScan(aPartic[nPosProc][13],{|x| allTrim(x) == allTrim(aCompo[nInd,1])}) > 0
						nPosPart := nPosProc
						exit
					endIf
					
				else
				
					if lHonor

						//Vejo se na BKC da unidade de saúde tem a participação 
						BKC->(dbSetOrder(1)) //BKC_FILIAL+BKC_CODIGO+BKC_CODOPE+BKC_CODPAR
						If BKC->(msSeek( xFilial("BKC") + allTrim(aCompo[nInd,1]) + cCodInt + allTrim(aPartic[nPosProc][1])) )
							nPosPart := nPosProc
						endIf
						
					else
						nPosPart := nPosProc
					endIf
					
					exit
				endIf
				
			endIf
		endDo
		
		if nPosPart == 0
			loop
		endIf
		
	endIf
	
	//Verifica se alguma unidade (composicao do procedimento) foi negado no atendimento
	//Tratamento no atendimento (liberacao, sadt, odonto e internacao)
	lBlocAte := .f.
	
	if len(aMatCom) > 0
	
		if ( nPos := Ascan(aMatCom,{|x| x[1] == cSequen+cCodPad+cCodPro } ) ) > 0
			
			if ( nPos2 := Ascan(aMatCom[nPos,2],{|x| x[2] == aCompo[nInd,1]}) ) > 0 .and. aMatCom[nPos,2,nPos2,len(aMatCom[nPos,2,nPos2]) ]
				
				//a composicao nao foi autorizada agora vou chegar se a critica esta ativa
				//se tiver bloqueio o sub-item se nao nao inclui no bd7
				if PLSPOSGLO(PLSINTPAD(),__aCdCri178[1],__aCdCri178[2]) .and. PLSCHKCRI( {'BAU',cCodRDA,__aCdCri178[1]} )
					lBlocAte := .t.
				else
					Loop
				endIf
				
			endIf
			
		endIf
	endIf
	
	if cTipo == "1"

		cChave := 	xFilial("BD7") + BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+cOriMov+BD6_SEQUEN)+;
					aCompo[nInd,1] + iIf(allTrim(aCompo[nInd,1]) $ getNewPar("MV_PLSCAUX","AUX"),;
					strZero(aCompo[nInd,3],2),"")
		
		lFoundBD7 := BD7->(msSeek(cChave))
		
		if ! lFoundBD7
			
			aRetUnd := PLSA720UND(aCompo[nInd,1])
			
			for nForUnd := 1 To len(aRetUnd)
				
				cCodUnd := 	aRetUnd[nForUnd]
				cChave 	:= 	xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+cOriMov+BD6_SEQUEN)+;
							cCodUnd+if(allTrim(cCodUnd) $ getNewPar("MV_PLSCAUX","AUX"),;
							strZero(aCompo[nInd,3],2),"")
				
				lFoundBD7 := BD7->(msSeek(cChave))
				
				if lFoundBD7
					Exit
				endIf
				
			next
			
		endIf
		
		//se o bd7, não esta ativo (esta deletado) nem continuo a funcao
		if 	!lFoundBD7 .and. ( (len(aUniAti) > 0 .and. aScan(aUniAti,{|x| allTrim(x[1]+x[2]+x[3]) == allTrim(BD6->BD6_SEQUEN+aCompo[nInd,1]+if(allTrim(aCompo[nInd,1]) $ getNewPar("MV_PLSCAUX","AUX"),strZero(aCompo[nInd,3],2),"")) }) == 0) .or. (lCompara .and. !allTrim(aCompo[nInd,1]) $ cUnCompara) )
			loop
		endIf
		
		// Verificar novamente pois na importação não esta considerando a unidade de medida da Composição depois da conversão das unidades
		if lFoundBD7 .and. !empty(aCompo[nInd,1])
			
			cChave := 	xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+cOriMov+BD6_SEQUEN)+;
						aCompo[nInd,1] + if(allTrim(aCompo[nInd,1]) $ getNewPar("MV_PLSCAUX","AUX"),;
						strZero(aCompo[nInd,3],2),"")
			
			lFoundBD7 := BD7->(msSeek(cChave))
			
		endIf
		
		
		if !lFoundBD7
			lNovo := .t.
		endIf
		
		//na troca de evento o BD7 deve ser todo atualizado e incluir os novos
		BD7->(recLock("BD7",(!lFoundBD7)))
		
		BD7->BD7_FILIAL := xFilial("BD7")
		BD7->BD7_CODOPE := BD6->BD6_CODOPE
		BD7->BD7_CODLDP := BD6->BD6_CODLDP
		BD7->BD7_CODPEG := BD6->BD6_CODPEG
		BD7->BD7_NUMERO := BD6->BD6_NUMERO
		BD7->BD7_SEQUEN := BD6->BD6_SEQUEN
		BD7->BD7_CODUNM := aCompo[nInd,1]
		BD7->BD7_CODPRO := BD6->BD6_CODPRO
		BD7->BD7_CODPAD := BD6->BD6_CODPAD
		BD7->BD7_LIBERA := BD6->BD6_LIBERA
		BD7->BD7_CC     := BD6->BD6_CC
		BD7->BD7_NUMIMP := BD6->BD6_NUMIMP
		BD7->BD7_NLANC  := if(allTrim(aCompo[nInd,1]) $ getNewPar("MV_PLSCAUX","AUX"),strZero(aCompo[nInd,3],2),"")
		BD7->BD7_ORIMOV := cOriMov
		BD7->BD7_FASE   := BD6->BD6_FASE
		BD7->BD7_SITUAC := BD6->BD6_SITUAC
		BD7->BD7_MODCOB := BA3->BA3_MODPAG
		BD7->BD7_TIPUSR := BD6->BD6_TIPUSR
		
		if aCompo[nInd,10] == "1" .and. aCompo[nInd,18]
			BD7->BD7_PERHES := BD6->BD6_PERHES
		else
			BD7->BD7_PERHES := 0
		endIf
		
		if len(aCompo[nInd]) > 15
			BD7->BD7_CODTPA := aCompo[nInd,16]
		endIf
		
		if lBD7_LOTGUI
			BD7->BD7_LOTGUI := BD6->BD6_LOTGUI
		endIf
		
		//Considera o BD6 posicionado!!!
		if lBD7_CLAINS .and. lBQC_CLAINS .and. FindFunction("PLSCLAINS")
			BD7->BD7_CLAINS := PLSCLAINS()
		endIf
		
		if lBD7_NOMUSR
			BD7->BD7_NOMUSR := BD6->BD6_NOMUSR
		endIf
		
		BD7->BD7_INTERC := BD6->BD6_INTERC
		
		if lBD7_SEQIMP .and. lBD6_SEQIMP
			BD7->BD7_SEQIMP := BD6->BD6_SEQIMP
		endIf
		
		if lBD7_ESPSOL
			BD7->BD7_ESPSOL := BD6->BD6_ESPSOL
		endIf
		
		if lBD7_ESPEXE
			BD7->BD7_ESPEXE := BD6->BD6_ESPEXE
		endIf
		
		if lBD7_PROBD7
		
			if empty(BD7->BD7_PROBD7)
				cProBD7Ori      := "0"
				BD7->BD7_PROBD7 := "1"
			else
				cProBD7Ori := BD7->BD7_PROBD7
			endIf
			
		endIf
		
		//tipo de servico
		if lBD7_TPEVCT .and. lBD6_TPEVCT
			BD7->BD7_TPEVCT := BD6->BD6_TPEVCT
		endIf
		
		if lBD7_DTDIGI
			BD7->BD7_DTDIGI := BD6->BD6_DTDIGI
		endIf
		
		//taxa de pagamento
		if lBD7_PRTXPG .and. lBD6_PRTXPG
			BD7->BD7_PRTXPG := BD6->BD6_PRTXPG
		endIf

		//taxa de pagamento
		if lBD7_PEINPT .and. lBD6_PEINPT
			BD7->BD7_PEINPT := BD6->BD6_PEINPT
		endIf
		
		//valor apresentado
		BD7->BD7_VLRAPR := 0
		
		//valor apresentado tx
		BD7->BD7_VTXPAP := 0
		
		//valor inss patronal
		if lBD7_VLINPT
			BD7->BD7_VLINPT := 0
		endIf	
		
		//valor glosa inss patronal
		if lBD7_GLINPT
			BD7->BD7_GLINPT := 0 
		endIf
		
		//campos abaixo foram criados de uma unica vez
		if lBD7_TIPGUI
			BD7->BD7_TIPGUI := BD6->BD6_TIPGUI
			BD7->BD7_CID    := BD6->BD6_CID
			BD7->BD7_OPEUSR := BD6->BD6_OPEUSR
			BD7->BD7_CODESP := BD6->BD6_CODESP
			BD7->BD7_DESESP := cDesEspBD7
			BD7->BD7_TIPREG := BD6->BD6_TIPREG
			BD7->BD7_MATRIC := BD6->BD6_MATRIC
			BD7->BD7_CODEMP := BD6->BD6_CODEMP
		endIf
		
		if lBD7_BLOPAG .and. lBD6_BLOPAG
			
			BD7->BD7_BLOPAG := if(!lPagarItem .or. aCompo[nInd,13] == "1", "1", iIf(BD6->BD6_BLOPAG <> "1","0",BD6->BD6_BLOPAG))
			
			if BD7->BD7_BLOPAG == "1"
				BD7->BD7_MOTBLO := BD6->BD6_MOTBPG
				BD7->BD7_DESBLO := BD6->BD6_DESBPG
			endIf
			
		elseIf lBD7_BLOPAG
			
			BD7->BD7_BLOPAG := if(!lPagarItem .or. aCompo[nInd,13] == "1", "1","0")
			
			if BD7->BD7_BLOPAG == "1"
				BD7->BD7_MOTBLO := BD6->BD6_MOTBPG
				BD7->BD7_DESBLO := BD6->BD6_DESBPG
			endIf
			
		endIf
		
		//Bloqueio da composicao do procedimento pelo atendimento
		if lBD7_BLOPAG
			
			if lBlocAte
				PLSPOSGLO(PLSINTPAD(),__aCdCri179[1],__aCdCri179[2])
				BD7->BD7_BLOPAG := "1"
				BD7->BD7_MOTBLO := __aCdCri179[1]
				BD7->BD7_DESBLO := PLSBCTDESC()
			endIf
			
		endIf
		
		if lBD7_UNITDE .and. lBD7_REFTDE
			BD7->BD7_UNITDE := aCompo[nInd,7]
			BD7->BD7_REFTDE := aCompo[nInd,3]
		endIf
		
		if lBD7_CONMFT
			BD7->BD7_CONMFT := BR8->BR8_CONMFT
			eval(bRest2)
		endIf
		
		if lBD7_PROCCI
			BD7->BD7_PROCCI := if(BR8->BR8_TIPEVE$"2,3","1","0")
			eval(bRest2)
		endIf
		
		if lBD7_CONEMP
			BD7->BD7_CONEMP := BD6->BD6_CONEMP
		endIf
		
		if lBD7_SUBCON
			BD7->BD7_SUBCON := BD6->BD6_SUBCON
		endIf
		
		if lBD7_VERSUB
			BD7->BD7_VERSUB := BD6->BD6_VERSUB
		endIf
		
		if lBD7_VERCON
			BD7->BD7_VERCON := BD6->BD6_VERCON
		endIf
		
	elseIf cTipo == "2"
		
		nPos     := oBrwBD7:PLRETPOS("BD7_CODUNM")
		nPos2    := oBrwBD7:PLRETPOS("BD7_SEQUEN")
		nPos3    := oBrwBD7:PLRETPOS("BD7_NLANC")
		
		nLinCols := Ascan(oBrwBD7:aCols,{ |x| allTrim(x[nPos]) == "" } )
		
		if nLinCols == 0
			
			nLinCols := Ascan(oBrwBD7:aCols,{ |x| allTrim(x[nPos]) == aCompo[nInd,1] .and. x[nPos2] == M->BD6_SEQUEN })
			
			if nLinCols > 0
				
				if allTrim(oBrwBD7:fieldGet("BD7_CODUNM",nLinCols)) $ getNewPar("MV_PLSCAUX","AUX")
					nLinCols := Ascan(oBrwBD7:aCols,{ |x| allTrim(x[nPos]) == aCompo[nInd,1] .and. x[nPos2] == M->BD6_SEQUEN .and. allTrim(x[nPos3]) == strZero(aCompo[nInd,3],2) })
				endIf
				
			endIf
			
		endIf
		
		if nLinCols == 0
			oBrwBD7:addBlank()
			oBrwBD7:setPos(len(oBrwBD7:aCols))
		else
			oBrwBD7:setPos(nLinCols)
		endIf
		
		oBrwBD7:fieldPut("BD7_SEQUEN",cSequen)
		
		aadd(aPosSeq,oBrwBD7:Linha())
		
		if lBD7_UNITDE .and. lBD7_REFTDE
			oBrwBD7:fieldPut("BD7_UNITDE",aCompo[nInd,7])
			oBrwBD7:fieldPut("BD7_REFTDE",aCompo[nInd,3])
		endIf
		
		oBrwBD7:fieldPut("BD7_CODUNM",aCompo[nInd,1])
		
		if oBrwBD7:fieldPos("BD7_CODTPA") > 0 .and. len(aCompo[nInd]) > 15
			oBrwBD7:fieldPut("BD7_CODTPA",aCompo[nInd,16])
		endIf
		
		oBrwBD7:fieldPut("BD7_NLANC",if(allTrim(aCompo[nInd,1])$getNewPar("MV_PLSCAUX","AUX"),strZero(aCompo[nInd,3],2),""))
		oBrwBD7:fieldPut("BD7_CODPAD",M->BD6_CODPAD)
		oBrwBD7:fieldPut("BD7_CODPRO",M->BD6_CODPRO)

		oBrwBD7:fieldPut("BD7_BLOPAG",if(!lPagarItem .or. aCompo[nInd,13] == "1","1","0"))
		
		if oBrwBD7:fieldPos("BD7_PROBD7") > 0
			
			if empty(oBrwBD7:fieldGet("BD7_PROBD7"))
				cProBD7Ori := "0"
				oBrwBD7:fieldPut("BD7_PROBD7","1")
			else
				cProBD7Ori := oBrwBD7:fieldGet("BD7_PROBD7")
			endIf
			
		endIf
		
		if oBrwBD7:fieldPos("BD7_NOMUSR") > 0
			
			if len(aDadUsr) >= 6 .and. aDadUsr[1]
				oBrwBD7:fieldPut("BD7_NOMUSR",aDadUsr[6])
			//se ele entrar neste else aqui ocorrera de ele poder gravar o nome do usuario diferente entre BD5 e BE4 x BD7
			else
				oBrwBD7:fieldPut("BD7_NOMUSR",BD6->BD6_NOMUSR)
			endIf
			
		endIf
		
		if oBrwBD7:fieldPos("BD7_INTERC") > 0
			
			if len(aDadUsr) >= 38 .and. aDadUsr[1]
				oBrwBD7:fieldPut("BD7_INTERC",if(substr(aDadUsr[38],1,4)==cGrpEmpInt,"1","0"))
			//se ele entrar neste else aqui ocorrera de ele poder gravar o interc diferente entre BD5 e BE4 x BD7	
			else
				oBrwBD7:fieldPut("BD7_INTERC",if(BA3->BA3_CODEMP==cGrpEmpInt,"1","0"))
			endIf
			
		endIf
		
		if oBrwBD7:fieldPos("BD7_TIPUSR") > 0
			oBrwBD7:fieldPut("BD7_TIPUSR",if(BG9->BG9_TIPO=="1",BA3->BA3_TIPOUS,if(BQC->BQC_ENTFIL=="1","3",BA3->BA3_TIPOUS)))
		endIf
		
		if oBrwBD7:fieldPos("BD7_MODCOB") > 0
			
			if len(aDadUsr) >= 48 .and. aDadUsr[1]
				oBrwBD7:fieldPut("BD7_MODCOB",aDadUsr[48])
			
			//se ele entrar neste else aqui ocorrera de ele poder gravar a modalidade de pagemtno do usuario diferente entre BD5 e BE4 x BD7
			else
				oBrwBD7:fieldPut("BD7_MODCOB",BA3->BA3_MODPAG)
			endIf
		endIf
		
		if oBrwBD7:fieldPos("BD7_CODPLA") > 0
			if len(aDadUsr) >= 11 .and. aDadUsr[1]
				oBrwBD7:fieldPut("BD7_CODPLA",aDadUsr[11])
			//se ele entrar neste else aqui ocorrera de ele poder gravar o plano do usuario diferente entre BD5 e BE4 x BD7
			else
				oBrwBD7:fieldPut("BD7_CODPLA",BD6->BD6_CODPLA)
			endIf
			
		endIf
		
		if oBrwBD7:fieldPos("BD7_PROCCI") > 0
			oBrwBD7:fieldPut("BD7_PROCCI",if(BR8->BR8_TIPEVE$"2,3","1","0"))
			eval(bRest2)
		endIf
		
		//tipo de servico
		if  oBrwBD7:fieldPos("BD7_TPEVCT") > 0 .and. lBD6_TPEVCT
			oBrwBD7:fieldPut("BD7_TPEVCT",BD6->BD6_TPEVCT)
		endIf

		if oBrwBD7:fieldPos("BD7_DTDIGI") > 0 .and. lBD7_DTDIGI
			oBrwBD7:fieldPut("BD7_DTDIGI",BD6->BD6_DTDIGI)
		endIf

		//taxa de pagamento
		if oBrwBD7:fieldPos("BD7_PRTXPG") > 0 .and. lBD7_PRTXPG
			oBrwBD7:fieldPut("BD7_PRTXPG",BD6->BD6_PRTXPG)
		endIf

		//inss patronal
		if oBrwBD7:fieldPos("BD7_PEINPT") > 0 .and. lBD7_PEINPT .and. lBD6_PEINPT
			oBrwBD7:fieldPut("BD7_PEINPT",BD6->BD6_PEINPT)
		endIf
		
		//valor apresentado
		if oBrwBD7:fieldPos("BD7_VLRAPR") > 0
			oBrwBD7:fieldPut("BD7_VLRAPR",0)
		endIf
		
		//valor apresentado tx
		if oBrwBD7:fieldPos("BD7_VTXPAP") > 0
			oBrwBD7:fieldPut("BD7_VTXPAP",0)
		endIf
		
		//valor inss patronal
		if oBrwBD7:fieldPos("BD7_VLINPT") > 0 .and. lBD7_VLINPT
			oBrwBD7:fieldPut("BD7_VLINPT",0)
		endIf

		if oBrwBD7:fieldPos("BD7_GLINPT") > 0 .and. lBD7_GLINPT
			oBrwBD7:fieldPut("BD7_GLINPT",0)
		endIf

	elseIf cTipo == "3"
		
		BAU->(dbSetOrder(1))
		BAU->(msSeek(xFilial("BAU")+cCodRda))
		aadd(aRdas,{aCompo[nInd,1],cCodRDA,cCodLoc,cCodEsp,0,BAU->BAU_TIPPRE,0,0,if(allTrim(aCompo[nInd,1]) $ getNewPar("MV_PLSCAUX","AUX"),strZero(aCompo[nInd,3],2),"")})
		eval(bRest)
		
	elseIf cTipo == "4"
	
		BAU->(dbSetOrder(1))
		BAU->(msSeek(xFilial("BAU")+cCodRda))
		aadd(aRdas,{aCompo[nInd,1],cCodRDA,cCodLoc,cCodEsp,0,BAU->BAU_TIPPRE,0,0,if(allTrim(aCompo[nInd,1]) $ getNewPar("MV_PLSCAUX","AUX"),strZero(aCompo[nInd,3],2),"")})
		eval(bRest)
		
		if !lWeb .and. valType(oBrwComp) <> "U"
			nPos     := oBrwComp:PLRETPOS(cAliRee+"_CODUNM")
			nPos2    := oBrwComp:PLRETPOS(cAliRee+"_SEQUEN")
			nPos3    := oBrwComp:PLRETPOS(cAliRee+"_NLANC")
			
			nLinCols := Ascan(oBrwComp:aCols,{ |x| allTrim(x[nPos]) == "" .and. !x[len(x)] } )
			if nLinCols == 0
				nLinCols := Ascan(oBrwComp:aCols,{ |x| allTrim(x[nPos]) == aCompo[nInd,1] .and. x[nPos2] == cSequen .and. !x[len(x)] })
				
				if nLinCols > 0
					if oBrwComp:fieldGet(cAliRee+"_CODUNM",nLinCols) $ getNewPar("MV_PLSCAUX","AUX")
						nLinCols := Ascan(oBrwComp:aCols,{ |x| allTrim(x[nPos]) == aCompo[nInd,1] .and. x[nPos2] == cSequen .and. allTrim(x[nPos3]) == strZero(aCompo[nInd,3],2) .and. !x[len(x)]  })
					endIf
				endIf
			endIf
			
			if nLinCols == 0
				oBrwComp:addBlank()
				oBrwComp:setPos(len(oBrwComp:aCols))
			else
				oBrwComp:setPos(nLinCols)
			endIf
			
			oBrwComp:fieldPut(cAliRee+"_SEQUEN",cSequen)
			
			aadd(aPosSeq,oBrwComp:Linha())
			
			oBrwComp:fieldPut(cAliRee+"_UNITDE",aCompo[nInd,7])
			oBrwComp:fieldPut(cAliRee+"_REFTDE",aCompo[nInd,3])
			oBrwComp:fieldPut(cAliRee+"_CODUNM",aCompo[nInd,1])
			oBrwComp:fieldPut(cAliRee+"_NLANC",if(aCompo[nInd,1] $ getNewPar("MV_PLSCAUX","AUX"),strZero(aCompo[nInd,3],2),""))
			oBrwComp:fieldPut(cAliRee+"_CODPAD",cCodPad)
			oBrwComp:fieldPut(cAliRee+"_CODPRO",cCodPro)
			
			BR8->(dbSetOrder(1))
			BR8->(msSeek(xFilial("BR8")+cCodPad+cCodPro))
			
			oBrwComp:fieldPut(cAliRee+"_PROCCI",if(BR8->BR8_TIPEVE$"2,3","1","0"))
			
			eval(bRest2)
		endIf
	endIf
	
	if cTipo == "1"
		
		BD7->BD7_FASE   := BD6->BD6_FASE
		BD7->BD7_SITUAC := BD6->BD6_SITUAC
		BD7->BD7_TPGRV  := BD6->BD6_TPGRV
		BD7->BD7_CODPLA := BD6->BD6_CODPLA
		BD7->BD7_ANOPAG := BD6->BD6_ANOPAG
		BD7->BD7_MESPAG := BD6->BD6_MESPAG
		BD7->BD7_DATPRO := BD6->BD6_DATPRO
		BD7->BD7_INTERC := BD6->BD6_INTERC
		BD7->BD7_MODCOB := BA3->BA3_MODPAG
		
		if aCompo[nInd,10] == "1" .and. aCompo[nInd,18]
			BD7->BD7_PERHES := BD6->BD6_PERHES
		else
			BD7->BD7_PERHES := 0
		endIf
		
		if lBD7_CONMFT
			BR8->(dbSetOrder(1))
			BR8->(msSeek(xFilial("BR8")+BD7->(BD7_CODPAD+BD7_CODPRO)))
			
			BD7->BD7_CONMFT := BR8->BR8_CONMFT
			eval(bRest2)
		endIf
		
		if lBD7_ESPSOL .and. empty(BD7->BD7_ESPSOL)
			BD7->BD7_ESPSOL := BD6->BD6_ESPSOL
		endIf
		
		if lBD7_ESPEXE .and. empty(BD7->BD7_ESPEXE)
			BD7->BD7_ESPEXE := BD6->BD6_ESPEXE
		endIf
		
		//Grava flag de provisão caso tenha sido provisionado
		if lRecursada .and. cTipoGuia == "10"
			PLSFLAGBVO()
		endIf
	endIf
	
	if lCorpoCli
		
		nPos := Ascan(aUnidsProp,{|x| allTrim(x[1]) == allTrim(aCompo[nInd,1])})
		
		if nPos > 0 .and. aUnidsProp[nPos,2] == "1"
			
			if BAU->(BAU_FILIAL+BAU_CODIGO) <> xFilial("BAU")+cCodRDA
				BAU->(dbSetOrder(1))
				BAU->(msSeek(xFilial("BAU")+cCodRDA))
			endIf
			
			if cTipo == "1"
				
				BD7->BD7_CODRDA := cCodRDA
				BD7->BD7_LOCATE := iIf(empty(cCodLoc) .or. empty(cLocal),BD6->BD6_CODLOC + BD6->BD6_LOCAL, cCodLoc + cLocal )
				BD7->BD7_CODLOC := iIf(empty(cCodLoc), BD6->BD6_CODLOC, cCodLoc)
				BD7->BD7_LOCAL  := iIf(empty(cLocal),BD6->BD6_LOCAL, cLocal)
				BD7->BD7_DATPRO := dDatPro
				BD7->BD7_DESLOC := BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC"))
				
			elseIf cTipo == "2"
				
				if empty(oBrwBD7:fieldGet("BD7_CODRDA"))
					
					oBrwBD7:fieldPut("BD7_CODRDA",cCodRda)
					
					if oBrwBD7:fieldPos("BD7_LOCATE") > 0
						oBrwBD7:fieldPut("BD7_LOCATE",iIf(empty(cCodLoc) .or. empty(cLocal),BD6->BD6_CODLOC + BD6->BD6_LOCAL, cCodLoc + cLocal))
					endIf
					
					if oBrwBD7:fieldPos("BD7_CODLOC") > 0
						oBrwBD7:fieldPut("BD7_CODLOC",iIf(empty(cCodLoc), BD6->BD6_CODLOC, cCodLoc) )
					endIf
					
					if oBrwBD7:fieldPos("BD7_LOCAL") > 0
						oBrwBD7:fieldPut("BD7_LOCAL",iIf(empty(cLocal),BD6->BD6_LOCAL, cLocal) )
					endIf
					
					if oBrwBD7:fieldPos("BD7_DATPRO") > 0
						oBrwBD7:fieldPut("BD7_DATPRO",dDatPro)
					endIf
					
					if oBrwBD7:fieldPos("BD7_DESLOC") > 0
						oBrwBD7:fieldPut("BD7_DESLOC",BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC")))
					endIf
					
				endIf
				
			elseIf cTipo == "3"
				aRdas[nInd,2] := cCodRda
				aRdas[nInd,6] := BAU->BAU_TIPPRE
			elseIf cTipo == "4"
				aRdas[nInd,2] := cCodRda
				aRdas[nInd,6] := BAU->BAU_TIPPRE
			endIf
			
		elseIf nPos > 0 .and. aUnidsProp[nPos,2] == "0"
			
			//Profissisonal de saude
			if cTipoCorpo == "1" 
			
				BAU->(dbSetOrder(5))
				BAU->(msSeek(xFilial("BAU")+cCodPrfExe))
				
				if cTipo == "1"
					
					BD7->BD7_CODRDA := BAU->BAU_CODIGO
					BD7->BD7_LOCATE := iIf(empty(cCodLoc) .or. empty(cLocal),BD6->BD6_CODLOC + BD6->BD6_LOCAL, cCodLoc + cLocal )
					BD7->BD7_CODLOC := iIf(empty(cCodLoc), BD6->BD6_CODLOC, cCodLoc)
					BD7->BD7_LOCAL  := iIf(empty(cLocal),BD6->BD6_LOCAL, cLocal)
					BD7->BD7_DATPRO := dDatPro
					BD7->BD7_DESLOC := BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC"))
					
				elseIf cTipo == "2"
					
					if empty(oBrwBD7:fieldGet("BD7_CODRDA"))
						
						oBrwBD7:fieldPut("BD7_CODRDA",BAU->BAU_CODIGO)
						
						if oBrwBD7:fieldPos("BD7_LOCATE") > 0
							oBrwBD7:fieldPut("BD7_LOCATE",iIf(empty(cCodLoc) .or. empty(cLocal),BD6->BD6_CODLOC + BD6->BD6_LOCAL,cCodLoc + cLocal))
						endIf
						
						if oBrwBD7:fieldPos("BD7_CODLOC") > 0
							oBrwBD7:fieldPut("BD7_CODLOC",iIf(empty(cCodLoc), BD6->BD6_CODLOC, cCodLoc) )
						endIf
						
						if oBrwBD7:fieldPos("BD7_LOCAL") > 0
							oBrwBD7:fieldPut("BD7_LOCAL",iIf(empty(cLocal),BD6->BD6_LOCAL, cLocal))
						endIf
						
						if oBrwBD7:fieldPos("BD7_DATPRO") > 0
							oBrwBD7:fieldPut("BD7_DATPRO",dDatPro)
						endIf
						
						if oBrwBD7:fieldPos("BD7_DESLOC") > 0
							oBrwBD7:fieldPut("BD7_DESLOC",BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC")))
						endIf
						
					endIf
					
				elseIf cTipo == "3"
					aRdas[nInd,2] := BAU->BAU_CODIGO
					aRdas[nInd,6] := BAU->BAU_TIPPRE
				elseIf cTipo == "4"
					aRdas[nInd,2] := BAU->BAU_CODIGO
					aRdas[nInd,6] := BAU->BAU_TIPPRE
				endIf
				
			else
				
				if BAU->(BAU_FILIAL+BAU_CODIGO) <> xFilial("BAU")+cCodRDA
					BAU->(dbSetOrder(1))
					BAU->(msSeek(xFilial("BAU")+cCodRDA))
				endIf
				
				if cTipo == "1"
					
					BD7->BD7_CODRDA := BAU->BAU_CODIGO
					BD7->BD7_LOCATE := iIf(empty(cCodLoc) .or. empty(cLocal),BD6->BD6_CODLOC + BD6->BD6_LOCAL, cCodLoc + cLocal )
					BD7->BD7_CODLOC := iIf(empty(cCodLoc), BD6->BD6_CODLOC, cCodLoc)
					BD7->BD7_LOCAL  := iIf(empty(cLocal),BD6->BD6_LOCAL, cLocal)
					BD7->BD7_DATPRO := dDatPro
					BD7->BD7_DESLOC := BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC"))
					
				elseIf cTipo == "2"
					
					if empty(oBrwBD7:fieldGet("BD7_CODRDA"))
						
						oBrwBD7:fieldPut("BD7_CODRDA",BAU->BAU_CODIGO)
						
						if oBrwBD7:fieldPos("BD7_LOCATE") > 0
							oBrwBD7:fieldPut("BD7_LOCATE",iIf(empty(cCodLoc) .or. empty(cLocal),BD6->BD6_CODLOC + BD6->BD6_LOCAL, cCodLoc + cLocal) )
						endIf
						
						if oBrwBD7:fieldPos("BD7_DATPRO") > 0
							oBrwBD7:fieldPut("BD7_DATPRO",dDatPro)
						endIf
						
						if oBrwBD7:fieldPos("BD7_CODLOC") > 0
							oBrwBD7:fieldPut("BD7_CODLOC",iIf(empty(cCodLoc), BD6->BD6_CODLOC, cCodLoc) )
						endIf
						
						if oBrwBD7:fieldPos("BD7_LOCAL") > 0
							oBrwBD7:fieldPut("BD7_LOCAL",iIf(empty(cLocal),BD6->BD6_LOCAL, cLocal) )
						endIf
						
						if oBrwBD7:fieldPos("BD7_DESLOC") > 0
							oBrwBD7:fieldPut("BD7_DESLOC",BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC")))
						endIf
						
					endIf
					
				elseIf cTipo == "3"
					aRdas[nInd,2] := BAU->BAU_CODIGO
					aRdas[nInd,6] := BAU->BAU_TIPPRE
				elseIf cTipo == "4"
					aRdas[nInd,2] := BAU->BAU_CODIGO
					aRdas[nInd,6] := BAU->BAU_TIPPRE
				endIf
				
			endIf
			
		elseIf nPos <= 0
			
			if BAU->(BAU_FILIAL+BAU_CODIGO) <> xFilial("BAU")+cCodRDA
				BAU->(dbSetOrder(1))
				BAU->(msSeek(xFilial("BAU")+cCodRDA))
			endIf
			
			if cTipo == "1"
				
				if !lBD7_PROBD7 .Or. cProBD7Ori <> "1"
					BD7->BD7_CODRDA := BAU->BAU_CODIGO
					BD7->BD7_LOCATE := iIf(empty(cCodLoc) .or. empty(cLocal),BD6->BD6_CODLOC + BD6->BD6_LOCAL, cCodLoc + cLocal )
					BD7->BD7_CODLOC := iIf(empty(cCodLoc), BD6->BD6_CODLOC, cCodLoc)
					BD7->BD7_LOCAL  := iIf(empty(cLocal),BD6->BD6_LOCAL, cLocal)
					BD7->BD7_DATPRO := dDatPro
					BD7->BD7_DESLOC := BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC"))
				endIf
				
			elseIf cTipo == "2"
				
				if (oBrwBD7:fieldPos("BD7_PROBD7") == 0 .Or. cProBD7Ori <> "1") .and. empty(oBrwBD7:fieldGet("BD7_CODRDA"))
					
					oBrwBD7:fieldPut("BD7_CODRDA",BAU->BAU_CODIGO)
					
					if oBrwBD7:fieldPos("BD7_LOCATE") > 0
						oBrwBD7:fieldPut("BD7_LOCATE",iIf(empty(cCodLoc) .or. empty(cLocal),BD6->BD6_CODLOC + BD6->BD6_LOCAL, cCodLoc + cLocal) )
					endIf
					
					if oBrwBD7:fieldPos("BD7_DATPRO") > 0
						oBrwBD7:fieldPut("BD7_DATPRO",dDatPro)
					endIf
					
					if oBrwBD7:fieldPos("BD7_CODLOC") > 0
						oBrwBD7:fieldPut("BD7_CODLOC",iIf(empty(cCodLoc), BD6->BD6_CODLOC, cCodLoc))
					endIf
					
					if oBrwBD7:fieldPos("BD7_LOCAL") > 0
						oBrwBD7:fieldPut("BD7_LOCAL",iIf(empty(cLocal),BD6->BD6_LOCAL, cLocal))
					endIf
					
					if oBrwBD7:fieldPos("BD7_DESLOC") > 0
						oBrwBD7:fieldPut("BD7_DESLOC",BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC")))
					endIf
					
				endIf
			elseIf cTipo == "3"
				
				if empty(aRdas[nInd,2])
					aRdas[nInd,2] := BAU->BAU_CODIGO
					aRdas[nInd,6] := BAU->BAU_TIPPRE
				endIf
				
			elseIf cTipo == "4"
				
				if empty(aRdas[nInd,2])
					aRdas[nInd,2] := BAU->BAU_CODIGO
					aRdas[nInd,6] := BAU->BAU_TIPPRE
				endIf
				
			endIf
		endIf
		
	else
		
		if BAU->(BAU_FILIAL+BAU_CODIGO) <> xFilial("BAU")+cCodRDA
			BAU->(dbSetOrder(1))
			BAU->(msSeek(xFilial("BAU")+cCodRDA))
		endIf
		
		if lNovo
			
			if cTipo == "1"
			
				BD7->BD7_CODRDA := cCodRDA
				BD7->BD7_LOCATE := iIf(empty(cCodLoc) .or. empty(cLocal),BD6->BD6_CODLOC + BD6->BD6_LOCAL, cCodLoc + cLocal )
				BD7->BD7_CODLOC := iIf(empty(cCodLoc), BD6->BD6_CODLOC, cCodLoc)
				BD7->BD7_LOCAL  := iIf(empty(cLocal),BD6->BD6_LOCAL, cLocal)
				BD7->BD7_DATPRO := dDatPro
				BD7->BD7_DESLOC := BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC"))
				
			elseIf cTipo == "2"
				
				if empty(oBrwBD7:fieldGet("BD7_CODRDA"))
					
					oBrwBD7:fieldPut("BD7_CODRDA",cCodRDA)
					
					if oBrwBD7:fieldPos("BD7_LOCATE") > 0
						oBrwBD7:fieldPut("BD7_LOCATE",iIf(empty(cCodLoc) .or. empty(cLocal),BD6->BD6_CODLOC + BD6->BD6_LOCAL, cCodLoc + cLocal) )
					endIf
					
					if oBrwBD7:fieldPos("BD7_DATPRO") > 0
						oBrwBD7:fieldPut("BD7_DATPRO",dDatPro)
					endIf
					
					if oBrwBD7:fieldPos("BD7_CODLOC") > 0
						oBrwBD7:fieldPut("BD7_CODLOC",iIf(empty(cCodLoc), BD6->BD6_CODLOC, cCodLoc) )
					endIf
					
					if oBrwBD7:fieldPos("BD7_LOCAL") > 0
						oBrwBD7:fieldPut("BD7_LOCAL",iIf(empty(cLocal),BD6->BD6_LOCAL, cLocal) )
					endIf
					
					if oBrwBD7:fieldPos("BD7_DESLOC") > 0
						oBrwBD7:fieldPut("BD7_DESLOC",BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC")))
					endIf
					
				endIf
				
			elseIf cTipo == "3"
				
				BAU->(dbSetOrder(1))
				BAU->(msSeek(xFilial("BAU")+cCodRda))
				
				aRdas[nInd,2] := cCodRDA
				aRdas[nInd,6] := BAU->BAU_TIPPRE
				eval(bRest)
				
			elseIf cTipo == "4"
				
				BAU->(dbSetOrder(1))
				BAU->(msSeek(xFilial("BAU")+cCodRda))
				aRdas[nInd,2] := cCodRDA
				aRdas[nInd,6] := BAU->BAU_TIPPRE
				
			endIf
		else
			BAU->(dbSetOrder(1))
			BAU->(msSeek(xFilial("BAU")+BD7->BD7_CODRDA))
		endIf
	endIf
	
	if cTipo == "1"
		
		if lBD7_PROBD7 .or. cProBD7Ori <> "1"
			BD7->BD7_NOMRDA := BAU->BAU_NOME
		endIf
		
		if lNovo
			if !empty(BD6->BD6_CDPFRE)
				BD7->BD7_REGPRE := BD6->BD6_REGEXE
				BD7->BD7_SIGLA  := BD6->BD6_SIGEXE
				BD7->BD7_ESTPRE := BD6->BD6_ESTEXE
				
				BD7->BD7_NOMPRE := BB0->( Posicione("BB0",1,xFilial("BB0")+BD6->BD6_CDPFRE,"BB0_NOME") )
			endIf
			
			BD7->BD7_CDPFPR := BD6->BD6_CDPFRE
			
			if lBD7_SALDO .and. allTrim(BD7->BD7_CODTPA) <> cNoSeApli .and. ( cTipoGuia $ '03,05' .Or. BD6->BD6_LIBERA == '1' )
				BD7->BD7_SALDO := BD6->BD6_QTDPRO
			endIf
			
		endIf
		
		//Atualiza informacoes complementares
		if nPosPart > 0
		
			//TODO - REVER este ponto acertar estrutura da matriz aPartic
			if SX5->( msSeek( xfilial("SX5") + "12" + aPartic[nPosPart,7] ) )
				lMudaEstrutura := .f.
			else
				lMudaEstrutura := .t.
			endIf
			
			//Bloco para atualizacao dos dados referentes a participacao medica em importacao de arquivos XML.
			BD7->BD7_CODTPA := iIf(BR8->BR8_TPPROC $ "1|2", getNewPar("MV_PLSNAPL","O"),aPartic[nPosPart,1])//PARA MAT/MED NÃO PRECISAMOS GRAVAR A TIPO DE PARTICIPAÇÃO
			BD7->BD7_NLANC  := iIf(allTrim(aCompo[nInd,1]) $ allTrim(getNewPar("MV_PLSCAUX","AUX")),strZero(val(aPartic[nPosPart,1]),2),"")
			
			if !lMudaEstrutura
				BD7->BD7_SIGLA  := aPartic[nPosPart,5]
				BD7->BD7_REGPRE := aPartic[nPosPart,6]
				BD7->BD7_ESTPRE := aPartic[nPosPart,7]
				BD7->BD7_NOMPRE := BB0->( Posicione("BB0",4,xFilial("BB0")+BD7->(BD7_ESTPRE+BD7_REGPRE+BD7_SIGLA),"BB0_NOME") )
			else
				BD7->BD7_REGPRE := aPartic[nPosPart,5]
				BD7->BD7_ESTPRE := aPartic[nPosPart,6]
				BD7->BD7_NOMPRE := BB0->( Posicione("BB0",4,xFilial("BB0")+BD7->(BD7_ESTPRE+BD7_REGPRE),"BB0_NOME") )
				BD7->BD7_SIGLA  := BB0->BB0_CODSIG
			endIf
			
			
			if len(aPartic[nPosPart]) >= 9
				BD7->BD7_CDPFPR := BB0->BB0_CODIGO	
			endIf
			
			//Se já for igual, não precisa mexer
			if Len(aPartic[nPosPart]) >= 10 .and. aPartic[nPosPart,10] <> BD6->BD6_CODRDA  
			
				if len(aPartic[nPosPart]) >= 10 .and. !empty(aPartic[nPosPart,10]) .and. ( (len(aPartic[nPosPart,13]) > 0 .and. Ascan(aUnidades,{|x| alltrim(x) == alltrim(aCompo[nInd,1])} ) == 0) .or. len(aPartic[nPosPart,13]) == 0)

					if lMudaEstrutura
						BD7->BD7_CODRDA := BD6->BD6_CODRDA
					else
						BD7->BD7_CODRDA := aPartic[nPosPart,10]
					endIf
					
				endIf
			
				if len(aPartic[nPosPart]) >= 11 .and. !empty(aPartic[nPosPart,11]).and. ( (Len(aPartic[nPosPart,13]) > 0 .and. Ascan(aUnidades,{|x| alltrim(x) == Alltrim(aCompo[nInd,1])} ) ==0) .or. Len(aPartic[nPosPart,13]) == 0)

					if lMudaEstrutura
						BD7->BD7_NOMRDA := BD6->BD6_NOMRDA
					else
						BD7->BD7_NOMRDA := aPartic[nPosPart,11]
					endIf
				endIf
				
			endIf
			
			if len(aPartic[nPosPart]) >= 12 .and. !empty(aPartic[nPosPart,12]) .and. lBD7_ESPEXE
				
				if lMudaEstrutura
					BD7->BD7_ESPEXE := aPartic[nPosPart,7]
				else
					BD7->BD7_ESPEXE := aPartic[nPosPart,12]
				endIf
				
				BD7->BD7_DESESP := BAQ->( posicione("BAQ",1, xFilial("BAQ") + BD7->(BD7_CODOPE+BD7_ESPEXE),"BAQ_DESCRI") )
				
			endIf
			
			//codigo do cbos, pois no portal é informado apenas o codigo do cbos do profissional e não tem como
			//fazer o depara para especialidade pois a relação é 1 cbo x n especialidades e eu preciso carregar o cbos
			//na alteração da guia no portal
			if BD7->(fieldPos("BD7_CBOEXE")) > 0 .and. len(aPartic[nPosPart]) >= 14 .and. !empty(aPartic[nPosPart,14]) 
				BD7->BD7_CBOEXE := aPartic[nPosPart,14]
			endIf
			
			//Se o prestador do BD7_CODRDA eh uma pessoa fisica e o o executante esta vazio significa que ele mesmo executou
			if empty(BD7->BD7_CDPFPR) .and. !empty(BD7->BD7_CODRDA) .and. empty(BD7->BD7_REGPRE)
				
				nOrdBAU := BAU->(indexOrd())
				nRecBAU := BAU->(recno())
				
				BAU->(dbSetOrder(1))
				BAU->(msSeek(xFilial("BAU")+BD7->BD7_CODRDA))
				
				if BAU->BAU_TIPPE == 'F' .and. !empty(BAU->BAU_CODBB0)
					
					BB0->(dbSetOrder(1))
					if BB0->(msSeek(xFilial('BB0')+BAU->BAU_CODBB0))
						
						BD7->BD7_CDPFPR := BB0->BB0_CODIGO
						BD7->BD7_SIGLA  := BB0->BB0_CODSIG
						BD7->BD7_REGPRE := BB0->BB0_NUMCR
						BD7->BD7_ESTPRE := BB0->BB0_ESTADO
						BD7->BD7_NOMPRE := BB0->BB0_NOME
						
						//se a especialidade do executante esta vazia eu vou considerar uma especialidade que o executante tenha
						//e seja valida e vou usa-la como default pois a especialidade nem sempre eh enviada
						
						if empty(BD7->BD7_ESPEXE) .and. PlsAliasExi('BQ1')
							
							BQ1->(dbSetOrder(1))
							if BQ1->(msSeek(xFilial("BQ1")+BB0->BB0_CODIGO))
								BD7->BD7_ESPEXE := BQ1->BQ1_CODESP
							endIf
							
						endIf
						
					endIf
					
				endIf
				
				BAU->(dbGoto(nRecBau))
				BAU->(dbSetOrder(nOrdBau))
			endIf
			
			//tenho que deletar aquela participacao no aPartic para ele nao incluir um novo bd7 - caso do auxiliar que ele manda separado - daher 13/11/2012
			//mesmo funcionamento para SADT, quando parâmetro ativo para importação apenas XML
			if lHonor .and. !GetNewPar("MV_PLPGPAN",.F.) .or. ( lCompIHon .and. cTipoGuia == "02" .and. lXmlOrigS )
				
				nTamCols := len(aPartic)
				aDel(aPartic,nPosPart)
				aSize(aPartic,nTamCols-1)
				
			endIf
			
		endIf
		
		BD7->( msUnLock() )
		
	elseIf cTipo == "2"
		
		if (oBrwBD7:fieldPos("BD7_PROBD7") == 0 .Or. cProBD7Ori <> "1" ) .and. empty(oBrwBD7:fieldGet("BD7_NOMRDA"))
			oBrwBD7:fieldPut("BD7_NOMRDA",BAU->BAU_NOME)
		endIf
		
		if !empty(cCodPrfExe)
			
			if empty(oBrwBD7:fieldGet("BD7_REGPRE"))
				oBrwBD7:fieldPut("BD7_REGPRE",cRegExe)
			endIf
			
			if empty(oBrwBD7:fieldGet("BD7_SIGLA"))
				oBrwBD7:fieldPut("BD7_SIGLA",cSigExe)
			endIf
			
			if empty(oBrwBD7:fieldGet("BD7_ESTPRE"))
				oBrwBD7:fieldPut("BD7_ESTPRE",cEstExe)
			endIf
			
			if ! empty(BAU->BAU_CONREG) .and. empty(oBrwBD7:fieldGet("BD7_NOMPRE"))
				oBrwBD7:fieldPut("BD7_NOMPRE",cNomPrfExe)
			endIf
			
		endIf
		
		if empty(oBrwBD7:fieldGet("BD7_CDPFPR"))
			oBrwBD7:fieldPut("BD7_CDPFPR",cCodPrfExe)
		endIf
		
	endIf
	
	if cTipo == "1" .and. cCodRdaOri <> BD7->BD7_CODRDA .and. BD7->BD7_CODESP == cCodEsp
		
		aRetEspec := PLSGTESPP(cCodRdaOri)
		
		if empty(cCodEsp)
			cCodEsp := aRetEspec[1]
		endIf
		
		BD7->(recLock("BD7",.f.))
			BD7->BD7_CODESP := cCodEsp
			BD7->BD7_DESESP := BAQ->(Posicione("BAQ",1,xFilial("BAQ")+cCodInt+cCodEsp,"BAQ_DESCRI"))
		BD7->(msUnLock())
		
	elseIf cTipo == "2" .and. cCodRdaOri <> oBrwBD7:fieldGet("BD7_CODRDA") .and. oBrwBD7:fieldPos("BD7_CODESP") > 0
		
		aRetEspec := PLSGTESPP(cCodRdaOri)
		
		if empty(cCodEsp)
			cCodEsp := aRetEspec[1]
		endIf
		
		if oBrwBD7:fieldPos("BD7_CODESP") > 0
			oBrwBD7:fieldPut("BD7_CODESP",cCodEsp)
		endIf
		
		if oBrwBD7:fieldPos("BD7_DESESP") > 0
			oBrwBD7:fieldPut("BD7_DESESP",BAQ->(Posicione("BAQ",1,xFilial("BAQ")+cCodInt+cCodEsp,"BAQ_DESCRI")))
		endIf
		
	elseIf cTipo == "2"
		
		aRetEspec := PLSGTESPP(cCodRdaOri)
		
		if empty(cCodEsp)
			cCodEsp := aRetEspec[1]
		endIf
		
		if oBrwBD7:fieldPos("BD7_CODESP") > 0
			oBrwBD7:fieldPut("BD7_CODESP",cCodEsp)
		endIf
		
		if oBrwBD7:fieldPos("BD7_DESESP") > 0
			oBrwBD7:fieldPut("BD7_DESESP",BAQ->(Posicione("BAQ",1,xFilial("BAQ")+cCodInt+cCodEsp,"BAQ_DESCRI")))
		endIf
		
	endIf
	
next

eval(bRest)

//Tratamento para alteracao
if cTipo == "2" .and. !empty(cSequen)
	
	for nI:=1 to len(oBrwBD7:aCols)
		
		if oBrwBD7:fieldGet("BD7_SEQUEN",nI) == cSequen
			
			if aScan(aPosSeq,nI) == 0
				oBrwBD7:aCols[nI][len(oBrwBD7:aCols[nI])] := .t.
			else
				oBrwBD7:setPos(nI)
			endIf
			
		endIf
		
	next
	
endIf

//Tratamento para alteracao
if !lWeb
	if cTipo == "4" .and. !empty(cSequen) .and. valType(oBrwComp) <> "U"
		
		for nI:=1 to len(oBrwComp:aCols)
			
			if oBrwComp:fieldGet(cAliRee+"_SEQUEN",nI) == cSequen
				
				if aScan(aPosSeq,nI) == 0
					oBrwComp:aCols[nI][len(oBrwComp:aCols[nI])] := .t.
				else
					oBrwComp:setPos(nI)
				endIf
				
			endIf
			
		next
		
	endIf
	
endIf

return(aRdas)

/*/{Protheus.doc} PLSA720AJU
Tratamento para a opcao de ajuste de guias
@type function
@author tuliocesar
@since 18.09.03
@version 1.0
/*/
function PLSA720AJU(aPar)
local cTipoGuia := aPar[1]
local aCampos   := aClone(aPar[2])
local cAlias    := aPar[3]
local nPos
local nFor
local aRetorno  := {}
local cAux
local cMacro1
local cMacro2

nPos    := Ascan(aCampos,{|x| x[1] == cAlias})
aCampos := aClone(aCampos[nPos,2])

for nFor := 1 To len(aCampos)
	
	cAux := aCampos[nFor]
	
	if     cTipoGuia $ "01,02,06,10"
		cMacro1 := "M->"+cAux
		cMacro2 := "BD5->"+cAux
	elseIf cTipoGuia $ "03,05"
		cMacro1 := "M->"+cAux
		cMacro2 := "BE4->"+cAux
	endIf
	
	if ( &cMacro1 <> &cMacro2 )
		aadd(aRetorno,cAux)
	endIf
	
next

return(aRetorno)

/*/{Protheus.doc} PLSA720CPO
Retorna os campos que serao exibidos na enchoice do ajuste
@type function
@author tuliocesar
@since 18.09.03
@version 1.0
/*/
function PLSA720CPO()
local cTipoGuia := aPar[1]
local aAliasFld := {}

if cTipoGuia $ "01,02,06,10"

	aadd(aAliasFld,{"BD5",{"BD5_CODRDA","BD5_USUARI"}})
	aadd(aAliasFld,{"BD6",{"BD6_CODPRO"}})
	
elseIf cTipoGuia $ "03,05"

	aadd(aAliasFld,{"BE4",{"BE4_CODRDA","BE4_USUARI"}})
	aadd(aAliasFld,{"BD6",{"BD6_CODPRO"}})
	
endIf

return(aAliasFld)

/*/{Protheus.doc} PLSA720RDA
Tratamento para o campo codigo da RDA
@type function
@author tuliocesar
@since 18.09.03
@version 1.0
/*/
function PLSA720RDA(aPar)
local cTipoGuia := aPar[1]
local lRet

if cTipoGuia $ "01,02,06,10"

	cCodRda := M->BD5_CODRDA
	cOpeRda := M->BD5_OPERDA
	
elseIf cTipoGuia $ "03,05"

	cCodRda := M->BE4_CODRDA
	cOpeRDA := M->BE4_OPERDA
	
endIf

lRet := PLSA500RDA(cCodRDA,cOpeRDA,nil,nil,aDadRDA,cCodEsp,cDesEsp,cCodLoc,cDesLoc,cEndLoc)

return(lRet)

/*/{Protheus.doc} PLSA720VLD
Validacoes de campos
@type function
@author tuliocesar
@since 18.09.03
@version 1.0
/*/
function PLSA720VLD(aPar)
return(.t.)

/*/{Protheus.doc} PLSA720BAJ
Validacoes de campos
@type function
@author tuliocesar
@since 18.09.03
@version 1.0
/*/
user function PLSA720BAJ
local cAlias    := paramixb[1]
local cTipoGuia := paramixb[2]
local nOpc		:= paramixb[3]

if cTipoGuia $ "02,03,04,05,06,10"

	if cAlias == "BD7"
	
		oBrwBD7:bFilter    	:= {|NLINE,ACOLS,AHEADER| OBRWBD6:fieldGet("BD6_SEQUEN",OBRWBD6:LINHA(),OBRWBD6:AHEADER) == aCols[nLine,PLRETPOS("BD7_SEQUEN",aHeader)] }
		oBrwBD7:oPai 		:= oBrwBD6
		oBrwBD7:aOrigem    	:= {"BD6_SEQUEN"}
		oBrwBD7:aRelac     	:= {"BD7_SEQUEN"}
		
		oBrwBD7:oBrowse:bDelOk := {|| PLSA720DEL() }
		
		oBrwBD7:cVldLine := "PLA720CT(" + cTipoGuia + ")"
		
		oBrwBD7:oBrowse:oBrowse:bGotFocus := {|| oBrwBD7:oBrowse:oBrowse:lDisablePaint := .f.,  eval(oBrwBD7:bGotFocus,oBrwBD7:oBrowse:oBrowse)}
		
		oBrwBD7:bGotFocus  := { || cObjBrw := "oBrwBD7", oBrwBD7:oBrowse:oBrowse:bWhen := { || oBrwBD6:NotDel() } }
		
		oBrwBD7:Filtra(oBrwBD7:bFilter)
		
		oBrwBD7:oBrowse:oBrowse:SetFocus()
		
	elseIf cALias == "BD6"
	
		oBrwBD6:bChange    	:= { || oBrwBD7:ForceAtualiza(.f.) }
		oBrwBD6:bGotFocus  	:= { || cObjBrw := "oBrwBD6" }
		oBrwBD6:bAfterAdd   := { || oBrwBD7:ForceAtualiza(.f.) }
	
		if FindFunction('P090Pacote')
			oBrwBD6:aButEsp	 := {{"VERNOTA",{|| P090Pacote(cAlias,aColsB43,aHeaderB43,aVetTrabB43)},STR0057,STR0058}} //"Visualizar procedimentos contidos no pacote"###"Pacote"
		endIf
	
		if PLSALIASEX("BX6") .and. len(oBrwBD6:aButEsp) > 0
			aadd(oBrwBD6:aButEsp,{"S4WB007N",{ || PLSA500BX6(nOpc) },STR0135,STR0136}) //"Complemento do Evento"###"Comp. Evento"
		endIf
	
	elseIf cAlias == "B43" .and. Type("oBrwB43") == "O" .and. Type("oBrwB43:oBrowse") == "O" .and. Type("oBrwB43:oBrowse:oBrowse") == "O"
	
		oBrwB43:oBrowse:oBrowse:bWhen := { || Type("M->BD6_CODPRO") == "C" }
	
	endIf
	
endIf

return

/*/{Protheus.doc} PLA720CT
Verifica se a unidade de medida faz parte da TDE padrao
@type function
@author TOTVS
@since 05.12.06
@version 1.0
/*/
function PLA720CT(cTipoGuia)
local cCODTAB := ""
local cCodPad := ""
local cCodPro := ""
local lOK     := .t.
local cErro   := ""
local cCampo  := ""
local aComEve := {}
local nOrdBD4 := BD4->(indexOrd())
local nRecBD4 := BD4->(recno())

SX3->(dbSetOrder(2))
//-------------------------------------------------
// Validacao dos campos, caso nao existam sera apresentada mensagem na tela
//-------------------------------------------------
if strZero(cTipoGuia,2) $ "02,06,10"
	if !Type("M->BD5_LOCATE") == "C"
		if SX3->(DbSeek("BD5_LOCATE"))
			cCampo := Trim(X3TITULO())
		else
			cCampo := ""
		endIf
		cErro += cCampo + "(BD5_LOCATE),"
	endIf
elseIf strZero(cTipoGuia,2) $ "03,05"
	if !Type("M->BE4_CODLOC") == "C"
		if SX3->(DbSeek("BE4_CODLOC"))
			cCampo := Trim(X3TITULO())
		else
			cCampo := ""
		endIf
		cErro += cCampo + "(BE4_CODLOC),"
	endIf
endIf

if oBrwBD6:fieldPos("BD6_DATPRO") == 0
	
	if SX3->(DbSeek("BD6_DATPRO"))
		cCampo := Trim(X3TITULO())
	else
		cCampo := ""
	endIf
	cErro += cCampo + "(BD6_DATPRO),"
endIf

if oBrwBD6:fieldPos("BD6_CODESP") == 0
	if SX3->(DbSeek("BD6_CODESP"))
		cCampo := Trim(X3TITULO())
	else
		cCampo := ""
	endIf
	cErro += cCampo + "(BD6_CODESP),"
endIf

if allTrim(cCampo) <> ""
	lOK := .f.
	MsgAlert(STR0059 + cErro + chr(13) +  STR0060 ,STR0061)  //"Campos necessarios a esta rotina não encontrados: "###"Eles devem ser adicionados no layout para este tipo de guia atraves do cadastro tipos de guias (PLSA496)."###"Campos inexistentes."
endIf
//------------------------------------------------
// Valida se a unidade de medida faz parte da Tabela da TDE
//------------------------------------------------
if lOK
	if strZero(cTipoGuia,2) $ "02,06"
		
		aCodTab := PLSRETTAB(oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPAD",oBrwBD6:aHeader)],;
			oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPRO",oBrwBD6:aHeader)],;
			oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_DATPRO",oBrwBD6:aHeader)],;
			BCI->BCI_CODOPE,M->BD7_CODRDA,oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODESP",oBrwBD6:aHeader)],;
			"",M->BD5_LOCATE)
		
		cCodPad := oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPAD",oBrwBD6:aHeader)]
		cCodPro := SubStr(allTrim(oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPRO",oBrwBD6:aHeader)])+Space(16),1,16)
		
	elseIf strZero(cTipoGuia,2) $ "03,05"
		
		aCodTab := PLSRETTAB(oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPAD",oBrwBD6:aHeader)],;
			oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPRO",oBrwBD6:aHeader)],;
			oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_DATPRO",oBrwBD6:aHeader)],;
			BCI->BCI_CODOPE,M->BD7_CODRDA,oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODESP",oBrwBD6:aHeader)],;
			"",M->BE4_CODLOC)
		
		cCodPad := oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPAD",oBrwBD6:aHeader)]
		cCodPro := SubStr(allTrim(oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPRO",oBrwBD6:aHeader)])+Space(16),1,16)
		
	endIf
	
	if aCodTab[1]
		cCodTab := aCodTab[3]
		
		BD4->( dbSetOrder(1) )
		if ! BD4->(msSeek(xFilial("BD4")+BCI->BCI_CODOPE+cCodTab+cCodPad+cCodPro+allTrim(M->BD7_CODUNM)))
			
			lOK := .f.
			BD4->( dbSetOrder(2) )
			BD4->( msSeek(xFilial("BD4")+allTrim(cCodPro)) )
			
			while ! BD4->(eof()) .and. BD4->(BD4_FILIAL+allTrim(BD4_CODPRO)) == xFilial("BD4")+allTrim(cCodPro)
				
				if BD4->BD4_CDPADP == cCodPad .and. allTrim(BD4->BD4_CODIGO) == allTrim(M->BD7_CODUNM)
					lOK := .t.
					Exit
				endIf
				
				BD4->(dbSkip())
			endDo
			
			if lOk
				cCodTab := Subs(BD4->BD4_CODTAB,5,3)
			else
				aComEve := PLSCOMEVE(cCodTab,cCodPad,cCodPro,BCI->BCI_CODOPE,oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_DATPRO",oBrwBD6:aHeader)],;
									strZero(cTipoGuia,2),nil,nil,M->BD7_CODRDA,;
									oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODESP",oBrwBD6:aHeader)],nil,nil,nil)
				
				if 	( aScan(aComEve,{|x| allTrim(x[1]) == "DOP"}) == 0 ) .and. !getNewPar("MV_PLPGPAN",.f.)
					lOK := .f.
					MsgAlert(STR0062+" '" + M->BD7_CODUNM + "' "+STR0063+" '" + cCODTAB + "' "+STR0064+cCodPad+" "+STR0065+" " + cCodPad + "-" + allTrim(cCodPro)+ "." + CHR(13) + STR0066 ,STR0067) //"A unidade de medida"###"não faz parte da TDE"###"e tambem de nenhuma outra TDE do tipo "###"para o procedimento"###"Não e possível incluir esta unidade."###"Mensagem"
				else
					lOK := .t.
				endIf
			endIf
		endIf
		
		BD4->(dbGoto(nRecBD4))
		BD4->(dbSetOrder(nOrdBD4))
	else
		lOK := .f.
		MsgAlert(STR0062+" '" + M->BD7_CODUNM + "' "+STR0063+" '" + cCODTAB + "' "+STR0064+cCodPad+" "+STR0065+" " + cCodPad + "-" + allTrim(cCodPro) + "." + CHR(13) + STR0066 ,STR0067)		 //"A unidade de medida"###"não faz parte da TDE"###"e tambem de nenhuma outra TDE do tipo "###"para o procedimento"###"Não e possível incluir esta unidade."###"Mensagem"
	endIf
endIf

return(lOK)

/*/{Protheus.doc} PLSA720DEL
@type function
@author TOTVS
@since 15/08/2002
@version 1.0
/*/
function PLSA720DEL
local nFor
local lPode     := .f.

if ! oBrwBD7:NotDel() //Esta deletado nao preciso checar de novo
return(.t.)
endIf

for nFor := 1 To len(oBrwBD7:aCols)
	if oBrwBD6:fieldGet("BD6_SEQUEN") == oBrwBD7:fieldGet("BD7_SEQUEN")
		if     nFor <> oBrwBD7:Linha() .and. ! oBrwBD7:aCols[nFor,oBrwBD7:ColDel()]
			lPode := .t.
		endIf
	endIf
next

if ! lPode
	Aviso( STR0068, ; //"Deletar"
	STR0069,; //"Nao e permitido excluir todos as unidades de pagamento relacionadas a esta guia. Mantenha pelo menos um item ativo."
	{ "Ok" }, 2 )
endIf

return(lPode)

/*/{Protheus.doc} PlErroCons
Verifica erro controlado na consolidacao
@type function
@author Daher
@since 21.07.06
@version 1.0
/*/
function PlErroCons(aErro)
local nOrdBD6   := BD6->(indexOrd())
local nRecBD6   := BD6->(recno())
local bRest     := {|| BD6->(dbSetOrder(nOrdBD6)),BD6->(dbGoto(nRecBD6))}
local nVlrToBD6 := 0
local nVlrToBDH := 0
local cRecBD6	:= ""
local aStruBDH  := BDH->(DbStruct())
local aCampNum  := {}
local nI		:= 0
local nSize		:= 0
local nDif      := 0
local cLastCam  := ""

aEval(aStruBDH,{ |x| iIf( x[2] == 'N' .and. !(allTrim(x[1]) $ "BDH_QTDEVE,"),aadd( aCampNum , x[1] ), nil ) } )

//---------------------------------------------
// Atualiza dados de todos os BD6s relacionados a este BDH... (inclusive seu cabecalho que pode ser BD5 ou BE4)
//---------------------------------------------
SIX->( dbSetOrder(01) )
if cPaisLoc <> 'BRA' .and. SIX->( dbSeek("BD6L") )
	cKeyBDH := BDH->(BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT+BDH_LANCF+BDH_SEQPF)
	cKeyBD6 := "BD6->(BD6_FILIAL+BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_ANOPAG+BD6_MESPAG+BD6_LANCF+BD6_SEQPF)"
	nOrdem 	:= 21
else
	cKeyBDH := BDH->(BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT+BDH_SEQPF)
	cKeyBD6 := "BD6->(BD6_FILIAL+BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_ANOPAG+BD6_MESPAG+BD6_SEQPF)"
	nOrdem 	:= 12
endIf

BD6->(dbSetOrder(nOrdem))
if BD6->(msSeek(xFilial("BD6")+cKeyBDH))
	while ! BD6->(eof()) .and. &cKeyBD6 ==	xFilial("BD6") + cKeyBDH
		
		nVlrToBD6 += BD6->BD6_VLRTPF
		cRecBD6	  += allTrim(str(BD6->(recno())))
		
		if PlQuatroCasas(aCampBD6,"BD6")
			aadd(aErro, { STR0070,; //"Campos no BD6 preenchidos com quatro casas decimais."
			BDH->(' ['+BDH_CODINT+'.'+BDH_CODEMP+'.'+BDH_MATRIC+'.'+BDH_TIPREG+'] '+BDH_ANOFT+'/'+BDH_MESFT+' ['+BDH_SEQPF+'] '),;
				,;
				,;
				allTrim(str(BDH->(recno()))),;
				allTrim(str(BD6->(recno()))),;
				'03' })//codigo do erro
		endIf
		
		BD7->(dbSetOrder(1))
		if BD7->(msSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			
			while ! BD7->(eof()) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
					xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
				
				if PlQuatroCasas(aCampBD7,"BD7")
					aadd(aErro, { 	STR0071,; //"Campos de valores no BD7 preenchidos com quatro casas decimais."
									BDH->(' ['+BDH_CODINT+'.'+BDH_CODEMP+'.'+BDH_MATRIC+'.'+BDH_TIPREG+'] '+BDH_ANOFT+'/'+BDH_MESFT+' ['+BDH_SEQPF+'] '),;
									,;
									,;
									allTrim(str(BDH->(recno()))),;
									allTrim(str(BD6->(recno()))),;
									'04' })//codigo do erro
					
				endIf
				
				BD7->(dbSkip())
			endDo
		endIf
		
		BD6->(dbSkip())
		if ! BD6->(eof()) .and. BD6->(BD6_FILIAL+BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_ANOPAG+BD6_MESPAG+BD6_SEQPF) == ;
				xFilial("BD6")+BDH->(BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT+BDH_SEQPF)
			cRecBD6 += ','
		endIf
	endDo
	
	for nI := 1 to len(aCampNum)
		if (allTrim(aCampNum[nI]) $ 'BDH_VLBRPA/BDH_VLCOPA')
			nVlrToBDH += &("BDH->"+aCampNum[nI])
		endIf
		if &("BDH->"+aCampNum[nI]) > 0
			cLastCam := "BDH->"+aCampNum[nI]
		endIf
	next
	
	// Atencao !! nao colocar round neste ponto, pois sempre o valor total
	//do BD6 deve ter 2 casas decimais
	//se por alguma razão o valor do bd6 esta com mais de 2 casas o contas
	//medicas esta mandando errado										
	if nVlrToBD6 <> nVlrToBDH
	
		nDif := nVlrToBDH - nVlrToBD6
		
		if nDif > 0 .and. nDif < 0.03
			
			BDH->(recLock("BDH",.f.))
				&(cLastCam) -= abs(nDif)
			BDH->(msUnLock())
			
		elseIf nDif < 0 .and. nDif > -0.03
		
			BDH->(recLock("BDH",.f.))
				&(cLastCam) += abs(nDif)
			BDH->(msUnLock())
			
		endIf
		
	endIf
	
	nVlrToBDH := 0
	aEval(aCampNum,{|x| iIf( !(allTrim(x) $ 'BDH_VLBRPA/BDH_VLCOPA'),( nVlrToBDH += &("BDH->"+x) ),0 ) } )
	
	if (BDH->BDH_VALOR <> 0 .and. BDH->BDH_INTERC == '1')
		if (nI := aScan(aErro,{|x| x[7]+x[5] == '02'+allTrim(str(BDH->(recno())))})) == 0
			aadd(aErro, { STR0072,; //"Tentativa de consolidacao de fator moderador como intercambio."
			BDH->(' ['+BDH_CODINT+'.'+BDH_CODEMP+'.'+BDH_MATRIC+'.'+BDH_TIPREG+'] '+BDH_ANOFT+'/'+BDH_MESFT+' ['+BDH_SEQPF+'] '),;
				transForm(nVlrToBDH,PLPMONEY_M),;
				transForm(nVlrToBD6,PLPMONEY_M),;
				allTrim(str(BDH->(recno()))),;
				cRecBD6,;
				'02' })//codigo do erro
		else
			aErro[nI][3] := transForm(nVlrToBDH,PLPMONEY_M)
			aErro[nI][4] := transForm(nVlrToBD6,PLPMONEY_M)
			aErro[nI][6] := cRecBD6
		endIf
	endIf
	
	if round(nVlrToBD6,2) <> round(nVlrToBDH,2) .and. getNewPar("MV_PLERCON","1") == "1"
	
		if (nI := aScan(aErro,{|x| x[7]+x[5] == '01'+allTrim(str(BDH->(recno())))})) == 0
	
			aadd(aErro, { 	STR0073,; //"Divergencia entre valores de participação financeira entre BDH e BD6."
							BDH->(' ['+BDH_CODINT+'.'+BDH_CODEMP+'.'+BDH_MATRIC+'.'+BDH_TIPREG+'] '+BDH_ANOFT+'/'+BDH_MESFT+' ['+BDH_SEQPF+'] '),;
							transForm(nVlrToBDH,PLPMONEY_M),;
							transForm(nVlrToBD6,PLPMONEY_M),;
							allTrim(str(BDH->(recno()))),;
							cRecBD6,;
							'01' })//codigo do erro
		else
		
			aErro[nI][3] := transForm(nVlrToBDH,PLPMONEY_M)
			aErro[nI][4] := transForm(nVlrToBD6,PLPMONEY_M)
			aErro[nI][6] := cRecBD6
			
		endIf
		
	else
		//-------------------------------------------------
		// Aqui se uma relacao BDH x BD6 estava errada ate que se consolidou   |
		//| um BD6 que corrigiu a relacao,o BDH nao mais deve ser considerado   |
		//| invalido, logo exclui ele do array												|
		//-------------------------------------------------
		if (nI := aScan(aErro,{|x| x[7]+x[5] == '01'+allTrim(str(BDH->(recno())))})) > 0
			nSize := len(aErro)
			aDel(aErro,nI)
			nSize--
			aSize(aErro,nSize)
		endIf
	endIf
	
endIf

eval(bRest)

return

/*/{Protheus.doc} PlDelCons
Deleta a consolidação realizada
@type function
@author Daher
@since 12.03.04
@version 1.0
/*/
function PlDelCons(aErro)
local nI := 0

if len(aErro) > 0
	Begin transaction
		for nI:=1 to len(aErro)
			
			BDH->(dbGoto(val(aErro[nI][5])))
			PLSM180Del() //limpa seqpf a partir de um bdh
			
			BDH->(recLock("BDH",.f.))
			BDH->(DbDelete())
			BDH->(msUnLock())
			
		next
	End transaction
	PLSCRIGEN(aErro,{ {STR0074,"@C",180},{STR0075,"@C",120},{STR0076,"@C",50},{STR0077,"@C",50},{"R_E_C_N_O_ BDH","@C",50},{"R_E_C_N_O_ BD6","@C",50} }, STR0078,nil,nil,nil,nil, nil,nil,"G",220) //"Critica"###"Chave BDH"###"Total BDH"###"Total BD6"###"  CRITICAS DE INTEGRIDADE NA CONSOLIDACAO, A CONSOLIDACAO DESTAS GUIAS FORAM EXCLUIDAS "
	
endIf

return

/*/{Protheus.doc} PLSA720IPD
@type function
@author TOTVS
@since 12.03.04
@version 1.0
/*/
function PLSA720IPD(lConDel)
local cRet

default lConDel := .t.

if Type("oBrwBD6") == "O"
	cRet := PLSINCRE("BD6_SEQUEN",oBrwBD6,lConDel)
else
	cRet := PLSINCRE("BD6_SEQUEN")
endIf

return(cRet)

/*/{Protheus.doc} PLSA720IP2
@type function
@author TOTVS
@since 12.03.04
@version 1.0
/*/
function PLSA720IP2()
local cRet

if Type("oBrwBD6") == "O"
	cRet := oBrwBD6:fieldGet("BD6_SEQUEN")
else
	cRet := "001"
endIf

return(cRet)

/*/{Protheus.doc} PLSA720VPR
@type function
@author TOTVS
@since 12.03.04
@version 1.0
/*/
function PLSA720VPR()
local lRet
local aVetTab
local aComEve
local cCodTab
local cPLSREGANVE  := getNewPar("MV_PLSRADP","1")
local dDatAnalise
local cCodLoc      	:= ''
local cCodEsp      	:= ''
local cCodRda      	:= ''
local cTipoGuia		:= ''

if existBlock("PLSDATAN")
	cPLSREGANVE := execBlock("PLSDATAN",.f.,.f.,{BCL->BCL_TIPGUI,cPLSREGANVE})
endIf

if Type('M->BE4_CODLOC')<> "U"
	cCodLoc := M->BE4_CODLOC
endIf
if Type('M->BD5_CODLOC')<> "U"
	cCodLoc := M->BD5_CODLOC
endIf
if Type('M->BD5_CODRDA')<> "U"
	cCodRda := M->BD5_CODRDA
endIf
if Type('M->BD5_TIPGUI')<> "U"
	cTipoGuia := M->BD5_TIPGUI
endIf

if Type('M->BE4_CODRDA')<> "U"
	cCodRda := M->BE4_CODRDA
endIf
if Type('M->BD5_CODESP')<> "U"
	cCodEsp := M->BD5_CODESP
endIf
if Type('M->BE4_CODESP')<> "U"
	cCodEsp := M->BE4_CODESP
endIf
if Type('M->BE4_TIPGUI')<> "U"
	cTipoGuia := M->BE4_TIPGUI
endIf

if cPLSREGANVE == "1" //data do evento
	if Type('M->BD6_DATPRO') == "D"
		dDatAnalise := M->BD6_DATPRO
		if empty(dDatAnalise)
			if Type('M->BD5_DATPRO') == "D"
				dDatAnalise := M->BD5_DATPRO
			elseIf Type('M->BE4_DATPRO') == "D"
				dDatAnalise := M->BE4_DATPRO
			endIf
		endIf
	elseIf Type('M->BD5_DATPRO') == "D"
		dDatAnalise := M->BD5_DATPRO
	elseIf Type('M->BE4_DATPRO') == "D"
		dDatAnalise := M->BE4_DATPRO
	else
		dDatAnalise := dDataBase
	endIf
	if empty(dDatAnalise)
		dDatAnalise := dDataBase
	endIf
else //data da mudanca de fase/valorizacao
	dDatAnalise := dDataBase
endIf

BR8->(dbSetOrder(1))
lRet := BR8->(msSeek(xFilial("BR8")+M->BD6_CODPAD+M->BD6_CODPRO))

if lRet
	if BR8->BR8_ANASIN == "1"
		//procura para ver se existe composicao
		if lRet
			aVetTab := PLSRETTAB(BR8->BR8_CODPAD,BR8->BR8_CODPSA,dDatAnalise,PLSINTPAD(),cCodRda,cCodEsp,"",cCodLoc,;
								nil,nil,nil,nil,nil,nil,nil,iIf(!empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(cTipoGuia=='04'))
			
			lRet := aVetTab[1]
			
			if lRet
				cCodTab   := aVetTab[3]
				
				aComEve  := PLSCOMEVE(cCodTab,BR8->BR8_CODPAD,BR8->BR8_CODPSA,PLSINTPAD(),dDatAnalise)
				
				lRet := len(aComEve) > 0
				if ! lRet
					Aviso( STR0086, ; //"Procedimento"
					STR0087,; //"Procedimento informado invalido (parametros de pagamento na TDE ou Operadora Padrao)."
					{ "Ok" }, 2 )
				endIf
			else
				Aviso( STR0086, ; //"Procedimento"
				STR0087,; //"Procedimento informado invalido (parametros de pagamento na TDE ou Operadora Padrao)."
				{ "Ok" }, 2 )
			endIf
		endIf
	else
		lRet := .f.
		Aviso( STR0086, ; //"Procedimento"
		STR0088,; //"O procedimento informado e sintetico. Nao pode ser digitado como movimento."
		{ "Ok" }, 2 )
	endIf
else
	Help("",1,"REGNOIS")
endIf

return(lRet)

/*/{Protheus.doc} PLSA720IMP
@type function
@author TOTVS
@since 12.03.04
@version 1.0
/*/
function PLSA720IMP()
local lRet    := .t.

//depois de um tempo retirar essa funcao.
//existe ainda por motivos de versao, p evitar NOFUNCW
lRet := PLSVLDNIMP(M->BD5_NUMIMP,M->BD5_CODRDA)

return(lRet)

/*/{Protheus.doc} PLSA720IPR
@type function
@author TOTVS
@since 12.03.04
@version 1.0
/*/
function PLSA720IPR(lNew)
local nOrdBD6   := BD6->(indexOrd())
local cCodPadP  := Space(len(BD6->BD6_CODPAD))
local cCodProP  := Space(len(BD6->BD6_CODPRO))
local cPtoEnt	:= ""

default lNew	:= .f.

//-------------------------------------------------
// Posiciona no item...
//-------------------------------------------------
if ! Inclui .and. BCI->BCI_TIPGUI == G_CONSULTA
	BD6->(dbSetOrder(1))
	BD6->(msSeek(xFilial("BD6")+BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV)))
	BD6->(dbSetOrder(nOrdBD6))
	cCodPadP := BD6->BD6_CODPAD
	cCodProP := BD6->BD6_CODPRO
endIf

if existBlock("PLS720PR")
	cPtoEnt := execBlock("PLS720PR",.f.,.f.)
	if ! empty(cPtoEnt)
		cCodProP := cPtoEnt
	endIf
endIf

return( iIf( lNew,{ cCodPadP,cCodProP },cCodProP ) )

/*/{Protheus.doc} PLSA720F3S
@type function
@author TOTVS
@since 12.03.04
@version 1.0
/*/
function PLSA720F3S()
local aDados := {}
local aCabec := { {STR0128,"@C",40}, {STR0129,"@C",40} , {STR0130,"@C",200 } } //"Sequencia"###"Codigo"###"Descricao"
local nFor
local aRet
local lOK := .f.

for nFor := 1 To len(oBrwBD6:aCols)
	if oBrwBD6:NotDel() .and. ;
			oBrwBD6:fieldGet("BD6_CODPAD",nFor)+oBrwBD6:fieldGet("BD6_CODPRO",nFor) <> M->BD6_CODPAD+M->BD6_CODPRO
		aadd(aDados,{oBrwBD6:fieldGet("BD6_SEQUEN",nFor),oBrwBD6:fieldGet("BD6_CODPRO",nFor),oBrwBD6:fieldGet("BD6_DESPRO",nFor)})
	endIf
next

if len(aDados) == 0
	Help("",1,"PLSA720FE2")
return
endIf

aRet := PLSCRIGEN(aDados,aCabec,STR0089,.f.) //"Selecione o Procedimento"

if aRet[1]
	BR8->(dbSetOrder(1))
	lOK := BR8->(msSeek(xFilial("BR8")+M->BD6_CODPAD+aDados[aRet[2],2]))
endIf

if lOk .and. BD6->(fieldPos("BD6_SEQREL")) > 0
	M->BD6_SEQREL := aDados[aRet[2],1]
endIf

return(lOK)

/*/{Protheus.doc} PLSA720F3R
@type function
@author TOTVS
@since 12.03.04
@version 1.0
/*/
function PLSA720F3R()
local nFor
local lRet := .f.

for nFor := 1 To len(oBrwBD6:aCols)
	if oBrwBD6:NotDel() .and. ;
			! empty(oBrwBD6:fieldGet("BD6_CODPRO",nFor)) .and. ;
			oBrwBD6:fieldGet("BD6_CODPRO",nFor) == M->BD6_PROREL
		lRet := .t.
		Exit
	endIf
next

//Caso nao exista o procedimento na guia ele busca na tabela padrao
if ! lRet
	BR8->(dbSetOrder(1))
	lRet := BR8->(msSeek(xFilial("BR8")+M->BD6_CODPAD+M->BD6_PROREL))
endIf

if ! lRet
	Help("",1,"PLSA720FE3")
endIf

return(lRet)

/*/{Protheus.doc} PLSA720B2
@type function
@author TOTVS
@since 30.11.20
@version 1.0
/*/
function PLSA720B2()
local cVar      := ReadVar()
local cConteudo := &(SubSTr(cVar,1,6)+"_BLOPAG")
local cDesBlo   := &(SubSTr(cVar,1,6)+"_DESBPG")
local cMotBlo   := &(SubSTr(cVar,1,6)+"_MOTBPG")
local nFor

if cConteudo == "1"
	if ! empty(cMotBlo)
		BCT->(dbSetOrder(1))
		BCT->(DbSeek(xFilial("BCT")+PLSINTPAD()+cMotBlo))
		cDesBlo := BCT->BCT_DESCRI
		&(SubStr(cVar,1,6)+"_DESBPG")  := cDesBlo
	endIf
else
	cDesBlo := Space(len(cDesBlo))
	cMotBlo := Space(len(cMotBlo))
	
	&(SubSTr(cVar,1,6)+"_DESBPG") := cDesBlo
	&(SubSTr(cVar,1,6)+"_MOTBPG") := cMotBlo
endIf

if Type("oBrwBD6") == "O"

	for nFor := 1 To len(oBrwBD6:aCols)
	
		oBrwBD6:fieldPut("BD6_BLOPAG",cConteudo,nFor)
		oBrwBD6:fieldPut("BD6_DESBPG",cDesBlo,nFor)
		oBrwBD6:fieldPut("BD6_MOTBPG",cMotBlo,nFor)
		
	next
	
	oBrwBD6:Refresh()
endIf

if Type("oBrwBD7") == "O"

	for nFor := 1 To len(oBrwBD7:aCols)
	
		oBrwBD7:fieldPut("BD7_BLOPAG",cConteudo,nFor)
		oBrwBD7:fieldPut("BD7_DESBLO",cDesBlo,nFor)
		oBrwBD7:fieldPut("BD7_MOTBLO",cMotBlo,nFor)
		
	next
	
	oBrwBD7:Refresh()
endIf

return .t.

/*/{Protheus.doc} PLSA720BPG
@type function
@author TOTVS
@since 12.03.04
@version 1.0
/*/
function PLSA720BPG()
local lRet := .t.
local nfor

if Type("oBrwBD7") == "O"
	for nFor := 1 To len(oBrwBD7:aCols)
		if M->BD6_SEQUEN == oBrwBD7:fieldGet("BD7_SEQUEN",nFor)
			
			oBrwBD7:fieldPut("BD7_BLOPAG",M->BD6_BLOPAG,nFor)
			
			if M->BD6_BLOPAG == "0"
				oBrwBD7:fieldPut("BD7_DESBLO","",nFor)
			else
				oBrwBD7:fieldPut("BD7_DESBLO",M->BD6_DESBPG,nFor)
			endIf
			
			if oBrwBD7:fieldPos("BD7_MOTBLO") > 0
				if M->BD6_BLOPAG == "0"
					oBrwBD7:fieldPut("BD7_MOTBLO","",nFor)
				else
					oBrwBD7:fieldPut("BD7_MOTBLO",M->BD6_MOTBPG,nFor)
				endIf
			endIf
			
		endIf
	next
endIf

return(lRet)

/*/{Protheus.doc} PLSA720NF
@type function
@author TOTVS
@since 12.03.04
@version 1.0
/*/
function PLSA720NF()
local lRet := .f.
local nfor

SD1->(dbSetOrder(1))
lRet := Vazio() .Or. SD1->(msSeek(xFilial("SD1")+allTrim(M->BD6_NF)))

if lRet
	M->BD6_VLRAPR := SD1->D1_CUSTO
	
	if Type("oBrwBD7") == "O"
	
		for nFor := 1 To len(oBrwBD7:aCols)
			oBrwBD7:fieldPut("BD7_BLOPAG","1",nFor)
		next
		
	endIf
	
else
	Help("",1,"REGNOIS")
endIf

return(lRet)

/*/{Protheus.doc} PLSBD7RDA
@type function
@author TOTVS
@since 12.03.04
@version 1.0
/*/
function PLSBD7RDA()
local cCodRdaOri := BCI->BCI_CODRDA
local cCodEspExe := BAX->BAX_CODESP
local aRetEspec
local cCodRdaGuia := &(readvar())

if Type('M->BD7_CODESP') == "C"
	aRetEspec := PLSGTESPP(cCodRdaGUia)
	M->BD7_CODESP := aRetEspec[1]
	M->BD7_DESESP := aRetEspec[2]
	lRefresh := .t.
endIf

return(.t.)

/*/{Protheus.doc} PLSVLLCBD5
Validacao do local de atendimento
@type function
@author tuliocesar
@since 13.05.05
@version 1.0
/*/
function PLSVLLCBD5(cAlias)
local aRetFun
local lRet := .t.

default cAlias := "BD5"

if ! empty( &('M->'+cAlias+'_LOCATE') )
	
	aRetFun := PLSVDLOCRD(&('M->'+cAlias+'_CODRDA'),&('M->'+cAlias+'_OPERDA'),&('M->'+cAlias+'_DATPRO'),Subs(&('M->'+cAlias+'_LOCATE'),1,3),"","")
	
	if ! aRetFun[1]
		lRet := .f.
		if len(aRetFun) >= 2
			PLSMOVCRI("3",{},aRetFun[2])
		endIf
	endIf
endIf

return(lRet)

/*/{Protheus.doc} PLSVLESBD5
Validacao da especialidade
@type function
@author tuliocesar
@since 13.05.05
@version 1.0
/*/
function PLSVLESBD5()
local aRetFun
local lRet := .t.
local nX
local nCodRDABD7 := ""

if ! empty(M->BD5_CODESP)
	
	aRetFun := PLSVDESPRD(M->BD5_CODRDA,M->BD5_OPERDA,Subs(M->BD5_LOCATE,1,3),M->BD5_CODESP,M->BD5_DATPRO,"","")
	
	if ! aRetFun[1]
		lRet := .f.
		Help("",1,"PLSA090ESP")
	endIf
endIf

//-------------------------------------------------
// Atualizando os campos de especialidade dos Eventos.
//-------------------------------------------------
if Type("oBrwBD6") <> "U" .and. Type("oBrwBD7") <> "U" .and. lRet
	
	nCodBD6 := Ascan(oBrwBD6:aHeader,{|X| allTrim(X[2]) == "BD6_CODESP"})
	nCodBD7	:= Ascan(oBrwBD7:aHeader,{|X| allTrim(X[2]) == "BD7_CODESP"})
	nEspBD7	:= Ascan(oBrwBD7:aHeader,{|X| allTrim(X[2]) == "BD7_DESESP"})
	nCodRDABD7	:= Ascan(oBrwBD7:aHeader, {|X| allTrim(X[2]) == "BD7_CODRDA"})
	
	if len(oBrwBD6:aCols) > 0 .and. nCodBD6 > 0
		for nX:= 1 to len(oBrwBD6:aCols)
			oBrwBD6:aCols[nX,nCodBD6] := iIf( !(empty(M->BD5_CODESP)) ,M->BD5_CODESP,Space(TamSX3("BD6_CODESP")[1]))
		next
		oBrwBD6:ForceRefresh()
		oBrwBD6:lAltered := .t.
	endIf
	
	if len(oBrwBD7:aCols) > 0 .and. (nCodBD7 > 0 .and. nEspBD7 > 0)
		for nX:= 1 to len(oBrwBD7:aCols)
			if allTrim(oBrwBD7:aCols[nX,nCodRDABD7]) == allTrim(M->BD5_CODRDA)
				oBrwBD7:aCols[nX,nCodBD7] := iIf(!(empty(M->BD5_CODESP)),M->BD5_CODESP,Space(TamSX3("BD7_CODESP")[1]))
				oBrwBD7:aCols[nX,nEspBD7] := iIf(!(empty(M->BD5_CODESP)),Posicione("BAQ",1,xFilial("BAQ")+BAX->BAX_CODINT+M->BD5_CODESP,"BAQ_DESCRI"),Space(TamSX3("BD7_DESESP")[1]))
			endIf
		next
		oBrwBD7:ForceRefresh()
		oBrwBD7:lAltered := .t.
	endIf
	
elseIf BD5->BD5_TIPGUI == "01" .and. !INCLUI //Na guia de consulta ele não tem (ou pode não ter) o objeto, então fazemos na mão. Solução passível de falha em caso de Alterar e cancelar, ajustar futuramente
	if M->BD5_CODESP <> BD5->BD5_CODESP
		BD6->(recLock("BD6", .f.))
		BD6->BD6_CODESP := M->BD5_CODESP
		BD6->BD6_DATPRO := M->BD5_DATPRO
		BD6->(msUnLock())
	endIf
endIf

return(lRet)

/*/{Protheus.doc} PLSA720VND
Tratamento de conversão de unidades
@type function
@author TOTVS
@since 12.03.04
@version 1.0
/*/
function PLSA720VND(cCodUnd)
local aConversao := {}
local nPos

//-------------------------------------------------
//Tratamento de conversão
//-------------------------------------------------
aConversao := { {"AUX","AUR"} , {"COP","COR"} , {"HM ","HMR"} , {"PA ","PAR"} , {"HM ","REA"}, {"HM ","PPM"}, {"FIL","FIL"},{"PA ","PAP"},{"PPM","REA"},{"DOP","DOP"},{"UCO","UCO"}  }

nPos := Ascan(aConversao,{|x| allTrim(x[2]) == allTrim(cCodUnd) })

if nPos > 0
	cCodUnd := aConversao[nPos,1]
else
	nPos := Ascan(aConversao,{|x| allTrim(x[1]) == allTrim(cCodUnd) })
	
	if nPos > 0
		cCodUnd := aConversao[nPos,2]
	else
		ConOut(STR0090+cCodUnd+STR0091)        //"Nao foi possivel converter a unidade "###" favor entrar em contato com o Desenvolvimento."
	endIf
endIf

return(cCodUnd)

/*/{Protheus.doc} PLSA720BOT
Exibe botoes para o tipo de guia consulta. Executado via BCL_FUNBOT no layout configurador PLS contas medicas
@type function
@author tuliocesar
@since 25.08.05
@version 1.0
/*/
function PLSA720Bot(aBot)
local aButtons := {}
local nOpc

default aBot := {}

if len(aBot) >= 1
	nOpc := aBot[1]
endIf

if Type('inclui') == "L" .and. ! Inclui
	aadd(aButtons,{"RELATORIO",{ || PLS720VITE("BD6",nOpc)  },STR0092}) //"Visualiza dados do evento"
	aadd(aButtons,{"RELATORIO",{ || PLS720VITE("BD7",nOpc)  },STR0093}) //"Visualiza dados da participacao do servico"
endIf

return(aButtons)

/*/{Protheus.doc} PLS720VITE
Visualiza dados do BD6/BD7 de uma guia de consulta
@type function
@author tuliocesar
@since 25.08.05
@version 1.0
/*/
function PLS720VITE(cAlias,nOpc)
local cChave     := xFilial(cAlias)+BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV)
local oDlg		 := nil
local oBrwBrowse := nil
local nFor		 := 0
local nAux		 := 0
local aCfgLay    := {}
local bOk        := { || oDlg:End() }
local aCampos    := {}
local aHeader    := {}
local aCols      := {}
local aVetTrab   := {}
local aButton	 := {}

default nOpc := K_Alterar

(cAlias)->(dbSetOrder(1))

if (cAlias)->(DbSeek(cChave))
	
	aCfgLay := PLSA500FIL(PLSINTPAD(),"02","1")
	
	for nFor := 1 To len(aCfgLay)
		if aCfgLay[nFor,1] == cAlias
			aCampos := aCfgLay[nFor,4]
		endIf
	next
	
	SX3->(dbSetOrder(2))
	for nAux := 1 To len(aCampos)
		
		SX3->(msSeek(aCampos[nAux]))
		
		if PLSCHKNIV(.t.)
			
			aadd(aHeader,{	X3TITULO(),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,;
							SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,;
							SX3->X3_ARQUIVO,SX3->X3_CONTEXT})
		endIf
		
	next
	
	Store COLS cAlias TO aCols FROM aHeader VETTRAB aVetTrab while cChave == xFilial(cAlias)+&(cAlias+"->"+cAlias+"_CODOPE")+&(cAlias+"->"+cAlias+"_CODLDP")+&(cAlias+"->"+cAlias+"_CODPEG")+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")
	
	DEFINE MSDIALOG oDlg TITLE PLSRetTit(cAlias) FROM 008.0,010.3 TO 034.4,100.3
	
	oBrwBrowse := TPLSBrw():New(030,005,350,195,nil,oDlg,nil,,nil,nil,nil,.t.,nil,.t.,nil,aHeader,aCols,.f.,cAlias,nOpc,PLSRetTit(cAlias),nil,nil,nil,aVetTrab,nil,nil,,,,,,,,,,.t.)
	
	ACTIVATE MSDIALOG oDlg ON INIT EnChoiceBar(oDlg,bOK,bOK,.f.)
	
	if nOpc == K_Alterar
		
		//Alimenta o campo virtual BD5_CODPRO com o novo código de procedimento
		if cAlias == "BD6"
			
			if BD6->(DbSeek(cChave)) .and. BD6->BD6_QUACOB  <> oBrwBrowse:fieldGet("BD6_QUACOB",1)
				oBrwBrowse:fieldPut("BD6_QUACOB",BD6->BD6_QUACOB)
			endIf
			
			if oBrwBrowse:fieldPos("BD6_CODPRO") > 0
				M->BD5_CODPRO := oBrwBrowse:fieldGet("BD6_CODPRO",1) 
			endIf
			
		endIf
		
		oBrwBrowse:Grava()
	endIf
	
else
	MsgStop(STR0094)    //"Nao foi encontrado o evento desta guia"
endIf

return

/*/{Protheus.doc} LimSEQPFGU
Limpa SEQPF das guias
@type function
@author tuliocesar
@since 25.08.05
@version 1.0
/*/
static function LimSEQPFGU(cAlias)

DbSelectArea(cAlias)

recLock(cAlias,.f.)
	&(cAlias+"->"+cAlias+"_SEQPF") := ""
msUnLock()

BD6->(dbSetOrder(1))
if BD6->(msSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))
	
	while ! BD6->(eof()) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))
		
		BD6->(recLock("BD6",.f.))
			BD6->BD6_SEQPF := ""
		BD6->(msUnLock())
		
		BD6->(dbSkip())
	endDo
	
endIf

return

/*/{Protheus.doc} PLS720GGL
@type function
@author tuliocesar
@since 13.10.05
@version 1.0
/*/
function PLS720GGL(cTipo)
local nRet       := 0
local nOrdBDX    := BDX->(indexOrd())
local nOrdBD7    := BD7->(indexOrd())
local lGloValor  := .f.
local nPerGloVlr := 0
local nVlrGloVlr := 0
local nVlrManTot := 0

if Type('cChaveACT') <> "C" //plsa500 nao atualizado, sair por seguranca... retirar apos um periodo
	
	if cTipo == "1"
		nRet := 100
	else
		nRet := M->BDX_VLRMAN
	endIf
	
	return(nRet)
	
endIf

BDX->(dbSetOrder(1))
if BDX->(DbSeek(xFilial("BDX")+cChaveACT+M->BDX_CODPAD+M->BDX_CODPRO+M->BDX_SEQUEN))
	
	while ! BDX->(eof()) .and. BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_CODPAD+BDX_CODPRO+BDX_SEQUEN) == xFilial("BDX")+cChaveACT+M->BDX_CODPAD+M->BDX_CODPRO+M->BDX_SEQUEN
		
		if BDX->BDX_CODGLO == __aCdCri049[1]
			lGloValor := .t.
			Exit
		endIf
		
	BDX->(dbSkip())
	endDo
	
endIf

if lGloValor

	BD7->(dbSetOrder(1))
	if BD7->(DbSeek(xFilial("BD7")+cChaveACT+M->BDX_SEQUEN))
	
		while ! BD7->(eof()) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == xFilial("BD7")+cChaveACT+M->BDX_SEQUEN
			
			if BD7->BD7_BLOPAG <> "1"
				nVlrManTot += BD7->BD7_VLRMAN
				nVlrGloVlr += BD7->BD7_VLRGLO
			endIf
			
			BD7->(dbSkip())
		endDo
	endIf
	
	nPerGloVlr := (nVlrGloVlr / nVlrManTot) * 100
	
endIf

if cTipo == "1"

	if ! lGloValor
		nRet := 100
	else
		nRet := nPerGloVlr
	endIf
	
else

	if ! lGloValor
		nRet := M->BDX_VLRMAN
	else
		nRet := nVlrGloVlr
	endIf
	
endIf

BDX->(dbSetOrder(nOrdBDX))
BDX->(dbGoto(nOrdBDX))

BD7->(dbSetOrder(nOrdBD7))
BD7->(dbGoto(nOrdBD7))

return(nRet)

/*/{Protheus.doc} PLS720ZCB
Limpa a composicao de cobranca de uma guia
@type function
@author tuliocesar
@since 13.10.05
@version 1.0
/*/
function PLS720ZCB(cTipo,cChaveGui,cAlias,lPosBD6)
local aAreaBD6		:= BD6->(getArea())
local lDoppler		:= .f.
local cTipoGuia		:= &(cAlias+"->"+cAlias+"_TIPGUI")

local lBD6_VLTXPG	:= BD6->(fieldPos("BD6_VLTXPG")) > 0
local lBD6_CNTCOP	:= BD6->(fieldPos("BD6_CNTCOP")) > 0
local lBD6_CDTBRC	:= BD6->(fieldPos("BD6_CDTBRC")) > 0
local lBD6_PAGRDA	:= BD6->(fieldPos("BD6_PAGRDA")) > 0
local lBD6_VRPRDA	:= BD6->(fieldPos("BD6_VRPRDA")) > 0
local lBD6_CONSFR	:= BD6->(fieldPos("BD6_CONSFR")) > 0
local lBD6_F_VLPF	:= BD6->(fieldPos("BD6_F_VLPF")) > 0
local lBD7_VLTXPG	:= BD7->(fieldPos("BD7_VLTXPG")) > 0
local lBD7_VTXPCT	:= BD7->(fieldPos("BD7_VTXPCT")) > 0
local lBD7_PRTXPG	:= BD7->(fieldPos("BD7_PRTXPG")) > 0
local lBD7_PRCHES	:= BD7->(fieldPos("BD7_PRCHES")) > 0
local lBD7_VLRTAD	:= BD7->(fieldPos("BD7_VLRTAD")) > 0
local lBD7_CODUNC	:= BD7->(fieldPos("BD7_CODUNC")) > 0
local lBD7_RFTDEC	:= BD7->(fieldPos("BD7_RFTDEC")) > 0
local lBD7_VLRBPF	:= BD7->(fieldPos("BD7_VLRBPF")) > 0

default lPosBD6	:= .f.

if BCL->BCL_TIPGUI <> cTipoGuia

	BCL->( dbSetOrder(1) )
	BCL->( msSeek(xFilial("BCL")+PLSINTPAD()+cTipoGuia) )

	if ! BCL->( Found() )
		Conout("SIGAPLS - "+STR0095+" ["+cChaveGui+"]") //"TipoGuia invalido Chave"
	endIf
	
endIf

BD6->( dbSetOrder(1) )
if BD6->( msSeek(xFilial("BD6")+cChaveGui) )
	
	while ! BD6->( eof() ) .and. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == xFilial("BD6") + cChaveGui
		
		lDoppler := ProcDop(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB)
		
		if lDoppler .and. cTipo <> "3"
			BD6->(dbSkip())
			Loop
		endIf
		
		BD6->(recLock("BD6",.f.))
		
		//Pagamento ou ambos...
		if cTipo $ "2,3" 
		
			BD6->BD6_VLRPAG := 0
			BD6->BD6_VLRMAN := 0
			BD6->BD6_VLRGLO := 0
			BD6->BD6_VLRBPR := 0
			BD6->BD6_CODTAB := ""
			BD6->BD6_PERHES := 0
			
			if lBD6_VLTXPG
				BD6->BD6_VLTXPG := 0
			endIf
			
		endIf
		
		if cTipo $ "1,3" //Cobranca ou ambos...
		
			BD6->BD6_VLRTAD := 0
			BD6->BD6_VLRPF  := 0
			BD6->BD6_VLRBPF := 0
			BD6->BD6_PERTAD := 0
			BD6->BD6_VLRTPF := 0
			BD6->BD6_ALIAPF := ""
			BD6->BD6_PERCOP := 0
			
			if lBD6_CNTCOP
				BD6->BD6_CNTCOP := ""
			endIf
			
			BD6->BD6_TPPF   := ""
			
			if lBD6_CDTBRC
				BD6->BD6_CDTBRC := ""
			endIf
			
			BD6->BD6_ALIATB := ""
			
			if lBD6_PAGRDA .and. lBD6_VRPRDA
				BD6->BD6_PAGRDA := ""
				BD6->BD6_VRPRDA := 0
			endIf
			
			if lBD6_CONSFR
			
				if lBD6_F_VLPF
					BD6->BD6_F_VLPF := 0
				endIf
				
				BD6->BD6_CONSFR := "0"
				BD6->BD6_F_VLOR := 0
				BD6->BD6_F_VFRA := 0
				BD6->BD6_F_PPER := 0
				BD6->BD6_F_TXOR := 0
				BD6->BD6_F_TOOR := 0
				BD6->BD6_F_POTX := 0
			endIf
			
		endIf
		BD6->(msUnLock())
		
		BD7->(dbSetOrder(1))
		if BD7->(msSeek(xFilial("BD7") + cChaveGui + BD6->BD6_SEQUEN))
			
			while ! BD7->(eof()) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == xFilial("BD7") + cChaveGui + BD6->BD6_SEQUEN
				
				if ! lDoppler
					
					BD7->(recLock("BD7",.f.))
					
					//Pagamento ou ambos...
					if cTipo $ "2,3" 
						BD7->BD7_VLRPAG := 0
						BD7->BD7_VLRMAN := 0
						BD7->BD7_VLRBPR := 0
						BD7->BD7_VLRGLO := 0
						BD7->BD7_COEFUT := 0
						BD7->BD7_PERCEN := 0
						BD7->BD7_PERHES := 0
						BD7->BD7_ALIAUS := ""
						BD7->BD7_DESERR := ""
						
						if lBD7_VLTXPG
							BD7->BD7_VLTXPG := 0
						endIf
						
						if lBD7_VTXPCT
							BD7->BD7_VTXPCT := 0
						endIf
						
						if lBD7_PRTXPG
							BD7->BD7_PRTXPG := 0
						endIf
						
					endIf
					
					//Cobranca ou ambos...
					if cTipo $ "1,3" 
					
						BD7->BD7_VLRTPF := 0
						BD7->BD7_COEFPF := 0
						BD7->BD7_TPCOPF := ""
						BD7->BD7_PERPF  := 0
					
						if lBD7_PRCHES
							BD7->BD7_PRCHES := 0
						endIf
					
						BD7->BD7_ALIPF  := ""
						BD7->BD7_FTMTPF := 0
						BD7->BD7_DESCRI := ""
						
						if lBD7_VLRTAD
							BD7->BD7_VLRTAD := 0
						endIf
						
						if lBD7_CODUNC
							BD7->BD7_CODUNC := ""
						endIf
						
						if lBD7_RFTDEC
							BD7->BD7_RFTDEC := 0
						endIf
						
						if lBD7_VLRBPF
							BD7->BD7_VLRBPF := 0
						endIf
						
					endIf
					
					BD7->(msUnLock())
					
				else
					BD7->(recLock("BD7",.f.))
						BD7->(DbDelete())
					BD7->(msUnLock())
				endIf
				
			BD7->(dbSkip())
			endDo
			
		endIf
		
		if lDoppler
			
			PLS720IBD7(&(cAlias+"->"+cAlias+"_PACOTE"),BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
						BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",BD6->BD6_SEQUEN,;
						BCL->BCL_CDORIT,BCL->BCL_TIPGUI,BD6->BD6_DATPRO)
		endIf
		
		
		//tratamento para fazer somente para o registro que esta posicionado
		if lPosBD6 
			exit
		endIf
		
	BD6->(dbSkip())
	endDo
	
endIf

BD6->(restArea(aAreaBD6))

return

/*/{Protheus.doc} ProcDop
Indica se o procedimento eh do tipo doppler
@type function
@author TOTVS
@since 13.10.05
@version 1.0
/*/
static function ProcDop(cCodPad,cCodPro,cCodTab)
local lRet    := .f.
local nOrdBD4 := BD4->(indexOrd())
local nRecBD4 := BD4->(recno())

if !empty(cCodTab)
	BD4->(dbSetOrder(1))
	lRet :=  BD4->(DbSeek(xFilial("BD4")+PLSINTPAD()+cCodTab+cCodPad+cCodPro+"DOP"))
endIf

if !lRet .and. !empty(BD6->BD6_PROREL)
	aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,;
						BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,BD6->BD6_SUBESP,BD6->(BD6_CODLOC+BD6_LOCAL),;
						BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"1","1",nil,nil,nil,nil,(BD6->BD6_TIPGUI==G_REEMBOLSO))
	if aCodTab[1]
		lRet :=  BD4->(DbSeek(xFilial("BD4")+PLSINTPAD()+aCodTab[3]+cCodPad+cCodPro+"DOP"))
	endIf
	
endIf

BD4->(dbGoto(nRecBD4))
BD4->(dbSetOrder(nOrdBD4))

return(lRet)



/*/{Protheus.doc} PLSA720UND
Indica as unidades equivalentes em tabelas diferentes
@type function
@author Daher
@since 03.07.05
@version 1.0
/*/
function PLSA720UND(cCodUnd)
local aConversao := {}
local aRet := {}
local nFor

aConversao := { ;
	{"AUX","AUR"}, {"COP","COR"}, {"COP","UCO"}, {"HM ","HMR"}, {"PA ","PAR"}, {"HM ","REA"}, ;
	{"HM ","PPM"}, {"FIL","FIL"}, {"PA ","PAP"}, {"PPM","REA"}, {"PPM","HMR"} }
//----------------------------------------------
// PL720AUND permite o usuario manipular/adicionar novos De-Paras entre participacoes
//----------------------------------------------
if existBlock("PL720AUND")
	aConversao := execBlock("PL720AUND",.f.,.f.,{aConversao})
endIf

for nFor := 1 To len(aConversao)
	if allTrim(aConversao[nFor,1]) == allTrim(cCodUnd)
		aadd(aRet,aConversao[nFor,2])
	endIf
	
	if allTrim(aConversao[nFor,2]) == allTrim(cCodUnd)
		aadd(aRet,aConversao[nFor,1])
	endIf
next

return(aRet)

/*/{Protheus.doc} PLCrProGen
Dada uma guia crio o proc generico nela. E necessario que o PLDADUSR foi carregado
@type function
@author Daher
@since 03.07.05
@version 1.0
/*/
function PLCrProGen(aChaUlGu,cCodPro,cAuxDat,cSequen,nVia,nRgGrImp,cLote,cNota,lConverProc,cUniOri)
local cAlias    := ""
local cChave    := ""
local nForCpo   := 1
local cMacro    := ""
local cCampoOri := ""
local aCposPad  := {}
local dDataPro  := stod("")
local cGrpEmpInt:= getNewPar("MV_PLSGEIN","0050")
local aCodTab   := {}
local lAjusBR8  := .f.
local aCpoNiv   := {}
local nFor		:= 1
local aDadUsr   := PLSGETUSR()
local cCodPla   := if(len(aDadUsr)>=11,aDadUsr[11],BA3->BA3_CODPLA)

default cCodPro := ""
default cAuxDat := ""
default cSequen := ""
default nVia    := 1
default nRgGrImp:= 1
default cLote   := ""
default cNota   := ""
default lConverProc := .f.
default cUniOri := PlsIntPad()

if !empty(cAuxDat)
	dDataPro := ctod(subs(cAuxDat,9,2)+"/"+subs(cAuxDat,6,2)+"/"+subs(cAuxDat,1,4))
endIf
if len(aChaUlGu) >= 2
	
	lAjusBR8 := PLBusProTab(cCodPro,.t.,cAuxDat,dDataPro,lConverProc,cUniOri)
	
	cAlias   := aChaUlGu[1]
	cChave   := aChaUlGu[2]
	aCposPad := eval( { || DbSelectArea(cAlias), DbStruct() })
	dbSetOrder(1)
	DbSeek(xFilial(cAlias)+cChave)
	
	aCpoNiv := PLSUpCpoNv(BR8->BR8_CODPAD,BR8->BR8_CODPSA,"BD6")
	
	for nFor := 1 To len(aCpoNiv)
		&(aCpoNiv[nFor,1]) := (aCpoNiv[nFor,2])
	next
	
	BD6->(recLock("BD6",.t.))
	
	for nForCpo := 1 To len(aCposPad)
		cMacro := ("BD6->BD6_"+Subs(aCposPad[nForCpo,1],5,10))
		if Type(cMacro) <> "U"
			cCampoOri := cAlias+"->"+cAlias+"_"+Subs(aCposPad[nForCpo,1],5,10)
			&(cMacro) := &(cCampoOri)
		endIf
	next
	
	BD6->BD6_FILIAL := xFilial("BD6")
	BD6->BD6_CODPLA := cCodPla
	BD6->BD6_TPGRV  := "4"
	BD6->BD6_CODPAD := BR8->BR8_CODPAD
	BD6->BD6_CODPRO := BR8->BR8_CODPSA
	BD6->BD6_DESPRO := BR8->BR8_DESCRI
	BD6->BD6_ORIMOV := &(cAlias+"->"+cAlias+"_ORIMOV")
	BD6->BD6_NIVEL  := BR8->BR8_NIVEL
	BD6->BD6_STATUS := "1"
	BD6->BD6_MODCOB := BA3->BA3_MODPAG
	BD6->BD6_TIPUSR := if(BG9->BG9_TIPO=="1",BA3->BA3_TIPOUS,if(BQC->BQC_ENTFIL=="1","3",BA3->BA3_TIPOUS))
	BD6->BD6_INTERC := if(BA3->BA3_CODEMP == cGrpEmpInt,"1","0")
	BD6->BD6_TIPINT := if(BA3->BA3_CODEMP == cGrpEmpInt,BT5->BT5_TIPOIN,"0")
	BD6->BD6_OPEORI := BA1->BA1_OPEORI
	BD6->BD6_CHVNIV := ""
	BD6->BD6_NIVAUT := ""
	BD6->BD6_SEQIMP := cSequen
	BD6->BD6_SEQUEN := "001" //sempre soh tem 1 proc
	
	PLSPOSGLO(PLSINTPAD(),__aCdCri222[1],__aCdCri222[2])

	BD6->BD6_BLOPAG := "1"   //nunca pago o proc generico
	BD6->BD6_MOTBPG := __aCdCri222
	BD6->BD6_DESBPG := PLSBCTDESC()
	
	aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,;
						 BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,BD6->BD6_SUBESP,BD6->(BD6_CODLOC+BD6_LOCAL),;
						 BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"1","1",nil,iIf(!empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(BD6->BD6_TIPGUI==G_REEMBOLSO))
	
	if aCodTab[1]
		BD6->BD6_CODTAB := aCodTab[3]
		BD6->BD6_ALIATB := aCodTab[4]
	endIf
	
	BD6->BD6_DATPRO := dDataPro
	BD6->BD6_VIA    := strZero(Val(nVia),1)
	
	if BD6->BD6_VIA >= "1"
		
		BGR->(dbSetOrder(2))
		if BGR->(msSeek(xFilial("BGR")+PLSINTPAD()+BD6->BD6_VIA))
		
			BD6->BD6_PROCCI := "1" //Somente pelo fato de vir como via de acesso
			BD6->BD6_PERVIA := BGR->BGR_PERC
		
		else
		
			BGR->(dbSetOrder(1))
			if BGR->(msSeek(xFilial("BGR")+PLSINTPAD()+BD6->BD6_VIA))
				BD6->BD6_PROCCI := "1" //Somente pelo fato de vir como via de acesso
				BD6->BD6_PERVIA := BGR->BGR_PERC
			endIf
		
		endIf
		
	endIf
	
	if lAjusBR8
		BD6->BD6_CODERR := cCodPro
	endIf
	
	if     nRgGrImp == 1
		BD6->BD6_NUMIMP := Subs(cLote,4,5)+cNota
	elseIf nRgGrImp == 2
		BD6->BD6_NUMIMP := cNota
	elseIf nRgGrImp == 3
		BD6->BD6_NUMIMP := cUniOri+cNota
	endIf
	
	BD6->(msUnLock())
	
	PLS720IBD7(&(cAlias+"->"+cAlias+"_PACOTE"),BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
				BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",BD6->BD6_SEQUEN,;
				&(cAlias+"->"+cAlias+"_ORIMOV"),BD6->BD6_TIPGUI,BD6->BD6_DATPRO,nil,nil,"1")
	
endIf

return

/*/{Protheus.doc} PLBusProTab
@type function
@author daher
@since 01.06.05
@version 1.0
/*/
function PLBusProTab(cCodSer,lChkGen,cAuxDat,dDatPro,lConverProc,cUniOri,cCodProGen,cCodPadCon,cCodPad)
local lAjusBR8      := .f.
local lFoundBR8     := .f.
local lFindDePa     := .f.

default cAuxDat     := ""  //PLSA500GCF("R504","DT_SERVICO")
default dDatPro     := stod(cAuxDat)
default lConverProc := .f.
default cCodPadCon  := ""
default cUniOri     := PlsIntPad()
default cCodSer     := ""
default cCodProGen  := cCodSer
default cCodPad	  := ""

if valType(cCodPadCon) <> "C"
	cCodPadCon := ""
endIf

if valType(cCodSer) <> "C"
	cCodSer := ""
endIf

//lConverProc  se converte ou nao...
if lConverProc
	BW0->(dbSetOrder(1))
	if BW0->(DbSeek(xFilial("BW0")+cCodPadCon+cCodSer))
		cCodSer := Subs(allTrim(BW0->BW0_CODPR2),1,8)
	else
		SIX->(dbSetOrder(1))
		if SIX->(DbSeek("BW02"))
			BW0->(dbSetOrder(2))
			if BW0->(DbSeek(xFilial("BW0")+cCodPadCon+cCodSer))
				cCodSer := Subs(allTrim(BW0->BW0_CODPR1),1,8)
			endIf
		else
			Conout("SIGAPLS - "+STR0096) //"Favor entrar em contato com o suporte para criar indice 2 do arquivo BW0."
		endIf
	endIf
endIf

//Ponto de Entrada para troca do Procedimento
if existBlock("PLS500PSA")
	cCodSer := execBlock("PLS500PSA",.f.,.f.,{cCodSer,cUniOri,dDatPro,BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)})
endIf

if !empty(cCodPad)
	BR8->(dbSetOrder(1))
	lFoundBR8 := BR8->(msSeek(xFilial("BR8")+cCodPad+cCodSer))
endIf

if ! lFoundBR8
	BR8->(dbSetOrder(3))
	lFoundBR8 := BR8->(msSeek(xFilial("BR8")+cCodSer))
endIf

if ! lFoundBR8
	//-------------------------------------------------
	// Implementada opcao de vigencias para o De/Para Intercambio
	//-------------------------------------------------
	if PlsAliasExi("B1M")
		PLDeParINT(cCodPad,cCodSer,dDatPro,@lFindDePa,"R")
		if lFindDePa
			BR8->(dbSetOrder(1))
			lFoundBR8 := BR8->(msSeek(xFilial("BR8")+B1M->(B1M_CODPAD+B1M_CODPSA)))
		endIf
	endIf
	if !lFoundBR8
		BR8->(dbSetOrder(5))
		lFoundBR8 := BR8->(msSeek(xFilial("BR8")+cCodSer))
	endIf
endIf

if ! lFoundBR8
	BR8->(dbSetOrder(3))
	lFoundBR8 := BR8->(msSeek(xFilial("BR8")+cCodSer))
endIf

if existBlock("PLS500PR")
	lFoundBR8 := execBlock("PLS500PR",.f.,.f.,{lFoundBR8,cCodSer})
endIf

if lChkGen .and. ! lFoundBR8
	BR8->(dbSetOrder(3))
	lFoundBR8 := BR8->(msSeek(xFilial("BR8")+cCodProGen))
	lAjusBR8  := .t.
endIf

return(lAjusBR8)

/*/{Protheus.doc} PlPagNaRDA
@type function
@author Daher
@since 20.02.06
@version 1.0
/*/
function PlPagNaRDA(lBD6_PAGRDA,lBD6_VRPRDA)
local nVlrTot   := 0
local nSomaPerc := 0
local nRecBD7	:= 0
local lPagAlgum := .f.

default lBD6_PAGRDA := BD6->(fieldPos("BD6_PAGRDA")) > 0
default lBD6_VRPRDA := BD6->(fieldPos("BD6_VRPRDA")) > 0

if lBD6_PAGRDA .and. lBD6_VRPRDA .and. BD6->BD6_PAGRDA == "1"
	
	nVlrTot := 0
	
	BD7->(dbSetOrder(1))
	if BD7->(msSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
	
		while ! BD7->(eof()) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
				xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
			
			if BD7->BD7_VLRPAG > 0
			
				BD7->(recLock("BD7",.f.))
					
					BD7->BD7_VLRPAG := BD7->BD7_VLRPAG - ( (BD6->BD6_VRPRDA * BD7->BD7_PERCEN) / 100 )
					BD7->BD7_VLRGLO += ( (BD6->BD6_VRPRDA * BD7->BD7_PERCEN) / 100 )
					
				BD7->(msUnLock())
				
			endIf
			
			nVlrTot += BD7->BD7_VLRPAG
			
		BD7->(dbSkip())
		endDo
		
	endIf
	
	BD7->(dbSetOrder(1))
	
	nSomaPerc := 0
	lPagAlgum := .f.
	
	if BD7->(msSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
	
		while ! BD7->(eof()) .and. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
				xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
			
			BD7->(recLock("BD7",.f.))
			
			BD7->BD7_PERCEN := ( BD7->BD7_VLRPAG  / nVlrTot ) * 100
			
			nSomaPerc += BD7->BD7_PERCEN
			
			BD7->(msUnLock())
			
			if ! lPagAlgum .and. BD7->BD7_BLOPAG <> "1"
				lPagAlgum := .t.
			endIf
			
			nRecBD7 := BD7->(recno())
			
		BD7->(dbSkip())
		endDo

		// Minha margem de erro eh no maximo 1 porcento, mais que isso eh erro controlado															 
		if nSomaPerc <> 100
			
			BD7->(dbGoto(nRecBD7))
			
			BD7->(recLock("BD7",.f.))
				BD7->BD7_PERCEN += (100 - nSomaPerc)
			BD7->(msUnLock())
			
		endIf
		
	endIf
	
endIf

return {nVlrTot,nSomaPerc,lPagAlgum}

/*/{Protheus.doc} P720NewBDX
Remonta a glosa a partir de um BDX (Glosas)
@type function
@author Daher
@since 09.08.06
@version 1.0
/*/
function P720NewBDX(aCri, cAlias, lHelp)
local aItensGlo 	:= {}
local cChaveProc	:= BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_CODPAD+BD6_CODPRO+BD6_SEQUEN)
local cFase			:= &(cAlias+"->"+cAlias+"_FASE")
local cTipo			:= RETORNAFASE
local lFlag 		:= .f.
local lProcRev		:= .t.
local nOrdBD6   	:= BD6->(indexOrd())
local nRecBD6   	:= BD6->(recno())
local bRest			:= {|| BD6->(dbSetOrder(nOrdBD6)), BD6->(dbGoto(nRecBD6)) }
local lBDX_VLRGTX	:= BDX->( fieldPos("BDX_VLRGTX") ) > 0
local lBDX_VLTXPG 	:= BDX->( fieldPos("BDX_VLTXPG") ) > 0

BCL->(dbSetOrder(1))
BCL->(msSeek(xFilial("BCL")+BD6->(BD6_CODOPE+BD6_TIPGUI) ))

BDX->(dbSetOrder(1))
if BDX->(msSeek(xFilial("BDX")+cChaveProc))

	while !BDX->(eof()) .and. BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_CODPAD+BDX_CODPRO+BDX_SEQUEN) == xFilial("BDX")+cChaveProc .and. !lFlag
		
		if BDX->BDX_TIPREG == '1' .and. !empty(BDX->BDX_ACAO)
		
			//verifica se e glosa de valor contratado e se e a mesma glosa existente
			if BDX->BDX_CODGLO == __aCdCri049[1] .and. aScan(aCri[2], {|x| x[1] == __aCdCri049[1]}) > 0
			 
				if aCri[3] == BDX->BDX_VLRPAG .and. aCri[5] == BDX->BDX_VLRMAN
					
					aCri[1] := .t.
					aCri[2] := {}
					aCri[3] := 0
					aCri[4] := 0
					aCri[5] := 0
					
				//neste ponto houve troca de valores ao revalorar e existe inconsistencia entre contratao e apresenado
				//vai retorna a fase da guia.	
				else
					
					cFase 	 := DIGITACAO
					lFlag 	 := .f.
					lProcRev := .f.
					
					exit
						
				endIf
				
			endIf
			
			if aScan(aItensGlo,{|x| x[1] == BDX->BDX_SEQUEN .and. ( x[2] <> BDX->BDX_VLRMAN .or. x[3] <> BDX->BDX_VLRGLO ) }) == 0
				
				aadd(aItensGlo,{BDX->BDX_SEQUEN,;												//01
								BDX->BDX_VLRMAN,;												//02
								BDX->BDX_VLRGLO,;												//03
								BDX->BDX_ACAOTX,;						 						//04
								iIf(lBDX_VLRGTX, BDX->BDX_VLRGTX, 0),; 							//05
								0,; 															//06
								iIf(empty(BDX->BDX_ACAO), BDX->BDX_GLACAO, BDX->BDX_ACAO),;		//07
								iIf(empty(BDX->BDX_ACAO), "2", "1"),;							//08 
								BDX->BDX_CODTPA,; 												//09
								BDX->BDX_QTDGLO,; 	   											//10
								BDX->BDX_TIPREG,;												//11
								BDX->BDX_CODGLO,;												//12
								BDX->BDX_VLRPAG,;												//13
								BDX->BDX_PERGLO,;												//14
								iIf(lBDX_VLTXPG,BDX->BDX_VLTXPG,0)})							//15							
				
			else
				
				aadd(aCri[2],{__aCdCri032[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
				aadd(aCri[2],{""   ,STR0097  ,"","","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Divergencia entre campos de valor de um mesmo BDX"
				aadd(aCri[2],{""   ,STR0098  ,"","","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Exclua pelo menos um BDX divergente"
				aadd(aCri[2],{""   ,STR0099  ,"","","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})  //"Solicite uma atualizacao do PLSMCTMD,PLSA720 e PLSA500"
				
				lFlag := .t.
				
			endIf
			
		endIf	
		
	BDX->(dbSkip())
	endDo
	
	if !lFlag
		PLSXMUDFAS(cAlias,cTipo,"",BCL->BCL_TIPGUI,ctod(""),.f.,cFase,nil,nil,.t.,aItensGlo,nil,nil,nil,nil,lProcRev,BD6->(recno()))
	endIf
	
endIf

eval(bRest)

return

/*/{Protheus.doc} PlMonQtPer
Monta a quantidade X percentual no BD6.
@type function
@author Daher
@since 29.04.06
@version 1.0
/*/
function PlMonQtPer(cCodSeq,cCodPad,cCodPro,nQtdPro,lMemory,cChaveGui,dDatPro,lValid,lAtend,oBrwPro,nPosBD6,cCodRda,cCodLoc)
local nQtdBD6 		:= 0
local nQtdBE2 		:= 0
local aNiveis 		:= PLSESPNIV(cCodPad)
local nNiveis 		:= (aNiveis[1])
local nForBD6       := 0
local cCodAuBD6 	:= ""
local cCodAuBE2 	:= ""
local cChaveBD6 	:= ""
local cChaveBE2 	:= ""
local cCodAux   	:= ""
local cChave    	:= ""
local nProQtd 		:= 1
local aBL0			:= {}
local nFor          := 0
local nI            := 0
local nRecBD6 		:= BD6->(recno())
local nOrdBD6 		:= BD6->(indexOrd())
local nRecBR8 		:= BR8->(recno())
local nOrdBR8 		:= BR8->(indexOrd())
local aRet 	  		:= {}
local nForBE2       := 0
local cIntPad      	:= PLSINTPAD()
local lRet         	:= .f.
local cPortePri    	:= "" //Porte Principal cCodPro
local cPorte       	:= "" //Porte do procedimento que está sendo comprarado
local lProcIgual   	:= .f.
local lSeqProcIgual	:= .f.
local cSeqPri      	:= ""
local nQtdPri      	:= 0
local cBusca       	:= ""
local cMacro       	:= ""
local cMacro1      	:= ""
local nForBD6Ate   	:= 0
local nForBE2Ate   	:= 0
local cAltPerc     	:= getNewPar("MV_PLALPER","0")
local lBR8QtdPer    := BR8->(fieldPos("BR8_QTDPER")) > 0
local lBD6DatPro    := BD6->(fieldPos("BD6_DATPRO")) > 0
local lReembolso		:= (BD6->BD6_TIPGUI==G_REEMBOLSO)
local aVetTab      	:= {}
local cCodTab      	:= ""
default cChaveGui  	:= ""
default dDatPro    	:= stod("")
default lValid     	:= .f.
default lAtend     	:= .f.
default nPosBD6   	:= 0
default cCodRda     := ""
default cCodLoc     := ""

if nOrdBR8 <> 1
	BR8->(dbSetOrder(1))
endIf

BR8->(msSeek(xFilial("BR8")+cCodPad+cCodPro))

aVetTab := PLSRETTAB(BR8->BR8_CODPAD,BR8->BR8_CODPSA,iIf(empty(dDatPro),BD6->BD6_DATPRO,dDatPro),cIntPad,cCodRda,"","",cCodLoc,,,,,,,,iIf(!empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),,,lReembolso)

lRet := aVetTab[1]
if lRet
	cCodTab   := aVetTab[3]
endIf
//pega o porte procedimento principal para comparar com todos os outros
//se retornar vazio o procedimento nao tem porte
cPortePri:=PLRETPORTE(cCodPad,cCodPro,cIntPad,cCodTab,dDatPro)

if !SIX->(msSeek("BL03"))
	if  lBR8QtdPer .and. BR8->BR8_QTDPER == "1"
		BL0->(dbSetOrder(1))
		if BL0->(msSeek(xFilial("BL0")+cCodPad+cCodPro))
			while ! BL0->(eof()) .and. BL0->(BL0_FILIAL+BL0_CODPAD+BL0_CODPSA) == xFilial("BL0")+cCodPad+cCodPro
				
				if nQtdPro >= BL0->BL0_QTD
					cMacro := ("M->BD6_QTD"+allTrim(str(BL0->BL0_QTD)))
					&cMacro := BL0->BL0_QTD
					
					cMacro := ("M->BD6_PERC"+allTrim(str(BL0->BL0_QTD)))
					&cMacro := BL0->BL0_PERC
					
					BL0->(aadd(aRet,{BL0_TIPO,BL0_QTD,BL0_PERC}))
				endIf
				BL0->(dbSkip())
			endDo
		endIf
	endIf
elseIf lBR8QtdPer .and. BR8->BR8_QTDPER == "1"
	
	if lMemory .and. Type("oBrwBD6") <> "U"
		lBrw6DtPro := oBrwBD6:fieldPos("BD6_DATPRO") > 0
	endIf
	
	for nFor := 1 To nNiveis
		
		if nFor == 1
			cChave  := xFilial("BL0")+cCodPad+cCodPro
		else
			cCodAux := Subs(cCodPro,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])
			cCodAux := cCodAux+Space(len(BL0->BL0_CDNV01)-len(cCodAux))+aNiveis[2,(nFor-1),3]
			cChave  := xFilial("BL0")+cCodPad+cCodAux
		endIf
		
		BL0->(dbSetOrder(nFor))
		if BL0->(msSeek(cChave))
			
			if lMemory
				if ! lAtend
					if val(M->BD6_SEQUEN) >len(oBrwBD6:aCols) .and. !empty(cPortePri)
						nForBD6Ate:=len(oBrwBD6:aCols)+1   // pega o da memoria
					else
						nForBD6Ate:=len(oBrwBD6:aCols)
					endIf
					
					for nForBD6:= 1 to nForBD6Ate
						
						if nForBD6Ate <> 1
							if  empty(cPortePri) .OR. nForBD6 <> nForBD6Ate
								// se o campo QTDPER do BR8 nao estiver marcado como Sim
								if BR8->(msSeek(xFilial("BR8")+oBrwBD6:fieldGet("BD6_CODPAD",nForBD6)+oBrwBD6:fieldGet("BD6_CODPRO",nForBD6))) .and.;
										BR8->BR8_QTDPER <> "1"
									Loop
								endIf
							endIf
						endIf
						
						if !empty(cPortePri) .and. nForBD6 == nForBD6Ate
							
							lRet:=.f.
							aVetTab := PLSRETTAB(M->BD6_CODPAD,M->BD6_CODPRO,dDatPro,cIntPad,"","","","",,,,,,,,iIf(!empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),,,lReembolso)
							
							lRet := aVetTab[1]
							if lRet
								cCodTab   := aVetTab[3]
							endIf
							cPorte:=PLRETPORTE(M->BD6_CODPAD,M->BD6_CODPRO,cIntPad,cCodTab,dDatPro)
							
							if nFor == 1
								cChaveBD6 := xFilial("BD6")+ M->BD6_CODPAD+M->BD6_CODPRO
							else
								cCodAuBD6 := Subs(M->BD6_CODPRO,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])
								cCodAuBD6 := cCodAuBD6+Space(len(BL0->BL0_CDNV01)-len(cCodAuBD6))+aNiveis[2,(nFor-1),3]
								cChaveBD6 := xFilial("BD6")+M->BD6_CODPAD+cCodAuBD6
							endIf
							
							if lBD6DatPro
								//Quando for comparar com o conteudo da memoria
								if cChave+dtos(dDatPro) == cChaveBD6+dtos(M->BD6_DATPRO)
									
									if !empty(cPortePri) .and. !empty(cPorte)
										
										if cPortePri <= cPorte
											
											if cCodPad+cCodPro+cCodSeq = M->BD6_CODPAD+M->BD6_CODPRO+M->BD6_SEQUEN

												lSeqProcIgual  	:= .t.
												cSeqPri 		:= M->BD6_SEQUEN
												nQtdPri 		:= M->BD6_QTDPRO
												
											else
												// se existir outro procedimento igual, mas sequencia diferente
												if cCodPad+cCodPro = M->BD6_CODPAD+M->BD6_CODPRO
												
													lProcIgual:= .t.
													
													if cCodSeq > M->BD6_SEQUEN
		
														nQtdBD6 += M->BD6_QTDPRO

													endIf
												else

													nQtdBD6 += M->BD6_QTDPRO
												
												endIf
											endIf
											
										endIf
										
									else
										
										if cCodSeq > M->BD6_SEQUEN
											
											nQtdBD6 += M->BD6_QTDPRO
										
										endIf
										
									endIf
									
								endIf
							// se NAO existir o DATPRO
							else
								
								if cChave == cChaveBD6
									
									if !empty(cPortePri) .and. !empty(cPorte)
										
										if cPortePri <= cPorte
											
											if cCodPad+cCodPro+cCodSeq = M->BD6_CODPAD+M->BD6_CODPRO+M->BD6_SEQUEN
												
												lSeqProcIgual  	:= .t.
												cSeqPri 		:= M->BD6_SEQUEN
												nQtdPri 		:= M->BD6_QTDPRO
												
											else
											
												// se existir outro procedimento igual, mas sequencia diferente
												if cCodPad+cCodPro = M->BD6_CODPAD+M->BD6_CODPRO

													lProcIgual := .t.

													if cCodSeq >= M->BD6_SEQUEN
													
														nQtdBD6 += M->BD6_QTDPRO

													endIf
												else
													nQtdBD6 += M->BD6_QTDPRO
												endIf
												
											endIf
											
										endIf
										
									else
										
										if cCodSeq > M->BD6_SEQUEN
											
											nQtdBD6 += M->BD6_QTDPRO
										
										endIf
										
									endIf
									
								endIf
								
							endIf
							
						else
							
							//se o procedimento principal tem porte, pega o porte do procedimento a comparar
							if !empty(cPortePri)
								lRet := .f.
								aVetTab := PLSRETTAB(oBrwBD6:fieldGet("BD6_CODPAD",nForBD6),oBrwBD6:fieldGet("BD6_CODPRO",nForBD6),dDatPro,cIntPad,"","","","",,,,,,,,,,,lReembolso)
								lRet := aVetTab[1]
								if lRet
									cCodTab   := aVetTab[3]
								endIf
								cPorte:=PLRETPORTE(oBrwBD6:fieldGet("BD6_CODPAD",nForBD6),oBrwBD6:fieldGet("BD6_CODPRO",nForBD6),cIntPad,cCodTab,dDatPro)
							endIf
							
							if nFor == 1
								cChaveBD6 := xFilial("BD6")+oBrwBD6:fieldGet("BD6_CODPAD",nForBD6)+oBrwBD6:fieldGet("BD6_CODPRO",nForBD6)
							else
								cCodAuBD6 := Subs(oBrwBD6:fieldGet("BD6_CODPRO",nForBD6),aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])
								cCodAuBD6 := cCodAuBD6+Space(len(BL0->BL0_CDNV01)-len(cCodAuBD6))+aNiveis[2,(nFor-1),3]
								cChaveBD6 := xFilial("BD6")+oBrwBD6:fieldGet("BD6_CODPAD",nForBD6)+cCodAuBD6
							endIf
							
							if lBrw6DtPro
								if cChave+dtos(dDatPro) == cChaveBD6+dtos(oBrwBD6:fieldGet("BD6_DATPRO",nForBD6)) .and. !oBrwBD6:IsDeleted(nForBD6)
									// verifica se irá usar regra de Porte ( maior porte )
									// se o principal e o que irá comparar tem porte, usar regra
									if !empty(cPortePri) .and. !empty(cPorte)
										//compara os portes dos procedimentos
										if cPortePri <= cPorte
											// sempre tera pelo menos um procedimento e sequencias iguais, pois ele compara com ele mesmo
											if cCodPad+cCodPro+cCodSeq = oBrwBD6:fieldGet("BD6_CODPAD",nForBD6)+oBrwBD6:fieldGet("BD6_CODPRO",nForBD6)+oBrwBD6:fieldGet("BD6_SEQUEN",nForBD6)
												
												lSeqProcIgual  	:= .t.
												cSeqPri 		:= oBrwBD6:fieldGet("BD6_SEQUEN",nForBD6)
												
												nQtdPri += oBrwBD6:fieldGet("BD6_QTDPRO",nForBD6)
												
											else
												// se existir outro procedimento igual, mas sequencia diferente
												if cCodPad+cCodPro = oBrwBD6:fieldGet("BD6_CODPAD",nForBD6)+oBrwBD6:fieldGet("BD6_CODPRO",nForBD6)
												
													lProcIgual:= .t.
												
													if cCodSeq >= oBrwBD6:fieldGet("BD6_SEQUEN",nForBD6)
														nQtdBD6 += oBrwBD6:fieldGet("BD6_QTDPRO",nForBD6)
													endIf
												else
													nQtdBD6 += oBrwBD6:fieldGet("BD6_QTDPRO",nForBD6)
												endIf
											endIf
											
										endIf
									//verifica regra normal sem porte ( por sequencia de inclusão )
									else
									
										if cCodSeq > oBrwBD6:fieldGet("BD6_SEQUEN",nForBD6)
											nQtdBD6 += oBrwBD6:fieldGet("BD6_QTDPRO",nForBD6)
										endIf
										
									endIf
									
								endIf
								
							// qdo nao existir o BD6_DATPRO
							else
								if cChave == cChaveBD6 .and. !oBrwBD6:IsDeleted(nForBD6)
									// verifica se irá usar regra de Porte ( maior porte )
									// se o principal e o que irá comparar tem porte, usar regra
									if !empty(cPortePri) .and. !empty(cPorte)
										//compara os portes dos procedimentos
										if cPortePri <= cPorte
											// sempre tera pelo menos um procedimento e sequencias iguais, pois ele compara com ele mesmo
											if cCodPad+cCodPro+cCodSeq = oBrwBD6:fieldGet("BD6_CODPAD",nForBD6)+oBrwBD6:fieldGet("BD6_CODPRO",nForBD6)+oBrwBD6:fieldGet("BD6_SEQUEN",nForBD6)
												lSeqProcIgual  	:= .t.
												cSeqPri 		:= oBrwBD6:fieldGet("BD6_SEQUEN",nForBD6)
												
												nQtdPri += oBrwBD6:fieldGet("BD6_QTDPRO",nForBD6)
											else
												// se existir outro procedimento igual, mas sequencia diferente
												if cCodPad+cCodPro = oBrwBD6:fieldGet("BD6_CODPAD",nForBD6)+oBrwBD6:fieldGet("BD6_CODPRO",nForBD6)

													lProcIgual:= .t.

													if cCodSeq >= oBrwBD6:fieldGet("BD6_SEQUEN",nForBD6)
														nQtdBD6 += oBrwBD6:fieldGet("BD6_QTDPRO",nForBD6)
													endIf
													
												else
													nQtdBD6 += oBrwBD6:fieldGet("BD6_QTDPRO",nForBD6)
												endIf
											endIf
										endIf
									//verifica regra normal sem porte ( por sequencia de inclusão )
									else
										if cCodSeq > oBrwBD6:fieldGet("BD6_SEQUEN",nForBD6)
											nQtdBD6 += oBrwBD6:fieldGet("BD6_QTDPRO",nForBD6)
										endIf
										
									endIf
									
								endIf
								
							endIf
							
						endIf
						
					next
					
					// Qdo porte trata os procedimentos iguais
					// Encontrou procedimentos iguais com sequencia iguais
					if lSeqProcIgual
				
						// Verifica se encontrou o procedimento novamente com sequencia diferente
						if lProcIgual 
				
							if cCodSeq >= cSeqPri
								nQtdBD6 += nQtdPri
							endIf
							
						else
							nQtdBD6 += nQtdPri
						endIf
						
					endIf
					
				// se lAtend igual a True  ( verifica no atendimento )
				else
					
					for nForBE2:= 1 to len(oBrwPro:aCols)
						
						// se o campo QTDPER do BR8 nao estiver marcado como Sim
						if BR8->(msSeek(xFilial("BR8")+oBrwPro:fieldGet("BE2_CODPAD",nForBE2)+oBrwPro:fieldGet("BE2_CODPRO",nForBE2))) .and.;
								BR8->BR8_QTDPER <> "1"
							Loop
						endIf
						
						//se o procedimento principal tem porte, pega o porte do procedimento a comparar
						if !empty(cPortePri)
							lRet	:=	.f.
							aVetTab := PLSRETTAB(oBrwPro:fieldGet("BE2_CODPAD",nForBE2),oBrwPro:fieldGet("BE2_CODPRO",nForBE2),dDatPro,cIntPad,"","","","",,,,,,,,,,,lReembolso)
							lRet 	:= aVetTab[1]
							
							if lRet
								cCodTab   := aVetTab[3]
							endIf
							
							cPorte	:=	PLRETPORTE(oBrwPro:fieldGet("BE2_CODPAD",nForBE2),oBrwPro:fieldGet("BE2_CODPRO",nForBE2),cIntPad,cCodTab,dDatPro)
						endIf
						
						if nFor == 1
							cChaveBE2 := xFilial("BE2")+oBrwPro:fieldGet("BE2_CODPAD",nForBE2)+oBrwPro:fieldGet("BE2_CODPRO",nForBE2)
						else
							cCodAuBE2 := Subs(oBrwPro:fieldGet("BE2_CODPRO",nForBE2),aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])
							cCodAuBE2 := cCodAuBE2+Space(len(BL0->BL0_CDNV01)-len(cCodAuBE2))+aNiveis[2,(nFor-1),3]
							cChaveBE2 := xFilial("BE2")+oBrwPro:fieldGet("BE2_CODPAD",nForBE2)+cCodAuBE2
						endIf
						if cChave == cChaveBE2 .and. !oBrwPro:IsDeleted(nForBE2)
							// verifica se irá usar regra de Porte ( maior porte )
							// se o principal e o que irá comparar tem porte, usar regra
							if !empty(cPortePri) .and. !empty(cPorte)
								//compara os portes dos procedimentos
								if cPortePri <= cPorte
									// sempre tera pelo menos um procedimento e sequencias iguais, pois ele compara com ele mesmo
									if cCodPad+cCodPro+cCodSeq = oBrwPro:fieldGet("BE2_CODPAD",nForBE2)+oBrwPro:fieldGet("BE2_CODPRO",nForBE2)+oBrwPro:fieldGet("BE2_SEQUEN",nForBE2)
										lSeqProcIgual  := .t.
										cSeqPri := oBrwPro:fieldGet("BE2_SEQUEN",nForBE2)
										nQtdPri += oBrwPro:fieldGet("BE2_QTDPRO",nForBE2)
									else
										// se existir outro procedimento igual, mas sequencia diferente
										if cCodPad+cCodPro = oBrwPro:fieldGet("BE2_CODPAD",nForBE2)+oBrwPro:fieldGet("BE2_CODPRO",nForBE2)
											lProcIgual:= .t.
											if cCodSeq >= oBrwPro:fieldGet("BE2_SEQUEN",nForBE2)
												nQtdBE2 += oBrwPro:fieldGet("BE2_QTDPRO",nForBE2)
											endIf
										else
											nQtdBE2 += oBrwPro:fieldGet("BE2_QTDPRO",nForBE2)
										endIf
									endIf
								endIf
							//verifica regra normal sem porte ( por sequencia de inclusão )
							else
								if cCodSeq > oBrwPro:fieldGet("BE2_SEQUEN",nForBE2)
									nQtdBE2 += oBrwPro:fieldGet("BE2_QTDPRO",nForBE2)
								endIf
							endIf
						endIf
						
					next
					
					// Qdo porte trata os procedimentos iguais
					// Encontrou procedimentos iguais com sequencia iguais
					if lSeqProcIgual
						
						// Verifica se encontrou o procedimento novamente com sequencia diferente
						if lProcIgual 
							if cCodSeq >= cSeqPri
								nQtdBE2 += nQtdPri
							endIf
						else
							nQtdBE2 += nQtdPri
						endIf
					endIf
					
				endIf
				
				// se nao for em memoria
			else //if lMemory
				
				if !empty(cChaveGui)
					
					if BD6->(indexOrd()) <> 1
						BD6->(dbSetOrder(1)) //BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO
					endIf
					
					if BD6->(msSeek(cChaveGui))
						
						while BD6->(!eof()) .and. cChaveGui == BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)
							
							if BR8->(msSeek(xFilial("BR8")+BD6->BD6_CODPAD+BD6->BD6_CODPRO)) .and. BR8->BR8_QTDPER <> "1"
								BD6->(dbSkip())
								Loop
							endIf
							
							//verifica se o procedimento principal (posicionado) tem porte
							if !empty(cPortePri)
								lRet:=.f.
								aVetTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,dDatPro,cIntPad,"","","","",,,,,,,,iIf(!empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),,,lReembolso)
								lRet := aVetTab[1]
								if lRet
									cCodTab   := aVetTab[3]
								endIf
								//busca o porte do procedimento a comparar com o principal
								//se não encontrar tras vazio
								cPorte:=PLRETPORTE(BD6->BD6_CODPAD,BD6->BD6_CODPRO,cIntPad,cCodTab,dDatPro)
							endIf
							
							if nFor == 1
								cChaveBD6 := xFilial("BD6")+BD6->(BD6_CODPAD+BD6_CODPRO)
							else
								cCodAuBD6 := Subs(BD6->BD6_CODPRO,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])
								cCodAuBD6 := cCodAuBD6+Space(len(BL0->BL0_CDNV01)-len(cCodAuBD6))+aNiveis[2,(nFor-1),3]
								cChaveBD6 := xFilial("BD6")+BD6->BD6_CODPAD+cCodAuBD6
							endIf
							
							if cChave+dtos(dDatPro) == cChaveBD6+dtos(BD6->BD6_DATPRO)
								// verifica se irá usar regra de Porte ( maior porte )
								// se o principal e o que irá comparar tem porte, usar regra
								if !empty(cPortePri) .and. !empty(cPorte)
									//compara os portes dos procedimentos
									if cPortePri <= cPorte
										
										// sempre tera pelo menos um procedimento e sequencias iguais, pois ele compara com ele mesmo
										if cCodPad+cCodPro+cCodSeq = BD6->(BD6_CODPAD+BD6_CODPRO+BD6_SEQUEN)
										
											lSeqProcIgual  	:= .t.
											cSeqPri 		:= BD6->BD6_SEQUEN
											nQtdPri 		:= BD6->BD6_QTDPRO
											
										else
											
											// se existir outro procedimento igual, mas sequencia diferente
											if cCodPad+cCodPro = BD6->(BD6_CODPAD+BD6_CODPRO)
												lProcIgual	:= .t.
												
												if cCodSeq > BD6->BD6_SEQUEN
													
													nQtdBD6 += BD6->BD6_QTDPRO
												
												endIf
												
											else
												nQtdBD6 += BD6->BD6_QTDPRO
											endIf
											
										endIf
										
									endIf
									
								//verifica regra normal sem porte ( por sequencia de inclusão )
								else
								
									if cCodSeq > BD6->BD6_SEQUEN
										nQtdBD6 += BD6->BD6_QTDPRO
									endIf
									
								endIf
								
							endIf
							
							BD6->(dbSkip())
							
						endDo
						
					endIf
					
				endIf
				
				// Qdo porte trata os procedimentos iguais
				// Encontrou procedimentos iguais com sequencia iguais
				if lSeqProcIgual
				
					// Verifica se encontrou o procedimento novamente com sequencia diferente
					if lProcIgual 
						
						if cCodSeq >= cSeqPri
							nQtdBD6 += nQtdPri
						endIf
						
					else
						nQtdBD6 += nQtdPri
					endIf
					
				endIf
				
				BD6->(dbSetOrder(nOrdBD6))
				BD6->(dbGoto(nRecBD6))
				
			endIf
			
			DbSelectArea("BL0")
			while ! eof() .and. &(IndexKey()) == cChave
				aadd(aBL0,{BL0_TIPO,BL0_QTD,BL0_PERC})
				dbSkip()
			endDo
			aBL0 := aSort(aBL0,,,{|x,y| x[1]+str(x[2]) < y[1]+str(y[2])})
			
			if lMemory
				
				if nPosBD6 <> 0
					
					for nI:=1 to len(aBL0)
						
						if (nQtdBD6 == 0 .and. nQtdPro >= aBL0[nI][2]) .or. ((nFor == 1 .and. nQtdPro >= aBL0[nI][2]) .and. empty(cPortePri))
							cMacro:="'BD6_QTD"+allTrim(str(aBL0[nI][2]))+"'"
							oBrwBD6:fieldPut(cMacro,aBL0[nI][2],nPosBD6)
							cMacro1:="'BD6_PERC"+allTrim(str(aBL0[nI][2]))+"'"
							oBrwBD6:fieldPut(cMacro1,aBL0[nI][3],nPosBD6)
							if Type('aCols') = 'A'
								aCols[nPosBD6,PlRetPos(cMacro,oBrwBD6:aHeader)] := aBL0[nI][2]
								aCols[nPosBD6,PlRetPos(cMacro1,oBrwBD6:aHeader)] := aBL0[nI][3]
							endIf
							aadd(aRet,{aBL0[nI][1],oBrwBD6:aCols[nPosBD6,oBrwBD6:fieldPos(&cMacro)],;
								oBrwBD6:aCols[nPosBD6,oBrwBD6:fieldPos(&cMacro1)]})
						else
							if !empty(cPortePri)
								if nQtdPro > 1
									cBusca:=nQtdBD6 >= aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
								else
									cBusca:=nQtdBD6 <= aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
								endIf
							else
								cBusca:=nQtdBD6 < aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
							endIf
							if cBusca
								cMacro:="'BD6_QTD"+allTrim(str(nProQtd))+"'"
								oBrwBD6:fieldPut(cMacro,nProQtd,nPosBD6)
								cMacro1:="'BD6_PERC"+allTrim(str(nProQtd))+"'"
								oBrwBD6:fieldPut(cMacro1,aBL0[nI][3],nPosBD6)
								if Type('aCols') = 'A'
									aCols[nPosBD6,PlRetPos(cMacro,oBrwBD6:aHeader)] := nProQtd
									aCols[nPosBD6,PlRetPos(cMacro1,oBrwBD6:aHeader)] := aBL0[nI][3]
								endIf
								aadd(aRet,{aBL0[nI][1],oBrwBD6:aCols[nPosBD6,oBrwBD6:fieldPos(&cMacro)],;
									oBrwBD6:aCols[nPosBD6,oBrwBD6:fieldPos(&cMacro1)]})
								nProQtd++
							endIf
							if nQtdBD6 > aBL0[nI][2]
								cMacro1:="'BD6_PERC"+allTrim(str(nProQtd))+"'"
								oBrwBD6:fieldPut(cMacro1,0,nPosBD6)
								if Type('aCols') = 'A'
									aCols[nPosBD6,PlRetPos(cMacro1,oBrwBD6:aHeader)] := 0
								endIf
							endIf
						endIf
						
					next //for nI:=1 to len(aBL0)
					
				else//if nPosBD6 <> 0
					// pega o que está na meméria
					for nI:=1 to len(aBL0)
						
						if ! lAtend
							
							if (nQtdBD6 == 0 .and. nQtdPro >= aBL0[nI][2]) .or. ((nFor == 1 .and. nQtdPro >= aBL0[nI][2]) .and. empty(cPortePri))
								cMacro := ("M->BD6_QTD"+allTrim(str(aBL0[nI][2])))
								&cMacro := aBL0[nI][2]
								cMacro := ("M->BD6_PERC"+allTrim(str(aBL0[nI][2])))
								&cMacro := aBL0[nI][3]
								aadd(aRet,{aBL0[nI][1],&("M->BD6_QTD"+allTrim(str(aBL0[nI][2]))),&("M->BD6_PERC"+allTrim(str(aBL0[nI][2])))})
							else
								if !empty(cPortePri)
									if nQtdPro > 1
										cBusca:=nQtdBD6 >= aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
									else
										cBusca:=nQtdBD6 <= aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
									endIf
								else
									cBusca:=nQtdBD6 < aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
								endIf
								if cBusca
									cMacro := ("M->BD6_QTD"+allTrim(str(nProQtd)))
									&cMacro := nProQtd
									cMacro := ("M->BD6_PERC"+allTrim(str(nProQtd)))
									&cMacro := aBL0[nI][3]
									aadd(aRet,{aBL0[nI][1],&("M->BD6_QTD"+allTrim(str(nProQtd))),&("M->BD6_PERC"+allTrim(str(nProQtd)))})
									nProQtd++
								endIf
							endIf
							
						else //Quando lAtend está True //! lAtend
							
							if (nQtdBE2 == 0 .and. nQtdPro >= aBL0[nI][2]) .or. ((nFor == 1 .and. nQtdPro >= aBL0[nI][2]).and.empty(cPortePri))
							
								cMacro 	:= ("M->BE2_QTD"+allTrim(str(aBL0[nI][2])))
								&cMacro := aBL0[nI][2]
								cMacro 	:= ("M->BE2_PERC"+allTrim(str(aBL0[nI][2])))
								&cMacro := aBL0[nI][3]
								
								aadd(aRet,{aBL0[nI][1],&("M->BE2_QTD"+allTrim(str(aBL0[nI][2]))),&("M->BE2_PERC"+allTrim(str(aBL0[nI][2])))})
							else
								if !empty(cPortePri)
									if nQtdPro > 1
										cBusca := nQtdBE2 >= aBL0[nI][2] .and. nQtdBE2 != 0  .and. nProQtd <= nQtdPro
									else
										cBusca := nQtdBE2 <= aBL0[nI][2] .and. nQtdBE2 != 0  .and. nProQtd <= nQtdPro
									endIf
								else
									cBusca := nQtdBE2 < aBL0[nI][2] .and. nQtdBE2 != 0  .and. nProQtd <= nQtdPro
								endIf
								if cBusca
									cMacro 	:= ("M->BE2_QTD"+allTrim(str(nProQtd)))
									&cMacro := nProQtd
									cMacro 	:= ("M->BE2_PERC"+allTrim(str(nProQtd)))
									&cMacro := aBL0[nI][3]
									
									aadd(aRet,{aBL0[nI][1],&("M->BE2_QTD"+allTrim(str(nProQtd))),&("M->BE2_PERC"+allTrim(str(nProQtd)))})
									
									nProQtd++
								endIf
							endIf
						endIf
						
					next //for nI:=1 to len(aBL0)
					
				endIf//if nPosBD6 <> 0
				
			else// quando nao e memoria //if ! lMemory
				
				if 	!BD6->( eof() ) .and. !empty(cChaveGui)
					
					BD6->(recLock("BD6",.f.))
					for nI:=1 to len(aBL0)
						
						if cAltPerc = "1"
							cMacro := ("BD6->BD6_QTD"+allTrim(str(aBL0[nI][2])))
							&cMacro := 0
							cMacro := ("BD6->BD6_PERC"+allTrim(str(aBL0[nI][2])))
							&cMacro := 0
						endIf
						if (nQtdBD6 == 0 .and. nQtdPro >= aBL0[nI][2]) .or. ((nFor == 1 .and. nQtdPro >= aBL0[nI][2]).and.empty(cPortePri))
							cMacro := ("BD6->BD6_QTD"+allTrim(str(aBL0[nI][2])))
							if &cMacro == 0 .or. cAltPerc = "1"
								&cMacro := aBL0[nI][2]
							endIf
							cMacro := ("BD6->BD6_PERC"+allTrim(str(aBL0[nI][2])))
							if &cMacro == 0 .or. cAltPerc = "1"
								&cMacro := aBL0[nI][3]
							endIf
							aadd(aRet,{aBL0[nI][1],&("BD6->BD6_QTD"+allTrim(str(aBL0[nI][2]))),&("BD6->BD6_PERC"+allTrim(str(aBL0[nI][2])))})
						else
							if !empty(cPortePri)
								if nQtdPro > 1
									cBusca:=nQtdBD6 >= aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
								else
									cBusca:=nQtdBD6 <= aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
								endIf
							else
								cBusca:=nQtdBD6 < aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
							endIf
							if cBusca
								cMacro := ("BD6->BD6_QTD"+allTrim(str(nProQtd)))
								if &cMacro == 0 .or. cAltPerc = "1"
									&cMacro := nProQtd
								endIf
								cMacro := ("BD6->BD6_PERC"+allTrim(str(nProQtd)))
								if &cMacro == 0 .or. cAltPerc = "1"
									&cMacro := aBL0[nI][3]
								endIf
								aadd(aRet,{aBL0[nI][1],&("BD6->BD6_QTD"+allTrim(str(nProQtd))),&("BD6->BD6_PERC"+allTrim(str(nProQtd)))})
								nProQtd++
							endIf
						endIf
						
					next //for nI:=1 to len(aBL0)
					
					BD6->( msUnLock() )
					
				endIf //if 	!BD6->( eof() ) .and. !empty(cChaveGui)
				
			endIf
			
			if !empty(cPortePri) .and. lMemory .and. nPosBd6 = 0 .and. !lAtend
			
				if len(oBrwBD6:aCols) <> 3
				
					if val(M->BD6_SEQUEN) > len(oBrwBD6:aCols)
					 	// tira o da memoria
						nForBD6Ate := len(oBrwBD6:aCols) - 1  
					else
						nForBD6Ate := len(oBrwBD6:aCols)
					endIf
					
				else
					nForBD6Ate := len(oBrwBD6:aCols)
				endIf
				
				for nPosBD6 := 1 to nForBD6Ate
					
					if !empty(oBrwBD6:fieldGet("BD6_CODPRO",nPosBD6))
						
						PlMonQtPer( oBrwBD6:fieldGet("BD6_SEQUEN",nPosBD6),;
									oBrwBD6:fieldGet("BD6_CODPAD",nPosBD6),;
									oBrwBD6:fieldGet("BD6_CODPRO",nPosBD6),;
									oBrwBD6:fieldGet("BD6_QTDPRO",nPosBD6),;
									.t.,;
									nil,;
									dDatPro,;
									nil,;
									.f.,;
									nil,;
									nPosBD6)
						
					endIf
					
				next
				
			endIf
			
			exit
			
		endIf
		
	next
	
endIf

if existBlock("PLMQTPER")
	aRet := execBlock("PLMQTPER",.f.,.f.,{cCodSeq,cCodPad,cCodPro,nQtdPro,lMemory,cChaveGui,dDatPro,lValid,nPosBD6,aBL0,aRet})
endIf

BR8->(dbSetOrder(nOrdBR8))
BR8->(dbGoto(nRecBR8))
BD6->(dbSetOrder(nOrdBD6))
BD6->(dbGoto(nRecBD6))

return iIf(lValid,lValid,aRet)

/*/{Protheus.doc} PlTrtTxPa
Trata a glosa automatica da taxa
@type function
@author Daher
@since 29.04.06
@version 1.0
/*/
function PlTrtTxPa(nPrTxPag,nVlrPagBru,aDadUsr,nVlrTxPg,aCri,cLocalExec)
local nDias   	:= getNewPar("MV_PLSDRNI",150)//quantidade maxima + dias prorrogaveis
local nDiasIn 	:= getNewPar("MV_PLSDRID",90) //quantidade maxima
local nOrdBAU 	:= BAU->(indexOrd())
local nRecBAU 	:= BAU->(recno())
local nOrdBRJ 	:= BRJ->(indexOrd())
local nRecBRJ 	:= BRJ->(recno())
local nOrdBD7 	:= BD7->(indexOrd())
local nRecBD7 	:= BD7->(recno())
local dData		:= stod("")
local cOpeOri 	:= aDadUsr[45]
local bRest   	:=  { || BRJ->(dbSetOrder(nOrdBRJ)), BRJ->(dbGoto(nRecBRJ)),BD7->(dbSetOrder(nOrdBD7)), BD7->(dbGoto(nRecBD7)),BAU->(dbSetOrder(nOrdBAU)), BAU->(dbGoto(nRecBAU))}

BAU->(dbSetOrder(1))
if BAU->(msSeek(xFilial("BAU")+BD6->BD6_CODRDA)) .and. PLSPOSGLO(PLSINTPAD(),__aCdCri097[1],__aCdCri097[2],cLocalExec) .and. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri097[1]} )
	
	if BD6->(fieldPos("BD6_SEQIMP")) > 0 .and. !empty(BD6->BD6_SEQIMP)  .and. (BAU->BAU_TIPPRE == getNewPar("MV_PLSTPIN","OPE") .or. cOpeOri <> PLSINTPAD() )
		
		BRJ->(dbSetOrder(1))
		if BRJ->(msSeek(xFilial("BRJ")+BD6->BD6_SEQIMP))
			
			//Se for guia de internacao, e analisado com a base na data de alta   |
			dData := BD6->BD6_DATPRO
			
			if BD6->BD6_TIPGUI $ G_SOL_INTER +"|"+ G_RES_INTER
				
				DbSelectArea("BE4")
				dbSetOrder(1)//BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_SITUAC+BE4_FASE
				if BE4->(DbSeek(xFilial("BE4")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_SITUAC+BD6_FASE)))
					dData := BE4->BE4_DTALTA
				endIf
				
			endIf
			
			//mais que 180 dias já eh tratado no PLSMVLD
			//aqui no 720 eu so trato entre 150 e 90
			if ((BRJ->BRJ_DATA - dData) > nDiasIn) .and. ((BRJ->BRJ_DATA - dData) <= nDias)
				
				if getNewPar("MV_P500BD6","0") == "1" .and. BD6->(fieldPos("BD6_VLTXAP")) > 0 .and. BD6->BD6_VLTXAP == 0
					eval(bRest)
					return
				endIf
				
				aCri[1] := .f.
				
				aadd(aCri[2],{__aCdCri097[1],__aCdCri097[2],"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO} )
				aadd(aCri[2],{"",STR0100,dtoc(BRJ->BRJ_DATA),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})  //"Data da importacao do arquivo PTU"
				aadd(aCri[2],{"",STR0101,dtoc(dData),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})  //"Data do atendimento"
				aadd(aCri[2],{"",STR0102,str(BRJ->BRJ_DATA - dData,6),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})  //"Qtd. de dias ultrapassados"
				
				BD7->(dbSetOrder(1))
				
				if BD7->(msSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
					
					while ! BD7->(eof()) .and. xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN) == BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
						
						BD7->(recLock("BD7",.f.))
						
							if BD6->BD6_ENVCON == '1'
								
								BD7->BD7_VLRGLO += BD7->BD7_VLTXPG
								
							else
								
								//Como nao da para saber ainda se tem mais de uma critica
								//pega o valor retirado para poder voltar caso existe mais de uma critica
								aadd(aVolBD7,{ BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV),BD7->( recno() ),BD7->BD7_VLTXPG } )
								
								//Ajusta																	|
								BD7->BD7_VLRPAG := BD7->BD7_VLRPAG - BD7->BD7_VLTXPG
								BD7->BD7_VLRGLO += BD7->BD7_VLTXPG
								BD7->BD7_VLTXPG := 0
								
							endIf
						
						BD7->(msUnLock())
						
					BD7->(dbSkip())
					endDo
					
				endIf
				
			endIf
			
		endIf
		
	endIf
	
endIf
eval(bRest)

return

/*/{Protheus.doc} PlRtCpoNGrv
Retorna os campos que nao devem ser gravados
@type function
@author Daher
@since 29.04.06
@version 1.0
/*/
function PlRtCpoNGrv(nOpc,cAlias,cTipoGuia)
local cRet := ""

if nOpc==K_Alterar
	cRet := "_NRAOPE,_NRAEMP,_SENHA ,_NOMEDI,_RDAEDI"
	cRet := strTran(cRet, "_", cAlias+"_")
endIf

if nOpc == K_Incluir .and. cTipoGuia == "04"
	cRet := "_VLRBPR,_VLRMAN,_VLRPAG"
	cRet := strTran(cRet, "_", cAlias+"_")
endIf

return cRet

/*/{Protheus.doc} PLSVLLCBD7
Validacao do local de atendimento
@type function
@author TOTVS
@since 10.01.07
@version 1.0
/*/
function PLSVLLCBD7()
local aRetFun
local lRet := .t.
local cOPERDA	:= iIf(Type("M->BD5_OPERDA") == "C",M->BD5_OPERDA,M->BE4_OPERDA)
local nI		:= aScan(oBrwBD6:aCols,{|x| x[PLRETPOS("BD6_SEQUEN",oBrwBD6:aHeader)] == M->BD7_SEQUEN })

if ! empty(M->BD7_LOCATE)
	
	aRetFun := PLSVDLOCRD(M->BD7_CODRDA,cOPERDA,oBrwBD6:aCols[nI][PLRETPOS("BD6_DATPRO",oBrwBD6:aHeader)],Subs(M->BD7_LOCATE,1,3),"","")
	
	if ! aRetFun[1]
		lRet := .f.
		if len(aRetFun) >= 2
			PLSMOVCRI("3",{},aRetFun[2])
		endIf
	endIf
endIf

return(lRet)

/*/{Protheus.doc} PLSVLESBD7
Validacao da especialidade da composicao / subitem
@type function
@author TOTVS
@since 10.01.07
@version 1.0
/*/
function PLSVLESBD7()
local aRetFun
local lRet		:= .t.
local cOPERDA	:= iIf(Type("M->BD5_OPERDA") == "C",M->BD5_OPERDA,M->BE4_OPERDA)
local nI		:= aScan(oBrwBD6:aCols,{|x| x[PLRETPOS("BD6_SEQUEN",oBrwBD6:aHeader)] == M->BD7_SEQUEN })

BB8->(dbSetOrder(1))	//BB8_FILIAL+BB8_CODIGO+BB8_CODINT+BB8_CODLOC+BB8_LOCAL
BB8->(msSeek(xFilial("BB8")+M->BD7_CODRDA+cOPERDA+Subs(M->BD7_LOCATE,1,3)))

if ! empty(M->BD7_CODESP)
	
	aRetFun := PLSVDESPRD(M->BD7_CODRDA,cOPERDA,Subs(M->BD7_LOCATE,1,3),M->BD7_CODESP,oBrwBD6:aCols[nI][PLRETPOS("BD6_DATPRO",oBrwBD6:aHeader)],"","")
	
	if ! aRetFun[1]
		lRet := .f.
		Help("",1,"PLSA090ESP")
	endIf
endIf

return(lRet)

/*/{Protheus.doc} PLSA720LOC
Preenche olocal de atendimento no BD7
@type function
@author Daher
@since 19.01.07
@version 1.0
/*/
function PLSA720LOC()
local cAliasCab := BCL->BCL_ALIAS
local cOpeRda	:= &("M->"+cAliasCab+"_OPERDA")
local cCodRda	:= &("M->"+cAliasCab+"_CODRDA")
local cLocAte	:= subs(&("M->"+cAliasCab+"_CODLOC"),1,3)+subs(&("M->"+cAliasCab+"_LOCAL"),1,3)
local aRet		:= {}
local aAreaBD6	:= {}
local cRet		:= ""
local cCep		:= ""
local cDatPro	:=	""
local cCodPad	:=	""
local cCodPro 	:=	""
local nI		:= 0

//-------------------------------------------------
// Busco o CEP da RDA corrente
//-------------------------------------------------
BB8->(dbSetOrder(1))
if BB8->(msSeek(xFilial("BB8")+cCodRda+cOpeRda+cLocAte))
	cCep := BB8->BB8_CEP
endIf

if Type("oBrwBD6") == "O"
	nI		:= aScan(oBrwBD6:aCols,{|x| x[PLRETPOS("BD6_SEQUEN",oBrwBD6:aHeader)] == M->BD7_SEQUEN })
	cDatPro	:=	oBrwBD6:aCols[nI][PLRETPOS("BD6_DATPRO",oBrwBD6:aHeader)]
	cCodPad	:=	oBrwBD6:aCols[nI][PLRETPOS("BD6_CODPAD",oBrwBD6:aHeader)]
	cCodPro :=	oBrwBD6:aCols[nI][PLRETPOS("BD6_CODPRO",oBrwBD6:aHeader)]
else
	aAreaBD6	:=	BD6->(getArea())
	BD6->(dbSetOrder(1))//Conferir indice correto.
	if BD6->(DbSeek(xFilial("BD6")+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)+M->BD7_SEQUEN))
		cDatPro	:=	BD6->BD6_DATPRO
		cCodPad	:=	BD6->BD6_CODPAD
		cCodPro :=	BD6->BD6_CODPRO
	endIf
	BD6->(restArea(aAreaBD6))
endIf

aRet := PLSVDLOCRD(M->BD7_CODRDA,;
	cOpeRda,;
	cDatPro,;
	nil,;
	cCodPad,;
	cCodPro,;
	nil,;
	cCep)

if aRet[1]
	cRet          := BB8->BB8_CODLOC+BB8->BB8_LOCAL
	M->BD7_CODLOC := BB8->BB8_CODLOC
	M->BD7_LOCAL  := BB8->BB8_LOCAL
	M->BD7_DESLOC := BB8->BB8_DESLOC
endIf

return(cRet)

/*/{Protheus.doc} PLSA720ESP
Preenche a especialidade no BD7 / composicao / subitem
@type function
@author Daher
@since 19.01.07
@version 1.0
/*/
function PLSA720ESP()
local cAliasCab := BCL->BCL_ALIAS
local cOpeRda	:= &("M->"+cAliasCab+"_OPERDA")
local aRet		:= {}
local cRet		:= ""
local cDatPro	:=	""
local cCodPad	:=	""
local cCodPro 	:=	""
local nI		:= 0

if Type("oBrwBD6") == "O"
	nI		:= aScan(oBrwBD6:aCols,{|x| x[PLRETPOS("BD6_SEQUEN",oBrwBD6:aHeader)] == M->BD7_SEQUEN })
	cDatPro	:=	oBrwBD6:aCols[nI][PLRETPOS("BD6_DATPRO",oBrwBD6:aHeader)]
	cCodPad	:=	oBrwBD6:aCols[nI][PLRETPOS("BD6_CODPAD",oBrwBD6:aHeader)]
	cCodPro	:=	oBrwBD6:aCols[nI][PLRETPOS("BD6_CODPRO",oBrwBD6:aHeader)]
else
	aAreaBD6	:=	BD6->(getArea())
	BD6->(dbSetOrder(1))//Conferir indice correto.
	if BD6->(DbSeek(xFilial("BD6")+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)+M->BD7_SEQUEN))
		cDatPro	:=	BD6->BD6_DATPRO
		cCodPad	:=	BD6->BD6_CODPAD
		cCodPro :=	BD6->BD6_CODPRO
	endIf
	BD6->(restArea(aAreaBD6))
endIf

aRet := PLSVDESPRD(M->BD7_CODRDA,;
					cOpeRda,;
					BB8->BB8_CODLOC,;
					'',;
					cDatPro,;
					cCodPad,;
					cCodPro,;
					nil)
if aRet[1]
	cRet          := BAQ->BAQ_CODESP
	M->BD7_DESESP := BAQ->BAQ_DESCRI
endIf

return(cRet)

/*/{Protheus.doc} PL720GLOC
Gatilho do campo BD7_LOCATE
@type function
@author TOTVS
@since 18.01.07
@version 1.0
/*/
function PL720GLOC()
local aArea		:= getArea()
local cOPERDA	:= iIf(Type("M->BD5_OPERDA") == "C",M->BD5_OPERDA,M->BE4_OPERDA)
local cDESLOC 	:= Space( TamSX3("BB8_DESLOC")[1] )

M->BD7_CODESP := Space( TamSX3("BD7_CODESP")[1] )
M->BD7_DESESP := Space( TamSX3("BD7_DESESP")[1] )

BB8->(dbSetOrder(1))	//BAX_FILIAL+BAX_CODIGO+BAX_CODINT+BAX_CODLOC+BAX_CODESP+BAX_CODSUB
if BB8->(msSeek(xFilial("BB8")+M->BD7_CODRDA+cOPERDA+M->BD7_LOCATE))
	M->BD7_CODLOC := BB8->BB8_CODLOC
	M->BD7_LOCAL  := BB8->BB8_LOCAL
	cDESLOC		  := BB8->BB8_DESLOC
endIf

restArea(aArea)

return(cDESLOC)

/*/{Protheus.doc} PL720GESP
Gatilho do campo BD7_CODESP
@type function
@author TOTVS
@since 18.01.07
@version 1.0
/*/
function PL720GESP()
local aArea		:= getArea()
local cOPERDA	:= iIf(Type("M->BD5_OPERDA") == "C",M->BD5_OPERDA,M->BE4_OPERDA)
local cDESESP 	:= Space( TamSX3("BAQ_DESCRI")[1] )

BAX->(dbSetOrder(1))	//BAX_FILIAL+BAX_CODIGO+BAX_CODINT+BAX_CODLOC+BAX_CODESP+BAX_CODSUB
if BAX->(msSeek(xFilial("BAX")+M->BD7_CODRDA+cOPERDA+SUBS(M->BD7_LOCATE,1,3)+M->BD7_CODESP))
	cDESESP	:= Posicione("BAQ",1,xFilial("BAQ")+BAX->(BAX_CODINT+BAX_CODESP),"BAQ_DESCRI")
endIf

restArea(aArea)

return(cDESESP)

/*/{Protheus.doc} PL720IDESP
Inicializador do campo BD7_DESESP
@type function
@author TOTVS
@since 18.01.07
@version 1.0
/*/
function PL720IDESP()
local aArea		:= getArea()
local cOPERDA	:= iIf(Type("M->BD5_OPERDA") == "C",M->BD5_OPERDA,M->BE4_OPERDA)
local cDESESP 	:= Space( TamSX3("BAQ_DESCRI")[1] )

BAX->(dbSetOrder(1))	//BAX_FILIAL+BAX_CODIGO+BAX_CODINT+BAX_CODLOC+BAX_CODESP+BAX_CODSUB
if BAX->(msSeek(xFilial("BAX")+BD7->BD7_CODRDA+cOPERDA+SUBS(BD7->BD7_LOCATE,1,3)+BD7->BD7_CODESP))
	cDESESP	:= Posicione("BAQ",1,xFilial("BAQ")+BAX->(BAX_CODINT+BAX_CODESP),"BAQ_DESCRI")
endIf

restArea(aArea)

return(cDESESP)

/*/{Protheus.doc} PlQuatroCasas
Retorna os campos que nao devem ser gravados
@type function
@author Daher
@since 29.04.06
@version 1.0
/*/
function PlQuatroCasas(aCamp,cAlias)
local lRet := .f.
local nI   := 1

DbSelectArea(cAlias)

for nI := 1 to len(aCamp)

	if fieldPos(aCamp[nI]) > 0 .and. round(&(aCamp[nI]),2) <> &(aCamp[nI])
		lRet := .t.
		exit
	endIf
	
next

return  lRet

/*/{Protheus.doc} PlRetPac
Retorna um array com o pacote
@type function
@author Daher
@since 29.04.06
@version 1.0
/*/
function PlRetPac(cCodInt,cCodRDA,cCodPad,cCodPro,cTipPreGui,dDatPro,lCritIt)
local aRet 		   := {}
local lFound 	   := .f.
local dVigDe 	   := stod("")
local dVigAte	   := stod("")
local nOrdBAU	   := BAU->(indexOrd())
local nRecBAU	   := BAU->(recno())
local nOrdBLY	   := BLY->(indexOrd())
local nRecBLY	   := BLY->(recno())
local nOrdB42	   := B42->(indexOrd())
local nRecB42	   := B42->(recno())
local bRest		   := {|| BAU->(dbSetOrder(nOrdBAU)),BAU->(dbGoto(nRecBAU)),;
	BLY->(dbSetOrder(nOrdBLY)),BLY->(dbGoto(nRecBLY)),;
	B42->(dbSetOrder(nOrdB42)),B42->(dbGoto(nRecB42))}
local lBLYComPar   	:= BLY->(fieldPos("BLY_COMPAR")) > 0

default cTipPreGui := ""
default dDatPro	   := dDataBase
default lCritIt		:= .f.

if empty(cTipPreGui)
	BAU->(dbSetOrder(1))
	if BAU->(msSeek(xFilial("BAU")+cCodRDA))
		cTipPreGui := BAU->BAU_TIPPRE
	endIf
endIf
//-------------------------------------------------
// Rda x Pacote
//-------------------------------------------------
if !lFound
	BLY->(dbSetOrder(1))
	if BLY->(msSeek(xFilial("BLY")+cCodInt+cCodRDA+cCodPad+cCodPro)) .and. !lCritIt
		while !BLY->(eof()) .and. xFilial("BLY")+cCodInt+cCodRDA+cCodPad+allTrim(cCodPro) == BLY->(BLY_FILIAL+BLY_CODINT+BLY_CODRDA+BLY_CODPAD)+allTrim(BLY->BLY_CODPRO)
			
			dVigDe := BLY->BLY_VIGDE
			dVigAte:= BLY->BLY_VIGATE
			//-------------------------------------------------
			//| Indica se o eh intervalo valido											|
			//-------------------------------------------------
			if   !( ( !empty(dVigDe) .and. !empty(dVigAte) .and. ((dDatPro < dVigDe) .or. (dDatPro > dVigAte))) .or. ;
					( !empty(dVigDe) .and. empty(dVigAte) .and. dDatPro < dVigDe  ) .or.;
					( empty(dVigDe) .and. !empty(dVigAte) .and. dDatPro > dVigAte  ))  .and. BLY->BLY_ATIVO == '1'
				
				aadd(aRet,{BLY->BLY_CPADOC,;//01
				BLY->BLY_CODOPC,;//02
				BLY->BLY_TIPO,;//03
				BLY->BLY_VALCH,;//04
				BLY->BLY_VALFIX,;//05
				BLY->BLY_PRINCI,;//06
				BLY->BLY_VIGDE,;//07
				BLY->BLY_VIGATE,;//08
				iIf(lBLYComPar,BLY->BLY_COMPAR,""),;//09
				"BLY",;//10
				lCritIt})//11
				
				lFound	:= .t.
			endIf
			BLY->(dbSkip())
		endDo
	else
		BLY->(dbSetOrder(2))
		if BLY->(msSeek(xFilial("BLY")+cCodInt+cCodRDA+cCodPad+cCodPro))
			
			while !BLY->(eof()) .and. xFilial("BLY")+cCodInt+cCodRDA+cCodPad+allTrim(cCodPro) == BLY->(BLY_FILIAL+BLY_CODINT+BLY_CODRDA+BLY_CPADOC)+allTrim(BLY->BLY_CODOPC)
				
				dVigDe := BLY->BLY_VIGDE
				dVigAte:= BLY->BLY_VIGATE
				//-------------------------------------------------
				//| Indica se o eh intervalo valido											|
				//-------------------------------------------------
				if   !( ( !empty(dVigDe) .and. !empty(dVigAte) .and. ((dDatPro < dVigDe) .or. (dDatPro > dVigAte))) .or. ;
						( !empty(dVigDe) .and. empty(dVigAte) .and. dDatPro < dVigDe  ) .or.;
						( empty(dVigDe) .and. !empty(dVigAte) .and. dDatPro > dVigAte  ))  .and. BLY->BLY_ATIVO == '1'
					lCritIt	:= .t.
					aadd(aRet,{BLY->BLY_CPADOC,;//01
					BLY->BLY_CODOPC,;//02
					BLY->BLY_TIPO,;//03
					BLY->BLY_VALCH,;//04
					BLY->BLY_VALFIX,;//05
					BLY->BLY_PRINCI,;//06
					BLY->BLY_VIGDE,;//07
					BLY->BLY_VIGATE,;//08
					iIf(lBLYComPar,BLY->BLY_COMPAR,""),;//09
					"BLY",;//10
					lCritIt})//11
					
					lFound	:= .t.
					
				endIf
				BLY->(dbSkip())
			endDo
			
		endIf
	endIf
endIf
//-------------------------------------------------
// Classe de Pacote
//-------------------------------------------------
if !lFound
	B42->(dbSetOrder(1))
	if B42->(msSeek(xFilial("B42")+cCodInt+cTipPreGui+cCodPad+cCodPro))
		while !B42->(eof()) .and. xFilial("B42")+cCodInt+cTipPreGui+cCodPad+allTrim(cCodPro) == B42->(B42_FILIAL+B42_CODINT+B42_TIPPRE+B42_CODPAD)+allTrim(B42->B42_CODPRO)
			
			dVigDe := B42->B42_VIGDE
			dVigAte:= B42->B42_VIGATE
			//-------------------------------------------------
			//| Indica se o eh intervalo valido											|
			//-------------------------------------------------
			if   !( ( !empty(dVigDe) .and. !empty(dVigAte) .and. ((dDatPro < dVigDe) .or. (dDatPro > dVigAte))) .or. ;
					( !empty(dVigDe) .and. empty(dVigAte) .and. dDatPro < dVigDe  ) .or.;
					( empty(dVigDe) .and. !empty(dVigAte) .and. dDatPro > dVigAte  )) .and. B42->B42_ATIVO == '1'
				
				aadd(aRet,{B42->B42_CPADOC,;//01
				B42->B42_CODOPC,;//02
				B42->B42_TIPO,;//03
				B42->B42_VALCH,;//04
				B42->B42_VALFIX,;//05
				B42->B42_PRINCI,;//06
				B42->B42_VIGDE,;//07
				B42->B42_VIGATE,;//08
				iIf(B42->(fieldPos("B42_COMPAR")) > 0,B42->B42_COMPAR,""),;//09
				"B42",;
					lCritIt})//10
				
				lFound	:= .t.
			endIf
			B42->(dbSkip())
		endDo
	endIf
endIf


//-------------------------------------------------
// Proceimento pacote   (BLE)
//-------------------------------------------------
if !lFound
	BLE->(dbSetOrder(1))
	if BLE->(msSeek(xFilial("BLE")+cCodInt+cCodPad+cCodPro)) .and. !lCritIt
		
		while !BLE->(eof()) .and. xFilial("BLE")+cCodInt+cCodPad+cCodPro == BLE->(BLE_FILIAL+BLE_CODINT+BLE_CODPAD+BLE_CODPRO)
			
			dVigDe := BLE->BLE_VIGDE
			dVigAte:= BLE->BLE_VIGATE
			//-------------------------------------------------
			//| Indica se o eh intervalo valido											|
			//-------------------------------------------------
			if   !( ( !empty(dVigDe) .and. !empty(dVigAte) .and. ((dDatPro < dVigDe) .or. (dDatPro > dVigAte))) .or. ;
					( !empty(dVigDe) .and. empty(dVigAte) .and. dDatPro < dVigDe  ) .or.;
					( empty(dVigDe) .and. !empty(dVigAte) .and. dDatPro > dVigAte  ))  .and. BLE->BLE_ATIVO == '1'
				
				aadd(aRet,{BLE->BLE_CPADOC,;//01
				BLE->BLE_CODOPC,;//02
				BLE->BLE_TIPO,;//03
				BLE->BLE_VALCH,;//04
				BLE->BLE_VALFIX,;//05
				BLE->BLE_PRINCI,;//06
				BLE->BLE_VIGDE,;//07
				BLE->BLE_VIGATE,;//08
				iIf(BLE->(fieldPos("BLE_COMPAR")) > 0,BLE->BLE_COMPAR,""),;//09
				"BLE",;//10
				lCritIt})//11
				
				lFound	:= .t.
			endIf
			BLE->(dbSkip())
		endDo
	else
		BLE->(dbSetOrder(2)) //BLE_FILIAL+BLE_CODINT+BLE_CPADOC+BLE_CODOPC
		if BLE->(msSeek(xFilial("BLE")+cCodInt+cCodPad+cCodPro))
			
			while !BLE->(eof()) .and. xFilial("BLE")+cCodInt+cCodPad+cCodPro == BLE->(BLE_FILIAL+BLE_CODINT+BLE_CPADOC+BLE_CODOPC)
				
				dVigDe := BLE->BLE_VIGDE
				dVigAte:= BLE->BLE_VIGATE
				//-------------------------------------------------
				//| Indica se o eh intervalo valido											|
				//-------------------------------------------------
				if   !( ( !empty(dVigDe) .and. !empty(dVigAte) .and. ((dDatPro < dVigDe) .or. (dDatPro > dVigAte))) .or. ;
						( !empty(dVigDe) .and. empty(dVigAte) .and. dDatPro < dVigDe  ) .or.;
						( empty(dVigDe) .and. !empty(dVigAte) .and. dDatPro > dVigAte  ))  .and. BLE->BLE_ATIVO == '1'
					lCritIt:=.t.
					aadd(aRet,{BLE->BLE_CPADOC,;//01
					BLE->BLE_CODOPC,;//02
					BLE->BLE_TIPO,;//03
					BLE->BLE_VALCH,;//04
					BLE->BLE_VALFIX,;//05
					BLE->BLE_PRINCI,;//06
					BLE->BLE_VIGDE,;//07
					BLE->BLE_VIGATE,;//08
					iIf(BLE->(fieldPos("BLE_COMPAR")) > 0,BLE->BLE_COMPAR,""),;//09
					"BLE",;//10
					lCritIt})//11
					
					lFound	:= .t.
				endIf
				BLE->(dbSkip())
			endDo
		endIf
	endIf
	
endIf

eval(bRest)

return aRet

/*/{Protheus.doc} PLSRETPORTE
Retorna o Porte do Procedimento
@type function
@author TOTVS
@since 09.10.07
@version 1.0
/*/
function PLRETPORTE(cCodPad,cCodPro,cIntPad,cCodTab,dDatPro)
local cPorte	:= ""
local cUnidMed  := getNewPar("MV_PLUNPOR","PPM")//Define a unidade de medida para pesquisar Porte
local cSQL      := ""

default cCodPad := ""
default cCodPro := ""
default cIntPad := PLSINTPAD()
default cCodTab := ""
default dDatPro := stod("")

cCodTab:=cIntPad+cCodTab
//-------------------------------------------------
// Efetua busca...TDE
//-------------------------------------------------
cSQL := "SELECT BD4_CODPRO,BD4_CODIGO,BD4_PORMED FROM " + retSqlName("BD4")
cSQL += " WHERE BD4_FILIAL = '"+xFilial("BD4")+"' AND "
cSQL += "BD4_CODTAB = '"+cCodTab+"' AND BD4_CDPADP = '"+cCodPad+"'AND BD4_CODPRO = '"+cCodPro+"' AND "
cSQL += "BD4_CODIGO = '"+cUnidMed+"' AND ((BD4_VIGINI <> '' AND BD4_VIGFIM <> '' AND "
cSQL += "BD4_VIGINI <= '"+dtos(dDatPro)+"' AND BD4_VIGFIM >= '"+dtos(dDatPro)+"') OR BD4_VIGINI = '' AND "
cSQL += "BD4_VIGFIM = '') AND D_E_L_E_T_ <> '*' "

PLSQuery(cSQL,"TrbPORTE")

if !TrbPORTE->(eof())
	cPorte:= TrbPORTE->BD4_PORMED
else
	cPorte:=""
endIf

if existBlock("PLRETPOR")
	cPorte := execBlock("PLRETPOR",.f.,.f.,{cCodPad,cCodPro,cIntPad,cCodTab,dDatPro,cPorte})
endIf

TrbPORTE->(DbCloseArea())

//Abrir uma area para evitar erro de area not exist
DbSelectArea("BR8")

return (cPorte)

/*/{Protheus.doc} PLSPARCOP
Parcelamento de Co-Participação
@type function
@author TOTVS
@since 02.01.08
@version 1.0
/*/
function PLSPARCOP(cTipo,cNextFase,cChaveGui,cMatricUsr)
local nI			:= 0
local cCodLanBSQ	:= ""
local nVlrParcela	:= 0
local cMesAux		:= ""
local cAnoAux		:= ""
local cCodSeq		:= ""
local cSql			:= ""
local _nH
local aNivel		:= {}
local cAnoTel 		:= Space(TamSX3("BD5_ANOPAG")[1])	//Pega o tamanho do campo mes da tabela BD5
local cMesTel 		:= Space(TamSX3("BD5_MESPAG")[1])	//Pega o tamanho do cmapo ano da tabela BD5
local lGuiaTel		:= iIf(IsInCallStack("PLSA500FAS") .Or. IsInCallStack("PLSA500ACT"), .t., .f.)

aNivel := PLSRETNCB(SubStr(cMatricUsr,1,4),SubStr(cMatricUsr,5,4),SubStr(cMatricUsr,9,6),nil)

// fase pronta
if cNextFase == PRONTA
	//-------------------------------------------------
	// Pesquisa o codigo do tipo de deb/cred relacionado ao lanc. de
	// faturamento de parcelamento de Co-Participação (181)...
	//-------------------------------------------------
	cSql := "SELECT BSP_CODSER FROM "+retSqlName("BSP")+" WHERE BSP_FILIAL = '"+xFilial("BSQ")+"' "
	cSql += "AND BSP_CODLAN = '181' "
	cSql += "AND D_E_L_E_T_ = ' ' "
	PlsQuery(cSql, "TRBBSP")
	
	TRBBSP->( dbGotop() )
	cCodLanBSQ := TRBBSP->BSP_CODSER
	
	//-------------------------------------------------
	// Fecha area de trabalho temporaria...
	//-------------------------------------------------
	TRBBSP->(dbClosearea())
	
	if existBlock("PL720PCO")
		execBlock("PL720PCO",.f.,.f.)
	endIf
	
	nVlrParcela:= (BD5->BD5_VLRPF / BD5->BD5_NPARCE)
	
	cAnoAux	:=	BD5->BD5_ANOPAG
	cMesAux	:=	BD5->BD5_MESPAG
	
	_nH := PLSAbreSem("PL720DB.SMF")
	
	//-------------------------------------------------
	//Abre janela para digitacao de mes e ano auxiliar,
	//apenas se for mudanca de fase da guia.
	//-------------------------------------------------
	cMesTel	:= BD5->BD5_MESPAG
	cAnoTel	:= BD5->BD5_ANOPAG
	
	if lGuiaTel
		DEFINE MSDIALOG oDlgDT TITLE STR0120 FROM 0,0 TO 120,230 PIXEL	//"Data Inicial Lançamento"
		@ 010,002 Say STR0121 Size 030, 009 PIXEL COLOR CLR_BLUE				//"Mês Auxiliar: "
		@ 010,055 MSGet oEdit1 var cMesTel Picture "@!" Size 008, 009 OF oDlgDT PIXEL COLOR CLR_BLACK
		@ 025,002 Say STR0122 Size 030, 009 PIXEL COLOR CLR_BLUE				//"Ano Auxiliar: "
		@ 025,055 MSGet oEdit2 var cAnoTel Picture "@!" Size 015, 009 OF oDlgDT PIXEL COLOR CLR_BLACK
		oBtn1 := tButton():New(040,55,STR0123,,{|| lOk := PlsDTOK(cMesAux,cMesTel,cAnoAux,cAnoTel), iIf(lOk, oDlgDT:End(), MsgStop(STR0125))},048,014,,,,.t.)  //"Confirmar"###"Verifique as informações digitadas."
		ACTIVATE MSDIALOG oDlgDT CENTERED
		
		cAnoAux := cAnoTel
		cMesAux := cMesTel
	endIf
	
	for nI:= 1 to BD5->BD5_NPARCE
		
		cCodSeq := PLSA625Cd("BSQ_CODSEQ","BSQ",1,"D_E_L_E_T_"," ")
		
		BSQ->(recLock("BSQ",.t.))
		
		BSQ->BSQ_FILIAL := xFilial("BSQ")
		BSQ->BSQ_CODSEQ := cCodSeq
		BSQ->BSQ_USUARI := cMatricUsr + Modulo11(cMatricUsr)
		BSQ->BSQ_CODINT := BD5->BD5_CODOPE
		BSQ->BSQ_CODEMP := BD5->BD5_CODEMP
		BSQ->BSQ_CONEMP := BD5->BD5_CONEMP
		BSQ->BSQ_VERCON := BD5->BD5_VERCON
		BSQ->BSQ_SUBCON := BD5->BD5_SUBCON
		BSQ->BSQ_VERSUB := BD5->BD5_VERSUB
		BSQ->BSQ_MATRIC := BD5->BD5_MATRIC
		BSQ->BSQ_TIPO   := Posicione("BSP",1,xFilial("BSP")+cCodLanBSQ,"BSP_TIPSER")
		BSQ->BSQ_CODLAN := cCodLanBSQ
		BSQ->BSQ_VALOR  := nVlrParcela
		BSQ->BSQ_GUIA   := cChaveGui
		BSQ->BSQ_ANO    := cAnoAux
		BSQ->BSQ_MES    := cMesAux
		BSQ->BSQ_NPARCE := allTrim(strZero(nI,2))
		BSQ->BSQ_COBNIV	:= iIf(aNivel[1],aNivel[5],"")
		BSQ->BSQ_AUTOMA	:= "1"
		BSQ->BSQ_OBS	:= STR0124
		
		BSQ->(msUnLock())
		
		if cMesAux == "12"
			cMesAux := "01"
			cAnoAux := allTrim(str(Val(cAnoAux)+1))
		else
			cMesAux := strZero(Val(cMesAux)+1,2)
		endIf
		
	next nI
	
	PLSFechaSem(_nH,"PL720DB.SMF")
	if getNewPar("MV_PLSGCGP","0") == "1"
		// para não gerar co participação no BDH
		cSql := "UPDATE "+retSqlName("BD6")+" SET BD6_BLOCPA = '1',BD6_VLRPF=0 WHERE "
		cSql += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
		cSql += "BD6_CODOPE = '"+BD5->BD5_CODOPE+"' AND "
		cSql += "BD6_CODLDP = '"+BD5->BD5_CODLDP+"' AND "
		cSql += "BD6_CODPEG = '"+BD5->BD5_CODPEG+"' AND "
		cSql += "BD6_NUMERO = '"+BD5->BD5_NUMERO+"' AND "
		cSql += "BD6_ORIMOV = '"+BD5->BD5_ORIMOV+"' AND "
		cSql += "D_E_L_E_T_ = ' '"
		TCSQLExec(cSql)
	endIf
	
	// QUANDO for RETORNAR A FASE
elseIf cTipo == RETORNAFASE .and. cNextFase == DIGITACAO

	//Deleta os debitos de parcelamento da guia criados no BSQ
	cSql := "UPDATE "+retSqlName("BSQ")+" SET D_E_L_E_T_ = '*' "
	cSql += "WHERE BSQ_FILIAL='"+xFilial("BSQ")+"' AND "
	cSql += "BSQ_GUIA = '"+cChaveGui+"' AND "
	cSql += "D_E_L_E_T_ = ' '"
	TCSQLEXEC(cSql)
	
	// para gerar co participação no BDH
	cSql := "UPDATE "+retSqlName("BD6")+" SET BD6_BLOCPA = '0' WHERE "
	cSql += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
	cSql += "BD6_CODOPE = '"+BD5->BD5_CODOPE+"' AND "
	cSql += "BD6_CODLDP = '"+BD5->BD5_CODLDP+"' AND "
	cSql += "BD6_CODPEG = '"+BD5->BD5_CODPEG+"' AND "
	cSql += "BD6_NUMERO = '"+BD5->BD5_NUMERO+"' AND "
	cSql += "BD6_ORIMOV = '"+BD5->BD5_ORIMOV+"' AND "
	cSql += "D_E_L_E_T_ = ' '"
	TCSQLExec(cSql)
	
endIf

return

/*/{Protheus.doc} PLSVALPARC
Validação de Parcelamento de Co-Participação
@type function
@author TOTVS
@since 02.01.08
@version 1.0
/*/
function PLSVALPARC(aRetCom,lValido,cLocalExec)
local nCount      := 0
local aDados      := {}
local cCodLanBSQ  := ""
local cSql        := ""
local nI          := 0
local nVlMinPar   := getNewPar("MV_PLVLMPA",10)

// Pesquisa o codigo do tipo de deb/cred relacionado ao lanc. de
// faturamento de parcelamento de Co-Participação (181)...
cSql := "SELECT BSP_CODSER FROM "+retSqlName("BSP")+" WHERE BSP_FILIAL = '"+xFilial("BSQ")+"' "
cSql += "AND BSP_CODLAN = '181' "
cSql += "AND D_E_L_E_T_ = ' ' "
PlsQuery(cSql, "TRBBSP")

// Conta os registros obtidos... permitido no maximo 1 registro...
TRBBSP->( dbEval({|| nCount ++ }) )

// Verifica se o retorno eh valido...
if nCount == 0
	
	PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec)
	aadd(aRetCom,{{__aCdCri032[1],STR0103,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,"","","",""}}) //"Não existe cadastrado nenhum TIPO DE LANC. DE DÉBITO relacionado ao código '181' referente DÉBITO, para gerar o Parcelamento de Co-Participação."
	lValido := .f.
	
elseIf nCount > 1

	PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec)
	aadd(aRetCom,{{__aCdCri032[1],STR0104,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,"","","",""}}) //"Existe mais de um TIPO DE LANC. DE DÉBITO relacionado ao código '181'referente DÉBITO, para gerar o Parcelamento de Co-Participação."
	lValido := .f.
	
endIf

// Fecha area de trabalho temporaria...
TRBBSP->(dbClosearea())

if round( BD5->BD5_VLRPF / BD5->BD5_NPARCE, 2 ) < nVlMinPar

	PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec)
	aadd(aRetCom,{{__aCdCri032[1],STR0105+"   "+ allTrim(str(nVlMinPar,17,2))+"   "+STR0106+"   "+allTrim(str(round(BD5->BD5_VLRPF/BD5->BD5_NPARCE,2))),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,"","","",""}}) //"O Valor da parcela de Co-Participação gerada é inferior ao valor minino informado no parametro MV_PLVLMPA que indica"###"e o valor das parcelas é de"
	lValido := .f.
	
endIf

//para evitar erro de área já em uso.
dbSelectArea("BD5")

return (aRetCom)

/*/{Protheus.doc} PLSVLDPARC
Valid Num Parcela de Co-Participação
@type function
@author TOTVS
@since 08.01.08
@version 1.0
/*/
function PLSVLDPARC(cNumParc)
local lRet     := .t.
local nMaxPar  := getNewPar("MV_PLNMADI",8)

if cNumParc > nMaxPar
	MsgStop(STR0107+"   "+allTrim(str(nMaxPar,2))+"   "+STR0108+"   "+allTrim(str(cNumParc))) //"A quantidade de parcela supera o limite informado no parametro MV_PLNMADI que indica"###"e o campo Número de parcelas está com"
	lRet := .f.
endIf

return(lRet)

/*/{Protheus.doc} PL720BOk
@type function
@author Daher
@since 08.01.08
@version 1.0
/*/
function PL720BOk()
local lRet := .t.
local cAliIte := "BD6"

//-------------------------------------------------
//Verifica se tem dente a ser informado
//-------------------------------------------------
if Type("M->"+cAliIte+"_CODPAD") <> "U" .and. Type("M->"+cAliIte+"_CODPRO") <> "U" .and. Type("M->"+cAliIte+"_DENREG") <> "U"
	B05->( dbSetOrder(1) )//B05_FILIAL + B05_CODPAD + B05_CODPSA + B05_CODIGO + B05_TIPO
	if B05->( msSeek( xFilial("B05")+&("M->"+cAliIte+"_CODPAD")+&("M->"+cAliIte+"_CODPRO") ) ) .and. empty( &("M->"+cAliIte+"_DENREG") )
		MsgStop(STR0115) //"Será necessário informar o dente/região para este procedimento."
		lRet := .f.
	endIf
endIf
//-------------------------------------------------
//Verifica se tem face a ser informado
//-------------------------------------------------
if Type("M->"+cAliIte+"_CODPAD") <> "U" .and. Type("M->"+cAliIte+"_DENREG") <> "U" ;
		.and. Type("M->"+cAliIte+"_FADENT") <> "U"
	BYL->(dbSetOrder(1))
	if BYL->(msSeek(xFilial("BYL")+&("M->"+cAliIte+"_CODPAD")+&("M->"+cAliIte+"_CODPRO")+&("M->"+cAliIte+"_DENREG"))) .and. empty(&("M->"+cAliIte+"_FADENT"))
		MsgStop(STR0112)//"Será necessário informar a(s) face(s) dentária(s) para este procedimento."
		lRet := .f.
	endIf
endIf

return lRet

/*/{Protheus.doc} LancFtCpo
@type function
@author TOTVS
@since 08.01.08
@version 1.0
/*/
function LancFtCpo(nFuncao)
local aRet := {}
/*
[1] = Nome do campo BDH
[2] = Codigo de lancamento de faturamento
[3] = Posicao da matriz de retorno do PLTIPATO.

Lancamentos de faturamento de Co-Participação:
116, 147, 148, 149, 150, 151, 152,153, 154, 155, 182, 183

Lancamentos de faturamento de Custo Operacional:
104, 127, 134, 137, 138, 139, 140, 141, 142, 143, 144, 145, 182, 183
*/

if nFuncao == 1
	aRet := {;
		{"BDH_VALOR" ,"116",1},;
		{"BDH_VALOR1","147",4},;
		{"BDH_VALOR2","148",5},;
		{"BDH_VALOR3","149",6},;
		{"BDH_VALOR4","150",7},;
		{"BDH_VALOR5","151",8},;
		{"BDH_VALOR6","152",9},;
		{"BDH_VALOR7","153",10},;
		{"BDH_VALOR8","154",11},;
		{"BDH_VALOR9","155",12},;
		{"BDH_VLRTIM","182",13},;
		{"BDH_VLRPES","183",14}}
elseIf nFuncao == 2
	aRet := {;
		{"BDH_VLRT21","168",1},;
		{"BDH_VLRT24","169",4},;
		{"BDH_VLRT25","170",5},;
		{"BDH_VLRT26","171",6},;
		{"BDH_VLRT27","172",7},;
		{"BDH_VLRT28","173",8},;
		{"BDH_VLRT29","174",9},;
		{"BDH_VLRT2A","175",10},;
		{"BDH_VLRT2B","176",11},;
		{"BDH_VLRT2C","177",12}}
elseIf nFuncao == 3
	aRet := {;
		{"BDH_VLRCOP","104",1},;
		{"BDH_VLRCP2","127",2},;
		{"BDH_VLRCP3","134",3},;
		{"BDH_VLRCP4","137",4},;
		{"BDH_VLRCP5","138",5},;
		{"BDH_VLRCP6","139",6},;
		{"BDH_VLRCP7","140",7},;
		{"BDH_VLRCP8","141",8},;
		{"BDH_VLRCP9","142",9},;
		{"BDH_VLRCPA","143",10},;
		{"BDH_VLRCPB","144",11},;
		{"BDH_VLRCPC","145",12},;
		{"BDH_VLRTIM","182",13},;
		{"BDH_VLRPES","183",14}}
elseIf nFuncao == 4
	aRet := {;
		{"BDH_VLRT11","156",1},;
		{"BDH_VLRT12","157",2},;
		{"BDH_VLRT13","158",3},;
		{"BDH_VLRT14","159",4},;
		{"BDH_VLRT15","160",5},;
		{"BDH_VLRT16","161",6},;
		{"BDH_VLRT17","162",7},;
		{"BDH_VLRT18","163",8},;
		{"BDH_VLRT19","164",9},;
		{"BDH_VLRT1A","165",10},;
		{"BDH_VLRT1B","166",11},;
		{"BDH_VLRT1C","167",12},;
		{"BDH_VLRTIM","182",13},;
		{"BDH_VLRPES","183",14}}
endIf

return(aRet)

/*/{Protheus.doc} PlRtLBXZ
@type function
@author Daher
@since 08.01.08
@version 1.0
/*/
function PlRtLBXZ()
local cSQL     := ""
local cFilBXZ  := xFilial("BXZ")

//tratamento de performance
// o reccount nao faz acesso ao banco de dados..
__aLanBXZ := {}
if len(__aLanBXZ) != BXZ->(Reccount())
	
	//propositalmente neste ponto nao trata a filial nem d_e_l_e_t_, para efeito de otimizacao
	//visto que o reccount() nao considera filial nem d_e_l_e_t_
	//o tratamento da filial e do d_e_l_e_t_ vai ser lah embaixo
	cSQL := "SELECT BXZ_CODOPE,BXZ_CODLAN,BXZ_CODLOC,BXZ_CODPAD,"
	cSQL += "BXZ_CODPSA,BXZ_CODPRO,BXZ_VERPRO,BXZ_SUBCON,BXZ_TIPSER,"
	cSQL += "D_E_L_E_T_ del,BXZ_FILIAL fil FROM "+retSqlName("BXZ")
	cSQL := ChangeQuery(cSQL)
	dbUseArea(.t.,"TOPCONN",TCGENQRY(,,cSQL),"PLSBUSBXZ",.f.,.t.)
	PLSBUSBXZ->(DBEval( { | | aadd(__aLanBXZ, {BXZ_CODOPE,BXZ_CODLAN,BXZ_CODLOC,;
		BXZ_CODPAD,BXZ_CODPSA,BXZ_CODPRO,;
		BXZ_VERPRO,BXZ_SUBCON,;
		del,fil,BXZ_TIPSER}) }))
	
	PLSBUSBXZ->(DBEval( { | | aadd(__aLanFil, {BXZ_CODOPE,BXZ_CODLAN,BXZ_CODLOC,;
		BXZ_CODPAD,BXZ_CODPSA,BXZ_CODPRO,;
		BXZ_VERPRO,BXZ_SUBCON,;
		del,fil,BXZ_TIPSER})}, {|| empty(del) .and. fil == cFilBXZ} ))
	
	PLSBUSBXZ->(DbCloseArea())
endIf

return __aLanFil

/*/{Protheus.doc} PLSGRVHORE
Gravacao
@type function
@author TOTVS
@since 12.03.10
@version 1.0
/*/
function PLSGRVHORE(cNumPeg,cLocalExec,cTipoGrv,dDatPro,cHora,aItens,aUnMed,cOrimov,;
		cOpeMov,cMatric,cCodPSol,cCodPExe,cNumImp,cTipPre,cCodRda,cCodLDP,;
		cTipo,cCodLoc,cCodEsp,cTipoGuia,cCid,nQtNasV,nQtNasM,nQtNasP,nQtObtP,nQtObAR,cTipFat,;
		cCidObt,cNrdCob,cObtMul,cTipAlt,cNrdCnv,cLotGui,cArqImp,cNFSS,cNumLib,aTipPart)

local nFor			:= 0
local nPos			:= 0
local nI			:= 1
local nForCpo 		:= 1
local nForY 		:= 1
local cSeqMov 		:= ""
local cCodPad 		:= ""
local cCodPro 		:= ""
local cDescri		:= ""
local nQtdPro 		:= ""
local cHorIni 		:= ""
local cHorFim 		:= ""
local dDtProIte		:= ""
local nVlrApr		:= ""
local cDente  		:= ""
local cFace   		:= ""
local cAliasPLS		:= "BE4"
local lNCir	 		:= .f.
local lRet			:= .t.

default dDatPro 	:= stod('')
default cHora       := ""
default aUnMed      := PLSXBKC()

BE4->( dbSetOrder(1) )
if BE4->( msSeek( xFilial(cAliasPLS)+cNumPeg ) )//pesquiso a solicitacao
	
	if allTrim(cTipFat) == 'P' //se for faturamento parcial eu crio uma nova gih vinculada a gih principal
		
		PLSICM(cOpeMov,cMatric,cTipoGrv,cLocalExec,cCodPSol,cCodPExe,dDatPro,cHora,cNumImp,cCodRda,;
				cCodLDP,cTipo,cCodLoc,cCodEsp,cTipoGuia,cCid,nQtNasV,nQtNasM,nQtNasP,nQtObtP,nQtObAR,cTipFat,;
				cCidObt,cNrdCob,cObtMul,cTipAlt,cNrdCnv,cLotGui,aItens,cArqImp,cNumLib,aTipPart,;
				"BE4",.f.,'2')
		
		return lRet
	endIf
	
	
	//operadoras querem carregar todos eventos das internações independente do que existe na solicitação
	if getNewPar("MV_PDELBDS",'1') == '1'
		cChaveGui := xFilial(cAliasPLS)+cNumPeg+cOrimov
		cSQL := "SELECT R_E_C_N_O_ REC FROM "+retSqlName("BD6")+" WHERE "
		cSQL += "BD6_FILIAL = '"+xFilial(cAliasPLS)+"' AND "
		cSQL += "BD6_CODOPE = '"+&(cAliasPLS+"->"+cAliasPLS+"_CODOPE")+"' AND "
		cSQL += "BD6_CODLDP = '"+&(cAliasPLS+"->"+cAliasPLS+"_CODLDP")+"' AND "
		cSQL += "BD6_CODPEG = '"+&(cAliasPLS+"->"+cAliasPLS+"_CODPEG")+"' AND "
		cSQL += "BD6_NUMERO = '"+&(cAliasPLS+"->"+cAliasPLS+"_NUMERO")+"' AND "
		cSQL += "BD6_ORIMOV = '"+&(cAliasPLS+"->"+cAliasPLS+"_ORIMOV")+"' AND "
		cSQL += "D_E_L_E_T_ <> '*' "
		PLSQuery(cSQL,"Trb")
		
		while ! Trb->(eof())
			
			BD6->(dbGoto(Trb->(REC)))
			BD7->(dbSetOrder(1))
			while BD7->(msSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
				BD7->(recLock("BD7",.f.))
				BD7->(DbDelete())
				BD7->(msUnLock())
			endDo
			BD6->(recLock("BD6",.f.))
			BD6->(DbDelete())
			BD6->(msUnLock())
			
			Trb->(dbSkip())
		endDo
		Trb->(DbCloseArea())
	endIf
	
	for nFor := 1 To len(aItens)
		
		cSeqMov 	:= PLSRETDAD(aItens[nFor],"SEQMOV")
		cCodPad 	:= PLSRETDAD(aItens[nFor],"CODPAD")
		cCodPro 	:= PLSRETDAD(aItens[nFor],"CODPRO")
		cDescri		:= PLSRETDAD(aItens[nFor],"DESCRI","")
		nQtdPro 	:= PLSRETDAD(aItens[nFor],"QTDAUT",0)
		cHorIni 	:= PLSRETDAD(aItens[nFor],"HORINI",cHora)
		cHorFim 	:= PLSRETDAD(aItens[nFor],"HORFIM",cHora)
		dDtProIte	:= PLSRETDAD(aItens[nFor],"DATPRO",dDatPro)
		nVlrApr		:= PLSRETDAD(aItens[nFor],"VLRAPR",0)
		nVlrApr		:= PLSRETDAD(aItens[nFor],"VLRAPR",nVlrApr)
		aTpPIte		:= PLSRETDAD(aItens[nFor],"ATPPAR",{})
		
		BR8->( dbSetOrder(1) )
		BR8->( msSeek(xFilial("BR8")+cCodPad+cCodPro) )
		
		aCpoNiv := PLSUpCpoNv(cCodPad,cCodPro,"BD6")
		
		BD6->( recLock("BD6",.t.) )
		
		for nForY := 1 To len(aCpoNiv)
			&(aCpoNiv[nForY,1]) := (aCpoNiv[nForY,2])
		next
		
		BD6->BD6_FILIAL := xFilial("BD6")
		BD6->BD6_SEQUEN := cSeqMov
		BD6->BD6_CODPAD := cCodPad
		BD6->BD6_CODPRO := cCodPro
		BD6->BD6_DESPRO := cDescri
		BD6->BD6_NIVEL  := BR8->BR8_NIVEL
		
		BD6->BD6_DATPRO := dDtProIte
		BD6->BD6_QTDPRO := nQtdPro
		BD6->BD6_VLRAPR := nVlrApr
		BD6->BD6_OPEORI := BA1->BA1_OPEORI
		BD6->BD6_CODPLA := BA3->BA3_CODPLA
		BD6->BD6_MODCOB := BA3->BA3_MODPAG
		BD6->BD6_TIPUSR := BA3->BA3_TIPOUS
		BD6->BD6_INCAUT := "1"
		BD6->BD6_STATUS := "1"
		BD6->BD6_CHVNIV := ""
		BD6->BD6_NIVAUT := ""
		BD6->BD6_INTERC := '0'
		BD6->BD6_NRAOPE := cNumLib
		
		cAlias	 := "BE4"
		aCposPad := (cAlias)->( DbStruct() )
		
		for nForCpo := 1 To len(aCposPad)
			cMacro := ( "BD6->BD6_" + Subs( aCposPad[nForCpo,1],5,10 ) )
			
			if Type(cMacro) <> "U" .and. !(allTrim("BD6_" + Subs(aCposPad[nForCpo,1],5,10) ) $ "BD6_DATPRO,BD6_HORPRO,BD6_CNPJED,BD6_VLRAPR,BD6_VLRPAG,BD6_VLRGLO,BD6_TPRDAE,BD6_QTDAPR,BD6_TIPUSR,BD6_RDAEDI,BD6_NOMEDI,BD6_TRDAED,BD6_RPEDI,BD6_ESPEDI,BD6_VLRMAN,BD6_VLRBPR")
				
				cCampoOri := (cAlias)->&( cAlias + "_" + Subs( aCposPad[nForCpo,1],5,10) )
				&(cMacro) := cCampoOri
			endIf
		next
		
		aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,;
							BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,BD6->BD6_SUBESP,BD6->(BD6_CODLOC+BD6_LOCAL),;
							BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"2","1",nil,iIf(!empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(BD6->BD6_TIPGUI==G_REEMBOLSO))
		
		if aCodTab[1]
			BD6->BD6_CODTAB := aCodTab[3]
			BD6->BD6_ALIATB := aCodTab[4]
		endIf
		if !empty(cHorIni)
			BD6->BD6_HORPRO := cHorIni
		endIf
		if !empty(cHorFim)
			BD6->BD6_HORFIM := cHorFim
		endIf
		BD6->BD6_CONMUS := '0'//desconsidero a guia para tratamento de qtd x periodicidade
		
		BD6->( msUnLock() )
		
		PLS720IBD7('',BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
					BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",BD6->BD6_SEQUEN,;
					BD6->BD6_ORIMOV,BD6->BD6_TIPGUI,BD6->BD6_DATPRO)
	next
endIf

if lResInt
	
	BD7->(dbSetOrder(1))//BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODUNM+BD7_NLANC
	BD6->(dbSetOrder(1))//BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO
	BKC->(dbSetOrder(1))//BKC_FILIAL+BKC_CODIGO+BKC_CODOPE+BKC_CODPAR
	
	if BD7->(DbSeek(xFilial("BD7")+cNumPeg))
	
		while BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO) == xFilial("BD7")+cNumPeg .and. !BD7->(eof())
			
			BR8->(dbSetOrder(1))
			BR8->(dbSeek(xFilial("BR8")+BD7->(BD7_CODPAD+BD7_CODPRO)))
			
			if empty(BD7->BD7_CODTPA) .and. BKC->(DbSeek(xFilial("BKC")+BD7->BD7_CODUNM+PlsIntPad())) .and. !BR8->BR8_TPPROC $ "1/2"
	
				BD7->( recLock("BD7",.f.) )
					BD7->BD7_CODTPA := BKC->BKC_CODPAR
					BD7->BD7_BLOPAG := "1"
					BD7->BD7_MOTBLO := __aCdCri169[1]
					BD7->BD7_DESBLO := PLSBCTDESC()
				BD7->( msUnLock() )
				
			elseIf BD7->BD7_BLOPAG <> "1"
			
				BD7->( recLock("BD7",.f.) )
					BD7->BD7_MOTBLO := ""
					BD7->BD7_DESBLO := ""
				BD7->( msUnLock() )
				
			endIf
			
		BD7->(dbSkip())
		endDo
		
	endIf
	
	// Limpa descricao e motivo de bloqueio BD6
	if BD6->(DbSeek(xFilial("BD6")+cNumPeg))

		while BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO) == xFilial("BD6")+cNumPeg .and. !BD6->(eof())
			
			if BD6->BD6_BLOCPA <> '1' .or. BD6->BD6_BLOPAG <> '1' 

				BD6->( recLock("BD6",.f.) )
			
					if BD6->BD6_BLOCPA <> '1'
						BD6->BD6_MOTBPF := ""
						BD6->BD6_DESBPF := ""
					endIf
				
					if BD6->BD6_BLOPAG <> '1'
						BD6->BD6_MOTBPG := ""
						BD6->BD6_DESBPG := ""
					endIf
				
				BD6->( msUnLock() )
				
			endIf
			
		BD6->(dbSkip())
		endDo
		
	endIf
	
endIf

return(lRet)

/*/{Protheus.doc} PLSPARBD7
@type function
@author TOTVS
@since 17.07.08
@version 1.0
/*/
function PLSPARBD7(cChave,aUnMed,aTpPIte,cLocalExec,cTipoGrv,lNCir,lBloq,cNumGui)
local nI 		:= 0
local cCodPar  	:= ""
local cCodRPar 	:= ""
local cNomRPar 	:= ""
local cCrmRPar 	:= ""
local cSlgRPar 	:= ""
local cEstRPar 	:= ""
local cNomEPar 	:= ""

default lBloq	:= .f.
default lNCir	:= .f.
default cNumGui := .f.

//-------------------------------------------------
// Posiciona no bd7
//-------------------------------------------------
BD7->( dbSetOrder(1) ) //BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_SEQUEN + BD7_CODUNM + BD7_NLANC
if BD7->( msSeek( xFilial("BD7")+cChave ) )
	while !BD7->( eof() ) .and. xFilial("BD7")+cChave == BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
		//-------------------------------------------------
		// Monta informacao da rda, executante e participacao
		//-------------------------------------------------
		if len(aTpPIte) > 0
			for nI:=1 To len(aTpPIte)
				if aTpPIte[nI,8] .Or. lNCir
					if Ascan( aUnMed,{ |x| x[1] == allTrim(BD7->BD7_CODUNM)+allTrim(aTpPIte[nI,1]) } ) > 0 .Or. (lNCir .and. !aTpPIte[nI,8])
						cCodPar  		:= allTrim(aTpPIte[nI,1])
						cCodRPar 		:= aTpPIte[nI,2]
						cNomRPar 		:= aTpPIte[nI,3]
						cSlgRPar 		:= aTpPIte[nI,5]
						cCrmRPar 		:= aTpPIte[nI,4]
						cEstRPar 	  	:= aTpPIte[nI,6]
						cNomEPar 	  	:= aTpPIte[nI,7]
						aTpPIte[nI,8]	:= .f.
						Exit
					endIf
				endIf
			next
		endIf
		//-------------------------------------------------
		// Se tem participacao atualiza o bd7
		//-------------------------------------------------
		if !empty(cCodPar)
			//-------------------------------------------------
			// Para definicao do pagamento do medico
			//-------------------------------------------------
			if empty(BD7->BD7_CODTPA) .Or. allTrim(BD7->BD7_CODTPA) == "0"
				BD7->( recLock("BD7",.f.) )
				BD7->BD7_CODTPA := cCodPar
				if !empty(cCodRPar)
					BD7->BD7_CODRDA := cCodRPar
					BD7->BD7_NOMRDA := cNomRPar
					BD7->BD7_SIGLA  := cSlgRPar
					BD7->BD7_REGPRE := cCrmRPar
					BD7->BD7_ESTPRE := cEstRPar
					BD7->BD7_NOMPRE := cNomEPar
				endIf
				//-----------------------------------------------
				// Bloqueia a composicao do procedimento que tem equipe mais nao teve a participacaio definida na equipe
				//-----------------------------------------------
				if lBloq
					if len(aTpPIte)>0 .and. cCodPar == "0" .and. PLSPOSGLO(PLSINTPAD(),__aCdCri169[1],__aCdCri169[2],cLocalExec,,cTipoGrv) .and. PLSCHKCRI( {'BAU',cCodRPar,__aCdCri169[1]} )
						BD7->BD7_BLOPAG := "1"
						BD7->BD7_MOTBLO := __aCdCri169[1]
						BD7->BD7_DESBLO := PLSBCTDESC()
					endIf
				endIf
				BD7->( msUnLock() )
			endIf
		endIf
		cCodPar  := ""
		cCodRPar := ""
		cCrmRPar := ""
		cSlgRPar := ""
		cEstRPar := ""
		cNomRPar := ""
		cNomEPar := ""
		BD7->( dbSkip() )
	endDo
endIf

return

/*/{Protheus.doc} PlRetPerGl
Retorna o total de glosa quando e analise de glosa por critica
@type function
@author TOTVS
@since 29.06.11
@version 1.0
/*/
function PlRetPerGl(aItensGlo)
local aArea			:= getArea()
local nI 			:= 0
local nPercGlo 		:= 0

default aItensGlo 	:= {}

// Pego a participacao
if empty(BD7->BD7_CODTPA)
	cGrauPa := PLSGrauUM(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD7->BD7_CODUNM,BD6->BD6_DATPRO,"2")[2]
else
	cGrauPa := BD7->BD7_CODTPA
endIf

// Analiso as glosas
for nI := 1 to len(aItensGlo)
	
	if (aItensGlo[nI,3] + aItensGlo[nI,2] != 0) .and. aItensGlo[nI,11] == '1'

		// Mesma sequencia e foi analisado pela critica
		if aItensGlo[nI,1] == BD6->BD6_SEQUEN .and. aItensGlo[nI,8] == "2" .and. ( (aItensGlo[nI,9] == cGrauPa) .or. empty(aItensGlo[nI,9]) )

			nPercGlo += aItensGlo[nI,15]
			
			if nPercGlo >= 100
				nPercGlo := 100
				Exit
			endIf
			
		endIf
		
	endIf
	
next nI

restArea(aArea)

return nPercGlo

/*/{Protheus.doc} PlsDTOK
Valida o mes e ano digitado para geracao do debito/credito com parcelamento de co-participacao.
@type function
@author TOTVS
@since 12/07/10
@version 1.0
/*/
static function PlsDTOK(cMesAux,cMesTel,cAnoAux,cAnoTel)
local lRet := .t.

if cMesTel < cMesAux .and. cAnoTel <= cAnoAux
	lRet := .f.
endIf

if cAnoTel < cAnoAux
	lRet := .f.
endIf

if !cMesTel $ ('01/02/03/04/05/06/07/08/09/10/11/12')
	lRet := .f.
endIf

if empty(cMesTel) .Or. empty(cAnoTel)
	lRet := .f.
endIf

return(lRet)

/*/{Protheus.doc} PLSB47BD7
Grava BD7 em funcao da matriz
@type function
@author TOTVS
@since 19/08/11
@version 1.0
/*/
static function PLSB47BD7(aHeadB47,aColsB47,cChvProc)
local aArea     	:= getArea()
local nForCpo 	:= 1
local nForHea	:= 1
local cMacro	:= ""
local nPosLanc:= aScan(aHeadB47,{|x| allTrim(x[2]) == "B47_NLANC"})

default cChvProc := ""

BD7->(dbSetOrder(2))//BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_CODPAD + BD7_CODPRO + BD7_CODUNM + BD7_NLANC
//-------------------------------------------------
// Grava os BD7 com base nos B47
//-------------------------------------------------
for nForCpo := 1 To len(aColsB47)
	
	if !aColsB47[nForCpo][len(aColsB47[nForCpo])] .and. !empty(aColsB47[nForCpo,2]) .and. !BD7->(msSeek(BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_CODPAD+BD6_CODPRO+aColsB47[nForCpo,2]+aColsB47[nForCpo,nPosLanc])))
		
		if !empty(cChvProc)
			
			nPosCodPad := aScan(aHeadB47,{|x| x[2] == "B47_CODPAD"})
			nPosCodPro := aScan(aHeadB47,{|x| x[2] == "B47_CODPRO"})
			
			if allTrim(cChvProc) != allTrim(aColsB47[nForCpo,nPosCodPad])+allTrim(aColsB47[nForCpo,nPosCodPro])
				Loop
			endIf
			
		endIf
		
		BD7->( recLock("BD7",.t.) )
		//-------------------------------------------------
		// Compatibiliza campos identicos da acols
		//-------------------------------------------------
		for nForHea := 1 To len(aHeadB47)
			
			cMacro  := strTran("B47->"+aHeadB47[nForHea][2],"B47","BD7")
			
			if BD7->(fieldPos(strTran(aHeadB47[nForHea][2],"B47","BD7"))) > 0
				&cMacro := aColsB47[nForCpo][nForHea]
			endIf
		next
		//-------------------------------------------------
		// Compatibiliza campos identicos do bd6
		//-------------------------------------------------
		BD7->BD7_FILIAL := BD6->BD6_FILIAL
		BD7->BD7_CODOPE := BD6->BD6_CODOPE
		BD7->BD7_CODLDP := BD6->BD6_CODLDP
		BD7->BD7_CODPEG := BD6->BD6_CODPEG
		BD7->BD7_NUMERO := BD6->BD6_NUMERO
		BD7->BD7_ORIMOV := BD6->BD6_ORIMOV
		BD7->BD7_OPEUSR := BD6->BD6_OPEUSR
		BD7->BD7_CODEMP := BD6->BD6_CODEMP
		BD7->BD7_MATRIC := BD6->BD6_MATRIC
		BD7->BD7_TIPREG := BD6->BD6_TIPREG
		BD7->BD7_CODEMP := BD6->BD6_CODEMP
		BD7->BD7_CODPLA := BD6->BD6_CODPLA
		BD7->BD7_INTERC := BD6->BD6_INTERC
		BD7->BD7_TIPINT := BD6->BD6_TIPINT
		BD7->BD7_USUINT := BD6->BD6_USUINT
		BD7->BD7_TIPUSR := BD6->BD6_TIPUSR
		BD7->BD7_MODCOB := BA3->BA3_MODPAG
		BD7->BD7_CC     := BD6->BD6_CC
		BD7->BD7_SEQIMP := BD6->BD6_SEQIMP
		BD7->BD7_CLAINS := PLSCLAINS()
		BD7->BD7_NOMUSR := BD6->BD6_NOMUSR                                                      `
		BD7->BD7_CODLOC := BD6->BD6_CODLOC
		BD7->BD7_LOCAL  := BD6->BD6_LOCAL
		BD7->BD7_DESLOC := BD6->BD6_DESLOC
		BD7->BD7_CODRDA := BD6->BD6_CODRDA
		BD7->BD7_NOMRDA := BD6->BD6_NOMRDA
		BD7->BD7_SIGLA  := BD6->BD6_SIGLA
		BD7->BD7_CODESP := BD6->BD6_CODESP
		BD7->BD7_DESESP := BAQ->(Posicione("BAQ",1,xFilial("BAQ")+BD6->(BD6_OPERDA+BD6_CODESP),"BAQ_DESCRI"))
		BD7->BD7_TIPGUI := BD6->BD6_TIPGUI
		BD7->BD7_CID    := BD6->BD6_CID
		BD7->BD7_FASE   := BD6->BD6_FASE
		BD7->BD7_SITUAC := BD6->BD6_SITUAC
		BD7->BD7_TPGRV  := BD6->BD6_TPGRV
		BD7->BD7_CODPLA := BD6->BD6_CODPLA
		BD7->BD7_ANOPAG := BD6->BD6_ANOPAG
		BD7->BD7_MESPAG := BD6->BD6_MESPAG
		BD7->BD7_DATPRO := BD6->BD6_DATPRO
		BD7->BD7_INTERC := BD6->BD6_INTERC
		BD7->BD7_MODCOB := BA3->BA3_MODPAG
		BD7->BD7_DATPRO := BD6->BD6_DATPRO
		BD7->BD7_NUMIMP := BD6->BD6_NUMIMP
		BD7->BD7_LOCATE := BD6->BD6_CODLOC + BD6->BD6_LOCAL
		//-------------------------------------------------
		// Informacao do Profissional Executante
		//-------------------------------------------------
		if !empty(BD6->BD6_CDPFRE)
			BD7->BD7_SIGLA  := BD6->BD6_SIGEXE
			BD7->BD7_REGPRE := BD6->BD6_REGEXE
			BD7->BD7_ESTPRE := BD6->BD6_ESTEXE
			
			BD7->BD7_NOMPRE := BR8->( Posicione("BB0",1,xFilial("BB0")+BD6->BD6_CDPFRE,"BB0_NOME") )
		endIf
		BD7->BD7_CDPFPR := BD6->BD6_CDPFRE
		BD7->( msUnLock() )
		BD7->(confirmSX8())
	endIf
next

restArea(aArea)

return

/*/{Protheus.doc} PlRetAlias
Retorna o Alias com base no tipo de guia
@type function
@author TOTVS
@since 08/08/13
@version 1.0
/*/
function PlRetAlias(cCodOpe,cTipoGuia)
local cAliasRet := ""
local aAreaBCL 	:= BCL->(getArea())

BCL->(dbSetOrder(1))
if BCL->(msSeek(xFilial("BCL")+cCodOpe+cTipoGuia))
	cAliasRet := BCL->BCL_ALIAS
endIf
restArea(aAreaBCL)

return(cAliasRet)

/*/{Protheus.doc} pBusAuGui
Busca os honorarios de uma guia
@type function
@author Daher
@since 06/09/13
@version 1.0
/*/
function pBusAuGui(cAlias,lCirurgico,cTipoGuia)
local aRdaAux := {}
local cFilBAU := BAU->(xFilial("BAU"))
local nRecBD5 := 0
local nRecBE4 := 0
local nRecBD7 := 0
local nRecBAU := 0
local nRecBD6 := 0
local nOrdBD5 := 0
local nOrdBE4 := 0
local nOrdBD7 := 0
local nOrdBAU := 0
local nOrdBD6 := 0
local lBD7_CONSFT := BD7->(fieldPos("BD7_CONSFT")) > 0
local lBD7_PERVIA := BD7->(fieldPos("BD7_PERVIA")) > 0
local cSql 	  := ''
local cGuiInt := ''

if cTipoGuia == '06'
	cGuiInt := &(cAlias+"->"+cAlias+"_GUIINT")
elseIf cTipoGuia $ '02,10'
	cGuiInt := &(cAlias+"->"+cAlias+"_NRLBOR")
endIf

cSql := "select BD7.R_E_C_N_O_ RECBD7, BD6.R_E_C_N_O_ RECBD6 from "+retSqlName("BD7")+" BD7 ,"+retSqlName("BD6")+" BD6 "
cSql += "where BD7_FILIAL = '"+xFilial("BD7")+"' AND "
cSql += " 	   BD7_OPEUSR = '"+BD6->BD6_OPEUSR+"' AND "
cSql += " 	   BD7_CODEMP = '"+BD6->BD6_CODEMP+"' AND "
cSql += " 	   BD7_MATRIC = '"+BD6->BD6_MATRIC+"' AND "
cSql += " 	   BD7_TIPREG = '"+BD6->BD6_TIPREG+"' AND "
cSql += " 	   BD7_CODPAD = '"+BD6->BD6_CODPAD+"' AND "
cSql += " 	   BD7_CODPRO = '"+BD6->BD6_CODPRO+"' AND "
cSql += " 	   BD6_FILIAL = BD7_FILIAL AND "
cSql += " 	   BD6_CODOPE = BD7_CODOPE AND "
cSql += " 	   BD6_CODLDP = BD7_CODLDP AND "
cSql += " 	   BD6_CODPEG = BD7_CODPEG AND "
cSql += " 	   BD6_NUMERO = BD7_NUMERO AND "
cSql += " 	   BD6_ORIMOV = BD7_ORIMOV AND "
cSql += " 	   BD6_SEQUEN = BD7_SEQUEN AND "
cSql += " 	   BD6_CODPAD = BD7_CODPAD AND "
cSql += " 	   BD6_CODPRO = BD7_CODPRO AND "
cSql += " 	   BD6_DATPRO = '"+dtos(BD6->BD6_DATPRO)+"' AND "
cSql += " 	   BD6_HORPRO = '"+BD6->BD6_HORPRO+"' AND "

if cTipoGuia == '06'
	cSql += " 	   BD6_NUMERO <> '"+BD6->BD6_NUMERO+"' AND "//so vou buscar em outras guias...
endIf
cSql += " 	   BD6.R_E_C_N_O_ <> "+allTrim(str(BD6->(recno())))+"   AND "

if BD7->BD7_CODUNM $ "AUX,AUR" //auxiliares
	cRet := strTran(getNewPar("MV_PLSCHMP","HM,PPM,HMR"),",","','")
	cSql += " 	   BD7_CODUNM IN ('"+cRet+"') AND "
elseIf BD7->BD7_CODUNM == "AUA" //auxiliar do anestesista
	cRet := strTran(getNewPar("MV_PLSCHMA","PA,PAP,PAR"),",","','")
	cSql += " 	   BD7_CODUNM IN ('"+cRet+"') AND "
endIf
cSql += " 	   BD7.BD7_BLOPAG <> '1'  AND "
cSql += " 	   BD7.D_E_L_E_T_ = ' '  AND "
cSql += " 	   BD6.D_E_L_E_T_ = ' '  "

PLSQuery(cSql,"PGetBd7")
if  !PGetBd7->(eof())
	nRecBD5 := BD5->(recno());nRecBE4 := BE4->(recno());nRecBD7 := BD7->(recno());nRecBAU	:= BAU->(recno());nRecBD6 := BD6->(recno())
	nOrdBD5 := BD5->(indexOrd());nOrdBE4 := BE4->(indexOrd());nOrdBD7 := BD7->(indexOrd());nOrdBAU := BAU->(indexOrd());nOrdBD6 := BD6->(indexOrd())
	
	BD5->(dbSetOrder(1))
	BE4->(dbSetOrder(1))
	
	while !PGetBd7->(eof())
		BD7->(dbGoto(PGetBd7->RECBD7))
		if  (cTipoGuia == '06' .and. ;
				((BD5->(msSeek(BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO))) .and. allTrim(BD5->BD5_GUIINT) == allTrim(cGuiInt)) .or.;
				(BE4->(msSeek(BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO))) .and. allTrim(BE4->BE4_GUIINT) == allTrim(cGuiInt)))) .or.;
				(cTipoGuia == '02' .and. ;
				(BD5->(msSeek(BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO))) .and. allTrim(BD5->BD5_NRLBOR) == allTrim(cGuiInt)))
			
			BAU->(dbSetOrder(1))
			BAU->(msSeek(cFilBAU+BD7->BD7_CODRDA))
			aadd(aRdaAux,{  BD7->BD7_CODUNM,;
				BD7->BD7_CODRDA,;
				BD6->BD6_CODLOC,;
				BD7->BD7_CODESP,;
				0,;
				BAU->BAU_TIPPRE,;
				BD7->BD7_VLRAPR,;
				iIf(lBD7_PERVIA .and. lCirurgico,BD7->BD7_PERVIA,0),;
				BD7->BD7_NLANC,;
				iIf(lBD7_CONSFT,BD7->BD7_CONSFT,"1")})
			exit
		endIf
		PGetBd7->(dbSkip())
	endDo
	
	BD5->(dbSetOrder(nOrdBD5));BE4->(dbSetOrder(nOrdBE4));BD7->(dbSetOrder(nOrdBD7));BAU->(dbSetOrder(nOrdBAU));BD6->(dbSetOrder(nOrdBD6))
	BD5->(dbGoto(nRecBD5));BD6->(dbGoto(nRecBD6));	BE4->(dbGoto(nRecBE4));BD7->(dbGoto(nRecBD7));BAU->(dbGoto(nRecBAU))
endIf
PGetBd7->(DbCloseArea())

return aRdaAux

//-------------------------------------------------------------------
/*/{Protheus.doc} CompProtoc
Valida a composicao do item de acordo com a composicao enviada na solicitacao de protocolo de reembolso. (Tabela B7M)
Essa funcionalidade foi prevista pois, em alguns casos, parte da composicao pode ser excluída pelo operador no protocolo do reembolso.
@author Rodrigo Morgon
@since 01/10/2015
@version P12
/*/
function CompProtoc(aCompo,cProtoc,cCodPad,cCodPro)
local aAreaB7M 		:= B7M->(getArea())
local nI 			:= 0
local nSizeArray 	:= len(aCompo)

B7M->(dbSetOrder(2))

//Verificar se existe o registro correspondente na tabela B7M para cada item do array aCompo.
for nI := 1 to nSizeArray
	//Verifica se o array é menor que a posição do contador do for
	if (nI > nSizeArray)
		exit
	endIf
	
	//Verifica a existencia da linha do aCompo na tabela B7M
	if !(B7M->(msSeek(xFilial("B7M")+cProtoc+cCodPad+cCodPro+aCompo[nI][1])))
		//Caso não exista, exclui a composicao do array
		aDel(aCompo,nI)
		nSizeArray--
		aSize(aCompo,nSizeArray)
		nI--
	endIf
next
restArea(aAreaB7M)

return

/*/{Protheus.doc} PLCOMPOSI
Retorna o range de execeções de composição que não seram cobrados.

@since 01/10/2015
@version P12
/*/
function PLCOMPOSI(cCodRda, cCodPad, cCodPro, cCodLoc, cCodEsp, cCodUnd)
local cSQL 		:= ""
local aUnidSaud := {}
local lAchou    := .f.

cSQL := " SELECT B4R_UNIDAD FROM " + retSqlName("B4R")
cSQL += " WHERE B4R_FILIAL =  '" + xFilial('BE4') + "'"
cSQL += " AND   B4R_CODRDA =  '" + cCodRDA + "'"
cSQL += " AND   B4R_CPADDE || B4R_CPRODE <= '" + cCodPad + cCodPro + "' "
cSQL += " AND   B4R_PADATE || B4R_PROATE >= '" + cCodPad + cCodPro + "' "
cSQL += " AND  (B4R_CODLOC =  '" + cCodLoc + "' OR B4R_CODLOC = '') "
cSQL += " AND  (B4R_CODESP =  '" + cCodEsp + "' OR B4R_CODESP = '') "
cSQL += " AND " + retSqlName("B4R")+".D_E_L_E_T_ = ''"
cSQL := ChangeQuery(cSQL)
dbUseArea(.t.,"TOPCONN",TCGENQRY(,,cSQL),"TRB4R",.f.,.t.)

while !TRB4R->(eof())
	
	if cCodUnd $ allTrim(TRB4R->B4R_UNIDAD)
		lAchou := .t.
		EXIT
	endIf
	TRB4R->(dbSkip())
endDo

TRB4R->(dbCloseArea())

return lAchou

/*/{Protheus.doc} PlArrToS
Função para transFormar o conteudo de um array em uma string Pode ser utilizada para comparação de conteúdo, por exemplo.
@author romulo.ferrari
@since 31/05/2016
/*/
function PlArrToS(aArray,cRetorno)
local nX := 0
for nX:= 1 to len(aArray)
	cType := valType(aArray[nX])
	if cType == 'A' .and. len(aArray[nX]) > 0
		PlArrToS(aArray[nX],@cRetorno)
	elseIf cType == 'D'
		cRetorno += dtos(aArray[nX])
	elseIf cType == 'L'
		cRetorno += iIf(aArray[nX],'1','0')
	elseIf cType == 'N'
		cRetorno += allTrim(str(aArray[nX]))
	elseIf cType == 'C' .and. !empty(aArray[nX])
		cRetorno += allTrim(aArray[nX])
	endIf
next nX

return

/*/{Protheus.doc} PlRt063Qry
Executa a query para validar o bloqueio da critica 063 ("Participacao de servico informada invalida")

@type function
@author victor.silva
@since 17/08/2016
@version 1.0
@return null
/*/
function PlRt063Qry(cAliQry,cTipoGuia,nRecBD6,nRecBD7)
local cWhere := ""

cWhere := "%"

//BD7
cWhere += " BD7_FILIAL = '"+xFilial("BD7")+"' AND "
cWhere += " BD7_OPEUSR = '"+BD7->BD7_OPEUSR+"' AND "
cWhere += " BD7_CODEMP = '"+BD7->BD7_CODEMP+"' AND "
cWhere += " BD7_MATRIC = '"+BD7->BD7_MATRIC+"' AND "
cWhere += " BD7_TIPREG = '"+BD7->BD7_TIPREG+"' AND "
cWhere += " BD7_CODPAD = '"+BD7->BD7_CODPAD+"' AND "
cWhere += " BD7_CODPRO = '"+BD7->BD7_CODPRO+"' AND "

if BD7->BD7_CODUNM == getNewPar("MV_PLSCAUX","AUX")
	cWhere += " BD7_CODUNM = '"+BD7->BD7_CODUNM+"' AND "
	cWhere += " BD7_CODTPA = '"+BD7->BD7_CODTPA+"' AND "
else
	cWhere += " BD7_CODUNM = '"+BD7->BD7_CODUNM+"' AND "
endIf

cWhere += " BD7_CODESP = '"+BD7->BD7_CODESP+"' AND "

if getNewPar("MV_PLSCAUX","AUX") $ allTrim(BD7->BD7_CODUNM)
	cWhere += " BD7_NLANC = '"+BD7->BD7_NLANC+"' AND "
endIf

cWhere += " BD7.R_E_C_N_O_ <> " + allTrim(str(nRecBD7))+"   AND "
cWhere += " BD7_BLOPAG <> '1' AND "

//BD6
cWhere += " BD6_FILIAL = BD7_FILIAL AND "
cWhere += " BD6_CODOPE = BD7_CODOPE AND "
cWhere += " BD6_CODLDP = BD7_CODLDP AND "
cWhere += " BD6_CODPEG = BD7_CODPEG AND "
cWhere += " BD6_NUMERO = BD7_NUMERO AND "
cWhere += " BD6_ORIMOV = BD7_ORIMOV AND "
cWhere += " BD6_SEQUEN = BD7_SEQUEN AND "
cWhere += " BD6_CODPAD = BD7_CODPAD AND "
cWhere += " BD6_CODPRO = BD7_CODPRO AND "
cWhere += " BD6_DATPRO = '"+dtos(BD6->BD6_DATPRO)+"' AND "
cWhere += " BD6_HORPRO = '"+BD6->BD6_HORPRO+"' AND "
cWhere += " BD6_CODPAD = '"+BD6->BD6_CODPAD+"' AND "
cWhere += " BD6_CODPRO = '"+BD6->BD6_CODPRO+"' AND "

cWhere += " BD6.R_E_C_N_O_ <> " + allTrim(str(nRecBD6))+"   AND "
cWhere += " BD6_SITUAC <> '2' AND " //cancelado
cWhere += " BD6_FASE IN ('3','4') AND "//pronta e faturada

//Observação
//Este bloco foi colocado aqui para que a própria guia não seja considerada.
//Com a regra atual, a crítica 063 nunca ocorre para procedimentos na mesma guia, porém, se for revalorada
//ou lançada uma glosa manual após a mudança de fase, ele irá verificar aqui novamente e, caso haja procedimento repetido
//dentro da própria guia, irá criticar o que não consegue fazer na mudança de fase.
//Quando a crítica 063 puder verificar a própria guia que está tendo a fase alterada, estas condições devem
//ser retiradas, pois somente estão aqui para padronizar o comportamento atual do sistema, devendo a operadora utilizar
//outras críticas para controlar este problema enquanto o funcionamento atual for este.
cWhere += "( ( BD6_NUMERO <> '" + BD7->BD7_NUMERO + "' AND "
cWhere += "    BD6_CODPEG =  '" + BD7->BD7_CODPEG + "') OR "
cWhere += "(   BD6_NUMERO =  '" + BD7->BD7_NUMERO + "' AND "
cWhere += "    BD6_CODPEG <> '" + BD7->BD7_CODPEG + "') OR "
cWhere += "(   BD6_NUMERO <> '" + BD7->BD7_NUMERO + "' AND "
cWhere += "    BD6_CODPEG <> '" + BD7->BD7_CODPEG + "') ) AND "

if cTipoGuia $ "05/06" //honorario e resumo
	cWhere += " BD6_TIPGUI <> '03' AND " //solicitacao de internacao
endIf

cWhere += "%"

BeginSql alias cAliQry
	
	SELECT
		BD7.R_E_C_N_O_ RECBD7,
		BD6.R_E_C_N_O_ RECBD6,
		BD6.BD6_CODPEG,
		BD6.BD6_NUMERO
	FROM
		%table:BD7% BD7,
		%table:BD6% BD6
	WHERE
		%exp:cWhere%
		BD7.%notdel% AND
		BD6.%notdel%
	
	EndSql

return

//------------------------------------------------
/*/{Protheus.doc} VLDCRTSEGL
Executa verificação se todas as críticas são alertas para que a guia não seja enviada para conferência

@type function
@author Rodrigo Morgon
@since 21/09/2016
@version 1.0
@return boolean
/*/
//------------------------------------------------
function VLDCRTSEGL(aRetAux,aBDXSeAnGl)
local nI := 1
local lCheck := .f.
local aCritSemAn := {} //Array de alertas (não vai para conferência)
local aCritComAn := {} //Array de críticas (irá para conferência)
local nPos := 0

//Verifica se os arrays possuem valor e se o array de críticas define que a guia vai para conferência
//Monta array de criticas e quantidades - aRetAux
for nI := 1 to len(aRetAux[2])
	//Verifico se o codigo da glosa está preenchido nesse item
	if !empty(aRetAux[2][nI][1])
		//Verifico se já existe esse codigo de glosa no array
		nPos := aScan(aCritComAn, aRetAux[2][nI][1])
		
		//Caso não exista, incluo no array de itens únicos
		if nPos == 0
			aadd(aCritComAn, aRetAux[2][nI][1])
		endIf
	endIf
next nI

//Monta array de criticas e quantidades - aBDXSeAnGl
for nI := 1 to len(aBDXSeAnGl[2])
	//Verifico se o codigo da glosa está preenchido nesse item
	if !empty(aBDXSeAnGl[2][nI][1])
		//Verifico se já existe esse codigo de glosa no array
		nPos := aScan(aCritSemAn, aBDXSeAnGl[2][nI][1])
		
		//Caso não exista, incluo no array de itens únicos
		if nPos == 0
			aadd(aCritSemAn, aBDXSeAnGl[2][nI][1])
		endIf
	endIf
next nI

//Verificamos se as críticas
//Ordena os arrays em ordem crescente
aSort(aCritComAn,,,{|x,y| x < y})
aSort(aCritSemAn,,,{|x,y| x < y})

for nI := 1 to len(aCritComAn)
	//Busco se a crítica existe no array de alertas
	nPos := aScan(aCritSemAn, aCritComAn[nI])
	
	//Caso critica nao tenha sido encontrada, retorna .f. na primeira ocorrência
	lCheck := (nPos > 0)
	
	if !lCheck
		return .f.
	endIf
next nI

return (lCheck)

/*/{Protheus.doc} PlsBypFas
Ao mudar a fase de contas que possuem pre-autorização em guias de liberação ou internação
O sistema deve checar se houve procedimentos que foram auditados para nao apresentar as
criticas novamente na analise de glosas.
O objeto oBypFas armazena as criticas localizadas nos registros da tabela B72 de cada evento.
Posteriormente o objeto e chamado na funcao PLSPOSGLO onde eh feita a analise para identificar
se a critica em processamento ja foi avaliada na Auditoria de Guias. Caso sim, o sistema
desabilita a critica para o evento que esta sendo validado.

@type 		function
@author  	victor.silva
@param		cTipoGuia, caracter, Tipo da guia em processamento
@param		cCodTab, caracter, Codigo da Tabela do Procedimento
@param		cCodPro, caracter, Codigo do Procedimento
@param		cChaveGui, caracter, Chave da guia para armazenar as informacoes no objeto HashMap
@version 	P12
@since		18.10.16
@todo 		Ajustar gravação da tabela BDS, para que o seek seja otimizado.
@table		BEA, BE4, BDS, BD5, BD6, B4A, B4C, BDS, B53, B72
/*/
function PlsBypFas(cTipoGuia,cCodTab,cCodPro,cChaveGui)
local aProcByp	:= {}
local oGuiOri	:= PLSREGIC():New()
local oGuiAnx	:= PLSREGIC():New()
local oBypFas	:= PLSRetHash(10)
local oIteByp	:= nil
local cAliCab	:= ""
local cAliIte	:= ""
local cChaveLib	:= ""
local cChvB72	:= ""
local cChvB53	:= ""
local cChvB4A	:= ""
local cFldGui	:= ""
local cFldAnx	:= ""
local nIdx		:= 0
local nWhile	:= 1
local nOrdCab	:= 0
local nRecCab 	:= 0
local bRestore	:= 	{||	(cAliCab)->(dbSetOrder(nOrdCab)),(cAliCab)->(dbGoto(nRecCab))}
local lAnex		:= .f.
local lHashMap	:= !IsSrvUnix()
local xAnexos	:= nil
Local cGuiPri	:= ""
Local nIz		:= 0
Local aGuiRef	:= {}

//Inicializa o HashMap dos anexos clinicos
PLSHashIni(@xAnexos,lHashMap)

if !PLSGetHash(cChaveGui,@aProcByp,oBypFas)

	//Definicao dos Alias e da chave de busca da liberacao
	do case
	case cTipoGuia == G_CONSULTA .or. cTipoGuia == G_SADT_ODON

		cAliCab		:= "BEA"
		cChaveLib	:= iIf(!empty(BD5->BD5_NRLBOR),BD5->BD5_NRLBOR,BD5->BD5_SENHA)
		nIdx		:= iIf(!empty(BD5->BD5_NRLBOR),1,14) //BEA_FILIAL+BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT ou BEA_FILIAL+BEA_SENHA
		cGuiPri		:= AllTrim(BD5->BD5_GUIPRI)
		
	case cTipoGuia == G_RES_INTER .or. cTipoGuia == G_HONORARIO
		
		cAliCab		:= "BE4"
		cChaveLib	:= iIf(cTipoGuia == G_RES_INTER, BE4->BE4_GUIINT, BD5->BD5_GUIINT)
		nIdx		:= 1 //BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO
		cGuiPri		:= AllTrim(BE4->BE4_GUIINT)
		
	case cTipoGuia == G_SOL_INTER .or. cTipoGuia == G_PROR_INTE
		
		cAliCab		:= "BE4"
		cChaveLib	:= BE4->(BE4_FILIAL + BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_NUMERO)
		nIdx		:= 1 //BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO
		
	case cTipoGuia == G_REEMBOLSO
		
		cAliCab		:= "B44"
		cChaveLib	:= B44->(B44_FILIAL + B44_OPEMOV + B44_ANOAUT + B44_MESAUT + B44_NUMAUT)
		nIdx		:= 1
		
	endCase
	
	aGuiRef	:= PLS790VGOP(cTipoGuia, cGuiPri)
	
	//Guarda a ordem e recno do cabecalho posicionado
	nOrdCab := (cAliCab)->(indexOrd())
	nRecCab := (cAliCab)->(recno())
	
	//Informa quais campos serao incluidos no objeto
	if cAliCab == "BE4"
		cFldGui := "BE4_CODOPE/BE4_ANOINT/BE4_MESINT/BE4_NUMINT"
	else
		cFldGui := cAliCab + "_OPEMOV/" + cAliCab + "_ANOAUT/" + cAliCab + "_MESAUT/" + cAliCab + "_NUMAUT"
	endIf
	
	//Localiza a guia de origem
	oGuiOri:GetDadReg(cAliCab,nIdx,xFilial(cAliCab) + cChaveLib,,,.t.,cFldGui)
	
	if oGuiOri:lFound
		
		//Informa quais campos serao incluidos no objeto das guias de anexos
		cFldAnx := "B4A_OPEMOV/B4A_ANOAUT/B4A_MESAUT/B4A_NUMAUT"
		
		//Monta o objeto com as guias de anexos
		oGuiAnx:GetDadReg("B4A",4,xFilial("B4A") + cChaveLib,,,.t.,cFldAnx) //B4A_FILIAL + B4A_GUIREF
		
		//Inclui o primeiro registro encontrado no HashMap
		if oGuiAnx:lFound
		
			//Guarda a chave pra verificar se possui mais anexos
			cChvB4A := B4A->(B4A_FILIAL + B4A_GUIREF)
		
			//Armazena o HashMap
			PLSSetHash(nWhile,oGuiAnx,@xAnexos)
		
			//Limpa o objeto de referencia
			oGuiAnx := nil
		
			//Pula para o proximo registro
			B4A->(dbSkip())
		
			//Informa que encontou anexos
			lAnex := .t.
		endIf
		
		//Armazena os demais anexos caso exista
		while lAnex .and. !(B4A->(eof())) .and. cChvB4A == B4A->(B4A_FILIAL + B4A_GUIREF)
			
			oGuiAnx	:= PLSREGIC():New()
			oGuiAnx:GetDadReg("B4A",,,B4A->(recno()),,.t.,cFldAnx)
			
			if oGuiAnx:lFound
				nWhile++
				PLSSetHash(nWhile,oGuiAnx,@xAnexos)
			endIf
			
			//Limpa o objeto de referencia
			oGuiAnx := nil
			
			B4A->(dbSkip())
			
		endDo
		
		//Monta a chave da B53
		if cAliCab == "BE4"
			cChvB53 := iIf( empty(oGuiOri:getValue("BE4_CODOPE")), BE4->BE4_CODOPE, oGuiOri:getValue("BE4_CODOPE"))
			cChvB53 += oGuiOri:getValue("BE4_ANOINT")
			cChvB53 += oGuiOri:getValue("BE4_MESINT")
			cChvB53 += oGuiOri:getValue("BE4_NUMINT")
		else
			cChvB53 := oGuiOri:getValue(cAliCab + "_OPEMOV")
			cChvB53 += oGuiOri:getValue(cAliCab + "_ANOAUT")
			cChvB53 += oGuiOri:getValue(cAliCab + "_MESAUT")
			cChvB53 += oGuiOri:getValue(cAliCab + "_NUMAUT")
		endIf
		
		//A partir da chave da guia de origem, verifica se houve itens auditados (B53 X B72)
		B53->(dbSetOrder(1)) //B53_FILIAL+B53_NUMGUI+B53_ORIMOV
		if B53->(msSeek(xFilial("B53") + cChvB53))
			
			//Armazena os dados da B72
			B72->(dbSetOrder(1)) // B72_FILIAL + B72_ALIMOV + B72_RECMOV
			if B72->(msSeek(xFilial("B72") + B53->(B53_ALIMOV + B53_RECMOV)))
				cChvB72 := B72->(B72_ALIMOV + B72_RECMOV)
				
				while !(B72->(eof())) .and. cChvB72 == B72->(B72_ALIMOV + B72_RECMOV)
					if B72->B72_PARECE == "1"
						B72->(dbSkip())
						loop
					else
						aadd(aProcByp,{B72->B72_CODPAD, B72->B72_CODPRO, B72->B72_CODGLO, B72->B72_QTDAUT})
						B72->(dbSkip())
					endIf
				endDo
				
			endIf
			
		endIf
		
		//Caso nao encontrou na guia de liberacao, procura nos anexos clinc.
		if lAnex
			nWhile := 1
			while PLSGetHash(nWhile,@oGuiAnx,xAnexos)
				nWhile++
				
				//Monta a chave da B53
				cChvB53 := oGuiAnx:getValue("B4A_OPEMOV")
				cChvB53 += oGuiAnx:getValue("B4A_ANOAUT")
				cChvB53 += oGuiAnx:getValue("B4A_MESAUT")
				cChvB53 += oGuiAnx:getValue("B4A_NUMAUT")
				
				//A partir da chave da guia de anex. clinic., verifica se houve itens auditados (B53 X B72)
				if B53->(msSeek(xFilial("B53") + cChvB53))
					
					//Armazena os dados da B72
					B72->(dbSetOrder(1)) // B72_FILIAL + B72_ALIMOV + B72_RECMOV
					if B72->(msSeek(xFilial("B72") + B53->(B53_ALIMOV + B53_RECMOV)))
						cChvB72 := B72->(B72_ALIMOV + B72_RECMOV)
						
						while !(B72->(eof())) .and. cChvB72 == B72->(B72_ALIMOV + B72_RECMOV)
							if B72->B72_PARECE == "1"
								B72->(dbSkip())
								loop
							else
								aadd(aProcByp,{B72->B72_CODPAD, B72->B72_CODPRO, B72->B72_CODGLO, B72->B72_QTDAUT})
								B72->(dbSkip())
							endIf
						endDo
						
					endIf
					
				endIf
				
				//Destroi os objetos auxiliares com as informacoes dos anex. clin.
				oGuiAnx:destroy()
				
			endDo
			
		//Caso haja anexos vinculados, vai entrar aqui
		elseIf !(EmpTy(aGuiRef)) 
		
			B53->(DbSetOrder(1)) //B53_FILIAL+B53_NUMGUI+B53_ORIMOV
		
			For nIz := 1 To Len(aGuiRef)

				If B53->(DbSeek(xFilial("B53")+aGuiRef[nIz]))

					B72->(DbSetOrder(1)) //B72_FILIAL+B72_ALIMOV+B72_RECMOV+B72_SEQPRO+B72_CODGLO+B72_CODPAD+B72_CODPRO
					If B72->(DbSeek(xFilial("B72")+B53->B53_ALIMOV + AllTrim(B53->B53_RECMOV)))

						While !B72->(Eof()) .And. xFilial("B72") + B53->(B53_ALIMOV + B53_RECMOV) == B72->(B72_FILIAL + B72_ALIMOV + B72_RECMOV)		
							
							If B72->B72_PARECE == "0"
								aAdd(aProcByp,{B72->B72_CODPAD, B72->B72_CODPRO, B72->B72_CODGLO, B72->B72_QTDAUT})
							EndIf								

						B72->(DbSkip())
						EndDo
						
					EndIf
							
				EndIf
				
			Next
						
		endIf
		
		//Destroi o objeto com os dados do cabecalho da guia
		oGuiOri:destroy()
		
	endIf
	
	if len(aProcByp)
		//Salva para consultas posteriores
		PLSSetHash(cChaveGui,aProcByp,@oBypFas)
	endIf
	
	//Recupera dados do ambiente
	eval(bRestore)
	
endIf

return

/*/{Protheus.doc} PLChkPEG
Verifica se o PEG está realmente vazia ao tentar  mudar de fase. Situações em que as guias estão com fase alterada,
por~em o PEG não, causavam alerta indevido.
@version 	P12
@since		31.10.16
/*/
static function PLChkPEG(cAlias)
local lRet := .t.
local aArea	:= &(cAlias + "->(getArea())")
local cChave	:= xFilial(cAlias) + BCI->(BCI_CODOPE + BCI_CODLDP + BCI_CODPEG)

if cAlias == "BE4"
	BE4->(dbSetOrder(1))//BE4->BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG
	if BE4->(msSeek(cChave))
		lRet := .f.
	endIf
else
	BD5->(dbSetOrder(1))//BD5->BD5_FILIAL+BD5_CODOPE+BD5_CODLDP+BD5_CODPEG
	if BD5->(msSeek(cChave))
		lRet := .f.
	endIf
endIf
restArea(aArea)

return lRet

//Função para retornar a variável STATIC aRetAnx, usada para a crítica 0TT
Function PlGetaAnex()
Return aRetAnx

//Função para limpar a variável STATIC aRetAnx, para a validação da próxima Guia
Function PlLmpaAnex()
aRetAnx := {}
Return

//Funçõ para Atribuir valor à variável STATIC aRetAnx, usada na crítica 0TT
Function PlSetaAnex(aSet)
aRetAnx := aClone(aSet)
Return