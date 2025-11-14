#Include "CTBA220.Ch" 
#Include "PROTHEUS.Ch"
#Include  "FONT.CH"
#Include  "COLORS.CH"

STATIC nTamCta		:= Len(CriaVar("CT1_CONTA"))
STATIC nTamCC		:= Len(CriaVar("CTT_CUSTO"))
STATIC nTamItem		:= Len(CriaVar("CTD_ITEM"))
STATIC nTamClVl		:= Len(CriavAr("CTH_CLVL"))

STATIC cArqTrab		:= ""
STATIC cArqIND1		:= ""
STATIC cArqIND2		:= ""

STATIC nMAX_LINHA	:= CtbLinMax(GetMv("MV_NUMLIN"))

STATIC __lBlind		:= IsBlind()
STATIC __nChkFile	:= 1
Static lFWCodFil := FindFunction("FWCodFil")
Static lFWLoadSM0:= FindFunction("FWLoadSM0")
Static lCt2Contin      := .F.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ Ctba220  ³ Autor  ³ Pilar S. Albaladejo     ³ Data 09.04.01³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Aglutina‡„o de dados                                       ³±±
±±³           ³ Segue o mesmo modelo do SIGACON -> Aglut mod A             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ctba220()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ N„o h                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctba220 (lBat)

Local aEmp		:= {}		// Matriz com todas as empresas do Sistema
Local aQuais				// Matriz com Arquivos a serem consolidados
Local cCadastro	:= STR0001	//"Consolida‡„o de Empresas / Filiais"
Local cVarQ 	:= "  "
Local cVarE 	:= "  "
Local cMensagem	:= ""
Local cSayCusto	:= CtbSayApro("CTT")
Local cSayItem	:= CtbSayApro("CTD")
Local cSayClVL	:= CtbSayApro("CTH")
Local nReg		:= SM0->(Recno())
Local nOpca
Local oDlg
Local oEmp
Local oQual
Local oOk 		:= LoadBitmap( GetResources(), "LBOK")
Local oNo 		:= LoadBitmap( GetResources(), "LBNO")
Local lMarcado  := __lBlind
Local cEmpresa	:= ""
Local cEmpAnt1	:= ""
Local cModo		:= ""
Local lExecCheck:= .F.
Local cFunction		:= "CTBA220"
Local cPerg			:= "CTB220"
Local cTitle		:= STR0001	//"Consolida‡„o de Empresas / Filiais"
Local cDescription	:= STR0032 + Chr(13) + Chr(10) +;//"A rotina de consolidação tem como objetivo permitir a emissão das demonstrações contábeis"
                       STR0033 + Chr(13) + Chr(10) +;//"consolidadas. As demonstrações contábeis consolidadas representam a integração das"
					STR0034	 + Chr(13) + Chr(10) +;//"demonstrações contábeis relativas a duas ou mais sociedades com personalidades jurídicas"
					STR0035 + Chr(13) + Chr(10) +;//	"distintas e têm como objetivo apresentar a sócios ou acionistas, credores e outros"
					STR0036 + Chr(13) + Chr(10) +;//	"interessados a posição financeira e os resultados das operações da empresa controladora e"
					STR0037	 + Chr(13) + Chr(10) +;//"de suas controladas, como se o conjunto dessas empresas fosse uma única empresa que tivesse"
					STR0038 //"uma ou mais filiais, departamentos ou divisões."

Local bProcess		:= { || .T. }
Local lRpo1_1		:= Iif(GetRpoRelease() == "R1.1",.T.,.F.)
Local lCt220Emp	:= IIf(ExistBlock("CT220EMP"),.T.,.F.)
Local lCt220Ent	:= IIf(ExistBlock("CT220ENT"),.T.,.F.)
Local aSM0			:= AdmAbreSM0()
Local nContFil		:= 0
Local nEmpAtu		:= aScan(aSM0,{ |x| x[SM0_GRPEMP] + x[SM0_CODFIL] == cEmpAnt + cFilAnt } )
Local nX		:= 0
Local nQtdEntid := If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor

Private aDados	:= {}
Private aRegCT0	:= {}     
Private __cEmpAnt := cEmpAnt
Private __cFilAnt := cFilAnt

DEFAULT lBat	:= .F.

If lBat
	lMarcado := .T.
Endif

If ( !AMIIn(34) )		// Acesso somente pelo SIGACTB
	Return
EndIf

dbSelectArea("CT1")
dbSelectArea("CT2")
dbSelectArea("CTZ")

ConoutR( STR0001 )

If Ctb240Emp() //Se estiver na empresa/filial DESTINO (de acordo com o param. MV_CONSOLD
	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Matriz com arquivos a serem consolidados			   ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aQuais := {	{.t.,STR0002},;		//"Plano de Contas"
				{.t.,STR0003},;	//"Lan‡amentos cont beis"
				{.t.,cSayCusto},;	//"Centros de Custos"
				{.t.,cSayItem},;	//"Item Contabil"
				{.t.,cSayCLVL}} 	//"Classe de Valor"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Novas Entidades³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nQtdEntid > 4
		aRegCT0	:= CtbRegCt0()
		For nX:=5 To Len(aRegCT0)
			AADD(aQuais,{.t.,CtbSayApro(aRegCT0[nX][1],aRegCT0[nX][3])} )	
		Next nX
	EndIf

	For nContFil := 1 to Len(aSM0)
		If nContFil <> nEmpAtu
			cEmpAnt := aSM0[nContFil][SM0_GRPEMP]
			cFilAnt := aSM0[nContFil][SM0_CODFIL] 
			
			If cEmpAnt1 <> cEmpAnt				//Se a empresa for diferente, are o SX2.
				
				// Pergunta ao usuário (1ª vez) se deve, e executa verificação de arquivos
				// ***ESTA GERANDO ERRO EM FUNÇÃO DA RPCSETENV E DA REINICIALIZAÇÃO DE VARIAVEIS DE AMBIENTE***
				//MsgRun("Verificação de arquivos..."+"Empresa: "+cEmpAnt,,{|| lExecCheck := ChkCtbFile() })	//
				Ct220Open(cEmpAnt) 
			EndIf		  
			
			dbSelectArea("SX2TMP")
			If MsSeek("CT2")      
				cModo	:= SX2TMP->X2_MODO
			EndIf		        
	
			// Isto garante que a empresa seja aberta somente uma vez!!
			aAdd(aEmp ,{lMarcado, aSM0[nContFil][SM0_GRPEMP], PADR(aSM0[nContFil][SM0_CODFIL],12)  + " " + aSM0[nContFil][SM0_NOME],"- "+ aSM0[nContFil][SM0_NOMRED],,cModo})
			
			cEmpAnt1	:= cEmpAnt
		EndIf
	Next nContFil

	aEmp := Ct220Ajust(aEmp)
	If lExecCheck
		RpcClearEnv()
		OpenSM0()
	EndIf
   	
	If lExecCheck
		RpcSetType(3)
		RpcSetEnv(aSM0[nEmpAtu][SM0_GRPEMP], aSM0[nEmpAtu][SM0_CODFIL],,"CTB")
	EndIf

	cEmpAnt := SM0->M0_CODIGO
	cFilAnt := IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )
	
	//ponto de entrada para manipular array aQuais
	If lCt220Ent
		aQuais := ExecBlock("CT220ENT",.f.,.f.,{aQuais})
	EndIf
	//ponto de entrada para manipular array aEmp
	If lCt220Emp
		aEmp := ExecBlock("CT220EMP",.f.,.f.,{aEmp})
	EndIf

	IF Len(aEmp) == 0
		If !__lBlind
			Help(" ",1,"UNIFILIAL")
		Else
			ConoutR("UNIFILIAL")
		EndIf
		DeleteObject(oOk)
		DeleteObject(oNo)
		Return
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mostra tela de aviso - processar exclusivo                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If !__lBlind .And. ! lBat
		cMensagem := STR0004+chr(13)  		//"E' melhor que os arquivos associados a"
		cMensagem += STR0005+chr(13)  		//"esta rotina nao  estejam  em  uso  por"
		cMensagem += STR0006+chr(13)  		//"outras esta‡”es."
		cMensagem += STR0007+chr(13)  		//"Fa‡a com que os outros usu rios saiam do"
		cMensagem += STR0008+chr(13)  		//"sistema."
		IF !MsgYesNo(cMensagem,STR0009)		//"ATEN€O"
			Return
		Endif
	Else
		BatchProcess( 	cCadastro, cDescription, "CTB220",;
						{ || Ct220Prep(aEmp, aQuais, .T.,,aSM0) },;
						{ || .F. }) 
		Return .T.
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros                         ³
	//³ mv_par01     // Limpa Consolidacao?                          ³
	//³ mv_par02     // da data                                      ³
	//³ mv_par03     // Ate a data                                   ³
	//³ mv_par04     // Apaga? periodo  ou Tudo?                     ³
	//³ mv_par05     // Escolhe Moeda?                               ³
	//³ mv_par06     // Qual Moeda?                                  ³
	//³ mv_par07     // Tipo de Saldo? X3_F3 = SLD                   ³
	//³ mv_par08     // Gera lançamento de saldo inicial?            ³
	//³ mv_par09     // Lote de saldo inicial?                       ³
	//³ mv_par10     // SubLote de saldo inicial?                    ³
	//³ mv_par11     // Documento de saldo inicial?                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte("CTB220",.f.)
	nOpca := 0
	DEFINE MSDIALOG oDlg TITLE cCadastro From 9,0 To 28,80 OF oMainWnd

	DEFINE FONT oFnt1	NAME "Arial" 			Size 10,12 BOLD  	
	@ 0.3,.5 Say STR0001 FONT oFnt1 COLOR CLR_RED	  //" Consolida‡„o de Empresas / Filiais"

	@ 13,04 BUTTON STR0016 PIXEL OF oDlg SIZE 50,11; //"Inverte Selecao"
			ACTION ( aEval(oQual:aArray, {|e| 	e[1] := ! e[1] }), oQual:Refresh() )

	@ 2,.5  LISTBOX oQual VAR cVarQ Fields HEADER "",STR0010;
			  SIZE 150,100 ON DBLCLICK ;
			 (aQuais:=CT220Troca(oQual:nAt,aQuais,.F.),oQual:Refresh()) NOSCROLL	//"Arquivos a Consolidar"
	oQual:SetArray(aQuais)
	oQual:bLine := { || {if(aQuais[oQual:nAt,1],oOk,oNo),aQuais[oQual:nAt,2]}}

	@ 13,159 BUTTON STR0016 PIXEL OF oDlg SIZE 50,11; //"Inverte Selecao"
			 ACTION ( oEmp:aArray := Ct220InvSl(oEmp:aArray), oEmp:Refresh() )

	@ 2,20  LISTBOX oEmp VAR cVarE Fields HEADER "","",STR0011 ;
			 SIZE 150,100 ON DBLCLICK ;                  
			 (aEmp:=CT220Troca(oEmp:nAt,aEmp,.T.),oEmp:Refresh())  						//"Empresas a Consolidar"
	oEmp:SetArray(aEmp)
	oEmp:bLine := { || {if(aEmp[oEmp:nAt,1],oOk,oNo),aEmp[oEmp:nAt,2],aEmp[oEmp:nAt,3]}}
	If !lRpo1_1
		DEFINE SBUTTON FROM 130.5,230.8	TYPE 5 ACTION (Pergunte("CTB220",.t.)) ENABLE OF oDlg
	EndIf	
	DEFINE SBUTTON FROM 130.5,257.9	TYPE 1 ACTION (nOpca := 1,IF(ct220OK(aQuais,aEmp,aSM0,nEmpAtu),oDlg:End(),nOpca:=0)) ENABLE OF oDlg
	DEFINE SBUTTON FROM 130.5,285	TYPE 2 ACTION oDlg:End() ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTERED
	
	If	Empty (mv_par07) .OR. mv_par07 == "0"
   		Help(,,"CT2_TPSALD",,STR0049,1,0) //Saldos do tipo Orçado ou em Branco não podem ser consolidados
		Return
	EndIf
	
	If lRpo1_1                          
		aDados := { aEmp, aQuais }
		bProcess := { |oSelf| Ct220Prep(aDados[1],aDados[2],,oSelf,aSM0) }
		tNewProcess():New( cFunction, cTitle, bProcess, cDescription, cPerg )	
	Else  
		IF nOpca == 1
			Ct220Prep(aEmp, aQuais,.F.,,aSM0)
			DeleteObject(oOk)
			DeleteObject(oNo)			
		Endif
	EndIf	
Else
	ConoutR( STR0088 )
EndIf

cEmpAnt := __cEmpAnt	
Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ct220Prep ³ Autor  ³ Wagner Mobile Costa     ³ Data 09.04.01³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Prepara o ambiente para o processo de consolidacao         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ctba220()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ ExpA1 = Array contendo as empresas                         ³±±
±±³           ³ ExpA2 = Array contendo as empresas a serem consolidadas    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct220Prep(aEmp,aQuais, lBat,oSelf, aSM0)

Local aEmpresas		:= {}		// Matriz somente com as empresas a serem consolidadas
Local lRet			:= .T.
Local lCt220Sel		:= IIf(ExistBlock("CT220Sel"),.T.,.F.)
Local nCont
Local lClVl			:=	CtbMovSaldo("CTH")
Local lItem			:=	CtbMovSaldo("CTD")
Local lCusto		:= CtbMovSaldo("CTT")
Local cOldAlias    	:= Alias()
Local nFKInUse    	:= 0
Local lRpo1_1		:= Iif(GetRpoRelease() == "R1.1",.T.,.F.)
Local iFilAux       := 0
Local iTamFil       := 0
Local iTamUni       := 0
Local iTamEmp       := 0
Local cLayOut       := FWSM0Layout()
Local lGestao       := .F.
Local iX            := 1

#IFDEF TOP
	Local cQueryInt
	ProcLogIni( {},"CTBA220" )
	ProcLogAtu("INICIO",STR0055)//"PREPARAÇÃO DO AMBIENTE PARA PROCESSAMENTO DA CONSOLIDAÇÃO"
	ConoutR(STR0055)
	
	If TcSrvType() <> "AS/400"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a integridade referencial está ativa                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQueryInt := "SELECT count(*) TOTAL FROM TOP_PARAM WHERE PARAM_NAME = 'FKINUSE" + SM0->M0_CODIGO + "'"
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQueryInt), 'INTEGR', .F., .T.)
		nFKInUse := INTEGR->TOTAL
		INTEGR->( dbCloseArea() )
		dbSelectArea(cOldAlias)
	EndIf
#ENDIF
If Len(Alltrim(cLayOut)) == 0 .or. Len(CT2->CT2_FILIAL) == 2
	lGestao := .F.
	iTamFil := 2
Else
	lGestao := .T.
	For iX := 1 to Len(Alltrim(cLayOut))
		If "E" $ Substring(cLayOut,iX, 1)
			iTamEmp += 1
		EndIf
		If "U" $ Substring(cLayOut,iX, 1)
			iTamUni += 1
		EndIf
		If "F" $ Substring(cLayOut,iX, 1)
			iFilAux += 1
		EndIf
	Next
	iTamFil = iTamEmp + iTamUni + iFilAux 
Endif

DEFAULT lBat 	:= .F.

If mv_par05 == 2						// Considera Moeda Especifica
	aCtbMoeda := CtbMoeda(mv_par06)
	If Empty(aCtbMoeda[1])                       
		If !__lBlind
      		Help(" ",1,"NOMOEDA")
      	Else
      		ConoutR("NOMOEDA")
      	EndIf
      	lRet := .F.
   	Endif
EndIf

ConoutR( "VALIDACAO DE AMARRAÇÕES E BLOQUEIOS DE MOEDA/CALENDARIO")

If !__lBlind
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄC
	//³VALIDACAO DE AMARRAÇÕES E BLOQUEIOS DE MOEDA/CALENDARIO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄC
	MsgRun(STR0039 , STR0040, {|| lRet := !CtVlDTMoed(mv_par02,mv_par03,mv_par05,mv_par06) })//"Processando..."##"Validação moedas"
	If lRet
		If mv_par08 == 1  // Gera Saldo Inicial
			If Empty(mv_par09) .or.Empty( mv_par10) .or.Empty( mv_par11)   // Limpa periodo
				MsgAlert( STR0048 )  //"Informar o Lote, Sublote e Documento Iniciais"
				lRet := .F.
			EndIf
		EndIf
	EndIf
Else
	lRet := !CtVlDTMoed(mv_par02,mv_par03,mv_par05,mv_par06)
	
	IF !lRet
		ConoutR( STR0089 )	
	Endif
Endif

If lRet
	If mv_par08 == 1  // Gera Saldo Inicial
		If mv_par04 = 1  // Limpa periodo
			dbSelectArea("CT2")
			dbSetOrder(1)
			If dbSeek(xFilial("CT2")+DTOS(mv_par02-1),.F.)
				If !__lBlind
					MsgInfo(STR0029)   //"Ja existem dados na data de saldo inicial, saldo inicial nao sera gerado."
				Else
					ConoutR(STR0029)
				EndIf
				mv_par08 := 2
			EndIf
		EndIf
	EndIf
EndIf

If lRet
	If aQuais[2][1] .and. !aQuais[1][1] // Selecionou CT2 e nao selecionou CT1 verificar se existe CT
		If !lBat .And. !MsgYesNo(STR0030, STR0009) //"Se deseja continuar o processo verifique se todas as entidades dos lancamentos estao nos cadastros das tabelas destino"
			lRet:= .F.
		Else
			If (CT1->(EOF()) .and. CT1->(BOF()))
				aQuais[1][1] := .T.
				If lCusto
					aQuais[3][1] := .T.
				EndIf
				If lItem
					aQuais[4][1] := .T.
				EndIf
				If lClvl
					aQuais[5][1] := .T.
				EndIf
			EndIf

			If mv_par08 == 1  // Gera Saldo Inicial
				dbSelectArea("CT2")
				dbSetOrder(1)
				If dbSeek(xFilial("CT2")+DTOS(mv_par02-1),.F.)
					If !__lBlind
						MsgInfo(STR0029)  //"Ja existem dados na data de saldo inicial, saldo inicial nao sera gerado."
					ELse
						ConoutR(STR0029)
					Endif
					
					mv_par08 := 2
				EndIf
			EndIf
		EndIf
	Endif
EndIf

If lRet
	//////////////////////////////////////////////////////////////////////////
	//  **** PONTO DE ENTRADA, enviando o conteudo do array aEmp e aQuais.  // 
	//  Retorna um valor logico para executar ou nao o processamento. Se    //
	//  ponto de entrada nao existir, executar o processamento normalmente  //
	//  caso contrario, verificar retorno do ponto de entrada               //
	//////////////////////////////////////////////////////////////////////////
	If !lCt220Sel .or. (lCt220Sel .And. ExecBlock("CT220SEL",.f.,.f.,{aEmp,aQuais}))
		aAreaSM0 := SM0->(GetArea())
		For nCont := 1 To Len(aEmp)
			If aEmp[nCont][1]
				SM0->(dbSeek(aEmp[nCont][2])) // Para pegar corretamente o tamanho da filial posicionada
				AADD(aEmpresas,{aEmp[nCont][2], Substr(aEmp[nCont][3],1, iTamFil )})
			EndIf	
		Next nCont
		RestArea(aAreaSM0)
		If FindFunction("CTBSERIALI")
			If !CTBSerialI("CTBPROC","OFF")
				Return
			Endif
		EndIf
		ConoutR( STR0090 )	

	    If lBat
	    	CT220Proc(aEmpresas,aQuais, .T.,nFkInUse,,aSM0)
	    Else            
	    	If __lBlind
				CT220Proc(aEmpresas,aQuais,,nFkInUse,oSelf, aSM0)
	    	Else
				Processa({|lEnd| CT220Proc(aEmpresas,aQuais,,nFkInUse,, aSM0)})
			EndIf	
		Endif
		ConoutR( STR0091 )	

		If FindFunction("CTBSERIALI")
			CTBSerialF("CTBPROC","OFF")
		EndIF
	EndIf

	ProcLogAtu("FIM",STR0055)//STR0055 - "PREPARAÇÃO DO AMBIENTE PARA PROCESSAMENTO DA CONSOLIDAÇÃO"			
	ConoutR( STR0092 + " | " + STR0055 )
EndIf

Return .T.	

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ Ct220Proc³ Autor  ³ Pilar S. Albaladejo     ³ Data 09.04.01³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Inicia o processamento dos arquivos de consolidacao        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ctba220()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ ExpA1 = Array contendo as empresas                         ³±±
±±³           ³ ExpA2 = Array contendo as empresas a serem consolidadas    ³±±
±±³           ³ lBat  = Indica se o processo esta em modo batch            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ct220Proc(aEmpresas,aQuais, lBat, nFkInUse, oSelf, aSM0)

Local cChave
Local nCont
Local lRet 		:= .T.
Local dDataIni		:= mv_par02
Local dDataFim		:= mv_par03
Local lGerLanIni	:= Iif(mv_par08 == 1,.T.,.F.)
Local lMoedaEsp		:= Iif(mv_par05 == 2,.T.,.F.)
Local lClVl			:=	CtbMovSaldo("CTH")
Local lItem			:=	CtbMovSaldo("CTD")
Local lCusto		:= 	CtbMovSaldo("CTT")
Local cLote   		:= mv_par09
Local cSubLote  	:= mv_par10
Local cDoc   		:= mv_par11
Local aCTOxCTE		:= {}
Local aTpSaldos		:= {}
Local nMoeda		:= 0          
Local cMoeda		:= mv_par06
Local cModoSX2 		:= ""
Local cArquivo  	:= ""
Local cFilBack	    := ""	
Local cEmpBack		:= ""
Local lRpo1_1		:= Iif(GetRpoRelease() == "R1.1",.T.,.F.)
Local nX
Local cAuxFil		:= ""
Local cEmpAux		:= ""
Local aPrgt220		:= { mv_par02 , mv_par03 , mv_par07 , mv_par05 , mv_par06 }//Parâmetros para o schedule, chamada dos saldos, CTBA190
Local nIx			:= 0

// array de tabelas a serem utilizadas na consolidação
Local aTables		:= { "CT1", "CT2", "CT3", "CT4", "CT6", "CT7", "CTC", "CTD", "CTF";
						,"CTI", "CTH", "CTT", "CTU", "CTV", "CTX", "CTY", "CTW", "CTZ";
						,"CTK", "CV1", "CV2", "CV3"}
// array de tabelas temporárias
Local aTmpTbls := { "TRB" , "INTEGR" , "MAXRECNO" , "AGLUTINA" , "CT220DEL" } 

#IFDEF TOP
	Local lDelFisico	:=	GetNewPar('MV_CTB220D',.T.) 
	Local aAlias    := {}
	Local cQuery	:= ""
	Local nMax		:= 0
	Local i,y
	Local lRetorno := .F.
	Local cCodigoSup
	Local cCodigo
	Local cAliasAtu
	Local nRecno    := 0
	Local cProc     := ""
	Local cProcName := "CTB220DEL"
	Local cRet      := "0"
	Local aResult   :={}
	Local lCriou    := .F.
	Local cMaxRecno := ""
	Local nMaxRecno := IIF(Alltrim(Upper(TcGetDB())) == "INFORMIX",1024,4096)
	Local cChaveUnica:=""
#ENDIF	

ConoutR( STR0056 )	
ProclogAtu("INICIO",STR0056)//PROCESSAMENTO DOS ARQUIVOS DE CONSOLIDAÇÃO

DEFAULT lBat	:= .F.

If mv_par01 == 1
	
	For nIx = 1 To Len(aTables)
		lErro := !MA280FLock(aTables[nIx])
		
		If lErro
			ConoutR( STR0093 + " - " + STR0056 + " - " + STR0094 + " | " + aTables[nIx] )
			Exit
		Endif
	Next nIx

   If lErro
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      	//³ Fecha todos os arquivos e reabre-os de forma compartilhada   ³
      	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		// Fecho somente as tabelas utilizadas na consolidação
		Ct220Close( aTables , aTmpTbls )		
		ProclogAtu("ERRO",STR0056 + " - " + STR0094 )//PROCESSAMENTO DOS ARQUIVOS DE CONSOLIDAÇÃO
		OpenFile(SubStr(cNumEmp,1,2))
		Return .T.   
	Else
		If mv_par04 == 2					// Apaga os arquivos
		#IFDEF TOP                                         		
			If ( TcSrvType()!="AS/400" )   // .and. lDelFisico
				//aAlias := {"CT2","CTZ","CTK","CV1","CV3","CV2","CTV","CTY","CTX","CTW","CTU","CTI","CT4","CT3","CT6","CT7","CTC","CTF","CTH","CTD","CTT","CT1"}	
				aAlias := {}
				
				For y := 1 to Len(aQuais)
					If aQuais[y][1]
						Do Case
							Case y == 1	//Plano de contas    
								Aadd(aAlias,"CT1")
							Case y == 2	//Lancamentos Contabeis
								Aadd(aAlias,"CT2")
								Aadd(aAlias,"CTZ")
								Aadd(aAlias,"CTK")
								Aadd(aAlias,"CV1")
								Aadd(aAlias,"CV3")
								Aadd(aAlias,"CV2")
								Aadd(aAlias,"CTV")
								Aadd(aAlias,"CTY")
								Aadd(aAlias,"CTX")
								Aadd(aAlias,"CTW")
								Aadd(aAlias,"CTU")
								Aadd(aAlias,"CTI")
								Aadd(aAlias,"CT4")
								Aadd(aAlias,"CT3")
								Aadd(aAlias,"CT6")
								Aadd(aAlias,"CT7")
								Aadd(aAlias,"CTC")
								Aadd(aAlias,"CTF")
							Case y == 3	//Centro de Custos
								Aadd(aAlias,"CTT")
							Case y == 4	//Item Contas
								Aadd(aAlias,"CTD")
							Case y == 5	//Cod Classe de Valor
								Aadd(aAlias,"CTH")
						EndCase
					EndIf
				Next y


				For i := 1 to Len(aAlias)

					cQuery := ""
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Integridade Ativa        ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nFKinUse > 0
						If aAlias[i] $ "CTH/CTD/CTT/CT1"
			 				dbSelectArea(aAlias[i])
							If !lCriou
								cProc := Ctb220DEL(cEmpAnt, cFilAnt, aAlias[i])
								If TCSPExist( cProcName+"_"+cEmpAnt )
									cRet := TcSqlExec("DROP PROCEDURE "+cProcName+"_"+cEmpAnt)
									If cRet <> 0 
										ProclogAtu("ERRO",STR0019+" "+cProcName+"_"+cEmpAnt,aAlias[i]+"...D1.")  //'Erro na exclusao da procedure'

										If !__lBlind
											MsgAlert(STR0019+" "+cProcName+"_"+cEmpAnt,aAlias[i]+"...D1.")  //'Erro na exclusao da procedure'
										Else
											ConoutR(STR0019+" "+cProcName+"_"+cEmpAnt,aAlias[i]+"...D1.")  //'Erro na exclusao da procedure'
										EndIf
										Return .f.
									EndIf
								EndIf
							   cRet := TcSqlExec(cProc)
	 						   If cRet < 0
									ProclogAtu("ERRO",STR0021+" "+cProcName+"_"+cEmpAnt,aAlias[i]+"...D2.")  //'Erro na criacao da procedure'

							   		If !__lBlind
							   			MsgAlert(STR0021+" "+cProcName+"_"+cEmpAnt,aAlias[i]+"...D2.")  //'Erro na criacao da procedure'
							   		Else
										ConoutR(STR0021+" "+cProcName+"_"+cEmpAnt,aAlias[i]+"...D2.")  //'Erro na criacao da procedure'
							   		EndIf
									Return .f.
								EndIf
								lCriou := .T.  // Criou procedure
							EndIf
						   aResult := TCSPExec( xProcedures(cProcName), cFilAnt, aAlias[i], If(lDelFisico, "1", "0"))
							If Empty(aResult)
								ProclogAtu("ERRO",STR0017+" "+cProcName+"_"+cEmpAnt,aAlias[i]+"...D3.")  //'Erro na chamada do processo'

								If !__lBlind
									MsgAlert(STR0017+" "+cProcName+"_"+cEmpAnt,aAlias[i]+"...D3.")  //'Erro na chamada do processo'
							   	Else
									ConoutR(STR0017+" "+cProcName+"_"+cEmpAnt,aAlias[i]+"...D3.")  //'Erro na chamada do processo'
								EndIf
								If TCSPExist(cProcName+"_"+cEmpAnt)
									cRet := TcSqlExec("DROP PROCEDURE "+cProcName+"_"+cEmpAnt)
									If cRet <> 0 
										ProclogAtu("ERRO",STR0019+" "+cProc)  //'Erro na exclusao da procedure'
										If !__lBlind
											MsgAlert(STR0019+" "+cProc)  //'Erro na exclusao da procedure'
							   			Else
											ConoutR(STR0019+" "+cProc)  //'Erro na exclusao da procedure'
										EndIf
										Return .f.
									EndIf
								EndIf
							EndIf
						Else
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Nao usar a funcao LastRec para buscar o mair recno da tabela, pois apos a execucao de update ou delete  ³
							//³o TOP nao atualiza os RECNO's.                                                                          ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
			  				cMaxRecno := " SELECT MAX( R_E_C_N_O_) RECNO FROM "+RetSqlName(aAlias[i])
							cMaxRecno := ChangeQuery(cMaxRecno)
							dbUseArea(.T.,"TOPCONN",TcGenQry(,,cMaxRecno),"MAXRECNO")
							nMax := MAXRECNO->RECNO
							MAXRECNO->(dbCloseArea())
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Executa a string de execucao no banco para os proximos 1024 registro a fim de nao estourar o log do SGBD³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
							For nX := 1 To nMax STEP nMaxRecno
								If lDelFisico
									cQuery := "UPDATE "+RetSqlName(aAlias[i])+ " SET D_E_L_E_T_ = '*' WHERE "+aAlias[i]+"_FILIAL = '"+xFilial(aAlias[i])+"' AND "
									cChave := "R_E_C_N_O_>="+Str(nX,10,0)+" AND R_E_C_N_O_<="+Str(nX+(nMaxRecno-1),10,0)+""
									TcSqlExec(cQuery+cChave) 
									
									cQuery := "DELETE FROM "+RetSqlName(aAlias[i])+ " WHERE D_E_L_E_T_ = '*'  AND " +aAlias[i]+"_FILIAL = '"+xFilial(aAlias[i])+"' AND "
									cChave := "R_E_C_N_O_>="+Str(nX,10,0)+" AND R_E_C_N_O_<="+Str(nX+(nMaxRecno-1),10,0)+""
									TcSqlExec(cQuery+cChave)
								else
									cQuery := "UPDATE "+RetSqlName(aAlias[i])+ " SET D_E_L_E_T_ = '*', R_E_C_D_E_L_ = R_E_C_N_O_ WHERE "+aAlias[i]+"_FILIAL = '"+xFilial(aAlias[i])+"' AND D_E_L_E_T_ = ' ' AND "
									cChave := "R_E_C_N_O_>="+Str(nX,10,0)+" AND R_E_C_N_O_<="+Str(nX+(nMaxRecno-1),10,0)+""								
									TcSqlExec(cQuery+cChave)
								EndIf
							Next nX
						EndIf
					else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Nao usar a funcao LastRec para buscar o mair recno da tabela, pois apos a execucao de update ou delete  ³
						//³o TOP nao atualiza os RECNO's.                                                                          ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
		  				cMaxRecno := " SELECT MAX( R_E_C_N_O_) RECNO FROM "+RetSqlName(aAlias[i])
						cMaxRecno := ChangeQuery(cMaxRecno)
						dbUseArea(.T.,"TOPCONN",TcGenQry(,,cMaxRecno),"MAXRECNO")
						nMax := MAXRECNO->RECNO
						MAXRECNO->(dbCloseArea())
						For nX := 1 To nMax STEP nMaxRecno
							If lDelFisico
		  						cQuery := "DELETE FROM "+RetSqlName(aAlias[i])+ " WHERE "+aAlias[i]+"_FILIAL = '"+xFilial(aAlias[i])+"' AND "
								cChave := "R_E_C_N_O_>="+Str(nX,10,0)+" AND R_E_C_N_O_<="+Str(nX+(nMaxRecno-1),10,0)+""
								TcSqlExec(cQuery+cChave)
							else
								cChaveUnica := tcInternal(13, Alltrim(RetSqlName(aAlias[i])))
								If !Empty(cChaveUnica)
		  							cQuery := "UPDATE "+RetSqlName(aAlias[i])+ " SET D_E_L_E_T_ = '*', R_E_C_D_E_L_ = R_E_C_N_O_ WHERE "+aAlias[i]+"_FILIAL = '"+xFilial(aAlias[i])+"' AND D_E_L_E_T_ = ' ' AND "
								else
		  							cQuery := "UPDATE "+RetSqlName(aAlias[i])+ " SET D_E_L_E_T_ = '*' WHERE "+aAlias[i]+"_FILIAL = '"+xFilial(aAlias[i])+"' AND D_E_L_E_T_ = ' ' AND "
								End
								cChave := "R_E_C_N_O_>="+Str(nX,10,0)+" AND R_E_C_N_O_<="+Str(nX+(nMaxRecno-1),10,0)+""
								TcSqlExec(cQuery+cChave)
							Endif
						Next nX
					Endif
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³A tabela eh fechada para restaurar o buffer da aplicacao³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					dbSelectArea(aAlias[i])
					dbCloseArea()
					ChkFile(aAlias[i],.F.)
				Next
				If lCriou .and. nFkInUse > 0
					If TCSPExist(cProcName+"_"+cEmpAnt)
						cRet := TcSqlExec("DROP PROCEDURE "+cProcName+"_"+cEmpAnt)
						If cRet <> 0 
							ProclogAtu("ERRO",STR0019+" "+cProc)  //'Erro na exclusao da procedure'
							If !__lBlind
								MsgAlert(STR0019+" "+cProc)  //'Erro na exclusao da procedure'
				   			Else
								ConoutR(STR0019+" "+cProc)  //'Erro na exclusao da procedure'
							EndIf
							Return .f.
						EndIf
					EndIf
				EndIf
			Else
		#ENDIF
				dbSelectArea("CT1")
				RetIndex("CT1")
				Zap
				dbSelectArea("CT2")
				RetIndex("CT2")
				Zap 	
				dbSelectArea("CT3")
				RetIndex("CT3")
				Zap
				dbSelectArea("CT4")
				RetIndex("CT4")
				Zap         
				dbSelectArea("CT6")
				RetIndex("CT6")
				Zap
				dbSelectArea("CT7")
				RetIndex("CT7")
				Zap
				dbSelectArea("CTC")
				RetIndex("CTC")
				Zap
				dbSelectArea("CTD")
				RetIndex("CTD")
				Zap
				dbSelectArea("CTF")
				RetIndex("CTF")
				Zap            
				dbSelectArea("CTI")
				RetIndex("CTI")
				Zap
				dbSelectArea("CTH")
				RetIndex("CTH")
				Zap
				dbSelectArea("CTT")
				RetIndex("CTT")
				Zap
				dbSelectArea("CTZ")
				RetIndex("CTZ")
				Zap	 		
	 		#IFDEF TOP
	 			Endif
	 		#ENDIF
			// Fecho somente as tabelas utilizadas na consolidação
			Ct220Close( aTables , aTmpTbls )
			//Seta Empresa Consolidadora (Destino) para que seja feita a inclusão
			cEmpAnt := __cEmpAnt
			cFilant := __cFilAnt
		    OpenFile(SubStr(cNumEmp,1,2))

		Else						// Zera somente o periodo informado
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Zera valores de saldos no periodo a consolidar - SI1/SI7     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Ct220Apaga()
      	EndIf
	EndIf			
Else	/// Caso não apague os lançamentos na empresa consolidadora.
	dbSelectArea("CT2")
	dbSetOrder(1)
	dbSeek(xFilial("CT2")+DTOS(mv_par02),.T.)
	If !Eof() .and. CT2->CT2_DATA <= mv_par03
		If ! lBat
			If !MsgNoYes(STR0022+;//"Existem lançamentos na empresa consolidadora neste período. "
						 STR0023+;//"(Recomendado processamento apagando período a ser consolidado)."
						 STR0024,;//" Deseja realmente continuar ? "
						 STR0025)//"Periodo já consolidado !"

				ProcLogAtu("ERRO",STR0025 )//"Periodo já consolidado !"
				Return
			Else
				lCt2Contin := .T.
			EndIf
		Else
			ProcLogAtu("ERRO",STR0025 )//"Periodo já consolidado !"
			Return
		Endif
	EndIf

Endif

If ! lBat
	If lRpo1_1
		oSelf:SetRegua1(Len(aEmpresas)*Len(aQuais))
	Else
		ProcRegua(Len(aEmpresas)*Len(aQuais))
	EndIf	
Endif

//Cria arquivo de trabalho
Ct220CrTrb()

#IFDEF TOP
	
lRetorno := Ct220conso(cEmpAnt,aEmpresas, aQuais, aSM0)
	
If lRetorno
	lRet := lRetorno

	If !lRet
		ProclogAtu("ERRO" , STR0056 + " - " + STR0095 ) // PROCESSAMENTO DOS ARQUIVOS DE CONSOLIDAÇÃO
	EndIf
Else
#ENDIF
	For nCont := 1 To Len(aEmpresas)
	    	   
		// Abre SX2 das Empresas Selecionadas - Se elemento em bco -> empresa ja foi aberta
		// anteriormente                         
		If !Empty(aEmpresas[nCont][1])
			Ct220Open(aEmpresas[nCont][1])
		ElseIf 	(nCont > 1 .Or. Select("SX2TMP") = 0) .And. (!Empty(aEmpresas[nCont][1]) .Or. Select("SX2TMP") = 0 )	// Abro o SX2 da empresa atual, caso consolide
			If Empty(aEmpresas[nCont][1])							
				Ct220Open(cEmpAnt) 		// filiais da empresa atual e tenha outra empresa
			Else
				Ct220Open(aEmpresas[nCont][1]) 		// filiais da empresa atual e tenha outra empresa
			EndIf			
		EndIf									// antes da empresa selecionada Bops 14036
		cFilX		:= aEmpresas[nCont][2] 	
		cEmpX		:= aEmpresas[nCont][1] 
		
		If cEmpX != cEmpAux .OR. ( cEmpX == cEmpAux .And. cAuxFil != xFilial("CT2",cFilX)) 
			cAuxFil := xFilial("CT2",cFilX)   
			cEmpAux	:= aEmpresas[nCont][1] 
		Else
			Loop
		EndIf		
		
		If lGerLanIni	//Se gera lote de lançamentos de saldo inicial
	
			If nCont == 1
				AADD(aTpSaldos,mv_par07)
				
				If lMoedaEsp //Moeda especifica
					//O primeiro elemento da matriz sempre sera ref. a moeda 01.
					//Caso seja moeda especifica diferente da '01', o primeiro elemento sera 
					//a moeda '01' com conteudo vazio.
					If cMoeda <> '01'
						aAdd(aCTOxCTE,{'01',"",CTOD("  /  /  ")})				
					EndIf
					aAdd(aCTOxCTE,{cMoeda,"",dDataIni})	
				Else	
					For nMoeda := 1 to __nQuantas
						aAdd(aCTOxCTE,{StrZero(nMoeda,2),"",dDataIni})		                                 
					Next			
				EndIf		
			EndIf              
			
			dbSelectArea("TRB")
			dbGoTop()		
			While !Eof()      
				RecLock("TRB",.F.)
				DbDelete()
				MsUnlock()	
				dbSkip()
			EndDo
				
			cFilBack	:= cFilAnt
			cFilAnt		:= cFilX						
			cEmpBack	:= cEmpAnt
			cEmpAnt		:= cEmpX
			
			If lClvl .And. Ct220Alias("CTI",@cModoSX2,@cArquivo)		
				dbSelectArea("CTI")
		   		dbCloseArea()
				ChkFile("CTI", .F., "CTI",,,,, "SX2TMP")
				CTB220GTRB("CTI",aCTOxCTE,aTpSaldos,,lCusto,lItem,lClvl,lMoedaEsp,cMoeda,cModoSX2,lBat,oSelf,cArquivo)
				dbCloseArea()
				ChkFile("CTI", .F.)
				#IFNDEF TOP	
					dbSelectArea("Aglutina")
					dbCloseArea ()
				#ELSE
					If ( TcSrvType()=="AS/400" )
						dbSelectArea("Aglutina")
						dbCloseArea ()							    
					EndIf
				#ENDIF
			EndIf
	
			/// VERIFICO OS SALDOS DO ITEM CONTABIL (CT4) GRAVANDO NO TRB.		
			If lItem .And. Ct220Alias("CT4",@cModoSX2,@cArquivo)		  		
				dbSelectArea("CT4")
				dbCloseArea()			
				ChkFile("CT4", .F., "CT4",,,,, "SX2TMP")
				CTB220GTRB("CT4",aCTOxCTE,aTpSaldos,,lCusto,lItem,lClvl,lMoedaEsp,cMoeda,cModoSX2,lBat,oSelf,cArquivo)
				dbCloseArea()
				ChkFile("CT4", .F.)						
				#IFNDEF TOP		
					dbSelectArea("Aglutina")
					dbCloseArea ()			
				#ELSE
					If ( TcSrvType()=="AS/400" )			
						dbSelectArea("Aglutina")
						dbCloseArea ()							    
					EndIf
				#ENDIF			
			EndIf
			
			/// VERIFICO OS SALDOS DO CENTRO DE CUSTO(CT3) GRAVANDO NO TRB.
			If lCusto .And. Ct220Alias("CT3",@cModoSX2,@cArquivo)				
				dbSelectArea("CT3")
				dbCloseArea()
				ChkFile("CT3", .F., "CT3",,,,, "SX2TMP")
				CTB220GTRB("CT3",aCTOxCTE,aTpSaldos,,lCusto,lItem,lClvl,lMoedaEsp,cMoeda,cModoSX2,lBat,oSelf,cArquivo)
				dbCloseArea()
				ChkFile("CT3", .F.)											
				#IFNDEF TOP		
					dbSelectArea("Aglutina")
					dbCloseArea ()			
				#ELSE
					If ( TcSrvType()=="AS/400" )
						dbSelectArea("Aglutina")
						dbCloseArea ()							    
					EndIf
				#ENDIF			
			EndIf                                                
	
			/// VERIFICO OS SALDOS DA CONTA.(CT7) GRAVANDO NO TRB.		
			If Ct220Alias("CT7",@cModoSX2,@cArquivo)		
				dbSelectArea("CT7")
				dbCloseArea()									
				ChkFile("CT7", .F., "CT7",,,,, "SX2TMP")
				CTB220GTRB("CT7",aCTOxCTE,aTpSaldos,,lCusto,lItem,lClvl,lMoedaEsp,cMoeda,cModoSX2,lBat,oSelf,cArquivo)
				dbCloseArea()
				ChkFile("CT7", .F.)										
				#IFNDEF TOP		
					dbSelectArea("Aglutina")
					dbCloseArea ()			
				#ELSE
					If ( TcSrvType()=="AS/400" )			
						dbSelectArea("Aglutina")
						dbCloseArea ()							    
					EndIf
				#ENDIF			
			EndIf
			cFilAnt		:= cFilBack
			cEmpAnt		:= cEmpBack
			
			//GRAVA OS LANCAMENTOS DE SALDO INICIAL        
			Ct220GrLan(aCTOxCTE,cLote,cSubLote,@cDoc,lMoedaEsp)
		EndIf
			
		
		// Cadastro Plano de Contas
		ProcLogAtu("INICIO",STR0057 )//"VERIFICAÇÃO DOS CADASTROS"
		If aQuais[1][1]     
			cChave	:= "Aglutina->CT1_CONTA"    
			If lRet
				lRet := Ct220Cad("CT1",1,cChave,cFilX)
			EndIf	
		EndIf	
	
		// Cadastro Centro de Custo
		If aQuais[3][1]     
			cChave	:= "Aglutina->CTT_CUSTO"
			If lRet
				lRet := Ct220Cad("CTT",1,cChave,cFilX)
			EndIf		    
		EndIf	
		
		// Cadastro Itens Contabeis
		If aQuais[4][1]                      
			cChave	:= "Aglutina->CTD_ITEM"
			If lRet
				lRet := Ct220Cad("CTD",1,cChave,cFilX)
			EndIf	
		EndIf	
	
		// Cadastro Classe de Valor
		If aQuais[5][1]     
			cChave	:= "Aglutina->CTH_CLVL"
			If lRet
				lRet := Ct220Cad("CTH",1,cChave,cFilX)
			EndIf
		EndIf
	    ProcLogAtu("FIM",STR0057)//Fim "VERIFICAÇÃO DOS CADASTROS"
		// Lancamentos Contabeis
		If aQuais[2][1]                                                          
			ProcLogAtu("INICIO",STR0058 )//"VERIFICAÇÃO DE LANÇAMENTO CONTÁBEIS"
			// Utiliza a mesma rotina dos saldos, pois a chave de busca usa a data
			
			// Numeracao de Documento
			cChave 	:= "DTOS(Aglutina->CTF_DATA)+Aglutina->CTF_LOTE+Aglutina->CTF_SBLOTE+Aglutina->CTF_DOC"
			If lRet
				lRet := Ct220Saldo("CTF",1,cChave,cFilX)
			EndIf	
			//COLOCADO TODA CHAVE DO INDICE 1 DA TABELA CT2
			cChave	:= "DTOS(Aglutina->CT2_DATA)+Aglutina->CT2_LOTE+Aglutina->CT2_SBLOTE+"
			cChave	+="Aglutina->CT2_DOC+Aglutina->CT2_LINHA+Aglutina->CT2_TPSALD+"
			cChave	+="Aglutina->CT2_EMPORI+Aglutina->CT2_FILORI+Aglutina->CT2_MOEDLC"
			 						
			If lRet
				lRet := Ct220Saldo("CT2",1,cChave,cFilX)
			EndIf
			
			cChave	:= "DTOS(Aglutina->CTZ_DATA)+Aglutina->CTZ_LOTE+Aglutina->CTZ_SBLOTE+Aglutina->CTZ_DOC+Aglutina->CTZ_TPSALD+Aglutina->CTZ_EMPORI+Aglutina->CTZ_FILORI+Aglutina->CTZ_MOEDLC+Aglutina->CTZ_LINHA+Aglutin->CTZ_SEQLIN)"
			
			If lRet
				lRet := Ct220Saldo("CTZ",1,cChave,cFilX)
			EndIf

			ProcLogAtu("FIM",STR0058)//"VERIFICAÇÃO DE LANÇAMENTO CONTÁBEIS"
		EndIf	
	   
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Novas Entidades³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If !Empty(aRegCT0)
			For nX:=5 To Len(aRegCT0)		
				If aQuais[nX+1][1]
					If aRegCT0[nX][1] == "CV0"
						cChave	:= "Aglutina->(CV0_PLANO+"+aRegCT0[nX][4]+")"
					Else
						cChave	:= "Aglutina->"+aRegCT0[nX][4]
					EndIf	
					If lRet
						lRet := Ct220Cad(aRegCT0[nX][1],1,cChave,cFilX,aRegCT0[nX][2])
					EndIf
					If !lRet
						nX := Len(aRegCT0)+1
					EndIf				
				EndIf
			Next nX			
		EndIf
		If !lRet
			Exit
		EndIf	
	Next nCont
	           
	//CHAMA O REPROCESSAMENTO PARA ATUALIZAR OS SALDOS.
	/// ATUALIZA OS SALDOS AO FINAL DO PROCESSAMENTO
	ProcLogAtu("INICIO",STR0059)//"REPROCESSAMENTO PARA ATUALIZAR OS SALDOS"

	If !__lBlind
		oProcess := MsNewProcess():New({|lEnd|	CTBA190(.T.,mv_par02-1,mv_par03,cFilAnt,cFilAnt,mv_par07,mv_par05 == 2,mv_par06)		},"","",.F.)
		oProcess:Activate()
	Else
		Pergunte( "CTB190" , .F. )
		BatchProcess("","","CTB190",{||CTBA190(.F.,aPrgt220[1]-1,aPrgt220[2],cFilAnt,cFilAnt,aPrgt220[3],aPrgt220[4] == 2,aPrgt220[5])},{||.F.})
		Pergunte( "CTB220" , .F. )
	EndIf
	ProcLogAtu("FIM",STR0059)

	///	APAGA O ARQUIVO DE TRABALHO
	dbSelectArea("TRB")
	dbCloseArea()
	FErase(cArqIND1+OrdBagExt())
	FErase(cArqIND2+OrdBagExt())
	FErase(cArqTrab+GetDbExtension())
#IFDEF TOP
EndIf
#ENDIF

ProclogAtu("FIM",STR0056)//PROCESSAMENTO DOS ARQUIVOS DE CONSOLIDAÇÃO

If lRet .and. ExistBlock("CT220REL")
	ExecBlock("CT220REL",.F.,.F.)
Endif

If mv_par01 == 1 		// Reabro os arquivos de forma compartilhada
	ConoutR( STR0096 )
	// Fecho somente as tabelas utilizadas na consolidação
	Ct220Close( aTables , aTmpTbls )
	OpenFile(SubStr(cNumEmp,1,2))
Endif

DbSelectArea("CT1")
ProclogAtu("FIM",STR0056)//PROCESSAMENTO DOS ARQUIVOS DE CONSOLIDAÇÃO	

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ Ct220Cad ³ Autor  ³ Pilar S. Albaladejo     ³ Data 09.04.01³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Gera Registros de Cadastro                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ct220Cad(cAlias,nOrder,cChave,cFilx)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ ExpC1 = Alias do arquivo                                   ³±±
±±³           ³ ExpN1 = Ordem                                              ³±±
±±³           ³ ExpC2 = Chave                                              ³±±
±±³           ³ ExpC3 = Conteudo do campo filial                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct220Cad(cAlias,nOrder,cChave,cFilX,cEntidade)

Local nPos
Local nCont
Local lRet	:= .F.
Local cModoSX2 := ""
Local cCond := ""
Local cArquivo  := ""

#IFDEF TOP
	Local Aglutina := ""               
	Local aStru		:= {}	
	Local nI
#ENDIF	

Default cEntidade := ""
#IFDEF TOP
   	If TcSrvType() != "AS/400"                     
		If Ct220Alias(cAlias,@cModoSX2,@cArquivo)
			lRet	:= .T.
			If cModoSX2 == "C"
				cFilX := ""      
				cCond := "ARQ.D_E_L_E_T_ <> '*'"			
			Else
				cCond :="ARQ.D_E_L_E_T_ <> '*' AND ARQ." +cAlias+"_FILIAL = '"+  xFilial(cAlias,cFilX) + "'"
			Endif                 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Novas Entidades³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If cAlias == "CV0"
				cCond += " AND ARQ.CV0_PLANO = '"+cEntidade+"' "			
			EndIf
			                
			cCampoFilial := cAlias+"_FILIAL"
			Aglutina := "Aglutina"
			cQuery := "SELECT * "
			cQuery += "FROM "+ cArquivo +" ARQ "
			cQuery += "WHERE " + cCond
			cQuery := ChangeQuery(cQuery)

			If ( Select ( "Aglutina" ) <> 0 )
				dbSelectArea ( "Aglutina" )
				dbCloseArea ()
			Endif
					
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),Aglutina,.T.,.F.)
			
			aStru := (cAlias)->(dbStruct())
			 
			For ni := 1 to Len(aStru)
				If aStru[ni,2] != 'C'
					TCSetField(Aglutina, aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
				Endif
			Next ni			
			dbSelectArea(Aglutina)				
			dbGotop()
			While !Eof() 
				dbSelectArea(cAlias)
				If !dbSeek(xFilial(cAlias)+&(cChave))
					RecLock(cAlias,.T.)
					For nCont := 1 to Fcount()     
						If Trim(FieldName(nCont)) == cCampoFilial
							&(cCampoFilial) := xFilial(cAlias)
						Else	                                          
							dbSelectArea(Aglutina)
							cCampo := FieldName(nCont)
					
							dbSelectArea(cAlias)
							nPos := FieldPos(cCampo)
					      
					      	If (nPos != 0 )
					 	        FieldPut(nPos,Aglutina->(FieldGet(Aglutina->(FieldPos(cCampo)))))
					   		EndIf
		      
			  			EndIf
					Next nCont	
					MsUnlock()
			   	EndIf
			   	dbSelectArea(Aglutina)
				dbSkip()
			End
			dbSelectArea(Aglutina)
			dbCloseArea ()				
	    Endif   		
	Else
#Endif
	If Ct220Alias(cAlias,@cModoSX2,@cArquivo)				// Abre a area "Aglutina" -> dados origem 
		lRet	:= .T.
	
		dbSelectArea("Aglutina")
		dbSetOrder(nOrder)
		If cModoSX2 == "E"
			dbSeek(cFilX)
			cCond :="(!Eof().And. &(cCampoFilial) == cFilX)" 
		Else 
			cCond := "!Eof()"
		Endif	
		cCampoFilial 	:= cAlias+"_FILIAL"
		While &(cCond)	
			dbSelectArea(cAlias)
			dbSetOrder(nOrder)
			
			If !dbSeek(xFilial(cAlias)+&(cChave))
				RecLock(cAlias,.T.)
				For nCont := 1 to Fcount()     
					If Trim(FieldName(nCont)) == cCampoFilial
						&(cCampoFilial) := xFilial(cAlias)
					Else	                                          
						dbSelectArea("Aglutina")
						cCampo := FieldName(nCont)
					
						If Alltrim(cCampo) == cCampoFilial
							Loop
						EndIf
					
						dbSelectArea(cAlias)
						nPos := FieldPos(cCampo)
			      
						If (nPos != 0 )
							FieldPut(nPos,Aglutina->(FieldGet(Aglutina->(FieldPos(cCampo)))))
						EndIf     				      
					EndIf
				Next nCont	
				MsUnlock()
			EndIf
			dbSelectArea("Aglutina")
			dbSkip()
		EndDo
		dbSelectArea("Aglutina")
		dbCloseArea ()
	EndIf

#IFDEF TOP
	Endif
#ENDIF    

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ct220Saldo³ Autor  ³ Pilar S. Albaladejo     ³ Data 09.04.01³±±                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Gera Registro de arquivo de Saldo                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ct220Saldo(cAlias,nOrder,cChave,cFilx)                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ ExpC1 = Alias do arquivo                                   ³±±
±±³           ³ ExpN1 = Ordem                                              ³±±
±±³           ³ ExpC2 = Chave                                              ³±±
±±³           ³ ExpC3 = Conteudo do campo filial                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct220Saldo(cAlias,nOrder,cChave,cFilX)

Local nPos
Local nCont
Local lRet	:= .F.           
Local cModoSX2 := ""
Local cCond := ""
Local cArquivo := ""
Local lCt220Doc	:= IIf(ExistBlock("CT220DOC" ),.T.,.F.)
Local lCt220Skip:= IIf(ExistBlock("CT220SKIP"),.T.,.F.)
Local lCt220Flag:= IIf(ExistBlock("CT220FLAG"),.T.,.F.)
Local lOrigemOK := .F.

#IFDEF TOP
	Local aStru		:= {}
	Local ni
#ENDIF	

#IFDEF TOP
	If TcSrvType() != "AS/400" .And. Ct220Alias(cAlias,@cModoSX2,@cArquivo)
                                                        
		// Abrindo o CT2 origem com o alias "CT2Origem", para que antes de processar o ponto de entrada CT220Flag,
		// possamos posicioná-lo corretamente
		If lCt220Flag .And. ( Upper(cAlias) == "CT2" )
			If Select("CT2Origem") > 0
				CT2Origem->( DbCloseArea() )
			EndIf
            lOrigemOK := ChkFile(cAlias, .F., "CT2Origem",,,,, "SX2TMP")
			If lOrigemOK
				CT2Origem->( DbSetOrder(1) )
			EndIf
		EndIf

		lRet	:= .T.
		If cModoSX2 == "C"
			cFilX := ""      
			cCond := "ARQ.D_E_L_E_T_ <> '*'" + " AND ARQ." +cAlias+"_DATA >= '" +  DTOS(mv_par02)+ "' AND ARQ." +cAlias+"_DATA <= '" +  DTOS(mv_par03)+"'"						
		Else
			cCond :="ARQ.D_E_L_E_T_ <> '*'AND ARQ." +cAlias+"_FILIAL = '"+ xFilial(cAlias,cFilX) + "' AND ARQ." +cAlias+"_DATA >= '" + DTOS(mv_par02)+"' AND ARQ." +cAlias+ "_DATA <= '" + DTOS(mv_par03)+"'"
		Endif                 
		cCampoFilial 	:= cAlias+"_FILIAL"              
		cCampoData		:= cAlias+"_DATA"
		cCampoMoeda		:= cAlias+"_MOEDA"
		cCampoTPSald	:= cAlias+"_TPSALD"

		Aglutina := "Aglutina"   		
		cQuery := "SELECT *"
		cQuery += "FROM "+ cArquivo +" ARQ "
		cQuery += "WHERE " + cCond
		cQuery := ChangeQuery(cQuery)

		If ( Select ( "Aglutina" ) <> 0 )
			dbSelectArea ( "Aglutina" )
			dbCloseArea ()
		Endif
				
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),Aglutina,.T.,.F.)
		aStru := (cAlias)->(dbStruct())
		 
		For ni := 1 to Len(aStru)
			If aStru[ni,2] != 'C'
				TCSetField(Aglutina, aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
			Endif
		Next ni											
		
		dbSelectArea(Aglutina)				
		
		While !Eof() 
			If mv_par05 == 2					// Considera moeda especifica
				If cAlias != "CTF"
					If cAlias == "CT2"
						If CT2_MOEDLC != mv_par06
							dbSkip()
							Loop
						EndIf 
					ElseIf cAlias == "CTZ"
						If CTZ_MOEDLC != mv_par06
							dbSkip()
							Loop
						EndIf 						
					ElseIf &(cCampoMoeda) != mv_par06
						dbSkip()
						Loop
					EndIf	
				EndIf	
			EndIf	

			If mv_par07 != "*"					// mv_par07 == 1 -> Todos os saldos
				If cAlias != "CTF"
					If	&(cCampoTpSald) != mv_par07
						dbSkip()
						Loop
					EndIf	
				EndIf	
			EndIf				
			
			If lCt220Skip
				lRet := ExecBlock("CT220SKIP",.F.,.F.,{cAlias})
				If !lRet
					dbSkip()
					Loop
				EndIf
			Endif

			dbSelectArea(cAlias)
			dbSetOrder(nOrder)
     
			// O arquivo de lancamento contabil sempre devera ter os lancamentos contabeis
			// separados (por causa do razao)!!		
			If !(cAlias $ "CT2/CTZ") .OR. ( mv_par01 == 2 .And. lCt2Contin)
				If !dbSeek(xFilial(cAlias)+&(cChave))
					RecLock(cAlias,.T.)
				Else
					RecLock(cAlias)
				EndIf		
			Else
				RecLock(cAlias,.T.)				
			EndIf	

			For nCont := 1 to Fcount()     
				If Trim(FieldName(nCont)) == cCampoFilial
					&(cCampoFilial) := xFilial(cAlias)
				Else	                                          
					dbSelectArea("Aglutina")
					cCampo := FieldName(nCont)
					
					If Alltrim(cCampo) == cCampoFilial
						Loop
					EndIf
		
					dbSelectArea(cAlias)
			   	   	nPos 	:= FieldPos(cCampo)
			   	   	If nPos != 0
   						If ValType(&(cCampo)) == "N"					// Campo Numerico
					      	 nValor := FieldGet(nPos)
			    	    	 FieldPut(nPos,;
		    	    	     nValor + Aglutina->(FieldGet(Aglutina->(FieldPos(cCampo)))))
						Else	      
				    	     FieldPut(nPos,Aglutina->(FieldGet(Aglutina->(FieldPos(cCampo)))))
				      	EndIf
					EndIf	  
				EndIf
			Next nCont	
			If lCt220Doc
				lRet := ExecBlock("CT220DOC",.F.,.F.,{cAlias})
			Endif	
			MsUnlock()
			If lCt220Flag .And. ( Upper(cAlias) == "CT2" ) .And. lOrigemOK
				// Posicionando no registro do CT2 de origem para receber gravacao a partir do Ponto de Entrada
		   		dbSelectArea("CT2Origem")
				If DbSeek( Aglutina->(CT2_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_LINHA+;
   				                      CT2_TPSALD+CT2_EMPORI+CT2_FILORI+CT2_MOEDLC) )
					lRet := ExecBlock("CT220FLAG",.F.,.F.,{"CT2Origem"})
				EndIf
			EndIf
		   	dbSelectArea(Aglutina)		   	
			dbSkip()
		End
		dbSelectArea(Aglutina)
		dbCloseArea ()				
	Else
#ENDIF

	If Ct220Alias(cAlias,@cModoSX2,@cArquivo)				// Abre a area "Aglutina" -> dados origem
		lRet := .T.
		dbSelectArea("Aglutina")
		dbSetOrder(nOrder)
		If cModoSX2 == "E"
			dbSeek(xFilial(cAlias,cFilX)+Dtos(mv_par02),.t.)
			cCond :="!Eof()	.And. &(cCampoFilial) == cFilX .And.DTOS(&(cCampoData)) <= DTOS(mv_par03)" 
		Else                                  
			dbSeek("  "+Dtos(mv_par02),.t.)
			cCond := "!Eof().And. DTOS(&(cCampoData)) <= DTOS(mv_par03)"
		Endif	

		cCampoFilial 	:= cAlias+"_FILIAL"              
		cCampoData		:= cAlias+"_DATA"
		cCampoMoeda		:= cAlias+"_MOEDA"
		cCampoTPSald	:= cAlias+"_TPSALD"

   		While &(cCond)		
			If mv_par05 == 2					// Considera moeda especifica
				If cAlias != "CTF"
					If cAlias =="CT2"
						If CT2_MOEDLC != mv_par06
							dbSkip()
							Loop
						EndIf
					ElseIf cAlias == "CTZ"
						If CTZ_MOEDLC != mv_par06
							dbSkip()
							Loop
						EndIf					
					ElseIf &(cCampoMoeda) != mv_par06
						dbSkip()
						Loop
					EndIf	
				EndIf	
			EndIf	
		
			If mv_par07 != "*"					// mv_par07 == 1 -> Todos os saldos
				If cAlias != "CTF"
					If	&(cCampoTpSald) != mv_par07
						dbSkip()
						Loop
					EndIf	
				EndIf	
			EndIf				
			
			If lCt220Skip
				lRet := ExecBlock("CT220SKIP",.F.,.F.,{cAlias})
				If !lRet
					dbSkip()
					Loop
				EndIf
			Endif

			dbSelectArea(cAlias)
			dbSetOrder(nOrder)
		     
			// O arquivo de lancamento contabil sempre devera ter os lancamentos contabeis
			// separados (por causa do razao)!!		
			If !(cAlias $ "CT2/CTZ")
				If !dbSeek(xFilial(cAlias)+&(cChave))
					RecLock(cAlias,.T.)
				Else
					RecLock(cAlias)
				EndIf		
			Else
				RecLock(cAlias,.T.)				
			EndIf	
		
			For nCont := 1 to Fcount()     
				If Trim(FieldName(nCont)) == cCampoFilial
					&(cCampoFilial) := xFilial(cAlias)
				Else	                                          
					dbSelectArea("Aglutina")
					cCampo := FieldName(nCont)
					
					If Alltrim(cCampo) == cCampoFilial
						Loop
					EndIf
				
					dbSelectArea(cAlias)
			   	   nPos 	:= FieldPos(cCampo)
			   	   If nPos != 0
     					If ValType(&(cCampo)) == "N"					// Campo Numerico
						      nValor := FieldGet(nPos)
					         FieldPut(nPos,;
				    	     nValor + Aglutina->(FieldGet(Aglutina->(FieldPos(cCampo)))))
						Else	      
							If cCampo == "CT2_ROTINA"
							    &(cCampo)	:= 'CTBA220'
							Else
					    	    FieldPut(nPos,Aglutina->(FieldGet(Aglutina->(FieldPos(cCampo)))))
					  		EndIf
				      	EndIf
					EndIf	  
				EndIf
			Next nCont	
			If lCt220Doc
				lRet := ExecBlock("CT220DOC",.F.,.F.,{cAlias})
			Endif
			MsUnlock()
			dbSelectArea("Aglutina")
			If lCt220Flag .And. ( Upper(cAlias) == "CT2" )
				lRet := ExecBlock("CT220FLAG",.F.,.F.,{"Aglutina"})
			EndIf
			dbSkip()
		EndDo
		dbSelectArea("Aglutina")
		dbCloseArea ()
    Endif
    
#IFDEF TOP
	EndIf	
#ENDIF

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ct220Ok   ³ Autor  ³ Pilar S. Albaladejo     ³ Data 09.04.01³±±                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Confirma processamento                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ct220Ok(aQuais,aEmp)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ ExpA1 = Array   contendo as empresas                       ³±±
±±³           ³ ExpA2 = Array contendo as empresas a serem consolidadas    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ct220OK(aQuais,aEmp,aSM0,nEmpAtu)

Local cMensagem 
Local lQuais	:= .F.
Local lEmpresa	:= .F.
Local nCont

If mv_par01 == 1
	cMensagem := STR0012+chr(13)		// Os dados da empresa abaixo serao apagados
	cMensagem += STR0041 +aSM0[nEmpAtu][SM0_GRPEMP]+"-"+aSM0[nEmpAtu][SM0_NOME]+chr(13)//"Empresa : "
	cMensagem += STR0042 +aSM0[nEmpAtu][SM0_CODFIL]+"-"+aSM0[nEmpAtu][SM0_NOMRED]+chr(13)//"Filial  : "
	cMensagem += STR0013				//"Confirma Consolidacao nesta empresa?"
Else
	cMensagem := STR0013+chr(13)  //"Confirma Consolidacao nesta empresa?"
	cMensagem += STR0041 +aSM0[nEmpAtu][SM0_GRPEMP]+"-"+aSM0[nEmpAtu][SM0_NOME]+chr(13)//"Empresa : "
	cMensagem += STR0042 +aSM0[nEmpAtu][SM0_CODFIL]+"-"+aSM0[nEmpAtu][SM0_NOMRED]+chr(13)//"Filial  : "
EndIf
	
For nCont := 1 to Len(aQuais)
	IF aQuais[nCont][1]
		lQuais := .t.
		Exit
	Endif
Next
For nCont := 1 to Len(aEmp)
	IF aEmp[nCont][1]
		lEmpresa := .t.
		Exit
	Endif
Next
If !lQuais
	If !__lBlind
		HELP (" ",1,"C210S/ARQ")				// Nao selecionou nenhum arquivo
	Else
		ConoutR("C210S/ARQ")
	EndIf
	Return .F.
Endif
If !lEmpresa									// Nao selecionou nenhuma empresa
	If !__lBlind
		HELP (" ",1,"C210S/EMP")
	Else
		ConoutR("C210S/EMP")
	EndIf
	Return .F.
Endif

Return MsgYesNo(cMensagem,STR0009)  //"Aten‡„o"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ct220troca³ Autor  ³ Pilar S. Albaladejo     ³ Data 09.04.01³±±                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Troca marcador entre x e branco                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ct220Troca(nIt,aArray)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ aArray                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ ExpN1 = Numero da posicao                                  ³±±
±±³           ³ ExpA1 = Array contendo as empresas a serem consolidadas    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ct220Troca(nIt,aArray,lEmp,lShowMsg)

Local nCont	:= 1
Local cEmpAtu	:= ""
Local cFilAtu	:= ""
Local cModo		:= ""   
Local cMensagem	:= ""

Default lShowMsg := .T.

If lEmp
	cEmpAtu	:= aArray[nIt][2]
	cFilAtu	:= Subs(aArray[nIt][3],1, IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) )
	cModo	:= aArray[nIt][4]
	If len(cFilAtu )<>IIf( lFWCodFil, FWGETTAMFILIAL, 2 )
		If !__lBlind .And. lShowMsg
			MsgAlert(STR0031) //"Nao e permitido selecionar uma filial com tamanho da filial diferente do tamanho da filial da consolidadora"
		Else
			ConoutR(STR0031)
		EndIf
		aArray[nIt,1] := .F.
		Return(aArray)
	EndIf

	If cModo == "C"	//Se o CT2 for compartilhado, verificar se esta marcando mais de uma filial 
		cMensagem	:= STR0027 + chr(10) //"Nao é permitido marcar duas filiais da mesma empresa com lançamentos "
		cMensagem	+= STR0028			 //"contábeis compartilhados."
		For nCont	:= 1 to Len(aArray)
			If nCont <> nIt //Nao verificar o que esta sendo marcado/desmarcado
				If aArray[nCont][1] .And. cEmpAtu == aArray[nCont][2] .And. cFilAtu <> Subs(aArray[nCont][3],1, IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) )
			
					If !__lBlind .And. lShowMsg
						MsgAlert(cMensagem)
					Else
						ConoutR(cMensagem)
					EndIf
					
					Return(aArray)
				EndIf
			EndIf
		Next	
	EndIf
EndIf
aArray[nIt,1] := !aArray[nIt,1]
Return aArray

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ct220Ajust³ Autor  ³ Pilar S. Albaladejo     ³ Data 09.04.01³±±                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Ajusta Descricao das Empresas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ct220Ajust(aEmp)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ aNovoEmp                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ ExpA1 = Array contendo as empresas a serem consolidadas    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct220Ajust(aEmp)

Local aNovoEmp := {}     
Local nTam
Local nCont
Local nMaior := 0

For nCont := 1 to Len(aEmp)
	aEmp[nCont,3] := Alltrim(aEmp[nCont,3])+"  "
	nTam := GetTextWidth(0,aEmp[nCont,3])
	If nTam > nMaior
		nMaior := nTam
	Endif
Next
For nCont := 1 to Len(aEmp)
	If Len( aEmp[nCont] ) > 4
		AADD( aNovoEmp,{aEmp[nCont,1],aEmp[nCont,2]," ",aEmp[nCont,5]} )
	Else
		AADD( aNovoEmp,{aEmp[nCont,1],aEmp[nCont,2]," "} )
	EndIf
	While .t.
		nTam := GetTExtWidth(0,aEmp[nCont,3])
		IF nTam < nMaior
			aEmp[nCont,3]+=" "
		Else
			exit
		Endif
	End
	aNovoEmp[nCont,3] := aEmp[nCont,3]+aEmp[nCont,4]
Next
Return aNovoEmp

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ct220Open ³ Autor  ³ Pilar S. Albaladejo     ³ Data 09.04.01³±±                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Abre arquivo do SX2                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ct220pen(cEmpresa)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ ExpC1 = Codigo da Empresa                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct220Open(cEmpresa)

Local cArquivo
Local cIndice

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Seleciona o arquivo SX2 da empresa ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArquivo := "SX2" + cEmpresa + "0"
cIndice  := "SX2" + cEmpresa + "01"
If(! File(Trim(cArquivo)+ GetDBExtension()))
	Final(cArquivo + STR0014)  //" n†o encontrado"
End

If Select("SX2TMP") <> 0
	dbSelectArea("SX2TMP")
	dbCloseArea()
EndIf	

cArqIx2 := cIndice

OpenSxs(,,,,cEmpresa,"SX2TMP","SX2",,.F.)
//dbUseArea(.T.,, cArquivo,"SX2TMP" , .T., .T.)  

If Select("SX2TMP") <= 0
	Final(cArquivo + STR0014)  //" n†o encontrado"
EndIf

dbSetOrder(1)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ct220Alias³ Autor  ³ Pilar S. Albaladejo     ³ Data 09.04.01³±±                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Abre arquivo origem                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ct220Alias(cAlias,cModoSX2,cArquivo)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ ExpC1 = Alias                                              ³±±
±±³           ³ ExpC2 = Modo do SX2                                        ³±±
±±³           ³ ExpC3 = Nome do arquivo                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct220Alias(cAlias,cModoSX2,cArquivo)

Local lRet := .T.

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Seleciona o arquivo a ser processado ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX2TMP")                     
dbSetOrder(1)
dbSeek(cAlias)         

If Alltrim(X2_MODO) == "C" .And. Alltrim(X2_MODOUN) == "C" .And. Alltrim(X2_MODOEMP) == "C"
	cModoSX2 := "C"         
Else
	cModoSX2 := "E"
EndIf
 
#IFDEF TOP
	If ( TcSrvType()!="AS/400" )
		cArquivo := RetArq(__cRdd,Trim(SX2TMP->X2_ARQUIVO),.T.)
		If !TCCanOpen(cArquivo)
			lRet := .F.
			Help(" ",1,"CT220ERR")					// Erro na abertura do arquivo
		EndIf
	Else
#ENDIF
	cArquivo := RetArq(__cRdd,AllTrim(SX2TMP->X2_PATH)+Trim(SX2TMP->X2_ARQUIVO),.T.)
	If !MsFile(cArquivo)
		dbCloseArea()
		lRet := .F.
		If !__lBlind
			Help(" ",1,"CT220ERR")					// Erro na abertura do arquivo
		Else
			ConoutR("CT220ERR")
		EndIf
	End
	If lRet 
		ChkFile(cAlias, .F., "AGLUTINA",,,,, "SX2TMP")
	EndIf
#IFDEF TOP
	EndIf
#ENDIF

Return lRet	

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ct220Apaga³ Autor  ³ Pilar S. Albaladejo     ³ Data 09.04.01³±±                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Apaga periodo desejado                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ct220Apaga()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function Ct220Apaga()

Local dDataIni	:= mv_par02
Local dDataFim	:= mv_par03
Local lCtb220Cdx:= Iif(ExistBlock("CTB220CDX"),.T.,.F.)

#IFDEF TOP
	Local aAlias	:= {}  
	Local cChave	:= ""		
	Local cQuery	:= "" 	
	Local Ct220Del	:= ""	
	Local nCountReg	:= 0	
	Local nMax		:= 0	
	Local i
	Local lCtb220Top:= IIf(ExistBlock("CTB220TOP"),.T.,.F.)	
#ENDIF	

#IFDEF TOP                                         		
	If ( TcSrvType()!="AS/400" )
		aAlias := {"CT2","CT3","CT4","CT6","CT7","CTC","CTF","CTI","CTZ"}
		For i := 1 to Len(aAlias)					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica qual eh o maior e o menor Recno que satisfaca a selecao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Ct220Del	:= "Ct220Del"
			
			cQuery := "SELECT R_E_C_N_O_ RECNO "
			cQuery += "FROM "+RetSqlName(aAlias[i])
			cQuery += " WHERE " +aAlias[i]+"_FILIAL = '" + xFilial(aAlias[i])+"' AND "
			cQuery += aAlias[i]+"_DATA >= '" + DTOS(dDataIni)+ "' AND "					
			cQuery += aAlias[i]+"_DATA <= '" + DTOS(dDataFim)+ "' AND "		
			cQuery += " D_E_L_E_T_<>'*'"                                       
			CQuery += " ORDER BY RECNO"
			
			cQuery := ChangeQuery(cQuery)
			
			If ( Select ( "Ct220Del" ) <> 0 )
				dbSelectArea ( "Ct220Del" )
				dbCloseArea ()
			Endif			
			
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),Ct220Del)

			dbSelectArea(aAlias[i])
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Monta a string de execucao no banco³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cQuery := "DELETE FROM "+RetSqlName(aAlias[i])
			cQuery += " WHERE " + aAlias[i]+"_FILIAL = '" + xFilial(aAlias[i])+"' AND "
			cQuery += aAlias[i]+"_DATA >= '" + DTOS(dDataIni)+ "' AND "					
			cQuery += aAlias[i]+"_DATA <= '" + DTOS(dDataFim)+ "' AND "		
			
			While Ct220Del->(!Eof())
		
				nMin := (Ct220Del)->RECNO
			
				nCountReg := 0
					
				While Ct220Del->(!Eof()) .and. nCountReg <= 4096
					
					nMax := (CT220DEL)->RECNO
					nCountReg++
					Ct220Del->(DbSkip())

				End
				
				cChave := "R_E_C_N_O_>="+Str(nMin,10,0)+" AND R_E_C_N_O_<="+Str(nMax,10,0)+""
				
				If lCtb220Top				                                    
					cCondEsp	:= ExecBlock("CTB220TOP",.f.,.f.,{aAlias[i]})
					
					TcSqlExec(cQuery+cChave+cCondEsp)			
				Else				
					TcSqlExec(cQuery+cChave)
				EndIf
			
			End
			
			If ( Select ( "Ct220Del" ) <> 0 )
				dbSelectArea ( "Ct220Del" )
				dbCloseArea ()
			Endif			

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³A tabela eh fechada para restaurar o buffer da aplicacao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea(aAlias[i])
			dbCloseArea()
			ChkFile(aAlias[i],.F.)					
		Next
	Else	
	
#ENDIF
	// Lancamentos Contabeis
	dbSelectArea("CT2")
	dbSetOrder(1)
	dbSeek(xFilial()+DTOS(dDataIni),.T.)
	While !Eof() .And. xFilial() == CT2->CT2_FILIAL .And.;
			DTOS(CT2->CT2_DATA) <= DTOS(dDataFim)
			
		If lCtb220Cdx
			lRet := ExecBlock("CTB220CDX",.f.,.f.,{"CT2"})
			If !lRet
				dbSelectArea("CT2")
				dbSkip()
				Loop
			EndiF		
		EndIf
			
		RecLock("CT2",.F.,.T.)
		dbDelete()
		MsUnlock()
		dbSkip()
	EndDo

	// Plano de Contas
	dbSelectArea("CT7")
	dbSetOrder(4)
	dbSeek(xFilial()+DTOS(dDataIni),.T.)
	While !Eof() .And. xFilial() == CT7->CT7_FILIAL .And.;
			DTOS(CT7->CT7_DATA) <= DTOS(dDataFim)
			
		If lCtb220Cdx
			lRet := ExecBlock("CTB220CDX",.f.,.f.,{"CT7"})
			If !lRet
				dbSelectArea("CT7")
				dbSkip()
				Loop
			EndiF		
		EndIf
			
		RecLock("CT7",.F.,.T.)
		dbDelete()
		MsUnlock()	
		dbSkip()
	EndDo

	// Centro de Custo
	dbSelectArea("CT3")
	dbSetOrder(3)
	dbSeek(xFilial()+DTOS(dDataIni),.T.)
	While !Eof() .And. xFilial() == CT3->CT3_FILIAL .And.;
			DTOS(CT3->CT3_DATA) <= DTOS(dDataFim)
			
		If lCtb220Cdx
			lRet := ExecBlock("CTB220CDX",.f.,.f.,{"CT3"})
			If !lRet
				dbSelectArea("CT3")
				dbSkip()
				Loop
			EndiF		
		EndIf
			
		RecLock("CT3",.F.,.T.)
		dbDelete()
		MsUnlock()
		dbSkip()
	EndDo

	// Itens Contabeis
	dbSelectArea("CT4")
	dbSetOrder(3)
	dbSeek(xFilial()+DTOS(dDataIni),.T.)
	While !Eof() .And. xFilial() == CT4->CT4_FILIAL .And.;
			DTOS(CT4->CT4_DATA) <= DTOS(dDataFim)
			
		If lCtb220Cdx
			lRet := ExecBlock("CTB220CDX",.f.,.f.,{"CT4"})
			If !lRet
				dbSelectArea("CT4")
				dbSkip()
				Loop
			EndiF		
		EndIf
			
		RecLock("CT4",.F.,.T.)
		dbDelete()
		MsUnlock()
		dbSkip()
	EndDo

	// Classe de Valor
	dbSelectArea("CTI")
	dbSetOrder(3)
	dbSeek(xFilial()+DTOS(dDataIni),.T.)
	While !Eof() .And. xFilial() == CTI->CTI_FILIAL .And.;
			DTOS(CTI->CTI_DATA) <= DTOS(dDataFim)
			
		If lCtb220Cdx
			lRet := ExecBlock("CTB220CDX",.f.,.f.,{"CTI"})
			If !lRet
				dbSelectArea("CTI")
				dbSkip()
				Loop
			EndiF		
		EndIf
			
		RecLock("CTI",.F.,.T.)
		dbDelete()
		MsUnlock()
		dbSkip()
	EndDo

	// Totais de Lote
	dbSelectArea("CT6")
	dbSetOrder(1)
	dbSeek(xFilial()+DTOS(dDataIni),.T.)
	While !Eof() .And. xFilial() == CT6->CT6_FILIAL .And.;
			DTOS(CT6->CT6_DATA) <= DTOS(dDataFim)
			
		If lCtb220Cdx
			lRet := ExecBlock("CTB220CDX",.f.,.f.,{"CT6"})
			If !lRet
				dbSelectArea("CT6")
				dbSkip()
				Loop
			EndiF		
		EndIf
			
		RecLock("CT6",.F.,.T.)
		dbDelete()
		MsUnlock()
		dbSkip()
	EndDo

	// Totais de Documento
	dbSelectArea("CTC")
	dbSetOrder(1)
	dbSeek(xFilial()+DTOS(dDataIni),.T.)
	While !Eof() .And. xFilial() == CTC->CTC_FILIAL .And.;
			DTOS(CTC->CTC_DATA) <= DTOS(dDataFim)
			
		If lCtb220Cdx
			lRet := ExecBlock("CTB220CDX",.f.,.f.,{"CTC"})
			If !lRet
				dbSelectArea("CTC")
				dbSkip()
				Loop
			EndiF		
		EndIf
			
		RecLock("CTC",.F.,.T.)
		dbDelete()
		MsUnlock()
		dbSkip()
	EndDo
	

	// Numeracao de Lote / Documento
	dbSelectArea("CTF")
	dbSetOrder(1)
	dbSeek(xFilial()+DTOS(dDataIni),.T.)
	While !Eof() .And. xFilial() == CTF->CTF_FILIAL .And.;
			DTOS(CTF->CTF_DATA) <= DTOS(dDataFim)
			
		If lCtb220Cdx
			lRet := ExecBlock("CTB220CDX",.f.,.f.,{"CTF"})
			If !lRet
				dbSelectArea("CTF")
				dbSkip()
				Loop
			EndiF		
		EndIf
			
		RecLock("CTF",.F.,.T.)
		dbDelete()
		MsUnlock()
		dbSkip()
	EndDo
	
	// Lancamentos de apuração com conta ponte
	dbSelectArea("CTZ")
	dbSetOrder(1)
	dbSeek(xFilial()+DTOS(dDataIni),.T.)
	While !Eof() .And. xFilial() == CTZ->CTZ_FILIAL .And.;
			DTOS(CTZ->CTZ_DATA) <= DTOS(dDataFim)
			
		If lCtb220Cdx
			lRet := ExecBlock("CTB220CDX",.f.,.f.,{"CTZ"})
			If !lRet
				dbSelectArea("CTZ")
				dbSkip()
				Loop
			EndiF		
		EndIf
			
		RecLock("CTZ",.F.,.T.)
		dbDelete()
		MsUnlock()
		dbSkip()
	EndDo
	
#IFDEF TOP
	Endif
#ENDIF

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ct220Conso³ Autor  ³ Alice Y. Yamamoto       ³ Data 14.10.03³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Copia as tabelas para empresa destino                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ct220Conso(cEmpAtu,aEmpresas,aQuais)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ ExpC1 = cEmpAtu                                            ³±±
±±³           ³ ExpC2 = aEmpresas                                          ³±±
±±³           ³ ExpC3 = aQuais                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct220Conso(cEmpAtu,aEmpresas,aQuais, aSM0)
Local lRet   	:= .F.
Local lClVl  	:= CtbMovSaldo("CTH")
Local lItem  	:= CtbMovSaldo("CTD")
Local lCusto 	:= CtbMovSaldo("CTT")
Local cLote  	:= Trim(mv_par09)
Local cDoc   	:= Trim(mv_par11)
Local cOldAlias := Alias()
Local cQuery   	:= ""
Local nFKinUse	:= 0
Local lDelFisico:= GetNewPar('MV_CTB220D',.T.) 
Local cCTB020   := IIF(FindFunction("GetSPName"), GetSPName("CTB020","03"), "CTB020")
Local aTpSaldo  := {}
Local iX        := 0

ProcLogAtu("INICIO",STR0060)//"COPIA DAS TABELAS PARA A EMPRESA DESTINO"

If TcGetDB() != "AS400"  .and. TcGetDb() != "DB2/400" .and. TcGetDb() != "INFORMIX" .and. ExistProc( cCTB020, VerIDProc() )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a integridade referencial está ativa                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT count(*) TOTAL FROM TOP_PARAM WHERE PARAM_NAME = 'FKINUSE" + SM0->M0_CODIGO + "'"
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'INTEGR', .F., .T.)
	nFKInUse := INTEGR->TOTAL
	INTEGR->( dbCloseArea() )
	dbSelectArea(cOldAlias)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gerar cTpSldAux - usado no Reprocessamento                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par07 = "*"  // tipo de saldo
		aTpSaldo := ct220TpSaldo()
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ CT1 - Plano de Contas                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aQuais[1][1]
		lRet := ct220ExecP(cEmpAtu,aEmpresas,aQuais,"CT1", aSM0)
		If !lRet
			Return(.f.)
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ CTT - Centro de Custo                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aQuais[3][1]
		lRet := ct220ExecP(cEmpAtu,aEmpresas,aQuais,"CTT", aSM0)
		If !lRet
			Return(.f.)
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ CTD - Item Contabil                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aQuais[4][1]
		lRet := ct220ExecP(cEmpAtu,aEmpresas,aQuais,"CTD", aSM0)
		If !lRet
			Return(.f.)
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ CTH - Classe de Valor                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aQuais[5][1]
		lRet := ct220ExecP(cEmpAtu,aEmpresas,aQuais,"CTH", aSM0)
		If !lRet
			Return(.f.)
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ CT2 - Lanctos Contabeis                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aQuais[2][1]
		lRet := ct220ExecP(cEmpAtu,aEmpresas,aQuais,"CT2", aSM0)
		If !lRet
			Return(.f.)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ CTZ - Tabela de Apuracao de Resultados com conta Ponte       ³
		//³ Qdo solicitado a consolidacao do CT2 consolidar tambem a ta- ³
		//³     bela CTZ ( tabela com os valores das apuracoes de L e P  ³
		//³     com com Ponte)                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		lRet := ct220ExecP(cEmpAtu,aEmpresas,aQuais,"CTZ", aSM0)
		If !lRet
			Return(.f.)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ mv_par08 = '1' -> Gera Saldos iniciais                       ³
		//³ Gera os saldos iniciais para todas a entidades que estiverem ³
		//³ em uso .                                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par08 == 1
			If lClvl
				lRet := Ctb220SalIni(aEmpresas, "CTI", @cLote, @cDoc)
			Endif
			If lItem
				lRet := Ctb220SalIni(aEmpresas, "CT4", @cLote, @cDoc)
			Endif
			If lCusto
				lRet := Ctb220SalIni(aEmpresas, "CT3", @cLote, @cDoc)
			Endif
			lRet := Ctb220SalIni(aEmpresas , "CT7", @cLote, @cDoc)
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Reprocessameto contabil Tipo de Saldo diferente de '0'/'9' e ³
	//³ somente se os lanctos forem importados                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aQuais[2][1] .and. lRet
		cTpSald := Trim(mv_par07)		
		lRet := .T.
		lCusto  := aQuais[3][1]
		lItem   := aQuais[4][1]
		lCLVL   := aQuais[5][1]
		lReproc := '1'
		If mv_par05 = 2    //moeda especifica
			lMoedaEsp := '1'
			cMoeda := Trim(mv_par06)
		Else
			lMoedaEsp := '0'
			cMoeda := '00'
		EndIf
		If mv_par07 = '*' .and. Len(aTpSaldo) > 0
			For ix := 1 to Len(aTpSaldo)
				cTpSald := aTpSaldo[iX]
				aResult := TCSPEXEC( xProcedures(cCTB020),;
							Iif(lCusto,'1','0'),;
							Iif(lItem,'1','0'), Iif(lClVl,'1','0'),;
							cFilAnt,              cFilAnt,;
							If(mv_par08==1,Dtos(mv_par02-1),Dtos(mv_par02)),Dtos(mv_par03),;
							lMoedaEsp,           cMoeda,;
							cTpSald,             StrZero(Getmv("MV_SOMA"),1),;
							lReproc,             If(nFKInUse > 0, '1' , '0' ),;
							If(lDelFisico, '1', '0' ))
				if Empty(aResult)
		      		If !__lBlind
		      			MsgAlert(STR0017)  //'Erro na chamada do processo'
		      		Else
		      			ConoutR(STR0017)  //'Erro na chamada do processo'
		      		EndIf
			      	lRet := .F.
			  	endif
			 Next
		Else
			aResult := TCSPEXEC( xProcedures(cCTB020),;
						Iif(lCusto,'1','0'),;
						Iif(lItem,'1','0'), Iif(lClVl,'1','0'),;
						cFilAnt,              cFilAnt,;
						If(mv_par08==1,Dtos(mv_par02-1),Dtos(mv_par02)),Dtos(mv_par03),;
						lMoedaEsp,           cMoeda,;
						cTpSald,             StrZero(Getmv("MV_SOMA"),1),;
						lReproc,             If(nFKInUse > 0, '1' , '0' ),;
						If(lDelFisico, '1', '0' ))
			if Empty(aResult)
	      		If !__lBlind
	      			MsgAlert(STR0017)  //'Erro na chamada do processo'
	      		Else
	      			ConoutR(STR0017)  //'Erro na chamada do processo'
	      		EndIf
		      	lRet := .F.
		  	endif		
	  	EndIf
	EndIf

	DbSelectArea("CT1")
EndIf

ProcLogAtu("FIM",STR0060)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ct220ExecP³ Autor  ³ Alice Y. Yamamoto       ³ Data 14.10.03³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Copia as tabelas para empresa destino                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ct220ExecP(cEmpAtu,aEmpresas,aQuais,cTabela)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ ExpC1 = cEmpAtu                                            ³±±
±±³           ³ ExpC2 = aEmpresas                                          ³±±
±±³           ³ ExpC3 = aQuais                                             ³±±
±±³           ³ ExpC4 = cTabela                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct220ExecP(cEmpAtu,aEmpresas,aQuais, cTabela, aSM0)
Local cQuery     :=""
Local cQueryExec :=""
Local cSelect    :=""
Local cWhere     :=""
Local cArray     :=""
Local aCampos    := {}
Local aResult    := {}
Local cDeclare   :=""
Local cFetch     :=""
Local cCorpo     :=""
Local cProc      := ""
Local cCamposVar := ""
Local ix, ixx, nCont, nCont1, iNum
Local cTipo, cCampos := ""
Local lRet := .T.
Local cEmp  := "  "
Local aEmpAux := {}
Local cRet := 1
Local aArq := {}
Local nPos, nPos1
//Local cEmpAnt
Local aEmpFilAux := {}
Local cTabDest, cCTFDest    // tabela consolidante
Local cCt220Skip := ""
Local lCt220Skip := IIf(ExistBlock("CT220SKIP"),.T.,.F.)
Local cCTB020    := IIF(FindFunction("GetSPName"), GetSPName("CTB020","03"), "CTB020")
Local cCT220DOC :=  xProcedure( IIF(Alltrim(cCTB020) = "CTB020_03", "CT220DOC_03", "CT220DOC"))
Local cXFILIAL  :=  xProcedure( IIF(Alltrim(cCTB020) = "CTB020_03", "XFILIAL_03", "XFILIAL" ))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CT220SKIP - Permite filtrar entidades a consolidar.          ³
//³ Qdo executa via procedure o usuario pode filtrar as Contas,  ³
//³ os CCustos, os Itens e/ou Clvls no momento da leitura do CT2 ³
//³ via pto de entrada.                                          ³
//³ O pto de entrada deve retornar uma expressao do tipo:        ³
//³ 'AND CT2_DEBITO != 'CCCC' AND CT2_CREDIT !=  'CCCCC'         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Buscar a Tabela da empresa consolidante                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX2")
DbSetOrder(1)
If DbSeek(cTabela)
	cTabDest := Trim(X2_ARQUIVO)
EndIf
If cTabela = "CT2"
	If DbSeek("CTF")
		cCTFDest := Trim(X2_ARQUIVO)
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ cArray ->#E1F1F2F3Fn#E2F1F2F3Fn#EnF1Fn, onde E - Empresas, F - Filiais  ³
//³          Ex: #0101020304#02  #03010204                                  ³
//³                                                                         ³
//³ aEmpAux->Todas as empresas e a tabela a ser consolidada                 ³
//³ aEmpAux-> [n][1]-Empresa a ser consolidada                              ³
//³           [n][2]-tabela da empresa a ser consolidada                    ³
//³          Ex: aEmpAux[1][1]- '01'                                        ³
//³          Ex: aEmpAux[1][2]- CT1010                                      ³
//³          Ex: aEmpAux[2][1]- '02'                                        ³
//³          Ex: aEmpAux[2][2]- CT1020                                      ³
//³                                                                         ³
//³ cIN    ->Filiais da Empresa a cosolidar                                 ³
//³          Exs: ( '01','02',05'); ('  ')                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := ""
cSelect:= ""
cWhere := "" 
cQueryExec := ""
cEmp  := "  "
aEmpAux := {}	
cArray:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gerar aEmpAux                                                ³
//³ Gerar cArray                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEmpAux   := Ctb220aEmp(aEmpresas, cTabela)
cArray    := Ctb220Array(aEmpresas, cTabela)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CT1/CTT/CTD/CTH - Contas, CCustos, Item, ClVl                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 If cTabela != "CT2"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta Select do Cursor                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cSelect := Ct220Select(cEmpAtu,cTabela,aEmpAux,cArray)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ cSelect e cWhere                                             ³
	//³ cCampos - campos do select sem o min                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   aCampos := (cTabela)->(DbStruct())
   cCampos := ""
	For ix := 1 to Len(aCampos)
		if Mod(ix,5) = 0
			cCampos+=  CRLF+"                  "
		EndIf
		If Trim(aCampos[ix][1]) == cTabela+"_FILIAL"
      	loop
      EndIf
 		cCampos += Trim(aCampos[ix][1])
 		If ix < Len(aCampos)
 			cCampos +=", "	
 		EndIf	
	Next ix
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta declaracao de variaveis                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cDeclare := ""
   cDeclare += "Declare @iRecno     Integer "+CRLF
   cDeclare += "Declare @cFilial    Char(" + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + ") "+CRLF
   cDeclare += "Declare @cAux       Char(03) "+CRLF
	
   For ix := 1 to Len(aCampos)
      //                      variavel               
      If Trim(aCampos[ix][1]) == cTabela+"_FILIAL"
      	loop
      EndIf
      If aCampos[ix][2] = "C"
         cTipo := " Char("+StrZero(aCampos[ix][3],3)+")"
	 		cDeclare += "Declare  @c"
      ElseIf aCampos[ix][2] = "N"
         If aCampos[ix][4] = 0
	         cTipo := " Integer"
  		 		cDeclare += "Declare  @i"
         Else
	         cTipo := " Float "
  		 		cDeclare += "Declare  @n"
  	 		EndIf
      ElseIf aCampos[ix][2] = "D"
         cTipo := " Char(08)"
	 		cDeclare += "Declare  @c"
      EndIf
 		cDeclare += Trim(aCampos[ix][1])+cTipo+ CRLF
   Next ix
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta as vars do fetch                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cFetch := "   Fetch CUR_CTB220A into "
   For ix := 1 to len(aCampos)
      If Trim(aCampos[ix][1]) == cTabela+"_FILIAL"
      	loop
      EndIf
      If aCampos[ix][2] = "C" .or. aCampos[ix][2] = "D"
	 		cCamposVar += " @c"+Trim(aCampos[ix][1])
      ElseIf aCampos[ix][2] = "N"
         If aCampos[ix][4] = 0
	         cCamposVar += " @i"+Trim(aCampos[ix][1])
         Else
	         cCamposVar += " @n"+Trim(aCampos[ix][1])
  	 		EndIf
      EndIf
      If ix < Len(aCampos)
      	cCamposVar+= ", "
      EndIf
	Next ix
	cFetch += cCamposVar+CRLF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ cWhere                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
   If cTabela = "CTZ"
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ cWhere                                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
		cWhere += " "+cTabela+"_FILIAL = @cFilial"+CRLF
		cWhere += "         And D_E_L_E_T_ = ' '"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta corpo da procedure                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
		cCorpo := ""
	   cCorpo+="begin"+CRLF
	   cCorpo+="   Select @OUT_RESULTADO = '0'" +CRLF  
	   cCorpo+="   Select @cAux     = '"+cTabela+"'"+CRLF
	   cCorpo+="   exec "+cXFILIAL+" @cAux, @IN_FILIALCOR, @cFilial OutPut" +CRLF
	   cCorpo+= CRLF
	   cCorpo+="   declare CUR_CTB220A insensitive cursor for"+CRLF
	   cCorpo+= cSelect    //cursor
	   cCorpo+="   for read only "+CRLF
	   cCorpo+="   open CUR_CTB220A "+CRLF
	   cCorpo+= cFetch     // Fetch
	   cCorpo+= CRLF
	   cCorpo+="   While (@@fetch_status = 0) begin"+CRLF
	   cCorpo+="      select @nCTZ_VLRDEB = Round(@nCTZ_VLRDEB, 2)"+CRLF
	   cCorpo+="      select @nCTZ_VLRCRD = Round(@nCTZ_VLRCRD, 2)"+CRLF
		cCorpo+=CRLF
	 	cCorpo+="		select @iRecno = IsNull(max(R_E_C_N_O_), 0) from " + cTabDest+CRLF
	   cCorpo+="      select @iRecno = @iRecno + 1"+CRLF
		cCorpo+= CRLF
		cCorpo+="      Begin Transaction"+CRLF 
		cCorpo+="      insert into "+cTabDest+ "( "
		cCorpo+= cCampos+","+cTabela+"_FILIAL, R_E_C_N_O_ )"+CRLF
		cCorpo+="            values ( "
		cCorpo+=cCamposVar+", @cFilial, @iRecno)"+CRLF
		cCorpo+="   "+cFetch
		cCorpo+="      Commit Transaction"+CRLF
		cCorpo+="   End"+CRLF
		cCorpo+="   close CUR_CTB220A"+CRLF
		cCorpo+="   deallocate CUR_CTB220A"+CRLF
		cCorpo+=CRLF
		cCorpo+="   select @OUT_RESULTADO = '1'"+CRLF
		cCorpo+="end"+CRLF
	Else
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ cWhere                                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
		If cTabela == "CT1"
			cWhere += "CT1_CONTA = @cCT1_CONTA" +CRLF
		ElseIf cTabela == "CTD"
			cWhere += "CTD_ITEM = @cCTD_ITEM" 	+CRLF
		ElseIf cTabela == "CTH"
			cWhere += "CTH_CLVL = @cCTH_CLVL" 	+CRLF 
		ElseIf cTabela == "CTT"
			cWhere += "CTT_CUSTO = @cCTT_CUSTO" + CRLF
		EndIf	
		cWhere += "         And "+cTabela+"_FILIAL = @cFilial"+CRLF
		cWhere += "         And D_E_L_E_T_ = ' '"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta corpo da procedure                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
		cCorpo := ""
	   cCorpo+="begin"+CRLF
	   cCorpo+="   Select @OUT_RESULTADO = '0'" +CRLF  
	   cCorpo+="   Select @cAux     = '"+cTabela+"'"+CRLF
	   cCorpo+="   exec "+cXFILIAL+" @cAux, @IN_FILIALCOR, @cFilial OutPut" +CRLF
	   cCorpo+= CRLF
	   cCorpo+="   declare CUR_CTB220A insensitive cursor for"+CRLF
	   cCorpo+= cSelect    //cursor
	   cCorpo+="   for read only "+CRLF
	   cCorpo+="   open CUR_CTB220A "+CRLF
	   cCorpo+= cFetch     // Fetch
	   cCorpo+= CRLF
	   cCorpo+="   While (@@fetch_status = 0) begin"+CRLF
	   cCorpo+="      Select @iRecno = Min(R_E_C_N_O_)"+CRLF
	   cCorpo+="        From "+cTabDest+CRLF
		cCorpo+="       Where "+cWhere+CRLF
		cCorpo+=CRLF
		cCorpo+= CRLF
		cCorpo+="      If @iRecno is null begin "+CRLF
	 	cCorpo+="         select @iRecno = max(R_E_C_N_O_)  from " + cTabDest+CRLF
	   cCorpo+="         select @iRecno = @iRecno + 1"+CRLF
		cCorpo+="         If ( @iRecno = 0 or @iRecno is null ) select @iRecno = 1"+CRLF  
		cCorpo+= CRLF
		cCorpo+="            Begin Transaction"+CRLF 
		cCorpo+="            insert into "+cTabDest+ "( "
		cCorpo+= cCampos+","+cTabela+"_FILIAL, R_E_C_N_O_ )"+CRLF
		cCorpo+="            values ( "
		cCorpo+=cCamposVar+", @cFilial, @iRecno)"+CRLF
		cCorpo+="           Commit Transaction"+CRLF
		cCorpo+="      end"+CRLF
		cCorpo+="      "+cFetch
		cCorpo+="   End"+CRLF
		cCorpo+="   close CUR_CTB220A"+CRLF
		cCorpo+="   deallocate CUR_CTB220A"+CRLF
		cCorpo+=CRLF
		cCorpo+="   select @OUT_RESULTADO = '1'"+CRLF
		cCorpo+="end"+CRLF
	End		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Create Procedure(@IN_FILIALCOR char(02),                                ³
	//³                  @OUT_RESULTADO char(01) OutPut )                       ³
	//³                                                                         ³
	//³ as                                                                      ³
	//³                                                                         ³
	//³Declaracao de Variaveis ->cDeclare                                       ³
	//³                                                                         ³
	//³begin            ¿                                                       ³
	//³   instrucoes    |->cCorpo                                               ³	
	//³end              Ù                                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	cQueryExec += "CREATE PROCEDURE CTB220C_"+cEmpAtu+" (" +CRLF
	cQueryExec += " @IN_FILIALCOR  CHAR(" + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + "), "+CRLF
	cQueryExec += " @OUT_RESULTADO CHAR(01) OutPut " +CRLF
	cQueryExec += " )"+CRLF
	cQueryExec += "AS "+CRLF
	cQueryExec += CRLF+cDeclare +CRLF
	cQueryExec += cCorpo
    cQueryExec := MsParse(cQueryExec,Alltrim(TcGetDB()))

	cProc := 'CTB220C_'+cEmpAtu
	If TCSPExist( cProc )
		cRet := TcSqlExec('DROP PROCEDURE '+cProc)
		If cRet <> 0 
			If !__lBlind
				MsgAlert(STR0019+" "+cProc+": "+cTabela)  //'Erro na exclusao da procedure'
			Else
				ConoutR(STR0019+" "+cProc+": "+cTabela)  //'Erro na exclusao da procedure'
			EndIf
			Return .f.
		EndIf
	EndIf
    cRet := TcSqlExec(cQueryExec)
    If cRet = 0
	   aResult := TCSPExec( xProcedures('CTB220C'), cFilAnt )
		If Empty(aResult)
			If !__lBlind
				MsgAlert(STR0017+" "+cProc+": "+cTabela )  //'Erro na chamada do processo'
			Else
				ConoutR(STR0017+" "+cProc+": "+cTabela)  //'Erro na exclusao da procedure'
			EndIf
			lRet := .f.
		Elseif aResult[1] != "1"
			If !__lBlind
				MsgAlert(STR0020+" "+cProc+": "+cTabela)  //'Atualizacao com Erro'
			Else
				ConoutR(STR0020+" "+cProc+": "+cTabela)  //'Atualizacao com Erro'			
			EndIf
			lRet := .f.
		EndIf
	   cRet := TcSqlExec('DROP PROCEDURE '+cProc)
	   If cRet <> 0
	   		If !__lBlind
		  		MsgAlert(STR0019+" "+cProc+": "+cTabela)  //'Erro na exclusao da procedure'
	  		Else
				ConoutR(STR0019+" "+cProc+": "+cTabela)  //'Erro na exclusao da procedure'
	  		EndIf
			lRet := .f.
	   EndIf
	Else       
		If !__lBlind
			MsgAlert(STR0021+" "+cProc+": "+cTabela)  //'Erro na criacao da procedure'
	  	Else
			ConoutR(STR0021+" "+cProc+": "+cTabela)  //'Erro na criacao da procedure'
		EndIf
		lRet := .f.	
    EndIf
Else
	If lCt220Skip
		cCt220Skip := ExecBlock("CT220SKIP", .f.,.f.)
	End
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ CT2 - Lanctos Contabeis                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cEmp := "  "
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ aCampos - Campos do SX# padrao                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   aCampos := CT2->(DbStruct())
	
	For nCont := 1 to Len(aEmpAux)
		cSelect := "   SELECT "
		For ix := 1 to Len(aCampos)
   	   If Trim(aCampos[ix][1]) == "CT2_FILIAL"
	      	loop
   	   EndIf
 			cSelect += Trim(aCampos[ix][1])
	 		If ix < Len(aCampos)
 				cSelect +=","	
 			EndIf
		Next ix	
		cEmp := aEmpAux[nCont][1]
		cSelect += CRLF
		cSelect+= "     FROM "+aEmpAux[nCont][2]+CRLF
		cWhere += "    WHERE D_E_L_E_T_ = ' ' "+ CRLF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta as filiais do empresa - ( '01','02',..)                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cINAux := "#"+cEmp
		cIN    := CTB220FilIn(cInAux, cArray)
		cWhere += "      AND CT2_FILIAL IN "+ cIN+ CRLF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seleciona o periodo a consolidar                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cWhere += "      AND CT2_DATA >= '"+Dtos(mv_par02)+"' AND CT2_DATA <= '"+Dtos(mv_par03)+"'"+ CRLF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seleciona Moeda                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par05 = 2  // moeda especifica
			cWhere+= "      AND CT2_MOEDLC = '"+Trim(mv_par06)+"'"+ CRLF
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tipo de Saldo                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par07 !="*"  // tipo de saldo
			cWhere+= "      AND CT2_TPSALD = '"+Trim(mv_par07)+"'"+ CRLF
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de entrada CT220SKIP                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lCt220Skip  // filtrar as entidades.
			cWhere+= cCt220Skip
		EndIf 
		If nCont < Len(aEmpAux)
			cWhere += "   UNION"+CRLF
		EndIf
		cQuery += cSelect+cWhere
		cSelect:= ""
		cWhere := ""
	Next nCont
   cQuery += CRLF
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta declaracao de variaveis                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cDeclare := ""
   cDeclare += "Declare @iRecno      Integer "+CRLF
   cDeclare += "Declare @iRecnoCTF   Integer "+CRLF
   cDeclare += "Declare @cFilial_CT2 Char(" + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + ") "+CRLF
   cDeclare += "Declare @cFilial_CTF Char(" + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + ") "+CRLF
   cDeclare += "Declare @cAux        VarChar(05) "+CRLF
   cDeclare += "Declare @cCT2_FILIAL Char(" + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + ")"+CRLF
   cDeclare += "Declare @iAux        Integer"+CRLF
   cDeclare += "Declare @cDataAnt    Char( 08 )"+CRLF
	
   For ix := 1 to Len(aCampos)
      //                      variavel               
      If Trim(aCampos[ix][1]) == "CT2_FILIAL"
      	loop
      EndIf
      If aCampos[ix][2] = "C"
         cTipo := " Char("+StrZero(aCampos[ix][3],3)+")"
	 		cDeclare += "DECLARE  @c"
      ElseIf aCampos[ix][2] = "N"
         If aCampos[ix][4] = 0
	         cTipo := " Integer"
  		 		cDeclare += "DECLARE  @i"
         Else
	         cTipo := " Float "
  		 		cDeclare += "DECLARE  @n"
  	 		EndIf
      ElseIf aCampos[ix][2] = "D"
         cTipo := " Char(08)"
	 		cDeclare += "DECLARE  @c"
      EndIf
 		cDeclare += Trim(aCampos[ix][1])+cTipo+ CRLF
   Next ix
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Crio com tamanho de CT2_LOTE, CT2_SBLOTE,CT2_DOC, respect.    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPos1 := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_LOTE" } )
   cTipo := " Char("+StrZero(aCampos[nPos1][3],3)+")"
   cDeclare += "Declare @cCT2_LOTES "+ cTipo+CRLF    
   cDeclare += "Declare @cLoteAnt "+ cTipo+CRLF
   
	nPos1 := Ascan(aCampos,{|x|Alltrim(x[1]) == "CT2_SBLOTE" })
   cTipo := " Char("+StrZero(aCampos[nPos1][3],3)+")" 
   cDeclare += "Declare @cCT2_SBLOTES "+cTipo+CRLF
   cDeclare += "Declare @cSbLoteAnt "+cTipo+CRLF
      
	nPos1 := Ascan(aCampos,{|x|Alltrim(x[1]) == "CT2_DOC" })
   cTipo := " Char("+StrZero(aCampos[nPos1][3],3)+")" 
   cDeclare += "Declare @cCT2_DOCS "+cTipo+CRLF
   cDeclare += "Declare @cDocAnt "+cTipo+CRLF

	nPos1 := Ascan(aCampos,{|x|Alltrim(x[1]) == "CT2_LINHA" })
   cTipo := " Char("+StrZero(aCampos[nPos1][3],3)+")" 
   cDeclare += "Declare @cLinhaAnt "+cTipo+CRLF
   
	nPos1 := Ascan(aCampos,{|x|Alltrim(x[1]) == "CT2_SEQIDX" })
   cTipo := " Char("+StrZero(aCampos[nPos1][3],3)+")" 
   cDeclare += "Declare @lPrim Char( 01 ) "+CRLF 
   cDeclare += CRLF
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta corpo da procedure                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	cCorpo := ""
   cCorpo+="begin"+CRLF
   cCorpo+="   Select @OUT_RESULTADO = '0'" +CRLF
   cCorpo+="   select @iRecnoCTF = 0" +CRLF
   cCorpo+="   select @iAux      = 5" +CRLF
   cCorpo+="   Select @cAux = 'CT2'"+CRLF
   cCorpo+="   exec "+cXFILIAL+" @cAux, @IN_FILIALCOR, @cFilial_CT2 OutPut" +CRLF
   cCorpo+="   Select @cAux = 'CTF'"+CRLF
   cCorpo+="   exec "+cXFILIAL+" @cAux, @IN_FILIALCOR, @cFilial_CTF OutPut" +CRLF

   cCorpo+= CRLF
   cCorpo+="   declare CUR_CTB220A insensitive cursor for" +CRLF
   cCorpo+= cQuery    //cSelect e cWhere
   cCorpo+="   for read only "+CRLF
   cCorpo+="   open CUR_CTB220A "+CRLF
   cCorpo+="   fetch CUR_CTB220A into "
   For ix := 1 to len(aCampos)
      If Trim(aCampos[ix][1]) == "CT2_FILIAL"
      	loop
      EndIf
      If aCampos[ix][2] = "C" .or. aCampos[ix][2] = "D"
	 		cCorpo += " @c"+Trim(aCampos[ix][1])
      ElseIf aCampos[ix][2] = "N"
         If aCampos[ix][4] = 0  
	         cCorpo += " @i"+Trim(aCampos[ix][1])
         Else
	         cCorpo += " @n"+Trim(aCampos[ix][1])
  	 		EndIf
      EndIf
      If ix < Len(aCampos)
      	cCorpo+= ", "
      EndIf
	Next ix
	cCorpo += CRLF
	cCorpo += CRLF
	cCorpo+= "   while (@@fetch_status = 0) begin "+CRLF
	cCorpo+= "      Select @cCT2_LOTES = ' ' "+CRLF
	cCorpo+= "      Select @cCT2_SBLOTES = ' ' "+CRLF
	cCorpo+= "      Select @cCT2_DOCS = ' ' "+CRLF
    cCorpo+= "	    Select @nCT2_VALOR = Round(@nCT2_VALOR, 2)"+CRLF
	cCorpo+= CRLF
    cCorpo+= "      EXEC "+cCT220DOC+"    @cFilial_CT2, @cCT2_DATA,   @cCT2_LINHA, @cCT2_TPSALD,"+CRLF
    cCorpo+= "                    @cCT2_EMPORI,  @cCT2_FILORI, @cCT2_MOEDLC, @cCT2_LOTE,  @cCT2_SBLOTE,"+CRLF
    cCorpo+= "                    @cCT2_DOC,     @cCT2_LOTES OutPut,  @cCT2_SBLOTES OutPut, @cCT2_DOCS OutPut"+CRLF
   cCorpo+= CRLF
	cCorpo+= "      Select @cCT2_LOTE   = @cCT2_LOTES "+CRLF
	cCorpo+= "      Select @cCT2_SBLOTE = @cCT2_SBLOTES "+CRLF
	cCorpo+= "      Select @cCT2_DOC    = @cCT2_DOCS " +CRLF
   cCorpo+= "       Select @iRecnoCTF = Min(R_E_C_N_O_)"+CRLF
   cCorpo+= "        From "+cCTFDest+CRLF
   cCorpo+= "       Where CTF_FILIAL = @cFilial_CTF"+CRLF
   cCorpo+= "         and CTF_DATA   = @cCT2_DATA"+CRLF
   cCorpo+= "         and CTF_LOTE   = @cCT2_LOTE"+CRLF
   cCorpo+= "         and CTF_SBLOTE = @cCT2_SBLOTE"+CRLF
   cCorpo+= "         and CTF_DOC    = @cCT2_DOC"+CRLF
   cCorpo+= "         and D_E_L_E_T_ = ' '"+CRLF 
   cCorpo+= "      Begin tran "+CRLF
   cCorpo+= "      If @iRecnoCTF is null begin "+CRLF
   cCorpo+= "         Select @iRecnoCTF = IsNull(Max( R_E_C_N_O_), 0) From "+cCTFDest+CRLF
   cCorpo+= "         Select @iRecnoCTF = @iRecnoCTF + 1"+CRLF
   cCorpo+= "         Insert into "+cCTFDest+" ( CTF_FILIAL,   CTF_DATA,   CTF_LOTE,   CTF_SBLOTE,   CTF_DOC,   CTF_LINHA,   R_E_C_N_O_ )"+CRLF
   cCorpo+= "                Values ( @cFilial_CTF, @cCT2_DATA, @cCT2_LOTE, @cCT2_SBLOTE, @cCT2_DOC, @cCT2_LINHA, @iRecnoCTF ) "+CRLF
   cCorpo+= "      "+CRLF
   cCorpo+= "      end else begin"+CRLF
   cCorpo+= "         Update "+cCTFDest+CRLF
   cCorpo+= "          Set CTF_LINHA = @cCT2_LINHA"+CRLF
   cCorpo+= "         Where R_E_C_N_O_ = @iRecnoCTF"+CRLF
   cCorpo+= "      End"+CRLF
   cCorpo+= "      Commit tran "+CRLF
	cCorpo+= "      select @iRecno = 0"+CRLF
	cCorpo+= "      select @iRecno = Max(R_E_C_N_O_) FROM "+cTabDest+CRLF
	cCorpo+= "      select @iRecno = @iRecno + 1" +CRLF
	cCorpo+= "      If ( @iRecno = 0 or @iRecno is null ) select @iRecno = 1"+CRLF 
   cCorpo+= "      begin tran"+CRLF
	cCorpo+= "      insert into "+cTabDest+ "("+CRLF+"          "
	iNum := 5
	
	For ix:= 1 to Len(aCampos)
		cCorpo+= Trim(aCampos[ix][1])+","
		if Mod(ix,5) = 0
			cCorpo+= CRLF+ "          "
		EndIf
	Next ix
	cCorpo+= " R_E_C_N_O_) "+CRLF
	cCorpo+="      values("+CRLF+"          "
	For ix:= 1 to Len(aCampos)
		if Mod(ix,5) = 0
			cCorpo+= CRLF+ "          "
		EndIf
      If aCampos[ix][2] = "C" .or. aCampos[ix][2] = "D"
	      If Trim(aCampos[ix][1]) == "CT2_FILIAL"
   	      cCorpo+= " @cFilial_CT2"
	      Else
		 		cCorpo += " @c"+Trim(aCampos[ix][1])
	 		EndIf
      ElseIf aCampos[ix][2] = "N"
			If aCampos[ix][4] = 0
				cCorpo += " @i"+Trim(aCampos[ix][1])
	      Else
				cCorpo += " @n"+Trim(aCampos[ix][1])
  	 		EndIf
      EndIf
     	cCorpo+= ", "
	Next ix	
    cCorpo+= " @iRecno )"+CRLF     
    cCorpo+= "      commit tran "+CRLF
    cCorpo+="      fetch CUR_CTB220A into "
    For ix := 1 to len(aCampos)
      If Trim(aCampos[ix][1]) == "CT2_FILIAL"
      	loop
      EndIf
      If aCampos[ix][2] = "C" .or. aCampos[ix][2] = "D"
	 		cCorpo += " @c"+Trim(aCampos[ix][1])
      ElseIf aCampos[ix][2] = "N"
			If aCampos[ix][4] = 0
				cCorpo += " @i"+Trim(aCampos[ix][1])
	      Else
				cCorpo += " @n"+Trim(aCampos[ix][1])
  	 		EndIf
      EndIf
      If ix < Len(aCampos)
      	cCorpo+= ", "
      EndIf
	Next ix
	cCorpo += CRLF
	cCorpo+="   End"+CRLF
	cCorpo+="   close CUR_CTB220A"+CRLF
	cCorpo+="   deallocate CUR_CTB220A"+CRLF
	cCorpo+= CRLF
	cCorpo+= CRLF                  
	cCorpo+="   select @OUT_RESULTADO = '1'"+CRLF   
	cCorpo+="End"+CRLF
	cCorpo+=CRLF
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Create Procedure(@IN_FILIALCOR char(02),                                ³
	//³                  @OUT_RESULTADO char(01) OutPut )                       ³
	//³                                                                         ³
	//³ as                                                                      ³
	//³                                                                         ³
	//³Declaracao de Variaveis ->cDeclare                                       ³
	//³                                                                         ³
	//³begin            ¿                                                       ³
	//³   instrucoes    |->cCorpo                                               ³	
	//³end              Ù                                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	cQueryExec += " CREATE PROCEDURE CTB220C_"+cEmpAtu+" ("
	cQueryExec += " @IN_FILIALCOR  Char(" + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) )+ "), "+CRLF
	cQueryExec += " @OUT_RESULTADO Char(01) OutPut "
	cQueryExec += " )"+CRLF
	cQueryExec += "AS "+CRLF
	cQueryExec += cDeclare +CRLF
	cQueryExec += cCorpo
	cQueryExec := MsParse(cQueryExec,Alltrim(TcGetDB()))

	cProc := 'CTB220C_'+cEmpAtu
	If TCSPExist( cProc )
		cRet := TcSqlExec('DROP PROCEDURE '+cProc)
		If cRet <> 0
			If !__lBlind
				MsgAlert(STR0019+" "+cProc+": "+cTabela)  //'Erro na exclusao da procedure'
	  		Else
				ConoutR(STR0019+" "+cProc+": "+cTabela)  //'Erro na exclusao da procedure'
			EndIf
			Return .f.
		EndIf
	EndIf
    cRet := TcSqlExec(cQueryExec)
    If cRet = 0
	   aResult := TCSPExec( xProcedures('CTB220C'), cFilAnt )              
		If Empty(aResult)
			If !__lBlind
				If mv_par01 == 2 .And. lCt2Contin
					MsgAlert(STR0017+" "+cProc+": "+cTabela+CRLF+;  //'Erro na chamada do processo'
					STR0050+CRLF+;  //"Provaveis causas: "
					STR0051+CRLF+;  //"-Chave Duplicada nos movimentos contabeis (rotina executada anteriormente com mesmos parametros)."
					STR0052+CRLF+;  //"-Campos com tamanhos diferentes entre as empresas consolidar/consolidadora"
					STR0053+CRLF+;  //"Para maior detalhamento consulte Mensagens no Monitor do TOTVSDBAccess"
					STR0054)        //"*** Abortando operação de consolidação *** "
				Else
					MsgAlert(STR0017+" "+cProc+": "+cTabela )  //'Erro na chamada do processo'
				EndIf
			Else
				If mv_par01 == 2 .And. lCt2Contin
					ConoutR(STR0017+" "+cProc+": "+cTabela+CRLF+;  //'Erro na chamada do processo'
					STR0050+CRLF+;  //"Provaveis causas: "
					STR0051+CRLF+;  //"-Chave Duplicada nos movimentos contabeis (rotina executada anteriormente com mesmos parametros)."
					STR0052+CRLF+;  //"-Campos com tamanhos diferentes entre as empresas consolidar/consolidadora"
					STR0053+CRLF+;  //"Para maior detalhamento consulte Mensagens no Monitor do TOTVSDBAccess"
					STR0054)
				Else
					ConoutR(STR0017+" "+cProc+": "+cTabela )  //'Erro na chamada do processo'
				Endif
			EndIf
			lRet := .f.
		Elseif aResult[1] != "1"
			If !__lBlind
				MsgAlert(STR0020+" "+cProc+": "+cTabela)   //'Atualizacao com Erro'
			Else
				ConoutR(STR0020+" "+cProc+": "+cTabela)   //'Atualizacao com Erro'
			EndIf
			lRet := .f.
		EndIf
	   cRet := TcSqlExec('DROP PROCEDURE '+cProc)
		If cRet <> 0
			If !__lBlind
				MsgAlert(STR0019+" "+cProc+": "+cTabela)   //'Erro na exclusao da procedure'
			Else
				ConoutR(STR0019+" "+cProc+": "+cTabela)   //'Erro na exclusao da procedure'
			EndIf
			Return .f.
		EndIf
	Else       
		If !__lBlind
			MsgAlert(STR0021+" "+cProc+": "+cTabela)  //'Erro na criacao da procedure'
		Else
			ConoutR(STR0021+" "+cProc+": "+cTabela)  //'Erro na criacao da procedure'
		EndIf
		lRet := .f.
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ct220Select³ Autor  ³ Alice Y. Yamamoto       ³ Data 14.10.03³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Query das tabelas CT1-Conta,CTD-Item, CTH-Clvl,CTT-Custo,CTZ ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ct220Select(cEmpAtu,cTabela,aEmpAux,cArray)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ Query                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ ExpC1 = cEmpAtu                                             ³±±
±±³           ³ ExpC2 = cTabela origem                                      ³±±
±±³           ³ ExpC3 = aEmpAux[n][1] - Array c/as empresas a consolidar    ³±±
±±³           ³         aEmpAux[n][2] - Tabela a ser consilidada            ³±±
±±³           ³ ExpC4 = cArray  - Emp+Filiais a consolidar                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct220Select(cEmpAtu,cTabela,aEmpAux,cArray)
Local cQuery     :=""
Local cQueryExec :=""
Local cSelect    :=""
Local cWhere     :=""
Local aCampos    := {}
Local cCampos    := ""
Local cEmp       := ""
Local cINAux     := ""
Local ix, nCont

cQuery := ""
cSelect:= ""
cWhere := "" 
cQueryExec := ""

cEmp := "  "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ cSelect e cWhere                                             ³
//³ cCampos - campos do select                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCampos := (cTabela)->(DbStruct())
cCampos := ""
For ix := 1 to Len(aCampos)
	if Mod(ix,5) = 0
		cCampos+=  CRLF+"                  "
	EndIf
	If Trim(aCampos[ix][1]) == cTabela+"_FILIAL"
     	loop
   EndIf
	cCampos += Trim(aCampos[ix][1])
	If ix < Len(aCampos)
		cCampos +=", "	
	EndIf	
Next ix
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monto o select da tabela de acordo com as empresas           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
For nCont := 1 to Len(aEmpAux)
	cEmp := aEmpAux[nCont][1]
	cSelect += "    Select "+cCampos+CRLF
	cSelect += "      FROM "+aEmpAux[nCont][2]+ CRLF
	cWhere  += "     WHERE D_E_L_E_T_ = ' ' "+CRLF
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta as filiais do empresa - ( '01','02',..)                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cINAux := "#"+cEmp
	cIN    := CTB220FilIn(cInAux, cArray)
	cWhere += "        AND "+cTabela+"_FILIAL IN "+ cIN +CRLF
	If cTabela = "CTZ"
		cWhere += "        AND CTZ_DATA between '"+Dtos(mv_par02)+"' AND '"+dtos(mv_par03)+"'"+CRLF
		cWhere += "        AND CTZ_TPSALD = '"+rtrim(mv_par07)+"'"+CRLF
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seleciona Moeda                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If mv_par05 = 2  // moeda especifica
			cWhere+= "      AND CTZ_MOEDLC = '"+Trim(mv_par06)+"'"+ CRLF
		EndIf
	EndIf
	If nCont < Len(aEmpAux)
		cWhere += "    UNION"+CRLF
	EndIf
	cQuery += cSelect+cWhere
	cSelect:= ""
	cWhere := ""
Next nCont
cQueryExec += cQuery

Return(cQueryExec)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CTB220Share³ Autor ³ Alice Y Yamamoto      ³ Data ³ 15.06.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se o Arquivo e compartilhado                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CTB220Share                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTB220Share(cEmp, cTabela, aEmpresas, nCont)
Local aArea := GetArea()
LOCAL cIndSx2
LOCAL cArqSx2
Local aArq  :={} 
Local iTamFil := 0
Local iTamUni := 0
Local iTamEmp := 0
Local cEmpTab := ''
Local cUniTab := ''
Local cFilTab := ''
Local cFilAux := ''
Local cModo   := ''
Local cModoUni:= ''
Local cModoEmp:= ''
Local lCompartilhado := .t.
Local cLayOut := FWSM0Layout()
Local lGestao := .F.
Local iX      := 1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ aEmpAux-> [n][1]-Empresas a serem consolidadas                          ³
//³           [n][2]-tabelas a serem consilidadas                           ³
//³           [n][3]-Filial da tabela consolidada qdo existe Gestao Corpor. ³
//³          Ex: aEmpAux[1][1]- '01'                                        ³
//³          Ex: aEmpAux[1][2]- CT1010                                      ³
//³          Ex: aEmpAux[1][3]- 'D MG    '                                  ³
//³          Ex: aEmpAux[2][1]- '02'                                        ³
//³          Ex: aEmpAux[2][2]- CT1020                                      ³
//³          Ex: aEmpAux[2][3]- 'M SP 01 '                                  ³
//³          Ex: aEmpAux[3][1]- '04'                                        ³
//³          Ex: aEmpAux[3][2]- CT1030                                      ³
//³          Ex: aEmpAux[3][3]- 'M       '                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(Alltrim(cLayOut)) == 0 .or. Len(CT2->CT2_FILIAL) == 2
	lGestao := .F.
	iTamFil := 2
Else
	lGestao := .T.
	For iX := 1 to Len(Alltrim(cLayOut))
		If "E" $ Substring(cLayOut,iX, 1)
			iTamEmp += 1
		EndIf
		If "U" $ Substring(cLayOut,iX, 1)
			iTamUni += 1
		EndIf
		If "F" $ Substring(cLayOut,iX, 1)
			iTamFil += 1
		EndIf
	Next
Endif

cArqSx2 := "SX2" + cEmp + "0"
cIndSx2	:= cArqSx2+"1"
cArqIx2 := cIndSx2

OpenSxs(,,,,cEmp,"SX2Tabela","SX2",,.F.)

If Select("SX2Tabela") <= 0 		//Se não conseguiu abrir o SX2 com o índice padrao
	Final(cTabela+cEmp + STR0014)  //" n†o encontrado"
Endif

dbSetOrder(1)
If SX2Tabela->(dbSeek(cTabela))  
	If lGestao 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ GESTAO CORPORATIVA - combinacoes possiveis ³
		//³       E  U  F                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cModo   := SX2Tabela->X2_MODO
		cModoUni:= SX2Tabela->X2_MODOUN
		cModoEmp:= SX2Tabela->X2_MODOEMP
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tamanhos de emp, Unidade de Neg. e Filial  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If iTamEmp > 0
		   cEmpTab := Substring(aEmpresas[nCont][2], 1, iTamEmp)
		EndIf
		If iTamUni > 0
		   cUniTab := Substring(aEmpresas[nCont][2], iTamEmp + 1, iTamUni)
		EndIf
 		cFilAux := Substring(aEmpresas[nCont][2], iTamEmp + iTamUni+ 1, iTamFil)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ gestao SOMENTE com filial e MAIOR que 2    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If (iTamEmp == 0 .and. iTamUni == 0) .and. iTamFil > 2
			If SX2Tabela->X2_MODO = 'C'
				lCompartilhado := .T.
				cFilTab := Space( iTamFil )
			Else
				lCompartilhado := .F.
				cFilTab := cFilAux
			EndIf
			aArq := AADD(aArq, {lCompartilhado, SX2Tabela->X2_ARQUIVO, cFilTab} )
		else 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gestao com Emp - Uni - Filial              ³
			//³ cFilTab := cEmpTab+cUniTab+cfilAux         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If iTamEmp > 0 .and. iTamUni > 0 .and. iTamFil > 0
				If cModoEmp == 'C' .and. cModoUni == 'C' .and. cModo == 'C'
					cFilTab := Space(iTamEmp)+Space(iTamUni)+Space(iTamFil)
					lCompartilhado := .T.
				EndIf
				If cModoEmp == 'E' .and. cModoUni == 'C' .and. cModo == 'C'
					cFilTab := cEmpTab+Space(iTamUni)+Space(iTamFil)
					lCompartilhado := .F.
				EndIf
				If cModoEmp == 'E' .and. cModoUni == 'E' .and. cModo == 'C'
					cFilTab := cEmpTab+cUniTab+Space(iTamFil)
					lCompartilhado := .F.
				EndIf
				If cModoEmp == 'E' .and. cModoUni == 'E' .and. cModo == 'E'
					cFilTab := cEmpTab+cUniTab+cFilAux
					lCompartilhado := .F.
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gestao com Emp - Filial                    ³
			//³ cFilTab := cEmpTab+cFilAux                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If iTamEmp > 0 .and. iTamUni == 0 .and. iTamFil > 0
				If cModoEmp == 'C' .and. cModo == 'C'
					cFilTab := Space(iTamEmp)+Space(iTamFil)
					lCompartilhado := .T.
				EndIf
				If cModoEmp == 'E' .and. cModo == 'C'
					cFilTab := cEmpTab+Space(iTamFil)
					lCompartilhado := .F.
				EndIf
				If cModoEmp == 'E' .and. cModo == 'E'
					cFilTab := cEmpTab+cFilAux
					lCompartilhado := .F.
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gestao com Uni - Filial                    ³
			//³ cFilTab := cUniTab+cfilAux                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If iTamEmp == 0 .and. iTamUni > 0 .and. iTamFil > 0
				If cModoUni == 'C' .and. cModo == 'C'
					cFilTab := Space(iTamUni)+Space(iTamFil)
					lCompartilhado := .T.
				EndIf
				If cModoUni == 'E' .and. cModo == 'C'
					cFilTab := cUniTab+Space(iTamFil)
					lCompartilhado := .F.
				EndIf
				If cModoUni == 'E' .and. cModo == 'E'
					cFilTab := cUniTab+cFilAux
					lCompartilhado := .F.
				EndIf
			EndIf
		EndIf
		aArq := AADD(aArq, {lCompartilhado, SX2Tabela->X2_ARQUIVO, cFilTab} )
	Else
		if SX2Tabela->X2_MODO = "C"
			aArq := AADD(aArq, {.T., SX2Tabela->X2_ARQUIVO, ' ' } )
		Else
			aArq := AADD(aArq, {.F., SX2Tabela->X2_ARQUIVO, ' ' } )
		EndIf
	EndIf
Endif

dbCloseArea()
RestArea(aArea)

Return(aArq)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CTB220FilIn³ Autor ³ Alice Y Yamamoto      ³ Data ³ 09.10.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Identifica as as filiais da empresa corrente                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ct220FinIn(cINAux,cArray)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ String com as filiais da empresa atual - ( '01','02')        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso     ³ SigaCTB                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Par„metros³ ExpC1 = '#'+ Empresa                                         ³±±
±±³          ³ ExpC2 = String com Empresa e suas filiais                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTB220FilIn(cInAux, cArray)
Local cIN := ""
Local nIn
Local iX
Local cLayOut := FWSM0Layout()
Local lGestao := .F.
Local nX      := 0
Local iTamEmp := 0
Local iTamUni := 0
Local iTamFil := 0
Local iFilAux := 0

If Len(Alltrim(cLayOut)) == 0 .or. Len(CT2->CT2_FILIAL) == 2
	lGestao := .F.
	iTamFil := 2
Else
	lGestao := .T.
	For nX := 1 to Len(Alltrim(cLayOut))
		If "E" $ Substring(cLayOut,nX, 1)
			iTamEmp += 1
		EndIf
		If "U" $ Substring(cLayOut,nX, 1)
			iTamUni += 1
		EndIf
		If "F" $ Substring(cLayOut,nX, 1)
			iFilAux += 1
		EndIf
	Next
	iTamFil := iTamEmp+iTamUni+iFilAux
Endif

nIn    := At(cInAux, cArray) + Len(cInAux)
For iX := nIn to Len(Rtrim(cArray))
	If Substr(cArray,iX,1) = "#" 
		cIN := Substr(cIN,1,(Len(Rtrim(cIN)))-1)
		Exit
   Else
		cIN += "'" +Substr(cArray,iX, IIf( lGestao, iTamFil, 2 ) )+"', "
		iX +=  IIf( lGestao, iTamFil, 2 ) - 1
	EndIf
Next iX
cIN := "("+cIN+")"
Return(cIN)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ct220CrTrb³ Autor ³ Simone Mie Sato       ³ Data ³ 12.01.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Cria arquivo de trabalho									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ct220CrTrb()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Ct220CrTrb()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct220CrTrb(cNomeArq,lJaProc,lCriaTRB,lNovoTRB)

Local aCampos	:= {}
Local aTamVlr	:= {}
procLogAtu("INICIO",STR0061)
aTamVlr := TamSX3("CT7_DEBITO")

aCampos := {{"IDENT"	,"C",3			,0},;
 		    {"CONTA" 	,"C",nTamCta	,0},;
 		    {"CUSTO" 	,"C",nTamCC		,0},;
 			{"ITEM"  	,"C",nTamItem	,0},;
 			{"CLVL" 	,"C",nTamClvl	,0},;
   			{"SALDOD"	,"N",aTamVlr[1]+2,aTamVlr[2]},;
   			{"SALDOC"	,"N",aTamVlr[1]+2,aTamVlr[2]},;
   			{"TPSALDO"	,"C",1			,0},;
			{"MOEDA"	,"C",2			,0},;
			{"JAPROC"	,"C",1			,0}}					 					 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Crio arq. de trab. p/ gravar os lancamentos				   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                        
cArqTrab		:= CriaTrab(aCampos,.t.)

If Select("TRB") > 0
	dbSelectArea("TRB")
	dbCloseArea()
Endif

cArqIND1 := Left(cArqTrab,5)+Right(cArqTrab,2)+"A"
cArqIND2 := Left(cArqTrab,5)+Right(cArqTrab,2)+"B"

//dbUseArea(.T.,,,"TRB",.T.,.F.)
dbUseArea(.t.,,cArqTrab,"TRB",.f.,.f.)

IndRegua("TRB", cArqIND1, "TPSALDO+MOEDA+CONTA+CUSTO+ITEM+CLVL+IDENT",,, "Index...")
IndRegua("TRB", cArqIND2, "TPSALDO+MOEDA+IDENT+CONTA+CUSTO+ITEM+CLVL",,, "Index...")

dbClearIndex()
dbSetIndex(cArqIND1+OrdBagExt())
dbSetIndex(cArqIND2+OrdBagExt())

procLogAtu("FIM",STR0061)
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ct220GrLan³ Autor ³ Simone Mie Sato       ³ Data ³ 13.01.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Grava lancamentos de saldo inicial						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ct220GrLan()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Ct220GrLan()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ct220GrLan(aCTOxCTE,cLote,cSubLote,cDoc,lMoedaEsp)

Local aSaveArea	:= GetArea()
Local aCols		:= {}

Local nSaldo	:= 0
Local nLinha	:= 0 
Local CTF_LOCK	:= 0
Local nMoedAtu	:= 0
Local nForaCols	:= 0

Local lFirst	:= .T.

Local cTpSldAnt	:= ""
Local cMoedAnt	:= ""
Local cLinha	:= StrZero( 1, Len(CT2->CT2_LINHA) ) //"001"
Local cSeqLan	:= StrZero( 1, Len(CT2->CT2_SEQLAN) ) //"001"
Local cTipo		:= ""	
Local cDebito	:= ""
Local cCustoDeb	:= ""
Local cItemDeb	:= ""
Local cClVlDeb	:= ""
Local cCredito	:= ""
Local cCustoCrd	:= ""
Local cItemCrd	:= ""
Local cClVlCrd	:= ""
Local cHP		:= ""
Local cDescHP	:= STR0026	//"Saldo Inicial"


dbSelectArea("TRB")
dbSetOrder(1)
dbGoTop()

lMesmaLin := .F.
nExecLin  := 1

While TRB->(!Eof())
    
   	nSaldo := TRB->SALDOC - TRB->SALDOD
   	
	lMesmaLin := .F.
	
	If TRB->SALDOC == TRB->SALDOD .AND. (TRB->SALDOC <> 0 .OR. TRB->SALDOD <> 0)
		//Se houver LANÇAMENTO a DEB ou CRED e resulta em saldo zerado, desmembra em 2 lançamentos
		If nExecLin == 1
			nSaldo := TRB->SALDOC
		ElseIf nExecLin == 2
			nSaldo := ( 0 - TRB->SALDOD )
		Else
		 	nExecLin  := 1
		 	TRB->(dbSkip())
		 	Loop
		EndIf		

		lMesmaLin := .T.	
	Else	
		If nSaldo == 0
			TRB->(dbSkip())
			Loop
		EndIf
	EndIf
    	
	If nSaldo > 0	
		cTipo		:= "2"		/// LANCAMENTO A CREDITO
		cDebito		:= ""
		cCustoDeb	:= ""
		cItemDeb	:= ""
		cClVlDeb	:= ""

		cCredito	:= TRB->CONTA
		cCustoCrd	:= TRB->CUSTO
		cItemCrd	:= TRB->ITEM
		cClVlCrd	:= TRB->CLVL			
	Else
		cTipo := "1"		/// LANCAMENTO A DEBITO
		cDebito		:= TRB->CONTA
		cCustoDeb	:= TRB->CUSTO
		cItemDeb	:= TRB->ITEM	
		cClVlDeb	:= TRB->CLVL
		
		cCredito	:= ""
		cCustoCrd	:= ""
		cItemCrd	:= ""
		cClVlCrd	:= ""
	EndIf 
                     
	nSaldo 		:= ABS(nSaldo)	
	nMoedAtu	:= VAL(TRB->MOEDA)

	BEGIN TRANSACTION
	//Grava lancamento na moeda 01
	If lFirst .or. nLinha > nMAX_LINHA .or. TRB->TPSALDO <> cTpSldAnt .or. TRB->MOEDA <> cMoedAnt
		cMoedAnt	:= TRB->MOEDA
		cTpSldAnt	:= TRB->TPSALDO
	
		Do While !ProxDoc(aCTOxCTE[nMoedAtu][3]-1,cLote,cSubLote,@cDoc,@CTF_LOCK)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso o N§ do Doc estourou, incrementa o lote         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cLote := Soma1(cLote)
			DbSelectArea("SX5")
			If MsSeek(xFilial("SX5")+"09CTB",.F.)
				RecLock("SX5")
				SX5->X5_DESCRI := Substr(cLote,3,4)
				MsUnlock()
			EndIf
		Enddo
		lFirst := .F.
		cLinha := StrZero( 1, Len(CT2->CT2_LINHA) ) //"001"
		nLinha := 0
		cSeqLan:= StrZero( 1, Len(CT2->CT2_SEQLAN) ) //"001"
	Else
		cSeqLan	:= Soma1(cSeqLan)
	EndIf
	
	If TRB->MOEDA == "01"
		aCols := { { "01", " ", nSaldo, "2", .F., nSaldo } }
		
		GravaLanc(aCTOxCTE[nMoedAtu][3]-1,cLote,cSubLote,cDoc,@cLinha,cTipo,'01',cHP,cDebito,cCredito,;
			  cCustoDeb,cCustoCrd,cItemDeb,cItemCrd,cClVlDeb,cClVlCrd,nSaldo,cDescHP,;
		  	TRB->TPSALDO,@cSeqLan,3,.F.,aCols,cEmpAnt,cFilAnt,,,,,,,.F.)
		  	
	Else	/// Grava Lancamento na moeda 02 com valor zerado na moeda 01
		aCols := { { "01", " ", 0.00, "2", .F., 0 },{ TRB->MOEDA, "4", nSaldo, "2", .F., nSaldo } }
		If val(TRB->MOEDA) > 2
			nForaCols	:= VAL(TRB->MOEDA)-2
		Else                
			nForaCols	:= 0
		EndIf
			
		GravaLanc(aCTOxCTE[nMoedAtu][3]-1,cLote,cSubLote,cDoc,cLinha,cTipo,'01',cHP,cDebito,cCredito,;
			  cCustoDeb,cCustoCrd,cItemDeb,cItemCrd,cClVlDeb,cClVlCrd,0,cDescHP,;
			  TRB->TPSALDO,cSeqLan,3,.F.,aCols,cEmpAnt,cFilAnt,0,,,,,,.F.)
				  
		GravaLanc(aCTOxCTE[nMoedAtu][3]-1,cLote,cSubLote,cDoc,@cLinha,cTipo,TRB->MOEDA,cHP,cDebito,cCredito,;
			  cCustoDeb,cCustoCrd,cItemDeb,cItemCrd,cClVlDeb,cClVlCrd,0,cDescHP,;
			  TRB->TPSALDO,cSeqLan,3,.F.,aCols,cEmpAnt,cFilAnt,nForaCols,,,,,,.F.)						  				
	EndIf
		 
	END TRANSACTION

	nLinha := Val(cLinha)

	If !lMesmaLin .or. nExecLin >= 3
	 	nExecLin  := 1
		TRB->(dbSkip())
	Else
		nExecLin++
	EndIf
EndDo

If File(cArqIND1+OrdBagExt())
	Ferase(cArqIND1+OrdBagExt())
EndIf
If File(cArqIND2+OrdBagExt())
	Ferase(cArqIND2+OrdBagExt())
EndIf

RestArea(aSaveArea)

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CTB220GTRB³ Autor ³ Simone Mie Sato       ³ Data ³ 13.01.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifico os Saldos e Grava no Arquivo de Trabalho			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTB220GTRB()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBA220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION CTB220GTRB(cAlias,aCTOxCTE,aTpSaldos,oObj,lCusto,lItem,lClvl,lMoedaEsp,cMoeda,cModoSX2,lBat,oSelf,cArquivo)			

Local lObj := ValType(oObj) == "O"

Local nRecno	:=	0
Local nTotRegua	:= ((cAlias)->(Reccount()))
Local cConta 	:= SPACE(nTamCta)
Local cCusto 	:= SPACE(nTamCC)
Local cItem  	:= SPACE(nTamItem)
Local cClVl		:= SPACE(nTamClVl)

Local nMoedAtu	:= 1
Local cMoedAtu	:= "01"
Local nTpSldAtu	:= 1
Local cTpSldAtu	:= "1"

Local aSldAtu	:= {}
Local nDebTrb	:= 0 
Local nCrdTrb	:= 0
Local nTrbSlD	:= 0
Local nTrbSlC	:= 0
Local cKeyAtu	:= ""
              
Local lRpo1_1	:= Iif(GetRpoRelease() == "R1.1",.T.,.F.)              
                    
dbSelectArea(cAlias)
dbSetOrder(2)
If cModoSX2 == "C"
	cFilAlias :=  "  "
Else
	cFilAlias := xFilial(cAlias)
EndIf

//// FAZ O PROCESSAMENTO PARA TODAS AS MOEDAS
For nMoedAtu := 1 to Len(aCTOxCTE)

	If lMoedaEsp .And. cMoeda <> '01' .And. nMoedAtu == 1
		Loop
	EndIf

	cMoedAtu := aCTOxCTE[nMoedAtu][1]

	//// FAZ O PROCESSAMENTO PARA TODOS OS TIPOS DE SALDOS
	For nTpSldAtu := 1 to Len(aTpSaldos)
		cTpSldAtu := STRZERO(nTpSldAtu,1)

		If lObj
			oObj:SetRegua2(nTotRegua)			 								
		EndIf
		
		MsSeek(cFilAlias,.T.) //Procuro pela primeira conta a ser zerada
		While (cAlias)->(!Eof()) .And. (cAlias)->&(cAlias+"_FILIAL") == cFilAlias
		
			If !lBat   
				If lRpo1_1
					oSelf:IncRegua1()
				Else
					IncProc()
				EndIf	
			EndIf
		
			If cAlias == 'CTI'
				cChave := (cAlias)->(CTI_CONTA+CTI_CUSTO+CTI_ITEM+CTI_CLVL)
				cConta := (cAlias)->CTI_CONTA
				cCusto := (cAlias)->CTI_CUSTO
				cItem  := (cAlias)->CTI_ITEM
				cClVl  := (cAlias)->CTI_CLVL
			ElseIf cAlias == 'CT4'
				cChave := (cAlias)->(CT4_CONTA+CT4_CUSTO+CT4_ITEM)
				cConta := (cAlias)->CT4_CONTA
				cCusto := (cAlias)->CT4_CUSTO
				cItem  := (cAlias)->CT4_ITEM
			ElseIf cAlias == 'CT3'       
				cChave := (cAlias)->(CT3_CONTA+CT3_CUSTO)
				cConta := (cAlias)->CT3_CONTA
				cCusto := (cAlias)->CT3_CUSTO
			ElseIf cAlias == 'CT7'
				cChave := (cAlias)->CT7_CONTA
				cConta := (cAlias)->CT7_CONTA
			EndIf

			cNxtChav:= IncLast(alltrim(cChave))		/// DETERMINA A PROXIMA CHAVE DE PESQUISA COM O CODIGO DAS ENTIDADES
			 
			If cAlias == 'CTI'
				aSldAtu	:= SaldoCTI(cConta,cCusto,cItem,cClVL,aCTOxCTE[nMoedAtu][3]-1,cMoedAtu,cTpSldAtu,'CTBXFUN',.F.,,cFilAlias)			
			ElseIf cAlias == 'CT4'
				aSldAtu	:= SaldoCT4(cConta,cCusto,cItem,aCTOxCTE[nMoedAtu][3]-1,cMoedAtu,cTpSldAtu,'CTBXFUN',.F.,,cFilAlias)			
			ElseIf cAlias == 'CT3'
				aSldAtu	:= SaldoCT3(cConta,cCusto,aCTOxCTE[nMoedAtu][3]-1,cMoedAtu,cTpSldAtu,'CTBXFUN',.F.,,cFilAlias)				
			ElseIf cAlias == 'CT7'
				aSldAtu	:= SaldoCT7(cConta,aCTOxCTE[nMoedAtu][3]-1,cMoedAtu,cTpSldAtu,'CTBXFUN',.F.,,cFilAlias,cArquivo)
			EndIf			

			nTrbSlD := 0
			nTrbSlC := 0
			dbSelectArea("TRB")
			dbSetOrder(2)

			If (aSldAtu[4] <> 0 .or. aSldAtu[5] <> 0) //aSldAtu[1] <> 0						/// SE HOUVER SALDO
				If cAlias == "CT4" //.or. (cAlias == "CT3" .and. !lItem)
					If lClvl
						cKeyAtu := cTpSldAtu+cMoedAtu+"CTI"+cConta+cCusto+cItem
						If dbSeek(cKeyAtu,.F.)
							While TRB->(!Eof()) .and. cKeyAtu == TRB->(TPSALDO+MOEDA+IDENT+CONTA+CUSTO+ITEM)
								nTrbSlD += TRB->SALDOD
								nTrbSlC += TRB->SALDOC
								TRB->(dbSkip())
							EndDo					
						EndIf					
					EndIf
				ElseIf cAlias == "CT3" //.or. (cAlias == "CT7" .and. !lCusto)
					If lItem
						cKeyAtu := cTpSldAtu+cMoedAtu+"CT4"+cConta+cCusto
						If dbSeek(cKeyAtu,.F.)
							While TRB->(!Eof()) .and. cKeyAtu == TRB->(TPSALDO+MOEDA+IDENT+CONTA+CUSTO)
								nTrbSlD += TRB->SALDOD
								nTrbSlC += TRB->SALDOC
								TRB->(dbSkip())
							EndDo					
						EndIf
					EndIf

					/// SE NÃO LOCALIZOU CHAVE NO CT4 VERIFICA SE HÁ NO CTI
					If lClvl
						cKeyAtu := cTpSldAtu+cMoedAtu+"CTI"+cConta+cCusto
						If dbSeek(cKeyAtu,.F.)
							While TRB->(!Eof()) .and. cKeyAtu == TRB->(TPSALDO+MOEDA+IDENT+CONTA+CUSTO)
								nTrbSlD += TRB->SALDOD
								nTrbSlC += TRB->SALDOC
								TRB->(dbSkip())
							EndDo					
						EndIf										
					EndIf
				ElseIf cAlias == "CT7"				
					If lCusto
						cKeyAtu := cTpSldAtu+cMoedAtu+"CT3"+cConta
						If dbSeek(cKeyAtu,.F.)
							While TRB->(!Eof()) .and. cKeyAtu == TRB->(TPSALDO+MOEDA+IDENT+CONTA)
								nTrbSlD += TRB->SALDOD
								nTrbSlC += TRB->SALDOC
								TRB->(dbSkip())
							EndDo					
						EndIf
					EndIf
					/// SE NÃO LOCALIZOU CHAVE NO CT3 VERIFICA SE HÁ NO CT4
					If lItem
						cKeyAtu := cTpSldAtu+cMoedAtu+"CT4"+cConta
						If dbSeek(cKeyAtu,.F.)
							While TRB->(!Eof()) .and. cKeyAtu == TRB->(TPSALDO+MOEDA+IDENT+CONTA)
								nTrbSlD += TRB->SALDOD
								nTrbSlC += TRB->SALDOC
								TRB->(dbSkip())
							EndDo					
						EndIf
					EndIf
					
					/// SE NÃO LOCALIZOU CHAVE NO CT4 VERIFICA SE HÁ NO CTI
					If lClvl
						cKeyAtu := cTpSldAtu+cMoedAtu+"CTI"+cConta
						If dbSeek(cKeyAtu,.F.)
							While TRB->(!Eof()) .and. cKeyAtu == TRB->(TPSALDO+MOEDA+IDENT+CONTA)
								nTrbSlD += TRB->SALDOD
								nTrbSlC += TRB->SALDOC
								TRB->(dbSkip())
							EndDo					
						EndIf					
					EndIf
				EndIf

			EndIf
			
			nDebTrb := aSldAtu[4] - nTrbSlD
			nCrdTrb := aSldAtu[5] - nTrbSlC

			dbSelectArea("TRB")
			dbSetOrder(1)
			If (nDebTrb <> 0 .or. nCrdTrb <> 0) 
				If !dbSeek(cTpSldAtu+cMoedAtu+cConta+cCusto+cItem+cClvl+cAlias,.F.)
					dbSetOrder(2)
					RecLock("TRB",.T.)
					Field->TPSALDO	:= cTpSldAtu
					Field->MOEDA	:= cMoedAtu
					Field->CONTA	:= cConta
					Field->CUSTO	:= cCusto
					Field->ITEM		:= cItem
					Field->CLVL		:= cClVL
					Field->IDENT	:= cAlias
					Field->SALDOD	:= nDebTrb
					Field->SALDOC	:= nCrdTrb
					TRB->(MsUnlock())
				Else
					RecLock("TRB",.F.)					
					Field->SALDOD	+= nDebTrb
					Field->SALDOC	+= nCrdTrb
					TRB->(MsUnlock())					
				EndIf
			EndIf
	
			dbSelectArea(cAlias)
			(cAlias)->(MsSeek(cFilAlias+cNxtChav,.T.))		
		EndDo
	Next nTpSldAtu
Next nMoedAtu

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ctb220aEmp³ Autor  ³ Alice Y. Yamamoto       ³ Data 22.02.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Retorna as Empresas e as Tabelas a serem utilizadas        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ctb220aEmp(aEmpresas, cTabela)                            )³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³aEmpAux                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ ExpA1 = aEmpresas                                          ³±±
±±³           ³ ExpC1 = cTabela                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb220aEmp(aEmpresas, cTabela)
Local nCont
Local cEmp     := "  "
Local aEmpAux  := {}
Local cEmpAnt  := " "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ aEmpAux-> [n][1]-Empresas a serem consolidadas                          ³
//³           [n][2]-tabelas a serem consilidadas                           ³

//³          Ex: aEmpAux[1][1]- '01'                                        ³
//³          Ex: aEmpAux[1][2]- CT1010                                      ³
//³          Ex: aEmpAux[2][1]- '02'                                        ³
//³          Ex: aEmpAux[2][2]- CT1020                                      ³
//³          Ex: aEmpAux[3][1]- '04'                                        ³
//³          Ex: aEmpAux[3][2]- CT1030                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nCont :=1 to Len(aEmpresas)
	cEmp := If( !Empty(aEmpresas[nCont][1]) .and. aEmpresas[nCont][1] != cEmpAnt, aEmpresas[nCont][1], cEmpAnt )
	//Se a empresa for diferente ou se a Filial for Exclusiva
	aArq  := CTB220Share(cEmp, cTabela, aEmpresas, nCont)
    If cEmp != cEmpAnt
	    nPos  := 0
	    nPos  := Ascan(aEmpAux, {|x|Alltrim (Upper(x[2])) == Alltrim(Upper(aArq[2]))})
		// se a tabela não existir em empresas anteriores ou se a empresas for exclusiva e nao achou em ampresas anteriores
		If nPos = 0 .or. ( !aArq[1] .and. nPos <> 0 )
			Aadd( aEmpAux, {cEmp, aArq[2]} )
		EndIf
	EndIf
	cEmpAnt := cEmp
Next nCont

Return (aEmpAux)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ctb220Array³ Autor  ³ Alice Y. Yamamoto       ³ Data 22.02.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Retorna as Empresas e as filiais utilizadas                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ctb220Array(aEmpresas, cTabela)                            )³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³cArray                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ ExpA1 = aEmpresas                                           ³±±
±±³           ³ ExpC1 = cTabela                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb220Array(aEmpresas, cTabela)
Local nCont, nCont1
Local cEmp     := "  "
Local cArray   := ""
Local cEmpAtu  := " "
Local aArq     := {}
Local cFilAux  := ''
Local cLayOut  := FWSM0Layout()
Local lGestao  := .F.

If Len(Alltrim(cLayOut)) == 0 .or. Len(CT2->CT2_FILIAL) == 2
	lGestao := .F.
Else
	lGestao := .T.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ cArray ->#E1F1F2F3Fn#E2F1F2F3Fn#EnF1Fn, onde E - Empresas, F - Filiais  ³
//³          Ex: #0101020304#02  #03010204                                  ³
//³ aArq [1]-> .T. - Compatilhado -                                         ³
//³            .F. - Exclusivo    -                                         ³
//³ aArq [2]-> Tabela gravada no SX2                                        ³
//³ aArq [3]-> Filial da tabela aArq[2]  -- SOMENTE com GESTAO              ³
//³ Obs: o conteudo de aArq[3] eh utilizado somente com GEstao              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cEmpAtu := ""
cArray  := ""
For nCont := 1 to Len(aEmpresas)
	cEmp := If( !Empty(aEmpresas[nCont][1]), aEmpresas[nCont][1], cEmpAtu)
	If cEmp != cEmpAtu
		cArray += "#"+cEmp //Acrescenta Empresa
		cFilAux  := ''
	EndIf
	aArq  := CTB220Share(cEmp, cTabela, aEmpresas, nCont)
	If lGestao
		If cFilAux != aArq[3]
			cArray += IIf(aArq[1], Space(len(aEmpresas[nCont][2])), aArq[3])  // acrescenta a Filial
		EndIf
	  	cFilAux := aArq[3]
	Else
		cArray += IIf(aArq[1], Space(len(aEmpresas[nCont][2])), aEmpresas[nCont][2]) //acrecenta filial
	EndIf
	//Se filial compartilhado vou pra proxima empresa
	If aArq[1]
		nCont1 := nCont+1
		For nCont1 := nCont1 to Len( aEmpresas)
		    nCont := nCont1
			If !Empty(aEmpresas[nCont1][1]) .and. aEmpresas[ncont1][1] != cEmp // proxima empresa
				nCont := nCont - 1
				Exit
			Endif
		Next
	EndIf
  	cEmpAtu := cEmp
Next nCont
cArray+= "#"
Return(cArray)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ctb220SalIni³ Autor  ³ Alice Y. Yamamoto       ³ Data 22.02.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Gera lanctos de slds iniciais para o CTI                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ctb220SalIni(aEmpresas, cTabAlias)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ ExpA1 = aEmpresas                                            ³±±
±±³           ³ ExpC1 = cTabAlias                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb220SalIni(aEmpresas, cTabAlias, cLote, cDoc)
Local aArea := GetArea()
Local nCont
Local cEmp     := ""
Local aEmpAux  := {}
Local cArray   := ""
Local lRet     := .t.
Local aResult
Local cTpSaldo := Trim(mv_par07)
Local cData    := Dtos(mv_par02-1)
Local lMoedaEsp:= Iif(mv_par05 == 2,"1","0")
Local cMoeda   := IIf(lMoedaEsp == "1", Alltrim(mv_par06), "00")
Local cSubLote := Trim(mv_par10)
Local cProc
Local cProcName
Local cTabela    // Tabela que tera o saldo inicial gerado ( CTI/CT4/CT3/CT7 )
Local cCT2Dest
Local cCTFDest

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Buscar a Tabela CT2 onde os saldos iniciais serao gerados    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX2")
DbSetOrder(1)
If DbSeek("CT2")
	cCT2Dest := Trim(X2_ARQUIVO)
EndIf
dbSelectArea("SX2")
DbSetOrder(1)
If DbSeek("CTF")
	cCTFDest := Trim(X2_ARQUIVO)
EndIf

If cTabAlias = "CTI"
	cProcName := "CTB220CTI"
EndIf
If cTabAlias = "CT4"
	cProcName := "CTB220CT4"
EndIf
If cTabAlias = "CT3"
	cProcName := "CTB220CT3"
EndIf
If cTabAlias = "CT7"
	cProcName := "CTB220CT7"
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ aEmpAux-> [n][1]-Empresas a serem consolidadas                          ³
//³           [n][2]-tabelas a serem consilidadas                           ³
//³          Ex: aEmpAux[1][1]- '01'                                        ³
//³          Ex: aEmpAux[1][2]- CTI010                                      ³
//³          Ex: aEmpAux[2][1]- '02'                                        ³
//³          Ex: aEmpAux[2][2]- CTI020                                      ³
//³          Ex: aEmpAux[3][1]- '04'                                        ³
//³          Ex: aEmpAux[3][2]- CTI030                                      ³
//³ cArray ->#E1F1F2F3Fn#E2F1F2F3Fn#EnF1Fn, onde E - Empresas, F - Filiais  ³
//³          Ex: #0101020304#02  #03010204                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEmpAux  := Ctb220aEmp(aEmpresas, cTabAlias)
cArray   := Ctb220Array(aEmpresas, cTabAlias)
For nCont := 1 to Len(aEmpAux)
	cEmp   := Trim(aEmpAux[nCont][1])
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criar procedure a cada vez que mudar a empresa                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTabAlias = "CTI"
		cTabela := aEmpAux[nCont][2]
		cProc := Ctb220CTI(cEmp, cCT2Dest, cCTFDest, cTabela, cArray )
		If TCSPExist( cProcName+"_"+cEmpAnt )
			cRet := TcSqlExec("DROP PROCEDURE "+cProcName+"_"+cEmpAnt)
			If cRet <> 0 
				If !__lBlind
					MsgAlert(STR0019+" "+cProcName+"_"+cEmpAnt)  //'Erro na exclusao da procedure'
				Else
					ConoutR(STR0019+" "+cProcName+"_"+cEmpAnt)  //'Erro na exclusao da procedure'
				EndIf
				Return .f.
			EndIf
		EndIf
	   cRet := TcSqlExec(cProc)
	   If cRet < 0
	   		If !__lBlind
	   			MsgAlert(STR0021+" "+cProcName+"_"+cEmpAnt)  //'Erro na criacao da procedure'
			Else
				ConoutR(STR0021+" "+cProcName+"_"+cEmpAnt)  //'Erro na criacao da procedure'
		   	EndIf
			Return .f.
		EndIf
	   aResult := TCSPExec( xProcedures(cProcName), cEmp, cFilAnt, cTpSaldo, cData, lMoedaEsp,;
	   															cMoeda,  cLote, cSubLote, cDoc, nMAX_LINHA)
		If Empty(aResult)
			If !__lBlind
				MsgAlert(STR0017+" "+cProcName+"_"+cEmpAnt)  //'Erro na chamada do processo'
			Else
				ConoutR(STR0017+" "+cProcName+"_"+cEmpAnt)  //'Erro na chamada do processo'
			EndIf
			Return .f.
		EndIf
		If aResult[3] = 1
		   cLote := Substr(aResult[1],1,6)
			cDoc  := Soma1(aResult[2])
		EndIf
		If TCSPExist( cProcName+"_"+cEmpAnt )
			cRet := TcSqlExec("DROP PROCEDURE "+cProcName+"_"+cEmpAnt)
			If cRet <> 0 
				If !__lBlind
					MsgAlert(STR0019+" "+cProcName+"_"+cEmpAnt)  //'Erro na exclusao da procedure'
				Else
					ConoutR(STR0019+" "+cProcName+"_"+cEmpAnt)  //'Erro na exclusao da procedure'
				EndIf
				Return .f.
			EndIf
		EndIf
	Endif
	If cTabAlias = "CT4"
		cTabela := aEmpAux[nCont][2]
		cProc := Ctb220CT4(cEmp, cCT2Dest, cCTFDest, cTabela, aEmpAux, cArray )
		If TCSPExist( cProcName+"_"+cEmpAnt )
			cRet := TcSqlExec("DROP PROCEDURE "+cProcName+"_"+cEmpAnt)
			If cRet <> 0 
				If !__lBlind
					MsgAlert(STR0019+" "+cProcName+"_"+cEmpAnt)  //'Erro na exclusao da procedure'
				Else
					ConoutR(STR0019+" "+cProcName+"_"+cEmpAnt)  //'Erro na exclusao da procedure'
				EndIf
				Return .f.
			EndIf
		EndIf
	   cRet := TcSqlExec(cProc)
	   If cRet < 0
	   		If !__lBlind
	   			MsgAlert(STR0021+" "+cProcName+"_"+cEmpAnt)  //'Erro na criacao da procedure'
	   		Else
				ConoutR(STR0021+" "+cProcName+"_"+cEmpAnt)  //'Erro na exclusao da procedure'
	   		EndIf
			Return .f.
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chamo a procedure para cada filial da empresa                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	   aResult := TCSPExec( xProcedures(cProcName), cEmp, cFilAnt, cTpSaldo, cData, lMoedaEsp,;
	   															cMoeda,  cLote, cSubLote, cDoc, nMAX_LINHA)
		If Empty(aResult)
			If !__lBlind
				MsgAlert(STR0017+" "+cProcName+"_"+cEmpAnt)  //'Erro na chamada do processo'
	   		Else
				ConoutR(STR0017+" "+cProcName+"_"+cEmpAnt)  //'Erro na exclusao da procedure'
			EndIf
			Return .f.
		EndIf
		If aResult[3] = 1
		   cLote := Substr(aResult[1],1,6)
			cDoc  := Soma1(aResult[2])
		EndIf
		If TCSPExist( cProcName+"_"+cEmpAnt )
			cRet := TcSqlExec("DROP PROCEDURE "+cProcName+"_"+cEmpAnt)
			If cRet <> 0
				If !__lBlind
					MsgAlert(STR0019+" "+cProcName+"_"+cEmpAnt)  //'Erro na exclusao da procedure'
				Else
					ConoutR(STR0019+" "+cProcName+"_"+cEmpAnt)  //'Erro na exclusao da procedure'
				EndIf
				Return .f.
			EndIf
		EndIf
	Endif
	If cTabAlias = "CT3"
		cTabela := aEmpAux[nCont][2]
		cProc := Ctb220CT3(cEmp, cCT2Dest, cCTFDest, cTabela, aEmpAux, cArray  )
		If TCSPExist( cProcName+"_"+cEmpAnt )
			cRet := TcSqlExec("DROP PROCEDURE "+cProcName+"_"+cEmpAnt)
			If cRet <> 0 
				If !__lBlind
					MsgAlert(STR0019+" "+cProcName+"_"+cEmpAnt)  //'Erro na exclusao da procedure'
				Else
					ConoutR(STR0019+" "+cProcName+"_"+cEmpAnt)  //'Erro na exclusao da procedure'
				EndIf
				lRet := .f.
			EndIf
		EndIf
	   cRet := TcSqlExec(cProc)
	   If cRet < 0
	   		If !__lBlind
	   			MsgAlert(STR0021+" "+cProcName+"_"+cEmpAnt)  //'Erro na criacao da procedure'
			Else
				ConoutR(STR0021+" "+cProcName+"_"+cEmpAnt)  //'Erro na exclusao da procedure'
	   		EndIf
			lRet := .f.
		EndIf
	   aResult := TCSPExec( xProcedures(cProcName), cEmp, cFilAnt, cTpSaldo, cData, lMoedaEsp,;
	   															cMoeda,  cLote, cSubLote, cDoc, nMAX_LINHA)
		If Empty(aResult)
			If !__lBlind
				MsgAlert(STR0017+" "+cProcName+"_"+cEmpAnt)  //'Erro na chamada do processo'
			Else
				ConoutR(STR0017+" "+cProcName+"_"+cEmpAnt) 
			EndIf
			lRet := .f.
		EndIf
		If aResult[3] = 1
		   cLote := Substr(aResult[1],1,6)
			cDoc  := Soma1(aResult[2])
		EndIf
		If TCSPExist( cProcName+"_"+cEmpAnt )
			cRet := TcSqlExec("DROP PROCEDURE "+cProcName+"_"+cEmpAnt)
			If cRet <> 0
				If !__lBlind
					MsgAlert(STR0019+" "+cProcName+"_"+cEmpAnt)  //'Erro na exclusao da procedure'
				Else
					ConoutR(STR0019+" "+cProcName+"_"+cEmpAnt) 
				EndIf
				Return .f.
			EndIf
		EndIf
	Endif
	If cTabAlias = "CT7"
		cTabela := aEmpAux[nCont][2]
		cProc := Ctb220CT7(cEmp, cCT2Dest, cCTFDest, cTabela, aEmpAux, cArray )
		If TCSPExist( cProcName+"_"+cEmpAnt )
			cRet := TcSqlExec("DROP PROCEDURE "+cProcName+"_"+cEmpAnt)
			If cRet <> 0 
				If !__lBlind
					MsgAlert(STR0019+" "+cProcName+"_"+cEmpAnt)  //'Erro na exclusao da procedure'
				Else
					ConoutR(STR0019+" "+cProcName+"_"+cEmpAnt) 
				EndIf
				lRet := .f.
			EndIf
		EndIf
	   cRet := TcSqlExec(cProc)
	   If cRet < 0
	   		If !__lBlind
		   		MsgAlert(STR0021+" "+cProcName+"_"+cEmpAnt)  //'Erro na criacao da procedure'
		  	Else
		   		ConoutR(STR0021+" "+cProcName+"_"+cEmpAnt)  //'Erro na criacao da procedure'
		  	EndIf
			lRet := .f.
		EndIf
	   aResult := TCSPExec( xProcedures(cProcName), cEmp, cFilAnt, cTpSaldo, cData, lMoedaEsp,;
	   															cMoeda,  cLote, cSubLote, cDoc, nMAX_LINHA)
		If Empty(aResult) .or. ( aResult == nil )
			If !__lBlind
				MsgAlert(STR0017+" "+cProcName+"_"+cEmpAnt)  //'Erro na chamada do processo'
		  	Else
		   		ConoutR(STR0017+" "+cProcName+"_"+cEmpAnt)  //'Erro na criacao da procedure'
			EndIf
			lRet := .f.
		EndIf
		If aResult[3] = 1
		   cLote := Substr(aResult[1],1,6)
			cDoc  := Soma1(aResult[2])
		EndIf
		If TCSPExist( cProcName+"_"+cEmpAnt )
			cRet := TcSqlExec("DROP PROCEDURE "+cProcName+"_"+cEmpAnt)
			If cRet <> 0 
				If !__lBlind
					MsgAlert(STR0019+" "+cProcName+"_"+cEmpAnt)  //'Erro na exclusao da procedure'
			  	Else
			   		ConoutR(STR0019+" "+cProcName+"_"+cEmpAnt)  //'Erro na criacao da procedure'
				EndIf
				Return .f.
			EndIf
		EndIf
	Endif
Next nCont

RestArea(aArea)
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ctb220CTI  ³ Autor  ³ Alice Y. Yamamoto       ³ Data 23.02.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Cria procedure p geracao de lactos de saldos inciais do CTI ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ctb220CTI(cEmp, cCT2Dest, cCTFDest, cTabela )               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³cQuery -> procedure de geracao de lactos de slds iniciais CTI³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ ExpC1 = cEmp    - empresa que tera os dados consolidados    ³±±
±±³           ³ ExpC2 = cCT2Dest- CT2Destino. Onde os dados consolidados    ³±±
±±³           ³ ExpC3 = cCTFDest- CTF destino.                              ³±±
±±³           ³ ExpC4 = cTabela - Tabela (CTI) q terao os dados consolidados³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb220CTI(cEmp, cCT2Dest, cCTFDest, cTabela, cArray)
Local cParam   :=""
Local cDeclare :=""
Local cCorpo   :=""
Local cQuery   :=""
Local aCampos  :=CT2->(DbStruct())
Local nPos
Local cINAux
Local cFiliais
Local iTamLinha := 0
Local cCTB020    := IIF(FindFunction("GetSPName"), GetSPName("CTB020","03"), "CTB020")
Local cXFILIAL  :=  xProcedure( IIF(Alltrim(cCTB020) = "CTB020_03", "XFILIAL_03", "XFILIAL" ))
Local cMSSTRZERO:=  IIF(Alltrim(cCTB020) = "CTB020_03", "MSSTRZERO_03"+"_"+cEmpAnt, "MSSTRZERO")
Local cMSSOMA1  :=  IIF(Alltrim(cCTB020) = "CTB020_03", "MSSOMA1_03"+"_"+cEmpAnt, "MSSOMA1")

cINAux   := "#"+cEmp
cFiliais := CTB220FilIn(cInAux, cArray)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure =>cQuery = cParam+cDeclare+cCorpo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametros de entrada - cParam                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cParam := " Create Procedure CTB220CTI_"+cEmpAnt+CRLF
cParam += "(" +CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_EMPORI" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_EMPORI       "+cTipo+CRLF  // empresa ORIGEM DOS LANCAMENTOS
cParam += "  @IN_FILIALDEST   Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )," +CRLF  // filial destino sm0->m0_codfil
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_TPSALD" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_TPSALDO      "+cTipo+CRLF
cParam += "  @IN_DATA         Char( 08 )," +CRLF
cParam += "  @IN_LMOEDAESP    Char( 01 )," +CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_MOEDLC" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_MOEDA        "+cTipo +CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_LOTE" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_LOTE         "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_SBLOTE" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_SUBLOTE      "+cTipo +CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_DOC" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_DOC          "+cTipo+CRLF
cParam += "  @IN_MAXLINHA     Integer," +CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_LOTE" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cParam += "  @OUT_LOTE       "+cTipo+" OutPut," +CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_DOC" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cParam += "  @OUT_DOC         "+cTipo+" OutPut, " +CRLF
cParam += "  @OUT_CONT        Integer OutPut " +CRLF
cParam += ")"+CRLF
cParam += "as "+CRLF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaracao de variaveis da Procedure - cDeclare                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cDeclare := "Declare @cFilial_CT2 Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )" +CRLF
cDeclare += "Declare @cFilial_CTF Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )" +CRLF
cDeclare += "Declare @cFilial_CTI Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )" +CRLF
cDeclare += "Declare @cFilAnt     Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )" +CRLF
cDeclare += "Declare @cData       Char( 08 )" +CRLF
cDeclare += "Declare @cDataAnt    Char( 08 )" +CRLF
cDeclare += "Declare @cAux1       Char( 01 )" +CRLF
cDeclare += "Declare @cAux        Char( 03 )" +CRLF
cDeclare += "Declare @lPrim       Char( 01 )" +CRLF
cDeclare += "Declare @cDc         Char( 01 )" +CRLF
cDeclare += "Declare @cManual     Char( 01 )" +CRLF
cDeclare += "Declare @cRotina     VarChar( 10 )" +CRLF
cDeclare += "Declare @cAglut      Char( 01 )" +CRLF
cDeclare += "Declare @cCrConv     Char( 01 )" +CRLF
cDeclare += "Declare @iRecno      integer" +CRLF
cDeclare += "Declare @iRecnoCTF   integer" +CRLF
cDeclare += "Declare @iMaxLinha   integer" +CRLF
cDeclare += "Declare @iLinha      integer" +CRLF
cDeclare += "Declare @iAux        integer" +CRLF
cDeclare += "Declare @iContador   integer" +CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_SBLOTE" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cSubLote    "+cTipo+CRLF
/* Crio com tamanho das variaveis de acordo com a estrutura do CT2*/
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_HIST" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cHist      "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_SEQHIS" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cSeqHis    "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_SEQLAN" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cSeqLan    "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_DOC" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cDoc       "+ cTipo+CRLF
cDeclare += "Declare @cDocAux    "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_LOTE" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cLote      "+ cTipo+CRLF
cDeclare += "Declare @cLoteAux   "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_DEBITO" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cConta     "+ cTipo+CRLF
cDeclare += "Declare @cContaDeb  "+ cTipo+CRLF
cDeclare += "Declare @cContaCrd  "+ cTipo+CRLF
cDeclare += "Declare @cContaAnt  "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_CCD" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cCusto     "+ cTipo+CRLF
cDeclare += "Declare @cCustoDeb  "+ cTipo+CRLF
cDeclare += "Declare @cCustoCrd  "+ cTipo+CRLF
cDeclare += "Declare @cCustoAnt  "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_ITEMD" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cItem      "+ cTipo+CRLF
cDeclare += "Declare @cItemDeb   "+ cTipo+CRLF
cDeclare += "Declare @cItemCrd   "+ cTipo+CRLF
cDeclare += "Declare @cItemAnt   "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_CLVLDB" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cClvl      "+ cTipo+CRLF
cDeclare += "Declare @cClvlDeb   "+ cTipo+CRLF
cDeclare += "Declare @cClvlCrd   "+ cTipo+CRLF
cDeclare += "Declare @cClvlAnt   "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_MOEDLC" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cMoeda     "+ cTipo+CRLF
cDeclare += "Declare @cMoeda1    "+ cTipo+CRLF
cDeclare += "Declare @cMoedaAnt  "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_LINHA" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
iTamLinha := aCampos[nPos][3]
cDeclare += "Declare @cLinha     "+ cTipo+CRLF
cDeclare += "Declare @cLinhaAux  "+ cTipo+CRLF
cDeclare += "Declare @nValor     Float"+CRLF
cDeclare += "Declare @nValor1    Float"+CRLF
cDeclare += "Declare @nAtuDeb    Float"+CRLF
cDeclare += "Declare @nAtuCrd    Float"+CRLF
cDeclare += "Declare @iLinha1    Integer"+CRLF
cDeclare += "Declare @lCriaLinha Char(01)"+CRLF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Corpo da Procedure                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCorpo := "begin"+CRLF
cCorpo += "   Select @cLote     = @IN_LOTE"+CRLF
cCorpo += "   Select @cSubLote  = @IN_SUBLOTE"+CRLF
cCorpo += "   Select @cDoc      = @IN_DOC"+CRLF
cCorpo += "   Select @iRecno    = 0"+CRLF
cCorpo += "   Select @iRecnoCTF = 0"+CRLF
cCorpo += "   Select @iLinha    = 1"+CRLF
cCorpo += "   Select @iContador = 0"+CRLF
cCorpo += "   Select @cLinha    = '"+StrZero(0, iTamLinha)+"'"+CRLF
cCorpo += "   Select @cLinhaAux = '"+StrZero(0, iTamLinha)+"'"+CRLF
cCorpo += "   Select @cAux1     = '0'"+CRLF
cCorpo += "   select @cMoedaAnt = ' '"+CRLF
cCorpo += "   select @cDataAnt  = ' '"+CRLF
cCorpo += "   select @cContaAnt = ' '"+CRLF
cCorpo += "   select @cCustoAnt = ' '"+CRLF
cCorpo += "   select @cItemAnt  = ' '"+CRLF
cCorpo += "   select @cClvlAnt  = ' '"+CRLF
cCorpo += "   select @lPrim     = '1'"+CRLF
cCorpo += "   Select @cHist     = 'Saldo Inicial'"+CRLF
cCorpo += "   Select @cManual   = '1'"+CRLF
cCorpo += "   Select @cRotina   = 'CTBA101'"+CRLF
cCorpo += "   Select @cAglut    = '2'"+CRLF
cCorpo += "   Select @cSeqHis   = '001'"+CRLF
cCorpo += "   Select @cSeqLan   = ''"+CRLF
cCorpo += "   Select @cCrConv   = '4'"+CRLF
cCorpo += "   Select @iMaxLinha = @IN_MAXLINHA"+CRLF
cCorpo += "   select @nValor    = 0"+CRLF
cCorpo += "   Select @iAux      = 0"+CRLF
cCorpo += "   Select @OUT_LOTE  = ''"+CRLF
cCorpo += "   select @OUT_DOC   = ''"+CRLF
cCorpo += "   select @OUT_CONT  = @iContador"+CRLF
cCorpo += "   "+CRLF
cCorpo += "   select @cAux      = 'CT2'"+CRLF
cCorpo += "   exec "+cXFILIAL+" @cAux, @IN_FILIALDEST, @cFilial_CT2 OutPut"+CRLF
cCorpo += "   select @cAux      = 'CTF'"+CRLF
cCorpo += "   exec "+cXFILIAL+" @cAux, @IN_FILIALDEST, @cFilial_CTF OutPut"+CRLF
cCorpo += "   "+CRLF
cCorpo += "   Declare CUR_CTB220CTI insensitive cursor  for"+CRLF
cCorpo += "   Select CTI_FILIAL, CTI_MOEDA, CTI_DATA, CTI_CONTA, CTI_CUSTO, CTI_ITEM, CTI_CLVL, CTI_ATUDEB,CTI_ATUCRD"+CRLF
cCorpo += "     From "+cTabela+" A"+CRLF
cCorpo += "    Where D_E_L_E_T_ = ' '"+CRLF
If Substr(cFiliais,3,1) = " " 
	cCorpo += "        and CTI_FILIAL = '  '"+CRLF 
Else
	cCorpo += "        and CTI_FILIAL IN "+cFiliais+CRLF
EndIf
// PASSO1
cCorpo += "      and CTI_DATA  <= @IN_DATA"+CRLF
cCorpo += "      and CTI_TPSALD = @IN_TPSALDO"+CRLF
cCorpo += "      and CTI_LP    != 'S'"+CRLF
cCorpo += "      and ( (CTI_MOEDA  = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP = '0' )"+CRLF
cCorpo += "      and CTI_DATA   =( Select Max(CTI_DATA) From "+cTabela+CRLF
cCorpo += "                         Where D_E_L_E_T_ = ' '"+CRLF
cCorpo += "                           and CTI_FILIAL = A.CTI_FILIAL"+CRLF
cCorpo += "                           and CTI_DATA  <= @IN_DATA"+CRLF
cCorpo += "                           and CTI_TPSALD = @IN_TPSALDO"+CRLF
cCorpo += "                           and CTI_CONTA  = A.CTI_CONTA"+CRLF
cCorpo += "                           and CTI_CUSTO  = A.CTI_CUSTO"+CRLF
cCorpo += "                           and CTI_ITEM   = A.CTI_ITEM"+CRLF
cCorpo += "                           and CTI_CLVL   = A.CTI_CLVL"+CRLF
cCorpo += "                           and CTI_LP    != 'S'"+CRLF
cCorpo += "                           and CTI_MOEDA  = A.CTI_MOEDA )"+CRLF
cCorpo += "   Order By 1, 4, 5, 6, 7, 3, 2"+CRLF
cCorpo += "   For read only"+CRLF
cCorpo += "   Open CUR_CTB220CTI"+CRLF
cCorpo += "   Fetch CUR_CTB220CTI into @cFilial_CTI, @cMoeda, @cData, @cConta, @cCusto, @cItem, @cClvl, @nAtuDeb, @nAtuCrd"+CRLF
cCorpo += "   "+CRLF
cCorpo += "   While ( @@fetch_status = 0 ) begin"+CRLF
/* ---------------------------------------------------------------------------------------
   Valor, ct2_dc, cta débito e credito  a Gravar
   --------------------------------------------------------------------------------------- */
cCorpo += "      Select @nValor = @nAtuCrd - @nAtuDeb"+CRLF
cCorpo += "      select @iLinha1 = 1"+CRLF
      /*   @lCrialinha = '1' gerar CT2 */
cCorpo += "      select @lCriaLinha = '1'"+CRLF
cCorpo += "      While @iLinha1 < 3 begin"+CRLF
cCorpo += "         If ( Round(@nAtuCrd, 2)  = Round(@nAtuDeb, 2) ) and ( Round(@nAtuCrd, 2) != 0 or Round(@nAtuDeb, 2) != 0 ) begin"+CRLF
cCorpo += "            If @iLinha1 = 1 begin"+CRLF
cCorpo += "               Select @nValor = @nAtuCrd"+CRLF
cCorpo += "               select @iLinha1 = 2"+CRLF
cCorpo += "            end else begin"+CRLF
cCorpo += "               If @iLinha1 = 2 begin"+CRLF
cCorpo += "                  Select @nValor = ( 0 - @nAtuDeb )"+CRLF
cCorpo += "                  select @iLinha1 = 3"+CRLF
cCorpo += "               End"+CRLF
cCorpo += "            End"+CRLF
  /*  gerar PROXIMA linha  */
cCorpo += "            select @lPrim = '1'"+CRLF
cCorpo += "            select @lCriaLinha = '1'"+CRLF
cCorpo += "         end else begin"+CRLF
cCorpo += "            If Round(@nValor, 2) != 0 begin"+CRLF
cCorpo += "               select @lCriaLinha = '1'"+CRLF
cCorpo += "            end else begin"+CRLF
cCorpo += "               select @lCriaLinha = '0'"+CRLF
cCorpo += "            end"+CRLF
cCorpo += "            select @iLinha1 = 3"+CRLF
cCorpo += "         end"+CRLF
cCorpo += "         If @lCriaLinha = '1' begin"+CRLF
cCorpo += "            select @iContador = 1"+CRLF   
cCorpo += "            If ( @cFilial_CTI != @cFilAnt and (@cFilAnt is not null) ) begin"+CRLF   
cCorpo += "               If @cDoc = '999999' begin"+CRLF   
cCorpo += "                  select @cAux1     = '0'"+CRLF   
cCorpo += "                  select @cLoteAux  = @cLote"+CRLF   
cCorpo += "                  Exec "+cMSSOMA1+" @cLoteAux, @cAux1, @cLote OutPut"+CRLF   
cCorpo += "                  select @cDoc = '000000'"+CRLF   
cCorpo += "               End"+CRLF   
cCorpo += "               select @iLinha = 1"+CRLF   
cCorpo += "               select @iAux   = Len( @cLinha )"+CRLF   
cCorpo += "               exec "+cMSSTRZERO+" @iLinha, @iAux, @cLinha output"+CRLF   
cCorpo += "               select @cAux1     = '0'"+CRLF   
cCorpo += "               select @cDocAux   = @cDoc"+CRLF   
cCorpo += "               Exec "+cMSSOMA1+" @cDocAux, @cAux1, @cDoc OutPut"+CRLF   
cCorpo += "            End else begin"+CRLF   
cCorpo += "               If @IN_LMOEDAESP = '1' begin"+CRLF
cCorpo += "                  If @iLinha = @iMaxLinha begin"+CRLF
cCorpo += "                     If @cDoc = '999999' begin"+CRLF
cCorpo += "                        select @cAux1     = '0'"+CRLF
cCorpo += "                        select @cLoteAux  = @cLote"+CRLF
cCorpo += "                        Exec "+cMSSOMA1+" @cLoteAux, @cAux1, @cLote OutPut"+CRLF
cCorpo += "                        select @cDoc = '000000'"+CRLF
cCorpo += "                     End"+CRLF
cCorpo += "                     select @iLinha = 1"+CRLF
cCorpo += "                     select @iAux   = Len( @cLinha )"+CRLF
cCorpo += "                     exec "+cMSSTRZERO+" @iLinha, @iAux, @cLinha output"+CRLF
cCorpo += "                     select @cDocAux   = @cDoc"+CRLF
cCorpo += "                     Exec "+cMSSOMA1+" @cDocAux, @cAux1, @cDoc OutPut"+CRLF
cCorpo += "                  end else begin"+CRLF
cCorpo += "                     select @cAux1     = '0'"+CRLF
cCorpo += "                     select @cLinhaAux = @cLinha"+CRLF
cCorpo += "                     Exec "+cMSSOMA1+" @cLinhaAux, @cAux1, @cLinha OutPut"+CRLF
cCorpo += "                     select @iLinha = @iLinha + 1"+CRLF
cCorpo += "                  End"+CRLF
cCorpo += "               End else begin"+CRLF
/* ---------------------------------------------------------------------------------------
   Qdo a moeda nao e'especifica gero a proxima linha somente qdo a moeda for diferente
   --------------------------------------------------------------------------------------- */
cCorpo += "                  If ( @cDataAnt != @cData or @cContaAnt != @cConta or @cCustoAnt != @cCusto or"+CRLF
cCorpo += "                     @cItemAnt != @cItem or @cClvlAnt  != @cClvl ) or @lPrim  = '1' begin"+CRLF
cCorpo += "                     select @lPrim = '0'"+CRLF
cCorpo += "                     If @iLinha = @iMaxLinha begin"+CRLF
cCorpo += "                        If @cDoc = '999999' begin"+CRLF
cCorpo += "                           select @cAux1     = '0'"+CRLF
cCorpo += "                           select @cLoteAux  = @cLote"+CRLF
cCorpo += "                           Exec "+cMSSOMA1+" @cLoteAux, @cAux1, @cLote OutPut"+CRLF
cCorpo += "                           select @cDoc = '000000'"+CRLF
cCorpo += "                        End"+CRLF
cCorpo += "                        select @iLinha = 1"+CRLF
cCorpo += "                        select @iAux   = Len( @cLinha )"+CRLF
cCorpo += "                        exec "+cMSSTRZERO+" @iLinha, @iAux, @cLinha output"+CRLF
cCorpo += "                        select @cDocAux   = @cDoc"+CRLF
cCorpo += "                        Exec "+cMSSOMA1+" @cDocAux, @cAux1, @cDoc OutPut"+CRLF
cCorpo += "                     end else begin"+CRLF
cCorpo += "                        select @cAux1     = '0'"+CRLF
cCorpo += "                        select @cLinhaAux = @cLinha"+CRLF
cCorpo += "                        Exec "+cMSSOMA1+" @cLinhaAux, @cAux1, @cLinha OutPut"+CRLF
cCorpo += "                        select @iLinha = @iLinha + 1"+CRLF
cCorpo += "                     End"+CRLF
cCorpo += "                  End"+CRLF
cCorpo += "               End"+CRLF
cCorpo += "            End"+CRLF
cCorpo += "            Select @cSeqLan = @cLinha"+CRLF
cCorpo += "            If @nValor < 0 begin"+CRLF
/* ---------------------------------------------
   Lanca a Débito
   --------------------------------------------- */
cCorpo += "               Select @cDc = '1'"+CRLF
cCorpo += "               Select @cContaDeb = @cConta"+CRLF
cCorpo += "               Select @cContaCrd = ' '"+CRLF
cCorpo += "               Select @cCustoDeb = @cCusto"+CRLF
cCorpo += "               Select @cCustoCrd = ' '"+CRLF
cCorpo += "               Select @cItemDeb  = @cItem"+CRLF
cCorpo += "               Select @cItemCrd  = ' '"+CRLF
cCorpo += "               Select @cClvlDeb  = @cClvl"+CRLF
cCorpo += "               Select @cClvlCrd  = ' '"+CRLF
cCorpo += "               Select @nValor    = @nValor * ( -1 )"+CRLF
cCorpo += "            end else begin"+CRLF
/* ---------------------------------------------
   Lanca a Credito
   --------------------------------------------- */
cCorpo += "               Select @cDc = '2'"+CRLF
cCorpo += "               Select @cContaDeb = ' '"+CRLF
cCorpo += "               Select @cContaCrd = @cConta"+CRLF
cCorpo += "               Select @cCustoDeb = ' '"+CRLF
cCorpo += "               Select @cCustoCrd = @cCusto"+CRLF
cCorpo += "               Select @cItemDeb  = ' '"+CRLF
cCorpo += "               Select @cItemCrd  = @cItem"+CRLF
cCorpo += "               Select @cClvlDeb  = ' '"+CRLF
cCorpo += "               Select @cClvlCrd  = @cClvl"+CRLF
cCorpo += "            end"+CRLF
/* insercao na tabela destino CT2  */
/* ----------------------------------------------------------------------------
         Atualizao CTF
   ---------------------------------------------------------------------------- */
cCorpo += "            Select @iRecnoCTF = R_E_C_N_O_"+CRLF
cCorpo += "              From "+cCTFDest+CRLF
cCorpo += "             Where CTF_FILIAL = @cFilial_CTF"+CRLF
cCorpo += "               and CTF_DATA   = @IN_DATA"+CRLF
cCorpo += "               and CTF_LOTE   = @cLote"+CRLF
cCorpo += "               and CTF_SBLOTE = @cSubLote"+CRLF
cCorpo += "               and CTF_DOC    = @cDoc"+CRLF
cCorpo += "               and D_E_L_E_T_ = ' '"+CRLF
cCorpo += "            Begin tran "+CRLF
cCorpo += "            If @iRecnoCTF is Null begin "+CRLF
cCorpo += "               Select @iRecnoCTF = IsNull(Max( R_E_C_N_O_), 0) From "+cCTFDest+CRLF
cCorpo += "               Select @iRecnoCTF = @iRecnoCTF + 1"+CRLF
cCorpo += "               Insert into "+cCTFDest+" ( CTF_FILIAL,   CTF_DATA, CTF_LOTE, CTF_SBLOTE, CTF_DOC, CTF_LINHA, R_E_C_N_O_ )"+CRLF
cCorpo += "                           Values ( @cFilial_CTF, @IN_DATA, @cLote,   @cSubLote,  @cDoc,   @cLinha,   @iRecnoCTF )"+CRLF
cCorpo += "            end else begin"+CRLF
cCorpo += "               Update "+cCTFDest+CRLF
cCorpo += "               Set CTF_LINHA = @cLinha"+CRLF
cCorpo += "               Where R_E_C_N_O_ = @iRecnoCTF"+CRLF
cCorpo += "            End"+CRLF
cCorpo += "            Commit Tran"+CRLF
cCorpo += "            If @IN_LMOEDAESP = '1' and @IN_MOEDA != '01' begin"+CRLF
cCorpo += "               Select @cMoeda1 = '01'"+CRLF
cCorpo += "               Select @nValor1 = 0"+CRLF
cCorpo += "               Select @cCrConv   = '5'"+CRLF
cCorpo += "               Select @iRecno = IsNull( Max( R_E_C_N_O_ ), 0 ) From "+cCT2Dest+CRLF
cCorpo += "               Select @iRecno = @iRecno + 1"+CRLF
cCorpo += "               begin tran "+CRLF
cCorpo += "               insert into "+cCT2Dest+" (CT2_FILIAL,   CT2_DATA,   CT2_LOTE,    CT2_SBLOTE,   CT2_DOC,     CT2_LINHA,  CT2_MOEDLC, CT2_DC,"+CRLF
cCorpo += "                                   CT2_DEBITO,   CT2_CREDIT, CT2_VALOR,   CT2_HIST,     CT2_CCD,     CT2_CCC,    CT2_ITEMD,  CT2_ITEMC,"+CRLF
cCorpo += "                                   CT2_CLVLDB,   CT2_CLVLCR, CT2_EMPORI,  CT2_FILORI,   CT2_TPSALD,  CT2_MANUAL, CT2_ROTINA, CT2_AGLUT,"+CRLF
cCorpo += "                                   CT2_SEQHIS,   CT2_SEQLAN, CT2_CRCONV,  R_E_C_N_O_ )"+CRLF
cCorpo += "                           Values (@cFilial_CT2, @IN_DATA,   @cLote,      @cSubLote,    @cDoc,       @cLinha,    @cMoeda1,   @cDc,"+CRLF
cCorpo += "                                   @cContaDeb,   @cContaCrd, @nValor1,    @cHist,       @cCustoDeb,  @cCustoCrd, @cItemDeb,  @cItemCrd,"+CRLF
cCorpo += "                                   @cClvlDeb,    @cClvlCrd,  @IN_EMPORI,  @cFilial_CTI, @IN_TPSALDO, @cManual,   @cRotina,   @cAglut,"+CRLF
cCorpo += "                                   @cSeqHis,     @cSeqLan,   @cCrConv,    @iRecno )"+CRLF
cCorpo += "               commit tran"+CRLF
cCorpo += "            End"+CRLF
cCorpo += "            Select @nValor = Round( @nValor, 2)"+CRLF
cCorpo += "            Select @iRecno = IsNull( Max( R_E_C_N_O_ ), 0 ) From "+cCT2Dest+CRLF
cCorpo += "            Select @iRecno = @iRecno + 1"+CRLF
cCorpo += "            Select @cCrConv   = '4'"+CRLF
cCorpo += "            begin tran"+CRLF
cCorpo += "            Insert into "+cCT2Dest+" (CT2_FILIAL,   CT2_DATA,   CT2_LOTE,    CT2_SBLOTE,   CT2_DOC,     CT2_LINHA,  CT2_MOEDLC, CT2_DC,"+CRLF
cCorpo += "                                CT2_DEBITO,   CT2_CREDIT, CT2_VALOR,   CT2_HIST,     CT2_CCD,     CT2_CCC,    CT2_ITEMD,  CT2_ITEMC,"+CRLF
cCorpo += "                                CT2_CLVLDB,   CT2_CLVLCR, CT2_EMPORI,  CT2_FILORI,   CT2_TPSALD,  CT2_MANUAL, CT2_ROTINA, CT2_AGLUT,"+CRLF
cCorpo += "                                CT2_SEQHIS,   CT2_SEQLAN, CT2_CRCONV,  R_E_C_N_O_ )"+CRLF
cCorpo += "                        Values (@cFilial_CT2, @IN_DATA,   @cLote,      @cSubLote,    @cDoc,       @cLinha,    @cMoeda,    @cDc,"+CRLF
cCorpo += "                                @cContaDeb,   @cContaCrd, @nValor,     @cHist,       @cCustoDeb,  @cCustoCrd, @cItemDeb,  @cItemCrd,"+CRLF
cCorpo += "                                @cClvlDeb,    @cClvlCrd,  @IN_EMPORI,  @cFilial_CTI, @IN_TPSALDO, @cManual,   @cRotina,   @cAglut,"+CRLF
cCorpo += "                                @cSeqHis,     @cSeqLan,   @cCrConv,    @iRecno )"+CRLF
cCorpo += "            commit tran"+CRLF
cCorpo += "         End"+CRLF
cCorpo += "      End"+CRLF
cCorpo += "      select @cMoedaAnt = @cMoeda"+CRLF
cCorpo += "      select @cDataAnt  = @cData"+CRLF
cCorpo += "      select @cContaAnt = @cConta"+CRLF
cCorpo += "      select @cCustoAnt = @cCusto"+CRLF
cCorpo += "      select @cItemAnt  = @cItem"+CRLF
cCorpo += "      select @cClvlAnt  = @cClvl"+CRLF
cCorpo += "      select @cFilAnt   = @cFilial_CTI"+CRLF
/* ------------------------------------------------------------------------------------------------------
   Tratamento para o DB2
   ------------------------------------------------------------------------------------------------------ */
If Trim(TcGetDb()) = 'DB2'
	cCorpo += "      SELECT @fim_CUR = 0"+CRLF
EndIf
cCorpo += "      Fetch CUR_CTB220CTI into @cFilial_CTI, @cMoeda, @cData, @cConta, @cCusto, @cItem, @cClvl, @nAtuDeb, @nAtuCrd"+CRLF
      /*   saldo na moeda 1 zerado e na 2 nao zerado */
cCorpo += "      If ( @cFilial_CTI  != @cFilAnt or @cDataAnt != @cData or @cContaAnt != @cConta or @cCustoAnt  != @cCusto or @cItemAnt != @cItem or @cClvlAnt != @cClvl ) begin"+CRLF
cCorpo += "         select @lPrim = '1'"+CRLF
cCorpo += "      end"+CRLF
cCorpo += "   End"+CRLF
cCorpo += "   Close CUR_CTB220CTI"+CRLF
cCorpo += "   Deallocate CUR_CTB220CTI"+CRLF
cCorpo += "   Select @OUT_LOTE = @cLote"+CRLF
cCorpo += "   Select @OUT_DOC = @cDoc"+CRLF
cCorpo += "   select @OUT_CONT = @iContador"+CRLF
cCorpo += "End "+CRLF

cQuery := cParam+cDeclare+cCorpo
cQuery := MsParse(cQuery,Alltrim(TcGetDB()))
cQuery := CtbAjustaP(.F., cQuery)
Return (cQuery)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ctb220CT4  ³ Autor  ³ Alice Y. Yamamoto       ³ Data 08.03.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Cria procedure p geracao de lactos de saldos inciais do CT4 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ctb220CT4(cEmp, cCT2Dest, cCTFDest, cTabela, aEmpresas )    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³cQuery -> procedure de geracao de lactos de slds iniciais CT4³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ ExpC1 = cEmp     - empresa que tera os dados consolidados   ³±±
±±³           ³ ExpC2 = cCT2Dest - CT2 destino. Os dados serao consolidados ³±±
±±³           ³ ExpC3 = cCTFDest - CTF destino. Os dados serao consolidados ³±±
±±³           ³ ExpC4 = cTabela  - Tabela(CT4)que sera os consolidada       ³±±
±±³           ³ ExpA1 = aEmpresas- Array com as empresas                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb220CT4(cEmp, cCT2Dest, cCTFDest, cTabela, aEmpresas, cArray )
Local cParam   := ""
Local cDeclare := ""
Local cCorpo   := ""
Local cQuery   := ""
Local aCampos  := CT2->(DbStruct())
Local cTabCTI
Local aEmpCTI
Local nPos
Local cTipo
Local cINAux
Local cFiliais
Local cCTB020    := IIF(FindFunction("GetSPName"), GetSPName("CTB020","03"), "CTB020")
Local cXFILIAL  :=  xProcedure( IIF(Alltrim(cCTB020) = "CTB020_03", "XFILIAL_03", "XFILIAL" ))
Local cMSSTRZERO:=  IIF(Alltrim(cCTB020) = "CTB020_03", "MSSTRZERO_03"+"_"+cEmpAnt, "MSSTRZERO")
Local cMSSOMA1  :=  IIF(Alltrim(cCTB020) = "CTB020_03", "MSSOMA1_03"+"_"+cEmpAnt, "MSSOMA1")

cINAux   := "#"+cEmp
cFiliais := CTB220FilIn(cInAux, cArray)

aEmpCTI := Ctb220aEmp(aEmpresas, "CTI")
nPos    := Ascan( aEmpCTI, {|x| Alltrim(x[1]) == cEmp } )
cTabCTI := aEmpCTI[nPos][2]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure =>cQuery = cParam+cDeclare+cCorpo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametros de entrada - cParam                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cParam := " Create Procedure CTB220CT4_"+cEmpAnt+CRLF
cParam += "(" +CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_EMPORI" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_EMPORI       "+cTipo+CRLF  // empresa ORIGEM DOS LANCTOS
cParam += "  @IN_FILIALDEST   Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )," +CRLF  // filial destino sm0->m0_codfil
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_TPSALD" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_TPSALDO      "+cTipo+CRLF
cParam += "  @IN_DATA         Char( 08 )," +CRLF
cParam += "  @IN_LMOEDAESP    Char( 01 )," +CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_MOEDLC" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_MOEDA        "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_LOTE" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_LOTE         "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_SBLOTE" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_SUBLOTE      "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_DOC" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_DOC          "+cTipo+CRLF
cParam += "  @IN_MAXLINHA     Integer," +CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_LOTE" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cParam += "  @OUT_LOTE        "+cTipo+" OutPut," +CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_DOC" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cParam += "  @OUT_DOC         "+cTipo+" OutPut, " +CRLF
cParam += "  @OUT_CONT        Integer    OutPut " +CRLF
cParam += ")"+CRLF
cParam += "as "+CRLF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaracao de variaveis da Procedure - cDeclare                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cDeclare := "Declare @cFilial_CT2 Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )" +CRLF
cDeclare += "Declare @cFilial_CTF Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )" +CRLF
cDeclare += "Declare @cFilial_CTI Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )" +CRLF
cDeclare += "Declare @cFilial_CT4 Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )" +CRLF
cDeclare += "Declare @cFilAnt     Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )" +CRLF
cDeclare += "Declare @cData       Char( 08 )" +CRLF
cDeclare += "Declare @cDataAnt    Char( 08 )" +CRLF
cDeclare += "Declare @cAux1       Char( 01 )" +CRLF
cDeclare += "Declare @cAux        Char( 03 )" +CRLF
cDeclare += "Declare @lPrim       Char( 01 )" +CRLF
cDeclare += "Declare @cDc         Char( 01 )" +CRLF
cDeclare += "Declare @cManual     Char( 01 )" +CRLF
cDeclare += "Declare @cRotina     VarChar( 10 )" +CRLF
cDeclare += "Declare @cAglut      Char( 01 )" +CRLF
cDeclare += "Declare @cCrConv     Char( 01 )" +CRLF
cDeclare += "Declare @iRecno      integer" +CRLF
cDeclare += "Declare @iRecnoCTF   integer" +CRLF
cDeclare += "Declare @iMaxLinha   integer" +CRLF
cDeclare += "Declare @iLinha      integer" +CRLF
cDeclare += "Declare @iAux        integer" +CRLF
cDeclare += "Declare @iContador   integer" +CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_SBLOTE" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cSubLote    "+cTipo+CRLF
/* Crio com tamanho das variaveis de acordo com a estrutura do CT2*/
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_HIST" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cHist     "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_SEQHIS" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cSeqHis   "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_SEQLAN" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cSeqLan   "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_DOC" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cDoc      "+ cTipo+CRLF
cDeclare += "Declare @cDocAux   "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_LOTE" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cLote     "+ cTipo+CRLF
cDeclare += "Declare @cLoteAux  "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_DEBITO" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cConta    "+ cTipo+CRLF
cDeclare += "Declare @cContaDeb "+ cTipo+CRLF
cDeclare += "Declare @cContaCrd "+ cTipo+CRLF
cDeclare += "Declare @cContaAnt "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_CCD" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cCusto    "+ cTipo+CRLF
cDeclare += "Declare @cCustoDeb "+ cTipo+CRLF
cDeclare += "Declare @cCustoCrd "+ cTipo+CRLF
cDeclare += "Declare @cCustoAnt "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_ITEMD" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cItem     "+ cTipo+CRLF
cDeclare += "Declare @cItemDeb  "+ cTipo+CRLF
cDeclare += "Declare @cItemCrd  "+ cTipo+CRLF
cDeclare += "Declare @cItemAnt  "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_MOEDLC" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cMoeda    "+ cTipo+CRLF
cDeclare += "Declare @cMoeda1   "+ cTipo+CRLF
cDeclare += "Declare @cMoedaAnt "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_LINHA" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cLinha    "+ cTipo+CRLF
cDeclare += "Declare @cLinhaAux "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_VALOR" } )
cTipo := " Float"
cDeclare += "Declare @nValor     "+cTipo+CRLF
cDeclare += "Declare @nValor1    "+cTipo+CRLF
cDeclare += "Declare @nAtuDeb    "+cTipo+CRLF
cDeclare += "Declare @nAtuCrd    "+cTipo+CRLF
cDeclare += "Declare @nAtuDebCTI "+cTipo+CRLF
cDeclare += "Declare @nAtuCrdCTI "+cTipo+CRLF
cDeclare += "Declare @nTotDeb    "+cTipo+CRLF
cDeclare += "Declare @nTotCrd    "+cTipo+CRLF
cDeclare += "Declare @iLinha1 Integer"+CRLF
cDeclare += "Declare @lCriaLinha Char(01)"+CRLF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Corpo da Procedure                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCorpo := "begin"+CRLF 
cCorpo += "   Select @cLote     = @IN_LOTE"+CRLF
cCorpo += "   Select @cSubLote  = @IN_SUBLOTE"+CRLF
cCorpo += "   Select @cDoc      = @IN_DOC"+CRLF
cCorpo += "   Select @iRecno    = 0"+CRLF
cCorpo += "   Select @iRecnoCTF = 0"+CRLF
cCorpo += "   Select @iLinha    = 1"+CRLF
cCorpo += "   Select @iContador = 0"+CRLF
cCorpo += "   Select @cLinha    = '"+StrZero( 0, Len(CT2->CT2_LINHA) )+"'"+CRLF  //000
cCorpo += "   Select @cLinhaAux = '"+StrZero( 0, Len(CT2->CT2_LINHA) )+"'"+CRLF  //000
cCorpo += "   Select @cAux1     = '0'"+CRLF
cCorpo += "   select @cMoedaAnt = ' '"+CRLF
cCorpo += "   select @cDataAnt  = ' '"+CRLF
cCorpo += "   select @cContaAnt = ' '"+CRLF
cCorpo += "   select @cCustoAnt = ' '"+CRLF
cCorpo += "   select @cItemAnt  = ' '"+CRLF
cCorpo += "   select @lPrim     = '1'"+CRLF
cCorpo += "   Select @cHist     = 'Saldo Inicial'"+CRLF
cCorpo += "   Select @cManual   = '1'"+CRLF
cCorpo += "   Select @cRotina   = 'CTBA101'"+CRLF
cCorpo += "   Select @cAglut    = '2'"+CRLF
cCorpo += "   Select @cSeqHis   = '001'"+CRLF
cCorpo += "   Select @cSeqLan   = ''"+CRLF
cCorpo += "   Select @cCrConv   = '4'"+CRLF
cCorpo += "   Select @iMaxLinha = @IN_MAXLINHA"+CRLF
cCorpo += "   select @nValor    = 0"+CRLF
cCorpo += "   Select @iAux      = 0"+CRLF
cCorpo += "   Select @OUT_LOTE  = ''"+CRLF
cCorpo += "   select @OUT_DOC   = ''"+CRLF
cCorpo += "   select @OUT_CONT  = @iContador"+CRLF
cCorpo += "   "+CRLF
cCorpo += "   select @cAux      = 'CT2'"+CRLF
cCorpo += "   exec "+cXFILIAL+" @cAux, @IN_FILIALDEST, @cFilial_CT2 OutPut"+CRLF
cCorpo += "   select @cAux      = 'CTF'"+CRLF
cCorpo += "   exec "+cXFILIAL+" @cAux, @IN_FILIALDEST, @cFilial_CTF OutPut"+CRLF
cCorpo += "   "+CRLF
cCorpo += "   Declare CUR_CTB220CT4 insensitive cursor  for"+CRLF
cCorpo += "   Select CT4_FILIAL, CT4_MOEDA, CT4_DATA, CT4_CONTA, CT4_CUSTO, CT4_ITEM, CT4_ATUDEB,CT4_ATUCRD"+CRLF
cCorpo += "       From "+cTabela+" A"+CRLF
cCorpo += "      Where D_E_L_E_T_ = ' '"+CRLF
If Substr(cFiliais,3,1) = " "
	cCorpo += "        and CT4_FILIAL = '  '"+CRLF
Else
	cCorpo += "        and CT4_FILIAL IN "+cFiliais+CRLF
EndIf
// PASSO2
cCorpo += "        and CT4_DATA  <= @IN_DATA"+CRLF
cCorpo += "        and CT4_TPSALD = @IN_TPSALDO"+CRLF
cCorpo += "        and CT4_LP    <> 'S'"+CRLF 
cCorpo += "        and ( (CT4_MOEDA  = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP = '0' )"+CRLF
cCorpo += "        and CT4_DATA   =( Select Max(CT4_DATA) From "+cTabela+CRLF
cCorpo += "                           Where D_E_L_E_T_ = ' '"+CRLF
cCorpo += "                             and CT4_FILIAL = A.CT4_FILIAL"+CRLF
cCorpo += "                             and CT4_DATA  <= @IN_DATA"+CRLF
cCorpo += "                             and CT4_TPSALD = @IN_TPSALDO"+CRLF
cCorpo += "                             and CT4_CONTA  = A.CT4_CONTA"+CRLF
cCorpo += "                             and CT4_CUSTO  = A.CT4_CUSTO"+CRLF
cCorpo += "                             and CT4_ITEM   = A.CT4_ITEM"+CRLF 
cCorpo += "                             and CT4_LP    <> 'S'"+CRLF
cCorpo += "                             and CT4_MOEDA  = A.CT4_MOEDA )"+CRLF
cCorpo += "   Order By 1, 4, 5, 6, 3, 2"+CRLF
cCorpo += "   For read only"+CRLF

cCorpo += "   Open CUR_CTB220CT4"+CRLF
cCorpo += "   Fetch CUR_CTB220CT4 into @cFilial_CT4, @cMoeda, @cData, @cConta, @cCusto, @cItem, @nAtuDeb, @nAtuCrd"+CRLF
cCorpo += CRLF
cCorpo += "   While ( @@fetch_status = 0 ) begin"+CRLF
cCorpo += "      select @cAux      = 'CTI'"+CRLF
cCorpo += "      exec "+cXFILIAL+" @cAux, @cFilial_CT4, @cFilial_CTI OutPut"+CRLF
/* ---------------------------------------------------------------------------------------
	Verifico qto foi lancado no CTI na CONTA+CCUSTO+ITEM . Nao importa o item
   --------------------------------------------------------------------------------------- */
// PASSO3
cCorpo += "      select @nAtuDebCTI = 0"+CRLF
cCorpo += "      select @nAtuCrdCTI = 0"+CRLF
cCorpo += "      select @nTotDeb = 0"+CRLF
cCorpo += "      select @nTotCrd = 0"+CRLF
cCorpo += "      Select @nAtuDebCTI = IsNull( Sum(CTI_ATUDEB), 0 ), @nAtuCrdCTI = IsNull( Sum(CTI_ATUCRD), 0 )"+CRLF
cCorpo += "        From "+cTabCTI+ " B"+CRLF
cCorpo += "       Where CTI_FILIAL = @cFilial_CTI"+CRLF
cCorpo += "         and CTI_CONTA  = @cConta"+CRLF
cCorpo += "         and CTI_CUSTO  = @cCusto"+CRLF
cCorpo += "         and CTI_ITEM   = @cItem"+CRLF
cCorpo += "         and CTI_MOEDA  = @cMoeda"+CRLF
cCorpo += "         and CTI_TPSALD = @IN_TPSALDO"+CRLF
cCorpo += "         and CTI_LP    != 'S'"+CRLF
cCorpo += "         and CTI_DATA  <= @IN_DATA"+CRLF
cCorpo += "         and D_E_L_E_T_ = ' '"+CRLF
cCorpo += "         and CTI_DATA   =( Select Max(CTI_DATA) From "+cTabCTI+CRLF
cCorpo += "         							Where D_E_L_E_T_ = ' '"+CRLF
cCorpo += "      							     and CTI_FILIAL = @cFilial_CTI"+CRLF
cCorpo += "         					        and CTI_DATA  <= @IN_DATA"+CRLF
cCorpo += "         					        and CTI_TPSALD = @IN_TPSALDO"+CRLF
cCorpo += "         					        and CTI_CONTA  = @cConta"+CRLF
cCorpo += "                              and CTI_CUSTO  = @cCusto"+CRLF
cCorpo += "                              and CTI_ITEM   = @cItem"+CRLF
cCorpo += "                              and CTI_CLVL   = B.CTI_CLVL"+CRLF
cCorpo += "                              and CTI_LP    <> 'S'"+CRLF
cCorpo += "                              and CTI_MOEDA  = @cMoeda )"+CRLF
// --                       VLRS DO CT4           -     VLRS DO CTI       
cCorpo += "      select @nTotDeb = @nTotDeb + ( @nAtuDeb - @nAtuDebCTI )"+CRLF
cCorpo += "      select @nTotCrd = @nTotCrd + ( @nAtuCrd - @nAtuCrdCTI )"+CRLF
cCorpo += "      Select @nValor  = ( @nTotCrd - @nTotDeb )"+CRLF
cCorpo += "      select @iLinha1 = 1"+CRLF
      /*   @lCrialinha = '1' gerar CT2 */
cCorpo += "      select @lCriaLinha = '1'"+CRLF
cCorpo += "      While @iLinha1 < 3 begin"+CRLF
cCorpo += "         If ( Round(@nTotCrd, 2)  = Round(@nTotDeb, 2) ) and ( Round(@nTotCrd, 2) != 0 or Round(@nTotDeb, 2) != 0 ) begin"+CRLF
cCorpo += "            If @iLinha1 = 1 begin"+CRLF
cCorpo += "               Select @nValor = @nTotCrd"+CRLF
cCorpo += "               select @iLinha1 = 2"+CRLF
cCorpo += "            end else begin"+CRLF
cCorpo += "               If @iLinha1 = 2 begin"+CRLF
cCorpo += "                  Select @nValor = ( 0 - @nTotDeb )"+CRLF
cCorpo += "                  select @iLinha1 = 3"+CRLF
cCorpo += "               End"+CRLF
cCorpo += "            End"+CRLF
cCorpo += "            select @lPrim = '1' "+CRLF
cCorpo += "            select @lCriaLinha = '1'"+CRLF
cCorpo += "         end else begin"+CRLF
cCorpo += "            If Round(@nValor, 2) != 0 begin"+CRLF
cCorpo += "               select @lCriaLinha = '1'"+CRLF
cCorpo += "            end else begin"+CRLF
cCorpo += "               select @lCriaLinha = '0'"+CRLF
cCorpo += "            end"+CRLF
cCorpo += "            select @iLinha1 = 3"+CRLF
cCorpo += "         end"+CRLF
cCorpo += "         If @lCriaLinha = '1' begin"+CRLF
cCorpo += "            select @iContador = 1 "+CRLF
/* ---------------------------------------------------------------------------------------
   Somo um no Documento Qdo mudar de filial e qdo a Linha for maxlinha
   --------------------------------------------------------------------------------------- */
cCorpo += "            If ( @cFilial_CT4 != @cFilAnt and (@cFilAnt is not null) ) begin"+CRLF
cCorpo += "               If @cDoc = '999999' begin"+CRLF
cCorpo += "                  select @cAux1     = '0'"+CRLF
cCorpo += "                  select @cLoteAux  = @cLote"+CRLF
cCorpo += "                  Exec "+cMSSOMA1+" @cLoteAux, @cAux1, @cLote OutPut"+CRLF
cCorpo += "                  select @cDoc = '000000'"+CRLF
cCorpo += "               End"+CRLF
cCorpo += "               select @iLinha = 1"+CRLF
cCorpo += "               select @iAux   = Len( @cLinha )"+CRLF
cCorpo += "               exec "+cMSSTRZERO+" @iLinha, @iAux, @cLinha output"+CRLF
cCorpo += "               select @cAux1     = '0'"+CRLF
cCorpo += "               select @cDocAux   = @cDoc"+CRLF
cCorpo += "               Exec "+cMSSOMA1+" @cDocAux, @cAux1, @cDoc OutPut"+CRLF
cCorpo += "            end else begin"+CRLF
cCorpo += "               If @IN_LMOEDAESP = '1' begin"+CRLF
cCorpo += "                  If @iLinha = @iMaxLinha begin"+CRLF
cCorpo += "                     If @cDoc = '999999' begin"+CRLF
cCorpo += "                        select @cAux1     = '0'"+CRLF
cCorpo += "                        select @cLoteAux  = @cLote"+CRLF
cCorpo += "                        Exec "+cMSSOMA1+" @cLoteAux, @cAux1, @cLote OutPut"+CRLF
cCorpo += "                        select @cDoc = '000000'"+CRLF
cCorpo += "                     End"+CRLF
cCorpo += "                     select @iLinha = 1"+CRLF
cCorpo += "                     select @iAux   = Len( @cLinha )"+CRLF
cCorpo += "                     exec "+cMSSTRZERO+" @iLinha, @iAux, @cLinha output"+CRLF
cCorpo += "                     select @cDocAux   = @cDoc"+CRLF
cCorpo += "                     Exec "+cMSSOMA1+" @cDocAux, @cAux1, @cDoc OutPut"+CRLF
cCorpo += "                  end else begin"+CRLF
cCorpo += "                     select @cAux1     = '0'"+CRLF
cCorpo += "                     select @cLinhaAux = @cLinha"+CRLF
cCorpo += "                     Exec "+cMSSOMA1+" @cLinhaAux, @cAux1, @cLinha OutPut"+CRLF
cCorpo += "                     select @iLinha = @iLinha + 1"+CRLF
cCorpo += "                  End"+CRLF
cCorpo += "               End else begin"+CRLF
/* ---------------------------------------------------------------------------------------
   Qdo a moeda nao e'especifica gero a proxima linha somente qdo a moeda for diferente
   --------------------------------------------------------------------------------------- */
cCorpo += "                  If ( @cDataAnt != @cData or @cContaAnt != @cConta or @cCustoAnt != @cCusto or @cItemAnt != @cItem) or @lPrim  = '1' begin"+CRLF
cCorpo += "                     select @lPrim = '0'"+CRLF
cCorpo += "                     If @iLinha = @iMaxLinha begin"+CRLF
cCorpo += "                        If @cDoc = '999999' begin"+CRLF
cCorpo += "                           select @cAux1     = '0'"+CRLF
cCorpo += "                           select @cLoteAux  = @cLote"+CRLF
cCorpo += "                           Exec "+cMSSOMA1+" @cLoteAux, @cAux1, @cLote OutPut"+CRLF
cCorpo += "                           select @cDoc = '000000'"+CRLF
cCorpo += "                        End"+CRLF
cCorpo += "                        select @iLinha = 1"+CRLF
cCorpo += "                        select @iAux   = Len( @cLinha )"+CRLF
cCorpo += "                        exec "+cMSSTRZERO+" @iLinha, @iAux, @cLinha output"+CRLF
cCorpo += "                        select @cDocAux   = @cDoc"+CRLF
cCorpo += "                        Exec "+cMSSOMA1+" @cDocAux, @cAux1, @cDoc OutPut"+CRLF
cCorpo += "                     end else begin"+CRLF
cCorpo += "                        select @cAux1     = '0'"+CRLF
cCorpo += "                        select @cLinhaAux = @cLinha"+CRLF
cCorpo += "                        Exec "+cMSSOMA1+" @cLinhaAux, @cAux1, @cLinha OutPut"+CRLF
cCorpo += "                        select @iLinha = @iLinha + 1"+CRLF
cCorpo += "                     End"+CRLF
cCorpo += "                  End"+CRLF
cCorpo += "               End"+CRLF
cCorpo += "            End"+CRLF
/* ---------------------------------------------------------------------------------------
   Valor, ct2_dc, cta débito e credito  a Gravar
   --------------------------------------------------------------------------------------- */
cCorpo += "            Select @cSeqLan = @cLinha"+CRLF
cCorpo += "            If @nValor < 0 begin"+CRLF
/* ---------------------------------------------
   Lanca a Débito
   --------------------------------------------- */
cCorpo += "               Select @cDc = '1'"+CRLF
cCorpo += "               Select @cContaDeb = @cConta"+CRLF
cCorpo += "               Select @cContaCrd = ' '"+CRLF
cCorpo += "               Select @cCustoDeb = @cCusto"+CRLF
cCorpo += "               Select @cCustoCrd = ' '"+CRLF
cCorpo += "               Select @cItemDeb  = @cItem"+CRLF
cCorpo += "               Select @cItemCrd  = ' '"+CRLF
cCorpo += "               Select @nValor    = @nValor * ( -1 )"+CRLF
cCorpo += "            end else begin"+CRLF
/* ---------------------------------------------
   Lanca a Credito
   --------------------------------------------- */
cCorpo += "               Select @cDc = '2'"+CRLF
cCorpo += "               Select @cContaDeb = ' '"+CRLF
cCorpo += "               Select @cContaCrd = @cConta"+CRLF
cCorpo += "               Select @cCustoDeb = ' '"+CRLF
cCorpo += "               Select @cCustoCrd = @cCusto"+CRLF
cCorpo += "               Select @cItemDeb  = ' '"+CRLF
cCorpo += "               Select @cItemCrd  = @cItem"+CRLF
cCorpo += "            end"+CRLF
/* insercao na tabela destino CT2  */
/* ----------------------------------------------------------------------------
   Atualizao CTF
   ---------------------------------------------------------------------------- */
cCorpo += "            Select @iRecnoCTF = R_E_C_N_O_"+CRLF
cCorpo += "              From "+cCTFDest+CRLF
cCorpo += "             Where CTF_FILIAL = @cFilial_CTF"+CRLF
cCorpo += "               and CTF_DATA   = @IN_DATA"+CRLF
cCorpo += "               and CTF_LOTE   = @cLote"+CRLF
cCorpo += "               and CTF_SBLOTE = @cSubLote"+CRLF
cCorpo += "               and CTF_DOC    = @cDoc"+CRLF
cCorpo += "               and D_E_L_E_T_ = ' '"+CRLF
cCorpo += CRLF
cCorpo += "            begin tran"+CRLF
cCorpo += "            If @iRecnoCTF is null begin "+CRLF
cCorpo += "               Select @iRecnoCTF = IsNull(Max( R_E_C_N_O_), 0) From "+cCTFDest+CRLF
cCorpo += "               Select @iRecnoCTF = @iRecnoCTF + 1"+CRLF
cCorpo += "               Insert into "+cCTFDest+" ( CTF_FILIAL,   CTF_DATA, CTF_LOTE, CTF_SBLOTE, CTF_DOC, CTF_LINHA, R_E_C_N_O_ )"+CRLF
cCorpo += "                           Values ( @cFilial_CTF, @IN_DATA, @cLote,   @cSubLote,  @cDoc,   @cLinha,   @iRecnoCTF )"+CRLF
cCorpo += CRLF
cCorpo += "            end else begin"+CRLF
cCorpo += "               Update "+cCTFDest+CRLF
cCorpo += "               Set CTF_LINHA = @cLinha"+CRLF
cCorpo += "               Where R_E_C_N_O_ = @iRecnoCTF"+CRLF
cCorpo += "            End"+CRLF
cCorpo += "            commit Tran"+CRLF
cCorpo += "            If @IN_LMOEDAESP = '1' and @IN_MOEDA != '01' begin"+CRLF
cCorpo += "               Select @cMoeda1 = '01'"+CRLF
cCorpo += "               Select @nValor1 = 0"+CRLF
cCorpo += "               Select @cCrConv   = '5'"+CRLF
cCorpo += "               Select @iRecno = IsNull( Max( R_E_C_N_O_ ), 0 ) From "+cCT2Dest+CRLF
cCorpo += "               Select @iRecno = @iRecno + 1"+CRLF
cCorpo += "               begin tran"+CRLF
cCorpo += "               Insert into "+cCT2Dest+" (CT2_FILIAL,   CT2_DATA,     CT2_LOTE,    CT2_SBLOTE, CT2_DOC,    CT2_LINHA,  CT2_MOEDLC, CT2_DC,"+CRLF
cCorpo += "                                   CT2_DEBITO,   CT2_CREDIT,   CT2_VALOR,   CT2_HIST,   CT2_CCD,    CT2_CCC,    CT2_ITEMD,  CT2_ITEMC,"+CRLF
cCorpo += "                                   CT2_EMPORI,   CT2_FILORI,   CT2_TPSALD,  CT2_MANUAL, CT2_ROTINA, CT2_AGLUT,"+CRLF
cCorpo += "                                   CT2_SEQHIS,   CT2_SEQLAN,   CT2_CRCONV,  R_E_C_N_O_ )"+CRLF
cCorpo += "                           Values (@cFilial_CT2, @IN_DATA,     @cLote,      @cSubLote,  @cDoc,      @cLinha,    @cMoeda1,   @cDc,"+CRLF
cCorpo += "                                   @cContaDeb,   @cContaCrd,   @nValor1,    @cHist,     @cCustoDeb, @cCustoCrd, @cItemDeb,  @cItemCrd,"+CRLF
cCorpo += "                                   @IN_EMPORI,   @cFilial_CT4, @IN_TPSALDO, @cManual,   @cRotina,   @cAglut,"+CRLF
cCorpo += "                                   @cSeqHis,     @cSeqLan,     @cCrConv,    @iRecno )"+CRLF
cCorpo += "               commit tran"+CRLF
cCorpo += "            End"+CRLF
cCorpo += "            Select @nValor = Round( @nValor, 2)"+CRLF
cCorpo += "            Select @iRecno = IsNull( Max( R_E_C_N_O_ ), 0 ) From "+cCT2Dest+CRLF
cCorpo += "            Select @iRecno = @iRecno + 1"+CRLF
cCorpo += "            Select @cCrConv   = '4'"+CRLF
cCorpo += "            begin Tran"+CRLF
cCorpo += "            Insert into "+cCT2Dest+" (CT2_FILIAL,   CT2_DATA,     CT2_LOTE,    CT2_SBLOTE, CT2_DOC,    CT2_LINHA,  CT2_MOEDLC, CT2_DC,"+CRLF
cCorpo += "                                CT2_DEBITO,   CT2_CREDIT,   CT2_VALOR,   CT2_HIST,   CT2_CCD,    CT2_CCC,    CT2_ITEMD,  CT2_ITEMC,"+CRLF
cCorpo += "                                CT2_EMPORI,   CT2_FILORI,   CT2_TPSALD,  CT2_MANUAL, CT2_ROTINA, CT2_AGLUT,"+CRLF
cCorpo += "                                CT2_SEQHIS,   CT2_SEQLAN,   CT2_CRCONV,  R_E_C_N_O_ )"+CRLF
cCorpo += "                        Values (@cFilial_CT2, @IN_DATA,     @cLote,      @cSubLote,  @cDoc,      @cLinha,    @cMoeda,    @cDc,"+CRLF
cCorpo += "                                @cContaDeb,   @cContaCrd,   @nValor,     @cHist,     @cCustoDeb, @cCustoCrd, @cItemDeb,  @cItemCrd,"+CRLF
cCorpo += "                                @IN_EMPORI,   @cFilial_CT4, @IN_TPSALDO, @cManual,   @cRotina,   @cAglut,"+CRLF
cCorpo += "                                @cSeqHis,     @cSeqLan,     @cCrConv,    @iRecno )"+CRLF
cCorpo += "            commit tran"+CRLF
cCorpo += "         End"+CRLF
cCorpo += "      End"+CRLF
cCorpo += "      select @cMoedaAnt = @cMoeda"+CRLF
cCorpo += "      select @cDataAnt  = @cData"+CRLF
cCorpo += "      select @cContaAnt = @cConta"+CRLF
cCorpo += "      select @cCustoAnt = @cCusto"+CRLF
cCorpo += "      select @cItemAnt  = @cItem"+CRLF
cCorpo += "      select @cFilAnt   = @cFilial_CT4"+CRLF
/* ------------------------------------------------------------------------------------------------------
   Tratamento para o DB2
   ------------------------------------------------------------------------------------------------------ */
If Trim(TcGetDb()) = 'DB2'
	cCorpo += "      SELECT @fim_CUR = 0"+CRLF
EndIf
cCorpo += "      Fetch CUR_CTB220CT4 into @cFilial_CT4, @cMoeda, @cData, @cConta, @cCusto, @cItem, @nAtuDeb, @nAtuCrd"+CRLF
      /*   saldo na moeda 1 zerado e na 2 nao zerado */
cCorpo += "      If ( @cFilial_CT4 != @cFilAnt or @cDataAnt != @cData or @cContaAnt != @cConta or @cCustoAnt != @cCusto or @cItemAnt != @cItem) begin"+CRLF
cCorpo += "         select @lPrim  = '1'"+CRLF
cCorpo += "      End"+CRLF
cCorpo += "   End"+CRLF
cCorpo += "   Close CUR_CTB220CT4"+CRLF
cCorpo += "   Deallocate CUR_CTB220CT4"+CRLF
cCorpo += CRLF
cCorpo += "   Select @OUT_LOTE = @cLote"+CRLF
cCorpo += "   Select @OUT_DOC = @cDoc"+CRLF
cCorpo += "   select @OUT_CONT = @iContador"+CRLF
cCorpo += "End "+CRLF


cQuery := cParam+cDeclare+cCorpo
cQuery := MsParse(cQuery,Alltrim(TcGetDB()))
cQuery := CtbAjustaP(.F., cQuery)

Return (cQuery)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ctb220CT3  ³ Autor  ³ Alice Y. Yamamoto       ³ Data 08.03.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Cria procedure p geracao de lactos de saldos inciais do CT4 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ctb220CT3(cEmp, cCT2Dest, cCTFDest, cTabela, aEmpresas )    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³cQuery -> procedure de geracao de lactos de slds iniciais CT4³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ ExpC1 = cEmp     - empresa que tera os dados consolidados   ³±±
±±³           ³ ExpC2 = cCT2Dest - CT2 destino. Os dados serao consolidados ³±±
±±³           ³ ExpC3 = cCTFDest - CTF destino. Os dados serao consolidados ³±±
±±³           ³ ExpC4 = cTabela  - Tabela(CT4)que sera os consolidada       ³±±
±±³           ³ ExpA1 = aEmpresas- Array com as empresas                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb220CT3(cEmp, cCT2Dest, cCTFDest, cTabela, aEmpresas, cArray)
Local cParam   := ""
Local cDeclare := ""
Local cCorpo   := ""
Local cQuery   := ""
Local aCampos  := CT2->(DbStruct())
Local cTabCTI
Local cTabCT4
Local aEmpTab
Local nPos
Local cINAux
Local cFiliais  // filiais a serem cosolidadas
Local cTipo
Local cCTB020    := IIF(FindFunction("GetSPName"), GetSPName("CTB020","03"), "CTB020")
Local cXFILIAL  :=  xProcedure( IIF(Alltrim(cCTB020) = "CTB020_03", "XFILIAL_03", "XFILIAL" ))
Local cMSSTRZERO:=  IIF(Alltrim(cCTB020) = "CTB020_03", "MSSTRZERO_03"+"_"+cEmpAnt, "MSSTRZERO")
Local cMSSOMA1  :=  IIF(Alltrim(cCTB020) = "CTB020_03", "MSSOMA1_03"+"_"+cEmpAnt, "MSSOMA1")
cINAux   := "#"+cEmp
cFiliais := CTB220FilIn(cInAux, cArray)

aEmpTab := Ctb220aEmp(aEmpresas, "CTI")
nPos    := Ascan( aEmpTab, {|x| Alltrim(x[1]) == cEmp } )
cTabCTI := aEmpTab[nPos][2]

aEmpTab := Ctb220aEmp(aEmpresas, "CT4")
nPos    := Ascan( aEmpTab, {|x| Alltrim(x[1]) == cEmp } )
cTabCT4 := aEmpTab[nPos][2]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure =>cQuery = cParam+cDeclare+cCorpo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametros de entrada - cParam                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cParam := " Create Procedure CTB220CT3_"+cEmpAnt+CRLF
cParam += "(" +CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_EMPORI" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_EMPORI       "+cTipo+CRLF  // empresa origem dos lancamentos
cParam += "  @IN_FILIALDEST   Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )," +CRLF  // filial destino sm0->m0_codfil
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_TPSALD" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_TPSALDO      "+cTipo+CRLF
cParam += "  @IN_DATA         Char( 08 )," +CRLF
cParam += "  @IN_LMOEDAESP    Char( 01 )," +CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_MOEDLC" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_MOEDA        "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_LOTE" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_LOTE         "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_SBLOTE" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_SUBLOTE      "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_DOC" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_DOC          "+cTipo+CRLF
cParam += "  @IN_MAXLINHA     Integer," +CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_LOTE" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cParam += "  @OUT_LOTE        "+cTipo+" OutPut," +CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_DOC" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cParam += "  @OUT_DOC         "+cTipo+" OutPut, " +CRLF
cParam += "  @OUT_CONT        Integer    OutPut " +CRLF
cParam += ")"+CRLF
cParam += "as "+CRLF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaracao de variaveis da Procedure - cDeclare                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cDeclare := "Declare @cFilial_CT2 Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )" +CRLF
cDeclare += "Declare @cFilial_CT3 Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )" +CRLF
cDeclare += "Declare @cFilial_CT4 Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )" +CRLF
cDeclare += "Declare @cFilial_CTF Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )" +CRLF
cDeclare += "Declare @cFilial_CTI Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )" +CRLF
cDeclare += "Declare @cFilAnt     Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )" +CRLF
cDeclare += "Declare @cData       Char( 08 )" +CRLF
cDeclare += "Declare @cDataAnt    Char( 08 )" +CRLF
cDeclare += "Declare @cAux1       Char( 01 )" +CRLF
cDeclare += "Declare @cAux        Char( 03 )" +CRLF
cDeclare += "Declare @lPrim       Char( 01 )" +CRLF
cDeclare += "Declare @cDc         Char( 01 )" +CRLF
cDeclare += "Declare @cManual     Char( 01 )" +CRLF
cDeclare += "Declare @cRotina     VarChar( 10 )" +CRLF
cDeclare += "Declare @cAglut      Char( 01 )" +CRLF
cDeclare += "Declare @cCrConv     Char( 01 )" +CRLF
cDeclare += "Declare @iRecno      integer" +CRLF
cDeclare += "Declare @iRecnoCTF   integer" +CRLF
cDeclare += "Declare @iMaxLinha   integer" +CRLF
cDeclare += "Declare @iLinha      integer" +CRLF
cDeclare += "Declare @iAux        integer" +CRLF
cDeclare += "Declare @iContador   integer" +CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_SBLOTE" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cSubLote    "+cTipo+CRLF
/* Crio com tamanho das variaveis de acordo com a estrutura do CT2*/
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_HIST" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cHist     "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_SEQHIS" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cSeqHis   "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_SEQLAN" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cSeqLan   "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_DOC" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cDoc      "+ cTipo+CRLF
cDeclare += "Declare @cDocAux   "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_LOTE" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cLote     "+ cTipo+CRLF
cDeclare += "Declare @cLoteAux  "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_DEBITO" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cConta    "+ cTipo+CRLF
cDeclare += "Declare @cContaDeb "+ cTipo+CRLF
cDeclare += "Declare @cContaCrd "+ cTipo+CRLF
cDeclare += "Declare @cContaAnt "+ cTipo+CRLF
cDeclare += "Declare @cContaCT4 "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_CCD" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cCusto    "+ cTipo+CRLF
cDeclare += "Declare @cCustoDeb "+ cTipo+CRLF
cDeclare += "Declare @cCustoCrd "+ cTipo+CRLF
cDeclare += "Declare @cCustoAnt "+ cTipo+CRLF
cDeclare += "Declare @cCustoCT4 "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_ITEMD" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cItemCT4  "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_MOEDLC" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cMoeda    "+ cTipo+CRLF
cDeclare += "Declare @cMoeda1   "+ cTipo+CRLF
cDeclare += "Declare @cMoedaAnt "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_LINHA" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cLinha    "+ cTipo+CRLF
cDeclare += "Declare @cLinhaAux "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_VALOR" } )
cTipo := " Decimal( "+StrZero(aCampos[nPos][3],3)+","+StrZero(aCampos[nPos][4],2)+" )"
cDeclare += "Declare @nValor     "+cTipo+CRLF
cDeclare += "Declare @nValor1    "+cTipo+CRLF  
cDeclare += "Declare @nValorDeb  "+cTipo+CRLF  
cDeclare += "Declare @nValorCrd  "+cTipo+CRLF  
cDeclare += "Declare @nAtuDeb    "+cTipo+CRLF
cDeclare += "Declare @nAtuCrd    "+cTipo+CRLF
cDeclare += "Declare @nAtuDebCTI "+cTipo+CRLF
cDeclare += "Declare @nAtuCrdCTI "+cTipo+CRLF
cDeclare += "Declare @nAtuDebCT4 "+cTipo+CRLF
cDeclare += "Declare @nAtuCrdCT4 "+cTipo+CRLF
cDeclare += "Declare @nAuxDebCT4 "+cTipo+CRLF
cDeclare += "Declare @nAuxCrdCT4 "+cTipo+CRLF
cDeclare += "Declare @nTotDeb    "+cTipo+CRLF
cDeclare += "Declare @nTotCrd    "+cTipo+CRLF
cDeclare += "Declare @iLinha1     Integer"+CRLF
cDeclare += "Declare @lCriaLinha  Char(01)"+CRLF
cDeclare += CRLF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Corpo da Procedure                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCorpo := "begin"+CRLF 
cCorpo += "   Select @cLote     = @IN_LOTE"+CRLF
cCorpo += "   Select @cSubLote  = @IN_SUBLOTE"+CRLF
cCorpo += "   Select @cDoc      = @IN_DOC"+CRLF
cCorpo += "   Select @iRecno    = 0"+CRLF
cCorpo += "   Select @iRecnoCTF = 0"+CRLF
cCorpo += "   Select @iLinha    = 1"+CRLF
cCorpo += "   Select @iContador = 0"+CRLF
cCorpo += "   Select @cLinha    = '"+StrZero( 0, Len(CT2->CT2_LINHA) )+"'"+CRLF  //000
cCorpo += "   Select @cLinhaAux = '"+StrZero( 0, Len(CT2->CT2_LINHA) )+"'"+CRLF  //000
cCorpo += "   Select @cAux1     = '0'"+CRLF
cCorpo += "   select @cMoedaAnt = ' '"+CRLF
cCorpo += "   select @cDataAnt  = ' '"+CRLF
cCorpo += "   select @cContaAnt = ' '"+CRLF
cCorpo += "   select @cCustoAnt = ' '"+CRLF
cCorpo += "   select @lPrim     = '1'"+CRLF
cCorpo += "   Select @cHist     = 'Saldo Inicial'"+CRLF
cCorpo += "   Select @cManual   = '1'"+CRLF
cCorpo += "   Select @cRotina   = 'CTBA101'"+CRLF
cCorpo += "   Select @cAglut    = '2'"+CRLF
cCorpo += "   Select @cSeqHis   = '001'"+CRLF
cCorpo += "   Select @cSeqLan   = ''"+CRLF
cCorpo += "   Select @cCrConv   = '4'"+CRLF
cCorpo += "   Select @iMaxLinha = @IN_MAXLINHA"+CRLF
cCorpo += "   select @nValor    = 0"+CRLF
cCorpo += "   Select @iAux      = 0"+CRLF
cCorpo += "   Select @nTotDeb   = 0"+CRLF
cCorpo += "   Select @nTotCrd   = 0"+CRLF
cCorpo += "   Select @OUT_LOTE  = ''"+CRLF
cCorpo += "   select @OUT_DOC   = ''"+CRLF
cCorpo += "   select @OUT_CONT  = @iContador"+CRLF
cCorpo += "   "+CRLF
cCorpo += "   select @cAux      = 'CT2'"+CRLF
cCorpo += "   exec "+cXFILIAL+" @cAux, @IN_FILIALDEST, @cFilial_CT2 OutPut"+CRLF
cCorpo += "   select @cAux      = 'CTF'"+CRLF
cCorpo += "   exec "+cXFILIAL+" @cAux, @IN_FILIALDEST, @cFilial_CTF OutPut"+CRLF
cCorpo += CRLF
/* Valor no Centro Custo     = A
   Total da Classe de valor  = B
   Total do Item             = C
   @nValor = A - B - C
   @nValor = ( @nAtuCrd - @nAtuDeb ) - ( @nAtuCrdCTI - @nAtuDebCTI ) - @nValorAux  */
cCorpo += "   Declare CUR_CTB220CT3 insensitive cursor  for"+CRLF
cCorpo += "   Select CT3_FILIAL, CT3_MOEDA, CT3_DATA, CT3_CONTA, CT3_CUSTO, CT3_ATUDEB,CT3_ATUCRD"+CRLF
cCorpo += "       From "+cTabela+" A"+CRLF
cCorpo += "      Where D_E_L_E_T_ = ' '"+CRLF
If Substr(cFiliais,3,1) = " "
	cCorpo += "        and CT3_FILIAL = '  '"+CRLF
Else
	cCorpo += "        and CT3_FILIAL IN "+cFiliais+CRLF
EndIf
// PASSO4
cCorpo += "        and CT3_DATA  <= @IN_DATA"+CRLF
cCorpo += "        and CT3_TPSALD = @IN_TPSALDO"+CRLF
cCorpo += "        and CT3_LP    <> 'S'"+CRLF
cCorpo += "        and ( (CT3_MOEDA  = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP = '0' )"+CRLF
cCorpo += "        and CT3_DATA   =( Select Max(CT3_DATA) From "+cTabela+CRLF
cCorpo += "                           Where D_E_L_E_T_ = ' '"+CRLF
cCorpo += "                             and CT3_FILIAL = A.CT3_FILIAL"+CRLF
cCorpo += "                             and CT3_DATA  <= @IN_DATA"+CRLF
cCorpo += "                             and CT3_TPSALD = @IN_TPSALDO"+CRLF
cCorpo += "                             and CT3_CONTA  = A.CT3_CONTA"+CRLF
cCorpo += "                             and CT3_CUSTO  = A.CT3_CUSTO"+CRLF 
cCorpo += "                             and CT3_LP    <> 'S'"+CRLF
cCorpo += "                             and CT3_MOEDA  = A.CT3_MOEDA )"+CRLF
cCorpo += "   Order By 1, 4, 5, 2, 3"+CRLF
cCorpo += "   For read only"+CRLF
cCorpo += "   Open CUR_CTB220CT3"+CRLF
cCorpo += "   Fetch CUR_CTB220CT3 into @cFilial_CT3, @cMoeda, @cData, @cConta, @cCusto, @nAtuDeb, @nAtuCrd"+CRLF
cCorpo += CRLF
cCorpo += "   While ( @@fetch_status = 0 ) begin"+CRLF
cCorpo += "      select @cAux      = 'CTI'"+CRLF
cCorpo += "      exec "+cXFILIAL+" @cAux, @cFilial_CT3, @cFilial_CTI OutPut"+CRLF
cCorpo += "      select @cAux      = 'CT4'"+CRLF
cCorpo += "      exec "+cXFILIAL+" @cAux, @cFilial_CT3, @cFilial_CT4 OutPut"+CRLF
/* ---------------------------------------------------------------------------------------
   Somo um no Documento e qdo a Linha for maxlinha
   --------------------------------------------------------------------------------------- */
//--    verifico qto foi lancado no CTI sem o ITEM
cCorpo += "      Select @nTotDeb    = 0"+CRLF
cCorpo += "      Select @nTotCrd    = 0"+CRLF
cCorpo += "      select @nAtuDebCTI = 0"+CRLF
cCorpo += "      select @nAtuCrdCTI = 0"+CRLF
cCorpo += "      Select @nAtuDebCT4 = 0"+CRLF
cCorpo += "      Select @nAtuCrdCT4 = 0"+CRLF
cCorpo += "      Select @nAuxDebCT4 = 0"+CRLF
cCorpo += "      Select @nAuxCrdCT4 = 0"+CRLF
cCorpo += CRLF
// PASSO5  nao tem group by neste select sum
cCorpo += "      Select @nAtuDebCTI = IsNull( Sum(CTI_ATUDEB), 0 ), @nAtuCrdCTI = IsNull( Sum(CTI_ATUCRD), 0 )"+CRLF
cCorpo += "        From "+cTabCTI+" B"+CRLF
cCorpo += "       Where D_E_L_E_T_ = ' '"+CRLF
cCorpo +="          and CTI_FILIAL = @cFilial_CTI"+CRLF
cCorpo += "         and CTI_CONTA  = @cConta"+CRLF
cCorpo += "         and CTI_CUSTO  = @cCusto"+CRLF
cCorpo += "         and CTI_MOEDA  = @cMoeda"+CRLF
cCorpo += "         and CTI_TPSALD = @IN_TPSALDO"+CRLF
cCorpo += "         and CTI_DATA  <= @IN_DATA"+CRLF
cCorpo += "         and CTI_LP    <> 'S'"+CRLF
cCorpo += "         and CTI_DATA   =( Select Max(CTI_DATA) From "+cTabCTI+CRLF
cCorpo += "         							Where D_E_L_E_T_ = ' '"+CRLF
cCorpo += "      							     and CTI_FILIAL = @cFilial_CTI"+CRLF
cCorpo += "        					        and CTI_CONTA  = @cConta"+CRLF
cCorpo += "                              and CTI_CUSTO  = @cCusto"+CRLF
cCorpo += "                              and CTI_ITEM   = B.CTI_ITEM"+CRLF
cCorpo += "                              and CTI_CLVL   = B.CTI_CLVL"+CRLF
cCorpo += "         					        and CTI_TPSALD = @IN_TPSALDO"+CRLF
cCorpo += "                              and CTI_DATA  <= @IN_DATA"+CRLF
cCorpo += "                              and CTI_LP    <> 'S'"+CRLF
cCorpo += "                              and CTI_MOEDA  = @cMoeda)"+CRLF
cCorpo += CRLF
      /* 2 -  VERIFICO QTO JA FOI LANCADO NO CT4 */
// PASSO6
cCorpo += "      Declare CUR_CTB220CT4 insensitive cursor  for"+CRLF
cCorpo += "      Select CT4_CONTA, CT4_CUSTO, CT4_ITEM, CT4_ATUDEB, CT4_ATUCRD"+CRLF
cCorpo += "        From "+cTabCT4+" C"+CRLF
cCorpo += "       Where D_E_L_E_T_ = ' '"+CRLF
cCorpo += "         and CT4_FILIAL = @cFilial_CT4"+CRLF
cCorpo += "         and CT4_CONTA  = @cConta"+CRLF
cCorpo += "         and CT4_CUSTO  = @cCusto"+CRLF
cCorpo += "         and CT4_MOEDA  = @cMoeda"+CRLF
cCorpo += "         and CT4_TPSALD = @IN_TPSALDO"+CRLF
cCorpo += "         and CT4_DATA  <= @IN_DATA"+CRLF
cCorpo += "         and CT4_LP    <> 'S'"+CRLF
cCorpo += "         and CT4_DATA   =( Select Max(CT4_DATA) From "+cTabCT4+CRLF
cCorpo += "                            Where D_E_L_E_T_ = ' '"+CRLF
cCorpo += "                              and CT4_FILIAL = @cFilial_CT4"+CRLF
cCorpo += "                              and CT4_CONTA  = @cConta"+CRLF
cCorpo += "                              and CT4_CUSTO  = @cCusto"+CRLF
cCorpo += "                              and CT4_ITEM   = C.CT4_ITEM"+CRLF
cCorpo += "                              and CT4_MOEDA  = @cMoeda"+CRLF
cCorpo += "                              and CT4_TPSALD = @IN_TPSALDO"+CRLF
cCorpo += "                              and CT4_LP    <> 'S'"+CRLF
cCorpo += "                              and CT4_DATA  <= @IN_DATA)"+CRLF
cCorpo += "      Order By 1, 2, 3"+CRLF
cCorpo += "      For read only"+CRLF
cCorpo += "      Open CUR_CTB220CT4"+CRLF
cCorpo += "      Fetch CUR_CTB220CT4 into @cContaCT4, @cCustoCT4, @cItemCT4, @nAtuDebCT4, @nAtuCrdCT4"+CRLF
cCorpo += CRLF
cCorpo += "      While ( @@fetch_status = 0 ) begin"+CRLF
         /*  O item no CT4 AAAAAAAAAAAAAAAAQUI*/
cCorpo += "         Select @nValorDeb = 0"+CRLF
cCorpo += "         Select @nValorCrd = 0"+CRLF
// PASSO7
cCorpo += "         Select @nValorDeb = IsNull( Sum(CTI_ATUDEB), 0 ), @nValorCrd = IsNull( Sum(CTI_ATUCRD), 0 )"+CRLF
cCorpo += "           From " +cTabCTI+" D"+CRLF
cCorpo += "          Where CTI_FILIAL = @cFilial_CTI"+CRLF
cCorpo += "            and CTI_CONTA  = @cContaCT4"+CRLF
cCorpo += "            and CTI_CUSTO  = @cCustoCT4"+CRLF
cCorpo += "            and CTI_ITEM   = @cItemCT4"+CRLF
cCorpo += "            and CTI_MOEDA  = @cMoeda"+CRLF
cCorpo += "            and CTI_TPSALD = @IN_TPSALDO"+CRLF
cCorpo += "            and CTI_DATA  <= @IN_DATA"+CRLF
cCorpo += "            and CTI_LP    != 'S'"+CRLF
cCorpo += "            and D_E_L_E_T_ = ' '"+CRLF
cCorpo += "            and CTI_DATA   =( Select Max(CTI_DATA) From "+cTabCTI+CRLF
cCorpo += "            							Where D_E_L_E_T_ = ' '"+CRLF
cCorpo += "         							     and CTI_FILIAL = @cFilial_CTI"+CRLF
cCorpo += "            					        and CTI_DATA  <= @IN_DATA"+CRLF
cCorpo += "            					        and CTI_TPSALD = @IN_TPSALDO"+CRLF
cCorpo += "            					        and CTI_CONTA  = @cContaCT4"+CRLF
cCorpo += "                                 and CTI_CUSTO  = @cCustoCT4"+CRLF
cCorpo += "                                 and CTI_ITEM   = @cItemCT4"+CRLF
cCorpo += "                                 and CTI_CLVL   = D.CTI_CLVL"+CRLF
cCorpo += "                                 and CTI_LP    <> 'S'"+CRLF
cCorpo += "                                 and CTI_MOEDA  = @cMoeda )"+CRLF
cCorpo += "         "+CRLF
cCorpo += "         Select @nAuxDebCT4 = @nAuxDebCT4 + (@nAtuDebCT4 - @nValorDeb)"+CRLF
cCorpo += "         Select @nAuxCrdCT4 = @nAuxCrdCT4 + (@nAtuCrdCT4 - @nValorCrd)"+CRLF
cCorpo += "         Fetch CUR_CTB220CT4 into @cContaCT4, @cCustoCT4, @cItemCT4, @nAtuDebCT4, @nAtuCrdCT4"+CRLF
cCorpo += "      End"+CRLF
cCorpo += "      Close CUR_CTB220CT4"+CRLF
cCorpo += "      Deallocate CUR_CTB220CT4"+CRLF
cCorpo += CRLF
      /*  FIM DA VERIFICACAO - qto ja foi lancado no CT4 */
      /*     Vlr lancar    Total do CCusto      -   Total da Calsse de Valor     - Total co Item   */
cCorpo += "      Select @nTotDeb   = @nTotDeb + ( @nAtuDeb - @nAtuDebCTI - @nAuxDebCT4 )"+CRLF
cCorpo += "      Select @nTotCrd   = @nTotCrd + ( @nAtuCrd - @nAtuCrdCTI - @nAuxCrdCT4 )"+CRLF
cCorpo += "      Select @nValor = ( @nTotCrd - @nTotDeb )"+CRLF
cCorpo += "      select @iLinha1 = 1"+CRLF
      /*   @lCrialinha = '1' gerar CT2 */
cCorpo += "      select @lCriaLinha = '1'"+CRLF
cCorpo += "      While @iLinha1 < 3 begin"+CRLF
cCorpo += "         If ( Round(@nTotCrd, 2)  = Round(@nTotDeb, 2) ) and ( Round(@nTotCrd, 2) != 0 or Round(@nTotDeb, 2) != 0 ) begin"+CRLF
cCorpo += "            If @iLinha1 = 1 begin"+CRLF
cCorpo += "               Select @nValor = @nTotCrd"+CRLF
cCorpo += "               select @iLinha1 = 2"+CRLF
cCorpo += "            end else begin"+CRLF
cCorpo += "               If @iLinha1 = 2 begin"+CRLF
cCorpo += "                  Select @nValor = ( 0 - @nTotDeb )"+CRLF
cCorpo += "                  select @iLinha1 = 3"+CRLF
cCorpo += "               End"+CRLF
cCorpo += "            End"+CRLF
cCorpo += "            select @lPrim = '1'"+CRLF
cCorpo += "            select @lCriaLinha = '1'"+CRLF
cCorpo += "         end else begin"+CRLF
cCorpo += "            If Round(@nValor, 2) != 0 begin"+CRLF
cCorpo += "               select @lCriaLinha = '1'"+CRLF
cCorpo += "            end else begin"+CRLF
cCorpo += "               select @lCriaLinha = '0'"+CRLF
cCorpo += "            end"+CRLF
cCorpo += "            select @iLinha1 = 3"+CRLF
cCorpo += "         end"+CRLF
cCorpo += "         If @lCriaLinha = '1' begin"+CRLF
cCorpo += "            select @iContador = 1"+CRLF
/* ---------------------------------------------------------------------------------------
   Somo um no Documento Qdo mudar de filial e qdo a Linha for maxlinha
   --------------------------------------------------------------------------------------- */
cCorpo += "            If ( @cFilial_CT3 != @cFilAnt and (@cFilAnt is not null) ) begin"+CRLF
cCorpo += "               If @cDoc = '999999' begin"+CRLF
cCorpo += "                  select @cAux1     = '0'"+CRLF
cCorpo += "                  select @cLoteAux  = @cLote"+CRLF
cCorpo += "                  Exec "+cMSSOMA1+" @cLoteAux, @cAux1, @cLote OutPut"+CRLF
cCorpo += "                  select @cDoc = '000000'"+CRLF
cCorpo += "               End"+CRLF
cCorpo += "               select @iLinha = 1"+CRLF
cCorpo += "               select @iAux   = Len( @cLinha )"+CRLF
cCorpo += "               exec "+cMSSTRZERO+" @iLinha, @iAux, @cLinha output"+CRLF
cCorpo += "               select @cAux1     = '0'"+CRLF
cCorpo += "               select @cDocAux   = @cDoc"+CRLF
cCorpo += "               Exec "+cMSSOMA1+" @cDocAux, @cAux1, @cDoc OutPut"+CRLF
cCorpo += "            end else begin"+CRLF
cCorpo += "               If @IN_LMOEDAESP = '1' begin"+CRLF
cCorpo += "                  If @iLinha = @iMaxLinha begin"+CRLF
cCorpo += "                     If @cDoc = '999999' begin"+CRLF
cCorpo += "                        select @cAux1     = '0'"+CRLF
cCorpo += "                        select @cLoteAux  = @cLote"+CRLF
cCorpo += "                        Exec "+cMSSOMA1+" @cLoteAux, @cAux1, @cLote OutPut"+CRLF
cCorpo += "                        select @cDoc = '000000'"+CRLF
cCorpo += "                     End"+CRLF
cCorpo += "                     select @iLinha = 1"+CRLF
cCorpo += "                     select @iAux   = Len( @cLinha )"+CRLF
cCorpo += "                     exec "+cMSSTRZERO+" @iLinha, @iAux, @cLinha output"+CRLF
cCorpo += "                     select @cDocAux   = @cDoc"+CRLF
cCorpo += "                     Exec "+cMSSOMA1+" @cDocAux, @cAux1, @cDoc OutPut"+CRLF
cCorpo += "                  end else begin"+CRLF
cCorpo += "                     select @cAux1     = '0'"+CRLF
cCorpo += "                     select @cLinhaAux = @cLinha"+CRLF
cCorpo += "                     Exec "+cMSSOMA1+" @cLinhaAux, @cAux1, @cLinha OutPut"+CRLF
cCorpo += "                     select @iLinha = @iLinha + 1"+CRLF
cCorpo += "                  End"+CRLF
cCorpo += "               End else begin"+CRLF
/* ---------------------------------------------------------------------------------------
   Qdo a moeda nao e'especifica gero a proxima linha somente qdo a moeda for diferente
   --------------------------------------------------------------------------------------- */
cCorpo += "                  If ( @cDataAnt != @cData or @cContaAnt != @cConta or @cCustoAnt != @cCusto ) or @lPrim  = '1' begin"+CRLF
cCorpo += "                     select @lPrim = '0'"+CRLF
cCorpo += "                     If @iLinha = @iMaxLinha begin"+CRLF
cCorpo += "                        If @cDoc = '999999' begin"+CRLF
cCorpo += "                           select @cAux1     = '0'"+CRLF
cCorpo += "                           select @cLoteAux  = @cLote"+CRLF
cCorpo += "                           Exec "+cMSSOMA1+" @cLoteAux, @cAux1, @cLote OutPut"+CRLF
cCorpo += "                           select @cDoc = '000000'"+CRLF
cCorpo += "                        End"+CRLF
cCorpo += "                        select @iLinha = 1"+CRLF
cCorpo += "                        select @iAux   = Len( @cLinha )"+CRLF
cCorpo += "                        exec "+cMSSTRZERO+" @iLinha, @iAux, @cLinha output"+CRLF
cCorpo += "                        select @cDocAux   = @cDoc"+CRLF
cCorpo += "                        Exec "+cMSSOMA1+" @cDocAux, @cAux1, @cDoc OutPut"+CRLF
cCorpo += "                     end else begin"+CRLF
cCorpo += "                        select @cAux1     = '0'"+CRLF
cCorpo += "                        select @cLinhaAux = @cLinha"+CRLF
cCorpo += "                        Exec "+cMSSOMA1+" @cLinhaAux, @cAux1, @cLinha OutPut"+CRLF
cCorpo += "                        select @iLinha = @iLinha + 1"+CRLF
cCorpo += "                     End"+CRLF
cCorpo += "                  End"+CRLF
cCorpo += "               End"+CRLF
cCorpo += "            End"+CRLF
/* ---------------------------------------------------------------------------------------
   Valor, ct2_dc, cta débito e credito  a Gravar
   --------------------------------------------------------------------------------------- */
cCorpo += "            Select @cSeqLan = @cLinha"+CRLF
cCorpo += "            If @nValor < 0 begin"+CRLF
/* ---------------------------------------------
   Lanca a Débito
   --------------------------------------------- */
cCorpo += "               Select @cDc = '1'"+CRLF
cCorpo += "               Select @cContaDeb = @cConta"+CRLF
cCorpo += "               Select @cContaCrd = ' '"+CRLF
cCorpo += "               Select @cCustoDeb = @cCusto"+CRLF
cCorpo += "               Select @cCustoCrd = ' '"+CRLF
cCorpo += "               Select @nValor    = @nValor * ( -1 )"+CRLF
cCorpo += "            end else begin"+CRLF
/* ---------------------------------------------
   Lanca a Credito
   --------------------------------------------- */
cCorpo += "               Select @cDc = '2'"+CRLF
cCorpo += "               Select @cContaDeb = ' '"+CRLF
cCorpo += "               Select @cContaCrd = @cConta"+CRLF
cCorpo += "               Select @cCustoDeb = ' '"+CRLF
cCorpo += "               Select @cCustoCrd = @cCusto"+CRLF
cCorpo += "            end"+CRLF
/* insercao na tabela destino CT2  */
/* ----------------------------------------------------------------------------
    Atualizao CTF
   ---------------------------------------------------------------------------- */
cCorpo += "            Select @iRecnoCTF = R_E_C_N_O_"+CRLF
cCorpo += "              From "+cCTFDest+CRLF
cCorpo += "             Where CTF_FILIAL = @cFilial_CTF"+CRLF
cCorpo += "               and CTF_DATA   = @IN_DATA"+CRLF
cCorpo += "               and CTF_LOTE   = @cLote"+CRLF
cCorpo += "               and CTF_SBLOTE = @cSubLote"+CRLF
cCorpo += "               and CTF_DOC    = @cDoc"+CRLF
cCorpo += "               and D_E_L_E_T_ = ' '"+CRLF
cCorpo += "            Begin tran"+CRLF
cCorpo += "            If @iRecnoCTF Is Null begin "+CRLF
cCorpo += "               Select @iRecnoCTF = IsNull(Max( R_E_C_N_O_), 0) From "+cCTFDest+CRLF
cCorpo += "               Select @iRecnoCTF = @iRecnoCTF + 1"+CRLF
cCorpo += "               Insert into "+cCTFDest+" ( CTF_FILIAL,   CTF_DATA, CTF_LOTE, CTF_SBLOTE, CTF_DOC, CTF_LINHA, R_E_C_N_O_ )"+CRLF
cCorpo += "                           Values ( @cFilial_CTF, @IN_DATA, @cLote,   @cSubLote,  @cDoc,   @cLinha,   @iRecnoCTF )"+CRLF
cCorpo += "            end else begin"+CRLF
cCorpo += "               Update "+cCTFDest+CRLF
cCorpo += "               Set CTF_LINHA = @cLinha"+CRLF
cCorpo += "               Where R_E_C_N_O_ = @iRecnoCTF"+CRLF
cCorpo += "            End"+CRLF
cCorpo += "            commit tran"+CRLF
cCorpo += "            If @IN_LMOEDAESP = '1' and @IN_MOEDA != '01' begin"+CRLF
cCorpo += "               Select @cMoeda1 = '01'"+CRLF
cCorpo += "               Select @nValor1 = 0"+CRLF
cCorpo += "               Select @cCrConv   = '5'"+CRLF
cCorpo += "               Select @iRecno = IsNull( Max( R_E_C_N_O_ ), 0 ) From "+cCT2Dest+CRLF
cCorpo += "               Select @iRecno = @iRecno + 1"+CRLF
cCorpo += "               Begin Tran"+CRLF
cCorpo += "               Insert into "+cCT2Dest+" (CT2_FILIAL,   CT2_DATA,     CT2_LOTE,    CT2_SBLOTE, CT2_DOC,    CT2_LINHA,  CT2_MOEDLC, CT2_DC,"+CRLF
cCorpo += "                                   CT2_DEBITO,   CT2_CREDIT,   CT2_VALOR,   CT2_HIST,   CT2_CCD,    CT2_CCC,"+CRLF
cCorpo += "                                   CT2_EMPORI,   CT2_FILORI,   CT2_TPSALD,  CT2_MANUAL, CT2_ROTINA, CT2_AGLUT,"+CRLF
cCorpo += "                                   CT2_SEQHIS,   CT2_SEQLAN,   CT2_CRCONV,  R_E_C_N_O_ )"+CRLF
cCorpo += "                           Values (@cFilial_CT2, @IN_DATA,     @cLote,      @cSubLote,  @cDoc,      @cLinha,    @cMoeda1,   @cDc,"+CRLF
cCorpo += "                                   @cContaDeb,   @cContaCrd,   @nValor1,    @cHist,     @cCustoDeb, @cCustoCrd,"+CRLF
cCorpo += "                                   @IN_EMPORI,   @cFilial_CT3, @IN_TPSALDO, @cManual,   @cRotina,   @cAglut,"+CRLF
cCorpo += "                                   @cSeqHis,     @cSeqLan,     @cCrConv,    @iRecno )"+CRLF
cCorpo += "               Commit Tran"+CRLF
cCorpo += "            End"+CRLF
cCorpo += "            Select @nValor = Round( @nValor, 2)"+CRLF
cCorpo += "            Select @iRecno = IsNull( Max( R_E_C_N_O_ ), 0 ) From "+cCT2Dest+CRLF
cCorpo += "            Select @iRecno = @iRecno + 1"+CRLF
cCorpo += "            Select @cCrConv   = '4'"+CRLF
cCorpo += "            Begin Tran"+CRLF
cCorpo += "            Insert into "+cCT2Dest+" (CT2_FILIAL,   CT2_DATA,     CT2_LOTE,    CT2_SBLOTE, CT2_DOC,    CT2_LINHA,  CT2_MOEDLC, CT2_DC,"+CRLF
cCorpo += "                                CT2_DEBITO,   CT2_CREDIT,   CT2_VALOR,   CT2_HIST,   CT2_CCD,    CT2_CCC, "+CRLF
cCorpo += "                                CT2_EMPORI,   CT2_FILORI,   CT2_TPSALD,  CT2_MANUAL, CT2_ROTINA, CT2_AGLUT,"+CRLF
cCorpo += "                                CT2_SEQHIS,   CT2_SEQLAN,   CT2_CRCONV,  R_E_C_N_O_ )"+CRLF
cCorpo += "                        Values (@cFilial_CT2, @IN_DATA,     @cLote,      @cSubLote,  @cDoc,      @cLinha,     @cMoeda,   @cDc,"+CRLF
cCorpo += "                                @cContaDeb,   @cContaCrd,   @nValor,     @cHist,     @cCustoDeb, @cCustoCrd, "+CRLF
cCorpo += "                                @IN_EMPORI,   @cFilial_CT3, @IN_TPSALDO, @cManual,   @cRotina,   @cAglut,"+CRLF
cCorpo += "                                @cSeqHis,     @cSeqLan,     @cCrConv,    @iRecno )"+CRLF
cCorpo += "            Commit Tran"+CRLF
cCorpo += "         End"+CRLF
cCorpo += "      End"+CRLF
cCorpo += "      select @cMoedaAnt = @cMoeda"+CRLF
cCorpo += "      select @cDataAnt  = @cData"+CRLF
cCorpo += "      select @cContaAnt = @cConta"+CRLF
cCorpo += "      select @cCustoAnt = @cCusto"+CRLF
cCorpo += "      select @cFilAnt   = @cFilial_CT3"+CRLF
/* ------------------------------------------------------------------------------------------------------
   Tratamento para o DB2
   ------------------------------------------------------------------------------------------------------ */
If Trim(TcGetDb()) = 'DB2'
	cCorpo += "      SELECT @fim_CUR = 0"+CRLF
EndIf
cCorpo += "      Fetch CUR_CTB220CT3 into @cFilial_CT3, @cMoeda, @cData, @cConta, @cCusto, @nAtuDeb, @nAtuCrd"+CRLF
      /*   saldo na moeda 1 zerado e na 2 nao zerado */
cCorpo += "      If ( @cFilial_CT3 != @cFilAnt or @cDataAnt != @cData or @cContaAnt != @cConta or @cCustoAnt != @cCusto) begin"+CRLF
cCorpo += "         select @lPrim  = '1'"+CRLF
cCorpo += "      End"+CRLF
cCorpo += "   End"+CRLF
cCorpo += "   Close CUR_CTB220CT3"+CRLF
cCorpo += "   Deallocate CUR_CTB220CT3"+CRLF
cCorpo += CRLF
cCorpo += "   Select @OUT_LOTE = @cLote"+CRLF
cCorpo += "   Select @OUT_DOC = @cDoc"+CRLF
cCorpo += "   select @OUT_CONT = @iContador"+CRLF
cCorpo += "End "+CRLF

cQuery := cParam+cDeclare+cCorpo
cQuery := MsParse(cQuery,Alltrim(TcGetDB()))
cQuery := CtbAjustaP(.F., cQuery)

Return (cQuery)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ctb220CT7  ³ Autor  ³ Alice Y. Yamamoto       ³ Data 08.03.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Cria procedure p geracao de lactos de saldos inciais do CT7 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ctb220CT7(cEmp, cCT2Dest, cCTFDest, cTabela, aEmpresas )    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³cQuery -> procedure de geracao de lactos de slds iniciais CT7³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ ExpC1 = cEmp     - empresa que tera os dados consolidados   ³±±
±±³           ³ ExpC2 = cCT2Dest - CT2 destino. Os dados serao consolidados ³±±
±±³           ³ ExpC2 = cCTFDest - CTF destino. Os dados serao consolidados ³±±
±±³           ³ ExpC3 = cTabela  - Tabela(CT7)que sera os consolidada       ³±±
±±³           ³ ExpA1 = aEmpresas- Array com as empresas                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb220CT7(cEmp, cCT2Dest, cCTFDest, cTabela, aEmpresas, cArray)
Local cParam   := ""
Local cDeclare := ""
Local cCorpo   := ""
Local cQuery   := ""
Local aCampos  := CT2->(DbStruct())
Local cTabCTI
Local cTabCT4
Local cTabCT3
Local aEmpTab
Local nPos
Local cINAux
Local cFiliais
Local cTipo
Local cCTB020    := IIF(FindFunction("GetSPName"), GetSPName("CTB020","03"), "CTB020")
Local cXFILIAL  :=  xProcedure( IIF(Alltrim(cCTB020) = "CTB020_03", "XFILIAL_03", "XFILIAL" ))
Local cMSSTRZERO:=  IIF(Alltrim(cCTB020) = "CTB020_03", "MSSTRZERO_03"+"_"+cEmpAnt, "MSSTRZERO")
Local cMSSOMA1  :=  IIF(Alltrim(cCTB020) = "CTB020_03", "MSSOMA1_03"+"_"+cEmpAnt, "MSSOMA1")

aEmpTab := Ctb220aEmp(aEmpresas, "CTI")
nPos    := Ascan( aEmpTab, {|x| Alltrim(x[1]) == cEmp } )
cTabCTI := aEmpTab[nPos][2]

aEmpTab := Ctb220aEmp(aEmpresas, "CT4")
nPos    := Ascan( aEmpTab, {|x| Alltrim(x[1]) == cEmp } )
cTabCT4 := aEmpTab[nPos][2]

aEmpTab := Ctb220aEmp(aEmpresas, "CT3")
nPos    := Ascan( aEmpTab, {|x| Alltrim(x[1]) == cEmp } )
cTabCT3 := aEmpTab[nPos][2]

cINAux   := "#"+cEmp
cFiliais := CTB220FilIn(cInAux, cArray)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure =>cQuery = cParam+cDeclare+cCorpo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Parametros de entrada - cParam                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cParam := " Create Procedure CTB220CT7_"+cEmpAnt+CRLF
cParam += "(" +CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_EMPORI" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_EMPORI       "+cTipo+CRLF  // empresa destino
cParam += "  @IN_FILIALDEST   Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )," +CRLF  // filial destino sm0->m0_codfil
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_TPSALD" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_TPSALDO      "+cTipo+CRLF
cParam += "  @IN_DATA         Char( 08 )," +CRLF
cParam += "  @IN_LMOEDAESP    Char( 01 )," +CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_MOEDLC" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_MOEDA        "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_LOTE" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_LOTE         "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_SBLOTE" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_SUBLOTE      "+cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_DOC" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+"),"
cParam += "  @IN_DOC          "+cTipo+CRLF
cParam += "  @IN_MAXLINHA     Integer," +CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_LOTE" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cParam += "  @OUT_LOTE        "+cTipo+" OutPut," +CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_DOC" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cParam += "  @OUT_DOC         "+cTipo+" OutPut, " +CRLF
cParam += "  @OUT_CONT        Integer    OutPut " +CRLF
cParam += ")"+CRLF
cParam += "as "+CRLF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaracao de variaveis da Procedure - cDeclare                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cDeclare := "Declare @cFilial_CT2 Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )" +CRLF
cDeclare += "Declare @cFilial_CT3 Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )" +CRLF
cDeclare += "Declare @cFilial_CT4 Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )" +CRLF
cDeclare += "Declare @cFilial_CT7 Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )" +CRLF
cDeclare += "Declare @cFilial_CTF Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )" +CRLF
cDeclare += "Declare @cFilial_CTI Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )" +CRLF
cDeclare += "Declare @cFilAnt     Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )" +CRLF
cDeclare += "Declare @cData       Char( 08 )" +CRLF
cDeclare += "Declare @cDataAnt    Char( 08 )" +CRLF
cDeclare += "Declare @cAux1       Char( 01 )" +CRLF
cDeclare += "Declare @cAux        Char( 03 )" +CRLF
cDeclare += "Declare @lPrim       Char( 01 )" +CRLF
cDeclare += "Declare @cDc         Char( 01 )" +CRLF
cDeclare += "Declare @cManual     Char( 01 )" +CRLF
cDeclare += "Declare @cRotina     VarChar( 10 )" +CRLF
cDeclare += "Declare @cAglut      Char( 01 )" +CRLF
cDeclare += "Declare @cCrConv     Char( 01 )" +CRLF
cDeclare += "Declare @iRecno      integer" +CRLF
cDeclare += "Declare @iRecnoCTF   integer" +CRLF
cDeclare += "Declare @iMaxLinha   integer" +CRLF
cDeclare += "Declare @iLinha      integer" +CRLF
cDeclare += "Declare @iAux        integer" +CRLF
cDeclare += "Declare @iContador   integer" +CRLF
cDeclare += "Declare @cSubLote    Char( 03 )" +CRLF
/* Crio com tamanho das variaveis de acordo com a estrutura do CT2*/
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_HIST" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cHist      "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_SEQHIS" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cSeqHis    "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_SEQLAN" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cSeqLan    "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_DOC" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cDoc       "+ cTipo+CRLF
cDeclare += "Declare @cDocAux    "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_LOTE" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cLote      "+ cTipo+CRLF
cDeclare += "Declare @cLoteAux   "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_DEBITO" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cConta     "+ cTipo+CRLF
cDeclare += "Declare @cContaDeb  "+ cTipo+CRLF
cDeclare += "Declare @cContaCrd  "+ cTipo+CRLF
cDeclare += "Declare @cContaAnt  "+ cTipo+CRLF
cDeclare += "Declare @cContaCT3  "+ cTipo+CRLF
cDeclare += "Declare @cContaCT4  "+ cTipo+CRLF
cDeclare += "Declare @cContaCT4A "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_CCD" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cCustoCT3  "+ cTipo+CRLF
cDeclare += "Declare @cCustoCT4  "+ cTipo+CRLF
cDeclare += "Declare @cCustoCT4A "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_ITEMD" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cItemCT4  "+ cTipo+CRLF
cDeclare += "Declare @cItemCT4A "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_MOEDLC" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cMoeda    "+ cTipo+CRLF
cDeclare += "Declare @cMoeda1   "+ cTipo+CRLF
cDeclare += "Declare @cMoedaAnt "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_LINHA" } )
cTipo := " Char("+StrZero(aCampos[nPos][3],3)+")"
cDeclare += "Declare @cLinha    "+ cTipo+CRLF
cDeclare += "Declare @cLinhaAux "+ cTipo+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CT2_VALOR" } )
cTipo := " Float"
cDeclare += "Declare @nValor        "+cTipo+CRLF
cDeclare += "Declare @nValor1       "+cTipo+CRLF
cDeclare += "Declare @nValorDeb     "+cTipo+CRLF
cDeclare += "Declare @nValorCrd     "+cTipo+CRLF
cDeclare += "Declare @nAtuDeb       "+cTipo+CRLF
cDeclare += "Declare @nAtuCrd       "+cTipo+CRLF
cDeclare += "Declare @nAtuDebCT3    "+cTipo+CRLF
cDeclare += "Declare @nAtuCrdCT3    "+cTipo+CRLF
cDeclare += "Declare @nAtuDebCT4    "+cTipo+CRLF
cDeclare += "Declare @nAtuCrdCT4    "+cTipo+CRLF
cDeclare += "Declare @nAtuDebCT4A   "+cTipo+CRLF
cDeclare += "Declare @nAtuCrdCT4A   "+cTipo+CRLF
cDeclare += "Declare @nAtuDebCTI    "+cTipo+CRLF
cDeclare += "Declare @nAtuCrdCTI    "+cTipo+CRLF
cDeclare += "Declare @nAtuDebCTIA   "+cTipo+CRLF
cDeclare += "Declare @nAtuCrdCTIA   "+cTipo+CRLF
cDeclare += "Declare @iLinha1       Integer"+CRLF
cDeclare += "Declare @lCriaLinha    Char(01)"+CRLF
cDeclare += "Declare @nTotDebCT4A   "+cTipo+CRLF
cDeclare += "Declare @nTotCrdCT4A   "+cTipo+CRLF
cDeclare += "Declare @nTotDebCT3    "+cTipo+CRLF
cDeclare += "Declare @nTotCrdCT3    "+cTipo+CRLF
cDeclare += "Declare @nTotDebCT4    "+cTipo+CRLF
cDeclare += "Declare @nTotCrdCT4    "+cTipo+CRLF
cDeclare += "Declare @nTotDeb       "+cTipo+CRLF
cDeclare += "Declare @nTotCrd       "+cTipo+CRLF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Corpo da Procedure                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCorpo := "begin"+CRLF 
cCorpo += "   Select @cLote     = @IN_LOTE"+CRLF
cCorpo += "   Select @cSubLote  = @IN_SUBLOTE"+CRLF
cCorpo += "   Select @cDoc      = @IN_DOC"+CRLF
cCorpo += "   Select @iRecno    = 0"+CRLF
cCorpo += "   Select @iRecnoCTF = 0"+CRLF
cCorpo += "   Select @iLinha    = 1"+CRLF
cCorpo += "   Select @iContador = 0"+CRLF
cCorpo += "   Select @cLinha    = '000'"+CRLF
cCorpo += "   Select @cLinhaAux = '000'"+CRLF
cCorpo += "   Select @cAux1     = '0'"+CRLF
cCorpo += "   select @cMoedaAnt = ' '"+CRLF
cCorpo += "   select @cDataAnt  = ' '"+CRLF
cCorpo += "   select @cContaAnt = ' '"+CRLF
cCorpo += "   select @lPrim     = '1'"+CRLF
cCorpo += "   Select @cHist     = 'Saldo Inicial'"+CRLF
cCorpo += "   Select @cManual   = '1'"+CRLF
cCorpo += "   Select @cRotina   = 'CTBA101'"+CRLF
cCorpo += "   Select @cAglut    = '2'"+CRLF
cCorpo += "   Select @cSeqHis   = '001'"+CRLF
cCorpo += "   Select @cSeqLan   = ''"+CRLF
cCorpo += "   Select @cCrConv   = '4'"+CRLF
cCorpo += "   Select @iMaxLinha = @IN_MAXLINHA"+CRLF
cCorpo += "   select @nValor    = 0"+CRLF
cCorpo += "   Select @iAux      = 0"+CRLF
cCorpo += "   Select @OUT_LOTE  = ''"+CRLF
cCorpo += "   select @OUT_DOC   = ''"+CRLF
cCorpo += "   select @OUT_CONT  = @iContador"+CRLF
cCorpo += CRLF
cCorpo += "   select @cAux      = 'CT2'"+CRLF
cCorpo += "   exec "+cXFILIAL+" @cAux, @IN_FILIALDEST, @cFilial_CT2 OutPut"+CRLF
cCorpo += "   select @cAux      = 'CTF'"+CRLF
cCorpo += "   exec "+cXFILIAL+" @cAux, @IN_FILIALDEST, @cFilial_CTF OutPut"+CRLF
cCorpo += CRLF
cCorpo += "   Declare CUR_CTB220CT7 insensitive cursor  for"+CRLF 
cCorpo += "   Select CT7_FILIAL, CT7_MOEDA, CT7_DATA, CT7_CONTA, CT7_ATUDEB, CT7_ATUCRD"+CRLF 
cCorpo += "       From "+cTabela+" A"+CRLF 
cCorpo += "      Where D_E_L_E_T_ = ' '"+CRLF 
If Substr(cFiliais,3,1) = " " 
	cCorpo += "        and CT7_FILIAL = '  '"+CRLF 
Else
	cCorpo += "        and CT7_FILIAL IN "+cFiliais+CRLF
EndIf
// PASSO8
cCorpo += "        and CT7_DATA  <= @IN_DATA"+CRLF 
cCorpo += "        and CT7_TPSALD = @IN_TPSALDO"+CRLF 
cCorpo += "        and CT7_LP    != 'S'"+CRLF 
cCorpo += "        and ( (CT7_MOEDA  = @IN_MOEDA and @IN_LMOEDAESP = '1' ) or @IN_LMOEDAESP = '0' )"+CRLF 
cCorpo += "        and CT7_DATA   =( Select Max(CT7_DATA) From "+cTabela+CRLF
cCorpo += "                           Where D_E_L_E_T_ = ' '"+CRLF 
cCorpo += "                             and CT7_FILIAL = A.CT7_FILIAL"+CRLF 
cCorpo += "                             and CT7_DATA  <= @IN_DATA"+CRLF 
cCorpo += "                             and CT7_TPSALD = @IN_TPSALDO"+CRLF 
cCorpo += "                             and CT7_CONTA  = A.CT7_CONTA"+CRLF 
cCorpo += "                             and CT7_LP    != 'S'"+CRLF 
cCorpo += "                             and CT7_MOEDA  = A.CT7_MOEDA )"+CRLF
cCorpo += "   Order By 1, 4, 3, 2"+CRLF
cCorpo += "   For read only"+CRLF
cCorpo += "   Open CUR_CTB220CT7"+CRLF
cCorpo += "   Fetch CUR_CTB220CT7 into @cFilial_CT7, @cMoeda, @cData, @cConta, @nAtuDeb, @nAtuCrd"+CRLF
cCorpo += CRLF
cCorpo += "   While ( @@fetch_status = 0 ) begin "+CRLF
cCorpo += "      select @cAux      = 'CTI'"+CRLF
cCorpo += "      exec "+cXFILIAL+" @cAux, @cFilial_CT7, @cFilial_CTI OutPut"+CRLF
cCorpo += "      select @cAux      = 'CT4'"+CRLF
cCorpo += "      exec "+cXFILIAL+" @cAux, @cFilial_CT7, @cFilial_CT4 OutPut"+CRLF
cCorpo += "      select @cAux      = 'CT3'"+CRLF
cCorpo += "      exec "+cXFILIAL+" @cAux, @cFilial_CT7, @cFilial_CT3 OutPut"+CRLF
cCorpo += "      select @nAtuDebCTI = 0"+CRLF 
cCorpo += "      select @nAtuCrdCTI = 0"+CRLF 
      /* ----------------------------------------------------------------------------
         1 - CALCULO DO VLR LANCADO NO CTI sem CUSTO E SEM ITEM
         ---------------------------------------------------------------------------- */
// PASSO9
cCorpo += "      Select @nAtuDebCTI = IsNull( Sum(CTI_ATUDEB), 0 ), @nAtuCrdCTI = IsNull( Sum(CTI_ATUCRD), 0 )"+CRLF
cCorpo += "        From "+cTabCTI+" B"+CRLF 
cCorpo += "       Where D_E_L_E_T_ = ' '"+CRLF 
cCorpo += "          and CTI_FILIAL = @cFilial_CTI"+CRLF 
cCorpo += "          and CTI_CONTA  = @cConta"+CRLF 
cCorpo += "          and CTI_MOEDA  = @cMoeda"+CRLF 
cCorpo += "          and CTI_TPSALD = @IN_TPSALDO"+CRLF 
cCorpo += "          and CTI_DATA  <= @IN_DATA"+CRLF 
cCorpo += "          and CTI_LP    != 'S'"+CRLF
cCorpo += "          and CTI_DATA  =( Select Max(CTI_DATA) From "+cTabCTI+CRLF 
cCorpo += "         			       Where D_E_L_E_T_ = ' '"+CRLF 
cCorpo += "      					     and CTI_FILIAL = @cFilial_CTI"+CRLF 
cCorpo += "         				     and CTI_DATA  <= @IN_DATA"+CRLF 
cCorpo += "         					 and CTI_TPSALD = @IN_TPSALDO"+CRLF 
cCorpo += "          					 and CTI_CONTA  = @cConta"+CRLF 
cCorpo += "                              and CTI_CUSTO  = B.CTI_CUSTO"+CRLF 
cCorpo += "                              and CTI_ITEM   = B.CTI_ITEM"+CRLF 
cCorpo += "                              and CTI_CLVL   = B.CTI_CLVL"+CRLF 
cCorpo += "                              and CTI_MOEDA  = @cMoeda"+CRLF 
cCorpo += "                              and CTI_LP     != 'S')"+CRLF
      /* ----------------------------------------------------------------------------
        2 -  CALCULO DO VLR LANCADO NO CT4
         ---------------------------------------------------------------------------- */
cCorpo += "      Select @nAtuDebCT4 = 0"+CRLF 
cCorpo += "      Select @nAtuCrdCT4 = 0"+CRLF 
cCorpo += "      Select @nTotDebCT4 = 0"+CRLF 
cCorpo += "      Select @nTotCrdCT4 = 0"+CRLF 
// PASSO10
cCorpo += "      Declare CUR_CTB220CT4 insensitive cursor  for"+CRLF 
cCorpo += "      Select CT4_CONTA, CT4_CUSTO, CT4_ITEM, CT4_ATUDEB, CT4_ATUCRD"+CRLF 
cCorpo += "        From "+cTabCT4+" C"+CRLF 
cCorpo += "       Where D_E_L_E_T_ = ' '"+CRLF 
cCorpo += "         and CT4_FILIAL = @cFilial_CT4"+CRLF 
cCorpo += "         and CT4_CONTA  = @cConta"+CRLF 
cCorpo += "         and CT4_MOEDA  = @cMoeda"+CRLF 
cCorpo += "         and CT4_TPSALD = @IN_TPSALDO"+CRLF 
cCorpo += "         and CT4_DATA  <= @IN_DATA"+CRLF
cCorpo += "         and CT4_LP    != 'S'"+CRLF
cCorpo += "         and CT4_DATA   =( Select Max(CT4_DATA) From "+cTabCT4+CRLF
cCorpo += "                            Where D_E_L_E_T_ = ' '"+CRLF
cCorpo += "                              and CT4_FILIAL = @cFilial_CT4"+CRLF
cCorpo += "                              and CT4_DATA  <= @IN_DATA"+CRLF
cCorpo += "                              and CT4_TPSALD = @IN_TPSALDO"+CRLF
cCorpo += "                              and CT4_CONTA  = @cConta"+CRLF
cCorpo += "                              and CT4_CUSTO  = C.CT4_CUSTO"+CRLF
cCorpo += "                              and CT4_ITEM   = C.CT4_ITEM"+CRLF
cCorpo += "                              and CT4_LP    != 'S'"+CRLF
cCorpo += "                              and CT4_MOEDA  = @cMoeda )"+CRLF
cCorpo += "      Order By 1, 2, 3"+CRLF 
cCorpo += "      For read only"+CRLF 
cCorpo += "      Open CUR_CTB220CT4"+CRLF 
cCorpo += "      Fetch CUR_CTB220CT4 into @cContaCT4, @cCustoCT4, @cItemCT4, @nAtuDebCT4, @nAtuCrdCT4"+CRLF 
cCorpo += CRLF
cCorpo += "      While ( @@fetch_status = 0 ) begin"+CRLF 
cCorpo += "         Select @nValorDeb = 0"+CRLF 
cCorpo += "         Select @nValorCrd = 0"+CRLF 
         /* ----------------------------------------------------------------------------
             2.1 - Calculo do vlr lancado no CTi a abater do CT4
            ---------------------------------------------------------------------------- */
// PASSO11
cCorpo += "         Select @nValorDeb = IsNull( Sum(CTI_ATUDEB), 0 ), @nValorCrd = IsNull( Sum(CTI_ATUCRD), 0 )"+CRLF 
cCorpo += "           From "+cTabCTI+" D"+CRLF 
cCorpo += "          Where CTI_FILIAL = @cFilial_CTI"+CRLF
cCorpo += "            and CTI_CONTA  = @cContaCT4"+CRLF 
cCorpo += "            and CTI_CUSTO  = @cCustoCT4"+CRLF 
cCorpo += "            and CTI_ITEM   = @cItemCT4"+CRLF 
cCorpo += "            and CTI_MOEDA  = @cMoeda"+CRLF 
cCorpo += "            and CTI_TPSALD = @IN_TPSALDO"+CRLF 
cCorpo += "            and CTI_DATA  <= @IN_DATA"+CRLF
cCorpo += "            and CTI_LP    <> 'S'"+CRLF
cCorpo += "            and D_E_L_E_T_ = ' '"+CRLF 
cCorpo += "            and CTI_DATA   =( Select Max(CTI_DATA) From "+cTabCTI+CRLF
cCorpo += "                                Where D_E_L_E_T_ = ' '"+CRLF 
cCorpo += "                                  and CTI_FILIAL = @cFilial_CTI"+CRLF 
cCorpo += "                                  and CTI_DATA  <= @IN_DATA"+CRLF 
cCorpo += "                                  and CTI_TPSALD = @IN_TPSALDO"+CRLF 
cCorpo += "                                  and CTI_CONTA  = @cContaCT4"+CRLF 
cCorpo += "                                  and CTI_CUSTO  = @cCustoCT4"+CRLF 
cCorpo += "                                  and CTI_ITEM   = @cItemCT4"+CRLF 
cCorpo += "                                  and CTI_CLVL   = D.CTI_CLVL"+CRLF
cCorpo += "                                  and CTI_LP     <> 'S'"+CRLF
cCorpo += "                                  and CTI_MOEDA  = @cMoeda )"+CRLF
cCorpo += "         "+CRLF
cCorpo += "         Select @nTotDebCT4 = @nTotDebCT4 + (@nAtuDebCT4 - @nValorDeb )"+CRLF
cCorpo += "         Select @nTotCrdCT4 = @nTotCrdCT4 + (@nAtuCrdCT4 - @nValorCrd )"+CRLF
cCorpo += "         Fetch CUR_CTB220CT4 into @cContaCT4, @cCustoCT4, @cItemCT4, @nAtuDebCT4, @nAtuCrdCT4"+CRLF 
cCorpo += "      End"+CRLF 
cCorpo += CRLF
cCorpo += "      Close CUR_CTB220CT4"+CRLF 
cCorpo += "      Deallocate CUR_CTB220CT4"+CRLF 
      /* ----------------------------------------------------------------------------
        3 -  CALCULO DO VLR LANCADO NO CT3
         ---------------------------------------------------------------------------- */
cCorpo += "      Select @nAtuDebCT3 = 0"+CRLF 
cCorpo += "      Select @nAtuCrdCT3 = 0"+CRLF 
cCorpo += "      Select @nTotDebCT3 = 0"+CRLF 
cCorpo += "      Select @nTotCrdCT3 = 0"+CRLF 

// PASSO12
cCorpo += "      Declare CUR_CTB220CT3 insensitive cursor  for"+CRLF 
cCorpo += "      Select CT3_CONTA, CT3_CUSTO, CT3_ATUDEB, CT3_ATUCRD"+CRLF 
cCorpo += "        From "+cTabCT3+" E"+CRLF
cCorpo += "       Where D_E_L_E_T_ = ' '"+CRLF 
cCorpo += "         and CT3_FILIAL = @cFilial_CT3"+CRLF 
cCorpo += "         and CT3_CONTA  = @cConta"+CRLF 
cCorpo += "         and CT3_MOEDA  = @cMoeda"+CRLF 
cCorpo += "         and CT3_TPSALD = @IN_TPSALDO"+CRLF 
cCorpo += "         and CT3_DATA  <= @IN_DATA"+CRLF 
cCorpo += "         and CT3_LP    <> 'S'"+CRLF
cCorpo += "         and CT3_DATA   =( Select Max(CT3_DATA) From "+cTabCT3+CRLF 
cCorpo += "                            Where D_E_L_E_T_ = ' '"+CRLF 
cCorpo += "                              and CT3_FILIAL = @cFilial_CT3"+CRLF 
cCorpo += "                              and CT3_DATA  <= @IN_DATA"+CRLF 
cCorpo += "                              and CT3_TPSALD = @IN_TPSALDO"+CRLF 
cCorpo += "                              and CT3_CONTA  = @cConta"+CRLF
cCorpo += "                              and CT3_CUSTO  = E.CT3_CUSTO"+CRLF 
cCorpo += "                              and CT3_LP    <> 'S'"+CRLF
cCorpo += "                              and CT3_MOEDA  = @cMoeda )"+CRLF 
cCorpo += "      Order By 1, 2"+CRLF 
cCorpo += "      For read only"+CRLF 
cCorpo += "      Open CUR_CTB220CT3"+CRLF 
cCorpo += "      Fetch CUR_CTB220CT3 into @cContaCT3, @cCustoCT3, @nAtuDebCT3, @nAtuCrdCT3"+CRLF 
cCorpo += CRLF
cCorpo += "      While ( @@fetch_status = 0 ) begin"+CRLF 
         /* ----------------------------------------------------------------------------
             3.1 - Calculo do vlr lancado no CTI a abater do CT3
            ---------------------------------------------------------------------------- */
cCorpo += "         select @nAtuCrdCTIA   = 0"+CRLF 
cCorpo += "         select @nAtuDebCTIA   = 0"+CRLF 
cCorpo += "         "+CRLF
// PASSO13
cCorpo += "         Select @nAtuDebCTIA = IsNull( Sum(CTI_ATUDEB), 0 ), @nAtuCrdCTIA = IsNull( Sum(CTI_ATUCRD), 0 )"+CRLF 
cCorpo += "           From "+cTabCTI+" H"+CRLF
cCorpo += "          Where CTI_FILIAL = @cFilial_CTI"+CRLF 
cCorpo += "            and CTI_CONTA  = @cContaCT3"+CRLF 
cCorpo += "            and CTI_CUSTO  = @cCustoCT3"+CRLF 
cCorpo += "            and CTI_MOEDA  = @cMoeda"+CRLF 
cCorpo += "            and CTI_TPSALD = @IN_TPSALDO"+CRLF 
cCorpo += "            and CTI_DATA  <= @IN_DATA"+CRLF 
cCorpo += "            and CTI_LP    != 'S'"+CRLF 
cCorpo += "            and D_E_L_E_T_ = ' '"+CRLF 
cCorpo += "            and CTI_DATA   =( Select Max(CTI_DATA) From "+cTabCTI+CRLF
cCorpo += "                                Where D_E_L_E_T_ = ' '"+CRLF
cCorpo += "                                  and CTI_FILIAL = @cFilial_CTI"+CRLF
cCorpo += "                                  and CTI_DATA  <= @IN_DATA"+CRLF
cCorpo += "                                  and CTI_TPSALD = @IN_TPSALDO"+CRLF
cCorpo += "                                  and CTI_CONTA  = @cContaCT3"+CRLF
cCorpo += "                                  and CTI_CUSTO  = @cCustoCT3"+CRLF
cCorpo += "                                  and CTI_ITEM   = H.CTI_ITEM"+CRLF
cCorpo += "                                  and CTI_CLVL   = H.CTI_CLVL"+CRLF
cCorpo += "                                  and CTI_MOEDA  = @cMoeda"+CRLF
cCorpo += "                                  and CTI_LP    != 'S')"+CRLF
cCorpo += CRLF
         /* ----------------------------------------------------------------------------
             3.2 - Calculo do vlr lancado no CT4 a abater do CT3
            ---------------------------------------------------------------------------- */
cCorpo += "         Select @nAtuDebCT4A = 0"+CRLF
cCorpo += "         Select @nAtuCrdCT4A = 0"+CRLF
cCorpo += "         Select @nTotDebCT4A = 0"+CRLF
cCorpo += "         Select @nTotCrdCT4A = 0"+CRLF
// PASSO14
cCorpo += "         Declare CUR_CTB220CT4A insensitive cursor  for"+CRLF 
cCorpo += "         Select CT4_CONTA, CT4_CUSTO, CT4_ITEM, CT4_ATUDEB, CT4_ATUCRD"+CRLF 
cCorpo += "           From "+cTabCT4+" F"+CRLF
cCorpo += "          Where CT4_FILIAL = @cFilial_CT4"+CRLF 
cCorpo += "            and CT4_CONTA  = @cContaCT3"+CRLF 
cCorpo += "            and CT4_CUSTO  = @cCustoCT3"+CRLF 
cCorpo += "            and CT4_MOEDA  = @cMoeda"+CRLF 
cCorpo += "            and CT4_TPSALD = @IN_TPSALDO"+CRLF 
cCorpo += "            and CT4_DATA  <= @IN_DATA"+CRLF 
cCorpo += "            and CT4_LP    != 'S'"+CRLF
cCorpo += "            and D_E_L_E_T_ = ' '"+CRLF 
cCorpo += "            and CT4_DATA   =( Select Max(CT4_DATA) From "+cTabCT4+CRLF 
cCorpo += "                                Where D_E_L_E_T_ = ' '"+CRLF
cCorpo += "                                  and CT4_FILIAL = @cFilial_CT4"+CRLF
cCorpo += "                                  and CT4_DATA  <= @IN_DATA"+CRLF
cCorpo += "                                  and CT4_TPSALD = @IN_TPSALDO"+CRLF
cCorpo += "                                  and CT4_CONTA  = @cContaCT3"+CRLF
cCorpo += "                                  and CT4_CUSTO  = @cCustoCT3"+CRLF
cCorpo += "                                  and CT4_ITEM   = F.CT4_ITEM"+CRLF
cCorpo += "                                  and CT4_MOEDA  = @cMoeda"+CRLF
cCorpo += "                                  and CT4_LP    != 'S')"+CRLF
cCorpo += "         order by 1, 2, 3"+CRLF
cCorpo += "         For read only"+CRLF
cCorpo += "         Open CUR_CTB220CT4A"+CRLF
cCorpo += "         Fetch CUR_CTB220CT4A into @cContaCT4A, @cCustoCT4A, @cItemCT4A, @nAtuDebCT4A, @nAtuCrdCT4A"+CRLF
cCorpo += CRLF
cCorpo += "         While ( @@fetch_status = 0 ) begin"+CRLF
cCorpo += "            Select @nValorDeb = 0"+CRLF
cCorpo += "            Select @nValorCrd = 0"+CRLF
            /* ----------------------------------------------------------------------------
                3.2.1 - Calculo do vlr lancado no CTI a abater do CT4
               ---------------------------------------------------------------------------- */
// PASSO15
cCorpo += "            Select @nValorDeb = IsNull( Sum(CTI_ATUDEB), 0 ), @nValorCrd = IsNull( Sum(CTI_ATUCRD), 0 )"+CRLF
cCorpo += "              From "+cTabCTI+" G"+CRLF
cCorpo += "             Where CTI_FILIAL = @cFilial_CTI"+CRLF
cCorpo += "               and CTI_CONTA  = @cContaCT4A"+CRLF
cCorpo += "               and CTI_CUSTO  = @cCustoCT4A"+CRLF
cCorpo += "               and CTI_ITEM   = @cItemCT4A"+CRLF
cCorpo += "               and CTI_MOEDA  = @cMoeda"+CRLF
cCorpo += "               and CTI_TPSALD = @IN_TPSALDO"+CRLF
cCorpo += "               and CTI_DATA  <= @IN_DATA"+CRLF
cCorpo += "               and CTI_LP    != 'S'"+CRLF
cCorpo += "               and D_E_L_E_T_ = ' '"+CRLF
cCorpo += "               and CTI_DATA   =( Select Max(CTI_DATA) From "+cTabCTI+CRLF
cCorpo += "                                  Where D_E_L_E_T_ = ' '"+CRLF
cCorpo += "                                    and CTI_FILIAL = @cFilial_CTI"+CRLF
cCorpo += "                                    and CTI_DATA  <= @IN_DATA"+CRLF
cCorpo += "                                    and CTI_TPSALD = @IN_TPSALDO"+CRLF
cCorpo += "                                    and CTI_CONTA  = @cContaCT4A"+CRLF
cCorpo += "                                    and CTI_CUSTO  = @cCustoCT4A"+CRLF
cCorpo += "                                    and CTI_ITEM   = @cItemCT4A"+CRLF
cCorpo += "                                    and CTI_CLVL   = G.CTI_CLVL"+CRLF
cCorpo += "                                    and CTI_MOEDA  = @cMoeda"+CRLF
cCorpo += "                                    and CTI_LP    != 'S')"+CRLF
cCorpo += "            "+CRLF
cCorpo += "            Select @nTotDebCT4A = @nTotDebCT4A + (@nAtuDebCT4A - @nValorDeb )"+CRLF
cCorpo += "            Select @nTotCrdCT4A = @nTotCrdCT4A + (@nAtuCrdCT4A - @nValorCrd )"+CRLF
cCorpo += "            Fetch CUR_CTB220CT4A into @cContaCT4A, @cCustoCT4A, @cItemCT4A, @nAtuDebCT4A, @nAtuCrdCT4A"+CRLF
cCorpo += "         End   -- FIM CT4"+CRLF
cCorpo += "         Close CUR_CTB220CT4A"+CRLF
cCorpo += "         Deallocate CUR_CTB220CT4A"+CRLF
cCorpo += "         "+CRLF
cCorpo += "         Select @nTotDebCT3 = @nTotDebCT3 + ( @nAtuDebCT3 - @nTotDebCT4A - @nAtuDebCTIA )"+CRLF
cCorpo += "         Select @nTotCrdCT3 = @nTotCrdCT3 + ( @nAtuCrdCT3 - @nTotCrdCT4A - @nAtuCrdCTIA )"+CRLF
cCorpo += "         Fetch CUR_CTB220CT3 into @cContaCT3, @cCustoCT3, @nAtuDebCT3, @nAtuCrdCT3"+CRLF
cCorpo += "      End  -- FIM CT3"+CRLF
cCorpo += "      Close CUR_CTB220CT3"+CRLF
cCorpo += "      Deallocate CUR_CTB220CT3"+CRLF
//      --                  total do CT7         - (   CTI         + CT4           + CT3 )
cCorpo += "      select @nTotDeb = ( @nAtuDeb - @nAtuDebCTI - @nTotDebCT3 - @nTotDebCT4 )"+CRLF 
cCorpo += "      select @nTotCrd = ( @nAtuCrd - @nAtuCrdCTI - @nTotCrdCT3 - @nTotCrdCT4 )"+CRLF 
cCorpo += "      select @nValor = @nTotCrd - @nTotDeb"+CRLF 
cCorpo += "      select @iLinha1 = 1"+CRLF 
cCorpo += "      select @lCriaLinha = '1'"+CRLF 
cCorpo += "      While @iLinha1 < 3 begin"+CRLF 
cCorpo += "         If ( Round(@nTotCrd, 2)  = Round(@nTotDeb, 2) ) and ( Round(@nTotCrd, 2) != 0 or Round(@nTotDeb, 2) != 0 ) begin"+CRLF 
cCorpo += "            If @iLinha1 = 1 begin"+CRLF 
cCorpo += "               Select @nValor = @nTotCrd"+CRLF 
cCorpo += "               select @iLinha1 = 2"+CRLF 
cCorpo += "            end else begin"+CRLF 
cCorpo += "               If @iLinha1 = 2 begin"+CRLF 
cCorpo += "                  Select @nValor = ( 0 - @nTotDeb )"+CRLF 
cCorpo += "                  select @iLinha1 = 3"+CRLF 
cCorpo += "               End"+CRLF 
cCorpo += "            End"+CRLF 
cCorpo += "            select @lPrim = '1'"+CRLF
cCorpo += "            select @lCriaLinha = '1'"+CRLF 
cCorpo += "         end else begin"+CRLF 
cCorpo += "            If Round(@nValor, 2) != 0 begin"+CRLF 
cCorpo += "               select @lCriaLinha = '1'"+CRLF 
cCorpo += "            end else begin"+CRLF 
cCorpo += "               select @lCriaLinha = '0'"+CRLF 
cCorpo += "            end"+CRLF 
cCorpo += "            select @iLinha1 = 3"+CRLF 
cCorpo += "         end"+CRLF 
cCorpo += "         If @lCriaLinha = '1' begin"+CRLF 
cCorpo += "            select @iContador = 1"+CRLF 
         /* ----------------------------------------------------------------------------
            Somo 1 no documento se mudar a filial
            ---------------------------------------------------------------------------- */
cCorpo += "            If ( @cFilial_CT7 != @cFilAnt and (@cFilAnt is not null)) begin"+CRLF 
cCorpo += "               If @cDoc = '999999' begin"+CRLF 
cCorpo += "                  select @cAux1     = '0'"+CRLF 
cCorpo += "                  select @cLoteAux  = @cLote"+CRLF 
cCorpo += "                  Exec "+cMSSOMA1+" @cLoteAux, @cAux1, @cLote OutPut"+CRLF 
cCorpo += "                  select @cDoc = '000000'"+CRLF 
cCorpo += "               End"+CRLF 
cCorpo += "               select @iLinha = 1"+CRLF 
cCorpo += "               select @iAux   = Len( @cLinha )"+CRLF 
cCorpo += "               exec "+cMSSTRZERO+" @iLinha, @iAux, @cLinha output"+CRLF 
cCorpo += "               select @cAux1     = '0'"+CRLF 
cCorpo += "               select @cDocAux   = @cDoc"+CRLF 
cCorpo += "               Exec "+cMSSOMA1+" @cDocAux, @cAux1, @cDoc OutPut"+CRLF 
cCorpo += "            End else begin"+CRLF 
cCorpo += "      	        If @IN_LMOEDAESP = '1' begin"+CRLF
cCorpo += "                  If @iLinha = @iMaxLinha begin"+CRLF
cCorpo += "                     If @cDoc = '999999' begin"+CRLF
cCorpo += "                        select @cAux1     = '0'"+CRLF
cCorpo += "                        select @cLoteAux  = @cLote"+CRLF
cCorpo += "                        Exec "+cMSSOMA1+" @cLoteAux, @cAux1, @cLote OutPut"+CRLF
cCorpo += "                        select @cDoc = '000000'"+CRLF 
cCorpo += "                     End"+CRLF
cCorpo += "                     select @iLinha = 1"+CRLF
cCorpo += "                     select @iAux   = Len( @cLinha )"+CRLF
cCorpo += "                     exec "+cMSSTRZERO+" @iLinha, @iAux, @cLinha output"+CRLF
cCorpo += "                     select @cDocAux   = @cDoc"+CRLF
cCorpo += "                     Exec "+cMSSOMA1+" @cDocAux, @cAux1, @cDoc OutPut"+CRLF
cCorpo += "                  end else begin"+CRLF
cCorpo += "                     select @cAux1     = '0'"+CRLF
cCorpo += "                     select @cLinhaAux = @cLinha"+CRLF
cCorpo += "                     Exec "+cMSSOMA1+" @cLinhaAux, @cAux1, @cLinha OutPut"+CRLF
cCorpo += "                     select @iLinha = @iLinha + 1"+CRLF
cCorpo += "                  End"+CRLF
cCorpo += "               End else begin"+CRLF
cCorpo += "                  If ( @cDataAnt != @cData or @cContaAnt != @cConta ) or @lPrim  = '1' begin"+CRLF
cCorpo += "                     select @lPrim = '0'"+CRLF
cCorpo += "                     If @iLinha = @iMaxLinha begin"+CRLF
cCorpo += "                        If @cDoc = '999999' begin"+CRLF
cCorpo += "                           select @cAux1     = '0'"+CRLF
cCorpo += "                           select @cLoteAux  = @cLote"+CRLF
cCorpo += "                           Exec "+cMSSOMA1+" @cLoteAux, @cAux1, @cLote OutPut"+CRLF
cCorpo += "                           select @cDoc = '000000'"+CRLF 
cCorpo += "                        End"+CRLF
cCorpo += "                        select @iLinha = 1"+CRLF
cCorpo += "                        select @iAux   = Len( @cLinha )"+CRLF
cCorpo += "                        exec "+cMSSTRZERO+" @iLinha, @iAux, @cLinha output"+CRLF
cCorpo += "                        select @cDocAux   = @cDoc"+CRLF
cCorpo += "                        Exec "+cMSSOMA1+" @cDocAux, @cAux1, @cDoc OutPut"+CRLF
cCorpo += "                     end else begin"+CRLF
cCorpo += "                        select @cAux1     = '0'"+CRLF
cCorpo += "                        select @cLinhaAux = @cLinha"+CRLF
cCorpo += "                        Exec "+cMSSOMA1+" @cLinhaAux, @cAux1, @cLinha OutPut"+CRLF
cCorpo += "                        select @iLinha = @iLinha + 1"+CRLF
cCorpo += "                     End"+CRLF
cCorpo += "                  End"+CRLF
cCorpo += "               End"+CRLF
cCorpo += "            End"+CRLF
cCorpo += "            Select @cSeqLan = @cLinha"+CRLF
cCorpo += "            If @nValor < 0 begin"+CRLF
cCorpo += "               Select @cDc = '1'"+CRLF
cCorpo += "               Select @cContaDeb = @cConta"+CRLF
cCorpo += "               Select @cContaCrd = ' '"+CRLF
cCorpo += "               Select @nValor    = @nValor * ( -1 )"+CRLF
cCorpo += "            end else begin"+CRLF
cCorpo += "               Select @cDc = '2'"+CRLF
cCorpo += "               Select @cContaDeb = ' '"+CRLF
cCorpo += "               Select @cContaCrd = @cConta"+CRLF
cCorpo += "            end"+CRLF
/* ----------------------------------------------------------------------------
    Atualizao CTF
   ---------------------------------------------------------------------------- */
cCorpo += "            Select @iRecnoCTF = R_E_C_N_O_"+CRLF
cCorpo += "              From "+cCTFDest+CRLF
cCorpo += "             Where CTF_FILIAL = @cFilial_CTF"+CRLF
cCorpo += "               and CTF_DATA   = @IN_DATA"+CRLF
cCorpo += "               and CTF_LOTE   = @cLote"+CRLF
cCorpo += "               and CTF_SBLOTE = @cSubLote"+CRLF
cCorpo += "               and CTF_DOC    = @cDoc"+CRLF
cCorpo += "               and D_E_L_E_T_ = ' '"+CRLF
cCorpo += CRLF
cCorpo += "            Begin tran"+CRLF
cCorpo += "            If @iRecnoCTF is Null begin "+CRLF
cCorpo += "               Select @iRecnoCTF = IsNull(Max( R_E_C_N_O_), 0) From "+cCTFDest+CRLF
cCorpo += "               Select @iRecnoCTF = @iRecnoCTF + 1"+CRLF
cCorpo += "               Insert into "+cCTFDest+" ( CTF_FILIAL,   CTF_DATA, CTF_LOTE, CTF_SBLOTE, CTF_DOC, CTF_LINHA, R_E_C_N_O_ )"+CRLF
cCorpo += "                           Values ( @cFilial_CTF, @IN_DATA, @cLote,   @cSubLote,  @cDoc,   @cLinha,   @iRecnoCTF )"+CRLF
cCorpo += "               "+CRLF
cCorpo += "            end else begin"+CRLF
cCorpo += "               Update "+cCTFDest+CRLF
cCorpo += "               Set CTF_LINHA = @cLinha"+CRLF
cCorpo += "               Where R_E_C_N_O_ = @iRecnoCTF"+CRLF
cCorpo += "            End"+CRLF      
cCorpo += "            Commit Tran"+CRLF
cCorpo += "            If @IN_LMOEDAESP   = '1' and @IN_MOEDA != '01' begin"+CRLF
cCorpo += "               Select @cMoeda1 = '01'"+CRLF
cCorpo += "               Select @nValor1 = 0"+CRLF
cCorpo += "               Select @cCrConv = '5'"+CRLF
cCorpo += "               Select @iRecno  = IsNull( Max( R_E_C_N_O_ ), 0 ) From "+cCT2Dest+CRLF
cCorpo += "               Select @iRecno  = @iRecno + 1"+CRLF
cCorpo += "               Begin Tran"+CRLF
cCorpo += "               Insert into "+cCT2Dest+" (CT2_FILIAL,   CT2_DATA,   CT2_LOTE,    CT2_SBLOTE, CT2_DOC,     CT2_LINHA,    CT2_MOEDLC, CT2_DC,"+CRLF
cCorpo += "                                   CT2_DEBITO,   CT2_CREDIT, CT2_VALOR,   CT2_HIST,   CT2_EMPORI,  CT2_FILORI,   CT2_TPSALD, CT2_MANUAL,"+CRLF
cCorpo += "                                   CT2_ROTINA,   CT2_AGLUT,  CT2_SEQHIS,  CT2_SEQLAN, CT2_CRCONV,  R_E_C_N_O_ )"+CRLF
cCorpo += "                           Values (@cFilial_CT2, @IN_DATA,   @cLote,      @cSubLote,  @cDoc,       @cLinha,      @cMoeda1,    @cDc,"+CRLF
cCorpo += "                                   @cContaDeb,   @cContaCrd, @nValor1,    @cHist,     @IN_EMPORI,  @cFilial_CT7, @IN_TPSALDO, @cManual,"+CRLF
cCorpo += "                                   @cRotina,     @cAglut,    @cSeqHis,    @cSeqLan,   @cCrConv,    @iRecno )"+CRLF
cCorpo += "               Commit Tran"+CRLF
cCorpo += "            End"+CRLF
cCorpo += "            Select @nValor = Round( @nValor, 2)"+CRLF
cCorpo += "            Select @iRecno = IsNull( Max( R_E_C_N_O_ ), 0 ) From "+cCT2Dest+CRLF
cCorpo += "            Select @iRecno = @iRecno + 1"+CRLF
cCorpo += "            Select @cCrConv   = '4'"+CRLF
cCorpo += "            Begin Tran"+CRLF
cCorpo += "            Insert into "+cCT2Dest+" (CT2_FILIAL,   CT2_DATA,   CT2_LOTE,    CT2_SBLOTE, CT2_DOC,     CT2_LINHA,    CT2_MOEDLC,  CT2_DC,"+CRLF
cCorpo += "                                CT2_DEBITO,   CT2_CREDIT, CT2_VALOR,   CT2_HIST,   CT2_EMPORI,  CT2_FILORI,   CT2_TPSALD,  CT2_MANUAL,"+CRLF
cCorpo += "                                CT2_ROTINA,   CT2_AGLUT,  CT2_SEQHIS,  CT2_SEQLAN, CT2_CRCONV,  R_E_C_N_O_ )"+CRLF
cCorpo += "                        Values (@cFilial_CT2, @IN_DATA,   @cLote,      @cSubLote,  @cDoc,       @cLinha,      @cMoeda ,    @cDc,"+CRLF
cCorpo += "                                @cContaDeb,   @cContaCrd, @nValor,     @cHist,     @IN_EMPORI,  @cFilial_CT7, @IN_TPSALDO, @cManual,"+CRLF
cCorpo += "                                @cRotina,     @cAglut,    @cSeqHis,    @cSeqLan,   @cCrConv,    @iRecno )"+CRLF
cCorpo += "            Commit Tran"+CRLF
cCorpo += "         End"+CRLF
cCorpo += "      End"+CRLF
cCorpo += "      select @cMoedaAnt = @cMoeda"+CRLF
cCorpo += "      select @cDataAnt  = @cData"+CRLF
cCorpo += "      select @cContaAnt = @cConta"+CRLF
cCorpo += "      select @cFilAnt   = @cFilial_CT7"+CRLF
/* ------------------------------------------------------------------------------------------------------
   Tratamento para o DB2
   ------------------------------------------------------------------------------------------------------ */
If Trim(TcGetDb()) = 'DB2'
	cCorpo += "      SELECT @fim_CUR = 0"+CRLF
EndIf
cCorpo += "      Fetch CUR_CTB220CT7 into @cFilial_CT7, @cMoeda, @cData, @cConta, @nAtuDeb, @nAtuCrd"+CRLF
//cCorpo += "               If ( @cDataAnt != @cData or @cContaAnt != @cConta ) or @lPrim  = '1' begin"+CRLF
      /*   saldo na moeda 1 zerado e na 2 nao zerado */
cCorpo += "      If ( @cFilial_CT7 != @cFilAnt or @cDataAnt != @cData or @cContaAnt != @cConta)  begin"+CRLF
cCorpo += "         select @lPrim  = '1'"+CRLF
cCorpo += "      End"+CRLF
cCorpo += CRLF
cCorpo += "   End"+CRLF
cCorpo += "   Close CUR_CTB220CT7"+CRLF
cCorpo += "   Deallocate CUR_CTB220CT7"+CRLF
cCorpo += CRLF
cCorpo += "   Select @OUT_LOTE = @cLote"+CRLF
cCorpo += "   Select @OUT_DOC = @cDoc"+CRLF
cCorpo += "   select @OUT_CONT = @iContador"+CRLF
cCorpo += "End "+CRLF

cQuery := cParam+cDeclare+cCorpo
cQuery := MsParse(cQuery,Alltrim(TcGetDB()))
cQuery := CtbAjustaP(.F., cQuery)

Return (cQuery)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ctb220DEL  ³ Autor  ³ Alice Y. Yamamoto       ³ Data 14.08.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Exclui dados das tagelas de cadastros CT1/CTT/CTD/CTH       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ctb220DEL(cEmpAnt, cFilAnt, cTabela )                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³cQuery - procedure de exclusao de cadastros                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ ExpC1 = cEmpAnt - empresa que tera os dados excluidos       ³±±
±±³           ³ ExpC2 = cFilAnt - filial que tera os dados excluidos        ³±±
±±³           ³ ExpC3 = cTabela - Tabela que tera os dados excluidos        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb220DEL(cEmpAnt, cFilAnt, cTabela)
Local aSaveArea	:= GetArea()
Local cParam   :=""
Local cDeclare :=""
Local cCorpo   :=""
Local cQuery   :=""
Local cCTB020    := IIF(FindFunction("GetSPName"), GetSPName("CTB020","03"), "CTB020")
Local cXFILIAL  :=  xProcedure( IIF(Alltrim(cCTB020) = "CTB020_03", "XFILIAL_03", "XFILIAL" ))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procedure =>cQuery = cParam+cDeclare+cCorpo                          ³
//³cParam    - Parametros de entrada                                    ³
//³cDeclare  - Variaveis                                                ³
//³cCorpo    - Corpo da Procedure                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cParam := " Create Procedure CTB220DEL_"+cEmpAnt+CRLF
cParam += "(" +CRLF
cParam += "  @IN_FILIAL       Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )," +CRLF  // filial destino sm0->m0_codfil
cParam += "  @IN_TAB          Char( 03 )," +CRLF
cParam += "  @IN_DELFISICO    Char( 01 )," +CRLF
cParam += "  @OUT_RESULTADO   Char( 01 ) OutPut " +CRLF
cParam += ")"+CRLF
cParam += "as "+CRLF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaracao de variaveis da Procedure - cDeclare                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cDeclare += "Declare @cFilial    Char( " + Str( IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) ) + " )" +CRLF
cDeclare += "Declare @cAux       Char( 03 )" +CRLF
cDeclare += "Declare @cExec      Char( 01 )" +CRLF
cDeclare += "Declare @iRecno     Integer" +CRLF
cDeclare += "Declare @iNroRegs   Integer" +CRLF  //   -- Controle de cOMMITS
cDeclare += "Declare @iTranCount Integer" +CRLF  // --Var.de ajuste para SQLServer e Sybase.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Corpo da Procedure                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCorpo := "begin"+CRLF
cCorpo += "      select @cAux = @IN_TAB"+CRLF
cCorpo += "      exec "+cXFILIAL+" @cAux, @IN_FILIAL, @cFilial OutPut"+CRLF
cCorpo += "      select @OUT_RESULTADO = '0'"+CRLF
   /*---------------------------------------------------------------
     Exclui dados do CT1
     --------------------------------------------------------------- */
cCorpo += "      select @cExec = '1'"+CRLF
cCorpo += "   "+CRLF
cCorpo += "   If @IN_TAB = 'CT1' begin"+CRLF
cCorpo += "   "+CRLF
cCorpo += "      While @cExec = '1' begin"+CRLF
cCorpo += "         select @iNroRegs = 0"+CRLF
cCorpo += "         Declare CUR_CT1 cursor for"+CRLF
cCorpo += "         Select R_E_C_N_O_"+CRLF
cCorpo += "           From CT1"+cEmpAnt+"0"+CRLF
cCorpo += "          Where CT1_FILIAL = @cFilial"+CRLF
cCorpo += "            AND D_E_L_E_T_ = ' '"+CRLF
cCorpo += "            AND CT1_CONTA NOT IN ( Select CT1_CTASUP"+CRLF
cCorpo += "                                     from CT1"+cEmpAnt+"0"+CRLF
cCorpo += "                                    Where CT1_FILIAL = @cFilial"+CRLF
cCorpo += "                                      AND D_E_L_E_T_ = ' '"+CRLF
cCorpo += "                                   Group by CT1_CTASUP )"+CRLF
cCorpo += "         for read Only"+CRLF
cCorpo += "         Open CUR_CT1"+CRLF
cCorpo += "         Fetch CUR_CT1 into @iRecno"+CRLF
cCorpo += "         "+CRLF
cCorpo += "         While @@Fetch_status = 0 begin"+CRLF
cCorpo += "            select @iNroRegs = @iNroRegs + 1"+CRLF
cCorpo += "            If @iNroRegs = 1 begin"+CRLF
cCorpo += "               Select @iNroRegs = @iNroRegs"+CRLF
cCorpo += "               Begin Tran"+CRLF
cCorpo += "            End"+CRLF
cCorpo += "            "+CRLF
cCorpo += "            If @IN_DELFISICO = '1' begin"+CRLF
cCorpo += "               Update CT1"+cEmpAnt+"0"+CRLF
cCorpo += "                  set D_E_L_E_T_ = '*'"+CRLF
cCorpo += "                where R_E_C_N_O_ = @iRecno"+CRLF
cCorpo += "               "+CRLF
cCorpo += "               delete CT1"+cEmpAnt+"0"+CRLF
cCorpo += "                where R_E_C_N_O_ = @iRecno"+CRLF
cCorpo += "               "+CRLF
cCorpo += "            end else begin"+CRLF
cCorpo += "               Update CT1"+cEmpAnt+"0"+CRLF
cCorpo += "                  set D_E_L_E_T_ = '*', R_E_C_D_E_L_ = R_E_C_N_O_"+CRLF
cCorpo += "                where R_E_C_N_O_ = @iRecno"+CRLF
cCorpo += "            end"+CRLF
cCorpo += "            If @iNroRegs >= 1024 begin"+CRLF
cCorpo += "               commit tran"+CRLF
cCorpo += "               Select @iNroRegs = 0"+CRLF
cCorpo += "            End"+CRLF
cCorpo += "            Fetch CUR_CT1 into @iRecno"+CRLF
cCorpo += "         End"+CRLF
cCorpo += "         Close CUR_CT1"+CRLF
cCorpo += "         deallocate CUR_CT1"+CRLF
cCorpo += "         If @iNroRegs > 0 begin"+CRLF
cCorpo += "            select @iTranCount = 0"+CRLF
cCorpo += "            commit tran"+CRLF
cCorpo += "         End"+CRLF
         /*---------------------------------------------------------------
           Verifico se ainda existem registros a excluir no CT1
           --------------------------------------------------------------- */
cCorpo += "         Select @iRecno = 0"+CRLF
cCorpo += "         Select @iRecno = IsNull( R_E_C_N_O_,0)"+CRLF
cCorpo += "           From CT1"+cEmpAnt+"0"+CRLF
cCorpo += "          Where CT1_FILIAL = @cFilial"+CRLF
cCorpo += "            AND D_E_L_E_T_ = ' '"+CRLF
cCorpo += "         "+CRLF
cCorpo += "         If @iRecno = 0 begin"+CRLF
cCorpo += "            select @cExec = '0'"+CRLF
cCorpo += "         End"+CRLF
cCorpo += "      End"+CRLF  //  -- While @cExec
cCorpo += "   End"+CRLF
cCorpo += "   "+CRLF
   /*---------------------------------------------------------------
     Exclui dados do CTT
     --------------------------------------------------------------- */
cCorpo += "   If @IN_TAB = 'CTT' begin"+CRLF
cCorpo += "      While @cExec = '1' begin "+CRLF
cCorpo += "         select @iNroRegs = 0"+CRLF
cCorpo += "         Declare CUR_CTT cursor for"+CRLF
cCorpo += "         Select R_E_C_N_O_"+CRLF
cCorpo += "           From CTT"+cEmpAnt+"0"+CRLF
cCorpo += "          Where CTT_FILIAL = @cFilial"+CRLF
cCorpo += "            AND D_E_L_E_T_ = ' '"+CRLF
cCorpo += "            AND CTT_CUSTO NOT IN ( Select CTT_CCSUP"+CRLF
cCorpo += "                                     from CTT"+cEmpAnt+"0"+CRLF
cCorpo += "                                    Where CTT_FILIAL = @cFilial"+CRLF
cCorpo += "                                      AND D_E_L_E_T_ = ' '"+CRLF
cCorpo += "                                   Group by CTT_CCSUP )"+CRLF
cCorpo += "         for read Only"+CRLF
cCorpo += "         Open CUR_CTT"+CRLF
cCorpo += "         Fetch CUR_CTT into @iRecno"+CRLF
cCorpo += "         "+CRLF
cCorpo += "         While @@Fetch_status = 0 begin"+CRLF
cCorpo += "            select @iNroRegs = @iNroRegs + 1"+CRLF
cCorpo += "            If @iNroRegs = 1 begin"+CRLF
cCorpo += "               Select @iNroRegs = @iNroRegs"+CRLF
cCorpo += "               Begin Tran"+CRLF
cCorpo += "            End"+CRLF
cCorpo += "	           "+CRLF
cCorpo += "            If @IN_DELFISICO = '1' begin"+CRLF
cCorpo += "               Update CTT"+cEmpAnt+"0"+CRLF
cCorpo += "                  set D_E_L_E_T_ = '*'"+CRLF
cCorpo += "                where R_E_C_N_O_ = @iRecno"+CRLF
cCorpo += "               "+CRLF
cCorpo += "                delete CTT"+cEmpAnt+"0"+CRLF
cCorpo += "               where R_E_C_N_O_ = @iRecno"+CRLF
cCorpo += "            end else begin"+CRLF
cCorpo += "               Update CTT"+cEmpAnt+"0"+CRLF
cCorpo += "                  set D_E_L_E_T_ = '*', R_E_C_D_E_L_ = R_E_C_N_O_"+CRLF
cCorpo += "                where R_E_C_N_O_ = @iRecno"+CRLF
cCorpo += "            end"+CRLF
cCorpo += "            "+CRLF
cCorpo += "            If @iNroRegs >= 1024 begin"+CRLF
cCorpo += "               commit tran"+CRLF
cCorpo += "               Select @iNroRegs = 0"+CRLF
cCorpo += "            End"+CRLF
cCorpo += "            Fetch CUR_CTT into @iRecno"+CRLF
cCorpo += "         End"+CRLF
cCorpo += "         Close CUR_CTT"+CRLF
cCorpo += "         deallocate CUR_CTT"+CRLF
cCorpo += "         If @iNroRegs > 0 begin"+CRLF
cCorpo += "            select @iTranCount = 0"+CRLF
cCorpo += "            commit tran"+CRLF
cCorpo += "         End"+CRLF
         /*---------------------------------------------------------------
           Verifico se ainda existem registros a excluir no CT1
           --------------------------------------------------------------- */
cCorpo += "         Select @iRecno = 0"+CRLF
cCorpo += "         Select @iRecno = IsNull( R_E_C_N_O_,0)"+CRLF
cCorpo += "           From CTT"+cEmpAnt+"0"+CRLF
cCorpo += "          Where CTT_FILIAL = @cFilial"+CRLF
cCorpo += "            AND D_E_L_E_T_ = ' '"+CRLF
cCorpo += "         "+CRLF
cCorpo += "         If @iRecno = 0 begin"+CRLF
cCorpo += "            select @cExec = '0'"+CRLF
cCorpo += "         End"+CRLF
cCorpo += "      End"+CRLF
cCorpo += "   End"+CRLF
   /*---------------------------------------------------------------
     Exclui dados do CTD
     --------------------------------------------------------------- */
cCorpo += "   select @cExec = '1'"+CRLF
cCorpo += "   If @IN_TAB = 'CTD' begin"+CRLF
cCorpo += "      While @cExec = '1' begin "+CRLF
cCorpo += "         select @iNroRegs = 0"+CRLF
cCorpo += "         Declare CUR_CTD cursor for"+CRLF
cCorpo += "         Select R_E_C_N_O_"+CRLF
cCorpo += "           From CTD"+cEmpAnt+"0"+CRLF
cCorpo += "          Where CTD_FILIAL = @cFilial"+CRLF
cCorpo += "            AND D_E_L_E_T_ = ' '"+CRLF
cCorpo += "            AND CTD_ITEM NOT IN ( Select CTD_ITSUP"+CRLF
cCorpo += "                                     from CTD"+cEmpAnt+"0"+CRLF
cCorpo += "                                    Where CTD_FILIAL = @cFilial"+CRLF
cCorpo += "                                      AND D_E_L_E_T_ = ' '"+CRLF
cCorpo += "                                   Group by CTD_ITSUP )"+CRLF
cCorpo += "         for read Only"+CRLF
cCorpo += "         Open CUR_CTD"+CRLF
cCorpo += "         Fetch CUR_CTD into @iRecno"+CRLF
cCorpo += "         "+CRLF
cCorpo += "         While @@Fetch_status = 0 begin"+CRLF
cCorpo += "            select @iNroRegs = @iNroRegs + 1"+CRLF
cCorpo += "            If @iNroRegs = 1 begin"+CRLF
cCorpo += "               Select @iNroRegs = @iNroRegs"+CRLF
cCorpo += "               Begin Tran"+CRLF
cCorpo += "            End"+CRLF
cCorpo += "            "+CRLF
cCorpo += "            If @IN_DELFISICO = '1' begin"+CRLF
cCorpo += "               Update CTD"+cEmpAnt+"0"+CRLF
cCorpo += "                  set D_E_L_E_T_ = '*'"+CRLF
cCorpo += "                where R_E_C_N_O_ = @iRecno"+CRLF
cCorpo += "               "+CRLF
cCorpo += "               delete CTD"+cEmpAnt+"0"+CRLF
cCorpo += "                where R_E_C_N_O_ = @iRecno"+CRLF
cCorpo += "            end else begin"+CRLF
cCorpo += "               Update CTD"+cEmpAnt+"0"+CRLF
cCorpo += "                  set D_E_L_E_T_ = '*', R_E_C_D_E_L_ = R_E_C_N_O_"+CRLF
cCorpo += "                where R_E_C_N_O_ = @iRecno"+CRLF
cCorpo += "            end"+CRLF
cCorpo += "            "+CRLF
cCorpo += "            If @iNroRegs >= 1024 begin"+CRLF
cCorpo += "               commit tran"+CRLF
cCorpo += "               Select @iNroRegs = 0"+CRLF
cCorpo += "            End"+CRLF
cCorpo += "            Fetch CUR_CTD into @iRecno"+CRLF
cCorpo += "         End"+CRLF
cCorpo += "         Close CUR_CTD"+CRLF
cCorpo += "         deallocate CUR_CTD"+CRLF
cCorpo += "         If @iNroRegs > 0 begin"+CRLF
cCorpo += "            select @iTranCount = 0"+CRLF
cCorpo += "            commit tran"+CRLF
cCorpo += "         End"+CRLF
         /*---------------------------------------------------------------
           Verifico se ainda existem registros a excluir no CT1
           --------------------------------------------------------------- */
cCorpo += "         Select @iRecno = 0"+CRLF
cCorpo += "         Select @iRecno = IsNull( R_E_C_N_O_,0)"+CRLF
cCorpo += "           From CTD"+cEmpAnt+"0"+CRLF
cCorpo += "          Where CTD_FILIAL = @cFilial"+CRLF
cCorpo += "            AND D_E_L_E_T_ = ' '"+CRLF
cCorpo += "         "+CRLF
cCorpo += "         If @iRecno = 0 begin"+CRLF
cCorpo += "            select @cExec = '0'"+CRLF
cCorpo += "         End"+CRLF
cCorpo += "      End"+CRLF   //  -- While @cExec
cCorpo += "   End"+CRLF
   /*---------------------------------------------------------------
     Exclui dados do CTH
     --------------------------------------------------------------- */
cCorpo += "   select @cExec = '1'"+CRLF
cCorpo += "   If @IN_TAB = 'CTH' begin"+CRLF
cCorpo += "      While @cExec = '1' begin"+CRLF
cCorpo += "         select @iNroRegs = 0"+CRLF
cCorpo += "         Declare CUR_CTH cursor for"+CRLF
cCorpo += "         Select R_E_C_N_O_"+CRLF
cCorpo += "           From CTH"+cEmpAnt+"0"+CRLF
cCorpo += "          Where CTH_FILIAL = @cFilial"+CRLF
cCorpo += "            AND D_E_L_E_T_ = ' '"+CRLF
cCorpo += "            AND CTH_CLVL NOT IN ( Select CTH_CLSUP"+CRLF
cCorpo += "                                     from CTH"+cEmpAnt+"0"+CRLF
cCorpo += "                                    Where CTH_FILIAL = @cFilial"+CRLF
cCorpo += "                                      AND D_E_L_E_T_ = ' '"+CRLF
cCorpo += "                                   Group by CTH_CLSUP )"+CRLF
cCorpo += "         for read Only"+CRLF
cCorpo += "         Open CUR_CTH"+CRLF
cCorpo += "         Fetch CUR_CTH into @iRecno"+CRLF
cCorpo += "         "+CRLF
cCorpo += "         While @@Fetch_status = 0 begin"+CRLF
cCorpo += "            select @iNroRegs = @iNroRegs + 1"+CRLF
cCorpo += "            If @iNroRegs = 1 begin"+CRLF
cCorpo += "               Select @iNroRegs = @iNroRegs"+CRLF
cCorpo += "               Begin Tran"+CRLF
cCorpo += "            End"+CRLF
cCorpo += "            "+CRLF
cCorpo += "            If @IN_DELFISICO = '1' begin"+CRLF
cCorpo += "               Update CTH"+cEmpAnt+"0"+CRLF
cCorpo += "                  set D_E_L_E_T_ = '*'"+CRLF
cCorpo += "                where R_E_C_N_O_ = @iRecno"+CRLF
cCorpo += "                "+CRLF
cCorpo += "               delete CTH"+cEmpAnt+"0"+CRLF
cCorpo += "                where R_E_C_N_O_ = @iRecno"+CRLF
cCorpo += "            end else begin"+CRLF
cCorpo += "               Update CTH"+cEmpAnt+"0"+CRLF
cCorpo += "                  set D_E_L_E_T_ = '*', R_E_C_D_E_L_ = R_E_C_N_O_"+CRLF
cCorpo += "                where R_E_C_N_O_ = @iRecno"+CRLF
cCorpo += "            end"+CRLF
cCorpo += "            "+CRLF
cCorpo += "            If @iNroRegs >= 1024 begin"+CRLF
cCorpo += "               commit tran"+CRLF
cCorpo += "               Select @iNroRegs = 0"+CRLF
cCorpo += "            End"+CRLF
cCorpo += "            Fetch CUR_CTH into @iRecno"+CRLF
cCorpo += "         End"+CRLF
cCorpo += "         Close CUR_CTH"+CRLF
cCorpo += "         deallocate CUR_CTH"+CRLF
cCorpo += "         If @iNroRegs > 0 begin"+CRLF
cCorpo += "            select @iTranCount = 0"+CRLF
cCorpo += "            commit tran"+CRLF
cCorpo += "         End"+CRLF
         /*---------------------------------------------------------------
           Verifico se ainda existem registros a excluir no CT1
           --------------------------------------------------------------- */
cCorpo += "         Select @iRecno = 0"+CRLF
cCorpo += "         Select @iRecno = IsNull( R_E_C_N_O_,0)"+CRLF
cCorpo += "           From CTH"+cEmpAnt+"0"+CRLF
cCorpo += "          Where CTH_FILIAL = @cFilial"+CRLF
cCorpo += "            AND D_E_L_E_T_ = ' '"+CRLF
cCorpo += "         "+CRLF
cCorpo += "         If @iRecno = 0 begin"+CRLF
cCorpo += "            select @cExec = '0'"+CRLF
cCorpo += "         End"+CRLF
cCorpo += "      End"+CRLF    //  -- While @cExec
cCorpo += "   End"+CRLF
cCorpo += "   select @OUT_RESULTADO = '1'"+CRLF
cCorpo += "End"+CRLF

cQuery := cParam+cDeclare+cCorpo
cQuery := MsParse(cQuery,Alltrim(TcGetDB()))
cQuery := CtbAjustaP(.F., cQuery)

RestArea(aSaveArea)
Return (cQuery)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ChkCtbFileºAutor  ³Marcos S. Lobo      º Data ³  02/15/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua verificação/criação de arquivos com base no SM0      º±±
±±º          ³posicionado                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP -> CTB Consolidaçao                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ChkCtbFile()
// ***ESTA FORA DE USO, NAO FOI IMPLEMENTADO NO BOPS, ESTAVA GERANDO ERRO EM FUNÇÃO DA RPCSETENV E DA REINICIALIZAÇÃO DE VARIAVEIS DE AMBIENTE***
Local nCtbF		:= 1
Local aCtbFiles	:= {"CT1","CT2","CT3","CT4","CT5","CT6","CT7","CT8","CT9","CTA","CTB","CTC","CTD","CTE","CTF","CTG","CTH",;
					"CTI","CTJ","CTK","CTL","CTM","CTN","CTO","CTP","CTQ","CTR","CTS","CTT","CTU","CTV","CTW","CTX","CTY",;
					"CTZ","CV1","CV2"}
Local lExecCheck:= .F.


If __nChkFile == 1 .and. !__lBlind
	If MsgYesNo(STR0043+CRLF+;//"A verificação de arquivos irá criar os arquivos nas empresas a consolidar caso não existam."
				STR0044+CRLF+;//"Esta verificação pode demorar vários minutos de acordo com a quantidade de empresas, porém,"
				STR0045+CRLF+CRLF+;//"é fortemente recomendada na primeira execução da consolidação."
				STR0046,STR0047)//"Executar verificação de arquivos antes da Consolidação ? "##"Verificação de arquivos..."
		__nChkFile := 2		/// Efetua verificação e não ira perguntar novamente (nesta execuçao)					
	Else
		__nChkFile := 3		///Não efetua verificação
	EndIf
EndIf

dbSelectArea("SM0")

If __nChkFile <= 2 
		
	nRegM0Atu := SM0->(Recno())
	RpcClearEnv()
	OpenSm0()	
	RpcSetType(3)
	SM0->(dbGoTo(nRegM0Atu))
	RpcSetEnv(SM0->M0_CODIGO, IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL ),,,,, aCtbFiles )

	/// Efetua abertura de todos os arquivos para garantir que estao criadas em todas as empresas.
	For nCtbF := 1 to Len(aCtbFiles)
		ChkFile(aCtbFiles[nCtbF],.F.)
		dbSelectArea(aCtbFiles[nCtbF])
	Next
	lExecCheck := .T.
Endif

Return(lExecCheck)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VerIDProc ³ Autor ³ Marcelo Pimentel      ³ Data ³24.07.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Identifica a sequencia de controle do fonte ADVPL com a     ³±±
±±³          ³stored procedure, qualquer alteracao que envolva diretamente³±±
±±³          ³a stored procedure a variavel sera incrementada.            ³±±
±±³          ³Procedure CTB020                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/         
Static Function VerIDProc()
Return '010'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ct220InvSl³ Autor  ³ Marcelo Akama           ³ Data 14.05.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Inverte a selecao validando                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ct220InvSl(aQuais)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ ExpA1 = aQuais                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ct220InvSl(aArray)
Local nI

For nI:=1 to len(aArray)
	aArray:=Ct220Troca(nI, aArray, .T., .F.)
Next
Return aArray

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ct220TpSaldo³ Autor  ³ 					    ³ Data 03.12.12³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Gerar os tipos de saldos contábeis numa string             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ct220TpSaldo()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ caracter com tos tipos de saldo                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SigaCTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ct220TpSaldo()
Local aArea    := GetArea()
Local aTpSaldo := {}
Local cChave   := ""

dbSelectArea("SX5")
dbSetOrder(1)
cChave := xFilial("SX5")+"SL"
If dbSeek(cChave)
	While !Eof() .and. cChave == SX5->X5_FILIAL + SX5->X5_TABELA
		If SX5->X5_CHAVE != "0" .and. SX5->X5_CHAVE != "9" // orcamento e pre-lancamento
			AADD( aTpSaldo, SX5->X5_CHAVE )
		EndIf
		dbSkip()
    EndDo
EndIf

RestArea(aArea)
Return(aTpSaldo)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³Ct220Close³ Autor  ³ 					    ³ Data 23.06.16³   ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Fecha as tabelas enviadas por parâmetro                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ Ct220Close()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ Ctba220                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ct220Close( aTabelasDic , aTablsTemp )
Local nFor := 0

For nFor := 1 To Len( aTabelasDic )
	If Select( aTabelasDic[ nFor ] ) > 0
		DbSelectArea( aTabelasDic[ nFor ] )
		dbCloseArea()
	EndIf
Next nFor

For nFor := 1 To Len( aTablsTemp )
	If Select( aTablsTemp[ nFor ] ) > 0
		DbSelectArea( aTablsTemp[ nFor ] )
		dbCloseArea()
	EndIf
Next nFor

//Manter uma área aberta
dbSelectArea( "SM0" )

Return Nil