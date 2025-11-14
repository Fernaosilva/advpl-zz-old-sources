#Include 'Protheus.ch'
#INCLUDE "FWBROWSE.CH"
#INCLUDE "TECA850.CH"

//Itens da Proposta
#DEFINE P_MARCA  1
#DEFINE P_PROPOS 2
#DEFINE P_REVISA 3
#DEFINE P_OPORTU 4
#DEFINE P_CLIENT 5
#DEFINE P_LOJA   6 
#DEFINE P_NOME   7
#DEFINE P_DATA   8
#DEFINE P_TIPO   9

//Itens do browse de base de atendimento
#DEFINE B_MARCA  1
#DEFINE B_CODPRO 2
#DEFINE B_DESCRI 3
#DEFINE B_NUMSER 4
#DEFINE B_SITE   5
#DEFINE B_CODFAB 6
#DEFINE B_LOJFAB 7

//Itens de resursos humanos
#DEFINE ITEMRH_PRODUT	1
#DEFINE ITEMRH_CARGO 	2
#DEFINE ITEMRH_FUNCAO	3
#DEFINE ITEMRH_PERINI	4
#DEFINE ITEMRH_PERFIM	5
#DEFINE ITEMRH_TURNO		6
#DEFINE ITEMRH_QTD		7
#DEFINE ITEMRH_CODTFF	8
#DEFINE ITEMRH_SEQTRN	9
#DEFINE ITEMRH_RECLOC	10
#DEFINE ITEMRH_FILTFF	11

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TECA850

Gera do contrato no GCT
@author Serviços
@since 31/10/13
@version P11 R9

@return  .T. 
/*/
//--------------------------------------------------------------------------------------------------------------------

Function TECA850()

Local oWizard		:= Nil			// objeto para criação do assistente
Local oPanel		:= Nil			// objeto para criação do Panel que conterá o Assistente
Local oPesq		:= Nil			// objeto para criação da Pesquisa da Proposta Comercial
Local oPesq2		:= Nil			// objeto para criação da Pesquisa da Base de Atendimento
Local oLbxProp	:= Nil			// oBjeto para criação de um ListBox da Proposta Comercial
Local oLbxBase	:= Nil
Local oOk			:= Nil
Local oNo			:= Nil

Local nTamTpCont	:= TamSx3("CN9_TPCTO")[1]
Local nTamCnPag	:= TamSx3("E4_CODIGO")[1]
Local nTamTpPl	:= TamSx3("CNL_CODIGO")[1]
Local nTamInd		:= TamSx3("CN6_CODIGO")[1]
Local nCont		:= 0
Local nPerCau		:= 0

Local aSize		:= FWGetDialogSize(oMainWnd)
Local aProposta	:= 	{}
Local aPeriodo	:= 	{STR0001,STR0002,STR0003, STR0004}  //"1 Mês"###"3 Meses"###"6 Meses"###"1 Ano"
Local aCombo		:=	{STR0005, STR0006}//"Sim"###"Não"
Local aCombo2		:=	{STR0005, STR0006}//"Sim"###"Não"
Local aCombo3		:=	{STR0005, STR0006}//"Sim"###"Não"
Local aMeses		:=	{1,3,6,12}
Local aBase		:=	{}
Local aData		:=	{}
Local aBaseAt		:= {}

Local cPesq		:= Space(40) 
Local cPesq2		:= Space(40) 
Local cPeriodo	:= ""
Local cCombo		:= ""
Local cCombo2		:= ""
Local cCombo3		:= ""
Local cNrCont		:= CriaVar("CN9_NUMERO", .T.)
Local cLblNrCont	:= Alltrim(RetTitle("CN9_NUMERO"))
Local nSaveSx8Len	:= GetSx8Len()
Local lWhenNrCont	:= GetSx3Cache("CN9_NUMERO","X3_VISUAL") <> "V" 
Local cTpCont		:= Space(nTamTpCont)
Local cCnPag		:= Space(nTamCnPag)
Local cTpPl		:= Space(nTamTpPl)
Local cIndice		:= Space(nTamInd)
Local cCliProp		:= ""
Local cLjProp		:= ""
Local cOporProp	:= ""
Local cCodProp		:= ""
Local cRevProp		:= ""

Local bFinish		:= NIL

Local lGera		:= .F.

Local dDtFim		:= cToD("")
Local dDtIni		:= dDataBase

Private aItXPl	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 - Mostra Lancamentos   S/N                          ³
//³ mv_par02 - Aglut Lancamentos    S/N                          ³
//³ mv_par03 - Lancamentos Online   S/N                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetKey(VK_F12,{|| Pergunte("CNT100",.T.)})

oOk:= LoadBitMap(GetResources(), "LBOK")
oNo:= LoadBitMap(GetResourceS(), "LBNO")
aProposta := At850Prop(aMeses[1])		//Carrega informações da proposta comercial

bFinish		:= {||lGera := At850VldTd(cTpCont, cCombo, cIndice, cCnPag, cTpPl, dDtIni, dDtFim, cNrCont)}

oWizard:= ApWizard():New(STR0007, STR0008, STR0007, STR0008,{|| .T.},{|| .T.},.T.,/*sem uso*/, /*sem uso*/,.T.,{aSize[1], aSize[2], aSize[3], aSize[4]})//"Assistente"###"Assistente para Geração de Contrato integrado com GCT"###"Assistente"###"Assistente para Geração de Contrato integrado com GCT"
oWizard:NewPanel(STR0009, STR0010,{|| .T.}, {||At850VldPr(oLbxProp)}, {||.T.}, .T., {|| .T.})//"Proposta Comercial"###"Selecione a Proposta Comercial para Geração de Contrato no GCT"
oWizard:NewPanel(STR0011, STR0012, {|| .T.}, {|| At850VldBa(oLbxBase)}, {|| .T.}, .T., {||At850Base(oLbxProp,oLbxBase,@aBase)})//"Base de Atendimento"###"Selecione a Base de Atendimento"
oWizard:NewPanel(STR0013, STR0014,{|| .T.}, {|| .T.}, bFinish, .T., {|| .T.})//"Informações para o Contrato"###"Informe os detalhes para geração do contrato."

oPanel:= oWizard:getPanel(2)
	@ 001,005 SAY STR0009 OF oPanel PIXEL SIZE 100,9 //"Proposta Comercial"
	@ 010,007 MsGet oPesq VAR cPesq OF oPanel SIZE 105,10 PIXEL
	@ 010,115 BUTTON STR0015 SIZE 30,12 OF oPanel PIXEL Action(Tk040Busca(@oLbxProp, cPesq, @oPesq, .T.)) //"Pequisar"
	@ 010,150 BUTTON STR0016 SIZE 30,12 OF oPanel PIXEL Action(Tk040Busca(@oLbxProp, cPesq, @oPesq, .F.)) //"Proximo"
	@ 010,185 SAY STR0017 OF oPanel PIXEL SIZE 90,9 //"Proposta do(s) último(s)"
	@ 010,258 COMBOBOX oPeriodo VAR cPeriodo ITEMS aPeriodo OF oPanel SIZE 40,10 PIXEL;
		ON CHANGE (	aProposta := At850Prop(aMeses[oPeriodo:nAt]),;
					oLbxProp:SetArray(aProposta),;
					oLbxProp:bLine := { ||{If(aProposta[oLbxProp:nAt,P_MARCA],oOk,oNo),;
						aProposta[oLbxProp:nAt,P_PROPOS],;
						aProposta[oLbxProp:nAt,P_REVISA],;
						aProposta[oLbxProp:nAt,P_OPORTU],;
						aProposta[oLbxProp:nAt,P_CLIENT],;
						aProposta[oLbxProp:nAt,P_LOJA  ],;
						aProposta[oLbxProp:nAt,P_NOME  ],;
						aProposta[oLbxProp:nAt,P_DATA  ],;
						X3Combo("ADY_TPCONT",aProposta[oLbxProp:nAt,P_TIPO])}},;
					oLbxProp:Refresh())
	@ 025,007 LISTBOX oLbxProp FIELDS;
			HEADER	"" 						,;
					STR0018 				,;//"Numero da Proposta"
					STR0019				,;//"Revisão"
					STR0020				,;//"Oportunidade"
					STR0021				,;//"Cliente"
					STR0022				,;//"Loja"
					STR0023				,;//"Nome"
					STR0024				,;//"Emissão"
					STR0025				,;//"Tipo"
			SIZE (oPanel:nWidth/2)-20,(((oPanel:nHeight/2)*0.90)-20) OF oPanel PIXEL;
			ON dblClick(aEval(aProposta, {|x|x[P_MARCA] := .F.}), aProposta[oLbxProp:nAt,P_MARCA] := .T., cCliProp:=aProposta[oLbxProp:nAt,P_CLIENT],cLjProp:=aProposta[oLbxProp:nAt,P_LOJA] , cOporProp:=aProposta[oLbxProp:nAt,P_OPORTU],;
			cCodProp:=aProposta[oLbxProp:nAt,P_PROPOS],cRevProp:=aProposta[oLbxProp:nAt,P_REVISA],aData:=AT850DtInFim(cCodProp,cRevProp),cCnPag:=aData[3],dDtIni:= CTOD(DTOC(STOD(aData[1]))),dDtFim:= CTOD(DTOC(STOD(aData[2]))), oLbxProp:Refresh())
			
	oLbxProp:SetArray(aProposta)
	oLbxProp:bLine:={||{If(aProposta[oLbxProp:nAt,P_MARCA],oOk,oNo) 	 ,;
							  aProposta[oLbxProp:nAt,P_PROPOS]			 	 ,;
							  aProposta[oLbxProp:nAt,P_REVISA]				 ,;
							  aProposta[oLbxProp:nAt,P_OPORTU]				 ,;	
							  aProposta[oLbxProp:nAt,P_CLIENT]				 ,;
							  aProposta[oLbxProp:nAt,P_LOJA]				 ,;
							  aProposta[oLbxProp:nAt,P_NOME]				 ,;
							  aProposta[oLbxProp:nAt,P_DATA]				 ,;
							  X3Combo("ADY_TPCONT",aProposta[oLbxProp:nAt,P_TIPO])				 }}

