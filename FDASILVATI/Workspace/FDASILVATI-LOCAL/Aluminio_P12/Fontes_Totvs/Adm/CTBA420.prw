#Include "PROTHEUS.ch"
#Include "FWMVCDEF.CH"
#Include "CTBA420.CH"

Static __aCTBA420 := {}

//-------------------------------------------------------------------
/*/{Protheus.doc} CTBA420
Rotina que realiza a exportação de movimentos contábeis ou saldos do período,
em formato txt, para integração com sistemas externos.

@author Jandir Deodato
@since 03/01/2013
@version MP11.80 
@param aAutoCab, Vetor com os valores informados no ExecAuto
@return lRet
/*/
//-------------------------------------------------------------------
Function CTBA420(aAutoCab)
Local lRet				:= .T.
Local aSays			:= {}
Local aSM0				:= Iif( FindFunction( "AdmAbreSM0" ) , AdmAbreSM0() , {} )
Local aButtons			:= {}
Local nOpca			:= 0
Local nX1Ordem			:= 0 // usado para contar a ordem do pergunte
local lCubo			:= Iif(FindFunction('CTBisCUBE'),CTBisCube(),.F.)
Local lIfDefTop		:= IfDefTopCTB()
Local cPerg			:= ""
Local cDirTxt			:= GetMV("MV_CTBDTXT",.F.,"")
Local nHandle			:= 0
Local cPerg2			:= "CTBA420E"
Local lGerPlan        := .F.
Local aSelFil         := {}

Private l420Auto		:=Iif(Valtype(aAutoCab)<> "U" .and. !Empty (aAutoCab),.T.,.F.)
Private cCadastro		:= STR0001//'Exportação Txt de Movimentos Contábeis'
Private aEntidades	:={}//array de verificação das entidades contabeis adicionais, com 5 posicoes

Default aAutocab:={}  // posiçao 01 - boleano indicando se a entidade contabil existe ou nao, posicao 02, texto do pergunte inicial em BRA, 

IF Len( aSM0 ) <= 0
	Help(" ",1,"NOFILIAL")
	lRet:=.F.
Endif

If !Empty(cDirTxt) .And. !l420Auto
	cPerg := "CTBA420A"
Else
	cPerg := "CTBA420"
EndIf

AjustaSX1(cPerg)
nX1Ordem := CriaSX1(cPerg)

//____________________________________________________
//³Variaveis utilizadas para parametros           
//³    __aCTBA420[1]		Data Inicial?	
//³	   __aCTBA420[2]		Data Final?		
//³    __aCTBA420[3]		Tipo de Exportacao	
//³    __aCTBA420[4]		Tipo de Saldo?	
//³    __aCTBA420[5]		Filial de?	
//³    __aCTBA420[6]		Filial ate?	
//³    __aCTBA420[7]		Conta contabil de:	
//³    __aCTBA420[8]		Conta Contabil ate:	
//³    __aCTBA420[9]		Centro de Custo de:	
//³    __aCTBA420[10]	Centro de Custo ate:	
//³    __aCTBA420[11]	Item Contabil de:	
//³    __aCTBA420[12]	Item Contabil ate:	
//³    __aCTBA420[13]	Classe de valor de:	
//³    __aCTBA420[14]	Classe de valor ate:	
//³    __aCTBA420[15]	Arquivo
//³    __aCTBA420[16]	Cod. Config. Livro?
//³    __aCTBA420[17]	Saldos Zerados?
//³    __aCTBA420[18]	Ent Cont5 de:	
//³    __aCTBA420[19]	Ent Cont5 ate:
//³a partir do MV 18, as proximas perguntas sao criadas ao pares, indicando as entidades contábeis
//³a partir da contagem das entidades gerenciais do sistema.
//|______________________________________________________

If lIfDefTop
	If lRet
		CTB420CarE(@aEntidades)
	
		//Se o parametro de cubo estiver acionado e houver uma entidade adicional, cria um pergunte para entidades adicionais
		If lCubo .AND. aEntidades[1][1]
			AjustaSX1(cPerg2)
			CriaSX1(cPerg2)
		Endif	
							
		If !lCubo
			IF aEntidades[1][1] // para que sejam usadas as entidades adicionais, pelo menos existira a primeira entidade
				lRet:=.F.
			Endif
		Endif
		
		If lRet		
			If !l420Auto
				AADD(aSays,STR0002)//'Esta rotina realiza a exportação de movimentos contábeis ou'
				AADD(aSays,STR0003)//'a exportação de saldos do período,em formato TXT,
				AADD(aSays,STR0029)//para a integração com sistemas externos.'
				If aEntidades[1][1] 
					AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg, .T.), Pergunte(cPerg2, .T.) } } )
				Else
					AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg, .T.)} } )
				Endif					
				AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If( CTBOk(), FechaBatch(), nOpca:=0 ) }} )
				AADD(aButtons, { 2,.T.,{|| ( FechaBatch(), lRet := .F. ) }} )

				FormBatch( cCadastro, aSays, aButtons )
				
				__aCTBA420 := {}
				Pergunte(cPerg,.F.)
				//Preenche o array de parametros, com base nas respostas do pergunte
				CTBA420Arr(cPerg) 
				If aEntidades[1][1]
					Pergunte(cPerg2,.F.)
					//Preenche o array de parametros, com base nas respostas do pergunte de entidades adicionais
					CTBA420Arr(cPerg2)
				Endif
		
			Else//rotina automatica. Carrego o pergunte com o array enviado
				CTB420CarP(aAutoCab,nX1Ordem)
				nOpca:=1
			Endif
			
			//Verifica se o livro contábil foi informado e se há uma visão gerencial no mesmo
			If lRet .AND. !Empty(__aCTBA420[16]) 
				//Não processa se o tipo de exportação for "Movimentos" e houver um código de livro informado   
				If __aCTBA420[3] = 1
					Help(,,'CTB420SETOF',,OemToAnsi(STR0036),1,0) //'Para exportação do tipo "Movimento", o parâmetro "Cod. Config. Livros" deve estar vazio.'
					lRet := .F.	
				Else
					//Verifica se o Livro é válido e se há uma visão gerencial informada
					If !VdSetOfBook(__aCTBA420[16], .T.)
						lRet := .F.
					Else
						lGerPlan := .T.
					Endif
				Endif							
			Endif
			
			If lRet 
				nHandle := FCREATE (__aCTBA420[15])
				
				If nHandle < 0
					Help(,,'CTB420NOFILE',,STR0034,1,0)//"Não foi possível criar o arquivo no diretório informado. Por favor verifique."
					lRet := .F.
				Else
					Fclose(nHandle)
					FERASE(__aCTBA420[15])
					lRet := .T.
				EndIf
				
				If lRet .And. nOpca == 1
					If __aCTBA420[3]==1 //movimento contabil
						IF !IsBlind()
							MsgRun(STR0031,STR0030,{||lRet:=Ctb420Mov()})//"Aguarde, processando movimentos contábeis" - 'Exportação TXT Mov'
						Else
							lRet:=Ctb420Mov()
						Endif
					ElseIf __aCTBA420[3]==2 //saldo Contabil
						//Se for exportação de saldo com visão gerencial, popula o vetor de filiais para consolidação do saldo, com base no range de filiais definido no pergunte
						If lGerPlan
							aSelFil := CtSelFil(aSM0)
						Endif
						
						If !IsBlind()														
							MsgRun(STR0032,STR0030,{||lRet:=Ctb420Sald(lGerPlan,aSelFil)})//"Aguarde, processando saldos contábeis" - 'Exportação TXT Mov'
						Else
							lRet:=Ctb420Sald(lGerPlan,aSelFil)
						Endif
					Else
						Help(,,'CTB420NOEXP',,STR0004,1,0)//'Não foi informado um tipo de exportação válida.'
					Endif
				Endif
			Endif
		Else
			Help(,,'CTB420NOCUB',,STR0025,1,0)//"Para usar esta rotinas com as Entidades Contábeis adicionais no sistema, é necessário configurar o parametro MV_CTBCUBE e recalcular os saldos."
		Endif
	Endif	
	
	If lRet .and. nOpca==1 .and. !IsBlind()
		If cPerg == "CTBA420" 
			MsgInfo(STR0006+" " + __aCTBA420[15],cCadastro)//"Exportação realizada com sucesso! Arquivo gerado:"
		Else
			MsgInfo(STR0035,cCadastro)//"Exportação realizada com sucesso!"
		EndIf		
	Endif
Else
	Help(,,'CTB420DBACCESS',,STR0007,1,0)//'Esta rotina pode ser utilizada somente vai Totvs DBAccess.'
	lRet:=.F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Ctb420Mov
Funcao de processamento das busca a partir dos dados do pergunte ( exportação de movimentos contabeis).

@author Jandir Deodato
@since 03/01/2013
@version MP11.80 
/*/
//-------------------------------------------------------------------
Function Ctb420Mov()
Local lRet	:=.T.
Local cQuery	:= ''
Local cErro	:= ''
Local cAlias
Local cEnt
Local aArea	:= GetArea()
Local aErro	:= {}
Local nX		:= 0
Local lCTB420QRY   := ExistBlock("CTB420QRY")
Local cQryPe:= " "
cQuery+= "SELECT " + CRLF
cQuery+= " CT2_FILIAL  FILIAL,CT2_DATA  DATA,CT2_LOTE LOTE,CT2_SBLOTE  SBLOTE,CT2_DOC  DOC,CT2_LINHA  LINHA,CT2_MOEDLC  MOEDA,CT2_DC," + CRLF
//outras entidades
If aEntidades[1][1]// se nao existir a 05,as outras nao vao existir. Sao criadas em sequencia.
	cQuery+="CT2_EC05DB,CT2_EC05CR," + CRLF
	If  aEntidades[2][1]
		cQuery+="CT2_EC06DB,CT2_EC06CR," + CRLF
		If  aEntidades[3][1]
			cQuery+="CT2_EC07DB,CT2_EC07CR," + CRLF
			If  aEntidades[4][1]
				cQuery+="CT2_EC08DB,CT2_EC08CR," + CRLF
				If  aEntidades[5][1]
					cQuery+="CT2_EC09DB,CT2_EC09CR," + CRLF
				Endif
			Endif
		Endif
	Endif
Endif
cQuery+= "CT2_TPSALD  TPSALDO,CT2_DEBITO,CT2_CREDIT,CT2_CCD,CT2_CCC,CT2_ITEMD,CT2_ITEMC," + CRLF
cQuery+= "CT2_CLVLDB,CT2_CLVLCR,CT2_VALOR,CT2_HIST," + CRLF
cQuery+= "CT2_SEQLAN,CT2_EMPORI,CT2_FILORI,CT2_SEQHIS,R_E_C_N_O_ " + CRLF
cQuery+=" FROM "+ RetSqlName("CT2") + CRLF
cQuery+=" WHERE" + CRLF
If Empty(__aCTBA420[06]) //filtro da filial
	If !Empty(__aCTBA420[05])
		Aadd(aErro,STR0008)//'Inconsistência na Filial de/até.'
		lRet:=.F.
	Else
		cQuery+=" CT2_FILIAL >=''"  + CRLF //colocada para iniciar o 'AND'
	Endif
Else
	cQuery+=" CT2_FILIAL >='"+xFilial("CT2",__aCTBA420[05])+"'" + CRLF
	cQuery+=" AND CT2_FILIAL <='"+xFilial("CT2",__aCTBA420[06])+"'" + CRLF
Endif
If Empty(__aCTBA420[02]) //filtro da data
	If !Empty(__aCTBA420[01])
		Aadd(aErro,STR0009)//'Inconsistencia na Data de/até.'
		lRet:=.F.
	Endif
Else
	cQuery+=" AND" + CRLF
	cQuery+=" CT2_DATA BETWEEN'"+DtoS(__aCTBA420[01])+"'" + CRLF
	cQuery+=" AND '"+DTOS(__aCTBA420[02])+"'" + CRLF
Endif
If Empty(__aCTBA420[08])//filtro da conta contabil
	If !Empty(__aCTBA420[07])
		Aadd(aErro,STR0010)//'Inconsistência na Conta contábil de/até.'
		lRet:=.F.
	Endif
Else
	cQuery+=" AND" + CRLF
	cQuery+=" ((CT2_DEBITO >='"+__aCTBA420[07]+"'" + CRLF
	cQuery+=" AND CT2_DEBITO <='"+__aCTBA420[08]+"')" + CRLF
	cQuery+=" OR" + CRLF
	cQuery+=" (CT2_CREDIT >='"+__aCTBA420[07]+"'" + CRLF
	cQuery+=" AND CT2_CREDIT <='"+__aCTBA420[08]+"'))" + CRLF
Endif
If Empty(__aCTBA420[10])//filtro do centro de custo
	If !Empty(__aCTBA420[09])
		Aadd(aErro,STR0011)//'Inconsistência no Centro de Custo de/até.'
		lRet:=.F.
	Endif
Else
	cQuery+=" AND" + CRLF
	cQuery+=" ((CT2_CCD >='"+__aCTBA420[09]+"'" + CRLF
	cQuery+=" AND CT2_CCD <='"+__aCTBA420[10]+"')" + CRLF
	cQuery+=" OR" + CRLF
	cQuery+=" (CT2_CCC >='"+__aCTBA420[09]+"'" + CRLF
	cQuery+=" AND CT2_CCC <='"+__aCTBA420[10]+"'))" + CRLF
Endif
If Empty(__aCTBA420[12])//filtro do Item Contabil
	If !Empty(__aCTBA420[11])
		Aadd(aErro,STR0012)//'Inconsistência no Item Contábil de/até.'
		lRet:=.F.
	Endif
Else
	cQuery+=" AND" + CRLF
	cQuery+=" ((CT2_ITEMD >='"+__aCTBA420[11]+"'" + CRLF
	cQuery+=" AND CT2_ITEMD <='"+__aCTBA420[12]+"')" + CRLF
	cQuery+=" OR" + CRLF
	cQuery+=" (CT2_ITEMC >='"+__aCTBA420[11]+"'" + CRLF
	cQuery+=" AND CT2_ITEMC <='"+__aCTBA420[12]+"'))" + CRLF
Endif
If Empty(__aCTBA420[14])//filtro da Classe de Valor
	If !Empty(__aCTBA420[13])
		Aadd(aErro,STR0013)//'Inconsistência na Classe de Valor de/até.'
		lRet:=.F.
	Endif
Else
	cQuery+=" AND" + CRLF
	cQuery+=" ((CT2_CLVLDB >='"+__aCTBA420[13]+"'" + CRLF
	cQuery+=" AND CT2_CLVLDB <='"+__aCTBA420[14]+"')" + CRLF
	cQuery+=" OR" + CRLF
	cQuery+=" (CT2_CLVLCR >='"+__aCTBA420[13]+"'" + CRLF
	cQuery+=" AND CT2_CLVLCR <='"+__aCTBA420[14]+"'))" + CRLF
Endif
If Empty (__aCTBA420[04])
	Aadd(aErro,STR0014)//'Tipo de Saldo vazio.'
	lRet:=.F.
Else
	cQuery+=" AND" + CRLF
	cQuery+=" CT2_TPSALD ='"+__aCTBA420[04]+"'" + CRLF
Endif
cQuery+=" AND (CT2_DC='1' OR CT2_DC='2' OR CT2_DC='3')"  + CRLF // garanto que so virao credito/debito e partida dobrada.
//outras entidades
If  aEntidades[1][1]// se não tiver a entidade 05, as outras nao existirao
	For nX:=1 to Len(aEntidades)
		If aEntidades[nX][1]
			If Empty(&(aEntidades[nX][5]))
				If !Empty(&(aEntidades[nX][4]))
					Aadd(aErro,STR0015+" "+StrZero(nx+4,2)+'.')//'Inconsistência na Entidade contábil'
					lRet:=.F.
					Exit
				Endif
			Else
				cQuery+=" AND" + CRLF
				cQuery+=" ((CT2_EC"+StrZero(nx+4,2)+"DB >='"+&(aEntidades[nX][4])+"'" + CRLF
				cQuery+=" AND CT2_EC"+StrZero(nx+4,2)+"DB <='"+&(aEntidades[nX][5])+"')" + CRLF
				cQuery+=" OR" + CRLF
				cQuery+=" (CT2_EC"+StrZero(nx+4,2)+"CR >='"+&(aEntidades[nX][4])+"'" + CRLF
				cQuery+=" AND CT2_EC"+StrZero(nx+4,2)+"CR <='"+&(aEntidades[nX][5])+"'))" + CRLF
			Endif
		Else
			Exit
		Endif
	Next
Endif

If lCTB420QRY
	cQryPe:= ExecBlock("CTB420QRY",.F.,.F.)
	cQuery+= cQryPe + CRLF
EndIf

cQuery+=" AND D_E_L_E_T_ <> '*'" + CRLF
If Empty (__aCTBA420[15])//tipo de arquivo
	Aadd(aErro,STR0016)//'Local de gravação do arquivo TXT não informado.'
	lRet:=.F.
Endif
If !lRet
	cErro:=STR0017+" " 
	For nX:=1 to Len(aErro)
		cErro+=CRLF+aErro[nX]
	Next
	cErro+=CRLF+STR0018//'Verifique as ocorrências e tente novamente.'
	Help(,,'CTB420IN',,cErro,1,0)
Else
	cAlias:=GetNextAlias()
	If Select(cAlias)>0
		(cAlias)->(dbCloseArea())
	Endif
	cQuery:=ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN" , TCGenQry(,,cQuery), cAlias, .T., .T.)
	lRet:=Ctb420Txt(cAlias,__aCTBA420[03],__aCTBA420[15],aEntidades)
	(cAlias)->(dbCloseArea())
Endif

RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Ctb420Hist(cFilCT2,dData,cLote,cSbLote,cDoc,cSeqLan,cTpSaldo,cEmpOri,cFilOri,cMoeda,cSeqHist)
Funcao que agrupa o historico dos lançamentos da tabela CT2

@param cFilCT2  Filial 
@param dData  Data do lançamento contabil
@param cLote  Lote do lançamento
@param cSbLote  Sub Lote do lançamento
@param cDoc  Numero do documento do lançamento contábil
@param cSeqLan  Sequencia do lançamento 
@param cTpSaldo Tipo do lancamento contábil
@param cEmpOri Empresa original do lançamento
@param cFilOri Filial original do lançamento
@param cMoeda Moeda do lançamento contábil 
@param cSeqHist Sequencia do histórico do lançamento contábil
@return cHist Retorna o histórico completo do lançamento contábil

@author Jandir Deodato
@since 03/01/2013
@version MP11.80 
/*/
//-------------------------------------------------------------------
Function Ctb420Hist(cFilCT2,dData,cLote,cSbLote,cDoc,cSeqLan,cTpSaldo,cEmpOri,cFilOri,cMoeda,cSeqHist)
Local aArea:=GetArea()
Local aAreaCT2:={}
Local cHist:=''
Default cFilCT2:=CriaVar("CT2_FILIAL")
Default cEmpOri:=CriaVar("CT2_EMPORI")
Default cFilOri:=CriaVar("CT2_FILORI")
Default cMoeda:="01"

