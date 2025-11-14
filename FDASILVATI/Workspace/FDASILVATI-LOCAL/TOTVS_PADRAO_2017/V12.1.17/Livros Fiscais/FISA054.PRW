#INCLUDE "FISA054.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWCOMMAND.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} FISA054
Rotina de Pre-Processamento do SPED Contribuicoes

@author Luccas Curcio
@since 10/09/2012
@version 1.0

/*/
                                            
//-------------------------------------------------------------------
Function FISA054()
Local	lEnd		:=	.F.
Local   lNewDif		:= findfunction("ISA001NDIF()") .AND. ISA001NDIF()
Local 	cMsg		:= ''
Local   cMotMsg		:= '' 
Private	oProcess	:=	Nil
If lNewDif 
	cMotMsg	:= '1'
	cMsg	:= 'O processamento de Diferimento não será mais processado através desta rotina, e sim diretamente pela apuração FISA001.'  + chr(13)+chr(10)+chr(13)+chr(10) +;
	           'Esta rotina terá somente a funcionalidade de visualização dos diferimentos processados'		           
EndIF	       

If !FindFunction("FSA001QRYD") // Função na existe no RPO, aboart processamento
	cMotMsg	:= '2'
	cMsg	:= 'FISA001 desatualizado, favor verificar atualização da apuração da EFD Contribuições.'
EndIF

If cMotMsg <> '2'
	//Perguntas da rotina
	
	IF lNewDif
		msginfo(cMsg)
	Endif
	
	If Pergunte("FSA054",.T.)
	
		oProcess := FISProgress():New({|lEnd| PREPrSPED(lEnd,@oProcess)},STR0002)//"Pré-Processamento SPED Contribuições"
		oProcess:Activate()
	
	Endif
Else
	MSGSTOP(cMsg)
EndIF

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} PREPrSPED
Funcao de Pre-Processamento do SPED Contribuicoes
	
@param	lEnd -> Controle de Cancelamento do Processamento da Rotina
		oProcess -> Objeto do Novo NewProcessa
		
@return .T. - Final de Processamento
		

@author Luccas Curcio
@since 10/09/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function PREPrSPED(lEnd,oProcess)
Local	cFilDe		:=	""
Local	cFilAte		:=	""
Local	cNrLivro	:=	""
Local	cRegime		:=	""
Local	cAliasSE1	:=	"SE1"
Local	cAliasCF8	:=	"CF8"
Local	cCmpB1Dif	:=	GetNewPar("MV_B1M996","")
Local	cCmpA1Dif	:=	GetNewPar("MV_A1M996","")
Local	nMVM996TPR	:=	GetNewPar("MV_M996TPR",1)
Local   lProcDfCrd	:= .F.
Local   lDFCRDPC	:= GetNewPar("MV_DFCRDPC",.F.)
Local	cTimeDocs	:=	Time()
Local	cPrefixE1	:=	""
Local	dDataDe		:=	CToD ("//")
Local	dDataAte	:=	CToD ("//")
Local	aAreaSM0	:=	SM0->(GetArea ())
Local	aLisFil		:=	{}
Local	aDatas		:=	{}
Local	aColsCFAP	:=	{}
Local	aColsCFAC	:=	{}
Local	aColsCFBP	:=	{}
Local	aColsCFBC	:=	{}
Local	aParFiltr	:=	{}
Local	aTabela		:=	{}
Local	aChave		:=	{}
Local   aReg0111	:=  {}
Local   aRecPer		:=  {}
Local   aWizAux		:= {}
Local 	aCFOPs		:= XFUNCFRec() // Funcao que retorna array com CFOPS / [1]-Considera Receita / [2]-NAO considera como Receita
Local	nEmpProc	:=	0
Local	nMes		:=	0
Local	nAno		:=	0
Local	nFilial		:=	0
Local	nRecCount	:=	0
Local	nRecCntDif	:=	0
Local	nCountSE1	:=	0
Local	nCountCF8	:=	0
Local	nCountFil	:=	0
Local	nRegsProc	:=	0
Local	nDocsXTime	:=	0
Local	lMultFil	:=	.F.
Local	lCheckOk	:=	.F.
Local	lPergDif	:=	.F.
Local	lProcDif	:=	.F.
Local 	lIsBlind	:=	IsBlind()
Local   lScp		:= .F.
Local	bWhileSM0	:=	{||!SM0->(Eof ()) .And. ((!lMultFil .And. cEmpAnt==SM0->M0_CODIGO .And. FWGETCODFILIAL<=cFilAte) .Or. (lMultFil .And. Len(aLisFil)>0 .And. cEmpAnt==SM0->M0_CODIGO))}
Local 	cIndNatPJ	:= ""
local	ObjF0T
Local   lNewDif	:= findfunction("ISA001NDIF()") .AND. ISA001NDIF()

If AliasINdic('F0T')
	ObjF0T	:= TABELAF0T():New()
EndIF

nMes		:=	mv_par01
nAno		:=	mv_par02
cNrLivro	:=	mv_par03
cRegime		:=	cValToChar(mv_par04)
lMultFil	:=	mv_par05 == 1
lPergDif	:=	mv_par06 == 1
dDataDe		:=	Ctod('01/'+StrZero(mv_par01,2)+'/'+Substr(StrZero(mv_par02,4),3,2))
dDataAte	:=	UltimoDia(dDataDe)
cPerApur	:=	Substr(DTOS(dDataDe),5,2)+Substr(DTOS(dDataDe),1,4)
cIndNatPJ	:= mv_par07

IF cRegime <> "2" .AND. lDFCRDPC .AND. !lNewDif
	lProcDfCrd	:= .T.
	AADD(aWizAux,{"","",mv_par03,"","",cValtoChar(mv_par05)})
EndIF

//VERIFICA SELECAO DE FILIAIS
If lMultFil
	
	aLisFil  :=	MatFilCalc(.T.)
	
	If !Empty(aLisFil)
		cFilDe	:=	PadR("",FWGETTAMFILIAL)
		cFilAte	:=	Repl("Z",FWGETTAMFILIAL)
	Else
		MsgAlert(OemToAnsi(STR0003))//"Nenhuma filial foi selecionada para o processamento. Sera considerada a filial corrente"	
		
		//Para considerar a filial corrente, preciso alem de atribuir o cFilAnt, preciso forcar a
		//opcao .F. na variavel que indica opcao de Multi Filiais
		lMultFil	:=	.F.
		cFilDe		:=	cFilAnt
		cFilAte	:=	cFilAnt
	EndIf
Else
	cFilDe	:=	cFilAnt
	cFilAte	:=	cFilAnt
EndIf
IF lProcDfCrd
	aRecPer := RecBrut(dDataDe,dDataAte,cEmpAnt,cFilAte,aWizAux,aLisFil,cFilDe,aCFOPs,nMVM996TPR,cRegime,0,.F.,{})
	Reg0111(@aReg0111,aRecPer,cRegime,.F.)
EndIF

// >>> VERIFICA SE POSSUI MOVIMENTACAO NO PERIODO
DbSelectArea("SM0")
SM0->(DbGoTop ())
SM0->(DbSeek (cEmpAnt+cFilDe,.T.))

//Bloco de execucao, processamento de Filiais
Do While Eval(bWhileSM0)
	
	cFilAnt := FWGETCODFILIAL
	lScp    := GetNewPar("MV_FILSCP",.F.)		
	If Len(aLisFil)>0 .And. cFilAnt <= cFilAte
       nFilial := Ascan(aLisFil,{|x|x[2]==cFilAnt})
	   If nFilial==0 .Or. !(aLisFil[nFilial,1])  //Filial não marcada, vai para proxima
			SM0->( dbSkip() ) 
			Loop
		EndIf
	Else
		If lMultFil  //Somente faz skip se a opcao de selecionar filiais estiver como Sim.
			 SM0->(dbSkip())
			 Loop
		EndIf		
	EndIf	

	IF lProcDfCrd
		DeleteCG7 (cPerApur)
	EndIF

	If lProcDfCrd
		CredDifer(cNrLivro,dDataDe,dDataAte,aReg0111,cRegime)
	EndIF
	
	//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ   DIFERIMENTO   ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ//
	If lPergDif
	
		aTabela	:=	{"CFA","CFB"}
		
		aChave	:=	{	xFilial("CFA")+cPerApur,; //---> CHAVE DA TABELA CFA
						xFilial("CFB")+cPerApur } //---> CHAVE DA TABELA CFB		
	
		//Verifica se ja foi processado para este periodo. Usuario informa se deseja reprocessar.
		
		
		If lNewDif .OR.  !ChkMovPer(aTabela,1,aChave,"Diferimento",@lCheckOk,lProcDif,dDataDe)
		
			LoadMovPer(aTabela[1],aChave[1],@aColsCFAP,@aColsCFAC) //---> CARREGA INFORMACOES DA TABELA CFA
			LoadMovPer(aTabela[2],aChave[2],@aColsCFBP,@aColsCFBC) //---> CARREGA INFORMACOES DA TABELA CFB
			
			lProcDif	:=	.F. //Nao processa Diferimento (Utiliza LoadMovPer())
			
		Else
		
			lProcDif	:=	.T. //Processa informacoes de Diferimento
		Endif
		
	Endif
	//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ//
	SM0->(dbSkip()) 
End

// >>> VERIFICA CONTADOR - MONTAGEM DA REGUA
//Monta a quantidade de filiais que estao no processamento para montar
//a regua de processamento corretamente com as informacoes dos registros
SM0->(DbGoTop ())
SM0->(DbSeek (cEmpAnt+cFilDe, .T.))

//Bloco de execucao, processamento de Filiais
Do While Eval(bWhileSM0)
	
	cFilAnt := FWGETCODFILIAL
	
	If Len(aLisFil)>0 .And. cFilAnt <= cFilAte
       nFilial := Ascan(aLisFil,{|x|x[2]==cFilAnt})
	   If nFilial==0 .Or. !(aLisFil[nFilial,1])  //Filial não marcada, vai para proxima
			SM0->( dbSkip() ) 
			Loop
		EndIf
	Else
		If lMultFil  //Somente faz skip se a opcao de selecionar filiais estiver como Sim.
			 SM0->(dbSkip())
			 Loop
		EndIf		
	EndIf
	
	//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ   DIFERIMENTO   ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ//
	If lProcDif
			
		//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ   ORIGEM: TITULOS FINANCEIROS/NOTAS FISCAIS   ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ//
		
		//Utilizo GetNewPar para cada filial, pois pode variar de tratamento por filial no preenchimento deste parametro
		cPrefixE1	:=	GetNewPar("MV_1DUPREF","SF2->F2_SERIE")
		aParFiltr	:=	{dDataDe,dDataAte,cCmpB1Dif,cCmpA1Dif,cPrefixE1}
		
		//Contagem dos registros para Informacoes do Diferimento
		FSA001QRYD(1,"SE1",@cAliasSE1,aParFiltr,@nCountSE1)
		nRecCntDif	+=	nCountSE1
				
		//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ   ORIGEM: DEMAIS DOCUMENTOS(FISA048)   ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ//

		aParFiltr	:=	{dDataDe,dDataAte}	

		//Contagem dos registros para Informacoes do Diferimento
		FSA001QRYD(1,"CF8",@cAliasCF8,aParFiltr,@nCountCF8)
		nRecCntDif	+=	nCountCF8

	Endif
	//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ//	
	
	nCountFil	+=	1

	SM0->(dbSkip()) 
End
//Soma registros de Diferimento a regua totalizadora
nRecCount	+=	Iif(lProcDif,nRecCntDif,0)
nCountFil	:=	Iif(nCountFil==0,1,nCountFil)


//No caso de o objeto oProcess existir, significa que a nova barra de processamento (CLASSE Fiscal) estah em uso pela rotina,
//portanto deve ser efetuado os controles para demonstrar o resultado do processamento.
//Definicao dos tamanhos da regua para o processamento
If Type("oProcess")=="O"
	oProcess:Set1Progress(nCountFil)
	oProcess:Set2Progress(nRecCount)
Else
	ProcRegua(nRecCount)
EndIf

// >>> PROCESSAMENTO DOS COMPONENTES
//Volta ao inicio do SIGAMAT e ira processar com base nas filiais selecionadas
SM0->(DbGoTop ())
SM0->(DbSeek (cEmpAnt+cFilDe, .T.))

//Bloco de execucao, processamento de Filiais
Do While Eval(bWhileSM0)
	
	cFilAnt 	:= 	FWGETCODFILIAL
	
	If Len(aLisFil)>0 .And. cFilAnt <= cFilAte
       nFilial := Ascan(aLisFil,{|x|x[2]==cFilAnt})
	   If nFilial==0 .Or. !(aLisFil[nFilial,1])  //Filial não marcada, vai para proxima
			SM0->( dbSkip() ) 
			Loop
		EndIf
	Else
		If lMultFil  //Somente faz skip se a opção de selecionar filiais estiver como Sim.
			 SM0->(dbSkip())
			 Loop
		EndIf		
	EndIf
	lScp    := GetNewPar("MV_FILSCP",.F.)		
	
	nEmpProc	+=	1
	

	//Definicao o primeiro incremento da regua
	If Type("oProcess")=="O"
		oProcess:Inc1Progress(STR0004+cEmpAnt+"/"+cFilAnt,StrZero(nEmpProc,3)+"/"+StrZero(nCountFil,3))//"Processando Empresa:"
		oProcess:Inc2Progress(STR0005,"")//"Processando"


		//Controle do cancelamento da rotina
		If oProcess:Cancel()
			Exit
		EndIf
	Else
		//Controle do cancelamento da rotina
		If Interrupcao(@lEnd)
			Exit
		EndIf
	EndIf

	//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ   DIFERIMENTO   ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ//

	//Verifica se esta processando pela primeira vez ou se o usuario selecionou reprocessamento
	If lProcDif
	
		//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ   ORIGEM: TITULOS FINANCEIROS/NOTAS FISCAIS   ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ//

		//Utilizo GetNewPar para cada filial, pois pode variar de tratamento por filial no preenchimento deste parametro
		cPrefixE1	:=	GetNewPar("MV_1DUPREF","SF2->F2_SERIE")
		aParFiltr	:=	{dDataDe,dDataAte,cCmpB1Dif,cCmpA1Dif,cPrefixE1}

		//Executa filtro e chama funcao que ira gravar as Informacoes de Diferimento
		If FSA001QRYD(1,"SE1",@cAliasSE1,aParFiltr) 
			FSA001PRCD(dDataDe,dDataAte,cPerApur,cNrLivro,cAliasSE1,;
						cRegime,@lEnd,@aColsCFAP,@aColsCFAC,@aColsCFBP,;
						@aColsCFBC,nRecCount,cPrefixE1,cCmpB1Dif,cCmpA1Dif,;
						"SE1",lProcDfCrd,cIndNatPJ,ObjF0T,.T.)
			FSA001QRYD(2,,cAliasSE1)
		Endif
		
		
		//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ   ORIGEM: DEMAIS DOCUMENTOS(FISA048)   ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ//

		aParFiltr	:=	{dDataDe,dDataAte}

		//Executa filtro e chama funcao que ira gravar as Informacoes de Diferimento
		If FSA001QRYD(1,"CF8",@cAliasCF8,aParFiltr)
				FSA001PRCD(dDataDe,dDataAte,cPerApur,cNrLivro,cAliasCF8,;
							cRegime,@lEnd,@aColsCFAP,@aColsCFAC,@aColsCFBP,;
							@aColsCFBC,nRecCount,,,,;
							"CF8",lProcDfCrd,cIndNatPJ,ObjF0T,.T.)
			FSA001QRYD(2,,cAliasCF8)
		Endif

		
	Endif
	//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ//
	
	//Tratamento para cancelamento de processamento
	If Type("oProcess")=="O"

		//Controle do cancelamento da rotina
		If oProcess:Cancel()
			Exit
		EndIf
	Else
		//Controle do cancelamento da rotina
		If Interrupcao(@lEnd)
			Exit
		EndIf
	EndIf

    //Processa valores de créditos que serão diferidos e que no período não existe receita com o código do projeto
    //que está no documento de entrada.
    IF lProcDfCrd .AND. lProcDif
	    CredDif2(cPerApur,@aColsCFAP,@aColsCFAC,@aColsCFBP,@aColsCFBC,lScp,cIndNatPJ)
	EndIF

	SM0->(DbSkip ())
EndDo	//ENDDO da SM0 para a mesma EMPRESA

//Restauro a area do SM0
RestArea(aAreaSM0)
cFilAnt := FWGETCODFILIAL

//Atualizando o incremento da regua no final da execucao, pois pode ocorrer dos numeros nao estarem "redondos", assim os corrijo
If Type("oProcess")=="O"

	oProcess:Set1Progress(1)
	oProcess:Inc1Progress(STR0007,StrZero(nRecCount,6)+"/"+StrZero(nRecCount,6))//"Finalizando Processamento"
	oProcess:Set2Progress(1)
	oProcess:Inc2Progress("","")

	//Condicao implementada para controlar os numeros apresentadas na tela de processamento da rotina, os detalhes.
	oProcess:SetDetProgress(STR0008,nRecCount,;//"Total de registrmaos do periodo solicitado"
			STR0009,nDocsXTime,;//"Total de registros processados por segundo"
			STR0010,0,;//"Total de registros pendentes para processamento"
			STR0011,0)//"Tempo estimado para termino do processamento (Seg.)"
EndIf

//Tratamento para cancelamento de processamento
If Type("oProcess")=="O"
	//Controle do cancelamento da rotina
	If oProcess:Cancel()
		Return
	EndIf
Else
	//Controle do cancelamento da rotina
	If Interrupcao(@lEnd)
		Return
	EndIf
EndIf
    IF 	lProcDif
        MsgInfo(STR0006)//"Pré-Processamento do SPED Contribuições efetuado com Sucesso!"
       //Monta tela de apresentacao do resultado do Processamento
        MntDlgInf(aColsCFAP,aColsCFAC,aColsCFBP,aColsCFBC)

    Else
        If MsgYesNo(STR0020)   
           MntDlgInf(aColsCFAP,aColsCFAC,aColsCFBP,aColsCFBC)
        EndIf        
    EndIf

If AliasINdic('F0T')
	FreeObj(ObjF0T)
	ObjF0T	:= Nil
EndIF

Return (.T.)


//-------------------------------------------------------------------
/*/{Protheus.doc} ChkMovPer
Funcao que verifica se ja existe informacoes de determinado componente para o Periodo que esta sendo processado
	