oPanel:= oWizard:GetPanel(3)	//Base de Atendimento
aBase := {{.F.,"","","",""}}
	@ 001,005 SAY STR0011 OF oPanel PIXEL SIZE 120,9 //Base de Atendimento
	@ 010,007 MsGet oPesq2 VAR cPesq2 OF oPanel SIZE 105,10 PIXEL
 	@ 010,115 BUTTON STR0015	SIZE 30,12 OF oPanel PIXEL Action(Tk040Busca(@oLbxBase,cPesq2,@oPesq2,.T.))	//"Pesquisar"
 	@ 010,150 BUTTON STR0016	SIZE 30,12 OF oPanel PIXEL Action(Tk040Busca(@oLbxBase,cPesq2,@oPesq2,.F.))	//"Próximo"
 	If TxRelease()
 		@ 010,185 BUTTON STR0026	SIZE 30,12 OF oPanel PIXEL Action(IIF(At850Suges(oLbxProp,aProposta,oLbxBase,@aBase),At850Base(oLbxProp,oLbxBase,@aBase),Nil)) //"Sugestão"
	EndIf
	@ 010,247 BUTTON STR0027	SIZE 50,12 OF oPanel PIXEL Action(IIF(At850IncBA()==1,At850Base(oLbxProp,oLbxBase,@aBase),Nil)) //"Incluir nova"
	
										
	@ 025,007 LISTBOX oLbxBase FIELDS;
			HEADER  ""				,; 
					STR0028		,; //"Produto"
					STR0029		,; //"Descrição"
					STR0030		,; //"Identificador"
					STR0031		,; //"Site"
			SIZE (oPanel:nWidth/2)-20,((oPanel:nHeight/2)*0.90)-20 OF oPanel PIXEL;
			ON dblClick(aBase[oLbxBase:nAt,B_MARCA] := !aBase[oLbxBase:nAt,B_MARCA], Aadd(aBaseAt, aBase[oLbxBase:nAt,B_NUMSER]),oLbxBase:Refresh())  	
	
	oLbxBase:SetArray(aBase)
	oLbxBase:bLine := { || {If(	aBase[oLbxBase:nAt,B_MARCA],oOk,oNo),;
								aBase[oLbxBase:nAt,B_CODPRO]		,;
								aBase[oLbxBase:nAt,B_DESCRI]		,;
								aBase[oLbxBase:nAt,B_NUMSER]		,;
								aBase[oLbxBase:nAt,B_SITE]			}}
	oLbxBase:Refresh()
	
oPanel:= oWizard:GetPanel(4) //Informações do Contrato
//Número do Contrato
@ 010,010 SAY cLblNrCont + "*" OF oPanel PIXEL  
@ 010,230 MsGet cNrCont		OF oPanel PIXEL VALID VldNrCont(cNrCont) WHEN lWhenNrCont

//Tipo de Contrato
@ 025,010 SAY STR0032 OF oPanel PIXEL SIZE 200,9 //"Tipo de Contrato*"
@ 025,230 MsGet cTpCont		OF oPanel SIZE 30,10 F3 "CN1" PIXEL VALID Vazio(cTpCont).OR.ExistCpo("CN1",cTpCont,1) .AND. At850TpCt(cTpCont)

//Condição de Pagamento
@ 040,010 SAY STR0033 OF oPanel PIXEL SIZE 200,9 //"Condição de Pagamento*"
@ 040,230 MsGet cCnPag		OF oPanel SIZE 30,10 F3 "SE4" PIXEL VALID Vazio(cCnPag).OR.ExistCpo("SE4",cCnPag,1)

//Reajuste do Contrato
@ 055,010 SAY STR0034 OF oPanel PIXEL SIZE 200,9 //"Reajuste do Contrato*"
@ 055,230 COMBOBOX oCombo VAR cCombo ITEMS aCombo OF oPanel SIZE 30,10 PIXEL;
		
//Índice
@ 070,010 SAY STR0035 OF oPanel PIXEL SIZE 200,9 //"Índice"
@ 070,230 MsGet cIndice		OF oPanel SIZE 30,10 F3 "CN6" PIXEL VALID Vazio(cIndice).OR.ExistCpo("CN6",cIndice,1)

//Tipo de Planilha
@ 085,010 SAY STR0036 OF oPanel PIXEL SIZE 200,9 //"Tipo de Planilha*"
@ 085,230 MsGet cTpPl		OF oPanel SIZE 30,10 F3 "CNL" PIXEL VALID Vazio(cTpPl).OR.ExistCpo("CNL",cTpPl,1)

//Reajuste da planilha
@ 100,010 SAY STR0037 OF oPanel PIXEL SIZE 200,9 //"Reajuste da Planilha*"
@ 100,230 COMBOBOX oCombo2 VAR cCombo2 ITEMS aCombo2 OF oPanel SIZE 30,10 PIXEL;

//Reajuste da caução
@ 115,010 SAY STR0038 OF oPanel PIXEL SIZE 200,9 //"Caução*"
@ 115,230 COMBOBOX oCombo3 VAR cCombo3 ITEMS aCombo3 OF oPanel SIZE 30,10 PIXEL;

//Percentual do Caução
@ 130,010 SAY STR0074 OF oPanel PIXEL SIZE 200,9 //"Percentual Caução*"
@ 130,230 MsGet nPerCau OF oPanel SIZE 50,10 PIXEL VALID nPerCau>0 .AND. nPerCau<=100 WHEN At850ValCau(cCombo3) PICTURE "@R 99.99" 

//Data Inicial
@ 145,010 SAY STR0039 OF oPanel PIXEL SIZE 200,9 //"Data Inicial do contrato*"
@ 145,230 MsGet dDtIni	OF oPanel SIZE 50,10 PIXEL VALID (!empty(dDtIni))

//Data Final
@ 160,010 SAY STR0040 OF oPanel PIXEL SIZE 200,9 //"Data Final do contrato*"
@ 160,230 MsGet dDtFim	OF oPanel SIZE 50,10 PIXEL VALID (!empty(dDtFim) .AND. (dDtFim > dDtIni))

oWizard:Activate(.T., {|| lGera .OR. MsgYesNo(STR0041)}, /*bInit*/, /*bWhen*/)//"Tem certeza que deseja cancelar o Assistente?"

If lGera
	If cCombo3=STR0006
		nPerCau:=0
	EndIf
	At850ExcAt(cTpCont, cCnPag, cCombo, cIndice, cCliProp, cLjProp, At850AtDat(cOporProp, dDtIni, dDtFim), cTpPl, cCombo2, cCodProp, cRevProp, dDtIni, dDtFim, cCombo3,aBaseAt,nPerCau, cNrCont)
	While GetSx8Len() > nSaveSx8Len
		ConfirmSX8()
	End
Else
	While GetSx8Len() > nSaveSx8Len
		RollBackSX8()
	End
	FreeUsedCode()  //libera codigos reservados pela MayIUseCode()	
EndIf

Return (.T.)
//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} VldNrCont

Valid número do contrato
@author Serviços
@since 17/09/14
@version P12
@param cNrCont: Número do contrato a ser validado
@return  lRet -> .T., Validou, .F. -> Não validou 
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function VldNrCont(cNrCont)
Local lRet := .T.

Inclui := .T.
lRet := ExistChav("CN9",cNrCont)

//verifica se esta na memoria, sendo usado busca o proximo numero disponivel 
If lRet .And. !MayIUseCode("CN9_NUMERO"+xFilial("CN9")+cNrCont)
	Aviso(STR0111,STR0112, {STR0055}, 2) //"Nr. Contrato"###"O contrato já existe"###"OK"
	lRet := .F.	
EndIf

Return lRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At850Prop

Carrega propostas comerciais que sejam do tipo Integração com GCT
@author Serviços
@since 31/10/13
@version P11 R9
@param nQtdMeses: Quantidade de meses para pesquisa
@return  .T. 
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function At850Prop(nQtdMeses)
Local aArea		:= GetArea()
Local aProp		:= {}
Local dCorte	:= dDataBase - (nQtdMeses * 30)
Local cAliasAD1	:= "AD1"
Local cFilAD1	:= xFilial("AD1")
Local cFilADY	:= xFilial("ADY")
Local cQuery	:= ""

DbSelectArea("ADY")
DbSetOrder(1) 

#IFDEF TOP
	
	cAliasAD1 := GetNextAlias()
	
	cQuery :=	"SELECT AD1_FILIAL, AD1_DATA, AD1_STATUS, AD1_PROPOS, AD1_CODCLI, AD1_LOJCLI"
	cQuery +=	" FROM " + RetSqlName("AD1")
	cQuery	+= " INNER JOIN " + RetSqlName("ADY")
	cQuery +=	" ON " +	RetSqlName("AD1")+".AD1_PROPOS = " + RetSqlName("ADY")+".ADY_PROPOS"
	cQuery	+= " AND " + RetSQLName("AD1")+".AD1_FILIAL = " + RetSQLName("ADY")+".ADY_FILIAL "
	cQuery	+= " AND " + RetSQLName("AD1")+".AD1_REVISA = " + RetSQLName("ADY")+".ADY_REVISA "
	cQuery +=	" INNER JOIN " + RetSqlName("TFJ")
	cQuery +=	" ON " +	RetSqlName("ADY")+".ADY_PROPOS = " + RetSqlName("TFJ")+".TFJ_PROPOS"
	cQuery	+= " AND " + RetSQLName("ADY")+".ADY_FILIAL = " + RetSQLName("TFJ")+".TFJ_FILIAL "
	cQuery	+= " AND " + RetSQLName("ADY")+".ADY_PREVIS = " + RetSQLName("TFJ")+".TFJ_PREVIS "
	cQuery +=	"WHERE AD1_FILIAL = '" + cFilAD1 +"' AND AD1_DATA >= '" + DtoS(dCorte) + "'"
	cQuery +=	" AND AD1_STATUS = '9' AND AD1_PROPOS <> '' AND TFJ_CONTRT = ''"
	cQuery += " ORDER BY AD1_FILIAL,AD1_DATA,AD1_NROPOR"
	
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasAD1,.T.,.T.)
	
	TCSetField(cAliasAD1,"AD1_DATA","D")
	
#ELSE

	DbSelectArea("AD1")
	DbSetOrder(6) //AD1_FILIAL+AD1_DATA+AD1_NROPOR+AD1_REVISA
	DbSeek(xFilial("AD1") + DtoS(dCorte),.T.)

#ENDIF