dbSelectArea("CT2")
aAreaCT2:=CT2->(GetArea())
CT2->(dbSetOrder(10))//CT2_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_SEQLAN+CT2_EMPORI+CT2_FILORI+CT2_MOEDLC+CT2_SEQHIS
If CT2->(dbSeek(cFilCT2+DToS(dData)+cLote+cSbLote+cDoc+cSeqLan+cEmpOri+cFilOri+cMoeda+cSeqHist))
	cHist:=RTrim(CT2->CT2_HIST)
	If CT2->CT2_MOEDLC=="01" //somente o histórico da moeda 01 e concatenado
		CT2->(DbSkip())
		While CT2->(!EOF()) .and. cFilCT2==CT2->CT2_FILIAL .and. dData == CT2->CT2_DATA .AND. cLote == CT2->CT2_LOTE .And. cSbLote == CT2->CT2_SBLOTE;
				.and. cDoc==CT2->CT2_DOC .and. cTpSaldo==CT2->CT2_TPSALD .and. cFilOri==CT2->CT2_FILORI .and. cEmpOri==CT2->CT2_EMPORI .and. CT2->CT2_DC=="4"
			cHist+=" " + RTrim(CT2->CT2_HIST)
			CT2->(DbSkip())
		Enddo
	Endif
Endif		

RestArea(aAreaCT2)
RestArea(aArea)
Return cHist

//-------------------------------------------------------------------
/*/{Protheus.doc} CTB420Txt
Funcao de geracao do arquivo txt para exportacao

@param cAlias Alias que sera utilizado para a exportacao txt
@param nOpc  Opcao de geracao - 1 - Movimentos contabeis, 2 - Saldos contabeis
@param cFileTxt - diretorio do arquivo Txt que sera gravado
@param aEntidades - Array com as entidades contabeis
@param lGerPlan, Se é exportação de saldo com visão gerencial
@param cFilSaldo, Filial do saldo contábil para exibir no arquivo de exportação com visão gerencial
@return lRet boleano Determina se a operacao foi realizada com sucesso

@author Jandir Deodato
@since 03/01/2013
@version MP11.80 
/*/
//-------------------------------------------------------------------
Function CTB420Txt(cAlias,nOpc,cFilePath,aEntidades,lGerPlan, cFilSaldo)
Local cLinha:=""
Local cHist:=''
Local cFilCT2
Local dData
Local dDtHistIn
Local dDtHistFi
Local cLote
Local cSbLote
Local cDoc
Local cSeqLan
Local cSeqHist
Local cEmpOri
Local cFilori
Local cFileTxt:=''
Local cMoeda
Local cTpSaldo
Local lRet	:=.T.
Local lPDobrada:=.F.//verifica se é partida dobrada, e o lançamento deve ser gerado duas vezes
Local nHandle:= -1
Local aArea:=GetArea()
Local aAreacAlias :=(cAlias)->(GetArea())
Local nX:=0
local lCubo:=Iif(FindFunction('CTBisCUBE'),CTBisCube(),.F.)
Local cSeparador := Iif( Upper(Alltrim(TCSrvType()))== "LINUX", "/" , "\")
Local lTemSaldo := .F.
Local lCTB420TRS:= ExistBlock("CTB420TRS")
Local lSldZerado := .T.
Default nOpc  :=1
Default lGerPlan := .F.
Default cFilSaldo := ""

If Select(cAlias)>0
	lSldZerado := Iif( __aCTBA420[17] == 1, .T., .F. )

	If Right(cFilePath,1)== cSeparador
		cFilePath := left(cFilePath ,len(cFilePath)-1)
	EndIf
	nX:=AT(cSeparador,cFilePath) //caso venha diretorio arquivo, tento gravar o diretorio 
	cFileTxt:=cFilePath
	If nX > 0
		 While nX > 0
			cFileTxt:=SubStr(cFileTxt,nX+1)
			nX:=AT(cSeparador,cFileTxt) 
		Enddo
		cFilePath:=SubStr(cFilePath,1,(len(cFilePath)-Len(cFiletxt))-1)
		If !ExistDir(cFilePath)
			If makeDir(cFilePath)==0
				cFileTxt:=cFilePath+cSeparador+cFileTxt
			Else
				Help(,,'CTB420ERRDIR',,STR0020 + STR(FERROR()),1,0)//"O Arquivo não foi criado:"
				lRet:=.F.
			Endif
		Else
			cFileTxt:=cFilePath+cSeparador+cFileTxt
		EndIf
	Endif
	If lREt
		nHandle := FCreate(cFileTxt)
		If nHandle >0
			(cAlias)->(dbGoTop())
			If (cAlias)->(!BOF()) .AND. (cAlias)->(!EOF())
				If nOpc==2//saldos, chumbando historico
					dDtHistIn:=Iif(Empty(__aCTBA420[01]),FirstDay(dDatabase),__aCTBA420[01])
					dDtHistFi:=Iif(Empty(__aCTBA420[02]),LastDay(dDatabase),__aCTBA420[02])
					If lGerPlan
						cHist:=STR0023+" " + StrZero(Day(dDtHistIn),2)+'/'+StrZero(Month(dDtHistIn),2)+'/'+cValToChar(Year(dDtHistIn))+" " //"Saldo do período de"
						cHist+=STR0024+" " + StrZero(Day(dDtHistFi),2)+'/'+StrZero(Month(dDtHistFi),2)+'/'+cValToChar(Year(dDtHistFi))//'até'
					Else
						cHist+=STR0033+ " " + StrZero(Day(dDtHistFi),2)+'/'+StrZero(Month(dDtHistFi),2)+'/'+cValToChar(Year(dDtHistFi))//'Saldo do período até'
					Endif
					cHist:=Padr(cHist,250)
				Endif
				
				While (cAlias)->(!EOF())
				    If lCTB420TRS  
						ExecBlock ("CTB420TRS",.F.,.F.,{(cAlias)-> (R_E_C_N_O_)})
					EndIf
					cLinha:=Padr(cEmpAnt,2)//Empresa 
					If lGerPlan					
						If Empty(cFilSaldo)
							//Se for exportação, com visão gerencial, de várias filiais, considera a filial corrente
							cLinha+=Padr(cFilAnt,12)
						Else
							//Se for exportação, com visão gerencial, de uma única filial, considera a filial informada 
							cLinha+=Padr(cFilSaldo,12)
						Endif
					Else
						cFilCT2:=(cAlias)->(FILIAL)
						cLinha+=Padr(cFilCT2,12)
					Endif
					
					If nOpc == 1//movimentos contábeis
						dData:=StoD((cAlias)->(DATA))
						cLote:=(cAlias)->(LOTE)
						cSbLote:=(cAlias)->(SBLOTE)
						cDoc:=(cAlias)->(DOC)
						cSeqLan:=(cAlias)->(CT2_SEQLAN)
						cEmpOri:=(cAlias)->(CT2_EMPORI)
						cFilOri:=(cAlias)->(CT2_FILORI)
					Else//saldos contábeis
						If !lSldZerado //Se não for mostrar saldos zerados
							If lGerPlan
								IF 	(cAlias)->SALDOATU == 0 //nao exportar linhas zeradas.
									(cAlias)->(DbSkip())
									Loop
								Endif
							Else
								IF 	(cAlias)->ATUSLD == 0 //nao exportar linhas zeradas.
									(cAlias)->(DbSkip())
									Loop
								Endif
							Endif
						Endif
						dData:=(Iif(!Empty(__aCTBA420[02]),__aCTBA420[02],LastDay(dDataBase)))
						cLote:='000001'
						cSbLote:='001'
						cDoc:=(Iif(Empty(cDoc),'000001',Soma1(cDoc)))
					Endif
					cLinha+=StrZero(Day(dData),2)+'/'+StrZero(Month(dData),2)+'/'+cValToChar(Year(dData))//garantindo o formato correto, sem dependender do set date
					cLInha+=Padr(cLote,6)
					cLinha+=Padr(cSbLote,3)
					cLinha+=PadR(cDoc,6)
					cMoeda:=Iif(lGerPlan, "01",(cAlias)->(MOEDA))
					cLinha+=PadR(cMoeda,2)
					
					If nOpc==1//movimentos contábeis
						If AllTrim((cAlias)->(CT2_DC))=="1" .Or.(AllTrim((cAlias)->(CT2_DC))=="3" .and. !lPDobrada)//débito ou partida dobrada que ainda nao dobrou
							cLinha+="DB"
							cTpSaldo:=(cAlias)->(TPSALDO)
							cLinha+=PadR(cTpSaldo,1)
							cLinha+=PadR((cAlias)->(CT2_DEBITO),70)
							cLinha+=PadR((cAlias)->(CT2_CCD),20)
							cLinha+=PadR((cAlias)->(CT2_ITEMD),20)
							cLinha+=PadR((cAlias)->(CT2_CLVLDB),20)
							cLinha+=PADL(Transform((cAlias)->(CT2_VALOR),"@E 99999999999999.99"),17)
							For nX:=1 to Len(aEntidades)
								If aEntidades[nX][1]
									cLinha+=Padr((cAlias)->&("CT2_EC"+StrZero(nx+4,2)+"DB"),20)
								Else
									cLinha+=SPACE(20)
								Endif
							Next
						ElseIF AllTrim ((cAlias)->(CT2_DC))=="2".Or.(AllTrim((cAlias)->(CT2_DC))=="3" .and. lPDobrada)//Credito ou pardida dobrada que vai dobrar
							cLinha+="CR"
							cTpSaldo:=(cAlias)->(TPSALDO)
							cLinha+=PadR(cTpSaldo,1)
							cLinha+=PadR((cAlias)->(CT2_CREDIT),70)
							cLinha+=PadR((cAlias)->(CT2_CCC),20)
							cLinha+=PadR((cAlias)->(CT2_ITEMC),20)
							cLinha+=PadR((cAlias)->(CT2_CLVLCR),20)
							cLinha+=PADL(Transform((cAlias)->(CT2_VALOR),"@E 99999999999999.99"),17)
							For nX:=1 to Len(aEntidades)
								If aEntidades[nX][1]
									cLinha+=Padr((cAlias)->&("CT2_EC"+StrZero(nx+4,2)+"CR"),20)
								Else
									cLinha+=SPACE(20)
								Endif
							Next
						Endif
						cSeqHist:=(cAlias)->(CT2_SEQHIS)
						IF !lPDobrada
							cHist:=Ctb420Hist(cFilCT2,dData,cLote,cSbLote,cDoc,cSeqLan,cTpSaldo,cEmpOri,cFilOri,cMoeda,cSeqHist)//Não vou usar TRB. Construindo função genérica para concatenar o Historico.
						Endif
						cLinha+=Padr(cHist,250)
						IF AllTrim((cAlias)->(CT2_DC))=="3" //é partida dobrada
							If	lPDobrada // já passou uma vez, pode mudar o registro
								lPDobrada:=.F.
								(cAlias)->(dbSkip())
							Else//ainda nao passou, deve dobrar o registro
								lPDobrada:=.T.
							Endif
						Else
							(cAlias)->(DbSkip())
						Endif
					Else//exportação de saldos contábeis
						If lGerPlan 
							If (cAlias)->SALDOATU > 0
								cLinha+="CR"
							ElseIF (cAlias)->SALDOATU <= 0
								cLinha+="DB"
							Endif
							cLinha+=Padr(__aCTBA420[4],1)
							cLinha+=Padr((cAlias)->CONTA,70)
							cLinha+=Space(20)
							cLinha+=Space(20)
							cLinha+=Space(20)
							cLinha+=PADL(Transform(ABS((cAlias)->(SALDOATU)),"@E 99999999999999.99"),17)						
						Else
							If (cAlias)->ATUSLD > 0
								cLinha+="CR"
							ElseIF (cAlias)->ATUSLD <= 0
								cLinha+="DB"
							Endif
							cLinha+=Padr((cAlias)->TPSALDO,1)
							cLinha+=Padr((cAlias)->CONTA,70)
							cLinha+=Padr((cAlias)->CUSTO,20)
							cLinha+=Padr((cAlias)->ITEM,20)
							cLinha+=Padr((cAlias)->CLVL,20)
							cLinha+=PADL(Transform(ABS((cAlias)->(ATUSLD)),"@E 99999999999999.99"),17)							
						Endif																		
						//se o cubo nao estiver ligado, nao ira gerar informacoes das contas adicionais				
						If lCubo .AND. !lGerPlan
							cLinha+=Padr((cAlias)->(ENT05),20)
							cLinha+=Padr((cAlias)->(ENT06),20)
							cLinha+=Padr((cAlias)->(ENT07),20)
							cLinha+=Padr((cAlias)->(ENT08),20)
							cLinha+=Padr((cAlias)->(ENT09),20)
						Else
							cLinha+=Space(20)//ent05
							cLinha+=Space(20)//ent06
							cLinha+=Space(20)//ent07
							cLinha+=Space(20)//ent08
							cLinha+=Space(20)//ent09
						Endif
						
						cLinha+=Padr(cHist, 250)
						(cAlias)->(DbSkip())
					Endif
					
					lTemSaldo := .T.
					FWrite(nHandle, cLinha+CRLF)
				EndDo
				Fclose(nHandle)
			Else
				 Help(,,'CTB420TXT1',,STR0019,1,0)//"Não foram encontrados registros com os parâmetros informados."
				 lRet:=.F.
				 Fclose(nHandle)
			Endif
		Else
			Help(,,'CTB420ERRTXT',,STR0020 + STR(FERROR()),1,0)//"O Arquivo não foi criado:"
			lRet:=.F.
		Endif
	Endif
Else
	Help(,,'CTB420TXT2',,STR0021,1,0)//"Problemas na abertura da tabela de exportação Txt."
	lRet:=.F.
Endif

If !lTemSaldo .AND. lGerPlan .AND. nOpc==2
	Help(,,'CTB420TXT3',,OemToAnsi(STR0040),1,0) //'O saldo das contas informadas está zerado ou não existe.'
	lRet:=.F.
Endif

RestArea(aAreacAlias)
RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} AjustaSX1
Ajuste de perguntas para novas entidades contábeis

