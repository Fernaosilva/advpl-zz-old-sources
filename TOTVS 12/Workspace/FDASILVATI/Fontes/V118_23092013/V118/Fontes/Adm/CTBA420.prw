#Include "PROTHEUS.ch"
#Include "FWMVCDEF.CH"
#Include "CTBA420.CH"
Static lVersao := (VAL(GetVersao(.F.)) == 11 .And. GetRpoRelease() > "R6" .Or. VAL(GetVersao(.F.)) > 11) //indica se e release compativel
//-------------------------------------------------------------------
/*/{Protheus.doc} CTBA420
rotina que realiza a exportação de movimentos contábeis ou saldos do período,
em formato txt, para integração com sistemas externos.

@param clCell Celula que esta sendo atualizada

@return nil

@author Jandir Deodato
@since 03/01/2013
@version MP11.80 
/*/
//-------------------------------------------------------------------

Function CTBA420(aAutoCab)
Local lRet		:= .T.
Local aSays		:= {}
Local aSM0		:= Iif( FindFunction( "AdmAbreSM0" ) , AdmAbreSM0() , {} )
Local aButtons	:= {}
Local nOpca		:= 0
Local cX1Ordem:='0'// usado para contar a ordem do pergunte
local lCubo:=Iif(FindFunction('CTBisCUBE'),CTBisCube(),.F.)
Private l420Auto:=Iif(Valtype(aAutoCab)<> "U" .and. !Empty (aAutoCab),.T.,.F.)
Private cCadastro:= STR0001//'Exportação Txt de Movimentos Contábeis'
Private aEntidades:={}//array de verificação das entidades contabeis adicionais, com 5 posicoes
Default aAutocab:={}  // posiçao 01 - boleano indicando se a entidade contabil existe ou nao, posicao 02, texto do pergunte inicial em BRA, 
If lVersao			//posicao 03 - texto do pergunte final em BRA, posição 04 parametro do pergunte inicial e posição 05 parametro do pergunte final.
	IF Len( aSM0 ) <= 0
		Help(" ",1,"NOFILIAL")
		lRet:=.F.
	Endif
	//____________________________________________________
	//³ Variaveis utilizadas para parametros           
	//³MV_PAR01		Data Inicial?	
	//³	MV_PAR02		Data Final?	
	//³	MV_PAR03		Tipo de Exportacao	
	//³	MV_PAR04		Tipo de Saldo?	
	//³	MV_PAR05		Filial de?	
	//³	MV_PAR06		Filial ate?	
	//³	MV_PAR07		Conta contabil de:	
	//³	MV_PAR08		Conta Contabil ate:	
	//³	MV_PAR09		Centro de Custo de:	
	//³	MV_PAR10		Centro de Custo ate:	
	//³	MV_PAR11		Item Contabil de:	
	//³	MV_PAR12		Item Contabil ate:	
	//³	MV_PAR13		Classe de valor de:	
	//³	MV_PAR14		Classe de valor ate:	
	//³	MV_PAR15		Arquivo
	//³	MV_PAR16		Ent Cont5 de:	
	//³	MV_PAR17		Ent Cont5 ate:
	//³a partiro do MV 15, as proximas perguntas sao criadas ao pares, indicando as entidades contábeis
	//³ a partir da contagem das entidades gerenciais do sistema.
	//|______________________________________________________
	#IFDEF TOP
		If lRet
			CTB420CarE(@aEntidades)
			cX1Ordem:=Ctb420Enti(@aEntidades)
			lRet:=AjustaSX1("CTBA420",@cX1Ordem)
			If lRet
				If !lCubo 
					IF aEntidades[1][1] // para que sejam usadas as entidades adicionais, pelo menos existira a primeira entidade
						lRet:=.F.
					Endif
				Endif
				If lRet
					Pergunte("CTBA420",.F.)
					If !l420Auto
						AADD(aSays,STR0002)//'Esta rotina realiza a exportação de movimentos contábeis ou'
						AADD(aSays,STR0003)//'a exportação de saldos do período,em formato TXT,
						AADD(aSays,STR0029)//para a integração com sistemas externos.'
						AADD(aButtons, { 5,.T.,{|| Pergunte("CTBA420",.T. ) } } )
						AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If( CTBOk(), FechaBatch(), nOpca:=0 ) }} )
						AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

						FormBatch( cCadastro, aSays, aButtons )
					Else//rotina automatica. Carrego o pergunte com o array enviado
						CTB420CarP(aAutoCab,cX1Ordem)
						nOpca:=1
					Endif

					If nOpca == 1
						If MV_PAR03==1 //movimento contabil
							IF !IsBlind()
								MsgRun(STR0031,STR0030,{||lRet:=Ctb420Mov()})//"Aguarde, processamendo movimentos contábeis" - 'Exportação TXT Mov'
							Else
								lRet:=Ctb420Mov()
							Endif
						ElseIf MV_PAR03==2 //saldo Contabil
							If !IsBlind()
								MsgRun(STR0032,STR0030,{||lRet:=Ctb420Sald()})//"Aguarde, processamendo saldos contábeis" - 'Exportação TXT Mov'
							Else
								lRet:=Ctb420Sald()
							Endif
						Else
							Help(,,'CTB420NOEXP',,STR0004,1,0)//'Não foi informado um tipo de exportação válido.'
						Endif
					Endif
				Else
					Help(,,'CTB420NOCUB',,STR0025,1,0)//"Para usar esta rotinas com as Entidades Contábeis adicionais no sistema, é necessário configurar o parametro MV_CTBCUBE e recalcular os saldos."
				Endif
			Else
				Help(,,'CTB420PERG',,STR0005,1,0)//'Não foi possível encontrar o Pergunte CTBA420. Verifique a base de dados.'
			Endif
		Endif
		If lRet .and. nOpca==1 .and. !IsBlind()
			MsgInfo(STR0006+" " + MV_PAR15,cCadastro)//"Exportação realizada com sucesso! Arquivo gerado:"
		Endif
	#ELSE
		Help(,,'CTB420DBACCESS',,STR0007,1,0)//'Esta rotina pode ser utilizada somente vai Totvs DBAccess.'
		lRet:=.F.
	#ENDIF
