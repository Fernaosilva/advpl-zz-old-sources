#INCLUDE "PLSA720.ch"

#define __aCdCri032 {"540",STR0001} //"Erro controlado SIGAPLS."
#define __aCdCri049 {"020",STR0002} //"O valor contratato e diferente do valor informado/apresentado."
#define __aCdCri070 {"536",STR0003} //"Existem campos obrigatorios que nao foram informados para esta GIH."
#define __aCdCri087 {"053",STR0004} //"A quantidade autorizada e diferente da quantidade apresentada/cobrada pela operadora destino."
#define __aCdCri088 {"054",STR0005} //"O usuario autorizado e diferente do usuario que esta sendo cobrado pela operadora destino."
#define __aCdCri089 {"055",STR0006} //"A Data/Hora autorizada e diferente da Data/Hora apresentada/cobrada pela operadora destino."
#define __aCdCri091 {"057",STR0007} //"Usuario importado invalido. Deve ser alterado o usuario para o correto ou glosada a nota."
#define __aCdCri097 {"061",STR0008} //"Glosa de taxa administrativa, devido a data limite para recebimento de faturas de intercambio."
#define __aCdCri099 {"063",STR0133} //"Participacao de servico informada invalida."
#define __aCdCri109 {"066",STR0009} //"Evento de alto custo. O valor a ser cobrado/pago deve ser analisado."
#define __aCdCri110 {"067",STR0010} //"Evento de alto custo. NF de Entrada nao foi localizada. O valor a ser cobrado/pago deve ser atualizado manualmente."
#define __aCdCri111 {"068",STR0011} //"Evento de alto custo. Valor ja foi pago atraves da NF de Entrada."
#define __aCdCri051 {"025",STR0012} //"Para este procedimento necessita Auditoria."
#define __aCdCri166 {"094",STR0113} //"Incluido bloqueado pelo Resumo de internação"
#define __aCdCri169 {"097",STR0114} //"Bloqueio de pagamento e cobrança, participação não informada"
#define __aCdCri098 {"062","Procedimento não existente na liberação de origem."}
#define __aCdCri178 {"09E",STR0118} //"Bloqueio de pagamento ou exclusao da composicao ao negar sub-item."
#define __aCdCri179 {"09F",STR0119} //"Bloqueio de pagamento, composicao nao autorizada no Atendimento...... "
#define __aCdCri162 {"564","Quantidade de procedimentos maior que a quantidade restante autorizada"}
#define __aCdCri09Z {"09Z",STR0132} //"Guia Juridica - Esta guia não será submetida aos critérios de validação do sistema!"
#define __aCdCri215 {"09B","Participacao informada nao existe para este procedimento" }

STATIC cMsgGloCB := STR0013 //"Bloq. em funcao de glosa pagto"
//------------------------------------------------
// Usada para retornar o valor da taxa para o vlrpag caso exista mais de uma critica.
//------------------------------------------------

STATIC aVolBD7   := {}
STATIC aCampBD7  := {'BD7_VLRBPF','BD7_VLRBPR','BD7_VLRGLO','BD7_VLRMAN','BD7_VLRPAG','BD7_VLRTPF'}
STATIC aCampBD6  := {'BD6_VLRBPF','BD6_VLRBPR','BD6_VLRGLO','BD6_VLRMAN','BD6_VLRPAG','BD6_VLRPF','BD6_VLRTPF'}
STATIC aCpVrInfo := LancFtCpo(1) // Info de valores de co-participacao
STATIC aTpVrInfo := LancFtCpo(2) // Info de valores de taxa-copart
STATIC aCoVrInfo := LancFtCpo(3) // Info de valores de custo operacional
STATIC aToVrInfo := LancFtCpo(4) // Info de valores de taxa-custo
STATIC __aLanBXZ := {}
STATIC __aLanFil := {}
STATIC lMVPLPGPAN := .F.
STATIC	aRetAnx	:= {}

#define K_Cancel   8
#define K_Bloqueio 9
#define K_Desbloq  10

#define MUDFASGUIA "1"
#define MUDFASEPEG "2"
#define RETORNAFASE "3"

#define DIGITACAO "1"
#define CONFERENC "2"
#define PRONTA 	"3"
#define FATURADA "4"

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

#include "PLSMGER.CH"
#include "PROTHEUS.CH"

/*/{Protheus.doc} PLSA720INI
@type function
@author tuliocesar
@since 15.08.02
@version 1.0
/*/
Function PLSA720INI(aPar)
	LOCAL cTipoGuia := aPar[1]
	LOCAL cGuiRel   := aPar[2]
	LOCAL cTipoTran := aPar[3]
	LOCAL nOpc      := aPar[4]
	LOCAL aDadRda   := PLSGETRDA()
	LOCAL cCodRda
	LOCAL cCodLoc
	LOCAL cCodEsp
	LOCAL aRetFun
	LOCAL cAliasAux
	LOCAL _dDatPro

//-------------------------------------------------
// testa se e algum processo externo via api...
//-------------------------------------------------
	If (cTipoGuia $ "01,02,06,10" .Or. cGuiRel $ "01,02,06,10" ) .And. Len(aDadRda) == 0 .And. nOpc == K_Visualizar
		aRetFun := PLSDADRDA(BD5->BD5_OPERDA,BD5->BD5_CODRDA,"1",BD5->BD5_DATPRO,BD5->BD5_CODLOC,BD5->BD5_CODESP,BD6->BD6_CODPAD,BD6->BD6_CODPRO)
		If aRetFun[1]
			aDadRDA := PLSGETRDA()
		Endif
	Endif
//-------------------------------------------------
// Ponto de Entrada para alterar a Busca Padrao do campo BD5_LOCATE
//-------------------------------------------------
	If ExistBlock("P720BPAD")
		aDadRda := ExecBlock("P720BPAD",.F.,.F.,{aDadRda})
	Endif
//-------------------------------------------------
// Define valores default para os parametros...
//-------------------------------------------------
	If ( cTipoGuia $ "01#02#06#10" .Or. cGuiRel $ "01#02#06#10" ) .And. ( nOpc == K_Incluir )
		M->BD5_LOCATE := aDadRda[18]
		M->BD5_CODESP := aDadRda[15]
		M->BD5_DESESP := aDadRda[17]
		M->BD5_CODLOC := aDadRda[18]
		M->BD5_LOCAL  := aDadRda[13]
		M->BD5_DESLOC := aDadRda[19]
		M->BD5_ENDLOC := aDadRda[20]
		M->BD5_CPFRDA := aDadRda[16]
	Endif

	If ( cTipoGuia $ "01" .Or. cGuiRel $ "01" ) .And. ( nOpc == K_Incluir )
		M->BD5_CODPAD := Subs(GETMV("MV_PLSCDCO"),1,2)
		M->BD5_CODPRO := Subs(GETMV("MV_PLSCDCO"),3,16)
	Endif
//-------------------------------------------------
// Monta se necessario medico executante de forma automatica.....
//-------------------------------------------------
	If ( nOpc == K_Incluir ) .And. Len(aDadRda) >= 23 .And. aDadRda[23] == "1"
		cCodRda := aDadRda[2]
		cCodLoc := aDadRda[12]
		cCodEsp := aDadRda[15]

		BC1->(DbSetOrder(1))
		If BC1->(MsSeek(xFilial("BC1")+cCodRda+cCodLoc+cCodEsp))
			BC1->(DbSkip())
			If BC1->(BC1_FILIAL+BC1_CODIGO+BC1_CODLOC+BC1_CODESP) <> xFilial("BC1")+cCodRda+cCodLoc+cCodEsp
				BC1->(DbSkip(-1))

				cAliasAux := IIF(cTipoGuia$"03#05","BE4","BD5")

				If BC1->(FieldPos("BC1_DATBLO")) > 0

					If BD6->BD6_DATPRO == M->BD5_DATPRO
						_dDatPro := BD6->BD6_DATPRO
					Else
						_dDatPro := M->BD5_DATPRO
					EndIf

					If Empty(BC1->BC1_DATBLO) .Or. BC1->BC1_DATBLO > _dDatPro
						BB0->(DbSetOrder(1))
						If BB0->(MsSeek(xFilial("BB0")+BC1->BC1_CODPRF))
							&("M->"+cAliasAux+"_REGEXE") := BB0->BB0_NUMCR
							&("M->"+cAliasAux+"_NOMEXE") := BB0->BB0_NOME
							&("M->"+cAliasAux+"_CDPFRE") := BC1->BC1_CODPRF
							&("M->"+cAliasAux+"_ESTEXE") := BB0->BB0_ESTADO
						Endif
					Endif
				Else
					BB0->(DbSetOrder(1))
					If BB0->(MsSeek(xFilial("BB0")+BC1->BC1_CODPRF))
						&("M->"+cAliasAux+"_REGEXE") := BB0->BB0_NUMCR
						&("M->"+cAliasAux+"_NOMEXE") := BB0->BB0_NOME
						&("M->"+cAliasAux+"_CDPFRE") := BC1->BC1_CODPRF
						&("M->"+cAliasAux+"_ESTEXE") := BB0->BB0_ESTADO
					Endif
				EndIf
			Endif
		Endif
	Endif

//-------------------------------------------------
// Retorno da funcao...
//-------------------------------------------------
Return

/*/{Protheus.doc} PLSA720SAI
@type function
@author tuliocesar
@since 15/08/2002
@version 1.0
/*/
Function PLSA720SAI(aPar)
//-------------------------------------------------
// Define valores default para os parametros...
//-------------------------------------------------
	LOCAL cTipoGuia		:= aPar[1]
	LOCAL cSeekBD6		:= ""
	LOCAL lRet      	:= .T.
	LOCAL aDadRda   	:= PLSGETRDA()
	LOCAL nPosCodPad	:= 0
	LOCAL nPosCodPro	:= 0

//para guia de consulta,Guia de honorarios, ou procedimento de consulta em outras guias, nao precisa de solicitante
	If cTipoGuia $ "02,03,04,05" .And. !PlsIsCon(oBrwBD6:aCols[oBrwBD6:oBrowse:NAT,aScan(oBrwBD6:aHeader,{|x| x[2] == "BD6_CODPAD"})],oBrwBD6:aCols[oBrwBD6:oBrowse:NAT,aScan(oBrwBD6:aHeader,{|x| x[2] == "BD6_CODPRO"})]) .And. GetNewPar("MV_PLSOSOL","0") == "1" .AND. Empty(M->BD5_REGSOL) .AND. EmpTy(M->BE4_REGSOL)
		MsgAlert(STR0138)
		lRet := .F.
	Endif

	If Len(aDadRda) > 0 .And. aDadRda[23] == "1" .And. Empty(M->BD5_REGEXE)
		Help("",1,"PLSA090EXE")
		lRet := .F.
	Endif
//-------------------------------------------------
// Verifica para nao deixar informar valor apresentado no BD6 e no BD7
// simultaneamente	- Helio 21/12/2006
//-------------------------------------------------
	If lRet .And. cTipoGuia $ "02"
		If FindFunction("VldVlApr")	.And. Type("oBrwBD6") <> "U" .And. Type("oBrwBD7") <> "U"
			lRet := VldVlApr()
		Else
			Conout("PLSA720SAI - "+STR0014) //"Por favor atualize o seu fonte PLSMCTMD.PRW"
		Endif
	Endif

Return(lRet)

/*/{Protheus.doc} PLSA720EDT
@type function
@author tuliocesar
@since 15/08/2002
@version 1.0
/*/
Function PLSA720EDT()
Return(.T.)

/*/{Protheus.doc} PLSA720GRV
@type function
@author tuliocesar
@since 15/08/2002
@version 1.0
/*/
Function PLSA720GRV(aPar)
	LOCAL nPosPad
	LOCAL nPosPro
	LOCAL nPosDF
	LOCAL nPosVlr
	LOCAL nPosSeq
	LOCAL nPosAux1
	LOCAL nPosAux2
	LOCAL aCposPad
	LOCAL nForCpo
	LOCAL cMacro
	LOCAL cCampoOri
	LOCAL nPosQtd
	LOCAL aCpoNiv
	LOCAL nFor
	LOCAL aCodTab
	LOCAL cCodPro
	LOCAL cCodPad
	LOCAL cDente		:= ""
	LOCAL cDesDen   	:= ""
	LOCAL cFace     	:= ""
	LOCAL cDesFac   	:= ""
	LOCAL cChaveBDH     := ""
	LOCAL dDtAlta 		:= ''
	LOCAL cHrAlta 		:= ''
	LOCAL cTipFat 		:= ''
	LOCAL cGuiInt 		:= ""
	LOCAL aRetAux		:= {}
	LOCAL nQtdTot  		:= 0
	LOCAL nPerc      	:= 0
	LOCAL _aColsBD7    	:= 0
	LOCAL _nPosSeq     	:= 0
	LOCAL _nPosUni     	:= 0
	LOCAL _nPosLan     	:= 0
	LOCAL nI		   	:= 0
	LOCAL nPosBD6	   	:= 0
	LOCAL nForHea 	   	:= 1
	LOCAL cStatus	   	:= "1"
	LOCAL cGrpEmpInt 	:= GetNewPar("MV_PLSGEIN","0050")
	LOCAL lAltUsr    	:= .F.
	LOCAL cMatrOrig  	:= ""
	LOCAL cMatrNova  	:= ""
	LOCAL cMatrCNova 	:= ""
	LOCAL cAnoMesBDH 	:= ""
	LOCAL lDesBBD7   	:= .F.
	LOCAL lAltBD7    	:= .F.
	LOCAL aDadUsr    	:= PLSGETUSR()
	LOCAL lCodProFound 	:= .F.
	LOCAL aChaveGen	   	:= {}
	LOCAL aUniAti 	   	:= {}
	LOCAL nOpc      	:= aPar[1]
	LOCAL cNumGui   	:= aPar[5]
	LOCAL cAlias    	:= aPar[7]
	LOCAL cTipoGuia 	:= aPar[8]
	LOCAL cGuiRel   	:= aPar[9]
	LOCAL cOriMov   	:= aPar[10]
	LOCAL aItens       	:= If(Len(aPar)>=11,aPar[11],{})
	LOCAL aHeadItens   	:= If(Len(aPar)>=12,aPar[12],{})
	LOCAL aColsDF      	:= If(Len(aPar)>=13,aPar[13],{})
	LOCAL aHeaderDF    	:= If(Len(aPar)>=14,aPar[14],{})
	LOCAL aColsB47     	:= If(Len(aPar)>=15,aPar[15],{})
	LOCAL aHeadB47	   	:= If(Len(aPar)>=16,aPar[16],{})
	LOCAL cCodBlo	   	:= If(Len(aPar)>=17,aPar[17],"")
	LOCAL cDesBlo	   	:= If(Len(aPar)>=18,aPar[18],"")
	LOCAL cMotBlo      	:= If(Len(aPar)>=19,aPar[19],"")
	LOCAL aMatCom      	:= If(Len(aPar)>=20,aPar[20],{})
	LOCAL aPartic       := If(Len(aPar)>=21,aPar[21],{})
	LOCAL cCodPla    	:= If(Len(aDadUsr)>=11,aDadUsr[11],BA3->BA3_CODPLA)
	LOCAL cOpeOri    	:= If(Len(aDadUsr)>=45,aDadUsr[45],BA1->BA1_OPEORI)
	LOCAL cUrgEmer     	:= GetNewPar("MV_PLSCDIU","4,5")
	Local cHorCir		:= ""
	Local cCodAti		:= ""
	Local cCodRda 		:= ""
	Local cCodInt 		:= ""
	Local cCodTab 		:= ""
	Local dDatAna		:= StoD("")
	Local nPerHE		:= 0
	Local aCompo		:= {}
	Local nPosUnd		:= 0
	Local cMes        := ""
	Local cAno	:=""
	LOCAL lAliaEx       := PLSALIASEXI("B0I")
	LOCAL lBQC_CLAINS   := BQC->(FieldPos("BQC_CLAINS")) > 0
	LOCAL lBQC_ENTFIL   := BQC->(FieldPos("BQC_ENTFIL")) > 0
	LOCAL lBD5_TIPADM   := BD5->(FieldPos("BD5_TIPADM")) > 0
	LOCAL lBD6_SEQIMP   := BD6->(FieldPos("BD6_SEQIMP")) > 0
	LOCAL lBD6_MATCOB   := BD6->(FieldPos("BD6_MATCOB")) > 0
	LOCAL lBD6_ENVCON   := BD6->(FieldPos("BD6_ENVCON")) > 0
	LOCAL lBD6_SALDO    := BD6->(FieldPos("BD6_SALDO")) > 0
	LOCAL lBD7_SEQIMP   := BD7->(FieldPos("BD7_SEQIMP")) > 0
	LOCAL lBD7_CLAINS   := BD7->(FieldPos("BD7_CLAINS")) > 0
	LOCAL lBD7_NOMUSR   := BD7->(FieldPos("BD7_NOMUSR")) > 0
	LOCAL lBD7_DTDIG1   := BD7->(FieldPos("BD7_DTDIG1")) > 0
	LOCAL lBD7_ESPSOL   := BD7->(FieldPos("BD7_ESPSOL")) > 0
	LOCAL lBD7_ESPEXE   := BD7->(FieldPos("BD7_ESPEXE")) > 0
	LOCAL lBD7_PERPRO   := BD7->(FieldPos("BD7_PERPRO")) > 0
	LOCAL lBY5_VIGINI   := BY5->(FieldPos("BY5_VIGINI")) > 0
	LOCAL lBY5_VIGFIN   := BY5->(FieldPos("BY5_VIGFIN")) > 0
	LOCAL nPosNom		:=0
	LOCAL nPosMat		:=0
	LOCAL lCanPEG		:= .F.
	Local cPlRtCpoNGrv	:= ""
	
	If cTipoGuia $ "01#02#04#06"
		cLibCer := &(cAlias+'->'+cAlias+"_NRLBOR")
	ElseIf cTipoGuia $ "03#05"
		cLibCer := &(cAlias+'->'+cAlias+"_GUIINT")
	Endif
	
//-------------------------------------------------
// Gravacao e atualizacao
//-------------------------------------------------
	If ( nOpc == K_Incluir .Or. nOpc == K_Alterar ) .And. ( cTipoGuia == "01" .Or. cGuiRel == "01" )

		If Len(aItens) > 0

			nPosPad := PLRETPOS("BE2_CODPAD",aHeadItens,.F.)

			If nPosPad > 0

				nPosPro := PLRETPOS("BE2_CODPRO",aHeadItens,.F.)
				cCodPad := aItens[1,nPosPad]
				cCodPro := aItens[1,nPosPro]

			 //-------------------------------------------------
			 // Dente e face quando e procedimento de consulta no odontologico
			 //-------------------------------------------------

				nPosDF  := PLRETPOS("BE2_DENREG",aHeadItens,.F.)
				cDente	 := Iif(nPosDF > 0,aItens[1,nPosDF],"")
				nPosDF  := PLRETPOS("BE2_DESREG",aHeadItens,.F.)
				cDesDen := Iif(nPosDF > 0,aItens[1,nPosDF],"")

				nPosDF  := PLRETPOS("BE2_FADENT",aHeadItens,.F.)
				cFace   := Iif(nPosDF > 0,aItens[1,nPosDF],"")
				nPosDF  := PLRETPOS("BE2_FACDES",aHeadItens,.F.)
				cDesFac := Iif(nPosDF > 0,aItens[1,nPosDF],"")

				lCodProFound := .T.

			Endif

			nPosPad := PLRETPOS("BE2_STATUS",aHeadItens,.F.)

			If nPosPad > 0
				cStatus := aItens[1,nPosPad]
			EndIf

		Endif

		If ! lCodProFound

			If Type('M->BD5_CODPRO') <> "C"
				cCodPro := Subs(GETMV("MV_PLSCDCO"),3,16)
			Else
				cCodPro := M->BD5_CODPRO
			Endif

			If Type('M->BD5_CODPAD') <> "C"
				cCodPad := Subs(GETMV("MV_PLSCDCO"),1,2)
			Else
				cCodPad := M->BD5_CODPAD
			Endif

		Endif

		cCodPro := cCodPro+Space(16-Len(cCodPro))
		cCodPad := cCodPad+Space(02-Len(cCodPad))

		aCpoNiv := PLSUpCpoNv(cCodPad,cCodPro,"BD6")

		If nOpc == K_Incluir .Or. ! BD6->(MsSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))
       //caso insira/altere manualmente uma guia Consulta no Digitação de Contas, a função acaba zerando os valores inseridos pelo usuário
			BD6->(DbSetOrder(1))
			If ! BD6->(MsSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))

				BD6->(RecLock("BD6",.T.))

			Else

				BD6->(RecLock("BD6",.F.))

				If BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG) <> &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")

					lAltUsr        := .T.
					cMatrOrig      := BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)
					cMatrNova      := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")
					cMatrCNova     := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_DIGITO")
					cAnoMesBDH     := BD6->(BD6_ANOPAG+BD6_MESPAG)

				Endif

				If cCodPad+cCodPro <> BD6->(BD6_CODPAD+BD6_CODPRO)
					lAltBD7 := .T.
				Endif

			Endif

			For nFor := 1 To Len(aCpoNiv)
				&(aCpoNiv[nFor,1]) := (aCpoNiv[nFor,2])
			Next

			BD6->BD6_FILIAL := xFilial("BD6")
			BD6->BD6_CODPLA := cCodPla
			BD6->BD6_SEQUEN := "001"
			BD6->BD6_CODPAD := cCodPad
			BD6->BD6_CODPRO := cCodPro
	   //-------------------------------------------------
	   // Dente e face quando e procedimento de consulta no odontologico
	   //-------------------------------------------------
			If !Empty(cDente)
				BD6->BD6_DENREG := cDente
				BD6->BD6_DESREG := cDesDen
			EndIf

			If !Empty(cFace)
				BD6->BD6_FADENT := cFace
				BD6->BD6_FACDES := cDesFac
			EndIf

			BD6->BD6_DESPRO := BR8->(Posicione("BR8",1,xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO),"BR8_DESCRI"))
			BD6->BD6_QTDPRO := M->BD5_QTDEVE
			BD6->BD6_ORIMOV := BCL->BCL_CDORIT
			BD6->BD6_NIVEL  := BR8->BR8_NIVEL
			BD6->BD6_STATUS := cStatus
			BD6->BD6_MODCOB := BA3->BA3_MODPAG
			If BQC->(FieldPos("BQC_ENTFIL")) > 0
				BD6->BD6_TIPUSR := If(BG9->BG9_TIPO=="1",BA3->BA3_TIPOUS,IF(BQC->BQC_ENTFIL=="1","3",BA3->BA3_TIPOUS))
			Else
				BD6->BD6_TIPUSR := BA3->BA3_TIPOUS
			Endif

			If lAltUsr 
				if BD6->(FieldPos("BD6_MATCOB")) > 0 .And. ! Empty(BD6->BD6_MATCOB)
					BD6->BD6_MATCOB := cMatrCNova
					If BD6->(FieldPos("BD6_ENVCON")) > 0 .And. BD6->BD6_ENVCON == "1" .And. AllTrim(BD6->BD6_MOTBPG) == __aCdCri091[1]
						lDesBBD7        := .T.
						BD6->BD6_BLOPAG := "0"
						BD6->BD6_MOTBPG := ""
						BD6->BD6_DESBPG := ""
						BD6->BD6_ENVCON := ""
					Endif
				Endif
			Endif

			IF BD6->(FieldPos("BD6_REGPAG")) > 0 .and. BE2->(FieldPos("BE2_REGPAG")) > 0
				BD6->BD6_REGPAG := BE2->BE2_REGPAG
			Endif

			IF BD6->(FieldPos("BD6_REGCOB")) > 0 .and. BE2->(FieldPos("BE2_REGCOB")) > 0
				BD6->BD6_REGCOB := BE2->BE2_REGCOB
			Endif

       //Campo de valor apresentado nas guias de consulta
			BD6->BD6_QTDAPR := IIF( UppEr(FunName()) == "PLSA498", BD6->BD6_QTDAPR, BE2->BE2_QTDPRO)
			BD6->BD6_VLRAPR := IIF( UppEr(FunName()) == "PLSA498", BD6->BD6_VLRAPR, BE2->BE2_VLRAPR)

			aCposPad := Eval( { || DbSelectArea(cAlias), DbStruct() })
			cPlRtCpoNGrv := PlRtCpoNGrv(nOpc,cAlias,cTipoGuia)
			
			For nForCpo := 1 To Len(aCposPad)
				cMacro := ("BD6->BD6_"+Subs(aCposPad[nForCpo,1],5,10))

				If cMacro $ "BD6->BD6_BLOPAG,BD6->BD6_MOTBPG,BD6->BD6_DESBPG"
					Loop
				Endif

				If AllTrim(aCposPad[nForCpo,1]) $ cPlRtCpoNGrv
					Loop
				Endif

				If Type(cMacro) <> "U"
					cCampoOri := cAlias+"->"+cAlias+"_"+Subs(aCposPad[nForCpo,1],5,10)
					&(cMacro) := &(cCampoOri)
				Endif
			Next
			BD6->BD6_OPEORI := cOpeOri
			BD6->BD6_CHVNIV := BE2->BE2_CHVNIV
			BD6->BD6_NIVAUT := BE2->BE2_NIVAUT
			BD6->BD6_INTERC := If(BA3->BA3_CODEMP==cGrpEmpInt,"1","0")
			BD6->BD6_TIPINT := If(BA3->BA3_CODEMP==cGrpEmpInt,BT5->BT5_TIPOIN,"0")

			aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,If(Empty(BD6->BD6_DATPRO),&(cAlias+"->"+cAlias+"_DATPRO"),BD6->BD6_DATPRO),;
				BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,BD6->BD6_SUBESP,BD6->(BD6_CODLOC+BD6_LOCAL),;
				BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"1","1",nil,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(BD6->BD6_TIPGUI==G_REEMBOLSO),nil,nil,nil,nil,nil,nil, nil,BD6->BD6_CODEMP,BD6->BD6_ANOPAG,BD6->BD6_MESPAG)

			If aCodTab[1]
				BD6->BD6_CODTAB := aCodTab[3]
				BD6->BD6_ALIATB := aCodTab[4]
			Endif
	   //-----------------------------------------------
	   // forco a gravação destes campos, pois na guia de consulta nao faz sentido o usuario ter que altera-los
	   //-----------------------------------------------
			BD6->BD6_NRAOPE := BD5->BD5_NRAOPE
			BD6->BD6_NRAEMP := BD5->BD5_NRAEMP

		//-------------------------------------------------
		//  Verifica o Calculo do Horario Especial.
		//-------------------------------------------------
			If lBD5_TIPADM

				cHorCir := BD5->BD5_HORPRO
				dDatAna	:= BD5->BD5_DATPRO
				cTipAdm := BD5->BD5_TIPADM
				lHorEspec := GetNewPar("MV_PLSHESP",.F.) //conceito para pagar horario especial so para urgencia e emergencia

				If !Empty(cHorCir)

					BY5->(DbSetOrder(1)) //BY5_FILIAL, BY5_CODIGO, BY5_CODINT, BY5_CODHON, BY5_CODATI
					BF8->(DbSetOrder(1)) //BF8_FILIAL, BF8_CODINT, BF8_CODIGO

					cCodAti := GetNewPar("MV_PLSGHEP","001")
					BAS->(DbSetOrder(2))
					cCodRda := BD5->BD5_CODRDA
					cCodInt := BD5->BD5_CODOPE
					cCodLoc := BD5->BD5_CODLOC
					cCodTab := BD6->BD6_CODPAD

					lFlag := .T.
					If lHorEspec
						lFlag := .F.
						If AllTrim(cTipAdm) $ AllTrim(cUrgEmer)
							lFlag := .T.
						Endif
					Endif

					If lFlag .and. BY5->(MsSeek(xFilial("BY5")+cCodRda+cCodInt+cCodTab))

						If BY5->( FieldPos("BY5_VIGINI") ) > 0 .And. BY5->( FieldPos("BY5_VIGFIN") ) > 0
							While BY5->(Eof()) .and. BY5->BY5_CODIGO ==  cCodRda .And. BY5->BY5_CODINT == cCodInt .And. ALLTRIM(BY5->BY5_CODHON) == ALLTRIM(cCodTab)
								If  ( (Dtos(dDatAna) >= Dtos( BY5->BY5_VIGINI )) .Or. Empty( BY5->BY5_VIGINI )) .And.;
										( (Dtos(dDatAna) <= Dtos( BY5->BY5_VIGFIN )) .Or. Empty( BY5->BY5_VIGFIN ))
									cCodAti		:= BY5->BY5_CODATI
									nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)
								EndIf
								BY5->(dbSkip())
							EndDo
						Else
							cCodAti		:= BY5->BY5_CODATI
							nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)
						EndIf

					ElseIf lFlag .and. BF8->(MsSeek(xFilial("BF8")+cCodInt+cCodTab)) .And. !Empty(BF8->BF8_CODATI)
						cCodAti		:= BF8->BF8_CODATI
						nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)
					ElseIf lFlag .and. BAS->(MsSeek(xFilial("BAS")+cCodAti))
						nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)
					Else
						nPerHE		:= 0
					EndIf

					If ExistBLock("PLSHRESP")
						nPerHE		:= ExecBlock("PLSHRESP",.F.,.F.,{nPerHE,dDatAna,cHorCir,cCodTab,.f.,.f.,cCodPad,cCodPro,.f.})
					Endif

					//-------------------------------------------------
					//  Caso haja incidencia de H.E. registra a % no campo.
					//-------------------------------------------------
					If nPerHE > 0
						BD6->BD6_PERHES := nPerHE
					Endif

				EndIf


			Endif
			If BD6->BD6_STATUS <> '1' .And. !Empty(cCodBlo) //Nao Autorizado

				BD6->BD6_BLOPAG := '1'
				BD6->BD6_MOTBPG := cCodBlo
				BD6->BD6_DESBPG := cDesBlo

				BD6->BD6_BLOCPA := '1'
				BD6->BD6_MOTBPF := cCodBlo
				BD6->BD6_DESBPF := cDesBlo

				BD6->BD6_ENVCON := "1"
			EndIf

			If IsInCallStack("PLSA500MOV")
				BD6->BD6_LIBERA := '0'
			EndIf


			BD6->(MsUnLock())
		ENDIF

		If nOpc == K_Incluir .Or. lAltBD7

			If lAltBD7

				BD7->(DbSetOrder(1))
				While BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))

					BD7->( RecLock("BD7",.F.) )
					BD7->( DbDelete() )
					BD7->( MsUnLock() )

				Enddo

			Endif
			PLS720IBD7(&(cAlias+"->"+cAlias+"_PACOTE"),BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
				BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",BD6->BD6_SEQUEN,;
				BD6->BD6_ORIMOV,BCL->BCL_TIPGUI,BD6->BD6_DATPRO,,,,,,,,aMatCom,aPartic)

		Else

			BD7->(DbSetOrder(1))

			If BD7->(MsSeek(xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))
				aCompo := PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO)

				While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV) == xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))

					BD7->(RecLock("BD7",.F.))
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
					If lBD7_SEQIMP .And. lBD6_SEQIMP
						BD7->BD7_SEQIMP := BD6->BD6_SEQIMP
					Endif

					BD7->BD7_CODLOC := subs(BD7->BD7_LOCATE,1,3)
					BD7->BD7_LOCAL  := subs(BD7->BD7_LOCATE,4,3)

					If lBD7_CLAINS .And. lBQC_CLAINS .And. FindFunction("PLSCLAINS")
						BD7->BD7_CLAINS := PLSCLAINS() //Considera o BD6 posicionado!!!
					Endif

					If lBD7_NOMUSR
						BD7->BD7_NOMUSR := BD6->BD6_NOMUSR
					Endif

					If lDesBBD7
						BD7->BD7_BLOPAG := "0"
						BD7->BD7_MOTBLO := ""
						BD7->BD7_DESBLO := ""
					Endif

					// Se na composição a unidade de medida estiver configurado para calcular Hor. Especial...
					If (nPosUnd := Ascan(aCompo,{|x| AllTrim(x[1]) == AllTrim(BD7->BD7_CODUNM)})) > 0
						If aCompo[nPosUnd,10] == "1" .AND. aCompo[nPosUnd,18]
							BD7->BD7_PERHES := BD6->BD6_PERHES
						Else
							BD7->BD7_PERHES := 0
						EndIf
					EndIf

					BD7->(MsUnLock())

					BD7->(DbSkip())
				Enddo

			Endif

		Endif

		If Existblock("P720GRVG")
			Execblock("P720GRVG",.f.,.f.,{xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")),;//chave da guia
			nOpc,;//nopc padrao
			'1'})//de onde foi chamado o pto de entrada
		Endif

	ElseIf ( nOpc == K_Incluir .Or. nOpc == K_Alterar ) .And. ( cTipoGuia $ "02,03" .Or. cGuiRel $ "02,03" )

		DbSelectArea(cAlias)
		RecLock(cAlias,.F.)
		If     Type('oBrwBD6') == "O"
			nPosQtd := PLRETPOS("BD6_QTDPRO",oBrwBD6:aHeader)
			aEval(oBrwBD6:aCols,{|x| If(!x[Len(oBrwBD6:aHeader)+1],nQtdTot += x[nPosQtd],nil) })
			&(cAlias+"->"+cAlias+"_QTDEVE") := nQtdTot
		ElseIf Type('oBrwPro') == "O"
			nPosQtd := PLRETPOS("BE2_QTDPRO",oBrwPro:aHeader)
			aEval(oBrwPro:aCols,{|x| If(!x[Len(oBrwPro:aHeader)+1],nQtdTot += x[nPosQtd],nil) })
			&(cAlias+"->"+cAlias+"_QTDEVE") := nQtdTot
		Endif
		MsUnLock()
        //otimizar este passo... ele sempre deleta todos os BYT
		If Len(aColsDF) > 0 .and. cTipoGuia == '02'

			BYT->( DbSetOrder(1) )
			While 	BYT->(MsSeeK(xFilial("BYT")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)+cNumGui))
				BYT->(RecLock("BYT",.F.))
				BYT->(DbDelete())
				BYT->(MsUnLock())
			Enddo
			For nFor := 1 To Len(aColsDF)
				If BD6->(MsSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")+aColsDF[nFor,PLRETPOS("BYT_SEQUEN",aHeaderDF)])))
					If aColsDF[nFor][Len(aColsDF[nFor])] == .F.
						BYT->( DbSetOrder(1) )
						If ! BYT->(MsSeeK(xFilial("BYT")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)+cNumGui+aColsDF[nFor,PLRETPOS("BYT_SEQUEN",aHeaderDF)]+aColsDF[nFor,PLRETPOS("BYT_CODIGO",aHeaderDF)] ))
							BYT->(RecLock("BYT",.T.))
						Else
							BYT->(RecLock("BYT",.F.))
						EndIf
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
						BYT->(MsUnLock())
					EndIf
				Endif
			Next
		Endif

		If cTipoGuia $ "03#05"
			BE4->(RecLock("BE4",.F.))
			BE4->BE4_CODOPE := BCI->BCI_CODOPE
			BE4->BE4_CODLDP := BCI->BCI_CODLDP
			BE4->BE4_CODPEG := BCI->BCI_CODPEG
			BE4->BE4_NUMERO := cNumGui
			BE4->BE4_ORIMOV := cOriMov
			BE4->BE4_SITUAC := IIF(lAliaEx,"3","1") // Se existir tela Nova Resumo - Bloqueia
			BE4->(MsUnLock())
		Endif

		If PLSALIASEXI("B43") .and. Type('aColsB43') <> 'U' .and. Type('aHeaderB43') <> 'U' .and. Type('aVetTrabB43') <> 'U'
			aChaveGen := {}
			aadd(aChaveGen,{"B43_CODOPE",BCI->BCI_CODOPE})
			aadd(aChaveGen,{"B43_CODLDP",BCI->BCI_CODLDP})
			aadd(aChaveGen,{"B43_CODPEG",BCI->BCI_CODPEG})
			aadd(aChaveGen,{"B43_NUMERO",cNumGui})
			aadd(aChaveGen,{"B43_ORIMOV",cOriMov})
			PLUPTCOLS("B43",aColsB43,aHeaderB43,aVetTrabB43,nOpc,aChaveGen,.T.)
		Endif


		BD6->(DbSetOrder(1))
		If BD6->(MsSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))

			If ! lAltUsr .And. BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG) <> &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")
				lAltUsr    := .T.
				cMatrOrig  := BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)
				cMatrNova  := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")
				cMatrCNova := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_DIGITO")
				cAnoMesBDH := BD6->(BD6_ANOPAG+BD6_MESPAG)
			Endif

			cPlRtCpoNGrv := PlRtCpoNGrv(nOpc,cAlias,cTipoGuia)
			While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
					xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))
				lDesBBD7 := .F.

				BR8->(DbSetOrder(1))
				BR8->(MsSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO)))

				aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,If(Empty(BD6->BD6_DATPRO),&(cAlias+"->"+cAlias+"_DATPRO"),BD6->BD6_DATPRO),;
					BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,"",BD6->(BD6_CODLOC+BD6_LOCAL),;
					IIF(Empty(BD6->BD6_DATPRO),&(cAlias+"->"+cAlias+"_DATPRO"),BD6->BD6_DATPRO),"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"1","1",;
					nil,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(BD6->BD6_TIPGUI==G_REEMBOLSO),NIL,NIL,NIL,NIL,NIL,NIL, NIL,BD6->BD6_CODEMP,BD6->BD6_ANOPAG,BD6->BD6_MESPAG)

				BD6->(RecLock("BD6",.F.))

				aCposPad := Eval( { || DbSelectArea(cAlias), DbStruct() })
				For nForCpo := 1 To Len(aCposPad)
					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_HORPRO"
						If ! Empty(BD6->BD6_HORPRO)
							Loop
						Endif
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_QUACOB"
						Loop
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_GUIACO"
						Loop
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_BLOPAG"
						Loop
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_MOTBPG"
						Loop
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_DESBPG"
						Loop
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_VLRAPR"
						Loop
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_STATUS"
						If ! Empty(BD6->BD6_STATUS)
							Loop
						Endif
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_DATPRO"
						If ! Empty(BD6->BD6_DATPRO)
							Loop
						Endif
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_CODESP"
						If ! Empty(BD6->BD6_CODESP)
							Loop
						Endif
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cPlRtCpoNGrv
						Loop
					Endif

					cMacro := ("BD6->BD6_"+Subs(aCposPad[nForCpo,1],5,10))
					If Type(cMacro) <> "U"
						cCampoOri := cAlias+"->"+cAlias+"_"+Subs(aCposPad[nForCpo,1],5,10)
						&(cMacro) := &(cCampoOri)
					Endif
				Next

				If lAltUsr
					if lBD6_MATCOB .And. ! Empty(BD6->BD6_MATCOB)
						BD6->BD6_MATCOB := cMatrCNova
						If lBD6_ENVCON .And. BD6->BD6_ENVCON == "1" .And. AllTrim(BD6->BD6_MOTBPG) == __aCdCri091[1]
							lDesBBD7        := .T.
							BD6->BD6_BLOPAG := "0"
							BD6->BD6_MOTBPG := ""
							BD6->BD6_DESBPG := ""
							BD6->BD6_ENVCON := ""
						Endif
					Endif
				Endif

				If aCodTab[1]
					BD6->BD6_CODTAB := aCodTab[3]
					BD6->BD6_ALIATB := aCodTab[4]
				Endif

				//-------------------------------------------------
				//  Verifica o Calculo do Horario Especial.
				//-------------------------------------------------
				If lBD5_TIPADM

					cHorCir := BD5->BD5_HORPRO
					dDatAna	:= BD5->BD5_DATPRO
					cTipAdm := BD5->BD5_TIPADM
					lHorEspec := GetNewPar("MV_PLSHESP",.F.) //conceito para pagar horario especial so para urgencia e emergencia

					If !Empty(cHorCir)

						BY5->(DbSetOrder(1)) //BY5_FILIAL, BY5_CODIGO, BY5_CODINT, BY5_CODHON, BY5_CODATI
						BF8->(DbSetOrder(1)) //BF8_FILIAL, BF8_CODINT, BF8_CODIGO

						cCodAti := GetNewPar("MV_PLSGHEP","001")
						BAS->(DbSetOrder(2))
						cCodRda := BD5->BD5_CODRDA
						cCodLoc := BD5->BD5_CODLOC
						cCodInt := BD5->BD5_CODOPE
						cCodTab := BD6->BD6_CODTAB

						lFlag := .T.
						If lHorEspec
							lFlag := .F.
							If AllTrim(cTipAdm) $ AllTrim(cUrgEmer)
								lFlag := .T.
							Endif
						Endif

						If lFlag .and. BY5->(MsSeek(xFilial("BY5")+cCodRda+cCodInt+cCodTab))

							If lBY5_VIGINI .And. lBY5_VIGFIN
								While BY5->BY5_CODIGO ==  cCodRda .And. BY5->BY5_CODINT == cCodInt .And. ALLTRIM(BY5->BY5_CODHON) == ALLTRIM(cCodTab)
									If  ( (Dtos(dDatAna) >= Dtos( BY5->BY5_VIGINI )) .Or. Empty( BY5->BY5_VIGINI )) .And.;
											( (Dtos(dDatAna) <= Dtos( BY5->BY5_VIGFIN )) .Or. Empty( BY5->BY5_VIGFIN ))
										cCodAti		:= BY5->BY5_CODATI
										nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)

									EndIf
									BY5->(dbSkip())
								EndDo
							Else
								cCodAti		:= BY5->BY5_CODATI
								nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)
							EndIf

						ElseIf lFlag .and. BF8->(MsSeek(xFilial("BF8")+cCodInt+cCodTab)) .And.;
								!Empty(BF8->BF8_CODATI)
							cCodAti		:= BF8->BF8_CODATI
							nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)
						ElseIf lFlag .and. BAS->(MsSeek(xFilial("BAS")+cCodAti))
							nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)
						Else
							nPerHE		:= 0
						EndIf

						If ExistBLock("PLSHRESP")
							nPerHE		:= ExecBlock("PLSHRESP",.F.,.F.,{nPerHE,dDatAna,cHorCir,cCodTab,.f.,.f.,cCodPad,cCodPro,.f.})
						Endif

							//-------------------------------------------------
							//  Caso haja incidencia de H.E. registra a % no campo.
							//-------------------------------------------------
						If nPerHE > 0
							BD6->BD6_PERHES := nPerHE
						Endif

					EndIf


				Endif

				BD6->BD6_MODCOB := BA3->BA3_MODPAG
				If lBQC_ENTFIL
					BD6->BD6_TIPUSR := If(BG9->BG9_TIPO=="1",BA3->BA3_TIPOUS,IF(BQC->BQC_ENTFIL=="1","3",BA3->BA3_TIPOUS))
				Else
					BD6->BD6_TIPUSR := BA3->BA3_TIPOUS
				Endif
				BD6->BD6_INTERC := If(BA3->BA3_CODEMP==cGrpEmpInt,"1","0")
				BD6->BD6_TIPINT := If(BA3->BA3_CODEMP==cGrpEmpInt,BT5->BT5_TIPOIN,"0")
				BD6->BD6_OPEORI := cOpeOri
				BD6->BD6_CODPLA := cCodPla

				If BD6->BD6_STATUS <> '1' .And. !Empty(cCodBlo) //Nao Autorizado
					BD6->BD6_BLOPAG := '1'
					BD6->BD6_MOTBPG := cCodBlo
					BD6->BD6_DESBPG := cDesBlo

					BD6->BD6_BLOCPA := '1'
					BD6->BD6_MOTBPF := cCodBlo
					BD6->BD6_DESBPF := cDesBlo
				EndIf
				If IsInCallStack("PLSA500MOV")
					BD6->BD6_LIBERA := '0'
				Endif
				If cTipoGuia $ "03,02" .And. lBD6_SALDO
					BD6->BD6_SALDO := BD6->BD6_QTDPRO
				Endif

				BD6->(MsUnLock())

				If nOpc == K_Incluir
                    // so entra aqui uma vez, para fins de otimizacao
					If  Type('oBrwBD7') == "O" .and. Len(aUniAti) == 0
						_aColsBD7 := oBrwBD7:RetAcols()
						_nPosSeq  := PLRETPOS("BD7_SEQUEN",oBrwBD7:aHeader,.F.)
						_nPosUni  := PLRETPOS("BD7_CODUNM",oBrwBD7:aHeader,.F.)
						_nPosLan  := PLRETPOS("BD7_NLANC" ,oBrwBD7:aHeader,.F.)
						If _nPosSeq > 0 .and. _nPosUni > 0 .and. _nPosLan > 0
							For nI:=1 to Len(_aColsBD7)
	                    		//se nao estah deletado
								If !_aColsBD7[nI][Len(_aColsBD7[nI])]
									aadd(aUniAti,{_aColsBD7[nI][_nPosSeq],_aColsBD7[nI][_nPosUni],_aColsBD7[nI][_nPosLan]})
								endif
							Next
						Endif
					Endif
					PLS720IBD7(&(cAlias+"->"+cAlias+"_PACOTE"),BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
						BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",;
						BD6->BD6_SEQUEN,BD6->BD6_ORIMOV,BCL->BCL_TIPGUI,BD6->BD6_DATPRO,NIL,NIL,aUniAti,NIL,NIL,NIL,cCodpla,aMatCom,aPartic)
				Else
					BD7->(DbSetOrder(1))
					If BD7->(MsSeek(xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")+BD6->BD6_SEQUEN)))
						aCompo := PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO)

						While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
								xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")+BD6->BD6_SEQUEN)
							BD7->(RecLock("BD7",.F.))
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

							If lBD7_DTDIG1 .and. Empty(BD7->BD7_DTDIG1)
								BD7->BD7_DTDIG1 := dDataBase
							endif
	                             //ATENCAO!! TEM QUE SER ASSIM POIS O CARA PODE IR LA NO BD7 E MUDAR A ESPECIALIDADE DO PRESTADOR
	                             //NAO POSSO SEMPRE LIMPAR O BD7 POIS O VALOR DA US PODE ESTAR RELACIONADO A ESPECIALIADE
	                             //E EVENTUALMENTE O USUARIO VAI ALTERAR A ESPECIALIDADE
	                             //ANALISAR FUTURAMENTE
							If Empty(BD7->BD7_CODESP)
								BD7->BD7_CODESP := BD6->BD6_CODESP
							Endif
							BD7->BD7_DESESP := Posicione("BAQ",1,xFilial("BAQ")+BAX->BAX_CODINT+BD7->BD7_CODESP,"BAQ_DESCRI")
							BD7->BD7_DATPRO := BD6->BD6_DATPRO
							BD7->BD7_CC     := BD6->BD6_CC

							If lBD7_SEQIMP .And. lBD6_SEQIMP
								BD7->BD7_SEQIMP := BD6->BD6_SEQIMP
							Endif

							If lBD7_CLAINS .And. lBQC_CLAINS .And. FindFunction("PLSCLAINS")
								BD7->BD7_CLAINS := PLSCLAINS() //Considera o BD6 posicionado!!!
							Endif

							If lBD7_NOMUSR
								BD7->BD7_NOMUSR := BD6->BD6_NOMUSR
							Endif
							BD7->BD7_CODLOC := subs(BD7->BD7_LOCATE,1,3)
							BD7->BD7_LOCAL  := subs(BD7->BD7_LOCATE,4,3)

							If lDesBBD7
								BD7->BD7_BLOPAG := "0"
								BD7->BD7_MOTBLO := ""
								BD7->BD7_DESBLO := ""
							Endif

							If lBD7_ESPSOL
								BD7->BD7_ESPSOL := BD6->BD6_ESPSOL
							Endif

							If lBD7_ESPEXE .and. (Empty(BD7->BD7_ESPEXE) .or. BD6->BD6_CDPFRE == BD7->BD7_CDPFPR)
								BD7->BD7_ESPEXE := BD6->BD6_ESPEXE
							Endif

								// Se na composição a unidade de medida estiver configurado para calcular Hor. Especial...
							If (nPosUnd := Ascan(aCompo,{|x| AllTrim(x[1]) == AllTrim(BD7->BD7_CODUNM)})) > 0
								If aCompo[nPosUnd,10] == "1" .AND. aCompo[nPosUnd,18]
									BD7->BD7_PERHES := BD6->BD6_PERHES
								Else
									BD7->BD7_PERHES := 0
								EndIf

								If lBD7_PERPRO .and. Len(aCompo[nPosUnd]) >= 19
									BD7->BD7_PERPRO := aCompo[nPosUnd,19]
								Endif

							EndIf

							BD7->(MsUnLock())

							BD7->(DbSkip())
						Enddo
					Endif
				Endif
				If Existblock("P720GRVG")
					Execblock("P720GRVG",.f.,.f.,{xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")),;//chave da guia
					nOpc,;//nopc padrao
					'2'})//de onde foi chamado o pto de entrada
				Endif
				
				If !empty(cLibCer) .AND. FunName() == "PLSA498" //Esse controle é somente para digitação manual de guias no proc contas
					
					aRetSld := InsCri(cLibCer,BD6->BD6_CODRDA,BD6->BD6_CODPAD,alltrim(BD6->BD6_CODPRO),BD6->BD6_QTDPRO,alltrim(BD6->BD6_DENREG),alltrim(BD6->BD6_FADENT))
					
					if aRetSld[1]				
   						PLSAtuLib(cLibCer,'',BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_QTDPRO,aPartic,cTipoGuia$"05",cTipoGuia$"06")
   					else												
						BXV->(Reclock('BXV',.T.))
						BXV->BXV_FILIAL := xFilial('BXV')
						BXV->BXV_ALIAS  := 'BD6'
						BXV->BXV_CHVGUI := BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
						BXV->BXV_CODOPE := PlsIntPad()
						BXV->BXV_CODGLO := aRetSld[2][1] 
						BXV->BXV_DESGLO := aRetSld[2][2]
						BXV->BXV_SEQGUI := BD6->BD6_SEQUEN
						BXV->BXV_CODPAD := BD6->BD6_CODPAD
						BXV->BXV_CODPRO := BD6->BD6_CODPRO
						BXV->(MsUnlock())
   					endif
				Endif

				BD6->(DbSkip())

			Enddo

		Endif

	ElseIf nOpc == K_Excluir .And. ( cTipoGuia $ "01,02,03,04,05,06,10" .Or. cGuiRel $ "01,02,03,04,05,06,10" )


		BD6->(DbSetOrder(1))

		While BD6->(MsSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+cNumGui+cOriMov)))
			BD6->(RecLock("BD6",.F.))
			BD6->(DbDelete())
			BD6->(MsUnLock())
		Enddo

		BD7->(DbSetOrder(1))
		While BD7->(MsSeek(xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+cNumGui+cOriMov)))
			BD7->(RecLock("BD7",.F.))
			BD7->(DbDelete())
			BD7->(MsUnLock())
		Enddo

		If PlsAliasExi("B43")
			B43->(DbSetOrder(1))
			While B43->(MsSeek(xFilial("B43")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+cNumGui+cOriMov)))
				B43->(RecLock("B43",.F.))
				B43->(DbDelete())
				B43->(MsUnLock())
			Enddo
		Endif

		If PlsAliasExi("B11")
			B11->(DbSetOrder(1))
			While B11->(MsSeek(xFilial("B11")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+cNumGui+cOriMov)))
				B11->(RecLock("B11",.F.))
				B11->(DbDelete())
				B11->(MsUnLock())
			Enddo
		Endif

	ElseIf ( nOpc == K_Cancel .Or. nOpc == K_Desbloq .Or. nOpc == K_Bloqueio )

		cChaveBDH := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+;
			&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_ANOPAG")+&(cAlias+"->"+cAlias+"_MESPAG")+&(cAlias+"->"+cAlias+"_SEQPF")

		BDH->(DbSetOrder(3))
		If BDH->(DbSeek(xFilial("BDH")+cChaveBDH))
			PLSM180Del() //Se esta consolidado exclui todos as ligacoes de eventos relativos a esta consolidacao
			BDH->(RecLock("BDH",.F.)) //Exclui a consolidacao referente a guia atual e a outras que estajam ligadas
			BDH->(DbDelete())
			BDH->(MsUnLock())
		Endif

		If nOpc == K_Desbloq //Desbloqueio pode refazer competencia de guia...
			If GetNewPar("MV_PLMDTPB","0") == "0"
				aRetAux := PLSXVLDCAL(dDataBase,PLSINTPAD(),.T.,"","")
			Else
				aRetAux := PLSXVLDCAL(&(cAlias+"->"+cAlias+"_DATPRO"),PLSINTPAD(),.T.,"","")
			Endif
		Endif
       //------------------------------------------------
       // Ponto de Entrada para tratamento da data de competencia no momento do  desbloqueio
       //------------------------------------------------
		If ExistBlock("PL720COMPE")
			aRetAux := ExecBlock("PL720COMPE",.F.,.F.,{aRetAux,&(cAlias+"->"+cAlias+"_DATPRO"),&(cAlias+"->"+cAlias+"_ANOPAG"),&(cAlias+"->"+cAlias+"_MESPAG")})
		Endif
		DbSelectArea(cAlias)
		RecLock(cAlias,.F.)

		If nOpc == K_Cancel
			&(cAlias+"->"+cAlias+"_SITUAC") := "2" //Cancelado
			
			//na BD5 não tem esse campo
			If &(cAlias+"->(FieldPos('"+cAlias+"_STATUS'))") > 0
				&(cAlias+"->"+cAlias+"_STATUS") := "3" //Negado 
			EndIf
			
			If &(cAlias+"->(FieldPos('"+cAlias+"_STTISS'))") > 0
			
				&(cAlias+"->"+cAlias+"_STTISS") := "6" //Cancelado 
			EndIf
			
			If &(cAlias+"->(FieldPos('"+cAlias+"_CANCEL'))") > 0 
			
				&(cAlias+"->"+cAlias+"_CANCEL") := "1" 
			EndIf 
			
		ElseIf nOpc == K_Desbloq
			&(cAlias+"->"+cAlias+"_SITUAC") := "1" //Ativo
			&(cAlias+"->"+cAlias+"_MOTBLO") := ""		// limpa codigo do bloqueio

		ElseIf nOpc == K_Bloqueio
			&(cAlias+"->"+cAlias+"_SITUAC") := "3" //Bloqueado
		Endif

		If nOpc == K_Desbloq .And. aRetAux[1]
			&(cAlias+"->"+cAlias+"_ANOPAG") := aRetAux[4]
			&(cAlias+"->"+cAlias+"_MESPAG") := aRetAux[5]
		Endif

		If nOpc == K_Bloqueio .And. &(cAlias+"->(FieldPos('"+cAlias+"_MOTBLO'))") > 0
			&(cAlias+"->"+cAlias+"_MOTBLO") := cMotBlo
		EndIf

		MsUnLock()
		
		If nOpc == K_Cancel
			If cAlias == "BE4" 
				
				If FindFunction("PLCANPROG")
					PLCANPROG(BE4->(BE4_CODOPE + BE4_ANOINT + BE4_MESINT + BE4_NUMINT))
				Else
					MsgAlert(STR0143)
				EndIf
			EndIf 
		EndIf
		
		BD6->(DbSetOrder(1))
		If BD6->(MsSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))
			While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
					xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))
				BD6->(RecLock("BD6",.F.))
				If     nOpc == K_Cancel
					BD6->BD6_SITUAC := "2" //Cancelado
				ElseIf nOpc == K_Desbloq
					BD6->BD6_SITUAC := "1" //Ativo
					If aRetAux[1]
						BD6->BD6_ANOPAG := aRetAux[4]
						BD6->BD6_MESPAG := aRetAux[5]
					Endif
				ElseIf nOpc == K_Bloqueio
					BD6->BD6_SITUAC := "3" //Bloqueado
				Endif
				BD6->(MsUnLock())

				BD6->(DbSkip())
			Enddo
		Endif

		BD7->(DbSetOrder(1))
		If BD7->(MsSeek(xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))
			While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV) == ;
					xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))

				BD7->(RecLock("BD7",.F.))
				If     nOpc == K_Cancel
					BD7->BD7_SITUAC := "2" //Cancelado
				ElseIf nOpc == K_Desbloq
					BD7->BD7_SITUAC := "1" //Ativo
					If aRetAux[1]
						BD7->BD7_ANOPAG := aRetAux[4]
						BD7->BD7_MESPAG := aRetAux[5]
					Endif
				ElseIf nOpc == K_Bloqueio
					BD7->BD7_SITUAC := "3" //Bloqueado
				Endif
				BD7->(MsUnLock())

				BD7->(DbSkip())
			Enddo
		Endif
		If (nOpc == K_Desbloq .OR. nOpc == K_Bloqueio) .And. GetNewPar("MV_PLATIOD","0") == "1" .AND. GetNewPar("MV_PLADPAG","0") == "1"
			PLS90CRDB(	&(cAlias+"->"+cAlias+"_OPERDA"),&(cAlias+"->"+cAlias+"_CODRDA"),&(cAlias+"->"+cAlias+"_CODLDP"),&(cAlias+"->"+cAlias+"_CODPEG"),&(cAlias+"->"+cAlias+"_NUMERO"),;
				&(cAlias+"->"+cAlias+"_OPEUSR"),&(cAlias+"->"+cAlias+"_CODEMP"),&(cAlias+"->"+cAlias+"_MATRIC"),&(cAlias+"->"+cAlias+"_TIPREG"),&(cAlias+"->"+cAlias+"_CONEMP"),;
				&(cAlias+"->"+cAlias+"_VERCON"),GetNewPar("MV_PLCDADD","900"),nOpc)
		Endif
		
		if cAlias == "BD5"
			BD5->(DbSetOrder(3))//BD5_FILIAL+BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_SITUAC+BD5_FASE  
			If BD5->(MsSeek(xFilial("BD5")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG)))
				While !BD5->(Eof()) .AND. (BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG) == BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG))
					IF BD5->BD5_SITUAC == "2"//Cancelado
						lCanPEG := .T.
					Else
						lCanPEG := .F.
						EXIT
					EndIf
					BD5->(DbSkip())
				Enddo
			EndIF
		else
			BE4->(DbSetOrder(13))//BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_FASE+BE4_SITUAC                                                                                                 
			If BE4->(MsSeek(xFilial("BE4")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG)))
				While !BE4->(Eof()) .AND. (BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG) == BCI->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG))
					IF BE4->BE4_SITUAC == "2"//Cancelado
						lCanPEG := .T.
					Else
						lCanPEG := .F.
						EXIT
					EndIf
					BE4->(DbSkip())
				Enddo
			EndIf
		endIf
		
		IF lCanPEG
			If nOpc == K_Cancel
				BCI->(DbGoto(BCI->(recno())))
				BCI->(RecLock("BCI",.F.))
					BCI->BCI_SITUAC := "2" //Cancelado
					BCI->BCI_STTISS := "4"
				BCI->(MsUnLock())
			EndIf
		EndIF

	ElseIf ( nOpc == K_Incluir .Or. nOpc == K_Alterar ) .And. ( cTipoGuia $ "04" .Or. cGuiRel $ "04" )

		DbSelectArea(cAlias)
		RecLock(cAlias,.F.)
		If Type('oBrwPro') == "O"
			nPosQtd := PLRETPOS("B45_QTDPRO",oBrwPro:aHeader)
			aEval(oBrwPro:aCols,{|x| If(!x[Len(oBrwPro:aHeader)+1],nQtdTot += x[nPosQtd],nil) })
			&(cAlias+"->"+cAlias+"_QTDEVE") := nQtdTot
		Endif
		MsUnLock()

		BD6->(DbSetOrder(1))
		If BD6->(MsSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))

			If ! lAltUsr .And. BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG) <> &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")

				lAltUsr    := .T.
				cMatrOrig  := BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)
				cMatrNova  := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")
				cMatrCNova := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_DIGITO")
				cAnoMesBDH := BD6->(BD6_ANOPAG+BD6_MESPAG)

			Endif

			cPlRtCpoNGrv := PlRtCpoNGrv(nOpc,cAlias,cTipoGuia)
			While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
					xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))

				BR8->(DbSetOrder(1))
				BR8->(MsSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO)))

				aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,If(Empty(BD6->BD6_DATPRO),&(cAlias+"->"+cAlias+"_DATPRO"),BD6->BD6_DATPRO),;
					BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,"",BD6->(BD6_CODLOC+BD6_LOCAL),;
					BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"1","1",nil,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(BD6->BD6_TIPGUI==G_REEMBOLSO),nil,nil,nil,nil,nil,nil, nil,BD6->BD6_CODEMP,BD6->BD6_ANOPAG,BD6->BD6_MESPAG)

				BD6->(RecLock("BD6",.F.))

				aCposPad := Eval( { || DbSelectArea(cAlias), DbStruct() })
				For nForCpo := 1 To Len(aCposPad)
					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_HORPRO"
						If ! Empty(BD6->BD6_HORPRO)
							Loop
						Endif
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_BLOPAG"
						Loop
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_MOTBPG"
						Loop
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_DESBPG"
						Loop
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_VLRAPR"
						Loop
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_DATPRO"
						If ! Empty(BD6->BD6_DATPRO)
							Loop
						Endif
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cPlRtCpoNGrv
						Loop
					Endif

					cMacro := ("BD6->BD6_"+Subs(aCposPad[nForCpo,1],5,10))
					If Type(cMacro) <> "U"
						cCampoOri := cAlias+"->"+cAlias+"_"+Subs(aCposPad[nForCpo,1],5,10)
						&(cMacro) := &(cCampoOri)
					Endif
				Next
				If aCodTab[1]
					BD6->BD6_CODTAB := aCodTab[3]
					BD6->BD6_ALIATB := aCodTab[4]
				Endif

				BD6->BD6_MODCOB := BA3->BA3_MODPAG
				If lBQC_ENTFIL
					BD6->BD6_TIPUSR := If(BG9->BG9_TIPO=="1",BA3->BA3_TIPOUS,IF(BQC->BQC_ENTFIL=="1","3",BA3->BA3_TIPOUS))
				Else
					BD6->BD6_TIPUSR := BA3->BA3_TIPOUS
				Endif
				BD6->BD6_INTERC := If(BA3->BA3_CODEMP==cGrpEmpInt,"1","0")
				BD6->BD6_TIPINT := If(BA3->BA3_CODEMP==cGrpEmpInt,BT5->BT5_TIPOIN,"0")
				BD6->BD6_OPEORI := cOpeOri
				BD6->BD6_CODPLA := cCodPla

				If BD6->BD6_STATUS <> '1' .And. !Empty(cCodBlo) //Nao Autorizado
					BD6->BD6_BLOPAG := '1'
					BD6->BD6_MOTBPG := cCodBlo
					BD6->BD6_DESBPG := cDesBlo

					BD6->BD6_BLOCPA := '1'
					BD6->BD6_MOTBPF := cCodBlo
					BD6->BD6_DESBPF := cDesBlo
				EndIf
				
				If cTipoGuia == "04" 
					BD6->BD6_LIBERA := "0"
				EndIf
				
				If Len(aItens) > 0
					nPosMat := PLRETPOS("B45_MATRIC",aHeadItens,.F.)
					If nPosMat > 0
						BD6->BD6_MATRIC := SubStr(aItens[1,nPosMat], 9, 6)
						BA1->( DbSetOrder(2) ) //BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO
						If BA1->( MsSeek( xFilial("BA1")+aItens[1,nPosMat] ) )
							BD6->BD6_MATANT:=BA1->BA1_MATANT
						Endif
					EndIf

					nPosNom := PLRETPOS("B45_NOMEBE",aHeadItens,.F.)
					If nPosNom > 0
						BD6->BD6_NOMUSR:=aItens[1,nPosNom]
					EndIf
				Endif
				BD6->(MsUnLock())

				If &(cAlias+"->(FieldPos('"+cAlias+"_REGATE'))") > 0 .and. &(cAlias+"->(FieldPos('"+cAlias+"_GUIINT'))") > 0 .and. &(cAlias+"->(FieldPos('"+cAlias+"_REGFOR'))") > 0
					cMatricUsr:=&(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_DIGITO")
					_uVar := PLSUSRINTE(cMatricUsr,BD6->BD6_DATPRO,BD6->BD6_HORPRO,.T.,.F.,cAlias)
					aArea      := GetArea()
					DbSelectArea(cAlias)
					RecLock(cAlias,.F.)

					If ValType(_uVar) == "A"
						If Len(_uVar) > 0
							&(cAlias+"->"+cAlias+"_REGATE") := iif(_uVar[1],"1","2")
							If &(cAlias+"->"+cAlias+"_REGATE") == "1" .and. Empty(&(cAlias+"->"+cAlias+"_GUIINT"))
								&(cAlias+"->"+cAlias+"_GUIINT") := _uVar[2]+_uVar[3]+_uVar[4]+_uVar[5]
							Endif
						Else
							&(cAlias+"->"+cAlias+"_REGATE") := "2"
						Endif
					Else
						&(cAlias+"->"+cAlias+"_REGATE") := iif(_uVar,"1","2")
						If &(cAlias+"->"+cAlias+"_REGATE") == "1" .and. Empty(&(cAlias+"->"+cAlias+"_GUIINT"))
							&(cAlias+"->"+cAlias+"_GUIINT") := "N/A"
						Endif
					Endif

					MsUnlock()
					RestArea(aArea)
				Endif


				 //-------------------------------------------------
				 // Grava os BD7 com base nos B47
				 //-------------------------------------------------
				PLSB47BD7(aHeadB47,aColsB47,BD6->(BD6_CODPAD+BD6_CODPRO))

				BD6->(DbSkip())
			EndDo
		EndIf

	ElseIf ( nOpc == K_Incluir .Or. nOpc == K_Alterar ) .And. ( cTipoGuia $ "05" .Or. cGuiRel $ "05" )

		DbSelectArea(cAlias)
		RecLock(cAlias,.F.)
		If Type('oBrwPro') == "O"
			nPosQtd := PLRETPOS("B0J_QTDPRO",oBrwPro:aHeader)
			aEval(oBrwPro:aCols,{|x| If(!x[Len(oBrwPro:aHeader)+1],nQtdTot += x[nPosQtd],nil) })
			&(cAlias+"->"+cAlias+"_QTDEVE") := nQtdTot
		Endif
		MsUnLock()

		nRecBE4 := BE4->(Recno())
		nOrdBE4 := BE4->(IndexOrd())
		dDtAlta := &(cAlias+"->"+cAlias+"_DTALTA")
		cTipAlt := &(cAlias+"->"+cAlias+"_TIPALT")
		cHrAlta := &(cAlias+"->"+cAlias+"_HRALTA")
		cTipFat := &(cAlias+"->"+cAlias+"_TIPFAT")
		cTipAl1 := Posicione('BIY',1,xFilial('BIY')+&(cAlias+"->"+cAlias+"_CODOPE")+&(cAlias+"->"+cAlias+"_TIPALT"),'BIY_MOTSAI')
		cGuiInt := ""

		If !Empty(&(cAlias+"->"+cAlias+"_GUIINT"))
		//se eu estou digitando um resumo com tipo de faturamento total eu tenho que ir na solicitacao e fechar ela
			If cTipFat == 'T' .and. alltrim(cTipAl1) <> '31' //tabela de dominio tipo de saida por transferencia para outro estabelecimento
				cGuiInt := &(cAlias+"->"+cAlias+"_GUIINT")
				cSql := " SELECT R_E_C_N_O_ REC FROM "+RetSqlName('BE4')
				cSql += " WHERE BE4_FILIAL = '"+xFilial('BE4')+"'"
				cSql += " AND BE4_CODOPE   = '"+substr(cGuiInt,1,4)+"'"
				cSql += " AND BE4_CODLDP   = '"+substr(cGuiInt,5,4)+"'"
				cSql += " AND BE4_CODPEG   = '"+substr(cGuiInt,9,8)+"'"
				cSql += " AND BE4_NUMERO   = '"+substr(cGuiInt,17,8)+"'"
				cSql += " AND D_E_L_E_T_   = ' '"
				PlsQuery(cSql,'TrbBe4d')
				If !TrbBe4d->(Eof())
					BE4->(DbGoTo(TrbBe4d->(REC)))
					BE4->(RecLock("BE4",.F.))
					BE4->BE4_DTALTA := dDtAlta
					BE4->BE4_HRALTA := cHrAlta
					BE4->BE4_TIPFAT := cTipFat
					BE4->BE4_TIPALT := cTipAlt
					BE4->(MsUnLock())
				Endif
				TrbBe4d->(DbCloseArea())
			Endif

		Endif

		BE4->(DbSetORder(nOrdBE4))
		BE4->(DbGoto(nRecBE4))

		If PLSALIASEXI("B43") .and. Type('aColsB43') <> 'U' .and. Type('aHeaderB43') <> 'U' .and. Type('aVetTrabB43') <> 'U'
			aChaveGen := {}
			aadd(aChaveGen,{"B43_CODOPE",BCI->BCI_CODOPE})
			aadd(aChaveGen,{"B43_CODLDP",BCI->BCI_CODLDP})
			aadd(aChaveGen,{"B43_CODPEG",BCI->BCI_CODPEG})
			aadd(aChaveGen,{"B43_NUMERO",cNumGui})
			aadd(aChaveGen,{"B43_ORIMOV",cOriMov})
			PLUPTCOLS("B43",aColsB43,aHeaderB43,aVetTrabB43,nOpc,aChaveGen,.T.)
		Endif

		BD6->(DbSetOrder(1))
		If BD6->(MsSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))

			If ! lAltUsr .And. BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG) <> &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")

				lAltUsr    := .T.
				cMatrOrig  := BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)
				cMatrNova  := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")
				cMatrCNova := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_DIGITO")
				cAnoMesBDH := BD6->(BD6_ANOPAG+BD6_MESPAG)

			Endif

			cPlRtCpoNGrv := PlRtCpoNGrv(nOpc,cAlias,cTipoGuia)
			While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
					xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))

				BR8->(DbSetOrder(1))
				BR8->(MsSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO)))

				aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,If(Empty(BD6->BD6_DATPRO),&(cAlias+"->"+cAlias+"_DATPRO"),BD6->BD6_DATPRO),;
					BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,"",BD6->(BD6_CODLOC+BD6_LOCAL),;
					BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"1","1",nil,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(BD6->BD6_TIPGUI==G_REEMBOLSO),nil,nil,nil,nil,nil,nil, nil,BD6->BD6_CODEMP,BD6->BD6_ANOPAG,BD6->BD6_MESPAG)

				BD6->(RecLock("BD6",.F.))

				aCposPad := Eval( { || DbSelectArea(cAlias), DbStruct() })
				For nForCpo := 1 To Len(aCposPad)
					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_HORPRO"
						If ! Empty(BD6->BD6_HORPRO)
							Loop
						Endif
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_BLOPAG"
						Loop
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_MOTBPG"
						Loop
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_DESBPG"
						Loop
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_VLRAPR"
						Loop
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_DATPRO"
						If ! Empty(BD6->BD6_DATPRO)
							Loop
						Endif
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cPlRtCpoNGrv
						Loop
					Endif

					cMacro := ("BD6->BD6_"+Subs(aCposPad[nForCpo,1],5,10))
					If Type(cMacro) <> "U"
						cCampoOri := cAlias+"->"+cAlias+"_"+Subs(aCposPad[nForCpo,1],5,10)
						&(cMacro) := &(cCampoOri)
					Endif
				Next
				If aCodTab[1]
					BD6->BD6_CODTAB := aCodTab[3]
					BD6->BD6_ALIATB := aCodTab[4]
				Endif

				BD6->BD6_MODCOB := BA3->BA3_MODPAG
				If lBQC_ENTFIL
					BD6->BD6_TIPUSR := If(BG9->BG9_TIPO=="1",BA3->BA3_TIPOUS,IF(BQC->BQC_ENTFIL=="1","3",BA3->BA3_TIPOUS))
				Else
					BD6->BD6_TIPUSR := BA3->BA3_TIPOUS
				Endif

				BD6->BD6_INTERC := If(BA3->BA3_CODEMP==cGrpEmpInt,"1","0")
				BD6->BD6_TIPINT := If(BA3->BA3_CODEMP==cGrpEmpInt,BT5->BT5_TIPOIN,"0")
				BD6->BD6_OPEORI := cOpeOri
				BD6->BD6_CODPLA := cCodPla

				If BD6->BD6_STATUS <> '1' .And. !Empty(cCodBlo)//Nao Autorizado
					BD6->BD6_BLOPAG := '1'
					BD6->BD6_MOTBPG := cCodBlo
					BD6->BD6_DESBPG := cDesBlo
					BD6->BD6_BLOCPA := '1'
					BD6->BD6_MOTBPF := cCodBlo
					BD6->BD6_DESBPF := cDesBlo
				EndIf

				BD6->(MsUnLock())
			//-------------------------------------------------
			// Grava os BD7
			//-------------------------------------------------

				If nOpc == K_Incluir
                    // so entra aqui uma vez, para fins de otimizacao
					If  Type('oBrwBD7') == "O" .and. Len(aUniAti) == 0
						_aColsBD7 := oBrwBD7:RetAcols()
						_nPosSeq  := PLRETPOS("BD7_SEQUEN",oBrwBD7:aHeader,.F.)
						_nPosUni  := PLRETPOS("BD7_CODUNM",oBrwBD7:aHeader,.F.)
						_nPosLan  := PLRETPOS("BD7_NLANC" ,oBrwBD7:aHeader,.F.)
						If _nPosSeq > 0 .and. _nPosUni > 0 .and. _nPosLan > 0
							For nI:=1 to Len(_aColsBD7)
	                    		//se nao estah deletado
								If !_aColsBD7[nI][Len(_aColsBD7[nI])]
									aadd(aUniAti,{_aColsBD7[nI][_nPosSeq],_aColsBD7[nI][_nPosUni],_aColsBD7[nI][_nPosLan]})
								endif
							Next
						Endif
					Endif
					PLS720IBD7(nil,BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
						BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",;
						BD6->BD6_SEQUEN,BD6->BD6_ORIMOV,BCL->BCL_TIPGUI,BD6->BD6_DATPRO,NIL,NIL,aUniAti,NIL,NIL,NIL,cCodpla,aMatCom,aPartic)

				Else
					BD7->(DbSetOrder(1))
					If BD7->(MsSeek(xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")+BD6->BD6_SEQUEN)))
						aCompo := PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO)

						While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
								xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")+BD6->BD6_SEQUEN)
							BD7->(RecLock("BD7",.F.))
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

							If lBD7_DTDIG1 .and. Empty(BD7->BD7_DTDIG1)
								BD7->BD7_DTDIG1 := dDataBase
							endif
                             //ATENCAO!! TEM QUE SER ASSIM POIS O CARA PODE IR LA NO BD7 E MUDAR A ESPECIALIDADE DO PRESTADOR
	                         //NAO POSSO SEMPRE LIMPAR O BD7 POIS O VALOR DA US PODE ESTAR RELACIONADO A ESPECIALIADE
	                         //E EVENTUALMENTE O USUARIO VAI ALTERAR A ESPECIALIDADE
							If Empty(BD7->BD7_CODESP)
								BD7->BD7_CODESP := BD6->BD6_CODESP
							Endif
							BD7->BD7_DESESP := Posicione("BAQ",1,xFilial("BAQ")+BAX->BAX_CODINT+BD6->BD6_CODESP,"BAQ_DESCRI")
							BD7->BD7_DATPRO := BD6->BD6_DATPRO
							BD7->BD7_CC     := BD6->BD6_CC

							If lBD7_SEQIMP .And. lBD6_SEQIMP
								BD7->BD7_SEQIMP := BD6->BD6_SEQIMP
							Endif

							If lBD7_CLAINS .And. lBQC_CLAINS .And. FindFunction("PLSCLAINS")
								BD7->BD7_CLAINS := PLSCLAINS() //Considera o BD6 posicionado!!!
							Endif

							If lBD7_NOMUSR
								BD7->BD7_NOMUSR := BD6->BD6_NOMUSR
							Endif
							BD7->BD7_CODLOC := subs(BD7->BD7_LOCATE,1,3)
							BD7->BD7_LOCAL  := subs(BD7->BD7_LOCATE,4,3)

							If lDesBBD7
								BD7->BD7_BLOPAG := "0"
								BD7->BD7_MOTBLO := ""
								BD7->BD7_DESBLO := ""
							Endif

							// Se na composição a unidade de medida estiver configurado para calcular Hor. Especial...
							If (nPosUnd := Ascan(aCompo,{|x| AllTrim(x[1]) == AllTrim(BD7->BD7_CODUNM)})) > 0
								If aCompo[nPosUnd,10] == "1" .AND. aCompo[nPosUnd,18]
									BD7->BD7_PERHES := BD6->BD6_PERHES
								Else
									BD7->BD7_PERHES := 0
								EndIf

								If lBD7_PERPRO .and. Len(aCompo[nPosUnd]) >= 19
									BD7->BD7_PERPRO := aCompo[nPosUnd,19]
								Endif

							EndIf
							If lBD7_ESPSOL
								BD7->BD7_ESPSOL := BD6->BD6_ESPSOL
							Endif

							If lBD7_ESPEXE .and. (Empty(BD7->BD7_ESPEXE) .or. BD6->BD6_CDPFRE == BD7->BD7_CDPFPR)
								BD7->BD7_ESPEXE := BD6->BD6_ESPEXE
							Endif

							BD7->(MsUnLock())

							BD7->(DbSkip())
						Enddo
					Endif
				Endif
				BD6->(dbSkip())
			Enddo
		Endif

	ElseIf ( nOpc == K_Incluir .Or. nOpc == K_Alterar ) .And. ( cTipoGuia $ "06,10" .Or. cGuiRel $ "06,10" )

		lHonor := .F.//( cTipoGuia $ "06" .Or. cGuiRel $ "06" )

		DbSelectArea(cAlias)
		RecLock(cAlias,.F.)
		If Type('oBrwPro') == "O"
			nPosQtd := PLRETPOS("B0E_QTDPRO",oBrwPro:aHeader)
			aEval(oBrwPro:aCols,{|x| If(!x[Len(oBrwPro:aHeader)+1],nQtdTot += x[nPosQtd],nil) })
			&(cAlias+"->"+cAlias+"_QTDEVE") := nQtdTot
		Endif
		MsUnLock()

		BD6->(DbSetOrder(1))
		cChave := Iif(cAlias == 'B0D',BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+BE4->(BE4_NUMERO+BE4_ORIMOV)),BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")))
		If BD6->(MsSeek(xFilial("BD6")+cChave))

			If ! lAltUsr .And. ;
					BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG) <> &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")

				lAltUsr    := .T.
				cMatrOrig  := BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)
				cMatrNova  := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")
				cMatrCNova := &(cAlias+"->"+cAlias+"_OPEUSR")+&(cAlias+"->"+cAlias+"_CODEMP")+&(cAlias+"->"+cAlias+"_MATRIC")+&(cAlias+"->"+cAlias+"_TIPREG")+&(cAlias+"->"+cAlias+"_DIGITO")
				cAnoMesBDH := BD6->(BD6_ANOPAG+BD6_MESPAG)
			Endif

			cPlRtCpoNGrv := PlRtCpoNGrv(nOpc,cAlias,cTipoGuia)
			While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
					xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))

				BR8->(DbSetOrder(1))
				BR8->(MsSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO)))

				aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO, IIF(EmpTy(BD6->BD6_DATPRO), &(cAlias+"->"+cAlias+"_DATPRO"), BD6->BD6_DATPRO),;
					BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,"",BD6->(BD6_CODLOC+BD6_LOCAL),;
					BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"1","1",nil,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(BD6->BD6_TIPGUI==G_REEMBOLSO),nil,nil,nil,nil,nil,nil, nil,BD6->BD6_CODEMP,BD6->BD6_ANOPAG,BD6->BD6_MESPAG)

				BD6->(RecLock("BD6",.F.))

				aCposPad := Eval( { || DbSelectArea(cAlias), DbStruct() })
//				cPlRtCpoNGrv := PlRtCpoNGrv(nOpc,cAlias,cTipoGuia)
				
				For nForCpo := 1 To Len(aCposPad)
					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_HORPRO"
						If ! Empty(BD6->BD6_HORPRO)
							Loop
						Endif
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_BLOPAG"
						Loop
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_MOTBPG"
						Loop
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_DESBPG"
						Loop
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_VLRAPR"
						Loop
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cAlias+"_DATPRO"
						If ! Empty(BD6->BD6_DATPRO)
							Loop
						Endif
					Endif

					If AllTrim(aCposPad[nForCpo,1]) $ cPlRtCpoNGrv
						Loop
					Endif

					cMacro := ("BD6->BD6_"+Subs(aCposPad[nForCpo,1],5,10))
					If Type(cMacro) <> "U"
						cCampoOri := cAlias+"->"+cAlias+"_"+Subs(aCposPad[nForCpo,1],5,10)
						&(cMacro) := &(cCampoOri)
					Endif
				Next
				If aCodTab[1]
					BD6->BD6_CODTAB := aCodTab[3]
					BD6->BD6_ALIATB := aCodTab[4]
				Endif
			//-------------------------------------------------
			//  Verifica o Calculo do Horario Especial.
			//-------------------------------------------------
				If lBD5_TIPADM

					cHorCir   := BD5->BD5_HORPRO
					dDatAna	  := BD5->BD5_DATPRO
					cTipAdm	  := BD5->BD5_TIPADM
					lHorEspec := GetNewPar("MV_PLSHESP",.F.) //conceito para pagar horario especial so para urgencia e emergencia

					If !Empty(cHorCir)

						BY5->(DbSetOrder(1)) //BY5_FILIAL, BY5_CODIGO, BY5_CODINT, BY5_CODHON, BY5_CODATI
						BF8->(DbSetOrder(1)) //BF8_FILIAL, BF8_CODINT, BF8_CODIGO

						cCodAti := GetNewPar("MV_PLSGHEP","001")
						BAS->(DbSetOrder(2))
						cCodRda := BD5->BD5_CODRDA
						cCodLoc := BD5->BD5_CODLOC
						cCodInt := BD5->BD5_CODOPE
						cCodTab := BD6->BD6_CODTAB

						lFlag := .T.
						If lHorEspec
							lFlag := .F.
							If AllTrim(cTipAdm) $ AllTrim(cUrgEmer)
								lFlag := .T.
							Endif
						Endif

						If lFlag .and. BY5->(MsSeek(xFilial("BY5")+cCodRda+cCodInt+cCodTab))

							If lBY5_VIGINI .And. lBY5_VIGFIN
								While !BY5->(Eof()) .and. BY5->BY5_CODIGO ==  cCodRda .And. BY5->BY5_CODINT == cCodInt .And. ALLTRIM(BY5->BY5_CODHON) == ALLTRIM(cCodTab)
									If  ( (Dtos(dDatAna) >= Dtos( BY5->BY5_VIGINI )) .Or. Empty( BY5->BY5_VIGINI )) .And.;
											( (Dtos(dDatAna) <= Dtos( BY5->BY5_VIGFIN )) .Or. Empty( BY5->BY5_VIGFIN ))
										cCodAti		:= BY5->BY5_CODATI
										nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)
									Endif
									BY5->(dbSkip())
								EndDo
							Else
								cCodAti		:= BY5->BY5_CODATI
								nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)
							EndIf

						ElseIf lFlag .and. BF8->(MsSeek(xFilial("BF8")+cCodInt+cCodTab)) .And.;
								!Empty(BF8->BF8_CODATI)
							cCodAti		:= BF8->BF8_CODATI
							nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)
						ElseIf lFlag .and. BAS->(MsSeek(xFilial("BAS")+cCodAti))
							nPerHE		:= PLCALCHE(cCodAti,dDatAna,cHorCir, cCodRda, cCodLoc)
						Else
							nPerHE		:= 0
						EndIf

						If ExistBLock("PLSHRESP")
							nPerHE		:= ExecBlock("PLSHRESP",.F.,.F.,{nPerHE,dDatAna,cHorCir,cCodTab,.f.,.f.,cCodPad,cCodPro,.f.})
						Endif

						//-------------------------------------------------
						//  Caso haja incidencia de H.E. registra a % no campo.
						//-------------------------------------------------
						If nPerHE > 0
							BD6->BD6_PERHES := nPerHE
						Endif

					EndIf

				Endif

				BD6->BD6_MODCOB := BA3->BA3_MODPAG
				If lBQC_ENTFIL
					BD6->BD6_TIPUSR := If(BG9->BG9_TIPO=="1",BA3->BA3_TIPOUS,IF(BQC->BQC_ENTFIL=="1","3",BA3->BA3_TIPOUS))
				Else
					BD6->BD6_TIPUSR := BA3->BA3_TIPOUS
				Endif

				BD6->BD6_INTERC := If(BA3->BA3_CODEMP==cGrpEmpInt,"1","0")
				BD6->BD6_TIPINT := If(BA3->BA3_CODEMP==cGrpEmpInt,BT5->BT5_TIPOIN,"0")
				BD6->BD6_OPEORI := cOpeOri
				BD6->BD6_CODPLA := cCodPla

				If BD6->BD6_STATUS <> '1' .And. !Empty(cCodBlo)//Nao Autorizado
					BD6->BD6_BLOPAG := '1'
					BD6->BD6_MOTBPG := cCodBlo
					BD6->BD6_DESBPG := cDesBlo
					BD6->BD6_BLOCPA := '1'
					BD6->BD6_MOTBPF := cCodBlo
					BD6->BD6_DESBPF := cDesBlo
				EndIf

				BD6->(MsUnLock())
			//-------------------------------------------------
			// Grava os BD7
			//-------------------------------------------------

				If nOpc == K_Incluir
                    // so entra aqui uma vez, para fins de otimizacao
					If  Type('oBrwBD7') == "O" .and. Len(aUniAti) == 0
						_aColsBD7 := oBrwBD7:RetAcols()
						_nPosSeq  := PLRETPOS("BD7_SEQUEN",oBrwBD7:aHeader,.F.)
						_nPosUni  := PLRETPOS("BD7_CODUNM",oBrwBD7:aHeader,.F.)
						_nPosLan  := PLRETPOS("BD7_NLANC" ,oBrwBD7:aHeader,.F.)
						If _nPosSeq > 0 .and. _nPosUni > 0 .and. _nPosLan > 0
							For nI:=1 to Len(_aColsBD7)
	                    		//se nao estah deletado
								If !_aColsBD7[nI][Len(_aColsBD7[nI])]
									aadd(aUniAti,{_aColsBD7[nI][_nPosSeq],_aColsBD7[nI][_nPosUni],_aColsBD7[nI][_nPosLan]})
								endif
							Next
						Endif
					Endif
					PLS720IBD7(nil,BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
						BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",;
						BD6->BD6_SEQUEN,BD6->BD6_ORIMOV,BCL->BCL_TIPGUI,BD6->BD6_DATPRO,NIL,NIL,aUniAti,NIL,NIL,NIL,cCodpla,aMatCom,aPartic,, lHonor)
				Else
					BD7->(DbSetOrder(1))
					If BD7->(MsSeek(xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")+BD6->BD6_SEQUEN)))
						aCompo := PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO)
						cDesEspBD7 := Posicione("BAQ",1,xFilial("BAQ")+BAX->BAX_CODINT+BD6->BD6_CODESP,"BAQ_DESCRI")

						While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
								xFilial("BD7")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")+BD6->BD6_SEQUEN)
							BD7->(RecLock("BD7",.F.))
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

							If lBD7_DTDIG1 .and. Empty(BD7->BD7_DTDIG1)
								BD7->BD7_DTDIG1 := dDataBase
							endif

                             //ATENCAO!! TEM QUE SER ASSIM POIS O CARA PODE IR LA NO BD7 E MUDAR A ESPECIALIDADE DO PRESTADOR
	                         //NAO POSSO SEMPRE LIMPAR O BD7 POIS O VALOR DA US PODE ESTAR RELACIONADO A ESPECIALIADE
	                         //E EVENTUALMENTE O USUARIO VAI ALTERAR A ESPECIALIDADE
							If Empty(BD7->BD7_CODESP)
								BD7->BD7_CODESP := BD6->BD6_CODESP
							Endif
							BD7->BD7_DESESP := cDesEspBD7
							BD7->BD7_DATPRO := BD6->BD6_DATPRO
							BD7->BD7_CC     := BD6->BD6_CC

							If lBD7_SEQIMP .And. lBD6_SEQIMP
								BD7->BD7_SEQIMP := BD6->BD6_SEQIMP
							Endif

							If lBD7_CLAINS .And. lBQC_CLAINS .And. FindFunction("PLSCLAINS")
								BD7->BD7_CLAINS := PLSCLAINS() //Considera o BD6 posicionado!!!
							Endif


							If lBD7_NOMUSR
								BD7->BD7_NOMUSR := BD6->BD6_NOMUSR
							Endif
							BD7->BD7_CODLOC := subs(BD7->BD7_LOCATE,1,3)
							BD7->BD7_LOCAL  := subs(BD7->BD7_LOCATE,4,3)

							If lDesBBD7
								BD7->BD7_BLOPAG := "0"
								BD7->BD7_MOTBLO := ""
								BD7->BD7_DESBLO := ""
							Endif

							// Se na composição a unidade de medida estiver configurado para calcular Hor. Especial...
							If (nPosUnd := Ascan(aCompo,{|x| AllTrim(x[1]) == AllTrim(BD7->BD7_CODUNM)})) > 0
								If aCompo[nPosUnd,10] == "1" .AND. aCompo[nPosUnd,18]
									BD7->BD7_PERHES := BD6->BD6_PERHES
								Else
									BD7->BD7_PERHES := 0
								EndIf

								If lBD7_PERPRO .and. Len(aCompo[nPosUnd]) >= 19
									BD7->BD7_PERPRO := aCompo[nPosUnd,19]
								Endif

							EndIf

							BD7->(MsUnLock())

							BD7->(DbSkip())
						Enddo
					Endif
				Endif
				BD6->(dbSkip())
			Enddo
		Endif

	Endif
//-------------------------------------------------
// Se foi alteracao e teve mudanca de usuario ajustar BDH
//-------------------------------------------------
	If lAltUsr

		BDH->(DbSetOrder(1))
		If BDH->(DbSeek(xFilial("BDH")+cMatrOrig+cAnoMesBDH+"1") )
			While ! BDH->(Eof()) .And. BDH->(BDH_FILIAL+BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT+BDH_STATUS) == ;
					xFilial("BDH")+cMatrOrig+cAnoMesBDH+"1"
				If FindFunction("PLSM180Del")
					PLSM180Del() //limpa seqpf a partir de um bdh
					BDH->(RecLock("BDH",.F.))
					BDH->(DbDelete())
					BDH->(MsUnLock())
				Else
					Conout("SIGAPLS - "+STR0109+" !!! "+STR0015) //"Atualizar pat com fonte PLSM180." //"ATENCAO"
				Endif
				BDH->(DbSkip())
			Enddo
		Else
			LimSEQPFGU(cAlias)
		Endif

		BDH->(DbSetOrder(1))
		If BDH->(DbSeek(xFilial("BDH")+cMatrNova+cAnoMesBDH+"1"))
			While ! BDH->(Eof()) .And. BDH->(BDH_FILIAL+BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT+BDH_STATUS) == ;
					xFilial("BDH")+cMatrNova+cAnoMesBDH+"1"
				If FindFunction("PLSM180Del")
					PLSM180Del() //limpa seqpf a partir de um bdh
					BDH->(RecLock("BDH",.F.))
					BDH->(DbDelete())
					BDH->(MsUnLock())
				Else
					Conout("SIGAPLS - "+STR0109+" !!! "+STR0015) //"Atualizar pat com fonte PLSM180." //"ATENCAO"
				Endif
				BDH->(DbSkip())
			Enddo
		Else
			LimSEQPFGU(cAlias)
		Endif
	Endif

//-------------------------------------------------
// Fim da Rotina...
//-------------------------------------------------
Return Nil

/*/{Protheus.doc} PLSA720EVE
Calcula o valor do evento

@type function
@author tuliocesar
@since 13.06.00
@version 1.0
/*/
Function PLSA720EVE(cTipoGuia,cGuiRel,lHelp,cAnoPag,cMesPag,cAlias,cChaveGui,aDadUsr,cLocalExec,aDadRda,; //10
		lValorCobr,lValorPagto,lBD6Pos,lMsgProc,lProcRev,nDifUs,nVlrDifUs,aRetCom,lRotAudit,;//9 (19)
		aComEve,aMatCom,aPartic,cChaveLib,lAuditoria,lMudarFase,lRecGlo,lAnaGloCP,aAuxCBHPM) //9 (28)
	LOCAL aValor     := {}
	LOCAL aRetAux
	LOCAL cCodPad    := ""
	LOCAL cCodPro    := ""
	LOCAL cCodPla		:=""
	LOCAL cVerPla		:=""
	LOCAL cCodInt
	LOCAL cCodRDA
	LOCAL cEspec
	LOCAL cSubEsp
	LOCAL cCodLoc
	LOCAL cCodFil
	LOCAL nQtd
	LOCAL aAux       := {}
	LOCAL dDatPro
	LOCAL cHorPro
	LOCAL aMedicam
	LOCAL aMaterial
	LOCAL aTaxas
	LOCAL nQtdDia
	LOCAL cCodDia
	LOCAL nInd
	LOCAL nCont
	LOCAL nVlrTot    := 0
	LOCAL nVlrBPF    := 0
	LOCAL nVlrPF     := 0
	LOCAL nPerTAD    := 0
	LOCAL nVlrTAD    := 0
	LOCAL nVlrTPF    := 0
	LOCAL nPerCop    := 0
	LOCAL cAliasEn   := ""
	LOCAL cPgNoAto   := ""
	LOCAL cPadInt    := ""
	LOCAL cPadCon    := ""
	LOCAL cRegInt	 := ""
	LOCAL cRegAte    := ""
	LOCAL _nVlrBPF   := 0
	LOCAL _nVlrPF    := 0
	LOCAL _nVlrTAD   := 0
	LOCAL _nVlrTPF   := 0
	LOCAL cPacote
	LOCAL lRet       := .T.
	LOCAL lCompra    := .F.
	LOCAL aCri       := {}
	LOCAL nVlrPac
	LOCAL cMatricUsr := &(cAlias+"->("+cAlias+"_OPEUSR+"+cAlias+"_CODEMP+"+cAlias+"_MATRIC+"+cAlias+"_TIPREG)")
	LOCAL cMatricComp:= &(cAlias+"->("+cAlias+"_OPEUSR+"+cAlias+"_CODEMP+"+cAlias+"_MATRIC+"+cAlias+"_TIPREG"+cAlias+"_DIGITO)")
	LOCAL aRetFun    := {.T.,{}}
	LOCAL nOrdBCL    := BCL->(IndexOrd())
	LOCAL nRecBCL    := BCL->(Recno())
	LOCAL nTotGuia   := 0
	LOCAL cGrpInt    := ""
	LOCAL aQtdPer    := {}
	LOCAL cCodTab
	LOCAL cAliasTab
	LOCAL nPercHEsp  := 0
	LOCAL nPrCbHEsp  := 0
	LOCAL aRdas      := {}
	LOCAL nRegBAU    := BAU->(Recno())
	LOCAL nOrdBAU    := BAU->(IndexOrd())
	LOCAL bRest      := { || BAU->(DbSetOrder(nOrdBAU)), BAU->(DbGoTo(nRegBAU)) }
	LOCAL aCompoPF
	LOCAL cTipPreFor
	LOCAL aValAcu    := {}
	LOCAL aCobAcu    := {}
	LOCAL aValAcu2   := {}
	LOCAL aBDXSeAnGl := {.T.,{}}
	LOCAL cAutNiv	 := ""
	LOCAL cChvNiv	 := ""
	LOCAL cGuiaOpe	 := ""
	LOCAL cGuiaEmp	 := ""
	LOCAL aCobertPro := {}
	LOCAL dDatCir
	LOCAL cHorCir
	LOCAL nVlrPagLiq := 0
	LOCAL cOpeRDA    := &(cAlias+"->"+cAlias+"_OPERDA")
	LOCAL cFilBD6    := xFilial("BD6")
	LOCAL cFilBCL    := xFilial("BCL")
	LOCAL cFilBR8    := xFilial("BR8")
	LOCAL cFilBAU    := xFilial("BAU")
	LOCAL cFilBC1    := xFilial("BC1")
	LOCAL lPos3      := BR8->(FieldPos("BR8_QTDPER"))>0
	LOCAL lPos4      := BD6->(FieldPos("BD6_CHVNIV"))>0
	LOCAL lPos5      := BD7->(FieldPos("BD7_VLRTPF"))>0
	LOCAL aVlBloq    := {}
	LOCAL nPrTxPag   := 0
	LOCAL nVlrTxPg	 := 0
	LOCAL nLimFra    := 0
	LOCAL nSlvBase   := 0
	LOCAL nSlvPerc   := 0
	LOCAL nSlvTx     := 0
	LOCAL nSlvTotal  := 0
	LOCAL nPerda     := 0
	LOCAL cFranquia  := ""
	LOCAL aUnidsBlo  := {}
	LOCAL aUnidsRPB  := {}
	LOCAL nValCop    := 0
	LOCAL lGerarLog  := PLSLGPLS()
	LOCAL cArqLog    := __PLSFLOGX
	LOCAL nHorIni    := 0
	LOCAL nVlrAprCob := 0
	LOCAL aUndBloCob := {}
	LOCAL nVlrTBlo   := 0
	LOCAL lDoppler   := .F.
	LOCAL nRegBD6Pos := 0
	LOCAL lCirurgico := .F.
	LOCAL nPerVia   := 100
	LOCAL aPacote	:= {0,0,{},""}
	LOCAL aUnNotCob := {0,{}}
	LOCAL aSlvBloCob:= {}
	LOCAL nOldPF     := 0
	LOCAL nOldBPF    := 0
	LOCAL nOldTAD    := 0
	LOCAL nOldTPF    := 0
	LOCAL nQtdPto	  := 0
	LOCAL cRegPag 	 := ""
	LOCAL cRegCob    := ""
	LOCAL aArea
	LOCAL nQtdApr
	Local lDesblBD7
	Local lTemNFE
	Local lTemCobr
	LOCAL lCopPag	   := .F.
	Local nJ 		   := 1
	Local nTotBD7    := 0
	Local nRecBD7    := 0
	Local nSlvCob    := 0
	Local nRecBD6    := 0
	Local lNaoCobra  := .T.
	Local cTbCompara := GetNewPar("MV_PLTBCPA","")
	Local cUnCompara := GetNewPar("MV_PLUNCPA","")
	Local lBloqUnd   := .F.
	Local nPosUnd	 := 0
	Local lCalcTX    := .T.
	Local cFinAte	 := ""
	Local aRdaAux   :={}
	Local nTbPg      := 0
	Local nRecBD5 := 0
	Local nRecBE4 := 0
	Local nRecBAU	:= 0
	Local nOrdBD5 := 0
	Local nOrdBE4 := 0
	Local nOrdBD7 := 0
	Local nOrdBD6 := 0
	Local cGuiInt := ''
	Local cTipAdm := ''
	LOCAL lBD5_PADINT := BD5->(Fieldpos("BD5_PADINT")) > 0
	LOCAL lBD5_PADCON := BD5->(Fieldpos("BD5_PADCON")) > 0
	LOCAL lBD6_QTDAPR := BD6->(FieldPos("BD6_QTDAPR")) > 0
	LOCAL lBD6_REGPAG := BD6->(FieldPos("BD6_REGPAG")) > 0
	LOCAL lBD6_REGCOB := BD6->(FieldPos("BD6_REGCOB")) > 0
	LOCAL lBD6_NFE    := BD6->(FieldPos("BD6_NFE")) > 0
	LOCAL lBD6_ENVCON := BD6->(FieldPos("BD6_ENVCON")) > 0
	LOCAL lBD6_VLRACB := BD6->(FieldPos("BD6_VLRACB")) == 0
	LOCAL lBD6_DENREG := BD6->(FieldPos("BD6_DENREG")) > 0
	LOCAL lBD6_FADENT := BD6->(FieldPos("BD6_FADENT")) > 0
	LOCAL lBD6_CNTCOP := BD6->(FieldPos("BD6_CNTCOP")) > 0
	LOCAL lBD6_MAJORA := BD6->(FieldPos("BD6_MAJORA")) > 0
	LOCAL lBD6_CDTBRC := BD6->(FieldPos("BD6_CDTBRC")) > 0
	LOCAL lBD6_CONSFR := BD6->(FieldPos("BD6_CONSFR")) > 0
	LOCAL lBD6_F_VLPF := BD6->(FieldPos("BD6_F_VLPF")) > 0
	LOCAL lBD6_PAGRDA := BD6->(FieldPos("BD6_PAGRDA")) > 0
	LOCAL lBD6_VRPRDA := BD6->(FieldPos("BD6_VRPRDA")) > 0
	LOCAL lBD7_PERVIA := BD7->(FieldPos("BD7_PERVIA")) > 0
	LOCAL lBD7_NFE    := BD7->(FieldPos("BD7_NFE")) > 0
	LOCAL lBD7_CONSFT := BD7->(FieldPos("BD7_CONSFT")) > 0
	LOCAL lBD7_CODLOC := BD7->(FieldPos("BD7_CODLOC")) > 0
	LOCAL lBD7_CODESP := BD7->(FieldPos("BD7_CODESP")) > 0
	LOCAL lBD3_CONSVA := BD3->(FieldPos("BD3_CONSVA")) > 0
	LOCAL lBR8_ALTCUS := BR8->(FieldPos("BR8_ALTCUS")) > 0
	LOCAL lBI3_CPFM   := BI3->(FieldPos("BI3_CPFM")) > 0
	LOCAL lBT6_CPFM   := BT6->(FieldPos("BT6_CPFM")) > 0
	LOCAL lBC1_DATBLO := BC1->(FieldPos("BC1_DATBLO")) > 0
	LOCAL lBRJ_TPCOB  := BRJ->(FieldPos("BRJ_TPCOB")) > 0
	LOCAL lBQC_TABCOP := BQC->(FieldPos("BQC_TABCOP")) > 0
	LOCAL lBI3_TABCOP := BI3->(FieldPos("BI3_TABCOP")) > 0
	Local aAreaBQC	:= BGJ->(GetArea())
	Local aAreaBA3	:= BA3->(GetArea())
	Local aAreaBI3	:= BGJ->(GetArea())
	Local aSadt  	:= {}
	Local cCodOpe	:= ""
	Local cCodLdp	:= ""
	Local cCodPeg	:= ""
	Local cNumero	:= ""
	Local cMatric	:= ""
	Local cCodEmp	:= ""
	Local cTipReg	:= ""
	Local cChvBA3	:= ""
	Local cChvBQC	:= ""
	Local cHorPro6C := ""
	Local lCopyVCob := .F.
	Local lNovaCoP  := .F.
	local lReembolso := .f.
	Local aUndBd7 := {}
	Local nValCopF	:= 0
	Local nX		:= 0
	Local aDadBD6	:= {}
	Local cSequen	:= If(Len(Alltrim(cChaveGui))=25,"",BD6->BD6_SEQUEN)      // tratamento para que a analise de glosa seja mais rapida para os itens de mais 1500 procedimentos numa guia
	Local nDif		:= 0
	Local nSoma	:= 0
	Local nValRed := 0
	Local nValTot := 0
	Local nValDec := 0
	Local nValFin := 0
	Local lCrit063:= .T.
	Local lAchouCmp := .F.
	Local nRecBD7   := 0
	Local lBR8QtdPer  := BR8->(FieldPos("BR8_QTDPER")) > 0
	Local lGet			:=.F.
	Local lHabThasMap	:=  GetNewPar("MV_PLTHMP",.F.) //Habilita a criação de array utilizando o objeto HashMap na importação de arquivos TISS e na mudança de fase, assim otimizando tempo de execução.
	Local cAli063		:= ""
	Local nZZ			:= 0
	Local aAreaBR8   	:= {}
	Local cNumeroGuia := "" 
	Local cChaveAux	:= ""
	Local lAnyGlosa	:= IsInCallStack('PLSA500RCB') .Or. IsInCallStack('PLSA500GML') .OR. IsInCallStack('PLSA500ACT') //Para controlar de não entrar na regra 5 da CBHPM sem necessidade
	
	Private lGlosa := IsInCallStack('PLSA500RCB') .Or. IsInCallStack('PLSA500GML')
	Private nVlrPag := 0

	DEFAULT lHelp       := .T.
	DEFAULT lValorCobr  := .T.
	DEFAULT lValorPagto := .T.
	DEFAULT lBD6Pos     := .F.
	DEFAULT lMsgProc    := .F.
	DEFAULT lProcRev    := .F.
	DEFAULT nDifUs 		:= 1
	DEFAULT nVlrDifUs	:= 0
	DEFAULT aRetCom		:= {}
	DEFAULT lRotAudit   := .F.
	DEFAULT aComEve		:= {}
	DEFAULT aMatCom     := {}
	DEFAULT aPartic		:= {}
	DEFAULT cChaveLib	:= ""
	DEFAULT lAuditoria	:= .F.
	DEFAULT lMudarFase  := .F.
	DEFAULT lRecGlo		:= .F.
	Default aAuxCBHPM		:= {}

	aVolBD7 := {}

	If lGerarLOG
		nHorIni := Seconds()
	Endif

	If lBD6Pos
		nRegBD6Pos := BD6->(Recno()) //Salva o recno do BD6 para o caso de ter que revalorizar somente o posicionado...
	Else
		If BD6->(IndexOrd()) <> 1
			BD6->(DbSetOrder(1))
		EndIf
		BD6->(MsSeek(cFilBD6+cChaveGui))
		nRegBD6Pos := BD6->(Recno())
	Endif

//Verifica se o campo de bloqueio da participacao financeira do evento esta configurado como SIM, caso esteja o valor nao sera somado no resumo financeiro do cabecalho da guia.
	lCopyVCob := Iif(Type("BD6->BD6_BLOCPA") <> "U",Iif(BD6->BD6_BLOCPA == "1",.F.,.T.),.F.)

	If lValorCobr .And. lValorPagto .And. &(cAlias)->(FieldPos(cAlias+"_ERRO")) > 0 .And. &(cAlias+"->"+cAlias+"_ERRO") == "1"
		PLS720ZCB("3",cChaveGui,cAlias)
	Endif

	If BCL->BCL_TIPGUI <> BD6->BD6_TIPGUI
		BCL->(DbSetOrder(1))
		BCL->(MsSeek(cFilBCL+BD6->(BD6_CODOPE+BD6_TIPGUI)))
	EndIf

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

	If &(cAlias)->(FieldPos(cAlias+"_TIPPAC")) > 0
		cFinAte := &(cAlias+"->"+cAlias+"_TIPPAC")
	Else
		cFinAte := GetNewPar("MV_PLSTPAA","1")
	Endif

	cGrpInt := ""
	If &(cAlias)->(FieldPos(cAlias+"_GRPINT")) > 0 .And. &(cAlias)->(FieldPos(cAlias+"_TIPINT")) > 0
		cGrpInt := &(cAlias+"->"+cAlias+"_GRPINT")+&(cAlias+"->"+cAlias+"_TIPINT")
	Endif

	cTipAdm := ""
	If &(cAlias)->(FieldPos(cAlias+"_TIPADM")) > 0
		cTipAdm := &(cAlias+"->"+cAlias+"_TIPADM")
	Endif

	if cTipoGuia==G_REEMBOLSO
		lReembolso := .t.
	endIf

//quando for guia de honorario individual eu tenho que pegar o tipo de admissao na guia de solicitacao
//pois no layout de guia de honoraroi nao existe a TAG CARATERDESOLICITACAO, logo nao consigo saber o tipo
//de admissao. Essa informacao eh importante no calculo do horario especial
	If cTipoGuia == G_HONORARIO .and. &(cAlias+"->(FieldPos('"+cAlias+"_GUIINT'))") > 0 .and. !Empty(&(cAlias+"->"+cAlias+"_GUIINT"))
		If BE4->(FieldPos("BE4_TIPADM")) > 0
			nRecBD5 := &(cAlias+"->(Recno())")
			nOrdBD5 := &(cAlias+"->(IndexOrd())")
			cGuiSol := &(cAlias+"->"+cAlias+"_GUIINT")
			BE4->(DbSetOrder(1))
			If BE4->(MsSeek(xFilial('BE4')+cGuiSol))
				cTipAdm := BE4->BE4_TIPADM
			Endif
			&(cAlias+"->(DbGoto("+alltrim(str(nRecBD5))+"))")
			&(cAlias+"->(DbSetOrder("+alltrim(str(nOrdBD5))+"))")
		Endif
	Endif

	If &(cAlias)->(FieldPos(cAlias+"_TIPPRE")) > 0
		cTipPreFor := &(cAlias+"->"+cAlias+"_TIPPRE")
	Else
		cTipPreFor := ""
	Endif

	If Empty(cTipPreFor)
		BAU->(DbSetOrder(1))
		BAU->(MsSeek(xFilial("BAU")+cCodRDA))
		cTipPreFor := BAU->BAU_TIPPRE
		Eval(bRest)
	Endif

	If lGerarLog
		PlsLogFil(Space(03)+"-> "+STR0016+" 1    -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Valorizacao prep. ambiente parte" //"Segundo(s)"
		nHorIni := Seconds()
	Endif

	If &(cAlias+"->(FieldPos('"+cAlias+"_REGATE'))") > 0 .and. &(cAlias+"->(FieldPos('"+cAlias+"_GUIINT'))") > 0 .and. &(cAlias+"->(FieldPos('"+cAlias+"_REGFOR'))") > 0

		_uVar := PLSUSRINTE(cMatricUsr,dDatPro,cHorPro,.T.,.F.,cAlias)

		aArea      := GetArea()
		DbSelectArea(cAlias)
		RecLock(cAlias,.F.)

		If ValType(_uVar) == "A"
			If Len(_uVar) > 0
				&(cAlias+"->"+cAlias+"_REGATE") := iif(_uVar[1],"1","2")
				If &(cAlias+"->"+cAlias+"_REGATE") == "1"
					If Empty(&(cAlias+"->"+cAlias+"_GUIINT")) .OR. &(cAlias+"->"+cAlias+"_TIPGUI") <> G_HONORARIO
						&(cAlias+"->"+cAlias+"_GUIINT") := _uVar[2]+_uVar[3]+_uVar[4]+_uVar[5]
					Endif
				Endif
			Else
				&(cAlias+"->"+cAlias+"_REGATE") := "2"
			Endif
		Else
			&(cAlias+"->"+cAlias+"_REGATE") := iif(_uVar,"1","2")
			If &(cAlias+"->"+cAlias+"_REGATE") == "1"
				If Empty(&(cAlias+"->"+cAlias+"_GUIINT"))
					&(cAlias+"->"+cAlias+"_GUIINT") := "N/A"
				Endif
			Endif
		Endif

		If  &(cAlias+"->"+cAlias+"_TIPGUI") == G_CONSULTA // não podemos gravar guias de consulta em uma internação mesmo que esteja internado
			&(cAlias+"->"+cAlias+"_GUIINT") := ''
		Endif
		MsUnlock()
		RestArea(aArea)
	Endif

	If cTipoGuia $  "01,02,06,10" //Inserido Tipo 10 para Guias de Recurso de Glosa
		cRegAte := IF(PLSUSRINTE(cMatricUsr,dDatPro,cHorPro,.F.,.T.,cAlias),"1","2")
	Else
		cRegAte := "1" //Guia de GIH estou em regime de internacao
	Endif
//1-Internacao
//2-Ambulatorial

	If lGerarLog
		PlsLogFil(Space(03)+"-> "+STR0016+" 2    -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Valorizacao prep. ambiente parte"###"Segundo(s)"
		nHorIni := Seconds()
	Endif

	If Len(aDadUsr) == 0 //tem casos, como na mud de fase por lote, que o aDadUsr ainda nao esta carregado
		aRetAux := PLSDADUSR(cMatricComp,"1",.F.,dDatPro,BD6->BD6_CODPAD,BD6->BD6_CODPRO)

		If ! aRetAux[1]
			Return({.F.,aRetAux[2]})
		Else
			aDadUsr := PLSGETUSR()
		Endif
		If Len(aDadUsr) > 12
			cVerPla := aDadUsr[12]
		Endif
		If lGerarLog
			PlsLogFil(Space(03)+"-> "+STR0016+" 3    -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Valorizacao prep. ambiente parte"###"Segundo(s)"
			nHorIni := Seconds()
		Endif
	Endif

	If BD6->(IndexOrd()) <> 1
		BD6->(DbSetOrder(1))
	EndIf
	If If(!lBD6Pos,BD6->(MsSeek(cFilBD6+cChaveGui)),.T.)

		If lBD6Pos
			BD6->(DbGoTo(nRegBD6Pos))
		Endif
    //// ESSE ITEM (Iif(!Empty(cSequen),BD6_SEQUEN,'')) FOI ADICIONADO PARA MELHORAR A PERFORMANCE NOS CASOS DE ANALISE GLOSA ONDE TEM MAIS DE 1500 PROCEDIMENTOS NUMA GUIA
		While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+Iif(!Empty(cSequen),BD6_SEQUEN,'')) == cFilBD6+cChaveGui
			
			If lMsgProc
				IncProc('Calculando pagamento e coparticipação.'+CHR(10)+CHR(13)+' Protocolo '+BD6->BD6_CODPEG+' Guia '+BD6->BD6_NUMERO+' evento '+BD6->BD6_SEQUEN)
			endIf
			
			aComEve  := PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO,BD6->BD6_TIPGUI,nil,nil,BD6->BD6_CODRDA,BD6->BD6_CODESP,BD6->BD6_SUBESP,BD6->BD6_CODLOC,'1')

			//O proprio COMEVE já devolve o cCodTab em função que dentro dele já é executado o PLSRETTAB. Atualiza BD6_CODTAB se estiver em branco
			//caso ele já devolva.. isso reduz uma nova execução do PLSRETTAB futura...
			If Len(aComEve) >= 1 .And. Empty(BD6->BD6_CODTAB)
			   cCodTab  := aComEve[1,15] //em todos os retornos do aComEve cCodTab retorna...
			   cAliasTab:= If(Len(aComEve[1])>=22,aComEve[1,22],"")
			Else
			   cCodTab  := BD6->BD6_CODTAB
			   cAliasTab:= BD6->BD6_ALIATB
			Endif   
			
			aComTmp := aClone(aComEve)
			BR8->(MsSeek(cFilBR8+BD6->BD6_CODPAD+BD6->BD6_CODPRO))

			If GetNewPar("MV_PLPGPAN",.F.) .And. !lMVPLPGPAN

				cQry := "SELECT BD7_CODUNM FROM " + RetSqlName("BD7") + " WHERE BD7_FILIAL = '" + xFilial("BD7") + "' "
				cQry += "AND BD7_CODOPE = '" + Subs(cChaveGui,1,4) + "'"
				cQry += "AND BD7_CODLDP = '" + Subs(cChaveGui,5,4) + "'"
				cQry += "AND BD7_CODPEG = '" + Subs(cChaveGui,9,8) + "'"
				cQry += "AND BD7_NUMERO = '" + Subs(cChaveGui,17,8) + "'"
				cQry += "AND BD7_ORIMOV = '" + Subs(cChaveGui,25,1) + "'"
				cQry += "AND D_E_L_E_T_ = ' '"
				dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQry),"TRBY7",.F.,.T.)

				lUnm := .F.
				While !TRBY7->(Eof())
					If aScan(aComEve,{|x| x[1] == GetNewPar("MV_PLUNMAN","PAP")}) > 0
						lUnm := .T.
					EndIf
					TRBY7->(dbSkip())
				EndDo
				TRBY7->(dbCloseArea())

				If !lUnm
					aUnmAUA := PLSUNMAUA(BD6->BD6_CODOPE,cCodTab,GetNewPar("MV_PLUNMAN","PAP"),GetNewPar("MV_PLSQPOR","3"),BD6->BD6_DATPRO,Len(aComEve[1]))
					If Len(aUnmAUA) > 0
						aAdd(aComEve,aUnmAUA)
					EndIf
				EndIf
				lMVPLPGPAN := .T.

			EndIf

		//-------------------------------------------------
		//Tratamento para os casos em que há dois ou mais procedimentos
		//cirurgicos na mesma Guia Devemos pegar o procedimento de maior
		//valor e verificar a quanti	dade de AUX  e aplicar aos outros procedimentos
		//que tenham menos AUX, para atender as normas da CBHPM.(CAPESSESP)
		//-------------------------------------------------
			If GetNewPar("MV_PLCAAUX","1") == "3" .And. !BD6->(Eof()) .and. BR8->BR8_TIPEVE == "2" .AND. !(lAnyGlosa) // item (BR8->BR8_TIPEVE == "2")adicionado para que que ele vao vá ao while de bd6 e perca performane. lGlosa adicionado pq não deve ser chamado na análise de glosa e afins (guia já teve a fase alterada antes e já verificou/gerou os BD7 devidos

				aCompTmp2 := {}
				aCompTmp2 := PLSDISTAUX(BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV),nil,aDadUsr,aAuxCBHPM)

				If Len(aCompTmp2) > 0
					PLEQUAAUX(aCompTmp2[1],aCompTmp2[2],aCompTmp2[3],aComEve,cCodPad,cCodPro)
				EndIf

			Endif

			aCobertPro := {}
			If lBD6Pos .And. BD6->(Recno()) <> nRegBD6Pos
				BD6->(DbSkip())
				Loop
			Else
				nOldPF     := BD6->BD6_VLRPF
				nOldBPF    := BD6->BD6_VLRBPF
				nOldTAD    := BD6->BD6_VLRTAD
				nOldTPF    := BD6->BD6_VLRTPF
			Endif

			nQtdApr		:= IF(lBD6_QTDAPR,BD6->BD6_QTDAPR,0)
			cCodPad		:= BD6->BD6_CODPAD
			cCodPro		:= BD6->BD6_CODPRO
			nQtd		:= Iif(BD6->BD6_QTDPRO>0,BD6->BD6_QTDPRO,1)
			aRdas		:= {}
			nValCop		:= 0
			nVlrPagLiq	:= 0
		//-------------------------------------------------
		// Criada essa variavel pois Vale dos Sinos solicitou o horario do evento
		// com 6 caracteres para o PE PLSRETCP e a funcao que trabalha com esse
		// PE nao tem tratativa de Alias, somente variaveis
		//-------------------------------------------------
			cHorPro6C   := BD6->BD6_HORPRO
		//em alguns clientes o horpro tem mais de 4 posicoes... mas todos os cadastro de horario especial so tem 4 ou seja eu forco ele ter 4...
			cHorPro		:= substr(strtran(BD6->BD6_HORPRO,':',''),1,4)

			aQtdPer		:= {}
			lCirurgico	:= .F.
			nPerVia		:= 100

		//se for doppler excluir bd7, recriar para recalcular novamente...
			lDoppler := ProcDop(BD6->BD6_CODPAD,BD6->BD6_CODPRO,cCodTab)

			If lDoppler .And. ( ! lValorPagto .Or. ! lValorCobr )
				BD6->(DbSkip())
				Loop
			Endif

			If lDoppler

				If BD7->(IndexOrd()) <> 1
					BD7->(DbSetOrder(1))
				EndIf

				If BD7->(MsSeek(cFilBD6+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))

					While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == cFilBD6+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

						BD7->(RecLock("BD7",.F.))
						BD7->(DbDelete())
						BD7->(MsUnLock())
						BD7->(DbSkip())

					Enddo

				Endif

				PLS720IBD7(&(cAlias+"->"+cAlias+"_PACOTE"),BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,cCodTab,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
					BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",BD6->BD6_SEQUEN,;
					BD6->BD6_ORIMOV,BCL->BCL_TIPGUI,BD6->BD6_DATPRO,,,,,,,,aMatCom,aPartic)

			Endif

			If BD6->BD6_PROCCI == "1"
				lCirurgico	:= .T.
				If lBD7_PERVIA .and. lBD3_CONSVA
					nPerVia	:= BD6->BD6_PERVIA
				EndIf
			Endif

			IF lBD6_REGPAG
				cRegPag := BD6->BD6_REGPAG
			Endif

			IF lBD6_REGCOB
				cRegCob := BD6->BD6_REGCOB
			Endif

			If cTipoGuia $ "03,05" //internacao
				cPadInt := BE4->BE4_PADINT
				cPadCon := BE4->BE4_PADCON
				cRegInt := BE4->BE4_REGINT
				cRegAte := "1" //regime internacao
				dDatCir := BD6->BD6_DATPRO
				cHorCir := substr(strtran(BD6->BD6_HORPRO,':',""),1,4)
			Else
				dDatCir := BD6->BD6_DATPRO
				cHorCir := substr(strtran(BD6->BD6_HORPRO,':',""),1,4)
				If cRegAte == '1' //eu so trato tipo de acomodacao quando o cara ta internado
					If lBD5_PADINT
						cPadInt := BD5->BD5_PADINT
					Endif
					If lBD5_PADCON
						cPadCon := BD5->BD5_PADCON
					Endif
				Endif
			Endif

			If lGerarLog
				PlsLogFil(Space(03)+"-> "+STR0018+" ["+BD6->BD6_SEQUEN+"-"+Subs(BD6->BD6_CODPRO,1,8)+"] "+STR0019+" 1 Primeiro evento é da unidade "+BD7->BD7_CODUNM+"-> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017+"["+cFilBD6+cChaveGui+"]",cArqLog) //"Valorizando evento"###"Parte"###"Segundo(s)"
				nHorIni := Seconds()
			Endif

		//monta BD6_QTDX (1,2,3,4,5,6) se necessario
			aQtdPer := PlMonQtPer(BD6->BD6_SEQUEN,BD6->BD6_CODPAD,BD6->BD6_CODPRO,If(BD6->BD6_QTDAPR>0 .and. BD6->BD6_QTDAPR<BD6->BD6_QTDPRO,BD6->BD6_QTDAPR,BD6->BD6_QTDPRO),.F.,cFilBD6+cChaveGui,BD6->BD6_DATPRO,nil,nil,nil,nil,BD6->BD6_CODRDA,BD6->BD6_CODLOC)

			If lGerarLog
				PlsLogFil(Space(03)+"-> "+STR0018+" ["+BD6->BD6_SEQUEN+"-"+Subs(BD6->BD6_CODPRO,1,8)+"] "+STR0019+" 2 -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Valorizando evento"###"Parte"###"Segundo(s)"
				nHorIni := Seconds()
			Endif

		//-------------------------------------------------
		// BOPS 98669 - Inicio
		// O objetivo desta alteracao eh permitir que o valor pago pela opera-
		// dora pelo material/procedimento de alto custo (existe uma NF de En-
		// trada) nao seja pago a Rede de Atendimento e seja devidamente co-
		// brado do cliente (se for o caso).
		//-------------------------------------------------
			lDesblBD7  := .F.
			If cTipoGuia $ "03|05" .And. ; // Guia de Internacao
				lBR8_ALTCUS .And. ; // Novo Campo da Tabela BR8
				PLSPOSGLO(PLSINTPAD(),__aCdCri109[1],__aCdCri109[2],cLocalExec,"1") .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri109[1]} ) .And. ; // Critica "066" Ativa
				PLSPOSGLO(PLSINTPAD(),__aCdCri110[1],__aCdCri110[2],cLocalExec,"1") .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri110[1]} ) .And. ; // Critica "067" Ativa
				PLSPOSGLO(PLSINTPAD(),__aCdCri111[1],__aCdCri111[2],cLocalExec,"1") .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri111[1]} )         // Critica "068" Ativa

				If (lValorCobr .And. lValorPagto) .And. (BR8->BR8_ALTCUS == "1") // Mudanca de Fase e eh Material/Procedimento de Alto Custo

				//-------------------------------------------------
				// Se eh PRE-PAGAMENTO com CO-PARTICIPACAO ou se nao eh PRE-PAGAMENTO, de-
				// ve cobrar o material/procedimento de alto custo.
				//-------------------------------------------------
					lTemCobr := (AllTrim(BA3->BA3_MODPAG) <> "1") .Or. ; // Nao eh Pre-Pagamento ou
					(AllTrim(BA3->BA3_MODPAG) == "1" .And. ; // Pre-Pagamento e
					((BA3->BA3_TIPOUS == "1" .And. lBI3_CPFM .And. BI3->BI3_CPFM == "1") .Or. ; // Co-participacao PF ou
					(BA3->BA3_TIPOUS == "2" .And. lBT6_CPFM .And. BT6->BT6_CPFM == "1"))) // Co-participacao PJ

				//------------------------------------------------
				// Pesquisa tabela de relacionamento entre NF Entrada x Guias Internacao
				//------------------------------------------------
					B19->(dbSetOrder(2))
					lTemNFE := B19->(MsSeek(xFilial("B19")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
				//------------------------------------------------
				// Se encontrou o relacionamento, busca a NF Entrada para obter o valor a cobrar/pagar
				//------------------------------------------------
					If lTemNFE
						SD1->(dbSetOrder(1)) // D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
						lTemNFE := SD1->(MsSeek(xFilial("SD1")+B19->(B19_DOC+B19_SERIE+B19_FORNEC+B19_LOJA+B19_COD+B19_ITEM)))
					EndIf
				//-------------------------------------------------
				// Se encontrou NF de Entrada:
				// O valor a pagar/cobrar sera o valor da NF de Entrada e deve bloquear o
				// pagamento deste material/procedimento de alto custo.
				//-------------------------------------------------
					If lTemNFE
					//-------------------------------------------------
					// Se nao ha valor a pagar apresentado ou se deve cobrar do cliente (pre-
					// pagamento com co-participacao ou outras formas de cobranca) e nao ha
					// valor a cobrar apresentado, atualiza valor a pagar/cobrar apresentado
					// com o valor encontrado na nota fiscal de entrada e envia a guia para
					// conferencia para que o cliente confira/altere o valor a pagar/cobrar
					// do material/procedimento de alto custo.
					//-------------------------------------------------
						If (BD6->BD6_VLRAPR == 0) .Or. (lTemCobr .And. BD6->BD6_VLRACB == 0)

							PLSPOSGLO(PLSINTPAD(),__aCdCri109[1],__aCdCri109[2],cLocalExec,"1")
							nQtdPro := 1 / SD1->D1_QUANT			// para nao calcular `n` vezes na valorizacao da guia

							BD6->(RecLock("BD6", .F.))
							BD6->BD6_VLRAPR := IIf(GetNewPar('MV_PLAPCUS','0')=='0', SD1->D1_TOTAL*nQtdPro, SD1->D1_CUSTO*nQtdPro)
							If lTemCobr
								BD6->BD6_VLRACB := BD6->BD6_VLRAPR
							EndIf
							BD6->BD6_BLOPAG := "1"
							BD6->BD6_ENVCON := "1"
							BD6->BD6_MOTBPG := __aCdCri109[1]
							BD6->BD6_DESBPG := PLSBCTDESC()
							If lBD6_NFE
								BD6->BD6_NFE := SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM)
							Endif
							BD6->(MsUnlock())
						//-------------------------------------------------
						// Se ha valor a cobrar apresentado, ou valor a pagar apresentado, signi-
						// fica que a guia ja esteve em conferencia (em funcao do "IF" acima) e o
						// sistema esta mudando novamente a fase da guia. Neste caso bloqueia pa-
						// gamento do material/procedimento de alto custo e nao envia novamente
						// para a conferencia.
						//-------------------------------------------------
						Else
							PLSPOSGLO(PLSINTPAD(),__aCdCri111[1],__aCdCri111[2],cLocalExec,"1")
							BD6->(RecLock("BD6", .F.))
							BD6->BD6_BLOPAG := "1"
							BD6->BD6_ENVCON := "0"
							BD6->BD6_MOTBPG := __aCdCri111[1]
							BD6->BD6_DESBPG := PLSBCTDESC()
							BD6->(MsUnlock())
						EndIf
					//-------------------------------------------------
					// Se nao encontrou NF Entrada:
					// O valor a pagar/cobrar devera ser informado (digitado pelo usuario).
					//-------------------------------------------------
					Else
					//-------------------------------------------------
					// Se nao ha valor a pagar apresentado ou se deve cobrar do cliente (pre-
					// pagamento com co-participacao ou outras formas de cobranca) e nao ha
					// valor a cobrar apresentado, envia a guia para conferencia para forcar
					// a digitacao do valor a pagar/cobrar do material/procedimento de alto
					// custo.
					//-------------------------------------------------
						If (BD6->BD6_VLRAPR == 0) .Or. (lTemCobr .And. BD6->BD6_VLRACB == 0)
							PLSPOSGLO(PLSINTPAD(),__aCdCri110[1],__aCdCri110[2],cLocalExec,"1")
							BD6->(RecLock("BD6", .F.))
							BD6->BD6_BLOPAG := "1"
							BD6->BD6_ENVCON := "1"
							BD6->BD6_MOTBPG := __aCdCri110[1]
							BD6->BD6_DESBPG := PLSBCTDESC()
							BD6->(MsUnlock())
						Else
						//-------------------------------------------------
						// Se ha valor a cobrar apresentado, ou valor a pagar apresentado, signi-
						// fica que a guia ja esteve em conferencia (em funcao do "IF" acima) e o
						// sistema esta mudando novamente a fase da guia. Neste caso conclui a mu-
						// danca de fase sem criticas/bloqueio de pagamento.
						//-------------------------------------------------
							BD6->(RecLock("BD6", .F.))
							BD6->BD6_BLOPAG := "0"
							BD6->BD6_ENVCON := Iif(Empty(BD6->BD6_ENVCON),"0","1")
							BD6->BD6_MOTBPG := ""
							BD6->BD6_DESBPG := ""
							BD6->(MsUnlock())
							lDesblBD7 := .T.
						Endif

					EndIf

				EndIf

			EndIf
		//-------------------------------------------------
		// BOPS 98669 - Fim
		//-------------------------------------------------
			aUnidsBlo := {}
			aUnidsRPB := {}
			nTotBD7	:= 0
			aRdaAux   := {}
			If BD7->(IndexOrd()) <> 1
				BD7->(DbSetOrder(1))
			EndIf
			aUnds := {}
			If BD7->(MsSeek(cFilBD6+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))

				While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == cFilBD6+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
				//-------------------------------------------------
				// BOPS 98669
				// Caso o pagamento tenha sido bloqueado para forcar a guia ir para a
				// conferencia, quando desbloqueia a guia (BD6_BLOPAG := "0"), o sis-
				// tema nao esta regravando o campo "BD7_BLOPAG".
				// Por isso, faz o desbloqueio neste momento.
				//-------------------------------------------------
					If lDesblBD7
						BD7->(RecLock("BD7", .F.))
						BD7->BD7_BLOPAG := "0"
						BD7->(MsUnlock())
					EndIf
					If BD6->BD6_MOTBPG$"066/067/068"
						BD7->(RecLock("BD7", .F.))
						BD7->BD7_BLOPAG := "1"
						BD7->(MsUnlock())
					Endif
					If lBD6_NFE .AND. lBD7_NFE .And. !Empty(BD6->BD6_NFE)
						BD7->(RecLock("BD7", .F.))
						BD7->BD7_NFE := BD6->BD6_NFE
						BD7->(MsUnlock())
					Endif

					If Len(aComEve) > 0
						nPosUnd := Ascan(aComEve,{|x| x[1] == BD7->BD7_CODUNM})
						If nPosUnd > 0
							lBloqUnd :=  iif(aComEve[nPosUnd,13] == '1',.T.,.F.)
						Else
							lBloqUnd := .F.
						EndIf
					Else
						lBloqUnd := .F.
					EndIf

					If ( BD7->BD7_BLOPAG == "1" ) .And. (!lRotAudit .OR. (lRotAudit .AND. lBloqUnd)) .And.;
							( !lBD6_ENVCON .Or. ( lBD6_ENVCON .And. BD6->BD6_ENVCON $ " ,0" ) ) .AND. ;
							!BD6->BD6_MOTBPG$"066/067/068"
						aadd(aUnidsBlo,{BD7->BD7_CODUNM,BD7->BD7_NLANC})
					Else
						aadd(aUnidsRPB,{BD7->BD7_CODUNM,BD7->BD7_NLANC})
					Endif

					nTotBD7 += 1
					If BAU->BAU_CODIGO <> BD7->BD7_CODRDA
						BAU->(DbSetOrder(1))
						BAU->(MsSeek(cFilBAU+BD7->BD7_CODRDA))
						cCodRDA:=BD7->BD7_CODRDA
					EndIf

					If BD7->BD7_CODRDA == BD6->BD6_CODRDA .Or. Empty(BD6->BD6_CDPFRE)

						aadd(aRdas,{BD7->BD7_CODUNM,;
							BD7->BD7_CODRDA,;
							IIF(!Empty(BD7->BD7_CODLOC) .and. (BD7->BD7_CODRDA <> BD6->BD6_CODRDA) ,BD7->BD7_CODLOC,BD6->BD6_CODLOC),;
							BD7->BD7_CODESP,;
							0,;
							BAU->BAU_TIPPRE,;
							BD7->BD7_VLRAPR,;
							IIF(lBD7_PERVIA .and. lCirurgico,BD7->BD7_PERVIA,0),;
							BD7->BD7_NLANC,;
							IIF( lBD7_CONSFT,BD7->BD7_CONSFT,"1")})

					Else

						BC1->(DbSetOrder(1))
						If BC1->(MsSeek(cFilBC1+BD6->(BD6_CODRDA+BD6_CODLOC+BD6_CODESP+BD6_CDPFRE)))

							aadd(aRdas,{BD7->BD7_CODUNM,;
								BD7->BD7_CODRDA,;
								BC1->BC1_CODLOC,;
								BC1->BC1_CODESP,;
								0,;
								BAU->BAU_TIPPRE,;
								BD7->BD7_VLRAPR,;
								IIF(lBD7_PERVIA .and. lCirurgico,BD7->BD7_PERVIA,0),;
								BD7->BD7_NLANC,;
								IIF(lBD7_CONSFT,BD7->BD7_CONSFT,"1")})

						Else

							aadd(aRdas,{BD7->BD7_CODUNM,;
								BD7->BD7_CODRDA,;
								IIF(lBD7_CODLOC,BD7->BD7_CODLOC,BD6->BD6_CODLOC),;
								IIF(lBD7_CODESP,BD7->BD7_CODESP,BD6->BD6_CODESP),;
								0,;
								BAU->BAU_TIPPRE,;
								BD7->BD7_VLRAPR,;
								IIF(lBD7_PERVIA .and. lCirurgico,BD7->BD7_PERVIA,0),;
								BD7->BD7_NLANC,;
								IIF(lBD7_CONSFT,BD7->BD7_CONSFT,"1")})

						Endif

					Endif

					nRecno := BD7->(Recno())
					nRecBD6:= BD6->(Recno())
				// Criado PE para possibilitar a customização da critica 063 ser ou nao
				// executado em situações de clientes especificos
				// Ex.: Cliente tem uma situação que uma sessão tem critica de periodicidade
				// que informa que pode ser executado apenas 2 x por dia, porém a critica 063
				// impede a utilização nesse formato
					If ExistBlock("PLS72063")
						lCrit063 := ExecBlock("PLS72063",.F.,.F.,{nRecBD6, nRecno})
					EndIf

					BD7->(DbGoTo(nRecno))
					BD6->(DbGoTo(nRecBD6))
					
					//Verifica se o tipo de procedimento pode ser criticado na critica 063
					aAreaBR8 := BR8->(getArea())
					BR8->(dbSetOrder(1))
					if(BR8->( MsSeek(xFilial("BR8")+BD6->BD6_CODPAD+BD6->BD6_CODPRO) ))
						
						//o tipo que estiver contido no parametro não será criticado
						lCrit063 := !(BR8->BR8_TPPROC $ GetNewPar('MV_PLSGCOM', ""))
					
					endIf
					restArea(aAreaBR8)
					
					//Verifica se existe duplicidade de pagamento
					If GetNewPar('MV_PLSMDIT', .F.) == .F. .AND. lCrit063
						If PLSPOSGLO(BD6->BD6_CODOPE,__aCdCri099[1],__aCdCri099[2],cLOCALExec)

							aUndBd7:= {}

						//Retorna a consulta de duplicidade de pagamento
							cAli063 := GetNextAlias() 								//Nome do Alias
							PlRt063Qry(cAli063,cTipoGuia,nRecBD6,nRecno)	//Executa a consulta

							If !(cAli063)->(Eof())
								If Empty(BD7->BD7_MOTBLO) // foi feito esse tratamento para que esse bloquio não sobreponha outro assim jogo o proximo probleio para o array
									aadd(aUnds,BD7->BD7_CODUNM)
									BD7->(RecLock("BD7",.F.))
									BD7->BD7_BLOPAG := "1"
									BD7->BD7_MOTBLO := '063'
									BD7->BD7_DESBLO := 'Bloqueio administrativo. Composicao ja foi informada no protocolo: ' + (cAli063)->BD6_CODPEG + ' na guia: ' + (cAli063)->BD6_NUMERO
									BD7->(MsUnLock())
								Else
				            	 //cria o bdx sem que a guia vá para anlaise de glosas
									aBDXSeAnGl[1] := .F.
									aadd(aBDXSeAnGl[2],{__aCdCri099[1],PLSBCTDESC()			,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
								Endif
							Endif

							If Select(cAli063) > 0
								(cAli063)->(DbCloseArea())
							EndIf

							If Type("nVlrTxPag") <> "N"
								nVlrTxPag := 0
							EndIF

							nVlrTxPag := nVlrTxPag+BD7->BD7_VLTXPG

							aadd(aUndBd7,BD7->BD7_CODUNM)

						Endif

					Endif

					BD7->(DbSkip())

				Enddo

				If Len(aUnds) > 0
					BD6->( Reclock("BD6",.F.) )
					BD6->BD6_ENVCON := "1"
					BD6->BD6_BLOPAG := "1"
					BD6->BD6_MOTBPG := '063'
					BD6->BD6_DESBPG := 'Bloqueio administrativo. Composicoes ja pagas em outras guias'
					BD6->( MsUnLock() )
				Endif

			Endif

			cMod   	:= Modulo11(BD6->BD6_CODOPE+BD6->BD6_CODEMP+"99999999")
			cMatrAntGen:=BD6->BD6_CODOPE+BD6->BD6_CODEMP+"99999999"+cMod

			If alltrim(BD6->BD6_MATANT) == alltrim(cMatrAntGen) //E usuario generico, vou glosar manualmente p ir para conferencia...
				If PLSPOSGLO(PLSINTPAD(),__aCdCri091[1],__aCdCri091[2],cLocalExec,'1')

					If !IsInCallStack("PLSA500ACT")
					//Tratamento para que apos analisar a glosa de um usuario generico apos analisar a glosa o sistema desbloqueia tanto
					//para glosa ou reconsideração, ha operadoras que geram lote para esses casos
						BD6->(RecLock("BD6",.F.))
						BD6->BD6_BLOPAG := "1"
						BD6->BD6_MOTBPG := __aCdCri091[1]
						BD6->BD6_DESBPG := PLSBCTDESC()
						BD6->BD6_ENVCON := "1"
						BD6->(MsUnLock())
					Endif

					If BD7->(DbSeek(xFilial('BD6')+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
						While !BD7->(Eof()) .and. xFilial('BD6')+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN) == ;
								BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
							BD7->(RecLock("BD7",.F.))
							BD7->BD7_BLOPAG := BD6->BD6_BLOPAG
							BD7->BD7_MOTBLO := BD6->BD6_MOTBPG
							BD7->BD7_DESBLO := BD6->BD6_DESBPG
							BD7->(MsUnLock())
							BD7->(DbSkip())
						Enddo
					Endif
				Endif
			Endif

		//se for uma guia de SADT ou GHI e tem AUXILIAR ou AUXILIAR DO ANESTESISTA e nao tem HONORARIO OU HONORARIO DO ANESTESITA
		//eu tenho que buscar aonde estao estes HONORARIOS para descobrir se eu paguei o honorario para uma RDA diferente
			If BD6->BD6_TIPGUI $ G_SADT_ODON +"|"+ G_HONORARIO .and. ;
					((aScan(aRdas,{|x| x[1] $ "AUX,AUR" }) > 0 .and. aScan(aRdas,{|x| x[1] $ GetNewPar("MV_PLSCHMP","HM,PPM,HMR") }) == 0) .or.;
					(aScan(aRdas,{|x| x[1] $ "AUA"     }) > 0 .and. aScan(aRdas,{|x| x[1] $ GetNewPar("MV_PLSCHMA","PA,PAP,PAR") }) == 0))

				aRdaAux := pBusAuGui(cAlias,lCirurgico,BD6->BD6_TIPGUI)

			Endif

			Eval(bRest)

			If lGerarLog
				PlsLogFil(Space(03)+"-> "+STR0018+" ["+BD6->BD6_SEQUEN+"-"+Subs(BD6->BD6_CODPRO,1,8)+"] "+STR0019+" 3 -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Valorizando evento"###"Parte"###"Segundo(s)"
				nHorIni := Seconds()
			Endif
		//-------------------------------------------------
		// Busco o valor do pacote
		//-------------------------------------------------
			If PLSALIASEXI("B43")

				aPacote := {0,0,{},""}//[1] valor real,[2] valor cg,[3] composicao aberta
				B43->(DbSetOrder(1))

				If B43->(MsSeek(xFilial("B43")+cChaveGui+BD6->BD6_SEQUEN))

					While !B43->(Eof()) .and. B43->(B43_FILIAL+B43_CODOPE+B43_CODLDP+B43_CODPEG+B43_NUMERO+B43_ORIMOV+B43_SEQUEN) == xFilial("B43")+cChaveGui+BD6->BD6_SEQUEN

						aadd(aPacote[3],{B43->B43_CODPAD,B43->B43_CODPRO,B43->B43_VALFIX,B43->B43_VALCH,B43->B43_PRINCI,B43->B43_TIPO})
						aPacote[1] += B43->B43_VALFIX
						aPacote[2] += B43->B43_VALCH
						aPacote[4] := B43->B43_NIVPAC
						B43->(DbSkip())

					Enddo

				Endif

			Endif
		//-------------------------------------------------
		// Verifica se calcula Taxa de Administracao PTU
		//-------------------------------------------------
			lCalcTX := .T.
			If !Empty(BD6->BD6_SEQIMP) .And. lBRJ_TPCOB
				BRJ->(DbSetOrder(1))//BRJ_FILIAL+BRJ_CODIGO
				If BRJ->(DbSeek(xFilial("BRJ")+BD6->BD6_SEQIMP)) .And. BRJ->BRJ_TPCOB == '1'
					lCalcTX := .F.
				EndIf
			EndIf

			If Len(aUnidsBlo) > 0 .And. lValorPagto

				aVlBloq := PLSCALCEVE(cCodPad,cCodPro,cMesPag,cAnoPag,;
					cCodInt,cCodRDA,cEspec,cSubEsp,;
					cCodLoc,nQtd,BD6->BD6_DATPRO,aDadUsr[48],cPadInt,cRegAte,BD6->BD6_VLRAPR,aDadUsr,cPadCon,;
					aQtdPer,nil,nil,nil,nil,cHorPro,aRdas,nil,BD6->BD6_PROREL,BD6->BD6_PRPRRL,;
					aValAcu,lReembolso,dDatCir,cHorCir,aUnidsRPB,cTipoGuia,.F.,BD6->BD6_VLRAPR,nil,nil,;
					lCirurgico,nPerVia,cRegPag,cRegCob,BD6->BD6_QTDPRO,nQtdApr,aPacote,cChaveGui,BD6->BD6_SEQUEN,;
					,,cRegInt,cFinAte,cChaveLib,nil,nil,lCalcTX,aRdaAux,cTipAdm,aComEve)
				nVlrTBlo := aVlBloq[2]

			Else
				aVlBloq := {}
				nVlrTBlo := 0
			Endif
		//VALORIZACAO PAGTO!!!
			If lValorPagto
				If lHabThasMap

				/*TODO A objetivo deste bloco é verificar se a valoração de um determinado item já foi executada dentro de uma guia.PAU Se sim, não preciso valorar
				  novamente, basta aproveitar o conteudo valorado anteriormente.
				  Todas as variaveis abaixo podem sofrer alteracao por procedimento dentro da mesma guia, então, impactam de alguma forma na valoração do evento.
				  As variaveis que estão comentadas precisam ser revisadas para ver o impacto.*/
					__oPlsCalcEv:=  PRetCalEve()
					cChavePar := cCodPad  //01
					cChavePar += cCodPro  //03
					cChavePar += AllTrim(Str(nQtd))
					cChavePar += DtoS(BD6->BD6_DATPRO)
					cChavePar += AllTrim(Str(BD6->BD6_VLRAPR))
					If lBR8QtdPer .And. BR8->BR8_QTDPER == "1"
						PlArrToS(aQtdPer,@cChavePar)
					EndIf

					if len(aComEve) > 0
						cChavePar += Iif(aComEve[1,10] == '1',cHorPro,'')//cHorPro ? Se nao calcula horario especial nao preciso considerar a hora
						cChavePar += Iif(aComEve[1,10] == '1',cHorCir,'') //Se o procedimento não tem horario especial eu nao preciso considerar a hora					
					endif

					PlArrToS(aRdas,@cChavePar)
					PlArrToS(aUnidsBlo,@cChavePar)
					cChavePar += AllTrim(Str(BD6->BD6_VLRAPR))
					cChavePar += Iif(lCirurgico,'1','0')
					cChavePar += AllTrim(Str(nPerVia))
					cChavePar += AllTrim(Str(BD6->BD6_QTDPRO))
					cChavePar += AllTrim(Str(nQtdApr))
					cChavePar += Iif(lCalcTX,'1','0')

				//Gero um hash com a chave para que fique menor, assim é mais rapida a pesquisa no ascan
					cChavePar := MD5( cChavePar, 2 )

					lGet := __oPlsCalcEv:Get(cChavePar,aValor)
				//nPos := ascan(__aPlsCalcEv,{|x| x[1] == cChavePar})
				//aValor := aClone(__aPlsCalcEv[nPos,2])
				Endif

				IF !lGet
					aValor := PLSCALCEVE(cCodPad,cCodPro,cMesPag,cAnoPag,;
						cCodInt,cCodRDA,cEspec,cSubEsp,;
						cCodLoc,nQtd,BD6->BD6_DATPRO,aDadUsr[48],cPadInt,cRegAte,BD6->BD6_VLRAPR,aDadUsr,cPadCon,;
						aQtdPer,cCodTab,cAliasTab,nil,nil,cHorPro,aRdas,nil,BD6->BD6_PROREL,BD6->BD6_PRPRRL,;
						aValAcu,lReembolso,dDatCir,cHorCir,aUnidsBlo,cTipoGuia,.F.,BD6->BD6_VLRAPR,aVlBloq,nil,;
						lCirurgico,nPerVia,cRegPag,cRegCob,BD6->BD6_QTDPRO,nQtdApr,aPacote,cChaveGui,BD6->BD6_SEQUEN,;
						nil,nil,cRegInt,cFinAte,cChaveLib,nil,nil,lCalcTX,aRdaAux,cTipAdm,aComEve,,BD6->BD6_RDAEDI)

					If lHabThasMap
						//Alimenta o HashMap com o retorno ja calculado para buscas posteriores do mesmo procedimento.
						__oPlsCalcEv:Set(cChavePar,aValor)
						//aadd(__aPlsCalcEv,{cChavePar,aValor})
					Endif
				EndIF

			//Verifica se teve critica de tabela para pagamento de pacote nao encontrada
				For nTbPg := 1 To Len(aValor[1])

					If Len(aValor[1][nTbPg]) >= 1 .and. ValType(aValor[1][nTbPg]) == "A" .And. ValType(aValor[1][nTbPg,1]) == "A" .And.;
							Len(aValor[1][nTbPg,1]) >= 3 .and. ValType(aValor[1][nTbPg,1,3]) == "L" .And. !aValor[1][nTbPg,1,3]

						lRet := .F.
						aAdd(aRetCom,{{aValor[1][nTbPg,1,6],aValor[1][nTbPg,1,4],BD6->(BD6_CODPAD+"-"+BD6_CODPRO),"2","1",BD6->BD6_CODPAD,BD6->BD6_CODPRO}})
						Exit
					EndIf

				Next

				If !Empty(cTbCompara) .and. aValor[3] $ cTbCompara .and. !Empty(BD6->BD6_PROREL)  .or. (GetNewPar("MV_PLCAAUX","1") = "3" .and. BR8->BR8_TIPEVE == "2") // item (BR8->BR8_TIPEVE == "2")adicionado para que que ele vao vá ao while de bd6 e perca performane

					PLS720IBD7(&(cAlias+"->"+cAlias+"_PACOTE"),BD6->BD6_VLPGMA,BD6->BD6_CDPDRC,BD6->BD6_PROREL,cCodTab,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
						BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",BD6->BD6_SEQUEN,;
						BD6->BD6_ORIMOV,BCL->BCL_TIPGUI,BD6->BD6_DATPRO,nil, , nil, nil, .T., cUnCompara,,aMatCom,aPartic,,,,aComEve)

					aValor := PLSCALCEVE(cCodPad,cCodPro,cMesPag,cAnoPag,;
						cCodInt,cCodRDA,cEspec,cSubEsp,;
						cCodLoc,nQtd,BD6->BD6_DATPRO,aDadUsr[48],cPadInt,cRegAte,BD6->BD6_VLRAPR,aDadUsr,cPadCon,;
						aQtdPer,nil,nil,nil,nil,cHorPro,aRdas,nil,BD6->BD6_PROREL,BD6->BD6_PRPRRL,;
						aValAcu,lReembolso,dDatCir,cHorCir,aUnidsBlo,cTipoGuia,.F.,BD6->BD6_VLRAPR,aVlBloq,nil,;
						lCirurgico,nPerVia,cRegPag,cRegCob,BD6->BD6_QTDPRO,nQtdApr,aPacote,cChaveGui,BD6->BD6_SEQUEN,;
						.T.,cUnCompara,cRegInt,cFinAte,cChaveLib,nil,nil,lCalcTX,aRdaAux,cTipAdm,aComEve,,BD6->BD6_RDAEDI)

				EndIf

			Else
				aValor := {}
			Endif

		//se tem algo bloqueado, tenho que recalcular esses dados de novo
		//motivo -> o AUX esta bloqueado, e ele preciso do HM que vai ser pago, se eu rodar na primeira vez do o AUX ele vao ficar zerado
			If Len(aUnidsBlo) > 0 .And. lValorPagto

				aVlBloq := PLSCALCEVE(cCodPad,cCodPro,cMesPag,cAnoPag,;
					cCodInt,cCodRDA,cEspec,cSubEsp,;
					cCodLoc,nQtd,BD6->BD6_DATPRO,aDadUsr[48],cPadInt,cRegAte,BD6->BD6_VLRAPR,aDadUsr,cPadCon,;
					aQtdPer,nil,nil,nil,nil,cHorPro,aRdas,nil,BD6->BD6_PROREL,BD6->BD6_PRPRRL,;
					aValAcu,lReembolso,dDatCir,cHorCir,aUnidsRPB,cTipoGuia,.F.,BD6->BD6_VLRAPR,aValor,nil,;
					lCirurgico,nPerVia,cRegPag,cRegCob,BD6->BD6_QTDPRO,nQtdApr,aPacote,cChaveGui,BD6->BD6_SEQUEN,;
					nil,nil,cRegInt,cFinAte,cChaveLib,nil,nil,nil,aRdaAux,cTipAdm,aComEve)

				nVlrTBlo := aVlBloq[2]

			Else
				aVlBloq := {}
			Endif

			aadd(aValAcu,{BD6->BD6_CODPAD,BD6->BD6_CODPRO,aValor,BD6->BD6_DATPRO,cHorPro})

			If lGerarLog
				PlsLogFil(Space(03)+"-> "+STR0018+" ["+BD6->BD6_SEQUEN+"-"+Subs(BD6->BD6_CODPRO,1,8)+"] "+STR0019+" 4 -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Valorizando evento"###"Parte"###"Segundo(s)"
				nHorIni := Seconds()
			Endif

			If lValorPagto

				For nInd := 1 To Len(aValor[1])
					If ! Empty(aValor[1][nInd][4])
						aadd(aCri,{aValor[1][nInd][6],aValor[1][nInd][4],"","","",cCodPad,cCodPro,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
					Endif
				Next nInd

				nVlrTot   := aValor[2]
				cCodTab   := aValor[3]
				cAliasTab := aValor[4]
				nPercHEsp := aValor[5]
				If Len(aValor) >=6
					nPrTxPag := aValor[6]
				Endif
			Else
				nVlrTot   := 0
				cCodTab   := ""
				cAliasTab := ""
				nPercHEsp := 0
				nPrTxPag  := 0
			Endif

			nTotGuia += nVlrTot

			If nVlrTot > 0 .And. lValorPagto
				aAux  := aClone(aValor[1])
			Endif

			nRecBD7 := BD7->(RECNO())
			BD7->(dbSetOrder(2))
			BD7->(MsSeek(xFilial("BD7") + BD6->(BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_CODPAD + BD6_CODPRO)))

			lAchouCmp := PLCOMPOSI(BD7->BD7_CODRDA, BD7->BD7_CODPAD, BD7->BD7_CODPRO, BD6->BD6_CODLOC + BD6->BD6_lOCAL, BD7->BD7_CODESP, BD7->BD7_CODUNM)

			BD7->(DbGoTo(nRecBD7))

			If lValorPagto

				If nVlrTot > 0

					BD6->(RecLock("BD6",.F.))
					BD6->BD6_CODTAB := cCodTab
					BD6->BD6_ALIATB := cAliasTab
					BD6->BD6_PERHES := nPercHEsp
					BD6->(MsUnLock())

					aRetFun := PLSA720BD7(aAux,nVlrTot,cLocalExec,nPercHEsp,aVlBloq,nPrTxPag,aRetFun,nVlrTBlo,nDifUs,nVlrDifUs,aBDXSeAnGl,lRecGlo)

					If Len(aRetFun) >= 3
						nVlrPagLiq := aRetFun[3]
						If Len(aRetFun) >= 4
							nVlrTxPg := aRetFun[4]
						Endif
					Endif

					If nPrTxPag > 0
						PlTrtTxPa(nPrTxPag,nVlrPagLiq,aDadUsr,nVlrTxPg,aRetFun,cLocalExec)
					Endif

					If lRet .And. ! aRetFun[1]
						lRet := .F.
					Endif

				Else

					aRetFun := PLSA720BD7({},nVlrTot,cLocalExec,nPercHEsp,aVlBloq,nPrTxPag,aRetFun,nVlrTBlo,nDifUs,nVlrDifUs,aBDXSeAnGl,lRecGlo)

					If Len(aRetFun) >= 3
						nVlrPagLiq := aRetFun[3]
					Endif

					If lRet .And. ! aRetFun[1]
						lRet := .F.
					Endif

				Endif

				AnalisaBlo("1")//Percorre o BD7 para preencher BD7_BLOPAG

				If lGerarLog
					PlsLogFil(Space(03)+"-> "+STR0018+" ["+BD6->BD6_SEQUEN+"-"+Subs(BD6->BD6_CODPRO,1,8)+"] "+STR0019+" 5 -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Valorizando evento"###"Parte"###"Segundo(s)"
					nHorIni := Seconds()
				Endif

			Else //vou montar o nVlrPagLiq porque e necessario para valorizar a cobranca...

				nVlrPagLiq := 0
				cQrVlLq := "SELECT SUM(BD7_VLRPAG) BD7_VLRPAG FROM " + RetSqlName("BD7") + " WHERE BD7_FILIAL = '" + xFilial("BD7") + "' "
				cQrVlLq += "AND BD7_CODOPE = '" + BD6->BD6_CODOPE + "' AND BD7_CODLDP = '" + BD6->BD6_CODLDP + "' "
				cQrVlLq += "AND BD7_CODPEG = '" + BD6->BD6_CODPEG + "' AND BD7_NUMERO = '" + BD6->BD6_NUMERO + "' "
				cQrVlLq += "AND BD7_ORIMOV = '" + BD6->BD6_ORIMOV + "' AND BD7_SEQUEN = '" + BD6->BD6_SEQUEN + "' "
				cQrVlLq += "AND BD7_BLOPAG <> '1' AND D_E_L_E_T_ = ' '"//Se nao foi bloqueado
				cQrVlLq := ChangeQuery(cQrVlLq)
				dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQrVlLq),"VLRLIQ",.F.,.T.)
				If !VLRLIQ->(Eof())
					nVlrPagLiq := VLRLIQ->BD7_VLRPAG
				EndIf
				VLRLIQ->(dbCloseArea())

			Endif

			If lGerarLog
				PlsLogFil(Space(03)+"-> "+STR0018+" ["+BD6->BD6_SEQUEN+"-"+Subs(BD6->BD6_CODPRO,1,8)+"] "+STR0019+" 6 -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Valorizando evento"###"Parte"###"Segundo(s)"
				nHorIni := Seconds()
			Endif

		//Se houve uma valorizacao ou revalozizacao de pagamento e o processo e uma revalorizacao e nao uma mudanca de fase
		//deve ser analisado o BDX...
			If lValorPagto .And. lProcRev
				P720NewBDX(aRetFun,cAlias)
			Endif

		//VALORIZACAO COBRANCA!!!
			If cTipoGuia $ "02,03,05" // SADT,Internação,Resumo
				If cTipoGuia $ "02"
					dbSelectArea("BD5")
					dbSetOrder(1) //BD5_FILIAL, BD5_CODOPE, BD5_CODLDP, BD5_CODPEG, BD5_NUMERO, BD5_SITUAC, BD5_FASE, BD5_DATPRO, BD5_OPERDA, BD5_CODRDA
					BD5->(MsSeek(xFilial("BD5")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
					dData   := BD5->BD5_DATPRO
					cChvBA3 := BD5->(BD5_CODOPE+BD5_CODEMP+BD5_MATRIC+BD5_CONEMP+BD5_VERCON+BD5_SUBCON+BD5_VERSUB)
					cChvBQC := BD5->(BD5_CODOPE+BD5_CODEMP+BD5_CONEMP+BD5_VERCON+BD5_SUBCON+BD5_VERSUB)
					cCodOpe := BD5->BD5_CODOPE
					cCodLdp := BD5->BD5_CODLDP
					cCodPeg := BD5->BD5_CODPEG
					cNumero := BD5->BD5_NUMERO
					cOriMov := BD5->BD5_ORIMOV
					cMatric := BD5->BD5_MATRIC
					cCodEmp := BD5->BD5_CODEMP
					cTipReg := BD5->BD5_TIPREG

					If cTipoGuia == "02"
						aSadt := PLSPACINT(cMatricUsr,dData,,.T.)
					EndIf
				ElseIf cTipoGuia $ "03,05"
					dbSelectArea("BD7")
					dbSetOrder(1) //BD7_FILIAL, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, BD7_SEQUEN, BD7_CODUNM, BD7_NLANC
					BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)))
					dData :=  BD7->BD7_DATPRO
					cChvBA3 := BD7->(BD7_CODOPE+BD7_CODEMP+BD7_MATRIC+BD7_CONEMP+BD7_VERCON+BD7_SUBCON+BD7_VERSUB)
					cChvBQC := BD7->(BD7_CODOPE+BD7_CODEMP+BD7_CONEMP+BD7_VERCON+BD7_SUBCON+BD7_VERSUB)
					cCodOpe := BD7->BD7_CODOPE
					cCodLdp := BD7->BD7_CODLDP
					cCodPeg := BD7->BD7_CODPEG
					cNumero := BD7->BD7_NUMERO
					cOriMov := BD7->BD7_ORIMOV
					cMatric := BD7->BD7_MATRIC
					cCodEmp := BD7->BD7_CODEMP
					cTipReg := BD7->BD7_TIPREG
				EndIf

				If lValorCobr

					lCopyVCob	:= lValorCobr
					cCodInt		:= BD6->BD6_OPEUSR
					cCodPla		:= BD6->BD6_CODPLA

					If !Empty(cCodInt) .And. !Empty(cCodPla)
						dbSelectArea("BA3")
						dbSetOrder(1) //BA3_FILIAL, BA3_CODINT, BA3_CODEMP, BA3_MATRIC, BA3_CONEMP, BA3_VERCON, BA3_SUBCON, BA3_VERSUB
						If BA3->(MsSeek(xFilial("BA3")+cChvBA3))
							cCodInt := BA3->BA3_CODINT
							cCodPla := BA3->BA3_CODPLA
							cVerPla := BA3->BA3_VERSAO
						EndIf
					EndIf

					dbSelectArea("BQC")
					BQC->(dbSetOrder(1))//BQC_FILIAL, BQC_CODIGO, BQC_NUMCON, BQC_VERCON, BQC_SUBCON, BQC_VERSUB
					If BQC->(MsSeek(xFilial("BQC")+cChvBQC+cCodPla))
						If lBQC_TABCOP .And. !Empty(BQC->BQC_TABCOP)
							lValorCobr := .F.
							If cTipoGuia == "02"
								If Len(aSadt) > 0
									CalcCoPInt(cCodOpe, cCodLdp, cCodPeg, cNumero, cMatric, "",BQC->BQC_TABCOP,nVlrPagLiq,cTipoGuia,cCodEmp,cTipReg,dData,aSadt,BD6->BD6_CODPAD,BD6->BD6_CODPRO,@nValCopF,cOriMov,lAnaGloCP)
									lNovaCoP := .T.
								Else
									lValorCobr := lCopyVCob
								EndIf
							Else
								CalcCoPInt(BE4->BE4_CODOPE, BE4->BE4_CODLDP, BE4->BE4_CODPEG, BE4->BE4_NUMERO, BE4->BE4_MATRIC, BE4->BE4_GUIINT,BQC->BQC_TABCOP,nVlrPagLiq,cTipoGuia,cCodEmp,cTipReg,dData,,BD6->BD6_CODPAD,BD6->BD6_CODPRO,@nValCopF,cOriMov,lAnaGloCP)
								lNovaCoP := .T.
							EndIf
						EndIf
					EndIf

				EndIf
				RestArea(aAreaBQC)

				If lValorCobr

					dbSelectArea("BI3")
					BI3->(dbSetOrder(1))//BI3_FILIAL, BI3_CODINT, BI3_CODIGO, BI3_VERSAO
					If BI3->(MsSeek(xFilial("BI3")+cCodInt+cCodPla+cVerPla))
						If lBI3_TABCOP .And. !Empty(BI3->BI3_TABCOP)
							lValorCobr := .F.
							If cTipoGuia == "02"
								If Len(aSadt) > 0
									CalcCoPInt(cCodOpe, cCodLdp, cCodPeg, cNumero, cMatric, "",BI3->BI3_TABCOP,nVlrPagLiq,cTipoGuia,cCodEmp,cTipReg,dData,aSadt,BD6->BD6_CODPAD,BD6->BD6_CODPRO,@nValCopF,cOriMov,lAnaGloCP)
									lNovaCoP := .T.
								Else
									lValorCobr := lCopyVCob
								EndIf
							Else
								CalcCoPInt(BE4->BE4_CODOPE, BE4->BE4_CODLDP, BE4->BE4_CODPEG, BE4->BE4_NUMERO, BE4->BE4_MATRIC, BE4->BE4_GUIINT,BI3->BI3_TABCOP,nVlrPagLiq,cTipoGuia,cCodEmp,cTipReg,dData,,BD6->BD6_CODPAD,BD6->BD6_CODPRO,@nValCopF,cOriMov,lAnaGloCP)
								lNovaCoP := .T.
							EndIf
						EndIf
					EndIf
					RestArea(aAreaBI3)

				EndIf

				RestArea(aAreaBA3)

			EndIf

			If lValorCobr

				If IsInCallStack('PLSA500RCP')// atualizo a variavel nVlrPagLiq quando revalorizar cobrança apos analise de glosas

					nVlrPagLiq	:= 0
					cQrVlLq := "SELECT SUM(BD7_VLRPAG) BD7_VLRPAG FROM " + RetSqlName("BD7") + " WHERE BD7_FILIAL = '" + xFilial("BD7") + "' "
					cQrVlLq += "AND BD7_CODOPE = '" + BD6->BD6_CODOPE + "' AND BD7_CODLDP = '" + BD6->BD6_CODLDP + "' "
					cQrVlLq += "AND BD7_CODPEG = '" + BD6->BD6_CODPEG + "' AND BD7_NUMERO = '" + BD6->BD6_NUMERO + "' "
					cQrVlLq += "AND BD7_ORIMOV = '" + BD6->BD6_ORIMOV + "' AND BD7_SEQUEN = '" + BD6->BD6_SEQUEN + "' "
					cQrVlLq += "AND BD7_BLOPAG <> '1' AND D_E_L_E_T_ = ' '"//Se nao foi bloqueado
					cQrVlLq := ChangeQuery(cQrVlLq)
					dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQrVlLq),"VLRLIQ",.F.,.T.)
					If !VLRLIQ->(Eof())
						nVlrPagLiq := VLRLIQ->BD7_VLRPAG
					EndIf
					VLRLIQ->(dbCloseArea())

				Endif

				aCompoPF	:= {}
				lNaoCobra	:= .F.

				If aDadUsr[1]

					cAutNiv := BD6->BD6_NIVAUT
					If lPos4
						cChvNiv := BD6->BD6_CHVNIV
					Else
						cChvNiv := ""
					Endif
					If BD6->BD6_GUIACO <> "1"
						aUndBloCob := aClone(aUnidsBlo)//unidades que eu nao vou cobrar
					Else
						aUndBloCob := {}
					Endif
					If lBD6_VLRACB
						nVlrAprCob := 0
					Else
						nVlrAprCob := BD6->BD6_VLRACB
						If Len(aUndBloCob) == nTotBD7
							nVlrAprCob := 0 //se eu nao vou pagar nenhuma unidade tambem nao vou cobrar nada
							lNaoCobra  := .T.
						Endif
					Endif
					If GetNewPar("MV_PLSCPFB","0") == "1"
						aUndBloCob := {} // valorizar independente de ter bloqueado o pagamento...
					Endif
					lCompra := .F.
					If BD6->BD6_GUIACO == "1" .And. BD6->BD6_PAGATO <> "1"
					//E uma guia comprada (BEA_GUIACO = '1') so que sabemos que pode ser tanto uma compra
					//normal ou uma co-participacao que deve ser paga no ato
					//por isso que somente deve ser considerado como compra se BEA_GUIACO e '1' E nao foi paga no ato
						lCompra := .T.
					Endif
				// Se vier da auditoria, refaz a chamada de autorizacao para obter o nivel de autorizacao para poder revalorizar corretamente.
					If Empty(cAutNiv) .or. lAuditoria

						aCobertPro := PLSAUTPDIR(cCodInt,SubStr(cMatricComp,5,12),cCodPad,cCodPro,aDadUsr,dDatPro,cHorPro,nil,nil,.F.,nil,nQtd,nil,nil,nil,;
							cGuiaOpe,cGuiaEmp,aDadUsr[11],aDadUsr[12],.T.,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,;
							{.F.,.F.,.F.,.F.,.T.,.T.,.T.,.F.,.F.,.F.,.F.})//rodo para pegar o nivel de cobertura, vou precisar para calcular a co participacao

						If aCobertPro[1]
							cAutNiv := aCobertPro[3]
							cChvNiv := aCobertPro[4]
						EndIf

					EndIf

					If ExistBlock("PLSGCOBA") .And. FunName() == "RPC"
						cNumeroGuia := BD5->(BD5_CODOPE+BD5_ANOAUT+BD5_MESAUT+BD5_NUMAUT) 
						cChaveAux	 := adadUsr[37] + adadUsr[11] + aDadUsr[12] //Codint + CodPla + VerPla
						cChvNiv := ExecBlock("PLSGCOBA",.F.,.F.,{cAutNiv,xFilial(cAutNiv),cChaveAux,cCodPad,cCodPro,cMatricComp,cNumeroGuia,dDatPro,cCodInt,aDadRda,nQtd})
					Endif

					aValor := PLSCALCCOP(cCodPad,cCodPro,cMesPag,cAnoPag,;
						cCodRDA,cEspec,cSubEsp,cCodLoc,nQtd,BD6->BD6_DATPRO,.F.,;
						"2",nVlrTot,cGrpInt,aDadUsr,cPadInt,cPadCon,aQtdPer,;
						cRegAte,nVlrAprCob,.T.,lCompra,cHorPro,aRdas,;
						cOpeRDA,cTipPreFor,BD6->BD6_PROREL,BD6->BD6_PRPRRL,aValAcu2,;
						cAutNiv,cChvNiv,dDatCir,cHorCir,;
						BD6->BD6_CID,aUndBloCob,cTipoGuia,aCobAcu,BD6->BD6_VLRAPR,aVlBloq,BD6->BD6_MODCOB,;
						nVlrPagLiq,BD6->(Recno()),lCirurgico,nPerVia,cRegPag,cRegCob,BD6->BD6_QTDPRO,nQtdApr,;
						aPacote,cChaveGui,BD6->BD6_SEQUEN,aRetCom,cRegInt,cFinAte,aValor,cChaveLib,lAuditoria,Iif (lBD6_DENREG,BD6->BD6_DENREG,""),;
						Iif (lBD6_FADENT,BD6->BD6_FADENT,""),lMudarFase,cHorPro6C)

					If aValor[1] .and. IIf(Len(aValor)>=27,!aValor[27],.T.) .and. !lNaoCobra

						nVlrBPF   := aValor[11]
						nVlrPF    := aValor[13]
						nPerTAD   := aValor[07]
						nVlrTAD   := aValor[14]
						nVlrTPF   := aValor[12]
						cAliasEn  := aValor[15]
						nPerCop   := aValor[05]
						cPgNoAto  := aValor[16]
						aCompoPF  := aValor[17]

						If Len(aValor) >= 26
							nPrCbHEsp := If(Len(aValor) >= 26,aValor[26],0)
						Endif

						nValCop   := aValor[9]
						cPdDrRDA  := If(Len(aValor) >= 18,aValor[18],"0")
						nLimFra   := If(Len(aValor) >= 19,aValor[19],0)
						nSlvBase  := If(Len(aValor) >= 20,aValor[20],0)
						nSlvPerc  := If(Len(aValor) >= 21,aValor[21],0)
						nSlvTx    := If(Len(aValor) >= 22,aValor[22],0)
						nSlvTotal := If(Len(aValor) >= 23,aValor[23],0)
						nPerda    := If(Len(aValor) >= 24,aValor[24],0)
						cFranquia := If(Len(aValor) >= 25,aValor[25],"0")
						nPrCbHEsp := If(Len(aValor) >= 26,aValor[26],0)
						lCopPag	 := If(Len(aValor) >= 28,aValor[28],.F.)
						nPerMaj	 := If(Len(aValor) >= 29,aValor[29],0)

					//O tratamento abaixo é para ajustar os valores de coparticipação caso tenha sido informado o mesmo procedimento mais de uma vez na guia
					//Essa situação pode ocorrer em um xml por exemplo, onde o prestador pode enviar a cobrança de cada participação de um procedimento
					//separadamente, gerando mais de um BD6 para o mesmo evento, com isso pode ocorrer da coparticipação dos pedaços separados ficarem maior
					//Que o total da franquia, quando somados.
					if nLimFra > 0 //Se não tem limite de franquia, nem entra aqui
						nVlrPFZZZ	:= 0
						nRecZZZ	:= BD6->(Recno()) //eventualmente vou passar no registro original, não irei considerar
						cChvZZZ	:= BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) //Chave de busca, vamos olhar a guia toda
						cChvDupZZZ	:= BD6->(BD6_CODPAD+BD6_CODPRO+ DtoS(BD6_DATPRO)) //Chave de duplicidade, procedimento + data (vamos olhar na guia, então o beneficiário é sempre o mesmo
						aCmpBD7ZZ	:= {}
						aCmpwhilZ	:= {}
						lFoundZZZ	:= .F.
						aAreaZZZ := BD6->(GetArea())
						aArea7ZZ := BD7->(GetArea())
						
						BD7->(DbSetOrder(1))
						If BD7->(MsSeek(xFilial("BD7") + cChvZZZ + BD6->BD6_SEQUEN))
							while BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == cChvZZZ + BD6->BD6_SEQUEN
								Aadd(aCmpBD7ZZ, AllTrim(BD7->BD7_CODUNM)) //Array com as participações do procedimento que estamos verificando
								BD7->(DbSkip())
							EndDo
						EndIf

						If BD6->(MsSeek(xFilial("BD6") + cChvZZZ))
							
							while ( !(BD6->(eOf())) .and. cChvZZZ == BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) )
								
								aCmpwhilZ	:= {}
								lFoundZZZ	:= .F.
								
								if BD6->(Recno()) <> nRecZZZ .AND. BD6->(BD6_CODPAD+BD6_CODPRO+ DtoS(BD6_DATPRO)) == cChvDupZZZ
									If BD7->(MsSeek(xFilial("BD7") + cChvZZZ + BD6->BD6_SEQUEN))
										while BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == cChvZZZ + BD6->BD6_SEQUEN
											Aadd(aCmpwhilZ, AllTrim(BD7->BD7_CODUNM)) //Array com as participações do outro procedimento encontrado
											BD7->(DbSkip())
										EndDo
									EndIf
								EndIf
								
								if !(EmpTy(aCmpWhilZ)) //Se não achou ninguém, então nem faz essa parte
									for nZZ := 1 To Len(aCmpWhilZ)
										if aScan(aCmpBD7ZZ, aCmpWhilZ[nZZ]) > 0
											lFoundZZZ := .T. //Se achar uma composição muda pra .T., pois não vai somar no VlrPFZZZ
											Exit
										EndIf
									Next
									
									lFoundZZZ := !(lFoundZZZ)
									
									if lFoundZZZ
									nVlrPFZZZ += BD6->BD6_VLRPF //Se chegou aqui, somamos no total de coparticipação já apurado
								EndIf
								EndIf
								
								BD6->(DbSkip())
							EndDo
						EndIf
						RestArea(aArea7ZZ)
						RestArea(aAreaZZZ) //retornamos pro registro certo

						if (nVlrPFZZZ + nVlrPF) >= nLimFra //Vai atingir/passar o limite de franquia a soma dos dois

							if nLimFra - nVlrPFZZZ > 0 //Se ainda não atingiu o limite, pomos a diferença aqui
								nVlrBPF   := nLimFra - nVlrPFZZZ
								nVlrPF    := nLimFra - nVlrPFZZZ
								nVlrTPF   := nVlrPF + nVlrTAD
							else //Se já ultrapassou o teto, zeramos
								nVlrBPF   := 0
								nVlrPF    := 0
								nVlrTPF   := nVlrTAD
							EndIf

						EndIf
					EndIf //Fim do tratamento

					aadd(aValAcu2,{BD6->BD6_CODPAD,BD6->BD6_CODPRO,aCompoPF,BD6->BD6_DATPRO,BD6->BD6_HORPRO})

						BD6->(RecLock("BD6",.F.))
						BD6->BD6_VLRPF  := nVlrPF
						BD6->BD6_VLRBPF := nVlrBPF
						BD6->BD6_PERTAD := nPerTAD
						BD6->BD6_VLRTAD := nVlrTAD
						BD6->BD6_VLRTPF := nVlrTPF
						BD6->BD6_ALIAPF := cAliasEn
						If lBD6_CNTCOP .and. BD6->BD6_CNTCOP <> "1"
							BD6->BD6_PERCOP := nPerCop
						Else
							BD6->BD6_PERCOP := nPerCop
						Endif
						BD6->BD6_PAGATO := cPgNoAto
						BD6->BD6_TPPF   := If( (nPerCop==100) .Or. (nPerCop=0 .And. BD6->BD6_MODCOB =="2"),"2","1")
						If lBD6_MAJORA
							BD6->BD6_MAJORA := nPerMaj
						EndIf
						If lBD6_CDTBRC .And. Len(aValor[17]) > 0
							BD6->BD6_CDTBRC := aValor[17,3]
						Endif
					// Atualiza os campos que indicam o nivel da critica ou da autorização.
					// Isso deve existir porque se for liberado pela autidoria, os campos devem conter o conteudo real sobre esses niveis.
						If ValType(aCobertPro) == "A" .and.  Len(aCobertPro) > 0 .And. aCobertPro[1]
							BD6->BD6_NIVAUT := aCobertPro[3]
							BD6->BD6_CHVNIV := aCobertPro[4]
						EndIf
						If cFranquia == "1" .And. lBD6_CONSFR
							If lBD6_F_VLPF .and. BD6->BD6_PERCOP > 0
								BD6->BD6_F_VLPF := round((nSlvTotal / BD6->BD6_PERCOP) * 100,2)
							Endif
							BD6->BD6_CONSFR := cFranquia
							BD6->BD6_F_VLOR := nSlvBase
							BD6->BD6_F_VFRA := nLimFra
							BD6->BD6_F_PPER := (100-nPerda)
							BD6->BD6_F_TXOR := nSlvTx
							BD6->BD6_F_TOOR := nSlvTotal
							BD6->BD6_F_POTX := nSlvPerc
						Endif
						If cPdDrRDA == "1"
							BD6->BD6_BLOCPA := "1" //Bloqueio da cobranca da PF, porque o pagamento sera feito diretamente a RDA
							If lBD6_PAGRDA .And. lBD6_VRPRDA
								BD6->BD6_PAGRDA := "1"
								BD6->BD6_VRPRDA := nVlrPF
							Endif
						Endif
						If lBD6_CNTCOP
							BD6->BD6_CNTCOP := "1"
						Endif

						BD6->(MsUnLock())

						If cPdDrRDA == "1" .And. lValorCobr .And. lValorPagto
							PlPagNaRDA()
						Endif

					Else
					//Se nao houve co-participacao devo zerar dados de co-participacao do BD6XBD7
					//Este caso serve para situacoes onde existia co-participacao lancada e na revalorizacao
					//ela foi retirada. neste caso e executada a funcao generica para limpar dados do bd6 atual...
						If BD6->BD6_VLRTPF > 0
							PLS720ZCB("1",cChaveGui,cAlias,.T.,.T.)
						Else
							BD6->(RecLock("BD6",.F.))
							If lBD6_CNTCOP
								BD6->BD6_CNTCOP := "1"
							Endif
							BD6->(MsUnLock())
						Endif
						nPrCbHEsp := 0
						aadd(aValAcu2,{BD6->BD6_CODPAD,BD6->BD6_CODPRO,{},BD6->BD6_DATPRO,cHorPro})
					Endif

					aadd(aCobAcu,{BD6->BD6_CODPAD,BD6->BD6_CODPRO,aValor})

				Endif

				If lGerarLog
					PlsLogFil(Space(03)+"-> "+STR0018+" ["+BD6->BD6_SEQUEN+"-"+Subs(BD6->BD6_CODPRO,1,8)+"] "+STR0019+" 7 -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Valorizando evento"###"Parte"###"Segundo(s)"
					nHorIni := Seconds()
				Endif

			Endif

			If lValorCobr .And. lPos5 .And. Len(aCompoPF) > 0 //teve PF
				If BD6->BD6_QTDAPR > 0 .And. BD6->BD6_QTDAPR < BD6->BD6_QTDPRO
					nQtdPto := BD6->BD6_QTDAPR
				Else
					nQtdPto := BD6->BD6_QTDPRO
				Endif

				aRetFun := PLSA720GCP(aCompoPF[1],round(nValCop*nQtdPto,2),nPrCbHEsp,aRetFun,cLocalExec,nVlrPagLiq,nVlrAprCob,cTipPreFor,aDadUsr,lCopPag)

				If lRet .And. ! aRetFun[1]
					lRet := .F.
				Endif

				If lGerarLog
					PlsLogFil(Space(03)+"-> "+STR0018+" ["+BD6->BD6_SEQUEN+"-"+Subs(BD6->BD6_CODPRO,1,8)+"] "+STR0019+" 8 -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Valorizando evento"###"Parte"###"Segundo(s)"
					nHorIni := Seconds()
				Endif

			Endif

			lValorCobr := lCopyVCob

			_nVlrPF += BD6->BD6_VLRPF//nVlrPF
			_nVlrTPF+= BD6->BD6_VLRTPF//nVlrTPF
			_nVlrBPF+= BD6->BD6_VLRBPF//nVlrBPF
			_nVlrTAD+= BD6->BD6_VLRTAD//nVlrTAD


			If lNovaCoP
				aadd(aDadBD6,{BD6->BD6_CODOPE,;
					BD6->BD6_CODLDP,;
					BD6->BD6_CODPEG,;
					BD6->BD6_NUMERO,;
					BD6->BD6_ORIMOV,;
					BD6->BD6_SEQUEN,;
					BD6->BD6_VLRPF})
			EndIf

			BD6->(DbSkip())

			If lBD6Pos
				Exit
			Endif
		Enddo
	Endif

    If lMsgProc
       IncProc('Cálculos finais - Protocolo '+Subs(cChaveGui,9,8)+' Guia '+subs(cChaveGui,17,8))
       ProcessMessages()
    Endif   

	If nValCopF > 0
		_nVlrPF  := nValCopF//nVlrPF
		_nVlrTPF := nValCopF//nVlrTPF
	EndIf

	If ExistBlock("PLS720EV")
		aRetPto := ExecBlock("PLS720EV",.F.,.F.,{cTipoGuia,cLocalExec,lValorCobr,lValorPagto,cAlias,cChaveGui,lRet,aRetFun})
		If ValType(aRetPto) == "A"
			lRet    := aRetPto[1]
			aRetFun := aRetPto[2]
		Endif
	Endif

	If lValorCobr
		DbSelectArea(cAlias)
		RecLock(cAlias,.F.)

		If ! lBD6Pos
			&(cAlias+"->"+cAlias+"_VLRPF")  := _nVlrPF
			&(cAlias+"->"+cAlias+"_VLRBPF") := _nVlrBPF
			&(cAlias+"->"+cAlias+"_VLRTAD") := _nVlrTAD
			&(cAlias+"->"+cAlias+"_VLRTPF") := _nVlrTPF
			&(cAlias+"->"+cAlias+"_PAGATO") := cPgNoAto
		Else
			BD6->(DbGoTo(nRegBD6Pos))
			&(cAlias+"->"+cAlias+"_VLRPF")  -= nOldPF
			&(cAlias+"->"+cAlias+"_VLRBPF") -= nOldBPF
			&(cAlias+"->"+cAlias+"_VLRTAD") -= nOldTAD
			&(cAlias+"->"+cAlias+"_VLRTPF") -= nOldTPF

			&(cAlias+"->"+cAlias+"_VLRPF")  += BD6->BD6_VLRPF
			&(cAlias+"->"+cAlias+"_VLRBPF") += BD6->BD6_VLRBPF
			&(cAlias+"->"+cAlias+"_VLRTAD") += BD6->BD6_VLRTAD
			&(cAlias+"->"+cAlias+"_VLRTPF") += BD6->BD6_VLRTPF
			&(cAlias+"->"+cAlias+"_PAGATO") := cPgNoAto
		Endif

		MsUnLock()
	Endif

	If Len(aDadBD6) > 0
		nValRed := NOROUND(nValCopF,0) / Len(aDadBD6)  //valor redondo sem decimais
		nValTot := NOROUND(nValCopF,2) //valor total com decimais
		nValDec := NOROUND(nValCopF,2) - NOROUND(nValCopF,0) //valor das decimais
		nValFin := nValRed + nValDec //calculo do valor com decimais

		BD7->(DbSetOrder(1)) //BD7_FILIAL, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, BD7_SEQUEN, BD7_CODUNM, BD7_NLANC
		For nX := 1 To Len(aDadBD6)
			If Len(aDadBD6) > 0 .And. nX == Len(aDadBD6)
				nValCopF := nValFin
			Else
				nValCopF := nValRed
			EndIf
			If BD7->(MsSeek(xFilial("BD7")+aDadBD6[nX][1]+aDadBD6[nX][2]+aDadBD6[nX][3]+aDadBD6[nX][4]+aDadBD6[nX][5]+aDadBD6[nX][6]))
				While !BD7->(EOF()) .And. xFilial("BD7")+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
						xFilial("BD7")+aDadBD6[nX][1]+aDadBD6[nX][2]+aDadBD6[nX][3]+aDadBD6[nX][4]+aDadBD6[nX][5]+aDadBD6[nX][6]
					BD7->(RecLock("BD7",.F.))

					If lAchouCmp
						BD7->BD7_VLRTPF := 0
						BD7->BD7_VLRBPF := 0
					Else
						BD7->BD7_VLRTPF := ((nValCopF * BD7->BD7_PERCEN) / 100)
						BD7->BD7_VLRBPF := BD7->BD7_VLRTPF
					EndIf

					BD7->(MsUnLock())
					nSoma += BD7->BD7_VLRBPF
					nRecBd7 := BD7->(RECNO())
					BD7->(dbSkip())
				EndDo
				If nSoma <> nValCopF
					nDif := nValCopF - nSoma
					BD7->(dbGoTo(nRecBD7))
					BD7->(RecLock("BD7",.F.))

					If lAchouCmp
						BD7->BD7_VLRBPF := 0
					Else
						BD7->BD7_VLRBPF := BD7->BD7_VLRTPF + nDif
					EndIf
					BD7->(MsUnLock())
				EndIf
				nSoma := 0
			Endif
		Next nX
	Endif
	If lValorPagto

		PLSTOTGUI(cChaveGui,.T.,lRotAudit)

		If lProcRev
			BD6->(DbGoTo(nRegBD6Pos))
			BDX->(dbSetOrder(1))
			If BDX->(dbSeek(xFilial("BDX")+cChaveGui+BD6->(BD6_CODPAD+BD6_CODPRO+BD6_SEQUEN)))
				BDX->(RecLock("BDX",.F.))
				BDX->BDX_VLRGLO := BD6->BD6_VLRGLO
				BDX->BDX_VLRMAN := BD6->BD6_VLRMAN
				BDX->BDX_VLRBPR := BD6->BD6_VLRBPR
				BDX->BDX_VLRPAG := BD6->BD6_VLRPAG
				BDX->BDX_VLRGTX := BD6->BD6_VLTXPG
				BDX->(msUnLock())
			EndIf
		EndIf

	Endif

	If lGerarLog
		PlsLogFil(Space(03)+"-> "+STR0020+"        -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017+" pilha chamadas "+procname(0)+"-"+Procname(1)+"-"+ProcName(2)+"-"+Procname(3)+"-"+Procname(4),cArqLog) //"Atualizando totais valorizacao"###"Segundo(s)"
		nHorIni := Seconds()
	Endif

	If ! lRet
		aCri := aClone(aRetFun[2])
		If lHelp
			PLSXCRIGUI(aCri,"1","",BCL->BCL_ALIAS)
		Endif
	Endif

	BCL->(DbGoTo(nRecBCL))
	BCL->(DbSetOrder(nOrdBCL))
	PlLmpaAnex()

    If lMsgProc
       IncProc('Gravações finais - Protocolo '+Subs(cChaveGui,9,8)+' Guia '+subs(cChaveGui,17,8))
       ProcessMessages()
    Endif   
	
Return({lRet,aCri,aBDXSeAnGl})


/*/{Protheus.doc} PLSA720MF
Muda a fase

@type function
@author tuliocesar
@since 13.06.00
@version 1.0
/*/
Function PLSA720MF(aPar)
//os parametros 13 e 14 estao liberados p/ uso
	LOCAL aArea     	:= GetArea()
	LOCAL aAreaBD6  	:= {}
	LOCAL aAreaBD7  	:= {}
	Local aInfRed		:= {}
	LOCAL nI			:= 0
	LOCAL nJ        	:= 0
	LOCAL nPos			:= 0
	LOCAL lRet			:= .F.
	LOCAL cChaveBD6 	:= ""
	LOCAL nRecVBD7  	:= 0
	LOCAL nVlrTxPg  	:= 0
	LOCAL nPercGlo  	:= 0
	LOCAL nPerGloTx 	:= 0
	LOCAL nOldVlrPag	:= 0
	LOCAL lValido		:= .F.
	LOCAL nOrdBCL   	:= BCL->(IndexOrd())
	LOCAL nRecBCL   	:= BCL->(Recno())
	LOCAL cAlias    	:= aPar[1]
	LOCAL cTipo     	:= aPar[2]
	LOCAL cCodOpe   	:= aPar[3]
	LOCAL cTipoGuia 	:= aPar[4]
	LOCAL cCpoFase  	:= aPar[5]
	LOCAL cCodLDP   	:= aPar[6]
	LOCAL cCodPEG   	:= aPar[7]
	LOCAL cGuiRel   	:= aPar[8]
	LOCAL lAutori  	:= aPar[09]
	LOCAL dDatPro   	:= aPar[10]
	LOCAL lHelp     	:= aPar[11]
	LOCAL cAliasPri 	:= aPar[16]
	LOCAL aItensGlo 	:= aPar[17]
	LOCAL cChaveLib 	:= Iif( Len(aPar)>=31,aPar[31],"")
	LOCAL lNegProPac	:= Iif( Len(aPar)>=32,aPar[32],.F.)
	LOCAL lGetCri   	:= Iif( Len(aPar)>=33,aPar[33],.F.)
	LOCAL aFiltro		:= {}
	LOCAL aDadRda   	:= PLSGETRDA()
	LOCAL aDadUsr   	:= PLSGETUSR()
	LOCAL cLocalExec	:= If(lAutori,"1","2")
	LOCAL cNextFase	:= ""
	LOCAL aRetAux   	:= aRetAux := {.F.,"",{}}
	LOCAL cTipPre   	:= ""
	LOCAL nOpca     	:= 0
	LOCAL cNivel    	:= ""
	LOCAL nMovMud   	:= 0
	LOCAL nMovCri   	:= 0
	LOCAL nMovErro  	:= 0
	LOCAL cSQL      	:= ""
	LOCAL aCritPEG  	:= {}
	LOCAL aRet      	:= {}
	LOCAL cChaveGui	:= ""
	LOCAL cMatricUsr	:= &(cAlias+"->("+cAlias+"_OPEUSR+"+cAlias+"_CODEMP+"+cAlias+"_MATRIC+"+cAlias+"_TIPREG)")
	LOCAL cPacote   	:= ""
	LOCAL lReanaliza	:= .T.
	LOCAL nVlrPagLiq	:= 0
	LOCAL aRetCobLiq	:= {}
	LOCAL lVlrACB   	:= BD6->(FieldPos("BD6_VLRACB")) > 0 .And. BD6->BD6_VLRACB > 0
	LOCAL nOrdBAU		:= 0
	LOCAL nRecBAU   	:= 0
	LOCAL nRecBD7   	:= 0
	LOCAL nSomGloBD7	:= 0
	LOCAL nVlrMan		:= 0
	LOCAL _nVlrBD6  	:= 0
	LOCAL _nDifBD6  	:= 0
	LOCAL lDoppler  	:= .F.
	LOCAL cCodTabSlv	:= ""
	LOCAL cChvGOri		:= ""
	LOCAL cNumLib		:= ""
	LOCAL nSaGuor		:= 0
	LOCAL nMaiorSld	:= 0
	LOCAL cRetTx    	:= "0"
	LOCAL oBrwIte		:= NIL
	LOCAL lProcRev 	:= .F.
	LOCAL nIndRecBD6	:= 0
	LOCAL nQtdPto   	:= 0
	LOCAL lCopPag   	:= Len(aDadUsr) >= 72 .and. aDadUsr[72] == "1" // indica que deve calcular a co-participacao com base no valor pago ao prestador
	LOCAL nTotEventos	:= 0
	LOCAL aThreads		:= {}
	LOCAL nCont			:= 0
	LOCAL nAuxTot		:= 0
	LOCAL nAuxTot2		:= 0
	LOCAL cNameBAU  	:= BAU->(RetSQLName("BAU"))
	LOCAL cFilBAU   	:= BAU->(xFilial("BAU"))
	LOCAL cNameUser 	:= ""
	LOCAL lSolicit  	:= .F.
	LOCAL aPLS475   	:= If(Len(aPar)>=29,aPar[29],{.F.,"",""})
	LOCAL lPagAto   	:= If(Len(aPar)>=30,aPar[30],.F.)
	LOCAL lProtoc		:= If(Len(aPar)>=34,aPar[34],.F.)
	LOCAL lRecGlo		:= If(Len(aPar)>=35,aPar[35],.F.)
	LOCAL nIndMudFas    := 0
	LOCAL nRecMudFas    := 0
	/*VARIAVEIS DE FIELDPOS*/
	LOCAL lBD5_PARCOP := BD5->(Fieldpos("BD5_PARCOP")) > 0
	LOCAL lBD5_NPARCE := BD5->(Fieldpos("BD5_NPARCE")) > 0
	LOCAL lBD6_DTANAL := BD6->(FieldPos("BD6_DTANAL")) > 0 //BD6
	LOCAL lBD6_MAJORA := BD6->(FieldPos("BD6_MAJORA")) > 0
	LOCAL lBD6_PERDES := BD6->(FieldPos("BD6_PERDES")) > 0
	LOCAL lBD6_CHVNIV := BD6->(FieldPos("BD6_CHVNIV")) > 0
	LOCAL lBD6_NIVAUT := BD6->(FieldPos("BD6_NIVAUT")) > 0
	LOCAL lBD6_CDTBRC := BD6->(FieldPos("BD6_CDTBRC")) > 0
	LOCAL lBD6_PAGRDA := BD6->(FieldPos("BD6_PAGRDA")) > 0
	LOCAL lBD6_VRPRDA := BD6->(FieldPos("BD6_VRPRDA")) > 0
	LOCAL lBD6_VLTXPG := BD6->(FieldPos("BD6_VLTXPG")) > 0
	LOCAL lBD6_BLOCPA := BD6->(FieldPos("BD6_BLOCPA")) > 0
	LOCAL lBD6_DESBPF := BD6->(FieldPos("BD6_DESBPF")) > 0
	LOCAL lBD6_CONSFR := BD6->(FieldPos("BD6_CONSFR")) > 0
	LOCAL lBD6_F_VLPF := BD6->(FieldPos("BD6_F_VLPF")) > 0
	LOCAL lBD6_CNTCOP := BD6->(FieldPos("BD6_CNTCOP")) > 0
	LOCAL lBD7_VTXPAP := BD7->(FieldPos("BD7_VTXPAP")) > 0 //BD7
	LOCAL lBD7_VLTXPG := BD7->(FieldPos("BD7_VLTXPG")) > 0
	LOCAL lBD7_DTANAL := BD7->(FieldPos("BD7_DTANAL")) > 0
	LOCAL lBD7_PRCHES := BD7->(FieldPos("BD7_PRCHES")) > 0
	LOCAL lBD7_VLRTAD := BD7->(FieldPos("BD7_VLRTAD")) > 0
	LOCAL lBD7_CODUNC := BD7->(FieldPos("BD7_CODUNC")) > 0
	LOCAL lBD7_RFTDEC := BD7->(FieldPos("BD7_RFTDEC")) > 0
	LOCAL lBD7_VLRBPF := BD7->(FieldPos("BD7_VLRBPF")) > 0
	LOCAL lBD7_VTXPCT := BD7->(FieldPos("BD7_VTXPCT")) > 0
	LOCAL lBD7_PRTXPG := BD7->(FieldPos("BD7_PRTXPG")) > 0
	LOCAL lBD7_REDCUS := BD7->(FieldPos("BD7_REDCUS")) > 0
	LOCAL lBD7_MAJORA := BD7->(FieldPos("BD7_MAJORA")) > 0
	LOCAL lBD7_SAGUOR := BD7->(FieldPos("BD7_SAGUOR")) > 0
	LOCAL lBD7_GUIORI := BD7->(FieldPos("BD7_GUIORI")) > 0
	LOCAL lBD7_SALDO  := BD7->(FieldPos("BD7_SALDO")) > 0
	Local lGlosado := GetNewPar("MV_PLGLOSA",.F.)
	Local lLmpCpo     := GetNewPar("MV_PLLCRFA",.T.)
	Local lRcMF       := GetNewPar("MV_PLSRCMF",.F.) //Se Redutor de Custo deve ser aplicado na MF
	Local lNLocDig    := .F.
	Local aSequen 	  := If(Len(aPar)>=36,aPar[36],{}) 	
	Local nInd
	Local lAchou
	Local cChvTipo2 := ""
	//Variáveis para tratar regra 5 CBHPM
	Local cUniAux		:= GetNewPar("MV_PLSCAUX","AUX")
	Local nCompTmp	:= 1
	Local aVetAux		:= {}
	Local aPrcsCir	:= {.F., {}}
	Local nTamFld  := TamSX3("BD4_PORMED")[1]
	Local cPortEve	:= ""
	//Variáveis para tratar regra 5 CBHPM
	
	//Variáveis para tratar regra 5 CBHPM
	Private aAuxCBHPM	:= {}		
	//Variáveis para tratar regra 5 CBHPM

//-------------------------------------------------
// testa se e algum processo externo via api...
//-------------------------------------------------
	If (Len(aDadRda) == 0)
		aRetFun := PLSDADRDA(BCI->BCI_OPERDA,BCI->BCI_CODRDA,"1",dDataBase)
		If aRetFun[1]
			aDadRDA := PLSGETRDA()
		Endif
	Endif

	If Len(aPar) >= 19
		lReanaliza := aPar[19]
		If Len(aPar) >= 21
			oBrwIte := aPar[21]
			If Len(aPar) >= 22
				lProcRev := aPar[22]
				If Len(aPar) >= 23
					nIndRecBD6 := aPar[23]
					If Len(aPar) >= 28
						lSolicit := aPar[28]
					Endif
				Endif
			Endif
		Endif
	Endif

	If BCL->BCL_TIPGUI <> cTipoGuia
		BCL->(DbSetOrder(1))
		BCL->(MsSeek(xfilial("BCL")+PLSINTPAD()+cTipoGuia))
	EndIf

	If cTipo == RETORNAFASE
		cNextFase := aPar[12]
	Endif
//-------------------------------------------------
// Guia de reembolso jah entra faturada
//-------------------------------------------------
	If cTipoGuia == G_REEMBOLSO
		lReanaliza := .F.
	Endif

If (cTipo == MUDFASGUIA .OR. cTipo == MUDFASEPEG) .AND. GetNewPar("MV_PLCAAUX","1") == "3"// item (BR8->BR8_TIPEVE == "2")adicionado para que que ele vao vá ao while de bd6 e perca performane

	BR8->(dbSetOrder(1))
	BD6->(dbSetOrder(1))
	If BD6->(msSeek(BCI->(BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODPEG)))
		nRecBD6 := BD6->(Recno())
		
		//Procuro nos itens gravados da guia
		While !BD6->(Eof()) .And. BCI->(BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODPEG) == BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG)
			
			If BR8->(MsSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO))) .And. BR8->BR8_TIPEVE == "2" //Evento cirurgico
				
				aVetAux  := {}
				cPortEve := ""
				aCompTmp := PLSCOMEVE(BD6->BD6_CODTAB,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODOPE,BD6->BD6_DATPRO)//Carrego a composicao do evento
				
				For nCompTmp := 1 TO Len(aCompTmp)
					
					If aCompTmp[nCompTmp,1] == cUniAux//Guardo os auxilizares encontrados na composicao
						aAdd(aVetAux,{aCompTmp[nCompTmp,1],aCompTmp[nCompTmp,2],aCompTmp[nCompTmp,3],aCompTmp[nCompTmp,15]})//{AUX,Ordem,Referencia(1o,2o,...),CodTab}
					EndIf
					If aCompTmp[nCompTmp,1] == "PPM"
						cPortEve := aCompTmp[nCompTmp,12]//Porte do evento (1A,1B,...)
					EndIf
					
				Next nCompTmp
				
				If Len(aVetAux) > 0//Monto a matriz de procedimentos cirurgicos com auxiliares
					aAdd(aPrcsCir[2],{BR8->BR8_CODPAD,BR8->BR8_CODPSA,BD6->BD6_CODOPE,BD6->BD6_DATPRO,AllTrim(Replicate("0",nTamFld-Len(AllTrim(cPortEve))) + cPortEve),aClone(aVetAux),BD6->(RECNO())})//{CodPad,CodPro,CodOpe,DatPro,Porte,aVetAux}
					AAdd( aAuxCBHPM,{BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO), BD6->BD6_DATPRO, aClone(aPrcsCir), aClone(aCompTmp), cPortEve})
					aPrcsCir	:= {.F., {}}
					aVetAux	:= {}
				EndIf	
					
			EndIf
		 
			BD6->(dbSkip())
			
		EndDo
		
		If !(empTy(aAuxCBHPM))
			ASORT(aAuxCBHPM, , , { | x,y | x[5] > y[5] } )
		EndIf
	EndIf
Endif
	
//-------------------------------------------------
// Tratamento para Movimentacao...
//-------------------------------------------------
	If cTipo == MUDFASGUIA
       //-------------------------------------------------
       // Guarda indice selecionado pelo usuario para restaurar no final
       //-------------------------------------------------
		nIndMudFas := &(cAlias+"->(IndexOrd()) ")
		nRecMudFas := &(cAlias+"->(Recno()) ")

		cChaveGui := &(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMERO+"+cAlias+"_ORIMOV)")
       //-------------------------------------------------
       // Executa funcao generica para validar a guia...
       //-------------------------------------------------
		If lReanaliza
			aRet    	:= PLSA720VMF(lAutori,dDatPro,cAlias,cChaveGui,cAliasPri,;
				cLocalExec,cTipoGuia,cGuiRel,lHelp,lSolicit,;
				cChaveLib,lNegProPac,lGetCri,cTipoGuia,lRecGlo)
			aRetAux 	:= aRet[1]
			cNivel  	:= aRet[2]
          //-------------------------------------------------
          // Caso haja critica verifica se vai para conferencia ou continuar como dig.
          //-------------------------------------------------
			If !lSolicit .And. ! aRetAux[1]
				cNextFase := CONFERENC
	         //---------------------------------------------
	         //analisar se houve erro controlado, se for o caso a proxima fase nao sera atribuido e sim continuara em digitacao
	         //---------------------------------------------
				If Len(aRetAux) >= 2 .And. Ascan(aRetAux[2],{ |x| x[1] == __aCdCri032[1]}) > 0
					cNextFase := DIGITACAO
		        //---------------------------------------------
		        //Gravar as criticas
		        //---------------------------------------------
					If lHelp .And. ! lAutori
						PLSXCRIGUI(aRetAux[2],"1",cNivel,BCL->BCL_ALIAS,STR0021) //"CRITICAS DE INTEGRIDADE!!! A MUDANCA DE FASE NAO PODE SER FEITA"
					EndIf
				EndIf
			Else
	         //---------------------------------------------
	         //nao houve critica passar para pronta
	         //---------------------------------------------
				If cTipoGuia == G_REEMBOLSO .AND. !lProtoc//Reembolso 06-04
					cNextFase := FATURADA
				Else
					cNextFase := PRONTA
				EndIf //06-04
			EndIf
		Else
			If cTipoGuia == G_REEMBOLSO .AND. !lProtoc//reembolso
				cNextFase  := FATURADA
			Else
				cNextFase := PRONTA
			EndIf
		EndIf
       //------------------------------------------------
       // Verifica se tem critica que faz a glosa automatica
       // e coloca como pronta
       //------------------------------------------------
		If !lSolicit .and. BD6->( FieldPos("BD6_ENVCON") ) > 0 .And. BD6->BD6_ENVCON <> '1' .And. Len( aRetAux ) >= 2 .And. Len( aRetAux[2] ) > 0

			For nI := 1 To Len( aRetAux[2] )
				If !Empty(aRetAux[2,nI,1])

					If __aCdCri097[1] == aRetAux[2,nI,1]
						lValido   := .T.
					Else
						lValido   := .F.
					  //-------------------------------------------------
					  //| For para acerto														  					|
					  //-------------------------------------------------
						If ValType(aVolBD7) == 'A'
							For nJ := 1 To Len(aVolBD7)
							  //-------------------------------------------------
							  //| Alimenta variaveis													  					|
							  //-------------------------------------------------
								cChaveBD6 := aVolBD7[nJ,1]
								nRecVBD7  := aVolBD7[nJ,2]
								nVlrTxPg  := aVolBD7[nJ,3]
							  //-------------------------------------------------
							  //| Posiciona																  					|
							  //-------------------------------------------------
								BD7->( DbGoTo(nRecVBD7) )
							  //-------------------------------------------------
							  //| Ajusta valores														  					|
							  //-------------------------------------------------
								BD7->( RecLock("BD7",.F.) )
								BD7->BD7_VLTXPG := nVlrTxPg
								BD7->BD7_VLRPAG := BD7->BD7_VLRPAG + nVlrTxPg
								BD7->BD7_VLRGLO := BD7->BD7_VLRGLO - nVlrTxPg
								BD7->( MsUnLock() )
							Next
						  //-------------------------------------------------
						  //| Ajusta o valor do BD6													  				|
						  //-------------------------------------------------
							If Len(aVolBD7) > 0
								PLSTOTGUI(cChaveBD6)
							EndIf
						EndIf
						Exit
					EndIf
				EndIf
			Next
		EndIf
       //-------------------------------------------------
       // Coloca como pronta
       //-------------------------------------------------
		If lValido
			cNextFase := PRONTA
		EndIf
	   //----------------------------------------------
	   // Parcelamento de Co-Participacao ...
	   //----------------------------------------------
		If &(cAlias)->(FieldPos(cAlias+"_PARCOP")) > 0 .and. &(cAlias)->(FieldPos(cAlias+"_NPARCE")) > 0 .and. &(cAlias+"->"+cAlias+"_PARCOP") == "1" .and. &(cAlias+"->"+cAlias+"_NPARCE") > 0

			PLSPARCOP(cTipo,cNextFase,cChaveGui,cMatricUsr)
		//
		Endif
       //-------------------------------------------------
       // Inicia transacao se mudanca de fase foi aceita...
       //-------------------------------------------------
		If &(cAlias+"->"+cAlias+"_FASE") <> cNextFase .Or. lValido
			PLSA720GMF(cNextFase,cCpoFase,If(!aRetAux[1],aRetAux[2],{}),lAutori,cAlias,cChaveGui,lValido,lPagAto)
		Endif
       //-------------------------------------------------
       // Restaura indice e posicao selecionada pelo usuario
       //-------------------------------------------------
		&(cAlias+"->(DbSetOrder("+Str(nIndMudFas)+")) ")
		&(cAlias+"->(DbGoTo("+Str(nRecMudFas)+")) ")

// Tratamento para PEGS
//-------------------------------------------------
	ElseIf cTipo == MUDFASEPEG

		aFiltro     	:= aPar[18]
		cNameUser	:= If(Len(aPar)>=27,aPar[27],"")
		nTotEventos	:= If(Len(aPar)>=24,aPar[24],0)
		aThreads    	:= If(Len(aPar)>=25,aPar[25],{})
		nCont       	:= If(Len(aPar)>=26,aPar[26],0)
       //-------------------------------------------------
       // Navega por todo os lancamentos do PEG...
       //-------------------------------------------------
		cSQL := "SELECT "+RetSQLName(cAliasPri)+".R_E_C_N_O_ AS REG FROM "+RetSQLName(cAliasPri)+","+cNameBAU+" WHERE "
		cSQL += cAliasPri+"_FILIAL = '"+xFilial(cAliasPri)+"' AND "
		cSQL += cAliasPri+"_CODOPE = '"+BCI->BCI_CODOPE+"' AND "
		cSQL += cAliasPri+"_CODLDP = '"+BCI->BCI_CODLDP+"' AND "
		cSQL += cAliasPri+"_CODPEG = '"+BCI->BCI_CODPEG+"' AND "
		cSQL += "( "+cAliasPri+"_FASE = '1' ) AND "
		cSQL += "( "+cAliasPri+"_SITUAC = '1' ) AND "
		If Len(aFiltro) >=2
			cSQL += "( "+cAliasPri+"_CODOPE >= '"+aFiltro[1]+"' AND "+cAliasPri+"_CODOPE <= '"+aFiltro[2]+"' ) AND "
		Endif

		If Len(aFiltro) >=4
			cSQL += "( "+cAliasPri+"_CODEMP >= '"+aFiltro[3]+"' AND "+cAliasPri+"_CODEMP <= '"+aFiltro[4]+"' ) AND "
		Endif

		If Len(aFiltro) >=6
			cSQL += "( "+cAliasPri+"_CONEMP >= '"+aFiltro[5]+"' AND "+cAliasPri+"_CONEMP <= '"+aFiltro[6]+"' ) AND "
		Endif

		If Len(aFiltro) >=8
			cSQL += "( "+cAliasPri+"_SUBCON >= '"+aFiltro[7]+"' AND "+cAliasPri+"_SUBCON <= '"+aFiltro[8]+"' ) AND "
		Endif

		If Len(aFiltro) >=14
			cSQL += "( "+cAliasPri+"_LOCAL >= '"+aFiltro[13]+"' AND "+cAliasPri+"_LOCAL <= '"+aFiltro[14]+"' ) AND "
		Endif
		If &(cAliasPri)->(FieldPos(cAliasPri+"_DTALTA")) > 0
			cSQL += cAliasPri+"_DTALTA <> '"+Space(8)+"' AND "
		Endif

		If &(cAliasPri)->(FieldPos(cAliasPri+"_STAFAT")) > 0
			cSQL += cAliasPri+"_STAFAT <> '0' AND "
		Endif
		If Len(aFiltro) >= 15 .And. ! Empty(Alltrim(aFiltro[15]))
			cSQL += PLSQINSQL(cAliasPri,Alltrim(aFiltro[15]))
		Endif
		cSQL += RetSQLName(cAliasPri)+".D_E_L_E_T_ = ' ' AND "

		cSQL += "BAU_FILIAL = '"+cFilBAU+"' AND "
		cSQL += "BAU_CODIGO = "+cAliasPri+"_CODRDA AND "
		If Len(aFiltro) >=17 .And. BAU->(FieldPos("BAU_GRPPAG")) > 0
			cSQL += "( BAU_GRPPAG >= '"+aFiltro[17]+"' AND BAU_GRPPAG <= '"+aFiltro[18]+"' ) AND "
		Endif
       //-------------------------------------------------
       // Verifica data de/ate do evento caso a rotina seja chamada pelo PLSA475
       //-------------------------------------------------
		If ValType(aPLS475) == "A" .and. aPLS475[1]
			cSQL += cAliasPri+"_DATPRO >= '"+DtoS(aPLS475[2])+"' AND " + cAliasPri+"_DATPRO <= '"+DtoS(aPLS475[3])+"' AND "
		EndIf
		cSQL += cNameBAU+".D_E_L_E_T_ = ' '"
		cSQL += "ORDER BY "+cAliasPri+"_FILIAL, "+cAliasPri+"_CODOPE, "+cAliasPri+"_CODLDP, "+cAliasPri+"_CODPEG, "+cAliasPri+"_FASE, "
		IF GetNewPar("MV_PLSDTMF", "0") == "1"	//	Ordem para processar a Mudança de Fase
			cSQL += cAliasPri+"_DATPRO, "+cAliasPri+"_NUMERO"	//	Data + Número
		ELSE
			cSQL += cAliasPri+"_NUMERO, "+cAliasPri+"_DATPRO"	//	Número + Data
		ENDIF
		PLSQuery(cSQL,"TrbFase")

		While ! TrbFase->(Eof())
             //-------------------------------------------------
             // Posicione no registro...
             //-------------------------------------------------
			DbSelectArea(cAliasPri)
			DbGoTo(TrbFase->REG)

			cChaveGui  := &(cAliasPri+"->("+cAliasPri+"_CODOPE+"+cAliasPri+"_CODLDP+"+cAliasPri+"_CODPEG+"+cAliasPri+"_NUMERO+"+cAliasPri+"_ORIMOV)")
             //-------------------------------------------------
             // Ponto de entrada p bypassar uma nota com base em regra especifica
             // no processo de mudar a peg de uma PEG/Lote de Pegs
             //-------------------------------------------------
			If ExistBlock("PLS720VF")
				If ! ExecBlock("PLS720VF",.F.,.F.,{cAliasPri,cNameUser})
					If Len(aThreads) > 0 .And. nCont > 0 .And. nTotEventos > 0
						PLSATUVGL(aThreads,nCont,nTotEventos,"2",&(cAliasPri+"->"+cAliasPri+"_QTDEVE"),"PLS720VF",cAliasPri,cChaveGui)
					Endif
					TrbFase->(DbSkip())
					Loop
				Endif
			Endif

			If &(cAliasPri)->(FieldPos(cAliasPri+"_DTALTA")) > 0 .And. Empty(&(cAliasPri+"->"+cAliasPri+"_DTALTA"))
				If Len(aThreads) > 0 .And. nCont > 0 .And. nTotEventos > 0
					PLSATUVGL(aThreads,nCont,nTotEventos,"2",&(cAliasPri+"->"+cAliasPri+"_QTDEVE"),"DTALTA",cAliasPri,cChaveGui)
				Endif
				TrbFase->(DbSkip())
				Loop
			Endif
		//-------------------------------------------------
		// Executa funcao generica para validar a guia...
		//-------------------------------------------------
			aRet    := PLSA720VMF(lAutori,&(cAliasPri+"->"+cAliasPri+"_DATPRO"),cAlias,cChaveGui,cAliasPri,;
				cLocalExec,cTipoGuia,cGuiRel,lHelp,lSolicit,;
				cChaveLib)

			aRetAux := aRet[1]
			cNivel  := aRet[2]

			If  ! aRetAux[1] .And. Len(aRetAux) >= 2 .And. aRetAux[2,1,1] == "540"
				If Len(aThreads) > 0 .And. nCont > 0 .And. nTotEventos > 0
					PLSATUVGL(aThreads,nCont,nTotEventos,"2",&(cAliasPri+"->"+cAliasPri+"_QTDEVE"),"PLSA720VMF "+IF(Len(aRetAux)>=3,aRetAux[3,1,2],""),cAliasPri,cChaveGui)
				Endif
			Else
				If Len(aThreads) > 0 .And. nCont > 0 .And. nTotEventos > 0
					PLSATUVGL(aThreads,nCont,nTotEventos,"1",&(cAliasPri+"->"+cAliasPri+"_QTDEVE"),"PLSA720MF",cAliasPri,cChaveGui)
				Endif
			Endif

			If ! aRetAux[1]
				aRetAux := {.F.,"",aRetAux[2]}
			Else
				aRetAux := {.T.,cNextFase,{}}
			Endif
             //-------------------------------------------------
             // Caso haja critica verifica se vai para conferencia ou continuar como dig.
             //-------------------------------------------------
			If ! aRetAux[1]
				aadd(aCritPEG,{cChaveGui,aRetAux})

				If Len(aRetAux) >= 3 .And. Ascan(aRetAux[3],{ |x| x[1] == __aCdCri032[1]}) > 0
					cNextFase := DIGITACAO
				Else
					cNextFase := CONFERENC
				Endif
			Else
				cNextFase := PRONTA
			Endif
       	   	 //----------------------------------------------
		   	 // Parcelamento de Co-Participacao ...
		   	 //----------------------------------------------
			If !(cTipoGuia $ G_SOL_INTER+"|"+G_RES_INTER +"|"+G_HONORARIO) .And. lBD5_PARCOP .And. lBD5_NPARCE .And. BD5->BD5_PARCOP == "1" .And. BD5->BD5_NPARCE > 0
				PLSPARCOP(cTipo,cNextFase,cChaveGui,cMatricUsr)
			Endif

			If cNextFase $ CONFERENC
				nMovCri ++
			ElseIf cNextFase == PRONTA
				nMovMud ++
			ElseIf cNextFase == DIGITACAO
				nMovErro ++
			Endif
             //-------------------------------------------------
             // Inicia transacao se mudanca de fase foi aceita...
             //-------------------------------------------------
			If &(cAliasPri+"->"+cAliasPri+"_FASE") <> cNextFase
				PLSA720GMF(cNextFase,cCpoFase,aRetAux[3],lAutori,cAliasPri,cChaveGui)
			Endif

			TrbFase->(DbSkip())
		EndDo

		TrbFase->(DbCloseArea())
		RestArea(aArea)
       //-------------------------------------------------
       // Trata o PEG...
       //-------------------------------------------------
		If nMovCri > 0 .Or. nMovMud > 0 .Or. nMovErro > 0

			If lHelp
				If nMovCri == 0 .And. nMovErro == 0
					MsgInfo(STR0022) //"Mudanca de Fase do PEG concluida com sucesso"
				Else
					MsgInfo(STR0023+Chr(13)+Chr(13)+; //"Mudanca de Fase do PEG nao concluida completamente"
					STR0024+Str(nMovMud)+Chr(13)+Chr(13)+; //"Movimentos com fase pronto "
					STR0025+Str(nMovCri)+Chr(13)+Chr(13)+; //"Movimentos com fase conferencia "
					STR0026+Str(nMovErro)) //"Movimentos com erro controlado de integridade "

				Endif
			Endif
		ElseIf lHelp .AND. PLChkPEG(cAlias)
			Help("",1,"PLSA720MF")
		Endif
//-------------------------------------------------
// Tratamento para somente mudar a fase...
//-------------------------------------------------
	ElseIf cTipo == RETORNAFASE
	
		aFiltro     	:= aPar[18]
	   //-------------------------------------------------
       // Navega por todo os lancamentos do PEG...
       //-------------------------------------------------
		cSQL := "SELECT "+RetSQLName(cAliasPri)+".R_E_C_N_O_ AS REG FROM "+RetSQLName(cAliasPri)+","+cNameBAU+" WHERE "
		cSQL += cAliasPri+"_FILIAL = '"+xFilial(cAliasPri)+"' AND "
		cSQL += cAliasPri+"_CODOPE = '"+BCI->BCI_CODOPE+"' AND "
		cSQL += cAliasPri+"_CODLDP = '"+BCI->BCI_CODLDP+"' AND "
		cSQL += cAliasPri+"_CODPEG = '"+BCI->BCI_CODPEG+"' AND "
		If IsInCallStack("PLSA500") .OR. FunName() == "RPC"// ESTA VINDO A MUDANÇA DE FASE POR gUIA Ou quando altera uma guia no digitação offline, no portal
			cSQL += cAliasPri+"_NUMERO = '"+&(cAlias+"->("+cAlias+"_NUMERO"+')')+"' AND "	
		Endif 
		
		cSQL += "( "+cAliasPri+"_SITUAC = '1' ) AND "
		cSQL += " ( " + cAliasPri + "_FASE IN ('3','2')) AND "
		If Len(aFiltro) >=2
			cSQL += "( "+cAliasPri+"_CODOPE >= '"+aFiltro[1]+"' AND "+cAliasPri+"_CODOPE <= '"+aFiltro[2]+"' ) AND "
		Endif

		If Len(aFiltro) >=4
			cSQL += "( "+cAliasPri+"_CODEMP >= '"+aFiltro[3]+"' AND "+cAliasPri+"_CODEMP <= '"+aFiltro[4]+"' ) AND "
		Endif

		If Len(aFiltro) >=6
			cSQL += "( "+cAliasPri+"_CONEMP >= '"+aFiltro[5]+"' AND "+cAliasPri+"_CONEMP <= '"+aFiltro[6]+"' ) AND "
		Endif

		If Len(aFiltro) >=8
			cSQL += "( "+cAliasPri+"_SUBCON >= '"+aFiltro[7]+"' AND "+cAliasPri+"_SUBCON <= '"+aFiltro[8]+"' ) AND "
		Endif

		If Len(aFiltro) >=14
			cSQL += "( "+cAliasPri+"_LOCAL >= '"+aFiltro[13]+"' AND "+cAliasPri+"_LOCAL <= '"+aFiltro[14]+"' ) AND "
		Endif
		If &(cAliasPri)->(FieldPos(cAliasPri+"_DTALTA")) > 0
			cSQL += cAliasPri+"_DTALTA <> '"+Space(8)+"' AND "
		Endif

		If &(cAliasPri)->(FieldPos(cAliasPri+"_STAFAT")) > 0
			cSQL += cAliasPri+"_STAFAT <> '0' AND "
		Endif
		If Len(aFiltro) >= 15 .And. ! Empty(Alltrim(aFiltro[15]))
			cSQL += PLSQINSQL(cAliasPri,Alltrim(aFiltro[15]))
		Endif
		cSQL += RetSQLName(cAliasPri)+".D_E_L_E_T_ = ' ' AND "

		cSQL += "BAU_FILIAL = '"+cFilBAU+"' AND "
		cSQL += "BAU_CODIGO = "+cAliasPri+"_CODRDA AND "
		If Len(aFiltro) >=17 .And. BAU->(FieldPos("BAU_GRPPAG")) > 0
			cSQL += "( BAU_GRPPAG >= '"+aFiltro[17]+"' AND BAU_GRPPAG <= '"+aFiltro[18]+"' ) AND "
		Endif
       //-------------------------------------------------
       // Verifica data de/ate do evento caso a rotina seja chamada pelo PLSA475
       //-------------------------------------------------
		If ValType(aPLS475) == "A" .and. aPLS475[1]
			cSQL += cAliasPri+"_DATPRO >= '"+DtoS(aPLS475[2])+"' AND " + cAliasPri+"_DATPRO <= '"+DtoS(aPLS475[3])+"' AND "
		EndIf
		cSQL += cNameBAU+".D_E_L_E_T_ = ' '"
		cSQL += "ORDER BY "+cAliasPri+"_FILIAL, "+cAliasPri+"_CODOPE, "+cAliasPri+"_CODLDP, "+cAliasPri+"_CODPEG, "+cAliasPri+"_FASE, "
		IF GetNewPar("MV_PLSDTMF", "0") == "1"	//	Ordem para processar a Mudança de Fase
			cSQL += cAliasPri+"_DATPRO, "+cAliasPri+"_NUMERO"	//	Data + Número
		ELSE
			cSQL += cAliasPri+"_NUMERO, "+cAliasPri+"_DATPRO"	//	Número + Data
		ENDIF
		PLSQuery(cSQL,"TrbFase")

		While ! TrbFase->(Eof())
             //-------------------------------------------------
             // Posicione no registro...
             //-------------------------------------------------
			DbSelectArea(cAliasPri)
			DbGoTo(TrbFase->REG)
			
			cAlias := cAliasPri
	
		cChaveGui  := &(cAlias+"->("+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG+"+cAlias+"_NUMERO+"+cAlias+"_ORIMOV)")
		DbSelectArea(cAlias)
		If !lProcRev
			RecLock(cAlias,.F.)
			&(cAlias+"->"+cAlias+"_FASE") := cNextFase
			If cNextFase == PRONTA
				If &(cAlias+"->(FieldPos('"+cAlias+"_DTANAL'"+"))") > 0
					&(cAlias+"->"+cAlias+"_DTANAL") := dDataBase		//Data da mudanca de fase da guia
				Endif
				If BDX->BDX_VLRGLO == 0 .AND. &(cAlias+"->"+cAlias+"_VLRGLO") > 0
					&(cAlias+"->"+cAlias+"_VLRGLO") := 0
				Endif
			EndIf
			If cNextFase == DIGITACAO
				If BCI->(FieldPos('BCI_CODGLO')) > 0
					BCI->(RecLock("BCI",.F.))
					BCI->BCI_CODGLO := ""
					BCI->BCI_VLRGLO := 0
					BCI->(MsUnLock())
				EndIf
				If &(cAlias+"->(FieldPos('"+cAlias+"_CODGLO'"+"))") > 0
					&(cAlias+"->"+cAlias+"_CODGLO") := ""
				Endif
				If &(cAlias+"->(FieldPos('"+cAlias+"_DTANAL'"+"))") > 0
					&(cAlias+"->"+cAlias+"_DTANAL") := StoD("")		//Data da mudanca de fase da guia
				Endif
				&(cAlias+"->"+cAlias+"_VLRPAG") := 0
				&(cAlias+"->"+cAlias+"_VLRGLO") := 0
				&(cAlias+"->"+cAlias+"_VLRBPR") := 0
				&(cAlias+"->"+cAlias+"_VLRMAN") := 0
				&(cAlias+"->"+cAlias+"_VLRPF")  := 0
				&(cAlias+"->"+cAlias+"_VLRBPF") := 0
				&(cAlias+"->"+cAlias+"_VLRTPF") := 0
				&(cAlias+"->"+cAlias+"_VLRTAD") := 0

			Endif
			MsUnLock()
		Endif
		lDoppler := .F.

		BD6->(DbSetOrder(1))
		If BD6->(MsSeek(xFilial("BD6")+cChaveGui))
			While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == xFilial("BD6")+cChaveGui
				//TODO - Revisar regra Para que não deixe de atualizar a fase dos demais itens que não tem glosa
				/*	if len(aSequen) > 0
						lAchou := .F.
						For nInd := 1 To Len(aSequen)
							if aSequen[nInd] = BD6->BD6_SEQUEN
								lAchou := .T.
								exit //Achou o primeiro, sai do looping
							endif
						Next nInd
						
						if !lAchou	
							BD6->(DbSkip())
							loop
						endif
					endif*/
					
				If nIndRecBD6 <> 0 .and. nIndRecBD6 <> BD6->(Recno())
					BD6->(DbSkip())
					loop
				Endif

				nVlrPagLiq := 0
				cCodTabSlv := BD6->BD6_CODTAB

				If      cNextFase == PRONTA .And. !lProcRev
					BD6->(RecLock("BD6",.F.))
					BD6->BD6_FASE   := cNextFase
					If lBD6_DTANAL
						BD6->BD6_DTANAL := dDataBase	//Data da mudanca de fase da guia
					Endif
					BD6->(MsUnLock())
				ElseIf  cNextFase == DIGITACAO

					BD6->(RecLock("BD6",.F.))
					BD6->BD6_FASE   := cNextFase
					If lBD6_DTANAL
						BD6->BD6_DTANAL := StoD("")		//Data da mudanca de fase da guia
					Endif
					BD6->BD6_VLRPAG := 0
					BD6->BD6_VLRMAN := 0
					BD6->BD6_VLRGLO := 0
					BD6->BD6_VLRBPR := 0
					BD6->BD6_VLRPF  := 0
					BD6->BD6_VLRBPF := 0
					BD6->BD6_PERTAD := 0
					BD6->BD6_PERHES := 0
					BD6->BD6_VLRTAD := 0
					BD6->BD6_VLRTPF := 0
					BD6->BD6_ALIAPF := ""
					BD6->BD6_PERCOP := 0
					BD6->BD6_TPPF   := ""
					BD6->BD6_CODTAB := ""

					If lBD6_MAJORA
						BD6->BD6_MAJORA := 0
					Endif

					If lBD6_PERDES
						BD6->BD6_PERDES := 0
						BD6->BD6_VLRDES := 0
						BD6->BD6_TABDES := ""
					Endif

					If lBD6_CHVNIV
						BD6->BD6_CHVNIV := ""
					Endif

					If lBD6_NIVAUT
						BD6->BD6_NIVAUT := ""
					Endif

					If lBD6_CDTBRC
						BD6->BD6_CDTBRC := ""
					Endif

					BD6->BD6_ALIATB := ""

					If lBD6_PAGRDA .And. lBD6_VRPRDA
						BD6->BD6_PAGRDA := ""
						BD6->BD6_VRPRDA := 0
					Endif

					If lBD6_VLTXPG
						BD6->BD6_VLTXPG := 0
					Endif

					If lBD6_BLOCPA .And. lBD6_DESBPF .And. BD6->BD6_BLOCPA == "1" .And. AllTrim(BD6->BD6_DESBPF) == cMsgGloCB
						BD6->BD6_BLOCPA := ""
						BD6->BD6_DESBPF := ""
					Endif

					If lBD6_CONSFR
						If  lBD6_F_VLPF
							BD6->BD6_F_VLPF := 0
						Endif
						BD6->BD6_CONSFR := "0"
						BD6->BD6_F_VLOR := 0
						BD6->BD6_F_VFRA := 0
						BD6->BD6_F_PPER := 0
						BD6->BD6_F_TXOR := 0
						BD6->BD6_F_TOOR := 0
						BD6->BD6_F_POTX := 0
					Endif

					If lBD6_CNTCOP
						BD6->BD6_CNTCOP := ""
					Endif
					If BD6->BD6_MOTBPG==__aCdCri110[1]
						BD6->BD6_BLOPAG := "0"
						BD6->BD6_ENVCON := "0"
						BD6->BD6_MOTBPG := ""
						BD6->BD6_DESBPG := ""

						BD7->(dbSetOrder(1))
						If BD7->(dbSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))

							While !BD7->(Eof()) .And. BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)==;
									BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

								If BD7->BD7_BLOPAG == '1' .And. Empty(BD7->BD7_MOTBLO)
									BD7->(RecLock("BD7",.F.))
									BD7->BD7_BLOPAG := "0"
									BD7->BD7_MOTBLO := ""
									BD7->BD7_DESBLO := ""
									BD7->(MsUnlock())
								EndIf

								BD7->(dbSkip())
							EndDo

						EndIf
					EndIf
					AnalisaBlo("0")

					BD6->(MsUnLock()) //digitacao
                       //-------------------------------------------------
                       // Ponto de Entrada retorno de fase
                       //-------------------------------------------------
					If ExistBlock("PLRFASBD6")
						ExecBlock("PLRFASBD6",.F.,.F.,{BD6 ->(Recno())})
					Endif
				Endif

				If cNextFase == PRONTA .or. lProcRev

					nPercGlo := 0

					//coloquei esse !lprocrev aqui pois na revalorizacao eu nao tenho o dado* no array aItensGlo (*Parametro novo que indica se foi analisado pela crítica (1-Procedimento 2-Crítica))
					lRet := !lProcRev .and. (aScan(aItensGlo, {|x| x[1] == BD6->BD6_SEQUEN .And. IIf(Len(x) > 7, x[8] == "2",.F.)}) > 0)

					If !lRet
						nPos := Ascan(aItensGlo,{ |x| x[1] == BD6->BD6_SEQUEN })
							/*If nPos > 0 
								If Len(aItensGlo[nPos]) > 10
									nPos := Ascan(aItensGlo,{ |x| x[1]+x[11] == BD6->BD6_SEQUEN+BD6->BD6_NUMERO })	
								Endif
							Endif*/
						If nPos > 0
							If !lProcRev
								//Nao colocar round em funcao de em valores grandes com glsoas pequenas
								//exemplo 100.000 glosando 15,00 o percentual de glosa deve ter varias decimais para
								//o correto funcionamento do calculo
								nPercGlo  := (aItensGlo[nPos,3]*100)/BD6->BD6_VLRMAN //Base de Pagamento
							Else
								//Nao colocar round em funcao de em valores grandes com glsoas pequenas
								//exemplo 100.000 glosando 15,00 o percentual de glosa deve ter varias decimais para
								//o correto funcionamento do calculo
								nPercGlo  := (aItensGlo[nPos,3]*100)/aItensGlo[nPos,6] //Base de Pagamento
								nVlrMan   := aItensGlo[nPos,6]

								If Len(aItensGlo[nPos]) >= 12 .and. aItensGlo[nPos][7] == "1"
									nPercGlo := If(VALTYPE(aItensGlo[nPos][12]) == "C", VAL(aItensGlo[nPos][12]), aItensGlo[nPos][12])
								Endif
							Endif
							If Len(aItensGlo[nPos]) >= 5 .And. lBD7_VTXPAP
								nPerGloTx := aItensGlo[nPos,5] //Valor da Diferenca entre TX (BDX_VLRGTX)
							EndIf

							If Len(aItensGlo[nPos]) >= 4 .And. lBD7_VLTXPG //BDX_GLTXPG = "1" Glosa Tx Pagamento
								cRetTx := aItensGlo[nPos,4]
							EndIf
						Else
							nPercGlo  := 0
							nPerGloTx := 0
						Endif
					EndIf
				Else
					nPercGlo  := 0
					nPerGloTx := 0
				Endif

				If cNextFase == PRONTA .And. nPercGlo == 100 .And. GetNewPar("MV_PLSGCGP","0") == "1"
					BD6->(RecLock("BD6",.F.))
					If lBD6_BLOCPA
						BD6->BD6_BLOCPA := "1"
					Endif

					If lBD6_DESBPF
						BD6->BD6_DESBPF := cMsgGloCB
					Endif
					BD6->(MsUnLock())
				Endif

				lDoppler   := ProcDop(BD6->BD6_CODPAD,BD6->BD6_CODPRO,cCodTabSlv)

				nSomGloBD7 := 0

				BD7->( DbSetOrder(1) )
				If BD7->(MsSeek(xFilial("BD7")+cChaveGui+BD6->BD6_SEQUEN))
					While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == xFilial("BD7")+cChaveGui+BD6->BD6_SEQUEN

						If cNextFase == DIGITACAO
							If ! lDoppler
								BD7->(RecLock("BD7",.F.))
								BD7->BD7_VLRPAG := 0
								BD7->BD7_VLRMAN := 0
								BD7->BD7_VLRBPR := 0
								BD7->BD7_VLRGLO := 0
								BD7->BD7_COEFUT := 0
								BD7->BD7_PERCEN := 0
								BD7->BD7_ALIAUS := ""
								BD7->BD7_VLRTPF := 0
								BD7->BD7_COEFPF := 0
								BD7->BD7_TPCOPF := ""
								BD7->BD7_PERPF  := 0
								BD7->BD7_ALIPF  := ""
								BD7->BD7_FTMTPF := 0
								BD7->BD7_FASE   := cNextFase

								If lBD7_DTANAL
									BD7->BD7_DTANAL := StoD("") //Data da mudanca de fase da guia
								EndIf

								BD7->BD7_PDCGAU := 0
								BD7->BD7_VLCGAN := 0
								BD7->BD7_USCGAN := 0
								BD7->BD7_PERHES := 0

								If lBD7_PRCHES
									BD7->BD7_PRCHES := 0
								EndIf

								BD7->BD7_DESCRI := ""
								BD7->BD7_DESERR := ""

								If lBD7_VLRTAD
									BD7->BD7_VLRTAD := 0
								Endif

								If lBD7_CODUNC
									BD7->BD7_CODUNC := ""
								Endif

								If lBD7_RFTDEC
									BD7->BD7_RFTDEC := 0
								Endif

								If lBD7_VLRBPF
									BD7->BD7_VLRBPF := 0
								Endif

								If lBD7_VLTXPG
									BD7->BD7_VLTXPG := 0
								Endif

								If lBD7_VTXPCT
									BD7->BD7_VTXPCT := 0
								Endif

								If lBD7_PRTXPG
									BD7->BD7_PRTXPG := 0
								Endif

								If lBD7_REDCUS .And. BD7->BD7_REDCUS == '1'
									BD7->BD7_REDCUS := '0'
								EndIf

								If lBD7_MAJORA
									BD7->BD7_MAJORA := 0
								Endif
								   //---------------------------------------------
								   // Quantidade gravada na guia de cobranca referente a guia de autorizacao.
								   //---------------------------------------------
								If lBD7_SAGUOR
									nSaGuor 			:= BD7->BD7_SAGUOR
									BD7->BD7_SAGUOR 	:= 0
								EndIf

								BD7->(MsUnLock())
								//---------------------------------------------
								// Quando for retorno de fase verifica se tem que retornar o saldo para a guia de autorizacao
								//---------------------------------------------
								aAreaBD7  := BD7->(GetArea())
								If lLmpCpo
									BD7->(RecLock("BD7",.F.))
									BD7->BD7_BLOPAG := "0"
									BD7->BD7_MOTBLO := ""
									BD7->BD7_DESBLO := ""
									BD7->(MsUnLock())

									BD6->(RecLock("BD6",.F.))
									BD6->BD6_BLOPAG := "0"
									BD6->BD6_MOTBPG := ""
									BD6->BD6_DESBPG := ""
									BD6->BD6_ENVCON := ""
									BD6->(MsUnLock())
								EndIf

								If lBD7_GUIORI .And. lBD7_SALDO
									If BD7->( MsSeek( xFilial("BD7")+BD7->BD7_GUIORI ) )

										cChvGOri := BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)
										BD7->BD7_SALDO += nSaGuor

									EndIf
								EndIf
								//-------------------------------------------------
								// maior saldo
								//-------------------------------------------------
								If lBD7_SALDO
									If BD7->BD7_SALDO > nMaiorSld
										nMaiorSld := BD7->BD7_SALDO
									EndIf
								EndIf

								BD7->( RestArea(aAreaBD7) )
							Else
								BD7->(RecLock("BD7",.F.))
								BD7->(DbDelete())
								BD7->(MsUnLock())
							Endif
						ElseIf cNextFase == PRONTA .Or. lProcRev

							If lRet
								nPercGlo := PlRetPerGl(aItensGlo)
							EndIf

							BD7->(RecLock("BD7",.F.))
							If !lProcRev
								BD7->BD7_FASE := cNextFase
								If lBD7_DTANAL
									BD7->BD7_DTANAL := dDataBase	//Data da mudanca de fase da guia
								Endif
							Endif
							If BD7->BD7_BLOPAG == "1"
								BD7->(MsUnlock())
								BD7->(DbSkip())
								Loop
							Endif
								//------------------------------------------------¿
								// Opcao "3-Manter" - Mantem valores ja calculado pelo sistema que
								// estavam em conferencia
								//------------------------------------------------Ù
                                //tive que colocar esse .or. ali pois o array tem o dado em posicoes diferentes, dependendo da situacao !!
							If nPos <> 0 .And. (lProcRev .and. aItensGlo[nPos][8] == '3')// .or. (!lProcRev .and. aItensGlo[nPos][7] == '3'))
								BD7->(MsUnlock())
								BD7->(DbSkip())
								Loop
							EndIf
								//------------------------------------------------¿
								// So vai entrar aqui para alterar o valor da taxa do pagamento quando existir
								// diferenca entre taxa.. a empresa quer reconsidera taxa contratada pq a tx
								// apresentada e menor que a contratada.. OBS. Nao altera o valor de pagamento
								//------------------------------------------------Ù
							If nPos > 0 .And. nPerGloTx > 0 .And. lBD7_VLTXPG
								BD7->BD7_VLTXPG := BD7->BD7_VLTXPG - nPerGloTx
								BD7->BD7_VLRGLO := BD7->BD7_VLRGLO + nPerGloTx
								nSomGloBD7 += BD7->BD7_VLRGLO
							EndIf

							If (nPos > 0 .Or. lRet) .And. nPercGlo > 0 .AND. (nPos > 0 .And. aItensGlo[nPos][7] != '3') //3-Manter
								nOldVlrPag  := BD7->BD7_VLRMAN
									   //------------------------------------------------¿
									   // cRetTx = "1" Foi glosado todo o valor de taxa contratado
									   // retira do valor de pagamento gera a glosa e zera o valor tx de pagamento
									   //------------------------------------------------Ù
								If cRetTx == "1"
									BD7->BD7_VLRPAG := BD7->BD7_VLRPAG-BD7->BD7_VLTXPG
									BD7->BD7_VLRGLO := BD7->BD7_VLTXPG

									nSomGloBD7 += BD7->BD7_VLRGLO
									If lBD7_VLTXPG
										BD7->BD7_VLTXPG := 0
									Endif
								Else
									BD7->BD7_VLRPAG := Round(nOldVlrPag-(nOldVlrPag*nPercGlo)/100,2)
									BD7->BD7_VLRGLO := Round((nOldVlrPag*nPercGlo)/100,2)

									nSomGloBD7 += BD7->BD7_VLRGLO
										   //------------------------------------------------¿
										   // Se o valor for "0" vai ajustar o valor, "2" zera a tx
										   //------------------------------------------------Ù
									If cRetTx == "0"
										If lBD7_VLTXPG
											BD7->BD7_VLTXPG := BD7->BD7_VLTXPG - round((BD7->BD7_VLTXPG*nPercGlo)/100,2)
										Endif
									Else
										BD7->BD7_VLTXPG := 0
									EndIf

								EndIf
							ElseIf (nPos > 0 .Or. lRet) .and. nPercGlo == 0 .And. BD7->BD7_VLRAPR > 0 .And. BD7->BD7_VLRAPR > BD7->BD7_VLRPAG  .AND. (nPos > 0 .And. aItensGlo[nPos][7] != '3')
								If Empty(BD6->BD6_SEQIMP)				//Verifica se trata de PTU
									BD7->BD7_VLRPAG := BD7->BD7_VLRAPR
									BD7->BD7_VLRGLO := 0
									If lBD7_VLTXPG
										BD7->BD7_VLTXPG := BD7->BD7_VLTXPG - round((BD7->BD7_VLTXPG*nPercGlo)/100,2)
									Endif
								Else
									BD7->BD7_VLRPAG := BD7->BD7_VLRAPR*BD6->BD6_QTDPRO
									BD7->BD7_VLRGLO := 0
									If lBD7_VLTXPG
										BD7->BD7_VLTXPG := BD7->BD7_VTXPAP
									Endif
								Endif
							ElseIf nPos > 0 .and. nPercGlo == 0 .And. BD6->BD6_VLRAPR > 0 .And. BD6->BD6_VLRAPR > BD6->BD6_VLRPAG .and. Iif(ValType(aItensGlo[nPos][7] ) == "N",!aItensGlo[nPos][8] == "3",!aItensGlo[nPos][7] == "3")
								If Empty(BD6->BD6_SEQIMP)				//Verifica se trata de PTU
									BD7->BD7_VLRPAG := BD7->BD7_VLRPAG+BD7->BD7_VLRGLO
									BD7->BD7_VLRGLO := 0
									If lBD7_VLTXPG
										BD7->BD7_VLTXPG := BD7->BD7_VLTXPG - round((BD7->BD7_VLTXPG*nPercGlo)/100,2)
									Endif
								Else
									BD7->BD7_VLRPAG := BD7->BD7_VLRPAG+BD7->BD7_VLRGLO
									BD7->BD7_VLRGLO := 0
									If lBD7_VLTXPG
										BD7->BD7_VLTXPG := BD7->BD7_VTXPAP
									Endif
								Endif
                                //ATENCAO, NAO TIRAR ESSE ELSEIF DAQUI - DAHER (03/01/2006)
                                //SE A PESSOA NAO GLOSOU NADA, EU TENHO QUE PAGAR O VALOR BASE
                                //QUALQUER NOVA REGRA DEVE SER ADICIONADA ACIMA DESTE ELSEIF
							ElseIf nPos > 0 .and. nPercGlo == 0
								If Empty(BD6->BD6_SEQIMP)				//Verifica se trata de PTU
									BD7->BD7_VLRPAG := BD7->BD7_VLRMAN-BD7->BD7_VLRGLO // DEVIDO AO BOTAO MANTER

									If ValType(aItensGlo[nPos][7] ) == "N"
										If ValType(aItensGlo[nPos][8] ) == "C" .And. aItensGlo[nPos][8] != '3'
											BD7->BD7_VLRGLO := 0 // DEVIDO AO BOTAO MANTER  TENHO QUE MATER O VALORES
										Else
											If ValType(aItensGlo[nPos][7] ) == "C" .And. aItensGlo[nPos][7] != '3'
												BD7->BD7_VLRGLO := 0
											EndIf

										EndIf
									EndIf
								Else
									BD7->BD7_VLRPAG := BD7->BD7_VLRMAN
									BD7->BD7_VLRGLO := 0
									If lBD7_VLTXPG
										BD7->BD7_VLTXPG := BD7->BD7_VTXPAP
									Endif
								Endif
							Endif
							If BD7->BD7_BLOPAG <> "1" .or. !Empty(BD7->BD7_SEQIMP)
								nVlrPagLiq += BD7->BD7_VLRPAG
							Endif

							BD7->(MsUnLock())
						EndIf

						nRecBD7 := BD7->(Recno())
						BD7->(DbSkip())
					EndDo
				   //-----------------------------------------------
				   // Esta retornando a fase e tem guia principal informada
				   //-----------------------------------------------
					If !Empty(cChvGOri)
					   //-----------------------------------------------
					   // Salva area BD6
					   //-----------------------------------------------
						aAreaBD6 := BD6->( GetArea() )
					   //-------------------------------------------------
					   // Atualiza saldo do bd6 e be2
					   //-------------------------------------------------
						If cAlias == 'BE4'
							PLSATUSS( cChvGOri + BD6->BD6_CODPAD + BD6->BD6_CODPRO ,,,nMaiorSld,"1",.T.,,6)
						Else
							PLSATUSS( cChvGOri + BD6->BD6_CODPAD + BD6->BD6_CODPRO ,,,nMaiorSld,"1",.F.,'',6 )
						EndIf
						nMaiorSld := 0
						BD6->(RestArea(aAreaBD6))
					EndIf
				   //-------------------------------------------------
				   // Atualiza BD6
				   //-------------------------------------------------
					If lRet .And. cNextFase == PRONTA
						BD6->(RecLock("BD6",.F.))
						BD6->BD6_VLRGLO	:= nSomGloBD7
						BD6->BD6_VLRPAG	:= BD6->BD6_VLRMAN-BD6->BD6_VLRGLO
						nPercGlo 		:= nSomGloBD7*100/BD6->BD6_VLRMAN
						BD6->(MsUnlock())
					EndIf
				   //-----------------------------------------------
				   // Ajuste de casas decimais no ultimo BD7 caso o mesmo tenha diferenca de centavos
				   //-----------------------------------------------
					If nPercGlo > 0 .And. cNextFase == PRONTA .And. nRecBD7 > 0
						BD7->(DbGoTo(nRecBD7))
						If !lProcRev
							_nVlrBD6 := (BD6->BD6_VLRMAN * nPercGlo) / 100
						Else
							_nVlrBD6 := (nVlrMan * nPercGlo) / 100
						Endif
					  //-----------------------------------------------
					  // se foi glosado 100% ou mantido a glosa (3-manter) nem entro aqui, na revalorizacao... estava gerando valor negativo
					  //-----------------------------------------------
						If _nVlrBD6 <> nSomGloBD7 .and. !(nPercGlo == 100 .and. lProcRev) .And. (nPos > 0 .And. !lProcRev .and. aItensGlo[nPos][7] != '3' )// .or. (lProcRev .and. aItensGlo[nPos][8] != '3'))
							BD7->(RecLock("BD7",.F.))
							If _nVlrBD6 > nSomGloBD7
								_nDifBD6        := ( _nVlrBD6 - nSomGloBD7 )
								BD7->BD7_VLRGLO := BD7->BD7_VLRGLO + _nDifBD6
								BD7->BD7_VLRPAG := IIF(BD7->BD7_VLRPAG - _nDifBD6 < 0, 0, BD7->BD7_VLRPAG - _nDifBD6)
								BD7->BD7_VLRMAN := BD7->BD7_VLRPAG + BD7->BD7_VLRGLO
							Else
								_nDifBD6        := ( nSomGloBD7 - _nVlrBD6 )
								BD7->BD7_VLRGLO := IIF(BD7->BD7_VLRGLO + _nDifBD6 < 0, 0, BD7->BD7_VLRGLO - _nDifBD6)
								BD7->BD7_VLRPAG := IIF(BD7->BD7_VLRPAG - _nDifBD6 < 0, 0, BD7->BD7_VLRPAG + _nDifBD6)
								BD7->BD7_VLRMAN := BD7->BD7_VLRPAG + BD7->BD7_VLRGLO
							Endif
							BD7->(MsUnLock())
						Endif
					Endif

				Endif

				If cNextFase == PRONTA .and. !lProcRev

					If ExistBlock("PLSCBVPG") .or. lCopPag .Or. lGlosado .And. !IsInCallStack('PLSA500ACT')

						nOrdBD6 := BD6->(IndexOrd())
						nRecBD6 := BD6->(Recno())
						cTipPre := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_TIPPRE")

						If Empty(cTipPre)
							nRecBAU := BAU->(Recno())
							nOrdBAU := BAU->(IndexOrd())

							BAU->(DbSetOrder(1))
							BAU->(MsSeek(xFilial("BAU")+&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CODRDA")))
							cTipPre := BAU->BAU_TIPPRE

							BAU->(DbGoTo(nRecBAU))
							BAU->(DbSetOrder(nOrdBAU))
						Endif

						aRetCobLiq := {.F.}
						If BD6->BD6_QTDAPR > 0 .And. BD6->BD6_QTDAPR < BD6->BD6_QTDPRO
							nQtdPto := BD6->BD6_QTDAPR
						Else
							nQtdPto := BD6->BD6_QTDPRO
						Endif

						If ExistBlock("PLSCBVPG")
							aRetCobLiq := ExecBlock("PLSCBVPG",.F.,.F.,{nVlrPagLiq,If(lVlrACB,BD6->BD6_VLRACB,0),BD6->BD6_CODPAD,BD6->BD6_CODPRO,cTipPre,nQtdPto})
						Endif

						If aRetCobLiq[1] .or. lCopPag .Or. lGlosado .And. !IsInCallStack('PLSA500ACT')

							cSlvChaveGui:=cChaveGui+BD6->BD6_SEQUEN // TRATAMENTO APOS ANLAISE DE GLOSAS PARA CLIENTES QUE TEM MAIS DE 1500 PROCEDIMENTOS SEM ISSO O SISISTEMA GASTA 5 HORAS PARA CONFIRMAR ANALISE DE GLOSA

							PLS720ZCB("1",cSlvChaveGui,BCL->BCL_ALIAS,.T.,.T.)

							PLSA720EVE(BCL->BCL_TIPGUI,BCL->BCL_GUIREL,.F.,;
								&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_ANOPAG"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_MESPAG"),;
								BCL->BCL_ALIAS,cSlvChaveGui,{},cLocalExec,{},.T.,.F.,.T.,,,,,,,,{},{},cChaveLib,,.T.,lRecGlo)
						Endif

						BD6->(DbSetOrder(nOrdBD6))
						BD6->(DbGoTo(nRecBD6))
					Endif
				Endif

				If cNextFase == DIGITACAO .And. lDoppler
					PLS720IBD7(&(cAlias+"->"+cAlias+"_PACOTE"),BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
						BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",BD6->BD6_SEQUEN,;
							BD6->BD6_ORIMOV,BCL->BCL_TIPGUI,BD6->BD6_DATPRO,,,,,,,,{},{})
				Endif

				BD6->(DbSkip())
			Enddo
		Endif
			
			

		If !lProcRev
			PLSTOTGUI(cChaveGui,.T.)

			If ExistBlock("PLS720AG")
				ExecBlock("PLS720AG",.F.,.F.,{cTipoGuia,cLocalExec,cChaveGui,aItensGlo,oBrwIte})
			Endif
		Endif
			
		
	  //----------------------------------------------
	  // Parcelamento de Co-Participacao ...
	  //----------------------------------------------
		If !(cTipoGuia $ G_SOL_INTER+"|"+G_RES_INTER +"|"+G_HONORARIO) .and.((cNextFase == PRONTA .And. (nPercGlo <> 100 .Or. (nPercGlo == 100 .And. GetNewPar("MV_PLSGCGP","0")== "0"))) .Or.;
				(cTipo == "3" .and. cNextFase == DIGITACAO)) .and. lBD5_PARCOP .and. lBD5_NPARCE .and. BD5->BD5_PARCOP == "1" .and. BD5->BD5_NPARCE > 0

			PLSPARCOP(cTipo,cNextFase,cChaveGui,cMatricUsr)

		Endif

		If Existblock("PLS720FIM")
			ExecBlock("PLS720FIM",.F.,.F.,{cTipoGuia,cChaveGui})
		Endif
		
			TrbFase->(DbSkip())
		EndDo
		
		TrbFase->(DbCloseArea())
	
	Endif

	BCL->(DbGoTo(nRecBCL))
	BCL->(DbSetOrder(nOrdBCL))

	//Executo Redução de Custo, caso parâmetro esteja true e a PEG/Guia Pronta e Ativa
	lNLocDig := IIF ( (&(cAlias+"->"+cAlias+"_CODLDP") $ GetNewPar("MV_PLSDIGP","9999")) .OR. (&(cAlias+"->"+cAlias+"_CODLDP") $ IIF(PLSOBRPRDA(&(cAlias+"->"+cAlias+"_CODRDA")),PLSRETLDP(9),GetNewPar("MV_PLSPEGE","0000"))), .T., .F.)

	IF (lRcMF .AND. !lNLocDig .AND. cTipo $ '1,2,3'  ) .AND. BAU->BAU_TPCALC <> "3" //Se paga pelo apresentado, não roda redução de custo
	//o cTipo == 3 é por causa da análise de glosas

		If cTipo == "2" //Quando for mudança de fase de PEG, tme que fazer esse esquema pra olharmos todas as guias até achar uma Ativa/Pronta
						  //Se não o redutor pode dar ruim (ou não ser executado, ou ser executado sem ter guias pra reduzir)
			If cAlias == "BE4"
				BE4->(DbsetOrder(1))
				cChvTipo2 := BE4->(xFilial("BE4")+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG)
				BE4->(dbGotop())
				BE4->(MsSeek(cChvTipo2))
			else
				BD5->(DbSetOrder(1))
				cChvTipo2 := BD5->(xFilial("BD5")+BD5_CODOPE+BD5_CODLDP+BD5_CODPEG)
				BD5->(DbGoTop())
				BD5->(MsSeek(cChvTipo2))
			EndIf	
		EndIf
		
		If cTipo <> "2" //Por guia / análise de glosa vai cair aqui
			If (&(cAlias+"->"+cAlias+"_FASE") == "3") .AND. (&(cAlias+"->"+cAlias+"_SITUAC") == "1")
				aAdd(aInfRed, { &(cAlias+"->"+cAlias+"_CODRDA") })
				aAdd(aInfRed, { &(cAlias+"->"+cAlias+"_CODOPE") })
				aAdd(aInfRed, { &(cAlias+"->"+cAlias+"_CODEMP") })
				aAdd(aInfRed, { &(cAlias+"->"+cAlias+"_MATRIC") })
				aAdd(aInfRed, { &(cAlias+"->"+cAlias+"_TIPREG") })
				aAdd(aInfRed, { &(cAlias+"->"+cAlias+"_CODPEG") })
				aAdd(aInfRed, { &(cAlias+"->"+cAlias+"_NUMERO") })
				aAdd(aInfRed, { &(cAlias+"->"+cAlias+"_DATPRO") })
				PLSM250Pro("PLSM250   ", .T., "2", aInfRed, .F.)
			EndIf
		else
			//Quando é por PEG, temos que ver se tem pelo menos uma que ficou Ativa e Pronta, quando achamos, daí fazemos o redutor
			While cChvTipo2 == &(cAlias+"->("+cAlias+"_FILIAL+"+cAlias+"_CODOPE+"+cAlias+"_CODLDP+"+cAlias+"_CODPEG)") .AND. !(&(cAlias+"->(EoF())"))
				If (&(cAlias+"->"+cAlias+"_FASE") == "3") .AND. (&(cAlias+"->"+cAlias+"_SITUAC") == "1")

					aAdd(aInfRed, { &(cAlias+"->"+cAlias+"_CODRDA") })
					aAdd(aInfRed, { &(cAlias+"->"+cAlias+"_CODOPE") })
					aAdd(aInfRed, { "" })
					aAdd(aInfRed, { "" })
					aAdd(aInfRed, { "" })
					aAdd(aInfRed, { &(cAlias+"->"+cAlias+"_CODPEG") })
					aAdd(aInfRed, { "" })
					aAdd(aInfRed, { "" })
					PLSM250Pro("PLSM250   ", .T., "2", aInfRed, .F.)
					EXIT
				EndIf
				&(cAlias+"->(DbSkip())")
			EndDo
		EndIf
	endif
	
	If Existblock("PL720FIMMF")
		ExecBlock("PL720FIMMF",.F.,.F.,{cTipoGuia,cChaveGui,cTipo})
	Endif	

Return(aRetAux)

/*/{Protheus.doc} CALCDIACAB
Retorna o total de diárias autorizadas para Internação/Prorrogação
@type function
@author Roberto Arruda
@since 21.09.16
@version 1.0
/*/
function CALCDIACAB(cChavInt)

	Local nQtdDiarias := 0
	Local aArea	:= BE4->(GetArea())
	Local aArea2	:= B4Q->(GetArea())
	//Pesquisando na Tabela de Internação BE4
	BE4->(DbSetOrder(2))
	If BE4->(MsSeek(xFilial("BE4")+cChavInt))
		nQtdDiarias += BE4->BE4_DIASIN //Campo de Total de Diárias Autorizadas
	endif
			
	B4Q->(DbSetOrder(1))
	If B4Q->(MsSeek(xFilial("B4Q")+cChavInt))
		nQtdDiarias += B4Q->B4Q_QTDADA //Campo de Total de Diárias Autorizadas
	endif
	BE4->(RestArea(aArea))
	B4Q->(restArea(aArea2))
return nQtdDiarias

/*/{Protheus.doc} PLSA720VMF
Muda a fase
@type function
@author tuliocesar
@since 13.06.00
@version 1.0
/*/
Function PLSA720VMF(lAutori,dDataPro,cAlias,cChaveGui,cAliasPri,;
		cLocalExec,cTipoGuia,cGuiRel,lMsgProc,lSolicit,;
		cChaveLib,lNegProPac,lGetCri,cTipGuia,lRecGlo)
	LOCAL aArea		    := {}
	LOCAL aAreaBD6 		:= {}
	LOCAL aAreaBD7 		:= {}
	LOCAL nAux          := 0
	LOCAL nInd			:= 0
	LOCAL nAaux  		:= 0
	LOCAL nFor			:= 0
	LOCAL nForL         := 0
	LOCAL nValProc 		:= 0
	LOCAL nValLim  		:= 0
	LOCAL nRecBD6  		:= 0
	LOCAL nForI         := 0
	LOCAL nRegBD6       := 0
	LOCAL nHorIni    	:= 0
	LOCAL nHorGer    	:= 0
	LOCAL nQtdPro		:= 0
	LOCAL nI		 	:= 0
	LOCAL nY		 	:= 0
	LOCAL cTipGLo	 	:= ""
	LOCAL cNivel  		:= ""
	LOCAL cChvNiv 		:= ""
	LOCAL cCodCri		:= ""
	LOCAL cCodVet       := ""
	LOCAL cDesVet       := ""
	LOCAL cValVet       := ""
	LOCAL cNivcRI       := ""
	LOCAL cTipo         := ""
	LOCAL cAteRNA   	:= "0"
	LOCAL cPadInt		:= ""
	LOCAL cPadCon		:= ""
	LOCAL cRegAte		:= ""
	LOCAL cRegInt		:= ""
	LOCAL cGrpInt   	:= ""
	LOCAL cTipAte 		:= ""
	LOCAL cFinAte		:= ""
	LOCAL cSequen       := ""
	LOCAL cOriMov   	:= ""
	LOCAL cRdaEDI    	:= ""
	LOCAL cCodGlo    	:= ""
	LOCAL cFaces	 	:= ""
	LOCAL cDente	 	:= ""
	LOCAL cCodPad       := ""
	LOCAL cCodPro   	:= ""
	LOCAL cAliasCab		:= ""
	LOCAL cChavLib   	:= ""
	LOCAL cEspSol		:= ""
	LOCAL cEspExe		:= ""
	LOCAL cTipPe		:= ""
	LOCAL dDatImp    	:= ctod('')
	LOCAL cArqLog    	:= __PLSFLOGX
	LOCAL lValido   	:= .T.
	LOCAL lVldSalvo     := .F.
	LOCAL lGerarLog  	:= PLSLGPLS()
	LOCAL lErroCont  	:= .F.
	LOCAL aRetAux 		:= {.T.,{},{}}
	LOCAL aRetCom 		:= {}
	LOCAL aDadLim 		:= {}
	LOCAL aAux    		:= {}
	LOCAL aAux2   		:= {}
	LOCAL aRet			:= {}
	LOCAL aMatBD7		:= {}
	LOCAL cQuebGlo    	:= {}
	LOCAL aRetGloAu 	:= {}
	LOCAL aCodsProc 	:= {}
	LOCAL aPartic		:= {}
	LOCAL aDadUsr   	:= {}
	LOCAL aBD6      	:= {}
	LOCAL aSuperRecno 	:= {}
	LOCAL aCriBDX       := {}
	LOCAL aDiarGui   	:= {}
	LOCAL aDiarPre	 	:= {}
	Local lDiarProc     := .F.
	Local lDiarProcPror     := .F.
	Local lDiariaNova	:= .F.
	Local lEncontrouPror := .F.
	Local nDiarAut   	:= 0
	Local nDiarExec 	:= 0
	Local aResDia 		:= {}
	Local aDiarGlo		:= {}
	LOCAL aFaces	 	:= {}
	LOCAL aMatCri		:= {}
	LOCAL aBDXSeAnGl 	:= {.T.,{}}
	LOCAL aQtdBrow	 	:= {}
	LOCAL aRetFx        := {}
	LOCAL aBd7 			:= {}
	LOCAL cGuiJur		:= ""
	LOCAL nj
	LOCAL njy
	LOCAL njx
	LOCAL nPos
	LOCAL aItGeralPac :={}
	LOCAL cCTPRDIA    := GetNewPar("MV_CTPRDIA","4")
	LOCAL lCrit513 		:=.F. // define se caso o array aretcom estivem com a critica 513 o sistema apresentara a critica e tb efetuara os calculos para analise de glosa
	/*VARIAVEIS DE FIELDPOS*/
	LOCAL lBD6_QTDDEN := BD6->(FieldPos("BD6_QTDDEN")) > 0 //BD6
	LOCAL lBD6_NRAOPE := BD6->(FieldPos("BD6_NRAOPE")) > 0
	LOCAL lBD6_NRAEMP := BD6->(FieldPos("BD6_NRAEMP")) > 0
	LOCAL lBD6_PERDES := BD6->(FieldPos("BD6_PERDES")) > 0
	LOCAL lBD6_FADENT := BD6->(FieldPos("BD6_FADENT")) > 0
	LOCAL lBD6_DENREG := BD6->(FieldPos("BD6_DENREG")) > 0
	LOCAL lBD6_RDAEDI := BD6->(FieldPos("BD6_RDAEDI")) > 0
	LOCAL lBD7_ESPSOL := BD7->(FieldPos("BD7_ESPSOL")) > 0 //BD7
	LOCAL lBD7_ESPEXE := BD7->(FieldPos("BD7_ESPEXE")) > 0
	LOCAL lBDX_QTDPRO := BDX->(FieldPos("BDX_QTDPRO")) > 0 //BDX
	LOCAL lBDX_DATPRO := BDX->(FieldPos("BDX_DATPRO")) > 0
	LOCAL lBD6_ESPSOL := BD6->(FieldPos('BD6_ESPSOL')) > 0
	LOCAL lGet			:=.F.
	LOCAL lHabThasMap		:=  GetNewPar("MV_PLTHMP",.F.) //Habilita a criação de array utilizando o objeto HashMap na importação de arquivos TISS e na mudança de fase, assim otimizando tempo de execução.
	LOCAL lBypGlo		:= GetNewPar("MV_PLBYGLO", .F.) .And. GetNewPar("MV_PL790NE","0") == "1"
	LOCAL cTabCrit		:=""
	LOCAL lCritIt		:=.F.
	LOCAL nQtdCri		:= 0
	Local nRecnoRes		:= 0
	Local aAreaAliasX	:= {}
	Local cAuditoria	:= ""
	Local cTpaten		:= ""
	Local aTrb			:= {}
	DEFAULT lMsgProc 	:= .F.
	DEFAULT lSolicit 	:= .F.
	DEFAULT cChaveLib	:= ""
	DEFAULT lNegProPac	:= .F.
	DEFAULT lGetCri		:= .F.
	DEFAULT cTipGuia		:= cTipoGuia
	DEFAULT lRecGlo		:= .F.
	
	If lGerarLOG
		nHorGer := Seconds()
		PlsLogFil("",cArqLog)
		PlsLogFil(STR0027+" ["+cChaveGui+"] Alias ["+cAliasPri+"] LocalExec ["+cLocalExec+"] MV_PLTHMP ["+If(lHabThasMap,"LIGADO","DESLIGADO")+"] MV_PLSREAP ["+If(GetNewPar("MV_PLSREAP",.F.) == .T.,"LIGADO","DESLIGADO")+"] Data/Hora ["+dtoc(Date())+" / "+Time()+"]",cArqLog) //"Log Mudanca de Fase - Chave da Nota"
		PlsLogFil("",cArqLog)
	Endif

	If lGerarLOG
		nHorIni := Seconds()
	Endif

	If cTipoGuia $ G_SOL_INTER+"|"+G_RES_INTER +"|"+G_HONORARIO .And. &(BCL->BCL_ALIAS+"->(FieldPos('"+BCL->BCL_ALIAS+"_GRPINT'))") > 0 .and. &(BCL->BCL_ALIAS+"->(FieldPos('"+BCL->BCL_ALIAS+"_TIPINT'))") > 0
		cGrpInt := &(cAlias+"->"+cAlias+"_GRPINT")+  &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_TIPINT")
	Endif

	If lGerarLog
		PlsLogFil(Space(03)+"-> "+STR0028+" 0,2           -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"analise erro controlado"###"Segundo(s)"
		nHorIni := Seconds()
	Endif

	cOriMov := &(cAlias+"->"+cAlias+"_ORIMOV")

// Guia Juridica.
	If &(cAlias+"->(FieldPos('"+cAlias+"_GUIJUR'))") > 0
		cGuiJur := &(cAlias+"->"+cAlias+"_GUIJUR")
		If cGuiJur == "1"
		// Se a critica estiver desabilitada, despresa o conteudo da guia juridica e realiza as criticas.
			If !PLSPOSGLO(PLSINTPAD(),__aCdCri09Z[1],__aCdCri09Z[2],"1")
				cGuiJur := ""
			Endif
		Endif
	Endif

	If &(BCL->BCL_ALIAS+"->(FieldPos('"+BCL->BCL_ALIAS+"_SEQIMP'))") > 0
		BRJ->(DbSetOrder(1))
		If BRJ->(MsSeek(xFilial("BRJ")+&(cAlias+"->"+cAlias+"_SEQIMP")))
			dDatImp := BRJ->BRJ_DATA
		Endif
	Endif

	If lGerarLog
		PlsLogFil(Space(03)+"-> "+STR0028+" 0,6           -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"analise erro controlado"###"Segundo(s)"
		nHorIni := Seconds()
	Endif

	aSuperRecno := {cAlias,&(cAlias)->(Recno()),{},{}}

	If lGerarLog
		PlsLogFil(Space(03)+"-> "+STR0028+" 0,8           -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"analise erro controlado"###"Segundo(s)"
		nHorIni := Seconds()
	Endif
//-------------------------------------------------
// Posicione no primeiro item
//-------------------------------------------------
	If lGerarLog
		PlsLogFil(Space(03)+"-> "+STR0028+" 1             -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"analise erro controlado"###"Segundo(s)"
		nHorIni := Seconds()
	Endif

	If BD6->(IndexOrd()) <> 1
		BD6->(DbSetOrder(1))
	EndIf
	If BD6->(MsSeek(xFilial("BD6")+cChaveGui))
		nRegBD6 := BD6->(Recno())
	Else
		nRegBD6 := 1
		BD6->(DbGoTo(nRegBD6))
	EndIf

	If lGerarLog
		PlsLogFil(Space(03)+"-> "+STR0028+" 2             -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"analise erro controlado"###"Segundo(s)"
		nHorIni := Seconds()
	Endif

	If 	BR8->(IndexOrd()) <> 1
		BR8->(DbSetOrder(1))
	EndIf
//-------------------------------------------------
// Estou na guia de internacao
//| Busco as diarias pre-autorizadas										 |
//-------------------------------------------------
	If cTipoGuia $ G_SOL_INTER+"|"+G_RES_INTER

	//posiciono na guia de solicitacao
		If &(cAlias+"->(FieldPos('"+cAlias+"_GUIINT'))") > 0 .and. !Empty(&(cAlias+"->"+cAlias+"_GUIINT"))
			nRecBE4 := &(cAlias+"->(Recno())")
			nOrdBE4 := &(cAlias+"->(IndexOrd())")
			cGuiSol := &(cAlias+"->"+cAlias+"_GUIINT")
			&(cAlias+"->(DbSetOrder("+alltrim(str(1))+"))")
			&(cAlias+"->(MsSeek('"+xFilial(cAlias)+cGuiSol+"'))")
			cChavInt := &(cAlias+"->"+cAlias+"_CODOPE")+&(cAlias+"->"+cAlias+"_ANOINT")+&(cAlias+"->"+cAlias+"_MESINT")+&(cAlias+"->"+cAlias+"_NUMINT")
			&(cAlias+"->(DbGoto("+alltrim(str(nRecBE4))+"))")
			&(cAlias+"->(DbSetOrder("+alltrim(str(nOrdBE4))+"))")
		Else
			cChavInt := &(cAlias+"->"+cAlias+"_CODOPE")+&(cAlias+"->"+cAlias+"_ANOINT")+&(cAlias+"->"+cAlias+"_MESINT")+&(cAlias+"->"+cAlias+"_NUMINT")
		Endif
		BEJ->(DbSetOrder(1))
		If BEJ->(MsSeek(xFilial("BEJ")+cChavInt))

			While !BEJ->( Eof() ) .And. BEJ->(BEJ_FILIAL+BEJ_CODOPE+BEJ_ANOINT+BEJ_MESINT+BEJ_NUMINT) == xFilial("BEJ")+cChavInt

				BR8->(MsSeek(xFilial("BR8")+BEJ->BEJ_CODPAD + BEJ->BEJ_CODPRO))
				If BR8->BR8_TPPROC $ cCTPRDIA
					If ( nI := aScan(aDiarPre,{|x| x[1] + x[2] == BEJ->BEJ_CODPAD + BEJ->BEJ_CODPRO}) ) == 0
						aadd(aDiarPre,{ BEJ->BEJ_CODPAD , BEJ->BEJ_CODPRO , BEJ->BEJ_QTDPRO ,  { BEJ->(Recno()) } , BEJ->BEJ_SEQUEN, BR8->BR8_TPPROC } )
					Else
						aDiarPre[nI][3] += BEJ->BEJ_QTDPRO
						aadd(aDiarPre[nI][4],BEJ->(Recno()))
					Endif
				Endif

				If alltrim(BR8->BR8_TPPROC) = "4"
					lDiarProc := .T.
				Endif				
				
				BEJ->(DbSkip())
			EndDo
		EndIf
		BQV->(DbSetOrder(1))
		If BQV->(MsSeek(xFilial("BQV")+cChavInt))
			
			While !BQV->(Eof()) .and. BQV->(BQV_FILIAL+BQV_CODOPE+BQV_ANOINT+BQV_MESINT+BQV_NUMINT) == xFilial("BQV")+cChavInt
				lEncontrouPror := .T.
				BR8->(MsSeek(xFilial("BR8")+BQV->BQV_CODPAD + BQV->BQV_CODPRO))
				If BR8->BR8_TPPROC $ cCTPRDIA
					If ( nI := aScan(aDiarPre,{|x| x[1] + x[2] == BQV->BQV_CODPAD + BQV->BQV_CODPRO}) ) == 0
						aadd(aDiarPre,{ BQV->BQV_CODPAD , BQV->BQV_CODPRO , BQV->BQV_QTDPRO ,  { BQV->(Recno()) } , BQV->BQV_SEQUEN, BR8->BR8_TPPROC } )
					Else
						aDiarPre[nI][3] += BQV->BQV_QTDPRO
						aadd(aDiarPre[nI][4],BQV->(Recno()))
					Endif
				Endif
				
								
				If alltrim(BR8->BR8_TPPROC) = "4"
					lDiarProcPror := .T.
				Endif	
								
				BQV->(DbSkip())
			Enddo
		Endif
		
		if (lDiarProc .and. lDiarProcPror)
			lDiariaNova := .F. 
		elseif (lDiarProc .and. !lDiarProcPror .and. !lEncontrouPror)
			lDiariaNova := .F.
		else
		 	lDiariaNova := .T.
		endif 
		//lDiariaNova := iif((lDiarProc .and. lDiarProcPror), .F., (lDiarProc .and. !lDiarProcPror .and. !lEncontrouPror), .F., .T.)
		
		if lDiariaNova //Indica que não achou nenhum procedimento de diária para a guia na qual está sendo solicitado o Resumo de Internação, 
							  				//por esse motivo irá criticar com base na quantidade de diárias do cabeçalho.
			nRecnoRes := BE4->(RECNO())
			nDiarAut  := CALCDIACAB(cChavInt)
			BE4->(DbGoTo(nRecnoRes))
		endif   

	//-------------------------------------------------
	//| Abatendo as diarias que ja estao em guias de resumo                      |
	//-------------------------------------------------

		cAliasTrb	:= GetNextAlias()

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

		While !(cAliasTrb)->(Eof())
			BD6->(DbGoto((cAliasTrb)->R_E_C_N_O_))
			
			
			For ni:=1 to Len(aDiarPre)
				BR8->(MsSeek(xFilial("BR8")+aDiarPre[ni,1]+aDiarPre[ni,2]))
				If BR8->BR8_TPPROC $ cCTPRDIA					
					If ( nx := aScan(aDiarPre,{|x| x[1] + x[2] == BD6->BD6_CODPAD + BD6->BD6_CODPRO}) ) > 0
						aDiarPre[nI][3] -= BD6->BD6_QTDPRO
					Endif
				Endif
			Next ni
			
			if lDiariaNova  //Caso não tenha procedimento de diária solicitado, adiciona todos os procedimentos de diária que foram executados.
				BR8->(MsSeek(xFilial("BR8")+ BD6->BD6_CODPAD+BD6->BD6_CODPRO))
				
				If alltrim(BR8->BR8_TPPROC) = "4"					
					nDiarExec := nDiarExec + BD6->BD6_QTDPRO
				endif
			endif
			
			(cAliasTrb)->(DbSkip())
		Enddo
		(cAliasTrb)->(DbCloseArea())
		BD6->(DbGoTo(nRegBD6))

	Endif
	
	If BD7->(IndexOrd()) <> 1
		BD7->(DbSetOrder(1))
	EndIf

	While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == xFilial("BD6")+cChaveGui
	
		if lDiariaNova  
			BR8->(MsSeek(xFilial("BR8")+ BD6->BD6_CODPAD+BD6->BD6_CODPRO))
					
			If alltrim(BR8->BR8_TPPROC) = "4"
				/*if dDataMenorDiaria > BD6->BD6_DATPRO 
					dDataMenorDiaria := BD6->BD6_DATPRO
				endif*/
				aadd(aResDia, {BD6->BD6_CODPAD, BD6->BD6_CODPRO, BD6->BD6_QTDPRO, BD6->BD6_DATPRO})
			endif
		endif
		
		AaDd(aBD6,{BD6->(Recno()),BD6->BD6_SEQUEN,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_QTDPRO,BD6->BD6_HORPRO,Iif (lBD6_FADENT,BD6->BD6_FADENT,""),Iif(lBD6_DENREG,BD6->BD6_DENREG,""),{}})
	//-------------------------------------------------
	// Estou na guia de internacao, Busco as diarias que estão na guia		     |
	//-------------------------------------------------
		If cTipoGuia $ G_SOL_INTER+"|"+G_RES_INTER

			BR8->(MsSeek(xFilial("BR8")+BD6->BD6_CODPAD+BD6->BD6_CODPRO))
			If BR8->BR8_TPPROC $ cCTPRDIA
				If ( nI := aScan(aDiarGui,{|x| x[1] + x[2] == BD6->BD6_CODPAD + BD6->BD6_CODPRO}) ) == 0
					aadd(aDiarGui,{ BD6->BD6_CODPAD , BD6->BD6_CODPRO , BD6->BD6_QTDPRO ,{ BD6->(Recno()) } , BD6->BD6_SEQUEN, BD6->BD6_DATPRO } )
				Else
					aDiarGui[nI][3] += BD6->BD6_QTDPRO
					aadd(aDiarGui[nI][4],BD6->(Recno()))
				Endif
			Endif
		Endif
		AaDd(aSuperRecno[3],BD6->(Recno()))

		If BD7->(DbSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))

			aBD7 := {}
			While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

				AaDd(aSuperRecno[4],BD7->(Recno()))
			//------------------------------------------------
			// Monta participacao para controle do saldo
			//------------------------------------------------
				AaDd(aPartic, {	BD7->BD7_CODTPA, BD7->BD7_SEQUEN, BD7->(BD7_CODPAD+BD7_CODPRO), BD6->BD6_VLRAPR,"","","",BD7->(Recno()) } )

				If Empty(cTipPe)
					nRecBAU := BAU->(Recno())
					nOrdBAU := BAU->(IndexOrd())

					BAU->(DbSetOrder(1))
					BAU->(MsSeek(xFilial("BAU")+BD7->BD7_CODRDA))
					cTipPe := BAU->BAU_TIPPE

					BAU->(DbGoTo(nRecBAU))
					BAU->(DbSetOrder(nOrdBAU))
				Endif

				If lBD7_ESPEXE

					aadd(aBd7,{	BD7->BD7_CODUNM})									//eu pego a especialidade do BD7_CODESP pois nem sempre no xml vem a especialidade do executante dai la no xaut ele so tava tratando o contratado		   	   															//[1] - UNIDADE
					aadd(aBd7[Len(aBd7)],{BD7->BD7_CODRDA,Iif(Empty(BD7->BD7_CODESP),BD6->BD6_CODESP,BD7->BD7_CODESP),Iif(Empty(BD7->BD7_CODLOC),BD6->BD6_CODLOC,BD7->BD7_CODLOC)  ,cTipPe  ,	'C'}) 	   //[4] - CONTRATADO e ESPECIALIDADE e LOCAL e TIPO F/J
					aadd(aBd7[Len(aBd7)],{BD7->BD7_CDPFPR,Iif(Empty(BD7->BD7_ESPEXE),BD7->BD7_CODESP,BD7->BD7_ESPEXE),''			   											  ,'F'	   ,	'E'})	//[2] - EXECUTANTE e ESPECIALIDADE E LOCAL (ainda nao existe local do executante, na tiss 3.0 vai ter) e TIPO F/J
					aadd(aBd7[Len(aBd7)],{BD6->BD6_CDPFSO,Iif(Empty(BD7->BD7_ESPSOL),BD7->BD7_CODESP,BD7->BD7_ESPSOL),''			   											  ,'F'	   ,	'S'})	//[3] - SOLICITANTE e ESPECIALIDADE E LOCAL (ainda nao existe local do solicitante, na tiss 3.0 vai ter) e TIPO F/J
				Endif
				BD7->(DbSkip())
			EndDo
			aBD6[Len(aBD6),9] := aClone(aBD7)
		EndIf
		BD6->(DbSkip())

	Enddo

	If lGerarLog
		PlsLogFil(Space(03)+"-> "+STR0028+" 3             -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"analise erro controlado"###"Segundo(s)"
		nHorIni := Seconds()
	Endif
//-------------------------------------------------
// Executa rotina de analise geral das guias...
//-------------------------------------------------
	If FindFunction("PLSAnaCM") .and. GetNewPar("MV_PLSINTE","0") == "1"

		If Len(aSuperRecno[3]) == 0
			PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec)
			aadd(aRetCom,{{__aCdCri032[1],STR0029,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,"","","",""}}) //"Nao existem eventos (BD6) para esta guia"
			lValido := .F.
		Endif

		If Len(aSuperRecno[4]) == 0
			PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec)
			aadd(aRetCom,{{__aCdCri032[1],STR0030,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,"","","",""}}) //"Nao existem subitens (BD7) para esta guia"
			lValido := .F.
		Endif

		PLSAnaCM(aSuperRecno,.F.,.F.,Subs(cChaveGui,1,Len(cChaveGui)-1),cOriMov,aRetCom)

		If Len(aRetCom) > 0
			lErroCont := .T.
			lValido   := .F.
		Endif
	Endif

	If &(BCL->BCL_ALIAS+"->(FieldPos('"+BCL->BCL_ALIAS+"_ATERNA'))") > 0
		cAteRNA := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_ATERNA")
	Endif

	BD6->(DbGoTo(nRegBD6))
	BD6->(DbSetOrder(1))

	If Len(aDadUsr) == 0 .Or. ( Len(aDadUsr) >= 0 .And. aDadUsr[2] <> &(BCL->BCL_ALIAS+"->("+BCL->BCL_ALIAS+"_OPEUSR+"+BCL->BCL_ALIAS+"_CODEMP+"+BCL->BCL_ALIAS+"_MATRIC+"+BCL->BCL_ALIAS+"_TIPREG"+BCL->BCL_ALIAS+"_DIGITO)") )

		aRetAux := PLSDADUSR(&(BCL->BCL_ALIAS+"->("+BCL->BCL_ALIAS+"_OPEUSR+"+BCL->BCL_ALIAS+"_CODEMP+"+BCL->BCL_ALIAS+"_MATRIC+"+BCL->BCL_ALIAS+"_TIPREG"+BCL->BCL_ALIAS+"_DIGITO)"),"1",.F.,&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO"),BD6->BD6_CODPAD,BD6->BD6_CODPRO,nil,aBD6)

		If lValido
			lValido := aRetAux[1]
		Endif

		If ! aRetAux[1]
			aadd(aRetCom,aRetAux[2])
			cNivel := "USR"
		Endif

		aDadUsr := PLSGETUSR()

	Endif

	If lGerarLog
		PlsLogFil(Space(03)+"-> "+STR0031+"            -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Validacao dados do usuario"###"Segundo(s)"
		nHorIni := Seconds()
	Endif

	If ! lAutori
		If lValido
			aRetAux := PLSVLDFIN(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),dDataPro,BD6->BD6_CODPAD,BD6->BD6_CODPRO,cLocalExec,aDadUsr,aBD6)

			lValido := aRetAux[1]

			If ! aRetAux[1]
				cNivel := "USR"
				aadd(aRetCom,aRetAux[2])
			Endif
		Endif

		If lGerarLog
			PlsLogFil(Space(03)+"-> "+STR0032+"            -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Validacao parte financeira"###"Segundo(s)"
			nHorIni := Seconds()
		Endif

		If lValido
			aRetAux := PLSVLDCON(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),dDataPro,;
				BD6->BD6_CODPAD,BD6->BD6_CODPRO,cLocalExec,BD6->BD6_DTDIGI,aBD6,;
				BD6->BD6_CODRDA,dDatImp)

			lValido := aRetAux[1]

			If ! aRetAux[1]
				cNivel := "USR"
				aadd(aRetCom,aRetAux[2])
			Endif

			If lGerarLog
				PlsLogFil(Space(03)+"-> "+STR0033+"            -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Validacao parte contratual"###"Segundo(s)"
				nHorIni := Seconds()
			Endif

		Endif
	Endif

	lVldSalvo := lValido
	BD6->(DbGoTo(nRegBD6))
	If BD6->(IndexOrd()) <> 1
		BD6->(DbSetOrder(1))
	EndIf
	If BCL->BCL_ALIAS =="BD5"  // esse tratamento se da quando tipo de prestador for Exemplo: Laboratorio não vem a tag do executante e precisamos utilziar para verificação se pode fazer ou não o procedimento
						     // pois  para a RDA que será paga e não para o solicitate, isso se da prestador TIpo prestador LABORAtorio

		aRetAux := PLSDADRDA(BD6->BD6_OPEUSR,&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CODRDA"),"1",;
			&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CODLOC"),;
			BD6->BD6_CODESP,BD6->BD6_CODPAD,BD6->BD6_CODPRO,aBD6)
	Else
		aRetAux := PLSDADRDA(BD6->BD6_OPEUSR,&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CODRDA"),"1",;
			&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CODLOC"),;
			&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CODESP"),BD6->BD6_CODPAD,BD6->BD6_CODPRO,aBD6)
	Endif

	If lGerarLog
		PlsLogFil(Space(03)+"-> "+STR0034+"        -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Validacao RDA parte contratual"###"Segundo(s)"
		nHorIni := Seconds()
	Endif


	lValido := aRetAux[1]


	IF !lValido
// ESSE TRATAMENTO SE FAZ NECESSARIO PARA CRITICA 513 SE ELA NÃO CONTINUAR O SISTEMA NÃO IRA EXIBIR OS VALORES DE GLOSA.
// E COM ISSO É EXIBIDO O VALOR APRESENTADO, CASO NÃO TENHA ESSE TRATAMENTO O SISTEMA NÃO APRESENTA OS VALORES.
		If Len(aRetAux[2]) >0
			For nFor := 1 To Len(aRetAux[2])
				If aRetAux[2,nFor,1]=="513"
					aadd(aRetCom,aRetAux[2])
					lCrit513:=.T.
					lValido :=.T.
					Exit
				Endif
			Next nFor
		Endif
	Endif


	If ! lValido
		cNivel := "RDA"
		aadd(aRetCom,aRetAux[2])
		aDadRda := {}
	Else
		aDadRda := PLSGETRDA()
		lValido := lVldSalvo
	Endif
//-------------------------------------------------
// Valida a parte contratual...
//-------------------------------------------------
	If lValido .And. ! lAutori .And. cNivel <> "USR"
		BD6->(DbGoTo(nRegBD6))
		If BD6->(IndexOrd()) <> 1
			BD6->(DbSetOrder(1))
		EndIF
		aRetAux := PLSVLDCON(aDadUsr[2],&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO"),BD6->BD6_CODPAD,BD6->BD6_CODPRO,"2",BD6->BD6_DTDIGI,aBD6,BD6->BD6_CODRDA,dDatImp)

		If ! aRetAux[1]
			aadd(aRetCom,aRetAux[2])
			cNivel := "CON"
		Endif

		If lGerarLog
			PlsLogFil(Space(03)+"-> "+STR0033+"            -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Validacao parte contratual"###"Segundo(s)"
			nHorIni := Seconds()
		Endif
	Endif
	
	//aadd(aResDia, {BD6->BD6_CODPAD, BD6->BD6_CODPRO, BD6->BD6_QTDPRO, BD6->BD6_DATPRO})
	
	//Ordena o vetor por data de procedimento, depois vai preencher o vetor com itens que estão com a quantidade de diárias ultrapassadas. 
	if(len(aResDia) > 0 )
		aSort(aResDia,,,{|a,b| a[4] < b[4] })
		
		nTotalDiarias := nDiarAut - nDiarExec
		
		for nI := 1 to len(aResDia)
			
			nTotalDiarias := nTotalDiarias -  aResDia[nI][3]
			
			if nTotalDiarias < 0
				aadd(aDiarGlo, {aResDia[nI][1], aResDia[nI][2], aResDia[nI][3], aResDia[nI][4]}) 
			endif
			
		next
		
	endif
	
//------------------------------------------------
// Valida a parte de cobertura e carencia...
// Nao estava checando a regra de cadastro de procedimentos ao mesmo tempo na mud de fase
//------------------------------------------------
	If ! lErroCont .And. ! lAutori .And. Len(aDadUsr) > 0 .And. Len(aDadRDA) > 0 .Or. lGetCri

		If !lAutori

			If !(cTipoGuia $ G_SOL_INTER+"|"+G_RES_INTER+"|"+G_HONORARIO)

				If &(BCL->BCL_ALIAS+"->(FieldPos('"+BCL->BCL_ALIAS+"_REGATE'))") > 0 .and. ;
						&(BCL->BCL_ALIAS+"->(FieldPos('"+BCL->BCL_ALIAS+"_GUIINT'))") > 0 .and. ;
						&(BCL->BCL_ALIAS+"->(FieldPos('"+BCL->BCL_ALIAS+"_REGFOR'))") > 0 .and. G_CONSULTA <> cTipoGuia

					_uVar := PLSUSRINTE(aDadUsr[2],&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_HORPRO"),.T.,.F.,BCL->BCL_ALIAS)

					aArea := GetArea()
					DbSelectArea(BCL->BCL_ALIAS)
					RecLock(BCL->BCL_ALIAS,.F.)

					If ValType(_uVar) == "A"
						If Len(_uVar) > 0
							&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_REGATE") := iif(_uVar[1],"1","2")
							If &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_REGATE") == "1"
								If Empty(&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_GUIINT")) .or. &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_TIPGUI") <> G_HONORARIO
									&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_GUIINT") := _uVar[2]+_uVar[3]+_uVar[4]+_uVar[5]
								Endif
							Endif
						Else
							&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_REGATE") := "2"
						Endif
					// ele so vai entrar neste else quando o cliente tiver o pto de entrada "PLSUSRIN"
					Else
						&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_REGATE") := iif(_uVar,"1","2")
						If &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_REGATE") == "1"
							If Empty(&(cAlias+"->"+cAlias+"_GUIINT"))
								&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_GUIINT") := "N/A"
							Endif
						Endif
					Endif

					MsUnlock()
					RestArea(aArea)
				Endif


				cRegAte := If(PLSUSRINTE(aDadUsr[2],&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO"),&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_HORPRO"),.F.,.T.,BCL->BCL_ALIAS),"1","2")

			Else
				cRegAte := "1" //Estou em regime de internacao
			Endif

			If cTipoGuia $ G_SOL_INTER+"|"+G_RES_INTER+"|"+G_HONORARIO
				cPadInt := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_PADINT")
				cPadCon := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_PADCON")
				cRegInt := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_REGINT")
			Else
				cRegInt := ""

				If &(BCL->BCL_ALIAS+"->(FieldPos('"+BCL->BCL_ALIAS+"_PADINT'))") > 0
					cPadInt := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_PADINT")
				Endif
				If &(BCL->BCL_ALIAS+"->(FieldPos('"+BCL->BCL_ALIAS+"_PADCON'))") > 0
					cPadCon := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_PADCON")
				Endif

			Endif

			If BCL->( FieldPos( BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_TIPATE" ) ) > 0
				cTipAte := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_TIPATE")
			EndIf

			If BCL->( FieldPos( BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_TIPPAC" ) ) > 0
				cFinAte := &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_TIPPAC")
			EndIf

			If lGerarLog
				PlsLogFil(Space(03)+"-> "+STR0035+"  -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Busca reg. de acomod. e padrao conf."###"Segundo(s)"
				nHorIni := Seconds()
			Endif

			For nFor := 1 To Len(aBD6)

				aadd(aQtdBrow,;
					{	aBD6[nFor][3],;		//[01] - BD6_CODPAD
				aBD6[nFor][4],;		//[02] - BD6_CODPRO
				aBD6[nFor][5],;		//[03] - BD6_QTDPRO
				dDataPro,;				//[04] - BD6_DATPRO
				aBD6[nFor][6],;		//[05] - BD6_HORPRO
				aBD6[nFor][8],;		//[06] - BD6_DENREG
				aBD6[nFor][7],;		//[07] - BD6_FADENT
				aBD6[nFor][2],;		//[08] - BD6_SEQUEN
				})

			Next

			lFldBLCLib := &(BCL->BCL_ALIAS+"->(FieldPos('"+BCL->BCL_ALIAS+"_LIBERA'))") > 0
            
            If lMsgProc
				ProcRegua(Len(aBD6) * 2) //faço x2 pois vai repetir o loop na PLSA720EVE
			EndIf 
			
			For nFor := 1 To Len(aBD6)
				
				BD6->(DbGoTo(aBD6[nFor,1]))
				
	  			if lMsgProc
					IncProc('Protocolo '+BD6->BD6_CODPEG+' Guia '+BD6->BD6_NUMERO+CHR(10)+CHR(13)+'. Checando regras do evento: '+BD6->BD6_SEQUEN)
					//ProcessMessages()
				endIf	
				
				If BD6->BD6_GUIACO == "1" .And. BD6->BD6_PAGATO <> "1"
				//
				Else

			//BR8->(DbSetOrder(1))
			//BR8->(MsSeek(xFilial("BR8")+BD6->BD6_CODPAD+BD6->BD6_CODPRO))

					If lBD6_RDAEDI
						cRdaEDI := BD6->BD6_RDAEDI
					Else
						cRdaEDI := ""
					Endif

					If lFldBLCLib .and. &(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_LIBERA") == '1'
						cChavLib := BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
					Endif

					If lBD6_FADENT .and. lBD6_DENREG
						cFaces	:= BD6->BD6_FADENT
						cDente	:= BD6->BD6_DENREG
					EndIf
			//-----------------------------------------------
			// retorna as criticas da guia no momento da autorizacao
			//-----------------------------------------------
					cAliasCab := iIf(cTipoGuia $ G_CONSULTA+"|"+G_SADT_ODON ,'BEA', "")

					if !empty(cAliasCab)
						if BD6->BD6_QTDAPR>0
							nQtdPro := Iif(BD6->BD6_QTDPRO>BD6->BD6_QTDAPR,BD6->BD6_QTDAPR,BD6->BD6_QTDPRO)
						else
							nQtdPro := BD6->BD6_QTDPRO
						endIf
						aMatCri := PLSGETCRI(cAliasCab,BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO),BD6->BD6_SEQUEN,BD6->BD6_CODPAD,BD6->BD6_CODPRO,nQtdPro)
					endIf
			//-----------------------------------------------
			// validacao
			//-----------------------------------------------
					If !lAutori
						If BR8->BR8_TPPROC == "6"
							aItensPac:={}
							aItensPac := PlRetPac(PLSINTPAD(), BD6->BD6_CODRDA,BD6->BD6_CODPAD,BD6->BD6_CODPRO ,nil,	If(!Empty(BD6->BD6_DATPRO),BD6->BD6_DATPRO,&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO")),lCritIt)
							nPos:=0

							If Len(aItensPac) > 0// È UM PACOTE ADICIONO NO ARRAY PARA FUTURAS CONSULTAS SE HA PROCEDIMENTOS NO PACOTE
								For njx:=1  to Len(aItensPac)
									Aadd(aItGeralPac,aItensPac[njx,2])
									nPos:=Ascan(aQtdBrow,{|x| x[2] == aItensPac[njx,2]})
									If nPos > 0 .and.  aQtdBrow[nPos,8] < BD6->BD6_SEQUEN
										lNegProPac:=.T.
										IF Len(aItensPac[njx,10])>0
											cTabCrit:=aItensPac[njx,10]
										Endif
										lCritIt:=aItensPac[njx,11]
									Endif
								Next
							Else // ele e um procedimento e preciso ver se ele ta dentro do pacote
								If Ascan( aItGeralPac ,BD6->BD6_CODPRO) > 0 .and. !lCritIt
									lNegProPac:=.T.
								Else
									lNegProPac:=.F.
								Endif
							Endif
						EndIf
						//daher - neste array devem estar todos os bd7 de um procedimento
						//isso porque lá no plsxaut eu vou tratar a regra de Executante e do Solicitante com base nestes caras - se eles forem uma rda
						//pois la no padrao tiss esta definido que a unica especialidade enviada eh do profissional executante e do profissional solicitante
						If lBD7_ESPSOL .and. lBD7_ESPEXE
							aBD7 := aBD6[nFor,9]
						Endif
						//se a na guia esta informada que eu nao devo considera-la para regra de quantidade/periodicidade eu nao vou fazer a checagem
						//quando eu estiver nela, pois se eu considera-la o sistema vai fazer x+1 dai vai dar a critica
						If BD6->BD6_CONMUS == '0'
							aVldGen:= {.F.,.F.,.T.,.T.,.T.,.T.,.T.,.T.,.T.,.T.,.T.}
						Else
							aVldGen:= {}
						Endif

						//Armazena as variaveis de especialidade dos profissionais
						cEspSol := BD6->BD6_ESPSOL
						cEspExe	:= BD6->BD6_ESPEXE
									
						aAreaAliasX := &(BCL->BCL_ALIAS + "->(GetArea())") //Para garantir que não terá a guia desposicionada..
									
						//Caso a guia foi submetida a auditoria na liberacao, alimenta o objeto com as criticas que ja foram auditadas
						if lBypGlo
							PlsBypFas(cTipGuia,BD6->BD6_CODTAB,BD6->BD6_CODPRO,BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV))
						endif
						
						aRetAux := PLSAUTP(	If(!Empty(BD6->BD6_DATPRO),BD6->BD6_DATPRO,&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO")),;
								IIF(!Empty(BD6->BD6_HORPRO),BD6->BD6_HORPRO,&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_HORPRO")),;
								BD6->BD6_CODPAD,;
								BD6->BD6_CODPRO,;
								IIF(lBD6_QTDDEN .and. BD6->BD6_QTDDEN>0,BD6->BD6_QTDPRO/BD6->BD6_QTDDEN,BD6->BD6_QTDPRO),;
								aDadUsr,;
								BD6->(Recno()),;
								aDadRDA,;
								"1",;
								.T.,;
								&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_CID"),;
								.T.,;
								"2",;
								.T.,;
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
								IIF(lBD6_NRAOPE,BD6->BD6_NRAOPE,""),;
								IIF(lBD6_NRAEMP,BD6->BD6_NRAEMP,""),;
								BD6->BD6_SEQUEN,;
								BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN),;
								.F.,; // 33 lRegPagAto
								"1",;
								cFaces,;
								.T.,;
								&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_SENHA"),;
								nil,;
								cGrpInt,;
								nil,;
								cRdaEDI,;
								cChavLib,;
								NIL,;
								aDiarGui,;
								aDiarPre,;
								cDente,;
								NIL,;
								NIL,;
								.T.,;
								.F.,; //50 lTratPagRda
								IIF(!lAutori,'E','S'),;//cTipoProc
								NIL,;
								aQtdBrow,;
								aVldGen,;
								NIL,;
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
								NIL,;
								NIL,;
								cGuiJur,;
								aBd7,;
								cEspSol,;
								cEspExe,;
								&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_DATPRO"),;
								NIL,;
								cTipGuia,;
								NIL,;
								NIL,;
								NIL,;
								NIL,;
								NIL,;
								NIL,;
								NIL,;
								cTabCrit,,;
								aDiarGlo)

					If LEN(aRetAux) > 1
						aTrb := aRetAux[2]
					EndIf
		
					If ValType(aTrb) == "A"
						cAuditoria := iif(Ascan( aTrb,{|x| x[1] == __aCdCri051[1] } ) > 0, "1", "0")
					else
						cAuditoria := ""
					EndIf
				// Verifica se procedimento em auditoria se enquandra na exceção cadastrada
				// Caso esteja na exceção retira o procedimento da auditoria.
					if !empty(cAuditoria) .and. cAuditoria == "1"

						if cTipGuia == G_SOL_INTER .or. cTipGuia == G_RES_INTER //Internação ou Resumo de Internação
							cTpaten := PLSRetAut("3")[1]
						elseif cTipGuia == G_ANEX_QUIM .or. cTipGuia == G_ANEX_RADI .or. cTipGuia == G_ANEX_OPME //Anexos 
							cTpaten := PLSRetAut("7")[1]
						else
							cTpaten := PLSRetAut()[1]
						endif
					     //B1O_CODPRO+B1O_TPGUIA+B1O_IDADE+B1O_QTDPRO
						if PLSVLDEX(Left( BD6->BD6_CODPRO + Space( TamSX3("B1O_CODPRO")[1] ), TamSX3("B1O_CODPRO")[1] )+cTpaten,aDadUsr[26],IIF(lBD6_QTDDEN .and. BD6->BD6_QTDDEN>0,BD6->BD6_QTDPRO/BD6->BD6_QTDDEN,BD6->BD6_QTDPRO))
		
							If LEN(aRetAux[2]) == 2
								cAuditoria := "0"
								aTrb := {}
		
								aRetAux[1] := .T.
								aRetAux[2] := {}
		
							Else
								aRetAux[2][Ascan( aTrb,{|x| x[1] == "025"} )][1] := ""
							EndIf
						endif
					endif
			
					Else
						aRetAux := {.T.,"",cAliasCab,BD6->(BD6_CODPAD+BD6_CODPRO)}
					EndIf

					RestArea(aAreaAliasX) //Retornamos a área em uso
	
					If lValido
						lValido := aRetAux[1]
					EndIf
			//-----------------------------------------------
			// Inclui criticas do momento da autorizacao que nao foram retornadas nesta validacao
			//-----------------------------------------------
					If Len(aMatCri) > 0
				//-----------------------------------------------
				// Se autorizado mais tem critica do atendimento nega para ir para conferencia
				//-----------------------------------------------
						If Valtype(aRetAux[2])!='A'
							lValido		:= .F.
							aRetAux[1] 	:= lValido
							aRetAux[2] 	:= aClone(aMatCri)
						Else
					//-----------------------------------------------
					// Retorno do plsautp
					//-----------------------------------------------
							For nI:=1 To Len(aMatCri)
								cCodCri := aMatCri[nI,1]
								If Empty(cCodCri)
									Loop
								EndIf

								nPos := Ascan(aRetAux[2], {|x| x[1] = cCodCri})
						//-----------------------------------------------
						// Criticas da autorizacao
						//-----------------------------------------------
								If nPos == 0
									For nY:=nI To Len(aMatCri)
										If !Empty(aMatCri[nY,1]) .And. aMatCri[nY,1] <> cCodCri
											Exit
										EndIf
										AaDd(aRetAux[2],aClone(aMatCri[nY]))
									Next
								EndIf
							Next
						EndIf
						aMatCri := {}
					EndIf

					If Len(aRetAux) >= 3 .And. ValType(aRetAux[3]) == "C"
						cNivel  := aRetAux[3]
					Else
						cNivel  := ""
					EndIf

					If Len(aRetAux) >= 4

						BD6->(RecLock("BD6",.F.))

						If aRetAux[1]
							BD6->BD6_NIVAUT := cNivel
							BD6->BD6_NIVCRI := ""
						Else
							BD6->BD6_NIVAUT := ""
							BD6->BD6_NIVCRI := cNivel
						EndIf
						BD6->BD6_CHVNIV := IF(Len(aRetAux)>=4 .And. ValType(aRetAux[4]) == "C",aRetAux[4],"")

						BD6->(MsUnLock())
					EndIf

					If ! aRetAux[1]
						If Len(aRetAux[2])>0 .and. Valtype(aRetAux[2])=='A'
							aadd(aRetCom,aRetAux[2])
						EndIf
					EndIf

					If lGerarLog
						PlsLogFil(Space(03)+"-> "+STR0036+" ["+BD6->BD6_SEQUEN+"-"+Subs(BD6->BD6_CODPRO,1,8)+"]  -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Validando cobert. proced."###"Segundo(s)"
						nHorIni := Seconds()
					EndIf
				EndIf
			Next
		EndIf
	EndIf
	
//-------------------------------------------------
// Valida a valorizacao caso o parametro do tipo de guia esteja setado...
//-------------------------------------------------
	If ! lErroCont .And. Len(aDadRda) > 0 .And. Len(aDadUsr) > 0 .and. (!lSolicit .or. GetNewPar("MV_PLVALSO","1")=="1")//usuario e rda valido eu valorizo...
		BD6->(DbGoTo(nRegBD6))
		If BD6->(IndexOrd()) <> 1
			BD6->(DbSetOrder(1))
		EndIf
		aRetAux := PLSA720EVE(cTipoGuia,cGuiRel,.F.,&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_ANOPAG"),;
			&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_MESPAG"),BCL->BCL_ALIAS,cChaveGui,;
			aDadUsr,cLocalExec,aDadRda,nil,nil,nil,lMsgProc,nil,nil,nil,aRetCom,,,,,cChaveLib,,.T.,lRecGlo,nil,aAuxCBHPM)
			
		If lValido
			lValido := aRetAux[1]
		Endif

		If !aRetAux[1]
			aadd(aRetCom,aRetAux[2])
			cNivel := "VEV"
		Endif

		If Len(aRetAux) >= 3 .and. !aRetAux[3][1]
			aBDXSeAnGl[1] := aRetAux[3][1]
			aBDXSeAnGl[2] := aClone(aRetAux[3][2])
		EndIf

	EndIf

//-------------------------------------------------
// Valida a rede de atendimento...
//-------------------------------------------------
	If ! lAutori
		BD6->(DbGoTo(nRegBD6))
		BD6->(DbSetOrder(1))
		aRetAux := PLSVLDRDA(cLocalExec,"","",aBD6)

		If lValido
			lValido := aRetAux[1]
		EndIf

		If ! aRetAux[1]
			aadd(aRetCom,aRetAux[2])
			cNivel := "RD2"
		EndIf

		If lGerarLog
			PlsLogFil(Space(03)+"-> "+STR0037+"                         -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Validacao RDA"###"Segundo(s)"
			nHorIni := Seconds()
		EndIf
	EndIf
//-------------------------------------------------
// Desconto
//-------------------------------------------------
	If lBD6_PERDES

		nRecBD6 := BD6->( Recno() )

		For nFor := 1 To Len(aBD6)

			BD6->(DbGoTo(aBD6[nFor,1]))
		//-------------------------------------------------
		// Desconto do procedimento
		//-------------------------------------------------
			aRetFx	:= RetFxDes(BD6->BD6_OPERDA, BD6->BD6_CODRDA, Nil, BD6->BD6_CODPLA,;
				BD6->BD6_CODPAD, BD6->BD6_CODPRO, BD6->BD6_VLRPAG, Nil,;
				BD6->BD6_CODLOC, DtoS(BD6->BD6_DATPRO))
		//-------------------------------------------------
		// Grava o desconto
		//-------------------------------------------------
			If aRetFx[3] > 0 .Or. aRetFx[1] > 0 .Or. ! Empty(aRetFx[2])
			   BD6->(RecLock("BD6",.F.))
			   BD6->BD6_PERDES := aRetFx[3]
			   BD6->BD6_VLRDES := aRetFx[1]
			   BD6->BD6_TABDES := aRetFx[2]
			   BD6->(MsUnLock())
			Endif   
		Next
	//-------------------------------------------------
	// Volta o Recno
	//-------------------------------------------------
		BD6->(nRecBD6)

	EndIf
//-------------------------------------------------
// Valida obrigatoriedade de campos da gih...
//-------------------------------------------------
	If !lAutori .And. cTipoGuia $ G_SOL_INTER+"|"+G_RES_INTER
		
		If Empty(BE4->BE4_DATPRO) .Or. Empty(BE4->BE4_HORPRO) .Or. Empty(BE4->BE4_DTALTA) .Or. Empty(BE4->BE4_HRALTA) .Or. Empty(BE4->BE4_TIPALT)
			cNivel := "BE4"
			PLSPOSGLO(PLSINTPAD(),__aCdCri070[1],__aCdCri070[2],cLocalExec)
			AaDd(aRetCom,{{__aCdCri070[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN}})
			lValido := .F.
		EndIf

		If lGerarLog
			PlsLogFil(Space(03)+"-> "+STR0039+"      -> "+AllTrim(Str(PlsHorIni(),10,3))+" "+STR0017,cArqLog) //"Validacao campos obrigatorio GIH"###"Segundo(s)"
			nHorIni := Seconds()
		EndIf

	EndIf
	

//-------------------------------------------------
// Executa ponto de entrada para customizacoes em campo...
//-------------------------------------------------
	If ExistBlock("PLSMUDFS")
		ExecBlock("PLSMUDFS",.F.,.F.,{cTipoGuia,cLocalExec})
	Endif

	If BR8->(FieldPos("BR8_LIMODO")) > 0 .and. PlsAliasExi("BYT") .and. PlsAliasExi("BYO") .and. lValido

		DbSelectArea("BYO")
		BYO->(DbSetOrder(1))

		If FindFunction("PlsLimOdo")
			aDadLim := PlsLimOdo("2",nil,nil,aBD6,cChaveGui)
		Endif

		If Len(aDadLim) > 0
			For nFor := 1 to Len(aDadLim)

				For nForL := 1 TO Len(aDadLim[nFor,3])

					nValProc += aDadLim[nFor,3,nForL,2]

					If BYO->(MsSeek(xFilial("BYO")+aDadLim[nFor,2]))
						nValLim := BYO->BYO_VLRLIM
					Else
						nValLim := 0
					EndIf

					If nValLim > 0 .AND. nValProc > nValLim

						nPosPro := Ascan(aBD6, {|x| x[3]+x[4] = aDadLim[nFor,3,nForL,1]})

						If PLSPOSGLO(PLSINTPAD(),__aCdCri051[1],__aCdCri051[2],cLocalExec) .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri051[1]} )
							
							aadd(aRetCom,{{__aCdCri051[1],__aCdCri051[2]+"("+STR0110+aDadLim[nFor,2]+")","",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,""}}) //"Grupo de Limite de Vlr "
							cNivel := "BYO"

						// Alias e caminho da critica.
							PLSCOMPCRI(aRetCom,cNivel)

							lValido := .F.
						Endif

					EndIf
				Next
			Next
		EndIf

		nValProc := 0
	EndIf
//----------------------------------------------
// Validação Parcelamento de Co-Participacao ...
//----------------------------------------------
	If  &(BCL->BCL_ALIAS+"->(FieldPos('"+BCL->BCL_ALIAS+"_PARCOP'))") > 0 .and. ;
			&(BCL->BCL_ALIAS+"->(FieldPos('"+BCL->BCL_ALIAS+"_NPARCE'))") > 0 .and. ;
			&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_PARCOP") == '1' .and. ;
			&(BCL->BCL_ALIAS+"->"+BCL->BCL_ALIAS+"_NPARCE") > 0

		aRetCom := PLSVALPARC(aRetCom,@lValido,cLocalExec)

	Endif
//----------------------------------------------
// Glosa manual
//----------------------------------------------
	If PLSALIASEXI("B11")
		B11->( DbSetOrder(1) )
		cChaveBD6 := BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
		If B11->(MsSeek(xFilial("B11")+cChaveBD6))
			While !B11->( Eof() ) .And. B11->(B11_FILIAL+B11_CODOPE+B11_CODLDP+B11_CODPEG+B11_NUMERO) == xFilial("B11")+cChaveBD6

				PLSPOSGLO(PLSINTPAD(),AllTrim(B11->B11_CODGLO),AllTrim(B11->B11_DESGLO),cLocalExec)
				aAdd(aRetCom,{{AllTrim(B11->B11_CODGLO),AllTrim(B11->B11_DESGLO),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,B11->B11_SEQUEN,AllTrim(B11->B11_CODTPA),B11->B11_QTDGLO,B11->B11_VLRGLO,"2"}})

				B11->( DbSkip() )
			EndDo
			lValido := .F.
		EndIf
	EndIf

	If lCrit513   //caso está ativa devo voltar a variavel pois ja foram efetuados os calculo e tenho que exibir as criticas 513
		lValido :=.F.
	Endif


//-------------------------------------------------
// Monta o acriticas de acordo com a estrutura pre-definida...
//-------------------------------------------------
	If ! lValido .And. Len(aRetCom) > 0
		aAux := {}
		For nInd := 1 To Len(aRetCom)
			aAux2 := aClone(aRetCom[nInd])

			If  Type("aAux2[1][6]") <> "U"  
				__cCodPro := aAux2[1][6]+aAux2[1][7]  // Esta variável aqui não está sendo utilizada 
			Endif
			
			For nAux := 1 To Len(aAux2)
				cCodVet := aAux2[nAux,1]
				cDesVet := aAux2[nAux,2]
				cValVet := aAux2[nAux,3]
				If ! Empty(cCodVet)
					cNivcRI := aAux2[nAux,4]
					cTipo   := aAux2[nAux,5]
				Else
					cTipo   := ""
					cNivcRI := ""
				Endif

				If Len(aAux2[nAux]) >= 8 //cSequen novo item criado nas criticas padroes
					cSequen := aAux2[nAux,8]
				Else
					cSequen := ""
				Endif

				If Len(aAux2[nAux]) >= 9//Código PF. Novo item.
					cGrauPa := aAux2[nAux,9]
				Else
					cGrauPa := ""
				EndIf

				If Len(aAux2[nAux]) >= 10//Quantidade apresentada para glosa.
					nQtdApr := aAux2[nAux,10]
				Else
					nQtdApr := 0
				EndIf

				If Len(aAux2[nAux]) >= 11//Valor Apresentado para glosa.
					nVlrApr := aAux2[nAux,11]
				Else
					nVlrApr := 0
				EndIf

				If Len(aAux2[nAux]) >= 12//Tipo da Glosa 1-Eletronica 2-Manual
					cTipGlo := aAux2[nAux,12]
				EndIf

				If Len(aAux2[nAux]) >= 6
					If Ascan(aCodsProc,{|x| x = aAux2[nAux,6]+aAux2[nAux,7]}) == 0
						aadd(aCodsProc,aAux2[nAux,6]+aAux2[nAux,7])
					Endif
					aadd(aAux,{cCodVet,cDesVet,cValVet,cNivcRI,cTipo,aAux2[nAux,6],aAux2[nAux,7],cSequen,cGrauPa,nQtdApr,nVlrApr,cTipGlo})
				Else
					aadd(aAux,{cCodVet,cDesVet,cValVet,cNivcRI,cTipo,'','',cSequen,cGrauPa,nQtdApr,nVlrApr,cTipGlo})
				Endif
			Next
		Next
		aRetAux := {.F.,aClone(aAux)}

	Else
		If Len(aRetAux) > 0
			aRetAux[1] := lValido
		Else
			aRetAux := {.T.,{}}
			lValido := .T.
		Endif
	Endif

	BDX->(DbSetOrder(3))
	If BDX->(DbSeek(xFilial("BDX")+cChaveGui))
		While ! BDX->(Eof()) .And. BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV)==xFilial("BDX")+cChaveGui
			BDX->(RecLock("BDX",.F.))
			BDX->(DbDelete())
			BDX->(MsUnLock())
			BDX->(DbSkip())
		EndDo
	Endif

	If !aBDXSeAnGl[1] // conforme anotações acima caso ele entre aqui é gerado um bdx sem que va para a analise de glosa somente REGISTRA A glosa
		nRecBD6 := BD6->(Recno())
		nOrdBD6 := BD6->(IndexOrd())
		For nInd := 1 To Len(aBDXSeAnGl[2])

			If !Empty(aBDXSeAnGl[2][nInd][1]) .And. aBDXSeAnGl[2][nInd][1] <> cCodGlo
				cCodGlo := aBDXSeAnGl[2][nInd][1]
			Endif
			cCodPad := aBDXSeAnGl[2][nInd][6]
			cCodPro := aBDXSeAnGl[2][nInd][7]

			If Len(aBDXSeAnGl[2][nInd]) >= 8
				cSequen := aBDXSeAnGl[2][nInd][8]
			Else
				cSequen := ""
			Endif

			If Len(aBDXSeAnGl[2][nInd]) >= 9
				cDesPro := aBDXSeAnGl[2][nInd][9]
			Else
				cDesPro := BR8->(Posicione("BR8",1,xFilial("BR8")+cCodPad+cCodPro,"BR8_DESCRI"))
			Endif
			
			//Grava BDX da critica incluída no array aBDXSeAnGl
			BDX->(RecLock("BDX",.T.))
			BDX->BDX_FILIAL := xFilial("BDX")
			BDX->BDX_IMGSTA := "BR_VERMELHO"
			BDX->BDX_CODOPE := &(cAlias+"->"+cAlias+"_CODOPE")
			BDX->BDX_CODLDP := &(cAlias+"->"+cAlias+"_CODLDP")
			BDX->BDX_CODPEG := &(cAlias+"->"+cAlias+"_CODPEG")
			BDX->BDX_NUMERO := &(cAlias+"->"+cAlias+"_NUMERO")
			BDX->BDX_NIVEL  := If(!Empty(aBDXSeAnGl[2][nInd][1]),'1','')
			BDX->BDX_CODPAD := iF(Empty(cCodPad),BD6->BD6_CODPAD,cCodPad)
			BDX->BDX_CODPRO := If(Empty(cCodPro),BD6->BD6_CODPRO,cCodPro)
			BDX->BDX_DESPRO := If(Empty(cDesPro),BD6->BD6_DESPRO,cDesPro)
			BDX->BDX_SEQUEN := If(empty(cSequen),BD6->BD6_SEQUEN,cSequen)
			BDX->BDX_CODGLO := cCodGlo
			BDX->BDX_GLOSIS := cCodGlo
			BDX->BDX_DESGLO := aBDXSeAnGl[2][nInd][2]
			BDX->BDX_INFGLO := aBDXSeAnGl[2][nInd][3]
			BDX->BDX_TIPGLO := '2'

			BDX->BDX_TIPREG := '3' // ESSE TIPO 3 TEM QUE SER ASSIM POIS SE TRATA DE CRITICA AUTOMATICA OU SEJA NAO PRECISA PASSAR PELO ANALISTA DE CONTAS DE CASO ALTERAR PARA 1 OU 2 ESSAS CRITICAS IRA APARECER PARA O ANALISTA

			BDX->BDX_ACAO   := ''
			BDX->BDX_ORIMOV := cOriMov
			BD6->(DbSetOrder(1))
			If BD6->(MsSeek(xFilial('BD6')+cChaveGui+cSequen))
				BDX->BDX_PERGLO := Round((BD6->BD6_VLRPAG*100)/BD6->BD6_VLRMAN/BD6->BD6_QTDAPR,2)
				BDX->BDX_VLRGLO := BD6->BD6_VLRGLO
				BDX->BDX_RESPAL := ""
				BDX->BDX_VLRPAG := BD6->BD6_VLRPAG
				BDX->BDX_VLRMAN := BD6->BD6_VLRMAN
				BDX->BDX_VLRBPR := BD6->BD6_VLRBPR
				If lBDX_QTDPRO
					BDX->BDX_QTDPRO := BD6->BD6_QTDPRO
				EndIf
				If lBDX_DATPRO
					BDX->BDX_DATPRO := BD6->BD6_DATPRO
				EndIf

				nVlrApr := BD6->BD6_VLRAPR
				If nVlrApr == 0
					nVlrApr :=  PlsVlTxAP(1)
				EndIf
				BDX->BDX_VLRAPR := nVlrApr
			Endif

			If GetNewPar("MV_PLSREGL",.F.)
				If !EMPTY(BDX->BDX_NIVEL)
					BDX->BDX_VLRAP2 := BDX->BDX_VLRGLO
					BDX->BDX_PERGL2 := BDX->BDX_VLRGLO
					BDX->BDX_VLRGL2 := BDX->BDX_VLRGLO
				EndIf
			EndIf
			BDX->(MsUnLock())
		Next
	Endif
//--------------------------------------------
// erro de critica integridade atualiza campo de erro integridade e gravar bdx p relatorio consistencia...
//--------------------------------------------

	If ! aRetAux[1] .And. Len(aRetAux) >= 2 .And. Ascan(aRetAux[2],{ |x| x[1] == __aCdCri032[1]}) > 0 .And. &(cAlias+"->(FieldPos('"+cAlias+"_ERRO'"+"))") > 0

		&(cAlias)->(RecLock(cAlias,.F.))
		&(cAlias+"->"+cAlias+"_ERRO") := "1"
		&(cAlias)->(MsUnLock())

		aCriBDX := aClone(aRetAux[2])
		For nInd := 1 To Len(aCriBDX)
			cCodGlo := aCriBDX[nInd,1]
			cCodPad := aCriBDX[nInd,6]
			cCodPro := aCriBDX[nInd,7]

			If Len(aCriBDX[nInd]) >= 8
				cSequen := aCriBDX[nInd,8]
			Else
				cSequen := ""
			Endif

			If Len(aCriBDX[nInd]) >= 9
				cDesPro := aCriBDX[nInd,9]
			Else
				cDesPro := BR8->(Posicione("BR8",1,xFilial("BR8")+cCodPad+cCodPro,"BR8_DESCRI"))
			Endif

			BDX->(RecLock("BDX",.T.))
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
			BDX->(MsUnLock())
		Next
	Else
		If &(cAlias+"->(FieldPos('"+cAlias+"_ERRO'"+"))") > 0
			&(cAlias)->(RecLock(cAlias,.F.))
			&(cAlias+"->"+cAlias+"_ERRO") := "0"
			&(cAlias)->(MsUnLock())
		Endif
	Endif

	If lGerarLog
		PlsLogFil("",cArqLog)
		PlsLogFil(STR0111+Str(Seconds()-nHorGer,10,3),cArqLog) //"Tempo total "
		PlsLogFil("",cArqLog)
	Endif

	/* Verifico se todas as criticas encontradas (aRetAux[2]) estão configuradas
	para que a guia não entre em conferência, isto é, estão presentes no aBDXSeAnGl
	*/
	if 	!aRetAux[1] .and. len(aRetAux[2]) > 0 .and.;
		!aBDXSeAnGl[1] .and. len(aBDXSeAnGl[2]) > 0
		aRetAux[1] := VLDCRTSEGL(aRetAux,aBDXSeAnGl)
	endif

	//Limpo variaveis que tem muitos dados
	while len(aBD6) > 0 
		aDel( aBD6, 1 ) 
	    aSize( aBD6, Len( aBD6 ) - 1 ) 
	end
	aBD6 := nil

	while len(aBD7) > 0 
		aDel( aBD7, 1 ) 
	    aSize( aBD7, Len( aBD7 ) - 1 ) 
	end
	aBD7 := nil
	
Return({aRetAux,cNivel})

/*/{Protheus.doc} PLSA720GMF
Grava a mudanca de fase
@type function
@author tuliocesar
@since 13.06.00
@version 1.0
/*/
Function PLSA720GMF(cNextFase,cCpoFase,aCriticas,lAutori,cAlias,cNumGuia,lValido,lPagAto)
	LOCAL nFor
	LOCAL nFor2
	LOCAL nAux
	LOCAL cCodGlo
	LOCAL cCodPad
	LOCAL cCodPro
	LOCAL cChvPeg
	Local cCodDigP	:= PLSRETLDP(4)+","+PLSRETLDP(9)
	LOCAL bCond
	LOCAL cSequen
	LOCAL aArea := getArea()
	LOCAL nBDX_PAG := 0
	LOCAL nBDX_MAN := 0
	LOCAL nBDX_BPR := 0
	LOCAL nBDX_APR := 0
	LOCAL nBDX_GLO := 0
	LOCAL nBDX_PER := 0
	LOCAL nQTD_BDX := 0
	LOCAL lGravaBDX := .T.
	LOCAL nOldBDX  := 0
	LOCAL aBD6Cri  := {0,0,0} //[1] = Qtd Críticas do procedimento, [2] = BDX Recuperadas, [3] = BDX Novas
	/*VARIAVEIS DE FIELDPOS*/
	LOCAL lBD6_DTANAL := BD6->(FieldPos("BD6_DTANAL")) > 0
	LOCAL lBD7_DTANAL := BD7->(FieldPos("BD7_DTANAL")) > 0

	DEFAULT lValido:= .F.
	DEFAULT lPagAto:= .F.

//-------------------------------------------------
// Inicia transacao...
//-------------------------------------------------
	Begin Transaction
//-------------------------------------------------
// Atualiza a guia...
//-------------------------------------------------
		DbSelectArea(cAlias)
		RecLock(cAlias,.F.)

		If !lPagAto .and. &(cAlias+"->"+cAlias+"_TIPGUI") == G_REEMBOLSO
			&(cAlias+"->"+cAlias+"_FASE")   := PRONTA
		Else
			&(cAlias+"->"+cAlias+"_FASE")   := cNextFase
		Endif
		If cNextFase = PRONTA
			If &(cAlias+"->(FieldPos('"+cAlias+"_DTANAL'"+"))") > 0
				&(cAlias+"->"+cAlias+"_DTANAL") := dDataBase	//Data da mudanca de fase da guia
			Endif
		EndIf

		MsUnLock()

		BD6->(DbSetOrder(1))
		If BD6->(MsSeek(xFilial("BD6")+cNumGuia))

			//Ordena o array de críticas baseado no SEQUEN
			//aCriticas := aClone(aSort(aCriticas,,,{|x,y| x[8] < y[8]}))

			//Variável utilizada para garantir que a posição no array será vinculada à BD6
			nPosBD6Cri := 1

			While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == xFilial("BD6")+cNumGuia

				aBD6Cri := {0,0,0}

				BD6->(RecLock("BD6",.F.))

			//-------------------------------------------------
				// atualiza as glosas sugeridas pelo sistema...
			//-------------------------------------------------

				//Variável utilizada durante o recuperação das críticas anteriores												
				lGravaBDX := .T.					

				//Só entrará na gravação de glosa se o aCriticas possuir valor e, se a posição buscada no array tiver o sequen da BD6 ou, se o sequen for vazio, compara o CODPRO
				if 	(nPosBD6Cri <= len(aCriticas)) .and. (IIF(!empty(aCriticas[nPosBD6Cri][8]), BD6->BD6_SEQUEN == aCriticas[nPosBD6Cri][8], BD6->BD6_CODPRO == aCriticas[nPosBD6Cri][7]))

					For nFor := nPosBD6Cri To Len(aCriticas)
						//----------------------------------------------------
			// Analisa cada procedimento com a respectiva glosa...
						//----------------------------------------------------
					cCodGlo := aCriticas[nFor,1]
					cCodPad := aCriticas[nFor,6]
					cCodPro := aCriticas[nFor,7]

					If Len(aCriticas[nFor]) < 8
						bCond   := { || Alltrim(cCodPad+cCodPro) == Alltrim(BD6->(BD6_CODPAD+BD6_CODPRO)) }
					Else
						cSequen := aCriticas[nFor,8]
						If ! Empty(cSequen)
							bCond   := { || cSequen == BD6->BD6_SEQUEN }
						Else
							bCond   := { || Alltrim(cCodPad+cCodPro) == Alltrim(BD6->(BD6_CODPAD+BD6_CODPRO)) }
						Endif
					Endif

						If Eval(bCond)					
							//Nesse ponto, se o parâmetro MV_PLRECUG estiver como .T., irá avaliar se a crítica já foi analisada anteriormente
							//Caso exista crítica anterior analisada, verificamos se os valores do procedimento permanecem os mesmos. 
							//Se os valores forem os mesmos, recupera a crítica que foi analisada anteriormente e não gera novo registro na tabela BDX.
							//Se os valores forem diferentes, segue o fluxo normal e gera os novos registros na BDX.
							if GetNewPar("MV_PLRECUG", .T.)						
								BDX->(DbSetOrder(1)) //BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_CODPAD+BDX_CODPRO+BDX_SEQUEN+BDX_CODGLO
								
								//Busca BDX antiga
								nOldBDX := SeekOldBDX({BD6->BD6_CODOPE,BD6->BD6_CODLDP,BD6->BD6_CODPEG,BD6->BD6_NUMERO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,cCodGlo,BD6->BD6_VLRBPR})
								
								if nOldBDX > 0
								
									//Armazenamos a quantidade de críticas recuperadas para manter o fluxo da próxima fase correta:
									//Se todas as críticas forem recuperadas, a próxima fase da guia será pronta
									//Se a quantidade for diferente, isto é, alguma crítica for nova, a proxima fase permanece em conferência
									aBD6Cri[1] += nOldBDX
									aBD6Cri[2] += nOldBDX								 
																		
									//Nesse ponto, já foram recuperadas todas as BDX vinculadas ao BD6 atual
									//Para garantir que o array não será percorrido indevidamente, incremento uma posição se o CODGLO, SEQUEN e CODPRO sejam iguais.
									while 	nPosBD6Cri <= len(aCriticas) 					.and. ;
											aCriticas[nPosBD6Cri,8] == BD6->BD6_SEQUEN 	.and. ;
											aCriticas[nPosBD6Cri,1] == cCodGlo				.and. ;
											aCriticas[nPosBD6Cri,7] == BD6->BD6_CODPRO
												
										nPosBD6Cri++
									enddo
									
									//Se encontrou e recuperou BDX, não irá gravar novos registros
									lGravaBDX := .F.																	
								else
									lGravaBDX := .T.
								endif
							endif

							if lGravaBDX			
						BDU->(DbSetOrder(1))
								If !BDU->(MsSeek(xFilial("BDU")+cNumGuia+BD6->(BD6_CODPAD+BD6_CODPRO+BD6_SEQUEN)))
							BDU->(RecLock("BDU",.T.))
							BDU->BDU_FILIAL := xFilial("BDU")
							BDU->BDU_IMGSTA := "BR_VERMELHO"
							BDU->BDU_CODOPE := &(cAlias+"->"+cAlias+"_CODOPE")
							BDU->BDU_CODLDP := &(cAlias+"->"+cAlias+"_CODLDP")
							BDU->BDU_CODPEG := &(cAlias+"->"+cAlias+"_CODPEG")
							BDU->BDU_NUMERO := &(cAlias+"->"+cAlias+"_NUMERO")
							BDU->BDU_NIVEL  := aCriticas[nFor,4]
							BDU->BDU_CODPAD := cCodPad
							BDU->BDU_CODPRO := cCodPro
							BDU->BDU_DESPRO := If(!Empty(BD6->BD6_DESPRO),BD6->BD6_DESPRO,Posicione("BR8",1,xFilial("BR8")+cCodPad+cCodPro,"BR8_DESCRI"))
							BDU->BDU_SEQUEN := BD6->BD6_SEQUEN
							BDU->BDU_TIPO   := aCriticas[nFor,5]
							BDU->BDU_TIPGLO := "1"
							BDU->BDU_ORIMOV := BD6->BD6_ORIMOV
							BDU->(MsUnLock())
						EndIf

						BCT->(DbSetOrder(1))
						BCT->(MsSeek(xFilial("BCT")+BDU->BDU_CODOPE+cCodGlo))
				//-------------------------------------------------
				// Vai alimentar o BDX. o valor de glosa ja esta calculado
				//-------------------------------------------------
						nBDX_PAG := 0
						nBDX_MAN := 0
						nBDX_BPR := 0
						nBDX_APR := 0
						nBDX_GLO := 0
						nBDX_PER := 0
						PLSA720GCr(aCriticas[nFor,4],cCodGlo,aCriticas,nFor,cAlias,cNumGuia,"1",@nBDX_PAG,@nBDX_MAN,@nBDX_BPR,@nBDX_APR,@nBDX_GLO,@nBDX_PER,lValido,@nQTD_BDX)

								nPosBD6Cri++
								aBD6Cri[1]++
								aBD6Cri[3]++
								
								//Percorre o array de críticas buscando a mesma glosa e procedimento para gravar o descritivo da crítica	
								while 	nPosBD6Cri <= len(aCriticas) .and. ;
									aCriticas[nPosBD6Cri,8] == BD6->BD6_SEQUEN	.and. ;
									aCriticas[nPosBD6Cri,1] == cCodGlo			.and. ;
									aCriticas[nPosBD6Cri,7] == BD6->BD6_CODPRO
								
									//Grava todo o descritivo da crítica
									PLSA720GCr(aCriticas[nPosBD6Cri,4],cCodGlo,aCriticas,nPosBD6Cri,cAlias,cNumGuia,"2",nBDX_PAG,nBDX_MAN,nBDX_BPR,nBDX_APR,nBDX_GLO,nBDX_PER,lValido,nQTD_BDX)							

									nPosBD6Cri++
									aBD6Cri[1]++
									aBD6Cri[3]++
							Enddo
							EndIf
						Endif									
						
						//Se o sequencial ou código do procedimento não forem iguais aos posicionados na BD6, encerro a iteração da crítica
						//Na proxima iteração do próximo BD6, será iniciado a partir do último nPosBD6Cri
						if 	nPosBD6Cri > len(aCriticas) .or. ;
							aCriticas[nPosBD6Cri,8] <> BD6->BD6_SEQUEN .or. ;
							aCriticas[nPosBD6Cri,7] <> BD6->BD6_CODPRO

							EXIT
						Else
							//Se está no mesmo procedimento, atribuo à posição do 'for' o dado armazenado na busca anterior - 1, para que seja posicionado corretamente no 'next' do 'for'.
							nFor := nPosBD6Cri-1
						endif						
					next nFor
				endif
				
				//Checa se todas as críticas foram recuperadas na BDX
				//Caso tenham sido recuperadas, a fase será alterada para PRONTA 
				if (aBD6Cri[1] > 0) .and. (aBD6Cri[3] == 0) .and. (aBD6Cri[1] == aBD6Cri[2])
					cNextFase := PRONTA
					&(cAlias+"->"+cAlias+"_FASE") := PRONTA
				endif
				
				BD6->BD6_FASE   := cNextFase
				
				If cNextFase = PRONTA
					If lBD6_DTANAL
						BD6->BD6_DTANAL := dDataBase	//Data da mudanca de fase da guia
					Endif
						Endif

				BD7->(DbSetOrder(1))
				If BD7->(MsSeek(xFilial("BD7")+cNumGuia+BD6->BD6_SEQUEN))
					While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
							xFilial("BD7")+cNumGuia+BD6->BD6_SEQUEN

						BD7->(RecLock("BD7",.F.))
						BD7->BD7_FASE   := cNextFase
						If cNextFase = PRONTA
							If lBD7_DTANAL
								BD7->BD7_DTANAL := dDataBase	//Data da mudanca de fase da guia
					Endif
					Endif
						BD7->(MsUnLock())

						BD7->(DbSkip())
			EndDo
		EndIf

				//-------------------------------------------------
				// Verifica quantas criticas existem para fazer o rateio do valor da glosa
				//-------------------------------------------------
				nQTD_BDX := 0
				For nFor := 1 To Len(aCriticas)
					If !Empty(aCriticas[nFor,1]) .and.;
							AllTrim(aCriticas[nFor,6]) == AllTrim(BD6->BD6_CODPAD) .and.;
							AllTrim(aCriticas[nFor,7]) == AllTrim(BD6->BD6_CODPRO)
						nQTD_BDX++
					Endif
				Next

//-------------------------------------------------
				// Se houve critica automatica, glosa o evento automaticamente
//-------------------------------------------------
				If nQTD_BDX > 0 .and. lGravaBDX
					If BD6->BD6_VLRMAN > BD6->BD6_VLRPAG
						BD6->BD6_VLRGLO := BD6->BD6_VLRMAN - BD6->BD6_VLRPAG
					Else
						BD6->BD6_VLRGLO := BD6->BD6_VLRPAG - BD6->BD6_VLRMAN
					Endif
				Endif

				BD6->(MsUnLock())
				
				//Se não houve gravação da BDX, calcula-se o valor para BD7 e BD6 na função PLVLBDXBD7
				if !lGravaBDX
					PLVLBDXBD7(BD6->(Recno()))
					
					//Calcula totais das guias
					//cCodOpe,cCodLDP,cCodPeg,cNumero,cOriMov
					PLTOTGUIQR( {BD6->BD6_CODOPE,BD6->BD6_CODLDP,BD6->BD6_CODPEG,BD6->BD6_NUMERO,BD6->BD6_ORIMOV}, BD6->BD6_TIPGUI, .T.)
				endif
							
				BD6->( DbSkip() )
			EndDo
		Endif
		
		//--------------------------------------------------
		// Atualiza status do PEG. Mas se estiver em local genérico ou Off-Line, nada é atualizado
		//--------------------------------------------------
		if GetNewPar("MV_PLSTPEG",.F.) .And. !( &(cAlias+"->"+cAlias+"_CODLDP") $ (cCodDigP) )
		
			BCI->(dbSetOrder(1))//BCI_FILIAL + BCI_CODOPE + BCI_CODLDP + BCI_CODPEG + BCI_FASE + BCI_SITUAC
			cChvPeg := &(cAlias+"->"+cAlias+"_CODOPE")+&(cAlias+"->"+cAlias+"_CODLDP")+&(cAlias+"->"+cAlias+"_CODPEG")
			if BCI->(msSeek(xFilial("BCI")+cChvPeg)) .and. empty(BCI->BCI_PROCES)
				PLSM190Pro(,,,,,,,,,,,.f.,.t.,BCI->(Recno()))
			endIf
		endIf
			
		If Existblock("PLS720G1")
			ExecBlock("PLS720G1",.F.,.F.,{cAlias,cNumGuia})
		endIf
		
	End Transaction

RestArea(aArea)
//-------------------------------------------------
// Fim da Rotina...
//-------------------------------------------------
Return

/*/{Protheus.doc} PLSA720GCR
Grava dados
@type function
@author tuliocesar
@since 13.06.00
@version 1.0
/*/
Static Function PLSA720GCr(cNivel,cCodGlo,aCriticas,nFor,cAlias,cNumGuia,cTipReg,nBDX_PAG,nBDX_MAN,nBDX_BPR,nBDX_APR,nBDX_GLO,nBDX_PER,lValido,nQTD_BDX)
	LOCAL cChavePes 	:= ""
	LOCAL cSQL 			:= ""
	LOCAL lTemComp 		:= .T.
	LOCAL nVlrApr 		:= 0
	LOCAL nVlrBpr 		:= 0
	LOCAL nVlrGlo		:= 0
	LOCAL nVlrMan		:= 0
	LOCAL nVlrPag		:= 0
	LOCAL nVlTxAp		:= 0
	LOCAL nVlTxPg		:= 0
	LOCAL nVlrInf		:= 0
	LOCAL nQtdInf		:= 0
	LOCAL nQtdApr		:= 0
	LOCAL aArea 		:= GetArea()
	LOCAL aRet			:= {}
	LOCAL cUNM			:= ""
	/*VARIAVEIS DE FIELDPOS*/
	LOCAL lBDX_QTDPRO   := BDX->(FieldPos("BDX_QTDPRO")) > 0
	LOCAL lBDX_DATPRO   := BDX->(FieldPos("BDX_DATPRO")) > 0
	LOCAL lBDX_VLRGL2   := BDX->(FieldPos("BDX_VLRGL2")) > 0
	Local lUsrGen		:= .F.

	DEFAULT lValido 	:= .F.
	DEFAULT nQTD_BDX	:= 1

	BDX->( DbSetOrder(2) )

	If ! "BDX_SEQUEN" $ BDX->( IndexKey() )
		Conout("**************************************************************************************************************************************")
		Conout("SIGAPLS - "+STR0040) //"Por favor altere o indice BDX numero 2 para"
		Conout("-> BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_CODPAD+BDX_CODPRO+BDX_SEQUEN+BDX_CODGLO+BDX_TIPREG+BDX_INFGLO")
		Conout("**************************************************************************************************************************************")
		cChavePes := cNumGuia+BD6->BD6_CODPAD+BD6->BD6_CODPRO+cCodGlo+cTipReg+AllTrim(aCriticas[nFor,3])
	Else
		cChavePes := cNumGuia+BD6->BD6_CODPAD+BD6->BD6_CODPRO+BD6->BD6_SEQUEN+cCodGlo+cTipReg+AllTrim(aCriticas[nFor,3])
	EndIf
	
	IF  GetNewPar("MV_PLTPUNL",.F.) // Determina que mesmo for tipo de participação 'UNL' devemos Apresentar o Valor de Glosa para analise no Contas Medicas
		If BD7->(MsSeek(xFilial("BD7")+cNumGuia+BD6->BD6_SEQUEN) )	
			If  BD7->BD7_CODUNM =="UNL"
				BD6->( RecLock("BD6",.F.) )
				BD6->BD6_VLRMAN	:= BD7->BD7_VLRAPR*BD6->BD6_QTDPRO
				BD6->BD6_VLRGLO	:= BD7->BD7_VLRAPR*BD6->BD6_QTDPRO
				BD6->BD6_VLRBPR:= 0
				BD6->BD6_VLRAPR := BD7->BD7_VLRAPR
				BD6->(MsUnLock())
	
				BD7->( RecLock("BD7",.F.) )			
				BD7->BD7_VLRMAN	:= BD7->BD7_VLRAPR*BD6->BD6_QTDPRO
				BD7->BD7_VLRGLO	:= BD7->BD7_VLRAPR*BD6->BD6_QTDPRO
				BD7->BD7_VLRBPR:= 0
				BD7->(MsUnLock())
	
			Endif
		Endif
	Endif
	BA1->(DbSetOrder(2))
	If BA1->(MsSeek(xFilial("BA1") + BD6->BD6_CODOPE + BD6->BD6_CODEMP + BD6->BD6_MATRIC + BD6->BD6_TIPREG + BD6->BD6_DIGITO)) .AND. AllTrim(BA1->BA1_NOMUSR) == "USUARIO GENERICO" // BD6->BD6_VLRBPR == 0 //Incluído para que críticas como a 508 passem a exibir e gravar valor de glosa
		If BD7->(MsSeek(xFilial("BD7")+cNumGuia) )

			BD6->( RecLock("BD6",.F.) )
			BD6->BD6_VLRMAN	:= BD6->BD6_VLRAPR * BD6->BD6_QTDAPR
			BD6->BD6_VLRGLO	:= BD6->BD6_VLRAPR * BD6->BD6_QTDAPR
			BD6->BD6_VLRBPR	:= 0
			BD6->BD6_VLRPAG	:= BD6->BD6_VLRAPR * BD6->BD6_QTDAPR
			BD6->(MsUnLock())

			lUsrGen := .T.
		EndIf
	Endif

	If ! BDX->( MsSeek(xFilial("BDX")+cChavePes) ) .Or. ( Len(aCriticas[nFor]) >= 9 .And. !Empty( aCriticas[nFor,9] ) )

		BDX->( RecLock("BDX",.T.) )

		BDX->BDX_FILIAL 	:= xFilial("BDX")
		BDX->BDX_IMGSTA 	:= "BR_VERMELHO"
		BDX->BDX_CODOPE 	:= &(cAlias+"->"+cAlias+"_CODOPE")
		BDX->BDX_CODLDP 	:= &(cAlias+"->"+cAlias+"_CODLDP")
		BDX->BDX_CODPEG 	:= &(cAlias+"->"+cAlias+"_CODPEG")
		BDX->BDX_NUMERO 	:= &(cAlias+"->"+cAlias+"_NUMERO")
		BDX->BDX_NIVEL  	:= cNivel
		BDX->BDX_CODPAD 	:= BD6->BD6_CODPAD
		BDX->BDX_CODPRO 	:= BD6->BD6_CODPRO
		BDX->BDX_DESPRO 	:= If(!Empty(BD6->BD6_DESPRO),BD6->BD6_DESPRO,BR8->(Posicione("BR8",1,xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO),"BR8_DESCRI")))
		BDX->BDX_SEQUEN 	:= BD6->BD6_SEQUEN
		BDX->BDX_CODGLO 	:= cCodGlo
		BDX->BDX_GLOSIS 	:= cCodGlo
		BDX->BDX_DESGLO 	:= aCriticas[nFor,2]
		BDX->BDX_INFGLO 	:= aCriticas[nFor,3]
		BDX->BDX_TIPGLO 	:= "1"
		BDX->BDX_ORIMOV 	:= BD6->BD6_ORIMOV
		nQtdApr		    	:= BD6->BD6_QTDAPR

		If lBDX_QTDPRO
			If nQtdApr>0
				BDX->BDX_QTDPRO := Iif(BD6->BD6_QTDPRO>nQtdApr,nQtdApr,BD6->BD6_QTDPRO)
			Else
				BDX->BDX_QTDPRO := BD6->BD6_QTDPRO
			EndIf
		EndIf
		If lBDX_DATPRO
			BDX->BDX_DATPRO := BD6->BD6_DATPRO
		EndIf
	//------------------------------------------------
	// Critica principal
	//------------------------------------------------
		If cTipReg == "1"
			BDX->BDX_RESPAL := ""
			BDX->BDX_TIPREG := cTipReg
			BDX->BDX_VLRPAG := IIF( !(EmpTy(AllTrim(BD6->BD6_MOTBPG))) .OR. BD6->BD6_BLOPAG == "1", 0, BD6->BD6_VLRPAG)
			nBDX_PAG        := BDX->BDX_VLRPAG
			BDX->BDX_VLRMAN := BD6->BD6_VLRMAN
			nBDX_MAN        := BDX->BDX_VLRMAN
			BDX->BDX_VLRBPR := BD6->BD6_VLRBPR
			nBDX_BPR        := BDX->BDX_VLRBPR
			nVlrApr := BD6->BD6_VLRAPR
			If nVlrApr == 0
				nVlrApr := PlsVlTxAP(1)
			EndIf

			BDX->BDX_VLRAPR	:= nVlrApr
			BDX->BDX_VLRGLO := IIF( !(EmpTy(AllTrim(BD6->BD6_MOTBPG))) .OR. BD6->BD6_BLOPAG == "1", BD6->BD6_VLRPAG, BD6->BD6_VLRGLO)

			BDX->BDX_PERGLO := IIF( !(EmpTy(AllTrim(BD6->BD6_MOTBPG))) .OR. BD6->BD6_BLOPAG == "1", 100, Round((BDX->BDX_VLRGLO*100)/BD6->BD6_VLRMAN/BD6->BD6_QTDAPR,2 ))
			If lBDX_VLRGL2
				BDX->BDX_VLRGL2 := BDX->BDX_VLRGLO
				BDX->BDX_PERGL2 := BDX->BDX_PERGLO
			Endif
			nBDX_PER		  := BDX->BDX_PERGLO
			nBDX_GLO		  := BDX->BDX_VLRGLO

			If lValido
				If nBDX_PAG > 0
					BDX->BDX_ACAO := "2"
				Else
					BDX->BDX_ACAO := "1"
				EndIf
			EndIf
		Else
			BDX->BDX_TIPREG := cTipReg
			BDX->BDX_VLRPAG := nBDX_PAG
			BDX->BDX_VLRMAN := nBDX_MAN
			BDX->BDX_VLRBPR := nBDX_BPR
			BDX->BDX_VLRAPR := nBDX_APR
			BDX->BDX_PERGLO := nBDX_PER
			BDX->BDX_VLRGLO := nBDX_GLO
		EndIf

	//-------------------------------------------------
	// Grava bdx
	//-------------------------------------------------
		BDX->(MsUnLock())
/* comentado para ajuste futuro
	If lUsrGen .AND. cAlias == "BD5"
		BD5->(RecLock("BD5", .F.))
			BD5->BD5_VLRGLO := BD5->BD5_VLRGLO + BDX->BDX_VLRGLO
			BD5->BD5_VLRMAN := BD5->BD5_VLRMAN + BDX->BDX_VLRMAN
			BD5->BD5_VLRPAG := BD5->BD5_VLRMAN - BD5->BD5_VLRGLO
		BD5->(MsUnLock())
	ElseIf lUsrGen .AND. cAlias == "BE4"
		BE4->(RecLock("BE4", .F.))
			BE4->BE4_VLRGLO := BE4->BE4_VLRGLO + BDX->BDX_VLRGLO
			BE4->BE4_VLRBPR := BE4->BE4_VLRBPR + BDX->BDX_VLRMAN
			BE4->BE4_VLRPAG := BE4->BE4_VLRBPR - BE4->BE4_VLRGLO
		BD5->(MsUnLock())
	EndIf
	*/
	ElseIf BDX->( Found() ) .And. cTipReg == "1"

		BDX->( RecLock("BDX",.F.) )

		//------------------------------------------------
		// Valor e percentual da glosa
		//------------------------------------------------
		BDX->BDX_VLRGLO := BD6->BD6_VLRGLO

		BDX->BDX_PERGLO := Round((BDX->BDX_VLRGLO*100)/BD6->BD6_VLRMAN,2 )
		If lBDX_VLRGL2
			BDX->BDX_VLRGL2 := BDX->BDX_VLRGLO
			BDX->BDX_PERGL2 := BDX->BDX_PERGLO
		Endif
		nBDX_PER		  := BDX->BDX_PERGLO
		nBDX_GLO		  := BDX->BDX_VLRGLO

		BDX->BDX_VLRPAG := BD6->BD6_VLRPAG
		nBDX_PAG        := BDX->BDX_VLRPAG

	//-------------------------------------------------
	// Grava bdx
	//-------------------------------------------------
		BDX->(MsUnLock())
	EndIf

	RestArea(aArea)

//-------------------------------------------------
// Fim da rotina
//-------------------------------------------------
Return

/*/{Protheus.doc} PLSA720GAT
Gatilho do campo BD6_CODPRO
@type function
@author tuliocesar
@since 13.02.03
@version 1.0
/*/
Function PLSA720GAT()
	LOCAL cMacro
	LOCAL cAlias    := BCL->BCL_ALIAS
	LOCAL cTipoGuia := BCL->BCL_TIPGUI
	LOCAL cCodPla   := ""
	LOCAL cOpeOri   := ""
	LOCAL aCodTab
	LOCAL cCodTab:= ""
	LOCAL cRegExe:= ""
	LOCAL cSigExe:= ""
	LOCAL cEstExe:= ""
	LOCAL cCdPfRe:= ""
	LOCAL nFor
	LOCAL nI
	LOCAL aDadUsr := PLSGETUSR()
	LOCAL dDatPro := IIF(EMPTY(M->BD6_DATPRO), Iif(BR8->BR8_TPPROC != '6',dDataBase,&("M->"+cAlias+"_DATPRO")), M->BD6_DATPRO)
	LOCAL cCodPro := M->BD6_CODPRO
	LOCAL cCodPad := M->BD6_CODPAD
	LOCAL cCodSeq := M->BD6_SEQUEN
	LOCAL nQtdPro := M->BD6_QTDPRO
	LOCAL nPos	  := 0
	LOCAL nSize	  := 0
	LOCAL nInd	  := 0
	LOCAL aRetB43 := {}
	LOCAL cSequen := M->BD6_SEQUEN
	LOCAL lHonor  := .F.
	LOCAL aPartic := {}
	LOCAL cGraPa  := ""

	If Len(aDadUsr) >= 11
		cCodPla := aDadUsr[11]
	Endif

	If Len(aDadUsr) >= 45
		cOpeOri := aDadUsr[45]
	Endif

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
	If M->BD6_QTDAPR>0 .and. M->BD6_QTDAPR < M->BD6_QTDPRO
		nQtdPro := M->BD6_QTDAPR
	Endif

	PlMonQtPer(cCodSeq,cCodPad,cCodPro,nQtdPro,.T.,nil,IIf(!Empty (&("M->"+cAlias+"_DATPRO")),&("M->"+cAlias+"_DATPRO"),nil),,,,,BCI->BCI_CODRDA,,,,,)
//-------------------------------------------------
// Monta itens do pacote
//-------------------------------------------------
	If ReadVar() == "M->BD6_CODPRO" .And. BR8->BR8_TPPROC == '6'
		If PLSALIASEXI("B43") .and. Type('aColsB43') <> 'U' .and. Type('aHeaderB43') <> 'U' .and. Type('aVetTrabB43') <> 'U'
			PlAliPac(M->BD6_CODPAD,M->BD6_CODPRO,nil,dDatPro,cAlias,aColsB43,aHeaderB43,aVetTrabB43,cSequen)
		Endif
	Endif
//-------------------------------------------------
// Monta os subitens da conta...
//-------------------------------------------------
	If  ReadVar() == "M->BD6_CODPRO" .and. cTipoGuia $ G_SADT_ODON+"|"+G_SOL_INTER+"|"+G_RES_INTER+"|"+G_HONORARIO+"|"+G_REC_GLOSA

		aCodTab := PLSRETTAB(M->BD6_CODPAD,M->BD6_CODPRO,If(Empty(&("M->"+cAlias+"_DATPRO")),dDatPro,&("M->"+cAlias+"_DATPRO")),;
			&("M->"+cAlias+"_OPERDA"),&("M->"+cAlias+"_CODRDA"),;
			&("M->"+cAlias+"_CODESP"),"",&("M->"+cAlias+"_CODLOC"),;
			dDatPro,"1",cOpeOri,cCodPla,"1","1",nil,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(cTipoGuia==G_REEMBOLSO))

		If aCodTab[1]
			cCodTab := aCodTab[3]
		Endif

		If Type("M->"+cAlias+"_REGEXE") <> "U"
			cRegExe:= &("M->"+cAlias+"_REGEXE")
		Endif

		If Type("M->"+cAlias+"_SIGEXE") <> "U"
			cSigExe:= &("M->"+cAlias+"_SIGEXE")
		Endif

		If Type("M->"+cAlias+"_ESTEXE") <> "U"
			cEstExe:= &("M->"+cAlias+"_ESTEXE")
		Endif

		If Type("M->"+cAlias+"_CDPFRE") <> "U"
			cCdPfRe:= &("M->"+cAlias+"_CDPFRE")
		Endif

		If Type("M->"+cAlias+"_DATPRO") <> "U"
			dDatPro := &("M->"+cAlias+"_DATPRO")
		Endif

		If Type("M->"+cAlias+"_GRAPAR") <> "U"
			cGraPa := &("M->"+cAlias+"_GRAPAR")
			If ! Empty(cGraPa)
				aadd(aPartic, {	cGraPa, cCodSeq, M->BD6_CODPAD+M->BD6_CODPRO, 0,cRegExe,cSigExe,cEstExe,0 } )
				lHonor := .T.
			Endif
		Endif

		PLS720IBD7("0",0,M->BD6_CODPAD,M->BD6_CODPRO,cCodTab,&("M->"+cAlias+"_OPERDA"),&("M->"+cAlias+"_CODRDA"),;
			cRegExe,cSigExe,cEstExe,;
			cCdPfRe,&("M->"+cAlias+"_CODESP"),&("M->"+cAlias+"_CODLOC+"+"M->"+cAlias+"_LOCAL"),"2",M->BD6_SEQUEN,BCL->BCL_CDORIT,BCL->BCL_TIPGUI,;
			Iif(Empty(M->BD6_DATPRO),&("M->"+cAlias+"_DATPRO"),M->BD6_DATPRO),nil,nil,;
			nil,nil,nil,nil,cCodpla,nil,aPartic,nil,lHonor)

	Endif

Return(.T.)

/*/{Protheus.doc} PLSA720PRO
@type function
@author tuliocesar
@since 13.02.03
@version 1.0
/*/
Function PLSA720PRO()
	LOCAL cCodPro
	LOCAL cCodPad
	LOCAL cSequen

	If cTipoGuia == G_CONSULTA
		cCodPad := M->BD5_CODPAD
		cCodPro := M->BD5_CODPRO
		cSequen := "001"
	ElseIf cTipoGuia $ G_SADT_ODON+"|"+G_SOL_INTER+"|"+G_RES_INTER+"|"+G_HONORARIO+"|"+G_REC_GLOSA
		cCodPad := oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPAD",oBrwBD6:aHeader)]
		cCodPro := oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPRO",oBrwBD6:aHeader)]
		cSequen := oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_SEQUEN",oBrwBD6:aHeader)]
	Endif

Return(cCodPad+cCodPro+cSequen)

/*/{Protheus.doc} PLSA720BD7
Valoriza os subitens das guias de acordo com regras.
@type function
@author TOTVS
@since 13.02.03
@version 1.0
/*/
Function PLSA720BD7(aAux,nVlrTot,cLocalExec,nPercHEsp,aVlBloq,nPrTxPag,aCri,nVlrTBlo,nDifUs,nVlrDifUs,aBDXSeAnGl,lRecGlo)
	LOCAL nAux
	LOCAL nInd
	LOCAL cKeyAux   := ""
	LOCAL lRet      := .T.
	LOCAL nDesconto := 0
	LOCAL nAcrescimo:= 0
	LOCAL nQtdCH    := 0
	LOCAL cChaveAnt	:= ""
	LOCAL cChaveAntI:= ""
	LOCAL aRegsSalv := {}
	LOCAL aStrucBD7 := BD7->(DbStruct())
	LOCAL nVlrPagSlv
	LOCAL cMVPLSUNCD := GetNewPar("MV_PLSUNCD","FIL")
	LOCAL nTotCenPTU := GetNewPar("MV_PLCEPTU",0)
	LOCAL cSequen
	LOCAL cOldCodPro
	LOCAL nPercCalc  := 0
	LOCAL nPercDifa  := GetNewPar("MV_PLSDIFA",0.02)
	LOCAL lCalcDop
	LOCAL lFlag      := .F.
	LOCAL lBloPagBD6 := .F.
	LOCAL nOrdBD6
	LOCAL nRecBD6
	LOCAL nRecBD7
	LOCAL nVlrPag  := 0  //Valor p/ Pagamento (nVlrMan-nVlrGlo)
	LOCAL nVlrApr  := 0  //Valor apresentado
	LOCAL nVlrCon  := 0  //Valor contratado
	LOCAL nVlrMan  := 0  //Valor Base p/ Pagamento
	LOCAL nVlrGlo  := 0  //Valor da glosa
	LOCAL nVlrTmp  := 0
	LOCAL nPerGlo  := 0
	LOCAL cTipGloPro
	LOCAL lGlosaApr
	LOCAL nTTVlrPag := 0  //Valor p/ Pagamento (nVlrMan-nVlrGlo)
	LOCAL nTTVlrCon := 0  //Valor contratado
	LOCAL nTTVlrMan := 0  //Valor Base p/ Pagamento
	LOCAL nTTVlrGlo := 0  //Valor Base p/ Pagamento
	LOCAL nQtdApr   := BD6->BD6_QTDAPR
	LOCAL nQtdPro   := BD6->BD6_QTDPRO
	LOCAL nQtdAprRea:= IF(nQtdApr>0,nQtdApr,nQtdPro)
	LOCAL cMatCob   := IF(BD6->(FieldPos("BD6_MATCOB"))>0,BD6->BD6_MATCOB,"")
	LOCAL cNomCob   := IF(BD6->(FieldPos("BD6_NOMCOB"))>0,BD6->BD6_NOMCOB,"")
	LOCAL dDatCob   := IF(BD6->(FieldPos("BD6_DATCOB"))>0,BD6->BD6_DATCOB,ctod(""))
	LOCAL cHorCob   := IF(BD6->(FieldPos("BD6_HORCOB"))>0,BD6->BD6_HORCOB,"")
	LOCAL cMatrUsr  := BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO)
	LOCAL dDatPro   := BD6->BD6_DATPRO
	LOCAL cHorPro   := BD6->BD6_HORPRO
	LOCAL cNomUsr   := BD6->BD6_NOMUSR
	LOCAL cMatAnt   := BD6->BD6_MATANT
	LOCAL aRetUnd
	LOCAL nForUnd
	LOCAL nVlrTotApr := 0
	LOCAL nVlrPagLiq := 0
	LOCAL nVlrDopTmp:= 0
	LOCAL nVlrTxPg  := 0
	LOCAL lExit		:= .F.
	LOCAL nSlvMan   := 0
	LOCAL nSlvPag   := 0
	LOCAL nSlvGlo   := 0
	LOCAL cTipGlo  := If(BD6->BD6_VLRAPR>0,"1","2")
	LOCAL aBloq    := {}
	LOCAL cCodUnd
	LOCAL lFoundBD7
	LOCAL nSomaPerc:= 0
	LOCAL nTotGlo := 0
	LOCAL nTotPag := 0
	LOCAL nTotMan := 0
	LOCAL nTTVlrCBl := 0
	LOCAL nTTVlrMBl := 0
	LOCAL lFindBD6 	:= .F.
	LOCAL lPagAlgum := .F.
      //"1" - Valor apresentado no item
      //"2" - Valor apresentado no subitem
	LOCAL lUsouBC1  := .F.
	LOCAL aRetFx
	LOCAL nCalcDesc   := 0
	LOCAL nCalcDsTOT  := 0
	/*VARIAVEIS DE FIELDPOS*/
	LOCAL lBD6_PERDES := BD6->(FieldPos("BD6_PERDES")) > 0 //BD6
	LOCAL lBD6_VLRDES := BD6->(FieldPos("BD6_VLRDES")) > 0
	LOCAL lBD6_TABDES := BD6->(FieldPos("BD6_TABDES")) > 0
	LOCAL lBD6_ENVCON := BD6->(FieldPos("BD6_ENVCON")) > 0
	LOCAL lBD6_SEQREL := BD6->(FieldPos("BD6_SEQREL")) > 0
	LOCAL lBC1_DATBLO := BC1->(FieldPos("BC1_DATBLO")) > 0 //BC1
	LOCAL lBC1_PERACR := BC1->(FieldPos("BC1_PERACR")) > 0
	LOCAL lBD7_TIPCOE := BD7->(FieldPos("BD7_TIPCOE")) > 0 //BD7
	LOCAL lBD7_DSCCLI := BD7->(FieldPos("BD7_DSCCLI")) > 0
	LOCAL lBD7_ACCCLI := BD7->(FieldPos("BD7_ACCCLI")) > 0
	LOCAL lBD7_FATMUL := BD7->(FieldPos("BD7_FATMUL")) > 0
	LOCAL lBD7_REFTDE := BD7->(FieldPos("BD7_REFTDE")) > 0
	LOCAL lBD7_TIPEVE := BD7->(FieldPos("BD7_TIPEVE")) > 0
	LOCAL lBD7_VTXPCT := BD7->(FieldPos("BD7_VTXPCT")) > 0
	LOCAL lBD7_VLTXPG := BD7->(FieldPos("BD7_VLTXPG")) > 0
	LOCAL lBD7_PRTXPG := BD7->(FieldPos("BD7_PRTXPG")) > 0
	LOCAL lBD7_VTXPAP := BD7->(FieldPos("BD7_VTXPAP")) > 0
	LOCAL lBD7_UTHRES := BD7->(FieldPos("BD7_UTHRES")) > 0
	LOCAL lBD7_USDIF  := BD7->(FieldPos("BD7_USDIF"))  > 0
	LOCAL lBD7_VLRDIF := BD7->(FieldPos("BD7_VLRDIF")) > 0
	LOCAL lBD7_TPUSDF := BD7->(FieldPos("BD7_TPUSDF")) > 0
	LOCAL lBD7_CONSFT := BD7->(FieldPos("BD7_CONSFT")) > 0
	LOCAL lGlosarVlApr:= GetNewPar("MV_PLGLAPR",.F.) //PERMITE GLOSAR O VALOR APRESENTADO QUANDO O VALOR CONTRATADO FOR ZERADO.
	Local aRet020	:= {}
	Local lUnlGlosa	 := GetNewPar("MV_PLTPUNL",.F.) // Determina que mesmo for tipo de participação 'UNL' devemos Apresentar o Valor de Glosa para analise no Contas Medicas
	Local lGlosa9B	 := PLSPOSGLO(PLSINTPAD(),__aCdCri215[1],__aCdCri215[2],,"1")
	Local lAchouCmp   := .F.
	Local lEnGConf	 := GetNewPar("MV_PLENGCO",.F.) 
	Local nvlrTotBD7 := 0
	Local lEntrouDIf := .F.

	DEFAULT nPercHEsp := 0
	DEFAULT aVlBloq   := {}
	DEFAULT nPrTxPag  := 0
	DEFAULT aCri      := {.T.,{}}
	DEFAULT nVlrTBlo  := 0
	DEFAULT nDifUs 		:= 1
	DEFAULT nVlrDifUs	:= 0
	DEFAULT aBDXSeAnGl  := {.T.,{}}
	DEFAULT lRecGlo		:= .F.

	If Type("cTipGui") <> "U" // Tratamento com o Tipo de Guia pois em algum momento esta se perdendo
		If cTipGui == "10"
			lRecGlo := .T.
		EndIf
	EndIf
//-------------------------------------------------
// Desconto
//-------------------------------------------------
	If lBD6_PERDES .And. lBD6_VLRDES .And. lBD6_TABDES
   //-------------------------------------------------
   // Desconto do procedimento
   //-------------------------------------------------
		aRetFx	:= RetFxDes(BD6->BD6_OPERDA, BD6->BD6_CODRDA, Nil, BD6->BD6_CODPLA,;
			BD6->BD6_CODPAD, BD6->BD6_CODPRO, BD6->BD6_VLRPAG, Nil,;
			BD6->BD6_CODLOC, DtoS(BD6->BD6_DATPRO))
						//rever passa valor porque o valor somente se sabe no final, por isso o BD6_VLRDES somente sera calculado na efetivacao
						//do desconto atraves do nDesconto
						//PADRONIZAR acesso ao desconto do BC1 em uma unica funcao...
   //-------------------------------------------------
   // Grava o desconto
   //-------------------------------------------------
		BD6->(RecLock("BD6",.F.))
		BD6->BD6_PERDES := aRetFx[3]
		BD6->BD6_TABDES := aRetFx[2]
		BD6->(MsUnLock())
	EndIf

	nVlrTot := 0 //agora sera pego a partir do BD7_VLRPAG

	If Len(aVlBloq) > 0
		aBloq := aVlBloq[1]
	Endif

	If lBD6_ENVCON .And. BD6->BD6_BLOPAG == "1" .And. BD6->BD6_ENVCON == "1"
		If PLSPOSGLO(PLSINTPAD(),BD6->BD6_MOTBPG,BD6->BD6_DESBPG,cLocalExec)  .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,BD6->BD6_MOTBPG} )
			aadd(aCri[2],{BD6->BD6_MOTBPG,PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
			lFlag      := .T.
			lBloPagBD6 := .T.
		Endif
	Endif

	For nInd := 1 To Len(aAux)
		If AllTrim(aAux[nInd,1]) $ AllTrim(PLSCHMP())
			nQtdCH += aAux[nInd,9]
		Endif
	Next

	For nAux := 1 To Len(aAux)

		If Len(aAux[nAux,5]) == 0 //Houve alguma falha na valorizacao deste subitem

			BD7->(DbSetOrder(1))
			cCodUnd   := aAux[nAux,1]
			lFoundBD7 := BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+cCodUnd)))

			If ! lFoundBD7
				aRetUnd := PLSA720UND(cCodUnd)
				For nForUnd := 1 To Len(aRetUnd)
					cCodUnd   := aRetUnd[nForUnd]
					lFoundBD7 := BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+cCodUnd+cKeyAux)))
					If lFoundBD7
						Exit
					Endif
				Next
			Endif

			If lFoundBD7
				BD7->(RecLock("BD7",.F.))
				BD7->BD7_DESCRI := aAux[nAux,4]
				BD7->(MsUnLock())
			Endif
		Endif

		For nInd := 1 To Len(aAux[nAux,5])
			lUsouBC1 := .F.
			nCalcDesc:= 0
			BD7->(DbSetOrder(1))

			cKeyAux   := IF(alltrim(aAux[nAux,1]) $ GetNewPar("MV_PLSCAUX","AUX"),StrZero(aAux[nAux,5,nInd,3],2),"")
			cCodUnd   := aAux[nAux,1]
			lFoundBD7 := BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+cCodUnd+cKeyAux)))

			If ! lFoundBD7

				aRetUnd := PLSA720UND(cCodUnd)
				For nForUnd := 1 To Len(aRetUnd)
					cCodUnd   := aRetUnd[nForUnd]
					lFoundBD7 := BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+cCodUnd+cKeyAux)))
					If lFoundBD7
						Exit
					Endif
				Next
			Endif

			lAchouCmp := PLCOMPOSI(BD7->BD7_CODRDA, BD7->BD7_CODPAD, BD7->BD7_CODPRO, BD6->BD6_CODLOC + BD6->BD6_lOCAL, BD7->BD7_CODESP, BD7->BD7_CODUNM)

			If lFoundBD7
           //-------------------------------------------------
           // Define valores default para os parametros...
           //-------------------------------------------------
				If Empty(aAux[nAux,4])
              //-------------------------------------------------
              // Valor apresentado no subitem...
              //-------------------------------------------------
					If cTipGlo == "2"
						If  BD7->BD7_VLRAPR > 0
							nVlrTotApr += Round((BD7->BD7_VLRAPR*nQtdAprRea),2)
							nVlrApr 	:= Round(BD7->BD7_VLRAPR*nQtdAprRea,2)
							nVlrCon 	:= aAux[nAux,5,nInd,4]
							nVlrMan 	:= aAux[nAux,5,nInd,4]
							nVlrGlo 	:= 0

		                     //------------------------------------------------
								// Se o campo BAU_TPCALC estiver vazio ou com o valor 1, será pago o menor Valor
								//  Se o campo BAU_TPCALC estiver Com o valor 2, sera pago o valor contratado
								//  Se o campo BAU_TPCALC estiver Com o valor 3, sera pago o valor apresentado
								//------------------------------------------------
						   		//
						   		// INICIO
						   		//
							If lRecGlo //Se for recurso de glosa não usa a regra desse campo. Pq no recurso de glosa o valor
					   						// a ser pago já foi acertado entre operadora e prestador

								nVlrMan := nVlrApr
								nVlrPag := nVlrApr

							Else
								If BAU->(FieldPos("BAU_TPCALC")) > 0

									If BAU->BAU_TPCALC $ "'', 1"
					                         //-------------------------------------------------
					                         // Se o valor apresentado for menor q/ o contratado esse e o a ser pago
					                         //-------------------------------------------------
										If nVlrApr <= nVlrCon
											nVlrMan := nVlrApr
											nVlrPag := nVlrApr
					                         //-------------------------------------------------
					                         // Se o valor apresentado for maior q/ o contratado gloso a diferenca..
					                         //-------------------------------------------------
										ElseIf nVlrApr > nVlrCon

											If (nTotCenPTU <> 0) .And. !Empty(BD7->BD7_SEQIMP) .And. ((nVlrApr - nVlrCon) <= nTotCenPTU/100 )
					                         	 	 //-------------------------------------------------
					                                 // MV_PLCEPTU - Solicitacao da Vale do Sinos para indicar quantidade
					                                 // de centavos para tolerancia no PTU A500
					                                 //-------------------------------------------------
												nVlrMan := nVlrCon
												nVlrPag := nVlrApr
											Else
												nVlrMan := nVlrApr
												nVlrPag := nVlrCon
												nVlrGlo := Round(nVlrApr,2)-Round(nVlrCon,2)
											EndIf
										EndIf

									ElseIf BAU->BAU_TPCALC $ "2"
										If (nTotCenPTU <> 0) .And. !Empty(BD7->BD7_SEQIMP) .And. ((nVlrApr - nVlrCon) <= nTotCenPTU/100 )
				                         	 	 //-------------------------------------------------
				                                 // MV_PLCEPTU - Solicitacao da Vale do Sinos para indicar quantidade
				                                 // de centavos para tolerancia no PTU A500
				                                 //-------------------------------------------------
											nVlrMan := nVlrCon
											nVlrPag := nVlrApr
										Else
											nVlrMan := nVlrApr
											nVlrPag := nVlrCon
											nVlrGlo := 0
										EndIf
									ElseIf BAU->BAU_TPCALC $ "3"

										nVlrMan := nVlrApr
										nVlrPag := nVlrApr
									EndIf
								Else

					              	//-------------------------------------------------
			                         // Se o valor apresentado for menor q/ o contratado esse e o a ser pago
			                         //-------------------------------------------------
									If nVlrApr <= nVlrCon
										nVlrMan := nVlrApr
										nVlrPag := nVlrApr
			                         //-------------------------------------------------
			                         // Se o valor apresentado for maior q/ o contratado gloso a diferenca..
			                         //-------------------------------------------------
									ElseIf nVlrApr > nVlrCon

										If (nTotCenPTU <> 0) .And. !Empty(BD7->BD7_SEQIMP) .And. ((nVlrApr - nVlrCon) <= nTotCenPTU/100 )
			                         	 	 //-------------------------------------------------
			                                 // MV_PLCEPTU - Solicitacao da Vale do Sinos para indicar quantidade
			                                 // de centavos para tolerancia no PTU A500
			                                 //-------------------------------------------------
											nVlrMan := nVlrCon
											nVlrPag := nVlrApr
										Else
											nVlrMan := nVlrApr
											nVlrPag := nVlrCon
											nVlrGlo := Round(nVlrApr,2)-Round(nVlrCon,2)
										EndIf
									EndIf
								EndIf
							EndIf
				              //
						   		// FIM
						   		//
						Else
							nVlrPag := aAux[nAux,5,nInd,4]
							nVlrCon := aAux[nAux,5,nInd,4]
							nVlrGlo := 0
							nVlrMan := aAux[nAux,5,nInd,4]
							nVlrApr := 0
						EndIf
              //-------------------------------------------------
              // Valor apresentado no item...
              //-------------------------------------------------
					ElseIf cTipGlo == "1"
						nVlrPag := aAux[nAux,5,nInd,4]
						nVlrCon := aAux[nAux,5,nInd,4]
						nVlrGlo := 0
						nVlrMan := aAux[nAux,5,nInd,4]
						nVlrApr := 0
                     //-------------------------------------------------
              		 // Guias importadas pelo PTU A500
              		 //-------------------------------------------------
						If !Empty(BD7->BD7_SEQIMP)

                	     //-------------------------------------------------
	                     // MV_PLCEPTU - Solicitacao da Vale do Sinos para indicar quantidade
	                     // de centavos para tolerancia no PTU A500
	                     //-------------------------------------------------
							If (nTotCenPTU <> 0) .And. !Empty(BD7->BD7_VLRAPR) .And. Round(aAux[nAux,5,nInd,4],2) <> (BD7->BD7_VLRAPR * BD6->BD6_QTDPRO) .And. ;
									(((BD7->BD7_VLRAPR * BD6->BD6_QTDPRO) - aAux[nAux,5,nInd,4]) <= nTotCenPTU/100)

								nVlrPag := BD7->BD7_VLRAPR * BD6->BD6_QTDPRO
							Else
								nVlrPag := Round(aAux[nAux,5,nInd,4],2) //array ja calculado a qunaditada X o valor
							Endif
							nVlrCon := Round(aAux[nAux,5,nInd,4],2) //array ja calculado a qunaditada X o valor
							nVlrMan := Round(aAux[nAux,5,nInd,4],2) //array ja calculado a qunaditada X o valor
						EndIf
					EndIf
              //-------------------------------------------------
              // Verifica se tem percentual de desconto p/ este corpo clinico...
              //-------------------------------------------------
					BC1->(DbSetOrder(1))
					If BC1->(MsSeek(xFilial("BC1")+BD6->(BD6_CODRDA+BD6_CODLOC+BD6_CODESP+BD7->BD7_CDPFPR))) .And. BC1->BC1_PERDES > 0
						If lBC1_DATBLO
							If Empty(BC1->BC1_DATBLO) .Or. BC1->BC1_DATBLO > dDatPro
								nDesconto := BC1->BC1_PERDES
								nCalcDesc := round((nVlrPag*nDesconto)/100,2)
								nVlrPag   := nVlrPag-nCalcDesc
								nVlrMan   := nVlrPag
								nVlrCon   := nVlrPag
								lUsouBC1  := .T.
							EndIf
						Else
							nDesconto := BC1->BC1_PERDES
							nCalcDesc := round((nVlrPag*nDesconto)/100,2)
							nVlrPag   := nVlrPag-nCalcDesc
							nVlrMan   := nVlrPag
							nVlrCon   := nVlrPag
							lUsouBC1  := .T.
						EndIf
					Else
						nDesconto := 0
					Endif

					If ! lUsouBC1 .And. lBD6_PERDES .And. BD6->BD6_PERDES > 0
						nDesconto := BD6->BD6_PERDES
						nCalcDesc := round((nVlrPag*nDesconto)/100,2)
						nVlrPag   := nVlrPag-nCalcDesc
						nVlrMan   := nVlrPag
						nVlrCon   := nVlrPag
					Endif
              //-------------------------------------------------
              // Verifica se tem percentual de acrescimo p/ este corpo clinico...
              //-------------------------------------------------
					BC1->(DbSetOrder(1))
					If lBC1_PERACR .And. ;
							BC1->(MsSeek(xFilial("BC1")+BD6->(BD6_CODRDA+BD6_CODLOC+BD6_CODESP+BD7->BD7_CDPFPR))) .And. BC1->BC1_PERACR > 0

						If lBC1_DATBLO
							If Empty(BC1->BC1_DATBLO) .Or. BC1->BC1_DATBLO > dDatPro
								nAcrescimo := BC1->BC1_PERACR
								nVlrPag    := nVlrPag+round(((nVlrPag*nAcrescimo)/100),2)
								nVlrMan    := nVlrPag
								nVlrCon    := nVlrPag
							EndIf
						Else
							nAcrescimo := BC1->BC1_PERACR
							nVlrPag    := nVlrPag+round(((nVlrPag*nAcrescimo)/100),2)
							nVlrMan    := nVlrPag
							nVlrCon    := nVlrPag
						EndIf
					Else
						nAcrescimo := 0
					Endif
              //-------------------------------------------------
              // Grava valor no bd7
              //-------------------------------------------------
					BD7->( RecLock("BD7",.F.) )

					If !lAchouCmp
						BD7->BD7_VLRPAG := nVlrPag
						BD7->BD7_VLRMAN := nVlrMan
						BD7->BD7_VLRBPR := nVlrCon
						BD7->BD7_VLRGLO := nVlrGlo

						If AllTrim(BD7->BD7_CODUNM) $ GetNewPar("MV_PLSCPA","PA")
							BD7->BD7_COEFUT := aAux[nAux,5,nInd,3]
						ElseIf AllTrim(BD7->BD7_CODUNM) $ GetNewPar("MV_PLSCAUX","AUX")
							BD7->BD7_COEFUT := aAux[nAux,5,nInd,1]
						Else
							BD7->BD7_COEFUT := aAux[nAux,5,nInd,3]
						Endif
					Else
						BD7->BD7_COEFUT := 0
						BD7->BD7_VLRPAG := 0
						BD7->BD7_VLRMAN := 0
						BD7->BD7_VLRBPR := 0
						BD7->BD7_VLRGLO := 0
						nVlrPag	:=0
						nVlrCon	:=0
						nVlrMan	:=0
						nVlrGlo	:=0
						nCalcDesc	:=0
					EndIf

					If lBD7_TIPCOE
						BD7->BD7_TIPCOE := aAux[nAux,5,nInd,7]
					Endif
					BD7->BD7_ALIAUS := aAux[nAux,5,nInd,2]

					BD7->BD7_FASE   := BD6->BD6_FASE
					BD7->BD7_SITUAC := BD6->BD6_SITUAC
					BD7->BD7_CODPAD := BD6->BD6_CODPAD
					BD7->BD7_CODPRO := BD6->BD6_CODPRO
					BD7->BD7_PERHES := aAux[nAux,17]

					If lBD7_DSCCLI
						BD7->BD7_DSCCLI := nDesconto
					Endif

					If lBD7_ACCCLI
						BD7->BD7_ACCCLI := nAcrescimo
					Endif

					If lBD7_FATMUL
						BD7->BD7_FATMUL := aAux[nAux,5,nInd,6]
					Endif

					If BE4->BE4_REGINT $ GetNewPar("MV_FTREGI","")
						BD7->BD7_FATMUL := 1
					EndIf

					If lBD7_REFTDE
						If     AllTrim(BD7->BD7_CODUNM) $ GetNewPar("MV_PLSCAUX","AUX")
							BD7->BD7_REFTDE := BD7->BD7_COEFUT/100*(nQtdCH)
						ElseIf AllTrim(BD7->BD7_CODUNM) $ GetNewPar("MV_PLSCRCC","RCC")
							BD7->BD7_REFTDE := aAux[nAux,9]
						ElseIf AllTrim(BD7->BD7_CODUNM) $ GetNewPar("MV_PLSCPA","PA")
							BD7->BD7_REFTDE := aAux[nAux,5,nInd,1]
						ElseIf AllTrim(BD7->BD7_CODUNM) $ "PPM"  //nao necessario criar mais um parametro no sistema
							BD7->BD7_REFTDE := aAux[nAux,5,nInd,1]
						Else
							If Len(aAux[nAux]) >= 9
								BD7->BD7_REFTDE := aAux[nAux,9]
							Endif
						Endif
					Endif

					If lBD7_TIPEVE
						BD7->BD7_TIPEVE := If(BAU->BAU_COPCRE=="1","1","2")
					Endif

					If     lBD7_VTXPCT .And. Len(aAux[nAux,5,nInd]) >= 8
						BD7->BD7_VTXPCT := Round( (aAux[nAux,5,nInd,8]*nPrTxPag)/100 ,2 )
					ElseIf lBD7_VTXPCT .And. lBD7_VLTXPG
						BD7->BD7_VLTXPG := NoRound( (aAux[nAux,5,nInd,8]*nPrTxPag)/100 ,2 )
					Endif

					If lBD7_PRTXPG
						BD7->BD7_PRTXPG := nPrTxPag
					Endif

               /*
			  //-------------------------------------------------
			  //Regra para PTU
			  //
			  //Se o campo BD6_SEQIMP estiver em branco, significa que nao
			  //se trata de PTU, com isso mantem a regra ja utilizada.
			  //-------------------------------------------------
			  */
					If Empty(BD6->BD6_SEQIMP)

						If lBD7_VLTXPG .And. lBD7_VTXPCT .And. lBD7_VTXPAP
							If BD7->BD7_VLRAPR == 0
								BD7->BD7_VLTXPG := BD7->BD7_VTXPCT
							ElseIf BD7->BD7_VTXPAP == 0 .And. !Empty(BD6->BD6_SEQIMP)
								BD7->BD7_VLTXPG :=  0
							ElseIf (BD7->BD7_VTXPAP * BD6->BD6_QTDPRO) < BD7->BD7_VTXPCT
								BD7->BD7_VLTXPG := round(BD7->BD7_VTXPAP*BD6->BD6_QTDPRO,2)
							Else
								BD7->BD7_VLTXPG := BD7->BD7_VTXPCT 	//a taxa e do calculado porque foi pago por ele...
							EndIf
						Endif
					Else       // Arquivo PTU
						If lBD7_VLTXPG .And. lBD7_VTXPCT .And. lBD7_VTXPAP
							If BD7->BD7_VLRAPR == 0
								BD7->BD7_VLTXPG := BD7->BD7_VTXPCT
							ElseIf BD7->BD7_VTXPAP == 0 .And. !Empty(BD6->BD6_SEQIMP)
								BD7->BD7_VLTXPG :=  0
								BD7->BD7_VTXPCT :=  0
							ElseIf BD7->BD7_VTXPAP < BD7->BD7_VTXPCT
								BD7->BD7_VLTXPG := Round(BD7->BD7_VTXPAP,2)
							Else
								BD7->BD7_VLTXPG := BD7->BD7_VTXPCT //a taxa e do calculado porque foi pago por ele...
							EndIf
						Endif
					Endif

					If lBD7_UTHRES .and. Len(aAux[nAux,5,nInd]) >= 11
						BD7->BD7_UTHRES := aAux[nAux,5,nInd,11]
					Endif

					If nDifUs <> 1 .And. LBD7_TIPCOE .And. lBD7_USDIF .And. lBD7_VLRDIF .And. lBD7_REFTDE .And. lBD7_TPUSDF .And. SubStr(BD7->BD7_TIPCOE,1,3) == "U.S"

						BD7->BD7_USDIF := nVlrDifUs
						BD7->BD7_VLRDIF:= (BD7->BD7_REFTDE*nVlrDifUs)*BD7->BD7_FATMUL
						BD7->BD7_TPUSDF:= Iif( nVlrDifUs > BD7->BD7_COEFUT,"2","1")

					Endif
					BD7->(MsUnLock())

              //If BD7->BD7_BLOPAG <> "1"  // Evento Bloqueado
              //	nVlrTot += BD7->BD7_VLRPAG
              //Endif
					nVlrTot += BD7->BD7_VLRPAG
              // alteracao daher - neste caso o sistema tem que valorizar o bd7, mesmo  o evento estando bloqueado...
              //senao quando vai para glosao sistema nao consegue apurar o valor de glosa
              //na FEF esse if parou a analise de glosa

              //-------------------------------------------------
              // Quando for no item o apresentado eu devo acumular o valor total...
              //-------------------------------------------------
					nTTVlrPag += nVlrPag
					nTTVlrCon += nVlrCon
					nTTVlrMan += nVlrMan
					nTTVlrGlo += nVlrGlo
					nCalcDsTOT+=nCalcDesc
				Endif
				BD7->(RecLock("BD7",.F.))
				If lBD7_CONSFT .And. Len(aAux[nAux]) > 13
					BD7->BD7_CONSFT := IIf(Empty(aAux[nAux,14]),"0",aAux[nAux,14])
				Endif
				BD7->(MsUnLock())
			EndIf
		Next
	Next

	lEntrouDif := .F.
	If (nVlrTot < BD6->BD6_VLRAPR) .AND. abs(nVlrTot - BD6->BD6_VLRAPR) <= nPercDifa
		nvlrTotBD7 := nvlrTot 
		nvlrTot := BD6->BD6_VLRAPR 
		lEntrouDif := .T.
	EndIf

	If nCalcDesc > 0 .And. lBD6_VLRDES
		BD6->(RecLock("BD6",.F.))
		BD6->BD6_VLRDES := nCalcDsTOT
		BD6->(MsUnLock())
	Endif


	BD7->(DbSetOrder(1))
	If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
				xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

			If !(( BD7->BD7_BLOPAG == "1" ) .And. ( !lBD6_ENVCON .Or. ( lBD6_ENVCON .And. BD6->BD6_ENVCON $ " ,0" )))
				BD7->(RecLock("BD7",.F.))

				if lEntrouDIf .and. nvlrTot < 1 //Feito desvio, pois quando procedimento possuía valor abaixo de 1 real, o sistema calculava de forma errada o percentual da BD7.
					BD7->BD7_PERCEN := round((BD7->BD7_VLRPAG)*100/nvlrTotBD7,2)
				else
					BD7->BD7_PERCEN := round((BD7->BD7_VLRPAG)*100/nVlrTot,2)
				endif
				
				nSomaPerc += BD7->BD7_PERCEN

				BD7->(MsUnLock())
				nRecBD7 := BD7->(Recno())
				lPagAlgum := .T.
			EndIf
			BD7->(DbSkip())
		EndDo
	EndIf
//-------------------------------------------------
// Minha margem de erro eh no maximo 1 porcento, mais que isso eh erro |
// controlado															|
//-------------------------------------------------
	If lPagAlgum  //só faz as verificações abaixo, se entrou na condição acima
		If nSomaPerc > 99 .and. nSomaPerc < 100
			BD7->(DbGoto(nRecBD7))
			BD7->(Reclock("BD7",.F.))
			BD7->BD7_PERCEN += 100 - nSomaPerc
			nSomaPerc		+= 100 - nSomaPerc
			BD7->(MsUnlock())
		Elseif nSomaPerc > 100 .and. nSomaPerc < 101
			BD7->(Dbgoto(nRecBD7))
			BD7->(Reclock("BD7",.F.))
			BD7->BD7_PERCEN -= nSomaPerc - 100
			nSomaPerc		-= nSomaPerc - 100
			BD7->(MsUnlock())
		ElseIf nSomaPerc == 0 //quando a soma for zero o percen tem que ficar 100 porque em casos de glosa a glosa multiplicada pelo percen gera valor zero
			BD7->(Dbgoto(nRecBD7))
			BD7->(Reclock("BD7",.F.))
			BD7->BD7_PERCEN := 100
			BD7->(MsUnlock())
		Endif
	Endif

	For nAux := 1 To Len(aBloq)
		For nInd := 1 To Len(aBloq[nAux,5])
			BD7->(DbSetOrder(1))

			cKeyAux := IF(alltrim(aBloq[nAux,1]) $ GetNewPar("MV_PLSCAUX","AUX"),StrZero(aBloq[nAux,5,nInd,3],2),"")

			If BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+aBloq[nAux,1]+cKeyAux)))
           //-------------------------------------------------
           // Define valores default para os parametros...
           //-------------------------------------------------
				If Empty(aBloq[nAux,4])
              //-------------------------------------------------
              // Valor apresentado no subitem...
              //-------------------------------------------------
					If     cTipGlo == "2"
						If  BD7->BD7_VLRAPR > 0
							nVlrApr := Round(BD7->BD7_VLRAPR*nQtdAprRea,2)
							nVlrCon := aBloq[nAux,5,nInd,4]
							nVlrMan := aBloq[nAux,5,nInd,4]
							nVlrGlo := 0
	                         //-------------------------------------------------
	                         // Se o valor apresentado for menor q/ o contratado esse e o a ser pago
	                         //-------------------------------------------------
							If     nVlrApr <= nVlrCon
								nVlrMan := nVlrApr
								nVlrPag := nVlrApr
	                         //-------------------------------------------------
	                         // Se o valor apresentado for maior q/ o contratado gloso a diferenca..
	                         //-------------------------------------------------
							ElseIf nVlrApr > nVlrCon
								nVlrMan := nVlrApr
								nVlrPag := nVlrApr
							Endif
						Else
							nVlrPag := aBloq[nAux,5,nInd,4]
							nVlrCon := aBloq[nAux,5,nInd,4]
							nVlrMan := aBloq[nAux,5,nInd,4]
							nVlrGlo := 0
							nVlrApr := 0
						Endif
              //-------------------------------------------------
              // Valor apresentado no item...
              //-------------------------------------------------
					ElseIf cTipGlo == "1"
						nVlrPag := aBloq[nAux,5,nInd,4]
						nVlrCon := aBloq[nAux,5,nInd,4]
						nVlrMan := aBloq[nAux,5,nInd,4]
						nVlrGlo := 0
						nVlrApr := 0
					Endif
              //-------------------------------------------------
              // Verifica se tem percentual de desconto p/ este corpo clinico...
              //-------------------------------------------------
					BC1->(DbSetOrder(1))
					IF BC1->(MsSeek(xFilial("BC1")+BD6->(BD6_CODRDA+BD6_CODLOC+BD6_CODESP+BD7->BD7_CDPFPR))) .And. BC1->BC1_PERDES > 0
						If lBC1_DATBLO
							If Empty(BC1->BC1_DATBLO) .Or. BC1->BC1_DATBLO > dDatPro
								nDesconto := BC1->BC1_PERDES
								nVlrPag   := round((nVlrPag*nDesconto)/100,2)
								nVlrMan    := nVlrPag
								nVlrCon    := nVlrPag
							EndIf
						Else
							nDesconto := BC1->BC1_PERDES
							nVlrPag   := round((nVlrPag*nDesconto)/100,2)
							nVlrMan    := nVlrPag
							nVlrCon    := nVlrPag
						EndIf
					Else
						nDesconto := 0
					Endif
              //-------------------------------------------------
              // Verifica se tem percentual de acrescimo p/ este corpo clinico...
              //-------------------------------------------------
					BC1->(DbSetOrder(1))
					IF lBC1_PERACR .And. ;
							BC1->(MsSeek(xFilial("BC1")+BD6->(BD6_CODRDA+BD6_CODLOC+BD6_CODESP+BD7->BD7_CDPFPR))) .And. BC1->BC1_PERACR > 0
						If lBC1_DATBLO
							If Empty(BC1->BC1_DATBLO) .Or. BC1->BC1_DATBLO > dDatPro
								nAcrescimo := BC1->BC1_PERACR
								nVlrPag    := nVlrPag+round(((nVlrPag*nAcrescimo)/100),2)
								nVlrMan    := nVlrPag
								nVlrCon    := nVlrPag
							EndIf
						Else
							nAcrescimo := BC1->BC1_PERACR
							nVlrPag    := nVlrPag+round(((nVlrPag*nAcrescimo)/100),2)
							nVlrMan    := nVlrPag
							nVlrCon    := nVlrPag
						EndIf
					Else
						nAcrescimo := 0
					Endif

					BD7->(RecLock("BD7",.F.))

					If !lAchouCmp
						BD7->BD7_VLRPAG := nVlrPag
						BD7->BD7_VLRMAN := nVlrMan
						BD7->BD7_VLRBPR := nVlrCon
						BD7->BD7_VLRGLO := nVlrGlo
					Else
						BD7->BD7_VLRPAG := 0
						BD7->BD7_VLRMAN := 0
						BD7->BD7_VLRBPR := 0
						BD7->BD7_VLRGLO := 0
					EndIf

					BD7->BD7_BLOPAG := "1"

					If !lAchouCmp
						If     AllTrim(BD7->BD7_CODUNM) $ GetNewPar("MV_PLSCPA","PA")
							BD7->BD7_COEFUT := aBloq[nAux,5,nInd,3]
						ElseIf AllTrim(BD7->BD7_CODUNM) $ GetNewPar("MV_PLSCAUX","AUX")
							BD7->BD7_COEFUT := aBloq[nAux,5,nInd,1]
						Else
							BD7->BD7_COEFUT := aBloq[nAux,5,nInd,3]
						Endif
					Else
						BD7->BD7_COEFUT := 0
					EndIf

					If lBD7_TIPCOE
						BD7->BD7_TIPCOE := aBloq[nAux,5,nInd,7]
					Endif
					BD7->BD7_PERCEN := round((nVlrPag*100)/nVlrTBlo,2)
					BD7->BD7_ALIAUS := aBloq[nAux,5,nInd,2]

					BD7->BD7_FASE   := BD6->BD6_FASE
					BD7->BD7_SITUAC := BD6->BD6_SITUAC
					BD7->BD7_CODPAD := BD6->BD6_CODPAD
					BD7->BD7_CODPRO := BD6->BD6_CODPRO
					If Len(aBloq[nAux]) >= 17
						BD7->BD7_PERHES := aBloq[nAux,17]
					Endif
					If lBD7_DSCCLI
						BD7->BD7_DSCCLI := nDesconto
					Endif

					If lBD7_ACCCLI
						BD7->BD7_ACCCLI := nAcrescimo
					Endif

					If lBD7_FATMUL
						BD7->BD7_FATMUL := aBloq[nAux,5,nInd,6]
					Endif

					If lBD7_CONSFT .And. Len(aBloq[nAux]) > 13
						BD7->BD7_CONSFT := aBloq[nAux,14]
					Endif

					If lBD7_REFTDE .And. Len(aBloq[nAux]) >= 9
						BD7->BD7_REFTDE := aBloq[nAux,9]
					Endif

					If lBD7_REFTDE .And. AllTrim(BD7->BD7_CODUNM) $ GetNewPar("MV_PLSCAUX","AUX")
						BD7->BD7_REFTDE := round(BD7->BD7_COEFUT/100*(nQtdCH),2)
					Endif

					If lBD7_REFTDE .And. AllTrim(BD7->BD7_CODUNM) $ GetNewPar("MV_PLSCRCC","RCC")
						BD7->BD7_REFTDE := aBloq[nAux,9]
					Endif

					If lBD7_REFTDE .And. AllTrim(BD7->BD7_CODUNM) $ GetNewPar("MV_PLSCPA","PA")
						BD7->BD7_REFTDE := aBloq[nAux,5,nInd,1]
					Endif

					If lBD7_REFTDE .And. AllTrim(BD7->BD7_CODUNM) $ "PPM"//nao necessario criar mais um parametro no sistema
						BD7->BD7_REFTDE := aBloq[nAux,5,nInd,1]
					Endif

					If lBD7_TIPEVE
						BD7->BD7_TIPEVE := If(BAU->BAU_COPCRE=="1","1","2")
					Endif

					If lBD7_VTXPCT .And. Len(aBloq[nAux,5,nInd]) >= 8
						BD7->BD7_VTXPCT := Round( (aBloq[nAux,5,nInd,8]*nPrTxPag)/100 ,2 )
					Endif

					If lBD7_PRTXPG
						BD7->BD7_PRTXPG := nPrTxPag
					Endif

					If lBD7_VLTXPG .And. lBD7_VTXPCT .And. lBD7_VTXPAP
						If     BD7->BD7_VLRAPR == 0
							BD7->BD7_VLTXPG := BD7->BD7_VTXPCT //A taxa e o calculado...
						ElseIf BD7->BD7_VLRMAN == BD7->BD7_VLRPAG
							If lBD7_VTXPAP
								If Empty(BD6->BD6_SEQIMP)  // Verifica se trata de PTU
									BD7->BD7_VLTXPG := round(BD7->BD7_VTXPAP*BD6->BD6_QTDPRO,2) // a taxa e a taxa do apresentado por ser igual...
								Else
									BD7->BD7_VLTXPG := round(BD7->BD7_VTXPAP,2) // a taxa e a taxa do apresentado por ser igual...
								EndIf
							Endif
						Else
							BD7->BD7_VLTXPG := BD7->BD7_VTXPCT //a taxa e do calculado porque foi pago por ele...
						Endif
					Endif
              //-------------------------------------------------
              // Quando for no item o apresentado eu devo acumular o valor total...
              //| Esta linha foi comentada pois na suinte situacao ocorria o problema:
              //| VlrApr = 337 , VlrCont = 441 - 105(bloq no bd7) = 336
              //| O sistema nao glosava 1 real
              //-------------------------------------------------

					nTTVlrCBl += nVlrCon
					nTTVlrMBl += nVlrMan

					BD7->(MsUnLock())
				EndIf
			EndIf
		Next
	Next
//-------------------------------------------------
// Nova implementacao em 07-06-2004
//
// Abrir os lancamentos do doppler ...
//-------------------------------------------------
	If ! Empty(BD6->BD6_PROREL)

		nOrdBD6   := BD6->(IndexOrd())
		nRecBD6   := BD6->(Recno())
		cSequen   := BD6->BD6_SEQUEN
		cOldCodPro:= BD6->BD6_CODPRO
		nPercCalc := BD6->BD6_PRPRRL

		lCalcDop  := .F.

		BD7->(DbSetOrder(1))
		If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
					xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

				If Alltrim(BD7->BD7_CODUNM) $ "DOP"
					lCalcDop := .T.
					Exit
				Endif

				BD7->(DbSkip())
			EndDo
		EndIf

		If lBD6_SEQREL
			cChaveAnt := BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQREL+BD6_CDPDRC+BD6_PROREL)
			BD6->(DbSetOrder(1))//BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_SEQUEN + BD6_CODPAD + BD6_CODPRO
		Else
			cChaveAnt := BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_CDPDRC+BD6_PROREL)
			BD6->(DbSetOrder(6))//BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_CODPAD + BD6_CODPRO
		EndIf
   //-------------------------------------------------
   // Verifica se acha o procedimento relacionado
   //-------------------------------------------------
		If lCalcDop

			cChaveAntI := BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_CDPDRC+BD6_PROREL)
			If BD6->( MsSeek(xFilial("BD6")+cChaveAnt) )
				lFindBD6 := .T.
			Else
				cONout("Procedimento Relacionado não encontrado - ["+cChaveAnt+"]")

				BD6->(DbSetOrder(6))//BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_CODPAD + BD6_CODPRO
				If BD6->( MsSeek(xFilial("BD6")+cChaveAntI) )
					lFindBD6 := .T.
				Else
					cONout("Procedimento Relacionado não encontrado - ["+cChaveAntI+"]")

					BD6->( DbGoTo(nRecBD6) )
					BD6->( DbSetOrder(nOrdBD6) )
				EndIf
			EndIf
		EndIf

		If lCalcDop .And. lFindBD6
      //Recalcula nVlrTot
			BD7->(DbSetOrder(1))
			If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))

				nVlrTot := 0.00

				While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
						xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

					If ! (Alltrim(BD7->BD7_CODUNM) $ cMVPLSUNCD)
						nVlrTot += (BD7->BD7_VLRPAG*nPercCalc)/100
					Endif

					BD7->(DbSkip())
				EndDo

			EndIf

			BD7->(DbSetOrder(1))
			If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))

				While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
						xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

					If ! (Alltrim(BD7->BD7_CODUNM) $ cMVPLSUNCD)
						nRecBD7   := BD7->(Recno())
						aRegsSalv := {}
						nVlrPagSlv:= round((BD7->BD7_VLRPAG*nPercCalc)/100,2)

						For nAux := 1 To Len(aStrucBD7)
							aadd(aRegsSalv,{"BD7->"+aStrucBD7[nAux,1],&("BD7->"+aStrucBD7[nAux,1])})
						Next

						BD7->(RecLock("BD7",.T.))
						For nAux := 1 To Len(aRegsSalv)
							&(aRegsSalv[nAux,1]) := aRegsSalv[nAux,2]
						Next
						BD7->BD7_FILIAL := xFilial("BD7")
						BD7->BD7_CODOPE := BD6->BD6_CODOPE
						BD7->BD7_CODLDP := BD6->BD6_CODLDP
						BD7->BD7_CODPEG := BD6->BD6_CODPEG
						BD7->BD7_NUMERO := BD6->BD6_NUMERO
						BD7->BD7_SEQUEN := cSequen
						BD7->BD7_ORIMOV := BD6->BD6_ORIMOV

						If !lAchouCmp
							BD7->BD7_VLRPAG := nVlrPagSlv
						Else
							BD7->BD7_VLRPAG := 0
						EndIf
						BD7->BD7_CODPRO := cOldCodPro
						BD7->BD7_PERCEN := round((nVlrPagSlv*100)/nVlrTot,2)

						If !lAchouCmp
							BD7->BD7_VLRMAN := round((BD7->BD7_VLRMAN*nPercCalc)/100,2)
							BD7->BD7_VLRBPR := round((BD7->BD7_VLRBPR*nPercCalc)/100,2)
						Else
							BD7->BD7_VLRMAN := 0
							BD7->BD7_VLRBPR := 0
						EndIf

						BD7->(MsUnLock())

						BD7->(DbGoTo(nRecBD7))
					EndIf

					BD7->(DbSkip())
				EndDo
			EndIf

			BD6->(DbGoTo(nRecBD6))
			BD6->(DbSetOrder(nOrdBD6))

			BD7->(DbSetOrder(1))
			If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))

				nTTVlrCon := 0
				nTTVlrMan := 0
				nTTVlrPag := 0

				While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
						xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

					If Alltrim(BD7->BD7_CODUNM) $ "DOP"
						BD7->(RecLock("BD7",.F.))
						BD7->(DbDelete())
						BD7->(MsUnLock())
					Else
						nTTVlrPag += BD7->BD7_VLRPAG
						nTTVlrCon += BD7->BD7_VLRBPR
						nTTVlrMan += BD7->BD7_VLRMAN
					EndIf

					BD7->(DbSkip())
				EndDo
			EndIf
		EndIf
	EndIf
//-------------------------------------------------
// Trata o valor apresentado no subitem...
//-------------------------------------------------
	If cTipGlo == "1" .And. BD6->BD6_VLRAPR > 0
		nVlrTotApr := round(BD6->BD6_VLRAPR*nQtdAprRea,2)
		nVlrApr    := round(BD6->BD6_VLRAPR*nQtdAprRea,2)
		nVlrCon    := nTTVlrCon
		nVlrMan    := nTTVlrMan
		nVlrGlo    := 0
		lExit      := .F.
		lAprMai    := .F.
   //-------------------------------------------------
   // Se o sistema bloqueou todas as unidades o valor contratado fica 0
   //-------------------------------------------------
		If  nVlrCon == 0 .and. nVlrApr <> 0
			If nVlrApr <= nTTVlrCBl
				nVlrMan := nVlrApr
				nVlrPag := nVlrApr
			Else
				nVlrMan := nVlrApr
				nVlrPag := nTTVlrCBl
				nVlrGlo := Round(nVlrApr,2)-Round(nTTVlrCBl,2)
			EndIf
   //-------------------------------------------------
   // Se o valor apresentado ja eh igual ao que estou pagando
   //-------------------------------------------------
		ElseIf nVlrApr == nVlrCon .and. nVlrApr == nTTVlrPag
			lExit := .T.
		Else

   		//------------------------------------------------
		// Se o campo BAU_TPCALC estiver vazio ou com o valor 1, será pago o menor Valor
		//  Se o campo BAU_TPCALC estiver Com o valor 2, sera pago o valor contratado
		//  Se o campo BAU_TPCALC estiver Com o valor 3, sera pago o valor apresentado
		//------------------------------------------------
   		//
   		// INICIO
   		//
			If lRecGlo //Se for recurso de glosa não usa a regra desse campo. Pq no recurso de glosa o valor
   						// a ser pago já foi acertado entre operadora e prestador

				nVlrMan := nVlrApr
				nVlrPag := nVlrApr

			Else
				If BAU->(FieldPos("BAU_TPCALC")) > 0
					If BAU->BAU_TPCALC $ "'', 1"
						If nVlrApr < nVlrCon
							If Empty(BD6->BD6_SEQIMP)  // Verifica se trata de PTU
								nVlrMan := nVlrApr
								nVlrPag := nVlrApr-nVlrGlo
							Else
								nVlrMan := nVlrApr
								nVlrPag := nVlrApr
							EndIf

				   //-------------------------------------------------
				   // Se o valor apresentado for maior q/ o contratado gloso a diferenca..
				   //-------------------------------------------------
						ElseIf nVlrApr > nVlrCon .AND. !lRecGlo
							if nVlrapr/BD6->BD6_QTDPRO - nVlrCon/BD6->BD6_QTDPRO > nPercdifa
								nVlrMan := nVlrApr
								nVlrPag := nVlrCon
								nVlrGlo := Round(nVlrApr,2)-Round(nVlrCon,2)
								lAprMai := .T.
							else
								nVlrMan := nVlrApr
								nVlrPag := nVlrApr
								nVlrGlo := 0
							Endif
						Endif

					ElseIf BAU->BAU_TPCALC $ "2"
						nVlrMan := nVlrApr
						nVlrPag := nVlrCon
						nVlrGlo := 0

					ElseIf BAU->BAU_TPCALC $ "3"

						If Empty(BD6->BD6_SEQIMP)  // Verifica se trata de PTU
							nVlrMan := nVlrApr
							nVlrPag := nVlrApr-nVlrGlo
						Else
							nVlrMan := nVlrApr
							nVlrPag := nVlrApr
						EndIf
					EndIf
				Else

					If nVlrApr < nVlrCon
						If Empty(BD6->BD6_SEQIMP)  // Verifica se trata de PTU
							nVlrMan := nVlrApr
							nVlrPag := nVlrApr-nVlrGlo
						Else
							nVlrMan := nVlrApr
							nVlrPag := nVlrApr
						EndIf

				   //-------------------------------------------------
				   // Se o valor apresentado for maior q/ o contratado gloso a diferenca..
				   //-------------------------------------------------
					ElseIf (nVlrApr > nVlrCon) .AND. !lRecGlo
						nVlrMan := nVlrApr
						nVlrPag := nVlrCon
						nVlrGlo := Round(nVlrApr,2)-Round(nVlrCon,2)
						lAprMai := .T.
					Endif
				EndIf
			EndIf
	   //
	   //FIM
	   //
		EndIf

   //-------------------------------------------------
   // Le todos os BD7 de novo atualizando o valor de acordo com o apresen.
   //-------------------------------------------------
		nTotGlo := 0
		nRecBD7 := 0
		nTotPag := 0
		nTotMan := 0
		BD7->(DbSetOrder(1))
		If !lExit .And. BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
					xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
      		 //-------------------------------------------------
		     //Atencao,                                                             |
   			 //| antes de alterar esta ordem deve-se contactar o Daher, pto critico	 |
   			 //| do sistema.														 |
             //| O BD7 que esta bloqueado, que estiver no aBloq, deve ser mantido	 |
             //| inerte, nunca se deve mexe nele !!!                                 |
   			 //-------------------------------------------------

				lAchouCmp := PLCOMPOSI(BD7->BD7_CODRDA, BD7->BD7_CODPAD, BD7->BD7_CODPRO, BD6->BD6_CODLOC + BD6->BD6_lOCAL, BD7->BD7_CODESP, BD7->BD7_CODUNM)

				If !(( BD7->BD7_BLOPAG == "1" ) .And. ( !lBD6_ENVCON .Or. ( lBD6_ENVCON .And. BD6->BD6_ENVCON $ " ,0" )))
					BD7->(RecLock("BD7",.F.))

					If !lAchouCmp
						nSlvMan := BD7->BD7_VLRMAN
						BD7->BD7_VLRMAN := round((nVlrMan*BD7->BD7_PERCEN)/100,2)
						If abs(nSlvMan/BD6->BD6_QTDPRO - BD7->BD7_VLRMAN/BD6->BD6_QTDPRO) > 0 .and. abs(nSlvMan/BD6->BD6_QTDPRO - BD7->BD7_VLRMAN/BD6->BD6_QTDPRO) <= nPercDifa .and. lAprMai
							BD7->BD7_VLRMAN := Max(nSlvMan, BD7->BD7_VLRMAN)
						Endif
					Else
						BD7->BD7_VLRMAN := 0
					EndIf

					If !lAchouCmp
						nSlvPag := BD7->BD7_VLRPAG
						BD7->BD7_VLRPAG := round((nVlrPag*BD7->BD7_PERCEN)/100,2)

						If abs(nSlvPag/BD6->BD6_QTDPRO - BD7->BD7_VLRPAG/BD6->BD6_QTDPRO) > 0 .and. abs(nSlvPag/BD6->BD6_QTDPRO - BD7->BD7_VLRPAG/BD6->BD6_QTDPRO) <= nPercDifa .and. lAprMai
							BD7->BD7_VLRPAG := max(nSlvPag, BD7->BD7_VLRPAG)//nSlvPag
						Endif
					Else
						BD7->BD7_VLRPAG := 0
					EndIf

					If !lAchouCmp
						nSlvGlo := BD7->BD7_VLRGLO
						BD7->BD7_VLRGLO := Round( (nVlrGlo*BD7->BD7_PERCEN)/100,2 )
						If lAprMai
							BD7->BD7_VLRGLO := max(BD7->BD7_VLRMAN - nSlvPag,BD7->BD7_VLRGLO)
						Endif
					Else
						BD7->BD7_VLRGLO := 0
					EndIf
					BD7->(MsUnLock())

					nTotGlo   += BD7->BD7_VLRGLO
					nTotPag   += BD7->BD7_VLRPAG
					nTotMan   += BD7->BD7_VLRMAN

					nTTVlrGlo += BD7->BD7_VLRGLO
					nRecBD7   := BD7->(Recno())
				Endif

				BD7->(DbSkip())
			Enddo
		Endif
   //-------------------------------------------------
   // Tratamento de erros de arredondamento
   //-------------------------------------------------
		If nTotGlo/nVlrGlo <> 1  .and. nTotGlo/nVlrGlo <> 0 .and. nRecBD7 <> 0 .AND. !lAchouCmp
			BD7->(DbGoTo(nRecBD7))
		//	If (abs(nTotPag - nVlrPag) > nPercDifa .and. lAprMai) .OR. !lAprMai
				If nTotGlo > nVlrGlo
					BD7->(RecLock("BD7",.F.))
					BD7->BD7_VLRGLO	-= (nTotGlo - nVlrGlo)
					nTTVlrGlo		-= (nTotGlo - nVlrGlo)
					nTotGlo		    -= (nTotGlo - nVlrGlo)
					BD7->(MsUnLock())
				Else
					BD7->(RecLock("BD7",.F.))
					BD7->BD7_VLRGLO	+= (nVlrGlo - nTotGlo)
					nTTVlrGlo		+= (nVlrGlo - nTotGlo)
					nTotGlo		    += (nVlrGlo - nTotGlo)
					BD7->(MsUnLock())
				Endif
		//	Endif
		Endif
   //-------------------------------------------------
   // Tratamento de erros de arredondamento
   //-------------------------------------------------
		If nTotPag/nVlrPag <> 1 .and. nTotPag/nVlrPag <> 0 .and. nRecBD7 <> 0 .AND. !lAchouCmp
			BD7->(DbGoTo(nRecBD7))
			If nTotPag > nVlrPag
				BD7->( RecLock("BD7",.F.) )
				BD7->BD7_VLRPAG	-= (nTotPag - nVlrPag)
				nTotPag			-= (nTotPag - nVlrPag)
				BD7->( MsUnLock() )
			Else
				BD7->( RecLock("BD7",.F.) )
				BD7->BD7_VLRPAG	+= (nVlrPag - nTotPag)
				nTotPag			+= (nVlrPag - nTotPag)
				BD7->( MsUnLock() )
			Endif
		Endif

   //-------------------------------------------------
   // Tratamento de erros de arredondamento
   //-------------------------------------------------
		If nTotMan/nVlrMan <> 1 .and. nTotMan/nVlrMan <> 0 .and. nRecBD7 <> 0 .AND. !lAchouCmp
			BD7->(DbGoTo(nRecBD7))
			If nTotMan > nVlrMan
				BD7->(RecLock("BD7",.F.))
				BD7->BD7_VLRMAN -= (nTotMan - nVlrMan)
				nTotMan         -= (nTotMan - nVlrMan)
				BD7->(MsUnLock())
			Else
				BD7->(RecLock("BD7",.F.))
				BD7->BD7_VLRMAN += (nVlrMan - nTotMan)
				nTotMan         += (nVlrMan - nTotMan)
				BD7->(MsUnLock())
			Endif
		Endif
   //-------------------------------------------------
   // Tratamento de erros de arredondamento
   //-------------------------------------------------
		If nVlrGlo > 0 .AND. nVlrGlo > nPercDifa .and. nTotGlo == 0 .and. lAprMai .and. nRecBD7 <> 0  .AND. !lAchouCmp //se teve glosa, mais o sistema não conseguiu arrendondar
			BD7->(DbGoTo(nRecBD7))
			BD7->(RecLock("BD7",.F.))

			If !lAchouCmp
				BD7->BD7_VLRGLO += nVlrGlo
			Else
				BD7->BD7_VLRGLO := 0
			EndIf

			nTotGlo := nVlrGlo
			BD7->(MsUnLock())
		Endif

	Endif

	If Len(aAux) == 0 .And. Len(aBloq) == 0 .AND. !lAchouCmp //p casos de tempo cirurgico
		BD7->(DbSetOrder(1))
		If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			BD7->(RecLock("BD7",.F.))
			BD7->BD7_PERCEN := 100
			BD7->(MsUnLock())
			nSomaPerc := 100
		Endif
	Endif
//-------------------------------------------------
// Veja se houve glosa...
//-------------------------------------------------
   If nTTVlrGlo > 0 .And. ((lEnGConf .And. !Empty(BD6->BD6_SEQIMP)) .Or. nTTVlrPag+nTTVlrGlo > nTTVlrCon) .And. ( !GetNewPar("MV_PLSDTPG",.F.) .Or. BD6->BD6_LIBERA <> '1' )
   //MV_PLSRGVA - Regra de glosa de valor apresentado
   //conteudo '1' (padrao) - Glosa considerando subitem a subitem, o apresentado do subitem deve bater com o
   //                        valor contratado.
   //         '2'          - Somente glosa caso a soma dos valores apresentados seja maior que o contratado

		If GetNewPar("MV_PLSRGVA","1") == "1"
			lGlosaApr := .T. //Glosa em funcao do valor apresentado ser diferente a nivel de BD7 X BD7
		Else
			lGlosaApr := ( nVlrTotApr <> nTTVlrPag ) //Somente glosa se o total apresentado for diferente do contratado
		Endif

		If lGlosaApr
			cTipGloPro := GetNewPar("MV_PLSTPGV","")
			If Empty(cTipGloPro) //Nao foi criado o parametro, obedece o padrao que seria habilitar ou nao (campo BCT_ATIVO) a critica
				lGlosaApr := PLSPOSGLO(PLSINTPAD(),__aCdCri049[1],__aCdCri049[2],cLocalExec) .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri049[1]} )
			Else
				lGlosaApr := BR8->BR8_TPPROC$cTipGloPro
				PLSPOSGLO(PLSINTPAD(),__aCdCri049[1],__aCdCri049[2],cLocalExec)
			Endif

			If lGlosaApr
				aadd(aCri[2],{__aCdCri049[1],PLSBCTDESC()			,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
				aadd(aCri[2],{""   ,STR0041                 		,str(nTTVlrCon,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Valor Contratado"
				aadd(aCri[2],{""   ,STR0042+" + "+STR0043     	,str(nTTVlrPag+nTTVlrGlo,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Valor Informado/Apresentado"###"Valor Contratado (caso nao seja apresentado nenhum valor para o subitem)"
				aadd(aCri[2],{""   ,STR0044+"                  "	,str(nTTVlrGlo,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Diferenca"
				lFlag := .T.
			Else
      	 		//cria o bdx sem que a guia vá para analise de glosas
				aBDXSeAnGl[1] := .F.
				aadd(aBDXSeAnGl[2],{__aCdCri049[1],PLSBCTDESC()			,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
				aadd(aBDXSeAnGl[2],{""   ,STR0041                 			,str(nTTVlrCon,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Valor Contratado"
				aadd(aBDXSeAnGl[2],{""   ,STR0042+" + "+STR0043   		,str(nTTVlrPag+nTTVlrGlo,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Valor Informado/Apresentado"###"Valor Contratado (caso nao seja apresentado nenhum valor para o subitem)"
				aadd(aBDXSeAnGl[2],{""   ,STR0044+"                  "    ,str(nTTVlrGlo,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Diferenca"
			Endif
		Endif
	Endif

	If lPagAlgum .And. round(nsomaperc,2) <> 100 .And. Len(aAux) > 0 .and. nsomaperc > 0//teve valor a cobrar mais % nao somou 100%
		PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec)
		aadd(aCri[2],{__aCdCri032[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
		aadd(aCri[2],{""   ,STR0045                 ,str(nSomaPerc,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Soma dos percentuais nos subitens para este evento OU nao foi possivel valorizar o pagamento"
		lFlag := .T.
	Endif

	If ( nQtdApr > 0 ) .And. ( nQtdApr > nQtdPro ) .And. ( PLSPOSGLO(PLSINTPAD(),__aCdCri087[1],__aCdCri087[2],cLocalExec) .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri087[1]} ) )
		aadd(aCri[2],{__aCdCri087[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
		aadd(aCri[2],{""   ,STR0046                 ,str(nQtdPro,7,2),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Quantidade Contratada/Autorizada"
		aadd(aCri[2],{""   ,STR0047     ,str(nQtdApr,7,2),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Quantidade Informada/Cobrada"
		aadd(aCri[2],{""   ,STR0044+"                  "     ,str(nQtdApr-nQtdPro,7,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Diferenca"
		lFlag := .T.
	Endif

	If ( ! Empty(cMatCob) ) .And. ( ! cMatCob $ cMatrUsr+cMatAnt ) .And. ( PLSPOSGLO(PLSINTPAD(),__aCdCri088[1],__aCdCri088[2],cLocalExec) .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri088[1]} ) )
		aadd(aCri[2],{__aCdCri088[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
		aadd(aCri[2],{""   ,STR0048                 ,cMatrUsr+" - "+cNomUsr,"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Usuario autorizado"
		If ! Empty(cMatAnt)
			aadd(aCri[2],{""   ,STR0049+"    "                 ,cMatAnt,"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Matric. Antiga"
		Endif
		aadd(aCri[2],{""   ,STR0050     ,cMatCob+" - "+cNomCob,"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Usuario cobrado"
		lFlag := .T.
	Endif

	If ( ! Empty(dDatCob) ) .And. ( dDatCob <> dDatPro ) .And. ( PLSPOSGLO(PLSINTPAD(),__aCdCri089[1],__aCdCri089[2],cLocalExec,"0") .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri089[1]} ) )
		aadd(aCri[2],{__aCdCri089[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
		aadd(aCri[2],{""   ,STR0051                 ,dtoc(dDatPro),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Data autorizada"
		aadd(aCri[2],{""   ,STR0052     ,dtoc(dDatCob),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Data cobrada"
		lFlag := .T.
	Endif

	If ( ! Empty(cHorCob) ) .And. ( cHorCob <> cHorPro ) .And. ( PLSPOSGLO(PLSINTPAD(),__aCdCri089[1],__aCdCri089[2],cLocalExec,"0") .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri089[1]} ) )
		aadd(aCri[2],{__aCdCri089[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
		aadd(aCri[2],{""   ,STR0053                 ,cHorPro,"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Hora autorizada"
		aadd(aCri[2],{""   ,STR0054     ,cHorCob,"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Hora cobrada"
		lFlag := .T.
	Endif

	If PlQuatroCasas(aCampBD6,"BD6")
		PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec,"0")
		aadd(aCri[2],{__aCdCri032[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
		aadd(aCri[2],{""   ,STR0055                 ,"","","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Campos do BD6 preenchidos com quatro casas decimais."
		lFlag := .T.
	Endif

//-------------------------------------------------
// Ponto de Entrada para gerar/manipular BD7
//-------------------------------------------------
	If ExistBlock("PLGERBD7")
		ExecBlock("PLGERBD7",.F.,.F.,{BD6 ->(Recno())})
	Endif
//-------------------------------------------------
// busca o valor liquido do pagamento ja considerando desconto/glosa/etc
//-------------------------------------------------
	BD7->(DbSetOrder(1))
	If BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
				xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

			If BD7->BD7_BLOPAG <> "1" //Se nao foi bloqueado
				nVlrPagLiq += BD7->BD7_VLRPAG
			Endif

			If lBD6_ENVCON .And. BD6->BD6_BLOPAG == "1" .And. BD6->BD6_ENVCON == "1" .and. BD7->BD7_BLOPAG == "1" .and. !empty(BD7->BD7_MOTBLO)
				aadd(aCri[2],{BD7->BD7_MOTBLO,BD7->BD7_CODUNM+" - "+BD7->BD7_DESBLO,"",'','',BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
				lFlag      := .T.
				lBloPagBD6 := .T.
			Endif

			If lBD7_VLTXPG
				nVlrTxPg += BD7->BD7_VLTXPG
			Endif

			If PlQuatroCasas(aCampBD7,"BD7")
				PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec,"0")
				aadd(aCri[2],{__aCdCri032[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
				aadd(aCri[2],{""   ,STR0056                 ,"","","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Campos do BD7 preenchidos com quatro casas decimais."
				lFlag := .T.
			Endif

			If lUnlGlosa .AND. lGlosa9B // Determina que mesmo for tipo de participação 'UNL' devemos Apresentar o Valor de Glosa para analise no Contas Medicas
				If BD7->BD7_CODUNM  == "UNL"
					PLSPOSGLO(PLSINTPAD(),__aCdCri215[1],__aCdCri215[2],cLocalExec)
					aadd(aCri[2],{__aCdCri215[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
					lFlag := .T.
				Endif
			Endif


			BD7->(DbSkip())
		Enddo
	Endif

	If lFlag
		lRet := .F. //Houve pelo menos 1 critica...
	Endif

Return({lRet,aCri[2],nVlrPagLiq,nVlrTxPg})


/*/{Protheus.doc} PLS720IBD7
Grava os subitens das guias
@type function
@author tuliocesar
@since 13.02.03
@version 1.0
/*/
Function PLS720IBD7(cPacote,nVlrInfA,cCodPad,cCodPro,cCodTab,cCodInt,cCodRDA,cRegExe,cSigExe,cEstExe,;
		cCodPrfExe,cCodEsp,cCodLoc,cTipo,cSequen,cOriMov,cTipoGuia,dDatPro,__aNiveis,aCompo,;
		aUniAti,oBrwComp,lCompara,cUnCompara,cCodpla,aMatCom,aPartic,aTipPart,lHonor,dDatAcat,aCompo,lB7m,lWeb,lRecursada,lnInfEquip,lXmlOrigS,lAneste)

	Local aArea      	:= GetArea()
	LOCAL lFoundBD7  	:= .F.
	LOCAL lNovo      	:= .T.
	LOCAL lPagarItem 	:= .T.
	LOCAL lBlocAte		:= .F.
	LOCAL lCorpoCli  	:= IF(Empty(cRegExe),.F.,.T.)
	LOCAL nInd  	 	:= 0
	LOCAL nPos       	:= 0
	LOCAL nPos2 	 	:= 0
	LOCAL nPos3		 	:= 0
	LOCAL nLinCols	 	:= 0
	LOCAL nNiveis    	:= 0
	LOCAL nForUnd	 	:= 0
	LOCAL nPosPart		:= 0
	LOCAL nI		 	:= 0
	LOCAL nK			:= 1
	LOCAL nJ			:= 1
	LOCAL nRegBAU    	:= BAU->(Recno())
	LOCAL nOrdBAU    	:= BAU->(IndexOrd())
	LOCAL nRegBR8    	:= BR8->(Recno())
	LOCAL nOrdBR8    	:= BR8->(IndexOrd())
	LOCAL cNoSeApli		:= GetNewPar("MV_PLSNAPL","O")
	LOCAl lCompIHon		:= GetNewPar("MV_CNDCOMP", .F.)  //Considera a composição igual Honorários, mesmo sendo SADT
	LOCAL cCodEspExe 	:= ""
	LOCAL cSQL		 	:= ""
	LOCAL cTipoCorpo 	:= ""
	LOCAL cChave     	:= ""
	LOCAL cProBD7Ori 	:= ""
	LOCAL cCodUnd    	:= ""
	LOCAL cCodPrfSol 	:= ""
	LOCAL cNomPrfExe 	:= ""
	LOCAL cNameBZB   	:= RetSQLName("BZB")
	LOCAL cFilialBZB 	:= xFilial("BZB")
	LOCAL cCodRdaOri 	:= cCodRda
	LOCAL cLocal 	 	:= If (Len(cCodLoc) = 6 ,Subs(cCodLoc,4,3),"")
	LOCAL aRetEspec	 	:= {}
	LOCAL aUnidsProp 	:= {}
	LOCAL aRdas      	:= {}
	LOCAL aRetUnd    	:= {}
	LOCAL aPosSeq	 	:= {}
	LOCAL bRest      	:= { || BAU->(DbSetOrder(nOrdBAU)), BAU->(DbGoTo(nRegBAU)) }
	LOCAL bRest2     	:= { || BR8->(DbSetOrder(nOrdBR8)), BR8->(DbGoTo(nRegBR8)) }
	LOCAL cGrpEmpInt 	:= GetNewPar("MV_PLSGEIN","0050")
	LOCAL lBD6_SEQIMP   := BD6->(FieldPos("BD6_SEQIMP")) > 0
	LOCAL lBD6_BLOPAG   := BD6->(FieldPos("BD6_BLOPAG")) > 0
	LOCAL lBD7_BLOPAG   := BD7->(FieldPos("BD7_BLOPAG")) > 0
	LOCAL lBD7_SEQIMP   := BD7->(FieldPos("BD7_SEQIMP")) > 0
	LOCAL lBD7_PERPRO   := BD7->(FieldPos("BD7_PERPRO")) > 0
	LOCAL lBD7_LOTGUI   := BD7->(FieldPos("BD7_LOTGUI")) > 0
	LOCAL lBD7_CLAINS   := BD7->(FieldPos("BD7_CLAINS")) > 0
	LOCAL lBD7_NOMUSR   := BD7->(FieldPos("BD7_NOMUSR")) > 0
	LOCAL lBD7_ESPSOL   := BD7->(FieldPos("BD7_ESPSOL")) > 0
	LOCAL lBD7_ESPEXE   := BD7->(FieldPos("BD7_ESPEXE")) > 0
	LOCAL lBD7_PROBD7   := BD7->(FieldPos("BD7_PROBD7")) > 0
	LOCAL lBD7_TIPGUI   := BD7->(FieldPos("BD7_TIPGUI")) > 0
	LOCAL lBD7_UNITDE   := BD7->(FieldPos("BD7_UNITDE")) > 0
	LOCAL lBD7_CONMFT   := BD7->(FieldPos("BD7_CONMFT")) > 0
	LOCAL lBD7_CONSFT   := BD7->(FieldPos("BD7_CONSFT")) > 0
	LOCAL lBD7_REFTDE   := BD7->(FieldPos("BD7_REFTDE")) > 0
	LOCAL lBD7_PROCCI   := BD7->(FieldPos("BD7_PROCCI")) > 0
	LOCAL lBD7_CONEMP   := BD7->(FieldPos("BD7_CONEMP")) > 0
	LOCAL lBD7_SUBCON   := BD7->(FieldPos("BD7_SUBCON")) > 0
	LOCAL lBD7_VERSUB   := BD7->(FieldPos("BD7_VERSUB")) > 0
	LOCAL lBD7_VERCON   := BD7->(FieldPos("BD7_VERCON")) > 0
	LOCAL lBD7_DTDIG1   := BD7->(FieldPos("BD7_DTDIG1")) > 0
	LOCAL lBD7_SALDO    := BD7->(FieldPos("BD7_SALDO")) > 0
	LOCAL lBQC_CLAINS   := BQC->(FieldPos("BQC_CLAINS")) > 0
	LOCAL aDadUsr       := PLSGETUSR()
	LOCAL 	aUnidades 	:= {"COP","COR","UCO","FIL","DOP","CRR","INC","TCR","VDI","VMD","VMT","VTX","REA"}
	LOCAL lLoop			:=.T.
	LOCAL cAliRee		:=""
	Local lMudaEstrutura	:= .F. 
	Local cProtoc		:="" 
	Local aAreaBAUmE	:= {}
	Local lAtuRDABD7	:= .F.
	
	DEFAULT cTipo 	   	:= "1" 	//1 - Atualizar na Base
                     		//2 - Atualizar na getdados
                     		//3 - Retornar matriz com aRdas
                     		//4 - Gravar na B47 e retornar o aRdas
	DEFAULT cSequen    	:= ""
	DEFAULT __aNiveis  	:= PLSESPNIV(cCodPad)

	DEFAULT aUniAti    	:= {}
	DEFAULT oBrwComp   	:= nil
	DEFAULT lCompara   	:= .F.
	DEFAULT cUnCompara 	:= ""
	DEFAULT cCodPla    	:= ""
	DEFAULT aMatCom		:= {}
	DEFAULT aPartic		:= {}//participacao que o cara mandou na guia
	DEFAULT aTipPart	:= If(FindFunction('PlRConTPA'),PlRConTPA(),{})
	DEFAULT lHonor		:= .F.
	DEFAULT dDatAcat	:= dDataBase
	DEFAULT lRecursada 	:= .F.
	DEFAULT lB7m		:= .F.
	DEFAULT lWeb		:= .F.
	DEFAULT lAneste     := .F.
	DEFAULT aCompo     	:= PLSCOMEVE(cCodTab,cCodPad,cCodPro,cCodInt,dDatPro,cTipoGuia,,,,,,,,aPartic,lAneste)// Caso esse array venha preenchi é devido o  MV_PLCAAUX esta com valor 3 para tratamento de distribuicao de auxiliares nos procedimentos
	DEFAULT lnInfEquip	:= .F.
	DEFAULT lXmlOrigS	:= .F.

	nHorIn2 := Seconds()
//-------------------------------------------------
// Pega o codigo do profissional solicitante
//-------------------------------------------------
	If cTipoGuia == '03,05' .And. Type("M->BE4_CDPFSO") == "C"
		cCodPrfSol := M->BE4_CDPFSO
		cNomPrfExe := M->BE4_NOMEXE
	ElseIf Type("M->BD5_CDPFSO") == "C"
		cCodPrfSol := M->BD5_CDPFSO
		cNomPrfExe := M->BD5_NOMEXE
	EndIf
	If lB7m
		cAliRee:="B7M"
	Else
		cAliRee:="B47"
	Endif

	cCodLoc := Subs(cCodLoc,1,3)
	nNiveis := (__aNiveis[1]+1)
//----------------------------------------------¿
// Tratamento para o Local, para evitar erro, pois o codloc pode vir com 3 posiões apenas
//----------------------------------------------Ù

	If Empty(cLocal)
		BB8->(DbSetOrder(1))	//BB8_FILIAL + BB8_CODIGO + BB8_CODINT + BB8_CODLOC + BB8_LOCAL
		If BB8->( MsSeek(xFilial("BB8")+cCodRda+cCodInt+cCodLoc) )
			cLocal := BB8->BB8_LOCAL
		Endif
	Endif

//-------------------------------------------------
// Se for informa o corpo clinico trato o desmenbrado...
//-------------------------------------------------
	If lCorpoCli
		BC1->(DbSetOrder(1))//BC1_FILIAL, BC1_CODIGO, BC1_CODLOC, BC1_CODESP, BC1_CODPRF
		If ! BC1->(MsSeek(xFilial("BC1")+cCodRDA+cCodLoc+cCodEsp+cCodPrfExe)).or. (BC1->(Fieldpos('BC1_CONSDV')) > 0 .and. BC1->BC1_CONSDV<>'1'.and. IsInCallStack("PLSA973"))
			lCorpoCli := .F.
		Else
			If BC1->(FieldPos("BC1_DATBLO")) > 0
				If Empty(BC1->BC1_DATBLO) .Or. BC1->BC1_DATBLO > dDatPro
					cTipoCorpo := BC1->BC1_TIPLAN
				Endif
			Else
				cTipoCorpo := BC1->BC1_TIPLAN
			EndIf

			BZB->(DbSetOrder(1))
			If BZB->(MsSeek(xFilial("BZB")+cCodRDA+cCodInt+cCodLoc))
			//-------------------------------------------------
			// Checa na RDA X Especialidade X Local Atendimento X Procedimento
			//-------------------------------------------------
				For nInd := 1 To nNiveis

					cSQL := "SELECT BZB_CODUNI, BZB_STATUS FROM "+cNameBZB+" WHERE "
					cSQL += "BZB_FILIAL = '"+cFilialBZB+"' AND "
					cSQL += "BZB_CODIGO = '"+cCodRDA+"' AND "
					cSQL += "BZB_CODINT = '"+cCodInt+"' AND "
					cSQL += "BZB_CODLOC = '"+cCodLoc+"' AND "
					cSQL += "BZB_CODESP = '"+cCodEsp+"' AND "
					cSQL += "BZB_CODTAB = '"+cCodTab+"' AND "

					If nInd == 1
						cSQL += "BZB_CODOPC = '"+AllTrim(cCodPro)+"' AND "
					Else
						cSQL += "BZB_CDNV0"+StrZero(nInd-1,1)+" = '"+Subs(cCodPro,__aNiveis[2,(nInd-1),1],__aNiveis[2,(nInd-1),2])+"' AND "
						cSQL += "BZB_NIVEL = '"+__aNiveis[2,(nInd-1),3]+"' AND "
					Endif

					cSQL +=  cNameBZB+".D_E_L_E_T_ = ''"

					PLSQuery(cSQL,"PLS720IBD7")

					While ! PLS720IBD7->(Eof())
						aadd(aUnidsProp,{PLS720IBD7->BZB_CODUNI,PLS720IBD7->BZB_STATUS})
						PLS720IBD7->(DbSkip())
					Enddo

					PLS720IBD7->(DbCloseArea())
					RestArea(aArea)
				Next
			Endif
		//-------------------------------------------------
		// Checa agora na RDA X Local de Atendimento
		//-------------------------------------------------
			BZA->(DbSetOrder(1))
			If BZA->(MsSeek(xFilial("BZA")+cCodRDA+cCodInt+cCodLoc))
				While ! BZA->(Eof()) .And. BZA->(BZA_FILIAL+BZA_CODIGO+BZA_CODINT+BZA_CODLOC) == ;
						xFilial("BZA")+cCodRDA+cCodInt+cCodLoc

					nPos := Ascan(aUnidsProp,{|x| x[1] == BZA->BZA_CODUNI })

					If nPos > 0
						If BZA->BZA_STATUS == "1" .And. aUnidsProp[nPos,2] == "0"
							aUnidsProp[nPos,2] := "0"
						Endif
					Else
						aadd(aUnidsProp,{BZA->BZA_CODUNI,BZA->BZA_STATUS})
					Endif

					BZA->(DbSkip())
				Enddo
			Endif
		Endif
	Endif

	If     cTipo == "1"
		lPagarItem := PLSPRRDAP(BD6->BD6_CODRDA,BD6->BD6_OPERDA,BD6->BD6_CODLOC,BD6->BD6_CODESP,BD6->BD6_CODPLA,BD6->BD6_CODPAD,BD6->BD6_CODPRO)

	ElseIf cTipo == "2"
		If cTipoGuia $ "01,02,06,10" //	Inserido Tipo 10 para Guias de Recurso de Glosa
			lPagarItem := PLSPRRDAP(BCI->BCI_CODRDA,BCI->BCI_CODOPE,M->BD5_CODLOC,M->BD5_CODESP,;
				IIF(cPaisLoc=="BRA",BA3->BA3_CODPLA,IIF(!Empty(cCodPLa),cCodPLa,BD6->BD6_CODPLA)),;
				BD6->BD6_CODPAD,BD6->BD6_CODPRO)
		Else
			lPagarItem := PLSPRRDAP(BCI->BCI_CODRDA,BCI->BCI_CODOPE,M->BE4_CODLOC,M->BE4_CODESP,;
				IIF(cPaisLoc=="BRA",BA3->BA3_CODPLA,IIF(!Empty(cCodPLa),cCodPLa,BD6->BD6_CODPLA)),;
				BD6->BD6_CODPAD,BD6->BD6_CODPRO)
		Endif

	Else
		lPagarItem := .T.
	Endif
	cDesEspBD7 := BAQ->(Posicione("BAQ",1,xFilial("BAQ")+BD6->(BD6_OPERDA+BD6_CODESP),"BAQ_DESCRI"))
	BR8->(DbSetOrder(1))
	BR8->(MsSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO)))

//Manipula array de composicoes de acordo com as composicoes selecionadas no protocolo de reembolso (caso tenha sido alterado).
	if Type("BOW->BOW_PROTOC") <> "U"
		cProtoc:=BOW->BOW_PROTOC
	Elseif Type("M->BOW_PROTOC") <> "U"	
		cProtoc:=M->BOW_PROTOC
	Endif
	
	If !Empty(cProtoc) .and. !lB7m .and. cTipoGuia = "04"  
		CompProtoc(@aCompo,cProtoc,cCodPad,cCodPro)		
	EndIf

//Preciso verificar se foi informada alguma equipeSadt para o procedimento.
//Se não foi, ajusto o aPartic para pagar todas as unidades do procedimento para o executante da guia
	If lnInfEquip .AND. Len(aPartic) > 0 .AND. !lHonor
		For nInd := 2 to Len(aCompo)
			aAdd(aPartic,aPartic[1])
		Next nInd
	EndIf

//-------------------------------------------------
// Composicao do procedimento
//-------------------------------------------------
	For nInd := 1 To Len(aCompo)
	//-----------------------------------------------
	// Se nao tiver no array nao gravar participacao
	//-----------------------------------------------
		nPosPart := 0
		nJ:= 0
	//la embaixo quando é honorario o sistema exclui o apartic
	//A mesma regra foi aplicada parea os casos de SADT que quiserem considerar igual honorário. aCompo foi adiconado para controle, pois procedimentos que não envolvem pessoal
	//não são colocados na GHI e o sistema precisa gravar a participação que consta no procedimento, conforme SADT normal.
	//Verificar de transformar esse array em um MV..
		If (lHonor .AND. aScan({"COP","COR","UCO","FIL","DOP","CRR","INC","TCR","VDI","VMD","VMT","VTX"}, aCompo[nInd][1])) .OR. ( lHonor .and. Len(aPartic) == 0 ) .OR. (lCompIHon .AND. Len(aPartic) == 0 .AND. cTipoGuia == "02" .AND. Len(aCompo) > 1 .AND. lXmlOrigS)
			loop
		Endif

	//Bloco de codigo utilizado na importacao xml
		If Len(aPartic) > 0  .And. Len( aCompo[nInd] ) >= 16 //Na posição 16 de cada array do aCompo fica o tipo de participação, caso cadastrado, da BD4

		//Estabelece o inicio do aScan para percorrer em todas as posicoes do aPartic
			nStart 		:= 1
			nPosPart 	:= 0

		//Verifica se o Procedimento esta no aPartic e inicia a estrutura de repeticao
			While (nPosProc := aScan(aPartic,{|x| (AllTrim(x[3]) == AllTrim(cCodPad+cCodPro))},nStart)) > 0

			//Incrementa a variavel de controle para o proximo item valido no aPartic caso a condicao nao seja atendida
				nStart++

				If !Empty(aCompo[nInd,16])
					If StrZero(Val(AllTrim(aPartic[nPosProc][1])),2) == StrZero(Val(AllTrim(aCompo[nInd,16])),2)
						If Len(aPartic[nPosProc])>=13 .and. Len(aPartic[nPosProc][13])>=0
							If aScan(aPartic[nPosProc][13],{|x| alltrim(x) == AllTrim(aCompo[nInd,1])}) > 0
								nPosPart := nPosProc
								exit
							EndIf
						Else
							nPosPart := nPosProc
							exit
						EndIf
					EndIf
				EndIf

				If Empty(aCompo[nInd,16])
					If AllTrim(aPartic[nPosProc][1]) == cNoSeApli .AND. !lHonor //Para honorário não se cobra participaçõs que não são as realizados por ser humano
						nPosPart := nPosProc
						exit
					ElseIf Len(aPartic[nPosProc])>=13 .and. Len(aPartic[nPosProc][13])>=0

						If ValType(aPartic[nPosProc][13]) == "C" .OR. aScan(aPartic[nPosProc][13],{|x| alltrim(x) == AllTrim(aCompo[nInd,1])}) > 0
							nPosPart := nPosProc
							exit
						EndIf
					Else
						if lHonor
							//Vejo se na BKC da unidade de saúde tem a participação 
							BKC->(DbSetOrder(1))
							If BKC->(msSeek(xFilial("BKC")+AllTrim(aCompo[nInd,1])+cCodInt+AllTrim(aPartic[nPosProc][1])))
								nPosPart := nPosProc
							Endif
						else
							nPosPart := nPosProc
						endIf
						exit
					EndIf
				EndIf
			EndDo

			If nPosPart > 0
				lLoop := .F.
			Else
				lLoop := .T.
			Endif

			If lLoop
				loop
			EndIf
		Endif

	//----------------------------------------------
	// Verifica se alguma unidade (composicao do procedimento) foi negado no atendimento
	// Tratamento no atendimento (liberacao, sadt, odonto e internacao)
	//----------------------------------------------
		lBlocAte := .F.
		If Len(aMatCom) > 0
			If ( nPos := Ascan(aMatCom,{|x| x[1] == cSequen+cCodPad+cCodPro } ) ) > 0
				If ( nPos2 := Ascan(aMatCom[nPos,2],{|x| x[2] == aCompo[nInd,1]}) ) > 0 .And. aMatCom[nPos,2,nPos2,Len(aMatCom[nPos,2,nPos2]) ]
				//----------------------------------------------
				// a composicao nao foi autorizada agora vou chegar se a critica esta ativa
				// se tiver bloqueio o sub-item se nao nao inclui no bd7
				//----------------------------------------------
					If PLSPOSGLO(PLSINTPAD(),__aCdCri178[1],__aCdCri178[2]) .And. PLSCHKCRI( {'BAU',cCodRDA,__aCdCri178[1]} )
						lBlocAte := .T.
					Else
						Loop
					EndIf
				EndIf
			EndIf
		EndIf

		If cTipo == "1"
			cChave := xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+cOriMov+BD6_SEQUEN)+;
				aCompo[nInd,1]+IF(alltrim(aCompo[nInd,1]) $ GetNewPar("MV_PLSCAUX","AUX"),;
				StrZero(aCompo[nInd,3],2),"")
		ElseIf cTipo == "2"
			If cTipoGuia $ "01,02,06,10" //Inserido Tipo 10 para Guias de Recurso de Glosa
				cChave := xFilial("BD7")+BCI->BCI_CODOPE+BCI->BCI_CODLDP+BCI->BCI_CODPEG+M->BD5_NUMERO+cOriMov+M->BD6_SEQUEN+;
					aCompo[nInd,1]+IF(alltrim(aCompo[nInd,1]) $ GetNewPar("MV_PLSCAUX","AUX"),;
					StrZero(aCompo[nInd,3],2),"")
			Else
				cChave := xFilial("BD7")+BCI->BCI_CODOPE+BCI->BCI_CODLDP+BCI->BCI_CODPEG+M->BE4_NUMERO+cOriMov+M->BD6_SEQUEN+;
					aCompo[nInd,1]+IF(alltrim(aCompo[nInd,1]) $ GetNewPar("MV_PLSCAUX","AUX"),;
					StrZero(aCompo[nInd,3],2),"")
			Endif
		ElseIf cTipo == "4"
			cChave := 	cSequen + aCompo[nInd,1] + (Space(TamSX3("BD7_CODUNM")[1]- Len(aCompo[nInd,1])))+;
				IIF(aCompo[nInd,1] $ GetNewPar("MV_PLSCAUX","AUX"),StrZero(aCompo[nInd,3],2),"")
		Endif

		If cTipo == "1"

			lFoundBD7 := BD7->(MsSeek(cChave))


			If ! lFoundBD7
				aRetUnd := PLSA720UND(aCompo[nInd,1])
				For nForUnd := 1 To Len(aRetUnd)
					cCodUnd   := aRetUnd[nForUnd]
					cChave := xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+cOriMov+BD6_SEQUEN)+;
						cCodUnd+IF(alltrim(cCodUnd) $ GetNewPar("MV_PLSCAUX","AUX"),;
						StrZero(aCompo[nInd,3],2),"")

					lFoundBD7 := BD7->(MsSeek(cChave))

					If lFoundBD7
						Exit
					Endif
				Next
			Endif
       //se o bd7, não esta ativo (esta deletado) nem continuo a funcao
			If !lFoundBD7 .and.;
					( (Len(aUniAti) > 0 .and. aScan(aUniAti,{|x| alltrim(x[1]+x[2]+x[3]) == alltrim(BD6->BD6_SEQUEN+aCompo[nInd,1]+IF(alltrim(aCompo[nInd,1]) $ GetNewPar("MV_PLSCAUX","AUX"),StrZero(aCompo[nInd,3],2),"")) }) == 0) .or.;
					(lCompara .and. !alltrim(aCompo[nInd,1]) $ cUnCompara) )
				Loop
			Endif

       // Verificar novamente pois na importação não esta considerando a unidade de medida da Composição depois da conversão das unidades
			If lFoundBD7 .and. !Empty(aCompo[nInd,1])
				cChave := xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+cOriMov+BD6_SEQUEN)+;
					aCompo[nInd,1]+IF(alltrim(aCompo[nInd,1]) $ GetNewPar("MV_PLSCAUX","AUX"),;
					StrZero(aCompo[nInd,3],2),"")
				lFoundBD7 := BD7->(MsSeek(cChave))
			Endif
			BD7->(DbSetOrder(1))

			If ! lFoundBD7

				lNovo := .T.
				BD7->(RecLock("BD7",.T.))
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
				BD7->BD7_NLANC  := IF(alltrim(aCompo[nInd,1])$GetNewPar("MV_PLSCAUX","AUX"),StrZero(aCompo[nInd,3],2),"")
				BD7->BD7_ORIMOV := cOriMov
				BD7->BD7_FASE   := BD6->BD6_FASE
				BD7->BD7_SITUAC := BD6->BD6_SITUAC
				BD7->BD7_MODCOB := BA3->BA3_MODPAG
				BD7->BD7_TIPUSR := BD6->BD6_TIPUSR

				If aCompo[nInd,10] == "1" .AND. aCompo[nInd,18]
					BD7->BD7_PERHES := BD6->BD6_PERHES
				Else
					BD7->BD7_PERHES := 0
				EndIf

				If Len(aCompo[nInd]) > 15
					BD7->BD7_CODTPA := aCompo[nInd,16]
				EndIf

		  //percentual de provisionamento contabil
				If lBD7_PERPRO .and. Len(aCompo[nInd]) >= 19
					BD7->BD7_PERPRO := aCompo[nInd,19]
				Endif

				If lBD7_LOTGUI
					BD7->BD7_LOTGUI := BD6->BD6_LOTGUI
				EndIf

				If lBD7_CLAINS .And. lBQC_CLAINS .And. FindFunction("PLSCLAINS")
					BD7->BD7_CLAINS := PLSCLAINS() //Considera o BD6 posicionado!!!
				Endif

				If lBD7_NOMUSR
					BD7->BD7_NOMUSR := BD6->BD6_NOMUSR
				Endif

				BD7->BD7_INTERC := BD6->BD6_INTERC
				If lBD7_SEQIMP .And. lBD6_SEQIMP
					BD7->BD7_SEQIMP := BD6->BD6_SEQIMP
				Endif

				If lBD7_ESPSOL
					BD7->BD7_ESPSOL := BD6->BD6_ESPSOL
				Endif

				If lBD7_ESPEXE
					BD7->BD7_ESPEXE := BD6->BD6_ESPEXE
				Endif

				If lBD7_PROBD7
					If Empty(BD7->BD7_PROBD7)
						cProBD7Ori      := "0"
						BD7->BD7_PROBD7 := "1"
					Else
						cProBD7Ori := BD7->BD7_PROBD7
					Endif
				Endif

				If lBD7_TIPGUI //todos os campos abaixo foram criados de uma unica vez
					BD7->BD7_TIPGUI := BD6->BD6_TIPGUI
					BD7->BD7_CID    := BD6->BD6_CID
					BD7->BD7_OPEUSR := BD6->BD6_OPEUSR
					BD7->BD7_CODESP := BD6->BD6_CODESP
					BD7->BD7_DESESP := cDesEspBD7
					BD7->BD7_TIPREG := BD6->BD6_TIPREG
					BD7->BD7_MATRIC := BD6->BD6_MATRIC
					BD7->BD7_CODEMP := BD6->BD6_CODEMP
				Endif

				If lBD7_BLOPAG .And. lBD6_BLOPAG

					BD7->BD7_BLOPAG := If(!lPagarItem .Or. aCompo[nInd,13]=="1","1",IIF(EMPTY(BD6->BD6_BLOPAG),"0",BD6->BD6_BLOPAG))
					If BD7->BD7_BLOPAG == "1"
						BD7->BD7_MOTBLO := BD6->BD6_MOTBPG
						BD7->BD7_DESBLO := BD6->BD6_DESBPG
					EndIf
				ElseIf lBD7_BLOPAG

					BD7->BD7_BLOPAG := If(!lPagarItem .Or. aCompo[nInd,13]=="1","1","0")
					If BD7->BD7_BLOPAG == "1"
						BD7->BD7_MOTBLO := BD6->BD6_MOTBPG
						BD7->BD7_DESBLO := BD6->BD6_DESBPG
					EndIf
				Endif
		  //----------------------------------------------
		  // Bloqueio da composicao do procedimento pelo atendimento
		  //----------------------------------------------
				If lBD7_BLOPAG
					If lBlocAte
						PLSPOSGLO(PLSINTPAD(),__aCdCri179[1],__aCdCri179[2])
						BD7->BD7_BLOPAG := "1"
						BD7->BD7_MOTBLO := __aCdCri179[1]
						BD7->BD7_DESBLO := PLSBCTDESC()
					EndIf
				EndIf

				If lBD7_UNITDE .And. lBD7_REFTDE
					BD7->BD7_UNITDE := aCompo[nInd,7]
					BD7->BD7_REFTDE := aCompo[nInd,3]
				Endif

				If lBD7_CONMFT
             //BR8->(DbSetOrder(1))
             //BR8->(MsSeek(xFilial("BR8")+BD7->(BD7_CODPAD+BD7_CODPRO)))

					BD7->BD7_CONMFT := BR8->BR8_CONMFT
					Eval(bRest2)
				Endif

				If lBD7_PROCCI
             //BR8->(DbSetOrder(1))
             //BR8->(MsSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO)))
					BD7->BD7_PROCCI := If(BR8->BR8_TIPEVE$"2,3","1","0")
					Eval(bRest2)
				Endif

				If lBD7_CONEMP
					BD7->BD7_CONEMP := BD6->BD6_CONEMP
				EndIf

				If lBD7_SUBCON
					BD7->BD7_SUBCON := BD6->BD6_SUBCON
				EndIf

				If lBD7_VERSUB
					BD7->BD7_VERSUB := BD6->BD6_VERSUB
				EndIf

				If lBD7_VERCON
					BD7->BD7_VERCON := BD6->BD6_VERCON
				EndIf

				If lBD7_DTDIG1
					BD7->BD7_DTDIG1 := dDatAcat
				Endif

  		  //percentual de provisionamento contabil
				If lBD7_PERPRO .and. Len(aCompo[nInd]) >= 19
					BD7->BD7_PERPRO := aCompo[nInd,19]
				Endif

			Else
				BD7->(RecLock("BD7",.F.))
				BD7->BD7_LIBERA := BD6->BD6_LIBERA
				BD7->BD7_TIPUSR := BD6->BD6_TIPUSR

				If lBD7_CLAINS .And. lBQC_CLAINS .And. FindFunction("PLSCLAINS")
					BD7->BD7_CLAINS := PLSCLAINS() //Considera o BD6 posicionado!!!
				Endif

				lNovo := .F.
				BD7->BD7_CODLOC := subs(BD7->BD7_LOCATE,1,3)
				BD7->BD7_LOCAL  := subs(BD7->BD7_LOCATE,4,3)

				If lBD7_PROBD7
					cProBD7Ori := BD7->BD7_PROBD7
				Endif

				If lBD7_NOMUSR
					BD7->BD7_NOMUSR := BD6->BD6_NOMUSR
				Endif

				If lBD7_SEQIMP .and. lBD6_SEQIMP
					BD7->BD7_SEQIMP := BD6->BD6_SEQIMP
				Endif
				If lBD7_CONEMP
					BD7->BD7_CONEMP := BD6->BD6_CONEMP
				EndIf

				If lBD7_SUBCON
					BD7->BD7_SUBCON := BD6->BD6_SUBCON
				EndIf

				If lBD7_VERSUB
					BD7->BD7_VERSUB := BD6->BD6_VERSUB
				EndIf

				If lBD7_VERCON
					BD7->BD7_VERCON := BD6->BD6_VERCON
				EndIf

          //percentual de provisionamento contabil
				If lBD7_PERPRO .and. Len(aCompo[nInd]) >= 19
					BD7->BD7_PERPRO := aCompo[nInd,19]
				Endif

				If lBD7_ESPSOL .and. Empty(BD7->BD7_ESPSOL)
					BD7->BD7_ESPSOL := BD6->BD6_ESPSOL
				Endif

				If lBD7_ESPEXE .and. Empty(BD7->BD7_ESPEXE)
					BD7->BD7_ESPEXE := BD6->BD6_ESPEXE
				Endif

			Endif
		ElseIf cTipo == "2"
			nPos     := oBrwBD7:PLRETPOS("BD7_CODUNM")
			nPos2    := oBrwBD7:PLRETPOS("BD7_SEQUEN")
			nPos3    := oBrwBD7:PLRETPOS("BD7_NLANC")

			nLinCols := Ascan(oBrwBD7:aCols,{ |x| AllTrim(x[nPos]) == "" } )
			If nLinCols == 0
				nLinCols := Ascan(oBrwBD7:aCols,{ |x| AllTrim(x[nPos]) == aCompo[nInd,1] .And. x[nPos2] == M->BD6_SEQUEN })

				If nLinCols > 0
					If alltrim(oBrwBD7:FieldGet("BD7_CODUNM",nLinCols)) $ GetNewPar("MV_PLSCAUX","AUX")
						nLinCols := Ascan(oBrwBD7:aCols,{ |x| AllTrim(x[nPos]) == aCompo[nInd,1] .And. x[nPos2] == M->BD6_SEQUEN .And. AllTrim(x[nPos3]) == StrZero(aCompo[nInd,3],2) })
					Endif
				Endif
			Endif

			If nLinCols == 0
				oBrwBD7:AddBlank()
				oBrwBD7:SetPos(Len(oBrwBD7:aCols))
				oBrwBD7:FieldPut("BD7_SEQUEN",cSequen)
			Else
				oBrwBD7:SetPos(nLinCols)
				oBrwBD7:FieldPut("BD7_SEQUEN",cSequen)
			Endif
			aadd(aPosSeq,oBrwBD7:Linha())

			If lBD7_UNITDE .And. lBD7_REFTDE
				oBrwBD7:FieldPut("BD7_UNITDE",aCompo[nInd,7])
				oBrwBD7:FieldPut("BD7_REFTDE",aCompo[nInd,3])
			Endif

			oBrwBD7:FieldPut("BD7_CODUNM",aCompo[nInd,1])

			If oBrwBD7:FieldPos("BD7_CODTPA") > 0 .And. Len(aCompo[nInd]) > 15
				oBrwBD7:FieldPut("BD7_CODTPA",aCompo[nInd,16])
			EndIf

			oBrwBD7:FieldPut("BD7_NLANC",IF(alltrim(aCompo[nInd,1])$GetNewPar("MV_PLSCAUX","AUX"),StrZero(aCompo[nInd,3],2),""))
			oBrwBD7:FieldPut("BD7_CODPAD",M->BD6_CODPAD)
			oBrwBD7:FieldPut("BD7_CODPRO",M->BD6_CODPRO)

			If nLinCols == 0  // so altera se for registro novo
				oBrwBD7:FieldPut("BD7_BLOPAG",If(!lPagarItem .Or. aCompo[nInd,13]=="1","1","0"))
			Endif

			If oBrwBD7:FieldPos("BD7_PROBD7") > 0
				If Empty(oBrwBD7:FieldGet("BD7_PROBD7"))
					cProBD7Ori := "0"
					oBrwBD7:FieldPut("BD7_PROBD7","1")
				Else
					cProBD7Ori := oBrwBD7:FieldGet("BD7_PROBD7")
				Endif
			Endif

			If oBrwBD7:FieldPos("BD7_NOMUSR") > 0
				If Len(aDadUsr) >= 6 .and. aDadUsr[1]
					oBrwBD7:FieldPut("BD7_NOMUSR",aDadUsr[6])
				Else//se ele entrar neste else aqui ocorrera de ele poder gravar o nome do usuario diferente entre BD5 e BE4 x BD7
					oBrwBD7:FieldPut("BD7_NOMUSR",BD6->BD6_NOMUSR)
				Endif
			Endif

			If oBrwBD7:FieldPos("BD7_INTERC") > 0
				If Len(aDadUsr) >= 38 .and. aDadUsr[1]
					oBrwBD7:FieldPut("BD7_INTERC",If(substr(aDadUsr[38],1,4)==cGrpEmpInt,"1","0"))
				Else//se ele entrar neste else aqui ocorrera de ele poder gravar o interc diferente entre BD5 e BE4 x BD7
					oBrwBD7:FieldPut("BD7_INTERC",If(BA3->BA3_CODEMP==cGrpEmpInt,"1","0"))
				Endif
			Endif

			If oBrwBD7:FieldPos("BD7_TIPUSR") > 0
				oBrwBD7:FieldPut("BD7_TIPUSR",If(BG9->BG9_TIPO=="1",BA3->BA3_TIPOUS,IF(BQC->BQC_ENTFIL=="1","3",BA3->BA3_TIPOUS)))
			Endif

			If oBrwBD7:FieldPos("BD7_MODCOB") > 0
				If Len(aDadUsr) >= 48 .and. aDadUsr[1]
					oBrwBD7:FieldPut("BD7_MODCOB",aDadUsr[48])
				Else//se ele entrar neste else aqui ocorrera de ele poder gravar a modalidade de pagemtno do usuario diferente entre BD5 e BE4 x BD7
					oBrwBD7:FieldPut("BD7_MODCOB",BA3->BA3_MODPAG)
				Endif
			Endif

			If oBrwBD7:FieldPos("BD7_CODPLA") > 0
				If Len(aDadUsr) >= 11 .and. aDadUsr[1]
					oBrwBD7:FieldPut("BD7_CODPLA",aDadUsr[11])
				Else//se ele entrar neste else aqui ocorrera de ele poder gravar o plano do usuario diferente entre BD5 e BE4 x BD7
					oBrwBD7:FieldPut("BD7_CODPLA",BD6->BD6_CODPLA)
				Endif

			Endif

			If oBrwBD7:FieldPos("BD7_PROCCI") > 0
       		 //BR8->(DbSetOrder(1))
             //BR8->(MsSeek(xFilial("BR8")+M->(BD6_CODPAD+BD6_CODPRO)))
				oBrwBD7:FieldPut("BD7_PROCCI",If(BR8->BR8_TIPEVE$"2,3","1","0"))
				Eval(bRest2)
			Endif

		ElseIf cTipo == "3"

			BAU->(DbSetOrder(1))
			BAU->(MsSeek(xFilial("BAU")+cCodRda))
			aadd(aRdas,{aCompo[nInd,1],cCodRDA,cCodLoc,cCodEsp,0,BAU->BAU_TIPPRE,0,0,IF(alltrim(aCompo[nInd,1])$GetNewPar("MV_PLSCAUX","AUX"),StrZero(aCompo[nInd,3],2),""),;
				IIF( lBD7_CONSFT,BD7->BD7_CONSFT,"1")})
			Eval(bRest)

		ElseIf cTipo == "4"

			BAU->(DbSetOrder(1))
			BAU->(MsSeek(xFilial("BAU")+cCodRda))
			aadd(aRdas,{aCompo[nInd,1],cCodRDA,cCodLoc,cCodEsp,0,BAU->BAU_TIPPRE,0,0,IF(aCompo[nInd,1] $ GetNewPar("MV_PLSCAUX","AUX"),StrZero(aCompo[nInd,3],2),"") })
			//Tirei essa parte, pois não faz sentido. Se ainda nao existe o BD7 nao posso usa-lo pra nada.
			//	IIF( BD7->(FieldPos("BD7_CONSFT")) > 0,BD7->BD7_CONSFT,"1")})
			Eval(bRest)

			If !lWeb .And. ValType(oBrwComp) <> "U"
				nPos     := oBrwComp:PLRETPOS(cAliRee+"_CODUNM")
				nPos2    := oBrwComp:PLRETPOS(cAliRee+"_SEQUEN")
				nPos3    := oBrwComp:PLRETPOS(cAliRee+"_NLANC")

				nLinCols := Ascan(oBrwComp:aCols,{ |x| AllTrim(x[nPos]) == "" .and. !x[len(x)] } )
				If nLinCols == 0
					nLinCols := Ascan(oBrwComp:aCols,{ |x| AllTrim(x[nPos]) == aCompo[nInd,1] .And. x[nPos2] == cSequen .and. !x[len(x)] })

					If nLinCols > 0
						If oBrwComp:FieldGet(cAliRee+"_CODUNM",nLinCols) $ GetNewPar("MV_PLSCAUX","AUX")
							nLinCols := Ascan(oBrwComp:aCols,{ |x| AllTrim(x[nPos]) == aCompo[nInd,1] .And. x[nPos2] == cSequen .And. AllTrim(x[nPos3]) == StrZero(aCompo[nInd,3],2) .and. !x[len(x)]  })
						Endif
					Endif
				Endif

				If nLinCols == 0
					oBrwComp:AddBlank()
					oBrwComp:SetPos(Len(oBrwComp:aCols))
					oBrwComp:FieldPut(cAliRee+"_SEQUEN",cSequen)
				Else
					oBrwComp:SetPos(nLinCols)
					oBrwComp:FieldPut(cAliRee+"_SEQUEN",cSequen)
				Endif
				aadd(aPosSeq,oBrwComp:Linha())

				oBrwComp:FieldPut(cAliRee+"_UNITDE",aCompo[nInd,7])
				oBrwComp:FieldPut(cAliRee+"_REFTDE",aCompo[nInd,3])
				oBrwComp:FieldPut(cAliRee+"_CODUNM",aCompo[nInd,1])
				oBrwComp:FieldPut(cAliRee+"_NLANC",IF(aCompo[nInd,1] $ GetNewPar("MV_PLSCAUX","AUX"),StrZero(aCompo[nInd,3],2),aCompo[nInd,16]))
				oBrwComp:FieldPut(cAliRee+"_CODPAD",cCodPad)
				oBrwComp:FieldPut(cAliRee+"_CODPRO",cCodPro)

				BR8->(DbSetOrder(1))
				BR8->(MsSeek(xFilial("BR8")+cCodPad+cCodPro))
				oBrwComp:FieldPut(cAliRee+"_PROCCI",If(BR8->BR8_TIPEVE$"2,3","1","0"))
				eval(bRest2)
			Endif
		Endif
		If cTipo == "1"
			BD7->BD7_FASE   := BD6->BD6_FASE
			BD7->BD7_SITUAC := BD6->BD6_SITUAC
			BD7->BD7_TPGRV  := BD6->BD6_TPGRV
			BD7->BD7_CODPLA := BD6->BD6_CODPLA
			BD7->BD7_ANOPAG := BD6->BD6_ANOPAG
			BD7->BD7_MESPAG := BD6->BD6_MESPAG
			BD7->BD7_DATPRO := BD6->BD6_DATPRO
			BD7->BD7_INTERC := BD6->BD6_INTERC
			BD7->BD7_MODCOB := BA3->BA3_MODPAG

			If aCompo[nInd,10] == "1" .AND. aCompo[nInd,18]
				BD7->BD7_PERHES := BD6->BD6_PERHES
			Else
				BD7->BD7_PERHES := 0
			EndIf

			If lBD7_CONMFT
				BR8->(DbSetOrder(1))
				BR8->(MsSeek(xFilial("BR8")+BD7->(BD7_CODPAD+BD7_CODPRO)))

				BD7->BD7_CONMFT := BR8->BR8_CONMFT
				Eval(bRest2)
			Endif

			If lBD7_DTDIG1
				If Empty(BD7->BD7_DTDIG1)
					BD7->BD7_DTDIG1 := dDatAcat
				Endif
			Endif
		//percentual de provisionamento contabil
			If lBD7_PERPRO .and. Len(aCompo[nInd]) >= 19
				BD7->BD7_PERPRO := aCompo[nInd,19]
			Endif

			If lBD7_ESPSOL .and. Empty(BD7->BD7_ESPSOL)
				BD7->BD7_ESPSOL := BD6->BD6_ESPSOL
			Endif

			If lBD7_ESPEXE .and. Empty(BD7->BD7_ESPEXE)
				BD7->BD7_ESPEXE := BD6->BD6_ESPEXE
			Endif

      	
		Endif

		If lCorpoCli

			nPos := Ascan(aUnidsProp,{|x| AllTrim(x[1]) == AllTrim(aCompo[nInd,1])})

			If      nPos > 0 .And. aUnidsProp[nPos,2] == "1"

				If BAU->(BAU_FILIAL+BAU_CODIGO) <> xFilial("BAU")+cCodRDA
					BAU->(DbSetOrder(1))
					If BAU->(MsSeek(xFilial("BAU")+cCodRDA))
						lAtuRDABD7 := .T.
					EndIf
				Endif

				If cTipo == "1"
					if lAtuRDABD7
						BD7->BD7_CODRDA := cCodRDA
					EndIf
					BD7->BD7_LOCATE := cCodLoc+cLocal
					BD7->BD7_CODLOC := cCodLoc
					BD7->BD7_LOCAL  := cLocal
					BD7->BD7_DATPRO := dDatPro
					BD7->BD7_DESLOC := BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC"))
				ElseIf     cTipo == "2"
					If Empty(oBrwBD7:FieldGet("BD7_CODRDA"))
						oBrwBD7:FieldPut("BD7_CODRDA",cCodRda)
						If oBrwBD7:FieldPos("BD7_LOCATE") > 0
							oBrwBD7:FieldPut("BD7_LOCATE",cCodLoc+cLocal)
						Endif
						If oBrwBD7:FieldPos("BD7_CODLOC") > 0
							oBrwBD7:FieldPut("BD7_CODLOC",cCodLoc)
						EndIf
						If oBrwBD7:FieldPos("BD7_LOCAL") > 0
							oBrwBD7:FieldPut("BD7_LOCAL",cLocal)
						EndIf
						If oBrwBD7:FieldPos("BD7_DATPRO") > 0
							oBrwBD7:FieldPut("BD7_DATPRO",dDatPro)
						EndIf
						If oBrwBD7:FieldPos("BD7_DESLOC") > 0
							oBrwBD7:FieldPut("BD7_DESLOC",BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC")))
						Endif
					Endif
				ElseIf     cTipo == "3"
					aRdas[nInd,2] := cCodRda
					aRdas[nInd,6] := BAU->BAU_TIPPRE
				ElseIf cTipo == "4"
					aRdas[nInd,2] := cCodRda
					aRdas[nInd,6] := BAU->BAU_TIPPRE
				Endif
			ElseIf nPos > 0 .And. aUnidsProp[nPos,2] == "0"

				If cTipoCorpo == "1" //Profissisonal de saude
					BAU->(DbSetOrder(5))
					BAU->(MsSeek(xFilial("BAU")+cCodPrfExe))

					If cTipo == "1"
						BD7->BD7_CODRDA := BAU->BAU_CODIGO
						BD7->BD7_LOCATE := cCodLoc+cLocal
						BD7->BD7_CODLOC := cCodLoc
						BD7->BD7_LOCAL  := cLocal
						BD7->BD7_DATPRO := dDatPro
						BD7->BD7_DESLOC := BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC"))
					ElseIf cTipo == "2"
						If Empty(oBrwBD7:FieldGet("BD7_CODRDA"))
							oBrwBD7:FieldPut("BD7_CODRDA",BAU->BAU_CODIGO)
							If oBrwBD7:FieldPos("BD7_LOCATE") > 0
								oBrwBD7:FieldPut("BD7_LOCATE",cCodLoc+cLocal)
							Endif
							If oBrwBD7:FieldPos("BD7_DATPRO") > 0
								oBrwBD7:FieldPut("BD7_DATPRO",dDatPro)
							EndIf
							If oBrwBD7:FieldPos("BD7_CODLOC") > 0
								oBrwBD7:FieldPut("BD7_CODLOC",cCodLoc)
							EndIf
							If oBrwBD7:FieldPos("BD7_LOCAL") > 0
								oBrwBD7:FieldPut("BD7_LOCAL",cLocal)
							EndIf
							If oBrwBD7:FieldPos("BD7_DESLOC") > 0
								oBrwBD7:FieldPut("BD7_DESLOC",BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC")))
							Endif
						Endif
					ElseIf cTipo == "3"
						aRdas[nInd,2] := BAU->BAU_CODIGO
						aRdas[nInd,6] := BAU->BAU_TIPPRE
					ElseIf cTipo == "4"
						aRdas[nInd,2] := BAU->BAU_CODIGO
						aRdas[nInd,6] := BAU->BAU_TIPPRE
					Endif
				Else
					If BAU->(BAU_FILIAL+BAU_CODIGO) <> xFilial("BAU")+cCodRDA
						BAU->(DbSetOrder(1))
						BAU->(MsSeek(xFilial("BAU")+cCodRDA))
					Endif

					If cTipo == "1"
						BD7->BD7_CODRDA := BAU->BAU_CODIGO
						BD7->BD7_LOCATE := cCodLoc+cLocal
						BD7->BD7_CODLOC := cCodLoc
						BD7->BD7_DATPRO := dDatPro
						BD7->BD7_LOCAL  := cLocal
						BD7->BD7_DESLOC := BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC"))
					ElseIf cTipo == "2"
						If Empty(oBrwBD7:FieldGet("BD7_CODRDA"))
							oBrwBD7:FieldPut("BD7_CODRDA",BAU->BAU_CODIGO)
							If oBrwBD7:FieldPos("BD7_LOCATE") > 0
								oBrwBD7:FieldPut("BD7_LOCATE",cCodLoc+cLocal)
							Endif

							If oBrwBD7:FieldPos("BD7_DATPRO") > 0
								oBrwBD7:FieldPut("BD7_DATPRO",dDatPro)
							EndIf
							If oBrwBD7:FieldPos("BD7_CODLOC") > 0
								oBrwBD7:FieldPut("BD7_CODLOC",cCodLoc)
							EndIf
							If oBrwBD7:FieldPos("BD7_LOCAL") > 0
								oBrwBD7:FieldPut("BD7_LOCAL",cLocal)
							EndIf
							If oBrwBD7:FieldPos("BD7_DESLOC") > 0
								oBrwBD7:FieldPut("BD7_DESLOC",BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC")))
							Endif
						Endif
					ElseIf cTipo == "3"
						aRdas[nInd,2] := BAU->BAU_CODIGO
						aRdas[nInd,6] := BAU->BAU_TIPPRE
					ElseIf cTipo == "4"
						aRdas[nInd,2] := BAU->BAU_CODIGO
						aRdas[nInd,6] := BAU->BAU_TIPPRE
					Endif
				Endif
			ElseIf nPos <= 0
				If BAU->(BAU_FILIAL+BAU_CODIGO) <> xFilial("BAU")+cCodRDA
					BAU->(DbSetOrder(1))
					BAU->(MsSeek(xFilial("BAU")+cCodRDA))
				Endif

				If cTipo == "1"
					If !lBD7_PROBD7 .Or. cProBD7Ori <> "1"
						BD7->BD7_CODRDA := BAU->BAU_CODIGO
						BD7->BD7_LOCATE := cCodLoc+cLocal
						BD7->BD7_CODLOC := cCodLoc
						BD7->BD7_LOCAL  := cLocal
						BD7->BD7_DATPRO := dDatPro
						BD7->BD7_DESLOC := BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC"))
					Endif
				ElseIf cTipo == "2"
					If (oBrwBD7:FieldPos("BD7_PROBD7") == 0 .Or. ;
							cProBD7Ori <> "1") .and. Empty(oBrwBD7:FieldGet("BD7_CODRDA"))
						oBrwBD7:FieldPut("BD7_CODRDA",BAU->BAU_CODIGO)
						If oBrwBD7:FieldPos("BD7_LOCATE") > 0
							oBrwBD7:FieldPut("BD7_LOCATE",cCodLoc+cLocal)
						Endif
						If oBrwBD7:FieldPos("BD7_DATPRO") > 0
							oBrwBD7:FieldPut("BD7_DATPRO",dDatPro)
						EndIf
						If oBrwBD7:FieldPos("BD7_CODLOC") > 0
							oBrwBD7:FieldPut("BD7_CODLOC",cCodLoc)
						EndIf
						If oBrwBD7:FieldPos("BD7_LOCAL") > 0
							oBrwBD7:FieldPut("BD7_LOCAL",cLocal)
						EndIf
						If oBrwBD7:FieldPos("BD7_DESLOC") > 0
							oBrwBD7:FieldPut("BD7_DESLOC",BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC")))
						Endif
					Endif
				ElseIf cTipo == "3"
					If Empty(aRdas[nInd,2])
						aRdas[nInd,2] := BAU->BAU_CODIGO
						aRdas[nInd,6] := BAU->BAU_TIPPRE
					Endif
				ElseIf cTipo == "4"
					If Empty(aRdas[nInd,2])
						aRdas[nInd,2] := BAU->BAU_CODIGO
						aRdas[nInd,6] := BAU->BAU_TIPPRE
					Endif
				Endif
			Endif
		Else
			If BAU->(BAU_FILIAL+BAU_CODIGO) <> xFilial("BAU")+cCodRDA
				BAU->(DbSetOrder(1))
				BAU->(MsSeek(xFilial("BAU")+cCodRDA))
			Endif

			If lNovo
				If     cTipo == "1"
					aAreaBAUmE := BAU->(Getarea())
					BAU->(DbSetOrder(1))
					if BAU->(MsSeek(xFilial("BAU")+cCodRDA))
						BD7->BD7_CODRDA := cCodRDA
					else
						RestArea(aAreaBAUmE)
					EndIf
					BD7->BD7_LOCATE := cCodLoc+cLocal
					BD7->BD7_CODLOC := cCodLoc
					BD7->BD7_LOCAL  := cLocal
					BD7->BD7_DATPRO := dDatPro
					BD7->BD7_DESLOC := BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC"))
				ElseIf cTipo == "2"
					If Empty(oBrwBD7:FieldGet("BD7_CODRDA"))
						oBrwBD7:FieldPut("BD7_CODRDA",cCodRDA)
						If oBrwBD7:FieldPos("BD7_LOCATE") > 0
							oBrwBD7:FieldPut("BD7_LOCATE",cCodLoc+cLocal)
						Endif
						If oBrwBD7:FieldPos("BD7_DATPRO") > 0
							oBrwBD7:FieldPut("BD7_DATPRO",dDatPro)
						EndIf
						If oBrwBD7:FieldPos("BD7_CODLOC") > 0
							oBrwBD7:FieldPut("BD7_CODLOC",cCodLoc)
						EndIf
						If oBrwBD7:FieldPos("BD7_LOCAL") > 0
							oBrwBD7:FieldPut("BD7_LOCAL",cLocal)
						EndIf
						If oBrwBD7:FieldPos("BD7_DESLOC") > 0
							oBrwBD7:FieldPut("BD7_DESLOC",BD1->(Posicione("BD1",1,xFilial("BD1")+cCodInt+cCodLoc,"BD1_DESLOC")))
						Endif
					Endif
				ElseIf cTipo == "3"
					BAU->(DbSetOrder(1))
					BAU->(MsSeek(xFilial("BAU")+cCodRda))

					aRdas[nInd,2] := cCodRDA
					aRdas[nInd,6] := BAU->BAU_TIPPRE
					Eval(bRest)
				ElseIf cTipo == "4"

					BAU->(DbSetOrder(1))
					BAU->(MsSeek(xFilial("BAU")+cCodRda))
					aRdas[nInd,2] := cCodRDA
					aRdas[nInd,6] := BAU->BAU_TIPPRE

				Endif
			Else
				BAU->(DbSetOrder(1))
				BAU->(MsSeek(xFilial("BAU")+BD7->BD7_CODRDA))
			Endif
		Endif

		If cTipo == "1"
			If lBD7_PROBD7 .Or. cProBD7Ori <> "1"
				BD7->BD7_NOMRDA := BAU->BAU_NOME
			Endif

			If lNovo
				If !Empty(BD6->BD6_CDPFRE)
					BD7->BD7_REGPRE := BD6->BD6_REGEXE
					BD7->BD7_SIGLA  := BD6->BD6_SIGEXE
					BD7->BD7_ESTPRE := BD6->BD6_ESTEXE

					BD7->BD7_NOMPRE := BB0->( Posicione("BB0",1,xFilial("BB0")+BD6->BD6_CDPFRE,"BB0_NOME") )
				EndIf
				BD7->BD7_CDPFPR := BD6->BD6_CDPFRE

				If lBD7_SALDO .And. AllTrim(BD7->BD7_CODTPA) <> cNoSeApli .And. ( cTipoGuia $ '03,05' .Or. BD6->BD6_LIBERA == '1' )
					BD7->BD7_SALDO := BD6->BD6_QTDPRO
				EndIf
			EndIf
	   //------------------------------------------------
	   // Atualiza informacoes complementares
	   //------------------------------------------------
			If nPosPart > 0
			/*
			Bloco para atualizacao dos dados referentes a participacao medica em importacao
			de arquivos XML.
			*/
				If SX5->(MsSeek(xfilial("SX5")+"12"+aPartic[nPosPart,7]))
					lMudaEstrutura := .F.
				Else
					lMudaEstrutura := .T.
				EndIf
				BD7->BD7_CODTPA := IIF(BR8->BR8_TPPROC $ "1|2", GetNewPar("MV_PLSNAPL","O"),aPartic[nPosPart,1])//PARA MAT/MED NÃO PRECISAMOS GRAVAR A TIPO DE PARTICIPAÇÃO
				BD7->BD7_NLANC  := IF(alltrim(aCompo[nInd,1]) $ alltrim(GetNewPar("MV_PLSCAUX","AUX")),StrZero(val(aPartic[nPosPart,1]),2),"")
				If !lMudaEstrutura
					BD7->BD7_SIGLA  := aPartic[nPosPart,5]
					BD7->BD7_REGPRE := aPartic[nPosPart,6]
					BD7->BD7_ESTPRE := aPartic[nPosPart,7]
					BD7->BD7_NOMPRE := BB0->( Posicione("BB0",4,xFilial("BB0")+BD7->(BD7_ESTPRE+BD7_REGPRE+BD7_SIGLA),"BB0_NOME") )
				Else
					BD7->BD7_REGPRE := aPartic[nPosPart,5]
					BD7->BD7_ESTPRE := aPartic[nPosPart,6]
					BD7->BD7_NOMPRE := BB0->( Posicione("BB0",4,xFilial("BB0")+BD7->(BD7_ESTPRE+BD7_REGPRE),"BB0_NOME") )	
				EndIf
				//BD7->BD7_NOMPRE := BB0->( Posicione("BB0",4,xFilial("BB0")+BD7->(BD7_ESTPRE+BD7_REGPRE+BD7_SIGLA),"BB0_NOME") )
				//Daqui pra frente já estamos posicionados na BB0
				
				If lMudaEstrutura
					BD7->BD7_SIGLA  := BB0->BB0_CODSIG
				EndIf

				If Len(aPartic[nPosPart]) >= 9
//		      	//TODO: Alteracao gerada no changeset 290797 como solucao temporaria, pois o erro do nome do profissional que vinha eventualmente vazio ocorre na origem da alimentacao de dados.
					BD7->BD7_CDPFPR := BB0->BB0_CODIGO //BB0->( Posicione("BB0",4,xFilial("BB0")+BD7->(BD7_ESTPRE+BD7_REGPRE+BD7_SIGLA),"BB0_CODIGO") )
				Endif

				if Len(aPartic[nPosPart]) >= 10 .AND. aPartic[nPosPart,10] <> BD6->BD6_CODRDA //Se já for igual, não precisa mexer
					
					If Len( Alltrim(aPartic[nPosPart,10])) > Len(BD6->BD6_CODRDA)
						lMudaEstrutura := .T.
					else
						aAreaBAUmE := BAU->(GetArea())
						BAU->(DbSetOrder(1))
						if !(BAU->(MsSeek(xFilial("BAU") + aPartic[nPosPart,10])))
							lMudaEstrutura := .T.
						EndIf
						RestArea(aAreaBAUmE)
					EndIf
					If GetNewPar("MV_PLSUNRDA",.T.)	///parametro que define se a Regra de participaçoes de Honorarios serão para os Executantes(.T.) ou Para a RDA(.F.)			
						If Len(aPartic[nPosPart]) >= 10 .and. !Empty(aPartic[nPosPart,10]).and. ( (Len(aPartic[nPosPart,13]) > 0 .and. Ascan(aUnidades,{|x| alltrim(x) == Alltrim(aCompo[nInd,1])} ) ==0) .or. Len(aPartic[nPosPart,13]) == 0)
							If lMudaEstrutura
								BD7->BD7_CODRDA := BD6->BD6_CODRDA
							else
								BD7->BD7_CODRDA := aPartic[nPosPart,10]
							EndIf
						Endif
						If Len(aPartic[nPosPart]) >= 11 .AND. !Empty(aPartic[nPosPart,11]).and. ( (Len(aPartic[nPosPart,13]) > 0 .and. Ascan(aUnidades,{|x| alltrim(x) == Alltrim(aCompo[nInd,1])} ) ==0) .or. Len(aPartic[nPosPart,13]) == 0)
							If lMudaEstrutura
								BD7->BD7_NOMRDA := BD6->BD6_NOMRDA
							else
								BD7->BD7_NOMRDA := aPartic[nPosPart,11]
							EndIf
						Endif
					Endif	
				EndIf

				If Len(aPartic[nPosPart]) >= 12 .and. !Empty(aPartic[nPosPart,12]) .and. lBD7_ESPEXE
					If lMudaEstrutura
						BD7->BD7_ESPEXE := aPartic[nPosPart,7]
					else
						BD7->BD7_ESPEXE := aPartic[nPosPart,12]
					EndIf
					BD7->BD7_DESESP := (Posicione("BAQ",1,xFilial("BAQ")+BD7->(BD7_CODOPE+BD7_ESPEXE),"BAQ_DESCRI"))
				Endif
				
				//codigo do cbos, pois no portal é informado apenas o codigo do cbos do profissional e não tem como
				//fazer o depara para especialidade pois a relação é 1 cbo x n especialidades e eu preciso carregar o cbos
				//na alteração da guia no portal
				If BD7->(FieldPos("BD7_CBOEXE")) > 0 .and. Len(aPartic[nPosPart]) >= 14 .and. !Empty(aPartic[nPosPart,14]) 
					BD7->BD7_CBOEXE := aPartic[nPosPart,14]
				Endif

			//Se o prestador do BD7_CODRDA eh uma pessoa fisica e o executante esta vazio significa que ele mesmo executou
				If Empty(BD7->BD7_CDPFPR) .and. !Empty(BD7->BD7_CODRDA) .and. Empty(BD7->BD7_REGPRE)
					nOrdBAU := BAU->(IndexOrd())
					nRecBAU := BAU->(Recno())
					BAU->(DbSetOrder(1))
					BAU->(MsSeek(xFilial("BAU")+BD7->BD7_CODRDA))
					If BAU->BAU_TIPPE == 'F' .and. !Empty(BAU->BAU_CODBB0)
						BB0->(DbSetOrder(1))
						If BB0->(MsSeek(xFilial('BB0')+BAU->BAU_CODBB0))
							BD7->BD7_CDPFPR := BB0->BB0_CODIGO
							BD7->BD7_SIGLA  := BB0->BB0_CODSIG
							BD7->BD7_REGPRE := BB0->BB0_NUMCR
							BD7->BD7_ESTPRE := BB0->BB0_ESTADO
							BD7->BD7_NOMPRE := BB0->BB0_NOME
							If Empty(BD7->BD7_ESPEXE) .and. PlsAliasExi('BQ1')
							//Caso a especialidade nao tenha sido enviada, pega a primeira do Profissional
								BQ1->(DbSetOrder(1))
								If BQ1->(MsSeek(xFilial("BQ1")+BB0->BB0_CODIGO))
									BD7->BD7_ESPEXE := BQ1->BQ1_CODESP
								Endif
							Endif
						Endif
					Endif
					BAU->(DbGoTo(nRecBau))
					BAU->(DbSetOrder(nOrdBau))
				Endif

				If lHonor .And. !GetNewPar("MV_PLPGPAN",.F.) .Or. ( lCompIHon .AND. cTipoGuia == "02" .AND. lXmlOrigS )
				//A participacao deve ser excluida pois pode ser que seja criada mais uma de
				//maneira incorreta, como eh no caso de procedimentos com auxiliares
					nTamCols := Len(aPartic)
					aDel(aPartic,nPosPart)
					aSize(aPartic,nTamCols-1)
				Endif
			EndIf

			BD7->( MsUnLock() )
		ElseIf cTipo == "2"
			If (oBrwBD7:FieldPos("BD7_PROBD7") == 0 .Or. ;
					cProBD7Ori <> "1" ) .And. Empty(oBrwBD7:FieldGet("BD7_NOMRDA"))
				oBrwBD7:FieldPut("BD7_NOMRDA",BAU->BAU_NOME)
			Endif

			If !Empty(cCodPrfExe)
				If Empty(oBrwBD7:FieldGet("BD7_REGPRE"))
					oBrwBD7:FieldPut("BD7_REGPRE",cRegExe)
				Endif
				If Empty(oBrwBD7:FieldGet("BD7_SIGLA"))
					oBrwBD7:FieldPut("BD7_SIGLA",cSigExe)
				Endif
				If Empty(oBrwBD7:FieldGet("BD7_ESTPRE"))
					oBrwBD7:FieldPut("BD7_ESTPRE",cEstExe)
				Endif
				If ! Empty(BAU->BAU_CONREG) .and. Empty(oBrwBD7:FieldGet("BD7_NOMPRE"))
					oBrwBD7:FieldPut("BD7_NOMPRE",cNomPrfExe)
				Endif
			EndIf
			If Empty(oBrwBD7:FieldGet("BD7_CDPFPR"))
				oBrwBD7:FieldPut("BD7_CDPFPR",cCodPrfExe)
			Endif

		Endif

		If     cTipo == "1" .And. cCodRdaOri <> BD7->BD7_CODRDA .And. BD7->BD7_CODESP == cCodEsp

			aRetEspec := PLSGTESPP(cCodRdaOri)

			If Empty(cCodEsp)
				cCodEsp := aRetEspec[1]
			EndIf

			BD7->(RecLock("BD7",.F.))
			BD7->BD7_CODESP := cCodEsp
			BD7->BD7_DESESP := BAQ->(Posicione("BAQ",1,xFilial("BAQ")+cCodInt+cCodEsp,"BAQ_DESCRI"))
			BD7->(MsUnLock())
		ElseIf cTipo == "2" .And. cCodRdaOri <> oBrwBD7:FieldGet("BD7_CODRDA") .And. oBrwBD7:FieldPos("BD7_CODESP") > 0

			aRetEspec := PLSGTESPP(cCodRdaOri)

			If Empty(cCodEsp)
				cCodEsp := aRetEspec[1]
			EndIf

			If oBrwBD7:FieldPos("BD7_CODESP") > 0
				oBrwBD7:FieldPut("BD7_CODESP",cCodEsp)
			Endif
			If oBrwBD7:FieldPos("BD7_DESESP") > 0
				oBrwBD7:FieldPut("BD7_DESESP",BAQ->(Posicione("BAQ",1,xFilial("BAQ")+cCodInt+cCodEsp,"BAQ_DESCRI")))
			Endif
		ElseIf cTipo == "2"

			aRetEspec := PLSGTESPP(cCodRdaOri)


			If Empty(cCodEsp)
				cCodEsp := aRetEspec[1]
			EndIf

			If oBrwBD7:FieldPos("BD7_CODESP") > 0
				oBrwBD7:FieldPut("BD7_CODESP",cCodEsp)
			Endif
			If oBrwBD7:FieldPos("BD7_DESESP") > 0
				oBrwBD7:FieldPut("BD7_DESESP",BAQ->(Posicione("BAQ",1,xFilial("BAQ")+cCodInt+cCodEsp,"BAQ_DESCRI")))
			Endif
		Endif

	Next

	Eval(bRest)
//-------------------------------------------------
// Tratamento para alteracao
//-------------------------------------------------
	If cTipo == "2" .And. !Empty(cSequen)
		For nI:=1 to Len(oBrwBD7:aCols)
			If oBrwBD7:FieldGet("BD7_SEQUEN",nI) == cSequen
				If aScan(aPosSeq,nI) == 0
					oBrwBD7:aCols[nI][len(oBrwBD7:aCols[nI])] := .T.
				Else
					oBrwBD7:SetPos(nI)
				Endif
			Endif
		Next
	Endif
//-------------------------------------------------
// Tratamento para alteracao
//-------------------------------------------------
	If !lWeb
		If cTipo == "4" .And. !Empty(cSequen).And. ValType(oBrwComp) <> "U"
			For nI:=1 to Len(oBrwComp:aCols)
				If oBrwComp:FieldGet(cAliRee+"_SEQUEN",nI) == cSequen
					If aScan(aPosSeq,nI) == 0
						oBrwComp:aCols[nI][len(oBrwComp:aCols[nI])] := .T.
					Else
						oBrwComp:SetPos(nI)
					Endif
				Endif
			Next
		Endif
	Endif

Return(aRdas)

/*/{Protheus.doc} PLSA720AJU
Tratamento para a opcao de ajuste de guias
@type function
@author tuliocesar
@since 18.09.03
@version 1.0
/*/
Function PLSA720AJU(aPar)
	LOCAL cTipoGuia := aPar[1]
	LOCAL aCampos   := aClone(aPar[2])
	LOCAL cAlias    := aPar[3]
	LOCAL nPos
	LOCAL nFor
	LOCAL aRetorno  := {}
	LOCAL cAux
	LOCAL cMacro1
	LOCAL cMacro2

	nPos    := Ascan(aCampos,{|x| x[1] == cAlias})
	aCampos := aClone(aCampos[nPos,2])

	For nFor := 1 To Len(aCampos)

		cAux := aCampos[nFor]

		If     cTipoGuia $ "01,02,06,10"
			cMacro1 := "M->"+cAux
			cMacro2 := "BD5->"+cAux
		ElseIf cTipoGuia $ "03,05"
			cMacro1 := "M->"+cAux
			cMacro2 := "BE4->"+cAux
		Endif

		If ( &cMacro1 <> &cMacro2 )
			aadd(aRetorno,cAux)
		Endif

	Next

Return(aRetorno)

/*/{Protheus.doc} PLSA720CPO
Retorna os campos que serao exibidos na enchoice do ajuste
@type function
@author tuliocesar
@since 18.09.03
@version 1.0
/*/
Function PLSA720CPO()
	LOCAL cTipoGuia := aPar[1]
	LOCAL aAliasFld := {}

	If     cTipoGuia $ "01,02,06,10"
		aadd(aAliasFld,{"BD5",{"BD5_CODRDA","BD5_USUARI"}})
		aadd(aAliasFld,{"BD6",{"BD6_CODPRO"}})
	ElseIf cTipoGuia $ "03,05"
		aadd(aAliasFld,{"BE4",{"BE4_CODRDA","BE4_USUARI"}})
		aadd(aAliasFld,{"BD6",{"BD6_CODPRO"}})
	Endif

Return(aAliasFld)

/*/{Protheus.doc} PLSA720RDA
Tratamento para o campo codigo da RDA
@type function
@author tuliocesar
@since 18.09.03
@version 1.0
/*/
Function PLSA720RDA(aPar)
	LOCAL cTipoGuia := aPar[1]
	LOCAL lRet

	If     cTipoGuia $ "01,02,06,10"
		cCodRda := M->BD5_CODRDA
		cOpeRda := M->BD5_OPERDA
	ElseIf cTipoGuia $ "03,05"
		cCodRda := M->BE4_CODRDA
		cOpeRDA := M->BE4_OPERDA
	Endif

	lRet := PLSA500RDA(cCodRDA,cOpeRDA,nil,nil,aDadRDA,cCodEsp,cDesEsp,cCodLoc,cDesLoc,cEndLoc)

Return(lRet)

/*/{Protheus.doc} PLSA720VLD
Validacoes de campos
@type function
@author tuliocesar
@since 18.09.03
@version 1.0
/*/
Function PLSA720VLD(aPar)
	LOCAL lRet      := .T.

Return(lRet)

/*/{Protheus.doc} PLSA720BAJ
Validacoes de campos
@type function
@author tuliocesar
@since 18.09.03
@version 1.0
/*/
User Function PLSA720BAJ
	LOCAL cAlias    := paramixb[1]
	LOCAL cTipoGuia := paramixb[2]
	LOCAL nOpc		:= paramixb[3]

	If cTipoGuia $ "02,03,04,05,06,10"
		If     cAlias == "BD7"
			oBrwBD7:bFilter    := {|NLINE,ACOLS,AHEADER| OBRWBD6:FIELDGET("BD6_SEQUEN",OBRWBD6:LINHA(),OBRWBD6:AHEADER) == aCols[nLine,PLRETPOS("BD7_SEQUEN",aHeader)] }
			oBrwBD7:oPai := oBrwBD6
			oBrwBD7:aOrigem    := {"BD6_SEQUEN"}
			oBrwBD7:aRelac     := {"BD7_SEQUEN"}
			oBrwBD7:oBrowse:bDelOk := {|| PLSA720DEL() }
			oBrwBD7:cVldLine := "PLA720CT(" + cTipoGuia + ")"
			oBrwBD7:oBrowse:oBrowse:bGotFocus := {|| oBrwBD7:oBrowse:oBrowse:lDisablePaint := .F.,  Eval(oBrwBD7:bGotFocus,oBrwBD7:oBrowse:oBrowse)}
			oBrwBD7:bGotFocus  := { || cObjBrw := "oBrwBD7", oBrwBD7:oBrowse:oBrowse:bWhen := { || oBrwBD6:NotDel() } }
			oBrwBD7:Filtra(oBrwBD7:bFilter)
			oBrwBD7:oBrowse:oBrowse:SetFocus()			
		ElseIf cALias == "BD6"
			oBrwBD6:bChange    	:= { || oBrwBD7:ForceAtualiza(.F.) }
			oBrwBD6:bGotFocus  	:= { || cObjBrw := "oBrwBD6" }
			oBrwBD6:bAfterAdd   	:= { || oBrwBD7:ForceAtualiza(.F.) }
			If FindFunction('P090Pacote')
				oBrwBD6:aButEsp	 := {{"VERNOTA",{|| P090Pacote(cAlias,aColsB43,aHeaderB43,aVetTrabB43)},STR0057,STR0058}} //"Visualizar procedimentos contidos no pacote"###"Pacote"
			Endif
			If PLSALIASEX("BX6") .And. len(oBrwBD6:aButEsp) > 0
				aadd(oBrwBD6:aButEsp,{"S4WB007N",{ || PLSA500BX6(nOpc) },STR0135,STR0136}) //"Complemento do Evento"###"Comp. Evento"
			EndIf
		ElseIf cAlias == "B43" .And. Type("oBrwB43") == "O" .And. Type("oBrwB43:oBrowse") == "O" .And. Type("oBrwB43:oBrowse:oBrowse") == "O"
			oBrwB43:oBrowse:oBrowse:bWhen := { || Type("M->BD6_CODPRO") == "C" }
		Endif
	Endif

Return

/*/{Protheus.doc} PLA720CT
Verifica se a unidade de medida faz parte da TDE padrao
@type function
@author TOTVS
@since 05.12.06
@version 1.0
/*/
Function PLA720CT(cTipoGuia)
	Local cCODTAB := ""
	Local cCodPad := ""
	Local cCodPro := ""
	Local lOK     := .T.
	Local cErro   := ""
	Local cCampo  := ""
	Local aComEve := {}
	LOCAL nOrdBD4 := BD4->(IndexOrd())
	LOCAL nRecBD4 := BD4->(Recno())

	SX3->(DbSetOrder(2))
//-------------------------------------------------
// Validacao dos campos, caso nao existam sera apresentada mensagem na tela
//-------------------------------------------------
	If StrZero(cTipoGuia,2) $ "02,06,10"
		If !Type("M->BD5_LOCATE") == "C"
			If SX3->(DbSeek("BD5_LOCATE"))
				cCampo := Trim(X3TITULO())
			Else
				cCampo := ""
			Endif
			cErro += cCampo + "(BD5_LOCATE),"
		Endif
	Elseif StrZero(cTipoGuia,2) $ "03,05"
		If !Type("M->BE4_CODLOC") == "C"
			If SX3->(DbSeek("BE4_CODLOC"))
				cCampo := Trim(X3TITULO())
			Else
				cCampo := ""
			Endif
			cErro += cCampo + "(BE4_CODLOC),"
		Endif
	Endif

	If oBrwBD6:FieldPos("BD6_DATPRO") == 0

		If SX3->(DbSeek("BD6_DATPRO"))
			cCampo := Trim(X3TITULO())
		Else
			cCampo := ""
		Endif
		cErro += cCampo + "(BD6_DATPRO),"
	Endif

	If oBrwBD6:FieldPos("BD6_CODESP") == 0
		If SX3->(DbSeek("BD6_CODESP"))
			cCampo := Trim(X3TITULO())
		Else
			cCampo := ""
		Endif
		cErro += cCampo + "(BD6_CODESP),"
	Endif

	If Alltrim(cCampo) <> ""
		lOK := .F.
		MsgAlert(STR0059 + cErro + chr(13) +  STR0060 ,STR0061)  //"Campos necessarios a esta rotina não encontrados: "###"Eles devem ser adicionados no layout para este tipo de guia atraves do cadastro tipos de guias (PLSA496)."###"Campos inexistentes."
	Endif
//------------------------------------------------
// Valida se a unidade de medida faz parte da Tabela da TDE
//------------------------------------------------
	If lOK
		If StrZero(cTipoGuia,2) $ "02,06"

			aCodTab := PLSRETTAB(oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPAD",oBrwBD6:aHeader)],;
				oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPRO",oBrwBD6:aHeader)],;
				oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_DATPRO",oBrwBD6:aHeader)],;
				BCI->BCI_CODOPE,M->BD7_CODRDA,oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODESP",oBrwBD6:aHeader)],;
				"",M->BD5_LOCATE)

			cCodPad := oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPAD",oBrwBD6:aHeader)]
			cCodPro := SubStr(AllTrim(oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPRO",oBrwBD6:aHeader)])+Space(16),1,16)

		ElseIf StrZero(cTipoGuia,2) $ "03,05"

			aCodTab := PLSRETTAB(oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPAD",oBrwBD6:aHeader)],;
				oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPRO",oBrwBD6:aHeader)],;
				oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_DATPRO",oBrwBD6:aHeader)],;
				BCI->BCI_CODOPE,M->BD7_CODRDA,oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODESP",oBrwBD6:aHeader)],;
				"",M->BE4_CODLOC)

			cCodPad := oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPAD",oBrwBD6:aHeader)]
			cCodPro := SubStr(alltrim(oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODPRO",oBrwBD6:aHeader)])+Space(16),1,16)

		EndIf

		If aCodTab[1]
			cCodTab := aCodTab[3]

			BD4->( DBSetOrder(1) )
			If ! BD4->(MsSeek(xFilial("BD4")+BCI->BCI_CODOPE+cCodTab+cCodPad+cCodPro+AllTrim(M->BD7_CODUNM)))

				lOK := .F.
				BD4->( DbSetOrder(2) )
				BD4->( MsSeek(xFilial("BD4")+AllTrim(cCodPro)) )

				While ! BD4->(Eof()) .And. BD4->(BD4_FILIAL+AllTrim(BD4_CODPRO)) == xFilial("BD4")+AllTrim(cCodPro)

					If BD4->BD4_CDPADP == cCodPad .And. AllTrim(BD4->BD4_CODIGO) == AllTrim(M->BD7_CODUNM)
						lOK := .T.
						Exit
					EndIf

					BD4->(DbSkip())
				EndDo

				If lOk
					cCodTab := Subs(BD4->BD4_CODTAB,5,3)
				Else
					aComEve := PLSCOMEVE(cCodTab,cCodPad,cCodPro,BCI->BCI_CODOPE,oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_DATPRO",oBrwBD6:aHeader)],;
						StrZero(cTipoGuia,2),nil,nil,M->BD7_CODRDA,;
						oBrwBD6:aCols[oBrwBD6:Linha(),PLRETPOS("BD6_CODESP",oBrwBD6:aHeader)],nil,nil,nil)

					If 	( aScan(aComEve,{|x| AllTrim(x[1]) == "DOP"}) == 0 ) .And. !GetNewPar("MV_PLPGPAN",.F.)
						lOK := .F.
						MsgAlert(STR0062+" '" + M->BD7_CODUNM + "' "+STR0063+" '" + cCODTAB + "' "+STR0064+cCodPad+" "+STR0065+" " + cCodPad + "-" + AllTrim(cCodPro)+ "." + CHR(13) + STR0066 ,STR0067) //"A unidade de medida"###"não faz parte da TDE"###"e tambem de nenhuma outra TDE do tipo "###"para o procedimento"###"Não e possível incluir esta unidade."###"Mensagem"
					Else
						lOK := .T.
					EndIf
				EndIf
			EndIf

			BD4->(DbGoTo(nRecBD4))
			BD4->(DbSetOrder(nOrdBD4))
		Else
			lOK := .F.
			MsgAlert(STR0062+" '" + M->BD7_CODUNM + "' "+STR0063+" '" + cCODTAB + "' "+STR0064+cCodPad+" "+STR0065+" " + cCodPad + "-" + AllTrim(cCodPro) + "." + CHR(13) + STR0066 ,STR0067)		 //"A unidade de medida"###"não faz parte da TDE"###"e tambem de nenhuma outra TDE do tipo "###"para o procedimento"###"Não e possível incluir esta unidade."###"Mensagem"
		EndIf
	EndIf

Return(lOK)

/*/{Protheus.doc} PLSA720DEL
@type function
@author TOTVS
@since 15/08/2002
@version 1.0
/*/
Function PLSA720DEL
	LOCAL nFor
	LOCAL lPode     := .F.

	If ! oBrwBD7:NotDel() //Esta deletado nao preciso checar de novo
		Return(.T.)
	Endif

	For nFor := 1 To Len(oBrwBD7:aCols)
		If oBrwBD6:FieldGet("BD6_SEQUEN") == oBrwBD7:FieldGet("BD7_SEQUEN")
			If     nFor <> oBrwBD7:Linha() .And. ! oBrwBD7:aCols[nFor,oBrwBD7:ColDel()]
				lPode := .T.
			Endif
		Endif
	Next

	If ! lPode
		Aviso( STR0068, ; //"Deletar"
		STR0069,; //"Nao e permitido excluir todos as unidades de pagamento relacionadas a esta guia. Mantenha pelo menos um item ativo."
		{ "Ok" }, 2 )
	Endif

Return(lPode)

/*/{Protheus.doc} GravaPFBDH
Gera o registro de participacao financeira na tabela BDH
@type function
@author TOTVS
@since 09/03/09
@version 1.0
/*/
Function GravaPFBDH(cMatricUsr,cTipo,cAnoPag,cMesPag,cAliasPri,aErro,cTpPaci)
	LOCAL cSeq
	LOCAL lNovo 	:= .F.
	LOCAL aRet    	:= {}
	LOCAL aRetCOV 	:= {}
	LOCAL aRetTXV 	:= {}
	LOCAL lCobPF  	:= .T.
	LOCAL cAux
	LOCAL nRet      := 0
	LOCAL cLancF	:= ""
	LOCAL lCobProPF	:= .F.

	DEFAULT cAnoPag := ""
	DEFAULT cMesPag := ""
	DEFAULT aErro   := {}
	DEFAULT cTpPaci := "1"  // 1= Assitencia 2= Ocupacional

//cTipo "1" Adicao
//      "0" Subtracao
//
//-------------------------------------------------
// Gravacao da participacao financeira acumulada...
//-------------------------------------------------

	lCobPF 		:= ( BD6->(FieldPos("BD6_BLOCPA")) == 0 ) .Or. ( BD6->BD6_BLOCPA $ "0, " )

// Proteção Financeira, marca registro zerado porque foi contemplado pela Proteção.
	lCobProPF 	:= ( BD6->(FieldPos("BD6_PFORIG")) > 0 .AND. BD6->BD6_PFORIG > 0 )

	If ! lCobPF
		Return
	Endif

	If ( cTipo == "1" .And. (BD6->BD6_VLRTPF > 0 .or. lCobProPF)) .Or. ( cTipo = "0" )
	//-------------------------------------------------
	// Verifico se eh guia comprada
	//-------------------------------------------------
		If BD6->BD6_GUIACO <> "1"
			If BD6->BD6_TPPF == "1" //co-participacao
			// Proteção financeira.
				If (BD6->BD6_VLRTPF == 0 .and. lCobProPF)

				//Proteção Financeira: Co-part zerada, so vai preencher o SEQPF do ITEM para controle.
					cLancF := "116"
					GravaBDH("BDH_VALOR",cLancF,cTipo,0,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.F.,cTpPaci)

				ElseIf BD6->BD6_TIPUSR == '1' .and. !Existblock('PLTIPATO') //Fisica
				//-------------------------------------------------
				// Gravacao da participacao financeira
				//-------------------------------------------------
					cLancF := "116"
					GravaBDH("BDH_VALOR",cLancF,cTipo,BD6->BD6_VLRPF,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.F.,cTpPaci)

				Else
				//-------------------------------------------------
				// Apuro os valores e lancamentos custo operacional
				//-------------------------------------------------
					aRet := PLSTIPOCOP('2')
					If  ValType(aRet[1]) == "A"
						aRetCOV := aRet[1]
						aRetTXV := aRet[2]
					Else
						aRetCOV := aRet
					Endif
				//-------------------------------------------------
				// Gravacao da participacao financeira
				//-------------------------------------------------
					For nRet := 1 to Len(aRetCOV)
						If nRet == 2 .or. nRet == 3//tem que desconsiderar estas posicoes por questoes de compatibilidade com o passado
							Loop
						Endif
						If aRetCOV[nRet] > 0
							nPos := Ascan(aCpVrInfo, {|x| x[3] == nRet})
							If nPos > 0
								cLancF := aCpVrInfo[nPos][2]
								GravaBDH(aCpVrInfo[nPos][1],aCpVrInfo[nPos][2],cTipo,aRetCOV[nRet],cMatricUsr,cAnoPag,cMesPag,cAliasPri,.F.,cTpPaci)
							Else
								aadd(aErro, { STR0127,;  //"Posicao da matriz do PLSTIPOCOP sem campo de referencia no BDH"
								BD6->(' ['+BD6_OPEUSR+'.'+BD6_CODEMP+'.'+BD6_MATRIC+'.'+BD6_TIPREG+'] '+BD6_ANOPAG+'/'+BDH_MESPAG),;
									"","",'0',alltrim(str(BD6->(Recno()))),'09' })//codigo do erro
							Endif
						Endif
					Next
				//-------------------------------------------------
				// Gravacao da taxa
				//-------------------------------------------------
					For nRet := 1 to Len(aRetTXV)
						If nRet == 2 .or. nRet == 3//tem que desconsiderar estas posicoes por questoes de compatibilidade com o passado
							Loop
						Endif
						If aRetTXV[nRet] > 0
							nPos := Ascan(aTpVrInfo, {|x| x[3] == nRet})
							If nPos > 0						//a taxa tem que ficar no mesmo lançamento, do lancamento principal para nao ser necessario criar campo no bd6
								GravaBDH(aTpVrInfo[nPos][1],cLancF,cTipo,aRetTXV[nRet],cMatricUsr,cAnoPag,cMesPag,cAliasPri,.T.,cTpPaci)
							Else
								aadd(aErro, { STR0127,;  //"Posicao da matriz do PLSTIPOCOP sem campo de referencia no BDH"
								BD6->(' ['+BD6_OPEUSR+'.'+BD6_CODEMP+'.'+BD6_MATRIC+'.'+BD6_TIPREG+'] '+BD6_ANOPAG+'/'+BDH_MESPAG),;
									"","",'0',alltrim(str(BD6->(Recno()))),'09' })//codigo do erro
							Endif
						Endif
					Next
				Endif
			//-------------------------------------------------
			// Apuro os valores e lancamentos Custo operacional.
			//-------------------------------------------------
			Else
			// Proteção financeira.
				If (BD6->BD6_VLRTPF == 0 .and. lCobProPF)
				//Proteção Financeira: Co-part zerada, so vai preencher o SEQPF do ITEM para controle.
					cLancF := "116"
					GravaBDH("BDH_VALOR",cLancF,cTipo,0,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.F.,.T.,cTpPaci)
				Else
					aRet := PLSTIPOCOP('1')
					If  ValType(aRet[1]) == "A"
						aRetCOV := aRet[1]
						aRetTXV := aRet[2]
					Else
						aRetCOV := aRet
					Endif
				//-------------------------------------------------
				// Gravacao da participacao financeira
				//-------------------------------------------------
					For nRet := 1 to Len(aRetCOV)
						If aRetCOV[nRet] > 0
							nPos := Ascan(aCoVrInfo, {|x| x[3] == nRet})
							If nPos > 0
								cLancF := aCoVrInfo[nPos][2]
								GravaBDH(aCoVrInfo[nPos][1],aCoVrInfo[nPos][2],cTipo,aRetCOV[nRet],cMatricUsr,cAnoPag,cMesPag,cAliasPri,.F.,cTpPaci)
							Else
								aadd(aErro, { STR0127,;  //"Posicao da matriz do PLSTIPOCOP sem campo de referencia no BDH"
								BD6->(' ['+BD6_OPEUSR+'.'+BD6_CODEMP+'.'+BD6_MATRIC+'.'+BD6_TIPREG+'] '+BD6_ANOPAG+'/'+BDH_MESPAG),;
									"","",'0',alltrim(str(BD6->(Recno()))),'09' })//codigo do erro
							Endif
						Endif
					Next
				//-------------------------------------------------
				// Gravacao da taxa
				//-------------------------------------------------
					For nRet := 1 to Len(aRetTXV)
						If aRetTXV[nRet] > 0
							nPos := Ascan(aToVrInfo, {|x| x[3] == nRet})
							If nPos > 0                     //a taxa tem que ficar no mesmo lançamento, do lancamento principal para nao ser necessario criar campo no bd6
								GravaBDH(aToVrInfo[nPos][1],cLancF,cTipo,aRetTXV[nRet],cMatricUsr,cAnoPag,cMesPag,cAliasPri,.T.,cTpPaci)
							Else
								aadd(aErro, { STR0127,;  //"Posicao da matriz do PLSTIPOCOP sem campo de referencia no BDH"
								BD6->(' ['+BD6_OPEUSR+'.'+BD6_CODEMP+'.'+BD6_MATRIC+'.'+BD6_TIPREG+'] '+BD6_ANOPAG+'/'+BDH_MESPAG),;
									"","",'0',alltrim(str(BD6->(Recno()))),'09' })//codigo do erro
							Endif
						Endif
					Next
				Endif
			Endif

		//-------------------------------------------------
		// Caso nao houve composicao da taxa grava-se a taxa no campo fixo
		//-------------------------------------------------
			If  Len(aRetTXV) == 0 .and. !Empty(cLancF)
				GravaBDH("BDH_VLRTAX",cLancF,cTipo,BD6->BD6_VLRTAD,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.T.,cTpPaci)
			Endif
		Else
			If BD6->BD6_QUACOB == "1" // Paga no Ato
				If BD6->BD6_TPPF == "1" //Co-Participacao
					GravaBDH("BDH_VALCOC","121",cTipo,BD6->BD6_VLRPF,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.F.,cTpPaci)
					GravaBDH("BDH_VALCOT","121",cTipo,BD6->BD6_VLRTAD,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.T.,cTpPaci)
				Else // Custo
					GravaBDH("BDH_VALCOM","120",cTipo,BD6->BD6_VLRPF,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.F.,cTpPaci)
					GravaBDH("BDH_VALCOT","120",cTipo,BD6->BD6_VLRTAD,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.T.,cTpPaci)
				Endif
			Else // Paga na proxima fatura
				If BD6->BD6_TPPF == "1" //Co-Participacao
					GravaBDH("BDH_VALCPF","124",cTipo,BD6->BD6_VLRPF,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.F.,cTpPaci)
					GravaBDH("BDH_VALTCF","124",cTipo,BD6->BD6_VLRTAD,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.T.,cTpPaci)
				Else // Custo
					GravaBDH("BDH_VALCOF","123",cTipo,BD6->BD6_VLRPF,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.F.,cTpPaci)
					GravaBDH("BDH_VALTCF","123",cTipo,BD6->BD6_VLRTAD,cMatricUsr,cAnoPag,cMesPag,cAliasPri,.T.,cTpPaci)
				Endif
			Endif
		Endif
	Endif

Return

/*/{Protheus.doc} GravaBDH
BD6 tem que estar posicionado
@type function
@author Daher
@since 09/11/09
@version 1.0
/*/
Function GravaBDH(cCampo,cLancF,cTipo,nValor,cMatricUsr,cAnoPag,cMesPag,cAliasPri,lTaxa,cTpPaci)
	LOCAL cSeq 		:= ""
	LOCAL lNovo     := .T.

	Default cTpPaci :='1'

	If cPaisLoc <> "BRA"
		BDH->(DbSetOrder(12))
		If !BDH->(MsSeek(xFilial("BDH")+cMatricUsr+cAnoPag+cMesPag+cLancF+"1"))

			BDH->(DbSetOrder(11)) // Novo indice, pegar o numero
			BDH->(DbSeek(xFilial("BDH")+cMatricUsr+cAnoPag+cMesPag+cLancF+replicate('9',Len(BDH->BDH_SEQPF)),.T.)) // Criar novo indice.
			BDH->(DbSkip(-1))

			If BDH->(BDH_FILIAL+BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT+BDH_LANCF) == ;
					xFilial("BDH")+cMatricUsr+cAnoPag+cMesPag+cLancF
				cSeq := Soma1(BDH->BDH_SEQPF)
			Else
				cSeq := StrZero(1,Len(BDH->BDH_SEQPF))
			Endif

			lNovo     := .T.
			BDH->(RecLock("BDH",.T.))
			BDH->BDH_FILIAL := xFilial("BDH")
			BDH->BDH_CODINT := Subs(cMatricUsr,atCodOpe[1],atCodOpe[2])
			BDH->BDH_CODEMP := Subs(cMatricUsr,atCodEmp[1],atCodEmp[2])
			BDH->BDH_MATRIC := Subs(cMatricUsr,atMatric[1],atMatric[2])
			BDH->BDH_TIPREG := Subs(cMatricUsr,atTipReg[1],atTipReg[2])
			BDH->BDH_ANOFT  := cAnoPag
			BDH->BDH_MESFT  := cMesPag
			If BDH->( FieldPos("BDH_LANCF") ) > 0
				BDH->BDH_LANCF	:= cLancF		// Criar campo.
			Endif
			BDH->BDH_VALOR  := 0
			If BDH->( FieldPos("BDH_VLCOPA") ) > 0
				BDH->BDH_VLCOPA	:= 0
			EndIf
			BDH->BDH_OPEFAT := ""
			BDH->BDH_NUMFAT := ""
			BDH->BDH_PREFIX := ""
			BDH->BDH_NUMTIT := ""
			BDH->BDH_PARCEL := ""
			BDH->BDH_TIPTIT := ""
			BDH->BDH_STATUS := "1"
			BDH->BDH_SEQPF  := cSeq
			BDH->BDH_INTERC := BD6->BD6_INTERC
			BDH->BDH_TIPINT := BD6->BD6_TIPINT
			BDH->BDH_OPEORI := BD6->BD6_OPEORI
			If BDH->(FieldPos("BDH_EMPORI")) > 0
				BDH->BDH_EMPORI := If(Len(ALLTRIM(BD6->BD6_MATANT))==17,SUBS(BD6->BD6_MATANT,5,4),SUBS(BD6->BD6_MATANT,4,4))
			Endif
		Else
			cSeq := BDH->BDH_SEQPF
		Endif
		BDH->( MsUnlock() )
	Else
		BDH->(DbSetOrder(1))
	If !BDH->(MsSeek(xFilial("BDH")+cMatricUsr+cAnoPag+cMesPag+"1"+cTpPaci))

			BDH->(DbSetOrder(3))
			BDH->(DbSeek(xFilial("BDH")+cMatricUsr+cAnoPag+cMesPag+replicate('9',Len(BDH->BDH_SEQPF)),.T.)) // Criar novo indice.
			BDH->(DbSkip(-1))

			If BDH->(BDH_FILIAL+BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT) == ;
					xFilial("BDH")+cMatricUsr+cAnoPag+cMesPag
				cSeq := Soma1(BDH->BDH_SEQPF)
			Else
				cSeq := StrZero(1,Len(BDH->BDH_SEQPF))
			Endif

			lNovo     := .T.
			BDH->(RecLock("BDH",.T.))
			BDH->BDH_FILIAL := xFilial("BDH")
			BDH->BDH_CODINT := Subs(cMatricUsr,atCodOpe[1],atCodOpe[2])
			BDH->BDH_CODEMP := Subs(cMatricUsr,atCodEmp[1],atCodEmp[2])
			BDH->BDH_MATRIC := Subs(cMatricUsr,atMatric[1],atMatric[2])
			BDH->BDH_TIPREG := Subs(cMatricUsr,atTipReg[1],atTipReg[2])
			BDH->BDH_ANOFT  := cAnoPag
			BDH->BDH_MESFT  := cMesPag
			BDH->BDH_VALOR  := 0
			BDH->BDH_OPEFAT := ""
			BDH->BDH_NUMFAT := ""
			BDH->BDH_PREFIX := ""
			BDH->BDH_NUMTIT := ""
			BDH->BDH_PARCEL := ""
			BDH->BDH_TIPTIT := ""
			BDH->BDH_STATUS := "1"
			BDH->BDH_SEQPF  := cSeq
			BDH->BDH_INTERC := BD6->BD6_INTERC
			BDH->BDH_TIPINT := BD6->BD6_TIPINT
			BDH->BDH_OPEORI := BD6->BD6_OPEORI
			If BDH->(FieldPos("BDH_EMPORI")) > 0
				BDH->BDH_EMPORI := If(Len(ALLTRIM(BD6->BD6_MATANT))==17,SUBS(BD6->BD6_MATANT,5,4),SUBS(BD6->BD6_MATANT,4,4))
			Endif
			If BDH->(FieldPos("BDH_TIPPAC")) > 0
				BDH->BDH_TIPPAC := cTpPaci
			Endif
		Else
			cSeq := BDH->BDH_SEQPF
		Endif
		BDH->( MsUnlock() )
	Endif
//-------------------------------------------------
// nao pode ser inclusao e subtracao
//-------------------------------------------------
	If ! ( cTipo == "0" .And. lNovo )
		If cTipo == "1" //adicao
			BDH->(RecLock("BDH",.F.))
			&("BDH->"+cCampo) += nValor
			// Alimento o campo de valor para parcelamento bruto
			If 	BDH->( FieldPos("BDH_VLBRPA") ) > 0
				BDH->BDH_VLBRPA	+= nValor
			EndIf
			// Alimento o campo de valor para parcelamento liquido
			If 	BDH->( FieldPos("BDH_VLCOPA") ) > 0 .And.;
					BR8->(Posicione("BR8",1,xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO),"BR8_PODPAR")) != "1"
				BDH->BDH_VLCOPA	+= nValor
			EndIf
			If  !lTaxa
				BDH->BDH_QTDEVE += BD6->BD6_QTDPRO
			Endif
			BDH->( MsUnlock() )
		Else
			BDH->(RecLock("BDH",.F.))
			&("BDH->"+cCampo) -= nValor
			// Alimento o campo de valor para parcelamento bruto
			If 	BDH->( FieldPos("BDH_VLBRPA") ) > 0
				BDH->BDH_VLBRPA	-= nValor
			EndIf
			// Alimento o campo de valor para parcelamento liquido
			If 	BDH->( FieldPos("BDH_VLCOPA") ) > 0 .And.;
					BR8->(Posicione("BR8",1,xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO),"BR8_PODPAR")) != "1"
				BDH->BDH_VLCOPA -= nValor
			EndIf
			If  !lTaxa
				BDH->BDH_QTDEVE -= BD6->BD6_QTDPRO
			Endif
			BDH->( MsUnlock() )
		Endif
	Endif
//-------------------------------------------------
// atualiza o BD6
//-------------------------------------------------
	BD6->(RecLock("BD6",.F.))
	BD6->BD6_SEQPF := cSeq
	If cPaisLoc <> "BRA"
		If !lTaxa .and. BD6->(FieldPos("BD6_LANCF")) > 0
			BD6->BD6_LANCF := cLancF
		Endif
	Endif
	BD6->(MsUnLock())
//-------------------------------------------------
// atualiza o cabecalho
//-------------------------------------------------
	&(cAliasPri+"->(RecLock('"+cAliasPri+"',.F.))")
	&(cAliasPri+"->"+cAliasPri+"_SEQPF") := cSeq
	If cPaisLoc <> "BRA"
		If !lTaxa .and. (cAliasPri)->(FieldPos((cAliasPri+"_LANCF"))) > 0
			&(cAliasPri+"->"+cAliasPri+"_LANCF") := cLancF
		Endif
	Endif
	&(cAliasPri+"->(MsUnLock())")

Return

/*/{Protheus.doc} PlErroCons
Verifica erro controlado na consolidacao
@type function
@author Daher
@since 21.07.06
@version 1.0
/*/
Function PlErroCons(aErro)

	LOCAL nOrdBD6   := BD6->(IndexOrd())
	LOCAL nRecBD6   := BD6->(Recno())
	LOCAL bRest     := {|| BD6->(DbSetOrder(nOrdBD6)),BD6->(DbGoTo(nRecBD6))}
	LOCAL nVlrToBD6 := 0
	LOCAL nVlrToBDH := 0
	LOCAL cRecBD6	:= ""
	LOCAL aStruBDH  := BDH->(DbStruct())
	LOCAL aCampNum  := {}
	LOCAL nI		:= 0
	LOCAL nSize		:= 0
	LOCAL nDif      := 0
	LOCAL cLastCam  := ""

	aEval(aStruBDH,{ |x| Iif( x[2] == 'N' .and. !(alltrim(x[1]) $ "BDH_QTDEVE,"),aadd( aCampNum , x[1] ), nil ) } )

//---------------------------------------------
// Atualiza dados de todos os BD6s relacionados a este BDH... (inclusive seu cabecalho que pode ser BD5 ou BE4)
//---------------------------------------------
	SIX->( dbSetorder(01) )
	If cPaisLoc <> 'BRA' .And. SIX->( dbSeek("BD6L") )
		cKeyBDH := BDH->(BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT+BDH_LANCF+BDH_SEQPF)
		cKeyBD6 := "BD6->(BD6_FILIAL+BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_ANOPAG+BD6_MESPAG+BD6_LANCF+BD6_SEQPF)"
		nOrdem 	:= 21
	Else
		cKeyBDH := BDH->(BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT+BDH_SEQPF)
		cKeyBD6 := "BD6->(BD6_FILIAL+BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_ANOPAG+BD6_MESPAG+BD6_SEQPF)"
		nOrdem 	:= 12
	Endif

	BD6->(DbSetOrder(nOrdem))
	If BD6->(MsSeek(xFilial("BD6")+cKeyBDH))
		While ! BD6->(Eof()) .And. &cKeyBD6 ==	xFilial("BD6") + cKeyBDH

			nVlrToBD6 += BD6->BD6_VLRTPF
			cRecBD6	  += alltrim(str(BD6->(Recno())))

			If PlQuatroCasas(aCampBD6,"BD6")
				aadd(aErro, { STR0070,; //"Campos no BD6 preenchidos com quatro casas decimais."
				BDH->(' ['+BDH_CODINT+'.'+BDH_CODEMP+'.'+BDH_MATRIC+'.'+BDH_TIPREG+'] '+BDH_ANOFT+'/'+BDH_MESFT+' ['+BDH_SEQPF+'] '),;
					,;
					,;
					alltrim(str(BDH->(Recno()))),;
					alltrim(str(BD6->(Recno()))),;
					'03' })//codigo do erro
			Endif

			BD7->(DbSetOrder(1))
			If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))

				While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
						xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

					If PlQuatroCasas(aCampBD7,"BD7")
						aadd(aErro, { STR0071,; //"Campos de valores no BD7 preenchidos com quatro casas decimais."
						BDH->(' ['+BDH_CODINT+'.'+BDH_CODEMP+'.'+BDH_MATRIC+'.'+BDH_TIPREG+'] '+BDH_ANOFT+'/'+BDH_MESFT+' ['+BDH_SEQPF+'] '),;
							,;
							,;
							alltrim(str(BDH->(Recno()))),;
							alltrim(str(BD6->(Recno()))),;
							'04' })//codigo do erro

					Endif

					BD7->(DbSkip())
				Enddo
			Endif

			BD6->(DbSkip())
			If ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_ANOPAG+BD6_MESPAG+BD6_SEQPF) == ;
					xFilial("BD6")+BDH->(BDH_CODINT+BDH_CODEMP+BDH_MATRIC+BDH_TIPREG+BDH_ANOFT+BDH_MESFT+BDH_SEQPF)
				cRecBD6 += ','
			Endif
		Enddo

		For nI := 1 to Len(aCampNum)
			If (AllTrim(aCampNum[nI]) $ 'BDH_VLBRPA/BDH_VLCOPA')
				nVlrToBDH += &("BDH->"+aCampNum[nI])
			EndIf
			If &("BDH->"+aCampNum[nI]) > 0
				cLastCam := "BDH->"+aCampNum[nI]
			Endif
		Next

   //-------------------------------------------------
   // Atencao !! nao colocar round neste ponto, pois sempre o valor total |
   //| do BD6 deve ter 2 casas decimais
   //| se por alguma razão o valor do bd6 esta com mais de 2 casas o contas|
   //| medicas esta mandando errado										   |
   //-------------------------------------------------
		If nVlrToBD6 <> nVlrToBDH
			nDif := nVlrToBDH - nVlrToBD6
			If nDif > 0 .and. nDif < 0.03
				BDH->(Reclock("BDH",.F.))
				&(cLastCam) -= abs(nDif)
				BDH->(MsUnlock())
			Elseif nDif < 0 .and. nDif > -0.03
				BDH->(Reclock("BDH",.F.))
				&(cLastCam) += abs(nDif)
				BDH->(MsUnlock())
			Endif
		Endif

		nVlrToBDH := 0
		aEval(aCampNum,{|x| Iif( !(AllTrim(x) $ 'BDH_VLBRPA/BDH_VLCOPA'),( nVlrToBDH += &("BDH->"+x) ),0 ) } )

		If (BDH->BDH_VALOR <> 0 .and. BDH->BDH_INTERC == '1')
			If (nI := aScan(aErro,{|x| x[7]+x[5] == '02'+alltrim(str(BDH->(Recno())))})) == 0
				aadd(aErro, { STR0072,; //"Tentativa de consolidacao de fator moderador como intercambio."
				BDH->(' ['+BDH_CODINT+'.'+BDH_CODEMP+'.'+BDH_MATRIC+'.'+BDH_TIPREG+'] '+BDH_ANOFT+'/'+BDH_MESFT+' ['+BDH_SEQPF+'] '),;
					TransForm(nVlrToBDH,PLPMONEY_M),;
					TransForm(nVlrToBD6,PLPMONEY_M),;
					alltrim(str(BDH->(Recno()))),;
					cRecBD6,;
					'02' })//codigo do erro
			Else
				aErro[nI][3] := TransForm(nVlrToBDH,PLPMONEY_M)
				aErro[nI][4] := TransForm(nVlrToBD6,PLPMONEY_M)
				aErro[nI][6] := cRecBD6
			Endif
		Endif

		If round(nVlrToBD6,2) <> round(nVlrToBDH,2) .and. GetNewPar("MV_PLERCON","1") == "1"
			If (nI := aScan(aErro,{|x| x[7]+x[5] == '01'+alltrim(str(BDH->(Recno())))})) == 0
				aadd(aErro, { STR0073,; //"Divergencia entre valores de participação financeira entre BDH e BD6."
				BDH->(' ['+BDH_CODINT+'.'+BDH_CODEMP+'.'+BDH_MATRIC+'.'+BDH_TIPREG+'] '+BDH_ANOFT+'/'+BDH_MESFT+' ['+BDH_SEQPF+'] '),;
					TransForm(nVlrToBDH,PLPMONEY_M),;
					TransForm(nVlrToBD6,PLPMONEY_M),;
					alltrim(str(BDH->(Recno()))),;
					cRecBD6,;
					'01' })//codigo do erro
			Else
				aErro[nI][3] := TransForm(nVlrToBDH,PLPMONEY_M)
				aErro[nI][4] := TransForm(nVlrToBD6,PLPMONEY_M)
				aErro[nI][6] := cRecBD6
			Endif
		Else
   	  //-------------------------------------------------
	  // Aqui se uma relacao BDH x BD6 estava errada ate que se consolidou   |
	  //| um BD6 que corrigiu a relacao,o BDH nao mais deve ser considerado   |
	  //| invalido, logo exclui ele do array												|
	  //-------------------------------------------------
			If (nI := aScan(aErro,{|x| x[7]+x[5] == '01'+alltrim(str(BDH->(Recno())))})) > 0
				nSize := Len(aErro)
				aDel(aErro,nI)
				nSize--
				aSize(aErro,nSize)
			Endif
		Endif

	Endif

	Eval(bRest)

return

/*/{Protheus.doc} PlDelCons
Deleta a consolidação realizada
@type function
@author Daher
@since 12.03.04
@version 1.0
/*/
Function PlDelCons(aErro)
	LOCAL nI := 0

	If Len(aErro) > 0
		Begin transaction
			For nI:=1 to len(aErro)

				BDH->(DbGoTo(val(aErro[nI][5])))
				PLSM180Del() //limpa seqpf a partir de um bdh

				BDH->(RecLock("BDH",.F.))
				BDH->(DbDelete())
				BDH->(MsUnLock())

			Next
		End transaction
		PLSCRIGEN(aErro,{ {STR0074,"@C",180},{STR0075,"@C",120},{STR0076,"@C",50},{STR0077,"@C",50},{"R_E_C_N_O_ BDH","@C",50},{"R_E_C_N_O_ BD6","@C",50} }, STR0078,NIL,NIL,NIL,NIL, NIL,NIL,"G",220) //"Critica"###"Chave BDH"###"Total BDH"###"Total BD6"###"  CRITICAS DE INTEGRIDADE NA CONSOLIDACAO, A CONSOLIDACAO DESTAS GUIAS FORAM EXCLUIDAS "

	Endif

RETURN

/*/{Protheus.doc} PLSA720GCP
Grava a composicao da co-participacao
@type function
@author tuliocesar
@since 12.03.04
@version 1.0
/*/
Function PLSA720GCP(aAux,nValCop,nPrCbHEsp,aCri,cLocalExec,nVlrPagLiq,nVlrAprCob,cTipPre,aDadUsr,lCopPag)
	LOCAL nTotalBD6    := BD6->BD6_VLRTPF
	LOCAL nTotalBD7    := 0
	LOCAL nInd
	LOCAL nAux
	LOCAL cKeyAux      := ""
	LOCAL nPerTad
	LOCAL nVlrBase
	LOCAL nVlrTAD
	LOCAL nVlrTOT
	LOCAL lFoundBD7
	LOCAL cCodUnd
	LOCAL cCodUndNew
	LOCAL nQtdCH       := 0
	LOCAL cFranquia    := ""
	LOCAL nBase
	LOCAL lFlag        := .F.
	LOCAL lRet         := .T.
	LOCAL lEmValor     := .F.
	LOCAL aRetCobLiq
	LOCAL lVlrACB      := BD6->(FieldPos("BD6_VLRACB")) > 0 .And. BD6->BD6_VLRACB > 0
	LOCAL nPercenEsp
	LOCAL lDim
	LOCAL lDOP         := .F.
	LOCAL nTotalTax    := 0
	LOCAL nBaseBD7     := 0
	LOCAL aRetUnd
	LOCAL nForUnd
	LOCAL cModCTX      := GetNewPar("MV_PLSMCTA","1")
	LOCAL lExiDis      := .f.
	LOCAL lUsPer       := .f.
	LOCAL nVlrTAXFr    := 0
	LOCAL nValorCheio  := 0
	LOCAL aUndLidas    := {}
	LOCAL nPercAjus    := 0
	LOCAL cTipoAjus    := ""
	LOCAL nQtdPto	   := 0
	LOCAL nPercDifa    := GetNewPar("MV_PLSDIFA",0.02)
	LOCAL lBD7_CODUNC   := BD7->(FieldPos("BD7_CODUNC")) > 0
	LOCAL lBD7_VLRBPF   := BD7->(FieldPos("BD7_VLRBPF")) > 0
	LOCAL lBD7_VLRTAD   := BD7->(FieldPos("BD7_VLRTAD")) > 0
	LOCAL lBD7_RFTDEC   := BD7->(FieldPos("BD7_RFTDEC")) > 0
	LOCAL lBD7_PRCHES   := BD7->(FieldPos("BD7_PRCHES")) > 0
	LOCAL lBD7_MAJORA   := BD7->(FieldPos("BD7_MAJORA")) > 0
	LOCAL lAchCmp    := .F.

	DEFAULT nValCop    := 0
	DEFAULT nPrCbHEsp  := 0
	DEFAULT aCri       := {.T.,{}}
	DEFAULT cLocalExec := "2"
	DEFAULT nVlrPagLiq := 0
	DEFAULT nVlrAprCob := 0
	DEFAULT cTipPre    := BAU->BAU_TIPPRE
	DEFAULT aDadUsr	   := {}
	DEFAULT lCopPag    := .F.

	If BD6->BD6_QTDAPR > 0 .And. BD6->BD6_QTDAPR < BD6->BD6_QTDPRO
		nQtdPto := BD6->BD6_QTDAPR
	Else
		nQtdPto := BD6->BD6_QTDPRO
	Endif

	If lCopPag// indica que deve calcular a co-participacao com base no valor pago ao prestador
		lEmValor := .T.
	Endif

	If ExistBlock("PLSCBVPG")
		aRetCobLiq := ExecBlock("PLSCBVPG",.F.,.F.,{nVlrPagLiq,nVlrAprCob,BD6->BD6_CODPAD,BD6->BD6_CODPRO,cTipPre,nQtdPto})
		lEmValor := aRetCobLiq[1]
	Endif

	If BD6->(FieldPos("BD6_CONSFR")) > 0
		cFranquia := BD6->BD6_CONSFR
		If cFranquia == "1"
			nValCop   := BD6->BD6_VLRBPF
			nVlrTAXFr := BD6->BD6_VLRTAD
		Endif
	Endif

	For nInd := 1 To Len(aAux)
		If AllTrim(aAux[nInd,1]) $ AllTrim(PLSCHMP())
			nQtdCH += aAux[nInd,9]
		Endif
	Next

	For nAux := 1 To Len(aAux)

		If Len(aAux[nAux,5]) == 0 //Houve alguma falha na valorizacao deste subitem

			BD7->(DbSetOrder(1))
			cCodUnd		:= aAux[nAux,1]
			lFoundBD7	:= BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+cCodUnd)))

			If ! lFoundBD7

				aRetUnd := PLSA720UND(cCodUnd)
				For nForUnd := 1 To Len(aRetUnd)
					cCodUnd   := aRetUnd[nForUnd]
					lFoundBD7 := BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+cCodUnd+cKeyAux)))
					If lFoundBD7
						Exit
					Endif
				Next //nForUnd := 1 To Len(aRetUnd)

			Endif

			If lFoundBD7
				BD7->(RecLock("BD7",.F.))
				BD7->BD7_DESERR := aAux[nAux,4]
				BD7->(MsUnLock())
			Endif

		Endif

		For nInd := 1 To Len(aAux[nAux,5])

			BD7->(DbSetOrder(1))
			cKeyAux := IF(alltrim(aAux[nAux,1]) $ GetNewPar("MV_PLSCAUX","AUX"),StrZero(aAux[nAux,5,nInd,3],2),"")
			cCodUnd := padr(aAux[nAux,1],3)
			aadd(aUndLidas,cCodUnd)
			lFoundBD7 := BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+cCodUnd+cKeyAux)))

			If ! lFoundBD7

				aRetUnd := PLSA720UND(cCodUnd)
				For nForUnd := 1 To Len(aRetUnd)
					cCodUnd := padr(aRetUnd[nForUnd],3)
					aadd(aUndLidas,cCodUnd)
					lFoundBD7 := BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+cCodUnd+cKeyAux)))
					If lFoundBD7
						Exit
					Endif
				Next //For nForUnd := 1 To Len(aRetUnd)

			Endif

			lAchouCmp := PLCOMPOSI(BD7->BD7_CODRDA, BD7->BD7_CODPAD, BD7->BD7_CODPRO, BD6->BD6_CODLOC + BD6->BD6_lOCAL, BD7->BD7_CODESP, BD7->BD7_CODUNM)
		//-------------------------------------------------
		// Define valores default para os parametros...
		//-------------------------------------------------
			If Empty(aAux[nAux,4])

				If lFoundBD7

					BD7->(RecLock("BD7",.F.))
					If nValCop == 0
						nVlrBase := aAux[nAux,5,nInd,4]
					Else
						nVlrBase := nValCop
					Endif

					nValorCheio := nVlrBase

					If BD6->BD6_PERCOP > 0
						If nValCop == 0 .Or. lEmValor .Or. lVlrACB
							If cFranquia <> "1"
								nVlrBase := (nVlrBase*BD6->BD6_PERCOP)/100
							Endif
						Endif
					Endif

					nPerTad  := BD6->BD6_PERTAD

					If nValCop > 0
						If lExiDis .and. !lUsPer
							nPercenEsp := BuscaPerc(aAux[nAux,1],aAux,nAux)
							nBase      := (nVlrBase*nPercenEsp)/100
							nValorCheio:= (nValorCheio*nPercenEsp)/100
							lExiDis    := .t.
						Elseif BD7->BD7_PERCEN == 0 .and. BD7->BD7_BLOPAG <> '1'.and. !lUsPer
							nPercenEsp := BuscaPerc(aAux[nAux,1],aAux,nAux)
							nBase      := (nVlrBase*nPercenEsp)/100
							nValorCheio:= (nValorCheio*nPercenEsp)/100
							lExiDis    := .t.
						Else
							nPercenEsp := BuscaPerc(aAux[nAux,1],aAux,nAux)
							nBase  := (nVlrBase*nPercenEsp)/100
							nValorCheio:= (nValorCheio*nPercenEsp)/100
							lUsPer := .t.
						Endif
					Else
						nPercenEsp := BD7->BD7_PERCEN
						nBase := nVlrBase
					Endif

					If nPerTad > 0
						If cFranquia <> "1"
							If cModCTX == "1"
								nVlrTAD  := (nBase*nPerTad)/100
							Else
								nVlrTAD  := (nValorCheio*nPerTad)/100
							Endif
						Else
							nVlrTAD  := (nVlrTAXFr*nPercenEsp)/100
						Endif
					Else
						nVlrTAD  := 0
					Endif

					nVlrTOT := nBase+nVlrTAD

					If lBD7_CODUNC
						BD7->BD7_CODUNC	:= aAux[nAux,1]
						cCodUndNew		:= padr(aAux[nAux,1],3)
					Else
						cCodUndNew := BD7->BD7_CODUNM
					Endif
					BD7->BD7_PERPF  := BD6->BD6_PERCOP

					If !lAchCmp
						If lBD7_VLRBPF
							BD7->BD7_VLRBPF := round(nValorCheio,2)
						Endif

						If BD6->BD6_VLRTAD == 0
							BD7->BD7_VLRTPF := round(nVlrTOT,2)
						Else
							If lBD7_VLRTAD
								BD7->BD7_VLRTAD := round(nVlrTAD,2)
							Endif
							BD7->BD7_VLRTPF := round(nVlrTot,2)
						Endif
					Else
						BD7->BD7_VLRBPF := 0
						BD7->BD7_VLRTPF := 0
						BD7->BD7_VLRTAD := 0

					EndIf

					If AllTrim(cCodUndNew) $ GetNewPar("MV_PLSCPA","PA")
						If !lAchCmp
							BD7->BD7_COEFPF := aAux[nAux,5,nInd,3]
						Else
							BD7->BD7_COEFPF := 0
						EndIf

						BD7->BD7_TPCOPF := aAux[nAux,5,nInd,7]
					ElseIf AllTrim(cCodUndNew) $ GetNewPar("MV_PLSCAUX","AUX")
						If !lAchCmp
							BD7->BD7_COEFPF := aAux[nAux,5,nInd,1]
						Else
							BD7->BD7_COEFPF := 0
						EndIf

						BD7->BD7_TPCOPF := aAux[nAux,5,nInd,7]
					Else
						If nValCop == 0
							If !lAchCmp
								BD7->BD7_COEFPF := aAux[nAux,5,nInd,3]
							else
								BD7->BD7_COEFPF := 0
							EndIf

							BD7->BD7_TPCOPF := aAux[nAux,5,nInd,7]
						Else
							If !lAchCmp
								BD7->BD7_COEFPF := nValCop
							else
								BD7->BD7_COEFPF := 0
							EndIf

							BD7->BD7_TPCOPF := GetNewPar("MV_SIMB1","R$")
						Endif
					Endif

					If lBD7_RFTDEC
						If AllTrim(cCodUndNew) $ GetNewPar("MV_PLSCAUX","AUX")
							BD7->BD7_RFTDEC := BD7->BD7_COEFPF/100*(nQtdCH)
						ElseIf AllTrim(cCodUndNew) $ GetNewPar("MV_PLSCRCC","RCC")
							BD7->BD7_RFTDEC := aAux[nAux,9]
						ElseIf AllTrim(cCodUndNew) $ GetNewPar("MV_PLSCPA","PA")
							BD7->BD7_RFTDEC := aAux[nAux,5,nInd,1]
						Else
							BD7->BD7_RFTDEC := aAux[nAux,9]
						Endif
					Endif

					If lBD7_PRCHES
						BD7->BD7_PRCHES := nPrCbHEsp
					Endif

					BD7->BD7_ALIPF  := aAux[nAux,5,nInd,2]
					BD7->BD7_FTMTPF := aAux[nAux,5,nInd,6]
					If lBD7_MAJORA
						BD7->BD7_MAJORA := BD6->BD6_MAJORA
					Endif
					BD7->(MsUnLock())

				Else //If Empty(aAux[nAux,4])

					lDim := .T.
					If nValCop == 0
						nVlrBase := aAux[nAux,5,nInd,4]
					Else
						nVlrBase := nValCop
					Endif

					nValorCheio := nVlrBase

					If BD6->BD6_PERCOP > 0
						If nValCop == 0 .Or. lEmValor .Or. lVlrACB
							If cFranquia <> "1"
								nVlrBase := (nVlrBase*BD6->BD6_PERCOP)/100
							Endif
						Endif
					Endif

					nPerTad  := BD6->BD6_PERTAD

					If nValCop > 0
						nPercenEsp := BuscaPerc(aAux[nAux,1],aAux,nAux,.T.)
						nBase      := (nVlrBase*nPercenEsp)/100
						nValorCheio:= (nValorCheio*nPercenEsp)/100
						lExiDis    := .t.
					Else
						nPercenEsp := BuscaPerc(aAux[nAux,1],aAux,nAux,.T.)
						nBase 		:= nVlrBase
					Endif

					If nPerTad > 0
						If cFranquia <> "1"
							If cModCTX == "1"
								nVlrTAD  := (nBase*nPerTad)/100
							Else
								nVlrTAD  := (nValorCheio*nPerTad)/100
							Endif
						Else
							nVlrTAD  := (nVlrTAXFr*nPercenEsp)/100
						Endif
					Else
						nVlrTAD  := 0
					Endif

					nVlrTOT := Round(nBase,2)+Round(nVlrTAD,2) // esse item foi adiconado pos estava ocorrendo varias criticas 540

					If aAux[nAux,1] == "DOP"
						lDim := .F.
						lDOP := .T.
					Endif

					If lDim .and. !lEmValor //(!lEmValor, se a pessoa deletou o BD7, mas a base eh o total do ponto de entrada eu nao corrijo)
						BD6->(RecLock("BD6",.F.))
						BD6->BD6_VLRBPF := round(BD6->BD6_VLRBPF - nBase,2)
						BD6->BD6_VLRTAD := round(BD6->BD6_VLRTAD - nVlrTAD,2)
						BD6->BD6_VLRTPF := round(BD6->BD6_VLRTPF - nVlrTot,2)
						BD6->BD6_VLRPF  := round(BD6->BD6_VLRPF - nBase,2)
						If BD6->(BD6_VLRPF+BD6_VLRTAD) > BD6->BD6_VLRTPF
							BD6->BD6_VLRTPF := BD6->(BD6_VLRPF+BD6_VLRTAD)
						EndIf
						BD6->(MsUnLock())
						nTotalBD6 := round(nTotalBD6 - nVlrTot,2)
					Endif

				Endif

			Endif

		Next //For nInd := 1 To Len(aAux[nAux,5])

	Next //For nAux := 1 To Len(aAux)

	nTotalTax	:= 0
	nBaseBD7 	:= 0
	nLastBD7 	:= 0

	BD7->(DbSetOrder(1))
	If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))

		While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
				xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

			lAchouCmp := PLCOMPOSI(BD7->BD7_CODRDA, BD7->BD7_CODPAD, BD7->BD7_CODPRO, BD6->BD6_CODLOC + BD6->BD6_lOCAL, BD7->BD7_CODESP, BD7->BD7_CODUNM)

			If ! lDOP
				If ascan(aUndLidas,BD7->BD7_CODUNM) > 0
					nTotalBD7 += BD7->BD7_VLRTPF
					nTotalTax += BD7->BD7_VLRTAD
					nBaseBD7  += BD7->BD7_VLRBPF
				Endif
			Else


				BD7->(RecLock("BD7",.F.))

				If !lAchCmp
					BD7->BD7_VLRBPF := round(((BD7->BD7_VLRBPF*BD6->BD6_PRPRRL)/100),2)
					If BD7->BD7_VLRTAD > 0
						BD7->BD7_VLRTAD := round(((BD7->BD7_VLRTAD*BD6->BD6_PRPRRL)/100),2)
					Endif
					BD7->BD7_VLRTPF := round(((BD7->BD7_VLRTPF*BD6->BD6_PRPRRL)/100),2)
				Else
					BD7->BD7_VLRBPF := 0
					BD7->BD7_VLRTAD := 0
					BD7->BD7_VLRTPF := 0
				EndIf

				BD7->(MsUnLock())

				nTotalBD7 += BD7->BD7_VLRTPF
				nTotalTax += BD7->BD7_VLRTAD
				nBaseBD7  += BD7->BD7_VLRBPF
			Endif
			nLastBD7 := BD7->( Recno() )

			BD7->( DbSkip() )
		Enddo

	Endif

	If ExistBlock("PLS720DOP")
		aRetDOP   := Execblock("PLS720DOP",.F.,.F.,{lDOP,nTotalBD7,nTotalTax,nBaseBD7})
		nTotalBD7 := aRetDOP[1]
		nTotalTax := aRetDOP[2]
		nBaseBD7  := aRetDOP[3]
	Endif

	If lDOP
		nTotalBD6 := nTotalBD7
		BD6->(RecLock("BD6",.F.))
		BD6->BD6_VLRBPF := nBaseBD7
		BD6->BD6_VLRTAD := nTotalTax
		BD6->BD6_VLRTPF := nTotalBD6
		BD6->BD6_VLRPF  := nTotalBD6-nTotalTax
		BD6->(MsUnLock())
	Endif
//------------------------------------------------
// o correto esta sempre no BD6 ate um centavo eu corrijo
//------------------------------------------------
	If (abs(nTotalBD7 - nTotalBD6) >= 0.01 .or. abs(nTotalBD7 - nTotalBD6) <= nPercDifa) .and. nLastBD7 <> 0 .and. nTotalBD6 <> nTotalBD7
		BD7->(DbGoTo(nLastBD7))
		If nTotalBD7 > nTotalBD6
			BD7->(RecLock("BD7",.F.))

			If !lAchCmp
				BD7->BD7_VLRTPF -= (nTotalBD7 - nTotalBD6)
				BD7->BD7_VLRBPF -= (nTotalBD7 - nTotalBD6)
			Else
				BD7->BD7_VLRTPF := 0
				BD7->BD7_VLRBPF := 0
			EndIf

			BD7->(MsUnLock())
			nTotalBD7 := nTotalBD7 - (nTotalBD7 - nTotalBD6)
		Else
			BD7->(RecLock("BD7",.F.))
			BD7->BD7_VLRTPF += (nTotalBD6 - nTotalBD7)
			BD7->BD7_VLRBPF += (nTotalBD6 - nTotalBD7)
			BD7->(MsUnLock())
			nTotalBD6 := nTotalBD6 - (nTotalBD6 - nTotalBD7)
		Endif
	Endif

	If GetNewPar("MV_PLSUNI","0") == "1"
		PLSEQUGUI(BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO))
	EndIf

	If abs(nTotalBD7 - nTotalBD6) > nPercDifa

		If  PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec) .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri032[1]} )
		//------------------------------------------------
		// Tenho que aumentar o valor do BD6 proporcionalmente
		//------------------------------------------------
			If nTotalBD7 > nTotalBD6
				nPercAjus := ( (nTotalBD7-nTotalBD6) * 100 ) / nTotalBD6
				cTipoAjus := "+"
			Else
				nPercAjus := ( (nTotalBD6-nTotalBD7) * 100 ) / nTotalBD7
				cTipoAjus := "-"
			Endif

			BD6->(RecLock("BD6",.F.))
			If cTipoAjus == "+"
				BD6->BD6_VLRBPF := Round(BD6->BD6_VLRBPF + ( ( BD6->BD6_VLRBPF * nPercAjus ) / 100 ),2)
				BD6->BD6_VLRTAD := Round(BD6->BD6_VLRTAD + ( ( BD6->BD6_VLRTAD * nPercAjus ) / 100 ),2)
				BD6->BD6_VLRTPF := Round(BD6->BD6_VLRTPF + ( ( BD6->BD6_VLRTPF * nPercAjus ) / 100 ),2)
				BD6->BD6_VLRPF  := Round(BD6->BD6_VLRPF  + ( ( BD6->BD6_VLRPF  * nPercAjus ) / 100 ),2)
			Else
				BD6->BD6_VLRBPF := Round(BD6->BD6_VLRBPF - ( ( BD6->BD6_VLRBPF * nPercAjus ) / 100 ),2)
				BD6->BD6_VLRTAD := Round(BD6->BD6_VLRTAD - ( ( BD6->BD6_VLRTAD * nPercAjus ) / 100 ),2)
				BD6->BD6_VLRTPF := Round(BD6->BD6_VLRTPF - ( ( BD6->BD6_VLRTPF * nPercAjus ) / 100 ),2)
				BD6->BD6_VLRPF  := Round(BD6->BD6_VLRPF  - ( ( BD6->BD6_VLRPF  * nPercAjus ) / 100 ),2)
			Endif
			BD6->(MsUnLock())

			If abs(nTotalBD7 - BD6->BD6_VLRTPF) > nPercDifa
				PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec,"0")
				aadd(aCri[2],{__aCdCri032[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
				aadd(aCri[2],{""   ,STR0079               ,"","","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Soma dos valores a cobrar dos subitens (BD7_VLRTPF) nao confere com valor do item (BD6_VLRTPF)"
				aadd(aCri[2],{""   ,STR0080               ,str(nTotalBD7,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Soma do BD7_VLRTPF"
				aadd(aCri[2],{""   ,STR0081               ,str(BD6->BD6_VLRTPF,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Soma do BD6_VLRTPF"
				lFlag := .T.
			Endif

			If PlQuatroCasas(aCampBD6,"BD6")
				PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec,"0")
				aadd(aCri[2],{__aCdCri032[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
				aadd(aCri[2],{""   ,STR0082,"","","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Campos do BD6 preenchidos com quatro casas decimais"
				lFlag := .T.
			Endif

		Endif

	Endif

	If BD6->(BD6_VLRPF+BD6_VLRTAD) <> BD6->BD6_VLRTPF

		PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec,"0")
		aadd(aCri[2],{__aCdCri032[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
		aadd(aCri[2],{""   ,STR0083,"","","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Soma dos valores de co-participação e taxa diferentes do total a ser cobrado"
		aadd(aCri[2],{""   ,STR0084,str(BD6->(BD6_VLRPF+BD6_VLRTAD),17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Co-Participacao + Taxa"
		aadd(aCri[2],{""   ,STR0085,str(BD6->BD6_VLRTPF,17,4),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Total da Co-Participacao"
		lFlag := .T.

	Endif

	If lFlag
		lRet := .F. //Houve pelo menos 1 critica...
	Endif

//------------------------------------------------
// Fim da Rotina
//------------------------------------------------
Return({lRet,aCri[2]})

/*/{Protheus.doc} PLSA720IPD
@type function
@author TOTVS
@since 12.03.04
@version 1.0
/*/
Function PLSA720IPD(lConDel)
	LOCAL cRet

	DEFAULT lConDel := .T.

	If Type("oBrwBD6") == "O"
		cRet := PLSINCRE("BD6_SEQUEN",oBrwBD6,lConDel)
	Else
		cRet := PLSINCRE("BD6_SEQUEN")
	Endif

Return(cRet)

/*/{Protheus.doc} PLSA720IP2
@type function
@author TOTVS
@since 12.03.04
@version 1.0
/*/
Function PLSA720IP2()
	LOCAL cRet

	If Type("oBrwBD6") == "O"
		cRet := oBrwBD6:FieldGet("BD6_SEQUEN")
	Else
		cRet := "001"
	Endif

Return(cRet)

/*/{Protheus.doc} PLSA720VPR
@type function
@author TOTVS
@since 12.03.04
@version 1.0
/*/
Function PLSA720VPR()
	LOCAL lRet
	LOCAL aVetTab
	LOCAL aComEve
	LOCAL cCodTab
	LOCAL cPLSREGANVE  := GetNewPar("MV_PLSRADP","1")
	LOCAL dDatAnalise
	LOCAL cCodLoc      	:= ''
	LOCAL cCodEsp      	:= ''
	LOCAL cCodRda      	:= ''
	local cTipoGuia		:= ''

	If ExistBlock("PLSDATAN")
		cPLSREGANVE := ExecBlock("PLSDATAN",.F.,.F.,{BCL->BCL_TIPGUI,cPLSREGANVE})
	Endif

	If Type('M->BE4_CODLOC')<> "U"
		cCodLoc := M->BE4_CODLOC
	Endif
	If Type('M->BD5_CODLOC')<> "U"
		cCodLoc := M->BD5_CODLOC
	Endif
	If Type('M->BD5_CODRDA')<> "U"
		cCodRda := M->BD5_CODRDA
	Endif
	If Type('M->BD5_TIPGUI')<> "U"
		cTipoGuia := M->BD5_TIPGUI
	Endif

	If Type('M->BE4_CODRDA')<> "U"
		cCodRda := M->BE4_CODRDA
	Endif
	If Type('M->BD5_CODESP')<> "U"
		cCodEsp := M->BD5_CODESP
	Endif
	If Type('M->BE4_CODESP')<> "U"
		cCodEsp := M->BE4_CODESP
	Endif
	If Type('M->BE4_TIPGUI')<> "U"
		cTipoGuia := M->BE4_TIPGUI
	Endif

	If cPLSREGANVE == "1" //data do evento
		If Type('M->BD6_DATPRO') == "D"
			dDatAnalise := M->BD6_DATPRO
			If Empty(dDatAnalise)
				IF Type('M->BD5_DATPRO') == "D"
					dDatAnalise := M->BD5_DATPRO
				ElseIf Type('M->BE4_DATPRO') == "D"
					dDatAnalise := M->BE4_DATPRO
				Endif
			Endif
		ElseIf Type('M->BD5_DATPRO') == "D"
			dDatAnalise := M->BD5_DATPRO
		ElseIf Type('M->BE4_DATPRO') == "D"
			dDatAnalise := M->BE4_DATPRO
		Else
			dDatAnalise := dDataBase
		Endif
		If Empty(dDatAnalise)
			dDatAnalise := dDataBase
		Endif
	Else //data da mudanca de fase/valorizacao
		dDatAnalise := dDataBase
	Endif

	BR8->(DbSetOrder(1))
	lRet := BR8->(MsSeek(xFilial("BR8")+M->BD6_CODPAD+M->BD6_CODPRO))

	If lRet
		If BR8->BR8_ANASIN == "1"
      //procura para ver se existe composicao
			If lRet
				aVetTab := PLSRETTAB(BR8->BR8_CODPAD,BR8->BR8_CODPSA,dDatAnalise,PLSINTPAD(),cCodRda,cCodEsp,"",cCodLoc,;
					nil,nil,nil,nil,nil,nil,nil,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(cTipoGuia=='04'))

				lRet := aVetTab[1]

				If lRet
					cCodTab   := aVetTab[3]

					aComEve  := PLSCOMEVE(cCodTab,BR8->BR8_CODPAD,BR8->BR8_CODPSA,PLSINTPAD(),dDatAnalise)

					lRet := Len(aComEve) > 0
					If ! lRet
						Aviso( STR0086, ; //"Procedimento"
						STR0087,; //"Procedimento informado invalido (parametros de pagamento na TDE ou Operadora Padrao)."
						{ "Ok" }, 2 )
					Endif
				Else
					Aviso( STR0086, ; //"Procedimento"
					STR0087,; //"Procedimento informado invalido (parametros de pagamento na TDE ou Operadora Padrao)."
					{ "Ok" }, 2 )
				Endif
			Endif
		Else
			lRet := .F.
			Aviso( STR0086, ; //"Procedimento"
			STR0088,; //"O procedimento informado e sintetico. Nao pode ser digitado como movimento."
			{ "Ok" }, 2 )
		Endif
	Else
		Help("",1,"REGNOIS")
	Endif

Return(lRet)

/*/{Protheus.doc} PLSA720IMP
@type function
@author TOTVS
@since 12.03.04
@version 1.0
/*/
Function PLSA720IMP()
	LOCAL lRet    := .T.

//depois de um tempo retirar essa funcao.
//existe ainda por motivos de versao, p evitar NOFUNCW
	lRet := PLSVLDNIMP(M->BD5_NUMIMP,M->BD5_CODRDA)

Return(lRet)

/*/{Protheus.doc} PLSA720IPR
@type function
@author TOTVS
@since 12.03.04
@version 1.0
/*/
Function PLSA720IPR(lNew)
	LOCAL nOrdBD6   := BD6->(IndexOrd())
	LOCAL cCodPadP  := Space(Len(BD6->BD6_CODPAD))
	LOCAL cCodProP  := Space(Len(BD6->BD6_CODPRO))
	LOCAL cPtoEnt	:= ""

	DEFAULT lNew	:= .F.

//-------------------------------------------------
// Posiciona no item...
//-------------------------------------------------
	If ! Inclui .And. BCI->BCI_TIPGUI == G_CONSULTA
		BD6->(DbSetOrder(1))
		BD6->(MsSeek(xFilial("BD6")+BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV)))
		BD6->(DbSetOrder(nOrdBD6))
		cCodPadP := BD6->BD6_CODPAD
		cCodProP := BD6->BD6_CODPRO
	Endif

	If ExistBlock("PLS720PR")
		cPtoEnt := ExecBlock("PLS720PR",.F.,.F.)
		If ! Empty(cPtoEnt)
			cCodProP := cPtoEnt
		Endif
	Endif

Return( Iif( lNew,{ cCodPadP,cCodProP },cCodProP ) )

/*/{Protheus.doc} PLSA720F3S
@type function
@author TOTVS
@since 12.03.04
@version 1.0
/*/
Function PLSA720F3S()
	LOCAL aDados := {}
	LOCAL aCabec := { {STR0128,"@C",40}, {STR0129,"@C",40} , {STR0130,"@C",200 } } //"Sequencia"###"Codigo"###"Descricao"
	LOCAL nFor
	LOCAL aRet
	LOCAL lOK := .F.

	For nFor := 1 To Len(oBrwBD6:aCols)
		If oBrwBD6:NotDel() .And. ;
				oBrwBD6:FieldGet("BD6_CODPAD",nFor)+oBrwBD6:FieldGet("BD6_CODPRO",nFor) <> M->BD6_CODPAD+M->BD6_CODPRO
			aadd(aDados,{oBrwBD6:FieldGet("BD6_SEQUEN",nFor),oBrwBD6:FieldGet("BD6_CODPRO",nFor),oBrwBD6:FieldGet("BD6_DESPRO",nFor)})
		Endif
	Next

	If Len(aDados) == 0
		Help("",1,"PLSA720FE2")
		Return
	Endif

	aRet := PLSCRIGEN(aDados,aCabec,STR0089,.F.) //"Selecione o Procedimento"

	If aRet[1]
		BR8->(DbSetOrder(1))
		lOK := BR8->(MsSeek(xFilial("BR8")+M->BD6_CODPAD+aDados[aRet[2],2]))
	Endif

	If lOk .AND. BD6->(FieldPos("BD6_SEQREL")) > 0
		M->BD6_SEQREL := aDados[aRet[2],1]
	EndIf

Return(lOK)

/*/{Protheus.doc} PLSA720F3R
@type function
@author TOTVS
@since 12.03.04
@version 1.0
/*/
Function PLSA720F3R()
	LOCAL nFor
	LOCAL lRet := .F.

	For nFor := 1 To Len(oBrwBD6:aCols)
		If oBrwBD6:NotDel() .And. ;
				! Empty(oBrwBD6:FieldGet("BD6_CODPRO",nFor)) .And. ;
				oBrwBD6:FieldGet("BD6_CODPRO",nFor) == M->BD6_PROREL
			lRet := .T.
			Exit
		Endif
	Next

//Caso nao exista o procedimento na guia ele busca na tabela padrao
	If ! lRet
		BR8->(DbSetOrder(1))
		lRet := BR8->(MsSeek(xFilial("BR8")+M->BD6_CODPAD+M->BD6_PROREL))
	EndIf

	If ! lRet
		Help("",1,"PLSA720FE3")
	Endif

Return(lRet)

/*/{Protheus.doc} PLSA720B2
@type function
@author TOTVS
@since 30.11.20
@version 1.0
/*/
Function PLSA720B2()
	Local cVar      := ReadVar()
	Local cConteudo := &(SubSTr(cVar,1,6)+"_BLOPAG")
	Local cDesBlo   := &(SubSTr(cVar,1,6)+"_DESBPG")
	Local cMotBlo   := &(SubSTr(cVar,1,6)+"_MOTBPG")
	Local nFor

	If cConteudo == "1"
		If ! Empty(cMotBlo)
			BCT->(DbSetOrder(1))
			BCT->(DbSeek(xFilial("BCT")+PLSINTPAD()+cMotBlo))
			cDesBlo := BCT->BCT_DESCRI
			&(SubStr(cVar,1,6)+"_DESBPG")  := cDesBlo
		Endif
	Else
		cDesBlo := Space(Len(cDesBlo))
		cMotBlo := Space(Len(cMotBlo))

		&(SubSTr(cVar,1,6)+"_DESBPG") := cDesBlo
		&(SubSTr(cVar,1,6)+"_MOTBPG") := cMotBlo
	Endif

	If Type("oBrwBD6") == "O"
		For nFor := 1 To Len(oBrwBD6:aCols)
			oBrwBD6:FieldPut("BD6_BLOPAG",cConteudo,nFor)
			oBrwBD6:FieldPut("BD6_DESBPG",cDesBlo,nFor)
			oBrwBD6:FieldPut("BD6_MOTBPG",cMotBlo,nFor)
		Next
		oBrwBD6:Refresh()
	EndIf

	If Type("oBrwBD7") == "O"
		For nFor := 1 To Len(oBrwBD7:aCols)
			oBrwBD7:FieldPut("BD7_BLOPAG",cConteudo,nFor)
			oBrwBD7:FieldPut("BD7_DESBLO",cDesBlo,nFor)
			oBrwBD7:FieldPut("BD7_MOTBLO",cMotBlo,nFor)
		Next
		oBrwBD7:Refresh()
	EndIf

Return .t.

/*/{Protheus.doc} PLSA720BPG
@type function
@author TOTVS
@since 12.03.04
@version 1.0
/*/
Function PLSA720BPG()
	LOCAL lRet := .T.
	Local nfor

	If Type("oBrwBD7") == "O"
		For nFor := 1 To Len(oBrwBD7:aCols)
			If M->BD6_SEQUEN == oBrwBD7:FieldGet("BD7_SEQUEN",nFor)

				oBrwBD7:FieldPut("BD7_BLOPAG",M->BD6_BLOPAG,nFor)

				If M->BD6_BLOPAG == "0"
					oBrwBD7:FieldPut("BD7_DESBLO",Space(Len(M->BD6_DESBPG)),nFor)
				Else
					oBrwBD7:FieldPut("BD7_DESBLO",M->BD6_DESBPG,nFor)
				Endif

				If oBrwBD7:FieldPos("BD7_MOTBLO") > 0
					If M->BD6_BLOPAG == "0"
						oBrwBD7:FieldPut("BD7_MOTBLO",Space(Len(M->BD6_MOTBPG)),nFor)
					Else
						oBrwBD7:FieldPut("BD7_MOTBLO",M->BD6_MOTBPG,nFor)
					Endif
				Endif

			Endif
		Next
	Endif

Return(lRet)

/*/{Protheus.doc} PLSA720NF
@type function
@author TOTVS
@since 12.03.04
@version 1.0
/*/
Function PLSA720NF()
	LOCAL lRet := .F.
	Local nfor

	SD1->(DbSetOrder(1))
	lRet := Vazio() .Or. SD1->(MsSeek(xFilial("SD1")+AllTrim(M->BD6_NF)))

	If lRet
		M->BD6_VLRAPR := SD1->D1_CUSTO
		If Type("oBrwBD7") == "O"
			For nFor := 1 To Len(oBrwBD7:aCols)
				oBrwBD7:FieldPut("BD7_BLOPAG","1",nFor)
			Next
		Endif
	Else
		Help("",1,"REGNOIS")
	Endif

Return(lRet)

/*/{Protheus.doc} PLSBD7RDA
@type function
@author TOTVS
@since 12.03.04
@version 1.0
/*/
Function PLSBD7RDA()
	LOCAL cCodRdaOri := BCI->BCI_CODRDA
	LOCAL cCodEspExe := BAX->BAX_CODESP
	LOCAL aRetEspec
	LOCAL cCodRdaGuia := &(readvar())

	If Type('M->BD7_CODESP') == "C"
		aRetEspec := PLSGTESPP(cCodRdaGUia)
		M->BD7_CODESP := aRetEspec[1]
		M->BD7_DESESP := aRetEspec[2]
		lRefresh := .T.
	Endif

Return(.T.)

/*/{Protheus.doc} PLSVLLCBD5
Validacao do local de atendimento
@type function
@author tuliocesar
@since 13.05.05
@version 1.0
/*/
Function PLSVLLCBD5(cAlias)
	LOCAL aRetFun
	LOCAL lRet := .T.

	DEFAULT cAlias := "BD5"

	If ! Empty( &('M->'+cAlias+'_LOCATE') )

		aRetFun := PLSVDLOCRD(&('M->'+cAlias+'_CODRDA'),&('M->'+cAlias+'_OPERDA'),&('M->'+cAlias+'_DATPRO'),Subs(&('M->'+cAlias+'_LOCATE'),1,3),"","")

		If ! aRetFun[1]
			lRet := .F.
			If Len(aRetFun) >= 2
				PLSMOVCRI("3",{},aRetFun[2])
			Endif
		Endif
	Endif

Return(lRet)

/*/{Protheus.doc} PLSVLESBD5
Validacao da especialidade
@type function
@author tuliocesar
@since 13.05.05
@version 1.0
/*/
//TODO
Function PLSVLESBD5()
	LOCAL aRetFun
	LOCAL lRet := .T.
	LOCAL nX
	Local nCodRDABD7 := ""

	If ! Empty(M->BD5_CODESP)

		aRetFun := PLSVDESPRD(M->BD5_CODRDA,M->BD5_OPERDA,Subs(M->BD5_LOCATE,1,3),M->BD5_CODESP,M->BD5_DATPRO,"","")

		If ! aRetFun[1]
			lRet := .F.
			Help("",1,"PLSA090ESP")
		Endif
	Endif

//-------------------------------------------------
// Atualizando os campos de especialidade dos Eventos.
//-------------------------------------------------
	If Type("oBrwBD6") <> "U" .And. Type("oBrwBD7") <> "U" .And. lRet

		nCodBD6 := Ascan(oBrwBD6:aHeader,{|X| AllTrim(X[2]) == "BD6_CODESP"})
		nCodBD7	:= Ascan(oBrwBD7:aHeader,{|X| AllTrim(X[2]) == "BD7_CODESP"})
		nEspBD7	:= Ascan(oBrwBD7:aHeader,{|X| AllTrim(X[2]) == "BD7_DESESP"})
		nCodRDABD7	:= Ascan(oBrwBD7:aHeader, {|X| Alltrim(X[2]) == "BD7_CODRDA"})

		If Len(oBrwBD6:aCols) > 0 .And. nCodBD6 > 0
			For nX:= 1 to Len(oBrwBD6:aCols)
				oBrwBD6:aCols[nX,nCodBD6] := Iif( !(Empty(M->BD5_CODESP)) ,M->BD5_CODESP,Space(TamSX3("BD6_CODESP")[1]))
			Next
			oBrwBD6:ForceRefresh()
			oBrwBD6:lAltered := .T.
		Endif

		If Len(oBrwBD7:aCols) > 0 .And. (nCodBD7 > 0 .And. nEspBD7 > 0)
			For nX:= 1 to Len(oBrwBD7:aCols)
				If AllTrim(oBrwBD7:aCols[nX,nCodRDABD7]) == Alltrim(M->BD5_CODRDA)
					oBrwBD7:aCols[nX,nCodBD7] := Iif(!(Empty(M->BD5_CODESP)),M->BD5_CODESP,Space(TamSX3("BD7_CODESP")[1]))
					oBrwBD7:aCols[nX,nEspBD7] := Iif(!(Empty(M->BD5_CODESP)),Posicione("BAQ",1,xFilial("BAQ")+BAX->BAX_CODINT+M->BD5_CODESP,"BAQ_DESCRI"),Space(TamSX3("BD7_DESESP")[1]))
				Endif
			Next
			oBrwBD7:ForceRefresh()
			oBrwBD7:lAltered := .T.
		Endif

	ElseIF BD5->BD5_TIPGUI == "01" .AND. !INCLUI //Na guia de consulta ele não tem (ou pode não ter) o objeto, então fazemos na mão. Solução passível de falha em caso de Alterar e cancelar, ajustar futuramente
		IF M->BD5_CODESP <> BD5->BD5_CODESP
			BD6->(RecLock("BD6", .F.))
				BD6->BD6_CODESP := M->BD5_CODESP
				BD6->BD6_DATPRO := M->BD5_DATPRO
			BD6->(MsUnLock())
		EndIf
	Endif

Return(lRet)

/*/{Protheus.doc} PLSA720VND
Tratamento de conversão de unidades
@type function
@author TOTVS
@since 12.03.04
@version 1.0
/*/
Function PLSA720VND(cCodUnd)
	LOCAL aConversao := {}
	LOCAL nPos

//-------------------------------------------------
//Tratamento de conversão
//-------------------------------------------------
	aConversao := { {"AUX","AUR"} , {"COP","COR"} , {"HM ","HMR"} , {"PA ","PAR"} , {"HM ","REA"}, {"HM ","PPM"}, {"FIL","FIL"},{"PA ","PAP"},{"PPM","REA"},{"DOP","DOP"},{"UCO","UCO"}  }

	nPos := Ascan(aConversao,{|x| AllTrim(x[2]) == AllTrim(cCodUnd) })

	If nPos > 0
		cCodUnd := aConversao[nPos,1]
	Else
		nPos := Ascan(aConversao,{|x| AllTrim(x[1]) == AllTrim(cCodUnd) })

		If nPos > 0
			cCodUnd := aConversao[nPos,2]
		Else
			ConOut(STR0090+cCodUnd+STR0091)        //"Nao foi possivel converter a unidade "###" favor entrar em contato com o Desenvolvimento."
		Endif
	Endif

Return(cCodUnd)

/*/{Protheus.doc} PLSA720BOT
Exibe botoes para o tipo de guia consulta. Executado via BCL_FUNBOT no layout configurador PLS contas medicas
@type function
@author tuliocesar
@since 25.08.05
@version 1.0
/*/
Function PLSA720Bot(aBot)
	LOCAL aButtons := {}
	LOCAL nOpc

	DEFAULT aBot := {}

	If Len(aBot) >= 1
		nOpc := aBot[1]
	Endif

	If Type('inclui') == "L" .And. ! Inclui
		aadd(aButtons,{"RELATORIO",{ || PLS720VITE("BD6",nOpc)  },STR0092}) //"Visualiza dados do evento"
		aadd(aButtons,{"RELATORIO",{ || PLS720VITE("BD7",nOpc)  },STR0093}) //"Visualiza dados da participacao do servico"
	Endif

Return(aButtons)

/*/{Protheus.doc} PLS720VITE
Visualiza dados do BD6/BD7 de uma guia de consulta
@type function
@author tuliocesar
@since 25.08.05
@version 1.0
/*/
Function PLS720VITE(cAlias,nOpc)

	LOCAL aCfgLay    := {}
	LOCAL cChave     := xFilial(cAlias)+BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO+BD5_ORIMOV)
	LOCAL oDlg
	LOCAL bOk        := { || oDlg:End() }
	LOCAL aCampos    := {}
	LOCAL aHeader    := {}
	LOCAL aCols      := {}
	LOCAL aVetTrab   := {}
	LOCAL oBrwBrowse
	Local nFor
	Local nAux
	LOCAL aButton	:= {}

	DEFAULT nOpc := K_Alterar

	(cAlias)->(DbSetOrder(1))
	If (cAlias)->(DbSeek(cChave))
		aCfgLay := PLSA500FIL(PLSINTPAD(),"02","1")
		For nFor := 1 To Len(aCfgLay)
			If aCfgLay[nFor,1] == cAlias
				aCampos := aCfgLay[nFor,4]
			Endif
		Next
		SX3->(DbSetOrder(2))
		For nAux := 1 To Len(aCampos)
			SX3->(MsSeek(aCampos[nAux]))
			If PLSCHKNIV(.T.)
				aadd(aHeader,{X3TITULO(),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,;
					SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,;
					SX3->X3_ARQUIVO,SX3->X3_CONTEXT})
			Endif
		Next
		Store COLS cAlias TO aCols FROM aHeader VETTRAB aVetTrab ;
			While cChave == xFilial(cAlias)+&(cAlias+"->"+cAlias+"_CODOPE")+&(cAlias+"->"+cAlias+"_CODLDP")+&(cAlias+"->"+cAlias+"_CODPEG")+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV")
		DEFINE MSDIALOG oDlg TITLE PLSRetTit(cAlias) FROM 008.0,010.3 TO 034.4,100.3
		oBrwBrowse := TPLSBrw():New(030,005,350,195,nil,oDlg,nil,,nil,nil,nil,.T.,nil,.T.,nil,aHeader,aCols,;
			.F.,cAlias,nOpc,PLSRetTit(cAlias),nil,nil,nil,aVetTrab,nil,nil,,,,,,,,,,.T.)
		ACTIVATE MSDIALOG oDlg ON INIT EnChoiceBar(oDlg,bOK,bOK,.F.)
		If nOpc == K_Alterar
   //Gravar B3N quando somente quando for BD6.
   //Momento de gravação do histórico deve ser antes da gravação da alteração para manter o primeiro registro.
			If cAlias == "BD6"
				If BD6->(DbSeek(cChave)) .and. BD6->BD6_QUACOB  <> oBrwBrowse:aCols[1][93]
					oBrwBrowse:aCols[1][93]:=BD6->BD6_QUACOB //Busca o que está na Base Campo não editavel
				Endif
   		//Fazer seek BD6 novamente, pois as rotinas chamadas anteriormente no escopo dessa função desposicionam essa tabela.
				If BD6->(DbSeek(cChave)) .and. (BD6->BD6_CODPRO <> oBrwBrowse:aCols[1][4]) //Só grava se o campo procedimento for alterado.
					IF (!PLSALIASEX("B3N"))
						msgalert(STR0137) //"Não existe a tabela B3N - Histórico Contábil das Guias. Não será possível armazenar o histórico desta alteração."
					ELSE

					//Executa função que irá verificar se houve alteração em algum dos procedimentos da guia.
						PLSGRVB3N({"A",BD6->BD6_CODOPE,BD6->BD6_CODLDP,BD6->BD6_CODPEG,BD6->BD6_NUMERO,BD6->BD6_ORIMOV,BD6->BD6_SEQUEN})
					ENDIF

					M->BD5_CODPRO := oBrwBrowse:aCols[1][4] //Alimenta o campo virtual BD5_CODPRO com o novo código de procedimento
				EndIf
			EndIf
			oBrwBrowse:Grava()
		Endif
	Else
		MsgStop(STR0094)    //"Nao foi encontrado o evento desta guia"
	Endif

Return

/*/{Protheus.doc} Analisablo
Analisa bloqueio
@type function
@author tuliocesar
@since 25.08.05
@version 1.0
/*/
Static Function AnalisaBlo(cTipo)
//cTipo "1" desbloquear bloquear apos fazer os calculos para enviar para conferencia
//cTipo "0" voltar  a bloquear ao retornar a fase...

	If BD6->(FieldPos("BD6_ENVCON")) > 0
		If BD6->BD6_ENVCON == "1"  .and. !BD6->BD6_MOTBPG$"066/067/068"
			BD6->(RecLock("BD6",.F.))
			If cTipo == "1"
				BD6->BD6_BLOPAG := "0"
			Else
				BD6->BD6_BLOPAG := "1"
			Endif
			BD6->(MsUnLock())
		Endif

		BD7->(DbSetOrder(1))
		If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
					xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

				If BD6->BD6_ENVCON == "1" .and. !BD6->BD6_MOTBPG$"066/067/068"
					BD7->(RecLock("BD7",.F.))
					If cTipo == "1"
						BD7->BD7_BLOPAG := "0"
					Else
						BD7->BD7_BLOPAG := "1"
					Endif
					BD7->(MsUnLock())
				Endif
				BD7->(DbSkip())
			Enddo
		Endif
	Endif

Return

/*/{Protheus.doc} LimSEQPFGU
Limpa SEQPF das guias
@type function
@author tuliocesar
@since 25.08.05
@version 1.0
/*/
Static Function LimSEQPFGU(cAlias)

	DbSelectArea(cAlias)
	RecLock(cAlias,.F.)
	&(cAlias+"->"+cAlias+"_SEQPF") := ""
	MsUnLock()

	BD6->(DbSetOrder(1))
	If BD6->(MsSeek(xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))))
		While ! BD6->(Eof()) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV) == ;
				xFilial("BD6")+BCI->(BCI_CODOPE+BCI_CODLDP+BCI->BCI_CODPEG+&(cAlias+"->"+cAlias+"_NUMERO")+&(cAlias+"->"+cAlias+"_ORIMOV"))

			BD6->(RecLock("BD6",.F.))
			BD6->BD6_SEQPF := ""
			BD6->(MsUnLock())

			BD6->(DbSkip())
		Enddo
	Endif

Return

/*/{Protheus.doc} PLS720GGL
@type function
@author tuliocesar
@since 13.10.05
@version 1.0
/*/
Function PLS720GGL(cTipo)
	LOCAL nRet       := 0
	LOCAL nOrdBDX    := BDX->(IndexOrd())
	LOCAL nOrdBD7    := BD7->(IndexOrd())
	LOCAL lGloValor  := .F.
	LOCAL nPerGloVlr := 0
	LOCAL nVlrGloVlr := 0
	LOCAL nVlrPagTot := 0

	If Type('cChaveACT') <> "C" //plsa500 nao atualizado, sair por seguranca... retirar apos um periodo
		If cTipo == "1"
			nRet := 100
		Else
			nRet := M->BDX_VLRMAN
		Endif
		Return(nRet)
	Endif

	BDX->(DbSetOrder(1))
	If BDX->(DbSeek(xFilial("BDX")+cChaveACT+M->BDX_CODPAD+M->BDX_CODPRO+M->BDX_SEQUEN))
		While ! BDX->(Eof()) .And. BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_CODPAD+BDX_CODPRO+BDX_SEQUEN) == ;
				xFilial("BDX")+cChaveACT+M->BDX_CODPAD+M->BDX_CODPRO+M->BDX_SEQUEN

			If BDX->BDX_CODGLO == __aCdCri049[1]
				lGloValor := .T.
				Exit
			Endif

			BDX->(DbSkip())
		Enddo
	Endif

	If lGloValor
		BD7->(DbSetOrder(1))
		If BD7->(DbSeek(xFilial("BD7")+cChaveACT+M->BDX_SEQUEN))
			While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
					xFilial("BD7")+cChaveACT+M->BDX_SEQUEN

				If BD7->BD7_BLOPAG <> "1"
					nVlrPagTot += BD7->BD7_VLRPAG
					nVlrGloVlr += BD7->BD7_VLRGLO
				Endif

				BD7->(DbSkip())
			Enddo
		Endif

		nPerGloVlr := (nVlrGloVlr*100)/nVlrPagTot
	Endif

	If cTipo == "1"
		If ! lGloValor
			nRet := 100
		Else
			nRet := nPerGloVlr
		Endif
	Else
		If ! lGloValor
			nRet := M->BDX_VLRMAN
		Else
			nRet := nVlrGloVlr
		Endif
	Endif

	BDX->(DbSetOrder(nOrdBDX))
	BDX->(DbGoTo(nOrdBDX))

	BD7->(DbSetOrder(nOrdBD7))
	BD7->(DbGoTo(nOrdBD7))

Return(nRet)

/*/{Protheus.doc} PLS720ZCB
Limpa a composicao de cobranca de uma guia
@type function
@author tuliocesar
@since 13.10.05
@version 1.0
/*/
Function PLS720ZCB(cTipo,cChaveGui,cAlias,lPosBD6,lPosRec)
	LOCAL lDoppler		:= .F.
	LOCAL cTipoGuia		:= &(cAlias+"->"+cAlias+"_TIPGUI")
	LOCAL nRegBD6		:= 0
	LOCAL nOldOrdBD6	:= BD6->(IndexOrd())
	LOCAL nOldRecBD6	:= BD6->(Recno())
	LOCAL lBD6_VLTXPG	:= BD6->(FieldPos("BD6_VLTXPG")) > 0
	LOCAL lBD6_CNTCOP	:= BD6->(FieldPos("BD6_CNTCOP")) > 0
	LOCAL lBD6_CDTBRC	:= BD6->(FieldPos("BD6_CDTBRC")) > 0
	LOCAL lBD6_PAGRDA	:= BD6->(FieldPos("BD6_PAGRDA")) > 0
	LOCAL lBD6_VRPRDA	:= BD6->(FieldPos("BD6_VRPRDA")) > 0
	LOCAL lBD6_CONSFR	:= BD6->(FieldPos("BD6_CONSFR")) > 0
	LOCAL lBD6_F_VLPF	:= BD6->(FieldPos("BD6_F_VLPF")) > 0
	LOCAL lBD7_VLTXPG	:= BD7->(FieldPos("BD7_VLTXPG")) > 0
	LOCAL lBD7_VTXPCT	:= BD7->(FieldPos("BD7_VTXPCT")) > 0
	LOCAL lBD7_PRTXPG	:= BD7->(FieldPos("BD7_PRTXPG")) > 0
	LOCAL lBD7_PRCHES	:= BD7->(FieldPos("BD7_PRCHES")) > 0
	LOCAL lBD7_VLRTAD	:= BD7->(FieldPos("BD7_VLRTAD")) > 0
	LOCAL lBD7_CODUNC	:= BD7->(FieldPos("BD7_CODUNC")) > 0
	LOCAL lBD7_RFTDEC	:= BD7->(FieldPos("BD7_RFTDEC")) > 0
	LOCAL lBD7_VLRBPF	:= BD7->(FieldPos("BD7_VLRBPF")) > 0
	Local cSequen	:=If(Len(Alltrim(cChaveGui))=25,"",BD6->BD6_SEQUEN)      // tratamento para que a analise de glosa seja mais rapida para os itens de mais 1500 procedimentos numa guia

	DEFAULT lPosBD6	:= .F.
	DEFAULT lPosRec	:= .F.

	If lPosBD6
		nRegBD6 := BD6->( Recno() )
	Endif

	If BCL->BCL_TIPGUI <> cTipoGuia
		BCL->( DbSetOrder(1) )
		BCL->( MsSeek(xFilial("BCL")+PLSINTPAD()+cTipoGuia) )
		If ! BCL->( Found() )
			Conout("SIGAPLS - "+STR0095+" ["+cChaveGui+"]") //"TipoGuia invalido Chave"
		Endif
	EndIf

	BD6->( DbSetOrder(1) )
	If BD6->( MsSeek(xFilial("BD6")+cChaveGui) )

		While ! BD6->( Eof() ) .And. BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+Iif(!Empty(cSequen),BD6_SEQUEN,'')) == xFilial("BD6")+cChaveGui

			lDoppler := ProcDop(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB)
			If lDoppler .And. cTipo <> "3"
				BD6->(DbSkip())
				Loop
			Endif

			If lPosBD6 .And. nRegBD6 <> BD6->(Recno())
				BD6->(DbSkip())
				Loop
			Endif

			BD6->(RecLock("BD6",.F.))
			If cTipo $ "2,3" //Pagamento ou ambos...
				BD6->BD6_VLRPAG := 0
				BD6->BD6_VLRMAN := 0
				BD6->BD6_VLRGLO := 0
				BD6->BD6_VLRBPR := 0
				BD6->BD6_CODTAB := ""
				BD6->BD6_PERHES := 0
				If lBD6_VLTXPG
					BD6->BD6_VLTXPG := 0
				Endif
			Endif
			If cTipo $ "1,3" //Cobranca ou ambos...
				BD6->BD6_VLRTAD := 0
				BD6->BD6_VLRPF  := 0
				BD6->BD6_VLRBPF := 0
				BD6->BD6_PERTAD := 0
				BD6->BD6_VLRTPF  := 0
				BD6->BD6_ALIAPF := ""
				BD6->BD6_PERCOP := 0
				If lBD6_CNTCOP
					BD6->BD6_CNTCOP := ""
				Endif
				BD6->BD6_TPPF   := ""
				If lBD6_CDTBRC
					BD6->BD6_CDTBRC := ""
				Endif
				BD6->BD6_ALIATB := ""
				If lBD6_PAGRDA .And. lBD6_VRPRDA
					BD6->BD6_PAGRDA := ""
					BD6->BD6_VRPRDA := 0
				Endif
				If lBD6_CONSFR
					If lBD6_F_VLPF
						BD6->BD6_F_VLPF := 0
					Endif
					BD6->BD6_CONSFR := "0"
					BD6->BD6_F_VLOR := 0
					BD6->BD6_F_VFRA := 0
					BD6->BD6_F_PPER := 0
					BD6->BD6_F_TXOR := 0
					BD6->BD6_F_TOOR := 0
					BD6->BD6_F_POTX := 0
				Endif
			Endif
			BD6->(MsUnLock())

			BD7->(DbSetOrder(1))
			If BD7->(MsSeek(xFilial("BD7")+cChaveGui+BD6->BD6_SEQUEN))

				While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == xFilial("BD7")+cChaveGui+BD6->BD6_SEQUEN

					If ! lDoppler

						BD7->(RecLock("BD7",.F.))
						If cTipo $ "2,3" //Pagamento ou ambos...
							BD7->BD7_VLRPAG := 0
							BD7->BD7_VLRMAN := 0
							BD7->BD7_VLRBPR := 0
							BD7->BD7_VLRGLO := 0
							BD7->BD7_COEFUT := 0
							BD7->BD7_PERCEN := 0
							BD7->BD7_PERHES := 0
							BD7->BD7_ALIAUS := ""
							BD7->BD7_DESERR := ""
							If lBD7_VLTXPG
								BD7->BD7_VLTXPG := 0
							Endif
							If lBD7_VTXPCT
								BD7->BD7_VTXPCT := 0
							Endif
							If lBD7_PRTXPG
								BD7->BD7_PRTXPG := 0
							Endif
						Endif

						If cTipo $ "1,3" //Cobranca ou ambos...
							BD7->BD7_VLRTPF := 0
							BD7->BD7_COEFPF := 0
							BD7->BD7_TPCOPF := ""
							BD7->BD7_PERPF  := 0
							If lBD7_PRCHES
								BD7->BD7_PRCHES := 0
							EndIf
							BD7->BD7_ALIPF  := ""
							BD7->BD7_FTMTPF := 0
							BD7->BD7_DESCRI := ""
							If lBD7_VLRTAD
								BD7->BD7_VLRTAD := 0
							Endif
							If lBD7_CODUNC
								BD7->BD7_CODUNC := ""
							Endif
							If lBD7_RFTDEC
								BD7->BD7_RFTDEC := 0
							Endif
							If lBD7_VLRBPF
								BD7->BD7_VLRBPF := 0
							Endif
						Endif

						BD7->(MsUnLock())

					Else
						BD7->(RecLock("BD7",.F.))
						BD7->(DbDelete())
						BD7->(MsUnLock())
					Endif

					BD7->(DbSkip())

				Enddo//BD7

			Endif

			If lDoppler

				PLS720IBD7(&(cAlias+"->"+cAlias+"_PACOTE"),BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
					BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",BD6->BD6_SEQUEN,;
					BD6->BD6_ORIMOV,BCL->BCL_TIPGUI,BD6->BD6_DATPRO)

			Endif

			BD6->(DbSkip())

		Enddo

	Endif

	If lPosRec
		BD6->(DbGoTo(nOldRecBD6))
		BD6->(DbSetOrder(nOldOrdBD6))
	Endif

Return

/*/{Protheus.doc} BuscaPerc
Busca o total de um subitem em uma guia
@type function
@author Daher
@since 13.10.05
@version 1.0
/*/
Static Function BuscaPerc(cCodUnd,aDadosCob,nAux,lVar)
	LOCAL nVlrTotal := 0
	LOCAL nValorUnd := 0
	LOCAL nFor
	LOCAL nInd
	LOCAL nRetPer := 100
	LOCAL nRecBD7 := BD7->(Recno())
	LOCAL nOrdBD7 := BD7->(IndexOrd())
	LOCAL lFoundBD7 := .F.
	LOCAL aRetUnd	:= {}
	LOCAL cKeyAux   := ""
	LOCAL nForUnd	:= 1

	DEFAULT lVar    := .F.

	For nFor := 1 To Len(aDadosCob)
		For nInd := 1 To Len(aDadosCob[nFor,5])

			BD7->(DbSetOrder(1))
			cKeyAux := IF(alltrim(aDadosCob[nFor,1])$GetNewPar("MV_PLSCAUX","AUX"),StrZero(aDadosCob[nFor,5,nInd,3],2),"")

			cCodUnd   := padr(aDadosCob[nFor,1],3)
			lFoundBD7 := BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+;
				BD6_SEQUEN+cCodUnd+cKeyAux)))
			If ! lFoundBD7
				aRetUnd := PLSA720UND(cCodUnd)
				For nForUnd := 1 To Len(aRetUnd)
					cCodUnd   := padr(aRetUnd[nForUnd],3)
					lFoundBD7 := BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+;
						BD6_SEQUEN+cCodUnd+cKeyAux)))
					If lFoundBD7
						Exit
					Endif
				Next
			Endif
			If lFoundBD7 .or. lVar
				nVlrTotal += aDadosCob[nFor,5,nInd,1]
			Endif
			If nFor == nAux
				nValorUnd := aDadosCob[nFor,5,nInd,1]
			Endif
		Next
	Next

	If nVlrTotal > 0 .And. nValorUnd > 0
		nRetPer := (nValorUnd*100)/nVlrTotal
	Endif

	BD7->(DbGoTo(nRecBD7))
	BD7->(DbSetOrder(nOrdBD7))

Return(nRetPer)

/*/{Protheus.doc} ProcDop
Indica se o procedimento eh do tipo doppler
@type function
@author TOTVS
@since 13.10.05
@version 1.0
/*/
Static Function ProcDop(cCodPad,cCodPro,cCodTab)
	LOCAL lRet    := .F.
	LOCAL nOrdBD4 := BD4->(IndexOrd())
	LOCAL nRecBD4 := BD4->(Recno())

	If !Empty(cCodTab)
		BD4->(DbSetOrder(1))
		lRet :=  BD4->(DbSeek(xFilial("BD4")+PLSINTPAD()+cCodTab+cCodPad+cCodPro+"DOP"))
	Endif

	If !lRet .and. !Empty(BD6->BD6_PROREL)
		aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,;
			BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,BD6->BD6_SUBESP,BD6->(BD6_CODLOC+BD6_LOCAL),;
			BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"1","1",nil,nil,nil,nil,(BD6->BD6_TIPGUI==G_REEMBOLSO),nil,nil,nil,nil,nil,nil, nil,BD6->BD6_CODEMP,BD6->BD6_ANOPAG,BD6->BD6_MESPAG)
		If aCodTab[1]
			lRet :=  BD4->(DbSeek(xFilial("BD4")+PLSINTPAD()+aCodTab[3]+cCodPad+cCodPro+"DOP"))
		Endif

	Endif

	BD4->(DbGoTo(nRecBD4))
	BD4->(DbSetOrder(nOrdBD4))

Return(lRet)



/*/{Protheus.doc} PLSA720UND
Indica as unidades equivalentes em tabelas diferentes
@type function
@author Daher
@since 03.07.05
@version 1.0
/*/
Function PLSA720UND(cCodUnd)
	LOCAL aConversao := {}
	LOCAL aRet := {}
	LOCAL nFor

	aConversao := { ;
		{"AUX","AUR"}, {"COP","COR"}, {"COP","UCO"}, {"HM ","HMR"}, {"PA ","PAR"}, {"HM ","REA"}, ;
		{"HM ","PPM"}, {"FIL","FIL"}, {"PA ","PAP"}, {"PPM","REA"}, {"PPM","HMR"} }
//----------------------------------------------
// PL720AUND permite o usuario manipular/adicionar novos De-Paras entre participacoes
//----------------------------------------------
	If ExistBlock("PL720AUND")
		aConversao := ExecBlock("PL720AUND",.F.,.F.,{aConversao})
	EndIf

	For nFor := 1 To Len(aConversao)
		If Alltrim(aConversao[nFor,1]) == AllTrim(cCodUnd)
			aadd(aRet,aConversao[nFor,2])
		Endif

		If Alltrim(aConversao[nFor,2]) == AllTrim(cCodUnd)
			aadd(aRet,aConversao[nFor,1])
		Endif
	Next

Return(aRet)

/*/{Protheus.doc} PLCrProGen
Dada uma guia crio o proc generico nela. E necessario que o PLDADUSR foi carregado
@type function
@author Daher
@since 03.07.05
@version 1.0
/*/
Function PLCrProGen(aChaUlGu,cCodPro,cAuxDat,cSequen,nVia,nRgGrImp,cLote,cNota,lConverProc,cUniOri)
	LOCAL cAlias    := ""
	LOCAL cChave    := ""
	LOCAL nForCpo   := 1
	LOCAL cMacro    := ""
	LOCAL cCampoOri := ""
	LOCAL aCposPad  := {}
	LOCAL dDataPro  := stod("")
	LOCAL cGrpEmpInt:= GetNewPar("MV_PLSGEIN","0050")
	LOCAL aCodTab   := {}
	LOCAL lAjusBR8  := .F.
	LOCAL aCpoNiv   := {}
	LOCAL nFor		:= 1
	LOCAL aDadUsr   := PLSGETUSR()
	LOCAL cCodPla   := If(Len(aDadUsr)>=11,aDadUsr[11],BA3->BA3_CODPLA)

	DEFAULT cCodPro := ""
	DEFAULT cAuxDat := ""
	DEFAULT cSequen := ""
	DEFAULT nVia    := 1
	DEFAULT nRgGrImp:= 1
	DEFAULT cLote   := ""
	DEFAULT cNota   := ""
	DEFAULT lConverProc := .F.
	DEFAULT cUniOri := PlsIntPad()

	if !Empty(cAuxDat)
		dDataPro := ctod(subs(cAuxDat,9,2)+"/"+subs(cAuxDat,6,2)+"/"+subs(cAuxDat,1,4))
	Endif
	If Len(aChaUlGu) >= 2

		lAjusBR8 := PLBusProTab(cCodPro,.T.,cAuxDat,dDataPro,lConverProc,cUniOri)

		cAlias   := aChaUlGu[1]
		cChave   := aChaUlGu[2]
		aCposPad := Eval( { || DbSelectArea(cAlias), DbStruct() })
		DbSetOrder(1)
		DbSeek(xFilial(cAlias)+cChave)

		aCpoNiv := PLSUpCpoNv(BR8->BR8_CODPAD,BR8->BR8_CODPSA,"BD6")

		For nFor := 1 To Len(aCpoNiv)
			&(aCpoNiv[nFor,1]) := (aCpoNiv[nFor,2])
		Next

		BD6->(RecLock("BD6",.T.))

		For nForCpo := 1 To Len(aCposPad)
			cMacro := ("BD6->BD6_"+Subs(aCposPad[nForCpo,1],5,10))
			If Type(cMacro) <> "U"
				cCampoOri := cAlias+"->"+cAlias+"_"+Subs(aCposPad[nForCpo,1],5,10)
				&(cMacro) := &(cCampoOri)
			Endif
		Next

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
		BD6->BD6_TIPUSR := If(BG9->BG9_TIPO=="1",BA3->BA3_TIPOUS,IF(BQC->BQC_ENTFIL=="1","3",BA3->BA3_TIPOUS))
		BD6->BD6_INTERC := If(BA3->BA3_CODEMP==cGrpEmpInt,"1","0")
		BD6->BD6_TIPINT := If(BA3->BA3_CODEMP==cGrpEmpInt,BT5->BT5_TIPOIN,"0")
		BD6->BD6_OPEORI := BA1->BA1_OPEORI
		BD6->BD6_CHVNIV := ""
		BD6->BD6_NIVAUT := ""
		BD6->BD6_SEQIMP := cSequen
		BD6->BD6_SEQUEN := "001" //sempre soh tem 1 proc
		BD6->BD6_BLOPAG := "1"   //nunca pago o proc generico

		aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,;
			BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,BD6->BD6_SUBESP,BD6->(BD6_CODLOC+BD6_LOCAL),;
			BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"1","1",nil,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(BD6->BD6_TIPGUI==G_REEMBOLSO),nil,nil,nil,nil,nil,nil, nil,BD6->BD6_CODEMP,BD6->BD6_ANOPAG,BD6->BD6_MESPAG)

		If aCodTab[1]
			BD6->BD6_CODTAB := aCodTab[3]
			BD6->BD6_ALIATB := aCodTab[4]
		Endif

		BD6->BD6_DATPRO := dDataPro
		BD6->BD6_VIA    := StrZero(Val(nVia),1)

		If BD6->BD6_VIA >= "1"
			BGR->(DbSetOrder(2))
			If BGR->(MsSeek(xFilial("BGR")+PLSINTPAD()+BD6->BD6_VIA))
				BD6->BD6_PROCCI := "1" //Somente pelo fato de vir como via de acesso
				BD6->BD6_PERVIA := BGR->BGR_PERC
			Else
				BGR->(DbSetOrder(1))
				If BGR->(MsSeek(xFilial("BGR")+PLSINTPAD()+BD6->BD6_VIA))
					BD6->BD6_PROCCI := "1" //Somente pelo fato de vir como via de acesso
					BD6->BD6_PERVIA := BGR->BGR_PERC
				Endif
			Endif
		Endif

		If lAjusBR8
			BD6->BD6_CODERR := cCodPro
		Endif

		IF     nRgGrImp == 1
			BD6->BD6_NUMIMP := Subs(cLote,4,5)+cNota
		ElseIf nRgGrImp == 2
			BD6->BD6_NUMIMP := cNota
		ElseIf nRgGrImp == 3
			BD6->BD6_NUMIMP := cUniOri+cNota
		Endif

		BD6->(MsUnLock())

		PLS720IBD7(&(cAlias+"->"+cAlias+"_PACOTE"),BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
			BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",BD6->BD6_SEQUEN,;
			&(cAlias+"->"+cAlias+"_ORIMOV"),BD6->BD6_TIPGUI,BD6->BD6_DATPRO,nil,nil,"1")

	Endif

return

/*/{Protheus.doc} PLBusProTab
@type function
@author daher
@since 01.06.05
@version 1.0
/*/
Function PLBusProTab(cCodSer,lChkGen,cAuxDat,dDatPro,lConverProc,cUniOri,cCodProGen,cCodPadCon,cCodPad)
	LOCAL lAjusBR8      := .F.
	LOCAL lFoundBR8     := .F.
	LOCAL lFindDePa     := .F.

	DEFAULT cAuxDat     := ""  //PLSA500GCF("R504","DT_SERVICO")
	DEFAULT dDatPro     := StoD(cAuxDat)
	DEFAULT lConverProc := .F.
	DEFAULT cCodPadCon  := ""
	DEFAULT cUniOri     := PlsIntPad()
	DEFAULT cCodSer     := ""
	DEFAULT cCodProGen  := cCodSer
	DEFAULT cCodPad	  := ""

	If ValType(cCodPadCon) <> "C"
		cCodPadCon := ""
	Endif

	If ValType(cCodSer) <> "C"
		cCodSer := ""
	Endif

//lConverProc  se converte ou nao...
	If lConverProc
		BW0->(DbSetOrder(1))
		If BW0->(DbSeek(xFilial("BW0")+cCodPadCon+cCodSer))
			cCodSer := Subs(Alltrim(BW0->BW0_CODPR2),1,8)
		Else
			SIX->(DbSetOrder(1))
			If SIX->(DbSeek("BW02"))
				BW0->(DbSetOrder(2))
				If BW0->(DbSeek(xFilial("BW0")+cCodPadCon+cCodSer))
					cCodSer := Subs(Alltrim(BW0->BW0_CODPR1),1,8)
				Endif
			Else
				Conout("SIGAPLS - "+STR0096) //"Favor entrar em contato com o suporte para criar indice 2 do arquivo BW0."
			Endif
		Endif
	Endif

//Ponto de Entrada para troca do Procedimento
	If ExistBlock("PLS500PSA")
		cCodSer := ExecBlock("PLS500PSA",.F.,.F.,{cCodSer,cUniOri,dDatPro,BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)})
	Endif

	If !Empty(cCodPad)
		BR8->(DbSetOrder(1))
		lFoundBR8 := BR8->(MsSeek(xFilial("BR8")+cCodPad+cCodSer))
	Endif

	If ! lFoundBR8
		BR8->(DbSetOrder(3))
		lFoundBR8 := BR8->(MsSeek(xFilial("BR8")+cCodSer))
	Endif

	If ! lFoundBR8
	//-------------------------------------------------
	// Implementada opcao de vigencias para o De/Para Intercambio
	//-------------------------------------------------
		If PlsAliasExi("B1M")
			PLDeParINT(cCodPad,cCodSer,dDatPro,@lFindDePa,"R")
			If lFindDePa
				BR8->(DbSetOrder(1))
				lFoundBR8 := BR8->(MsSeek(xFilial("BR8")+B1M->(B1M_CODPAD+B1M_CODPSA)))
			EndIf
		EndIf
		If !lFoundBR8
			BR8->(DbSetOrder(5))
			lFoundBR8 := BR8->(MsSeek(xFilial("BR8")+cCodSer))
		EndIf
	Endif

	If ! lFoundBR8
		BR8->(DbSetOrder(3))
		lFoundBR8 := BR8->(MsSeek(xFilial("BR8")+cCodSer))
	Endif

	If ExistBlock("PLS500PR")
		lFoundBR8 := ExecBlock("PLS500PR",.F.,.F.,{lFoundBR8,cCodSer})
	Endif

	If lChkGen .And. ! lFoundBR8
		BR8->(DbSetOrder(3))
		lFoundBR8 := BR8->(MsSeek(xFilial("BR8")+cCodProGen))
		lAjusBR8  := .T.
	Endif

Return(lAjusBR8)

/*/{Protheus.doc} PlPagNaRDA
@type function
@author Daher
@since 20.02.06
@version 1.0
/*/
Function PlPagNaRDA(lBD6_PAGRDA,lBD6_VRPRDA)
	LOCAL nVlrTot   := 0
	LOCAL nSomaPerc := 0
	LOCAL lPagAlgum := .F.
	LOCAL nRecBD7	:= 0

	Default lBD6_PAGRDA := BD6->(FieldPos("BD6_PAGRDA")) > 0
	Default lBD6_VRPRDA := BD6->(FieldPos("BD6_VRPRDA")) > 0

	If lBD6_PAGRDA .And. lBD6_VRPRDA .And. BD6->BD6_PAGRDA == "1"
		nVlrTot := 0
		BD7->(DbSetOrder(1))
		If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
					xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

				If BD7->BD7_VLRPAG > 0
					BD7->(RecLock("BD7",.F.))
					BD7->BD7_VLRPAG := BD7->BD7_VLRPAG - round(( (BD6->BD6_VRPRDA*BD7->BD7_PERCEN)/100 ),2)
					BD7->BD7_VLRGLO += round(( (BD6->BD6_VRPRDA*BD7->BD7_PERCEN)/100 ),2)
					BD7->(MsUnLock())
				Endif
				nVlrTot += BD7->BD7_VLRPAG
				BD7->(DbSkip())
			Enddo
		Endif

		BD7->(DbSetOrder(1))
		nSomaPerc := 0
		lPagAlgum := .F.
		If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
					xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)

				BD7->(RecLock("BD7",.F.))

				BD7->BD7_PERCEN := round((BD7->BD7_VLRPAG)*100/nVlrTot,2)
				nSomaPerc += BD7->BD7_PERCEN

				BD7->(MsUnLock())

				If ! lPagAlgum .And. BD7->BD7_BLOPAG <> "1"
					lPagAlgum := .T.
				Endif
				nRecBD7 := BD7->(RecNo())
				BD7->(DbSkip())
			Enddo
      //-------------------------------------------------
      // Minha margem de erro eh no maximo 1 porcento, mais que isso eh erro |
      // controlado															 |
      //-------------------------------------------------
			If nSomaPerc > 99 .and. nSomaPerc < 100
				BD7->(Dbgoto(nRecBD7))
				BD7->(Reclock("BD7",.F.))
				BD7->BD7_PERCEN += 100 - nSomaPerc
				nSomaPerc		+= 100 - nSomaPerc
				BD7->(MsUnlock())
			Elseif nSomaPerc > 100 .and. nSomaPerc < 101
				BD7->(Dbgoto(nRecBD7))
				BD7->(Reclock("BD7",.F.))
				BD7->BD7_PERCEN -= nSomaPerc - 100
				nSomaPerc		-= nSomaPerc - 100
				BD7->(MsUnlock())
			Endif

		Endif
	Endif

Return {nVlrTot,nSomaPerc,lPagAlgum}

/*/{Protheus.doc} P720NewBDX
Remonta a glosa a partir de um BDX (Glosas)
@type function
@author Daher
@since 09.08.06
@version 1.0
/*/
Function P720NewBDX(aCri,cAlias)
	LOCAL aItensGlo := {}
	LOCAL cChaveProc:= BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_CODPAD+BD6_CODPRO+BD6_SEQUEN)
	LOCAL lFlag 	:= .F.
	LOCAL nOrdBD6   :=  BD6->(IndexOrd())
	LOCAL nRecBD6   :=  BD6->(Recno())
	LOCAL bRest		:= { ||  BD6->(DbSetOrder(nOrdBD6)), BD6->(DbGoTo(nRecBD6)) }

	BCL->(DbSetOrder(1))
	BCL->(MsSeek(xfilial("BCL")+BD6->(BD6_CODOPE+BD6_TIPGUI) ))

	BDX->(DbSetOrder(1))
	If BDX->(MsSeek(xFilial("BDX")+cChaveProc))
		While !BDX->(Eof()) .and. BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_CODPAD+BDX_CODPRO+BDX_SEQUEN) == xFilial("BDX")+cChaveProc .and. !lFlag

			If aScan(aItensGlo,{|x| x[1] == BDX->BDX_SEQUEN .and. (x[2] <> BDX->BDX_VLRPAG .or. x[3] <> BDX->BDX_VLRGLO ) }) == 0

				aadd(aItensGlo,{BDX->BDX_SEQUEN,;													//01
								BDX->BDX_VLRPAG,;													//02
								BDX->BDX_VLRGLO,;													//03
								IIF(BDX->( FieldPos("BDX_GLTXPG") ) > 0,BDX->BDX_GLTXPG,"0"),;		//04
								IIF(BDX->( FieldPos("BDX_VLRGTX") ) > 0,BDX->BDX_VLRGTX,0  ),;		//05
								IIF(BDX->( FieldPos("BDX_VLRMAN") ) > 0,BDX->BDX_VLRMAN,0  ),;		//06
								BDX->BDX_ACAO,;														//07
								"1",;																//08
								BDX->BDX_CODTPA,; 													//09
								BDX->BDX_QTDGLO,; 	   												//10
								BDX->BDX_TIPREG,;													//11
								BDX->BDX_PERGLO})													//12

			Else
				aadd(aCri[2],{__aCdCri032[1],PLSBCTDESC(),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})
				aadd(aCri[2],{""   ,STR0097  ,"","","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Divergencia entre campos de valor de um mesmo BDX"
				aadd(aCri[2],{""   ,STR0098  ,"","","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO}) //"Exclua pelo menos um BDX divergente"
				aadd(aCri[2],{""   ,STR0099  ,"","","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})  //"Solicite uma atualizacao do PLSMCTMD,PLSA720 e PLSA500"
				lFlag := .T.
			Endif

			BDX->(DbSkip())
		Enddo
		If !lFlag
			PLSXMUDFAS(cAlias,"3","",BCL->BCL_TIPGUI,ctod(""),.F.,&(cAlias+"->"+cAlias+"_FASE"),nil,nil,.T.,aItensGlo,nil,nil,nil,nil,.T.,BD6->(Recno()))
		Endif
	Endif
	Eval(bRest)

return

/*/{Protheus.doc} PlMonQtPer
Monta a quantidade X percentual no BD6.
@type function
@author Daher
@since 29.04.06
@version 1.0
/*/
Function PlMonQtPer(cCodSeq,cCodPad,cCodPro,nQtdPro,lMemory,cChaveGui,dDatPro,lValid,lAtend,oBrwPro,nPosBD6,cCodRda,cCodLoc)
	LOCAL nQtdBD6 		:= 0
	LOCAL nQtdBE2 		:= 0
	LOCAL aNiveis 		:= PLSESPNIV(cCodPad)
	LOCAL nNiveis 		:= (aNiveis[1])
	LOCAL nForBD6       := 0
	LOCAL cCodAuBD6 	:= ""
	LOCAL cCodAuBE2 	:= ""
	LOCAL cChaveBD6 	:= ""
	LOCAL cChaveBE2 	:= ""
	LOCAL cCodAux   	:= ""
	LOCAL cChave    	:= ""
	LOCAL nProQtd 		:= 1
	LOCAL aBL0			:= {}
	LOCAL nFor          := 0
	LOCAL nI            := 0
	LOCAL nRecBD6 		:= BD6->(Recno())
	LOCAL nOrdBD6 		:= BD6->(IndexOrd())
	LOCAL nRecBR8 		:= BR8->(Recno())
	LOCAL nOrdBR8 		:= BR8->(IndexOrd())
	LOCAL aRet 	  		:= {}
	LOCAL nForBE2       := 0
	Local cIntPad      	:= PLSINTPAD()
	Local lRet         	:= .F.
	Local cPortePri    	:= "" //Porte Principal cCodPro
	Local cPorte       	:= "" //Porte do procedimento que está sendo comprarado
	Local lProcIgual   	:= .F.
	Local lSeqProcIgual	:= .F.
	Local cSeqPri      	:= ""
	Local nQtdPri      	:= 0
	Local cBusca       	:= ""
	Local cMacro       	:= ""
	Local cMacro1      	:= ""
	Local nForBD6Ate   	:= 0
	Local nForBE2Ate   	:= 0
	Local cAltPerc     	:= GetNewPar("MV_PLALPER","0")
	Local lBR8QtdPer    := BR8->(FieldPos("BR8_QTDPER")) > 0
	Local lBD6DatPro    := BD6->(FieldPos("BD6_DATPRO")) > 0
	local lReembolso		:= (BD6->BD6_TIPGUI==G_REEMBOLSO)
	Local aVetTab      	:= {}
	local cCodTab      	:= ""
	DEFAULT cChaveGui  	:= ""
	DEFAULT dDatPro    	:= stod("")
	DEFAULT lValid     	:= .F.
	DEFAULT lAtend     	:= .F.
	DEFAULT nPosBD6   	:= 0
	DEFAULT cCodRda     := ""
	DEFAULT cCodLoc     := ""

	If nOrdBR8 <> 1
		BR8->(DbSetOrder(1))
	Endif

	BR8->(MsSeek(xFilial("BR8")+cCodPad+cCodPro))  
	
    If lBR8QtdPer .And. BR8->BR8_QTDPER == "1"
	   aVetTab := PLSRETTAB(BR8->BR8_CODPAD,BR8->BR8_CODPSA,IIF(Empty(dDatPro),BD6->BD6_DATPRO,dDatPro),cIntPad,cCodRda,"","",cCodLoc,,,,,,,,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),,,lReembolso,nil,nil,nil,nil,nil,nil, nil,BD6->BD6_CODEMP,BD6->BD6_ANOPAG,BD6->BD6_MESPAG)

   	   lRet := aVetTab[1]
	   If lRet
		  cCodTab   := aVetTab[3]
	   Endif 
	Endif   
//pega o porte procedimento principal para comparar com todos os outros
//se retornar vazio o procedimento nao tem porte
	cPortePri:=PLRETPORTE(cCodPad,cCodPro,cIntPad,cCodTab,dDatPro)

	If !SIX->(MsSeek("BL03"))
		If  lBR8QtdPer .And. BR8->BR8_QTDPER == "1"
			BL0->(DbSetOrder(1))
			If BL0->(MsSeek(xFilial("BL0")+cCodPad+cCodPro))
				While ! BL0->(Eof()) .And. BL0->(BL0_FILIAL+BL0_CODPAD+BL0_CODPSA) == xFilial("BL0")+cCodPad+cCodPro

					If nQtdPro >= BL0->BL0_QTD
						cMacro := ("M->BD6_QTD"+AllTrim(Str(BL0->BL0_QTD)))
						&cMacro := BL0->BL0_QTD

						cMacro := ("M->BD6_PERC"+AllTrim(Str(BL0->BL0_QTD)))
						&cMacro := BL0->BL0_PERC

						BL0->(aadd(aRet,{BL0_TIPO,BL0_QTD,BL0_PERC}))
					Endif
					BL0->(DbSkip())
				Enddo
			Endif
		Endif
	ElseIf lBR8QtdPer .And. BR8->BR8_QTDPER == "1"

		If lMemory .And. Type("oBrwBD6") <> "U"
			lBrw6DtPro := oBrwBD6:FieldPos("BD6_DATPRO") > 0
			lBrw6QtApr := oBrwBD6:FieldPos("BD6_QTDAPR") > 0
		EndIf

		For nFor := 1 To nNiveis

			If nFor == 1
				cChave  := xFilial("BL0")+cCodPad+cCodPro
			Else
				cCodAux := Subs(cCodPro,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])
				cCodAux := cCodAux+Space(Len(BL0->BL0_CDNV01)-Len(cCodAux))+aNiveis[2,(nFor-1),3]
				cChave  := xFilial("BL0")+cCodPad+cCodAux
			Endif

			BL0->(DbSetOrder(nFor))
			If BL0->(MsSeek(cChave))

				If lMemory
					If ! lAtend
						If val(M->BD6_SEQUEN) >Len(oBrwBD6:aCols) .and. !Empty(cPortePri)
							nForBD6Ate:=Len(oBrwBD6:aCols)+1   // pega o da memoria
						Else
							nForBD6Ate:=Len(oBrwBD6:aCols)
						Endif

						For nForBD6:= 1 to nForBD6Ate

							If nForBD6Ate <> 1
								If  Empty(cPortePri) .OR. nForBD6 <> nForBD6Ate
								// se o campo QTDPER do BR8 nao estiver marcado como Sim
									If BR8->(MsSeek(xFilial("BR8")+oBrwBD6:FieldGet("BD6_CODPAD",nForBD6)+oBrwBD6:FieldGet("BD6_CODPRO",nForBD6))) .and.;
											BR8->BR8_QTDPER <> "1"
										Loop
									EndIf
								Endif
							Endif

							If !Empty(cPortePri) .And. nForBD6 == nForBD6Ate

								lRet:=.F.
								aVetTab := PLSRETTAB(M->BD6_CODPAD,M->BD6_CODPRO,dDatPro,cIntPad,"","","","",,,,,,,,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),,,lReembolso)

								lRet := aVetTab[1]
								If lRet
									cCodTab   := aVetTab[3]
								Endif
								cPorte:=PLRETPORTE(M->BD6_CODPAD,M->BD6_CODPRO,cIntPad,cCodTab,dDatPro)

								If nFor == 1
									cChaveBD6 := xFilial("BD6")+ M->BD6_CODPAD+M->BD6_CODPRO
								Else
									cCodAuBD6 := Subs(M->BD6_CODPRO,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])
									cCodAuBD6 := cCodAuBD6+Space(Len(BL0->BL0_CDNV01)-Len(cCodAuBD6))+aNiveis[2,(nFor-1),3]
									cChaveBD6 := xFilial("BD6")+M->BD6_CODPAD+cCodAuBD6
								Endif

								If lBD6DatPro
								//Quando for comparar com o conteudo da memoria
									If cChave+dtos(dDatPro) == cChaveBD6+dtos(M->BD6_DATPRO)

										If !Empty(cPortePri) .and. !Empty(cPorte)

											If cPortePri <= cPorte

												If cCodPad+cCodPro+cCodSeq = M->BD6_CODPAD+M->BD6_CODPRO+M->BD6_SEQUEN
													lSeqProcIgual  := .T.
													cSeqPri := M->BD6_SEQUEN
													If M->BD6_QTDAPR > 0 .and. M->BD6_QTDAPR < M->BD6_QTDPRO
														nQtdPri := M->BD6_QTDAPR
													Else
														nQtdPri := M->BD6_QTDPRO
													Endif
												Else
												// se existir outro procedimento igual, mas sequencia diferente
													If cCodPad+cCodPro = M->BD6_CODPAD+M->BD6_CODPRO
														lProcIgual:= .T.
														If cCodSeq > M->BD6_SEQUEN
															If M->BD6_QTDAPR > 0 .and. M->BD6_QTDAPR < M->BD6_QTDPRO
																nQtdBD6 += M->BD6_QTDAPR
															Else
																nQtdBD6 += M->BD6_QTDPRO
															Endif
														Endif
													Else
														If M->BD6_QTDAPR > 0 .and. M->BD6_QTDAPR < M->BD6_QTDPRO
															nQtdBD6 += M->BD6_QTDAPR
														Else
															nQtdBD6 += M->BD6_QTDPRO
														Endif
													Endif
												Endif

											Endif//If cPortePri <= cPorte

										Else//If !Empty(cPortePri) .and. !Empty(cPorte)

											If cCodSeq > M->BD6_SEQUEN
												If M->BD6_QTDAPR > 0 .and. M->BD6_QTDAPR < M->BD6_QTDPRO
													nQtdBD6 += M->BD6_QTDAPR
												Else
													nQtdBD6 += M->BD6_QTDPRO
												Endif
											Endif

										EndIf

									Endif//If cChave+dtos(dDatPro) == cChaveBD6+dtos(M->BD6_DATPRO)

								Else// se NAO existir o DATPRO

									If cChave == cChaveBD6

										If !Empty(cPortePri) .and. !Empty(cPorte)

											If cPortePri <= cPorte

												If cCodPad+cCodPro+cCodSeq = M->BD6_CODPAD+M->BD6_CODPRO+M->BD6_SEQUEN
													lSeqProcIgual  := .T.
													cSeqPri := M->BD6_SEQUEN
													If M->BD6_QTDAPR > 0 .and. M->BD6_QTDAPR < M->BD6_QTDPRO
														nQtdPri := M->BD6_QTDAPR
													Else
														nQtdPri := M->BD6_QTDPRO
													Endif
												Else
												// se existir outro procedimento igual, mas sequencia diferente
													If cCodPad+cCodPro = M->BD6_CODPAD+M->BD6_CODPRO
														lProcIgual:= .T.
														If cCodSeq >= M->BD6_SEQUEN
															If M->BD6_QTDAPR > 0 .and. M->BD6_QTDAPR < M->BD6_QTDPRO
																nQtdBD6 += M->BD6_QTDAPR
															Else
																nQtdBD6 += M->BD6_QTDPRO
															Endif
														Endif
													Else
														If M->BD6_QTDAPR > 0 .and. M->BD6_QTDAPR < M->BD6_QTDPRO
															nQtdBD6 += M->BD6_QTDAPR
														Else
															nQtdBD6 += M->BD6_QTDPRO
														Endif
													Endif
												Endif

											Endif//If cPortePri <= cPorte

										Else//If !Empty(cPortePri) .and. !Empty(cPorte)

											If cCodSeq > M->BD6_SEQUEN
												If M->BD6_QTDAPR > 0 .and. M->BD6_QTDAPR < M->BD6_QTDPRO
													nQtdBD6 += M->BD6_QTDAPR
												Else
													nQtdBD6 += M->BD6_QTDPRO
												Endif
											Endif

										EndIf////If !Empty(cPortePri) .and. !Empty(cPorte)

									Endif//If cChave == cChaveBD6

								Endif //lBD6DatPro

							Else// trata a GET DADOS //If !Empty(cPortePri) .And. nForBD6 == nForBD6Ate

							//se o procedimento principal tem porte, pega o porte do procedimento a comparar
								If !Empty(cPortePri)
									lRet := .F.
									aVetTab := PLSRETTAB(oBrwBD6:FieldGet("BD6_CODPAD",nForBD6),oBrwBD6:FieldGet("BD6_CODPRO",nForBD6),dDatPro,cIntPad,"","","","",,,,,,,,,,,lReembolso)
									lRet := aVetTab[1]
									If lRet
										cCodTab   := aVetTab[3]
									Endif
									cPorte:=PLRETPORTE(oBrwBD6:FieldGet("BD6_CODPAD",nForBD6),oBrwBD6:FieldGet("BD6_CODPRO",nForBD6),cIntPad,cCodTab,dDatPro)
								Endif

								If nFor == 1
									cChaveBD6 := xFilial("BD6")+oBrwBD6:FieldGet("BD6_CODPAD",nForBD6)+oBrwBD6:FieldGet("BD6_CODPRO",nForBD6)
								Else
									cCodAuBD6 := Subs(oBrwBD6:FieldGet("BD6_CODPRO",nForBD6),aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])
									cCodAuBD6 := cCodAuBD6+Space(Len(BL0->BL0_CDNV01)-Len(cCodAuBD6))+aNiveis[2,(nFor-1),3]
									cChaveBD6 := xFilial("BD6")+oBrwBD6:FieldGet("BD6_CODPAD",nForBD6)+cCodAuBD6
								Endif

								If lBrw6DtPro
									If cChave+dtos(dDatPro) == cChaveBD6+dtos(oBrwBD6:FieldGet("BD6_DATPRO",nForBD6)) .and. !oBrwBD6:IsDeleted(nForBD6)
									// verifica se irá usar regra de Porte ( maior porte )
									// se o principal e o que irá comparar tem porte, usar regra
										If !Empty(cPortePri) .and. !Empty(cPorte)
										//compara os portes dos procedimentos
											If cPortePri <= cPorte
											// sempre tera pelo menos um procedimento e sequencias iguais, pois ele compara com ele mesmo
												If cCodPad+cCodPro+cCodSeq = oBrwBD6:FieldGet("BD6_CODPAD",nForBD6)+oBrwBD6:FieldGet("BD6_CODPRO",nForBD6)+oBrwBD6:FieldGet("BD6_SEQUEN",nForBD6)
													lSeqProcIgual  := .T.
													cSeqPri := oBrwBD6:FieldGet("BD6_SEQUEN",nForBD6)
													If lBrw6QtApr
														If oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) > 0 .and. oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) < oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
															nQtdPri += oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6)
														Else
															nQtdPri += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
														Endif
													Else
														nQtdPri += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
													Endif
												Else
												// se existir outro procedimento igual, mas sequencia diferente
													If cCodPad+cCodPro = oBrwBD6:FieldGet("BD6_CODPAD",nForBD6)+oBrwBD6:FieldGet("BD6_CODPRO",nForBD6)
														lProcIgual:= .T.
														If cCodSeq >= oBrwBD6:FieldGet("BD6_SEQUEN",nForBD6)
															If lBrw6QtApr
																If oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) > 0 .and. oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) < oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
																	nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6)
																Else
																	nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
																Endif
															Else
																nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
															Endif
														Endif
													Else
														If lBrw6QtApr
															If oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) > 0 .and. oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) < oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
																nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6)
															Else
																nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
															Endif
														Else
															nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
														Endif
													Endif
												Endif

											Endif

										Else//verifica regra normal sem porte ( por sequencia de inclusão )
											If cCodSeq > oBrwBD6:FieldGet("BD6_SEQUEN",nForBD6)
												If lBrw6QtApr
													If oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) > 0 .and. oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) < oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
														nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6)
													Else
														nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
													Endif
												Else
													nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
												Endif
											Endif
										EndIf
									Endif
							// qdo nao existir o BD6_DATPRO
								Else
									If cChave == cChaveBD6 .and. !oBrwBD6:IsDeleted(nForBD6)
									// verifica se irá usar regra de Porte ( maior porte )
									// se o principal e o que irá comparar tem porte, usar regra
										If !Empty(cPortePri) .and. !Empty(cPorte)
										//compara os portes dos procedimentos
											If cPortePri <= cPorte
											// sempre tera pelo menos um procedimento e sequencias iguais, pois ele compara com ele mesmo
												If cCodPad+cCodPro+cCodSeq = oBrwBD6:FieldGet("BD6_CODPAD",nForBD6)+oBrwBD6:FieldGet("BD6_CODPRO",nForBD6)+oBrwBD6:FieldGet("BD6_SEQUEN",nForBD6)
													lSeqProcIgual  := .T.
													cSeqPri := oBrwBD6:FieldGet("BD6_SEQUEN",nForBD6)
													If lBrw6QtApr
														If oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) > 0 .and. oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) < oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
															nQtdPri += oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6)
														Else
															nQtdPri += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
														Endif
													Else
														nQtdPri += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
													Endif
												Else
												// se existir outro procedimento igual, mas sequencia diferente
													If cCodPad+cCodPro = oBrwBD6:FieldGet("BD6_CODPAD",nForBD6)+oBrwBD6:FieldGet("BD6_CODPRO",nForBD6)
														lProcIgual:= .T.
														If cCodSeq >= oBrwBD6:FieldGet("BD6_SEQUEN",nForBD6)
															If lBrw6QtApr
																If oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) > 0 .and. oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) < oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
																	nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6)
																Else
																	nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
																Endif
															Else
																nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
															Endif
														Endif
													Else
														If lBrw6QtApr
															If oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) > 0 .and. oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) < oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
																nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6)
															Else
																nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
															Endif
														Else
															nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
														Endif
													Endif
												Endif
											Endif
									//verifica regra normal sem porte ( por sequencia de inclusão )
										Else
											If cCodSeq > oBrwBD6:FieldGet("BD6_SEQUEN",nForBD6)
												If lBrw6QtApr
													If oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) > 0 .and. oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6) < oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
														nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDAPR",nForBD6)
													Else
														nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
													Endif
												Else
													nQtdBD6 += oBrwBD6:FieldGet("BD6_QTDPRO",nForBD6)
												Endif
											Endif
										EndIf
									Endif
								Endif

							Endif//If !Empty(cPortePri) .And. nForBD6 == nForBD6Ate

						Next//For nForBD6:= 1 to nForBD6Ate

					// Qdo porte trata os procedimentos iguais
					// Encontrou procedimentos iguais com sequencia iguais
						If lSeqProcIgual
							If lProcIgual // Verifica se encontrou o procedimento novamente com sequencia diferente
								If cCodSeq >= cSeqPri
									nQtdBD6 += nQtdPri
								Endif
							Else
								nQtdBD6 += nQtdPri
							Endif
						Endif

				// se lAtend igual a True  ( verifica no atendimento )
					Else

						For nForBE2:= 1 to Len(oBrwPro:aCols)

						// se o campo QTDPER do BR8 nao estiver marcado como Sim
							If BR8->(MsSeek(xFilial("BR8")+oBrwPro:FieldGet("BE2_CODPAD",nForBE2)+oBrwPro:FieldGet("BE2_CODPRO",nForBE2))) .and.;
									BR8->BR8_QTDPER <> "1"
								Loop
							EndIf

						//se o procedimento principal tem porte, pega o porte do procedimento a comparar
							If !Empty(cPortePri)
								lRet:=.F.
								aVetTab := PLSRETTAB(oBrwPro:FieldGet("BE2_CODPAD",nForBE2),oBrwPro:FieldGet("BE2_CODPRO",nForBE2),dDatPro,cIntPad,"","","","",,,,,,,,,,,lReembolso)
								lRet := aVetTab[1]
								If lRet
									cCodTab   := aVetTab[3]
								Endif
								cPorte:=PLRETPORTE(oBrwPro:FieldGet("BE2_CODPAD",nForBE2),oBrwPro:FieldGet("BE2_CODPRO",nForBE2),cIntPad,cCodTab,dDatPro)
							Endif

							If nFor == 1
								cChaveBE2 := xFilial("BE2")+oBrwPro:FieldGet("BE2_CODPAD",nForBE2)+oBrwPro:FieldGet("BE2_CODPRO",nForBE2)
							Else
								cCodAuBE2 := Subs(oBrwPro:FieldGet("BE2_CODPRO",nForBE2),aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])
								cCodAuBE2 := cCodAuBE2+Space(Len(BL0->BL0_CDNV01)-Len(cCodAuBE2))+aNiveis[2,(nFor-1),3]
								cChaveBE2 := xFilial("BE2")+oBrwPro:FieldGet("BE2_CODPAD",nForBE2)+cCodAuBE2
							Endif
							If cChave == cChaveBE2 .and. !oBrwPro:IsDeleted(nForBE2)
							// verifica se irá usar regra de Porte ( maior porte )
							// se o principal e o que irá comparar tem porte, usar regra
								If !Empty(cPortePri) .and. !Empty(cPorte)
								//compara os portes dos procedimentos
									If cPortePri <= cPorte
									// sempre tera pelo menos um procedimento e sequencias iguais, pois ele compara com ele mesmo
										If cCodPad+cCodPro+cCodSeq = oBrwPro:FieldGet("BE2_CODPAD",nForBE2)+oBrwPro:FieldGet("BE2_CODPRO",nForBE2)+oBrwPro:FieldGet("BE2_SEQUEN",nForBE2)
											lSeqProcIgual  := .T.
											cSeqPri := oBrwPro:FieldGet("BE2_SEQUEN",nForBE2)
											nQtdPri += oBrwPro:FieldGet("BE2_QTDPRO",nForBE2)
										Else
										// se existir outro procedimento igual, mas sequencia diferente
											If cCodPad+cCodPro = oBrwPro:FieldGet("BE2_CODPAD",nForBE2)+oBrwPro:FieldGet("BE2_CODPRO",nForBE2)
												lProcIgual:= .T.
												If cCodSeq >= oBrwPro:FieldGet("BE2_SEQUEN",nForBE2)
													nQtdBE2 += oBrwPro:FieldGet("BE2_QTDPRO",nForBE2)
												Endif
											Else
												nQtdBE2 += oBrwPro:FieldGet("BE2_QTDPRO",nForBE2)
											endif
										Endif
									Endif
							//verifica regra normal sem porte ( por sequencia de inclusão )
								Else
									If cCodSeq > oBrwPro:FieldGet("BE2_SEQUEN",nForBE2)
										nQtdBE2 += oBrwPro:FieldGet("BE2_QTDPRO",nForBE2)
									Endif
								EndIf
							Endif

						Next //For nForBE2:= 1 to Len(oBrwPro:aCols)

					// Qdo porte trata os procedimentos iguais
					// Encontrou procedimentos iguais com sequencia iguais
						If lSeqProcIgual
							If lProcIgual // Verifica se encontrou o procedimento novamente com sequencia diferente
								If cCodSeq >= cSeqPri
									nQtdBE2 += nQtdPri
								Endif
							Else
								nQtdBE2 += nQtdPri
							Endif
						Endif

					Endif

			// se nao for em memoria
				Else //If lMemory

					If !Empty(cChaveGui)

						If BD6->(IndexOrd()) <> 1
							BD6->(DbSetOrder(1)) //BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO
						EndIf

						If BD6->(MsSeek(cChaveGui))

							While BD6->(!Eof()) .and. cChaveGui == BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)

								If BR8->(MsSeek(xFilial("BR8")+BD6->BD6_CODPAD+BD6->BD6_CODPRO)) .And. BR8->BR8_QTDPER <> "1"
									BD6->(DbSkip())
									Loop
								EndIf

							//verifica se o procedimento principal (posicionado) tem porte
								If !Empty(cPortePri)
									lRet:=.F.
									aVetTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,dDatPro,cIntPad,"","","","",,,,,,,,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),,,lReembolso,nil,nil,nil,nil,nil,nil, nil,BD6->BD6_CODEMP,BD6->BD6_ANOPAG,BD6->BD6_MESPAG)
									lRet := aVetTab[1]
									If lRet
										cCodTab   := aVetTab[3]
									Endif
								//busca o porte do procedimento a comparar com o principal
								//se não encontrar tras vazio
									cPorte:=PLRETPORTE(BD6->BD6_CODPAD,BD6->BD6_CODPRO,cIntPad,cCodTab,dDatPro)
								Endif

								If nFor == 1
									cChaveBD6 := xFilial("BD6")+BD6->(BD6_CODPAD+BD6_CODPRO)
								Else
									cCodAuBD6 := Subs(BD6->BD6_CODPRO,aNiveis[2,(nFor-1),1],aNiveis[2,(nFor-1),2])
									cCodAuBD6 := cCodAuBD6+Space(Len(BL0->BL0_CDNV01)-Len(cCodAuBD6))+aNiveis[2,(nFor-1),3]
									cChaveBD6 := xFilial("BD6")+BD6->BD6_CODPAD+cCodAuBD6
								Endif

								If cChave+dtos(dDatPro) == cChaveBD6+dtos(BD6->BD6_DATPRO)
								// verifica se irá usar regra de Porte ( maior porte )
								// se o principal e o que irá comparar tem porte, usar regra
									If !Empty(cPortePri) .and. !Empty(cPorte)
									//compara os portes dos procedimentos
										If cPortePri <= cPorte
										// sempre tera pelo menos um procedimento e sequencias iguais, pois ele compara com ele mesmo
											If cCodPad+cCodPro+cCodSeq = BD6->(BD6_CODPAD+BD6_CODPRO+BD6_SEQUEN)
												lSeqProcIgual  := .T.
												cSeqPri := BD6->BD6_SEQUEN
												If BD6->BD6_QTDAPR > 0 .and. BD6->BD6_QTDAPR < BD6->BD6_QTDPRO
													nQtdPri := BD6->BD6_QTDAPR
												Else
													nQtdPri := BD6->BD6_QTDPRO
												Endif
											Else
											// se existir outro procedimento igual, mas sequencia diferente
												If cCodPad+cCodPro = BD6->(BD6_CODPAD+BD6_CODPRO)
													lProcIgual:= .T.
													If cCodSeq > BD6->BD6_SEQUEN
														If BD6->BD6_QTDAPR > 0 .and. BD6->BD6_QTDAPR < BD6->BD6_QTDPRO
															nQtdBD6 += BD6->BD6_QTDAPR
														Else
															nQtdBD6 += BD6->BD6_QTDPRO
														Endif
													Endif
												Else
													If BD6->BD6_QTDAPR > 0 .and. BD6->BD6_QTDAPR < BD6->BD6_QTDPRO
														nQtdBD6 += BD6->BD6_QTDAPR
													Else
														nQtdBD6 += BD6->BD6_QTDPRO
													Endif
												Endif
											Endif
										Endif
								//verifica regra normal sem porte ( por sequencia de inclusão )
									Else
										If cCodSeq > BD6->BD6_SEQUEN
											If BD6->BD6_QTDAPR > 0 .and. BD6->BD6_QTDAPR < BD6->BD6_QTDPRO
												nQtdBD6 += BD6->BD6_QTDAPR
											Else
												nQtdBD6 += BD6->BD6_QTDPRO
											Endif
										Endif
									Endif
								Endif

								BD6->(DbSkip())

							EndDo //While BD6->(!Eof()) .and. cChaveGui == BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)

						EndIf //If BD6->(MsSeek(cChaveGui))

					EndIf //If !Empty(cChaveGui)
				// Qdo porte trata os procedimentos iguais
				// Encontrou procedimentos iguais com sequencia iguais
					If lSeqProcIgual
						If lProcIgual // Verifica se encontrou o procedimento novamente com sequencia diferente
							If cCodSeq >= cSeqPri
								nQtdBD6 += nQtdPri
							Endif
						Else
							nQtdBD6 += nQtdPri
						Endif
					EndIf

					BD6->(DbSetOrder(nOrdBD6))
					BD6->(DbGoTo(nRecBD6))

				EndIf//If lMemory

				DbSelectArea("BL0")
				While ! Eof() .And. &(IndexKey()) == cChave
					aadd(aBL0,{BL0_TIPO,BL0_QTD,BL0_PERC})
					DbSkip()
				Enddo
				aBL0 := aSort(aBL0,,,{|x,y| x[1]+str(x[2]) < y[1]+str(y[2])})

				If lMemory

					If nPosBD6 <> 0

						For nI:=1 to Len(aBL0)

							If (nQtdBD6 == 0 .and. nQtdPro >= aBL0[nI][2]) .or. ((nFor == 1 .and. nQtdPro >= aBL0[nI][2]) .and. Empty(cPortePri))
								cMacro:="'BD6_QTD"+AllTrim(Str(aBL0[nI][2]))+"'"
								oBrwBD6:FieldPut(cMacro,aBL0[nI][2],nPosBD6)
								cMacro1:="'BD6_PERC"+AllTrim(Str(aBL0[nI][2]))+"'"
								oBrwBD6:FieldPut(cMacro1,aBL0[nI][3],nPosBD6)
								If Type('aCols') = 'A'
									aCols[nPosBD6,PlRetPos(cMacro,oBrwBD6:aHeader)] := aBL0[nI][2]
									aCols[nPosBD6,PlRetPos(cMacro1,oBrwBD6:aHeader)] := aBL0[nI][3]
								EndIf
								aadd(aRet,{aBL0[nI][1],oBrwBD6:aCols[nPosBD6,oBrwBD6:FieldPos(&cMacro)],;
									oBrwBD6:aCols[nPosBD6,oBrwBD6:FieldPos(&cMacro1)]})
							Else
								If !Empty(cPortePri)
									If nQtdPro > 1
										cBusca:=nQtdBD6 >= aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
									Else
										cBusca:=nQtdBD6 <= aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
									Endif
								Else
									cBusca:=nQtdBD6 < aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
								Endif
								If cBusca
									cMacro:="'BD6_QTD"+AllTrim(Str(nProQtd))+"'"
									oBrwBD6:FieldPut(cMacro,nProQtd,nPosBD6)
									cMacro1:="'BD6_PERC"+AllTrim(Str(nProQtd))+"'"
									oBrwBD6:FieldPut(cMacro1,aBL0[nI][3],nPosBD6)
									If Type('aCols') = 'A'
										aCols[nPosBD6,PlRetPos(cMacro,oBrwBD6:aHeader)] := nProQtd
										aCols[nPosBD6,PlRetPos(cMacro1,oBrwBD6:aHeader)] := aBL0[nI][3]
									EndIf
									aadd(aRet,{aBL0[nI][1],oBrwBD6:aCols[nPosBD6,oBrwBD6:FieldPos(&cMacro)],;
										oBrwBD6:aCols[nPosBD6,oBrwBD6:FieldPos(&cMacro1)]})
									nProQtd++
								Endif
								If nQtdBD6 > aBL0[nI][2]
									cMacro1:="'BD6_PERC"+AllTrim(Str(nProQtd))+"'"
									oBrwBD6:FieldPut(cMacro1,0,nPosBD6)
									If Type('aCols') = 'A'
										aCols[nPosBD6,PlRetPos(cMacro1,oBrwBD6:aHeader)] := 0
									Endif
								Endif
							Endif

						Next //For nI:=1 to Len(aBL0)

					Else//If nPosBD6 <> 0
					// pega o que está na meméria
						For nI:=1 to Len(aBL0)

							If ! lAtend

								If (nQtdBD6 == 0 .and. nQtdPro >= aBL0[nI][2]) .or. ((nFor == 1 .and. nQtdPro >= aBL0[nI][2]) .and. Empty(cPortePri))
									cMacro := ("M->BD6_QTD"+AllTrim(Str(aBL0[nI][2])))
									&cMacro := aBL0[nI][2]
									cMacro := ("M->BD6_PERC"+AllTrim(Str(aBL0[nI][2])))
									&cMacro := aBL0[nI][3]
									aadd(aRet,{aBL0[nI][1],&("M->BD6_QTD"+AllTrim(Str(aBL0[nI][2]))),&("M->BD6_PERC"+AllTrim(Str(aBL0[nI][2])))})
								Else
									If !Empty(cPortePri)
										If nQtdPro > 1
											cBusca:=nQtdBD6 >= aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
										Else
											cBusca:=nQtdBD6 <= aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
										Endif
									Else
										cBusca:=nQtdBD6 < aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
									Endif
									If cBusca
										cMacro := ("M->BD6_QTD"+alltrim(Str(nProQtd)))
										&cMacro := nProQtd
										cMacro := ("M->BD6_PERC"+alltrim(Str(nProQtd)))
										&cMacro := aBL0[nI][3]
										aadd(aRet,{aBL0[nI][1],&("M->BD6_QTD"+alltrim(Str(nProQtd))),&("M->BD6_PERC"+alltrim(Str(nProQtd)))})
										nProQtd++
									Endif
								Endif

							Else //Quando lAtend está True //! lAtend

								If (nQtdBE2 == 0 .and. nQtdPro >= aBL0[nI][2]) .or. ((nFor == 1 .and. nQtdPro >= aBL0[nI][2]).and.Empty(cPortePri))
									cMacro := ("M->BE2_QTD"+AllTrim(Str(aBL0[nI][2])))
									&cMacro := aBL0[nI][2]
									cMacro := ("M->BE2_PERC"+AllTrim(Str(aBL0[nI][2])))
									&cMacro := aBL0[nI][3]
									aadd(aRet,{aBL0[nI][1],&("M->BE2_QTD"+AllTrim(Str(aBL0[nI][2]))),&("M->BE2_PERC"+AllTrim(Str(aBL0[nI][2])))})
								Else
									If !Empty(cPortePri)
										If nQtdPro > 1
											cBusca:=nQtdBE2 >= aBL0[nI][2] .and. nQtdBE2 != 0  .and. nProQtd <= nQtdPro
										Else
											cBusca:=nQtdBE2 <= aBL0[nI][2] .and. nQtdBE2 != 0  .and. nProQtd <= nQtdPro
										Endif
									Else
										cBusca:=nQtdBE2 < aBL0[nI][2] .and. nQtdBE2 != 0  .and. nProQtd <= nQtdPro
									Endif
									If cBusca
										cMacro := ("M->BE2_QTD"+alltrim(Str(nProQtd)))
										&cMacro := nProQtd
										cMacro := ("M->BE2_PERC"+alltrim(Str(nProQtd)))
										&cMacro := aBL0[nI][3]
										aadd(aRet,{aBL0[nI][1],&("M->BE2_QTD"+alltrim(Str(nProQtd))),&("M->BE2_PERC"+alltrim(Str(nProQtd)))})
										nProQtd++
									Endif
								Endif
							Endif

						Next //For nI:=1 to Len(aBL0)

					Endif//If nPosBD6 <> 0

				Else// quando nao e memoria //If ! lMemory

					If 	!BD6->( Eof() ) .And. !Empty(cChaveGui)

						BD6->(RecLock("BD6",.F.))
						For nI:=1 to Len(aBL0)

							If cAltPerc = "1"
								cMacro := ("BD6->BD6_QTD"+AllTrim(Str(aBL0[nI][2])))
								&cMacro := 0
								cMacro := ("BD6->BD6_PERC"+AllTrim(Str(aBL0[nI][2])))
								&cMacro := 0
							Endif
							If (nQtdBD6 == 0 .and. nQtdPro >= aBL0[nI][2]) .or. ((nFor == 1 .and. nQtdPro >= aBL0[nI][2]).and.Empty(cPortePri))
								cMacro := ("BD6->BD6_QTD"+AllTrim(Str(aBL0[nI][2])))
								If &cMacro == 0 .or. cAltPerc = "1"
									&cMacro := aBL0[nI][2]
								Endif
								cMacro := ("BD6->BD6_PERC"+AllTrim(Str(aBL0[nI][2])))
								If &cMacro == 0 .or. cAltPerc = "1"
									&cMacro := aBL0[nI][3]
								Endif
								aadd(aRet,{aBL0[nI][1],&("BD6->BD6_QTD"+AllTrim(Str(aBL0[nI][2]))),&("BD6->BD6_PERC"+AllTrim(Str(aBL0[nI][2])))})
							Else
								If !Empty(cPortePri)
									If nQtdPro > 1
										cBusca:=nQtdBD6 >= aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
									Else
										cBusca:=nQtdBD6 <= aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
									Endif
								Else
									cBusca:=nQtdBD6 < aBL0[nI][2] .and. nQtdBD6 != 0  .and. nProQtd <= nQtdPro
								Endif
								If cBusca
									cMacro := ("BD6->BD6_QTD"+alltrim(Str(nProQtd)))
									If &cMacro == 0 .or. cAltPerc = "1"
										&cMacro := nProQtd
									Endif
									cMacro := ("BD6->BD6_PERC"+alltrim(Str(nProQtd)))
									If &cMacro == 0 .or. cAltPerc = "1"
										&cMacro := aBL0[nI][3]
									Endif
									aadd(aRet,{aBL0[nI][1],&("BD6->BD6_QTD"+alltrim(Str(nProQtd))),&("BD6->BD6_PERC"+alltrim(Str(nProQtd)))})
									nProQtd++
								Endif
							Endif

						Next //For nI:=1 to Len(aBL0)

						BD6->( MsUnlock() )

					EndIf //If 	!BD6->( Eof() ) .And. !Empty(cChaveGui)

				EndIf//If ! lMemory

				If !Empty(cPortePri) .And. lMemory .And. nPosBd6 = 0 .And. !lAtend
					If Len(oBrwBD6:aCols) <> 3
						If val(M->BD6_SEQUEN) > Len(oBrwBD6:aCols)
							nForBD6Ate:=Len(oBrwBD6:aCols)-1   // tira o da memoria
						Else
							nForBD6Ate:=Len(oBrwBD6:aCols)
						Endif
					Else
						nForBD6Ate:=Len(oBrwBD6:aCols)
					Endif

					For nPosBD6:=1 to nForBD6Ate

						If !Empty(oBrwBD6:FieldGet("BD6_CODPRO",nPosBD6))

							PlMonQtPer( oBrwBD6:FieldGet("BD6_SEQUEN",nPosBD6),;
								oBrwBD6:FieldGet("BD6_CODPAD",nPosBD6),;
								oBrwBD6:FieldGet("BD6_CODPRO",nPosBD6),;
								oBrwBD6:FieldGet("BD6_QTDPRO",nPosBD6),;
								.T.,;
								NIL,;
								dDatPro,;
								NIL,;
								.F.,;
								NIL,;
								nPosBD6)

						EndIf

					Next//For nPosBD6:=1 to nForBD6Ate

				EndIf

				Exit

			EndIf //If BL0->(MsSeek(cChave))

		Next //For nFor := 1 To nNiveis

	EndIf

	If ExistBlock("PLMQTPER")
		aRet := ExecBlock("PLMQTPER",.F.,.F.,{cCodSeq,cCodPad,cCodPro,nQtdPro,lMemory,cChaveGui,dDatPro,lValid,nPosBD6,aBL0,aRet})
	Endif

	BR8->(DbSetOrder(nOrdBR8))
	BR8->(DbGoTo(nRecBR8))
	BD6->(DbSetOrder(nOrdBD6))
	BD6->(DbGoTo(nRecBD6))

	If lValid
		Return .T.
	Else
		Return aRet
	EndIf

/*/{Protheus.doc} PlTrtTxPa
Trata a glosa automatica da taxa
@type function
@author Daher
@since 29.04.06
@version 1.0
/*/
Function PlTrtTxPa(nPrTxPag,nVlrPagLiq,aDadUsr,nVlrTxPg,aCri,cLocalExec)

	LOCAL nDias   := GetNewPar("MV_PLSDRNI",150)//quantidade maxima + dias prorrogaveis
	LOCAL nDiasIn := GetNewPar("MV_PLSDRID",90) //quantidade maxima
	LOCAL nOrdBAU := BAU->(IndexOrd())
	LOCAL nRecBAU := BAU->(Recno())
	LOCAL nOrdBRJ := BRJ->(IndexOrd())
	LOCAL nRecBRJ := BRJ->(Recno())
	LOCAL nOrdBD7 := BD7->(IndexOrd())
	LOCAL nRecBD7 := BD7->(Recno())
	LOCAL dData
	LOCAL cOpeOri := aDadUsr[45]
	LOCAL bRest   :=  { ||  BRJ->(DbSetOrder(nOrdBRJ)), BRJ->(DbGoTo(nRecBRJ)),;
		BD7->(DbSetOrder(nOrdBD7)), BD7->(DbGoTo(nRecBD7)),;
		BAU->(DbSetOrder(nOrdBAU)), BAU->(DbGoTo(nRecBAU))}

	BAU->(DbSetOrder(1))
	If BAU->(MsSeek(xFilial("BAU")+BD6->BD6_CODRDA)) .And. PLSPOSGLO(PLSINTPAD(),__aCdCri097[1],__aCdCri097[2],cLocalExec) .And. PLSCHKCRI( {'BAU',BD6->BD6_CODRDA,__aCdCri097[1]} )
		If BD6->(FieldPos("BD6_SEQIMP")) > 0 .and. !Empty(BD6->BD6_SEQIMP)  .and. (BAU->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE") .or. cOpeOri <> PLSINTPAD() )

			BRJ->(DbSetOrder(1))
			If BRJ->(MsSeek(xFilial("BRJ")+BD6->BD6_SEQIMP))
		    //-------------------------------------------------
			//| Se for guia de internacao, e analisado com a base na data de alta   |
		    //-------------------------------------------------
				dData := BD6->BD6_DATPRO
				If BD6->BD6_TIPGUI $ G_SOL_INTER +"|"+ G_RES_INTER
					DbSelectArea("BE4")
					DbSetOrder(1)//BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_SITUAC+BE4_FASE
					If BE4->(DbSeek(xFilial("BE4")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_SITUAC+BD6_FASE)))
						dData := BE4->BE4_DTALTA
					EndIf
				EndIf
			//-------------------------------------------------
			//| mais que 180 dias já eh tratado no PLSMVLD                          |
			//| aqui no 720 eu so trato entre 150 e 90								|
			//-------------------------------------------------
				If ((BRJ->BRJ_DATA - dData) > nDiasIn) .and. ((BRJ->BRJ_DATA - dData) <= nDias)

					If GetNewPar("MV_P500BD6","0")=="1" .And. BD6->(FieldPos("BD6_VLTXAP")) > 0 .And. BD6->BD6_VLTXAP==0
						Eval(bRest)
						Return
					EndIf

					aCri[1] := .F.
					aadd(aCri[2],{__aCdCri097[1],__aCdCri097[2],"",BCT->BCT_NIVEL,BCT->BCT_TIPO,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO} )
					aadd(aCri[2],{"",STR0100,dtoc(BRJ->BRJ_DATA),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})  //"Data da importacao do arquivo PTU"
					aadd(aCri[2],{"",STR0101,dtoc(dData),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})  //"Data do atendimento"
					aadd(aCri[2],{"",STR0102,str(BRJ->BRJ_DATA - dData,6),"","",BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_SEQUEN,BD6->BD6_DESPRO})  //"Qtd. de dias ultrapassados"
					BD7->(DbSetOrder(1))
					If BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
						While ! BD7->(Eof()) .And. xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN) == ;
								BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)

							BD7->(RecLock("BD7",.F.))

							If BD6->BD6_ENVCON == '1'
								BD7->BD7_VLRGLO += BD7->BD7_VLTXPG
							Else
									//-------------------------------------------------
									//| Como nao da para saber ainda se tem mais de uma critica 		        |
									//| pega o valor retirado para poder voltar caso existe mais de uma critica |
									//-------------------------------------------------
								AaDd(aVolBD7,{ BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV),BD7->( Recno() ),BD7->BD7_VLTXPG } )
									//-------------------------------------------------
									//| Ajusta																	|
									//-------------------------------------------------
								BD7->BD7_VLRPAG := BD7->BD7_VLRPAG - BD7->BD7_VLTXPG
								BD7->BD7_VLRGLO += BD7->BD7_VLTXPG
								BD7->BD7_VLTXPG := 0
							EndIf
							BD7->(MsUnLock())
							BD7->(DbSkip())
						Enddo
					Endif
				Endif
			Endif
		Endif
	Endif
	Eval(bRest)

Return

/*/{Protheus.doc} PlRtCpoNGrv
Retorna os campos que nao devem ser gravados
@type function
@author Daher
@since 29.04.06
@version 1.0
/*/
Function PlRtCpoNGrv(nOpc,cAlias,cTipoGuia)
	Local cRet := ""

	If nOpc==K_Alterar
		cRet := "_NRAOPE,_NRAEMP,_SENHA ,_NOMEDI,_RDAEDI"
		cRet := StrTran(cRet, "_", cAlias+"_")
	Endif

	If nOpc == K_Incluir .And. cTipoGuia == "04"
		cRet := "_VLRBPR,_VLRMAN,_VLRPAG"
		cRet := StrTran(cRet, "_", cAlias+"_")
	Endif

Return cRet

/*/{Protheus.doc} PLSVLLCBD7
Validacao do local de atendimento
@type function
@author TOTVS
@since 10.01.07
@version 1.0
/*/
Function PLSVLLCBD7()

	LOCAL aRetFun
	LOCAL lRet := .T.
	LOCAL cOPERDA	:= Iif(Type("M->BD5_OPERDA") == "C",M->BD5_OPERDA,M->BE4_OPERDA)
	Local nI		:= aScan(oBrwBD6:aCols,{|x| x[PLRETPOS("BD6_SEQUEN",oBrwBD6:aHeader)] == M->BD7_SEQUEN })

	If ! Empty(M->BD7_LOCATE)

		aRetFun := PLSVDLOCRD(M->BD7_CODRDA,cOPERDA,oBrwBD6:aCols[nI][PLRETPOS("BD6_DATPRO",oBrwBD6:aHeader)],Subs(M->BD7_LOCATE,1,3),"","")

		If ! aRetFun[1]
			lRet := .F.
			If Len(aRetFun) >= 2
				PLSMOVCRI("3",{},aRetFun[2])
			Endif
		Endif
	Endif

Return(lRet)

/*/{Protheus.doc} PLSVLESBD7
Validacao da especialidade da composicao / subitem
@type function
@author TOTVS
@since 10.01.07
@version 1.0
/*/
Function PLSVLESBD7()

	LOCAL aRetFun
	LOCAL lRet		:= .T.
	LOCAL cOPERDA	:= Iif(Type("M->BD5_OPERDA") == "C",M->BD5_OPERDA,M->BE4_OPERDA)
	Local nI		:= aScan(oBrwBD6:aCols,{|x| x[PLRETPOS("BD6_SEQUEN",oBrwBD6:aHeader)] == M->BD7_SEQUEN })

	BB8->(DbSetOrder(1))	//BB8_FILIAL+BB8_CODIGO+BB8_CODINT+BB8_CODLOC+BB8_LOCAL
	BB8->(MsSeek(xFilial("BB8")+M->BD7_CODRDA+cOPERDA+Subs(M->BD7_LOCATE,1,3)))

	If ! Empty(M->BD7_CODESP)

		aRetFun := PLSVDESPRD(M->BD7_CODRDA,cOPERDA,Subs(M->BD7_LOCATE,1,3),M->BD7_CODESP,oBrwBD6:aCols[nI][PLRETPOS("BD6_DATPRO",oBrwBD6:aHeader)],"","")

		If ! aRetFun[1]
			lRet := .F.
			Help("",1,"PLSA090ESP")
		Endif
	Endif

Return(lRet)

/*/{Protheus.doc} PLSA720LOC
Preenche olocal de atendimento no BD7
@type function
@author Daher
@since 19.01.07
@version 1.0
/*/
Function PLSA720LOC()
	Local cAliasCab := BCL->BCL_ALIAS
	Local cOpeRda	:= &("M->"+cAliasCab+"_OPERDA")
	Local cCodRda	:= &("M->"+cAliasCab+"_CODRDA")
	Local cLocAte	:= subs(&("M->"+cAliasCab+"_CODLOC"),1,3)+subs(&("M->"+cAliasCab+"_LOCAL"),1,3)
	Local aRet		:= {}
	Local aAreaBD6	:= {}
	Local cRet		:= ""
	Local cCep		:= ""
	Local cDatPro	:=	""
	Local cCodPad	:=	""
	Local cCodPro 	:=	""
	Local nI		:= 0

//-------------------------------------------------
// Busco o CEP da RDA corrente
//-------------------------------------------------
	BB8->(DbSetOrder(1))
	If BB8->(Msseek(xFilial("BB8")+cCodRda+cOpeRda+cLocAte))
		cCep := BB8->BB8_CEP
	Endif

	If Type("oBrwBD6") == "O"
		nI		:= aScan(oBrwBD6:aCols,{|x| x[PLRETPOS("BD6_SEQUEN",oBrwBD6:aHeader)] == M->BD7_SEQUEN })
		cDatPro	:=	oBrwBD6:aCols[nI][PLRETPOS("BD6_DATPRO",oBrwBD6:aHeader)]
		cCodPad	:=	oBrwBD6:aCols[nI][PLRETPOS("BD6_CODPAD",oBrwBD6:aHeader)]
		cCodPro :=	oBrwBD6:aCols[nI][PLRETPOS("BD6_CODPRO",oBrwBD6:aHeader)]
	Else
		aAreaBD6	:=	BD6->(GetArea())
		BD6->(DbSetOrder(1))//Conferir indice correto.
		If BD6->(DbSeek(xFilial("BD6")+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)+M->BD7_SEQUEN))
			cDatPro	:=	BD6->BD6_DATPRO
			cCodPad	:=	BD6->BD6_CODPAD
			cCodPro :=	BD6->BD6_CODPRO
		EndIf
		BD6->(RestArea(aAreaBD6))
	EndIf

	aRet := PLSVDLOCRD(M->BD7_CODRDA,;
		cOpeRda,;
		cDatPro,;
		nil,;
		cCodPad,;
		cCodPro,;
		NIL,;
		cCep)

	If aRet[1]
		cRet          := BB8->BB8_CODLOC+BB8->BB8_LOCAL
		M->BD7_CODLOC := BB8->BB8_CODLOC
		M->BD7_LOCAL  := BB8->BB8_LOCAL
		M->BD7_DESLOC := BB8->BB8_DESLOC
	Endif
//-------------------------------------------------
// Fecha Temporario...
//-------------------------------------------------

Return(cRet)

/*/{Protheus.doc} PLSA720ESP
Preenche a especialidade no BD7 / composicao / subitem
@type function
@author Daher
@since 19.01.07
@version 1.0
/*/
Function PLSA720ESP()

	Local cAliasCab := BCL->BCL_ALIAS
	Local cOpeRda	:= &("M->"+cAliasCab+"_OPERDA")
	Local aRet		:= {}
	Local cRet		:= ""
	Local cDatPro	:=	""
	Local cCodPad	:=	""
	Local cCodPro 	:=	""
	Local nI		:= 0

	If Type("oBrwBD6") == "O"
		nI		:= aScan(oBrwBD6:aCols,{|x| x[PLRETPOS("BD6_SEQUEN",oBrwBD6:aHeader)] == M->BD7_SEQUEN })
		cDatPro	:=	oBrwBD6:aCols[nI][PLRETPOS("BD6_DATPRO",oBrwBD6:aHeader)]
		cCodPad	:=	oBrwBD6:aCols[nI][PLRETPOS("BD6_CODPAD",oBrwBD6:aHeader)]
		cCodPro	:=	oBrwBD6:aCols[nI][PLRETPOS("BD6_CODPRO",oBrwBD6:aHeader)]
	Else
		aAreaBD6	:=	BD6->(GetArea())
		BD6->(DbSetOrder(1))//Conferir indice correto.
		If BD6->(DbSeek(xFilial("BD6")+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)+M->BD7_SEQUEN))
			cDatPro	:=	BD6->BD6_DATPRO
			cCodPad	:=	BD6->BD6_CODPAD
			cCodPro :=	BD6->BD6_CODPRO
		EndIf
		BD6->(RestArea(aAreaBD6))
	EndIf

	aRet := PLSVDESPRD(M->BD7_CODRDA,;
		cOpeRda,;
		BB8->BB8_CODLOC,;
		'',;
		cDatPro,;
		cCodPad,;
		cCodPro,;
		nil)
	If aRet[1]
		cRet          := BAQ->BAQ_CODESP
		M->BD7_DESESP := BAQ->BAQ_DESCRI
	EndIf

Return(cRet)

/*/{Protheus.doc} PL720GLOC
Gatilho do campo BD7_LOCATE
@type function
@author TOTVS
@since 18.01.07
@version 1.0
/*/
Function PL720GLOC()

	LOCAL aArea		:= GetArea()
	LOCAL cOPERDA	:= Iif(Type("M->BD5_OPERDA") == "C",M->BD5_OPERDA,M->BE4_OPERDA)
	LOCAL cDESLOC 	:= Space( TamSX3("BB8_DESLOC")[1] )

	M->BD7_CODESP := Space( TamSX3("BD7_CODESP")[1] )
	M->BD7_DESESP := Space( TamSX3("BD7_DESESP")[1] )

	BB8->(DbSetOrder(1))	//BAX_FILIAL+BAX_CODIGO+BAX_CODINT+BAX_CODLOC+BAX_CODESP+BAX_CODSUB
	If BB8->(MsSeek(xFilial("BB8")+M->BD7_CODRDA+cOPERDA+M->BD7_LOCATE))
		M->BD7_CODLOC := BB8->BB8_CODLOC
		M->BD7_LOCAL  := BB8->BB8_LOCAL
		cDESLOC	:= BB8->BB8_DESLOC
	EndIf

	RestArea(aArea)

Return(cDESLOC)

/*/{Protheus.doc} PL720GESP
Gatilho do campo BD7_CODESP
@type function
@author TOTVS
@since 18.01.07
@version 1.0
/*/
Function PL720GESP()

	LOCAL aArea		:= GetArea()
	LOCAL cOPERDA	:= Iif(Type("M->BD5_OPERDA") == "C",M->BD5_OPERDA,M->BE4_OPERDA)
	LOCAL cDESESP 	:= Space( TamSX3("BAQ_DESCRI")[1] )

	BAX->(DbSetOrder(1))	//BAX_FILIAL+BAX_CODIGO+BAX_CODINT+BAX_CODLOC+BAX_CODESP+BAX_CODSUB
	If BAX->(MsSeek(xFilial("BAX")+M->BD7_CODRDA+cOPERDA+SUBS(M->BD7_LOCATE,1,3)+M->BD7_CODESP))
		cDESESP	:= Posicione("BAQ",1,xFilial("BAQ")+BAX->(BAX_CODINT+BAX_CODESP),"BAQ_DESCRI")
	EndIf

	RestArea(aArea)

Return(cDESESP)

/*/{Protheus.doc} PL720IDESP
Inicializador do campo BD7_DESESP
@type function
@author TOTVS
@since 18.01.07
@version 1.0
/*/
Function PL720IDESP()

	LOCAL aArea		:= GetArea()
	LOCAL cOPERDA	:= Iif(Type("M->BD5_OPERDA") == "C",M->BD5_OPERDA,M->BE4_OPERDA)
	LOCAL cDESESP 	:= Space( TamSX3("BAQ_DESCRI")[1] )

	BAX->(DbSetOrder(1))	//BAX_FILIAL+BAX_CODIGO+BAX_CODINT+BAX_CODLOC+BAX_CODESP+BAX_CODSUB
	If BAX->(MsSeek(xFilial("BAX")+BD7->BD7_CODRDA+cOPERDA+SUBS(BD7->BD7_LOCATE,1,3)+BD7->BD7_CODESP))
		cDESESP	:= Posicione("BAQ",1,xFilial("BAQ")+BAX->(BAX_CODINT+BAX_CODESP),"BAQ_DESCRI")
	EndIf

	RestArea(aArea)

Return(cDESESP)

/*/{Protheus.doc} PlQuatroCasas
Retorna os campos que nao devem ser gravados
@type function
@author Daher
@since 29.04.06
@version 1.0
/*/
Function PlQuatroCasas(aCamp,cAlias)
	LOCAL lRet := .F.
	LOCAL nI   := 1

	DbSelectArea(cAlias)

	For nI:=1 to Len(aCamp)
		If FieldPos(aCamp[nI]) > 0 .and. round(&(aCamp[nI]),2) <> &(aCamp[nI])
			lRet := .T.
			exit
		Endif
	Next

return  lRet

/*/{Protheus.doc} PlRetPac
Retorna um array com o pacote
@type function
@author Daher
@since 29.04.06
@version 1.0
/*/
Function PlRetPac(cCodInt,cCodRDA,cCodPad,cCodPro,cTipPreGui,dDatPro,lCritIt)
	LOCAL aRet 		   := {}
	LOCAL lFound 	   := .F.
	LOCAL dVigDe 	   := ctod("")
	LOCAL dVigAte	   := ctod("")
	LOCAL nOrdBAU	   := BAU->(IndexOrd())
	LOCAL nRecBAU	   := BAU->(Recno())
	LOCAL nOrdBLY	   := BLY->(IndexOrd())
	LOCAL nRecBLY	   := BLY->(Recno())
	LOCAL nOrdB42	   := B42->(IndexOrd())
	LOCAL nRecB42	   := B42->(Recno())
	LOCAL bRest		   := {|| BAU->(DbSetOrder(nOrdBAU)),BAU->(DbGoto(nRecBAU)),;
		BLY->(DbSetOrder(nOrdBLY)),BLY->(DbGoto(nRecBLY)),;
		B42->(DbSetOrder(nOrdB42)),B42->(DbGoto(nRecB42))}
	Local lBLYComPar   	:= BLY->(FieldPos("BLY_COMPAR")) > 0

	DEFAULT cTipPreGui := ""
	DEFAULT dDatPro	   := dDataBase
	DEFAULT lCritIt		:= .F.

	If Empty(cTipPreGui)
		BAU->(DbSetORder(1))
		If BAU->(MsSeek(xFilial("BAU")+cCodRDA))
			cTipPreGui := BAU->BAU_TIPPRE
		Endif
	Endif
//-------------------------------------------------
// Rda x Pacote
//-------------------------------------------------
	If !lFound
		BLY->(DbSetOrder(1))
		If BLY->(MsSeek(xFilial("BLY")+cCodInt+cCodRDA+cCodPad+cCodPro)) .and. !lCritIt
			While !BLY->(Eof()) .and. xFilial("BLY")+cCodInt+cCodRDA+cCodPad+Alltrim(cCodPro) == BLY->(BLY_FILIAL+BLY_CODINT+BLY_CODRDA+BLY_CODPAD)+Alltrim(BLY->BLY_CODPRO)

				dVigDe := BLY->BLY_VIGDE
				dVigAte:= BLY->BLY_VIGATE
			//-------------------------------------------------
			//| Indica se o eh intervalo valido											|
			//-------------------------------------------------
				If   !( ( !Empty(dVigDe) .and. !Empty(dVigAte) .and. ((dDatPro < dVigDe) .or. (dDatPro > dVigAte))) .or. ;
						( !Empty(dVigDe) .and. Empty(dVigAte) .and. dDatPro < dVigDe  ) .or.;
						( Empty(dVigDe) .and. !Empty(dVigAte) .and. dDatPro > dVigAte  ))  .and. BLY->BLY_ATIVO == '1'

					AaDd(aRet,{BLY->BLY_CPADOC,;//01
					BLY->BLY_CODOPC,;//02
					BLY->BLY_TIPO,;//03
					BLY->BLY_VALCH,;//04
					BLY->BLY_VALFIX,;//05
					BLY->BLY_PRINCI,;//06
					BLY->BLY_VIGDE,;//07
					BLY->BLY_VIGATE,;//08
					Iif(lBLYComPar,BLY->BLY_COMPAR,""),;//09
					"BLY",;//10
					lCritIt})//11

					lFound	:= .T.
				Endif
				BLY->(DbSkip())
			Enddo
		Else
			BLY->(DbSetOrder(2))
			If BLY->(MsSeek(xFilial("BLY")+cCodInt+cCodRDA+cCodPad+cCodPro))
				While !BLY->(Eof()) .and. xFilial("BLY")+cCodInt+cCodRDA+cCodPad+Alltrim(cCodPro) == BLY->(BLY_FILIAL+BLY_CODINT+BLY_CODRDA+BLY_CPADOC)+Alltrim(BLY->BLY_CODOPC)

					dVigDe := BLY->BLY_VIGDE
					dVigAte:= BLY->BLY_VIGATE
				//-------------------------------------------------
				//| Indica se o eh intervalo valido											|
				//-------------------------------------------------
					If   !( ( !Empty(dVigDe) .and. !Empty(dVigAte) .and. ((dDatPro < dVigDe) .or. (dDatPro > dVigAte))) .or. ;
							( !Empty(dVigDe) .and. Empty(dVigAte) .and. dDatPro < dVigDe  ) .or.;
							( Empty(dVigDe) .and. !Empty(dVigAte) .and. dDatPro > dVigAte  ))  .and. BLY->BLY_ATIVO == '1'
						lCritIt	:= .T.
						AaDd(aRet,{BLY->BLY_CPADOC,;//01
						BLY->BLY_CODOPC,;//02
						BLY->BLY_TIPO,;//03
						BLY->BLY_VALCH,;//04
						BLY->BLY_VALFIX,;//05
						BLY->BLY_PRINCI,;//06
						BLY->BLY_VIGDE,;//07
						BLY->BLY_VIGATE,;//08
						Iif(lBLYComPar,BLY->BLY_COMPAR,""),;//09
						"BLY",;//10
						lCritIt})//11

						lFound	:= .T.

					Endif
					BLY->(DbSkip())
				Enddo

			Endif
		Endif
	Endif
//-------------------------------------------------
// Classe de Pacote
//-------------------------------------------------
	If !lFound
		B42->(DbSetOrder(1))
		If B42->(MsSeek(xFilial("B42")+cCodInt+cTipPreGui+cCodPad+cCodPro))
			While !B42->(Eof()) .and. xFilial("B42")+cCodInt+cTipPreGui+cCodPad+AllTrim(cCodPro) == B42->(B42_FILIAL+B42_CODINT+B42_TIPPRE+B42_CODPAD)+AllTrim(B42->B42_CODPRO)

				dVigDe := B42->B42_VIGDE
				dVigAte:= B42->B42_VIGATE
			//-------------------------------------------------
			//| Indica se o eh intervalo valido											|
			//-------------------------------------------------
				If   !( ( !Empty(dVigDe) .and. !Empty(dVigAte) .and. ((dDatPro < dVigDe) .or. (dDatPro > dVigAte))) .or. ;
						( !Empty(dVigDe) .and. Empty(dVigAte) .and. dDatPro < dVigDe  ) .or.;
						( Empty(dVigDe) .and. !Empty(dVigAte) .and. dDatPro > dVigAte  )) .and. B42->B42_ATIVO == '1'

					AaDd(aRet,{B42->B42_CPADOC,;//01
					B42->B42_CODOPC,;//02
					B42->B42_TIPO,;//03
					B42->B42_VALCH,;//04
					B42->B42_VALFIX,;//05
					B42->B42_PRINCI,;//06
					B42->B42_VIGDE,;//07
					B42->B42_VIGATE,;//08
					Iif(B42->(FieldPos("B42_COMPAR")) > 0,B42->B42_COMPAR,""),;//09
					"B42",;
						lCritIt})//10

					lFound	:= .T.
				Endif
				B42->(DbSkip())
			Enddo
		Endif
	Endif


//-------------------------------------------------
// Proceimento pacote   (BLE)
//-------------------------------------------------
	If !lFound
		BLE->(DbSetOrder(1))
		If BLE->(MsSeek(xFilial("BLE")+cCodInt+cCodPad+cCodPro)) .AND. !lCritIt

			While !BLE->(Eof()) .and. xFilial("BLE")+cCodInt+cCodPad+cCodPro == BLE->(BLE_FILIAL+BLE_CODINT+BLE_CODPAD+BLE_CODPRO)

				dVigDe := BLE->BLE_VIGDE
				dVigAte:= BLE->BLE_VIGATE
				//-------------------------------------------------
				//| Indica se o eh intervalo valido											|
				//-------------------------------------------------
				If   !( ( !Empty(dVigDe) .and. !Empty(dVigAte) .and. ((dDatPro < dVigDe) .or. (dDatPro > dVigAte))) .or. ;
						( !Empty(dVigDe) .and. Empty(dVigAte) .and. dDatPro < dVigDe  ) .or.;
						( Empty(dVigDe) .and. !Empty(dVigAte) .and. dDatPro > dVigAte  ))  .and. BLE->BLE_ATIVO == '1'

					AaDd(aRet,{BLE->BLE_CPADOC,;//01
					BLE->BLE_CODOPC,;//02
					BLE->BLE_TIPO,;//03
					BLE->BLE_VALCH,;//04
					BLE->BLE_VALFIX,;//05
					BLE->BLE_PRINCI,;//06
					BLE->BLE_VIGDE,;//07
					BLE->BLE_VIGATE,;//08
					Iif(BLE->(FieldPos("BLE_COMPAR")) > 0,BLE->BLE_COMPAR,""),;//09
					"BLE",;//10
					lCritIt})//11

					lFound	:= .T.
				Endif
				BLE->(DbSkip())
			Enddo
		Else
			BLE->(DbSetOrder(2)) //BLE_FILIAL+BLE_CODINT+BLE_CPADOC+BLE_CODOPC
			If BLE->(MsSeek(xFilial("BLE")+cCodInt+cCodPad+cCodPro))

				While !BLE->(Eof()) .and. xFilial("BLE")+cCodInt+cCodPad+cCodPro == BLE->(BLE_FILIAL+BLE_CODINT+BLE_CPADOC+BLE_CODOPC)

					dVigDe := BLE->BLE_VIGDE
					dVigAte:= BLE->BLE_VIGATE
					//-------------------------------------------------
					//| Indica se o eh intervalo valido											|
					//-------------------------------------------------
					If   !( ( !Empty(dVigDe) .and. !Empty(dVigAte) .and. ((dDatPro < dVigDe) .or. (dDatPro > dVigAte))) .or. ;
							( !Empty(dVigDe) .and. Empty(dVigAte) .and. dDatPro < dVigDe  ) .or.;
							( Empty(dVigDe) .and. !Empty(dVigAte) .and. dDatPro > dVigAte  ))  .and. BLE->BLE_ATIVO == '1'
						lCritIt:=.T.
						AaDd(aRet,{BLE->BLE_CPADOC,;//01
						BLE->BLE_CODOPC,;//02
						BLE->BLE_TIPO,;//03
						BLE->BLE_VALCH,;//04
						BLE->BLE_VALFIX,;//05
						BLE->BLE_PRINCI,;//06
						BLE->BLE_VIGDE,;//07
						BLE->BLE_VIGATE,;//08
						Iif(BLE->(FieldPos("BLE_COMPAR")) > 0,BLE->BLE_COMPAR,""),;//09
						"BLE",;//10
						lCritIt})//11

						lFound	:= .T.
					Endif
					BLE->(DbSkip())
				Enddo
			Endif
		Endif

	Endif

	Eval(bRest)

//-------------------------------------------------
// Fim da Rotina
//-------------------------------------------------
Return aRet

/*/{Protheus.doc} PLSRETPORTE
Retorna o Porte do Procedimento
@type function
@author TOTVS
@since 09.10.07
@version 1.0
/*/
Function PLRETPORTE(cCodPad,cCodPro,cIntPad,cCodTab,dDatPro)
	Local cPorte	:= ""
	Local cUnidMed  := GetNewPar("MV_PLUNPOR","PPM")//Define a unidade de medida para pesquisar Porte
	Local cSQL      := ""

	DEFAULT cCodPad := ""
	DEFAULT cCodPro := ""
	DEFAULT cIntPad := PLSINTPAD()
	DEFAULT cCodTab := ""
	DEFAULT dDatPro := sTod("")

	cCodTab:=cIntPad+cCodTab
//-------------------------------------------------
// Efetua busca...TDE
//-------------------------------------------------
	cSQL := "SELECT BD4_CODPRO,BD4_CODIGO,BD4_PORMED FROM " + RetSqlName("BD4")
	cSQL += " WHERE BD4_FILIAL = '"+xFilial("BD4")+"' AND "
	cSQL += "BD4_CODTAB = '"+cCodTab+"' AND BD4_CDPADP = '"+cCodPad+"'AND BD4_CODPRO = '"+cCodPro+"' AND "
	cSQL += "BD4_CODIGO = '"+cUnidMed+"' AND ((BD4_VIGINI <> '' AND BD4_VIGFIM <> '' AND "
	cSQL += "BD4_VIGINI <= '"+dToS(dDatPro)+"' AND BD4_VIGFIM >= '"+dToS(dDatPro)+"') OR BD4_VIGINI = '' AND "
	cSQL += "BD4_VIGFIM = '') AND D_E_L_E_T_ <> '*' "

	PLSQuery(cSQL,"TrbPORTE")

	If !TrbPORTE->(Eof())
		cPorte:= TrbPORTE->BD4_PORMED
	Else
		cPorte:=""
	Endif

	If ExistBlock("PLRETPOR")
		cPorte := ExecBlock("PLRETPOR",.F.,.F.,{cCodPad,cCodPro,cIntPad,cCodTab,dDatPro,cPorte})
	Endif

	TrbPORTE->(DbCloseArea())

//Abrir uma area para evitar erro de area not exist
	DbSelectArea("BR8")

Return (cPorte)

/*/{Protheus.doc} PLSPARCOP
Parcelamento de Co-Participação
@type function
@author TOTVS
@since 02.01.08
@version 1.0
/*/
Function PLSPARCOP(cTipo,cNextFase,cChaveGui,cMatricUsr)
	LOCAL nI			:= 0
	LOCAL cCodLanBSQ	:= ""
	LOCAL nVlrParcela	:= 0
	LOCAL cMesAux		:= ""
	LOCAL cAnoAux		:= ""
	LOCAL cCodSeq		:= ""
	Local cSql			:= ""
	Local _nH
	Local aNivel		:= {}
	Local cAnoTel 		:= Space(TamSX3("BD5_ANOPAG")[1])	//Pega o tamanho do campo mes da tabela BD5
	Local cMesTel 		:= Space(TamSX3("BD5_MESPAG")[1])	//Pega o tamanho do cmapo ano da tabela BD5
	Local lGuiaTel		:= Iif(IsInCallStack("PLSA500FAS") .Or. IsInCallStack("PLSA500ACT"), .T., .F.)

	aNivel := PLSRETNCB(SubStr(cMatricUsr,1,4),SubStr(cMatricUsr,5,4),SubStr(cMatricUsr,9,6),Nil)

// fase pronta
	If cNextFase == PRONTA
	//-------------------------------------------------
	// Pesquisa o codigo do tipo de deb/cred relacionado ao lanc. de
	// faturamento de parcelamento de Co-Participação (181)...
	//-------------------------------------------------
		cSql := "SELECT BSP_CODSER FROM "+RetSqlName("BSP")+" WHERE BSP_FILIAL = '"+xFilial("BSQ")+"' "
		cSql += "AND BSP_CODLAN = '181' "
		cSql += "AND D_E_L_E_T_ = ' ' "
		PlsQuery(cSql, "TRBBSP")

		TRBBSP->( dbGotop() )
		cCodLanBSQ := TRBBSP->BSP_CODSER

   	//-------------------------------------------------
	// Fecha area de trabalho temporaria...
	//-------------------------------------------------
		TRBBSP->(dbClosearea())

		If Existblock("PL720PCO")
			ExecBlock("PL720PCO",.F.,.F.)
		EndIf

		nVlrParcela:= Round(BD5->BD5_VLRPF/BD5->BD5_NPARCE,2)

		cAnoAux	:=	BD5->BD5_ANOPAG
		cMesAux	:=	BD5->BD5_MESPAG

		_nH := PLSAbreSem("PL720DB.SMF")

	//-------------------------------------------------
	//Abre janela para digitacao de mes e ano auxiliar,
	//apenas se for mudanca de fase da guia.
	//-------------------------------------------------
		cMesTel	:= BD5->BD5_MESPAG
		cAnoTel	:= BD5->BD5_ANOPAG

		If lGuiaTel
			DEFINE MSDIALOG oDlgDT TITLE STR0120 FROM 0,0 TO 120,230 PIXEL	//"Data Inicial Lançamento"
			@ 010,002 Say STR0121 Size 030, 009 PIXEL COLOR CLR_BLUE				//"Mês Auxiliar: "
			@ 010,055 MSGet oEdit1 var cMesTel Picture "@!" Size 008, 009 OF oDlgDT PIXEL COLOR CLR_BLACK
			@ 025,002 Say STR0122 Size 030, 009 PIXEL COLOR CLR_BLUE				//"Ano Auxiliar: "
			@ 025,055 MSGet oEdit2 var cAnoTel Picture "@!" Size 015, 009 OF oDlgDT PIXEL COLOR CLR_BLACK
			oBtn1 := tButton():New(040,55,STR0123,,{|| lOk := PlsDTOK(cMesAux,cMesTel,cAnoAux,cAnoTel), Iif(lOk, oDlgDT:End(), MsgStop(STR0125))},048,014,,,,.T.)  //"Confirmar"###"Verifique as informações digitadas."
			ACTIVATE MSDIALOG oDlgDT CENTERED

			cAnoAux := cAnoTel
			cMesAux := cMesTel
		EndIf

		For nI:= 1 to BD5->BD5_NPARCE

			cCodSeq := PLSA625Cd("BSQ_CODSEQ","BSQ",1,"D_E_L_E_T_"," ")

			BSQ->(Reclock("BSQ",.T.))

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
			BSQ->BSQ_TIPO   := Posicione("BSP",1,XFILIAL("BSP")+cCodLanBSQ,"BSP_TIPSER")
			BSQ->BSQ_CODLAN := cCodLanBSQ
			BSQ->BSQ_VALOR  := nVlrParcela
			BSQ->BSQ_GUIA   := cChaveGui
			BSQ->BSQ_ANO    := cAnoAux
			BSQ->BSQ_MES    := cMesAux
			BSQ->BSQ_NPARCE := alltrim(strzero(nI,2))
			BSQ->BSQ_COBNIV	:= IIf(aNivel[1],aNivel[5],"")
			BSQ->BSQ_AUTOMA	:= "1"
			BSQ->BSQ_OBS	:= STR0124

			BSQ->(MsUnlock())

			If cMesAux == "12"
				cMesAux := "01"
				cAnoAux := alltrim(Str(Val(cAnoAux)+1))
			Else
				cMesAux := StrZero(Val(cMesAux)+1,2)
			Endif

		Next nI

		PLSFechaSem(_nH,"PL720DB.SMF")
		If GetNewPar("MV_PLSGCGP","0") == "1"
		// para não gerar co participação no BDH
			cSql := "UPDATE "+RETSQLNAME("BD6")+" SET BD6_BLOCPA = '1',BD6_VLRPF=0 WHERE "
			cSql += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
			cSql += "BD6_CODOPE = '"+BD5->BD5_CODOPE+"' AND "
			cSql += "BD6_CODLDP = '"+BD5->BD5_CODLDP+"' AND "
			cSql += "BD6_CODPEG = '"+BD5->BD5_CODPEG+"' AND "
			cSql += "BD6_NUMERO = '"+BD5->BD5_NUMERO+"' AND "
			cSql += "BD6_ORIMOV = '"+BD5->BD5_ORIMOV+"' AND "
			cSql += "D_E_L_E_T_ = ' '"
			TCSQLExec(cSql)
		EndIf

// QUANDO FOR RETORNAR A FASE
	ElseIf cTipo == RETORNAFASE .and. cNextFase == DIGITACAO
    //Deleta os debitos de parcelamento da guia criados no BSQ
		cSql := "UPDATE "+RETSQLNAME("BSQ")+" SET D_E_L_E_T_ = '*' "
		cSql += "WHERE BSQ_FILIAL='"+xFilial("BSQ")+"' AND "
		cSql += "BSQ_GUIA = '"+cChaveGui+"' AND "
		cSql += "D_E_L_E_T_ = ' '"
		TCSQLEXEC(cSql)

    // para gerar co participação no BDH
		cSql := "UPDATE "+RETSQLNAME("BD6")+" SET BD6_BLOCPA = '0' WHERE "
		cSql += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
		cSql += "BD6_CODOPE = '"+BD5->BD5_CODOPE+"' AND "
		cSql += "BD6_CODLDP = '"+BD5->BD5_CODLDP+"' AND "
		cSql += "BD6_CODPEG = '"+BD5->BD5_CODPEG+"' AND "
		cSql += "BD6_NUMERO = '"+BD5->BD5_NUMERO+"' AND "
		cSql += "BD6_ORIMOV = '"+BD5->BD5_ORIMOV+"' AND "
		cSql += "D_E_L_E_T_ = ' '"
		TCSQLExec(cSql)
	Endif

Return

/*/{Protheus.doc} PLSVALPARC
Validação de Parcelamento de Co-Participação
@type function
@author TOTVS
@since 02.01.08
@version 1.0
/*/
Function PLSVALPARC(aRetCom,lValido,cLocalExec)

	Local nCount      := 0
	Local aDados      := {}
	Local cCodLanBSQ  := ""
	Local cSql        := ""
	Local nI          := 0
	Local nVlMinPar   := getnewpar("MV_PLVLMPA",10)

//-------------------------------------------------
// Pesquisa o codigo do tipo de deb/cred relacionado ao lanc. de
// faturamento de parcelamento de Co-Participação (181)...
//-------------------------------------------------
	cSql := "SELECT BSP_CODSER FROM "+RetSqlName("BSP")+" WHERE BSP_FILIAL = '"+xFilial("BSQ")+"' "
	cSql += "AND BSP_CODLAN = '181' "
	cSql += "AND D_E_L_E_T_ = ' ' "
	PlsQuery(cSql, "TRBBSP")

//-------------------------------------------------
// Conta os registros obtidos... permitido no maximo 1 registro...
//-------------------------------------------------
	TRBBSP->( dbEval({|| nCount ++ }) )

//-------------------------------------------------
// Verifica se o retorno eh valido...
//-------------------------------------------------
	If nCount == 0
		PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec)
		aadd(aRetCom,{{__aCdCri032[1],STR0103,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,"","","",""}}) //"Não existe cadastrado nenhum TIPO DE LANC. DE DÉBITO relacionado ao código '181' referente DÉBITO, para gerar o Parcelamento de Co-Participação."
		lValido := .F.
	ElseIf nCount > 1
		PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec)
		aadd(aRetCom,{{__aCdCri032[1],STR0104,"",BCT->BCT_NIVEL,BCT->BCT_TIPO,"","","",""}}) //"Existe mais de um TIPO DE LANC. DE DÉBITO relacionado ao código '181'referente DÉBITO, para gerar o Parcelamento de Co-Participação."
		lValido := .F.
	Endif
//-------------------------------------------------
// Fecha area de trabalho temporaria...
//-------------------------------------------------
	TRBBSP->(dbClosearea())

	If Round(BD5->BD5_VLRPF/BD5->BD5_NPARCE,2) < nVlMinPar
		PLSPOSGLO(PLSINTPAD(),__aCdCri032[1],__aCdCri032[2],cLocalExec)
		aadd(aRetCom,{{__aCdCri032[1],STR0105+"   "+ Alltrim(Str(nVlMinPar,17,2))+"   "+STR0106+"   "+Alltrim(Str(Round(BD5->BD5_VLRPF/BD5->BD5_NPARCE,2))),"",BCT->BCT_NIVEL,BCT->BCT_TIPO,"","","",""}}) //"O Valor da parcela de Co-Participação gerada é inferior ao valor minino informado no parametro MV_PLVLMPA que indica"###"e o valor das parcelas é de"
		lValido := .F.
	Endif
//para evitar erro de área já em uso.
	dbSelectArea("BD5")

Return (aRetCom)

/*/{Protheus.doc} PLSVLDPARC
Valid Num Parcela de Co-Participação
@type function
@author TOTVS
@since 08.01.08
@version 1.0
/*/
Function PLSVLDPARC(cNumParc)

	Local lRet     := .T.
	Local nMaxPar  := getnewpar("MV_PLNMADI",8)

	If cNumParc > nMaxPar
		MsgStop(STR0107+"   "+Alltrim(Str(nMaxPar,2))+"   "+STR0108+"   "+Alltrim(Str(cNumParc))) //"A quantidade de parcela supera o limite informado no parametro MV_PLNMADI que indica"###"e o campo Número de parcelas está com"
		lRet := .F.
	Endif

Return(lRet)

/*/{Protheus.doc} PL720BOk
@type function
@author Daher
@since 08.01.08
@version 1.0
/*/
Function PL720BOk()
	LOCAL lRet := .T.
	LOCAL cAliIte := "BD6"

//-------------------------------------------------
//Verifica se tem dente a ser informado
//-------------------------------------------------
	If Type("M->"+cAliIte+"_CODPAD") <> "U" .And. Type("M->"+cAliIte+"_CODPRO") <> "U" .And. Type("M->"+cAliIte+"_DENREG") <> "U"
		B05->( DbSetORder(1) )//B05_FILIAL + B05_CODPAD + B05_CODPSA + B05_CODIGO + B05_TIPO
		If B05->( MsSeek( xFilial("B05")+&("M->"+cAliIte+"_CODPAD")+&("M->"+cAliIte+"_CODPRO") ) ) .And. Empty( &("M->"+cAliIte+"_DENREG") )
			MsgStop(STR0115) //"Será necessário informar o dente/região para este procedimento."
			lRet := .F.
		EndIf
	EndIf
//-------------------------------------------------
//Verifica se tem face a ser informado
//-------------------------------------------------
	If Type("M->"+cAliIte+"_CODPAD") <> "U" .And. Type("M->"+cAliIte+"_DENREG") <> "U" ;
			.And. Type("M->"+cAliIte+"_FADENT") <> "U"
		BYL->(DbSetOrder(1))
		If BYL->(MsSeek(xFilial("BYL")+&("M->"+cAliIte+"_CODPAD")+&("M->"+cAliIte+"_CODPRO")+&("M->"+cAliIte+"_DENREG"))) .and. Empty(&("M->"+cAliIte+"_FADENT"))
			MsgStop(STR0112)//"Será necessário informar a(s) face(s) dentária(s) para este procedimento."
			lRet := .F.
		Endif
	Endif

Return lRet

/*/{Protheus.doc} LancFtCpo
@type function
@author TOTVS
@since 08.01.08
@version 1.0
/*/
Function LancFtCpo(nFuncao)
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

	If nFuncao == 1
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
	Elseif nFuncao == 2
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
	Elseif nFuncao == 3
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
	Elseif nFuncao == 4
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
	Endif

Return(aRet)

/*/{Protheus.doc} PlRtLBXZ
@type function
@author Daher
@since 08.01.08
@version 1.0
/*/
Function PlRtLBXZ()
	LOCAL cSQL     := ""
	LOCAL cFilBXZ  := xFilial("BXZ")

//tratamento de performance
// o reccount nao faz acesso ao banco de dados..
	__aLanBXZ := {}
	If Len(__aLanBXZ) != BXZ->(Reccount())

	//propositalmente neste ponto nao trata a filial nem d_e_l_e_t_, para efeito de otimizacao
	//visto que o reccount() nao considera filial nem d_e_l_e_t_
	//o tratamento da filial e do d_e_l_e_t_ vai ser lah embaixo
		cSQL := "SELECT BXZ_CODOPE,BXZ_CODLAN,BXZ_CODLOC,BXZ_CODPAD,"
		cSQL += "BXZ_CODPSA,BXZ_CODPRO,BXZ_VERPRO,BXZ_SUBCON,BXZ_TIPSER,"
		cSQL += "D_E_L_E_T_ del,BXZ_FILIAL fil FROM "+RetSqlName("BXZ")
		cSQL := ChangeQuery(cSQL)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"PLSBUSBXZ",.F.,.T.)
		PLSBUSBXZ->(DBEval( { | | aadd(__aLanBXZ, {BXZ_CODOPE,BXZ_CODLAN,BXZ_CODLOC,;
			BXZ_CODPAD,BXZ_CODPSA,BXZ_CODPRO,;
			BXZ_VERPRO,BXZ_SUBCON,;
			del,fil,BXZ_TIPSER}) }))

		PLSBUSBXZ->(DBEval( { | | aadd(__aLanFil, {BXZ_CODOPE,BXZ_CODLAN,BXZ_CODLOC,;
			BXZ_CODPAD,BXZ_CODPSA,BXZ_CODPRO,;
			BXZ_VERPRO,BXZ_SUBCON,;
			del,fil,BXZ_TIPSER})}, {|| Empty(del) .and. fil == cFilBXZ} ))

		PLSBUSBXZ->(DbCloseArea())
	Endif

Return __aLanFil

/*/{Protheus.doc} PLSGRVHORE
Gravacao
@type function
@author TOTVS
@since 12.03.10
@version 1.0
/*/
Function PLSGRVHORE(cNumPeg,cLocalExec,cTipoGrv,dDatPro,cHora,aItens,aUnMed,cOrimov,;
		cOpeMov,cMatric,cCodPSol,cCodPExe,cNumImp,cTipPre,cCodRda,cCodLDP,;
		cTipo,cCodLoc,cCodEsp,cTipGui,cCid,nQtNasV,nQtNasM,nQtNasP,nQtObtP,nQtObAR,cTipFat,;
		cCidObt,cNrdCob,cObtMul,cTipAlt,cNrdCnv,cLotGui,cArqImp,cNFSS,cNumLib,aTipPart)

	LOCAL nFor			:= 0
	LOCAL nPos			:= 0
	LOCAL nI			:= 1
	LOCAL nForCpo 		:= 1
	LOCAL nForY 		:= 1
	LOCAL cSeqMov 		:= ""
	LOCAL cCodPad 		:= ""
	LOCAL cCodPro 		:= ""
	LOCAL cDescri		:= ""
	LOCAL nQtdSol 		:= ""
	LOCAL nQtdAut 		:= ""
	LOCAL cHorIni 		:= ""
	LOCAL cHorFim 		:= ""
	LOCAL dDtProIte		:= ""
	LOCAL nVlrApr		:= ""
	LOCAL cDente  		:= ""
	LOCAL cFace   		:= ""
	LOCAL cAliasPLS		:= "BE4"
	LOCAL lNCir	 		:= .F.
	LOCAL lRet			:= .T.

	DEFAULT dDatPro 	:= CToD('')
	DEFAULT cHora       := ""
	DEFAULT aUnMed      := PLSXBKC()

	BE4->( DbsetOrder(1) )
	If BE4->( MsSeek( xFilial(cAliasPLS)+cNumPeg ) )//pesquiso a solicitacao

		If alltrim(cTipFat) == 'P' //se for faturamento parcial eu crio uma nova gih vinculada a gih principal

			PLSICM(cOpeMov,cMatric,cTipoGrv,cLocalExec,cCodPSol,cCodPExe,dDatPro,cHora,cNumImp,cCodRda,;
				cCodLDP,cTipo,cCodLoc,cCodEsp,cTipGui,cCid,nQtNasV,nQtNasM,nQtNasP,nQtObtP,nQtObAR,cTipFat,;
				cCidObt,cNrdCob,cObtMul,cTipAlt,cNrdCnv,cLotGui,aItens,cArqImp,cNumLib,aTipPart,;
				"BE4",.F.,'2')

			return lRet
		Endif


    //operadoras querem carregar todos eventos das internações independente do que existe na solicitação
		If GetNewPar("MV_PDELBDS",'1') == '1'
			cChaveGui := xFilial(cAliasPLS)+cNumPeg+cOrimov
			cSQL := "SELECT R_E_C_N_O_ REC FROM "+RetSqlName("BD6")+" WHERE "
			cSQL += "BD6_FILIAL = '"+xFilial(cAliasPLS)+"' AND "
			cSQL += "BD6_CODOPE = '"+&(cAliasPLS+"->"+cAliasPLS+"_CODOPE")+"' AND "
			cSQL += "BD6_CODLDP = '"+&(cAliasPLS+"->"+cAliasPLS+"_CODLDP")+"' AND "
			cSQL += "BD6_CODPEG = '"+&(cAliasPLS+"->"+cAliasPLS+"_CODPEG")+"' AND "
			cSQL += "BD6_NUMERO = '"+&(cAliasPLS+"->"+cAliasPLS+"_NUMERO")+"' AND "
			cSQL += "BD6_ORIMOV = '"+&(cAliasPLS+"->"+cAliasPLS+"_ORIMOV")+"' AND "
			cSQL += "D_E_L_E_T_ <> '*' "
			PLSQuery(cSQL,"Trb")

			while ! Trb->(Eof())

				BD6->(DbGoTo(Trb->(REC)))
				BD7->(DbSetOrder(1))
				While BD7->(MsSeek(xFilial("BD6")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
					BD7->(Reclock("BD7",.F.))
					BD7->(DbDelete())
					BD7->(MsUnlock())
				Enddo
				BD6->(Reclock("BD6",.F.))
				BD6->(DbDelete())
				BD6->(MsUnlock())

				Trb->(DbSkip())
			Enddo
			Trb->(DbCloseArea())
		Endif

		For nFor := 1 To Len(aItens)

			cSeqMov 	:= PLSRETDAD(aItens[nFor],"SEQMOV")
			cCodPad 	:= PLSRETDAD(aItens[nFor],"CODPAD")
			cCodPro 	:= PLSRETDAD(aItens[nFor],"CODPRO")
			cDescri		:= PLSRETDAD(aItens[nFor],"DESCRI","")
			nQtdSol 	:= PLSRETDAD(aItens[nFor],"QTD",0)
			nQtdAut 	:= PLSRETDAD(aItens[nFor],"QTDAUT",0)
			cHorIni 	:= PLSRETDAD(aItens[nFor],"HORINI",cHora)
			cHorFim 	:= PLSRETDAD(aItens[nFor],"HORFIM",cHora)
			dDtProIte	:= PLSRETDAD(aItens[nFor],"DATPRO",dDatPro)
			nVlrApr		:= PLSRETDAD(aItens[nFor],"VLRAPR",0)
			nVlrApr		:= PLSRETDAD(aItens[nFor],"VLRAPR",nVlrApr)
			aTpPIte		:= PLSRETDAD(aItens[nFor],"ATPPAR",{})

			BR8->( DbSetOrder(1) )
			BR8->( MsSeek(xFilial("BR8")+cCodPad+cCodPro) )
			aCpoNiv := PLSUpCpoNv(cCodPad,cCodPro,"BD6")

			BD6->( RecLock("BD6",.T.) )

			For nForY := 1 To Len(aCpoNiv)
				&(aCpoNiv[nForY,1]) := (aCpoNiv[nForY,2])
			Next

			BD6->BD6_FILIAL := xFilial("BD6")
			BD6->BD6_SEQUEN := cSeqMov
			BD6->BD6_CODPAD := cCodPad
			BD6->BD6_CODPRO := cCodPro
			BD6->BD6_DESPRO := cDescri
			BD6->BD6_NIVEL  := BR8->BR8_NIVEL

			BD6->BD6_DATPRO := dDtProIte
			BD6->BD6_QTDPRO := nQtdAut
			BD6->BD6_QTDAPR := nQtdAut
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

			For nForCpo := 1 To Len(aCposPad)
				cMacro := ( "BD6->BD6_" + Subs( aCposPad[nForCpo,1],5,10 ) )

				If Type(cMacro) <> "U" .And. !(AllTrim("BD6_" + Subs(aCposPad[nForCpo,1],5,10) ) $ "BD6_DATPRO,BD6_HORPRO,BD6_CNPJED,BD6_VLRAPR,BD6_VLRPAG,BD6_VLRGLO,BD6_TPRDAE,BD6_QTDAPR,BD6_TIPUSR,BD6_RDAEDI,BD6_NOMEDI,BD6_TRDAED,BD6_RPEDI,BD6_ESPEDI,BD6_VLRMAN,BD6_VLRBPR")

					cCampoOri := (cAlias)->&( cAlias + "_" + Subs( aCposPad[nForCpo,1],5,10) )
					&(cMacro) := cCampoOri
				EndIf
			Next

			aCodTab := PLSRETTAB(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_DATPRO,;
				BD6->BD6_CODOPE,BD6->BD6_CODRDA,BD6->BD6_CODESP,BD6->BD6_SUBESP,BD6->(BD6_CODLOC+BD6_LOCAL),;
				BD6->BD6_DATPRO,"1",BD6->BD6_OPEORI,BD6->BD6_CODPLA,"2","1",nil,IIF(!Empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(BD6->BD6_TIPGUI==G_REEMBOLSO),nil,nil,nil,nil,nil,nil, nil,BD6->BD6_CODEMP,BD6->BD6_ANOPAG,BD6->BD6_MESPAG)

			If aCodTab[1]
				BD6->BD6_CODTAB := aCodTab[3]
				BD6->BD6_ALIATB := aCodTab[4]
			EndIf
			If !Empty(cHorIni)
				BD6->BD6_HORPRO := cHorIni
			EndIf
			If !Empty(cHorFim)
				BD6->BD6_HORFIM := cHorFim
			EndIf
			BD6->BD6_CONMUS := '0'//desconsidero a guia para tratamento de qtd x periodicidade
			BD6->( MsUnLock() )

			PLS720IBD7('',BD6->BD6_VLPGMA,BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD6->BD6_CODTAB,BD6->BD6_CODOPE,BD6->BD6_CODRDA,;
				BD6->BD6_REGEXE,BD6->BD6_SIGEXE,BD6->BD6_ESTEXE,BD6->BD6_CDPFRE,BD6->BD6_CODESP,BD6->(BD6_CODLOC+BD6_LOCAL),"1",BD6->BD6_SEQUEN,;
				BD6->BD6_ORIMOV,BD6->BD6_TIPGUI,BD6->BD6_DATPRO,NIL,NIL,NIL,NIL,NIL,NIL,NIL,NIL)

		Next
	Endif

	If lResInt
		BD7->(DbSetOrder(1))//BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODUNM+BD7_NLANC
		BD6->(DbSetOrder(1))//BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO
		BKC->(DbSetOrder(1))//BKC_FILIAL+BKC_CODIGO+BKC_CODOPE+BKC_CODPAR
		If BD7->(DbSeek(xFilial("BD7")+cNumPeg))
			While BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO) == xFilial("BD7")+cNumPeg .And. !BD7->(Eof())
				BR8->(dbSetOrder(1))
				BR8->(dbSeek(xFilial("BR8")+BD7->(BD7_CODPAD+BD7_CODPRO)))
				If Empty(BD7->BD7_CODTPA) .And. BKC->(DbSeek(xFilial("BKC")+BD7->BD7_CODUNM+PlsIntPad())) .And. !BR8->BR8_TPPROC$"1/2"
					BD7->( RecLock("BD7",.F.) )
					BD7->BD7_CODTPA := BKC->BKC_CODPAR
					BD7->BD7_BLOPAG := "1"
					BD7->BD7_MOTBLO := __aCdCri169[1]
					BD7->BD7_DESBLO := PLSBCTDESC()
					BD7->( MsUnLock() )
				ElseIf BD7->BD7_BLOPAG <> "1"
					BD7->( RecLock("BD7",.F.) )
					BD7->BD7_MOTBLO := ""
					BD7->BD7_DESBLO := ""
					BD7->( MsUnLock() )
				Endif
				BD7->(DbSkip())
			EndDo
		Endif

	//-------------------------------------------------
	// Limpa descricao e motivo de bloqueio BD6
	//-------------------------------------------------
		If BD6->(DbSeek(xFilial("BD6")+cNumPeg))
			While BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO) == xFilial("BD6")+cNumPeg .And. !BD6->(Eof())
				If BD6->BD6_BLOCPA <> '1'
					BD6->( RecLock("BD6",.F.) )
					BD6->BD6_MOTBPF := ""
					BD6->BD6_DESBPF := ""
					BD6->( MsUnLock() )
				EndIf
				If BD6->BD6_BLOPAG <> '1'
					BD6->( RecLock("BD6",.F.) )
					BD6->BD6_MOTBPG := ""
					BD6->BD6_DESBPG := ""
					BD6->( MsUnLock() )
				EndIf

				BD6->(DbSkip())
			EndDo
		EndIf
	Endif

//-------------------------------------------------
// Define participacao no bd7
//-------------------------------------------------
Return(lRet)

/*/{Protheus.doc} PLSPARBD7
@type function
@author TOTVS
@since 17.07.08
@version 1.0
/*/
Function PLSPARBD7(cChave,aUnMed,aTpPIte,cLocalExec,cTipoGrv,lNCir,lBloq,cNumGui)
	LOCAL nI 		:= 0
	LOCAL cCodPar  	:= ""
	LOCAL cCodRPar 	:= ""
	LOCAL cNomRPar 	:= ""
	LOCAL cCrmRPar 	:= ""
	LOCAL cSlgRPar 	:= ""
	LOCAL cEstRPar 	:= ""
	LOCAL cNomEPar 	:= ""
	Local aAreaBAU	:= {}
	Local lAtuRDA		:= .F.
	DEFAULT lBloq	:= .F.
	DEFAULT lNCir	:= .F.
	DEFAULT cNumGui := .F.

//-------------------------------------------------
// Posiciona no bd7
//-------------------------------------------------
	BD7->( DbSetOrder(1) ) //BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_SEQUEN + BD7_CODUNM + BD7_NLANC
	If BD7->( MsSeek( xFilial("BD7")+cChave ) )
		While !BD7->( Eof() ) .And. xFilial("BD7")+cChave == BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
		//-------------------------------------------------
		// Monta informacao da rda, executante e participacao
		//-------------------------------------------------
			If Len(aTpPIte) > 0
				For nI:=1 To Len(aTpPIte)
					If aTpPIte[nI,8] .Or. lNCir
						If Ascan( aUnMed,{ |x| x[1] == AllTrim(BD7->BD7_CODUNM)+AllTrim(aTpPIte[nI,1]) } ) > 0 .Or. (lNCir .And. !aTpPIte[nI,8])
							cCodPar  		:= AllTrim(aTpPIte[nI,1])
							cCodRPar 		:= aTpPIte[nI,2]
							cNomRPar 		:= aTpPIte[nI,3]
							cSlgRPar 		:= aTpPIte[nI,5]
							cCrmRPar 		:= aTpPIte[nI,4]
							cEstRPar 	  	:= aTpPIte[nI,6]
							cNomEPar 	  	:= aTpPIte[nI,7]
							aTpPIte[nI,8]	:= .F.
							Exit
						EndIf
					EndIf
				Next
			EndIf
		//-------------------------------------------------
		// Se tem participacao atualiza o bd7
		//-------------------------------------------------
			If !Empty(cCodPar)
			//-------------------------------------------------
			// Para definicao do pagamento do medico
			//-------------------------------------------------
				If Empty(BD7->BD7_CODTPA) .Or. AllTrim(BD7->BD7_CODTPA) == "0"
					BD7->( RecLock("BD7",.F.) )
					BD7->BD7_CODTPA := cCodPar
					
					If !(Len(AllTrim(cCodRPar)) > TamSX3("BAU_CODIGO")[1])
						aAreaBAU := BAU->(GetArea())
						BAU->(dbsetOrder(1))
						if BAU->(MsSeek(xFilial("BAU")+cCodRPar))
							lAtuRDA := .T.
						EndIf
						Restarea(aAreaBAU)
					EndIf
					
					If !Empty(cCodRPar)
						If lAtuRDA
							BD7->BD7_CODRDA := cCodRPar
							BD7->BD7_NOMRDA := cNomRPar
						EndIf
						BD7->BD7_SIGLA  := cSlgRPar
						BD7->BD7_REGPRE := cCrmRPar
						BD7->BD7_ESTPRE := cEstRPar
						BD7->BD7_NOMPRE := cNomEPar
					EndIf
					//-----------------------------------------------
					// Bloqueia a composicao do procedimento que tem equipe mais nao teve a participacaio definida na equipe
					//-----------------------------------------------
					If lBloq
						If Len(aTpPIte)>0 .And. cCodPar == "0" .And. PLSPOSGLO(PLSINTPAD(),__aCdCri169[1],__aCdCri169[2],cLocalExec,,cTipoGrv) .And. PLSCHKCRI( {'BAU',cCodRPar,__aCdCri169[1]} )
							BD7->BD7_BLOPAG := "1"
							BD7->BD7_MOTBLO := __aCdCri169[1]
							BD7->BD7_DESBLO := PLSBCTDESC()
						EndIf
					EndIf
					BD7->( MsUnLock() )
				EndIf
			EndIf
			cCodPar  := ""
			cCodRPar := ""
			cCrmRPar := ""
			cSlgRPar := ""
			cEstRPar := ""
			cNomRPar := ""
			cNomEPar := ""
			BD7->( DbSkip() )
		EndDo
	EndIf
//-------------------------------------------------
// Fim da rotina...
//-------------------------------------------------
Return

/*/{Protheus.doc} PlRetPerGl
@type function
@author TOTVS
@since 29.06.11
@version 1.0
/*/
Function PlRetPerGl(aItensGlo)
	LOCAL aArea			:= GetArea()
	LOCAL nI 			:= 0
	LOCAL nPercGlo 		:= 0

	DEFAULT aItensGlo 	:= {}

//-------------------------------------------------
// Pego a participacao
//-------------------------------------------------
	If Empty(BD7->BD7_CODTPA)
		cGrauPa := PLSGrauUM(BD6->BD6_CODPAD,BD6->BD6_CODPRO,BD7->BD7_CODUNM,BD6->BD6_DATPRO,"2")[2]
	Else
		cGrauPa := BD7->BD7_CODTPA
	EndIf
//-------------------------------------------------
// Analiso as glosas
//-------------------------------------------------
	For nI := 1 to Len(aItensGlo)

		If Len(aItensGlo[nI]) >= 9 .And. (aItensGlo[nI,3]+aItensGlo[nI,2] != 0) .And. aItensGlo[nI,11]=='1'
		//-------------------------------------------------
		// Mesma sequencia e foi analisado pela critica
		//-------------------------------------------------
			If aItensGlo[nI,1] == BD6->BD6_SEQUEN .And. aItensGlo[nI,8] == "2" .And. ( (aItensGlo[nI,9] == cGrauPa) .Or. Empty(aItensGlo[nI,9]) )
			//-------------------------------------------------
			// aItensGlo[nI,3] = Valor da Glosa
			// aItensGlo[nI,2] = Valor da Pago
			// aItensGlo[nI,9] = Participacao
			//-------------------------------------------------
				If Empty(aItensGlo[nI,9])
					nPercGlo += (aItensGlo[nI,3]*100)/(aItensGlo[nI,2]+aItensGlo[nI,3])
				Else
					nPercGlo += (aItensGlo[nI,3]*100)/BD7->BD7_VLRMAN
				EndIf

				If nPercGlo >= 100
					nPercGlo := 100
					Exit
				EndIf
			EndIf
		EndIf
	Next nI
	RestArea(aArea)

//-------------------------------------------------
// Fim da Rotina
//-------------------------------------------------
Return nPercGlo

/*/{Protheus.doc} PlsDTOK
Valida o mes e ano digitado para geracao do debito/credito com parcelamento de co-participacao.
@type function
@author TOTVS
@since 12/07/10
@version 1.0
/*/
Static Function PlsDTOK(cMesAux,cMesTel,cAnoAux,cAnoTel)
	Local lRet := .T.

	If cMesTel < cMesAux .And. cAnoTel <= cAnoAux
		lRet := .F.
	EndIf

	If cAnoTel < cAnoAux
		lRet := .F.
	EndIf

	If !cMesTel $ ('01/02/03/04/05/06/07/08/09/10/11/12')
		lRet := .F.
	EndIf

	If Empty(cMesTel) .Or. Empty(cAnoTel)
		lRet := .F.
	EndIf

Return(lRet)

/*/{Protheus.doc} PLSB47BD7
Grava BD7 em funcao da matriz
@type function
@author TOTVS
@since 19/08/11
@version 1.0
/*/
Static Function PLSB47BD7(aHeadB47,aColsB47,cChvProc)
	LOCAL aArea     	:= GetArea()
	LOCAL nForCpo 	:= 1
	LOCAL nForHea	:= 1
	LOCAL cMacro	:= ""
	LOCAL nPosLanc:= aScan(aHeadB47,{|x| alltrim(x[2]) == "B47_NLANC"})

	Default cChvProc := ""

	BD7->(dbSetOrder(2))//BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_CODPAD + BD7_CODPRO + BD7_CODUNM + BD7_NLANC
//-------------------------------------------------
// Grava os BD7 com base nos B47
//-------------------------------------------------
	For nForCpo := 1 To Len(aColsB47)

		If !aColsB47[nForCpo][Len(aColsB47[nForCpo])] .And. !Empty(aColsB47[nForCpo,2]) .And. !BD7->(msSeek(BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_CODPAD+BD6_CODPRO+aColsB47[nForCpo,2]+aColsB47[nForCpo,nPosLanc])))

			If !Empty(cChvProc)

				nPosCodPad := aScan(aHeadB47,{|x| x[2] == "B47_CODPAD"})
				nPosCodPro := aScan(aHeadB47,{|x| x[2] == "B47_CODPRO"})

				If AllTrim(cChvProc) != AllTrim(aColsB47[nForCpo,nPosCodPad])+AllTrim(aColsB47[nForCpo,nPosCodPro])
					Loop
				EndIf

			EndIf

			BD7->( RecLock("BD7",.T.) )
			//-------------------------------------------------
			// Compatibiliza campos identicos da acols
			//-------------------------------------------------
			For nForHea := 1 To Len(aHeadB47)

				cMacro  := StrTran("B47->"+aHeadB47[nForHea][2],"B47","BD7")

				If BD7->(FieldPos(StrTran(aHeadB47[nForHea][2],"B47","BD7"))) > 0
					&cMacro := aColsB47[nForCpo][nForHea]
				Endif
			Next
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
			BD7->BD7_LOCATE := BD6->BD6_CODLOC+BD6->BD6_LOCAL
			BD7->BD7_LIBERA := BD6->BD6_LIBERA 
			//-------------------------------------------------
			// Informacao do Profissional Executante
			//-------------------------------------------------
			If !Empty(BD6->BD6_CDPFRE)
				BD7->BD7_SIGLA  := BD6->BD6_SIGEXE
				BD7->BD7_REGPRE := BD6->BD6_REGEXE
				BD7->BD7_ESTPRE := BD6->BD6_ESTEXE

				BD7->BD7_NOMPRE := BR8->( Posicione("BB0",1,xFilial("BB0")+BD6->BD6_CDPFRE,"BB0_NOME") )
			EndIf
			BD7->BD7_CDPFPR := BD6->BD6_CDPFRE
			BD7->( MsUnlock() )
			BD7->(ConfirmSX8())
		Endif
	Next

	RestArea(aArea)
//-------------------------------------------------
// Fim da Rotina
//-------------------------------------------------
Return

/*/{Protheus.doc} PlRetAlias
Retorna o Alias com base no tipo de guia
@type function
@author TOTVS
@since 08/08/13
@version 1.0
/*/
Function PlRetAlias(cCodOpe,cTipGui)
	Local cAliasRet := ""
	Local aAreaBCL := BCL->(GetArea())

	BCL->(DbSetOrder(1))
	IF BCL->(MsSeek(xFilial("BCL")+cCodOpe+cTipGui))
		cAliasRet := BCL->BCL_ALIAS
	EndIF
	RestArea(aAreaBCL)

Return(cAliasRet)

/*/{Protheus.doc} pBusAuGui
Busca os honorarios de uma guia
@type function
@author Daher
@since 06/09/13
@version 1.0
/*/
Function pBusAuGui(cAlias,lCirurgico,cTipGui)
	LOCAL aRdaAux := {}
	LOCAL cFilBAU := BAU->(xFilial("BAU"))
	LOCAL nRecBD5 := 0
	LOCAL nRecBE4 := 0
	LOCAL nRecBD7 := 0
	LOCAL nRecBAU := 0
	LOCAL nRecBD6 := 0
	LOCAL nOrdBD5 := 0
	LOCAL nOrdBE4 := 0
	LOCAL nOrdBD7 := 0
	LOCAL nOrdBAU := 0
	LOCAL nOrdBD6 := 0
	LOCAL lBD7_CONSFT := BD7->(FieldPos("BD7_CONSFT")) > 0
	LOCAL lBD7_PERVIA := BD7->(FieldPos("BD7_PERVIA")) > 0
	LOCAL cSql 	  := ''
	LOCAL cGuiInt := ''

	If cTipGui == '06'
		cGuiInt := &(cAlias+"->"+cAlias+"_GUIINT")
	Elseif cTipGui $ '02,10'
		cGuiInt := &(cAlias+"->"+cAlias+"_NRLBOR")
	Endif

	cSql := "select BD7.R_E_C_N_O_ RECBD7, BD6.R_E_C_N_O_ RECBD6 from "+RetSqlName("BD7")+" BD7 ,"+RetSqlName("BD6")+" BD6 "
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
	cSql += " 	   BD6_DATPRO = '"+DTOS(BD6->BD6_DATPRO)+"' AND "
	cSql += " 	   BD6_HORPRO = '"+BD6->BD6_HORPRO+"' AND "

	If cTipGui == '06'
		cSql += " 	   BD6_NUMERO <> '"+BD6->BD6_NUMERO+"' AND "//so vou buscar em outras guias...
	Endif
	cSql += " 	   BD6.R_E_C_N_O_ <> "+alltrim(str(BD6->(Recno())))+"   AND "

	If BD7->BD7_CODUNM $ "AUX,AUR" //auxiliares
		cRet := strtran(GetNewPar("MV_PLSCHMP","HM,PPM,HMR"),",","','")
		cSql += " 	   BD7_CODUNM IN ('"+cRet+"') AND "
	ElseIf BD7->BD7_CODUNM == "AUA" //auxiliar do anestesista
		cRet := strtran(GetNewPar("MV_PLSCHMA","PA,PAP,PAR"),",","','")
		cSql += " 	   BD7_CODUNM IN ('"+cRet+"') AND "
	Endif
	cSql += " 	   BD7.BD7_BLOPAG <> '1'  AND "
	cSql += " 	   BD7.D_E_L_E_T_ = ' '  AND "
	cSql += " 	   BD6.D_E_L_E_T_ = ' '  "

	PLSQuery(cSql,"PGetBd7")
	If  !PGetBd7->(Eof())
		nRecBD5 := BD5->(Recno());nRecBE4 := BE4->(Recno());nRecBD7 := BD7->(Recno());nRecBAU	:= BAU->(Recno());nRecBD6 := BD6->(Recno())
		nOrdBD5 := BD5->(IndexOrd());nOrdBE4 := BE4->(IndexOrd());nOrdBD7 := BD7->(IndexOrd());nOrdBAU := BAU->(IndexOrd());nOrdBD6 := BD6->(IndexOrd())

		BD5->(DbSetOrder(1))
		BE4->(DbSetOrder(1))

		while !PGetBd7->(Eof())
			BD7->(DbGoTo(PGetBd7->RECBD7))
			If  (cTipGui == '06' .and. ;
					((BD5->(MsSeek(BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO))) .and. alltrim(BD5->BD5_GUIINT) == alltrim(cGuiInt)) .or.;
					(BE4->(MsSeek(BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO))) .and. alltrim(BE4->BE4_GUIINT) == alltrim(cGuiInt)))) .or.;
					(cTipGui == '02' .and. ;
					(BD5->(MsSeek(BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO))) .and. alltrim(BD5->BD5_NRLBOR) == alltrim(cGuiInt)))

				BAU->(DbSetOrder(1))
				BAU->(MsSeek(cFilBAU+BD7->BD7_CODRDA))
				aadd(aRdaAux,{  BD7->BD7_CODUNM,;
					BD7->BD7_CODRDA,;
					BD6->BD6_CODLOC,;
					BD7->BD7_CODESP,;
					0,;
					BAU->BAU_TIPPRE,;
					BD7->BD7_VLRAPR,;
					IIF(lBD7_PERVIA .and. lCirurgico,BD7->BD7_PERVIA,0),;
					BD7->BD7_NLANC,;
					IIf(lBD7_CONSFT,BD7->BD7_CONSFT,"1")})
				exit
			Endif
			PGetBd7->(DbSkip())
		Enddo

		BD5->(DbSetOrder(nOrdBD5));BE4->(DbSetOrder(nOrdBE4));BD7->(DbSetOrder(nOrdBD7));BAU->(DbSetOrder(nOrdBAU));BD6->(DbSetOrder(nOrdBD6))
		BD5->(DbGoTo(nRecBD5));BD6->(DbGoTo(nRecBD6));	BE4->(DbGoTo(nRecBE4));BD7->(DbGoTo(nRecBD7));BAU->(DbGoTo(nRecBAU))
	Endif
	PGetBd7->(DbCloseArea())

return aRdaAux

/*/{Protheus.doc} PLSEQUGUI
Equaliza alguns valores entre BD6 e BD7
@type function
@author TOTVS
@since 06/03/14
@version 1.0
/*/
Static Function PLSEQUGUI(cChvGui)//BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO)
	Local aAreaBD6 := BD6->(GetArea())
	Local aAreaBD7 := BD7->(GetArea())
	Local nOrdBD6  := BD6->(IndexOrd())
	Local nOrdBD7  := BD7->(IndexOrd())
	Local nBD6VlrTad := 0
	Local nBD6VlrPf  := 0
	Local nBD6VlrTpf := 0
	Local nBD7VlrTad := 0
	Local nBD7VlrTpf := 0

	BD6->(dbSetOrder(1))//BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO

	If BD6->(dbSeek(xFilial("BD6")+cChvGui))

		While !BD6->(Eof()) .And. BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO) == cChvGui

			nBD6VlrTad := 0
			nBD6VlrPf  := 0
			nBD6VlrTpf := 0
			nBD7VlrTad := 0
			nBD7VlrTpf := 0

			BD7->(dbSetOrder(1))//BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODUNM+BD7_NLANC
			If BD7->(dbSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))

				While !BD7->(Eof()) .And. BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODPAD+BD7_CODPRO) == BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO)
					nBD7VlrTad := nBD7VlrTad + BD7->BD7_VLRTAD
					nBD7VlrTpf := nBD7VlrTpf + BD7->BD7_VLRTPF
					BD7->(dbSkip())
				EndDo//BD7

			EndIf

			nBD6VlrTad := BD6->BD6_VLRTAD
			nBD6VlrPf  := BD6->BD6_VLRPF
			nBD6VlrTpf := BD6->BD6_VLRTPF

			If (nBD7VlrTpf > nBD6VlrTpf) .Or. (nBD7VlrTad > nBD6VlrTad)

				BD6->(RecLock("BD6",.F.))
				If nBD7VlrTpf > nBD6VlrTpf//_VlrPf
					BD6->BD6_VLRTPF := nBD7VlrTpf
					nBD6VlrTpf      := nBD7VlrTpf
				EndIf
				BD6->(msUnLock())

			EndIf

			If (nBD7VlrTpf < nBD6VlrTpf) .Or. (nBD7VlrTad < nBD6VlrTad)

				BD7->(dbSetOrder(2))//BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_CODPAD+BD7_CODPRO+BD7_CODUNM+BD7_NLANC
				BD7->(msSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_CODPAD+BD6_CODPRO)))

				While !BD7->(Eof()) .And. BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODPAD+BD7_CODPRO) == BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO)

					BD7->(RecLock("BD7",.F.))
					If nBD7VlrTpf < nBD6VlrTpf//_VlrPf
						BD7->BD7_VLRTPF := nBD6VlrTpf * (BD7->BD7_PERCEN / 100)
					EndIf
					BD7->(msUnLock())
					BD7->(dbSkip())

				EndDo//BD7

			EndIf

			BD6->(dbSkip())

		EndDo//BD6

	EndIf

	BD6->(dbSetOrder(nOrdBD6))
	BD7->(dbSetOrder(nOrdBD7))
	RestArea(aAreaBD6)
	RestArea(aAreaBD7)

Return Nil

/*/{Protheus.doc} CalcCoPInt
Função para calcular o valor da coparticipaçao na alta da internacao
@type function
@author TOTVS
@since 12/12/13
@version 1.0
/*/
Function CalcCoPInt(cCodOpe,cCodLDP,cCodPEG,cNumero,cMatric,cGuiInt,cTabCop,nVlrPagLiq,cTipoGuia,cCodEmp,cTipReg,dData,aSadt,cCodPad,cCodPro,nValCopF,cOriMov,lAnaGloCP)
	Local nQtdProc 	 := 0
	Local nValCop	 := 0
	Local nCopPag	 := 0
	Local nValPag	 := 0
	Local nTotPag    := 0
	Local nQdtProPag := 0
	Local nPgto		 := 0
	Local nDI		 := 0
	Local nG		 := 0
	Local nDadGlo	 := 0
	Local nDadInt	 := 0
	Local cSQL 		 := ""
	Local cCodigo	 := ""
	Local cGuia 	 := ""
	Local lMatric	 := .F.
	Local lQuery     := .F.
	Local aDadInt	 := {}
	Local aDadGlo	 := {}
	Local aAreaBRT	 := BRT->(GetArea())
	Local aAreaBRU	 := BRU->(GetArea())
	Local aAreaBD6	 := BD6->(GetArea())
	Local aAreaBE4	 := BE4->(GetArea())
	Local lGlosado   := GetNewPar("MV_PLGLOSA",.F.)
	Local cPegBDX    := ""
	Local nQuant		:= 0
	Local nDif			:= 0
	Local nCents		:= 0

	Default cCodOpe 	:= ""
	Default cCodLDP 	:= ""
	Default cCodPEG 	:= ""
	Default cNumero 	:= ""
	Default cMatric 	:= ""
	Default cGuiInt 	:= ""
	Default cTabCop 	:= ""
	Default cTipoGuia 	:= ""
	Default cCodEmp 	:= ""
	Default cTipReg 	:= ""
	Default dData 		:= CTOD("")
	Default aSadt 		:= {}
	Default lAnaGloCP		:= .F.

	If !lAnaGloCP
		nVlrPag +=  nVlrPagLiq
	EndIf

//-------------------------------------------------
// Se for uma SADT pego todas as guias que estão
// relacionadas com a internação e pego os valores
// de coparticipação que já foram calculados.
//-------------------------------------------------
	If lGlosa .And. lGlosado
		cSQL := "  SELECT BDX_CODOPE, BDX_CODLDP, BDX_CODPEG, BDX_NUMERO, BDX_ORIMOV, BDX_SEQUEN, BDX_CODPAD, BDX_CODPRO, BDX_ACAO  "
		cSQL += "  FROM " + RetSQLName("BDX")+" BDX "
		cSQL += "  INNER JOIN "+RetSQLName("BD6")+" BD6 "
		cSQL += "  ON BD6_FILIAL  = '"+xFilial("BD6")+"' "
		cSQL += "  AND BD6_OPEUSR  = '"+cCodOpe+"' "
		cSQL += "  AND BD6_CODLDP = '"+cCodLDP+"' "
		cSQL += "  AND BD6_CODPEG = '"+cCodPEG+"' "
		cSQL += "  AND BD6_NUMERO = '"+cNumero+"' "
		cSQL += "  AND BDX_CODOPE = BD6_CODOPE  "
		cSQL += "  AND BDX_CODLDP = BD6_CODLDP  "
		cSQL += "  AND BDX_CODPEG = BD6_CODPEG  "
		cSQL += "  AND BDX_NUMERO = BD6_NUMERO  "
		cSQL += "  AND BD6.D_E_L_E_T_ <> '*'    "
		cSQL += "  WHERE BDX_FILIAL = '"+xFilial("BDX")+"' "
		cSQL += "  AND BDX_CODOPE = '"+cCodOpe+"' "
		cSQL += "  AND BDX.D_E_L_E_T_ <> '*'  "
		cSQL += "  AND BDX_CODLDP = '"+cCodLDP+"' "
		cSQL += "  AND BDX_CODPEG = '"+cCodPEG+"' "
		cSQL += "  AND BDX_NUMERO = '"+cNumero+"' "
		cSQL += "  AND BDX_ORIMOV = '"+cOriMov+"' "
		cSQL += "  AND (BDX_ACAO = '1' "
		cSQL += "  OR BDX_ACAO = '3') "
		cSQL += "  GROUP BY BDX_CODOPE, BDX_CODLDP, BDX_CODPEG, BDX_NUMERO, BDX_ORIMOV, BDX_SEQUEN, "
		cSQL += "  BDX_CODPAD, BDX_CODPRO, BDX_ACAO "

		If Select("PLSGLO") > 0
			PLSINT->(DbCloseArea())
		EndIf

		PLSQuery(cSQL,"PLSGLO")

		PLSGLO->(dbGoTop())
		While !PLSGLO->(EOF())
			aadd(aDadGlo,{PLSGLO->BDX_CODOPE,;
				PLSGLO->BDX_CODLDP,;
				PLSGLO->BDX_CODPEG,;
				PLSGLO->BDX_NUMERO,;
				PLSGLO->BDX_ORIMOV,;
				PLSGLO->BDX_SEQUEN,;
				PLSGLO->BDX_CODPAD,;
				PLSGLO->BDX_CODPRO})

			cPegBDX := PLSGLO->BDX_CODPEG

			PLSGLO->(dbSkip())
		EndDo

		nDadGlo := Len(aDadGlo)

		PLSGLO->(DbCloseArea())
	EndIf

//-------------------------------------------------
// Se for uma SADT pego todas as guias que estão
// relacionadas com a internação e pego os valores
// de coparticipação que já foram calculados.
//-------------------------------------------------

	If aSadt <> NIL .And. Len(aSadt) > 0
		cSQL := " SELECT BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, "
		cSQL += " BD6_CODPAD, BD6_CODPRO, BD6_VLRPAG, BD6_VLRPF, BD6_FASE, BD6_DATPRO, BD6_MATRIC, BD6_BLOPAG "
		cSQL += " FROM " + RetSQLName("BD6")+" BD6 "

		cSQL += " INNER JOIN "+RetSQLName("BD5")+" BD5 "
		cSQL += " ON BD5_FILIAL  = '"+xFilial("BD5")+"' "
		cSQL += " AND BD5_OPEUSR = '"+aSadt[1][1]+"' "
		cSQL += " AND BD5_CODEMP = '"+aSadt[1][2]+"' "
		cSQL += " AND BD5_MATRIC = '"+aSadt[1][3]+"' "
		cSQL += " AND BD5_TIPREG = '"+aSadt[1][4]+"' "
		cSQL += " AND BD5_DIGITO = '"+aSadt[1][5]+"' "
		cSQL += " AND BD5_DATPRO >= '"+DTOS(aSadt[1][6])+"' "
		cSQL += " AND BD5_DATPRO <= '"+DTOS(dData)+"' "
		cSQL += " AND BD5_HORPRO >= '"+aSadt[1][11]+"' "
		cSQL += " AND BD5_OPEUSR = BD6_OPEUSR "
		cSQL += " AND BD5_CODEMP = BD6_CODEMP "
		cSQL += " AND BD5_MATRIC = BD6_MATRIC "
		cSQL += " AND BD5_TIPREG = BD6_TIPREG "
		cSQL += " AND BD5_DIGITO = BD6_DIGITO "
		cSQL += " AND BD5_DATPRO = BD6_DATPRO "
		cSQL += " AND BD5_HORPRO = BD6_HORPRO "
		cSQL += " AND BD5.D_E_L_E_T_ <> '*' "

		cSQL += " WHERE BD6_FILIAL = '" + xFilial("BD6") +"' "
		cSQL += " AND BD6_SITUAC = '1' " //ATIVA
		cSQL += " AND BD6_TIPGUI = '" + G_SADT_ODON + "' "
		cSQL += " AND BD6.D_E_L_E_T_ <> '*' "

		If nDadGlo > 0
			For nG := 1 To nDadGlo
				cSQL += " AND BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO <> '"+aDadGlo[nG][1]+aDadGlo[nG][2]+aDadGlo[nG][3]+aDadGlo[nG][4]+aDadGlo[nG][5]+aDadGlo[nG][6]+aDadGlo[nG][7]+aDadGlo[nG][8]+"' "
			Next nG
		EndIf
		cSQL += " GROUP BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, "
		cSQL += " BD6_CODPAD, BD6_CODPRO, BD6_VLRPAG, BD6_VLRPF, BD6_FASE, BD6_DATPRO, BD6_MATRIC, BD6_BLOPAG "

		If Select("PLSINT") > 0
			PLSINT->(DbCloseArea())
		EndIf

		PLSQuery(cSQL,"PLSINT")

		TcSetField("PLSINT","BD6_VLRPAG","N",17,2)
		TcSetField("PLSINT","BD6_VLRPF","N",17,2)

		PLSINT->(dbGoTop())
		While !PLSINT->(EOF())
			If PLSINT->BD6_BLOPAG == '0' .Or. Empty(PLSINT->BD6_BLOPAG)
					//1=Digitacao;2=Conferencia;3=Pronta;4=Faturada
				If PLSINT->BD6_FASE == PRONTA .And. PLSINT->BD6_CODPEG <> cPegBDX
					nPgto += PLSINT->BD6_VLRPF
					nValPag += PLSINT->BD6_VLRPAG
				EndIf
			EndIf
			PLSINT->(dbSkip())
		EndDo
		PLSINT->(DbCloseArea())

	//-------------------------------------------------
	//Busco as guias de Resumo e de Internação para pegar os
	//valores que já foram calculados de coparticipação.
	//-------------------------------------------------

		cSQL := " SELECT BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, "
		cSQL += " BD6_CODPAD, BD6_CODPRO, BD6_VLRPAG, BD6_VLRPF, BD6_FASE, BD6_DATPRO, BD6_MATRIC, "
		cSQL += " BD6_OPEUSR, BD6_CODEMP, BD6_TIPREG, BD6_BLOPAG "
		cSQL += " FROM " + RetSQLName("BD6")+" BD6 "
		cSQL += " INNER JOIN "+RetSQLName("BE4")+" BE4 "
		cSQL += " ON BE4_FILIAL  = '"+xFilial("BE4")+"' "
		cSQL += " AND BE4_CODOPE  = '"+cCodOpe+"' "
		cSQL += " AND BE4_CODEMP = '"+cCodEmp+"' "
		cSQL += " AND BE4_MATRIC = '"+cMatric+"' "
		cSQL += " AND BE4_TIPREG = '"+cTipReg+"' "
		cSQL += " AND (BE4_DATPRO >= '"+DTOS(aSadt[1][6])+"' "
		cSQL += " AND (BE4_TIPGUI = '" + G_SOL_INTER + "' OR BE4_TIPGUI = '"+ G_RES_INTER +"') "

		If !Empty(aSadt[1][7]) .And. (aSadt[1][10]) == '03'//internaçao
			cSQL += " AND BE4_DATPRO <= '"+DTOS(aSadt[1][7])+"' "
			cSQL += " OR  BE4_DTALTA <= '"+DTOS(aSadt[1][7])+"' "
		EndIf
		cSQL += " ) "
		cSQL += " AND BE4_CODOPE = BD6_CODOPE "
		cSQL += " AND BE4_CODLDP = BD6_CODLDP "
		cSQL += " AND BE4_CODPEG = BD6_CODPEG "
		cSQL += " AND BE4_NUMERO = BD6_NUMERO "
		cSQL += " AND BE4_MATRIC = BD6_MATRIC "
		cSQL += " AND BE4.D_E_L_E_T_ <> '*' "
		cSQL += " WHERE BD6_FILIAL = '" + xFilial("BD6") +"' "
		cSQL += " AND BD6_CODOPE = '"+cCodOpe+"' "
		cSQL += " AND BD6_SITUAC = '1' " //ATIVA
		cSQL += " AND BD6.D_E_L_E_T_ <> '*' "

		If Select("PLSINT") > 0
			PLSINT->(DbCloseArea())
		EndIf
		PLSQuery(cSQL,"PLSINT")

		TcSetField("PLSINT","BD6_VLRPAG","N",17,2)
		TcSetField("PLSINT","BD6_VLRPF","N",17,2)

		PLSINT->(dbGoTop())
		While !PLSINT->(EOF())
			lQuery := .T.
			If PLSINT->BD6_BLOPAG == '0' .Or. Empty(PLSINT->BD6_BLOPAG)
				If PLSINT->BD6_FASE == PRONTA //1=Digitacao;2=Conferencia;3=Pronta;4=Faturada
					nPgto += PLSINT->BD6_VLRPF
					nValPag += PLSINT->BD6_VLRPAG
				EndIf
			EndIf
			PLSINT->(dbSkip())
		EndDo
		PLSINT->(DbCloseArea())

	Else
	//-------------------------------------------------
	// Se a mudança de fase for de uma internaçao ou de um resumo,
	// verifico se tem alguma SADT e pego os valores de coparticipação
	// já calculados de SADT + Resumo ou + internação.
	//-------------------------------------------------

		cSQL := "SELECT BD6_CODOPE, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO, BD6_DATPRO, BD6_TIPGUI, "
		cSQL += " BD6_NUMERO, BD6_VLRPF, BD6_VLRPAG, BD6_FASE, BD6_CODLDP, BD6_CODPEG, BD6_ORIMOV, BD6_SEQUEN, "
		cSQL += " BD6_CODPAD, BD6_CODPRO, BD6_MATRIC, BD6_OPEUSR, BD6_CODEMP, BD6_TIPREG, BD6_BLOPAG "
		cSQL += " FROM "+RetSQLName("BD6")+" BD6 "
		cSQL += " INNER JOIN "+RetSQLName("BD5")+" BD5 "
		cSQL += " ON BD6_FILIAL = '"+xFilial("BD6")+"' AND "
		cSQL += " BD6_CODOPE  = '"+cCodOpe+"' AND "
		cSQL += " BD6_CODEMP  = '"+cCodEmp+"' AND "
		cSQL += " BD6_MATRIC  = '"+cMatric+"' AND "
		cSQL += " BD6_TIPREG  = '"+cTipReg+"' AND "
		cSQL += " (BD6_DATPRO >= '"+dtos(dData)+"' OR "
		cSQL += " BD6_DATPRO  = '' ) AND "
		cSQL += " BD6_OPEUSR  = BD5_OPEUSR AND "
		cSQL += " BD6_CODEMP  = BD5_CODEMP AND "
//	cSQL += " BD6_MATRIC  = BD5_MATRIC AND "
		cSQL += " BD6_TIPREG  = BD5_TIPREG AND "
		cSQL += " BD6_DIGITO  = BD5_DIGITO AND "
		cSQL += " BD5.D_E_L_E_T_ = '' "
		cSQL += " WHERE "
		If cTipoGuia == '03'
			cSQL += " (BD6_TIPGUI  = '" + G_SADT_ODON + "' "
			cSQL += " OR BD6_TIPGUI  = '" + G_RES_INTER + "') AND "
		ElseIf cTipoGuia == G_RES_INTER
			cSQL += " (BD6_TIPGUI  = '"+ G_SADT_ODON +"' "
			cSQL += " OR BD6_TIPGUI  = '"+ G_SOL_INTER +"') AND "
		EndIf
		cSQL += " BD6.D_E_L_E_T_ = '' "
		cSQL += " GROUP BY BD6_CODOPE,BD6_CODEMP,BD6_MATRIC,BD6_TIPREG, BD6_DIGITO, BD6_DATPRO, BD6_TIPGUI, "
		cSQL += " BD6_NUMERO, BD6_VLRPF, BD6_VLRPAG, BD6_FASE,BD6_CODLDP, BD6_CODPEG, BD6_ORIMOV, BD6_SEQUEN, "
		cSQL += " BD6_CODPAD, BD6_CODPRO, BD6_MATRIC, BD6_OPEUSR, BD6_CODEMP, BD6_TIPREG, BD6_BLOPAG "

		If Select("PLSINT") > 0
			PLSINT->(DbCloseArea())
		EndIf

		PLSQuery(cSQL,"PLSINT")    //SADTS

		While !PLSINT->(EOF())
			If PLSINT->BD6_BLOPAG == '0' .Or. Empty(PLSINT->BD6_BLOPAG)
				If PLSINT->BD6_FASE == PRONTA
					nPgto += PLSINT->BD6_VLRPF
					nValPag += PLSINT->BD6_VLRPAG
				EndIf
			EndIf
			PLSINT->(dbSkip())
		EndDo
		PLSINT->(dbGoTop())
		If cTipoGuia == '03'
			While !PLSINT->(EOF())
				aadd(aDadInt,{PLSINT->BD6_CODOPE,;
					PLSINT->BD6_CODLDP,;
					PLSINT->BD6_CODPEG,;
					PLSINT->BD6_NUMERO,;
					PLSINT->BD6_ORIMOV,;
					PLSINT->BD6_SEQUEN,;
					PLSINT->BD6_CODPAD,;
					PLSINT->BD6_CODPRO})
				PLSINT->(dbSkip())
			EndDo
		EndIf
		nDadInt := Len(aDadInt)
		PLSINT->(DbCloseArea())
	EndIf

//-------------------------------------------------
// Pego cada guia na hora da Inclusão ou da Mudança de Fase
// e vou aplicando a nova regra de coparticipação.
//-------------------------------------------------

	If (cTipoGuia == '02' .And. lQuery) .Or. cTipoGuia $ '03,05'
		cSQL := " SELECT BD6_FILIAL, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_CODPAD, BD6_CODPRO, "
		cSQL += " BD6_VLRPAG, BD6.BD6_VLRPF, BD6.BD6_FASE, BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DATPRO, BD6_HORPRO, "
		cSQL += " BD6_BLOPAG, BD6_TIPGUI, BD6.R_E_C_N_O_ AS RECBD6  "

		If cTipoGuia $ "03,05" // Internação,Resumo
			cSQL += " , BE4_GUIINT, BE4_MATRIC, BE4_DTALTA, BE4_HRALTA, BE4_TIPALT "
		ElseIf cTipoGuia == "02" // Internação,Resumo
			cSQL += " , BD5_MATRIC "
		EndIf

		cSQL += " FROM " + RetSQLName("BD6")+" BD6 "

		If cTipoGuia == '02'//SADT
			cSQL += " INNER JOIN "+RetSQLName("BD5")+" BD5 "
			cSQL += " ON BD5_FILIAL = '"+xFilial("BD5")+"' "
			cSQL += " AND BD5_OPEUSR  = '"+cCodOpe+"' "
			cSQL += " AND BD5_CODLDP = '"+cCodLDP+"' "
			cSQL += " AND BD5_CODPEG = '"+cCodPEG+"' "
			cSQL += " AND BD5_NUMERO = '"+cNumero+"' "
			cSQL += " AND BD5_MATRIC = '"+cMatric+"' "
			cSQL += " AND BD5_OPEUSR = BD6_CODOPE "
			cSQL += " AND BD5_CODLDP = BD6_CODLDP "
			cSQL += " AND BD5_CODPEG = BD6_CODPEG "
			cSQL += " AND BD5_NUMERO = BD6_NUMERO "
			cSQL += " AND BD5_MATRIC = BD6_MATRIC "
			cSQL += " AND BD5.D_E_L_E_T_ <> '*' "

		Else
			cSQL += " INNER JOIN "+RetSQLName("BE4")+" BE4 "
			cSQL += " ON BD6_FILIAL = BE4_FILIAL "
			cSQL += " AND BD6_CODOPE = BE4_CODOPE "
			cSQL += " AND BE4_MATRIC = BD6_MATRIC "
			cSQL += " AND BE4_FILIAL = '"+xFilial("BE4")+"' "
			cSQL += " AND BE4_CODOPE  = '"+cCodOpe+"' "
			cSQL += " AND BE4_MATRIC = '"+cMatric+"' "
			cSQL += " AND BE4_DTALTA <> '' "
			cSQL += " AND BE4_DATPRO <> '' "
			cSQL += " AND BE4_CODOPE = BD6_CODOPE "
			cSQL += " AND BE4_CODLDP = BD6_CODLDP "
			cSQL += " AND BE4_CODPEG = BD6_CODPEG "
			cSQL += " AND BE4_NUMERO = BD6_NUMERO "
			cSQL += " AND BE4_MATRIC = BD6_MATRIC "
			cSQL += " AND BE4.D_E_L_E_T_ <> '*' "
		EndIf

		If !Empty(cGuiInt)
			cSQL += " AND BE4_GUIINT = '"+cGuiInt+ "'"   //Se houver numero de solicitaçao, filtra por ele tambem para trazer os resumos de internaçao.
			cGuia := cGuiInt
		EndIf

		cSQL += " WHERE BD6_SITUAC = '1' " //ATIVA
		cSQL += " AND BD6.D_E_L_E_T_ <> '*' "

		If Empty(cGuiInt) //se a mudança for de uma guia de internaçao filtra os dados desta condiçao
			If cTipoGuia $ "03,05" // Internação,Resumo
				cSQL += " AND (BE4_GUIINT = '"+cCodOpe+cCodLDP+cCodPEG+cNumero+ "'"
				cSQL += " OR BD6_CODLDP = '"+cCodLDP+"' "
				cSQL += " AND BD6_CODPEG = '"+cCodPEG+"') "
			Else
				cSQL += " AND BD6_CODLDP = '"+cCodLDP+"' "
				cSQL += " AND BD6_CODPEG = '"+cCodPEG+"' "
				If nDadGlo > 0
					For nG := 1 To nDadGlo
						cSQL += " AND BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO <> '"+aDadGlo[nG][1]+aDadGlo[nG][2]+aDadGlo[nG][3]+aDadGlo[nG][4]+aDadGlo[nG][5]+aDadGlo[nG][6]+aDadGlo[nG][7]+aDadGlo[nG][8]+"' "
					Next nG
				EndIf
			EndIf
		EndIf
		cSQL += " ORDER BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_CODPAD, BD6_CODPRO "
	EndIf

	If Select("PLSBD6") > 0
		PLSBD6->(DbCloseArea())
	EndIf

	PLSQuery(cSQL,"PLSBD6")

	TcSetField("PLSBD6","BD6_VLRPAG","N",17,2)
	TcSetField("PLSBD6","BD6_VLRPF","N",17,2)

	DbSelectArea("PLSBD6")
	PLSBD6->(dbGoTop())

	If !PLSBD6->(Eof()) .And. Empty(cGuia)
		cGuia := PLSBD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)
	EndIf

	While !PLSBD6->(EOF())
		If cTipoGuia == '03'//INTERNAÇAO
			If BD6->(MsSeek(xFilial("BD6")+PLSBD6->BD6_CODOPE+PLSBD6->BD6_CODLDP+PLSBD6->BD6_CODPEG+PLSBD6->BD6_NUMERO))
				If BD6->BD6_BLOPAG == '0' .Or. Empty(BD6->BD6_BLOPAG)
					If BD6->BD6_NUMERO == cNumero .And. BD6->BD6_CODPEG == cCodPEG
						nTotPag := BD6->BD6_VLRPAG
						nQtdProc ++
					EndIf
				EndIf
			EndIf

		ElseIf cTipoGuia == '05'//RESUMO
			If PLSBD6->BD6_BLOPAG == '0' .Or. Empty(PLSBD6->BD6_BLOPAG)
				If !lAnaGloCP .And. PLSBD6->BD6_VLRPF > 0
					If PLSBD6->BD6_FASE == PRONTA
						nTotPag += PLSBD6->BD6_VLRPAG
						nCopPag += PLSBD6->BD6_VLRPF
					EndIf
				ElseIf lAnaGloCP
					nTotPag += PLSBD6->BD6_VLRPAG
				EndIf

				If PLSBD6->BD6_NUMERO == cNumero .And. PLSBD6->BD6_CODPEG == cCodPEG
					nQtdProc ++
				EndIf

			EndIf
		ElseIf cTipoGuia == '02'//SADT
			If BD6->(MsSeek(xFilial("BD6")+PLSBD6->BD6_CODOPE+PLSBD6->BD6_CODLDP+PLSBD6->BD6_CODPEG+PLSBD6->BD6_NUMERO+PLSBD6->BD6_ORIMOV+PLSBD6->BD6_SEQUEN+PLSBD6->BD6_CODPAD+PLSBD6->BD6_CODPRO))
				If PLSBD6->BD6_BLOPAG == '0' .Or. Empty(PLSBD6->BD6_BLOPAG)
					If PLSBD6->BD6_VLRPF > 0
						If PLSBD6->BD6_FASE == DIGITACAO
							If PLSBD6->BD6_VLRPAG > 0
								nTotPag += PLSBD6->BD6_VLRPAG
								nCopPag += PLSBD6->BD6_VLRPF
								nQdtProPag ++
							Else
								nQtdProc ++
							EndIf
						Else
							nQtdProc ++
						EndIf
					Else
						nQtdProc ++
					EndIf
				EndIf
			EndIf
		EndIf
		PLSBD6->(dbSkip())
	EndDo

	If nPgto > 0
		nCopPag := nPgto + nCopPag
	EndIf

	If nQtdProc == 0
		nQtdProc := nQdtProPag
		If nPgto == 0
			nCopPag := 0
		EndIf
	EndIf

	If nVlrPag == 0 .And. !lAnaGloCP
		nVlrPag := BD6->BD6_VLRPAG
	ElseIf lAnaGloCP
		nVlrPag := 0
	EndIf

	nValPag := nValPag + nVlrPag + nTotPag

	PLSBD6->(dbGotop())

	dbSelectArea("BRT")
	dbSetOrder(1)//BRT_FILIAL, BRT_CODIGO, BRT_NOME, BRT_VIGINI, BRT_VIGFIM
	If BRT->(MsSeek(xFilial("BRT")+cTabCop))
		cCodigo := BRT->BRT_CODIGO

		If dDataBase >= BRT->BRT_VIGINI .And. (dDataBase <= BRT->BRT_VIGFIM .Or. Empty(BRT->BRT_VIGFIM))
			dbSelectArea("BRU")
			dbSetOrder(1)//BRT_FILIAL, BRT_CODIGO, BRT_NOME, BRT_VIGINI, BRT_VIGFIM

			If BRU->(MsSeek(xFilial("BRU")+cCodigo))
				While !BRU->(EOF())
					If (xFilial("BRU")+BRU->BRU_CODIGO) == (xFilial("BRU")+cCodigo)
						If nValPag >= BRU->BRU_VLRINI .And. nValPag <= BRU->BRU_VLRFIM
							nValCop := NOROUND(BRU->BRU_VLRCOP - nCopPag,0) / nQtdProc //Pego o valor sem decimais
							nDif := NOROUND(BRU->BRU_VLRCOP - nCopPag,2) - NOROUND(BRU->BRU_VLRCOP - nCopPag,0) //Pego o valor apenas das decimais
							nCents := nValCop + nDif //Calculo o valor com decimais
							nValCopF := (BRU->BRU_VLRCOP - nCopPag)
							Exit
						EndIf
					EndIf
					BRU->(dbSkip())
				EndDo
			EndIf
		EndIf
	EndIf

	dbSelectArea("BD6")
	dbSetOrder(1)//BD6_FILIAL, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_CODPAD, BD6_CODPRO

	While !PLSBD6->(EOF())
		nQuant ++
		If BD6->(MsSeek(xFilial("BD6")+PLSBD6->BD6_CODOPE+PLSBD6->BD6_CODLDP+PLSBD6->BD6_CODPEG+PLSBD6->BD6_NUMERO+PLSBD6->BD6_ORIMOV+PLSBD6->BD6_SEQUEN+PLSBD6->BD6_CODPAD+PLSBD6->BD6_CODPRO))
			If (BD6->BD6_FASE == DIGITACAO .Or. lGlosa) .And. BD6->BD6_SITUAC == '1' .And. (BD6->BD6_BLOPAG == '0' .Or. Empty(BD6->BD6_BLOPAG))

				If cTipoGuia $ "03,05" // Internação,Resumo
					lMatric := BD6->BD6_MATRIC == PLSBD6->BE4_MATRIC
				ElseIf cTipoGuia == "02"
					lMatric := BD6->BD6_MATRIC == PLSBD6->BD5_MATRIC
				EndIf

				If lMatric
					BD6->(RecLock("BD6",.F.))
					If nValCop > 0
						If nQuant == nQtdProc
							nValCop := nCents //no ultimo registro gravo o valor com decimais
							BD6->BD6_VLRPF  := nValCop
							BD6->BD6_VLRTPF := nValCop
							BD6->BD6_CONSOL := '0'
							BD6->BD6_TPPF   := "1"
						Else
							BD6->BD6_VLRPF  := nValCop
							BD6->BD6_VLRTPF := nValCop
							BD6->BD6_CONSOL := '0'
							BD6->BD6_TPPF   := "1"
						EndIf
					EndIf
					BD6->( MsUnlock() )

					dbSelectArea("BE4")
					BE4->(dbSetorder(1)) //BE4_FILIAL, BE4_CODOPE, BE4_CODLDP, BE4_CODPEG, BE4_NUMERO, BE4_SITUAC, BE4_FASE
					If BE4->(MsSeek(xFilial("BE4")+cGuia)) //POSIONO NA INTERNAÇAO PARA SABER SE ESTA COM A ALTA FECHADA
						If (Empty(BE4->BE4_DTALTA) .Or. BE4->BE4_DTALTA <= ddataBase) .And. !Empty(BE4->BE4_HRALTA) .And. !Empty(BE4->BE4_TIPALT)
							BD6->(RecLock("BD6",.F.))
							BD6->BD6_CONSOL  := '1'
							BD6->( MsUnlock() )

							dbSelectArea("BD6")
							dbSetOrder(1)//BD6_FILIAL, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_CODPAD, BD6_CODPRO

							For nDI := 1 To nDadInt
								If BD6->(MsSeek(xFilial("BD6")+aDadInt[ndi][1]+aDadInt[ndi][2]+aDadInt[ndi][3]+aDadInt[ndi][4]+aDadInt[ndi][5]+aDadInt[ndi][6]+aDadInt[ndi][7]+aDadInt[ndi][8]))
									BD6->(RecLock("BD6",.F.))
									BD6->BD6_CONSOL  := '1'
									BD6->( MsUnlock() )
								EndIf
							Next nDI
						EndIf
					Else
						BE4->(dbSetorder(4)) //BE4_FILIAL, BE4_OPEUSR, BE4_CODEMP, BE4_MATRIC, BE4_TIPREG, BE4_DATPRO, BE4_HORPRO
						If BE4->(MsSeek(xFilial("BE4")+PLSBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)))
							If (Empty(BE4->BE4_DTALTA) .Or. BE4->BE4_DTALTA <= ddataBase) .And. !Empty(BE4->BE4_HRALTA) .And. !Empty(BE4->BE4_TIPALT)
								BD6->(RecLock("BD6",.F.))
								BD6->BD6_CONSOL  := '1'
								BD6->( MsUnlock() )

								dbSelectArea("BD6")
								dbSetOrder(1)//BD6_FILIAL, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_CODPAD, BD6_CODPRO

								For nDI := 1 To nDadInt
									If BD6->(MsSeek(xFilial("BD6")+aDadInt[ndi][1]+aDadInt[ndi][2]+aDadInt[ndi][3]+aDadInt[ndi][4]+aDadInt[ndi][5]+aDadInt[ndi][6]+aDadInt[ndi][7]+aDadInt[ndi][8]))
										BD6->(RecLock("BD6",.F.))
										BD6->BD6_CONSOL  := '1'
										BD6->( MsUnlock() )
									EndIf
								Next nDI
							EndIf
						EndIf
					EndIf
					RestArea(aAreaBE4)
				EndIf
			EndIf
		EndIf
		PLSBD6->(dbSkip())
	EndDo

	PLSBD6->(DbCloseArea())
	RestArea(aAreaBRU)
	RestArea(aAreaBRT)
	RestArea(aAreaBD6)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CompProtoc
Valida a composicao do item de acordo com a composicao enviada na solicitacao de protocolo de reembolso. (Tabela B7M)
Essa funcionalidade foi prevista pois, em alguns casos, parte da composicao pode ser excluída pelo operador no protocolo do reembolso.
@author Rodrigo Morgon
@since 01/10/2015
@version P12
/*/
Function CompProtoc(aCompo,cProtoc,cCodPad,cCodPro)
	Local aAreaB7M := B7M->(GetArea())
	Local nI := 0
	Local nSizeArray := Len(aCompo)
	Local lAchou := .F.

	B7M->(DbSetOrder(2))
 
	//Verificar se existe o registro correspondente na tabela B7M para cada item do array aCompo.
	for nI := 1 to nSizeArray
		//Verifica se o array é menor que a posição do contador do for
		If (nI > nSizeArray)
			exit
		EndIf
		lAchou := .F.
		
		IF B7M->(MsSeek(xFilial("B7M")+cProtoc+cCodPad+cCodPro+aCompo[nI][1]))
			WHILE (B7M->(!Eof())) .AND. B7M->(B7M_FILIAL+B7M_PROTOC+B7M_CODPAD+B7M_CODPRO+B7M_CODUNM) == xFilial("B7M")+cProtoc+cCodPad+cCodPro+aCompo[nI][1]
				IF (B7M->B7M_NLANC == aCompo[nI][16])
					lAchou := .T.
					EXIT
				ENDIF
				B7M->(DbSkip())
			ENDDO
		ENDIF
		//Verifica a existencia da linha do aCompo na tabela B7M
		If !lAchou 
			//Caso não exista, exclui a composicao do array
			aDel(aCompo,nI)
			nSizeArray--
			aSize(aCompo,nSizeArray)
			nI--
		EndIf
	next
	RestArea(aAreaB7M)

return
/*/{Protheus.doc} PLCOMPOSI
Retorna o range de execeções de composição que não seram cobrados.

@since 01/10/2015
@version P12
/*/
Function PLCOMPOSI(cCodRda, cCodPad, cCodPro, cCodLoc, cCodEsp, cCodUnd)

	LOCAL cSQL 		:= ""
	LOCAL aUnidSaud := {}
	LOCAL lAchou    := .F.

	cSQL := " SELECT B4R_UNIDAD FROM " + RetSqlName("B4R")
	cSQL += " WHERE B4R_FILIAL =  '" + xFilial('BE4') + "'"
	cSQL += " AND   B4R_CODRDA =  '" + cCodRDA + "'"
	cSQL += " AND   B4R_CPADDE || B4R_CPRODE <= '" + cCodPad + cCodPro + "' "
	cSQL += " AND   B4R_PADATE || B4R_PROATE >= '" + cCodPad + cCodPro + "' "
	cSQL += " AND  (B4R_CODLOC =  '" + cCodLoc + "' OR B4R_CODLOC = '') "
	cSQL += " AND  (B4R_CODESP =  '" + cCodEsp + "' OR B4R_CODESP = '') "
	cSQL += " AND " + RetSQLName("B4R")+".D_E_L_E_T_ = ''"
	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TRB4R",.F.,.T.)

	While !TRB4R->(Eof())

		If cCodUnd $ alltrim(TRB4R->B4R_UNIDAD)
			lAchou := .T.
			EXIT
		EndIf
		TRB4R->(dbSkip())
	EndDo

	TRB4R->(dbCloseArea())

Return lAchou

/*/{Protheus.doc} PlArrToS
Função para transformar o conteudo de um array em uma string Pode ser utilizada para comparação de conteúdo, por exemplo.
@author romulo.ferrari
@since 31/05/2016
/*/
Function PlArrToS(aArray,cRetorno)
	Local nX := 0
	For nX:= 1 to Len(aArray)
		cType := ValType(aArray[nX])
		If cType == 'A' .And. Len(aArray[nX]) > 0
			PlArrToS(aArray[nX],@cRetorno)
		ElseIf cType == 'D'
			cRetorno += DtoS(aArray[nX])
		ElseIf cType == 'L'
			cRetorno += Iif(aArray[nX],'1','0')
		ElseIf cType == 'N'
			cRetorno += AllTrim(Str(aArray[nX]))
		ElseIf cType == 'C' .And. !Empty(aArray[nX])
			cRetorno += AllTrim(aArray[nX])
		EndIf
	Next nX

Return

/*/{Protheus.doc} PlRt063Qry
Executa a query para validar o bloqueio da critica 063 ("Participacao de servico informada invalida")

@type function
@author victor.silva
@since 17/08/2016
@version 1.0
@return null
/*/
function PlRt063Qry(cAliQry,cTipGui,nRecBD6,nRecBD7)
	local cWhere := ""
	Local cLocExc	:= "'" + PLSRETLDP(9) + "','" + GetNewPar("MV_PLSDIGP","9999") + "'"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio WHERE   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cWhere := "%"

//BD7
	cWhere += " BD7_FILIAL = '"+xFilial("BD7")+"' AND "
	cWhere += " BD7_OPEUSR = '"+BD7->BD7_OPEUSR+"' AND "
	cWhere += " BD7_CODEMP = '"+BD7->BD7_CODEMP+"' AND "
	cWhere += " BD7_MATRIC = '"+BD7->BD7_MATRIC+"' AND "
	cWhere += " BD7_TIPREG = '"+BD7->BD7_TIPREG+"' AND "
	cWhere += " BD7_CODPAD = '"+BD7->BD7_CODPAD+"' AND "
	cWhere += " BD7_CODPRO = '"+BD7->BD7_CODPRO+"' AND "

	If BD7->BD7_CODUNM == GetNewPar("MV_PLSCAUX","AUX")
		cWhere += " 	   BD7_CODUNM = '"+BD7->BD7_CODUNM+"' AND "
		cWhere += "    BD7_CODTPA = '"+BD7->BD7_CODTPA+"' AND "
	else
	cWhere += " BD7_CODUNM = '"+BD7->BD7_CODUNM+"' AND "
	EndIf

	cWhere += " BD7_CODESP = '"+BD7->BD7_CODESP+"' AND "
	if GetNewPar("MV_PLSCAUX","AUX") $ Alltrim(BD7->BD7_CODUNM)
		cWhere += " BD7_NLANC = '"+BD7->BD7_NLANC+"' AND "
	endif
	cWhere += " BD7.R_E_C_N_O_ <> " + AllTrim(STR(nRecBD7))+"   AND "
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
	cWhere += " BD6_DATPRO = '"+DTOS(BD6->BD6_DATPRO)+"' AND "
	cWhere += " BD6_HORPRO = '"+BD6->BD6_HORPRO+"' AND "
	cWhere += " BD6_CODPAD = '"+BD6->BD6_CODPAD+"' AND "
	cWhere += " BD6_CODPRO = '"+BD6->BD6_CODPRO+"' AND "
//	cWhere += " BD6_CODESP = '"+BD6->BD6_CODESP+"' AND "
	cWhere += " BD6.R_E_C_N_O_ <> " + AllTrim(STR(nRecBD6))+"   AND "
	cWhere += " BD6_SITUAC <> '2' AND " //cancelado
	cWhere += " BD6_FASE IN ('3','4') AND "//pronta e faturada
	cWhere += " BD6_CODLDP NOT IN (" + cLocExc + ") AND "//local ed digitação off-line e genérico

//Observação
//Este bloco foi colocado aqui para que a própria guia não seja considerada.
//Com a regra atual, a crítica 063 nunca ocorre para procedimentos na mesma guia, porém, se for revalorada
//ou lançada uma glosa manual após a mudança de fase, ele irá verificar aqui novamente e, caso haja procedimento repetido
//dentro da própria guia, irá criticar o que não consegue fazer na mudança de fase.
//Quando a crítica 063 puder verificar a própria guia que está tendo a fase alterada, estas condições devem
//ser retiradas, pois somente estão aqui para padronizar o comportamento atual do sistema, devendo a operadora utilizar
//outras críticas para controlar este problema enquanto o funcionamento atual for este.
	cWhere += "( (   BD6_NUMERO <> '" + BD7->BD7_NUMERO + "' AND "
	cWhere += "    BD6_CODPEG = '" + BD7->BD7_CODPEG + "') OR "
	cWhere += "(   BD6_NUMERO = '" + BD7->BD7_NUMERO + "' AND "
	cWhere += "    BD6_CODPEG <> '" + BD7->BD7_CODPEG + "') OR "
	cWhere += "(	 BD6_NUMERO <> '" + BD7->BD7_NUMERO +"' AND "
	cWhere += "	 BD6_CODPEG <> '" + BD7->BD7_CODPEG +"') ) AND "

	if cTipGui $ "05/06" //honorario e resumo
		cWhere += " BD6_TIPGUI <> '03' AND " //solicitacao de internacao
	endif

	cWhere += "%"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Final WHERE    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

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

Return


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
Function VLDCRTSEGL(aRetAux,aBDXSeAnGl)

Local nI := 1
Local lCheck := .F.
Local aCritSemAn := {} //Array de alertas (não vai para conferência)
Local aCritComAn := {} //Array de críticas (irá para conferência)
Local nPos := 0

//Verifica se os arrays possuem valor e se o array de críticas define que a guia vai para conferência
//Monta array de criticas e quantidades - aRetAux
for nI := 1 to len(aRetAux[2])
	//Verifico se o codigo da glosa está preenchido nesse item
	if !Empty(aRetAux[2][nI][1])
		//Verifico se já existe esse codigo de glosa no array
		nPos := aScan(aCritComAn, aRetAux[2][nI][1])			
		
		//Caso não exista, incluo no array de itens únicos
		if nPos == 0
			aadd(aCritComAn, aRetAux[2][nI][1])
		endif
	endif
next nI

//Monta array de criticas e quantidades - aBDXSeAnGl
for nI := 1 to len(aBDXSeAnGl[2])
	//Verifico se o codigo da glosa está preenchido nesse item
	if !Empty(aBDXSeAnGl[2][nI][1])
		//Verifico se já existe esse codigo de glosa no array
		nPos := aScan(aCritSemAn, aBDXSeAnGl[2][nI][1])
		
		//Caso não exista, incluo no array de itens únicos
		if nPos == 0
			aadd(aCritSemAn, aBDXSeAnGl[2][nI][1])
		endif
	endif
next nI

//Verificamos se as críticas
//Ordena os arrays em ordem crescente
aSort(aCritComAn,,,{|x,y| x < y})
aSort(aCritSemAn,,,{|x,y| x < y})

for nI := 1 to len(aCritComAn)
	//Busco se a crítica existe no array de alertas
	nPos := aScan(aCritSemAn, aCritComAn[nI])
	
	//Caso critica nao tenha sido encontrada, retorna .F. na primeira ocorrência
	lCheck := (nPos > 0)
	
	if !lCheck
		return .F.
	endif
next nI

Return (lCheck)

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
@param		cTipGuia, caracter, Tipo da guia em processamento
@param		cCodTab, caracter, Codigo da Tabela do Procedimento 
@param		cCodPro, caracter, Codigo do Procedimento
@param		cChaveGui, caracter, Chave da guia para armazenar as informacoes no objeto HashMap
@version 	P12
@since		18.10.16
@todo 		Ajustar gravação da tabela BDS, para que o seek seja otimizado.
@table		BEA, BE4, BDS, BD5, BD6, B4A, B4C, BDS, B53, B72
/*/
function PlsBypFas(cTipGuia,cCodTab,cCodPro,cChaveGui)
local aProcByp	:= {}
local oGuiOri	:= PLSREGIC():New()
local oGuiAnx	:= PLSREGIC():New()
local oBypFas	:= PLSRetHash(10)  
local oIteByp	:= NIL
local cAliCab	:= ""
local cAliIte	:= ""
local cChaveLib	:= ""
local cChvB72	:= ""
local cChvB53	:= ""
local aChvB53	:= {}
local cChvB4A	:= ""
local cFldGui	:= ""
local cFldAnx	:= ""
local nIdx		:= 0
local nWhile	:= 1
local nOrdCab	:= 0
local nRecCab 	:= 0
local bRestore	:= 	{||	(cAliCab)->(DbSetOrder(nOrdCab)),;
						(cAliCab)->(DbGoTo(nRecCab))}
local lAnex		:= .F.
local lHashMap	:= !IsSrvUnix()
local xAnexos	:= NIL
Local cguiPri	:= ""
Local nIz		:= 0
Local aGuiRef	:= {}
Local nFor := 1

//Inicializa o HashMap dos anexos clinicos
PLSHashIni(@xAnexos,lHashMap)

if !PLSGetHash(cChaveGui,@aProcByp,oBypFas)
	//Definicao dos Alias e da chave de busca da liberacao
	do case
		case cTipGuia == G_CONSULTA .or. cTipGuia == G_SADT_ODON
			cAliCab		:= "BEA"
			cChaveLib	:= Iif(!empty(BD5->BD5_NRLBOR),BD5->BD5_NRLBOR,BD5->BD5_SENHA)
			nIdx		:= Iif(!empty(BD5->BD5_NRLBOR),1,14) //BEA_FILIAL+BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT ou BEA_FILIAL+BEA_SENHA
			cGuiPri	:= AllTrim(BD5->BD5_GUIPRI)
		case cTipGuia == G_HONORARIO
			cAliCab		:= "BEA"
			cChaveLib	:= Iif(!empty(BD5->BD5_GUIPRI),BD5->BD5_GUIPRI,BD5->BD5_SENHA)
			nIdx		:= Iif(!empty(BD5->BD5_GUIPRI),1,14)
			cGuiPri	:= AllTrim(BD5->BD5_GUIPRI)
		case cTipGuia == G_RES_INTER
			cAliCab		:= "BE4"
			cChaveLib	:= IIF(cTipGuia == G_RES_INTER, BE4->BE4_GUIINT, BD5->BD5_GUIINT)
			nIdx		:= 1 //BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO
			cGuiPri	:= AllTrim(BE4->BE4_GUIINT)
		case cTipGuia == G_SOL_INTER .or. cTipGuia == G_PROR_INTE
			cAliCab		:= "BE4"
			cChaveLib	:= BE4->(BE4_FILIAL + BE4_CODOPE + BE4_CODLDP + BE4_CODPEG + BE4_NUMERO)
			nIdx		:= 1 //BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO
		case cTipGuia == G_REEMBOLSO
			cAliCab		:= "B44"
			cChaveLib	:= B44->(B44_FILIAL + B44_OPEMOV + B44_ANOAUT + B44_MESAUT + B44_NUMAUT)
			nIdx		:= 1
	endcase
	
	aGuiRef	:= PLS790VGOP(cTipGuia, cGuiPri)
	
	//Guarda a ordem e RecNO do cabecalho posicionado
	nOrdCab := (cAliCab)->(IndexOrd())
	nRecCab := (cAliCab)->(RecNO())
	
	//Informa quais campos serao incluidos no objeto
	if cAliCab == "BE4"
		cFldGui := "BE4_CODOPE/BE4_ANOINT/BE4_MESINT/BE4_NUMINT"
	else
		cFldGui := cAliCab + "_OPEMOV/" + cAliCab + "_ANOAUT/" + cAliCab + "_MESAUT/" + cAliCab + "_NUMAUT"
	endif
	
	//Localiza a guia de origem
	oGuiOri:GetDadReg(cAliCab,nIdx,xFilial(cAliCab) + cChaveLib,,,.T.,cFldGui)
	
	If !(oGuiOri:lFound) .AND. cTipGuia == G_HONORARIO //A guia principal do honorário pode ser SADT ou internação, por isso, tentamos de novo.. 
		cFldGui := "BE4_CODOPE/BE4_ANOINT/BE4_MESINT/BE4_NUMINT"
		cAliCab		:= "BE4"
		cChaveLib	:= Iif(!empty(BD5->BD5_GUIPRI),AllTrim(BD5->BD5_GUIPRI),Alltrim(BD5->BD5_SENHA))
		nIdx		:= Iif(!empty(BD5->BD5_GUIPRI),2,7)		
		oGuiOri:GetDadReg(cAliCab,nIdx,xFilial(cAliCab) + cChaveLib,,,.T.,cFldGui)
	EndIf
	
	if oGuiOri:lFound
		//Informa quais campos serao incluidos no objeto das guias de anexos
		cFldAnx := "B4A_OPEMOV/B4A_ANOAUT/B4A_MESAUT/B4A_NUMAUT" 		
		//Monta o objeto com as guias de anexos
		oGuiAnx:GetDadReg("B4A",4,xFilial("B4A") + cChaveLib,,,.T.,cFldAnx) //B4A_FILIAL + B4A_GUIREF
		//Inclui o primeiro registro encontrado no HashMap
		if oGuiAnx:lFound
			//Guarda a chave pra verificar se possui mais anexos
			cChvB4A := B4A->(B4A_FILIAL + B4A_GUIREF)
			//Armazena o HashMap
			PLSSetHash(nWhile,oGuiAnx,@xAnexos)
			//Limpa o objeto de referencia
			oGuiAnx := NIL
			//Pula para o proximo registro
			B4A->(DbSkip())
			//Informa que encontou anexos
			lAnex := .T.
		endif
		
		//Armazena os demais anexos caso exista
		while lAnex .And. !(B4A->(EoF())) .and. cChvB4A == B4A->(B4A_FILIAL + B4A_GUIREF) 
			
			oGuiAnx	:= PLSREGIC():New()
			oGuiAnx:GetDadReg("B4A",,,B4A->(RecNO()),,.T.,cFldAnx)
			
			if oGuiAnx:lFound
				nWhile++
				PLSSetHash(nWhile,oGuiAnx,@xAnexos)
			endif
			
			//Limpa o objeto de referencia
			oGuiAnx := NIL
			
			B4A->(DbSkip())
			
		enddo
		
		//Monta a chave da B53
		if cAliCab == "BE4"
			cChvB53 := IIF( empTy(oGuiOri:GetValue("BE4_CODOPE")), BE4->BE4_CODOPE, oGuiOri:GetValue("BE4_CODOPE"))
			cChvB53 += oGuiOri:GetValue("BE4_ANOINT")
			cChvB53 += oGuiOri:GetValue("BE4_MESINT")
			cChvB53 += oGuiOri:GetValue("BE4_NUMINT")
			
			aadd(aChvB53, cChvB53)
			
		else
			cChvB53 := oGuiOri:GetValue(cAliCab + "_OPEMOV")
			cChvB53 += oGuiOri:GetValue(cAliCab + "_ANOAUT")
			cChvB53 += oGuiOri:GetValue(cAliCab + "_MESAUT")
			cChvB53 += oGuiOri:GetValue(cAliCab + "_NUMAUT")
			
			aadd(aChvB53, cChvB53)
		endif	

		B4Q->(dbSetOrder(4)) //B4Q_FILIAL+B4Q_GUIREF
		if (B4Q->(MsSeek(xFilial("B4Q")+cChvB53)))
			WHILE ((!B4Q->(Eof())) .AND. B4Q->B4Q_FILIAL = xFilial("B4Q") .AND. B4Q->B4Q_GUIREF = cChvB53) 
				//Monta Chave Prorrog
				aadd(aChvB53, B4Q->(B4Q_OPEMOV+B4Q_ANOAUT+B4Q_MESAUT+B4Q_NUMAUT))
				B4Q->(DbSkip())
			EndDo 
		endif
		
		//A partir da chave da guia de origem, verifica se houve itens auditados (B53 X B72)
		B53->(DbSetOrder(1)) //B53_FILIAL+B53_NUMGUI+B53_ORIMOV
		
		for nFor := 1 To Len(aChvB53)
			if B53->(MsSeek(xFilial("B53") + aChvB53[nFor]))



				
				//Armazena os dados da B72
				B72->(DbSetOrder(1)) // B72_FILIAL + B72_ALIMOV + B72_RECMOV
				if B72->(MsSeek(xFilial("B72") + B53->(B53_ALIMOV + B53_RECMOV)))
					cChvB72 := B72->(B72_ALIMOV + B72_RECMOV)
					
					while !(B72->(Eof())) .and. cChvB72 == B72->(B72_ALIMOV + B72_RECMOV)
						if B72->B72_PARECE == "1"
							B72->(DbSkip())
							loop
						else
							aAdd(aProcByp,{B72->B72_CODPAD, B72->B72_CODPRO, B72->B72_CODGLO, B72->B72_QTDAUT})
							B72->(DbSkip())
						endif
					enddo
					 
				endif
			endif
		next
		
		
		//Caso nao encontrou na guia de liberacao, procura nos anexos clinc.
		if lAnex
			nWhile := 1
			while PLSGetHash(nWhile,@oGuiAnx,xAnexos)
				nWhile++
				
				//Monta a chave da B53
				cChvB53 := oGuiAnx:GetValue("B4A_OPEMOV")
				cChvB53 += oGuiAnx:GetValue("B4A_ANOAUT")
				cChvB53 += oGuiAnx:GetValue("B4A_MESAUT")
				cChvB53 += oGuiAnx:GetValue("B4A_NUMAUT")
	
				//A partir da chave da guia de anex. clinic., verifica se houve itens auditados (B53 X B72) 
				if B53->(MsSeek(xFilial("B53") + cChvB53))
					
					//Armazena os dados da B72
					B72->(DbSetOrder(1)) // B72_FILIAL + B72_ALIMOV + B72_RECMOV
					if B72->(MsSeek(xFilial("B72") + B53->(B53_ALIMOV + B53_RECMOV)))
						cChvB72 := B72->(B72_ALIMOV + B72_RECMOV)
						
						while !(B72->(Eof())) .and. cChvB72 == B72->(B72_ALIMOV + B72_RECMOV)
							if B72->B72_PARECE == "1"
								B72->(DbSkip())
								loop
							else
								aAdd(aProcByp,{B72->B72_CODPAD, B72->B72_CODPRO, B72->B72_CODGLO, B72->B72_QTDAUT})
								B72->(DbSkip())
							endif
						enddo
					
					endif
				
				endif
				
				//Destroi os objetos auxiliares com as informacoes dos anex. clin.
				oGuiAnx:Destroy()
			
			enddo
		elseIf !(EmpTy(aGuiRef)) //Caso haja anexos vinculados, vai entrar aqui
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
		endif
	
	//Destroi o objeto com os dados do cabecalho da guia
	oGuiOri:Destroy()
	
	endif
	
	if len(aProcByp)
		//Salva para consultas posteriores
		PLSSetHash(cChaveGui,aProcByp,@oBypFas)
	endif
	
	//Recupera dados do ambiente
	Eval(bRestore)
	
endif

return

/*/{Protheus.doc} PLChkPEG 
Verifica se o PEG está realmente vazia ao tentar  mudar de fase. Situações em que as guias estão com fase alterada,
por~em o PEG não, causavam alerta indevido.
@version 	P12
@since		31.10.16
/*/
Static function PLChkPEG(cAlias)
Local lRet := .T.
Local aArea	:= &(cAlias + "->(GetArea())")
Local cChave	:= Xfilial(cAlias) + BCI->(BCI_CODOPE + BCI_CODLDP + BCI_CODPEG)
//BD5-> índice 1 = BD5_FILIAL+BD5_CODOPE+BD5_CODLDP+BD5_CODPEG
//BE4-> índice 1 = BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG
IF cAlias == "BE4"
	BE4->(DbsetOrder(1))
	If BE4->(MsSeek(cChave))
		lRet := .F.
	EndIf
Else
	BD5->(DbsetOrder(1))
	If BD5->(MsSeek(cChave))
		lRet := .F.
	EndIf
EndIf	
RestArea(aArea)
Return lRet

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

/*/{Protheus.doc} PLDelManGl
//TODO Analisar quais glosas podem ser removidas
@author victor.silva
@since 13/03/2017
@param cCodGlo, characters, codigo da glosa a ser removida do campo de glosa manual 
/*/
function PLDelManGl(cCodGlo)
	local lRet := .F.

	do case
		case cCodGlo $ "057/058"
			lRet := .T.
		otherwise
			lRet := .F.
	endcase

return lRet

static function InsCri(cChavLib,cCodRDA,cCdTbPd,cCodPro,nQtdPro,cDente,cFaces)
local aRetSld		:= {.T.,{}}
local cLOCALExec	:= "2"
local cTpLocExec	:= "1" 
local cPLSOPMM	:= AllTrim(GetNewPar("MV_PLSOPMM","0,1,2,3,4,5,6,7,8,9"))
local cChvBE2Aux	:= ""
local cTpProc		:= AllTrim(BR8->(Posicione("BR8",1,xFilial("BR8") + cCdTbPd + cCodPro,"BR8_TPPROC")))
local nSaldo 		:= 0

//Posiciona na Guia de Origem
BEA->( DbSetOrder(12) )
If ! BEA->(MsSeek( xFilial("BEA") + cChavLib ))
   BEA->(DbSetOrder(1))
   BEA->(MsSeek( xFilial("BEA") + cChavLib ))
Endif

If BEA->(Found())
   BE2->(DbSetOrder(6)) // BE2_FILIAL+BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT+BE2_CODPAD+BE2_CODPRO+BE2_DENREG+BE2_FADENT
   cChvBE2Aux := BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT) + cCdTbPd + cCodPro + Space( TamSx3("BE2_CODPRO")[1] - Len(cCodPro) )  + cDente + Space( TamSx3("BE2_DENREG")[1]-Len(cDente) ) + cFaces + Space( TamSx3("BE2_FADENT")[1]-Len(cFaces) )
Endif

//Verifica se o procedimento esta na liberacao de origem
If !Empty(cChvBE2Aux) .And. PLSPOSGLO(PLSINTPAD(),__aCdCri098[1],__aCdCri098[2],cLOCALExec,'1',cTpLocExec) .And. PLSCHKCRI( {'BAU',cCodRda,__aCdCri098[1]} )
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

		If Empty(cTpProc) .Or. (!Empty(cTpProc) .and. !(AllTrim(cTpProc) $ cPLSOPMM))
			aRetSld[1] := .F.
			aAdd(aRetSld[2],__aCdCri098[1])
			aAdd(aRetSld[2],__aCdCri098[2])
		Endif
	Endif
Endif

//Verifica se a quantidade executada é maior do que a executada
if !Empty(cChvBE2Aux) .And. PLSPOSGLO(PLSINTPAD(),__aCdCri162[1],__aCdCri162[2],cLOCALExec,'1',cTpLocExec)
	If BE2->(MsSeek( xFilial("BE2") + cChvBE2Aux))	
		While !BE2->(Eof()) .and. xFilial("BE2") + cChvBE2Aux == BE2->(BE2_FILIAL+BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT+BE2_CODPAD+BE2_CODPRO+BE2_DENREG+BE2_FADENT)
			nSaldo += BE2->BE2_SALDO
			BE2->(DbSkip())
		Enddo
		
		if nQtdPro > nSaldo
			aRetSld[1] := .F.
			aAdd(aRetSld[2],__aCdCri162[1])
			aAdd(aRetSld[2],__aCdCri162[2])
		endif
	endIf	
endif

return aRetSld

//-------------------------------------------------------------------
/*/{Protheus.doc} SeekOldBDX

Analisa e recupera glosas anteriores na mudança de fase. Evitando que novas BDX sejam criadas desnecessariamente.

@author Rodrigo Morgon
@since 04/2017
@version P12
/*/
//-------------------------------------------------------------------
Static Function SeekOldBDX(aDadosBDX)
Local cQuery	:= ""
Local nQtdOldBDX := 0

cQuery := "SELECT BDX_FILIAL, BDX_CODPAD, BDX_CODPRO, BDX_ACAO, BDX_SEQUEN, BDX_VLRBPR, "
cQuery += "BDX_CODGLO, BDX_NIVEL, " + RetSQLName("BDX")+".R_E_C_N_O_ AS RECNOBDX "
cQuery += "FROM "+RetSQLName("BDX")+" WHERE "
cQuery += "BDX_FILIAL = '"+xFilial("BDX")+"' AND "
cQuery += "BDX_CODOPE = '"+aDadosBDX[1]+"' AND "
cQuery += "BDX_CODLDP = '"+aDadosBDX[2]+"' AND "
cQuery += "BDX_CODPEG = '"+aDadosBDX[3]+"' AND "
cQuery += "BDX_NUMERO = '"+aDadosBDX[4]+"' AND "
cQuery += "BDX_CODPAD = '"+aDadosBDX[5]+"' AND "
cQuery += "BDX_CODPRO = '"+aDadosBDX[6]+"' AND "
cQuery += "BDX_SEQUEN = '"+aDadosBDX[7]+"' AND "
cQuery += "BDX_CODGLO = '"+aDadosBDX[8]+"' AND "
cQuery += "BDX_TIPGLO = '1'  AND "
cQuery += "BDX_REGREC <> 'S' AND "	//Que ainda não tenham sido recuperadas
cQuery += "BDX_ACAO   <> ''  AND "	//Que tenham sido analisadas, isto é, que tenha ação
cQuery += "BDX_TIPREG <> '3' AND " //Impede que críticas de alerta (que não passam por análise) sejam recuperadas indevidamente
cQuery += "D_E_L_E_T_ = '*' "		//Já deletadas
cQuery += "ORDER BY BDX_CODPRO, R_E_C_N_O_ "

PLSQUERY(cQuery,"SEEKOLDBDX")

//Só busca valores deletados com ação diferente de vazio, logo, críticas que foram excluídas no retorno da fase
while SEEKOLDBDX->(!EoF())
	BDX->(DbGoTo(SEEKOLDBDX->RECNOBDX))
	
	//Se o valor de contrato do procedimento é o mesmo, continua com a recuperação
	if (aDadosBDX[9] == BDX->BDX_VLRBPR) .or. (BDX->BDX_VLRBPR == 0)
		//Recupera as glosas e descritivos anteriores
		If BDX->(Deleted())
			BDX->(RecLock("BDX",.F.))
			BDX->(DbRecall())
			BDX->BDX_REGREC := ""
			BDX->(MsUnLock())
			
			nQtdOldBDX++
		EndIf
	endif
		
	SEEKOLDBDX->(DbSkip())
enddo

Return nQtdOldBDX

//-------------------------------------------------------------------
/*/{Protheus.doc} PLVLBDXBD7

Atribui às composições do procedimento os valores obtidos após análise ou recuperação de glosa

@param		nRecnoBD6, 	int, 	Recno do evento cujas críticas serão recuperadas
@param		lRecGloMan, bool, 	Indica se é recuperação de glosa manual
@param		nRecnoGloM,	int, 	Recno do BDX que será recuperado (só utilizar se for recuperação de glosa manual, pois, nesse caso não percorre as glosas do evento

@author Rodrigo Morgon
@since 04/2017
@version P12
/*/
//-------------------------------------------------------------------
Function PLVLBDXBD7(nRecnoBD6,lRecGloMan,nRecnoGloM)

Local nLastGlo := ""

Default lRecGloMan	:= .F.	//Parametro que define se é recuperação de glosa manual. Se .T., o cálculo da BD7 é feito de outra forma.
Default nRecnoGloM 	:= 0	//Parâmetro do recno da BDX a ser considera no cálculo da BD7, preenchido SOMENTE se for recuperação de glosa manual.

//Garante posicionamento no recno enviado
BD6->(DbGoTo(nRecnoBD6))

//Busco toda BDX vinculada ao procedimento
//A partir dela, verifico a ação no campo BDX_ACAO e atribuo o valor para as BD7 relacionadas à BD6.
//BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_CODPAD+BDX_CODPRO+BDX_SEQUEN+BDX_CODGLO
BDX->(DbSetOrder(1))

//Percorro todas as BDX vinculadas a BD6 para atualizar o valor corretamente
//Testar na mudança de fase normal e análise, e depois com a recuperação
if BDX->(MsSeek(xFilial("BDX")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_CODPAD+BD6_CODPRO+BD6_SEQUEN)))
	while	BDX->(BDX_FILIAL+BDX_CODOPE+BDX_CODLDP+BDX_CODPEG+BDX_NUMERO+BDX_ORIMOV+BDX_CODPAD+BDX_CODPRO+BDX_SEQUEN) == ;
			BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_CODPAD+BD6_CODPRO+BD6_SEQUEN)
	
		if lRecGloMan .and. BDX->(Recno()) <> nRecnoGloM .and. nRecnoGloM > 0
			BDX->(DbGoTo(nRecnoGlom))
		endif
		
		//Se a ação dessa glosa não estiver preenchida (isto é, ainda não foi analisada), OU o código da glosa é igual à linha anterior, segue para o próximo registro da BDX.
		if Empty(BDX->BDX_ACAO) .or. BDX->BDX_CODGLO == nLastGlo
			BDX->(DbSkip())
			Loop
		else
			//Se não, armazena o código da glosa para comparação com o registro da próxima iteração.
			nLastGlo := BDX->BDX_CODGLO
		endif
	
		//Calculo o valor de glosa a partir do percentual atribuido na BDX para cada composição da BD7.
		if BD7->(MsSeek(xFilial("BD7")+BD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)))
			while !BD7->(Eof()) .And.   BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == ;
										BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
				
				BD7->(RecLock("BD7",.F.))			
				
				if BD7->BD7_VLRBPR == 0
					BD7->BD7_VLRBPR := Round((BD6->BD6_VLRBPR * BD7->BD7_PERCEN) / 100,2)
				endif				

				//Como a glosa manual é recupera no momento posterior à recuperação de glosas automaticas, incremento o valor de glosa e subtraio o valor pago e bases de refencia para co-participação
				if lRecGloMan .and. BDX->BDX_TIPGLO == '2'

					if BDX->BDX_PERGLO == 0
						BD7->BD7_VLRGLO := BD7->BD7_VLRGLO + BDX->BDX_VLRGLO
					else
						BD7->BD7_VLRGLO := BD7->BD7_VLRGLO + (Round((BDX->BDX_VLRMAN * BDX->BDX_PERGLO) * (BD7->BD7_PERCEN /100) / 100,2))
					endif
					BD7->BD7_VLRPAG := BD7->BD7_VLRPAG - (Round((BDX->BDX_VLRMAN * BDX->BDX_PERGLO) * (BD7->BD7_PERCEN /100) / 100,2))
					BD7->BD7_VLRBPF := BD7->BD7_VLRBPF - Round((BDX->BDX_VLRMAN * BDX->BDX_PERGLO) * (BD7->BD7_PERCEN /100) / 100,2)
					BD7->BD7_VLRTPF := BD7->BD7_VLRTPF - (BD7->BD7_VLRTPF - ((Round((BD7->BD7_VLRBPF * BD6->BD6_PERCOP) / 100,2) - Round(((BD7->BD7_VLRBPF * BD6->BD6_PERCOP) * BDX->BDX_PERGLO) / 10000,2))))
					
				else
					//Alterar para quando é BDX_ACAO = '2' (reconsiderar) e o PERGLO é 100, isto é, reconsiderou 100%, então não tem nenhum valor de glosa
					if BDX->BDX_PERGLO == 0
						BD7->BD7_VLRGLO := BDX->BDX_VLRGLO
					else
						BD7->BD7_VLRGLO := Round((BD7->BD7_VLRBPR * BDX->BDX_PERGLO) / 100,2)
					endif
					BD7->BD7_VLRBPF := Round((BD6->BD6_VLRBPF * BD7->BD7_PERCEN) / 100,2)
					BD7->BD7_VLRTPF := (Round((BD7->BD7_VLRBPF * BD6->BD6_PERCOP) / 100,2) - Round(((BD7->BD7_VLRBPF * BD6->BD6_PERCOP) * BDX->BDX_PERGLO) / 10000,2))					
					BD7->BD7_VLRPAG := BD7->BD7_VLRBPR - BD7->BD7_VLRGLO
				endif				
								
				BD7->(MsUnlock())
				BD7->(DbSkip())
			enddo
			
			//-----------------------------------------------------------------------------------
			//Após cálculo dos BD7, calculamos a coparticipação específica para esse procedimento
			//-----------------------------------------------------------------------------------
			BD6->(RecLock("BD6",.F.))
			
				nVlrTPF := Round((BD6->BD6_VLRBPF * BD6->BD6_PERCOP)/100,2)			
				nTotalTpf := nVlrTPF - Round((nVlrTPF * BDX->BDX_PERGLO)/100,2)
				
				if BDX->BDX_PERGLO == 0 .and. BDX->BDX_ACAO == "2" 
					//Toda a glosa foi reconsiderada, logo, não terá nenhum valor de glosa
					BD6->BD6_VLRTPF := nTotalTpf
				else
					if BD6->BD6_CONSFR == "1" .and. BD6->(FieldPos("BD6_F_VFRA")) > 0										
						if nTotalTpf > BD6->BD6_F_VFRA
							BD6->BD6_VLRTPF := BD6->BD6_F_VFRA
						else
							BD6->BD6_VLRTPF := nTotalTpf
						endif
					else
						BD6->BD6_VLRTPF := nTotalTpf
					endif
				endif
				
			BD6->(MsUnlock())		
		endif
		
		//Se foi recuperação de glosa manual, possui apenas um registro na BDX, sendo assim, sai do looping após a primeira execução.
		if lRecGloMan .and. nRecnoGloM > 0
			Exit
		else
			BDX->(DbSkip())
			Loop
		endif
	enddo
endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PLTOTGUIQR

Função responsável por totalizar os valores da guia baseada em query do banco de dados

@param		aChave, 	array, 		Dados da chave da guia que será processada. O formato do array deve ser: {cCodOpe,cCodLDP,cCodPeg,cNumero,cOriMov}
@param		cTipoGuia, caracter, 	Tipo da guia em processamento
@param		lGravaCob, boolean, 	Indica se serão gravados dados de cobrança

@author Rodrigo Morgon
@since 10/04/2017
@version P12
/*/
//-------------------------------------------------------------------
Function PLTOTGUIQR(aChave,cTipoGuia,lGravaCob) 
         
LOCAL cAlias		:= ""
Local nVlrPag		:= 0
Local nVlrGlo		:= 0
Local nVlrMan		:= 0
Local nVlrBpr		:= 0
Local nVlrPf		:= 0
Local nVlrBpf		:= 0
Local nVlrTpf		:= 0

DEFAULT aChave	:= {}
DEFAULT lGravaCob	:= .F.
DEFAULT cTipoGuia	:= ""
		
	/*
	aChave[1] = cCodOpe
	aChave[2] = cCodLDP
	aChave[3] = cCodPeg
	aChave[4] = cNumero
	aChave[5] = cOriMov
	*/
		
	//-----------------------------------------------------------------------------------------------------------
	//Atualiza os BD6 (procedimentos) de acordo com os valores obtidos na composição de cada procedimento (BD7).
	//-----------------------------------------------------------------------------------------------------------
	If AllTrim(TcGetDb()) = 'ORACLE'
		//-------
		//Oracle
		//-------
		cSql := "UPDATE " + RetSqlName("BD6") + " BD6 SET "
		cSql += "BD6.BD6_VLRPAG = SOMAVLRPAG, "
		cSql += "BD6.BD6_VLRGLO = SOMAVLRGLO, "
		cSql += "BD6.BD6_VLRMAN = SOMAVLRMAN, "
		cSql += "BD6.BD6_VLRBPR = SOMAVLRBPR, "
		cSql += "BD6.BD6_VLTXPG = SOMAVLTXPG, "
		cSql += "BD6.BD6_VLRPF  = CASE WHEN BD6.BD6_BLOCPA = '1' THEN 0 ELSE SOMAVLTPF - SOMAVLTXPG END, "
		cSql += "BD6.BD6_VLRBPF = SOMAVLBPF, "
		cSql += "BD6.BD6_VLRTPF = SOMAVLTPF "
		cSql += "FROM ( "
		cSql += 	"SELECT BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, BD7_SEQUEN, BD7_CODPAD, BD7_CODPRO, "
		cSql += 	"SUM(BD7_VLRPAG) SOMAVLRPAG, "
		cSql += 	"SUM(BD7_VLRGLO) SOMAVLRGLO, "
		cSql += 	"SUM(BD7_VLRMAN) SOMAVLRMAN, "
		cSql += 	"SUM(BD7_VLRBPR) SOMAVLRBPR, "
		cSql += 	"SUM(BD7_VLTXPG) SOMAVLTXPG, "
		cSql += 	"SUM(BD7_VLRTPF) SOMAVLTPF, "
		cSql +=	"SUM(BD7_VLRBPF) SOMAVLBPF "
		cSql += 	"FROM " + RetSqlName("BD7")
		cSql += 	" WHERE BD7_CODOPE = '" + aChave[1] + "' AND "
		cSql += 	"BD7_CODLDP = '" + aChave[2] + "' AND "
		cSql += 	"BD7_CODPEG = '" + aChave[3] + "' AND "
		cSql += 	"BD7_NUMERO = '" + aChave[4] + "' AND "
		cSql += 	"BD7_ORIMOV = '" + aChave[5] + "' "
		cSql += 	"GROUP BY BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, BD7_SEQUEN, BD7_CODPAD, BD7_CODPRO "
		cSql += 	" ) BD7 WHERE "
		cSql += "BD6.BD6_FILIAL = '" + xFilial("BD6") + "' AND "
		cSql += "BD6.BD6_CODOPE = BD7.BD7_CODOPE AND "
		cSql += "BD6.BD6_CODLDP = BD7.BD7_CODLDP AND "
		cSql += "BD6.BD6_CODPEG = BD7.BD7_CODPEG AND "
		cSql += "BD6.BD6_NUMERO = BD7.BD7_NUMERO AND "
		cSql += "BD6.BD6_ORIMOV = BD7.BD7_ORIMOV AND "
		cSql += "BD6.BD6_SEQUEN = BD7.BD7_SEQUEN AND "
		cSql += "BD6.BD6_CODPAD = BD7.BD7_CODPAD AND "
		cSql += "BD6.BD6_CODPRO = BD7.BD7_CODPRO "
		
		TCSQLExec(cSql)
	else
		//-----	
		//SQL
		//-----	
		cSql := "UPDATE BD6 SET "
		cSql += "BD6.BD6_VLRPAG = SOMAVLRPAG, "
		cSql += "BD6.BD6_VLRGLO = SOMAVLRGLO, "
		cSql += "BD6.BD6_VLRMAN = SOMAVLRMAN, "
		cSql += "BD6.BD6_VLRBPR = SOMAVLRBPR, "
		cSql += "BD6.BD6_VLTXPG = SOMAVLTXPG, "
		cSql += "BD6.BD6_VLRPF  = CASE WHEN BD6.BD6_BLOCPA = '1' THEN 0 ELSE SOMAVLTPF - SOMAVLTXPG END, "
		cSql += "BD6.BD6_VLRBPF = SOMAVLBPF, "
		cSql += "BD6.BD6_VLRTPF = SOMAVLTPF "
		cSql += "FROM " + RetSqlName("BD6") + " BD6 "
		cSql += "INNER JOIN ( "
		cSql += 	"SELECT BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, BD7_SEQUEN, BD7_CODPAD, BD7_CODPRO, "
		cSql += 	"SUM(BD7_VLRPAG) SOMAVLRPAG, "
		cSql += 	"SUM(BD7_VLRGLO) SOMAVLRGLO, "
		cSql += 	"SUM(BD7_VLRMAN) SOMAVLRMAN, "
		cSql += 	"SUM(BD7_VLRBPR) SOMAVLRBPR, "
		cSql += 	"SUM(BD7_VLTXPG) SOMAVLTXPG, "
		cSql += 	"SUM(BD7_VLRTPF) SOMAVLTPF, "
		cSql +=	"SUM(BD7_VLRBPF) SOMAVLBPF "
		cSql += 	"FROM " + RetSqlName("BD7")
		cSql += 	" WHERE BD7_FILIAL = '" + xFilial("BD7") + "' AND "
		cSql += 	"BD7_CODOPE = '" + aChave[1] + "' AND "
		cSql += 	"BD7_CODLDP = '" + aChave[2] + "' AND "
		cSql += 	"BD7_CODPEG = '" + aChave[3] + "' AND "
		cSql += 	"BD7_NUMERO = '" + aChave[4] + "' AND "
		cSql += 	"BD7_ORIMOV = '" + aChave[5] + "' "
		cSql += 	"GROUP BY BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, BD7_SEQUEN, BD7_CODPAD, BD7_CODPRO "
		cSql += 	" ) BD7 ON "
		cSql += "BD6.BD6_FILIAL = '" + xFilial("BD6") + "' AND "
		cSql += "BD6.BD6_CODOPE = BD7.BD7_CODOPE AND "
		cSql += "BD6.BD6_CODLDP = BD7.BD7_CODLDP AND "
		cSql += "BD6.BD6_CODPEG = BD7.BD7_CODPEG AND "
		cSql += "BD6.BD6_NUMERO = BD7.BD7_NUMERO AND "
		cSql += "BD6.BD6_ORIMOV = BD7.BD7_ORIMOV AND "
		cSql += "BD6.BD6_SEQUEN = BD7.BD7_SEQUEN AND "
		cSql += "BD6.BD6_CODPAD = BD7.BD7_CODPAD AND "
		cSql += "BD6.BD6_CODPRO = BD7.BD7_CODPRO "
		
		TCSQLExec(cSql)	
	endif
	
	
	//As querys abaixam atualizam a fase de todos os procedimentos de acordo com a fase do cabeçalho da guia. Foi necessário pois caso tenhamos uma guia que contenha procedimentos com glosas e outros não, 
	//o sistema não estava atualizando a fase dos procedimentos que não tinham gerado glosa, resultando em valores de cobrança incorretos.
	cSql := " UPDATE BD6 SET "
	cSql += " BD6.BD6_FASE = FASE "
	cSql += " FROM " + RetSqlName("BD6") + " BD6 "
	cSql += " INNER JOIN ( "
	cSql += 	" SELECT BD5_FASE FASE, BD5_CODOPE, BD5_CODLDP, BD5_CODPEG, BD5_NUMERO, BD5_ORIMOV " //BD5_CODOPE, BD5_CODLDP, BD5_CODPEG, BD5_NUMERO, BD5_ORIMOV "
	cSql += 	" FROM " + RetSqlName("BD5") 
	cSql += 	" WHERE BD5_FILIAL = '" + xFilial("BD5") + "' AND "
	cSql += 	" BD5_CODOPE = '" + aChave[1] + "' AND "
	cSql += 	" BD5_CODLDP = '" + aChave[2] + "' AND "
	cSql += 	" BD5_CODPEG = '" + aChave[3] + "' AND "
	cSql += 	" BD5_NUMERO = '" + aChave[4] + "' AND "
	cSql += 	" BD5_ORIMOV = '" + aChave[5] + "' "
	cSql += 	" ) BD5 ON "
	cSql += "BD6.BD6_FILIAL = '" + xFilial("BD6") + "' AND "
	cSql += "BD6.BD6_CODOPE = BD5.BD5_CODOPE AND "
	cSql += "BD6.BD6_CODLDP = BD5.BD5_CODLDP AND "
	cSql += "BD6.BD6_CODPEG = BD5.BD5_CODPEG AND "
	cSql += "BD6.BD6_NUMERO = BD5.BD5_NUMERO AND "
	cSql += "BD6.BD6_ORIMOV = BD5.BD5_ORIMOV "
	TCSQLExec(cSql)	
	
	cSql := " UPDATE BD7 SET "
	cSql += " BD7.BD7_FASE = FASE "
	cSql += " FROM " + RetSqlName("BD7") + " BD7 "
	cSql += " INNER JOIN ( "
	cSql += 	" SELECT BD5_FASE FASE, BD5_CODOPE, BD5_CODLDP, BD5_CODPEG, BD5_NUMERO, BD5_ORIMOV " //BD5_CODOPE, BD5_CODLDP, BD5_CODPEG, BD5_NUMERO, BD5_ORIMOV "
	cSql += 	" FROM " + RetSqlName("BD5") 
	cSql += 	" WHERE BD5_FILIAL = '" + xFilial("BD5") + "' AND "
	cSql += 	" BD5_CODOPE = '" + aChave[1] + "' AND "
	cSql += 	" BD5_CODLDP = '" + aChave[2] + "' AND "
	cSql += 	" BD5_CODPEG = '" + aChave[3] + "' AND "
	cSql += 	" BD5_NUMERO = '" + aChave[4] + "' AND "
	cSql += 	" BD5_ORIMOV = '" + aChave[5] + "' "
	cSql += 	" ) BD5 ON "
	cSql += "BD7.BD7_FILIAL = '" + xFilial("BD7") + "' AND "
	cSql += "BD7.BD7_CODOPE = BD5.BD5_CODOPE AND "
	cSql += "BD7.BD7_CODLDP = BD5.BD5_CODLDP AND "
	cSql += "BD7.BD7_CODPEG = BD5.BD5_CODPEG AND "
	cSql += "BD7.BD7_NUMERO = BD5.BD5_NUMERO AND "
	cSql += "BD7.BD7_ORIMOV = BD5.BD5_ORIMOV "
	TCSQLExec(cSql)	
	
	
	
	//----------------------------------------------------------------------
	//Query de busca dos valores da BD6 para gravação do cabeçalho (BD5/BE4)
	//----------------------------------------------------------------------
	cSql := "SELECT BD6.BD6_CODOPE, BD6.BD6_CODLDP, BD6.BD6_CODPEG, BD6.BD6_NUMERO, BD6.BD6_ORIMOV, BD6.BD6_NUMERO, BD6_PAGRDA, BD6_BLOCPA, "
	cSql += "SUM(BD6_VLRPAG) SOMAVLRPAG, "
	cSql += "SUM(BD6_VLRGLO) SOMAVLRGLO, "
	cSql += "SUM(BD6_VLRMAN) SOMAVLRMAN, "
	cSql += "SUM(BD6_VLRBPR) SOMAVLRBPR, "
	cSql += "SUM(BD6_VLTXPG) SOMAVLTXPG, "
	cSql += "SUM(BD6_VLRPF)  SOMAVLRPF, "
	cSql += "SUM(BD6_VLRBPF) SOMAVLRBPF, "
	cSql += "SUM(BD6_VLRTPF) SOMAVLRTPF "
	cSql += "FROM " + RetSqlName("BD6") + " BD6 "
	cSql += "WHERE "
	cSql += "BD6.BD6_FILIAL = '" + xFilial("BD6") + "' AND "
	cSql += "BD6.BD6_CODOPE = '" + aChave[1] + "' AND "
	cSql += "BD6.BD6_CODLDP = '" + aChave[2] + "' AND "
	cSql += "BD6.BD6_CODPEG = '" + aChave[3] + "' AND "
	cSql += "BD6.BD6_NUMERO = '" + aChave[4] + "' AND "
	cSql += "BD6.BD6_ORIMOV = '" + aChave[5] + "' "
	cSql += "GROUP BY BD6.BD6_CODOPE, BD6.BD6_CODLDP, BD6.BD6_CODPEG, BD6.BD6_NUMERO, BD6.BD6_ORIMOV, BD6.BD6_NUMERO, BD6_PAGRDA, BD6_BLOCPA"
	
	PlsQuery(cSql,'TrbTOTGUI')
	If !TrbTOTGUI->(Eof())
		BCL->(DbSetOrder(1))
		If BCL->(MsSeek(xFilial("BCL")+aChave[1]+cTipoGuia))
			cAlias := BCL->BCL_ALIAS
			
      		if &(cAlias)->(MsSeek(xFilial(cAlias)+aChave[1]+aChave[2]+aChave[3]+aChave[4]))
				&(cAlias)->(RecLock(cAlias,.F.))
				
				//Podemos ter procedimentos com bloqueio de pagamento ou não, necessitando verificar cada caso individualmente, para atualizar a BD5/BE4 de forma certa, pois antes pegava apenas
				//o primeiro resultado do recordset da query
				While !TrbTOTGUI->(Eof())	
					nVlrPag += TrbTOTGUI->SOMAVLRPAG
					nVlrGlo += TrbTOTGUI->SOMAVLRGLO
					nVlrMan += TrbTOTGUI->SOMAVLRMAN
					nVlrBpr += TrbTOTGUI->SOMAVLRBPR
					nVlrPf  += IIF(TrbTOTGUI->BD6_PAGRDA == '1' .OR. TrbTOTGUI->BD6_BLOCPA == '1',0,TrbTOTGUI->SOMAVLRPF)
					nVlrBpf += TrbTOTGUI->SOMAVLRBPF
					nVlrTpf += TrbTOTGUI->SOMAVLRTPF
					TrbTOTGUI->(DbSkip())
				EndDo
					
				&(cAlias+"->"+cAlias+"_VLRPAG")  := nVlrPag
				&(cAlias+"->"+cAlias+"_VLRGLO")  := nVlrGlo
				&(cAlias+"->"+cAlias+"_VLRMAN")  := nVlrMan
				&(cAlias+"->"+cAlias+"_VLRBPR")  := nVlrBpr
				If lGravaCob
					&(cAlias+"->"+cAlias+"_VLRPF")  := nVlrPf
					&(cAlias+"->"+cAlias+"_VLRBPF") := nVlrBpf
					&(cAlias+"->"+cAlias+"_VLRTPF") := nVlrTpf
				Endif
				
				&(cAlias)->(MsUnLock())
			endif
		Endif
	Endif
	TrbTOTGUI->(DbCloseArea())		

Return

//Função pra trazer hora:minuto:segundo:milissegundo atual
//Pode ajudar na hora de fazer conouts
Function PLSNOW() 
Local nHH := seconds() 
Local nMM := nHH //seconds() 
Local nSS := nHH //seconds() 
Local nMS := nHH //seconds() 

nHH := int(nHH/3600) 
nMM := int(nMM/60) - (nHH * 60)
nSS := int(nSS) - (nHH * 60 * 60) - (nMM * 60)
nMS := (nMS - int(nMS)) * 1000

Return strzero(nHH,2) + ":" + strzero(nMM,2) + ":" + StrZero(nSS, 2) + "." + StrZero(nMS,3)


//-------------------------------------------------------------------
/*/{Protheus.doc} PLTOTPEGQR

Função responsável por totalizar os valores da guia baseada em query do banco de dados

@param		aChave, 	array, 		Dados da chave da guia que será processada. O formato do array deve ser: {cCodOpe,cCodLDP,cCodPeg,cNumero,cOriMov}
@param		cTipoGuia, caracter, 	Tipo da guia em processamento
@param		lGravaCob, boolean, 	Indica se serão gravados dados de cobrança

@author Rodrigo Morgon
@since 10/04/2017
@version P12
/*/
//-------------------------------------------------------------------
Function PLTOTPEGQR(aChave)
         
LOCAL cAlias		:= ""
Local nVlrPag		:= 0
Local nVlrGlo		:= 0
Local nVlrApr		:= 0
Local nqtdPro		:= 0

DEFAULT aChave	:= {}
DEFAULT lGravaCob	:= .F.
DEFAULT cTipoGuia	:= ""
		
	/*
	aChave[1] = cCodOpe
	aChave[2] = cCodLDP
	aChave[3] = cCodPeg
	*/

	//----------------------------------------------------------------------
	//Query de busca dos valores da BD6 para gravação do cabeçalho (BD5/BE4)
	//----------------------------------------------------------------------
	cSql := "SELECT "
	cSql += "SUM(BD6_VLRPAG) SOMAVLRPAG, "
	cSql += "SUM(BD6_VLRGLO) SOMAVLRGLO, "
	cSql += "SUM(BD6_VLRAPR * BD6_QTDPRO) SOMAVLRAPR,  "
	cSql += "SUM(BD6_QTDPRO) SOMAQTDPRO  "
	cSql += "FROM " + RetSqlName("BD6") + " BD6 "
	cSql += "WHERE "
	cSql += "BD6.BD6_FILIAL = '" + xFilial("BD6") + "' AND "
	cSql += "BD6.BD6_CODOPE = '" + aChave[1] + "' AND "
	cSql += "BD6.BD6_CODLDP = '" + aChave[2] + "' AND "
	cSql += "BD6.BD6_CODPEG = '" + aChave[3] + "' "
//	cSql += "GROUP BY BD6.BD6_CODOPE, BD6.BD6_CODLDP, BD6.BD6_CODPEG, BD6.BD6_NUMERO, BD6.BD6_ORIMOV, BD6.BD6_NUMERO, BD6_PAGRDA, BD6_BLOCPA"
	
	PlsQuery(cSql,'TrbTOTPEG')
	If !TrbTOTPEG->(Eof())
		BCL->(DbSetOrder(1))
		If BCL->(MsSeek(xFilial("BCL")+aChave[1]+cTipoGuia))
			cAlias := BCL->BCL_ALIAS
			
			cSql := " Select Count(1) GUIA From "
			cSql += RetSqlName(cAlias)
			cSql += " Where "
			cSql += cAlias + "_FILIAL = '" + xFilial(cAlias) + "' AND "
			cSql += cAlias + "_CODOPE = '" + aChave[1] + "' AND "
			cSql += cAlias + "_CODLDP = '" + aChave[2] + "' AND "
			cSql += cAlias + "_CODPEG = '" + aChave[3] + "' "	
			//1
			PlsQuery(cSql,'QtdguiaPEG')
			
			nQtdPro	:= TrbTOTPEG->SOMAQTDPRO
			
      		if BCI->(MsSeek(xFilial("BCI")+aChave[1]+aChave[2]+aChave[3]))
				BCI->(RecLock("BCI",.F.))
				
				//Podemos ter procedimentos com bloqueio de pagamento ou não, necessitando verificar cada caso individualmente, para atualizar a BD5/BE4 de forma certa, pois antes pegava apenas
				//o primeiro resultado do recordset da query
				While !TrbTOTPEG->(Eof())	
					nVlrPag += TrbTOTPEG->SOMAVLRPAG
					nVlrGlo += TrbTOTPEG->SOMAVLRGLO
					nVlrApr += TrbTOTPEG->SOMAVLRAPR
					TrbTOTPEG->(DbSkip())
				EndDo
	
				BCI->BCI_VLRGUI 	:= nVlrPag
				BCI->BCI_VLRGLO 	:= nVlrGlo
				BCI->BCI_VLRAPR	:= nVlrApr
				BCI->BCI_QTDEVE	:= nQtdPro
				BCI->BCI_QTDDIG	:= QtdguiaPEG->GUIA
			
				BCI->(MsUnLock())
			endif
			QtdguiaPEG->(dbCloseArea())
		EndIf
	Endif
	TrbTOTPEG->(DbCloseArea())		

Return
   