@author Jandir Deodato
@since 03/01/2013
@version MP11.80
@param cPerg, Pergunte a ser analisada 
/*/
//-------------------------------------------------------------------
Static Function AjustaSX1(cPerg)
	Local aAreaSX1 := SX1->(GetArea())
	Local lApaga := .F.
	
	dbSelectArea("SX1")
	dbSetOrder(1)
	
	If cPerg == "CTBA420"
		//Verifica se tem a pergunta de ordem 17 (se é pergunte antigo com as perguntas de entidades adicionais inclusas)
		If msSeek(PadR(cPerg, 10 ) + "17")
			If SX1->X1_GSC == "G" //Se a pergunta 17 for do tipo get, então é o pergunte antigo com entidades adicionais
				lApaga := .T.
			Endif
		//Se a consulta padrão do campo de filial for a 'SM0', apaga pra recriar com a consulta 'SM0EMP', para considerar 
		//somente as filiais da empresa logada
		ElseIf msSeek(PadR(cPerg, 10 ) + "05")
			If Upper(AllTrim(SX1->X1_F3)) == "SM0"
				lApaga := .T.
			Endif
		EndIf
	ElseIf cPerg == "CTBA420A"
		//Verifica se tem a pergunta de ordem 16 (se é pergunte antigo com as perguntas de entidades adicionais inclusas)
		If msSeek(PadR(cPerg, 10 ) + "16")
			If SX1->X1_GSC == "G" //Se a pergunta 16 for do tipo get, então é o pergunte antigo com entidades adicionais
				lApaga := .T.
			Endif
		//Se a consulta padrão do campo de filial for a 'SM0', apaga pra recriar com a consulta 'SM0EMP', para considerar 
		//somente as filiais da empresa logada
		ElseIf msSeek(PadR(cPerg, 10 ) + "05") 
			If Upper(AllTrim(SX1->X1_F3)) == "SM0"
				lApaga := .T.
			Endif
		EndIf
	ElseIf cPerg == "CTBA420E"
		//Se houver alguma pergunta de entidade adicional, apaga para recriar com base nas entidades atualmente ativas
		If msSeek(PadR(cPerg, 10 ) + "01")
			lApaga := .T.
		Endif
	Endif

	//Apaga o grupo de pergunta para recriar sem as perguntas de novas entidades
	If lApaga
		SX1->(msSeek(cPerg))
		While SX1->(!EOF()) .And. ALLTRIM(SX1->X1_GRUPO) == cPerg
			RecLock("SX1",.F.)
			SX1->(DbDelete())
			SX1->(MsUnlock())
			SX1->(dbSkip())
		EndDo
	Endif
	
	RestArea(aAreaSX1)
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} CTB420CarE(aEntidades)
Verifica se as entidades contábeis existem no sistema

@param aEntidades Array contendo um campo para boleano se a entidade existe
@return Nil

@author Jandir Deodato
@since 03/01/2013
@version MP11.80 
/*/
//-------------------------------------------------------------------
Static Function CTB420CarE(aEntidades)
Local aArea:=GetArea()
Local aAreaCT2:={}

dbSelectArea("CT2")
aAreaCT2:=CT2->(GetArea())
Aadd(aEntidades,{CT2->(FieldPos("CT2_EC05DB"))>0 .AND. CT2->(FieldPos("CT2_EC05CR"))>0,'Ent Cont 5 de:','Ent Cont 5 até:',"",""})
Aadd(aEntidades,{CT2->(FieldPos("CT2_EC06DB"))>0 .AND. CT2->(FieldPos("CT2_EC06CR"))>0,'Ent Cont 6 de:','Ent Cont 6 até:','',''})
Aadd(aEntidades,{CT2->(FieldPos("CT2_EC07DB"))>0 .AND. CT2->(FieldPos("CT2_EC07CR"))>0,'Ent Cont 7 de:','Ent Cont 7 até:','',''}) 
Aadd(aEntidades,{CT2->(FieldPos("CT2_EC08DB"))>0 .AND. CT2->(FieldPos("CT2_EC08CR"))>0,'Ent Cont 8 de:','Ent Cont 8 até:','',''})
Aadd(aEntidades,{CT2->(FieldPos("CT2_EC09DB"))>0 .AND. CT2->(FieldPos("CT2_EC09CR"))>0,'Ent Cont 9 de:','Ent Cont 9 até:','',''})

RestArea(aAreaCT2)
RestArea(aArea)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Ctb420Sald
Funcao de processamento das busca a partir dos dados do pergunte( Exportacao de saldos contabeis).

@author Jandir Deodato
@since 03/01/2013
@version MP11.80 
@param lGerPlan, Se é exportação de saldo com Visão Gerencial
/*/
//-------------------------------------------------------------------
Function Ctb420Sald(lGerPlan, aSelFil)
Local cAlias := ""
Local aRet:={}
Local lRet:=.T.
Local lCubo:=Iif(FindFunction('CTBisCUBE'),CTBisCube(),.F.)
Local cFilSaldo := ""

//Variáveis para a função CTGerplan 
//_________________________________
Local oMeter
Local oText
Local oDlg
Local lEnd
Local cArqTmp := ""
Local aSetOfBook := {}
Local lSldZerado := .T.
Default lGerPlan := .F.
Default aSelFil := {}

//Verifica se é exportação com visão gerencial
If lGerPlan
 
	aSetOfBook := CTBSetOf(__aCTBA420[16])
	
	lSldZerado := Iif( __aCTBA420[17] == 1, .T., .F. )
	
	CTGerPlan(	oMeter, oText, oDlg, @lEnd, @cArqTmp,;
				__aCTBA420[1],__aCTBA420[2],"","",__aCTBA420[7],__aCTBA420[12],;
				__aCTBA420[9],__aCTBA420[10],__aCTBA420[11],__aCTBA420[12],;
				__aCTBA420[13],__aCTBA420[14], "01",;
				__aCTBA420[4],aSetOfBook,Space(2),Space(20),Repl("Z", 20),Space(30);
				,,,,,,,,lSldZerado,,,,,,,,,,,,,,,,,,,,,,.F.,.F.,.F.,"01",,aSelFIl)	
	
	//Se for saldo de uma filial especifica, considera a filial informada no arquivo de exportação
	If Len(aSelFil) = 1 
		cFilSaldo := aSelFil[1]
	Else
		cFilSaldo := ""
	Endif
	
	cAlias:="cArqTmp"
	lRet:=Ctb420Txt(cAlias,__aCTBA420[03],__aCTBA420[15], aEntidades, .T., cFilSaldo)
	(cAlias)->(dbCloseArea())
										
Else

	If lCubo // se utilizar cubo contábil, os saldos serão gerados pela CVX
		aRet:=C420GetCub()
	Else//caso nao use cubo e nao use as entidades contabeis adicionais, o saldo e resgatado das tabelas do padrao
		aRet:=C420GetSld()
	Endif

	lRet:=aREt[1]
	If lRet
		cAlias:=aRet[2]
		lRet:=Ctb420Txt(cAlias,__aCTBA420[03],__aCTBA420[15],aEntidades)
		(cAlias)->(dbCloseArea())
	Endif

Endif
Return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} C420GetSld
Devolve os saldos e movimentos das entidades contábeis (conta, centro de custo, item contábil e classe de valor)

É devolvido um arquivo temporário com os campos:
FILIAL		Filial da Conta
CONTA		Código da conta
CUSTO		Código do centro de custos
ITEM		Código do item contábil
CLVL		Código da classe de valor
ANTSLD		Saldo anterior
CRD			Crédito no período
DEB			Débito no período
MOV			Movimento no período
ATUSLD		Saldo no fim do período
MOEDA		Moeda
TPSALDO	Tipo de Saldo

@return lRet Sucesso ou não
@return cRetAlias	Nome do arquivo temporário
@author Jandir Deodato
@since 03/01/2013
@version MP11.80 
/*/
//-------------------------------------------------------------------------------------
Function C420GetSld()
Local cTabCTI	:=''
Local cTabCT4	:= ""
Local cTabCT3	:= ""
Local cTabCT7	:= ""
Local cQuery	:= ""
Local cRetAlias	:= getNextAlias()

aRet:= CTB420CTI()
If aRet[1]//caso os parametros estejam corretos, segue com as outras queries
	cTabCTI :=aRet[2]
	cTabCT4:=CTB420CT4(cTabCTI)
	cTabCT3:=CTB420CT3(cTabCTI, cTabCT4)
	cTabCT7:=CTB420CT7(cTabCTI, cTabCT4, cTabCT3)
Endif

If aRet[1]
	cQuery:=" SELECT FILIAL,CONTA, CUSTO, ITEM, CLVL, SUM(ATUSLD) ATUSLD,MOEDA,TPSALDO "+CRLF
	cQuery+= " FROM ( " + CRLF
	cQuery += " SELECT CTI.FILIAL,CTI.CONTA, CTI.CUSTO, CTI.ITEM, CTI.CLVL, CTI.ANTSLD, CTI.CRD, CTI.DEB, CTI.MOV, CTI.ATUSLD,CTI.MOEDA,CTI.TPSALDO FROM " + cTabCTI + " CTI" + CRLF
	cQuery += " UNION " + CRLF
	cQuery += " SELECT CT4.FILIAL,CT4.CONTA, CT4.CUSTO, CT4.ITEM, CT4.CLVL, CT4.ANTSLD, CT4.CRD, CT4.DEB, CT4.MOV, CT4.ATUSLD, CT4.MOEDA,CT4.TPSALDO FROM " + cTabCT4 + " CT4" + CRLF
	cQuery += " UNION " + CRLF
	cQuery += " SELECT CT3.FILIAL,CT3.CONTA, CT3.CUSTO, CT3.ITEM, CT3.CLVL, CT3.ANTSLD, CT3.CRD, CT3.DEB, CT3.MOV, CT3.ATUSLD,CT3.MOEDA ,CT3.TPSALDO FROM " + cTabCT3 + " CT3" + CRLF
	cQuery += " UNION " + CRLF
	cQuery += " SELECT CT7.FILIAL,CT7.CONTA, CT7.CUSTO, CT7.ITEM, CT7.CLVL, CT7.ANTSLD, CT7.CRD, CT7.DEB, CT7.MOV, CT7.ATUSLD,CT7.MOEDA,CT7.TPSALDO FROM " + cTabCT7 + " CT7" + CRLF

	cQuery+=" ) TMP WHERE " + CRLF
	If !Empty(__aCTBA420[08])//filtro da conta contabil
		cQuery+=" CONTA >='"+__aCTBA420[07]+"'" + CRLF
		cQuery+="AND CONTA <='"+__aCTBA420[08]+"'AND" + CRLF

	Endif
//--
	If !Empty(__aCTBA420[10])//filtro do centro de custo
		cQuery+=" CUSTO >='"+__aCTBA420[09]+"'" + CRLF
		cQuery+=" AND CUSTO <='"+__aCTBA420[10]+"' AND" + CRLF
	Endif
//---
	If !Empty(__aCTBA420[12])//filtro do Item Contabil
		cQuery+=" ITEM >='"+__aCTBA420[11]+"'" + CRLF
		cQuery+=" AND ITEM <='"+__aCTBA420[12]+"' AND " + CRLF
	Endif
//-----
	If !Empty(__aCTBA420[14])//filtro da Classe de Valor
		cQuery+=" CLVL >='"+__aCTBA420[13]+"'" + CRLF
		cQuery+=" AND CLVL <='"+__aCTBA420[14]+"' AND " + CRLF
	Endif
	cQuery+=" TPSALDO='"+__aCTBA420[04]+"'" + CRLF
	cQuery+=" GROUP BY FILIAL,CONTA, CUSTO, ITEM, CLVL,MOEDA,TPSALDO " 

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cRetAlias, .T., .F.)

	dbSelectArea(cRetAlias)

	If InTransact()//vindo do EAI, transacao ligada, é necessario a gravacao/delecao do top por job
		StartJob( "CTBA420Cop" , GetEnvServer() , .T. , cEmpAnt, cFilAnt,.T.,{cTabCTI,cTabCT4,cTabCT3,cTabCT7},,.T.)
	Else
		CTBA420Cop(,,.F.,{cTabCTI,cTabCT4,cTabCT3,cTabCT7},,.T.)
	Endif
Endif

Return {aRet[1],cRetAlias}

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} CTB420CTI
Devolve os saldos e movimentos das classes de valor

É devolvido um arquivo temporário com os campos:
FILIAL		Filial da Conta
MOEDA 		Moeda do lançamento
TPSALDO		Tipo do Saldo
CONTA		Código da conta
CUSTO		Código do centro de custo
ITEM		Código do item contábil
CLVL		Código da classe de valor
ANTSLD		Saldo anterior
CRD			Crédito no período
DEB			Débito no período
MOV			Movimento no período
ATUSLD		Saldo no fim do período
MOEDA 		Moeda do Movimento