While	!(cAliasAD1)->(Eof()) 				.AND.;
		(cAliasAD1)->AD1_FILIAL == cFilAD1	.AND.;
		(cAliasAD1)->AD1_DATA <= dDataBase
		
	If ADY->(Dbseek(cFilADY + (cAliasAD1)->AD1_PROPOS)) .AND. Empty(ADY->ADY_PROCES) .AND. ADY->ADY_TPCONT $ "4"		
		cNome := POSICIONE("SA1",1,xFilial("SA1")+ADY->ADY_CODIGO+ADY->ADY_LOJA,"A1_NOME")	
		//Considerar os DEFINES no inicio do fonte
		aAdd(aProp,{	.F.						,;	// Marca
						ADY->ADY_PROPOS			,;	// Proposta
						ADY->ADY_PREVIS			,;	// Revisao Proposta
						ADY->ADY_OPORTU			,;	// Oportunidade
						(cAliasAD1)->AD1_CODCLI	,;	// Codigo
						(cAliasAD1)->AD1_LOJCLI	,;	// Loja
						cNome		   			,;	// Nome do cliente
						ADY->ADY_DATA  			,;	// Emissao
						ADY->ADY_TPCONT			})	// Tipo de contrato	
	EndIf
	(cAliasAD1)->(DbSkip())
	
End

#IFDEF TOP
	(cAliasAD1)->(DbCloseArea())
#ENDIF

//Se nao encontrou propostas, inicializa um array vazio
If Len(aProp) == 0
	aProp :={{.F.,"","","","","","","",""}}
EndIf

RestArea(aArea)
Return aProp

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At850Base

Carrega Base de Atendimento
@author Serviços
@since 31/10/13
@version P11 R9
@param oLbxProp: proposta Selecionada
@param oLbxBase: Base selecionada
@param aBase:array para bases
@return  .T. 
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function At850Base(oLbxProp,oLbxBase,aBase)

Local aArea		:= GetArea()

Local nItSel 	:= aScan(oLbxProp:aArray,{|x| x[P_MARCA] })

Local cAliasAA3	:= "AA3"
Local cFilAA3	:= xFilial("AA3")
Local cCodCli	:= oLbxProp:aArray[nItSel][P_CLIENT]
Local cLojCli	:= oLbxProp:aArray[nItSel][P_LOJA]
Local cDescPro	:= ""
Local cQuery	:= "" 

Local oOk := LoadBitMap(GetResources(), "LBOK")
Local oNo := LoadBitMap(GetResources(), "LBNO")

aBase := {}

#IFDEF TOP

	cAliasAA3 := GetNextAlias()
	
	cQuery := "SELECT AA3_FILIAL, AA3_CODCLI, AA3_LOJA, AA3_NUMSER, AA3_CODPRO, AA3_SITE, AA3_CODFAB, AA3_LOJAFA, AA3_CONTRT"
	cQuery += " FROM " + RetSqlName("AA3")
	cQuery += " WHERE AA3_FILIAL = '" + cFilAA3 + "' AND AA3_CODCLI = '" + cCodCli + "'"
	cQuery += " AND AA3_LOJA = '" + cLojCli + "' AND AA3_CONTRT = '' AND AA3_EQALOC = '2' AND D_E_L_E_T_ = ''"
	cQuery += " ORDER BY AA3_FILIAL,AA3_CODCLI,AA3_LOJA,AA3_CODPRO,AA3_NUMSER"
	
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasAA3,.T.,.T.)
		
#ELSE
	dbSelectArea("AA3")
	dbSetOrder(1)//AA3_FILIAL+AA3_CODCLI+AA3_LOJA+AA3_CODPRO+AA3_NUMSER
	dbSeek(cFilAA3 + cCodCli + cLojCli )
#ENDIF

While	!(cAliasAA3)->(Eof()) 				.AND.;
		(cAliasAA3)->AA3_CODCLI == cCodCli	.AND.;
		(cAliasAA3)->AA3_LOJA == cLojCli   
	
	If Empty((cAliasAA3)->AA3_CONTRT)
	
		cDescPro := Posicione("SB1",1,xFilial("SB1")+(cAliasAA3)->AA3_CODPRO,"B1_DESC")
		
		aAdd(aBase,{.F.							,;	//Marca
					(cAliasAA3)->AA3_CODPRO		,;	//Cod. Produto
					cDescPro					,;	//Descricao
					(cAliasAA3)->AA3_NUMSER		,;	//Id. Unico
					(cAliasAA3)->AA3_SITE		,;	//Site
					(cAliasAA3)->AA3_CODFAB		,;	//Cod. Fabricante
					(cAliasAA3)->AA3_LOJAFA		})	//Loja Fabricante
		
	EndIf
	
	(cAliasAA3)->(dbSkip())

End

#IFDEF TOP
	(cAliasAA3)->(DbCloseArea())
#ENDIF

If Len(aBase) == 0
	aBase := {{.F.,"","","",""}}
EndIf
     
oLbxBase:SetArray(aBase)
oLbxBase:bLine := { || {If(	aBase[oLbxBase:nAt,1],oOk,oNo),;
							aBase[oLbxBase:nAt,2],;
							aBase[oLbxBase:nAt,3],;
							aBase[oLbxBase:nAt,4],;
							aBase[oLbxBase:nAt,5]}}
oLbxBase:Refresh()

RestArea(aArea)

Return .T.

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At850Suges

Sugere uma base de atendimento para a proposta.
@author Serviços
@since 31/10/13
@version P11 R9
@param oLbxProp: proposta Selecionada
@return  .T. 
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function At850Suges(oLbxProp)
                                                                               
Local aAreaADZ		:= ADZ->(GetArea())					// Area da tabela ADZ.
Local lRetorno		:= .T.								// Retorno da rotina.
Local nPos			:= 0								// Posicao da marca.
Local cCodProp		:= ""								// Codigo da proposta comercial.
Local cRevProp		:= ""								// Revisao da proposta comercial.
Local cIdUnico		:= ""								// Identificador da base.
Local aLocais 		:= {}								// Locais de atendimento.
Local oDlg			:= Nil								// Dialog principal.
Local aSize	 		:= FWGetDialogSize( oMainWnd ) 		// Array com tamanho da janela.
Local oColSugest	:= Nil								// Coluna sugestao de base de atendimento.
Local oBrwSugest	:= Nil								// Browse sugestao de base de atendimento.
Local cOportunid  := ""
Local cIDNovo		:= ""
Local nTamNumSer	:= TAMSX3("AA3_NUMSER")[1] 


//Codigo da proposta selecionada
nPos 		:= 	aScan(oLbxProp:aArray,{|x| x[P_MARCA]})
cCodProp 	:= 	oLbxProp:aArray[nPos,P_PROPOS]
cRevProp 	:= 	oLbxProp:aArray[nPos,P_REVISA]
cOportunid	:=	oLbxProp:aArray[nPos,P_OPORTU]

cIDNovo		:= SUBSTR(cOportunid+cCodProp,1,nTamNumSer)+REPLICATE("0",nTamNumSer-Len(SUBSTR(cOportunid+cCodProp,1,nTamNumSer))-1)+"1"
					
DbSelectArea("ADY")
DbSetOrder(1) //ADY_FILIAL+ADY_PROPOS

If DbSeek(xFilial("ADY")+cCodProp)
	
	// ADZ_FILIAL+ADZ_PROPOS+ADZ_REVISA+ADZ_FOLDER+ADZ_ITEM
	DbSelectArea("ADZ")
	DbSetOrder(3)
	
	If DbSeek(xFilial("ADZ")+cCodProp+cRevProp)
		While ADZ->(!Eof()) .AND. ADZ->ADZ_FILIAL == xFilial("ADZ") .AND. ADZ->ADZ_PROPOS == cCodProp .AND. ADZ->ADZ_REVISA == cRevProp
			If ( aScan(aLocais,{|x| x[3] == ADZ->ADZ_PRODUT .AND. x[6] == ADZ->ADZ_LOCAL }) == 0 )
				aAdd(aLocais,{ADY->ADY_CODIGO										,;
				ADY->ADY_LOJA															,;
				ADZ->ADZ_PRODUT														,;
				Posicione("SB1",1,xFilial("SB1")+ADZ->ADZ_PRODUT,"B1_DESC")		,;
				cIDNovo																,;
				ADZ->ADZ_LOCAL														,;
				Posicione("ABS",1,xFilial("ABS")+ADZ->ADZ_LOCAL,"ABS_DESCRI")	  	})
			EndIf
			ADZ->(DbSkip())
		End
	EndIf
	
	If Len(aLocais) > 0
		
		DEFINE DIALOG oDlg TITLE STR0044 FROM aSize[1]*0.47,aSize[2]*0.75 TO aSize[3]*0.47,aSize[4]*0.75 PIXEL  // "Sugestão de Bases de Atendimento"
		
		DEFINE FWBROWSE oBrwSugest DATA ARRAY ARRAY aLocais LINE BEGIN 1 EDITCELL { |lCancel,oBrowse| At850VdEdt(lCancel,oBrowse,aLocais) } OF oDlg
		
		ADD COLUMN oColSugest DATA &("{ || aLocais[oBrwSugest:At()][3] }")  TITLE TxDadosCpo("AA3_CODPRO")[1] SIZE TamSX3("AA3_CODPRO")[1] OF oBrwSugest   											// "Produto/Eqto"
		ADD COLUMN oColSugest DATA &("{ || aLocais[oBrwSugest:At()][4] }")  TITLE TxDadosCpo("AA3_DESPRO")[1] SIZE TamSX3("AA3_DESPRO")[1] OF oBrwSugest   											// "Desc.Produto"
		ADD COLUMN oColSugest DATA &("{ || aLocais[oBrwSugest:At()][5] }")  TITLE TxDadosCpo("AA3_NUMSER")[1] SIZE TamSX3("AA3_NUMSER")[1] PICTURE "@!" EDIT  READVAR "cIdUnico" OF oBrwSugest  		// "Id.Unico"
		ADD COLUMN oColSugest DATA &("{ || aLocais[oBrwSugest:At()][6] }")  TITLE TxDadosCpo("AA3_CODLOC")[1] SIZE TamSX3("AA3_CODLOC")[1] OF oBrwSugest   											// "Cod. Local"
		ADD COLUMN oColSugest DATA &("{ || aLocais[oBrwSugest:At()][7] }")  TITLE TxDadosCpo("ABS_DESCRI")[1] SIZE TamSX3("ABS_DESCRI")[1] OF oBrwSugest    											// "Descrição."
		
		ACTIVATE FWBROWSE oBrwSugest
		
		ACTIVATE DIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| IIF(At850VdGvb(aLocais),MsgRun(STR0071,STR0068,{|| At850GvBse(aLocais),oDlg:End()}),lRetorno := .F. )},{|| lRetorno := .F.,oDlg:End()}) CENTERED // "Gerando as bases de atendimento..."###"Aguarde"
	Else
		MsgAlert(STR0042,STR0043)  // "Não há sugestão de bases de atendimento para esta proposta comercial."###"Atenção"
		lRetorno := .F.
	EndIf
	