@param	cTabela -> Tabela que sera realizada a verificacao de Periodo
		nOrder -> Indice que sera setado para a tabela que sera verificada
		cChave -> Chave utilizada para posicionar os registros
		cDescr -> Descricao do componente
		
@return lRet - Indica se devera ser realizado reprocessamento das tabelas
		

@author Luccas Curcio
@since 10/09/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ChkMovPer(aTabela,nOrder,aChave,cDescr,lCheckOk,lProcess,dDataDe)
Local	nX		:=	0
Local	lReproc	:=	.F.

//lCheckOk -> eh flegada de acordo com as movimentacoes. Se econtrar movimentacao em alguma filial, apos responde se deseja ou nao
//reprocessar, a variavel sera setada com .T.

//lProcess -> indica se ira processar o componente. Pode ser .T. em dois casos: Se nao encontrou movimentacao em nenhuma filial
//ou se selecionou que deseja reprocessar as informacoes (setada noo retorno da funcao)

If !lCheckOk .And. !lProcess
	For nX := 1 To Len(aTabela)
	
		//Procura se ja existe movimentacao da tabela no periodo do Processamento.
		If !lCheckOk .And. (aTabela[nX])->(MsSeek(aChave[nX]))
	
			//Se existir, faz pergunta para confirmacao do usuario.
			If MsgYesNo("Já existem Informações de "+cDescr+" neste Período. Deseja processar novamente?","Atenção!")
				//Se responder que deseja 'reprocessar', deleta registros da tabela e refaz o processamento do componente
				FSA001QRYD(3,,,{aTabela[nX],nOrder,aChave[nX],cDescr},,dDataDe)
				lReproc	:=	.T.
				lCheckOk:=	.T.
			
			Else //Se ele responder que nao deseja 'reprocessar', procuro os registros do periodo e adiciona no aCols para visualizacao no final
				lReproc	:=	.F.
				lCheckOk:=	.T.
			Endif
			
			Exit
			
		Elseif !lCheckOk
			lReproc	:= .T.
		Endif
		
	Next nX