@return cTabCTI	Nome do arquivo temporário
@author Jandir Deodato
@since 03/01/2013
@version MP11.80
/*/
//-------------------------------------------------------------------------------------
Static Function CTB420CTI()
Local cQuery	:= ""
Local cTabCTI	:=CriaTrab(,.F.)
Local dDataIni	:= Iif(!Empty(__aCTBA420[01]),__aCTBA420[01],FirstDay(dDataBase))
Local dDataFim	:= Iif(!Empty(__aCTBA420[02]),__aCTBA420[02],LastDay(dDataBase))
Local lRet:=.T.
Local nX:=0
Local aErro:={}
Local cErro:=''

cQuery := " SELECT	CTI.CTI_CONTA  CONTA," + CRLF
cQuery += "			CTI.CTI_CUSTO  CUSTO," + CRLF
cQuery += "			CTI.CTI_ITEM  ITEM," + CRLF
cQuery += "			CTI.CTI_CLVL  CLVL," + CRLF
cQuery += "			CTI.CTI_FILIAL FILIAL," + CRLF
cQuery += "			CTI.CTI_MOEDA  MOEDA," + CRLF
cQuery += "			CTI.CTI_TPSALD  TPSALDO," + CRLF
cQuery += "			coalesce(t1.ANTCRD - t1.ANTDEB, 0)  ANTSLD," + CRLF
cQuery += "			CTI.CTI_ATUCRD - coalesce(t1.ANTCRD, 0)  CRD," + CRLF
cQuery += "			CTI.CTI_ATUDEB - coalesce(t1.ANTDEB, 0)  DEB," + CRLF
cQuery += "			CTI.CTI_ATUCRD - CTI.CTI_ATUDEB - coalesce(t1.ANTCRD - t1.ANTDEB, 0)  MOV," + CRLF
cQuery += "			CTI.CTI_ATUCRD - CTI.CTI_ATUDEB  ATUSLD " + CRLF
cQuery += " FROM " + retSqlName("CTI") + " CTI" + CRLF
cQuery += " LEFT JOIN (" + CRLF
cQuery += "	SELECT	CTI.CTI_CONTA  CONTA," + CRLF
cQuery += "			CTI.CTI_CUSTO  CUSTO," + CRLF
cQuery += "			CTI.CTI_ITEM  ITEM," + CRLF
cQuery += "			CTI.CTI_FILIAL FILIAL," + CRLF
cQuery += "			CTI.CTI_CLVL  CLVL," + CRLF
cQuery += "			CTI.CTI_TPSALD  TPSALDO," + CRLF
cQuery += "			CTI.CTI_ATUDEB  ANTDEB," + CRLF
cQuery += "			CTI.CTI_ATUCRD  ANTCRD,CTI.CTI_MOEDA  MOEDA" + CRLF
cQuery += "	FROM " + retSqlName("CTI") + " CTI					" + CRLF
cQuery += "	WHERE	" + CRLF
If Empty (__aCTBA420[04])
	Aadd(aErro,STR0014)//'Tipo de Saldo vazio.'
	lRet:=.F.
Else
	cQuery+=" CTI.CTI_TPSALD ='"+__aCTBA420[04]+"' AND " + CRLF
Endif

If Empty(__aCTBA420[06])//filtro de filial
	If !Empty (__aCTBA420[05])
		Aadd(aErro,STR0008)//'Inconsistência na Filial de/até.'
		lRet:=.F.
	Endif
Else
	cQuery += "			CTI.CTI_FILIAL >= '" + xFilial("CTI",__aCTBA420[05]) + "' and" + CRLF
	cQuery += "			CTI.CTI_FILIAL <= '" + xFilial("CTI",__aCTBA420[06]) + "' and" + CRLF
Endif
If Empty(__aCTBA420[08])//filtro da conta contabil
	If !Empty(__aCTBA420[07])
		Aadd(aErro,STR0010)//'Inconsistência na Conta contábil de/até.'
		lRet:=.F.
	Endif
Endif
//--
If Empty(__aCTBA420[10])//filtro do centro de custo
	If !Empty(__aCTBA420[09])
		Aadd(aErro,STR0011)//'Inconsistência no Centro de Custo de/até.'
		lRet:=.F.
	Endif
Endif
//---
If Empty(__aCTBA420[12])//filtro do Item Contabil
	If !Empty(__aCTBA420[11])
		Aadd(aErro,STR0012)//'Inconsistência no Item Contábil de/até.'
		lRet:=.F.
	Endif
Endif
//-----
If Empty(__aCTBA420[14])//filtro da Classe de Valor
	If !Empty(__aCTBA420[13])
		Aadd(aErro,STR0013)//'Inconsistência na Classe de Valor de/até.'
		lRet:=.F.
	Endif
Endif
//--
cQuery += "			CTI.D_E_L_E_T_ <> '*' and" + CRLF
cQuery += "			CTI.CTI_DATA = (" + CRLF
cQuery += "								SELECT	MAX(CTI2.CTI_DATA)" + CRLF
cQuery += "										FROM	" + retSqlName("CTI") + " CTI2" + CRLF
cQuery += "										WHERE	CTI2.CTI_CONTA = CTI.CTI_CONTA and" + CRLF
cQuery += "												CTI2.CTI_CUSTO = CTI.CTI_CUSTO and" + CRLF
cQuery += "												CTI2.CTI_ITEM = CTI.CTI_ITEM and" + CRLF
cQuery += "												CTI2.CTI_CLVL = CTI.CTI_CLVL and" + CRLF
cQuery += "												CTI2.CTI_TPSALD = CTI.CTI_TPSALD and" + CRLF
cQuery += "												CTI2.CTI_FILIAL =CTI.CTI_FILIAL and" + CRLF
cQuery += "												CTI2.CTI_MOEDA =CTI.CTI_MOEDA and" + CRLF
cQuery += "												CTI2.D_E_L_E_T_ <> '*' and" + CRLF
cQuery += "												CTI2.CTI_DATA < '" + dToS(dDataIni) + "'" + CRLF
cQuery += "							)" + CRLF
cQuery += " ) t1 on	t1.CONTA = CTI.CTI_CONTA and" + CRLF
cQuery += "		t1.CUSTO = CTI.CTI_CUSTO and" + CRLF
cQuery += "		t1.ITEM = CTI.CTI_ITEM and" + CRLF
cQuery += "		t1.CLVL = CTI.CTI_CLVL AND " + CRLF
cQuery += "		t1.MOEDA = CTI.CTI_MOEDA AND " + CRLF
cQuery += "		t1.FILIAL = CTI.CTI_FILIAL AND " + CRLF
cQuery += "		t1.TPSALDO = CTI.CTI_TPSALD  " + CRLF
cQuery += " WHERE	" + CRLF
cQuery+=" CTI.CTI_TPSALD ='"+__aCTBA420[04]+"' AND " + CRLF
If !Empty(__aCTBA420[06])//filtro de filial
	cQuery += "			CTI.CTI_FILIAL >= '" + xFilial("CTI",__aCTBA420[05]) + "' and" + CRLF
	cQuery += "			CTI.CTI_FILIAL <= '" + xFilial("CTI",__aCTBA420[06]) + "' and" + CRLF
Endif

cQuery += "			CTI.D_E_L_E_T_ <> '*' and" + CRLF
cQuery += "			CTI.CTI_DATA = (" + CRLF
cQuery += "							SELECT	MAX(CTI2.CTI_DATA)" + CRLF
cQuery += "									FROM	" + retSqlName("CTI") + " CTI2" + CRLF
cQuery += "									WHERE	CTI2.CTI_CONTA = CTI.CTI_CONTA and" + CRLF
cQuery += "											CTI2.CTI_CUSTO = CTI.CTI_CUSTO and" + CRLF
cQuery += "											CTI2.CTI_ITEM = CTI.CTI_ITEM and" + CRLF
cQuery += "											CTI2.CTI_CLVL = CTI.CTI_CLVL and" + CRLF
cQuery += "											CTI2.CTI_TPSALD = CTI.CTI_TPSALD and" + CRLF
cQuery += "											CTI2.CTI_FILIAL = CTI.CTI_FILIAL and" + CRLF
cQuery += "											CTI2.CTI_MOEDA = CTI.CTI_MOEDA and" + CRLF
cQuery += "											CTI2.D_E_L_E_T_ <> '*' and" + CRLF
cQuery += "											CTI2.CTI_DATA <= '" +  dTos(dDataFim)+ "'" + CRLF
cQuery += "						)" + CRLF
If Empty (__aCTBA420[15])//tipo de arquivo
	Aadd(aErro,STR0016)//'Local de gravação do arquivo TXT não informado.'
	lRet:=.F.
Endif
If !lRet
	cErro:=STR0017+" "
	For nX:=1 to Len(aErro)
		cErro+=CRLF+aErro[nX]
	Next
	cErro+=CRLF+STR0018//'Verifique as ocorrências e tente novamente.'
	Help(,,'CTB420CTI',,cErro,1,0)
Else
	cQuery := ChangeQuery(cQuery)
	If InTransact()//vindo pelo EAI, e necessario gravar por job
		StartJob( "CTBA420Cop" , GetEnvServer() , .T. , cEmpAnt, cFilAnt,.T.,{cTabCTI},cquery)
	Else
		CTBA420Cop(, ,.F.,{cTabCTI},cquery)
	Endif

Endif

Return {lRet,cTabCTI}

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} CTB420CT4
Devolve os saldos e movimentos dos itens contábeis

É devolvido um arquivo temporário com os campos:
FILIAL		Filial
MOEDA		Moeda
TPSALDO	Tipo do Saldo
CONTA		Código da conta
CUSTO		Código do centro de custo
ITEM		Código do item contábil
CLVL		Em branco
ANTSLD		Saldo anterior
CRD			Crédito no período
DEB			Débito no período
MOV			Movimento no período
ATUSLD		Saldo no fim do período

@param cTabCTI	Arquivo temporário com os saldos das entidades contábeis até o nível de classe de valor
@return cTabCT4	Nome do arquivo temporário
@author Jandir Deodato
@since 03/01/2013
@version MP11.80
/*/
//-------------------------------------------------------------------------------------
Static Function CTB420CT4(cTabCTI)
local cQuery	:= ""
Local cTabCT4	:= CriaTrab(,.F.)
Local dDataIni	:= Iif(!Empty(__aCTBA420[01]),__aCTBA420[01],FirstDay(dDataBase))
Local dDataFim	:= Iif(!Empty(__aCTBA420[02]),__aCTBA420[02],LastDay(dDataBase))

cQuery := " SELECT	CT4.CT4_CONTA  CONTA," + CRLF
cQuery += " 		CT4.CT4_CUSTO  CUSTO," + CRLF
cQuery += " 		CT4.CT4_ITEM  ITEM," + CRLF
cQuery += "			CT4.CT4_FILIAL  FILIAL," + CRLF
cQuery += "			CT4.CT4_MOEDA  MOEDA," + CRLF
cQuery += "			CT4.CT4_TPSALD  TPSALDO," + CRLF
cQuery += " 		'" + space( TamSX3("CTI_CLVL")[1] ) + "'  CLVL," + CRLF
cQuery += " 		coalesce(t1.ANTCRD - t1.ANTDEB, 0) - coalesce(tCTI.ANTSLD,0)  ANTSLD," + CRLF
cQuery += " 		CT4.CT4_ATUCRD - coalesce(t1.ANTCRD, 0) - coalesce(tCTI.CRD,0)  CRD," + CRLF
cQuery += " 		CT4.CT4_ATUDEB - coalesce(t1.ANTDEB, 0) - coalesce(tCTI.DEB,0)  DEB," + CRLF
cQuery += " 		CT4.CT4_ATUCRD - CT4.CT4_ATUDEB - coalesce(t1.ANTCRD - t1.ANTDEB, 0) - coalesce(tCTI.MOV,0)  MOV," + CRLF
cQuery += " 		CT4.CT4_ATUCRD - CT4.CT4_ATUDEB - coalesce(tCTI.ATUSLD,0)  ATUSLD" + CRLF
cQuery += " FROM " + retSqlName("CT4") + " CT4" + CRLF
cQuery += " LEFT JOIN (" + CRLF
cQuery += " 	SELECT	TMPAUX.CONTA," + CRLF
cQuery += " 			TMPAUX.CUSTO," + CRLF
cQuery += " 			TMPAUX.ITEM," + CRLF
cQuery += " 			TMPAUX.MOEDA," + CRLF
cQuery += " 			TMPAUX.FILIAL," + CRLF
cQuery += " 			TMPAUX.TPSALDO," + CRLF
cQuery += " 			SUM(TMPAUX.ANTSLD)  ANTSLD," + CRLF
cQuery += " 			SUM(TMPAUX.CRD)  CRD," + CRLF
cQuery += " 			SUM(TMPAUX.DEB)  DEB," + CRLF
cQuery += " 			SUM(TMPAUX.MOV)  MOV," + CRLF
cQuery += " 			SUM(TMPAUX.ATUSLD)  ATUSLD" + CRLF
cQuery += " 	FROM " + cTabCTI + " TMPAUX" + CRLF
cQuery += " 	GROUP BY	TMPAUX.FILIAL," + CRLF
cQuery += " 				TMPAUX.CONTA," + CRLF
cQuery += " 				TMPAUX.CUSTO," + CRLF
cQuery += " 				TMPAUX.ITEM," + CRLF
cQuery += " 				TMPAUX.MOEDA," + CRLF
cQuery += " 				TMPAUX.TPSALDO" + CRLF
cQuery += " ) tCTI on tCTI.CONTA = CT4.CT4_CONTA and" + CRLF
cQuery += " 			tCTI.CUSTO = CT4.CT4_CUSTO and" + CRLF
cQuery += " 			tCTI.MOEDA = CT4.CT4_MOEDA and" + CRLF
cQuery += " 			tCTI.FILIAL = CT4.CT4_FILIAL and" + CRLF
cQuery += " 			tCTI.MOEDA = CT4.CT4_MOEDA and" + CRLF
cQuery += " 			tCTI.TPSALDO = CT4.CT4_TPSALD" + CRLF
cQuery += " LEFT JOIN (" + CRLF
cQuery += " 	SELECT	CT4.CT4_CONTA  CONTA," + CRLF
cQuery += " 			CT4.CT4_CUSTO  CUSTO," + CRLF
cQuery += " 			CT4.CT4_ITEM  ITEM," + CRLF
cQuery += " 			CT4.CT4_FILIAL  FILIAL," + CRLF
cQuery += " 			CT4.CT4_TPSALD  TPSALDO," + CRLF
cQuery += " 			CT4.CT4_MOEDA  MOEDA," + CRLF
cQuery += " 			CT4.CT4_ATUCRD  ANTCRD," + CRLF
cQuery += " 			CT4.CT4_ATUDEB  ANTDEB" + CRLF
cQuery += " 	FROM " + retSqlName("CT4") + " CT4" + CRLF
cQuery += " 	WHERE	" + CRLF
//--
If !Empty (__aCTBA420[04])
	cQuery+=" CT4.CT4_TPSALD ='"+__aCTBA420[04]+"' AND " + CRLF
Endif

If !Empty(__aCTBA420[06])//filtro de filial
	cQuery += "			CT4.CT4_FILIAL >= '" + xFilial("CT4",__aCTBA420[05]) + "' and" + CRLF
	cQuery += "			CT4.CT4_FILIAL <= '" + xFilial("CT4",__aCTBA420[06]) + "' and" + CRLF
Endif

