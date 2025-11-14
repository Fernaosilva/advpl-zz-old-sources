#include "PROTHEUS.CH"
#include "PLSA992.ch"
#include "topconn.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ PLSA992  ณ Autor ณ PLS Team              ณ Data ณ 23/10/10 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Geracao do resumo para entrega do S.I.P a ANS              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ PLSA992()                                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ Nenhum                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static cMesIni

Function PLSA992()
	Local aDadUsr       	:= {}
	Local aSays 			:= {}
	Local aButtons 	   		:= {}
	Local aCabec        	:= { {"C๓d. Proced.","@!",50},{"Descricao de onde o proced. nao estแ cadastrado","@!",200} }
	Local nOpca 			:= 0
	Local nInt				:= 0
	Local nI				:= 0
	Local i					:= 0
	Local lExecCalc			:= .T.
	
	Private cCadastro 		:= STR0001 //"Geracao do Resumo para entrega do S.I.P a ANS"
	Private cPerg       	:= "PLSA992"
	Private cArqLog     	:= "plssip.log"
	Private lGerarLog   	:= If(file(cArqLog),.T.,.F.)
	Private nHorSIP     	:= 0
	Private nHorIni     	:= 0
	Private cFase	    	:= ""
	Private cSituac	   		:= ""
	Private aClasSup    	:= {}
	Private aClasInt    	:= {}
	Private aClasF     		:= {}
	Private aPeriodos 		:= {}
	Private aCriticas   	:= {}
	Private cOper   		:= PLSINTPAD()
	Private cRefIni   		:= ""
	Private cRefFim   		:= ""
	Private cRecon 			:= ""
	Private cCampo 			:= ""
	Private cTXTFase		:= GetNewPar("MV_PLFSSIP","4")
	Private cTXTSitu		:= GetNewPar("MV_PLSTSIP","1")
	Private cEmpInter 		:= GetNewPar("MV_PLSGEIN","9999")
	Private cGrpGer			:= GetNewPar("MV_PLGRSIP","0001")
	Private lDtDig 			:= GetNewPar("MV_PLSIPDT","1") == "1"       //1=  Dt Digitacao, 2= Dt Pagamento
	Private lExeBZW_Na 		:= ExistBlock("PL992DNAT")
	Private lExeBZZ_Na		:= ExistBlock("PL992CNAT")
	Private dDataIni		:=	dDataBase
	Private dDataFim		:= dDataBase
	Private lPLS992Cpo 		:=	.F.
	
	If ExistBlock("PLS992CPO")
		lPLS992Cpo 	:=.T.
		cCampo 		:= ExecBlock("PLS992CPO",.F.,.F.)//RETORNA O NOME DO CAMPO
	Endif
	
	For i:=1 to Len(cTXTFase)
		If Substr(cTXTFase,i,i) <>';'
			cFase+= "'"+Substr(cTXTFase,i,i)+"'"
			If i < Len(cTxtfase)
				cFase += ','
			Endif
		Endif
	Next
	
	For i:=1 to len(cTXTSitu)
		If Substr(cTXTSitu,i,i) <>';'
			cSituac+= "'"+Substr(cTXTSitu,i,i)+"'"
			If i < len(cTxtSitu)
				cSituac += ','
			Endif
		Endif
	Next
	
	BD5->(DBSetOrder(1)) // Cabecalho de Guia Ambulatorial
	BE4->(DBSetOrder(1)) // Cabecalho de Guia de Internacao
	BAQ->(DBSetOrder(1)) // Especialidades Medicas
	BG9->(DBSetOrder(1)) // Grupo / Empresa
	BT5->(DBSetOrder(1)) // Grupo / Empresa X Contratos
	BQC->(DBSetOrder(1)) // Sub Contratos
	
	If BR8->(Fieldpos("BR8_TPCONS")) ==0 .or. BZZ->(Fieldpos("BZZ_FILIAL")) == 0
		Alert("Existem campos necessแrios que nใo foram criados. Favor rodar o compatibilizador UPDPLSSIP")
		Return
	Endif
	/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	  ณ Ajusta perguntas                                      ณ
	  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	R992CriaSXB()
	CriaSX1() 
	
	/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	  ณ Monta texto para janela de processamento               ณ
	  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	AADD(aSays,STR0002) //"Efetua a geracao do resumo mensal do S.I.P para entrega a ANS, baseado nas definicoes"
	AADD(aSays,STR0003) //"da tabela de Naturezas de Saude."
	
	/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	  ณ Monta botoes para janela de processamento              ณ
	  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If( ConaOk(), FechaBatch(), nOpca:=0 ) }} )
	AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )
	
	/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	  ณ Exibe janela de processamento                            ณ
	  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	FormBatch( cCadastro, aSays, aButtons,, 160 )
	
	/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	  ณ Processa geracao do arquivo SIP                           ณ
	  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	If  nOpca == 1
		/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		  ณ Parametros:												        ณ
		  ณ mv_par01 // Data Inicio                                ณ
		  ณ mv_par02 // Data Fim                                   ณ
		  ณ mv_par03 // Reprocessamento ?                          ณ
		  ณ mv_par04 // Agrupa por UF?                             ณ
		  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
		Pergunte(cPerg,.F.)
		/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		  ณ Processa geracao do resumo do SIP                      ณ
		  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
		aadd(aPeriodos,{"01","02","03"})
		aadd(aPeriodos,{"04","05","06"})
		aadd(aPeriodos,{"07","08","09"})
		aadd(aPeriodos,{"10","11","12"})
		//
		cMesIni 	:= aPeriodos[MV_PAR02,1]
		cMesFim 	:= aPeriodos[MV_PAR02,3]
		cRefIni	:= MV_PAR01 + cMesIni+"00"
		cRefFim	:= MV_PAR01 + cMesFim+"99"
		
		If cMesFim $"03/12"
			cDia:= "31"
		Else
			cDia:= "30"
		Endif
		cRecon := Alltrim(MV_PAR01)+PADL(Alltrim(Str(MV_PAR02)),2,"0")
		//	
		If MV_PAR03 == 1 .Or.  MV_PAR07 == 1  
			lExecCalc := lExecutaCalc() 
		EndIf
	
		//ConOut('INICIO PROCESSAMENTO ROTINA PLSA992 '+"data" +dtoc(ddatabase)+"time "+Time() )
		If (MV_PAR03 == 1 .Or. MV_PAR03 == 2) .And. lExecCalc
			Proc2BarGauge( { || PLS992PROC()}	,STR0006 + " " + "/" + " ",STR0004,"") //"Gerando resumo S.I.P - "  "Processando Guias"
			Proc2BarGauge( { || PLS992REEM()}	,STR0006 + " " + "/" + " ","Processando Reembolso","") //"Gerando resumo S.I.P - "  "Processando Debitos e Creditos"
			Proc2BarGauge( { || PLS992DESP()}	,STR0006 + " " + "/" + " ","Processando debitos e creditos","") //"Gerando resumo S.I.P - "  "Processando Debitos e Creditos"
			Proc2BarGauge( { || PLS992ALTCUS()}	,STR0006 + " " + "/" + " ",STR0007,"") //"Gerando resumo S.I.P - "  "Processando Debitos e Creditos"
		Endif
		If MV_PAR07 == 1 .And. lExecCalc
			Proc2BarGauge( { || PLS992EXPOS()},"Resumo SIP " + " " + "/" + " ","Calculando Expostos" ,"")
		Endif
		If MV_PAR05 == 1
			Proc2BarGauge( { || CreateXMLSIP()},"Resumo SIP " + " " + "/" + " ","Gerando XML" ,"")
		Endif
		
		cMsg := "Geracao do resumo do SIP concluido." + chr(13) + chr(13)
		msgalert(cMsg,"Fim do processamento")
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Exibe tela com inconsistencias encontradas durante o processo...    ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If Len(aCriticas) > 0
			PlsCriGen(aCriticas, aCabec, "Criticas...")
		Endif
	Endif