//Se ja fez a pergunta para outra filial e se lProcess estiver .T., quer dizer que existe movimento e deseja
//reprocessar. Entao mantem a variavel lReproc = .T. para todas as filiais e exclui movimentacao antiga
Elseif lProcess
	
	lReproc	:= .T.
	
	For nX := 1 To Len(aTabela)
		//Se responder que deseja 'reprocessar', deleta registros da tabela e refaz o processamento do componente
		FSA001QRYD(3,,,{aTabela[nX],nOrder,aChave[nX],cDescr},,dDataDe)
		
	Next nX
Endif	

Return lReproc 


//-------------------------------------------------------------------
/*/{Protheus.doc} MntDlgInf
Funcao que monta a tela que mostra o resultado do processamento.
	
@param	aColsCFAP -> Informacoes que serao mostradas na Dialog
		aColsCFAC -> Informacoes que serao mostradas na Dialog
		aColsCFBP -> Informacoes que serao mostradas na Dialog
		aColsCFBC -> Informacoes que serao mostradas na Dialog
		
@return	Nil
		
@author Luccas Curcio
@since 10/09/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MntDlgInf(aColsCFAP,aColsCFAC,aColsCFBP,aColsCFBC)
Local	oDlg		:=	Nil
Local	cTitulo		:=	""
Local	cTxt		:=	""
Local	lRet		:=	.T.
Local	aSize		:= 	MsAdvSize(.T.)
Local	aObjects	:=	{}
Local	aInfo		:=	{}
Local	aPosObj		:=	{}
Local	aButtons	:=	{}
Local	aTitles		:=	{}
Local	aHeadCFA	:=	MntHeader("CFA")
Local	aHeadCFB	:=	MntHeader("CFB")
Private	oFolder

aSort(aColsCFAP,,,{|x,y| x[1] < y[1]})
aSort(aColsCFAC,,,{|x,y| x[1] < y[1]})
aSort(aColsCFBP,,,{|x,y| x[7] < y[7]})
aSort(aColsCFBC,,,{|x,y| x[7] < y[7]})

aAdd(aObjects,{100,100,.T.,.T.})
aInfo	:=	{aSize[1],aSize[2],aSize[3],aSize[4],3,3}
aPosObj := MsObjSize(aInfo,aObjects)

aAdd(aTitles,STR0015)//"Informações Adicionais do Diferimento - PIS"
aAdd(aTitles,STR0016)//"Informações Adicionais do Diferimento - COFINS"
aAdd(aTitles,STR0017)//"Contribuição Diferida em Períodos Anteriores - PIS"
aAdd(aTitles,STR0018)//"Contribuição Diferida em Períodos Anteriores - COFINS"

DEFINE MSDIALOG oDlg TITLE cTitulo FROM aSize[7],0 TO aSize[6],aSize[5] PIXEL

TSay():New(aPosObj[1][1],aPosObj[1][2],{|| cTxt },oDlg,,,,,,.T.,,,340,10,,,,.T.,,.T.)

oFolder := TFolder():New(aPosObj[1,1],aPosObj[1,2],aTitles,{"HEADER"},oDlg,,,,.T.,.F.,aPosObj[1,4]-aPosObj[1,2],aPosObj[1,3]-aPosObj[1,1]+2,)

oGetDados := MsNewGetDados():New(aPosObj[1][1]+10,aPosObj[1][2],aPosObj[1][3],aPosObj[1][4],0,,,,,,99,,,,oFolder:aDialogs[1],aHeadCFA,aColsCFAP)
oGetDados := MsNewGetDados():New(aPosObj[1][1]+10,aPosObj[1][2],aPosObj[1][3],aPosObj[1][4],0,,,,,,99,,,,oFolder:aDialogs[2],aHeadCFA,aColsCFAC)
oGetDados := MsNewGetDados():New(aPosObj[1][1]+10,aPosObj[1][2],aPosObj[1][3],aPosObj[1][4],0,,,,,,99,,,,oFolder:aDialogs[3],aHeadCFB,aColsCFBP)
oGetDados := MsNewGetDados():New(aPosObj[1][1]+10,aPosObj[1][2],aPosObj[1][3],aPosObj[1][4],0,,,,,,99,,,,oFolder:aDialogs[4],aHeadCFB,aColsCFBC)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||lRet:=.T.,oDlg:End()},{||lRet:=.F.,oDlg:End()},,aButtons) CENTERED

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} MntHeader
Funcao que cria os aHeaders, para a tabela determinada
	
@param	cTabela -> Tabela que deseja montar o Header
		
@return	aRet -> Array com os campos que serao criados na tela do processamento
		
@author Luccas Curcio
@since 10/09/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MntHeader(cTabela)
Local	aRet	:=	{}

If cTabela == "CFA"

	aAdd(aRet,{"CNPJ","CFA_CNPJ","@R 99.999.999/9999-99",14,0,".T.","","C"," "," "})
	aAdd(aRet,{"Cod. Contr.","CFB_CODCON","@!",2,0,".T.","","C"," "," "})
	aAdd(aRet,{"Valor Total Vendido","CFA_TOTVEN","@E 99,999,999,999.99",14,2,".T.","","N"," "," "})
	aAdd(aRet,{"Aliquota","CFA_ALIQ","@E 99.99",5,2,".T.","","N"," "," "})
	aAdd(aRet,{"Valor Total Diferido","CFA_TOTDIF","@E 99,999,999,999.99",14,2,".T.","","N"," "," "})
	aAdd(aRet,{"Valor Contribuicao Diferida","CFA_CONDIF","@E 99,999,999,999.99",14,2,".T.","","N"," "," "})
	aAdd(aRet,{"Credito Diferido","CFA_CREDIF","@E 99,999,999,999.99",14,2,".T.","","N"," "," "})
	aAdd(aRet,{"Codigo de Tipo de Credito","CFA_CODCRE","@!",2,0,".T.","","C"," "," "})
	
Elseif cTabela == "CFB"

	aAdd(aRet,{"Cod. Contr.","CFB_CODCON","@!",2,0,".T.","","C"," "," "})
	aAdd(aRet,{"Contribuicao Recolhida","CFB_CONREC","@E 99,999,999,999.99",14,2,".T.","","N"," "," "})
	aAdd(aRet,{"Aliquota","CFA_ALIQ","@E 99.99",5,2,".T.","","N"," "," "})
	aAdd(aRet,{"Nat. Cred.","CFB_NATCRE","@!",2,0,".T.","","C"," "," "})
	aAdd(aRet,{"Credito Descontado","CFB_CREDES","@E 99,999,999,999.99",14,2,".T.","","N"," "," "})
	aAdd(aRet,{"Periodo Diferimento","CFB_PERDIF","@R 99/9999",6,0,".T.","","C"," "," "})
	aAdd(aRet,{"Data de Recebimento","CFB_DTPGTO","@!",8,0,".T.","","D"," "," "})		
	
Endif

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadMovPer
Funcao que retorna informacoes para o aCols

	
@param	cTabela -> Tabela que deseja buscar informacoes
		cChave -> Chave que sera utilizada para posicionar os registros
		aColsPIS -> aCols para informacoes de Pis
		aColsCOF -> aCols para informacoes de Cofins
					
@return	Nil
		
@author Luccas Curcio
@since 19/10/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LoadMovPer(cTabela,cChave,aColsPIS,aColsCOF)
Local	nPos	:=	0

//DIFERIMENTO
If cTabela == "CFA"

	If CFA->(MsSeek(cChave))
	
	    //Percorro a tabela CFA conforme chave FILIAL+PERIODO para montagem do aCols
		Do While CFA->(CFA_FILIAL+CFA_PERAPU) == cChave
			
			//PIS
			If CFA->CFA_TPCON == "PIS"
			    
			    //Alimenta as colunas do aCols, verificando aglutinacao: Chave CNPJ+CODCONT+ALIQ
				If (nPos := aScan(aColsPIS, {|x| x[1] == CFA->CFA_CNPJ .And. x[2]==CFA->CFA_CODCONT .And. x[4]==CFA->CFA_ALIQ  .And. x[8]==CFA->CFA_CODCRE  })) > 0
					aColsPIS[nPos][3]	+=	CFA->CFA_TOTVEN
					aColsPIS[nPos][5]	+=	CFA->CFA_TOTDIF
					aColsPIS[nPos][6]	+=	CFA->CFA_CONDIF
					aColsPIS[nPos][7]	+=	CFA->CFA_CREDIF
					aColsPIS[nPos][8]	:=	CFA->CFA_CODCRE					
				Else
					aAdd(aColsPIS,{CFA->CFA_CNPJ, CFA->CFA_CODCONT, CFA->CFA_TOTVEN, CFA->CFA_ALIQ, CFA->CFA_TOTDIF, CFA->CFA_CONDIF, CFA->CFA_CREDIF, CFA->CFA_CODCRE	, .F.})
				Endif
			//COFINS
			Else
				
				//Alimenta as colunas do aCols, verificando aglutinacao: Chave CNPJ+CODCONT+ALIQ
				If (nPos := aScan(aColsCOF, {|x| x[1] == CFA->CFA_CNPJ .And. x[2]==CFA->CFA_CODCONT .And. x[4]==CFA->CFA_ALIQ .And. x[8]==CFA->CFA_CODCRE })) > 0
					aColsCOF[nPos][3]	+=	CFA->CFA_TOTVEN
					aColsCOF[nPos][5]	+=	CFA->CFA_TOTDIF
					aColsCOF[nPos][6]	+=	CFA->CFA_CONDIF
					aColsCOF[nPos][7]	+=	CFA->CFA_CREDIF
					aColsCOF[nPos][8]	:=	CFA->CFA_CODCRE					
				Else
					aAdd(aColsCOF,{CFA->CFA_CNPJ, CFA->CFA_CODCONT, CFA->CFA_TOTVEN, CFA->CFA_ALIQ, CFA->CFA_TOTDIF, CFA->CFA_CONDIF, CFA->CFA_CREDIF,CFA->CFA_CODCRE	, .F.})
				Endif
			Endif
			CFA->(DbSkip())
		Enddo
	Endif
	
//DIFERIMENTO
Elseif cTabela == "CFB"
	
	//Percorro a tabela CFB conforme chave FILIAL+PERIODO para montagem do aCols
	If CFB->(MsSeek(cChave)) 
		Do While CFB->(CFB_FILIAL+CFB_PERAPU) == cChave
			
			//PIS
			If CFB->CFB_TPCON == "PIS"
				//Alimenta as colunas do aCols, verificando aglutinacao: Chave CODCONT+ALIQ+PERDIF+DTPGTO
				If (nPos := aScan(aColsPIS, {|x| x[1]==CFB->CFB_CODCON .And. x[3]==CFB->CFB_ALIQ .And. x[6]==CFB->CFB_PERDIF .And. x[7]==CFB->CFB_DTPGTO})) > 0
					aColsPIS[nPos][2]	+=	CFB->CFB_CONREC
					aColsPIS[nPos][5]	+=	CFB->CFB_CREDES					
				Else
					aAdd(aColsPIS,{CFB->CFB_CODCON, CFB->CFB_CONREC, CFB->CFB_ALIQ, CFB->CFB_NATCRE, CFB->CFB_CREDES, CFB->CFB_PERDIF, CFB->CFB_DTPGTO, .F.})
				Endif
			//COFINS
			Else
				//Alimenta as colunas do aCols, verificando aglutinacao: Chave CODCONT+ALIQ+PERDIF+DTPGTO
				If (nPos := aScan(aColsCOF, {|x| x[1]==CFB->CFB_CODCON .And. x[3]==CFB->CFB_ALIQ .And. x[6]==CFB->CFB_PERDIF .And. x[7]==CFB->CFB_DTPGTO})) > 0
					aColsCOF[nPos][2]	+=	CFB->CFB_CONREC
					aColsCOF[nPos][5]	+=	CFB->CFB_CREDES					
				Else
					aAdd(aColsCOF,{CFB->CFB_CODCON, CFB->CFB_CONREC, CFB->CFB_ALIQ, CFB->CFB_NATCRE, CFB->CFB_CREDES, CFB->CFB_PERDIF, CFB->CFB_DTPGTO, .F.})
				Endif
			Endif
		 	CFB->(DbSkip())
		Enddo
	Endif
Endif

Return       

//-------------------------------------------------------------------
/*/{Protheus.doc} CredDifer
Função que irá buscar operações de entradas com crédito de PIS e da COFINS
vinculadas a operações com órgão público com diferimento da contribuição

	
@param	cNrLivro -> Livro dos documentos fiscais
		dDataDe  -> Data inicial do período
		dDataAte -> Data final do período
		aPerRec	 -> Array com percentual das receitas caso tenha rateio proporcional.
					