Else
	MsgStop(STR0045,STR0043)// "Proposta comercial não localizada."###"Atenção"
	lRetorno := .F.
EndIf

RestArea(aAreaADZ)

Return( lRetorno )

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At850VdEdt

Validação na sugestão da Base de atendimento
@author Serviços
@since 31/10/13
@version P11 R9
@param lCancel: Cancelamento
@param oBrowse: Browse
@param aLocais: Locais de atendimento
@return  .T. 
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function At850VdEdt(lCancel,oBrowse,aLocais)

Local lRetorno	:= .T.						// Retorno da rotina.
Local nX		:= 0						// Incremento utilizado no For.
Local cConteudo	:= &(ReadVar())		// Conteudo em memoria do campo.
Local cChvPos	:= ""						// Chave posicionada.
Local cChvAtu	:= ""						// Chave atual.
Local nAux		:= 0						// Variavel auxiliar da linha do aCols.


If Type("n") <> "U"
	nAux := n
	n := Nil
EndIf

If !lCancel
	
	cChvPos := aLocais[oBrowse:nAt][1]+aLocais[oBrowse:nAt][2]+aLocais[oBrowse:nAt][3]+cConteudo
	
	RegToMemory("AA3",.T.,.F.,.F.)
	
	For nX := 1 To Len(aLocais)
		
		cChvAtu := aLocais[nX][1]+aLocais[nX][2]+aLocais[nX][3]+aLocais[nX][5]
		
		If nX <> oBrowse:nAt .AND. !Empty(cConteudo) .AND. cChvAtu == cChvPos
			MsgStop(STR0046,STR0043)	// "Identificador já informado para este produto."###"Atenção"
			lRetorno := .F.
			Exit
		EndIf
		
		If lRetorno
			
			M->AA3_CODCLI	:= aLocais[nX][1]
			M->AA3_LOJA 	:= aLocais[nX][2]
			M->AA3_CODPRO	:= aLocais[nX][3]
			M->AA3_NUMSER	:= cConteudo
			
			If !( At040SkSer() .AND. ExistChav("AA3",M->AA3_CODCLI+M->AA3_LOJA+M->AA3_CODPRO+M->AA3_NUMSER) )
				lRetorno := .F.
				Exit
			EndIf
			
		EndIf
		
	Next nX
	
	If lRetorno
		aLocais[oBrowse:nAt][5] := cConteudo
	EndIf
	
EndIf

If nAux <> 0
	n := nAux
EndIf

Return( lRetorno )

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At850IncBA

Inclusão de Base de Atendimento
@author Serviços
@since 31/10/13
@version P11 R9
@return  .T. 
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function At850IncBA()

Local aArea		:= GetArea()
Local nOpcA		:= 0  

SaveInter()

Private aRotina := {	{ STR0015	,"AxPesqui"  	,0	,1	,0	,.F.},;//"Pesquisar"
						{ STR0047	,"At040Visua"	,0	,2	,0	,.T.},;	//"Visualizar"
						{ STR0048	,"At040Inclu"	,0	,3	,0	,.T.}} 	//"Incluir"

Private cCadastro := STR0049 // "INCLUSÃO - Base de Atendimento"    

ALTERA	:= .F.
INCLUI	:= .T.

nOpcA := At040Inclu("AA3",0,3)

RestInter()
RestArea(aArea)

Return nOpcA

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At850VdGvb

Validação Browse sugestão
@author Serviços
@since 31/10/13
@version P11 R9
@param aLocais:locais de atencimento
@return  .T. 
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function At850VdGvb(aLocais)

Local lRetorno := .T.	// Retorno da rotina.

aEval(aLocais,{|x| IIF(Empty(x[5]),lRetorno := .F., Nil)})

If !lRetorno
	MsgStop(STR0050,STR0043) // "Identificador não informado."##"Atenção"
EndIf

Return( lRetorno )


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At850GvBse

Grava Base de atendimento atraves dos locais de atendimento
@author Serviços
@since 31/10/13
@version P11 R9
@param aLocais:locais de atencimento
@return  .T. 
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function At850GvBse(aLocais)

Local lRetorno	:= .T.			// Retorno da rotina.
Local nX		:= 0			// Incremento utilizado no For.
Local aCabec	:= {}			// Array que contem o cabeçalho da tabela AA3.
Local aItens	:= {}			// Array itens da base de atendimento.

Private lMsErroAuto	:= .F.

For nX := 1 To Len(aLocais)
	
	Aadd(aCabec,{"AA3_FILIAL"	,xFilial("AA3")	,Nil})
	Aadd(aCabec,{"AA3_CODCLI"	,aLocais[nX][1]	,Nil})
	Aadd(aCabec,{"AA3_LOJA"  	,aLocais[nX][2]	,Nil})
	Aadd(aCabec,{"AA3_CODPRO"	,aLocais[nX][3]	,Nil})
	Aadd(aCabec,{"AA3_NUMSER"	,aLocais[nX][5]	,Nil})
	Aadd(aCabec,{"AA3_DTVEN"	,Date()			,Nil})
	Aadd(aCabec,{"AA3_CODLOC"	,aLocais[nX][6]	,Nil})
	
	MsExecAuto( {|w,x,y,z| TECA040(w,x,y,z)},Nil,aCabec,aItens, 3)
	
	If lMsErroAuto
		MostraErro()
	EndIf
	
	aCabec	:= {}
	aItens	:= {}
	
Next nX

Return( lRetorno )

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At850VldPr

Valida seleção da Proposta Comercial
@author Serviços
@since 31/10/13
@version P11 R9
@param oLbxProp:Informações da proposta comercial
@return  .T. 
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function At850VldPr(oLbxProp) 

Local lRet		:= .T.
Local nItSel	:= 0

nItSel := aScan(oLbxProp:aArray,{|x| x[P_MARCA] })

If nItSel == 0
	MsgInfo(STR0051) //"Selecione a oportunidade / proposta para geração dos contratos"
	lRet := .F.
ElseIf Empty(oLbxProp:aArray[nItSel][P_PROPOS])
	MsgInfo(STR0052) //"Não há nenhuma oportunidade encerrada com propostas para geração de contratos no período selecionado"
	lRet := .F.
EndIf

Return lRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At850TpCt

Verifica o tipo do contrato
@author Serviços
@since 31/10/13
@version P11 R9
@param cTContr:Tipo do Contrato
@return  .T. 
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function At850TpCt(cTContr) // Verifica o tipo do contrato
Local lRet		 := .F.
Local aArea 	 := GetArea()

Default cTContr := ""

DbSelectArea("CN1")
DbSetOrder(1)

If CN1->(DbSeek(xFilial("CN1") + cTContr))
	If CN1->CN1_MEDEVE == "1"
		Aviso(STR0053, STR0054, {STR0055}, 2)//"Tipo do Contrato"###"O Tipo de Contrato Selecionado possui medição eventual, em contratos com medição eventual não será possível à realização de medições de serviços."###"OK"
		lRet	:=	.T.
	Else
		lRet	:= .T.
	EndIf
	If CN1->CN1_ESPCTR == "1" .OR. CN1->CN1_CTRFIX == "2"
		lRet	:= .F.
		Do Case	
			Case CN1->CN1_ESPCTR == "1"
				Aviso(STR0053, STR0057, {STR0055}, 2) //"Tipo do Contrato"###"A espécie do contrato deve ser de Venda!"###"OK"			
			Case CN1->CN1_CTRFIX == "2"
				Aviso(STR0053, STR0058, {STR0055}, 2) //"Tipo do Contrato"###"O tipo do contrato deve ser do tipo fixo!"###"OK"
		EndCase
	EndIf
	If CN1->CN1_ESPCTR <> "2"
		Aviso(STR0053, "", {STR0055}, 2)//"Tipo do Contrato"###"O Tipo de Contrato Selecionado deve ser com configurado para não gerar cronograma financeiro."###"OK"
		lRet	:=	.F.
	EndIf
	If CN1->CN1_CROFIS <> "2"
		Aviso(STR0053, STR0113, {STR0055}, 2)//"Tipo do Contrato"###"O Tipo de Contrato Selecionado deve ser com configurado para não gerar cronograma financeiro."###"OK"
		lRet	:=	.F.
	EndIf
EndIf

RestArea(aArea)

Return lRet 

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At850VldBa

Verifica se foi selecionado bases de atendimento
@author Serviços
@since 31/10/13
@version P11 R9
@param oLbxBase:Informações da base de atendimento
@return  .T. 
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function	At850VldBa(oLbxBase)
Local lRet 		:= .T.
Local nItSel	:= 0

nItSel := aScan(oLbxBase:aArray,{|x| x[B_MARCA] })

If nItSel == 0
	MsgInfo(STR0060) //"Selecione a base de atendimento para geração dos contratos."
	lRet := .F.
ElseIf Empty(oLbxBase:aArray[nItSel][B_NUMSER])
	MsgInfo(STR0061) //"A base de atendimento selecionada é inválida."
	lRet := .F.
EndIf

Return lRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At850VldTd

Validações das informações do contrato.
@author Serviços
@since 31/10/13
@version P11 R9
@param cTpCont:Tipo do contrato
@param cCombo:Reajuste
@param cIndice:Indice
@param cCnPag:Condição de Pagamento
@param cTpPl:Tipo da planilha
@param dDtIni:Data Inicial do Contrato
@param dDtFim:Data Final do COntrato
@return  .T. 
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function At850VldTd(cTpCont, cCombo, cIndice, cCnPag, cTpPl, dDtIni, dDtFim, cNrCont)
Local lRet	:= .T.
	
Do Case
	Case Empty(cTpCont)
		MsgInfo(STR0062)//"Tipo de Contrato é obrigatório!"
		lRet	:=	.F.
	Case Empty(cCnPag)
		MsgInfo(STR0063)//"Condição de Pagamento é obrigatório!"
		lRet	:= .F.
	Case cCombo == STR0005 .AND. Empty(cIndice)
		MsgInfo(STR0064)//"Todo contrato com possibilidade de Reajuste deve ter preenchido um Índice!"
		lRet	:= .F.
	Case Empty(cTpPl)
		MsgInfo(STR0065)//"Tipo da planilha é obrigatório!"
		lRet	:=	.F.
	Case Empty(DToS(dDtIni))
		MsgInfo(STR0072)//"Data não pode ser vazia."
		lRet	:=	.F.
	Case Empty(DToS(dDtFim))
		MsgInfo(STR0072)//"Data não pode ser vazia."
		lRet	:=	.F.
	Case !VldNrCont(cNrCont)
		lRet := .F.