Return .T.
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณPls132Procณ Autor ณ Pls-Team              ณ Data ณ 03.06.03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Processa geracao do resumo SIP                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ Pls132Proc()                                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ Nenhum                                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Generico                                                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ Nenhum                                                     ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PLS992Proc()
	Local cQuery 		:= ""
	Local cAlias    	:= "BD7QRY"
	Local aRetAux   	:={}
	
	Private cGrpGer   := GetNewPar("MV_PLGRSIP","0001")
	Private cUF       := ""
	Private cTpPlan   := ""
	Private cSegMen   := ""
	
	dDataIni 			:= cToD("01/"		+cMesIni+"/"+MV_PAR01)
	dDataFim 			:= cToD(cDia+"/"	+cMesFim+"/"+MV_PAR01)
	
	If MV_PAR03 == 1
		PLS992DEL(cGrpGer,cRecon)
	EndIf
		
	If lGerarLog
		PlsLogFil(Space(03)+"-> Processamento inicio -> "+AllTrim(Str(Seconds()-nHorSip,10,3))+" Segundo(s)",cArqLog)
		nHorSip := Seconds()
	Endif
	
	BA1->(DBSetOrder(2)) //Usuแrios
	BA3->(DBSetOrder(1)) //Familia
	BD5->(DBSetOrder(1)) //Cabecalho de Guia Ambulatorial
	BD6->(DBSetOrder(1)) //Itens de Guia
	BD7->(DBSetOrder(9)) //Composi็ใo dos Itens
	BE4->(DBSetOrder(1)) //Cabecalho de Guia de Internacao
	BAQ->(DBSetOrder(1)) //Especialidades Medicas
	BG9->(DBSetOrder(1)) //Grupo / Empresa
	BQC->(DBSetOrder(1)) //Sub Contratos
	BR8->(DBSetOrder(1)) //Tabela Padrใo
	/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	  ณ Monta tamanho da regua                                   ณ
	  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	BarGauge1Set(9)
	
	cQuery := "SELECT "
	cQuery +=" BD6_DTDIGI,BD6_QTDPRO,BD6_CODOPE,BD6_PROREL,BD7_NUMLOT,BD7_CODOPE,BD7_CODLDP,BD7_CODPEG,BD7_NUMERO,BD7_ORIMOV,BD7_SEQUEN, "
	cQuery +=" BD7_VLRPAG,BD7_CODRDA,BD7_CODPAD,BD7_CODPRO,BD7_DATPRO, BD7.R_E_C_N_O_ RECNOBD7,"
	cQuery +=" BD6_CODEMP,BD7_TIPGUI,BD6_OPEUSR,BD6_CODEMP,BD6_MATRIC,BD6_TIPREG,BD6_DIGITO,"
	cQuery +=" BD5_REGATE,BD5_GUESTO,BD5_GUIINT,BD5.R_E_C_N_O_ RECNOBD5,  "
	cQuery +=" BE4_DATPRO,BE4_HORPRO,BE4_DTALTA,BE4_HRALTA,BE4_GRPINT,BE4_TIPINT,BE4_REGINT,BE4_CID, "
	cQuery +=" BE4_CIDREA,BE4_TIPNAS,BE4_GUESTO,BE4_NASVIV,BE4_NASVPR, BE4_NASSIP, "
	cQuery +=" BR8_TPPROC,BR8_CLASP2,BR8_CLASIP,BR8_TPPROC,BR8_TPCONS,"
	cQuery +=" BG9_TIPO,
	cQuery +=" BAU_EST,BA1_CODPLA,BA1_VERSAO,BA1_DATNAS,BA1_OPEORI,BA1_OPEDES,BA3_CONEMP,BA3_VERCON,BA3_CODPLA,BA3_VERSAO, "
	cQuery +=" BAQ_ESPSP2, "

	If lPLS992Cpo
		cQuery += cCampo+", "//RETORNA O NOME DO CAMPO
	Endif
	
	cQuery +=" BA9A.BA9_CLASIP CLASCID , "
	cQuery +=" BA9B.BA9_CLASIP CLASCID2 "
	cQuery +=" FROM "+RetSqlName('BD7')+" BD7 "
	cQuery +=" INNER JOIN "+RetSqlName('BD6')+" BD6 ON BD6_FILIAL= BD7_FILIAL AND BD6_CODOPE= BD7_CODOPE "
	cQuery +=" AND BD6_CODLDP=BD7_CODLDP AND BD6_CODPEG=BD7_CODPEG AND BD6_NUMERO=BD7_NUMERO AND BD6_SEQUEN=BD7_SEQUEN "
	cQuery +=" AND BD6.D_E_L_E_T_ <>'*' "
	cQuery +=" LEFT JOIN "+RetSqlName('BE4')+" BE4 ON BE4_FILIAL= BD6_FILIAL AND BE4_CODOPE= BD6_CODOPE "
	cQuery +=" AND BE4_CODLDP=BD6_CODLDP AND BE4_CODPEG=BD6_CODPEG AND BE4_NUMERO=BD6_NUMERO AND BE4.D_E_L_E_T_ <>'*'  "
	cQuery +=" LEFT JOIN "+RetSqlName('BD5')+" BD5 ON BD5_FILIAL= BD7_FILIAL AND BD5_CODOPE= BD7_CODOPE "
	cQuery +=" AND BD5_CODLDP=BD6_CODLDP AND BD5_CODPEG=BD6_CODPEG AND BD5_NUMERO=BD6_NUMERO AND BD5.D_E_L_E_T_ <>'*'  "
	cQuery +=" INNER JOIN "+RetSqlName('BAQ')+" BAQ ON BAQ_FILIAL ='"+xFilial('BAQ')+"' AND BAQ_CODESP = BD6_CODESP "
	cQuery +=" AND BAQ_CODINT=BD6_CODOPE AND BAQ.D_E_L_E_T_ <>'*' "
	cQuery +=" INNER JOIN "+RetSqlName('BAU')+" BAU ON BAU_FILIAL ='"+xFilial('BAU')+"' AND BAU_CODIGO = BD7_CODRDA "
	cQuery +=" AND BAU.D_E_L_E_T_ <>'*'   "
	cQuery +=" INNER JOIN "+RetSqlName('BA1')+" BA1 ON BA1_FILIAL ='"+xFilial('BA1')+"' AND BA1_CODINT = BD6_CODOPE "
	cQuery +=" AND BA1_CODEMP=BD6_CODEMP AND BA1_MATRIC=BD6_MATRIC AND BA1_TIPREG=BD6_TIPREG AND BA1_DIGITO=BD6_DIGITO "
	cQuery +=" AND BA1.D_E_L_E_T_ <>'*'  "
	cQuery +=" INNER JOIN "+RetSqlName('BA3')+" BA3 ON BA3_FILIAL ='"+xFilial('BA3')+"' AND BA3_CODINT = BD6_OPEUSR "
	cQuery +=" AND BA3_CODEMP=BD6_CODEMP AND BA3_MATRIC=BD6_MATRIC AND BA3.D_E_L_E_T_<>'*' "
	cQuery +=" INNER JOIN "+RetSqlName('BG9')+" BG9 ON BG9_FILIAL ='"+xFilial('BG9')+"' AND BG9_CODINT = BD6_OPEUSR "
	cQuery +=" AND BG9_CODIGO=BD6_CODEMP AND BG9.D_E_L_E_T_ <>'*'  "
	cQuery +=" INNER JOIN "+RetSqlName('BR8')+" BR8 ON BR8_FILIAL= '"+xFilial('BR8')+"' AND BR8_CODPAD= BD6_CODPAD "
	cQuery +=" AND BR8_CODPSA=BD6_CODPRO AND BR8.D_E_L_E_T_ <>'*'   "
	cQuery +=" LEFT JOIN "+RetSqlName('BA9')+" BA9A ON BA9A.BA9_FILIAL='"+xFilial('BA9')+"' AND  BA9A.BA9_CODDOE = BE4_CID AND BA9A.D_E_L_E_T_ <>'*'  "
	cQuery +=" LEFT JOIN "+RetSqlName('BA9')+" BA9B ON BA9B.BA9_FILIAL='"+xFilial('BA9')+"' AND  BA9B.BA9_CODDOE = BE4_CIDREA AND BA9B.D_E_L_E_T_ <>'*' "
	
	cQuery +=" WHERE BD7_FILIAL ='"+xFilial('BD7') +"' "
	
	If lDtDig//Data Digitacao
		cQuery +=" AND BD7_CODOPE ='"+PLSINTPAD()+"' "
		cQuery +=" AND BD6_DTDIGI >='"+Dtos(dDataIni)+"' AND BD6_DTDIGI <='"+dtos(dDataFim)+"' "
	Else
		cQuery +=" AND BD7_OPELOT ='"+PLSINTPAD()+"' "
		cQuery +=" AND BD7_NUMLOT >='"+cRefIni+"' AND BD7_NUMLOT <='"+cRefFim+"' "
	Endif
	
	cQuery +=" AND BD7_CODEMP <>'"+cEmpInter +"' "
	cQuery +=" AND BD7_LIBERA <>'1' "
	cQuery += "AND BD7_FASE IN ("+cFase+") "
	cQuery += "AND BD7_SITUAC IN ("+cSituac+") "
	cQuery +=" AND BD7_BLOPAG <>'1' AND BD7.D_E_L_E_T_ <>'*'  "
	If MV_PAR03==2
		cQuery +=" AND BD7_RECSIP ='"+Space(Len(BD7->BD7_RECSIP))+"' "
	Endif
	cQuery +=" AND BR8_TPPROC ='0'   "
	
	//Desconsidera guias estornadas
	If FindFunction("PlReChvEst")
		aRetAux  := PlReChvEst("BD6",.T.,.F.,.T.,.F.,.F.,.F.)
		cQuery   += "AND " +aRetAux[1]
	Else
		cQuery   += "AND "
	Endif
	
	If !ExistBlock("PLS992FIL")
		cQuery +=" BD7_VLRPAG > 0  "
	Else
		cQuery += ExecBlock("PLS992FIL",.F.,.F.)
	Endif
	cQuery +=	"ORDER BY BD7_ORIMOV,BD7_CODOPE,BD7_CODLDP,BD7_CODPEG,BD7_NUMERO,BD7_SEQUEN " 

	cQuery := 	ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.F.,.T.)
	
	TcSetField(cAlias,"BA1_DATNAS","D",8,0)
	TcSetField(cAlias,"BD7_DATPRO","D",8,0)
	TcSetField(cAlias,"BE4_DTALTA","D",8,0)
	TcSetField(cAlias,"BE4_DATPRO","D",8,0)
	
	PLS992Calc(cAlias)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLS992CalcบAutor  ณMicrosiga           บ Data ณ  04/28/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PLS992Calc(cAlias)
	Local dDatPro 		:= dDataBase
	Local dDatNas 		:= dDataBase
	Local dDatPrinc		:= dDataBase
	Local cChave    	:= ""
	Local cNature   	:= ""
	Local cClaSip 		:= ""
	Local cEspec  		:= ""
	Local cTpCons 		:= ""
	Local cPrincInt 	:= ""
	Local cPrincAmb 	:= ""
	Local cRefer    	:= ""
	Local cClaSp2		:= ""
	Local cProRel		:= ""
	Local cChaveInt		:= ""
	Local lNasViv 		:= .F.
	Local lConsulta 	:= .F.
	Local	lRefAnt		:= .F.
	Local lFirst    	:= .T.	
	Local nValor    	:=	0
	Local nTotPeg   	:=	0
	Local nVlrMax   	:=	0
	Local nRefer    	:=	0
	//
	Private cGrpInt 	:= ""
	Private cNatCid 	:= ""
	Private cTpNas 	:= ""
	Private nNasVivo 	:= ""
	Private cNatPrinc	:=	""
	Private cCid 		:= ""
	Private cRegInt 	:= ""
	Private dDatInt 	:= ""
	Private dDatAlta	:= ""
	Private cHoraInt	:= ""
	Private cHorAlta	:= ""
	Private lRetViv	:= .F.
	
	(cAlias)->(DbGotop())
	While (cAlias)->(!EOF())
		If cAlias =="BD7QRY"
			If lDtDig
				nRefer:= Ascan( aPeriodos,{ |X| x[1] == Substr((cAlias)->BD6_DTDIGI,5,2) .or. x[2] == Substr((cAlias)->BD6_DTDIGI,5,2) .or. x[3] == Substr((cAlias)->BD6_DTDIGI,5,2)})
				cRefer:= Substr((cAlias)->BD6_DTDIGI,1,4)+PADL(Alltrim(STR(nRefer)),2,"0")
			Else
				nRefer:= Ascan( aPeriodos,{ |X| x[1] == Substr((cAlias)->BD7_NUMLOT,5,2) .or. x[2] == Substr((cAlias)->BD7_NUMLOT,5,2) .or. x[3] == Substr((cAlias)->BD7_NUMLOT,5,2)})
				cRefer:= Substr((cAlias)->BD7_NUMLOT,1,4)+PADL(Alltrim(STR(nRefer)),2,"0")
			Endif
		Else
			cRefer:= cRecon
		Endif
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณPOSICIONAR PRODUTO - BUSCAR BI3           		 ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If Empty((cAlias)->BA1_CODPLA)
			cPlano	:= (cAlias)->(BA3_CODPLA+BA3_VERSAO)
		Else
			cPlano	:= (cAlias)->(BA1_CODPLA+BA1_VERSAO)
		EndIf
		
		BI3->(DbSetOrder(1))
		If BI3->(DbSeek(xFilial("BI3")+cOper+cPlano))
			cSegmen := BI3->BI3_CODSEG
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณTIPO DE PLANO / CONTRATO                                     ณ
		//ณAnalisa o tipo de plano / contrato do usuario. As opcoes sao:ณ
		//ณ1 - Individual / Familiar                                    ณ
		//ณ2 - Coletivo Empresarial
		//ณ3-  Coletivo por Adesใo                                    ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If (cAlias)->BG9_TIPO == "1" //Pessoa Fisica
			cTpPlan	:= "1"
		Else
			BT5->(DbSetOrder(1))
			If BT5->(DbSeek(xFilial("BT5")+(cAlias)->(BD6_CODOPE+BD6_CODEMP+BA3_CONEMP+BA3_VERCON)))
				BII->(DbSetOrder(1))
				If BII->(DbSeek(xFilial("BII")+BT5->BT5_TIPCON))
					cTpPlan:= BII->BII_TIPPLA
				EndIf
			EndIf
		Endif
	
		cChave 		:= (cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)
		cGrpInt 	:= (cAlias)->BE4_GRPINT
		cRegInt 	:= (cAlias)->BE4_REGINT
		dDatInt 	:= (cAlias)->BE4_DATPRO
		dDatAlta	:= (cAlias)->BE4_DTALTA
		cHoraInt	:= (cAlias)->BE4_HORPRO
		cHorAlta	:= (cAlias)->BE4_HRALTA
		cTpNas  	:= (cAlias)->BE4_TIPNAS		
		cTipgui  	:= (cAlias)->BD7_TIPGUI
		cRegAte  	:= (cAlias)->BD5_REGATE
		cGuiInt 	:= (cAlias)->BD5_GUIINT		
		nRecBD5  	:= (cAlias)->RECNOBD5
		cOpeori  	:= (cAlias)->BA1_OPEORI
		cOpeDes  	:= (cAlias)->BA1_OPEDES
		dDatNas 	:= (cAlias)->BA1_DATNAS
		cBenef   	:= (cAlias)->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO)//(cAlias)->BENEF		
		cNumero 	:= (cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)
		nNasVivo 	:= (cAlias)->(BE4_NASVIV+BE4_NASVPR)
		lRetViv  	:= Empty((cAlias)->BE4_NASSIP)
		cUF    		:= Iif(MV_PAR04 ==1,(cAlias)->BAU_EST,space(2))		
		cNatCid 	:= Iif(Empty((cAlias)->BE4_CIDREA),(cAlias)->CLASCID,(cAlias)->CLASCID2)		
		cCID   		:= Iif(Empty((cAlias)->BE4_CIDREA),(cAlias)->BE4_CID,(cAlias)->BE4_CIDREA)
		cGuesto  	:= Iif(cTipGui<>'03',(cAlias)->BD5_GUESTO,(cAlias)->BE4_GUESTO)
		lFirst  	:= .T.
		cPrincInt	:= ""
		cPrincAmb	:= ""
		nTotPeg 	:= 0
		nVlrMax 	:= 0	
		nVlrMed  	:= 0	
		lNasViv 	:=.F.
		aClasInt 	:= {}
		aClasF 		:= {}
		
		IncProcG1("Processando PEG: " + cChave)
		
		While (cAlias)->(!EOF()) .And. cChave == (cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)

			cChaveIt	:= (cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
			cProduto	:= (cAlias)->(BD7_CODPAD+BD7_CODPRO)
			cClaSip 	:= (cAlias)->BR8_CLASIP
			cEspec  	:= (cAlias)->BAQ_ESPSP2
			cTpCons 	:= (cAlias)->BR8_TPCONS
			dDatPro 	:= (cAlias)->BD7_DATPRO
			nQtd    	:= (cAlias)->BD6_QTDPRO
			cProRel 	:= (cAlias)->BD6_PROREL
			nValor 		:= 0			
			
			If cTipGui <> '03' .And. cRegAte <>'1' .And. Empty(cProRel)
				lConsulta := PLSISCON((cAlias)->BD7_CODPAD,(cAlias)->BD7_CODPRO)
			Endif
			
			//Soma os valores da composicao do procedimento.
			While (cAlias)->(!EOF()) .And. cChaveIt == (cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
				BD7->(dbGoTo((cAlias)->RECNOBD7))
				If BD7->(FieldPos("BD7_RECSIP")) > 0
					BD7->(RecLock("BD7",.F.))
					BD7->BD7_RECSIP := cRecon
					BD7->(MsUnlock())
				EndIf
				
				//nValor - qdo implementar valor
				cClaSp2	:= (cAlias)->BR8_CLASP2 // caso procedimento esteja vinculado a um evento de interna็ใo
				nValor 	+= (cAlias)->BD7_VLRPAG
				nTotPeg 	+= (cAlias)->BD7_VLRPAG
				If lPLS992Cpo
					nValor  += &(cAlias+"->"+cCampo)
					nTotPeg += &(cAlias+"->"+cCampo)
				EndIf
				lRefAnt:= .F.
				(cAlias)->(dbSkip())
			EndDo
			
			If Empty(cProRel)
				If lDtDig
					nQtd := nQtd
				Else
					If ! cAlias $ "BD7CLO/REEM"
						lRefAnt:= PLS992QTD(Substr(cChaveIt,1,4),Substr(cChaveIt,5,4),Substr(cChaveIt,9,8),Substr(cChaveIt,17,8),Substr(cChaveIt,25,1),Substr(cChaveIt,26,3))
					EndIf
					nQtd := Iif(lRefAnt,0,nQtd)
				EndIf
			Else
				nQtd := 0
			EndIf
			
			//Grava a classifica็ใo de interna็ใo
			If !Empty(cClaSp2)
				aadd(aClasInt,{cClaSp2})
			EndIf
			
			If Substr(cClaSp2,1,1) == "F" .And. Ascan(aClasF, cClaSp2) == 0
				aadd(aClasF,{cClaSp2})
			EndIf
	
			//Se for procedimento relacionado tem que ver os dados do campo BD6_PROREL
			If ! Empty(cProrel)
				BR8->(DbSetorder(3))
				BR8->(DbSeek(xFilial('BR8')+cProRel))
				cClaSip := BR8->BR8_CLASIP
				cClaSp2 := BR8->BR8_CLASP2
			Else
				If nValor > nVlrMax  // verifica se jแ nใo foi computado
					cPrincInt := cClaSp2
					nVlrMax   := nValor
					cPrincAmb := cClaSip
					cSeqPrinc := Substr(cChaveIt,26,3)
					dDatPrinc := dDatPro
				EndIf
				
				If cAlias =='BD7CLO'
					nQtd 	:= -nQtd
					nValor	:= -nValor
				EndIf
			EndIf
			
			/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			  ณA. CONSULTAS MEDICAS.                											    	ณ
			  ณB. OUTROS ATENDIMENTOS AMBULATORIAIS.											    	ณ
			  ณC. EXAMES.                           											    	ณ
			  ณD. TERAPIAS.                         											    	ณ
			  ณI. PROCEDIMENTOS ODONTOLOGICOS.      											    	ณ
			  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
			If cTipGui <> '03' .And. cRegAte <>'1'
				If (lConsulta .Or. Substr(cClaSip,1,1)=="B")
					If cTpCons =='1' .And. lConsulta 
						cNature:= cEspec 
					Else
						cNature:= cClaSip
					EndIf
					
					If Empty(cNature)
						cNature := "A999"						
					EndIf
				Else
					//Exames
					cNature := VerNatIdade(cClaSip,cGrpGer,cClaSip,dDatNas,dDatPro)
				EndIf
				
				If Left(cNature,1) == "I"
					cNature :=	Get_I_BySip(cAlias,cNature,cCID,dDatPro,cNumero)
				EndIf
							
				cNature := PLS992grv(cGrpGer,cNature,cRecon,cRefer,cUF,cTpPlan,cSegmen,nQtd,nValor,.T.,.F.)
			EndIf
			
			//GRAVA BZW
			If ! Empty(cGuiInt) .Or. cTipgui='03'
				nQtd:= 0				
				
				If lFirst
					nQtd	:= 1
					lFirst	:= .F.
				EndIf
				
				cNature := Iif(Empty(cClaSp2), "I999", cClaSp2)
				cNature := ChangeBZZNature(cGrpGer,cNature,cRecon,cRefer,cUF,cTpPlan,cSegmen)
			EndIf
			GravaBZW(cAlias,cOpeOri,cOpeDes,cChaveIt,cProduto,nValor,cPlano,dDatpro,"",cNature,nQtd,cRecon,cBenef)
		EndDo

		//Soma medicamentos ao procedimento principal.
		nVlrMed := PLS992ProRel(cChave,cProduto,"2")
		nTotPeg += nVlrMed

		If nVlrMed > 0
			GravaBZW("",,,cChave,cSeqPrinc,nVlrMed)
			//EXAMES
			If cTipGui <> '03' .And. cRegAte <>'1'
				cNature :=	VerNatIdade(cPrincAmb,cGrpGer,cClaSip,dDatNas,dDatPrinc)

				If Left(cNature,1) == "I"
					cNature :=	Get_I_BySip(cAlias,cNature,cCID,dDatPro,cNumero)
				EndIf
															
				cNature :=	PLS992grv(cGrpGer,cNature,cRecon,cRefer,cUF,cTpPlan,cSegmen,0,nVlrmed,.T.,.F.)
			EndIf
		EndIf   
		
		//Guias Clonadas
		If cAlias =='BD7QRY' .And. !Empty(cGuesto)
			PLS992CLONE(Iif(cTipGui=='03','BE4','BD5'),cGuesto)
		EndIf

		/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		  ณE. TRATAMENTO DAS INTERNACOES.        											    	ณ
		  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
		If cTipGui =='03' .Or. !Empty(cGuiInt)
			lRet	:= PLS992Int(cGuiInt,cChave)	
			cNature	:= Get_E_ByInt(cAlias,cGrpInt,cPrincInt,cNature,cCid,dDatPro,aClasInt,@lNasViv)
			//PlsLogFil("Tipo Internacao;"+Iif(Empty(cGuiInt),cChave,cGuiInt)+";"+cNature,"guias.txt")
			/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			  ณVerifica se a internacao ja foi gravada.               						   ณ
			  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
			PLS992grv(cGrpGer,cNature,cRecon,cRefer,cUF,cTpPlan,cSegmen,1,nTotPeg,lRet,.T.,.F.,cChave)
			
			/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			  ณE2-Grava o Regime de Internacao.     												   ณ
			  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
			cNature	:= "E2" + Iif(cGrpInt=="5".and.cRegInt=="2","21",cRegInt) 
			//PlsLogFil("Regime Internacao;"+Iif(Empty(cGuiInt),cChave,cGuiInt)+";"+cNature,"guias.txt")
			PLS992grv(cGrpGer,cNature,cRecon,cRefer,cUF,cTpPlan,cSegmen,1,0,lRet,.F.,.T.)

			/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			  ณF. CAUSAS SELECIONADAS DA INTERNACAO													ณ
			  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
			If lRet
				cNature	:= PLS992grv(cGrpGer,"F",cRecon,cRefer,cUF,cTpPlan,cSegmen,1,0,.T.,.F.,.T.)
			EndIf
		
			//Gravar os subitens do F para o CID  e para os procedimentos
			If Len(aClasF) >0 
				Save_F_BZZ(aClasF,cGrpGer,cNature,cRecon,cRefer,cUF,cTpPlan,cSegmen,cNatCID)				
			Else
				cNatCid := Get_F_ByCid(cCid,cPrincInt)
				If Left(cNatCid,1) == "F" .And. lRet // gravo cNatCid (F11) somente se ้ a primeira vez
					PLS992grv(cGrpGer,cNatCid,cRecon,cRefer,cUF,cTpPlan,cSegmen,1,0,.T.,.F.,.F.)
				EndIf
			EndIf

			/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			  ณG. NASCIDO VIVO                                                    ณ
			  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
			If nNasVivo > 0 .And. lNasviv .And. lRetviv
				cChaveInt:= If(Empty(cGuiInt),Substr(cChave,1,24),cGuiInt)
				DbSelectArea("BE4")
				BE4->(DbSetOrder(1))           	
				If DbSeek(xFilial("BE4")+cChaveInt)
					BE4->(Reclock("BE4",.F.))
					BE4->BE4_NASSIP := cRecon
					BE4->(MsUnlock())
				EndIf
				
				DbSelectArea("BZZ")
				BZZ->(DbSetOrder(1))
				If DbSeek(Xfilial("BZZ")+cGrpGer+cRecon+cRefer+cUF+cTpPlan+cSegMen+"G")
					BZZ->(RecLock("BZZ",.F.))
					BZZ->BZZ_EVENTO += 1
				Else
					BZZ->(RecLock("BZZ",.T.))
					BZZ->BZZ_FILIAL := xFilial("BZZ")
					BZZ->BZZ_GRPGER := cGrpGer
					BZZ->BZZ_ITEM   := "G"
					BZZ->BZZ_PERIOD := cRecon
					BZZ->BZZ_REFERE := cRefer
					BZZ->BZZ_UF     := cUF
					BZZ->BZZ_TIPPLA := cTpPlan
					BZZ->BZZ_CODSEG := cSegMen
					BZZ->BZZ_EVENTO += nNasVivo
				EndIf
				BZZ->(MsUnlock())
			EndIf
		EndIf
	Enddo
	(cAlias)->(DbCloseArea())
	
	/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	  ณVerifica as guias de interna็ใo com apenas medicamentosณ
	  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	If cAlias =="BD7QRY"
		nVlrMED:= PLS992PROREL("","","3")
	EndIf
	
	If lGerarLog
		PlsLogFil(Space(03)+"-> Processamento Fim -> "+AllTrim(Str(Seconds()-nHorSip,10,3))+" Segundo(s)",cArqLog)
		nHorSip := Seconds()
	EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma   ณVerNatIdadeณ Autor ณ Pls-Team             ณ Data ณ 13.09.10 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao  ณ                                                            ณฑฑ
ฑฑณ           ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ*/
Static Function VerNatIdade(cNature,cGrpGer,cClaSip,dNasc,dAnalise)
	Local cNatureza 	:= cNature
	Local nIdade		:= 0
	
	BF0->(Dbsetorder(1))
	If BF0->(DbSeek(xFilial("BF0")+cGrpGer+cClaSip)) .And. BF0->BF0_NIVEL <>'1'
		If BF0->BF0_IDADE1 > 0
			nIdade := Calc_Idade(dAnalise,dNasc)
			If (nIdade < BF0->BF0_IDADE1 .or. nIdade > BF0->BF0_IDADE2)
				cNatureza := BF0->BF0_CODSUP
			EndIf
		ElseIf BF0->BF0_CLASSE ='1'//C10
			BF0->(DbSetOrder(3))
			If BF0->(DbSeek(xFilial("BF0")+cGrpGer+BF0->BF0_CODIGO))
				nIdade := Calc_Idade(dAnalise,dNasc)
				If (nIdade >= BF0->BF0_IDADE1 .And. nIdade <= BF0->BF0_IDADE2)
					cNatureza := BF0->BF0_CODSUP
				EndIf
			EndIf
		EndIf
	EndIf

	cNatureza :=	Iif(Empty(cNatureza),"A999",cNatureza)

Return cNatureza

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma   ณGravaBZW   ณ Autor ณ Pls-Team             ณ Data ณ 13.09.10 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao  ณGrava o BZW.                                                ณฑฑ
ฑฑณ           ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ*/
Static Function GravaBZW(cAlias,cOpOri,cOpDes,cItemKey,cProd,nValorPro,cCodPlano,dDataPro,cTpPlaBk,cClaSip,nQtdPro,cRec,cBenefic)
	Local cBenType	:= "2"
	
	BZW->(DbSetorder(1))

	If ! Empty(cAlias)
		cClaSip	:=	ChangeBZWNature(cClaSip,cItemKey,cProd)			


		// Exposi็ใo Beneficiario
		If cOpOri == cOpDes .And. cOpDes== cOper
			cBenType := "1"// beneficiแrio exposto
		EndIf

		If BZW->(DbSeek(xFilial("BZW")+cItemKey+cProd))
			BZW->(Reclock("BZW",.F.))
		Else
			BZW->(Reclock("BZW",.T.))
		EndIf
		//				
		BZW->BZW_FILIAL := xFilial("BZW")
		BZW->BZW_CODOPE := Substr(cItemKey,1,4)
		BZW->BZW_CODLDP := Substr(cItemKey,5,4)
		BZW->BZW_CODPEG := Substr(cItemKey,9,8)
		BZW->BZW_NUMERO := Substr(cItemKey,17,8)
		BZW->BZW_ORIMOV := Substr(cItemKey,25,1)
		BZW->BZW_SEQUEN := Substr(cItemKey,26,3)
		BZW->BZW_CODPAD := Substr(cProd,1,2)
		BZW->BZW_CODPRO := Substr(cProd,3,16)
		BZW->BZW_VLRPAG := nValorPro
		BZW->BZW_CODPLA := cCodPlano
		BZW->BZW_DATPRO := dDataPro
		BZW->BZW_TIPPLA := cTpPlaBk
		BZW->BZW_CLASIP := cClaSip
		BZW->BZW_QTDPRO := nQtdPro
		BZW->BZW_TPBENE := cBenType
		BZW->BZW_OPEUSR := Substr(cBenefic,1,4)
		BZW->BZW_CODEMP := Substr(cBenefic,5,4)
		BZW->BZW_MATRIC := Substr(cBenefic,9,6)
		BZW->BZW_TIPREG := Substr(cBenefic,15,2)
		BZW->BZW_DIGITO := Substr(cBenefic,17,2)
		BZW->BZW_PERIOD := cRec
	Else
		If BZW->(DbSeek(xFilial("BZW")+cItemKey+cProd))
			BZW->(Reclock("BZW",.F.))
			BZW->BZW_VLRPAG += nValorPro
		EndIf
	EndIf
				
	BZW->(MsUnlock())

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma   ณGet_E_ByIntณ Autor ณ Pls-Team             ณ Data ณ 17.10.10 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao  ณVerifica o tipo de internacao baseado no grupo de internaco-ณฑฑ
ฑฑณ           ณes.                                                         ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ*/
Static Function Get_E_ByInt(cAlias,cGrpInt,cPrincInt,cSip,cCid,dProced,aClasInt,lNasViv)
	Local cItemE		:= cSip
	Local nIdade		:=	Calc_Idade(dProced,(cAlias)->BA1_DATNAS)
	Local nParto		:=	0
	Local dAlta_E		:= dDataBase
	Local	dInter		:= dDataBase
	Local	cIntHora		:= ""
	Local	cAltaHora	:= ""

	If cAlias == "PROREL"
		dAlta_E		:= dProced
		dInter		:= dDatInt
		cIntHora		:= cHoraInt
		cAltaHora	:= cHorAlta
	ElseIf cAlias == "BD7QRY" .Or. cAlias == "ALTCUS"
		dAlta_E		:= (cAlias)->BE4_DTALTA 
		dInter		:= (cAlias)->BE4_DATPRO
		cIntHora		:= (cAlias)->BE4_HORPRO
		cAltaHora	:= (cAlias)->BE4_HRALTA	
	Else
		MsgAlert("Nใo foi possivel processar um item do Item E. Aias " + cAlias + "Nใo encontrado.")
	EndIf
	
	If cGrpInt =="1"   //Clinica E11
		cItemE	:="E1"+cGrpInt
	ElseIf cGrpInt== "2" //Cirurgica
		//verifica se existe classifica็ใo no procecimento principal
		If !(Empty(cPrincInt)) .And. (Alltrim(cPrincInt) >= "E121" .And. cPrincInt <= "E127")
			cItemE	:= cPrincInt
			If cItemE == "E124" .And. nIdade < 60
				cItemE	:="E1"+cGrpInt
			EndIf
		Else
			cItemE:="E1"+cGrpInt
		EndIf
	ElseIf cGrpInt =="3"//Obstetrica
		If Len(aClasInt) > 0
			nParto	:=	Ascan(aClasInt,{ |x| x[1] >= "E131" .And. x[1] < "E133"} )
			If nParto > 0
				cItemE := aClasInt[nParto,1]
				lNasViv := .T.
			Else
				cItemE:="E1"+cGrpInt
			EndIf
		Else
			cItemE:="E1"+cGrpInt
		EndIf
	ElseIf cGrpInt == "4"//Pediatrica
		If (cCid $"J45/J46" .or. (cCid >= "J00" .And. cCid <= "J22" )) .And. nIdade <= 5
			cItemE:= "E141"
		ElseIf cCid >="P00" .And. cCid <= "P96"
			If dAlta_E <= (dInter+2) .And. cAltaHora <= cIntHora //0 a 6 dias e 48 horas -E1421
				cItemE:="E1421"
			Else//0 a 28 dias - E142
				cItemE:="E142"					
			EndIf
		Else
			cItemE:= "E14"
		EndIf
	ElseIf cGrpInt == "5" // Psiquiatrica
		cItemE:= "E15"
	EndIf	
	
Return cItemE	

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma   ณGet_F_ByCidณ Autor ณ Pls-Team             ณ Data ณ 13.09.10 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao  ณVerifica se a CID que esta sendo processada deve, ser grava-ณฑฑ
ฑฑณ           ณda no item F.                                               ณฑฑ
ฑฑณ           ณOs Itens F111,F121,F131 e F141, sao tratados pelo codigo do ณฑฑ
ฑฑณ           ณno BRO_CLASP2                                               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ*/
Static Function Get_F_ByCid(cCid,cSIP)
	Local cItemF	:= cCid

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe o codigo do SIP, comecar com F, esta sendo tratado no array.ณ
	//ณaClasF                                                         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If Left(cSip,1) <> "F" .And.  Left(cItemF,1) <> "F"	
		If cCid >= "C00" .And. cCid <= "D48"//Item F1
			If Left(cCid,3) == "C50" .Or.  Left(cCid,3) == "D05" 
				cItemF	:= "F11"
			ElseIf Left(cCid,3) == "C53" .Or.  Left(cCid,3) == "D06"
				cItemF	:= "F12"			
			ElseIf (cCid >= "C18" .And. cCid <= "C20") .Or. (cCid >= "D010" .And. cCid <= "D012")
				cItemF	:= "F13"
			ElseIf Left(cCid,3) == "C61"
				cItemF	:= "F14"
			Else
				cItemF	:= "F1"
			EndIf
		ElseIf cCid >= "E10" .And. cCid <= "E14"//Item F2
			cItemF	:= "F2"
		ElseIf cCid >= "I00" .And. cCid <= "I99"//Item F3
			If Left(cCid,3) == "I21" .Or.  Left(cCid,3) == "I22"
				cItemF	:= "F31"
			ElseIf cCid >= "I10" .And. cCid <= "I15"
				cItemF	:= "F32"
			ElseIf cCid == "I500" 
				cItemF	:= "F33"
			ElseIf cCid >= "I60" .And. cCid <= "I69"				
				If Left(cCid,3) == "I64"
					cItemF	:= "F341"
				Else
					cItemF	:= "F34"
				EndIf
			Else
				cItemF	:= "F3"
			EndIf
		ElseIf cCid >= "J00" .And. cCid <= "J99"//Item F4
			If Left(cCid,3) == "J44"
				cItemF	:= "F41"
			Else
				cItemF	:= "F4"
			EndIf		
		ElseIf cCid >= "V01" .And. cCid <= "Y98"//Item F5
			cItemF	:= "F5"
		EndIf
	EndIf
		
Return cItemF


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma   ณSet_I_BySipณ Autor ณ Pls-Team             ณ Data ณ 17.09.10 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao  ณDependendo do codigo do SIP, verifica a face do dente e     ณฑฑ
ฑฑณ           ณa idade do beneficiario para decidir o codigo do SIP, cor-  ณฑฑ
ฑฑณ           ณreto.                                                       ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ*/
Static Function Get_I_BySip(cRecSet,cSIP,cCID,dDatPro,cChaveIte)
	Local cCodSip	:=	Alltrim(cSIP)
	Local dDatNas 	:=	(cRecSet)->BA1_DATNAS
	Local nIdade	:=	0
	Local cDente	:=	""
	Local aAreaBD5 := BD5->(getArea())

	//Procedimentos que dependem da face e ou idade do beneficiario.
	If ("|"+cCodSip) $ "|I33|I4|I5|I6|I7|I8|I9"
		nIdade := Calc_Idade(dDatPro,dDatNas)

		//Para este procedimento e necessario saber a face do dente		
		If ("|"+cCodSip) $ "|I5|I6|I7|I8|I9"
			BD5->(DbGoto(nRecBD5)) 
			BEA->(DbSetOrder(12))
			If BEA->(DbSeek(xFilial("BEA")+BD5->(BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO)))
				BE2->(DbSetOrder(1)) 
				If BE2->(DbSeek( xFilial("BE2")+BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT) ) )
					cDente	:=	Alltrim(BE2->BE2_DENREG)
				EndIf
				If Empty(cDente)
					PlsLogFil("Dente nใo localizado para o seguinte item no BEA: "+ BEA->(BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT) ,cArqLog)
				EndIf
			EndIf 
			RestArea(aAreaBD5)
		EndIf
		
		//Tratamento das exececoes do SIP.
		If cCodSip == "I33" .And. nIdade >= 12
			cCodSip := "I"
		ElseIf cCodSip == "I4" .And. nIdade < 12
			cCodSip := "I"		
		ElseIf cCodSip == "I5" .Or. cCodSip == "I6"
			If nIdade < 12 .And. Left(cDente,1) > "4"
				cCodSip	:= "I5"
			ElseIf nIdade > 11 .And. Left(cDente,1) < "5"
				cCodSip	:= "I6"
			Else
				cCodSip	:= "I"
			EndIf
		ElseIf cCodSip == "I7" 
			//Doencas do Periodonto ou Carie.
			If ("|"+Alltrim(cCID)) $ "|K044|K045|K052|K053|K054|K02|K020|K021|K022|K023|K029" ;
				.And. Right(cDente,1) <> "8" .And. nIdade > 11
				cCodSip := "I7"
			Else
				cCodSip := "I"
			EndIf
		ElseIf cCodSip == "I8" .Or. cCodSip == "I9"
			If nIdade < 12 .And. Left(cDente,1) > "4"
				cCodSip	:= "I8"
			ElseIf nIdade > 11 .And. Left(cDente,1) < "5"
				cCodSip	:= "I9"
			Else
				cCodSip	:= "I"
			EndIf		
		EndIf
	EndIf

Return cCodSip

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma   ณ CriaSX1   ณ Autor ณ Microsiga - PLS      ณ Data ณ 27.01.06 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao  ณ Atualiza SX1                                               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ*/
Static Function CriaSX1()
	
	Local aHelpPor := {}
	Local aHelpSpa := {}
	Local aHelpEng := {}
	
	DbselectArea("SX1")
	If SX1->(Dbseek(PADR('PLSA992',10)+'06')  .And. Empty(SX1->X1_F3) )
		SX1->(Reclock('SX1',.F.))
		SX1->(dbdelete())
		SX1->(MsUnlock())
	EndIf
	
	PutSx1( cPerg, "01", "Ano de Referencia ?","Ano de Referencia ?","Ano de Referencia ?","mv_ch1","C",4,0,2,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",,,,".PLSA9921.")
	PutSx1( cPerg, "02", "Periodo de Referencia?","Periodo de Referencia?","Periodo de Referencia?","mv_ch2","N",1,0,2,"C","","","","","mv_par02","1บ Trimestre"," ","","","2บ Trimestre","","","3บ Trimestre","","","4บ Trimestre","","","","","",,,,".PLSA9922.")
	PutSx1( cPerg, "03", "Reprocessamento?","Reprocessamento ?","Reprocessamento ?","mv_ch3","N",1,0,2,"C","","","","","mv_par03","Sim","Si ","Yes","","Nao","No","No","","","","","","","","","",,,,".PLSA9923.")
	PutSx1( cPerg, "04", "Agrupa por UF?","Agrupa por UF ?","Agrupa por UF ?","mv_ch4","N",1,0,2,"C","","","","","mv_par04","Sim","Si ","Yes","","Nao","No","No","","","","","","","","","",,,,".PLSA9924.")
	PutSx1( cPerg, "05", "Gera XML ? ","Gera XML ?","Gera XML ?","mv_ch5","N",1,0,2,"C","","","","","mv_par05","Sim","Si ","Yes","","Nao","No","No","","","","","","","","","",,,,".PLSA9925.")
	PutSx1( cPerg, "06", "Diretorio para XML ","Diretorio para XML ","Diretorio para XML ","mv_ch6","C",25,0,2,"G","","R992DI","","","mv_par06",""," ","","","","","","","","","","","","","","",,,,".PLSA9926.")
	PutSx1( cPerg, "07", "Calcula Expostos ? ","Calcula Expostos ? ","Calcula Expostos ? ","mv_ch7","N",1,0,2,"C","","","","","mv_par07","Sim","Si ","Yes","","Nao","No","No","","","","","","","","","",,,,".PLSA9927.")
	
	aHelpPor := {}
	aHelpSpa := {}
	aHelpEng := {}
	
	Aadd(aHelpPor,"Data inicial do periodo a ser prcessado." )
	
	PutSX1Help("P.PLSA9921.",aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor := {}
	
	Aadd(aHelpPor,"Data final do periodo a ser prcessado." )
	
	PutSX1Help("P.PLSA9922.",aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor := {}
	
	Aadd(aHelpPor,"Indica se ้ um reprocessamento." )
	
	PutSX1Help("P.PLSA9923.",aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor := {}
	
	Aadd(aHelpPor,"Indica se deve separar os resultados " )
	Aadd(aHelpPor,"por Unidade Federativa. " )
	
	PutSX1Help("P.PLSA9922.",aHelpPor,aHelpEng,aHelpSpa)

	AjustaSX1()

Return .T.               

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัอออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaSX1 บAutor  ณThiago Machado Correaบ Data ณ  24/08/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯอออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria o pergunte padrao                                       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                          บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AjustaSX1()
	Local cQuestion 	:=	 Padr(cPerg,10," ")
                           
	If SX1->(DbSeek(cQuestion+"03")) 
		SX1->(RecLock("SX1",.F.))
		SX1->X1_PERGUNT	:=	"Evento/Despesa?"
		SX1->X1_DEF01		:= "Gerar"
		SX1->X1_DEF02		:= "Atualizar"
		SX1->X1_DEF03		:= "Nใo processar"
		SX1->(MsUnLock())
	EndIf

	If SX1->(DbSeek(cQuestion+"05")) .And. ! Empty(SX1->(X1_DEF03))
		SX1->(RecLock("SX1",.F.))
		SX1->X1_DEF03	:= ""		
		SX1->(MsUnLock())
	EndIf
	
	If SX1->(DbSeek(cQuestion+"07")) .And. ! Empty(SX1->(X1_DEF03))
		SX1->(RecLock("SX1",.F.))
		SX1->X1_DEF03	:= ""
		SX1->(MsUnLock())
	EndIf	
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSA992   บAutor  ณMicrosiga           บ Data ณ  03/24/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function PLS992DEL(cGrupo,cRecon)

	TCSQLEXEC("DELETE FROM "+RetSQLName("BZZ")+" WHERE  BZZ_GRPGER='"+cGrupo+"' AND BZZ_PERIOD='"+cRecon+"' AND BZZ_UF <> 'FC' ")
	// limpa Flag da Referencia
	TCSQLEXEC("UPDATE "+RetSQLName("BD7")+" SET BD7_RECSIP='"+SPACE(4)+"' WHERE BD7_RECSIP='"+cRecon+"' ")
	TCSQLEXEC("DELETE FROM "+RetSQLName("BZW")+" WHERE  BZW_PERIOD='"+cRecon+"' ")
	TCSQLEXEC("UPDATE "+RetSQLName("BE4")+" SET BE4_NASSIP='"+SPACE(4)+"' WHERE BE4_NASSIP='"+cRecon+"' ")

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLS992ExplบAutor  ณMicrosiga           บ Data ณ  24/03/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta os codigos superiores da Natureza de Saude           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function PLS992Expl(cCodigo)
	DbSelectArea("BF0")
	DbSetOrder(1)

	If DbSeek(xFilial("BF0")+cGrpGer+cCodigo) .And. !Empty(BF0->BF0_CODSUP) .And. DbSeek(xFilial("BF0")+cGrpGer+BF0->BF0_CODSUP)
		aadd(aClasSup,{BF0->BF0_CODIGO,BF0->BF0_CLASSE,BF0->BF0_NIVEL})
		PLS992Expl(BF0->BF0_CODIGO)
	EndIf
	
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSA992   บAutor  ณMicrosiga           บ Data ณ  04/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function PLS992QTD(cCodOpe,cCodLdp,cCodPeg,cNumero,cOriMov,cSequen)
	Local aArea := GetArea()
	Local lRet 	:= .F.
	Local cQuery:= ""
		
	cQuery += "SELECT BD7_RECSIP, BD7_VLRPAG FROM "
	cQuery += +RetSqlName("BD7") +" "
	cQuery += " WHERE BD7_FILIAL='"+xFilial('BD7')+"' AND BD7_CODOPE ='"+cCodOpe+"' AND BD7_CODLDP ='"+cCodLdp+"' "
	cQuery += " AND BD7_CODPEG ='"+cCodPeg+"' AND BD7_NUMERO ='"+cNumero+"' "
	cQuery += " AND BD7_ORIMOV ='"+cOriMov+"' AND BD7_SEQUEN ='"+cSequen+"' "
	cQuery += " AND BD7_VLRPAG > 0 "
	cQuery += " AND BD7_NUMLOT <'"+cRefIni+"'  "
	//cQuery +=" AND BD7_NUMLOT >='"+cRefIni+"' AND BD7_NUMLOT <='"+cRefFim+"' "	
	cQuery += " AND BD7_RECSIP = '"+cRecon+"' "       //ARRUMAR
	cQuery += " AND BD7_LIBERA <>'1' "
	cQuery += " AND BD7_FASE IN ("+cFase+") "
	cQuery += " AND BD7_SITUAC IN ("+cSituac+") "
	cQuery += " AND BD7_BLOPAG <>'1' "
	cQuery += " AND D_E_L_E_T_<>'*' "
	
	cQuery := ChangeQuery(cQuery)
	//MEMOWRIT("QTDREC.SQL",cQuery)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TMPQRY",.F.,.T.)
	If TMPQRY->(!EOF())
		lRet:= .T.
	EndIf
	TMPQRY->(dbCloseArea())
	
	RestArea(aArea)
	
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSA992   บAutor  ณMicrosiga           บ Data ณ  05/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  Verifica se jแ foi contabilizada a qtde de interna็๕es    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PLS992Int(cGuiInt,cChave,lMed)
	Local cQuery := " "
	Local lRet := .T.
	Local cClasInt := ""
	Local nVlr :=0
	Local nVlrMax:=0
	Local cSql
	Default lMed := .F.
	
	If ! Empty(cGuiInt)
		cQuery:= " SELECT '02' TIPO,BD5_CODOPE CODOPE, BD5_CODLDP CODLDP,  BD5_CODPEG CODPEG, BD5_NUMERO NUMERO,BD5_ORIMOV ORIMOV,'' GRPINT,'' REGINT,'' CIDREA, "
		cQuery+= " '' DATPRO,'' DTALTA,'' HORPRO,'' HRALTA,'' CID,'' TIPNAS, 0 NASVIV, 0 NASVPR, '' NASSIP "
		cQuery+= " FROM "+RetSqlName('BD5')+" BD5 "
		cQuery+= " WHERE BD5_FILIAL = '"+xfilial('BD5')+"' "
		cQuery+="  AND BD5_GUIINT = '"+cGuiInt+"'  AND BD5.D_E_L_E_T_ <> '*' "
		cQuery+="  UNION "
		cQuery+=" SELECT '03' TIPO, BE4_CODOPE CODOPE,BE4_CODLDP CODLDP,BE4_CODPEG CODPEG,BE4_NUMERO NUMERO,BE4_ORIMOV ORIMOV,BE4_GRPINT,BE4_REGINT,BE4_CIDREA, "
		cQuery+=" BE4_DATPRO,BE4_DTALTA, BE4_HORPRO, BE4_HRALTA,BE4_CID,BE4_TIPNAS, BE4_NASVIV,BE4_NASVPR, BE4_NASSIP "
		cQuery+=" FROM "+RetSqlName('BE4')+" BE4 "
		cQuery+=" WHERE BE4_FILIAL = '"+xFilial('BE4')+"' "
		cQuery+="  AND BE4_CODOPE = '"+Substr(cGuiInt,1,4)+"'"
		cQuery+="  AND BE4_CODLDP = '"+Substr(cGuiInt,5,4)+"' "
		cQuery+="  AND BE4_CODPEG = '"+Substr(cGuiInt,9,8)+"' "
		cQuery+="  AND BE4_NUMERO = '"+Substr(cGuiInt,17,8)+"' "
		cQuery+="  AND BE4.D_E_L_E_T_ <> '*'
		
	Else
		cQuery:= " SELECT '02' TIPO,BD5_CODOPE CODOPE, BD5_CODLDP CODLDP,  BD5_CODPEG CODPEG, BD5_NUMERO NUMERO,BD5_ORIMOV ORIMOV,'' GRPINT,'' REGINT,'' CIDREA, "
		cQuery+= " '' DATPRO,'' DTALTA,'' HORPRO,'' HRALTA,'' CID, '' TIPNAS, 0 NASVIV, 0 NASVPR, ' ' NASSIP "
		cQuery+= " FROM "+RetSqlName('BD5')+" BD5 "
		cQuery+= " WHERE BD5_FILIAL = '"+xfilial('BD5')+"' "
		cQuery+="  AND BD5_GUIINT ='"+Substr(cChave,1,24)+"' AND BD5.D_E_L_E_T_ <> '*' "
	EndIf
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"INT",.F.,.T.)
	TCSETFIELD("INT","DTALTA","D",8,0)
	TCSETFIELD("INT","DATPRO","D",8,0)

	INT->(Dbgotop())
	nVlrMax:=0
	If !Empty(cGuiInt)//Se estou posicionada na GUIA SADT
		While INT->(!EOF())   // a query me trouxe a guia de interna็ใo e/ ou outras guias
			If !lMed .And. (INT->(CODOPE+CODLDP+CODPEG+NUMERO+ORIMOV)==cChave)
				INT->(Dbskip())
				Loop
			EndIf
			If INT->TIPO=='03'
				cGrpInt 	:= INT->GRPINT
				cRegInt 	:= INT->REGINT
				cCID   	:=IIF(Empty(INT->CIDREA),INT->CID,INT->CIDREA)
				dDatInt 	:= INT->DATPRO
				dDatAlta	:= INT->DTALTA
				cHoraInt	:= INT->HORPRO
				cHorAlta	:= INT->HRALTA
				cTpNas  	:= INT->TIPNAS
				nNasVivo := INT->NASVIV+INT->NASVPR
				lRetViv  := Empty(INT->NASSIP)
				If BA9->(dbSeek(xFilial('BA9')+cCID))
					cNatCid := BA9->BA9_CLASIP
				EndIf				
			EndIf
			//verifica se dแ pra sair caso lret jแ seja falso
			cQryBD7:= " SELECT BD7_TIPGUI, BD7_CODOPE,BD7_CODLDP, BD7_CODPEG,BD7_NUMERO,BD7_SEQUEN,BD7_ORIMOV, "
			cQryBD7+= " BD7_RECSIP,BD7_VLRPAG, "
			If lPLS992Cpo
				cQryBD7 += cCampo+", "     //RETORNA O NOME DO CAMPO
			EndIf
			cQryBD7+="  BD7_CODPAD,BD7_CODPRO "
			cQryBD7+= " FROM "+RetSqlName('BD7') +" BD7 "
			cQryBD7+=" WHERE BD7_FILIAL = '"+xfilial('BD7')+" ' "
			cQryBD7+=" AND BD7_CODOPE ='"+INT->CODOPE+"' "
			cQryBD7+=" AND BD7_CODLDP ='"+INT->CODLDP+"' "
			cQryBD7+=" AND BD7_CODPEG ='"+INT->CODPEG+"' "
			cQryBD7+=" AND BD7_NUMERO ='"+INT->NUMERO+"' "
			cQryBD7+=" AND BD7_BLOPAG <>'1' "
			cQryBD7+=" AND BD7_LIBERA <>'1' "
			If ! ExistBlock("PLS992FIL")
				cQryBD7 +=" AND BD7_VLRPAG > 0  "
			Else
				cQryBD7 += "AND "+ExecBlock("PLS992FIL",.F.,.F.)
			EndIf
			
			cQryBD7 := ChangeQuery(cQryBD7)
			dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQryBD7),"QRYBD7",.F.,.T.)
			
			QRYBD7->(Dbgotop())
			While QRYBD7->(!EOF())
				ChaveIt:= QRYBD7->BD7_CODOPE+QRYBD7->BD7_CODLDP+QRYBD7->BD7_CODPEG+QRYBD7->BD7_NUMERO+QRYBD7->BD7_SEQUEN
				BR8->(DbSeek(xFilial('BR8')+QRYBD7->BD7_CODPAD+QRYBD7->BD7_CODPRO) )
				
				While QRYBD7->(!EOF()) .And. ChaveIt==QRYBD7->BD7_CODOPE+QRYBD7->BD7_CODLDP+QRYBD7->BD7_CODPEG+QRYBD7->BD7_NUMERO+QRYBD7->BD7_SEQUEN
					
					nVlr+= QRYBD7->BD7_VLRPAG
					If lPLS992Cpo
						nVlr  += &("QRYBD7->"+cCampo)
					EndIf
					cClasInt:= BR8->BR8_CLASP2 // caso procedimento esteja vinculado a um evento de interna็ใo
					If !Empty(QRYBD7->BD7_RECSIP)
						lRet:=.F.
					EndIf
					QRYBD7->(Dbskip())
					
				Enddo
				If !Empty(cClasInt)
					aadd(aClasInt,{cClasInt})
				EndIf
				If nVlr > nVlrMax
					cPrincInt := cClasInt
					nVlrMax := nVlr
					
				EndIf
			Enddo
			QRYBD7->(Dbclosearea())
			INT->(dbSkip())
		Enddo
	Else
		While INT->(!EOF())
			cQryBD7:= " SELECT BD7_TIPGUI, BD7_CODOPE,BD7_CODLDP, BD7_CODPEG,BD7_NUMERO,BD7_SEQUEN,BD7_ORIMOV, "
			cQryBD7+= " BD7_RECSIP,BD7_VLRPAG, "
			If lPLS992Cpo
				cQryBD7 += cCampo+", "     //RETORNA O NOME DO CAMPO
			EndIf
			cQryBD7+= " BD7_CODPAD, BD7_CODPRO "
			cQryBD7+= " FROM "+RetSqlName('BD7') +" BD7 "
			cQryBD7+=" WHERE BD7_FILIAL = '"+xfilial('BD7')+" ' "
			cQryBD7+=" AND BD7_CODOPE ='"+INT->CODOPE+"' "
			cQryBD7+=" AND BD7_CODLDP ='"+INT->CODLDP+"' "
			cQryBD7+=" AND BD7_CODPEG ='"+INT->CODPEG+"' "
			cQryBD7+=" AND BD7_NUMERO ='"+INT->NUMERO+"' "
			cQryBD7+=" AND BD7_BLOPAG <>'1' "
			If ! ExistBlock("PLS992FIL")
				cQryBD7 +=" AND BD7_VLRPAG > 0  "
			Else
				cQryBD7 +=" AND "+ ExecBlock("PLS992FIL",.F.,.F.)
			EndIf
			
			cQryBD7+=" AND BD7_LIBERA <>'1' "
			
			cQryBD7 := ChangeQuery(cQryBD7)
			dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQryBD7),"QRYBD7",.F.,.T.)
			QRYBD7->(Dbgotop())
			While QRYBD7->(!EOF())
				ChaveIt:= QRYBD7->BD7_CODOPE+QRYBD7->BD7_CODLDP+QRYBD7->BD7_CODPEG+QRYBD7->BD7_NUMERO+QRYBD7->BD7_SEQUEN
				BR8->(DbSeek(xFilial('BR8')+QRYBD7->BD7_CODPAD+QRYBD7->BD7_CODPRO) )
				While QRYBD7->(!EOF()) .And. ChaveIt==QRYBD7->BD7_CODOPE+QRYBD7->BD7_CODLDP+QRYBD7->BD7_CODPEG+QRYBD7->BD7_NUMERO+QRYBD7->BD7_SEQUEN

					cClasInt:= BR8->BR8_CLASP2 // caso procedimento esteja vinculado a um evento de interna็ใo
					If !Empty(QRYBD7->BD7_RECSIP)
						lRet:=.F.
					EndIf
					QRYBD7->(Dbskip())
					
				Enddo
				If !Empty(cClasInt)
					aadd(aClasInt,{cClasInt})
				EndIf
			Enddo
			QRYBD7->(dbclosearea())
			INT->(Dbskip())
		Enddo
	EndIf
	
	INT->(DbCloseArea())
	If !lret
		cSql:= " UPDATE "+ RetSqlName('BZW') + " SET BZW_QTDPRO='0' "
		cSql+= " WHERE "
		cSql+= " BZW_FILIAL='"+xFilial('BZW')+"' "
		cSql+= " AND BZW_CODOPE='"+Substring(cChave,1,4)+"' "
		cSql+= " AND BZW_CODLDP='"+Substring(cChave,5,4)+"' "
		cSql+= " AND BZW_CODPEG='"+Substring(cChave,9,8)+"' "
		cSql+= " AND BZW_NUMERO='"+Substring(cChave,17,8)+"' "
		
		TCSQLExec(cSQL)
		
	EndIf