@return	Nil
		
@author Erick Dias
@since 07/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CredDifer(cNrLivro,dDataDe,dDataAte, aReg0111,cRegime)

Local cAliasSFT	:= "SFT"
Local cAliasCF8	:= "CF8"
Local cPer		:= strzero(Month(dDataDe),2)+cValTOChar(Year(dDataDe))
Local cEspecie	:= ""	
Local lTop		:= .F.
Local lGravaCG7	:= .F.
Local aCred		:= {}
Local nX			:= 0
Local aPar			:= {}

If TcSrvType() <> "AS/400"
	lTop 	:= .T.		
Endif

//##################################################################################################
//Chama função para realizar query buscando notas fiscais de entrada com código de projeto vinculado
//##################################################################################################

cAliasSFT:=QrySD1Proj(cNrLivro,dDataDe,dDataAte,lTop,"SFT")

DbSelectArea(cAliasSFT)
(cAliasSFT)->(DbGoTop())
Do While !(cAliasSFT)->(Eof())    
	
	lGravaCG7	:= .F.
	IF lTop
		cAliasSD1	:= cAliasSFT
		lGravaCG7	:= .T.                                         
	Else		
		//Para DBF irá fazer seek na SD1 para verificar se o código do projeto está preenchido
		IF (cAliasSD1)->(MsSeek(xFilial("SD1")+(cAliasSFT)->FT_NFISCAL +(cAliasSFT)->FT_SERIE+(cAliasSFT)->FT_CLIEFOR+(cAliasSFT)->FT_LOJA+(cAliasSFT)->FT_PRODUTO+(cAliasSFT)->FT_ITEM))				
			IF !Empty((cAliasSD1)->D1_PROJ)
				//Verificar se cliente está configurado para órgão público
				lGravaCG7	:= .T.
			EndIF
		EndIF
	EndIF
    
	cEspecie:=AModNot ((cAliasSFT)->FT_ESPECIE)		
    
	If !(cEspecie$"01#02#04#06#07#08#09#10#11#13#18#21#26#28#29#22#2D#55#57#1B#  ")
		lGravaCG7 :=.F.	
	EndIF

	If lGravaCG7		
		//Processa valores e códigos para o PIS e da COFINS
		
		aPar:={}
		aAdd(aPar,(cAliasSFT)->FT_CODBCC) //01-CODBCC
		aAdd(aPar,(cAliasSFT)->FT_CSTPIS) //02-CSTPIS
		aAdd(aPar,(cAliasSFT)->FT_CSTCOF) //03-CSTCOF
		aAdd(aPar,(cAliasSFT)->FT_VALPIS) //04-VALORPIS
		aAdd(aPar,(cAliasSFT)->FT_VALCOF) //05-VALORCOF		
		aAdd(aPar,(cAliasSFT)->FT_ALIQPIS)//06-ALIQPIS
		aAdd(aPar,(cAliasSFT)->FT_ALIQCOF)//07-ALIACOF
		aAdd(aPar,Iif(SubStr((cAliasSFT)->FT_CFOP,1,1)=="3",.T.,.F.))//08-IMPORTACAO		
		aAdd(aPar,(cAliasSFT)->FT_BASEPIS)//09-Base de Cálculo PIS
		aAdd(aPar,(cAliasSFT)->FT_BASECOF)//10-Base de Cálculo COFINS
				
		//Processa os valores de créditos que serão diferidos de PIS e COFINS
		aCred	:= ProcCredDf(aPar,aReg0111,cRegime)
		
		//Percorre array com créditos processados para incluir na CG7
		For nX:= 1 to Len(aCred)
			GravaCG7((cAliasSD1)->D1_PROJ,cPer,aCred[nX][1],aCred[nX][2],aCred[nX][3],aCred[nX][4])
		Next nX		

	EndIF	

	(cAliasSFT)->(DBSKIP())	