End Case
If lRet == .T.
	lRet := MsgYesNo(STR0066)//"Ao finalizar o assistente de geração do contrato, será iníciado o processo de geração do contrato no módulo Gestão de Contrato. Tem certeza que deseja dar inicío a geração do contrato?"
EndIf
Return lRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At850ExcAt

Cria estrutura do Contrato com status "Em Elaboração"
@author Serviços
@since 31/10/13
@version P11 R9
@param cTContr:Tipo do contrato
@param cCnPag:Condição de Pagamento
@param cCombo:determina se o contrato tem Reajuste.
@param cIndice:Indice
@param cCodCli:Código do Cliente
@param cLjCli:Loja do Cliente
@param aDatas:Datas, com destaque para data de vigência
@param cTpPl:Tipo da planilha
@param cCombo2:determina se planilha tem Reajuste.
@param cProposta:Proposta Comercial
@param cRevisao:Revisão da proposta
@param dDtIni:Data Inicial do Contrato
@param dDtFim:Data Final do Contrato
@param cCauc:determina se caução tem Reajuste.
@return  .T. 
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function At850ExcAt(cTContr, cCnPag, cCombo, cIndice, cCodCli, cLjCli, aDatas, cTpPl, cCombo2, cProposta, cRevisao, dDtIni, dDtFim, cCauc, aBaseAt, nPerCau, cContr)
Local aArea	:= GetArea()
Local aAreaCNA
Local aLinha	:= {}
Local aLocais	:=	{}
Local lPlnCrn	:= .F.
Local cAliasCNA	:= "CNA"
Local cRev1	:= ""
Local lRet		:= .F.
Local nCont	:= 0
Local lCronog	:= .T.
Local lOKFin := .T.
Local lOkCont := .T.

Local cMsgErr := ''

Private INCLUI 		:= .T. 	
Private ALTERA 		:= .F.  
Private VISUAL			:= .T.
Private cCadastro   := OemToAnsi(STR0082)//"Manutenção de Cronograma"
PRIVATE aRotina	:= { 	{ OemToAnsi(STR0002), "AxPesqui"  , 0, 1, 0, .F.},;//"Pesquisar"
								{ OemToAnsi(STR0003), "CN110Manut", 0, 2, 0, nil},;//"Visualizar"
								{ OemToAnsi(STR0004), "CN110Manut", 0, 3, 0, nil},;//"Incluir"
								{ OemToAnsi(STR0005), "CN110Manut", 0, 4, 0, nil},;//"Alterar"
								{ OemToAnsi(STR0006), "CN110Manut", 0, 5, 0, nil}} //"Excluir"
								
aadd(aLinha,{"CN9_TPCTO"     	,cTContr,NIL})
aadd(aLinha,{"CN9_DTINIC"     	,dDtIni ,NIL})	
aadd(aLinha,{"CN9_UNVIGE"      	,"1" ,NIL})
aadd(aLinha,{"CN9_VIGE"			,aDatas[1],NIL})		
aadd(aLinha,{"CN9_CLIENT"      	,cCodCli,NIL})	
aadd(aLinha,{"CN9_LOJACL"      	,cLjCli ,NIL})	
aadd(aLinha,{"CN9_CONDPG"      	,cCnPag ,NIL})
If cCombo==STR0005
	aadd(aLinha,{"CN9_FLGREJ"      	,"1" ,NIL})
Else
	aadd(aLinha,{"CN9_FLGREJ"      	,"2" ,NIL})
EndIf


aadd(aLinha,{"CN9_INDICE"    	,cIndice ,NIL})
aadd(aLinha,{"CN9_FLGCAU"  		, ,NIL})
aadd(aLinha,{"CN9_DTFIM"  		,dDtFim ,NIL})
aadd(aLinha,{"CN9_MOEDA"  		,1 ,NIL})		
If cCauc==STR0005
	aadd(aLinha,{"CN9_FLGCAU"  		,"1" ,NIL})
Else
	aadd(aLinha,{"CN9_FLGCAU"  		,"2" ,NIL})
EndIf
aadd(aLinha,{"CN9_MINCAU"      	,nPerCau ,NIL})

Begin Transaction

RecLock("CN9",.T.)
CN9->CN9_FILIAL	:= xFilial("CN9")
CN9->CN9_FILORI	:= xFilial("CN9")
CN9->CN9_NUMERO	:= cContr       
CN9->CN9_TPCTO	:= aLinha[1][2]
CN9->CN9_DTINIC	:= aLinha[2][2]
CN9->CN9_UNVIGE	:= aLinha[3][2]
CN9->CN9_VIGE		:= aLinha[4][2]
CN9->CN9_CONDPG	:= aLinha[7][2]
CN9->CN9_FLGREJ	:= aLinha[8][2]  
CN9->CN9_INDICE	:= aLinha[9][2]
CN9->CN9_FLGCAU	:= aLinha[10][2]
CN9->CN9_DTFIM	:= aLinha[11][2]
CN9->CN9_SITUAC	:= "02"
CN9->CN9_FLGCAU	:= aLinha[13][2]
CN9->CN9_MOEDA	:= aLinha[12][2]
CN9->CN9_TPCAUC	:= "1"
CN9->CN9_MINCAU	:= aLinha[14][2]
CN9->CN9_REVISA	:= ""
CN9->CN9_ESPCTR	:= "2"

MsUnlock()
ConfirmSX8()
cRev1	:= CN9->CN9_REVISA

dbSelectArea("CNC")
dbSetOrder(1)
RecLock("CNC",.T.)
CNC->CNC_FILIAL := xFilial("CNC")
CNC->CNC_NUMERO := cContr
CNC->CNC_REVISA := cRev1
CNC->CNC_CLIENT := cCodCli
CNC->CNC_LOJACL := cLjCli
MsUnlock()

dbSelectArea("CNN")
dbSetOrder(1)
RecLock("CNN",.T.)
CNN->CNN_FILIAL := xFilial("CNN")
CNN->CNN_CONTRA := cContr
CNN->CNN_USRCOD := __cUserId
CNN->CNN_TRACOD := "001" 
MsUnlock()
MsgRun ( STR0067, STR0068, {|| lRet	:=	At850CrPlan(aLinha, cContr, cTpPl, cCombo2, cProposta, cRevisao)} )//"Criando planilhas do Contrato", "Aguarde"

End Transaction

MsgInfo(STR0080+cContr+STR0081,"")//"Foi gerado o Contrato "#" no Modulo Gestão de Contratos"
//Cronograma Financeiro
While lPlnCrn == .F.		//Loop para trazer a tela de criação do Cronograma enquanto o contrato tiver planilha que não tenha cronograma
	If CN1->CN1_MEDEVE == "2"	
		lPlnCrn	:= .T.
		//chama tela de criação de cronograma
		MsgRun ( STR0069, STR0068, {|| CN110MANUT("GCT", /**/, 3, /**/, cContr, cRev1, .F., /**/, /**/)} ) //"Enquanto tiver planilhas sem cronograma, a tela de cronograma será iniciada"###"Aguarde"
					
		DbSelectArea(cAliasCNA)
		DbSetOrder(3)
		aAreaCNA:=GetArea()
		DbSeek(xFilial("CNA") + cContr + cRev1 )
		While !(cAliasCNA)->(Eof()) 
			If ((cAliasCNA)->CNA_CONTRA == cContr .AND. (cAliasCNA)->CNA_REVISA == cRev1 .AND. Empty((cAliasCNA)->CNA_CRONOG))
				If MsgYesNo(STR0076)//"Deseja parar de executar o assistente de criação do Cronograma?"
					Alert(STR0077)//"Não será iniciado o assistende Cronograma Contabil e o contrato permanecerá com status em elaboração!"
					lPlnCrn	:= .T.
				Else
					lPlnCrn	:= .F.
				EndIf
			EndIf
			(cAliasCNA)->(DbSkip())
		End 
		RestArea(aAreaCNA)
	Else		//Quando o contrato for de medição eventual não será gerado cronograma
		lPlnCrn	:= .T.
	EndIf
End

lPlnCrn := .F.

//Cronograma Contabil
While lPlnCrn == .F.		//Loop para trazer a tela de criação do Cronograma enquanto o contrato tiver planilha que não tenha cronograma
	If CN1->CN1_CROCTB == "1"	
		lPlnCrn	:= .T.
		//chama tela de criação de cronograma Contabil
		MsgRun ( STR0073, STR0068, {|| CN270Manut("CNV",/*nReg*/,/*nOpcX*/3,/*aCpos*/,cContr,cRev1,.F./*lAtuPlan*/,/*lPlanReg*/,/*lVisAprCt*/)} ) //"Enquanto tiver planilhas sem cronograma contábil, a tela de cronograma será iniciada"###"Aguarde"			
		
		aAreaCNA:=GetArea(cAliasCNA)						
		DbSelectArea(cAliasCNA)
		(cAliasCNA)->(DbSetOrder(3))
		(cAliasCNA)->(DbSeek(xFilial("CNA") + cContr + cRev1 ))
			
			While !(cAliasCNA)->(Eof()) 
				If ((cAliasCNA)->CNA_CONTRA == cContr .AND. (cAliasCNA)->CNA_REVISA == cRev1 .AND. Empty((cAliasCNA)->CNA_CRONCT))
					If MsgYesNo(STR0078)//"Deseja parar de executar o assistente de criação do Cronograma Contabil?"
						lPlnCrn	:= .T.
						Alert(STR0079)//"Contrato permanecerá com status em elaboração!"
					Else
						lPlnCrn	:= .F.
					EndIf
				EndIf
				(cAliasCNA)->(DbSkip())
			End
			RestArea(aAreaCNA)
	Else		//Quando o contrato for de medição eventual não será gerado cronograma
		lPlnCrn	:= .T.
	EndIf
End


For nCont:= 1 to Len(aBaseAt)
	DbSelectArea("AA3")
	DbSetOrder(6)
	If AA3->(DbSeek(xFilial("AA3")+aBaseAt[nCont]))
		RecLock("AA3")
		AA3->AA3_CONTRT:=cContr
		AA3->AA3_ORIGEM:= "CN9"
		MsUnlock()
	EndIf