cQuery += " 			CT4.D_E_L_E_T_ <> '*' and" + CRLF
cQuery += " 			CT4.CT4_DATA = (" + CRLF
cQuery += " 								SELECT	MAX(CT42.CT4_DATA)" + CRLF
cQuery += " 										FROM	" + retSqlName("CT4") + " CT42" + CRLF
cQuery += " 										WHERE	CT42.CT4_CONTA = CT4.CT4_CONTA and" + CRLF
cQuery += " 												CT42.CT4_CUSTO = CT4.CT4_CUSTO and" + CRLF
cQuery += " 												CT42.CT4_ITEM = CT4.CT4_ITEM and" + CRLF
cQuery += " 												CT42.CT4_TPSALD = CT4.CT4_TPSALD and" + CRLF
cQuery += " 												CT42.CT4_MOEDA = CT4.CT4_MOEDA and" + CRLF
cQuery += " 												CT42.CT4_FILIAL = CT4.CT4_FILIAL and" + CRLF
cQuery += " 												CT42.D_E_L_E_T_ <> '*' and" + CRLF
cQuery += " 												CT42.CT4_DATA < '" + dTos(dDataIni) + "'" + CRLF
cQuery += " 							)" + CRLF
cQuery += " ) t1 on	t1.CONTA = CT4.CT4_CONTA and" + CRLF
cQuery += " 		t1.CUSTO = CT4.CT4_CUSTO and" + CRLF
cQuery += " 		t1.MOEDA = CT4.CT4_MOEDA AND " + CRLF
cQuery += " 		t1.FILIAL = CT4.CT4_FILIAL AND " + CRLF
cQuery += " 		t1.TPSALDO = CT4.CT4_TPSALD AND " + CRLF
cQuery += " 		t1.ITEM = CT4.CT4_ITEM " + CRLF
cQuery += " WHERE	" + CRLF
cQuery+=" CT4.CT4_TPSALD ='"+__aCTBA420[04]+"' AND " + CRLF
If !Empty(__aCTBA420[06])//filtro de filial
	cQuery += "			CT4.CT4_FILIAL >= '" + xFilial("CT4",__aCTBA420[05]) + "' and" + CRLF
	cQuery += "			CT4.CT4_FILIAL <= '" + xFilial("CT4",__aCTBA420[06]) + "' and" + CRLF
Endif

cQuery += " 		CT4.D_E_L_E_T_ <> '*' and" + CRLF
cQuery += " 		CT4.CT4_DATA = (" + CRLF
cQuery += " 							SELECT	MAX(CT42.CT4_DATA)" + CRLF
cQuery += " 									FROM	" + retSqlName("CT4") + " CT42" + CRLF
cQuery += " 									WHERE	CT42.CT4_CONTA = CT4.CT4_CONTA and" + CRLF
cQuery += " 											CT42.CT4_CUSTO = CT4.CT4_CUSTO and" + CRLF
cQuery += " 											CT42.CT4_ITEM = CT4.CT4_ITEM and" + CRLF
cQuery += " 											CT42.CT4_TPSALD = CT4.CT4_TPSALD and" + CRLF
cQuery += " 											CT42.CT4_MOEDA = CT4.CT4_MOEDA and" + CRLF
cQuery += " 											CT42.CT4_FILIAL = CT4.CT4_FILIAL  and" + CRLF
cQuery += " 											CT42.D_E_L_E_T_ <> '*' and" + CRLF
cQuery += " 											CT42.CT4_DATA <= '" + dTos(dDataFim) + "'" + CRLF
cQuery += " 						)" + CRLF
cQuery := ChangeQuery(cQuery)

If InTransact()//vindo do EAI, é preciso gravar via job
	StartJob( "CTBA420Cop" , GetEnvServer() , .T. , cEmpAnt, cFilAnt,.T.,{cTabCT4},cquery)
Else
	CTBA420Cop(, ,.F.,{cTabCT4},cquery)
Endif

Return cTabCT4

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} CTB420CT3
Devolve os saldos e movimentos dos centros de custos

É devolvido um arquivo temporário com os campos:
FILIAL		Filial
MOEDA		Moeda
TPSALDO	Tipo de Saldo
CONTA		Código da conta
CUSTO		Código do centro de custo
ITEM		Em branco
CLVL		Em branco
ANTSLD		Saldo anterior
CRD			Crédito no período
DEB			Débito no período
MOV			Movimento no período
ATUSLD		Saldo no fim do período

@param cTabCTI Arquivo temporário  com os saldos das entidades contábeis até o nível de classe de valor
@param cTabCT4	 Arquivo temporário  com os saldos das entidades contábeis até o nível de item cotábil
@return cTabCT3 Nome do arquivo temporário
@author Jandir Deodato
@since 03/01/2013
@version MP11.80
/*/
//-------------------------------------------------------------------------------------
Static Function CTB420CT3(cTabCTI, cTabCT4)
Local cQuery	:= ""
Local cTabCT3	:= CriaTrab(,.F.)
Local dDataIni	:= Iif(!Empty(__aCTBA420[01]),__aCTBA420[01],FirstDay(dDataBase))
Local dDataFim	:= Iif(!Empty(__aCTBA420[02]),__aCTBA420[02],LastDay(dDataBase))

cQuery := " SELECT	CT3.CT3_CONTA  CONTA," + CRLF
cQuery += " 		CT3.CT3_CUSTO  CUSTO," + CRLF
cQuery += " 		'" + space( TamSX3("CTI_ITEM")[1] ) + "'  ITEM," + CRLF
cQuery += " 		'" + space( TamSX3("CTI_CLVL")[1] ) + "'  CLVL," + CRLF
cQuery += "			CT3.CT3_FILIAL  FILIAL," + CRLF
cQuery += "			CT3.CT3_MOEDA  MOEDA," + CRLF
cQuery += "			CT3.CT3_TPSALD  TPSALDO," + CRLF
cQuery += " 		coalesce(t1.ANTCRD - t1.ANTDEB, 0) - coalesce(tCT4.ANTSLD,0) - coalesce(tCTI.ANTSLD,0)  ANTSLD," + CRLF
cQuery += " 		CT3.CT3_ATUCRD - coalesce(t1.ANTCRD, 0) - coalesce(tCT4.CRD,0) - coalesce(tCTI.CRD,0)  CRD," + CRLF
cQuery += " 		CT3.CT3_ATUDEB - coalesce(t1.ANTDEB, 0) - coalesce(tCT4.DEB,0) - coalesce(tCTI.DEB,0)  DEB," + CRLF
cQuery += " 		CT3.CT3_ATUCRD - CT3.CT3_ATUDEB - coalesce(t1.ANTCRD - t1.ANTDEB, 0) - coalesce(tCT4.MOV,0) - coalesce(tCTI.MOV,0)  MOV," + CRLF
cQuery += " 		CT3.CT3_ATUCRD - CT3.CT3_ATUDEB - coalesce(tCT4.ATUSLD,0) - coalesce(tCTI.ATUSLD,0)  ATUSLD" + CRLF
cQuery += " FROM " + retSqlName("CT3") + " CT3				" + CRLF
cQuery += " LEFT JOIN (" + CRLF
cQuery += " 	SELECT	TMPAUX.CONTA," + CRLF
cQuery += " 			TMPAUX.CUSTO," + CRLF
cQuery += " 			TMPAUX.FILIAL," + CRLF
cQuery += " 			TMPAUX.TPSALDO," + CRLF
cQuery += " 			TMPAUX.MOEDA," + CRLF
cQuery += " 			SUM(TMPAUX.ANTSLD)  ANTSLD," + CRLF
cQuery += " 			SUM(TMPAUX.CRD)  CRD," + CRLF
cQuery += " 			SUM(TMPAUX.DEB)  DEB," + CRLF
cQuery += " 			SUM(TMPAUX.MOV)  MOV," + CRLF
cQuery += " 			SUM(TMPAUX.ATUSLD)  ATUSLD" + CRLF
cQuery += " 	FROM " + cTabCTI + " TMPAUX" + CRLF
cQuery += " 	GROUP BY	TMPAUX.FILIAL," + CRLF
cQuery += " 				TMPAUX.CONTA," + CRLF
cQuery += " 				TMPAUX.CUSTO," + CRLF
cQuery += " 				TMPAUX.MOEDA," + CRLF
cQuery += " 				TMPAUX.TPSALDO" + CRLF
cQuery += " ) tCTI on	tCTI.CONTA = CT3.CT3_CONTA and " + CRLF
cQuery += " 			tCTI.CUSTO = CT3.CT3_CUSTO AND " + CRLF
cQuery += " 			tCTI.FILIAL = CT3.CT3_FILIAL AND " + CRLF
cQuery += " 			tCTI.MOEDA = CT3.CT3_MOEDA AND " + CRLF
cQuery += " 			tCTI.TPSALDO = CT3.CT3_TPSALD " + CRLF
cQuery += " LEFT JOIN (" + CRLF
cQuery += " 	SELECT	TMPAUX.CONTA," + CRLF
cQuery += " 			TMPAUX.CUSTO," + CRLF
cQuery += " 			TMPAUX.FILIAL," + CRLF
cQuery += " 			TMPAUX.TPSALDO," + CRLF
cQuery += " 			TMPAUX.MOEDA," + CRLF
cQuery += " 			SUM(TMPAUX.ANTSLD)  ANTSLD," + CRLF
cQuery += " 			SUM(TMPAUX.CRD)  CRD," + CRLF
cQuery += " 			SUM(TMPAUX.DEB)  DEB," + CRLF
cQuery += " 			SUM(TMPAUX.MOV)  MOV," + CRLF
cQuery += " 			SUM(TMPAUX.ATUSLD)  ATUSLD" + CRLF
cQuery += " 	FROM " + cTabCT4 + " TMPAUX" + CRLF
cQuery += " 	GROUP BY	TMPAUX.FILIAL," + CRLF
cQuery += " 				TMPAUX.CONTA," + CRLF
cQuery += " 				TMPAUX.CUSTO," + CRLF
cQuery += " 				TMPAUX.TPSALDO," + CRLF
cQuery += " 				TMPAUX.MOEDA" + CRLF
cQuery += " ) tCT4 on	tCT4.CONTA = CT3.CT3_CONTA and" + CRLF
cQuery += " 			tCT4.CUSTO = CT3.CT3_CUSTO AND " + CRLF
cQuery += " 			tCT4.FILIAL = CT3.CT3_FILIAL AND " + CRLF
cQuery += " 			tCT4.TPSALDO = CT3.CT3_TPSALD AND " + CRLF
cQuery += " 			tCT4.MOEDA = CT3.CT3_MOEDA " + CRLF
cQuery += " LEFT JOIN (" + CRLF
cQuery += " 	SELECT	CT3.CT3_CONTA  CONTA," + CRLF
cQuery += " 			CT3.CT3_CUSTO  CUSTO," + CRLF
cQuery += " 			CT3.CT3_FILIAL  FILIAL," + CRLF
cQuery += " 			CT3.CT3_TPSALD  TPSALDO," + CRLF
cQuery += " 			CT3.CT3_MOEDA  MOEDA," + CRLF
cQuery += " 			CT3.CT3_ATUDEB  ANTDEB," + CRLF
cQuery += " 			CT3.CT3_ATUCRD  ANTCRD" + CRLF
cQuery += " 	FROM " + retSqlName("CT3") + " CT3" + CRLF
cQuery += " 	WHERE	" + CRLF
If !Empty (__aCTBA420[04])
	cQuery+=" CT3.CT3_TPSALD ='"+__aCTBA420[04]+"' AND " + CRLF
Endif
If !Empty(__aCTBA420[06])//filtro de filial
	cQuery += "			CT3.CT3_FILIAL >= '" + xFilial("CT3",__aCTBA420[05]) + "' and" + CRLF
	cQuery += "			CT3.CT3_FILIAL <= '" + xFilial("CT3",__aCTBA420[06]) + "' and" + CRLF
Endif

cQuery += " 			CT3.D_E_L_E_T_ <> '*' and" + CRLF
cQuery += " 			CT3.CT3_DATA = (" + CRLF
cQuery += " 								SELECT	MAX(CT32.CT3_DATA)" + CRLF
cQuery += " 										FROM	" + retSqlName("CT3") + " CT32" + CRLF
cQuery += " 										WHERE	CT32.CT3_CONTA = CT3.CT3_CONTA and" + CRLF
cQuery += " 												CT32.CT3_CUSTO = CT3.CT3_CUSTO and" + CRLF
cQuery += " 												CT32.CT3_TPSALD = CT3.CT3_TPSALD and" + CRLF
cQuery += " 												CT32.CT3_MOEDA = CT3.CT3_MOEDA and" + CRLF
cQuery += " 												CT32.CT3_FILIAL = CT3.CT3_FILIAL and" + CRLF
cQuery += " 												CT32.D_E_L_E_T_ <> '*' and" + CRLF
cQuery += " 												CT32.CT3_DATA < '" + dTos(dDataIni) + "'" + CRLF
cQuery += " 							)" + CRLF
cQuery += " ) t1 on	t1.CONTA = CT3.CT3_CONTA and" + CRLF
cQuery += " 		t1.CUSTO = CT3.CT3_CUSTO AND " + CRLF
cQuery += " 		t1.FILIAL = CT3.CT3_FILIAL AND " + CRLF
cQuery += " 		t1.MOEDA = CT3.CT3_MOEDA AND " + CRLF
cQuery += " 		t1.TPSALDO = CT3.CT3_TPSALD " + CRLF
cQuery += " WHERE	" + CRLF
If !Empty (__aCTBA420[04])
	cQuery+=" CT3.CT3_TPSALD ='"+__aCTBA420[04]+"' AND " + CRLF
Endif
If !Empty(__aCTBA420[06])//filtro de filial
	cQuery += "			CT3.CT3_FILIAL >= '" + xFilial("CT3",__aCTBA420[05]) + "' and" + CRLF
	cQuery += "			CT3.CT3_FILIAL <= '" + xFilial("CT3",__aCTBA420[06]) + "' and" + CRLF
Endif

cQuery += " 		CT3.D_E_L_E_T_ <> '*' and" + CRLF
cQuery += " 		CT3.CT3_DATA = (" + CRLF
cQuery += " 							SELECT	MAX(CT32.CT3_DATA)" + CRLF
cQuery += " 									FROM	" + retSqlName("CT3") + " CT32" + CRLF
cQuery += " 									WHERE	CT32.CT3_CONTA = CT3.CT3_CONTA and" + CRLF
cQuery += " 											CT32.CT3_CUSTO = CT3.CT3_CUSTO and" + CRLF
cQuery += " 											CT32.CT3_TPSALD = CT3.CT3_TPSALD and" + CRLF
cQuery += " 											CT32.CT3_MOEDA = CT3.CT3_MOEDA and" + CRLF
cQuery += " 											CT32.CT3_FILIAL = CT3.CT3_FILIAL and" + CRLF
cQuery += " 											CT32.D_E_L_E_T_ <> '*' and" + CRLF
cQuery += " 											CT32.CT3_DATA <= '" + dTos(dDataFim) + "'" + CRLF
cQuery += " 						)" + CRLF

cQuery := ChangeQuery(cQuery)
If InTransact()//vindo do EAI, é preciso gravar por job
	StartJob( "CTBA420Cop" , GetEnvServer() , .T. , cEmpAnt, cFilAnt,.T.,{cTabCT3},cquery)
Else
	CTBA420Cop(, ,.F.,{cTabCT3},cquery)
Endif

Return cTabCT3

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} CTB420CT7
Devolve os saldos e movimentos das contas contábeis

É devolvido um arquivo temporário com os campos:
FILIAL		Filial
MOEDA		Moeda
TPSALDO	Tipo de Saldo
CONTA		Código da conta
CUSTO		Em branco
ITEM		Em branco
CLVL		Em branco
ANTSLD		Saldo anterior
CRD			Crédito no período
DEB			Débito no período
MOV			Movimento no período
ATUSLD		Saldo no fim do período

@param cTabCTI	 Arquivo temporário com os saldos das entidades contábeis até o nível de classe de valor
@param cTabCT4 Arquivo temporário com os saldos das entidades contábeis até o nível de item cotábil
@param cTabCT3	 Arquivo temporário com os saldos das entidades contábeis até o nível de centro de custo
@return cTabCT7 Nome do arquivo temporário
@author Jandir Deodato
@since 03/01/2013
@version MP11.80
/*/
//-------------------------------------------------------------------------------------
Static Function CTB420CT7(cTabCTI, cTabCT4, cTabCT3)
Local cQuery	:= ""
Local cTabCT7	:= CriaTrab(,.F.)
Local dDataIni	:= Iif(!Empty(__aCTBA420[01]),__aCTBA420[01],FirstDay(dDataBase))
Local dDataFim	:= Iif(!Empty(__aCTBA420[02]),__aCTBA420[02],LastDay(dDataBase))