Return lret

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLS992Clone Autor ณMicrosiga           บ Data ณ  28/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  Verifica se deve estornar as guias clonadas               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static function PLS992Clone(cAlias,cChaveOri)
	Local cQuery    	:= ""
	Local cAliasQue   := "BD7CLO"
	
	cQuery := "SELECT "
	cQuery +=" BD6_DTDIGI,BD6_QTDPRO,BD6_CODOPE,BD6_PROREL,BD7_NUMLOT,BD7_CODOPE,BD7_CODLDP,BD7_CODPEG,BD7_NUMERO,BD7_ORIMOV,BD7_SEQUEN, "
	cQuery +=" BD7_VLRPAG,BD7_CODRDA,BD7_CODPAD,BD7_CODPRO,BD7_DATPRO,"
	cQuery +=" BD7.R_E_C_N_O_ RECNOBD7,"
	
	cQuery +=" BD6_CODEMP,BD7_TIPGUI,BD6_OPEUSR,BD6_CODEMP,BD6_MATRIC,BD6_TIPREG,BD6_DIGITO,"
	cQuery +=" BD5_REGATE,BD5_GUESTO,BD5_GUIINT,BD5.R_E_C_N_O_ RECNOBD5,  "
	cQuery +=" BE4_DATPRO,BE4_HORPRO,BE4_DTALTA,BE4_HRALTA,BE4_GRPINT,BE4_TIPINT,BE4_REGINT,BE4_CID, "
	cQuery +=" BE4_CIDREA,BE4_TIPNAS,BE4_GUESTO,BE4_NASVIV, BE4_NASVPR, BE4_NASSIP,"
	cQuery +=" BR8_TPPROC,BR8_CLASP2,BR8_CLASIP,BR8_TPPROC,BR8_TPCONS,"
	
	cQuery +=" BG9_TIPO,
	
	cQuery +=" BAU_EST,BA1_CODPLA,BA1_VERSAO,BA1_DATNAS,BA1_OPEORI,BA1_OPEDES,BA3_CONEMP,BA3_VERCON,BA3_CODPLA,BA3_VERSAO, "
	cQuery +=" BAQ_ESPSP2, "
	If lPLS992Cpo
		cQuery += cCampo+", "     //RETORNA O NOME DO CAMPO
	EndIf
	cQuery +=" BA9A.BA9_CLASIP CLASCID , "
	cQuery +=" BA9B.BA9_CLASIP CLASCID2 "
	
	cQuery +=" FROM "+RetSqlName('BD7')+" BD7 "
	cQuery +=" INNER JOIN "+RetSqlName('BD6')+" BD6 ON BD6_FILIAL= BD7_FILIAL AND BD6_CODOPE= BD7_CODOPE "
	cQuery +=" AND BD6_CODLDP=BD7_CODLDP AND BD6_CODPEG=BD7_CODPEG AND BD6_NUMERO=BD7_NUMERO AND BD6_SEQUEN=BD7_SEQUEN "
	cQuery +=" AND BD6.D_E_L_E_T_ <>'*' "
	cQuery +=" LEFT JOIN "+RetSqlName('BE4')+" BE4 ON BE4_FILIAL= BD6_FILIAL AND BE4_CODOPE= BD6_CODOPE "
	cQuery +=" AND BE4_CODLDP=BD6_CODLDP AND BE4_CODPEG=BD6_CODPEG AND BE4_NUMERO=BD6_NUMERO AND BE4.D_E_L_E_T_<>'*'  "
	cQuery +=" LEFT JOIN "+RetSqlName('BD5')+" BD5 ON BD5_FILIAL= BD6_FILIAL AND BD5_CODOPE= BD6_CODOPE "
	cQuery +=" AND BD5_CODLDP=BD6_CODLDP AND BD5_CODPEG=BD6_CODPEG AND BD5_NUMERO=BD6_NUMERO AND BD5.D_E_L_E_T_<>'*'  "
	cQuery +=" INNER JOIN "+RetSqlName('BAQ')+" BAQ ON BAQ_FILIAL ='"+xFilial('BAQ')+"' AND BAQ_CODESP = BD6_CODESP "
	cQuery +=" AND BAQ_CODINT=BD6_CODOPE AND BAQ.D_E_L_E_T_<>'*' "
	cQuery +=" INNER JOIN "+RetSqlName('BAU')+" BAU ON BAU_FILIAL ='"+xFilial('BAU')+"' AND BAU_CODIGO = BD7_CODRDA "
	cQuery +=" AND BAU.D_E_L_E_T_<>'*'   "
	cQuery +=" INNER JOIN "+RetSqlName('BA1')+" BA1 ON BA1_FILIAL ='"+xFilial('BA1')+"' AND BA1_CODINT = BD6_CODOPE "
	cQuery +=" AND BA1_CODEMP=BD6_CODEMP AND BA1_MATRIC=BD6_MATRIC AND BA1_TIPREG=BD6_TIPREG AND BA1_DIGITO=BD6_DIGITO "
	cQuery +=" AND BA1.D_E_L_E_T_<>'*' "
	cQuery +=" INNER JOIN "+RetSqlName('BA3')+" BA3 ON BA3_FILIAL ='"+xFilial('BA3')+"' AND BA3_CODINT = BD6_OPEUSR "
	cQuery +=" AND BA3_CODEMP=BD6_CODEMP AND BA3_MATRIC=BD6_MATRIC AND BA3.D_E_L_E_T_<>'*' "
	cQuery +=" INNER JOIN "+RetSqlName('BG9')+" BG9 ON BG9_FILIAL ='"+xFilial('BG9')+"' AND BG9_CODINT = BD6_OPEUSR "
	cQuery +=" AND BG9_CODIGO=BD6_CODEMP AND BG9.D_E_L_E_T_ <> '*'  "
	cQuery +=" INNER JOIN "+RetSqlName('BR8')+" BR8 ON BR8_FILIAL= '"+xFilial('BR8')+"' AND BR8_CODPAD= BD6_CODPAD "
	cQuery +=" AND BR8_CODPSA=BD6_CODPRO AND BR8.D_E_L_E_T_ <> '*'   "
	cQuery +=" LEFT JOIN "+RetSqlName('BA9')+" BA9A ON BA9A.BA9_FILIAL='"+xFilial('BA9')+"' AND  BA9A.BA9_CODDOE = BE4_CID AND BA9A.D_E_L_E_T_ <>'*'  "
	cQuery +=" LEFT JOIN "+RetSqlName('BA9')+" BA9B ON BA9B.BA9_FILIAL='"+xFilial('BA9')+"' AND  BA9B.BA9_CODDOE = BE4_CIDREA AND BA9B.D_E_L_E_T_ <>'*' "
	
	cQuery +=" WHERE BD7_FILIAL ='"+xFilial('BD7') +"' "
	cQuery +=" AND BD7_CODOPE='"+Substr(cChaveOri,1,4)+"' "
	cQuery +=" AND BD7_CODLDP='"+Substr(cChaveOri,5,4)+"' "
	cQuery +=" AND BD7_CODPEG='"+Substr(cChaveOri,9,8)+"' "
	cQuery +=" AND BD7_NUMERO='"+Substr(cChaveOri,17,8)+"' "
	cQuery +=" AND BD7_ORIMOV='"+Substr(cChaveOri,25,1)+"' "
	
	If lDtDig  // DATA DIGITACAO
		cQuery +=" AND BD7_CODOPE ='"+PLSINTPAD()+"' "
		cQuery +=" AND BD6_DTDIGI <'"+Dtos(dDataIni)+"' "
	Else
		cQuery +=" AND BD7_OPELOT ='"+PLSINTPAD()+"' "
		cQuery +=" AND BD7_NUMLOT <'"+cRefIni+"' "
	EndIf
	
	cQuery +=" AND BD7.D_E_L_E_T_ <>'*' "//AND BD7_CODOPE ='"+PLSINTPAD()+"' "
	cQuery +=" AND BD7_LIBERA <>'1' "
	cQuery += "AND  BD7_FASE IN ("+cFase+") "
	cQuery += "AND  BD7_SITUAC IN ("+cSituac+") "
	cQuery +=" AND BD7_BLOPAG <>'1' "
	If ! ExistBlock("PLS992FIL")
		cQuery +=" AND BD7_VLRPAG > 0   "
	Else
		cQuery += " AND "+ ExecBlock("PLS992FIL",.F.,.F.)
	EndIf
	cQuery +=" ORDER BY BD7_ORIMOV,BD7_CODOPE,BD7_CODLDP,BD7_CODPEG,BD7_NUMERO,BD7_SEQUEN "
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasQue,.F.,.T.)
	TCSETFIELD(cAliasQue,"BA1_DATNAS","D",8,0)
	TCSETFIELD(cAliasQue,"BD7_DATPRO","D",8,0)
	
	PLS992Calc(cAliasQue)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLS992ProRel Autor  ณMicrosiga         บ Data ณ  05/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se existe procedimentos relacionados              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParam     ณ cTipo: 1- Procedimentos Relacionados                      บฑฑ