EndDo

DbSelectArea (cAliasSFT)
(cAliasSFT)->(DbCloseArea())


//############################################################################
//Chama função para processar valores dos créditos da rotina Demais Documentos
//############################################################################
cAliasCF8:=QrySD1Proj(cNrLivro,dDataDe,dDataAte,lTop,"CF8")

DbSelectArea (cAliasCF8)
(cAliasCF8)->(DbGoTop ())
Do While !(cAliasCF8)->(Eof())
		
	aPar:={}
	aAdd(aPar,(cAliasCF8)->CF8_CODBCC) //01-CODBCC
	aAdd(aPar,(cAliasCF8)->CF8_CSTPIS) //02-CSTPIS
	aAdd(aPar,(cAliasCF8)->CF8_CSTCOF) //03-CSTCOF
	aAdd(aPar,(cAliasCF8)->CF8_VALPIS) //04-VALORPIS
	aAdd(aPar,(cAliasCF8)->CF8_VALCOF) //05-VALORCOF		
	aAdd(aPar,(cAliasCF8)->CF8_ALQPIS)//06-ALIQPIS
	aAdd(aPar,(cAliasCF8)->CF8_ALQCOF)//07-ALIACOF
	aAdd(aPar,((cAliasCF8)->CF8_INDORI=="1"))//08-IMPORTACAO		
	aAdd(aPar,(cAliasCF8)->CF8_BASPIS)//09-Base de Cálculo PIS
	aAdd(aPar,(cAliasCF8)->CF8_BASCOF)//10-Base de Cálculo COFINS
			
	//Processa os valores de créditos que serão diferidos de PIS e COFINS
	aCred	:= ProcCredDf(aPar,aReg0111,cRegime)
	
	//Percorre array com créditos processados para incluir na CG7
	For nX:= 1 to Len(aCred)
		GravaCG7((cAliasCF8)->CF8_PROJ,cPer,aCred[nX][1],aCred[nX][2],aCred[nX][3],aCred[nX][4])
	Next nX	

	(cAliasCF8)->(DBSKIP())	