Else
	Help(,,'CTB4201180',,STR0022,1,0)//"Para utilizar este recurso, é necessário o Release 11.80 do Protheus. Entre em contato com o suporte TOTVS."
	lRet:=.F.
Endif
Return lRet
//-------------------------------------------------------------------
/*{Protheus.doc} Ctb420Mov
Funcao de processamento das busca a partir dos dados do pergunte ( exportação de movimentos contabeis).
@author Jandir Deodato
@since 03/01/2013
@version MP11.80 
*/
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
cQuery+= "CT2_SEQLAN,CT2_EMPORI,CT2_FILORI,CT2_SEQHIS" + CRLF
cQuery+=" FROM "+ RetSqlName("CT2") + CRLF
cQuery+=" WHERE" + CRLF
If Empty(MV_PAR06) //filtro da filial
	If !Empty(MV_PAR05)
		Aadd(aErro,STR0008)//'Inconsistência na Filial de/até.'
		lRet:=.F.
	Else
		cQuery+=" CT2_FILIAL >=''"  + CRLF //colocada para iniciar o 'AND'
	Endif
Else
	cQuery+=" CT2_FILIAL >='"+xFilial("CT2",MV_PAR05)+"'" + CRLF
	cQuery+=" AND CT2_FILIAL <='"+xFilial("CT2",MV_PAR06)+"'" + CRLF
Endif
If Empty(MV_PAR02) //filtro da data
	If !Empty(MV_PAR01)
		Aadd(aErro,STR0009)//'Inconsistencia na Data de/até.'
		lRet:=.F.
	Endif
Else
	cQuery+=" AND" + CRLF
	cQuery+=" CT2_DATA BETWEEN'"+DtoS(MV_PAR01)+"'" + CRLF
	cQuery+=" AND '"+DTOS(MV_PAR02)+"'" + CRLF
Endif
If Empty(MV_PAR08)//filtro da conta contabil
	If !Empty(MV_PAR07)
		Aadd(aErro,STR0010)//'Inconsistência na Conta contábil de/até.'
		lRet:=.F.
	Endif
Else
	cQuery+=" AND" + CRLF
	cQuery+=" ((CT2_DEBITO >='"+MV_PAR07+"'" + CRLF
	cQuery+=" AND CT2_DEBITO <='"+MV_PAR08+"')" + CRLF
	cQuery+=" OR" + CRLF
	cQuery+=" (CT2_CREDIT >='"+MV_PAR07+"'" + CRLF
	cQuery+=" AND CT2_CREDIT <='"+MV_PAR08+"'))" + CRLF
Endif
If Empty(MV_PAR10)//filtro do centro de custo
	If !Empty(MV_PAR09)
		Aadd(aErro,STR0011)//'Inconsistência no Centro de Custo de/até.'
		lRet:=.F.
	Endif
Else
	cQuery+=" AND" + CRLF
	cQuery+=" ((CT2_CCD >='"+MV_PAR09+"'" + CRLF
	cQuery+=" AND CT2_CCD <='"+MV_PAR10+"')" + CRLF
	cQuery+=" OR" + CRLF
	cQuery+=" (CT2_CCC >='"+MV_PAR09+"'" + CRLF
	cQuery+=" AND CT2_CCC <='"+MV_PAR10+"'))" + CRLF
Endif
If Empty(MV_PAR12)//filtro do Item Contabil
	If !Empty(MV_PAR11)
		Aadd(aErro,STR0012)//'Inconsistência no Item Contábil de/até.'
		lRet:=.F.
	Endif
Else
	cQuery+=" AND" + CRLF
	cQuery+=" ((CT2_ITEMD >='"+MV_PAR11+"'" + CRLF
	cQuery+=" AND CT2_ITEMD <='"+MV_PAR12+"')" + CRLF
	cQuery+=" OR" + CRLF
	cQuery+=" (CT2_ITEMC >='"+MV_PAR11+"'" + CRLF
	cQuery+=" AND CT2_ITEMC <='"+MV_PAR12+"'))" + CRLF