cQuery := " SELECT	CT7.CT7_CONTA  CONTA," + CRLF
cQuery += " 		'" + space( TamSX3("CTI_CUSTO")[1] ) + "'  CUSTO," + CRLF
cQuery += " 		'" + space( TamSX3("CTI_ITEM")[1] ) + "'  ITEM," + CRLF
cQuery += " 		'" + space( TamSX3("CTI_CLVL")[1] ) + "'  CLVL," + CRLF
cQuery += "			CT7.CT7_FILIAL  FILIAL," + CRLF
cQuery += "			CT7.CT7_MOEDA  MOEDA," + CRLF
cQuery += "			CT7.CT7_TPSALD  TPSALDO," + CRLF
cQuery += " 		coalesce(t1.ANTCRD - t1.ANTDEB, 0) - coalesce(tCT3.ANTSLD,0) - coalesce(tCT4.ANTSLD,0) - coalesce(tCTI.ANTSLD,0)  ANTSLD," + CRLF
cQuery += " 		CT7.CT7_ATUCRD - coalesce(t1.ANTCRD, 0) - coalesce(tCT3.CRD,0) - coalesce(tCT4.CRD,0) - coalesce(tCTI.CRD,0)  CRD," + CRLF
cQuery += " 		CT7.CT7_ATUDEB - coalesce(t1.ANTDEB, 0) - coalesce(tCT3.DEB,0) - coalesce(tCT4.DEB,0) - coalesce(tCTI.DEB,0)  DEB," + CRLF
cQuery += " 		CT7.CT7_ATUCRD - CT7.CT7_ATUDEB - coalesce(t1.ANTCRD - t1.ANTDEB, 0) - coalesce(tCT3.MOV,0) - coalesce(tCT4.MOV,0) - coalesce(tCTI.MOV,0)  MOV," + CRLF
cQuery += " 		CT7.CT7_ATUCRD - CT7.CT7_ATUDEB - coalesce(tCT3.ATUSLD,0) - coalesce(tCT4.ATUSLD,0) - coalesce(tCTI.ATUSLD,0)  ATUSLD" + CRLF
cQuery += " FROM " + retSqlName("CT7") + " CT7" + CRLF
cQuery += " LEFT JOIN (" + CRLF
cQuery += " 	SELECT	TMPAUX.FILIAL," + CRLF
cQuery += " 			TMPAUX.CONTA," + CRLF
cQuery += " 			TMPAUX.TPSALDO," + CRLF
cQuery += " 			TMPAUX.MOEDA," + CRLF
cQuery += " 			SUM(TMPAUX.ANTSLD)  ANTSLD," + CRLF
cQuery += " 			SUM(TMPAUX.CRD)  CRD," + CRLF
cQuery += " 			SUM(TMPAUX.DEB)  DEB," + CRLF
cQuery += " 			SUM(TMPAUX.MOV)  MOV," + CRLF
cQuery += " 			SUM(TMPAUX.ATUSLD)  ATUSLD" + CRLF
cQuery += " 	FROM " + cTabCTI + " TMPAUX" + CRLF
cQuery += " 	GROUP BY	TMPAUX.FILIAL," + CRLF
cQuery += " 	        	TMPAUX.CONTA," + CRLF
cQuery += " 	        	TMPAUX.TPSALDO," + CRLF
cQuery += " 	        	TMPAUX.MOEDA" + CRLF
cQuery += " ) tCTI on	tCTI.CONTA = CT7.CT7_CONTA AND " + CRLF
cQuery += "	  tCTI.FILIAL = CT7.CT7_FILIAL AND " + CRLF
cQuery += "	  tCTI.MOEDA = CT7.CT7_MOEDA AND " + CRLF
cQuery += "	  tCTI.TPSALDO = CT7.CT7_TPSALD " + CRLF
cQuery += " LEFT JOIN (" + CRLF
cQuery += " 	SELECT	TMPAUX.CONTA," + CRLF
cQuery += " 	     	TMPAUX.FILIAL," + CRLF
cQuery += " 	     	TMPAUX.MOEDA," + CRLF
cQuery += " 	     	TMPAUX.TPSALDO," + CRLF
cQuery += " 			SUM(TMPAUX.ANTSLD)  ANTSLD," + CRLF
cQuery += " 			SUM(TMPAUX.CRD)  CRD," + CRLF
cQuery += " 			SUM(TMPAUX.DEB)  DEB," + CRLF
cQuery += " 			SUM(TMPAUX.MOV)  MOV," + CRLF
cQuery += " 			SUM(TMPAUX.ATUSLD)  ATUSLD" + CRLF
cQuery += " 	FROM " + cTabCT4 + " TMPAUX" + CRLF
cQuery += " 	GROUP BY	TMPAUX.FILIAL," + CRLF
cQuery += " 	        	TMPAUX.CONTA," + CRLF
cQuery += " 	        	TMPAUX.TPSALDO," + CRLF
cQuery += " 	        	TMPAUX.MOEDA" + CRLF
cQuery += " ) tCT4 on	tCT4.CONTA = CT7.CT7_CONTA AND " + CRLF
cQuery += "         	tCT4.FILIAL = CT7.CT7_FILIAL AND " + CRLF
cQuery += "         	tCT4.MOEDA = CT7.CT7_MOEDA AND " + CRLF
cQuery += "         	tCT4.TPSALDO = CT7.CT7_TPSALD " + CRLF
cQuery += " LEFT JOIN (" + CRLF
cQuery += " 	SELECT	TMPAUX.CONTA," + CRLF
cQuery += " 	     	TMPAUX.FILIAL," + CRLF
cQuery += " 	     	TMPAUX.MOEDA," + CRLF
cQuery += " 	     	TMPAUX.TPSALDO," + CRLF
cQuery += " 			SUM(TMPAUX.ANTSLD)  ANTSLD," + CRLF
cQuery += " 			SUM(TMPAUX.CRD)  CRD," + CRLF
cQuery += " 			SUM(TMPAUX.DEB)  DEB," + CRLF
cQuery += " 			SUM(TMPAUX.MOV)  MOV," + CRLF
cQuery += " 			SUM(TMPAUX.ATUSLD)  ATUSLD" + CRLF
cQuery += " 	FROM " + cTabCT3 + " TMPAUX" + CRLF
cQuery += " 	GROUP BY	TMPAUX.FILIAL," + CRLF
cQuery += " 	         	TMPAUX.CONTA," + CRLF
cQuery += " 	         	TMPAUX.TPSALDO," + CRLF
cQuery += " 	         	TMPAUX.MOEDA" + CRLF
cQuery += " ) tCT3 on	tCT3.CONTA = CT7.CT7_CONTA AND " + CRLF
cQuery += "             tCT3.FILIAL = CT7.CT7_FILIAL AND " + CRLF
cQuery += "             tCT3.MOEDA = CT7.CT7_MOEDA AND " + CRLF
cQuery += "             tCT3.TPSALDO = CT7.CT7_TPSALD " + CRLF
cQuery += " LEFT JOIN (" + CRLF
cQuery += " 	SELECT	CT7.CT7_CONTA  CONTA," + CRLF
cQuery += " 			CT7.CT7_FILIAL  FILIAL," + CRLF
cQuery += " 			CT7.CT7_TPSALD  TPSALDO," + CRLF
cQuery += " 			CT7.CT7_MOEDA  MOEDA," + CRLF
cQuery += " 			CT7.CT7_ATUDEB  ANTDEB," + CRLF
cQuery += " 			CT7.CT7_ATUCRD  ANTCRD" + CRLF
cQuery += " 	FROM " + retSqlName("CT7") + " CT7" + CRLF
cQuery += " 	WHERE	" + CRLF
If !Empty (__aCTBA420[04])
	cQuery+=" CT7.CT7_TPSALD ='"+__aCTBA420[04]+"' AND " + CRLF
Endif
If !Empty(__aCTBA420[06])//filtro de filial
	cQuery += "			CT7.CT7_FILIAL >= '" + xFilial("CT7",__aCTBA420[05]) + "' and" + CRLF
	cQuery += "			CT7.CT7_FILIAL <= '" + xFilial("CT7",__aCTBA420[06]) + "' and" + CRLF
Endif

cQuery += " 			CT7.D_E_L_E_T_ <> '*' and" + CRLF
cQuery += " 			CT7.CT7_DATA = (" + CRLF
cQuery += " 								SELECT	MAX(CT72.CT7_DATA)" + CRLF
cQuery += " 										FROM	" + retSqlName("CT7") + " CT72" + CRLF
cQuery += " 										WHERE	CT72.CT7_CONTA = CT7.CT7_CONTA and" + CRLF
cQuery += " 												CT72.CT7_TPSALD = CT7.CT7_TPSALD and" + CRLF
cQuery += " 												CT72.CT7_MOEDA = CT7.CT7_MOEDA and" + CRLF
cQuery += " 												CT72.CT7_FILIAL = CT7.CT7_FILIAL and" + CRLF
cQuery += " 												CT72.D_E_L_E_T_ <> '*' and" + CRLF
cQuery += " 												CT72.CT7_DATA < '" + dTos(dDataIni) + "'" + CRLF
cQuery += " 							)" + CRLF
cQuery += " ) t1 on	t1.CONTA = CT7.CT7_CONTA AND " + CRLF
cQuery += "         t1.FILIAL = CT7.CT7_FILIAL AND " + CRLF
cQuery += "         t1.MOEDA = CT7.CT7_MOEDA AND " + CRLF
cQuery += "         t1.TPSALDO = CT7.CT7_TPSALD " + CRLF

cQuery += " WHERE	" + CRLF
If !Empty (__aCTBA420[04])
	cQuery+=" CT7.CT7_TPSALD ='"+__aCTBA420[04]+"' AND " + CRLF
Endif
If !Empty(__aCTBA420[06])//filtro de filial
	cQuery += "			CT7.CT7_FILIAL >= '" + xFilial("CT7",__aCTBA420[05]) + "' and" + CRLF
	cQuery += "			CT7.CT7_FILIAL <= '" + xFilial("CT7",__aCTBA420[06]) + "' and" + CRLF
Endif

cQuery += " 		CT7.D_E_L_E_T_ <> '*' and" + CRLF
cQuery += " 		CT7.CT7_DATA = (" + CRLF
cQuery += " 							SELECT	MAX(CT72.CT7_DATA)" + CRLF
cQuery += " 									FROM	" + retSqlName("CT7") + " CT72" + CRLF
cQuery += " 									WHERE	CT72.CT7_CONTA = CT7.CT7_CONTA and" + CRLF
cQuery += " 											CT72.CT7_TPSALD = CT7.CT7_TPSALD and" + CRLF
cQuery += " 											CT72.CT7_MOEDA = CT7.CT7_MOEDA and" + CRLF
cQuery += " 											CT72.CT7_FILIAL = CT7.CT7_FILIAL and" + CRLF
cQuery += " 											CT72.D_E_L_E_T_ <> '*' and" + CRLF
cQuery += " 											CT72.CT7_DATA <= '" + dTos(dDataFim) + "'" + CRLF
cQuery += " 						)" + CRLF

cQuery := ChangeQuery(cQuery)

If InTransact()//vindo do EAI, e preciso gravar por job
	StartJob( "CTBA420Cop" , GetEnvServer() , .T. , cEmpAnt, cFilAnt,.T.,{cTabCT7},cquery)
Else
	CTBA420Cop(, ,.F.,{cTabCT7},cquery)
Endif

Return cTabCT7

//-------------------------------------------------------------------
/*/{Protheus.doc} CTB420CarP(aAutoCab)
Carrega o pergunte com o array da rotina automatica.

@param aAutocab, Array contendo os valores para o pergunte da rotina
@Param nX1Ordem, Indica qual a quantidade maxima do pergute CTBA420
@return Nil

@author Jandir Deodato
@since 03/01/2013
@version MP11.80
/*/
//-------------------------------------------------------------------
Static Function CTB420CarP(aAutoCab,nX1Ordem)
Local nX:=0
Local nPos:=0

__aCTBA420 := {}

For nX:=1 to nX1Ordem
	nPos := aScan( aAutoCab, { |x| UPPER(AllTrim(x[1])) == "MV_PAR"+StrZero(nX,2) } )
	IF nPos>0
		&( "MV_PAR"+StrZero(nX,2) ) := aAutoCab[nPos][2]
	Else
		If nX == 3
			&( "MV_PAR"+StrZero(nX,2) ) := 1
		ElseIf nX == 17 //Se não foi informada a tag de saldos zerados, define 2 (não mostrar) por padrão			
			&( "MV_PAR"+StrZero(nX,2) ) := '2'
		Else
			&( "MV_PAR"+StrZero(nX,2) ) := ''
		Endif
	Endif
Next

CTBA420Arr("CTBA420")

For nX:=1 to len (aEntidades)
	If aEntidades[Nx][1]
		aAdd(__aCTBA420, "")
		nPos:=aScan(aAutoCab, { |x| UPPER(AllTrim(x[1])) == "ENTCONT"+StrZero(nX+4,2)+"DE" })
		If nPos>0
			__aCTBA420[cValToChar(Len(__aCTBA420))] := aAutoCab[nPos][2]
		Endif   
		aEntidades[Nx][4] := "__aCTBA420[" + cValToChar(Len(__aCTBA420)) + "]"
		
		aAdd(__aCTBA420, "")
		nPos:=aScan(aAutoCab, { |x|  UPPER(AllTrim(x[1])) == "ENTCONT"+StrZero(nX+4,2)+"ATE" })
		If nPos>0
			__aCTBA420[cValToChar(Len(__aCTBA420))] := aAutoCab[nPos][2]
		Endif   
		aEntidades[Nx][4] := "__aCTBA420[" + cValToChar(Len(__aCTBA420)) + "]"
	Else
		Exit
	Endif
Next

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} IntegDef
Chamada da Mensagem Unica de Importacao Txt de Movimentos Contabeis

@param cXml Xml passado para a rotina
@param nType Determina se e uma mensagem a ser enviada/recebida ( TRANS_SEND ou TRANS_RECEIVE)
@param cTypeMsg Tipo de mensagem ( EAI_MESSAGE_WHOIS,EAI_MESSAGE_RESPONSE,EAI_MESSAGE_BUSINESS)

@return aRet[1] boleano determina se a mensagem foi executada ou nao com sucesso
@return aRet[2] string xml

@author Jandir Deodato
@since 03/01/2013
@version MP11.80
/*/
//-------------------------------------------------------------------
STATIC FUNCTION IntegDef( cXml, nType, cTypeMsg )
Local aRet := {}

aRet:= CTBI420( cXml, nType, cTypeMsg )

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CTBA420Cop(cEmp,cFil,lRpc,cTabela,cQuery,lExclui)
Rotina que cria ou apaga as tabelas do TOP

@param cEmp empresa do Protheus que caso necessario, ira iniciar a thread
@param cFil Filial do Protheus caso necessario, ira iniciar a thread
@param lRPC Indica se veio via o job ou nao
@param aTabela Indica as tabelas que serao incluidas/excluidas
@param cQuery Caso seja inclusao, tras a query que sera usada no banco, ja passada pelo change query
@param lExclui Indica se é ou não exclusão de tabela
@return nil

@author Jandir Deodato
@since 03/01/2013
@version MP11.80
/*/
//-------------------------------------------------------------------
Function CTBA420Cop(cEmp,cFil,lRpc,aTabelas,cQuery,lExclui)
Local cAlias
Local nX:=0
Default lRPC :=.F.
Default lExclui:=.F.
Default aTabelas:={}