Next nCont

Pergunte("CNT100",.F.)
//tornar contrato vigente 
MsgRun ( STR0070, STR0068, {|| CN100SitCh(cContr, cRev1, "05")} )  //"Tornando o contrato Vigente"###"Aguarde"
	
Begin Transaction

aLocais	:=	At850PropLoc(cProposta,xFilial("CN9"), cRevisao) //recebe locais de atendimento.

At850AtvLocAtnd(cContr, cRev1, aLocais, cProposta, cRevisao)//Ativa locais de atendimento

//----------------------------------------------------------------
//  Gera o movimento inicial dos equipamentos para locação
DbSelectArea('TFJ')
TFJ->( DbSetOrder( 2 ) ) //TFJ_FILIAL+TFJ_PROPOS+TFJ_PREVIS
If TFJ->( DbSeek( xFilial('TFJ')+cProposta+cRevisao ) )
	If TFJ->TFJ_ITEMLE != Space(TamSx3("TFJ_ITEMLE")[1])
		MsgRun ( STR0072, STR0068, {|| lRet := At800Start( @cMsgErr, TFJ->TFJ_CODIGO ) } ) // 'Gerando movimentos para locação de equipamentos' ### "Aguarde..."
	Else
		lRet := .T.
	EndIf	
EndIf

If !lRet
	DisarmTransaction()
	ROLLBACKSXE()
	Help(,,'AT850ERRO01',, cMsgErr,1,0)
EndIf

End Transaction

RestArea(aArea)

Return	lRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At850CrPlan

Cria planilha para o contrato.
@author Serviços
@since 31/10/13
@version P11 R9
@param aInfo:Informações do contrato
@param cContr:Condição de Pagamento
@param cTpPl:Tipo da planilha
@param cCombo2:determina se planilha tem Reajuste.
@param cProposta:Proposta Comercial
@param cRevisao:Revisão da proposta
@return  .T. 
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function At850CrPlan(aInfo, cContr, cTpPl, cCombo2, cProposta, cRevisao)
Local aArea	:= GetArea()
Local aHeader	:=	{}
Local aItemPl	:=	{}
Local aItensPl:=	{}
Local aLocal	:= {}
Local aItemRH	:= {}
Local aItRhPl	:= {} //itens do RH e seus respectivos na planilha.
Local aItLcPl	:= {} //itens de Locação de equipamento e seus respectivos na planilha.
Local aItMtImp:= {} //itens material de implantação e seus respectivos na planilha.
Local aItMtCns:= {} //itens material de consumo e seus respectivos na planilha.
Local aItLocal:= {}//local de atendimento e sua respectiva planilha [1]-Local [2]-Array ref. itens (TFF, TFG, TFH, TFI)
Local lRetorno	:= .T.
Local nCont		:= 0
Local cNumero		:= ""
Local cCodLocal	:= ""
Local cAliasTFF	:= "TFF"
Local cAliasTFG	:= "TFG"
Local cAliasTFH	:= "TFH"
Local cItem		:=	"000"
Local cItemTFI
Local cItemTFF
Local cItemTFG
Local cItemTFH
Local lSeqTrn := (TFF->(FieldPos("TFF_SEQTRN"))>0)
Local lFilTFF := FindFunction("ExistFilTFF") .And. ExistFilTFF()

Private lMsErroAuto 	:= .F. 

cNumero := "000001"

aLocal := At850PropLoc(cProposta,xFilial("CNA"), cRevisao) //Recebe os locais de atendimento que existem no orçamento.

For nCont:=1 To Len(aLocal)				//Para criação das planilhas de acordo com a quantidade de locais de atendimento.
	aHeader	:=	{}
	aItemPl	:=	{}
	aItensPl	:=	{}
	aItemRH:=	{}
	cCodLocal:=aLocal[nCont][1]
	cItem		:=	"000"
	cItemTFI := ""
	cItemTFF := ""
	cItemTFG := ""
	cItemTFH := ""
	
	//Informação para criação da planilha.
	Aadd(aHeader,{"CNA_FILIAL"		, xFilial("CNA")		, NIL })
	Aadd(aHeader,{"CNA_NUMERO"		, cNumero, NIL})
	Aadd(aHeader,{"CNA_CONTRA"		, cContr		, NIL })
	Aadd(aHeader,{"CNA_TIPPLA"		, cTpPl		, NIL })
	Aadd(aHeader,{"CNA_DTINI"		, aInfo[2][2]	, NIL })
	Aadd(aHeader,{"CNA_DTFIM"		, aInfo[11][2], NIL })
	If cCombo2 == STR0005
		Aadd(aHeader,{"CNA_FLREAJ"		, "1"		, NIL })
	Else
		Aadd(aHeader,{"CNA_FLREAJ"		, "2"		, NIL })
	EndIf
	Aadd(aHeader,{"CNA_CLIENT"		, aInfo[5][2]	, NIL })
	Aadd(aHeader,{"CNA_LOJACL"		, aInfo[6][2], NIL })
	
	
	//Informações para criação dos itens das planilhas
	DbSelectArea("TFJ")
	DbSetOrder(2)
	If TFJ->(DbSeek(xFilial("TFJ") + cProposta + cRevisao))
		DbSelectArea("TFL")
		DbSetOrder(1)
		DbSeek(xFilial("TFL")+cCodLocal)
		
		If TFL->TFL_TOTRH > 0
			aItemPl	:=	{}
			cItem	:=	SOMA1(cItem)
			Aadd(aItemPl,{"CNB_FILIAL"		, xFilial("CNB")		, NIL })
			Aadd(aItemPl,{"CNB_NUMERO"		, cNumero				, NIL})
			Aadd(aItemPl,{"CNB_ITEM"			, cItem				, NIL})
			Aadd(aItemPl,{"CNB_PRODUT"		, TFJ->TFJ_GRPRH		, NIL})
			Aadd(aItemPl,{"CNB_QUANT"		, 1	, NIL})
			Aadd(aItemPl,{"CNB_TS"			, TFJ->TFJ_TES		, NIL})
			Aadd(aItemPl,{"CNB_VLUNIT"		, TFL->TFL_TOTRH	, NIL})
			Aadd(aItensPl, aItemPl)
			cItemTFF	:= cItem
		EndIf
		If TFL->TFL_TOTMI > 0
			aItemPl	:=	{}
			cItem	:=	SOMA1(cItem)
			Aadd(aItemPl,{"CNB_FILIAL"		, xFilial("CNB")		, NIL })
			Aadd(aItemPl,{"CNB_NUMERO"		, cNumero				, NIL})
			Aadd(aItemPl,{"CNB_ITEM"			, cItem 				, NIL})
			Aadd(aItemPl,{"CNB_PRODUT"		, TFJ->TFJ_GRPMI		, NIL})
			Aadd(aItemPl,{"CNB_QUANT"		, 1	, NIL})
			Aadd(aItemPl,{"CNB_VLUNIT"		, TFL->TFL_TOTMI	, NIL})
			Aadd(aItemPl,{"CNB_TS"			, TFJ->TFJ_TES		, NIL})
			Aadd(aItensPl, aItemPl)
			cItemTFG	:= cItem
		EndIf
		If TFL->TFL_TOTMC > 0
			aItemPl	:=	{}
			cItem	:=	SOMA1(cItem)
			Aadd(aItemPl,{"CNB_FILIAL"		, xFilial("CNB")		, NIL })
			Aadd(aItemPl,{"CNB_NUMERO"		, cNumero				, NIL})
			Aadd(aItemPl,{"CNB_ITEM"			, cItem 				, NIL})
			Aadd(aItemPl,{"CNB_PRODUT"		, TFJ->TFJ_GRPMC		, NIL})
			Aadd(aItemPl,{"CNB_QUANT"		, 1	, NIL})
			Aadd(aItemPl,{"CNB_VLUNIT"		, TFL->TFL_TOTMC	, NIL})
			Aadd(aItemPl,{"CNB_TS"			, TFJ->TFJ_TES		, NIL})
			Aadd(aItensPl, aItemPl)
			cItemTFH	:= cItem
		EndIf
		If TFL->TFL_TOTLE > 0
			aItemPl	:=	{}
			cItem	:=	SOMA1(cItem)
			Aadd(aItemPl,{"CNB_FILIAL"		, xFilial("CNB")		, NIL })
			Aadd(aItemPl,{"CNB_NUMERO"		, cNumero				, NIL})
			Aadd(aItemPl,{"CNB_ITEM"			, cItem 				, NIL})
			Aadd(aItemPl,{"CNB_PRODUT"		, TFJ->TFJ_GRPLE		, NIL})
			Aadd(aItemPl,{"CNB_QUANT"		, 1	, NIL})
			Aadd(aItemPl,{"CNB_VLUNIT"		, TFL->TFL_TOTLE	, NIL})
			Aadd(aItemPl,{"CNB_TS"			, TFJ->TFJ_TES		, NIL})
			Aadd(aItensPl, aItemPl)
			cItemTFI	:= cItem
		EndIf
	EndIf
	
	CNTA200(aHeader,aItensPl,3,"")	
			
	If !lMsErroAuto
		
		//Gera Permissão da filial para a planilha
		Reclock("CPD", .T.)
		CPD->CPD_FILIAL := xFilial("CPD")
		CPD->CPD_CONTRA	:= cContr
		CPD->CPD_FILAUT	:= cFilAnt
		CPD->CPD_NUMPLAN:= cNumero
		CPD->(MsUnlock())
	
		aAdd(aItLocal, {cCodLocal, cNumero, {cItemTFF, cItemTFG, cItemTFH, cItemTFI} })//inclui referencia para o local	
	Else
		lRetorno := .F.
		MostraErro()
	EndIf
	
	If lRetorno
		// Guarda os valores de cada produto e sua relação com a planilha e o item da planilha, que será utilizado para ativação do local de atendimento
		DbSelectArea("TFI")
		DbSetOrder(3)
		If TFI->(DbSeek(xFilial("TFI") + cCodLocal))
			While !TFI->(Eof())
				If TFI->TFI_CODPAI == cCodLocal				
					Aadd(aItLcPl,{TFI->TFI_COD, cNumero}) //guarda o valor da planilha e item da planilha referente ao produtorh
				EndIf
				TFI->(DbSkip())
			End
		EndIf
		DbSelectArea("TFF")
		DbSetOrder(3)
		If TFF->(DbSeek(xFilial("TFF") + cCodLocal))
			While !TFF->(Eof())
				If TFF->TFF_CODPAI == cCodLocal
					Aadd(aItRhPl,{(cAliasTFF)->TFF_COD, cNumero}) //guarda o valor da planilha e item da planilha referente ao produtorh
					
					IF !lFilTFF
						Aadd(aItemRH,{;
							(cAliasTFF)->TFF_PRODUT	,; //ITEMRH_PRODUT
							(cAliasTFF)->TFF_CARGO	,;	//ITEMRH_CARGO
							(cAliasTFF)->TFF_FUNCAO	,; 	//ITEMRH_FUNCAO
							(cAliasTFF)->TFF_PERINI	,; 	//ITEMRH_PERINI
							(cAliasTFF)->TFF_PERFIM	,;	//ITEMRH_PERFIM
							(cAliasTFF)->TFF_TURNO	,; 	//ITEMRH_TURNO
							(cAliasTFF)->TFF_QTDVEN	,; 	//ITEMRH_QTD
							(cAliasTFF)->TFF_COD,; 		//ITEMRH_CODTFF
							If( lSeqTrn, (cAliasTFF)->TFF_SEQTRN, ""),;//	ITEMRH_SEQTRN
							.T.	}) // ITEMRH_RECLOC
					ELSE
						Aadd(aItemRH,{;
							(cAliasTFF)->TFF_PRODUT	,; //ITEMRH_PRODUT
							(cAliasTFF)->TFF_CARGO	,;	//ITEMRH_CARGO
							(cAliasTFF)->TFF_FUNCAO	,; 	//ITEMRH_FUNCAO
							(cAliasTFF)->TFF_PERINI	,; 	//ITEMRH_PERINI
							(cAliasTFF)->TFF_PERFIM	,;	//ITEMRH_PERFIM
							(cAliasTFF)->TFF_TURNO	,; 	//ITEMRH_TURNO
							(cAliasTFF)->TFF_QTDVEN	,; 	//ITEMRH_QTD
							(cAliasTFF)->TFF_COD,; 		//ITEMRH_CODTFF
							If( lSeqTrn, (cAliasTFF)->TFF_SEQTRN, ""),;//	ITEMRH_SEQTRN
							.T. ,; // ITEMRH_RECLOC
							(cAliasTFF)->TFF_FILIAL	}) 	//ITEMRH_FILTFF					
					ENDIF  
						
					DbSelectArea("TFG")
					DbSetOrder(3)
					If TFG->(DbSeek(xFilial("TFG") + (cAliasTFF)->TFF_COD))
						While !TFG->(Eof())
							If TFG->TFG_CODPAI == (cAliasTFF)->TFF_COD
								Aadd(aItMtImp,{(cAliasTFG)->TFG_COD, cNumero}) //guarda o valor da planilha e item da planilha referente ao produtorh	
							EndIf			
							TFG->(DbSkip())
						End
					EndIf
				
					DbSelectArea("TFH")
					DbSetOrder(3)
					If TFH->(DbSeek(xFilial("TFH") + (cAliasTFF)->TFF_COD))
						While !TFH->(Eof())
							If TFH->TFH_CODPAI == (cAliasTFF)->TFF_COD
								Aadd(aItMtCns,{(cAliasTFH)->TFH_COD, cNumero}) //guarda o valor da planilha e item da planilha referente ao produtorh
							EndIf			
							TFH->(DbSkip())
						End
					EndIf			
				EndIf			
				TFF->(DbSkip())
			End
		EndIf
		cNumero	:= SOMA1(cNumero)
		At850CnfAlc(cContr,aLocal[nCont][2],aItemRH)
	EndIf