Endif
If Empty(MV_PAR14)//filtro da Classe de Valor
	If !Empty(MV_PAR13)
		Aadd(aErro,STR0013)//'Inconsistência na Classe de Valor de/até.'
		lRet:=.F.
	Endif
Else
	cQuery+=" AND" + CRLF
	cQuery+=" ((CT2_CLVLDB >='"+MV_PAR13+"'" + CRLF
	cQuery+=" AND CT2_CLVLDB <='"+MV_PAR14+"')" + CRLF
	cQuery+=" OR" + CRLF
	cQuery+=" (CT2_CLVLCR >='"+MV_PAR13+"'" + CRLF
	cQuery+=" AND CT2_CLVLCR <='"+MV_PAR14+"'))" + CRLF
Endif
If Empty (MV_PAR04)
	Aadd(aErro,STR0014)//'Tipo de Saldo vazio.'
	lRet:=.F.
Else
	cQuery+=" AND" + CRLF
	cQuery+=" CT2_TPSALD ='"+MV_PAR04+"'" + CRLF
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
cQuery+=" AND D_E_L_E_T_ <> '*'" + CRLF
If Empty (MV_PAR15)//tipo de arquivo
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
	lRet:=Ctb420Txt(cAlias,MV_PAR03,MV_PAR15,aEntidades)
	(cAlias)->(dbCloseArea())
Endif

RestArea(aArea)
Return lRet



//-------------------------------------------------------------------
/*{Protheus.doc} Ctb420Hist(cFilCT2,dData,cLote,cSbLote,cDoc,cSeqLan,cTpSaldo,cEmpOri,cFilOri,cMoeda,cSeqHist)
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

@return cHist  Retorna o histórico completo do lançamento contábil

@author Jandir Deodato
@since 03/01/2013
@version MP11.80 
*/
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
/*{Protheus.doc} CTB420Txt
Funcao de geracao do arquivo txt para exportacao

@param cAlias Alias que sera utilizado para a exportacao txt
@param nOpc  Opcao de geracao - 1 - Movimentos contabeis, 2 - Saldos contabeis
@param cFileTxt - diretorio do arquivo Txt que sera gravado
@param aEntidades - Array com as entidades contabeis

@return lRet boleano Determina se a operacao foi realizada com sucesso


@author Jandir Deodato
@since 03/01/2013
@version MP11.80 
*/
//-------------------------------------------------------------------

Function CTB420Txt(cAlias,nOpc,cFilePath,aEntidades)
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
Default nOpc  :=1