EndDo

DbSelectArea (cAliasCF8)
(cAliasCF8)->(DbCloseArea())
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GravaCG7
Função para atualizar os valores na tabela CG7 com os valores de crédito
de PIS e COFINS vinculados a operações com órgão público e que
serão diferidas.

	
@param	cCodProj -> Código do Projeto que operação de entrada está vinculada
		cPer 	 -> Período da origem dos créditos
		cCodCred -> Código do Crédito conforme tabela 4.3.6 da Receita Federal
		nVal 	 -> Valor do PIS/COFINS
		nTrib	 -> Indica se o tributo processado é 1==PIS ou 2==COFINS
					
@return	Nil
		
@author Erick Dias
@since 07/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function GravaCG7(cCodProj,cPer,cCodCred,nVal,nTrib,nAlq)

Local cChave	:= ""
Local cTrib	:= IIf(nTrib == 1,"PIS","COF")

cChave	:=	xFilial("CG7")+cPer+cCodProj+cCodCred+cTrib+Str(nAlq,5,2)	

DbSelectArea("CG7")
CG7->(DbSetOrder(1))

If SPEDSeek("CG7",1,cChave)
	RecLock("CG7",.F.)
	CG7->CG7_CRED		+=	nVal		
Else
	RecLock("CG7",.T.)
	CG7->CG7_FILIAL		:=	xFilial("CG7")
	CG7->CG7_PROJ  		:=	cCodProj
	CG7->CG7_CODCRED	:=	cCodCred
	CG7->CG7_PER		:=	cPer	
	CG7->CG7_CRED  		:=	nVal		
	CG7->CG7_TRIB		:=  cTrib
	CG7->CG7_ALIQ		:=  nAlq	
EndIF

CG7->(MsUnLock())

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} ProcCredDf
Função que irá obter os valores de créditos de PIS e COFINS conforme
regras do bloco M do SPED Contribuições para poder diferir e exibir 
no pre processamento

	
@param	aPar	 -> Array com parâmetros para processar os créditos
					//01-CODBCC
					//02-CSTPIS
					//03-CSTCOF
					//04-VALORPIS
					//05-VALORCOF		
					//06-ALIQPIS
					//07-ALIACOF
					//08-IMPORTACA
		aPerRec  -> Período da origem dos créditos
		
					
@return	Nil
		
@author Erick Dias
@since 07/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ProcCredDf(aPar,aReg0111,cRegime)

Local cCod			:= ""
Local cCst			:= ""
Local cCodBCC		:= ""
Local cIndCont		:= ""
Local nValCred		:= 0
Local nCont			:= 0
Local nQtdB			:= 0 
Local nContLimit	:= 0
Local nVal			:= 0
Local nAliq			:= 0
Local nBase			:= 0
Local nBaseRat		:=0
Local nT			:= 0
Local lPauta		:= .F.
Local lImport		:= .F.
Local aRet			:= {}

cCodBCC	:= aPar[1] //CodBcc
lImport	:= aPar[8] //Importacao

For nT:= 1 to 2 // Loop para PIs e para COFINS	

	IF nT ==1
		cCst		:= aPar[2] //CST PIS
		nVal		:= aPar[4] //Valor do PIS
		nAliq		:= aPar[6]	//Alíquota do PIS			
		nBase		:= aPar[9]	//Base do PIS
	Else
		cCst		:= aPar[3] //CST COFINS
		nVal		:= aPar[5] //Valor do COFINS
		nAliq		:= aPar[7]	//Alíquota do COFINS	
		nBase		:= aPar[10]	//Base do COFINS
	EndIF	
	
	IF cCst $ "50/51/52/60/61/62" //CST com uma receita
		nContLimit :=1	
	ElseIf cCst $ "53/63/54/64/55/65"  //CST que apontam para 2 receitas diferentes			
		nContLimit :=2
	Else //Sobram os CSTs 56 e 66, que apontam para 3 receitas diferentes
		nContLimit :=3
	EndIF	
	
	If nAliq == 0.65 .OR. nAliq == 1.65  .OR. nAliq == 3 .OR. nAliq == 7.60  
		cIndCont := "1" //Alíquota básica
	Else
	   	cIndCont := "2" //Alíquota diferenciada
	EndIf	
	
	//Irá processar valor do código do crédito para conforme o CST, e incluir o valor do crédito para cada código
	//conforme o percentual da receita
	For nCont := 1 to nContLimit
	
		cCod	:=	SPEDCodCre(cCst,;			// Codigo da Situacao Tributaria - CST
								cCodBCC,;		// Codigo de Base de Calculo do Credito - CODBCC
								lPauta,;		// Operacao com Unidade de Produto - Pauta
								lImport,;		// Operacao de Importacao
								"",;			// Codigo da Natureza da Receita
								cIndCont,;		// Tipo de Aliquota (Basica/Diferenciada)
								nQtdB,;     	 // Aliquota Unidade de Produto	
								nCont)
	
		If cRegime $ "3"						
			nVal := nVal - Round((nVal *  aReg0111[1][5]) / aReg0111[1][6],2)
			nBase:= nBase - Round((nBase *  aReg0111[1][5]) / aReg0111[1][6],2)			
		EndIF
		
		IF cCst $ "50/51/52/60/61/62" //CST com uma receita
			nValCred	:=nVal			
		Else
			BasePisCof(nCont,aReg0111,cCST,nBase)
			nBaseRat :=	Round(BasePisCof(nCont,aReg0111,cCst,nBase),2)
			nValCred:=Round((nBaseRat * nAliq)/100,2)
		ENdIF
		//Somente adiciona o valor de crédito para diferir se houver crédito conforme regras de créditos do bloco M do SPED Contribuições.
		IF nValCred > 0

			//Adiciona o código do projeto, valor do crédito disponivel conforme regra do SPED Contribuições e qual o tributo (1==PIS/2==COFINS)
			aAdd(aRet,{cCod,nValCred,nT,nAliq})			
		EndIF
	Next nCont //Processa Próximo código do crédito	