Next nCont	

Aadd(aItXPl,{aItLcPl, aItRhPl, aItMtImp, aItMtCns, aItLocal})

RestArea(aArea)

Return lRetorno

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At850AtDat

Captura os valores das datas
@author Serviços
@since 31/10/13
@version P11 R9
@param cOport:Oportunidade de Venda do Contrato
@param dDtIni:Data Inicial do Contrato
@param dDtFim:Data Final do Contrato
@return  .T. 
/*/
//-------------------------------------------------------------------------------------------------------------------- 

Static Function At850AtDat(cOport, dDtIni, dDtFim)
Local aDatas	:= {}
Local aArea	:= GetArea()
Local dDatVig


dDatVig := (dDtFim - dDtIni)+1 
Aadd(aDatas,	dDatVig)

RestArea(aArea)

Return aDatas

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At850PropLoc
Verifica quantos Locais de atendimento tem para a proposta comercial, para definir a quantidade de planilhas que devem ser criadas e os valores que deve ter atribuido ao produto na planilha.
@author Serviços
@since 31/10/13
@version P11 R9
@param cPropCont:Proposta Comercial do Contrato
@param cFilProp:Filial da Proposta
@param cRevisao:Revisão da proposta
@return  .T. 
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function At850PropLoc(cPropCont,cFilProp, cRevisao)
Local aArea	:=	GetArea()
lOCAL aLocais	:= {}
Local cQuery	:= ""
Local cAliasTFJ	:=	"TFJ"

DbSelectArea("TFJ")
DbsetOrder(1)
	
cAliasTFJ	:= GetNextAlias()
	cQuery		:= "SELECT TFL_CODIGO, TFL_LOCAL"
	cQuery		+= " FROM " + RetSQLName("TFJ")
	cQuery		+= " INNER JOIN " + RetSQLName("TFL")  
	cQuery		+= " ON " + RetSQLName("TFJ")+".TFJ_CODIGO = " + RetSQLName("TFL")+".TFL_CODPAI "
	cQuery		+= " AND " + RetSQLName("TFJ")+".TFJ_FILIAL = " + RetSQLName("TFL")+".TFL_FILIAL "
	cQuery		+= " WHERE TFJ_PROPOS = '" + cPropCont + "'"
	cQuery		+= " AND TFJ_FILIAL = '" + 	cFilProp + "'" 
	cQuery		+= " AND TFJ_PREVIS = '" + cRevisao + "'"
	
	cQuery		:= ChangeQuery(cQuery)
	DbUseArea(.T., "TOPCONN",TcGenQry(,,cQuery), cAliasTFJ, .T., .T.)

While !(cAliasTFJ)->(Eof())					 

	aAdd(aLocais,{(cAliasTFJ)->TFL_CODIGO		,;
					(cAliasTFJ)->TFL_LOCAL	})	
		
	(cAliasTFJ)->(DbSkip())	
End

RestArea(aArea)

Return aLocais

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At850CnfAlc
Configuração da alocação
@author Serviços
@since 31/10/13
@version P11 R9
@param cContr:Número do Contrato
@param cLocal:Local de Atendimento
@param aItemRH:Itens de recursos humanos, material operacional e material de consumo
@return  .T. 
/*/
//--------------------------------------------------------------------------------------------------------------------

Function At850CnfAlc(cContr,cLocal,aItemRH)

Local lRet			:= .T. 
Local lReturn		:= .T.
Local lRecLock	:= .T.
Local aArea		:= GetArea()
Local aTabPadrao	:= {}
Local aTabCalend	:=	{}
Local aExcePer	:=	{}
Local cAliasABQ	:= "ABQ"
Local cItem		:= "00"
Local cTurno		:= ""
Local nCont		:= 0
Local nX			:= 0 
Local nTotHrsEst	:= 0  									
Local dDataIni	
Local dDataFim
Local lFilTFF		:= FindFunction("ExistFilTFF") .And. ExistFilTFF()

DbSelectArea(cAliasABQ)
DbSetOrder(1)

For nCont	:= 1 To Len(aItemRH) 
	
	dDataIni	:= aItemRH[nCont][ITEMRH_PERINI]
 	dDataFim	:= aItemRH[nCont][ITEMRH_PERFIM]
 	cTurno		:= aItemRH[nCont][ITEMRH_TURNO]
 	cSeqTrn	:= If(Empty(aItemRH[nCont][ITEMRH_SEQTRN]), "01", aItemRH[nCont][ITEMRH_SEQTRN]) 	
	aTabPadrao	:= {}
	aTabCalend	:= {}
	aExcePer	:= {}
	nTotHrsEst	:= 0
	lRecLock	:= .T.
	
	If Len(aItemRH[nCont]) >= ITEMRH_RECLOC .And. ValType(aItemRH[nCont,ITEMRH_RECLOC]) == "L"  
		lRecLock := aItemRH[nCont,ITEMRH_RECLOC]
	EndIf	
	
	If lRecLock
	
		ABQ->(DbSetOrder(1))//ABQ_FILIAL+ABQ_CONTRT+ABQ_ITEM
		ABQ->(DbSeek(xFilial("ABQ")+cContr))
		While !ABQ->(Eof()) .AND. ABQ->ABQ_FILIAL == xFilial("ABQ") .AND. ABQ->ABQ_CONTRT == cContr
			cItem := ABQ->ABQ_ITEM
			ABQ->(DbSkip())
		End
		cItem:=SOMA1(cItem)
	Else 
	
		ABQ->(DbSetOrder(1))//ABQ_FILIAL+ABQ_CONTRT+ABQ_ITEM
		ABQ->(DbSeek(xFilial("ABQ")+cContr))
		While !ABQ->(Eof()) .AND. ABQ->ABQ_FILIAL == xFilial("ABQ") .AND. ABQ->ABQ_CONTRT == cContr
		
			IF !lFilTFF
				If ABQ->ABQ_CODTFF == aItemRH[nCont][8]
					Exit
				EndIf
			ELSE
				If (ABQ->ABQ_CODTFF == aItemRH[nCont][8]) .AND. (ABQ->ABQ_FILTFF == aItemRH[nCont][ITEMRH_FILTFF])
					Exit
				EndIf
			ENDIF
						
			ABQ->(DbSkip())
		End	
					
	EndIf

	lReturn := CriaCalend(dDataIni,dDataFim,cTurno,cSeqTrn,@aTabPadrao,@aTabCalend,xFilial("SR6"),,,,aExcePer)
	If lReturn
		For nX := 1 To Len(aTabCalend)
			If aTabCalend[nX][6] == "S"
				If Substr(aTabCalend[nX][4],2,1) == "E"
					nTotHrsEst += TxAjtHoras(aTabCalend[nX][7])
				ElseIf Substr(aTabCalend[nX][4],2,1) == "S"  
					nTotHrsEst += TxAjtHoras(aTabCalend[nX][9])	
				EndIf
			EndIf	
		Next nX
	EndIf 
		
	RecLock( cAliasABQ, lRecLock )
	ABQ->ABQ_FILIAL	:=	xFilial("ABQ")
	ABQ->ABQ_CONTRT	:=	cContr
	If lRecLock
		ABQ->ABQ_ITEM	:= cItem
	EndIf
	ABQ->ABQ_PRODUT	:=	aItemRH[nCont][ITEMRH_PRODUT]
	ABQ->ABQ_TPPROD	:=	"2"
	ABQ->ABQ_TPREC	:=	"1"
	ABQ->ABQ_CARGO	:= aItemRH[nCont][ITEMRH_CARGO]
	ABQ->ABQ_FUNCAO	:= aItemRH[nCont][ITEMRH_FUNCAO]
	ABQ->ABQ_PERINI	:= aItemRH[nCont][ITEMRH_PERINI]
	ABQ->ABQ_PERFIM	:= aItemRH[nCont][ITEMRH_PERFIM]
	ABQ->ABQ_TURNO	:= aItemRH[nCont][ITEMRH_TURNO]
	ABQ->ABQ_HRSEST	:=	nTotHrsEst
	ABQ->ABQ_FATOR	:= aItemRH[nCont][ITEMRH_QTD]
	ABQ->ABQ_TOTAL	:= ABQ->ABQ_HRSEST*aItemRH[nCont][ITEMRH_QTD]
	ABQ->ABQ_SALDO	:= ABQ->ABQ_HRSEST*aItemRH[nCont][ITEMRH_QTD]
	ABQ->ABQ_ORIGEM	:=	"CN9"
	ABQ->ABQ_CODTFF	:= aItemRH[nCont][ITEMRH_CODTFF]
	ABQ->ABQ_LOCAL	:= cLocal
	IF lFilTFF
		ABQ->ABQ_FILTFF	:= aItemRH[nCont][ITEMRH_FILTFF]
	ENDIF
	ABQ->(MsUnlock())
	