If lRPC
	RpcSetType(3)
	RpcSetEnv(cEmp,cFil,,,"CTB",, , /*lShowFinal*/, /*lAbend*/, .F. /*lOpenSX*/, /*lConnect*/)
Endif
If lExclui
	For nX:=1 to Len (aTabelas)
		TcDelFile(aTabelas[nX])
	Next
Else
	cAlias:=GetNextAlias()
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .T., .F.)
	If Len(aTabelas)>0
		COPY  TO &aTabelas[1] VIA "TOPCONN"
	Endif
	(cAlias)->(dbCloseArea())

Endif

Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} C420GetCub
Devolve os saldos e movimentos das entidades contábeis (conta, centro de custo, item contábil e classe de valor,)
e das entidades contabeis adicionais, quando existentes no sistema e o parametro MV_CTBCUBE estiver ligado

É devolvido um arquivo temporário com os campos:
FILIAL		Filial da Conta
CONTA		Código da conta
CUSTO		Código do centro de custos
ITEM		Código do item contábil
CLVL		Código da classe de valor
ENT05		Codigo da entidade contábil 05
ENT06		Código da entidade contábil 06
ENT07 		Código da entidade Contábil 07
ENT08		Código da Entidade Contábil 08
ENT09		Código da Entidde Contábil 09
ATUSLD		Saldo no fim do período
MOEDA		Moeda
TPSALDO	Tipo de Saldo

@return lRet	Sucesso ou não
@return cRetAlias	Nome do arquivo temporário
@author Jandir Deodato
@since 03/01/2013
@version MP11.80
/*/
//-------------------------------------------------------------------------------------
Function C420GetCub()
Local cAlias
Local cQuery
Local dDataIni	:= Iif(!Empty(__aCTBA420[01]),__aCTBA420[01],FirstDay(dDataBase))
Local dDataFim	:= Iif(!Empty(__aCTBA420[02]),__aCTBA420[02],LastDay(dDataBase))
Local nX:=0
Local cPrefix
Local lRet:=.T.
Local aErro:={}
Local cErro:=''
Local aArea:=GetArea()

cQuery:="SELECT CVX_FILIAL   FILIAL," + CRLF
cQuery+=" CVX_CONFIG  TIPO," + CRLF
cQuery+=" CVX_TPSALD  TPSALDO," + CRLF
cQuery+="  CVX_NIV01   CONTA," + CRLF
cQuery+=" CVX_MOEDA  MOEDA," + CRLF
cQuery+="  CVX_NIV02  CUSTO, " + CRLF
cQuery+= "CVX_NIV03  ITEM," + CRLF
cQuery+=" CVX_NIV04  CLVL," + CRLF

For nX:=1 to len (aEntidades)
	cPrefix:=StrZero(nX+4,2)
	If aEntidades[nX][1] //verificando se usa as entidades adicionais
		cQuery+= " CVX_NIV"+cPrefix+ "  ENT"+cPrefix+"," + CRLF
	Else
		cQuery+="'"+Space(20)+"'  ENT"+cPrefix+"," + CRLF
	Endif
Next
cQuery+=" SUM(COALESCE(CVX_SLDCRD,0)-COALESCE(CVX_SLDDEB,0))  ATUSLD" + CRLF
cQuery+=" FROM " +RetSqlName("CVX") + CRLF
cQuery+="  WHERE  CVX_CONFIG =(" + CRLF
cQuery+=" SELECT MAX(AUX.CVX_CONFIG) FROM " +RetSqlName("CVX")+ " AUX WHERE D_E_L_E_T_ <> '*' )" + CRLF
// ultimo nivel a ser encontrado

If Empty (__aCTBA420[04])
	Aadd(aErro,STR0014)//'Tipo de Saldo vazio.'
	lRet:=.F.
Else
	cQuery+=" AND CVX_TPSALD ='"+__aCTBA420[04]+"' " + CRLF
Endif

If Empty(__aCTBA420[06])//filtro de filial
	If !Empty (__aCTBA420[05])
		Aadd(aErro,STR0008)//'Inconsistência na Filial de/até.'
		lRet:=.F.
	Endif
Else
	cQuery += "	AND	CVX_FILIAL >= '" + xFilial("CVX",__aCTBA420[05]) + "'" + CRLF
	cQuery += "	AND	CVX_FILIAL <= '" + xFilial("CVX",__aCTBA420[06]) + "' " + CRLF
Endif
If Empty(__aCTBA420[08])//filtro da conta contabil
	If !Empty(__aCTBA420[07])
		Aadd(aErro,STR0010)//'Inconsistência na Conta contábil de/até.'
		lRet:=.F.
	Endif
Else
	cQuery+="  AND CVX_NIV01 >='"+__aCTBA420[07]+"'" + CRLF
	cQuery+=" AND CVX_NIV01 <='"+__aCTBA420[08]+"'" + CRLF

Endif
//--
If Empty(__aCTBA420[10])//filtro do centro de custo
	If !Empty(__aCTBA420[09])
		Aadd(aErro,STR0011)//'Inconsistência no Centro de Custo de/até.'
		lRet:=.F.
	Endif
Else
	cQuery+="  AND CVX_NIV02 >='"+__aCTBA420[09]+"'" + CRLF
	cQuery+=" AND CVX_NIV02 <='"+__aCTBA420[10]+"' " + CRLF
Endif
//---
If Empty(__aCTBA420[12])//filtro do Item Contabil
	If !Empty(__aCTBA420[11])
		Aadd(aErro,STR0012)//'Inconsistência no Item Contábil de/até.'
		lRet:=.F.
	Endif
Else
	cQuery+=" AND CVX_NIV03 >='"+__aCTBA420[11]+"'" + CRLF
	cQuery+=" AND CVX_NIV03 <='"+__aCTBA420[12]+"'  " + CRLF
Endif
//-----
If Empty(__aCTBA420[14])//filtro da Classe de Valor
	If !Empty(__aCTBA420[13])
		Aadd(aErro,STR0013)//'Inconsistência na Classe de Valor de/até.'
		lRet:=.F.
	Endif
Else
	cQuery+=" AND CVX_NIV04 >='"+__aCTBA420[13]+"'" + CRLF
	cQuery+=" AND CVX_NIV04 <='"+__aCTBA420[14]+"' " + CRLF
Endif
For nX:=1 to Len (aEntidades)
	If aEntidades[nX][1]
		cPrefix:=StrZero(nX+4,2)
		If Empty(&(aEntidades[nX][5]))
			If !Empty(&(aEntidades[nX][4]))
				Aadd(aErro,STR0015+" "+cPrefix+'.')//'Inconsistência na Entidade contábil'
				lRet:=.F.
				Exit
			Endif
		Else
			cQuery+=" AND CVX_NIV"+cPrefix+" >='"+&(aEntidades[nX][4])+"'" + CRLF
			cQuery+=" AND CVX_NIV"+cPrefix+" <='"+&(aEntidades[nX][5])+"'" + CRLF
		Endif
	Else
		Exit//
	Endif
Next
cQuery+=" AND CVX_DATA<='"+DtoS(dDataFim)+"' AND CVX_DATA >='"+DtoS(dDataIni)+"'" + CRLF
cQuery+=" AND D_E_L_E_T_ <> '*'" + CRLF
cQuery+="  GROUP BY CVX_FILIAL,CVX_CONFIG,CVX_TPSALD,CVX_NIV01,CVX_NIV02,CVX_NIV03,CVX_NIV04" + CRLF

For nX:=1 to Len (aEntidades)
	If aEntidades[nX][1]
		cPrefix:=StrZero(nX+4,2)
		cQuery+=" ,CVX_NIV"+cPrefix + CRLF
	Else
		Exit
	Endif
Next
cQuery+=" ,CVX_MOEDA " + CRLF
If Empty (__aCTBA420[15])//tipo de arquivo
	Aadd(aErro,STR0016)//'Local de gravação do arquivo TXT não informado.'
	lRet:=.F.
Endif
If !lRet
	cErro:=STR0017+" "
	For nX:=1 to Len(aErro)
		cErro+=CRLF+aErro[nX]
	Next
	cErro+=CRLF+STR0018//'Verifique as ocorrências e tente novamente.'
	Help(,,'CTB420IN',,cErro,1,0)
Else
	cAlias:=GetNextAlias()
	If Select(cAlias)>0
		(cAlias)->(dbCloseArea())
	Endif
	cQuery:=ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN" , TCGenQry(,,cQuery), cAlias, .T., .T.)
Endif

RestArea(aArea)

Return {lRet,cAlias}

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} CTBA420Arr
Função que carrega a variavel de parametros com os perguntes da rotina

@author Alvaro Camillo Neto
@since 22/08/2013
@version MP11.80
/*/
//-------------------------------------------------------------------------------------
Static Function CTBA420Arr(cPerg)
	Local cArq		:= "CTBMOV" + "_" + DTOS(dDataBase) +"_"+ cValtochar(Seconds())
	Local cDirTxt	:= Alltrim(GetMV("MV_CTBDTXT",.F.,""))
	Local nOrdem   := 0
	Local nCont    := 0
	Local cSeparador := Iif( Upper(Alltrim(TCSrvType()))== "LINUX", "/" , "\")
	
	cArq := STRTRAN ( cArq , "." , "" ) + ".txt"
	
	If cPerg == "CTBA420" .OR. cPerg == "CTBA420A"
		aAdd(__aCTBA420,MV_PAR01)
		aAdd(__aCTBA420,MV_PAR02)
		aAdd(__aCTBA420,MV_PAR03)
		aAdd(__aCTBA420,MV_PAR04)
		aAdd(__aCTBA420,MV_PAR05)
		aAdd(__aCTBA420,MV_PAR06)
		aAdd(__aCTBA420,MV_PAR07)
		aAdd(__aCTBA420,MV_PAR08)
		aAdd(__aCTBA420,MV_PAR09)
		aAdd(__aCTBA420,MV_PAR10)
		aAdd(__aCTBA420,MV_PAR11)
		aAdd(__aCTBA420,MV_PAR12)
		aAdd(__aCTBA420,MV_PAR13)
		aAdd(__aCTBA420,MV_PAR14)
		
		If cPerg == "CTBA420" 
			aAdd(__aCTBA420,MV_PAR15)
			aAdd(__aCTBA420,MV_PAR16)
			aAdd(__aCTBA420,MV_PAR17)
		Else
			cDirTxt := IIf(Right(cDirTxt,1) !=cSeparador,cDirTxt+cSeparador,cDirTxt)
			aAdd(__aCTBA420,cDirTxt+cArq)
			aAdd(__aCTBA420,MV_PAR15)
			aAdd(__aCTBA420,MV_PAR16)
		EndIf
		
	ElseIf cPerg == "CTBA420E"
		nOrdem := 1 
		For nCont := 1 To Len(aEntidades)
			If aEntidades[nCont][1]
				aAdd(__aCTBA420, &("MV_PAR" + StrZero(nOrdem,2)) )
				aEntidades[nCont][4] := "__aCTBA420[" + cValToChar(Len(__aCTBA420)) + "]"
				nOrdem += 1		
				aAdd(__aCTBA420, &("MV_PAR" + StrZero(nOrdem,2)) )
				aEntidades[nCont][5] := "__aCTBA420[" + cValToChar(Len(__aCTBA420)) + "]"
				nOrdem += 1
			Endif
		Next nCont
	Endif

Return Nil

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} CriaSX1
Cria as perguntas da rotina