Next nT	 //Processa próximo tributo	

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} QrySD1Proj
Função para filtrar documentos de entrada com código de projeto informado.
	
@param	cNrLivro -> Livro dos documentos fiscais
		dDataDe  -> Data inicial do período
		dDataAte -> Data final do período
		lTop	 -> Indica se ambiente é TOP
					
@return	cAliasSFT ->Alias da SFT com query realizada
		
@author Erick Dias
@since 07/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function QrySD1Proj(cNrLivro,dDataDe,dDataAte,lTop,cTab)

Local cAliasSFT	:= "SFT"
Local cAliasCF8	:= "CF8"
Local cAliasRet	:= ""
Local cFiltro		:= ""
Local cSlctSFT		:= ""
Local cSlctCF8		:= ""
Local cJoinD1		:= ""
Local cJoinAF8		:= ""
Local cJoinSA1		:= ""
Local cOrderBy		:= ""
Local cCmpA1Dif		:=	GetNewPar("MV_A1M996","")

//Se o campo não existir não será efetuado processamento, pois somente serão diferidos créditos que tiverem no projeto cliente configurado como órgão público
If !SA1->(FieldPos(cCmpA1Dif)) > 0 .OR. !lTop
	Return
Endif		

IF cTab == "SFT"

	DbSelectArea (cAliasSFT)
	(cAliasSFT)->(DbSetOrder(2))	
	//Campos na query
	cSlctSFT := "SFT.FT_FILIAL,SFT.FT_EMISSAO,SFT.FT_BASEPIS,SFT.FT_BASECOF,SFT.FT_CSTPIS, SFT.FT_CSTCOF,SFT.FT_CFOP,SFT.FT_CODBCC,"
	cSlctSFT += "SFT.FT_VALPIS,SFT.FT_VALCOF,FT_ALIQPIS,FT_ALIQCOF,FT_ESPECIE,SD1.D1_PROJ"

	//Filtro
	cFiltro 	:= "%"
	If cNrLivro <> "*"
		cFiltro += " SFT.FT_NRLIVRO = '" +%Exp:(cNrLivro)% +"' AND "
	EndIf
	cFiltro	+= "(SFT.FT_BASEPIS > 0 OR SFT.FT_BASECOF > 0 ) AND (SFT.FT_CSTPIS <>'' OR  SFT.FT_CSTCOF <>'' )"			
	cFiltro += "AND (SFT.FT_TIPO <> 'D' AND SFT.FT_TIPO <> 'B') "				
	cFiltro += "AND SA1."+cCmpA1Dif+" = 1 "
	cFiltro += "%"				
	
	cOrderBy	:=	"%ORDER BY 1%"
	cSlctSFT := "%" + cSlctSFT + "%"

	//JOIN com SD1, somente serão consideradas as operações com código de Projeto Informado
	cJoinD1	:=	"INNER JOIN "+RetSqlName("SD1")+" SD1 ON(SD1.D1_FILIAL='"+xFilial("SD1")+"'  AND SD1.D1_DOC=SFT.FT_NFISCAL "
	cJoinD1	+=  "AND SD1.D1_SERIE=SFT.FT_SERIE AND SD1.D1_FORNECE=SFT.FT_CLIEFOR AND SD1.D1_LOJA=SFT.FT_LOJA "
	cJoinD1	+=  "AND SD1.D1_COD=SFT.FT_PRODUTO AND SD1.D1_ITEM=SFT.FT_ITEM AND  SD1.D1_PROJ <> '' AND SD1.D_E_L_E_T_=' ') "		
	
	//Join com o projeto utilizado no documento de entrada.
	cJoinAF8:=	"INNER JOIN "+RetSqlName("AF8")+" AF8 ON(AF8.AF8_FILIAL='"+xFilial("AF8")+"' AND AF8.AF8_PROJET=SD1.D1_PROJ AND AF8.D_E_L_E_T_=' ') "

	//Join com cliente cadastrado no projeto utilizado no documento de entrada.
	cJoinSA1:=	"INNER JOIN "+RetSqlName("SA1")+" SA1 ON(SA1.A1_FILIAL='"+xFilial("SA1")+"' AND SA1.A1_COD=AF8.AF8_CLIENT AND SA1.A1_LOJA=AF8.AF8_LOJA AND SA1.D_E_L_E_T_=' ') "

	cJoinD1 := "%" + cJoinD1 + cJoinAF8 + cJoinSA1 + "%"
	cAliasSFT		:=	GetNextAlias()

	BeginSql Alias cAliasSFT
   		COLUMN FT_EMISSAO AS DATE	    	
 	SELECT
		%Exp:cSlctSFT%	
	FROM 
		%Table:SFT% SFT
		%Exp:cJoinD1%
	WHERE 
		SFT.FT_FILIAL=%xFilial:SFT% AND 
		SFT.FT_TIPOMOV = 'E' AND 
		SFT.FT_ENTRADA>=%Exp:DToS (dDataDe)% AND 
		SFT.FT_ENTRADA<=%Exp:DToS (dDataAte)% AND 
		%Exp:cFiltro% AND
		SFT.%NotDel% 		        
		%Exp:cOrderBy%
	EndSql		

	cAliasRet	:=	cAliasSFT