Next nCont

RestArea(aArea)

Return lRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At850AtvLocAtnd
Ativa Locais de Atendimento
@author Serviços
@since 31/10/13
@version P11 R9
@param cContr:Número do Contrato
@param cRevis:Revisão do Contrato
@param aLocais:Locais de Atendimento
@param cProp:Proposta Comercial
@param cReviPr:Revisão da Proposta
@return  .T. 
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function At850AtvLocAtnd(cContr, cRevis, aLocais, cProp, cReviPr)
Local aArea	:= GetArea()
Local lRet		:= .T.
Local cAliasTFL	:= "TFL"
Local cAliasTFF	:= "TFF"
Local cAliasTFI	:= "TFI"
Local cAliasTFG	:= "TFG"
Local cAliasTFH	:= "TFH"
Local cAliasTEV	:= "TEV"
Local cAliasTFJ	:= "TFJ"

Local nPos 		:= 0
Local nCont		:= 0
For nCont	:= 1 to Len(aLocais)   //Atribui à TFL o contrato e revisão a qual ele pertence
	DbSelectArea(cAliasTFL)
	DbSetOrder(1)//TFL_FILIAL + TFL_CODIGO
	If DbSeek(xFilial(cAliasTFL) + aLocais[nCont][1])
		
		RecLock(cAliasTFL,.F.)
		(cAliasTFL)->TFL_CONTRT	:= cContr
		(cAliasTFL)->TFL_CONREV	:= cRevis
		
		//Atribui referencias as planilhas
		nPos := aScan(aItXPl[1][5], {|x|x[1]==aLocais[nCont][1]})
		If nPos > 0					
			(cAliasTFL)->TFL_PLAN := aItXPl[1][5][nPos][2]//Planilha							
			(cAliasTFL)->TFL_ITPLRH := aItXPl[1][5][nPos][3][1]//Item RH		
			(cAliasTFL)->TFL_ITPLMI := aItXPl[1][5][nPos][3][2]//Item material implantação
			(cAliasTFL)->TFL_ITPLMC := aItXPl[1][5][nPos][3][3]//Item Material de Consumo					
			(cAliasTFL)->TFL_ITPLLE := aItXPl[1][5][nPos][3][4]//Item Locação de equipamentos						
		EndIf
	
		MsUnlock()	
		
	EndIf
Next nCont

//Atualiza Numero de Contrato TFF
TFF->(DbSetOrder(1))//TFF_FILIAL+TFF_CODIGO
For nCont	:= 1 to Len(aItXPl[1][2])
	If TFF->(DbSeek(xFilial(cAliasTFF)+aItXPl[1][2][nCont][1]))
		RecLock(cAliasTFF,.F.)
		(cAliasTFF)->TFF_CONTRT	:= cContr
		(cAliasTFF)->TFF_CONREV	:= cRevis
		MsUnlock()	
	EndIf
Next nCont
	
//Atualiza Numero de Contrato TFI
(cAliasTFI)->(DbSetOrder(1))//TFI_FILIAL+TFI_CODIGO
For nCont	:= 1 to Len(aItXPl[1][1])		//Atribui à TFI referente ao contrato a planilha e o item que eles estão associados.
	If (cAliasTFI)->(DbSeek(xFilial(cAliasTFI)+aItXPl[1][1][nCont][1]))	
		RecLock(cAliasTFI,.F.)
		(cAliasTFI)->TFI_CONTRT	:= cContr
		(cAliasTFI)->TFI_CONREV	:= cRevis
		MsUnlock()
	EndIf	
Next nCont	


DbSelectArea(cAliasTFJ)		//Atribui à TFJ o contrato e revisão a qual ele está relacionado.
DbSetOrder(2)
If DbSeek(xFilial(cAliasTFJ) + cProp + cReviPr)
	RecLock(cAliasTFJ,.F.)
	(cAliasTFJ)->TFJ_CONTRT	:= cContr
	(cAliasTFJ)->TFJ_CONREV	:= cRevis
	MsUnlock()
EndIf

For nCont	:= 1 to Len(aItXPl[1][1])		//Atribui à TFI referente ao contrato a planilha e o item que eles estão associados.	
	DbSelectArea(cAliasTEV)
	DbSetOrder(1)
	DbSeek(xFilial(cAliasTEV) + aItXPl[1][1][nCont][1])
	While !(cAliasTEV)->(Eof())
		If (cAliasTEV)->TEV_CODLOC == aItXPl[1][1][nCont][1]
			RecLock(cAliasTEV,.F.)
			(cAliasTEV)->TEV_SLD	:= (cAliasTEV)->TEV_QTDE
			MsUnlock()
		EndIf
		(cAliasTEV)->(DbSkip())
	End
Next nCont	

For nCont	:= 1 to Len(aItXPl[1][3])	//Atribui à TFI referente ao contrato a planilha e o item que eles estão associados.
	DbSelectArea(cAliasTFG)
	DbSetOrder(1)
	If DbSeek(xFilial(cAliasTFG) + aItXPl[1][3][nCont][1])
		RecLock(cAliasTFG,.F.)
		(cAliasTFG)->TFG_SLD	:= (cAliasTFG)->TFG_QTDVEN	
		MsUnlock()
	EndIf
Next nCont	

For nCont	:= 1 to Len(aItXPl[1][4]) //Atribui à TFI referente ao contrato a planilha e o item que eles estão associados.
	DbSelectArea(cAliasTFH)
	DbSetOrder(1)
	If DbSeek(xFilial(cAliasTFH) + aItXPl[1][4][nCont][1])
		RecLock(cAliasTFH,.F.)	
		(cAliasTFH)->TFH_SLD	:= (cAliasTFH)->TFH_QTDVEN
		MsUnlock()	
	EndIf
Next nCont

RestArea(aArea)

Return lRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AT850DtInFim
Determina a data inicial e final do contrato de acordo com a menor data de início e a maior data final dos locais da 
proposta comercial.
@author Serviços
@since 28/11/13
@version P11 R9

@return  aRet: Array com o valor da data inicial e final. 
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function AT850DtInFim(cCodProp,cRevProp)
Local aAreaTFL		:= GetArea()
Local cAliasTFL	:=""
Local cQuery		:=""
Local aRet			:={}
Local dDtIni
Local dDtFim
Local cCnPag 		:=""

DbSelectArea("TFL")
DbsetOrder(1)
cAliasTFL	:= GetNextAlias()
cQuery	:=	"SELECT * "
cQuery	+=	" FROM "+RetSqlName("TFL") 
cQuery	+=	" INNER JOIN "+RetSqlName("TFJ") 
cQuery +=	" ON TFL_CODPAI = TFJ_CODIGO"
cQuery	+=	" WHERE TFJ_PROPOS = '"+cCodProp+"'"
cQuery	+=	" AND TFL_FILIAL = '"+xFilial('TFL')+"'"
cQuery	+=	" AND TFJ_PREVIS = '"+cRevProp+"'"
cQuery	+=	" AND " +RetSqlName("TFJ")+".D_E_L_E_T_=''"
cQuery	+=	" AND " +RetSqlName("TFL")+".D_E_L_E_T_=''"

cQuery		:= ChangeQuery(cQuery)
DbUseArea(.T., "TOPCONN",TcGenQry(,,cQuery), cAliasTFL, .T., .T.)

dDtIni:= (cAliasTFL)->TFL_DTINI
dDtFim:= (cAliasTFL)->TFL_DTFIM


While !(cAliasTFL)->(Eof())
	If (cAliasTFL)->TFL_DTINI < dDtIni
		dDtIni	:= (cAliasTFL)->TFL_DTINI
	EndIf
	If (cAliasTFL)->TFL_DTFIM > dDtFim
		dDtFim	:= (cAliasTFL)->TFL_DTFIM
	EndIf
	cCnPag:= (cAliasTFL)->TFJ_CONDPG
	(cAliasTFL)->(DbSkip())
EndDo	
(cAliasTFL)->(DbCloseArea())

aadd(aRet, dDtIni)
aadd(aRet, dDtFim)
aadd(aRet, cCnPag)
RestArea(aAreaTFL)
Return aRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At850ValCau
Valida o campo do percentual de caução.
@author Serviços
@since 26/12/13
@version P11 R9

@return  aRet: Array com o valor da data inicial e final. 
/*/
//--------------------------------------------------------------------------------------------------------------------

Function At850ValCau(cCombo3)
Local lRet:= .T.

If cCombo3=STR0005
	lRet:= .T.
Else
	lRet:= .F.
EndIf

Return lRet