If Select(cAlias)>0
	If Right(cFilePath,1)== "\"
		cFilePath := left(cFilePath ,len(cFilePath)-1)
	EndIf
	nX:=AT("\",cFilePath) //caso venha diretorio\arquivo, tento gravar o diretorio 
	cFileTxt:=cFilePath
	If nX > 0
		 While nX > 0
			cFileTxt:=SubStr(cFileTxt,nX+1)
			nX:=AT("\",cFileTxt) 
		Enddo
		cFilePath:=SubStr(cFilePath,1,(len(cFilePath)-Len(cFiletxt))-1)
		If !ExistDir(cFilePath)
			If makeDir(cFilePath)==0
				cFileTxt:=cFilePath+"\"+cFileTxt
			Else
				Help(,,'CTB420ERRDIR',,STR0020 + STR(FERROR()),1,0)//"O Arquivo não foi criado:"
				lRet:=.F.
			Endif
		Else
			cFileTxt:=cFilePath+"\"+cFileTxt
		EndIf
	Endif
	If lREt
		nHandle := FCreate(cFileTxt)
		If nHandle >0
			(cAlias)->(dbGoTop())
			If (cAlias)->(!BOF()) .and. (cAlias)->(!EOF())
				If nOpc==2//saldos, chumbando historico
					dDtHistIn:=Iif(Empty(MV_PAR01),FirstDay(dDatabase),MV_PAR01)
					dDtHistFi:=Iif(Empty(MV_PAR02),LastDay(dDatabase),MV_PAR02)
					//cHist:=STR0023+" " + StrZero(Day(dDtHistIn),2)+'/'+StrZero(Month(dDtHistIn),2)+'/'+cValToChar(Year(dDtHistIn))+" " //"Saldo do período de"
					cHist+=STR0033+ " " + StrZero(Day(dDtHistFi),2)+'/'+StrZero(Month(dDtHistFi),2)+'/'+cValToChar(Year(dDtHistFi))//''Saldo do período até
					cHist:=Padr(cHist,250)
				Endif
				While (cAlias)->(!EOF())
					cLinha:=Padr(cEmpAnt,2)//Empresa 
					cFilCT2:=(cAlias)->(FILIAL)
					cLinha+=Padr(cFilCT2,12)
					If nOpc == 1//movimentos contábeis
						dData:=StoD((cAlias)->(DATA))
						cLote:=(cAlias)->(LOTE)
						cSbLote:=(cAlias)->(SBLOTE)
						cDoc:=(cAlias)->(DOC)
						cSeqLan:=(cAlias)->(CT2_SEQLAN)
						cEmpOri:=(cAlias)->(CT2_EMPORI)
						cFilOri:=(cAlias)->(CT2_FILORI)
					Else//saldos contábeis
						IF 	(cAlias)->ATUSLD == 0//nao exportar linhas zeradas.
							(cAlias)->(DbSkip())
							Loop
						Endif
						dData:=(Iif(!Empty(MV_PAR02),MV_PAR02,LastDay(dDataBase)))
						cLote:='000001'
						cSbLote:='001'
						cDoc:=(Iif(Empty(cDoc),'000001',Soma1(cDoc)))
					Endif
					cLinha+=StrZero(Day(dData),2)+'/'+StrZero(Month(dData),2)+'/'+cValToChar(Year(dData))//garantindo o formato correto, sem dependender do set date
					cLInha+=Padr(cLote,6)
					cLinha+=Padr(cSbLote,3)
					cLinha+=PadR(cDoc,6)
					cMoeda:=(cAlias)->(MOEDA)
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
						If (cAlias)->ATUSLD > 0
							cLinha+="CR"
						ElseIF (cAlias)->ATUSLD < 0
							cLinha+="DB"
						Endif
						cLinha+=Padr((cAlias)->TPSALDO,1)
						cLinha+=Padr((cAlias)->CONTA,70)
						cLinha+=Padr((cAlias)->CUSTO,20)
						cLinha+=Padr((cAlias)->ITEM,20)
						cLinha+=Padr((cAlias)->CLVL,20)
						cLinha+=PADL(Transform(ABS((cAlias)->(ATUSLD)),"@E 99999999999999.99"),17)
						If lCubo//se o cubo nao estiver ligado, nao ira gerar informacoes das contas adicionais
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
						cLinha+=cHist
						(cAlias)->(DbSkip())
					Endif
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
RestArea(aAreacAlias)
RestArea(aArea)
Return lRet



//-------------------------------------------------------------------
/*{Protheus.doc} CTB420Enti(aEntidades)
Funcao que retorna do pergunte os valores das entidades

@param aEntidades array contendo se as entidades existem e campo para gravar o valor do pergunte

@return cX1Ordem ultima ordem encontrada no arquivo SX1


@author Jandir Deodato
@since 03/01/2013
@version MP11.80 
*/
//-------------------------------------------------------------------

Static Function CTB420Enti(aEntidades)
Local aArea:=GetArea()
Local aAreaSX1:=SX1->(GetArea())
Local cGrupo:=Padr("CTBA420",Len(SX1->X1_GRUPO))
Local cOrdem:=Padr("15",Len(SX1->X1_ORDEM))//deve começar pelo 15, que é já o pergunte padrão
Local nX:=0
Local cX1Ordem:='0'
SX1->(dbSetOrder(1))
If SX1->(dbSeek(cGrupo+cOrdem))
	cX1Ordem:=SX1->X1_ORDEM
	SX1->(dbSkip())//achei o primeiro do padrao. No mínimo deve ser a proxima linha
	For nX:=1 to len(aEntidades)
		If !aEntidades[nX][1] // se encontrar uma que não existe, já deve abortar
			Exit
		Endif
		While SX1->(!EOF()) .and. SX1->X1_GRUPO==cGrupo
			IF aEntidades[nX][2] $ SX1->X1_PERGUNT
				aEntidades[nX][4]:=SX1->X1_VAR01
				SX1->(dbSkip())//o proximo pergunte e o 'ate'
				aEntidades[nX][5]:=SX1->X1_VAR01
				cX1Ordem:=SX1->X1_ORDEM
				SX1->(dbSkip())
				Exit//se encontrar, deve procurar a proxima entidade. Deverao estar na sequencia.
			Endif	
			cX1Ordem:=SX1->X1_ORDEM
			SX1->(dbSkip())
		EndDo
	Next
Endif
RestArea(aAreaSX1)
RestArea(aARea)
Return cX1Ordem



//-------------------------------------------------------------------
/*{Protheus.doc} AjustaSX1
Ajuste de perguntas para novas entidades contábeis

@param cPerg Pergunte a ser atualizado
@param cX1Ordem Ordem inicial para incluir o pergunte das entidades

@return lRet Indica se foi possível ou nao a inclusao dos perguntes adicionais

@author Jandir Deodato
@since 03/01/2013
@version MP11.80 
*/
//-------------------------------------------------------------------

Static Function AjustaSX1(cPerg,cX1Ordem)
LOCAL aSavArea := GetArea()
LOCAL aAreaSX1:=SX1->(GetArea())
LOCAL aHelpPor := {}
LOCAL aHelpIng := {}
LOCAL aHelpEsp := {}
Local nX:=0
Local lRet:=.T.
Local lLooping:=.F.
Default cX1Ordem:='0'
// 01-X1_GRUPO,02-X1_ORDEM,03-X1_PERGUNT,04-X1_PERSPA,05-X1_PERENG,06-X1_VARIAVL,07-X1_TIPO,08-X1_TAMANHO,09-X1_DECIMAL,10-X1_PRESEL,11-X1_GSC,12-X1_VALID,13-X1_F3
// 14-X1_GRPSXG,15-X1_PYME,16-X1_VAR01,17-X1_DEF01,18-X1_DEFSPA1,19-X1_DEFENG1,20-X1_CNT01,21-X1_DEF02,22-X1_DEFSPA2,
// 23-X1_DEFENG2,24-X1_DEF03,25-X1_DEFSPA3,26-X1_DEFENG3,27-X1_DEF04,28-X1_DEFSPA4,29-X1_DEFENG4,30-X1_DEF05,31-X1_DEFSPA5,
// 32-X1_DEFENG5,33-HelpPor,34-HelpSpa,35-HelpEng,36-X1_HELP
BEGIN TRANSACTION
	If !(cX1Ordem =='0')
		For nX :=1 To Len (aEntidades)
			If  aEntidades[nX][1] .and. (Empty(aEntidades[nX][4]) .or. Empty(aEntidades[nX][5]))//verifica se existe a entidade e se existe o parametro
				cX1Ordem:=Soma1(cX1Ordem)
				aHelpPor:={}
				aHelpEsp:={}
				aHelpIng:={}
				Aadd(aHelpPor,'Entidade Contábil'+" " +STRZERO(nX+4,2))
				Aadd(aHelpEsp,'Entidad Contable'+" "+STRZERO(nX+4,2))
				If !lLooping
					Aadd(aHelpPor,'inicial de exportação.')
					Aadd(aHelpEsp,'inicial de exportacion.' )
					Aadd(aHelpIng,'Export Initial Accounting Entity'+" " +STRZERO(nX+4,2) )
				Else
					Aadd(aHelpPor,'final de exportação')
					Aadd(aHelpEsp,'final de exportacion.')
					Aadd(aHelpIng,'Export Final Accounting Entity'+ " " +STRZERO(nX+4,2))
				Endif

//       01    02        03                               04                        05                             06      07 080910 11 12  13   14    15    16               17 18 19 20  21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36
				If !lLooping
					PutSx1( cPerg,cX1ORdem,'Ent Cont'+" "+AllTrim(STR((nX+4)))+" "+"de:",'De Ent Cont'+" "+AllTrim(STR((nX+4)))+":","From Acc. Ent."+" "+AllTrim(STR((nX+4)))+":",'MV_CH1','C',9,0,0,'G','','CV0','040','S','MV_PAR'+Alltrim(cX1ORdem),'','' ,'','','','' ,' ','','','','','','','','','','','','','')
					lLooping:=.T.
				Else
					PutSx1( cPerg,cX1ORdem,'Ent Cont'+" "+AllTrim(STR((nX+4)))+" "+"até:",'A Ent Cont'+" "+AllTrim(STR((nX+4)))+":",'To Acc. Ent.'+" "+AllTrim(STR((nX+4)))+":",'MV_CH1','C',9,0,0,'G','','CV0','040','S','MV_PAR'+AllTrim(cX1ORdem),'','' ,'','','','' ,' ','','','','','','','','','','','','','')
					lLooping:=.F.
				Endif
				PutSX1Help("P."+cPerg+cX1ORdem+".",aHelpPor, aHelpIng, aHelpEsp)
				If lLooping
					nX--//volto o contador
				Endif
			Endif
		Next
//alteracao do help da data inicial
		aHelpPor:={}
		Aadd(aHelpPor,'Data inicial dos movimentos')
		Aadd(aHelpPor,'para exportação.')
		PutSX1Help("P.CTBA42001.",aHelpPor,,,.T.)
		//alteracao do help do tipo de exportacao
		aHelpPor:={}
		Aadd(aHelpPor,'Define que tipo de informação')
		Aadd(aHelpPor,'contábil será exportada. Se a opção')
		Aadd(aHelpPor,'for Movimentos, serão exportados todos')
		Aadd(aHelpPor,'os lançamentos contábeis do período. Se')
		Aadd(aHelpPor,'a opção for Saldos, serão exportados')
		Aadd(aHelpPor,'os saldos das contas do período.')

		PutSX1Help("P.CTBA42003.",aHelpPor,,,.T.)
	Else
		lRet:=.F.
	Endif
END TRANSACTION
RestArea(aAreaSX1)
RestArea(aSavArea)

Return lRet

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

STATIC FUNCTION CTB420CarE(aEntidades)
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
/*/
//-------------------------------------------------------------------

Function Ctb420Sald()
Local cAlias
Local aRet:={}
Local lRet:=.T.
Local lCubo:=Iif(FindFunction('CTBisCUBE'),CTBisCube(),.F.)

If lCubo // se utilizar cubo contábil, os saldos serao gerados pela CVX
	aRet:=C420GetCub()
Else//caso nao use cubo e nao use as entidades contabeis adicionais, o saldo e resgatado das tabelas do padrao
	aRet:=C420GetSld()
Endif

lRet:=aREt[1]
If lRet
	cAlias:=aRet[2]
	lRet:=Ctb420Txt(cAlias,MV_PAR03,MV_PAR15,aEntidades)
	(cAlias)->(dbCloseArea())
Endif

Return lRet



//-------------------------------------------------------------------------------------
/*{Protheus.doc} C420GetSld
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
TPSALDO		Tipo de Saldo


@return lRet	Sucesso ou não
@return cRetAlias	Nome do arquivo temporário
@author Jandir Deodato
@since 03/01/2013
@version MP11.80 
*/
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
	If !Empty(MV_PAR08)//filtro da conta contabil
		cQuery+=" CONTA >='"+MV_PAR07+"'" + CRLF
		cQuery+="AND CONTA <='"+MV_PAR08+"'AND" + CRLF

	Endif
//--
	If !Empty(MV_PAR10)//filtro do centro de custo
		cQuery+=" CUSTO >='"+MV_PAR09+"'" + CRLF
		cQuery+=" AND CUSTO <='"+MV_PAR10+"' AND" + CRLF
	Endif
//---
	If !Empty(MV_PAR12)//filtro do Item Contabil
		cQuery+=" ITEM >='"+MV_PAR11+"'" + CRLF
		cQuery+=" AND ITEM <='"+MV_PAR12+"' AND " + CRLF
	Endif
//-----
	If !Empty(MV_PAR14)//filtro da Classe de Valor
		cQuery+=" CLVL >='"+MV_PAR13+"'" + CRLF
		cQuery+=" AND CLVL <='"+MV_PAR14+"' AND " + CRLF
	Endif
	cQuery+=" TPSALDO='"+MV_PAR04+"'" + CRLF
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
/*{Protheus.doc} CTB420CTI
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
*/
//-------------------------------------------------------------------------------------
Static Function CTB420CTI()
Local cQuery	:= ""
Local cTabCTI	:=CriaTrab(,.F.)
Local dDataIni	:= Iif(!Empty(MV_PAR01),MV_PAR01,FirstDay(dDataBase))
Local dDataFim	:= Iif(!Empty(MV_PAR02),MV_PAR02,LastDay(dDataBase))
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
If Empty (MV_PAR04)
	Aadd(aErro,STR0014)//'Tipo de Saldo vazio.'
	lRet:=.F.
Else
	cQuery+=" CTI.CTI_TPSALD ='"+MV_PAR04+"' AND " + CRLF
Endif

If Empty(MV_PAR06)//filtro de filial
	If !Empty (MV_PAR05)
		Aadd(aErro,STR0008)//'Inconsistência na Filial de/até.'
		lRet:=.F.
	Endif
Else
	cQuery += "			CTI.CTI_FILIAL >= '" + xFilial("CTI",MV_PAR05) + "' and" + CRLF
	cQuery += "			CTI.CTI_FILIAL <= '" + xFilial("CTI",MV_PAR06) + "' and" + CRLF
Endif
If Empty(MV_PAR08)//filtro da conta contabil
	If !Empty(MV_PAR07)
		Aadd(aErro,STR0010)//'Inconsistência na Conta contábil de/até.'
		lRet:=.F.
	Endif
Endif
//--
If Empty(MV_PAR10)//filtro do centro de custo
	If !Empty(MV_PAR09)
		Aadd(aErro,STR0011)//'Inconsistência no Centro de Custo de/até.'
		lRet:=.F.
	Endif
Endif
//---
If Empty(MV_PAR12)//filtro do Item Contabil
	If !Empty(MV_PAR11)
		Aadd(aErro,STR0012)//'Inconsistência no Item Contábil de/até.'
		lRet:=.F.
	Endif
Endif
//-----
If Empty(MV_PAR14)//filtro da Classe de Valor
	If !Empty(MV_PAR13)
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
cQuery+=" CTI.CTI_TPSALD ='"+MV_PAR04+"' AND " + CRLF
If !Empty(MV_PAR06)//filtro de filial
	cQuery += "			CTI.CTI_FILIAL >= '" + xFilial("CTI",MV_PAR05) + "' and" + CRLF
	cQuery += "			CTI.CTI_FILIAL <= '" + xFilial("CTI",MV_PAR06) + "' and" + CRLF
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
If Empty (MV_PAR15)//tipo de arquivo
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
/*{Protheus.doc} CTB420CT4
Devolve os saldos e movimentos dos itens contábeis

É devolvido um arquivo temporário com os campos:
FILIAL		Filial
MOEDA		Moeda
TPSALDO		Tipo do Saldo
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
*/
//-------------------------------------------------------------------------------------
Static Function CTB420CT4(cTabCTI)
local cQuery	:= ""
Local cTabCT4	:= CriaTrab(,.F.)
Local dDataIni	:= Iif(!Empty(MV_PAR01),MV_PAR01,FirstDay(dDataBase))
Local dDataFim	:= Iif(!Empty(MV_PAR02),MV_PAR02,LastDay(dDataBase))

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
If !Empty (MV_PAR04)
	cQuery+=" CT4.CT4_TPSALD ='"+MV_PAR04+"' AND " + CRLF
Endif

If !Empty(MV_PAR06)//filtro de filial
	cQuery += "			CT4.CT4_FILIAL >= '" + xFilial("CT4",MV_PAR05) + "' and" + CRLF
	cQuery += "			CT4.CT4_FILIAL <= '" + xFilial("CT4",MV_PAR06) + "' and" + CRLF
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
cQuery+=" CT4.CT4_TPSALD ='"+MV_PAR04+"' AND " + CRLF
If !Empty(MV_PAR06)//filtro de filial
	cQuery += "			CT4.CT4_FILIAL >= '" + xFilial("CT4",MV_PAR05) + "' and" + CRLF
	cQuery += "			CT4.CT4_FILIAL <= '" + xFilial("CT4",MV_PAR06) + "' and" + CRLF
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
/*{Protheus.doc} CTB420CT3
Devolve os saldos e movimentos dos centros de custos

É devolvido um arquivo temporário com os campos:
FILIAL		Filial
MOEDA		Moeda
TPSALDO		Tipo de Saldo
CONTA		Código da conta
CUSTO		Código do centro de custo
ITEM		Em branco
CLVL		Em branco
ANTSLD		Saldo anterior
CRD			Crédito no período
DEB			Débito no período
MOV			Movimento no período
ATUSLD		Saldo no fim do período


@param cTabCTI	Arquivo temporário  com os saldos das entidades contábeis até o nível de classe de valor
@param cTabCT4	Arquivo temporário  com os saldos das entidades contábeis até o nível de item cotábil

@return cTabCT3	Nome do arquivo temporário
@author Jandir Deodato
@since 03/01/2013
@version MP11.80
*/
//-------------------------------------------------------------------------------------
Static Function CTB420CT3(cTabCTI, cTabCT4)
Local cQuery	:= ""
Local cTabCT3	:= CriaTrab(,.F.)
Local dDataIni	:= Iif(!Empty(MV_PAR01),MV_PAR01,FirstDay(dDataBase))
Local dDataFim	:= Iif(!Empty(MV_PAR02),MV_PAR02,LastDay(dDataBase))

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
If !Empty (MV_PAR04)
	cQuery+=" CT3.CT3_TPSALD ='"+MV_PAR04+"' AND " + CRLF
Endif
If !Empty(MV_PAR06)//filtro de filial
	cQuery += "			CT3.CT3_FILIAL >= '" + xFilial("CT3",MV_PAR05) + "' and" + CRLF
	cQuery += "			CT3.CT3_FILIAL <= '" + xFilial("CT3",MV_PAR06) + "' and" + CRLF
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
If !Empty (MV_PAR04)
	cQuery+=" CT3.CT3_TPSALD ='"+MV_PAR04+"' AND " + CRLF
Endif
If !Empty(MV_PAR06)//filtro de filial
	cQuery += "			CT3.CT3_FILIAL >= '" + xFilial("CT3",MV_PAR05) + "' and" + CRLF
	cQuery += "			CT3.CT3_FILIAL <= '" + xFilial("CT3",MV_PAR06) + "' and" + CRLF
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
TPSALDO		Tipo de Saldo
CONTA		Código da conta
CUSTO		Em branco
ITEM		Em branco
CLVL		Em branco
ANTSLD		Saldo anterior
CRD			Crédito no período
DEB			Débito no período
MOV			Movimento no período
ATUSLD		Saldo no fim do período



@param cTabCTI	Arquivo temporário  com os saldos das entidades contábeis até o nível de classe de valor
@param cTabCT4	Arquivo temporário  com os saldos das entidades contábeis até o nível de item cotábil
@param cTabCT3	Arquivo temporário  com os saldos das entidades contábeis até o nível de centro de custo

@return cTabCT7	Nome do arquivo temporário
@author Jandir Deodato
@since 03/01/2013
@version MP11.80
/*/
//-------------------------------------------------------------------------------------
Static Function CTB420CT7(cTabCTI, cTabCT4, cTabCT3)
Local cQuery	:= ""
Local cTabCT7	:= CriaTrab(,.F.)
Local dDataIni	:= Iif(!Empty(MV_PAR01),MV_PAR01,FirstDay(dDataBase))
Local dDataFim	:= Iif(!Empty(MV_PAR02),MV_PAR02,LastDay(dDataBase))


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
If !Empty (MV_PAR04)
	cQuery+=" CT7.CT7_TPSALD ='"+MV_PAR04+"' AND " + CRLF
Endif
If !Empty(MV_PAR06)//filtro de filial
	cQuery += "			CT7.CT7_FILIAL >= '" + xFilial("CT7",MV_PAR05) + "' and" + CRLF
	cQuery += "			CT7.CT7_FILIAL <= '" + xFilial("CT7",MV_PAR06) + "' and" + CRLF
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
If !Empty (MV_PAR04)
	cQuery+=" CT7.CT7_TPSALD ='"+MV_PAR04+"' AND " + CRLF
Endif
If !Empty(MV_PAR06)//filtro de filial
	cQuery += "			CT7.CT7_FILIAL >= '" + xFilial("CT7",MV_PAR05) + "' and" + CRLF
	cQuery += "			CT7.CT7_FILIAL <= '" + xFilial("CT7",MV_PAR06) + "' and" + CRLF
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
/*{Protheus.doc} CTB420CarP(aAutoCab)
Carrega o pergunte com o array da rotina automatica.

@param aAutocab Array contendo os valores para o pergunte da rotina
@Param cX1Ordem	Indica qual a quantidade maxima do pergute CTBA420

@return Nil

@author Jandir Deodato
@since 03/01/2013
@version MP11.80
*/
//-------------------------------------------------------------------
Static Function CTB420CarP(aAutoCab,cX1Ordem)
Local nX:=0
Local nPos:=0
Local nX1ORdem:=Val(cX1Ordem)
For nX:=1 to nX1Ordem
	nPos:=aScan(aAutoCab, { |x| UPPER(AllTrim(x[1])) == "MV_PAR"+StrZero(nX,2) })
	IF nPos>0
		&("MV_PAR"+StrZero(nX,2)):=aAutoCab[nPos][2]
	Else
		If nX==3
			&("MV_PAR"+StrZero(nX,2)):=0
		Else
			&("MV_PAR"+StrZero(nX,2)):=''
		Endif
	Endif
Next
For nX:=1 to len (aEntidades)
	If aEntidades[Nx][1]
		nPos:=aScan(aAutoCab, { |x| UPPER(AllTrim(x[1])) == "ENTCONT"+StrZero(nX+4,2)+"DE" })
		If nPos>0
			&(aEntidades[Nx][4]):=aAutoCab[nPos][2]
		Else
			&(aEntidades[Nx][4]):=''
		Endif
		nPos:=aScan(aAutoCab, { |x|  UPPER(AllTrim(x[1])) == "ENTCONT"+StrZero(nX+4,2)+"ATE" })
		If nPos>0
			&(aEntidades[Nx][5]):=aAutoCab[nPos][2]
		Else
			&(aEntidades[Nx][5]):=''
		Endif
	Else
		Exit
	Endif
Next

Return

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
/*{Protheus.doc} CTBA420Cop(cEmp,cFil,lRpc,cTabela,cQuery,lExclui)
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
*/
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
/*{Protheus.doc} C420GetCub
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
TPSALDO		Tipo de Saldo


@return lRet	Sucesso ou não
@return cRetAlias	Nome do arquivo temporário
@author Jandir Deodato
@since 03/01/2013
@version MP11.80
*/
//-------------------------------------------------------------------------------------

Function C420GetCub()
Local cAlias
Local cQuery
Local dDataIni	:= Iif(!Empty(MV_PAR01),MV_PAR01,FirstDay(dDataBase))
Local dDataFim	:= Iif(!Empty(MV_PAR02),MV_PAR02,LastDay(dDataBase))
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

If Empty (MV_PAR04)
	Aadd(aErro,STR0014)//'Tipo de Saldo vazio.'
	lRet:=.F.
Else
	cQuery+=" AND CVX_TPSALD ='"+MV_PAR04+"' " + CRLF
Endif

If Empty(MV_PAR06)//filtro de filial
	If !Empty (MV_PAR05)
		Aadd(aErro,STR0008)//'Inconsistência na Filial de/até.'
		lRet:=.F.
	Endif
Else
	cQuery += "	AND	CVX_FILIAL >= '" + xFilial("CVX",MV_PAR05) + "'" + CRLF
	cQuery += "	AND	CVX_FILIAL <= '" + xFilial("CVX",MV_PAR06) + "' " + CRLF
Endif
If Empty(MV_PAR08)//filtro da conta contabil
	If !Empty(MV_PAR07)
		Aadd(aErro,STR0010)//'Inconsistência na Conta contábil de/até.'
		lRet:=.F.
	Endif
Else
	cQuery+="  AND CVX_NIV01 >='"+MV_PAR07+"'" + CRLF
	cQuery+=" AND CVX_NIV01 <='"+MV_PAR08+"'" + CRLF

Endif
//--
If Empty(MV_PAR10)//filtro do centro de custo
	If !Empty(MV_PAR09)
		Aadd(aErro,STR0011)//'Inconsistência no Centro de Custo de/até.'
		lRet:=.F.
	Endif
Else
	cQuery+="  AND CVX_NIV02 >='"+MV_PAR09+"'" + CRLF
	cQuery+=" AND CVX_NIV02 <='"+MV_PAR10+"' " + CRLF
Endif
//---
If Empty(MV_PAR12)//filtro do Item Contabil
	If !Empty(MV_PAR11)
		Aadd(aErro,STR0012)//'Inconsistência no Item Contábil de/até.'
		lRet:=.F.
	Endif
Else
	cQuery+=" AND CVX_NIV03 >='"+MV_PAR11+"'" + CRLF
	cQuery+=" AND CVX_NIV03 <='"+MV_PAR12+"'  " + CRLF
Endif
//-----
If Empty(MV_PAR14)//filtro da Classe de Valor
	If !Empty(MV_PAR13)
		Aadd(aErro,STR0013)//'Inconsistência na Classe de Valor de/até.'
		lRet:=.F.
	Endif
Else
	cQuery+=" AND CVX_NIV04 >='"+MV_PAR13+"'" + CRLF
	cQuery+=" AND CVX_NIV04 <='"+MV_PAR14+"' " + CRLF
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
If Empty (MV_PAR15)//tipo de arquivo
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