@author Alvaro Camillo Neto
@since 22/08/2013
@version MP11.80
@param cPerg, nome do pergunte a ser criado
@return nRet, Quantidade de perguntas criadas
/*/
//-------------------------------------------------------------------------------------
Static Function CriaSX1(cPerg)
Local nRet := 0
Local aArea    := GetArea()
Local aAreaDic := SX1->( GetArea() )
Local aEstrut  := {}
Local aStruDic := SX1->( dbStruct() )
Local aDados   := {}
Local nI       := 0
Local nJ       := 0
Local nX       := 0
Local nTam1    := Len( SX1->X1_GRUPO )
Local nTam2    := Len( SX1->X1_ORDEM )
Local nTamFilial	:= TamSX3("CT2_FILIAL")[1]  //grupo ; tamanho padrao
Local cPrefix := ""
Local nOrdem := 0

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"   }

// Perguntas CTBA420
If AllTrim(cPerg) == "CTBA420" .OR. Alltrim(cPerg) == "CTBA420A"	
	aAdd( aDados, {cPerg,'01','Data Inicial ?','¿Fecha Inicial ?','Start Date ?','MV_CH1','D',8,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','','S','','.CTBA42001.','',''} )
	aAdd( aDados, {cPerg,'02','Data Final ?','¿Fecha Final ?','End Date ?','MV_CH2','D',8,0,0,'G','','MV_PAR02','','','','','','','','','','','','','','','','','','','','','','','','','','S','','.CTBA42002.','',''} )
	aAdd( aDados, {cPerg,'03','Tipo de Exportação ?','¿Tipo de Exportacion ?','Export Type ?','MV_CH3','N',1,0,0,'C','','MV_PAR03','Movimentos','Movimientos','Transactions','','','Saldos','Saldos','Balances','','','','','','','','','','','','','','','','','','S','','.CTBA42003.','@E 9',''} )
	aAdd( aDados, {cPerg,'04','Tipo de Saldo ?','¿Tipo de Saldo ?','Balance Type ?','MV_CH4','C',1,0,0,'G','','MV_PAR04','','','','','','','','','','','','','','','','','','','','','','','','','SLD','S','','.CTBA42004.','',''} )
	aAdd( aDados, {cPerg,'05','Filial de ?','¿De Sucursal ?','Branch from ?','MV_CH5','C',8,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','SM0EMP','S','033','.CTBA42005.','',''} )
	aAdd( aDados, {cPerg,'06','Filial até ?','¿A Sucursal ?','Branch to ?','MV_CH6','C',8,0,0,'G','','MV_PAR06','','','','','','','','','','','','','','','','','','','','','','','','','SM0EMP','S','033','.CTBA42006.','',''} )
	aAdd( aDados, {cPerg,'07','Conta Contábil de: ?','¿De Cuenta Contable: ?','Ledger Account from: ?','MV_CH7','C',20,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','','','','','CT1','S','003','.CTBA42007.','',''} )
	aAdd( aDados, {cPerg,'08','Conta Contábil até: ?','¿A Cuenta Contable: ?','Ledger Account to: ?','MV_CH8','C',20,0,0,'G','','MV_PAR08','','','','','','','','','','','','','','','','','','','','','','','','','CT1','S','003','.CTBA42008.','',''} )
	aAdd( aDados, {cPerg,'09','Centro de Custo de: ?','¿De Centro de Costo: ?','Cost Center from: ?','MV_CH9','C',9,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','','','','','CTT','S','004','.CTBA42009.','',''} )
	aAdd( aDados, {cPerg,'10','Centro de Custo até: ?','¿A Centro de Costo: ?','Cost Center to: ?','MV_CHA','C',9,0,0,'G','','MV_PAR10','','','','','','','','','','','','','','','','','','','','','','','','','CTT','S','004','.CTBA42010.','',''} )
	aAdd( aDados, {cPerg,'11','Item Contábil de: ?','¿De Item Contable: ?','Ledger Account from: ?','MV_CHB','C',9,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','','','','','CTD','S','005','.CTBA42011.','',''} )
	aAdd( aDados, {cPerg,'12','Item Contábil até: ?','¿A Item Contable: ?','Ledger Account to: ?','MV_CHC','C',9,0,0,'G','','MV_PAR12','','','','','','','','','','','','','','','','','','','','','','','','','CTD','S','005','.CTBA42012.','',''} )
	aAdd( aDados, {cPerg,'13','Classe de Valor de: ?','¿De Clase de Valor: ?','Value Class from: ?','MV_CHD','C',9,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','','','','','CTH','S','006','.CTBA42013.','',''} )
	aAdd( aDados, {cPerg,'14','Classe de Valor até: ?','¿A Clase de Valor: ?','Value Class to: ?','MV_CHE','C',9,0,0,'G','','MV_PAR14','','','','','','','','','','','','','','','','','','','','','','','','','CTH','S','006','.CTBA42014.','',''} )

	If Alltrim(cPerg) == "CTBA420"
		aAdd( aDados, {cPerg,'15','Arquivo ?','¿Archivo ?','File ?','MV_CHF','C',80,0,0,'G','','MV_PAR15','','','','','','','','','','','','','','','','','','','','','','','','','DIR','S','','.CTBA42015.','',''} )
		aAdd( aDados, {cPerg,'16','Cod. Config. Livros ?','¿Cod Config Libros ?','T.Recs.Conf.Code ?','MV_CHG','C',3,0,0,'G','CTB420VldL()','MV_PAR16','','','','','','','','','','','','','','','','','','','','','','','','','CTN','S','','.CTBA42016.','',''} )		
		aAdd( aDados, {cPerg,'17','Saldos zerados ?','¿Saldos igual a cero ?','Zeroed balances ?','MV_CHH','N',1,0,0,'C','','MV_PAR17','Sim','Si','Yes','','','Näo','No','No','','','','','','','','','','','','','','','','','','S','','.CTBA42017.','@E 9',''} )
	Else
		aAdd( aDados, {cPerg,'15','Cod. Config. Livros ?','¿Cod Config Libros ?','T.Recs.Conf.Code ?','MV_CHF','C',3,0,0,'G','CTB420VldL()','MV_PAR15','','','','','','','','','','','','','','','','','','','','','','','','','CTN','S','','.CTBA420A15.','','' } )
		aAdd( aDados, {cPerg,'16','Saldos zerados ?','¿Saldos igual a cero ?','Zeroed balances ?','MV_CHH','N',1,0,0,'C','','MV_PAR16','Sim','Si','Yes','','','Näo','No','No','','','','','','','','','','','','','','','','','','S','','.CTBA420A16.','@E 9',''} )
	EndIf

	//
	// Helps Perguntas CTBA420
	//
	aHlpPor := {"Data inicial ","dos movimentos ","para exportação."}
	aHlpSpa := {"Fecha inicial"," de los movimientos"," para exportacion."}
	aHlpEng := {"Start date of"," the export ","transactions."}
	PutHelp( "P."+cPerg+"01.", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {"Data final dos movimentos para"," exportação."}
	aHlpSpa := {"Fecha final de los movimientos"," para exportacion."}
	aHlpEng := {"End date of the export ","transactions.  "}
	PutHelp( "P."+cPerg+"02.", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {"Define que tipo de informação"," contábil será exportada."," Se a opção for Movimentos,"," serão exportados todos os ","lançamentos contábeis do"," período. Se a opção for"," Saldos, serão ","exportados os saldos"," das contas ","do período. "}
	aHlpSpa := {"Define que tipo de informacion"," contable se exportara."," Si la opcion es Movimientos,"," se exportaran todos los ","asientos contables del ","periodo. Si la opcion es ","Saldos, se exportaran"," los saldos de ","las cuentas"," del periodo.    "}
	aHlpEng := {"Defines the accounting informa","tion type that is exported. ","If the option is Transaction,"," all accounting entries ","in the period are ","exported. If the option is ","Balance, all account"," balances in ","the period are ","exported.  "}
	PutHelp( "P."+cPerg+"03.", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {"Tipo de Saldo para exportação. "}
	aHlpSpa := {"Tipo de Saldo para exportacion. "}
	aHlpEng := {"Type of balance for export. "}
	PutHelp( "P."+cPerg+"04.", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {"Filial inicial para ","exportação. "}
	aHlpSpa := {"Sucursal inicial para"," exportacion.   "}
	aHlpEng := {"Start branch for export. "}
	PutHelp( "P."+cPerg+"05.", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {"Filial final para ","exportação."}
	aHlpSpa := {"Sucursal final para ","exportacion. "}
	aHlpEng := {"End branch for export. "}
	PutHelp( "P."+cPerg+"06.", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {"Conta Contábil inicial de ","exportação."}
	aHlpSpa := {"Cuenta Contable inicial de ","exportacion."}
	aHlpEng := {"Start Ledger Account of export.  "}
	PutHelp( "P."+cPerg+"07.", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {"Conta Contábil final de ","exportação. "}
	aHlpSpa := {"Cuenta Contable final de ","exportacion."}
	aHlpEng := {"End Ledger Account of"," export. "}
	PutHelp( "P."+cPerg+"08.", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {"Centro de Custo inicial"," de exportação."}
	aHlpSpa := {"Centro de Costo inicial"," de exportacion. "}
	aHlpEng := {"Start Cost Center of ","export."}
	PutHelp( "P."+cPerg+"09.", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {"Centro de Custo final ","de exportação. "}
	aHlpSpa := {"Centro de Costo final"," de exportacion. "}
	aHlpEng := {"End Cost Center of export."}
	PutHelp( "P."+cPerg+"10.", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {"Item Contábil inicial","de exportação. "}
	aHlpSpa := {"Item Contable inicial ","de exportacion. "}
	aHlpEng := {"Start Accounting Item"," of export.   "}
	PutHelp( "P."+cPerg+"11.", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {"Item Contábil final de"," exportação. "}
	aHlpSpa := {"Item Contable final de ","exportacion.  "}
	aHlpEng := {"End Accounting Item of ","export. "}
	PutHelp( "P."+cPerg+"12.", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {"Classe de Valor inicial"," de exportação. "}
	aHlpSpa := {"Clase de Valor inicial"," de exportacion."}
	aHlpEng := {"Start Value Class of ","export. "}
	PutHelp( "P."+cPerg+"13.", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	aHlpPor := {"Classe de Valor final ","de exportação. "}
	aHlpSpa := {"Clase de Valor final ","de exportacion. "}
	aHlpEng := {"End Value Class of ","export."}
	PutHelp( "P."+cPerg+"14.", aHlpPor, aHlpEng, aHlpSpa, .T. )
	
	If Alltrim(cPerg) == "CTBA420"
		aHlpPor := {"Caminho e nome do arquivo"," texto."}
		aHlpSpa := {"Camino y nombre del archivo"," texto. "}
		aHlpEng := {"Path and name of text"," file. "}
		PutHelp( "P."+cPerg+"15.", aHlpPor, aHlpEng, aHlpSpa, .T. )
				
		aHlpPor := {"Código de configuração do livro contábil ", "com a visão gerencial cadastrada. ",;
			         "Utilizada para exportação de saldos de ", "entidades gerenciais configuradas na visão."} 		
		aHlpSpa := {"Codigo de configuracion del libro contable ", "con la vision de gestion registrada. ",;
		              "Utilizada para exportacion de ingresos de ", "entidades de gestion configuradas en la vision." }		
		aHlpEng := {"Accounting book configuration code ", "with registered managerial vision. ",;
			          "Used to export balances of managerial ", " entities configured in the vision."}		
		PutHelp( "P."+cPerg+"16.", aHlpPor, aHlpEng, aHlpSpa, .T. )
		
		aHlpPor := {"Determine se deseja imprimir ou ", "nao entidades que tenham o saldo zerado."}		 		
		aHlpSpa := {"Determine si desea imprimir las ", "entidades que tengan el saldo igual a cero."}		
		aHlpEng := {"State whether or not you wish to print the ", "entities with balance equal to zero."}	
		PutHelp( "P."+cPerg+"17.", aHlpPor, aHlpEng, aHlpSpa, .T. )		 
	Else
		aHlpPor := {"Código de configuração do livro contábil ", "com a visão gerencial cadastrada. ",;
			         "Utilizada para exportação de saldos de ", "entidades gerenciais configuradas na visão."} 		
		aHlpSpa := {"Codigo de configuracion del libro contable ", "con la vision de gestion registrada. ",;
		              "Utilizada para exportacion de ingresos de ", "entidades de gestion configuradas en la vision." }		
		aHlpEng := {"Accounting book configuration code ", "with registered managerial vision. ",;
			          "Used to export balances of managerial ", " entities configured in the vision."}		
		PutHelp( "P."+cPerg+"15.", aHlpPor, aHlpEng, aHlpSpa, .T. )
		
		aHlpPor := {"Determine se deseja imprimir ou ", "nao entidades que tenham o saldo zerado."}		 		
		aHlpSpa := {"Determine si desea imprimir las ", "entidades que tengan el saldo igual a cero."}		
		aHlpEng := {"State whether or not you wish to print the ", "entities with balance equal to zero."}	
		PutHelp( "P."+cPerg+"16.", aHlpPor, aHlpEng, aHlpSpa, .T. )
	EndIf
	
ElseIf Alltrim(cPerg) == "CTBA420E"
	nOrdem := 1
	For nX :=1 To Len (aEntidades)
		If !aEntidades[nX][1]
			Exit
		Endif 
		
		cPrefix:=StrZero(nX+4,2)
		
		aAdd( aDados, {cPerg,StrZero(nOrdem,2),'Ent Cont ' + cPrefix + ' de: ?','¿De Ent Cont ' + cPrefix + ' ?','From Acc. Ent. ' + cPrefix + ': ?','MV_CH'+AllTrim(cValToChar(nOrdem + 15)),'C',9,0,0,'G','CTB420VldE()','MV_PAR'+AllTrim(cValToChar(nOrdem + 15)),'','','','','','','','','','','','','','','','','','','','','','','','','CV0','S','040','','',''} )	 
		aHlpPor := {"Entidade Contábil " + cPrefix, "inicial de exportação."}
		aHlpSpa := {"Entidad Contable " + cPrefix, "inicial de exportacion."}
		aHlpEng := {"Accounting Entity " + cPrefix, "Export Initial Accounting Entity"}
		PutHelp( "P."+cPerg+StrZero(nOrdem,2)+".", aHlpPor, aHlpEng, aHlpSpa, .T. )			
		nOrdem += 1
		
		aAdd( aDados, {cPerg,StrZero(nOrdem,2),'Ent Cont ' + cPrefix + ' até: ?','¿A Ent Cont ' + cPrefix + ': ?','To Acc. Ent. ' + cPrefix + ': ?','MV_CH'+AllTrim(cValToChar(nOrdem + 15)),'C',9,0,0,'G','CTB420VldE()','MV_PAR'+AllTrim(cValToChar(nOrdem + 15)),'','','','','','','','','','','','','','','','','','','','','','','','','CV0','S','040','','',''} )
		aHlpPor := {"Entidade Contábil " + cPrefix, "final de exportação."}
		aHlpSpa := {"Entidad Contable " + cPrefix, "final de exportacion."}
		aHlpEng := {"Accounting Entity " + cPrefix, "Export Final Accounting Entity"}
		PutHelp( "P."+cPerg+StrZero(nOrdem,2)+".", aHlpPor, aHlpEng, aHlpSpa, .T. )
		nOrdem += 1	
	Next
Endif

//
// Atualizando dicionário
//
dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aDados )
	If !SX1->( dbSeek( PadR( aDados[nI][1], nTam1 ) + PadR( aDados[nI][2], nTam2 ) ) )
		RecLock( "SX1", .T. )
		For nJ := 1 To Len( aDados[nI] )
			If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
				SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aDados[nI][nJ] ) )
			EndIf
		Next nJ
		MsUnLock()
	EndIf
Next nI

nRet := Len( aDados )

RestArea( aAreaDic )
RestArea( aArea )

Return nRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} CTB420VldE
Validação das perguntas de entidades adicionais

@author Pedro Alencar 
@since 14/01/2014
@version P12
@return lRet, Válido ou não
/*/
//-------------------------------------------------------------------------------------
Function CTB420VldE ()
	Local lRet := .T.
	Local cIdEntid := ""
	Local cValor := ""
	Local aAreaCV0 := CV0->(GetArea())
	Local nTamCod := TamSX3("CV0_CODIGO" )[ 1 ] 
	Local cParam := ""
	
	cParam := ReadVar()	
	If cParam $ "MV_PAR01#MV_PAR02"
		cIdEntid := "05"
	ElseIf cParam $ "MV_PAR03#MV_PAR04"
		cIdEntid := "06"
	ElseIf cParam $ "MV_PAR05#MV_PAR06"
		cIdEntid := "07"
	ElseIf cParam $ "MV_PAR07#MV_PAR08"
		cIdEntid := "08"
	ElseIf cParam $ "MV_PAR09#MV_PAR10"
		cIdEntid := "09"
	EndIf	
	
	cValor := AllTrim(&(cParam))
	
	DbSelectArea("CV0")
	DbSetOrder(1)
	If !Empty(cValor) .AND. !MsSeek(xFilial("CV0")+cIdEntid+PadR(cValor,nTamCod))
		lRet := .F.
		Help(,,'CTB420VldE',,OemToAnsi(STR0038),1,0) //'Entidade inválida!'
	Endif 
	
	CV0->(RestArea(aAreaCV0))
Return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} CTB420VldL
Validação da pergunta de livro contábil

@author Pedro Alencar 
@since 14/01/2014
@version P12
@return lRet, Válido ou não
/*/
//-------------------------------------------------------------------------------------
Function CTB420VldL ()	
	Local lRet := .T.
	Local cParam := ""
	Local cValor := ""
	Local aAreaCTN := CTN->(GetArea())
	Local nTamCod := TamSX3("CTN_CODIGO" )[ 1 ] 
	
	cParam := ReadVar()				
	cValor := AllTrim(&(cParam))
	
	DbSelectArea("CTN")
	CTN->(DbSetOrder(1))
	If !Empty(cValor) .AND. !MsSeek(xFilial("CTN")+PadR(cValor,nTamCod))
		lRet := .F.
		Help(,,'CTB420VldL',,OemToAnsi(STR0039),1,0) //'Código de Livro inválido!'
	Endif 
	
	CTN->(RestArea(aAreaCTN))
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CtSelFil
Função que retorna um vetor com todas as filiais dentro do range definido 
no de/até do pergunte, considerando a empresa corrente. Usado para popular 
o vetor aSelFil, na exportação de saldos contábeis com visão gerencial. 
  
@author Pedro Alencar	
@since 29/01/2014
@version P11.80 
@param aSM0, Relação de filiais retornadas da função AdmAbreSM0()
@return aRet, Filiais dentro do range definido no de/até do pergunte 
/*/
//-------------------------------------------------------------------
Static Function CtSelFil(aSM0)
	Local aRet := {}
	Local nCont := 0
	
	For nCont := 1 To Len(aSM0) 		
		If Upper(AllTrim(aSM0[nCont][1])) == Upper(AllTrim(cEmpAnt))
			If aSM0[nCont][2] >= __aCTBA420[5] .AND. aSM0[nCont][2] <= __aCTBA420[6]    
				aAdd(aRet, aSM0[nCont][2])
			Endif 
		Endif
	Next nCont

Return aRet