ฑฑบ          ณ                                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PLS992ProRel(cChave,cproduto,cTipo)
	Local _nVlrMax 	:= 0
	Local _nTotPeg 	:= 0
	Local _nValor 		:= 0
	Local _nRefer 		:= 0	
	Local cAlias  		:= "PROREL"
	Local _cPlano	 	:= ""
	Local _cTpPLan	 	:= ""
	Local _cUF    	 	:= ""
	Local _cChave   	:= ""
	Local _cNumero 	:= ""
	Local _cTipgui 	:= ""
	Local _cBenef  	:= ""
	Local _cOpeori 	:= ""
	Local _cOpeDes  	:= ""
	Local _dDatNas  	:= ""
	Local _cGuiint 	:= ""
	Local _cChaveIt	:= ""
	Local _cProduto 	:= ""
	Local _cClasip 	:= ""
	Local _dDatPro 	:= ""
	Local _cNature 	:= ""
	Local _cClasp2		:= ""
	Local _cRefer 		:= ""
	Local _cSegMen		:= ""
	Local cChaveInt	:= ""
	Local _lFirst 		:= .T.
	Local lNasViv 		:= .F.	
	Local _aClasF 		:= {}
	Local bSeek

	DoConProRel(cAlias,cTipo,cChave,cFase,cSituac,cEmpInter,cProduto)
	
	PROREL->(Dbgotop())
	If cTipo <> "3"
		While PROREL->(!EOF())
			_nValor += PROREL->BD7_VLRPAG
			If lPLS992Cpo
				_nValor  += &("PROREL->"+cCampo)
			EndIf
			BD7->(DBGOTO(PROREL->RecnoBd7))
			BD7->(RecLock("BD7",.F.))
			BD7->BD7_RECSIP := cRecon
			BD7->(MsUnlock(PROREL->RecnoBd7))
			PROREL->(dbSkip())
		Enddo
	Else
		While PROREL->(!EOF())
			If lDtDig
				_nRefer:= Ascan( aPeriodos,{ |X| x[1] == Substr(PROREL->BD6_DTDIGI,5,2) .or. x[2] == Substr(PROREL->BD6_DTDIGI,5,2) .or. x[3] == Substr(PROREL->BD6_DTDIGI,5,2)})
				_cRefer:= Substr(PROREL->BD6_DTDIGI,1,4)+PADL(Alltrim(STR(_nRefer)),2,"0")
			Else
				_nRefer:= Ascan( aPeriodos,{ |X| x[1] == Substr(PROREL->BD7_NUMLOT,5,2) .or. x[2] == Substr(PROREL->BD7_NUMLOT,5,2) .or. x[3] == Substr(PROREL->BD7_NUMLOT,5,2)})
				_cRefer:= Substr(PROREL->BD7_NUMLOT,1,4)+PADL(Alltrim(STR(_nRefer)),2,"0")
			EndIf
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณPOSICIONAR PRODUTO - BUSCAR BI3           		ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If Empty(PROREL->BA1_CODPLA)
				_cPlano	:= PROREL->(BA3_CODPLA+BA3_VERSAO)
			Else
				_cPlano	:= PROREL->(BA1_CODPLA+BA1_VERSAO)
			EndIf
			
			BI3->(DbSetOrder(1))
			BI3->(DbSeek(xFilial("BI3")+cOper+_cPlano))
			_cSegmen := BI3->BI3_CODSEG
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณTIPO DE PLANO / CONTRATO                                     ณ
			//ณAnalisa o tipo de plano / contrato do usuario. As opcoes sao:ณ
			//ณ1 - Individual / Familiar                                    ณ
			//ณ2 - Coletivo Empresarial
			//ณ3-  Coletivo por Adesใo                                    ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If PROREL->BG9_TIPO == "1" //Pessoa Fisica
				_cTpPlan	:= "1"
			Else
				DbSelectArea("BT5")
				DbSetOrder(1)
				DbSeek(xFilial("BT5")+ PROREL->BD7_CODOPE+PROREL->BD7_CODEMP+PROREL->BA3_CONEMP+PROREL->BA3_VERCON)
				
				DbSelectArea('BII')
				DbSetOrder(1)
				If DbSeek(xFilial("BII")+BT5->BT5_TIPCON)
					
					_cTpPlan:= BII->BII_TIPPLA
				EndIf
			EndIf
			
			_cUF    		:= IIf(MV_PAR04 ==1, PROREL->BAU_EST,space(2))
			_cChave  	:= PROREL->BD7_CODOPE+PROREL->BD7_CODLDP+PROREL->BD7_CODPEG+PROREL->BD7_NUMERO+PROREL->BD7_ORIMOV
			_cNumero 	:= PROREL->BD7_CODOPE+PROREL->BD7_CODLDP+PROREL->BD7_CODPEG+PROREL->BD7_NUMERO
			_nVlrMax 	:= 0
			aClasInt 	:= {}
			_aClasF 		:= {}
			_cTipgui 	:= PROREL->BD7_TIPGUI
			_cBenef  	:= PROREL->BENEF
			_cOpeori		:= PROREL->BA1_OPEORI
			_cOpeDes	 	:= PROREL->BA1_OPEDES
			_dDatNas 	:= PROREL->BA1_DATNAS
			_cGuiint 	:= PROREL->BD5_GUIINT
			cGrpInt 		:= PROREL->BE4_GRPINT
			cTpNas  		:= PROREL->BE4_TIPNAS
			nNasVivo 	:= PROREL->BE4_NASVIV+PROREL->BE4_NASVPR
			lRetViv  	:= Empty(PROREL->BE4_NASSIP)
			cRegInt 		:= PROREL->BE4_REGINT
			cPrincInt	:= ""
			_lFirst 		:= .T.
			lNasViv 		:= .F.   
			
			IncProcG1("Processando PEG: " + _cChave)
			
			_nTotPeg := 0
			cCid := IIF(Empty(PROREL->BE4_CIDREA),PROREL->BE4_CID,PROREL->BE4_CIDREA)
			If BA9->(dbSeek(xFilial('BA9')+cCID))
				cNatCid := BA9->BA9_CLASIP
			EndIf
			
			While PROREL->(!EOF()) .And. _cChave == PROREL->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)
				
				_cChaveIt:= PROREL->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
				
				_nValor := 0
				_cproduto := PROREL->BD7_CODPAD+PROREL->BD7_CODPRO
				_cClasip := PROREL->BR8_CLASIP
				_dDatPro := PROREL->BD7_DATPRO
				_nQtd    := PROREL->BD6_QTDPRO
				
				While PROREL->(!EOF()) .And. _cChaveIt == PROREL->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
					_lRefant:= .F.
					If BD7->(FieldPos("BD7_RECSIP")) > 0
						BD7->(DBGOTO(PROREL->RecnoBd7))
						BD7->(RecLock("BD7",.F.))
						BD7->BD7_RECSIP := cRecon
						BD7->(MsUnlock(PROREL->RecnoBd7))
					EndIf
					//nValor - qdo implementar valor
					_cNature	:= PROREL->BR8_CLASIP
					_cClasp2	:= PROREL->BR8_CLASP2 // caso procedimento esteja vinculado a um evento de interna็ใo
					_nValor 	+= PROREL->BD7_VLRPAG
					_nTotPeg += PROREL->BD7_VLRPAG

					If lPLS992Cpo
						_nValor  += &("PROREL->"+cCampo)
						_nTotPeg += &("PROREL->"+cCampo)
					EndIf
					
					PROREL->(dbSkip())
				Enddo
				//grava a classifica็ใo de interna็ใo
				If !Empty(_cClasp2)
					aadd(aClasInt,{_cClasp2})
				EndIf
				//grava a classifica็ใo de interna็ใo
				
				If Substr(_cClasp2,1,1) == "F" .And. Ascan(_aClasF, _cClasp2) == 0
					aadd(_aClasF,{_cClasp2})
				EndIf
				
				//verifica quem ้ o procedimento principal
				
				If _nValor > _nVlrMax // verifica se jแ nใo foi computado
					cPrincInt	:= _cClasp2
					_nVlrMax   	:= _nValor
				EndIf
				
				If !Empty(_cGuiint) .or. _cTipgui='03'
					_nQtd:= 0
					If _lFirst
						_nQtd:= 1
						_lFirst := .F.
					EndIf
				EndIf
				//GRAVA BZW
				GravaBZW(cAlias,_cOpeOri,_cOpeDes,_cChaveIt,_cProduto,_nValor,_cPlano,_dDatpro,_cTpPlan,_cNature,_nQtd,cRecon,_cBenef)
			Enddo
			
			If _cTipGui =='03' .or. !Empty(_cGuiint)
				// Tenho que verificar se um dos dois jแ foi para o SIP e posicionar na guia principal
				lRet:= PLS992Int(_cGuiint,_cChave,.T.)
				
				_cNature := Get_E_ByInt(cAlias,cGrpInt,cPrincInt,_cNature,cCid,_dDatPro,aClasInt,@lNasViv)
				
				PLS992grv(cGrpGer,_cNature,cRecon,_cRefer,_cUF,_cTpPlan,_cSegmen,1,_nTotPeg,lRet,.T.,.F.,_cChave)
				
				/*-------------------Regime de interna็ใo------------------------*/
				_cNature:= "E2"+ Iif(cGrpInt=="5".and.cRegInt=="2","21",cRegInt)
				
				PLS992grv(cGrpGer,_cNature,cRecon,_cRefer,_cUF,_cTpPlan,_cSegmen,1,0,lRet,.F.,.T.)
				
				/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณF. CAUSAS SELECIONADAS DA INTERNAณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
				If lRet
					PLS992grv(cGrpGer,"F",cRecon,_cRefer,_cUF,_cTpPlan,_cSegmen,1,0,.T.,.F.,.T.)
				EndIf
				
				//gravar os subitens do F para o CID  e para os procedimentos
				If Len(_aClasF) >0  // procedimentos
					Save_F_BZZ(_aClasF,cGrpGer,_cNature,cRecon,_cRefer,_cUF,_cTpPlan,_cSegmen,cNatCID)								
				Else
					cNatCid := Get_F_ByCid(cCid,cPrincInt)
					If Substr(cNatCid,1,1) =="F" .And. lRet
						PLS992grv(cGrpGer,cNatCid,cRecon,_cRefer,_cUF,_cTpPlan,_cSegmen,1,0,.T.,.F.,.F.)
					EndIf					
				EndIf
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณG. NASCIDO VIVO																						ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If nNasVivo > 0 .And. lNasViv .And. lRetViv
					cChaveInt	:= If(Empty(_cGuiint),Substr(_cChave,1,24),_cGuiint)
					DbSelectArea("BE4")
					BE4->(DbSetOrder(1))
					If DbSeek(xFilial("BE4")+cChaveInt)
						BE4->(Reclock("BE4",.F.))
						BE4->BE4_NASSIP := cRecon
						BE4->(MsUnlock())
					EndIf
					DbSelectArea("BZZ")
					BZZ->(DbSetOrder(1))
					If DbSeek(Xfilial("BZZ")+cGrpGer+cRecon+_cRefer+_cUF+_cTpPlan+_cSegMen+"G")
						BZZ->(RecLock("BZZ",.F.))
						BZZ->BZZ_EVENTO += 1
					Else
						BZZ->(RecLock("BZZ",.T.))
						BZZ->BZZ_FILIAL := xFilial("BZZ")
						BZZ->BZZ_GRPGER := cGrpGer
						BZZ->BZZ_ITEM   := "G"
						BZZ->BZZ_PERIOD := cRecon
						BZZ->BZZ_REFERE := _cRefer
						BZZ->BZZ_UF     := _cUF
						BZZ->BZZ_TIPPLA := _cTpPlan
						BZZ->BZZ_CODSEG := _cSegMen
						BZZ->BZZ_EVENTO += nNasvivo //1
					EndIf
					BZZ->(MsUnlock())
				EndIf
			Else
				_cNature := "H"
				_cNature	:=	ChangeBZZNature(cGrpGer,_cNature,cRecon,_cRefer,_cUF,_cTpPlan,_cSegmen)						
				DbSelectArea("BZZ")
				BZZ->(DbSetOrder(1))
				If DbSeek(Xfilial("BZZ")+cGrpGer+cRecon+_cRefer+_cUF+_cTpPlan+_cSegMen+PADR(_cNature,Len(BZZ->BZZ_ITEM)),.F.)
					BZZ->(RecLock("BZZ",.F.))
				Else
					BZZ->(RecLock("BZZ",.T.))
				EndIf
				BZZ->BZZ_FILIAL := xFilial("BZZ")
				BZZ->BZZ_GRPGER := cGrpGer
				BZZ->BZZ_ITEM   := _cNature
				BZZ->BZZ_PERIOD := cRecon
				BZZ->BZZ_REFERE := _cRefer
				BZZ->BZZ_UF     := _cUF
				BZZ->BZZ_TIPPLA := _cTpPlan
				BZZ->BZZ_CODSEG := _cSegMen
				BZZ->BZZ_TOTAL += _nTotPeg
				BZZ->(MsUnlock())
				
			EndIf
		Enddo
	EndIf
	
	PROREL->(Dbclosearea())