ElseIf cTab == "CF8"
	//Busca lançamentos da rotina Demais Documentos

	DbSelectArea (cAliasCF8)
	(cAliasCF8)->(DbSetOrder(1))		
	//Campos na query
	cSlctCF8 := "CF8.CF8_FILIAL,CF8.CF8_DTOPER,CF8.CF8_BASPIS,CF8.CF8_BASCOF,CF8.CF8_CSTPIS,CF8.CF8_CSTCOF,CF8.CF8_CODBCC,"
	cSlctCF8 += "CF8.CF8_VALPIS,CF8.CF8_VALCOF,CF8.CF8_ALQPIS,CF8.CF8_ALQCOF,CF8.CF8_PROJ,CF8.CF8_INDORI"

	//Filtro
	cFiltro 	:= "%"			
	cFiltro	+= "(CF8.CF8_BASPIS > 0 OR CF8.CF8_BASCOF > 0 ) AND (CF8.CF8_CSTPIS <>'' OR  CF8.CF8_CSTCOF <>'' )"			
	cFiltro += "AND CF8.CF8_INDOPE = '0' AND CF8.CF8_PROJ <>  '' "
	cFiltro += "AND SA1."+cCmpA1Dif+" = 1 "			
	cFiltro += "%"				
	
	cOrderBy	:=	"%ORDER BY 1%"
	cSlctCF8 := "%" + cSlctCF8 + "%"
	
	//Join com o projeto utilizado no documento de entrada.
	cJoinAF8:=	"INNER JOIN "+RetSqlName("AF8")+" AF8 ON(AF8.AF8_FILIAL='"+xFilial("AF8")+"' AND AF8.AF8_PROJET=CF8.CF8_PROJ AND AF8.D_E_L_E_T_=' ') "

	//Join com cliente cadastrado no projeto utilizado no documento de entrada.
	cJoinSA1:=	"INNER JOIN "+RetSqlName("SA1")+" SA1 ON(SA1.A1_FILIAL='"+xFilial("SA1")+"' AND SA1.A1_COD=AF8.AF8_CLIENT AND SA1.A1_LOJA=AF8.AF8_LOJA AND SA1.D_E_L_E_T_=' ') "

	cJoinAF8 := "%" + cJoinAF8 + cJoinSA1 + "%"
	cAliasCF8		:=	GetNextAlias()

	BeginSql Alias cAliasCF8
   		COLUMN CF8_DTOPER AS DATE	    	
 	SELECT
		%Exp:cSlctCF8%	
	FROM 
		%Table:CF8% CF8
		%Exp:cJoinAF8%
	WHERE 
		CF8.CF8_FILIAL=%xFilial:CF8% AND 
		CF8.CF8_DTOPER>=%Exp:DToS (dDataDe)% AND 
		CF8.CF8_DTOPER<=%Exp:DToS (dDataAte)% AND 
		%Exp:cFiltro% AND
		CF8.%NotDel% 		        
		%Exp:cOrderBy%
	EndSql
	
	cAliasRet	:=	cAliasCF8	
EndIF			

Return (cAliasRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} DeleteCG7
Função para delete as linhas da CG7 do período para serem processadas novamente
	
@param	cPer -> Período que as linhas serão deletadas		
					
@return
		
@author Erick Dias
@since 08/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function DeleteCG7 (cPer)

Local cChave	:= ""

cChave	:= xFilial("CG7")+cPer

//Deleta as linhas da CG7 para inclur novamente com valores atualizados.
If SPEDSeek("CG7",1,cChave)
	Do While CG7->(CG7_FILIAL+CG7_PER) == cChave
	    RecLock("CG7",.F.)
		CG7->(DbDelete())
		MsUnLock()
		CG7->(DbSkip())
	Enddo
Endif

Return



//-------------------------------------------------------------------
/*/{Protheus.doc} CredDif2
Difere créditos quando no mesmo período não existe ainda a prestação de serviço
	
@param	cPer 	 -> Período que as linhas serão deletadas		
		aColsCFAP  -> Valores de PIS do período
		aColsCFAC  -> Valores de COFINS do períido
		aColsCFBP  -> Valores de PIS de período anterior
		aColsCFBC  -> Valores de COFINS de período anterior
		lScp	   -> Indica se a filial possui tratamento de SCP 
		cIndNatPJ  -> Indicador da Natureza da Pessoa Juridica	
					
@return
		
@author Erick Dias
@since 08/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CredDif2(cPer,aColsCFAP,aColsCFAC,aColsCFBP,aColsCFBC,lScp,cIndNatPJ)  

Local nX		:= 0
Local cChave	:= ""
Local cCnpj		:= ""
Local aCred		:= {}
Local apar		:= {}

cChave	:= xFilial("CG7")+cPer

If SPEDSeek("CG7",1,cChave)
	Do While CG7->(CG7_FILIAL+CG7_PER) == cChave 
		IF  Empty(CG7->CG7_PROC)
			//Buscar o CNPJ do cliente que está no projeto
			cCnpj:= ""
			If AF8->(MsSeek(xFilial("AF8")+CG7->CG7_PROJ))				
				IF SA1->(MsSeek(xFilial("SA1")+AF8->AF8_CLIENT+AF8->AF8_LOJA))
					cCnpj:= SA1->A1_CGC			
				EndIF					
			EndIF		
			
			nPos:= aScan(aCred,{|nX| nX[1] ==CG7->CG7_TRIB .AND. nX[2] == cCnpj .AND. nX[3] == CG7->CG7_CODCRE})		
			IF nPos == 0			
				aAdd(aCred,{CG7->CG7_TRIB,cCnpj,CG7->CG7_CODCRE,CG7->CG7_CRED})			
			Else
				aCred[nPos][4]+=CG7->CG7_CRED
			EndIF
		    
		    RecLock("CG7",.F.)
			CG7->CG7_PROC := "1"
			MsUnLock()	
		EndIF
		CG7->(DbSkip())
	Enddo
Endif

For nX:= 1 to Len(aCred)
	//Adiciona na tabela CFA os valores de créditos que não estão vinculados a uma receita
	AddCFA(cPer,aCred[nX], Iif(aCred[nX][1] == "PIS",@aColsCFAP,@aColsCFAC),lScp,cIndNatPJ)	

Next nX


Return (aCred)  


//-------------------------------------------------------------------
/*/{Protheus.doc} AddCFA
Adiciona informações na tabela CFA
	
@param	cPerApur  -> Período de apuração
		aPar  	  -> Array com parâmetros
		aCols     -> Colunas do grid 	
		lScp	  -> Indica se a filial possui tratamento de SCP
					
@return
		
@author Erick Dias
@since 08/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AddCFA(cPerApur,aPar,aCols,lScp,cIndNatPJ)
                                                                                    
Local cCodCon	:=  Iif (lScp,"71","01")
Local cChvCFA	:=	xFilial("CFA")+cPerApur+aPar[1]+cCodCon+aPar[2]+"     "+aPar[3] 

If cIndNatPJ$"03#04#05"
	cCodCon := "01"
EndIf

If SPEDSeek("CFA",1,cChvCFA)
	RecLock("CFA",.F.)
	CFA->CFA_CREDIF	+=	aPar[4]	
	MsUnLock()
Else
	RecLock("CFA",.T.)
	CFA->CFA_FILIAL	:=	xFilial("CFA")
	CFA->CFA_TPCON	:=	aPar[1]	
	CFA->CFA_CNPJ	:=	aPar[2]
	CFA->CFA_CODCRE	:=	aPar[3]
	CFA->CFA_CREDIF	:=	aPar[4]	
	CFA->CFA_PERAPU	:=	cPerApur				
	CFA->CFA_CODCON :=  cCodCon 
	MsUnLock()
Endif 

//Adiciona conteudo para aCols, onde as informacoes serao mostradas na Dialog apos o processamento
If (nPos := aScan(aCols, {|x| x[1] == aPar[2] .And. x[2]=="" .And. x[8]==aPar[4]})) > 0	
	aCols[nPos][7]	+=	aPar[4]	
Else
	aAdd(aCols,{aPar[2],;
				cCodCon,;
				0,;
				0,;
				0,;
				0,;
				aPar[4],;
				aPar[3],;
				.F.})
Endif


Return