Return(_nValor)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSA992   บAutor  ณMicrosiga           บ Data ณ  21/05/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ DEMAIS DESPESAS HOSPITALARES - DษBITOS E CRษDITOS          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PLS992Desp()
	Local cQuery := " "
	Local cRefer := ""
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Monta tamanho da regua                                                   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	BarGauge1Set(9)
	cQuery:= " SELECT 'DEB' TIPO, BGQ_CODIGO CODIGO,BGQ_CLASIP CLASIP,BGQ_NUMLOT NUMLOT,BAU_EST EST, -BGQ_VALOR VALOR, BGQ.R_E_C_N_O_ RECNODES, BGQ_TIPPLA TIPPLA,BGQ_CODSEG CODSEG"
	cQuery+= " FROM "+RetSqlName("BGQ")+" BGQ "
	cQuery+= " INNER JOIN "+RetSqlName('BAU')+" BAU ON BAU_FILIAL ='"+xFilial('BAU')+"' AND BAU_CODIGO = BGQ_CODIGO AND BAU.D_E_L_E_T_ <>'*' "
	cQuery+= " WHERE BGQ.D_E_L_E_T_<>'*'  AND BGQ_TIPO='1' AND BGQ_CLASIP <>'"+space(Len(BGQ->BGQ_CLASIP))+"' "
	cQuery +=" AND BGQ_NUMLOT >='"+cRefIni+"' AND BGQ_NUMLOT <='"+cRefFim+"' "
	If MV_PAR03==2
		cQuery +=" AND BGQ_RECSIP ='"+Space(Len(BGQ->BGQ_RECSIP))+"' "
	EndIf
	cQuery+= " UNION "
	cQuery+= " SELECT 'CRE' TIPO, BGQ_CODIGO CODIGO,BGQ_CLASIP CLASIP,BGQ_NUMLOT NUMLOT,BAU_EST EST, BGQ_VALOR VALOR, BGQ.R_E_C_N_O_ RECNODES, BGQ_TIPPLA TIPPLA,BGQ_CODSEG CODSEG "
	cQuery+= " FROM "+RetSqlName("BGQ")+" BGQ "
	cQuery+= " INNER JOIN "+RetSqlName('BAU')+" BAU ON BAU_FILIAL ='"+xFilial('BAU')+"' AND BAU_CODIGO = BGQ_CODIGO AND BAU.D_E_L_E_T_ <>'*' "
	cQuery+= " WHERE BGQ.D_E_L_E_T_<>'*' AND BGQ_TIPO='2' AND BGQ_CLASIP <>'"+space(Len(BGQ->BGQ_CLASIP))+"' "
	cQuery +=" AND BGQ_NUMLOT >='"+cRefIni+"' AND BGQ_NUMLOT <='"+cRefFim+"' "
	If MV_PAR03==2
		cQuery +=" AND BGQ_RECSIP ='"+Space(Len(BGQ->BGQ_RECSIP))+"' "
	EndIf
	cQuery+= " UNION "
	cQuery+= " SELECT 'BCE' TIPO, BCE_CODIGO CODIGO, BCE_CLASIP CLASIP,BCE_NUMLOT NUMLOT, BAU_EST EST, BCE_VLRAPT VALOR, "
	cQuery+= " BCE.R_E_C_N_O_ RECNODES,BCE_TIPPLA TIPPLA,BCE_CODSEG CODSEG FROM "+RetSqlName('BCE')+" BCE "
	cQuery+= " INNER JOIN "+RetSqlName('BAU')+" BAU ON BAU_FILIAL ='"+xFilial('BAU')+"' AND BAU_CODIGO = BCE_CODIGO AND BAU.D_E_L_E_T_ <>'*' "
	cQuery+="  WHERE BCE.D_E_L_E_T_<>'*' AND BCE_CLASIP <>'"+space(Len(BCE->BCE_CLASIP))+"' "
	cQuery +=" AND BCE_NUMLOT >='"+cRefIni+"' AND BCE_NUMLOT <='"+cRefFim+"' "
	If MV_PAR03==2
		cQuery +=" AND BCE_RECSIP ='"+Space(Len(BCE->BCE_RECSIP))+"' "
	EndIf
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"DESP",.F.,.T.)
	
	While DESP->(!EOF())
		
		IncProcG1("Processando RDA: " + DESP->CODIGO)
		
		nRefer:= Ascan( aPeriodos,{ |X| x[1] == Substr(DESP->NUMLOT,5,2) .or. x[2] == Substr(DESP->NUMLOT,5,2) .or. x[3] == Substr(DESP->NUMLOT,5,2)})
		cRefer:= Substr(DESP->NUMLOT,1,4)+PADL(Alltrim(STR(nRefer)),2,"0")
		
		cUF    := IIf(MV_PAR04 ==1,DESP->EST,space(2))
		
		cNature	:= DESP->CLASIP
		cTipPla 	:= DESP->TIPPLA
		cCodSeg 	:= DESP->CODSEG
		
		If DESP->TIPO =='BCE'
			
			BCE->(Dbgoto(DESP->RECNODES))
			BCE->(RecLock("BCE",.F.))
			BCE->BCE_RECSIP := cRecon
			BCE->(MsUnlock())
			
		Else
			BGQ->(Dbgoto(DESP->RECNODES))
			BGQ->(RecLock("BGQ",.F.))
			BGQ->BGQ_RECSIP := cRecon
			BGQ->(MsUnlock())
		EndIf
		
		DbSelectArea("BZZ")
		BZZ->(DbSetOrder(1))
		cNature	:=	ChangeBZZNature(cGrpGer,cNature,cRecon,cRefer,cUF,cTipPla,cCodSeg)								
		
		If DbSeek(Xfilial("BZZ")+cGrpGer+cRecon+cRefer+cUF+cTipPla+cCodSeg+PADR(cNature,Len(BZZ->BZZ_ITEM)),.F.)
			BZZ->(RecLock("BZZ",.F.))
		Else
			BZZ->(RecLock("BZZ",.T.))
		EndIf
		BZZ->BZZ_FILIAL := xFilial("BZZ")
		BZZ->BZZ_GRPGER := cGrpGer
		BZZ->BZZ_ITEM   := cNature
		BZZ->BZZ_PERIOD := cRecon
		BZZ->BZZ_REFERE := cRefer
		BZZ->BZZ_UF     := cUF
		BZZ->BZZ_TIPPLA := cTippla
		BZZ->BZZ_CODSEG := cCodSeg
		BZZ->BZZ_TOTAL += DESP->VALOR
		
		BZZ->(MsUnlock())
		
		DESP->(Dbskip())
	Enddo
	DESP->(DbcloseArea())

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLS992AltCบAutor  ณMicrosiga           บ Data ณ  06/01/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Busca valores de procedimentos de alto custo               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PLS992AltCus()
	Local _nVlrMax 	:=	0
	Local _nTotPeg 	:=	0
	Local _nValor 		:=	0
	Local _nRefer 		:=	0
	Local _nNasVivo	:=	0
	Local cAlias		:=	"ALTCUS"
	Local _cPlano 		:= ""
	Local _cSegMen 	:= ""
	Local _cTpPLan 	:= ""
	Local _cUF    		:= ""
	Local _cChave  	:=	""
	Local _cNumero 	:= ""
	Local _cTipgui  	:= ""
	Local _cBenef   	:= ""
	Local _cOpeori  	:= ""
	Local _cOpeDes  	:= ""
	Local _dDatNas  	:= ""
	Local _cGuiint 	:= ""
	Local _cChaveIt	:= ""
	Local _cProduto 	:= ""
	Local _cClasip 	:= ""
	Local _dDatPro 	:= ""
	Local _cNature 	:= ""
	Local _cClasp2		:= ""
	Local _cRefer 		:= ""
	Local _lFirst 		:= .T.
	Local lNasViv 		:= .F.
	Local _aClasF 		:= {}	
	Local bSeek	

	Private cGrpInt 	:= ""
	Private cRegInt 	:= ""
	Private cCID   	:= ""
	Private cNatCID   := ""
	Private dDatInt	:= dDataBase
	Private dDatAlta	:= dDataBase
	Private cHoraInt	:=	""
	Private cHorAlta	:=	""
	
	If MV_PAR04==1
		bSeek := { || DbSeek(Xfilial("BZZ")+cGrpGer+cRecon+_cRefer+_cUF+_cTpPlan+_cSegMen+PADR(_cNature,Len(BZZ->BZZ_ITEM)),.F.)}
	Else
		bSeek := { || DbSeek(Xfilial("BZZ")+cGrpGer+cRecon+_cRefer+space(2)+_cTpPlan+_cSegMen+PADR(_cNature,Len(BZZ->BZZ_ITEM)),.F.)}
	EndIf
	
	BarGauge1Set(9)

	//Executa a consulta para obter os procedimentos de alto custo.
	DoConsAltCus(cAlias)
	
	(cAlias)->(Dbgotop())
	
	While (cAlias)->(!EOF())
		If lDtDig
			_nRefer:= Ascan( aPeriodos,{ |X| x[1] == Substr((cAlias)->BD6_DTDIGI,5,2) .or. x[2] == Substr((cAlias)->BD6_DTDIGI,5,2) .or. x[3] == Substr((cAlias)->BD6_DTDIGI,5,2)})
			_cRefer:= Substr((cAlias)->BD6_DTDIGI,1,4)+PADL(Alltrim(STR(_nRefer)),2,"0")
		Else
			_nRefer:= Ascan( aPeriodos,{ |X| x[1] == Substr((cAlias)->D1_DTDIGIT,5,2) .or. x[2] == Substr((cAlias)->D1_DTDIGIT,5,2) .or. x[3] == Substr((cAlias)->D1_DTDIGIT,5,2)})
			_cRefer:= Substr((cAlias)->D1_DTDIGIT,1,4)+PADL(Alltrim(STR(_nRefer)),2,"0")
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณPOSICIONAR PRODUTO - BUSCAR BI3           		ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If Empty((cAlias)->BA1_CODPLA)
			_cPlano	:= (cAlias)->BA3_CODPLA+(cAlias)->BA3_VERSAO
		Else
			_cPlano	:= (cAlias)->BA1_CODPLA+(cAlias)->BA1_VERSAO
		EndIf
		
		BI3->(DbSetOrder(1))
		BI3->(DbSeek(xFilial("BI3")+cOper+_cPlano))
		_cSegmen := BI3->BI3_CODSEG
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณTIPO DE PLANO / CONTRATO                                     ณ
		//ณAnalisa o tipo de plano / contrato do usuario. As opcoes sao:ณ
		//ณ1 - Individual / Familiar                                    ณ
		//ณ2 - Coletivo Empresarial
		//ณ3-  Coletivo por Adesใo                                    ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If (cAlias)->BG9_TIPO == "1" //Pessoa Fisica
			_cTpPlan	:= "1"
		Else
			BT5->(DbSetOrder(1))
			BT5->(DbSeek(xFilial("BT5")+ (cAlias)->BD7_CODOPE+(cAlias)->BD7_CODEMP+(cAlias)->BA3_CONEMP+(cAlias)->BA3_VERCON))
			
			DbSelectArea('BII')
			DbSetOrder(1)
			If DbSeek(xFilial("BII")+BT5->BT5_TIPCON)
				_cTpPlan:= BII->BII_TIPPLA
			EndIf
		EndIf
		
		_cUF    	:= IIf(MV_PAR04 ==1, (cAlias)->BAU_EST,space(2))
		_cChave  := (cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)
		_cNumero := (cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)
		_nVlrMax := 0
		
		aClasInt := {}
		_cTipgui := (cAlias)->BD7_TIPGUI
		_cBenef  := (cAlias)->BENEF
		_cOpeori := (cAlias)->BA1_OPEORI
		_cOpeDes := (cAlias)->BA1_OPEDES
		_dDatNas := (cAlias)->BA1_DATNAS
		_cGuiint := (cAlias)->BD5_GUIINT
		cGrpInt  := (cAlias)->BE4_GRPINT
		cRegInt  := (cAlias)->BE4_REGINT
		lRetviv  := (cAlias)->BE4_NASSIP
		cCID     := IIF(Empty((cAlias)->BE4_CIDREA),(cAlias)->BE4_CID,(cAlias)->BE4_CIDREA)
		If BA9->(dbSeek(xFilial('BA9')+cCID))
			cNatCid := BA9->BA9_CLASIP
		EndIf
		dDatInt  := (cAlias)->BE4_DATPRO
		dDatAlta := (cAlias)->BE4_DTALTA
		cHoraInt := (cAlias)->BE4_HORPRO
		cHorAlta := (cAlias)->BE4_HRALTA
		//_cTpNas  := (cAlias)->BE4_TIPNAS
		_nNasVivo:= (cAlias)->BE4_NASVIV + (cAlias)->BE4_NASVPR
		cPrincInt := ""
		_lFirst    := .T.
		lNasViv := .F.
		IncProcG1("Processando PEG: " + _cChave)
		_nTotPeg := 0
		_aClasF := {}
		While (cAlias)->(!EOF()) .And. _cChave == (cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)
			
			_cChaveIt	:= (cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
			_cProduto 	:= (cAlias)->BD7_CODPAD+(cAlias)->BD7_CODPRO
			_cClasip 	:= (cAlias)->BR8_CLASIP
			_dDatPro 	:= (cAlias)->BD7_DATPRO
			_nQtd    	:= (cAlias)->BD6_QTDPRO
			_nValor		:= 0			
			
			While (cAlias)->(!EOF()) .And. _cChaveIt == (cAlias)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
				_lRefant:= .F.
				If BD7->(FieldPos("BD7_RECSIP")) > 0
					BD7->(DBGOTO((cAlias)->RecnoBd7))
					BD7->(RecLock("BD7",.F.))
					BD7->BD7_RECSIP := cRecon
					BD7->(MsUnlock((cAlias)->RecnoBd7))
				EndIf
				_cNature := (cAlias)->BR8_CLASIP
				_cClasp2	:= (cAlias)->BR8_CLASP2 // caso procedimento esteja vinculado a um evento de interna็ใo
				_nValor 	+= (cAlias)->VLR
				_nTotPeg += (cAlias)->VLR
				(cAlias)->(dbSkip())
			Enddo
		
			//grava a classifica็ใo de interna็ใo
			If !Empty(_cClasp2)
				aadd(aClasInt,{_cClasp2})
			EndIf
			If Substr(_cClasp2,1,1) == "F"
				If Ascan(_aClasF, _cClasp2) == 0
					aadd(_aClasF,{_cClasp2})
				EndIf
			EndIf
			//verifica quem ้ o procedimento principal
			
			If _nValor > _nVlrMax // verifica se jแ nใo foi computado
				cPrincInt := _cClasp2
				_nVlrMax   := _nValor
			EndIf
			
			// Exposi็ใo Beneficiario
			If !Empty(_cGuiint) .or. _cTipgui='03'
				If _lFirst
					_nQtd:= 1
					_lFirst := .F.
				Else
					_nQtd:= 0
				EndIf
			EndIf

			GravaBZW(cAlias,_cOpeOri,_cOpeDes,_cChaveIt,_cProduto,_nValor,_cPlano,_dDatpro,_cTpPlan,_cNature,_nQtd,cRecon,_cBenef)			
		Enddo
		
		If _cTipGui =='03' .or. !Empty(_cGuiint)
			// Tenho que verificar se um dos dois jแ foi para o SIP e posicionar na guia principal
			lRet:= PLS992Int(_cGuiint,_cChave,.T.)
			
			/*------------Tipo de Interna็ใo-------------*/
			_cNature := Get_E_ByInt(cAlias,cGrpInt,cPrincInt,_cNature,cCid,_dDatPro,aClasInt,@lNasViv)
			//PlsLogFil("Alt Cus - Tipo Internacao;"+Iif(Empty(_cGuiInt),_cChave,_cGuiInt)+";"+_cNature,"guias.txt")		
			PLS992grv(cGrpGer,_cNature,cRecon,_cRefer,_cUF,_cTpPlan,_cSegmen,1,_nTotPeg,lRet,.T.,.F.,_cChave)
			
			/*-------------------Regime de interna็ใo------------------------*/
			_cNature:= "E2"+ Iif(cGrpInt=="5".and.cRegInt=="2","21",cRegInt)
			//PlsLogFil("Alt Cus - Regime Internacao;"+Iif(Empty(_cGuiInt),_cChave,_cGuiInt)+";"+_cNature,"guias.txt")
			PLS992grv(cGrpGer,_cNature,cRecon,_cRefer,_cUF,_cTpPlan,_cSegmen,1,0,lRet,.F.,.T.)
			
			/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			  ณF. CAUSAS SELECIONADAS DA INTERNAวรO																	ณ
			  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
			If lRet
				PLS992grv(cGrpGer,"F",cRecon,_cRefer,_cUF,_cTpPlan,_cSegmen,1,0,.T.,.F.,.T.)
			EndIf
			/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			  ณGravar os subitens do F para o CID  e para os procedimentos
			  ณ
			  ณprocedimentos  // se o lRet ้ .F. deve-se gravar apenas o item F111(EXEMPLO)
			  ณPois os outros jแ foram gravados pelo lRet == .T. contabilizados pela interna็ใo		
			  ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/			
			If Len(_aClasF) >0 
				Save_F_BZZ(_aClasF,cGrpGer,_cNature,cRecon,_cRefer,_cUF,_cTpPlan,_cSegmen,cNatCID)								
			Else
				cNatCid := Get_F_ByCid(cCid,cPrincInt)
				If Substr(cNatCid,1,1) =="F" .And. lRet // gravo cNatCid (F11) somente se ้ a primeira vez
					PLS992grv(cGrpGer,cNatCid,cRecon,_cRefer,_cUF,_cTpPlan,_cSegmen,1,0,.T.,.F.,.F.)
				EndIf
			EndIf
	
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณG. NASCIDO VIVO																							 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If _nNasVivo > 0 .And. lNasViv .And. lRetViv
				cChaveInt:= If(Empty(_cGuiint),Substr(_cChave,1,24),_cGuiint)
				DbSelectArea("BE4")
				BE4->(DbSetOrder(1))
				If DbSeek(xFilial("BE4")+cChaveInt)
					BE4->(Reclock("BE4",.F.))
					BE4->BE4_NASSIP := cRecon
					BE4->(MsUnlock())
				EndIf
				
				DbSelectArea("BZZ")
				BZZ->(DbSetOrder(1))
				If DbSeek(Xfilial("BZZ")+cGrpGer+cRecon+_cRefer+_cUF+_cTpPlan+_cSegMen+"G")
					BZZ->(RecLock("BZZ",.F.))
					BZZ->BZZ_EVENTO += 1
				Else
					BZZ->(RecLock("BZZ",.T.))
					BZZ->BZZ_FILIAL := xFilial("BZZ")
					BZZ->BZZ_GRPGER := cGrpGer
					BZZ->BZZ_ITEM   := "G"
					BZZ->BZZ_PERIOD := cRecon
					BZZ->BZZ_REFERE := _cRefer
					BZZ->BZZ_UF     := _cUF
					BZZ->BZZ_TIPPLA := _cTpPlan
					BZZ->BZZ_CODSEG := _cSegMen
					BZZ->BZZ_EVENTO += _nNasVivo
				EndIf
				BZZ->(MsUnlock())
			EndIf
		Else // DEMAIS DESPESAS
			DbSelectArea("BZZ")
			BZZ->(DbSetOrder(1))
			If DbSeek(Xfilial("BZZ")+cGrpGer+cRecon+_cRefer+_cUF+_cTpPlan+_cSegMen+PADR(_cNature,Len(BZZ->BZZ_ITEM)),.F.)
				BZZ->(RecLock("BZZ",.F.))
				BZZ->BZZ_TOTAL += _nTotPeg
				
			Else
				BZZ->(RecLock("BZZ",.T.))
				BZZ->BZZ_FILIAL 	:= xFilial("BZZ")
				BZZ->BZZ_GRPGER 	:= cGrpGer
				BZZ->BZZ_ITEM   	:= "H"
				BZZ->BZZ_PERIOD 	:= cRecon
				BZZ->BZZ_REFERE 	:= _cRefer
				BZZ->BZZ_UF     	:= _cUF
				BZZ->BZZ_TOTAL 	+= _nTotPeg
				BZZ->BZZ_TIPPLA	:=_cTpPlan
				BZZ->BZZ_CODSEG 	:= _cSegMen
			EndIf
			BZZ->(MsUnlock())
		EndIf
	Enddo
	
	(cAlias)->(Dbclosearea())
	
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSave_F_BZZบAutor  ณMicrosiga           บ Data ณ  06/25/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณItem para gravacao do BZZ.                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Save_F_BZZ(aClasF,cGrpGer,cNature,cRecon,cRefer,cUF,cTpPlan,cSegmen,cNatCID)
	Local i:= 0
	Local j:= 0
	//Procedimentos se o lRet ้ .F. deve-se gravar apenas o item F111(EXEMPLO)
	//Pois os outros jแ foram gravados pelo lRet == .T. contabilizados pela interna็ใo
	
	For i:=1 to Len(aClasF)
		cNature	:= aClasF[i,1]
		cNature	:= ChangeBZZNature(cGrpGer,cNature,cRecon,cRefer,cUF,cTpPlan,cSegmen)  
		DbSelectArea('BF0')
		dbSetOrder(1)
		If DbSeek(xFilial('BF0')+cGrpGer+cNature)
			If Alltrim(cNatCID) == alltrim(BF0->BF0_CODSUP)
				DbSelectArea("BZZ")
				BZZ->(DbSetOrder(1))
				If DbSeek(Xfilial("BZZ")+cGrpGer+cRecon+cRefer+cUF+cTpPlan+cSegmen+cNature)
					BZZ->(RecLock("BZZ",.F.))
					BZZ->BZZ_EVENTO += 1
				Else
					BZZ->(RecLock("BZZ",.T.))
					BZZ->BZZ_FILIAL := xFilial("BZZ")
					BZZ->BZZ_GRPGER := cGrpGer
					BZZ->BZZ_ITEM   := cNature
					BZZ->BZZ_PERIOD := cRecon
					BZZ->BZZ_REFERE := cRefer
					BZZ->BZZ_UF     := cUF
					BZZ->BZZ_TIPPLA := cTpPlan
					BZZ->BZZ_CODSEG := cSegmen
					BZZ->BZZ_EVENTO += 1
				EndIf
				BZZ->(MsUnlock())
				
				If lRet //PEGAR CODIGO SUPERIOR SOMENTE SE LRET .T.
					aClasSup := {}
					PLS992Expl(cNature)
					For j:=1 to len(aClasSup)
						If 'F' <> Alltrim(aClasSup[J,1])
							DbSelectArea("BZZ")
							BZZ->(DbSetOrder(1))
							If DbSeek(Xfilial("BZZ")+cGrpGer+cRecon+cRefer+cUF+cTpPlan+cSegmen+aClasSup[J,1])
								BZZ->(RecLock("BZZ",.F.))
								BZZ->BZZ_EVENTO += 1
							Else
								BZZ->(RecLock("BZZ",.T.))
								BZZ->BZZ_FILIAL := xFilial("BZZ")
								BZZ->BZZ_GRPGER := cGrpGer
								BZZ->BZZ_ITEM   := aClasSup[J,1]
								BZZ->BZZ_PERIOD := cRecon
								BZZ->BZZ_REFERE := cRefer
								BZZ->BZZ_UF     := cUF
								BZZ->BZZ_TIPPLA := cTpPlan
								BZZ->BZZ_CODSEG := cSegMen
								BZZ->BZZ_EVENTO += 1
							EndIf
							BZZ->(MsUnlock())
						EndIf
					Next
				EndIf
			Else
				If Substr(cNatCid,1,1) =="F" .And. lRet // gravo cNatCid (F11) somente se ้ a primeira vez
					PLS992grv(cGrpGer,cNatCid,cRecon,cRefer,cUF,cTpPlan,cSegmen,1,0,.T.,.F.,.F.)
				EndIf
			EndIf
		EndIf					
	Next

Return .T.


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLS992GRV บAutor  ณMicrosiga           บ Data ณ  06/25/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PLS992GRV(cGrpGer,cNature,cRecon,cRefer,cUF,cTpPlan,cSegmen,nQtd,nValor,lRet,lTipoInt,lRegInt,cChaveInt)
	Local J				:=	0
	Local cSql			:=	""
	Local bSeek			:=	Nil	
	Local cSeekUF		:=	Iif(MV_PAR04 == 1,cUF,Space(2)) 
	Local lGravaAcum	:=	.F.
	
	DEFAULT cGrpGer 	:= ""
	DEFAULT cNature 	:= ""
	DEFAULT cRecon  	:= ""
	DEFAULT cRefer  	:= ""
	DEFAULT cUF     	:= ""
	DEFAULT cTpPlan 	:= ""
	DEFAULT cSegmen 	:= ""
	DEFAULT cChaveInt := ""	
	DEFAULT nQtd    	:= 0
	DEFAULT nValor  	:= 0
	DEFAULT ltipoInt 	:= .F.
	DEFAULT lRegint  	:= .F.

	aClasSup := {}	
	cNature 	:=	ChangeBZZNature(cGrpGer,cNature,cRecon,cRefer,cSeekUF,cTpPlan,cSegmen)
	bSeek 	:= {|| DbSeek(xFilial("BZZ")+cGrpGer+cRecon+cRefer+cSeekUF+cTpPlan+cSegmen+Padr(cNature,Len(BZZ->BZZ_ITEM)),.F.)}

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPega o codigo superior  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	PLS992Expl(cNature)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGrava o Item.           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	DbSelectArea("BZZ")
	DbSetOrder(1)
	If Eval(bSeek)
		BZZ->(RecLock("BZZ",.F.))
	Else
		BZZ->(RecLock("BZZ",.T.))
		BZZ->BZZ_FILIAL := xFilial("BZZ")
		BZZ->BZZ_GRPGER := cGrpGer
		BZZ->BZZ_ITEM   := cNature
		BZZ->BZZ_PERIOD := cRecon
		BZZ->BZZ_REFERE := cRefer
		BZZ->BZZ_UF     := cSeekUF
		BZZ->BZZ_TIPPLA := cTpPlan
		BZZ->BZZ_CODSEG := cSegmen
	EndIf
	//Gravacao dos valores
	BZZ->BZZ_TOTAL += nValor
	If lRet
		BZZ->BZZ_EVENTO += nQtd
	EndIf
	BZZ->(MsUnlock())

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGrava o Acumulado       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	For J:=1 To Len(aClasSup)
		
		If lRegInt 
			If "E" <> Alltrim(aClasSup[J,1]) 
				lGravaAcum	:= .T.
			EndIf
		Else 
			If "F" <> Alltrim(aClasSup[J,1])
				lGravaAcum	:= .T.
			EndIf
		EndIf

		If lGravaAcum 
			If BZZ->(DbSeek(xFilial("BZZ")+cGrpGer+cRecon+cRefer+cSeekUF+cTpPlan+cSegmen+aClasSup[J,1]))
				BZZ->(RecLock("BZZ",.F.))
			Else
				BZZ->(RecLock("BZZ",.T.))
				BZZ->BZZ_FILIAL := xFilial("BZZ")
				BZZ->BZZ_GRPGER := cGrpGer
				BZZ->BZZ_ITEM   := aClasSup[J,1]
				BZZ->BZZ_PERIOD := cRecon
				BZZ->BZZ_REFERE := cRefer
				BZZ->BZZ_UF     := cSeekUF
				BZZ->BZZ_TIPPLA := cTpPlan
				BZZ->BZZ_CODSEG := cSegMen
			EndIf

			If lRet
				BZZ->BZZ_EVENTO += nQtd
			EndIf
			//	
			If lTipoInt .And. aClasSup[J,2] <> "1" .And. aClasSup[J,3] <> "1"
				nValor := 0
			EndIf
			BZZ->BZZ_TOTAL += nValor
			BZZ->(MsUnlock())
			
		EndIf
		lGravaAcum	:=	.F.
	Next J
	
	/*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza a BZW com a classifica็ใo correta da interna็ใoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	If !Empty(cChaveInt)
		cSql:= " UPDATE "+ RetSqlName('BZW') + " SET BZW_CLASIP='"+Alltrim(cNature)+"' "
		cSql+= " WHERE "
		cSql+="  BZW_FILIAL='"+xFilial('BZW')+"' "
		cSql+=" AND BZW_CODOPE='"+Substring(cChaveInt,1,4)+"' "
		cSql+=" AND BZW_CODLDP='"+Substring(cChaveInt,5,4)+"' "
		cSql+=" AND BZW_CODPEG='"+Substring(cChaveInt,9,8)+"' "
		cSql+= "AND BZW_NUMERO='"+Substring(cChaveInt,17,8)+"' "
		
		TCSQLExec(cSQL)
	EndIf

Return cNature

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLS992ExpoบAutor  ณMicrosiga           บ Data ณ  23/03/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PLS992Expos
	Local cSQL		:= ""
	Local nCont		:= 0
	Local nRegs		:= 0
	Local aTrimestre:= {}
	Local cAnoRef	:= ""
	Local dDataIni	:= StoD("")
	Local dDataFim	:= StoD("")
	Local dDataBlo	:= StoD("")
	Local nDiasPer	:= 0
	Local aBF0BKP	:= {}
	Local aCarBF0	:= {}
	Local aExposto	:= {}
	Local aExpTotal	:= {}
	Local aCritica	:= {}
	Local cTabBA1 := RetSQLName("BA1")
	Local cTabBA3 := RetSQLName("BA3")
	Local cTabBF0 := RetSQLName("BF0")
	Local cTabBCA := RetSQLName("BCA")
	Local cTabBR8 := RetSQLName("BR8")
	Local cTabBG8 := RetSQLName("BG8")
	Local cTabBFG := RetSQLName("BFG")
	Local cTabBFE := RetSQLName("BFE")
	Local cTabBFD := RetSQLName("BFD")
	Local cTabBFC := RetSQLName("BFC")
	Local cTabBT8 := RetSQLName("BT8")
	Local cTabBT7 := RetSQLName("BT7")
	Local cTabBB2 := RetSQLName("BB2")
	Local cTabBRV := RetSQLName("BRV")
	Local cTabBG9 := RetSQLName("BG9")
	Local cTabBT5 := RetSQLName("BT5")
	Local cFilBA1 := xFilial("BA1")
	Local cFilBA3 := xFilial("BA3")
	Local cFilBF0 := xFilial("BF0")
	Local cFilBCA := xFilial("BCA")
	Local cFilBR8 := xFilial("BR8")
	Local cFilBG8 := xFilial("BG8")
	Local cFilBFG := xFilial("BFG")
	Local cFilBFE := xFilial("BFE")
	Local cFilBFD := xFilial("BFD")
	Local cFilBFC := xFilial("BFC")
	Local cFilBT8 := xFilial("BT8")
	Local cFilBT7 := xFilial("BT7")
	Local cFilBB2 := xFilial("BB2")
	Local cFilBRV := xFilial("BRV")
	Local cFilBG3 := xFilial("BG3")
	Local cFilBG1 := xFilial("BG1")
	Local cFilBQU := xFilial("BQU")
	Local cFilBI3 := xFilial("BI3")
	Local cFilBAN := xFilial("BAN")
	Local cFilBDL := xFilial("BDL")
	Local cFilBT5 := xFilial("BT5")
	Local cFilBG9 := xFilial("BG9")
	Local cOpePad := PLSINTPAD()
	Local cCodSeg := ""
	Local cTpPlan := ""
	Local lPodeBR8 	:= .F.
	Local lGerarLog  	:= GetNewPar("MV_PLLGEXP","0") == "1"
	Local cArqLog    	:= "pllgexp.log"
	Local nPos
	
	Private cPerg	:= "SIPEXPOST"
	
	cAnoRef := mv_par01
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Carrega matriz de competencia, conforme ano referencia...			ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aTrimestre :=	{ ;
	{StoD(cAnoRef+"0101"),StoD(cAnoRef+"0331"),cAnoRef+"01"},;
	{StoD(cAnoRef+"0401"),StoD(cAnoRef+"0630"),cAnoRef+"02"},;
	{StoD(cAnoRef+"0701"),StoD(cAnoRef+"0930"),cAnoRef+"03"},;
	{StoD(cAnoRef+"1001"),StoD(cAnoRef+"1231"),cAnoRef+"04"} ;
	}
	
	dDataIni := aTrimestre[mv_par02,1]
	dDataFim := aTrimestre[mv_par02,2]
	nDiasPer := dDataFim-dDataIni
	nTotFCar := 0
	nDiasFCar:= 0
	
	
	If lGerarLog
		MsgAlert("Atencao!!! Rotina esta logando os expostos em PLLGEXP.LOG")
	EndIf
	
	For nCont := 1 to 2
		
		If nCont == 1
			cSQL := " SELECT COUNT(BA1.R_E_C_N_O_) AS TOTREGS "
		Else
			cSQL := " SELECT BA1_CODINT, BA1_CODEMP, BA1_MATRIC, BA1_TIPREG, BA1_DATCAR, BA1_DATINC, BA1_DATNAS, BA1_DATBLO, BA1_SEXO, "
			cSQL += " BA3_CODPLA, BA3_VERSAO, BA1_CODPLA, BA1_VERSAO, BA1_CONEMP, BA1_VERCON, BA1_SUBCON, BA1_VERSUB, BA1_DIGITO, BG9_TIPO "
		EndIf
		
		cSQL += " FROM "+cTabBA1+" BA1, "+cTabBA3+" BA3, "+cTabBG9+" BG9 "
		cSQL += " WHERE BA1_FILIAL = '"+cFilBA1+"' "
		cSQL += " AND BA1_OPEORI = '"+cOpePad+"' "
		
		cSQL += " AND BA3_FILIAL = '"+cFilBA3+"' "
		cSQL += " AND BA3_CODINT = BA1_CODINT "
		cSQL += " AND BA3_CODEMP = BA1_CODEMP "
		cSQL += " AND BA3_MATRIC = BA1_MATRIC "
		cSQL += " AND BA1_INFANS = '1' "
		
		//cSQL += " AND BA3_CODEMP = '0003' "
		
		cSQL += " AND BG9_FILIAL = '"+cFilBG9+"' "
		cSQL += " AND BG9_CODINT = BA3_CODINT "
		cSQL += " AND BG9_CODIGO = BA3_CODEMP "
		
		cSQL += " AND BA1.D_E_L_E_T_ = ' ' "
		cSQL += " AND BA3.D_E_L_E_T_ = ' ' "
		cSQL += " AND BG9.D_E_L_E_T_ = ' ' "
		
		If nCont == 1
			TCQUERY cSQL NEW ALIAS "TRB"
			nRegs := TRB->TOTREGS
			TRB->(DbCloseArea())
		EndIf
		
	Next
	
	cSQL += " ORDER BY BA1_CODINT, BA1_CODEMP, BA1_MATRIC, BA1_TIPREG "
	
	TCQUERY cSQL NEW ALIAS "TRB"
	
	ProcRegua(nRegs)
	
	BDL->(DbSetOrder(1))
	BAN->(DbSetOrder(1))
	BI3->(DbSetOrder(1))
	
	nCont := 0
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica se no fim do periodo o beneficiario estava bloqueado.        ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cSQL := " SELECT BF0_CODSUP, BF0_CODIGO, BF0_NIVEL, BF0_IDADE1, BF0_IDADE2, BF0_SEXO "
	cSQL += " FROM "+cTabBF0+" BF0 "
	cSQL += " WHERE BF0_FILIAL = '"+cFilBF0+"' "
	cSQL += " AND BF0_GRUGEN = '"+GetNewPar("MV_PLGRSIP","0001")+"' "
	cSQL += " AND BF0_BENEF = '1' "
	cSQL += " AND BF0.D_E_L_E_T_ = ' ' "
	cSQL += " ORDER BY BF0_CODIGO "
	
	TCQUERY cSQL NEW ALIAS "BF0QRY"
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Conforme os itens parametrizados no BF0, realizar checagem se os o 	  ณ
	//ณ campo de considera carencia (BR8_FCAREN) esta preenchido...        	  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	While !BF0QRY->(Eof())
		
		If Alltrim(BF0QRY->BF0_CODIGO) <> "A" .And. BF0QRY->(BF0_IDADE1+BF0_IDADE2) == 0 .And. Empty(BF0QRY->BF0_SEXO)
			cSQL := " SELECT COUNT(R_E_C_N_O_) AS QTDBR8 "
			cSQL += " FROM "+cTabBR8+" BR8 "
			cSQL += " WHERE BR8_FILIAL = '"+cFilBR8+"' "
			cSQL += " AND BR8_FCAREN = '1' "
			cSQL += " AND BR8_CLASIP = '"+Alltrim(BF0QRY->BF0_CODIGO)+"' OR BR8_CLASP2 = '"+Alltrim(BF0QRY->BF0_CODIGO)+"' "
			cSQL += " AND D_E_L_E_T_ = ' ' "
			
			TCQUERY cSQL NEW ALIAS "TRBBR8"
			
			If TRBBR8->QTDBR8 == 0
				aadd(aCritica,{"Item do SIP sem nenhum c๓digo para benef. fora de car๊ncia! Item: "+Alltrim(BF0QRY->BF0_CODIGO),""})
			EndIf
			
			TRBBR8->(DbCloseArea())
		EndIf
		
		BF0QRY->(DbSkip())
	Enddo
	
	If Len(aCritica) > 0
		PLSCRIGEN(aCritica,{ {"Descri็ใo da crํtica","@C",300}},"Falhas na importacao impedem o calculo dos benef. fora de carencia!",.T.)
		If !MsgYesNo("Existem parametrizacoes nao realizadas para calculo dos benef. fora de carencia. Deseja continuar?")
			TRB->(DbCloseArea())
			BF0QRY->(DbCloseArea())
			Return
		EndIf
	EndIf
	
	BF0QRY->(DbGoTop())
	BF0->(DbSetOrder(3))
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Monta a matriz de BF0 conforme parametrizado na tabela de nat. saude  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	While !BF0QRY->(Eof())
		
		//Caso seja um item sintetico, buscar todos as classificacoes possiveis...
		If BF0QRY->BF0_NIVEL < '3'
			BF0->(DbSeek(xFilial("BF0")+GetNewPar("MV_PLGRSIP","0001")+BF0QRY->BF0_CODIGO)) //BF0_FILIAL+BF0_GRUGEN+BF0_CODSUP+BF0_CODIGO
			While !BF0->(Eof()) .And. BF0->BF0_CODSUP == BF0QRY->BF0_CODIGO
				If aScan(aCarBF0,{|x| x[1] == BF0->BF0_CODIGO}) == 0
					aadd(aCarBF0,{BF0->BF0_CODIGO,0,CtoD(""),BF0->BF0_IDADE1, BF0->BF0_IDADE2,BF0->BF0_SEXO, BF0->BF0_NIVEL})
				EndIf
				BF0->(DbSkip())
			EndDo
		EndIf
		
		If aScan(aCarBF0,{|x| x[1] == BF0QRY->BF0_CODIGO}) == 0
			aadd(aCarBF0,{BF0QRY->BF0_CODIGO,0,CtoD(""),BF0QRY->BF0_IDADE1, BF0QRY->BF0_IDADE2, BF0QRY->BF0_SEXO, BF0QRY->BF0_NIVEL})
		EndIf
		BF0QRY->(DbSkip())
		
	Enddo
	
	aSort(aCarBF0,,,{|x,y| x[1] < y[1]})
	
	aBF0BKP := aClone(aCarBF0)
	//aExpTotal := aClone(aCarBF0)
	BF0QRY->(DbCloseArea())
	
	If lGerarLog
		PlsLogFil(Space(03)+"-> INICIO ROTINA: "+Time(),cArqLog)
	EndIf
	
	While !TRB->(Eof())
		
		nCont++
		dDataBlo := StoD(TRB->BA1_DATBLO)
		
		If lGerarLog
			PlsLogFil(Space(03)+"-> INICIO BENEFICIARIO "+Str(nCont)+"-"+TRB->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)+" / "+AllTrim(Str(PlsHorIni(),10,3)),cArqLog)
			nHorIni := Seconds()
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica se no fim do periodo o beneficiario estava bloqueado.        ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cSQL := " SELECT BCA_TIPO, BCA_DATA, BCA_MOTBLO, BCA_NIVBLQ "
		cSQL += " FROM " + cTabBCA+" BCA "
		cSQL += " WHERE BCA_FILIAL = '"+cFilBCA+"' "
		cSQL += " AND BCA_MATRIC = '"+TRB->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)+"' "
		cSQL += " AND BCA_TIPREG = '"+TRB->BA1_TIPREG+"' "
		cSQL += " AND BCA_DATA >= '"+DtoS(aTrimestre[mv_par02,1])+"' "
		cSQL += " AND BCA_DATA <= '"+DtoS(aTrimestre[mv_par02,2])+"' "
		cSQL += " AND BCA_TIPO = '0' "
		cSQL += " AND BCA.D_E_L_E_T_ <> '*' "
		cSQL += " ORDER BY BCA_DATA, R_E_C_N_O_"
		
		TCQUERY cSQL NEW ALIAS "BCAQRY"
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Processa historico de bloqueio                                        ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		While ! BCAQRY->(eof())
			lBlqAns := .F.
			Do Case
				Case BCAQRY->BCA_NIVBLQ == "U" // Nivel de Usuario
					If  BG3->(MsSeek(cFilBG3+BCAQRY->BCA_MOTBLO))
						If  ! empty(BG3->BG3_BLQANS)
							lBlqAns := .T.
						EndIf
					EndIf
				Case BCAQRY->BCA_NIVBLQ == "F" // Nivel de Familia
					If  BG1->(MsSeek(cFilBG1+BCAQRY->BCA_MOTBLO))
						If  ! empty(BG1->BG1_BLQANS)
							lBlqAns := .T.
						EndIf
					EndIf
				Case BCAQRY->BCA_NIVBLQ == "S" // Nivel de Sub-Contrato
					If  BQU->(MsSeek(cFilBQU+BCAQRY->BCA_MOTBLO))
						If  ! empty(BQU->BQU_BLQANS)
							lBlqAns := .T.
						EndIf
					EndIf
			EndCase
			If  lBlqAns
				dDataBlo := StoD(BCAQRY->BCA_DATA)
			Else
				dDataBlo := StoD("")
			EndIf
			BCAQRY->(dbSkip())
		Enddo
		BCAQRY->(DbCloseArea())
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Ignorar beneficiarios nao ativos no periodo...						  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If dDataBlo < dDataIni .And. !Empty(dDataBlo)
			TRB->(DbSkip())
			Loop
			
			If lGerarLog
				PlsLogFil(Space(03)+"-> BENEFICIARIO BLQ. FORA PERIODO - FIM / "+Str(nCont)+"-"+TRB->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)+" / "+AllTrim(Str(PlsHorIni(),10,3)),cArqLog)
				nHorIni := Seconds()
			EndIf
			
		EndIf
		
		cOpeUsr := TRB->BA1_CODINT
		cCodEmp := TRB->BA1_CODEMP
		cNumCon := TRB->BA1_CONEMP
		cVerCon := TRB->BA1_VERCON
		cSubCon := TRB->BA1_SUBCON
		cVerSub := TRB->BA1_VERSUB
		cCodPro := Iif(Empty(TRB->BA1_CODPLA),TRB->BA3_CODPLA,TRB->BA1_CODPLA)
		cVerPro := Iif(Empty(TRB->BA1_VERSAO),TRB->BA3_VERSAO,TRB->BA1_VERSAO)
		cMatric := TRB->BA1_MATRIC
		cTipreg := TRB->BA1_TIPREG
		nIdade	:= Calc_Idade(dDataFim, StoD(TRB->BA1_DATNAS))
		cSexo	:= TRB->BA1_SEXO
		
		BI3->(DbSeek(cFilBI3+cOpeUsr+cCodPro+cVerPro))
		lPodeBR8 := BI3->BI3_TODOS == "1"
		cCodSeg := BI3->BI3_CODSEG
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณTIPO DE PLANO / CONTRATO                                     ณ
		//ณAnalisa o tipo de plano / contrato do usuario. As opcoes sao:ณ
		//ณ1 - Individual / Familiar                                    ณ
		//ณ2 - Coletivo Empresarial
		//ณ3-  Coletivo por Adesใo                                    ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		//cTpPlan := Iif(TRB->BG9_TIPO == "1","1",Alltrim(TRB->BT5_TIPCON))
		If TRB->BG9_TIPO == "1"
			cTpPlan := "1"
		Else
			//BT5_FILIAL + BT5_CODINT + BT5_CODIGO + BT5_NUMCON + BT5_VERSAO
			BT5->(DbSetOrder(1))		
			If BT5->(DbSeek(xFilial("BT5")+TRB->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
				BII->(DbSetOrder(1))
				If BII->(DbSeek(xFilial("BII")+BT5->BT5_TIPCON))
					cTpPlan:= BII->BII_TIPPLA  
				EndIf
			EndIf
		EndIf
		INCPROC("Aguarde... processando: "+cOpeUsr+"."+cCodEmp+"."+cMatric+"."+cTipReg)
		
		//Consulta para obter os dados de cobertura/carencia, otimizado para o Exposto.
		cSQL := " SELECT BR8_CODPAD, BR8_CODPSA, BR8_CLASIP, BR8_CLASP2, BG8_CODGRU, BR8_REGATD, "
		cSQL += " BFG_CARENC, BFG_UNCAR,  BFG_CLACAR, BFG_DATCAR, BFG_BENUTL, "
		cSQL += " BFE_CODGRU, BFE_DATCAR, "
		cSQL += " BFD_CARENC, BFD_UNCAR, BFD_CLACAR, BFD_BENUTL, "
		cSQL += " BFC_CODGRU, "
		cSQL += " BT8_CARENC, BT8_UNCAR, BT8_CLACAR, BT8_BENUTL, "
		cSQL += " BT7_CARENC, BT7_UNCAR, "
		cSQL += " BB2_CARENC, BB2_UNCAR, BB2_CLACAR, BB2_BENUTL, "
		cSQL += " BRV_CODGRU,BG8_CARENC, BG8_UNCAR, BG8_CLACAR, BG8_BENUTL, "
		cSQL += " BR8_CARENC, BR8_UNCAR, BR8_CLACAR "
		
		cSQL += " FROM "+cTabBR8+" BR8 "
		//LIGAR DIRETAMENTE NO PROCEDIMENTO PARA OBTER OS GRUPOS DE COBERTURA DE CADA UM...
		cSQL += " LEFT OUTER JOIN "+cTabBG8+" BG8 "
		cSQL += " ON BG8_FILIAL = '"+cFilBG8+"' "
		cSQL += " AND BG8_CODPAD = BR8_CODPAD "
		cSQL += " AND BG8_CODPSA = BR8_CODPSA "
		cSQL += " AND BG8.D_E_L_E_T_ = ' ' "
		
		//COBERTURA NO USUARIO - PROCEDIMENTOS EXCLUSIVOS PARA O BENEFICIARIO
		cSQL += " LEFT OUTER JOIN "+cTabBFG+" BFG "
		cSQL += " ON BFG_FILIAL = '"+cFilBFG+"' "
		cSQL += " AND BFG_CODPAD = BR8_CODPAD "
		cSQL += " AND BFG_CODPSA = BR8_CODPSA "
		cSQL += " AND BFG_CODINT = '"+cOpeUsr+"' "
		cSQL += " AND BFG_CODEMP = '"+cCodEmp+"' "
		cSQL += " AND BFG_MATRIC = '"+cMatric+"' "
		cSQL += " AND BFG_TIPREG = '"+cTipReg+"' "
		cSQL += " AND BFG.D_E_L_E_T_ = ' ' "
		
		//GRUPO DE COBERTURA NO USUARIO
		cSQL += " LEFT OUTER JOIN "+cTabBFE+" BFE "
		cSQL += " ON BFE_FILIAL = '"+cFilBFE+"' "
		cSQL += " AND BFE_CODINT = '"+cOpeUsr+"' "
		cSQL += " AND BFE_CODEMP = '"+cCodEmp+"' "
		cSQL += " AND BFE_MATRIC = '"+cMatric+"' "
		cSQL += " AND BFE_TIPREG = '"+cTipReg+"' "
		cSQL += " AND BFE_CODGRU = BG8_CODGRU "
		cSQL += " AND BFE.D_E_L_E_T_ = ' ' "
		
		//COBERTURA FAMILIA - EXCLUSIVOS DE PROCEDIMENTOS NA FAMILIA...
		cSQL += " LEFT OUTER JOIN "+cTabBFD+" BFD "
		cSQL += " ON BFD_FILIAL = '"+cFilBFD+"' "
		cSQL += " AND BFD_CODINT = '"+cOpeUsr+"' "
		cSQL += " AND BFD_CODEMP = '"+cCodEmp+"' "
		cSQL += " AND BFD_MATRIC = '"+cMatric+"' "
		cSQL += " AND BFD_CODPAD = BR8_CODPAD "
		cSQL += " AND BFD_CODPSA = BR8_CODPSA "
		cSQL += " AND BFD.D_E_L_E_T_ = ' ' "
		
		//GRUPOS DE COBERTURA CONTIDOS NA FAMILIA...
		cSQL += " LEFT OUTER JOIN "+cTabBFC+" BFC "
		cSQL += " ON BFC_FILIAL = '"+cFilBFC+"' "
		cSQL += " AND BFC_CODINT = '"+cOpeUsr+"' "
		cSQL += " AND BFC_CODEMP = '"+cCodEmp+"' "
		cSQL += " AND BFC_MATRIC = '"+cMatric+"' "
		cSQL += " AND BFC_CODGRU = BG8_CODGRU "
		cSQL += " AND BFC.D_E_L_E_T_ = ' ' "
		
		//OBTEM PROCEDIMENTOS PARAMETRIZADOS EXCLUSIVOS NO CONTRATO/SUBCONTRATO
		cSQL += " LEFT OUTER JOIN "+cTabBT8+" BT8 "
		cSQL += " ON BT8_FILIAL = '"+cFilBT8+"' "
		cSQL += " AND BT8_CODINT = '"+cOpeUsr+"' "
		cSQL += " AND BT8_CODIGO = '"+cCodEmp+"' "
		cSQL += " AND BT8_NUMCON = '"+cNumCon+"' "
		cSQL += " AND BT8_VERCON = '"+cVerCon+"' "
		cSQL += " AND BT8_SUBCON = '"+cSubCon+"' "
		cSQL += " AND BT8_VERSUB = '"+cVerSub+"' "
		cSQL += " AND BT8_CODPRO = '"+cCodPro+"' "
		cSQL += " AND BT8_VERPRO = '"+cVerPro+"' "
		cSQL += " AND BT8_CODPAD = BR8_CODPAD "
		cSQL += " AND BT8_CODPSA = BR8_CODPSA "
		cSQL += " AND BT8.D_E_L_E_T_ = ' ' "
		
		//OBTEM GRUPOS DE COBERTURA EXCLUSIVOS DO CONTRATO/SUBCONTRATO
		cSQL += " LEFT OUTER JOIN "+cTabBT7+" BT7 "
		cSQL += " ON BT7_FILIAL = '"+cFilBT7+"' "
		cSQL += " AND BT7_CODINT = '"+cOpeUsr+"' "
		cSQL += " AND BT7_CODIGO = '"+cCodEmp+"' "
		cSQL += " AND BT7_NUMCON = '"+cNumCon+"' "
		cSQL += " AND BT7_VERCON = '"+cVerCon+"' "
		cSQL += " AND BT7_SUBCON = '"+cSubCon+"' "
		cSQL += " AND BT7_VERSUB = '"+cVerSub+"' "
		cSQL += " AND BT7_CODPRO = '"+cCodPro+"' "
		cSQL += " AND BT7_VERPRO = '"+cVerPro+"' "
		cSQL += " AND BT7_CODGRU = BG8_CODGRU "
		cSQL += " AND BT7.D_E_L_E_T_ = ' ' "
		
		//OBTEM CARENCIAS POR PROCEDIMENTO NO PRODUTO DO BENEFICIARIO
		cSQL += " LEFT OUTER JOIN "+cTabBB2+" BB2 "
		cSQL += " ON BB2_FILIAL = '"+cFilBB2+"' "
		cSQL += " AND BB2_CODIGO = '"+cOpePad+cCodPro+"' " //OPERADORA E PRODUTO
		cSQL += " AND BB2_VERSAO = '"+cVerPro+"' "
		cSQL += " AND BB2_CODPAD = BR8_CODPAD "
		cSQL += " AND BB2_CODPSA = BR8_CODPSA "
		cSQL += " AND BB2_BENUTL = '1' " //SOMENTE OS ATIVOS
		cSQL += " AND BB2.D_E_L_E_T_ = ' ' "
		
		//GRUPOS DE COBERTURA DO PRODUTO DO BENEFICIARIO...
		cSQL += " LEFT OUTER JOIN "+cTabBRV+" BRV "
		cSQL += " ON BRV_FILIAL = '"+cFilBRV+"' "
		cSQL += " AND BRV_CODPLA = '"+cOpePad+cCodPro+"' " //OPERADORA + PRODUTO
		cSQL += " AND BRV_VERSAO = '"+cVerPro+"' "
		cSQL += " AND BRV_CODGRU = BG8_CODGRU "
		cSQL += " AND BRV.D_E_L_E_T_ = ' ' "
		
		//LEMBRETE CASO O PRODUTO SEJA CONSIDERA PADRAO = SIM, DEVE-SE PEGAR TAMBEM COMO COBERTURA/CARENCIA OS DADOS DA BR8
		cSQL += " WHERE BR8_FILIAL = '"+cFilBR8+"' "
		cSQL += " AND (BR8_CLASIP <> ' ' OR BR8_CLASP2 <> ' ') "
		cSQL += " AND BR8_BENUTL = '1' "
		
		//CASO SEJA PARAMETRIZADO SOMENTE COM PROCEDIMENTOS, HABILITAR O PARAMETRO ABAIXO (MAIOR DESEMPENHO).
		If GetNewPar("MV_PLFCSOP","0") == "1"
			cSQL += " AND BR8_TPPROC = '0' "
		EndIf
		
		//CAMPO CRIADO PARA CONFIGURAR SE CONSIDERA OU NAO NO CALCULO DE BENEF FORA DE CARENCIA...
		cSQL += " AND BR8_FCAREN = '1' "
		//cSQL += " AND BR8_CODPSA IN ('81080042') "
		cSQL += " AND BR8.D_E_L_E_T_ = ' ' "
		
		TCQUERY cSQL NEW ALIAS "TRBCAR"
		
		nDiasCar	:= 0
		lTemCob		:= .F.
		dDatCar		:= StoD(TRB->BA1_DATCAR)
		nCarenc		:= 0
		cUnCar		:= ""
		cClaCar		:= ""
		
		While !TRBCAR->(Eof())
			
			cClaSip := Iif(TRBCAR->BR8_REGATD <> '2', TRBCAR->BR8_CLASIP, TRBCAR->BR8_CLASP2)
			nPos := aScan(aCarBF0,{|x| x[1] == cClaSip})
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Caso a classificacao seja grupo ou subgrupo, deve-se verificar se o   ณ
			//ณ item sera mais adequado por tratar-se de idade e sexo...              ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If nPos > 0
				If aCarBF0[nPos,7] == '2'//Nivel
					
					cSQL := " SELECT BF0_CODIGO, BF0_IDADE1, BF0_IDADE2, BF0_SEXO "
					cSQL += " FROM "+cTabBF0+" BF0 "
					cSQL += " WHERE BF0_FILIAL = '"+cFilBF0+"' "
					cSQL += " AND BF0_GRUGEN = '"+GetNewPar("MV_PLGRSIP","0001")+"' "
					cSQL += " AND BF0_CODSUP = '"+cClaSip+"' "
					cSQL += " AND BF0_NIVEL = '3' "
					cSQL += " AND BF0_BENEF = '1' "
					cSQL += " AND (BF0_IDADE1+BF0_IDADE2 > 0 OR BF0_SEXO <> ' ' ) "
					cSQL += " AND BF0.D_E_L_E_T_ = ' ' "
					
					TCQUERY cSQL NEW ALIAS "TRBBF0"
					
					While !TRBBF0->(Eof())
						
						lIdade := ( TRBBF0->(BF0_IDADE1+BF0_IDADE2) == 0 ) .Or. ( nIdade > TRBBF0->BF0_IDADE1 .And. nIdade < TRBBF0->BF0_IDADE2 )
						lSexo := Empty(TRBBF0->BF0_SEXO) .Or. (cSexo == TRBBF0->BF0_SEXO)
						
						If lSexo .And. lIdade
							cClaSip := TRBBF0->BF0_CODIGO
							nPos := aScan(aCarBF0,{|x| x[1] == cClaSip})
							Exit
						EndIf
						
						TRBBF0->(DbSkip())
						
					Enddo
					TRBBF0->(DbCloseArea())
					
					//Caso seja um item, e nao tenha filtros, considero todos. Caso tenha algum filtro e
					//este filtro nao corresponder ao usuario, nao considerar o procedimento...
				Else
					
					lIdade := ( aCarBF0[nPos,4]+aCarBF0[nPos,5] == 0 ) .Or. ( nIdade > aCarBF0[nPos,4] .And. nIdade < aCarBF0[nPos,5] )
					lSexo := Empty(aCarBF0[nPos,6]) .Or. (cSexo == aCarBF0[nPos,6])
					
					If !lSexo .Or. !lIdade
						nPos := 0
					EndIf
				EndIf
			EndIf
			
			//So devera avaliar o proc. se estiver na arvore de subtotais...
			//Deve-se checar o nPos novamente devido a possibilidade de mudanca...
			If nPos > 0
				
				Do Case
					//Se encontrar parametrizacao para o procedimento, tem cobertura e ve a carencia...
					Case TRBCAR->BFG_BENUTL == "1"
						If !Empty(TRBCAR->BFG_UNCAR) .Or. !Empty(TRBCAR->BFG_DATCAR)
							nCarenc := TRBCAR->BFG_CARENC
							cUnCar  := TRBCAR->BFG_UNCAR
							cClaCar := TRBCAR->BFG_CLACAR
							dDatCar := StoD(TRBCAR->BFG_DATCAR)
						Else
							nCarenc := 0
							cUnCar  := "2"
							cClaCar := ""
						EndIf
						lTemCob	:= .T.
					//Se encontrar o grupo de cobertura no usuario, tem cobertura.
					Case !Empty(TRBCAR->BFE_CODGRU)
						dDatCar := StoD(TRBCAR->BFE_DATCAR)
						lTemCob := .T.
					//Se encontrar o grupo de cobertura na familia, tem cobertura.
					Case TRBCAR->BFD_BENUTL == "1"
						If !Empty(TRBCAR->BFD_UNCAR) .Or. !Empty(TRBCAR->BFD_CLACAR)
							nCarenc := TRBCAR->BFD_CARENC
							cUnCar  := TRBCAR->BFD_UNCAR
							cClaCar := TRBCAR->BFD_CLACAR
						Else
							nCarenc := 0
							cUnCar  := "2"
							cClaCar := ""
						EndIf
						lTemCob	:= .T.
					//Se encontrar o grupo de cobertura na familia, tem cobertura.
					Case !Empty(TRBCAR->BFC_CODGRU)
						lTemCob := .T.
					//Se encontrar o procedimentos no contrato/sub, tem cobertura...
					Case TRBCAR->BT8_BENUTL == "1"
						If !Empty(TRBCAR->BT8_UNCAR) .Or. !Empty(TRBCAR->BT8_CLACAR)
							nCarenc := TRBCAR->BT8_CARENC
							cUnCar  := TRBCAR->BT8_UNCAR
							cClaCar := TRBCAR->BT8_CLACAR
						Else
							nCarenc := 0
							cUnCar  := "2"
							cClaCar := ""
						EndIf
						lTemCob	:= .T.
					//Se encontrar o grupo de cobertura no contrato/sub, tem cobertura...
					Case !Empty(TRBCAR->BT7_UNCAR)
						nCarenc := TRBCAR->BT7_CARENC
						cUnCar  := TRBCAR->BT7_UNCAR
						lTemCob	:= .T.
					//Se encontrar parametrizacao diretamente no produto do usuario, tem cobertura e ve a carencia...
					Case TRBCAR->BB2_BENUTL == "1"
						
						If !Empty(TRBCAR->BB2_UNCAR) .Or. !Empty(TRBCAR->BB2_CLACAR)
							nCarenc := TRBCAR->BB2_CARENC
							cUnCar  := TRBCAR->BB2_UNCAR
							cClaCar := TRBCAR->BB2_CLACAR
						Else
							nCarenc := 0
							cUnCar  := "2"
							cClaCar := ""
						EndIf
						lTemCob	:= .T.
						
					//Se encontrar o grupo de cobertura no produto, tem cobertura.
					Case TRBCAR->BG8_BENUTL == "1"
						If !Empty(TRBCAR->BG8_UNCAR) .Or. !Empty(TRBCAR->BG8_CLACAR)
							nCarenc := TRBCAR->BG8_CARENC
							cUnCar  := TRBCAR->BG8_UNCAR
							cClaCar := TRBCAR->BG8_CLACAR
						Else
							nCarenc := 0
							cUnCar  := "2"
							cClaCar := ""
						EndIf
						lTemCob	:= .T.
						
					//Se encontrar o grupo de cobertura no produto, tem cobertura.
					Case (!Empty(TRBCAR->BR8_UNCAR) .Or. !Empty(TRBCAR->BR8_CLACAR)) .And. lPodeBR8
						nCarenc := TRBCAR->BR8_CARENC
						cUnCar  := TRBCAR->BR8_UNCAR
						cClaCar := TRBCAR->BR8_CLACAR
						lTemCob	:= .T.
						
				EndCase
				
				//Caso tenha cobertura, calcular os dias em carencia...
				If lTemCob
					
					If Empty(cUnCar) .Or. (! Empty(cClaCar) .And. lPodeBR8) 
						
						If BAN->(DbSeek(cFilBAN+cOpePad+cCodPro+cVerPro+cClaCar))
							nCarenc := BAN->BAN_QTDCAR
							cUnCar := BAN->BAN_UNCAR
						Else
							If BDL->(DbSeek(cFilBDL+cOpePad+cClaCar))
								nCarenc := BDL->BDL_CARENC
								cUnCar := BDL->BDL_UNCAR
							Else
								nCarenc := 0
								cUnCar := "2"
							EndIf
						EndIf
					EndIf
					
					If cUnCar $ "2,3,4" // Dias,Meses,Anos
						nDiasAux := PLSCarDias(nCarenc,cUnCar) // Calcula em dias
					Else
						nDiasAux := 1
					EndIf
					
					If Empty(aCarBF0[nPos,3])
						aCarBF0[nPos,2] := nDiasAux
						aCarBF0[nPos,3] := dDatCar
					Else
						If dDatCar+nDiasAux > aCarBF0[nPos,3]+aCarBF0[nPos,2]
							aCarBF0[nPos,2] := nDiasAux
							aCarBF0[nPos,3] := dDatCar
						EndIf
					EndIf
					
				EndIf
				
			EndIf
			
			TRBCAR->(DbSkip())
			lTemCob		:= .F.
			dDatCar		:= StoD(TRB->BA1_DATCAR)
			nCarenc		:= 0
			cUnCar		:= ""
			cClaCar		:= ""
			
		Enddo
		
		TRBCAR->(DbCloseArea())
		
		For nPos := 1 to Len(aCarBF0)
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Tratar a seguinte regra:															ณ
			//ณ 1-Caso a data de inicio do trimestre seja anterior a inclusao do beneficiario,		ณ
			//ณ   deve-se tratar a data de inclusao como data inicio do periodo.					ณ
			//ณ 2-Caso a data do bloqueio seja anterior a data final do trimestre, deve-se 			ณ
			//ณ  utilizar a data de bloqueio como data final do trimestre, para este beneficiario.	ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			dDataIni := IIf(aTrimestre[mv_par02,1] < StoD(TRB->BA1_DATINC),StoD(TRB->BA1_DATINC),aTrimestre[mv_par02,1])
			dDataFim := Iif(dDataBlo < aTrimestre[mv_par02,2],dDataBlo,aTrimestre[mv_par02,2])
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAjustar datas se forem anteriores ou posteriores ao periodo de envio do SIP.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If dDataIni < aTrimestre[mv_par02,1]
				dDataIni := aTrimestre[mv_par02,1]
			EndIf
			If Empty(dDataFim) .Or. dDataFim > aTrimestre[mv_par02,2] .Or. dDataFim < dDataIni
				dDataFim := aTrimestre[mv_par02,2]
			EndIf
			
			nDiasCob := 0
			If !Empty(aCarBF0[nPos,3])
				nDiasCob := dDataFim-(aCarBF0[nPos,3]+aCarBF0[nPos,2])
				If nDiasCob > nDiasPer
					nDiasCob := dDataFim-dDataIni
				EndIf
				nDiasCob := Iif(nDiasCob > 0,nDiasCob, 0)
				
				SomaExpTot(@aExpTotal,aCarBF0[nPos,1],nDiasCob,cTpPlan,cCodSeg)
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณPreparar gravacao do beneficiario / class. sip e qtd de dias com cobertura. ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If lGerarLog
					
					PlsLogFil(Space(03)+ " BENEF. - "+cOpeUsr+cCodEmp+cMatric+cTipReg+;
					" / CLASIP: "+aCarBF0[nPos,1]+;
					" Dt.Base:  "+DtoC(aCarBF0[nPos,3])+;
					" Dias Car: "+StrZero(aCarBF0[nPos,2],3)+;
					" Dias Cob: "+StrZero(nDiasCob,3)+" / "+;
					AllTrim(Str(PlsHorIni(),10,3)),cArqLog)
					nHorIni := Seconds()
				EndIf
				
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณCaso seja gravado o exposto para consultas, gravar tbm o item A cfme o para-ณ
				//ณmetro escolhido como item de despesa referencia para consultas.             ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If Alltrim(aCarBF0[nPos,1]) == GetNewPar("MV_PLEXPCO","A2")
					
					SomaExpTot(@aExpTotal,"A"+Space(len(aCarBF0[nPos,1])-1),nDiasCob,cTpPlan,cCodSeg)
					
					If lGerarLog
						PlsLogFil(Space(03)+ " BENEF. - "+cOpeUsr+cCodEmp+cMatric+cTipReg+;
						" / CLASIP: "+"A"+;
						" Dt.Base:  "+DtoC(aCarBF0[nPos,3])+;
						" Dias Car: "+StrZero(aCarBF0[nPos,2],3)+;
						" Dias Cob: "+StrZero(nDiasCob,3)+" / "+;
						AllTrim(Str(PlsHorIni(),10,3)),cArqLog)
						nHorIni := Seconds()
					EndIf
					
				EndIf
			EndIf
			
		Next
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณColoco novamente o conteudo original de BF0 na matriz sem nova consulta...  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aCarBF0 := aClone(aBF0BKP)
		
		If lGerarLog
			PlsLogFil(Space(03)+"-> FINAL BENEFICIARIO "+Str(nCont)+"-"+cOpeUsr+cCodEmp+cMatric+cTipReg+" / "+AllTrim(Str(PlsHorIni(),10,3)),cArqLog)
			nHorIni := Seconds()
		EndIf
		
		TRB->(DbSkip())
		
	Enddo
	
	TRB->(DbCloseArea())
	
	cSQL := " DELETE FROM "+RetSQLName("BZZ")+" "
	cSQL += " WHERE BZZ_FILIAL = '"+xFilial("BZZ")+"' "
	cSQL += " AND BZZ_GRPGER = '"+GetNewPar("MV_PLGRSIP","0001")+"' "
	cSQL += " AND BZZ_PERIOD = '"+aTrimestre[mv_par02,3]+"' "
	cSQL += " AND BZZ_REFERE = '"+aTrimestre[mv_par02,3]+"' "
	cSQL += " AND BZZ_UF = 'FC' "
	cSQL += " AND D_E_L_E_T_ = ' ' "
	
	TcSqlExec(cSQL)
	
	BF0->(DbSetOrder(1)) //BF0_FILIAL + BF0_GRUGEN + BF0_CODIGO
	For nPos := 1 to Len(aExpTotal)
		If BF0->(DbSeek(xFilial("BF0")+GetNewPar("MV_PLGRSIP","0001")+aExpTotal[nPos,1]))
			If BF0->BF0_BENEF == "1" //Verifica se o grupo totaliza beneficiarios...
				BZZ->(RecLock("BZZ",.T.))
				BZZ->BZZ_FILIAL	:= xFilial("BZZ")
				BZZ->BZZ_GRPGER	:= GetNewPar("MV_PLGRSIP","0001")
				BZZ->BZZ_PERIOD	:= aTrimestre[mv_par02,3]
				BZZ->BZZ_UF			:= "FC"
				BZZ->BZZ_ITEM		:= aExpTotal[nPos,1]
				BZZ->BZZ_BENEFI	:= Int(aExpTotal[nPos,2]/nDiasPer)
				BZZ->BZZ_REFERE	:= aTrimestre[mv_par02,3]
				BZZ->BZZ_TIPPLA 	:= aExpTotal[nPos,3]
				BZZ->BZZ_CODSEG 	:= aExpTotal[nPos,4]
				BZZ->(MsUnlock())
			EndIf
		EndIf
	Next
	
	If lGerarLog
		PlsLogFil(Space(03)+"-> FINAL ROTINA: "+Time(),cArqLog)
	EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSomaExpTotบAutor  ณJean Schulz         บ Data ณ  31/05/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSoma o total de dias ao que ja foi calculado anteriormente  บฑฑ
ฑฑบ          ณnos demais beneficiarios...                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function SomaExpTot(aExpTot,cClaSip,nDiasCob,cTpPlan,cCodSeg)
	Local nPos := 0
	
	nPos := aScan(aExpTot,{|x| x[1]+x[3]+x[4] == cClaSip+cTpPlan+cCodSeg})
	
	If nPos > 0
		aExpTot[nPos,2] += nDiasCob
	Else
		AADD(aExpTot,{cClaSip,nDiasCob,cTpPlan,cCodSeg})
	EndIf
	
Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLS992REEMบAutor  ณMicrosiga           บ Data ณ  07/19/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PLS992REEM

	Local cQuery := ""
	Local cAlias := "REE"
	
	cQuery:=" SELECT BD5_GUIINT,BD6_DTDIGI,BD6_QTDPRO,BD6_CODOPE,BD6_PROREL,"
	cQuery+=" BD7_NUMLOT,BD7_CODOPE,BD7_CODLDP,BD7_CODPEG,BD7_NUMERO,BD7_ORIMOV, "
	cQuery+=" BD7_SEQUEN,BD7_VLRPAG,BD7_CODRDA,BD7_CODPAD,BD7_CODPRO,BD7_DATPRO,BD7.R_E_C_N_O_ RECNOBD7,"
	cQuery+=" BD6_CODEMP,BD7_TIPGUI,BD6_OPEUSR,BD6_CODEMP,BD6_MATRIC,BD6_TIPREG,BD6_DIGITO,BD5_REGATE,"
	cQuery+=" BD5_GUESTO,BD5_GUIINT,BD5.R_E_C_N_O_ RECNOBD5,BR8_TPPROC,BR8_CLASP2,BR8_CLASIP,BR8_TPPROC,"
	cQuery+=" BR8_TPCONS,BG9_TIPO,BAU_EST,BA1_CODPLA,BA1_VERSAO,BA1_DATNAS,BA1_OPEORI,BA1_OPEDES,BA3_CONEMP,"
	cQuery+=" BA3_VERCON,BA3_CODPLA,BA3_VERSAO,BAQ_ESPSP2,BE4_DATPRO,BE4_HORPRO,BE4_DTALTA,BE4_HRALTA,BE4_GRPINT,"
	cQuery+=" BE4_TIPINT,BE4_REGINT,BE4_CID,BE4_CIDREA,BE4_TIPNAS,BE4_NASVIV,BE4_NASVPR,BE4_GUESTO, BE4_NASSIP, "
	If lPLS992Cpo
		cQuery += cCampo+", "     //RETORNA O NOME DO CAMPO
	EndIf
	cQuery+=" BA9A.BA9_CLASIP CLASCID,"
	cQuery+=" BA9B.BA9_CLASIP CLASCID2 "
	cQuery+=" FROM "+RetSqlName('BD7') +" BD7 "
	cQuery+=" INNER JOIN "+RetSqlName('BD6')+" BD6 ON BD6_FILIAL= BD7_FILIAL AND BD6_CODOPE= BD7_CODOPE "
	cQuery+=" AND BD6_CODLDP=BD7_CODLDP AND BD6_CODPEG=BD7_CODPEG AND BD6_NUMERO=BD7_NUMERO AND BD6_SEQUEN=BD7_SEQUEN AND BD6.D_E_L_E_T_ <>'*' "
	cQuery+=" INNER JOIN "+RetSqlName('BD5')+" BD5 ON BD5_FILIAL= BD6_FILIAL AND BD5_CODOPE= BD6_CODOPE AND BD5_CODLDP=BD6_CODLDP "
	cQuery+=" AND BD5_CODPEG=BD6_CODPEG AND BD5_NUMERO=BD6_NUMERO AND BD5.D_E_L_E_T_ <>'*' "
	cQuery+=" LEFT JOIN "+RetSqlName('BE4')+" BE4 ON BE4_FILIAL= BD6_FILIAL AND BE4_CODOPE= BD6_CODOPE AND BE4_CODLDP=BD6_CODLDP "
	cQuery+=" AND BE4_CODPEG=BD6_CODPEG AND BE4_NUMERO=BD6_NUMERO AND BE4.D_E_L_E_T_ <>'*' "
	cQuery+=" INNER JOIN "+RetSqlName('B44')+" B44 ON B44_FILIAL= BD5_FILIAL AND B44_OPEUSR= BD5_CODOPE AND B44_CODLDP=BD5_CODLDP "
	cQuery+=" AND B44_CODPEG=BD5_CODPEG AND B44_NUMGUI=BD5_NUMERO AND B44.D_E_L_E_T_ <>'*' "
	cQuery+=" INNER JOIN "+RetSqlName('SE1')+" SE1 ON E1_FILIAL='"+xFilial('SE1')+"' AND E1_PREFIXO=B44_PREFIX AND E1_NUM=B44_NUM AND SE1.D_E_L_E_T_<>'*' "
	cQuery+=" INNER JOIN "+RetSqlName('BAQ')+" BAQ ON BAQ_FILIAL ='"+xFilial('BAQ')+"' AND BAQ_CODESP = BD6_CODESP AND BAQ_CODINT=BD6_CODOPE AND BAQ.D_E_L_E_T_ <>'*' "
	cQuery+=" INNER JOIN "+RetSqlName('BAU')+" BAU ON BAU_FILIAL ='"+xFilial('BAU')+"' AND BAU_CODIGO = BD7_CODRDA AND BAU.D_E_L_E_T_ <>'*' "
	cQuery+=" INNER JOIN "+RetSqlName('BA1')+" BA1 ON BA1_FILIAL ='"+xFilial('BA1')+"' AND BA1_CODINT = BD6_CODOPE AND BA1_CODEMP=BD6_CODEMP AND BA1_MATRIC=BD6_MATRIC "
	cQuery+=" AND BA1_TIPREG=BD6_TIPREG AND BA1_DIGITO=BD6_DIGITO AND BA1.D_E_L_E_T_ <>'*' "
	cQuery+=" INNER JOIN "+RetSqlName('BA3')+" BA3 ON BA3_FILIAL ='"+xFilial('BA3')+"' AND BA3_CODINT = BD6_OPEUSR AND BA3_CODEMP=BD6_CODEMP AND BA3_MATRIC=BD6_MATRIC "
	cQuery+=" AND BA3.D_E_L_E_T_<>'*' "
	cQuery+=" INNER JOIN "+RetSqlName('BG9')+" BG9 ON BG9_FILIAL ='"+xFilial('BG9')+"' AND BG9_CODINT = BD6_OPEUSR AND BG9_CODIGO=BD6_CODEMP AND BG9.D_E_L_E_T_ <>'*' "
	cQuery+=" INNER JOIN "+RetSqlName('BR8')+" BR8 ON BR8_FILIAL= '"+xFilial('BR8')+"' AND BR8_CODPAD= BD6_CODPAD AND BR8_CODPSA=BD6_CODPRO AND BR8.D_E_L_E_T_ <>'*' "
	cQuery+=" LEFT JOIN "+RetSqlName('BA9')+" BA9A ON BA9A.BA9_FILIAL='"+xFilial('BA9')+"' AND  BA9A.BA9_CODDOE = BE4_CID AND BA9A.D_E_L_E_T_ <>'*'  "
	cQuery+=" LEFT JOIN "+RetSqlName('BA9')+" BA9B ON BA9B.BA9_FILIAL='"+xFilial('BA9')+"' AND  BA9B.BA9_CODDOE = BE4_CIDREA AND BA9B.D_E_L_E_T_ <>'*' "
	
	cQuery+=" WHERE BD7.D_E_L_E_T_<>'*' "
	cQuery+=" AND E1_EMIS1>='"+cRefini+"' AND E1_EMIS1<='"+cRefFim+"' "
	cQuery+=" ORDER BY BD7_ORIMOV,BD7_CODOPE,BD7_CODLDP,BD7_CODPEG,BD7_NUMERO,BD7_SEQUEN "
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAlias,.F.,.T.)
	TCSETFIELD(cAlias,"BA1_DATNAS","D",8,0)
	TCSETFIELD(cAlias,"BD7_DATPRO","D",8,0)
	TCSETFIELD(cAlias,"BE4_DTALTA","D",8,0)
	TCSETFIELD(cAlias,"BE4_DATPRO","D",8,0)
	
	PLS992Calc(cAlias)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณR090CriaSXBบAutor  ณMicrosiga           บ Data ณ  07/03/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function R992CriaSXB()
	Local aReg := {}
	Local i := 0
	Local j := 0
	Local cXB_ALIAS := "R992DI"
	
	aAdd(aReg,{cXB_ALIAS,"1","01","RE","DIRETORIO","DIRECTORIO","DIRECTORY","SX5"})
	aAdd(aReg,{cXB_ALIAS,"2","01","01","","","","R992DIRECT(READVAR())"})
	aAdd(aReg,{cXB_ALIAS,"5","01",""  ,"","","","M->&(READVAR())"})
	aAdd(aReg,{"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"})
	
	dbSelectArea("SXB")
	dbSetOrder(1)
	
	For i:=1 to Len(aReg)-1
		If !dbSeek(aReg[i,1]+aReg[i,2]+aReg[i,3]+aReg[i,4])
			RecLock("SXB",.T.)
			For j:=1 to Len(aReg[i])
				FieldPut(FieldPos(aReg[Len(aReg)][j]),aReg[i,j])
			Next j
			MsUnlock()
		EndIf
	Next i

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณChangeBZZNบAutor  ณMicrosiga           บ Data ณ  07/03/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ChangeBZZNature(cGrpGer,cNature,cRecon,cRefer,cUF,cTpPlan,cSegmen)
	Local cAlterNature:=	cNature

	If lExeBZZ_Na
		cAlterNature	:= ExecBlock("PL992CNAT",.F.,.F.,{cGrpGer,cNature,cRecon,cRefer,cUF,cTpPlan,cSegmen})
		If Empty(cAlterNature)   
			cAlterNature:= cNature
		EndIf		
	EndIf

Return cAlterNature

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณChangeBZWNบAutor  ณMicrosiga           บ Data ณ  07/03/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ChangeBZWNature(cNature,cChaveIt,cProduto)
	Local cAlterNature	:=	cNature
	Local	cCodOpe 			:= Substr(cChaveIt,1,4)
	Local	cCodLdp 			:= Substr(cChaveIt,5,4)
	Local	cCodPeg 			:= Substr(cChaveIt,9,8)
	Local	cNumero 			:= Substr(cChaveIt,17,8)
	Local	cOriMov 			:= Substr(cChaveIt,25,1)
	Local	cSequen 			:= Substr(cChaveIt,26,3)
	Local	cCodPad 			:= Substr(cProduto,1,2)
	Local	cCodPro 			:= Substr(cProduto,3,16)

	If lExeBZW_Na
		cAlterNature	:= ExecBlock("PL992DNAT",.F.,.F.,{cNature,cCodOpe,cCodLdp,cCodPeg,cNumero,cOriMov,cSequen,cCodPad,cCodPro})
		If Empty(cAlterNature)   
			cAlterNature:= cNature
		EndIf		
	EndIf

Return cAlterNature

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณR992DIRECTบAutor  ณPLS Team            บ Data ณ  07/03/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao usada no pergunte.                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function R992Direct(cCPO)
	Local cRET	:=	cGetFile(,"Selecione o diretorio",,"",.T.,GETF_LOCALFLOPPY+GETF_LOCALHARD+128)

	&(cCPO) 		:= cRET
	// Retira o Warning de compilacao	
	Iif( 1 < 0,R992Direct("XX"),"")

Return (!Empty(cRET))

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณlExecutaCaบAutor  ณPLS Team            บ Data ณ  26/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifique se ja existe calculo para o periodo requisitado.  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function lExecutaCalc()
	Local lExiste			:=	.T.
	Local cSqlStatement	:= ""	
	
	cSqlStatement	+= 	"	Select Count(BZZ_PERIOD) BZZ_PERIOD "
	cSqlStatement	+= 	"	From " + RetSqlName("BZZ")
	cSqlStatement	+= 	"       	Where		BZZ_PERIOD = '"+cRecon+"'"
	cSqlStatement	+=		"	 		And 	"+RetSqlName("BZZ")+".D_E_L_E_T_ <> '*' "

	cSqlStatement 	:= ChangeQuery(cSqlStatement)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSqlStatement),"TABSEG",.F.,.T.)
	
	If ! TABSEG->(Eof()) .And. TABSEG->BZZ_PERIOD > 0
		lExiste	:=	MsgYesNo("Aten็ใo! Existem valores para o perํodo selecionado."+Chr(13)+"Deseja gerar os valores novamente?")
	EndIf
                   
	TABSEG->(dbCloseArea())
	
Return lExiste

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDoConsAltCบAutor  ณPLS Team            บ Data ณ  17/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a consulta para Procedimentos de alto custo.        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function DoConsAltCus(cAlias)
	Local cSqlStatement	:=	""
	
	cSqlStatement +=" SELECT BA3_CODPLA,BA3_VERSAO,BA3_CONEMP,BA3_VERCON,BG9_TIPO,BD7_CODOPE,BD7_CODLDP,BD7_CODPEG,BD7_NUMERO, "
	cSqlStatement +=" BD7_ORIMOV,BD7_SEQUEN, BD7_TIPGUI,BD7_CODPAD,BD7_CODPRO,BD7_DATPRO,BD7_CODEMP,BD6_DTDIGI,BD7_NUMLOT, BD7_VLRPAG, "
	cSqlStatement +=" BD7.R_E_C_N_O_ RECNOBD7, BAU_EST,BD5_GUESTO,BD5_REGATE,BD6_QTDPRO,BA1_CODPLA,BA1_VERSAO,BA1_OPEORI,BA1_OPEDES,BA1_DATNAS,BD5_GUIINT,BR8_CLASIP,"
	cSqlStatement +=" BR8_TPCONS, BR8_CLASP2, BAQ_ESPSP2,BD7_OPEUSR||BD7_CODEMP||BD7_MATRIC||BD7_TIPREG||BD6_DIGITO BENEF, "
	cSqlStatement +=" D1_TOTAL - F1_DESCONT VLR, D1_DTDIGIT,BE4_GRPINT,BE4_REGINT,BE4_CID,BE4_CIDREA,BE4_DATPRO,BE4_DTALTA,BE4_HORPRO,BE4_HRALTA, BE4_TIPNAS, BE4_NASVIV, BE4_NASVPR, BE4_NASSIP "
	cSqlStatement +=" FROM  "+RetSqlName('BD7')+" BD7 "
	cSqlStatement +=" INNER JOIN " +RetSqlName('BD6')+" BD6 ON BD6_FILIAL=BD7_FILIAL AND BD6_CODOPE=BD7_CODOPE AND BD6_CODLDP=BD7_CODLDP "
	cSqlStatement +=" AND BD6_CODPEG=BD7_CODPEG AND BD6_NUMERO=BD7_NUMERO AND BD6_SEQUEN=BD7_SEQUEN AND BD6_ORIMOV=BD7_ORIMOV AND BD6.D_E_L_E_T_<>'*'"
	cSqlStatement +=" INNER JOIN "+RetSqlName('B19')+" B19 ON B19_FILIAL =BD7_FILIAL "

	If AllTrim(TCGetDB()) == "ORACLE"
		cSqlStatement +=" AND BD7_CODOPE=Substr(B19_GUIA,1,4) AND BD7_CODLDP=Substr(B19_GUIA,5,4)"
		cSqlStatement +=" AND BD7_CODPEG=Substr(B19_GUIA,9,8) AND BD7_NUMERO=Substr(B19_GUIA,17,8) AND BD7_ORIMOV=Substr(B19_GUIA,25,1)"
		cSqlStatement +=" AND BD7_SEQUEN=Substr(B19_GUIA,26,3) AND B19.D_E_L_E_T_ <>'*' "
	Else
		cSqlStatement +=" AND BD7_CODOPE=Substring(B19_GUIA,1,4) AND BD7_CODLDP=Substring(B19_GUIA,5,4)"
		cSqlStatement +=" AND BD7_CODPEG=Substring(B19_GUIA,9,8) AND BD7_NUMERO=Substring(B19_GUIA,17,8) AND BD7_ORIMOV=Substring(B19_GUIA,25,1)"
		cSqlStatement +=" AND BD7_SEQUEN=Substring(B19_GUIA,26,3) AND B19.D_E_L_E_T_ <>'*'  "
	EndIf
	
	cSqlStatement +=" INNER JOIN "+RetSqlName('SD1')+" SD1 ON D1_FILIAL='"+xFilial('SD1')+"' AND D1_DOC=B19_DOC AND D1_SERIE=B19_SERIE AND D1_FORNECE = B19_FORNEC "
	cSqlStatement +=" AND D1_LOJA = B19_LOJA AND D1_ITEM = B19_ITEM AND D1_COD = B19_COD AND SD1.D_E_L_E_T_<>'*' "
	cSqlStatement +=" INNER JOIN "+RetSqlName('SF1')+" SF1 ON F1_FILIAL=D1_FILIAL AND D1_DOC=F1_DOC AND D1_SERIE=F1_SERIE AND D1_FORNECE = F1_FORNECE "
	cSqlStatement +=" AND F1_LOJA = D1_LOJA AND SF1.D_E_L_E_T_<>'*' "
	cSqlStatement +=" LEFT JOIN "+RetSqlName('BE4')+" BE4 ON BE4_FILIAL= '"+xFilial('BEA')+"' AND BE4_CODOPE= BD7_CODOPE "
	cSqlStatement +=" AND BE4_CODLDP=BD7_CODLDP AND BE4_CODPEG=BD7_CODPEG AND BE4_NUMERO=BD7_NUMERO AND BE4.D_E_L_E_T_ <>'*'  "
	cSqlStatement +=" LEFT JOIN "+RetSqlName('BD5')+" BD5 ON BD5_FILIAL= BD7_FILIAL AND BD5_CODOPE= BD7_CODOPE "
	cSqlStatement +=" AND BD5_CODLDP=BD7_CODLDP AND BD5_CODPEG=BD7_CODPEG AND BD5_NUMERO=BD7_NUMERO AND BD5.D_E_L_E_T_ <>'*'  "
	cSqlStatement +=" INNER JOIN "+RetSqlName('BAQ')+" BAQ ON BAQ_FILIAL ='"+xFilial('BAQ')+"' AND BAQ_CODESP = BD7_CODESP "
	cSqlStatement +=" AND BAQ_CODINT=BD7_CODOPE AND BAQ.D_E_L_E_T_ <>'*' "
	cSqlStatement +=" INNER JOIN "+RetSqlName('BAU')+" BAU ON BAU_FILIAL ='"+xFilial('BAU')+"' AND BAU_CODIGO = BD7_CODRDA "
	cSqlStatement +=" AND BAU.D_E_L_E_T_ <>'*'   "
	cSqlStatement +=" INNER JOIN "+RetSqlName('BA1')+" BA1 ON BA1_FILIAL ='"+xFilial('BA1')+"' AND BA1_CODINT = BD6_CODOPE "
	cSqlStatement +=" AND BA1_CODEMP=BD6_CODEMP AND BA1_MATRIC=BD6_MATRIC AND BA1_TIPREG=BD6_TIPREG AND BA1_DIGITO=BD6_DIGITO "
	cSqlStatement +=" AND BA1.D_E_L_E_T_ <>'*'  "
	cSqlStatement +=" INNER JOIN "+RetSqlName('BA3')+" BA3 ON BA3_FILIAL ='"+xFilial('BA3')+"' AND BA3_CODINT = BD7_OPEUSR "
	cSqlStatement +=" AND BA3_CODEMP=BD7_CODEMP AND BA3_MATRIC=BD7_MATRIC AND BA3.D_E_L_E_T_<>'*' "
	cSqlStatement +=" INNER JOIN "+RetSqlName('BG9')+" BG9 ON BG9_FILIAL ='"+xFilial('BG9')+"' AND BG9_CODINT = BD7_OPEUSR "
	cSqlStatement +=" AND BG9_CODIGO=BD7_CODEMP AND BG9.D_E_L_E_T_ <>'*'  "
	cSqlStatement +=" INNER JOIN "+RetSqlName('BR8')+" BR8 ON BR8_FILIAL= '"+xFilial('BR8')+"' AND BR8_CODPAD= BD7_CODPAD "
	cSqlStatement +=" AND BR8_CODPSA=BD7_CODPRO AND BR8.D_E_L_E_T_ <>'*'   "
	cSqlStatement +=" WHERE BD7_SITUAC='1' AND BD7.D_E_L_E_T_<>'*' "
	cSqlStatement +=" AND BD7_CODEMP <>'"+cEmpInter +"' "
	cSqlStatement +=" AND D1_DTDIGIT >='"+cRefIni+"' AND D1_DTDIGIT <='"+cRefFim+"' "
	cSqlStatement +=" AND BD7_RECSIP = '"+Space(Len(BD7->BD7_RECSIP))+"'  "
	cSqlStatement +=" ORDER BY BD7_ORIMOV,BD7_CODOPE,BD7_CODLDP,BD7_CODPEG,BD7_NUMERO,BD7_SEQUEN "
	cSqlStatement := ChangeQuery(cSqlStatement)
	
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSqlStatement),cAlias,.F.,.T.)
	
	TCSetField(cAlias,"BA1_DATNAS","D",8,0)
	TCSetField(cAlias,"BD7_DATPRO","D",8,0)	

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetConAltCบAutor  ณPLS Team            บ Data ณ  17/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna a consulta para Procedimentos relacionados.         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function DoConProRel(cAlias,cTipo,cChave,cFase,cSituac,cEmpInter,cProduto)
	Local cSqlStatement	:=	""
	
	cSqlStatement := " SELECT BA3_CODPLA,BA3_VERSAO,BA3_CONEMP,BA3_VERCON,BG9_TIPO,BD7_CODOPE,BD7_CODLDP,BD7_CODPEG,BD7_NUMERO, "
	cSqlStatement +=" BD7_ORIMOV,BD7_SEQUEN, BD7_TIPGUI,BD7_CODPAD,BD7_CODPRO,BD7_DATPRO,BD7_CODEMP,BD6_DTDIGI,BD7_NUMLOT, BD7_VLRPAG, "
	If lPLS992Cpo
		cSqlStatement += cCampo+", "     //RETORNA O NOME DO CAMPO
	EndIf
	cSqlStatement +=" BD7.R_E_C_N_O_ RECNOBD7, BAU_EST,BD5_GUESTO,BD5_REGATE,BD6_QTDPRO,BA1_CODPLA,BA1_VERSAO,BA1_OPEORI,BA1_OPEDES,BA1_DATNAS,BD5_GUIINT,BR8_CLASIP,"
	cSqlStatement +=" BR8_TPCONS, BR8_CLASP2, BAQ_ESPSP2,BD7_OPEUSR||BD7_CODEMP||BD7_MATRIC||BD7_TIPREG||BD6_DIGITO BENEF, "
	cSqlStatement +=" BE4_GRPINT, BE4_REGINT, BE4_TIPNAS,BE4_CID,BE4_CIDREA, BE4_NASVIV, BE4_NASVPR, BE4_NASSIP  "
	cSqlStatement +=" FROM "+RetSqlName('BD7')+" BD7 "
	cSqlStatement +=" INNER JOIN "+RetSqlName('BD6')+" BD6 ON BD6_FILIAL= BD7_FILIAL AND BD6_CODOPE= BD7_CODOPE "
	cSqlStatement +=" AND BD6_CODLDP=BD7_CODLDP AND BD6_CODPEG=BD7_CODPEG AND BD6_NUMERO=BD7_NUMERO AND BD6_SEQUEN=BD7_SEQUEN "
	cSqlStatement +=" AND BD6.D_E_L_E_T_ <>'*' "
	cSqlStatement +=" LEFT JOIN "+RetSqlName('BE4')+" BE4 ON BE4_FILIAL= BD6_FILIAL AND BE4_CODOPE= BD6_CODOPE "
	cSqlStatement +=" AND BE4_CODLDP=BD6_CODLDP AND BE4_CODPEG=BD6_CODPEG AND BE4_NUMERO=BD6_NUMERO AND BE4.D_E_L_E_T_ <>'*'  "
	cSqlStatement +=" LEFT JOIN "+RetSqlName('BD5')+" BD5 ON BD5_FILIAL= BD6_FILIAL AND BD5_CODOPE= BD6_CODOPE "
	cSqlStatement +=" AND BD5_CODLDP=BD6_CODLDP AND BD5_CODPEG=BD6_CODPEG AND BD5_NUMERO=BD6_NUMERO AND BD5.D_E_L_E_T_ <>'*'  "
	cSqlStatement +=" INNER JOIN "+RetSqlName('BAQ')+" BAQ ON BAQ_FILIAL ='"+xFilial('BAQ')+"' AND BAQ_CODESP = BD6_CODESP "
	cSqlStatement +=" AND BAQ_CODINT=BD6_CODOPE AND BAQ.D_E_L_E_T_ <>'*' "
	cSqlStatement +=" INNER JOIN "+RetSqlName('BAU')+" BAU ON BAU_FILIAL ='"+xFilial('BAU')+"' AND BAU_CODIGO = BD7_CODRDA "
	cSqlStatement +=" AND BAU.D_E_L_E_T_ <>'*'   "
	cSqlStatement +=" INNER JOIN "+RetSqlName('BA1')+" BA1 ON BA1_FILIAL ='"+xFilial('BA1')+"' AND BA1_CODINT = BD6_CODOPE "
	cSqlStatement +=" AND BA1_CODEMP=BD6_CODEMP AND BA1_MATRIC=BD6_MATRIC AND BA1_TIPREG=BD6_TIPREG AND BA1_DIGITO=BD6_DIGITO "
	cSqlStatement +=" AND BA1.D_E_L_E_T_ <>'*'  "
	cSqlStatement +=" INNER JOIN "+RetSqlName('BA3')+" BA3 ON BA3_FILIAL ='"+xFilial('BA3')+"' AND BA3_CODINT = BD6_OPEUSR "
	cSqlStatement +=" AND BA3_CODEMP=BD6_CODEMP AND BA3_MATRIC=BD6_MATRIC AND BA3.D_E_L_E_T_<>'*' "
	cSqlStatement +=" INNER JOIN "+RetSqlName('BG9')+" BG9 ON BG9_FILIAL ='"+xFilial('BG9')+"' AND BG9_CODINT = BD6_OPEUSR "
	cSqlStatement +=" AND BG9_CODIGO=BD6_CODEMP AND BG9.D_E_L_E_T_ <>'*'  "
	cSqlStatement +=" INNER JOIN "+RetSqlName('BR8')+" BR8 ON BR8_FILIAL= '"+xFilial('BR8')+"' AND BR8_CODPAD= BD6_CODPAD "
	cSqlStatement +=" AND BR8_CODPSA=BD6_CODPRO AND BR8.D_E_L_E_T_ <>'*'   "
	cSqlStatement+= " WHERE BD7_FILIAL='"+xFilial('BD7')+"' "
	If cTipo <> "3"
		cSqlStatement+= " AND BD7_CODOPE ='"+Substr(cChave,1,4)+"' "
		cSqlStatement+= " AND BD7_CODLDP ='"+Substr(cChave,5,4)+"' "
		cSqlStatement+= " AND BD7_CODPEG ='"+Substr(cChave,9,8)+"' "
		cSqlStatement+= " AND BD7_NUMERO ='"+Substr(cChave,17,8)+"' "
		cSqlStatement+= " AND BD7_ORIMOV ='"+Substr(cChave,25,1)+"' "
	EndIf
	cSqlStatement += "AND  BD7_FASE IN ("+cFase+") "
	cSqlStatement += "AND  BD7_SITUAC IN ("+cSituac+") "
	cSqlStatement +=" AND BD7_CODEMP <>'"+cEmpInter +"' "
	
	If lDtDig  // DATA DIGITACAO
		cSqlStatement +=" AND BD6_DTDIGI >='"+Dtos(dDataIni)+"' AND BD6_DTDIGI <='"+dtos(dDataFim)+"' "
	Else
		cSqlStatement +=" AND BD7_NUMLOT >='"+cRefIni+"' AND BD7_NUMLOT <='"+cRefFim+"' "
	EndIf
	If cTipo =="1"
		cSqlStatement+= " AND BD6_PROREL='"+Substr(cProduto,3,16)+"'  "
	Else
		cSqlStatement+= " AND BR8_TPPROC <>'0' AND BD7_RECSIP ='"+Space(len(BD7->BD7_RECSIP))+"' "
	EndIf
	cSqlStatement +=" AND BD7_LIBERA <>'1' "
	cSqlStatement +=" AND BD7_BLOPAG <>'1'  "
	cSqlStatement +=" AND BD7.D_E_L_E_T_ <>'*' "
	
	cSqlStatement := ChangeQuery(cSqlStatement)
	
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSqlStatement),cAlias,.F.,.T.)
	TCSETFIELD(cAlias,"BA1_DATNAS","D",8,0)
	TCSETFIELD(cAlias,"BD7_DATPRO","D",8,0)

Return .T.