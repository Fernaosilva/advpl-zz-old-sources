#include "PROTHEUS.CH"
#include "PLSMGER.CH"
#include "Plsa470.ch"
#include "COLORS.CH"
#DEFINE pMoeda "@E 999,999,999,999.99"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA470 ³ Autor ³ Tulio Cesar          ³ Data ³ 29.05.2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gerar contas a pagar aos credenciados.                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSA470()
Local lDismarca		:= GetNewPar("MV_PLSMLOT","0")=="1" 
LOCAL cSQL        	:= ""
LOCAL aIndices 		:= {}
LOCAL aMsg     		:= {}
LOCAL cFilBAF		:= ""     
PRIVATE lMarkt 		:= .T.
PRIVATE cCadastro 	:= STR0001 // "Lotes de Pagamentos da Rede de Atendimento"
PRIVATE aRotina   	:= MenuDef()
PRIVATE oTex       	:= nil    
PRIVATE nValorGlo  	:= 0

//TISS 2.2 - Requisitos minimos é a existencia da tabela BRI e a existencia da função PLSRETLDP
If ! ( PLSALIASEX("BRI") .And. FindFunction("PLSRETLDP") ) 
   Final("Necessário atualizar pacote da TISS 2.2 para se utilizar esta funcionalidade.")
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o usuario tem alguma operadora parametrizada            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
If Empty(PLSINTPAD())
    Return
EndIf    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o parametro MV_PLSMLOT esta ativo = 1 e desmarca todos os marcados           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
If lDismarca
   	cSQL := "UPDATE "+RetSQLName("BAU")+" SET BAU_OK = "
	cSQL := cSQL + "'  '"    
   	cSQL += " WHERE BAU_FILIAL = '"+xFilial("BAU")+"' AND D_E_L_E_T_ = ' '"
   	
   	TCSQLExec(cSQL)
   	DbSelectarea("SX6")
   	
	SX6->(DbSetOrder(1))
	IF SX6->(DbSeek(xFilial("BAU")+"MV_PLSMLOT"))
		SX6->(RecLock("SX6",.F.))
	   		SX6->X6_CONTEUD := "0"
	  	SX6->(MsUnLock())
	EndIf	
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testa possibilidade de usar a rotina...                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  substr(GETMV("MV_PLTIPE2"),1,1) <> '"' .and.  substr(GETMV("MV_PLTIPE2"),1,1) <> "'" 
    If ! ( upper(substr(GETMV("MV_PLTIPE2"),1,5)) == "EXECB" .Or. upper(substr(GETMV("MV_PLTIPE2"),1,2)) == "U_" )
       MsgStop(STR0106) // "O parametro MV_PLTIPE2 deve conter um comando com sintaxe AdvPl, ou seja, deve conter uma literal entre aspas ou uma chamada de funcao (execblock)."
       Return
    Endif   
Endif         

SIX->(DbSetOrder(1))
If ! SIX->(MsSeek("BD75"))
   aadd(aIndices,{"BD7","5","BD7_FILIAL + BD7_CODOPE + BD7_OPELOT + BD7_NUMLOT + BD7_CODRDA",STR0107}) //"Lote de Pagamento + Guia"
Endif

If ! SIX->(MsSeek("BD76"))
   aadd(aIndices,{"BD7","6","BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_FASE",STR0108}) //"Operadora + Local Digitacao + PEG + Numero + Fase"
Endif

If ! SIX->(MsSeek("B152"))
   aadd(aIndices,{"B15","2","B15_FILIAL + B15_OPERDA + B15_ANOLOT + B15_MESLOT + B15_CODRDA + B15_NUMLOT + B15_CLIENT + B15_LOJA",STR0128}) // "Oper RDA + Ano Lote + Mes Lote + Cod RDA + Num Lote + Cliente + Loja"
Endif

If Len(aIndices) > 0  
   PLSCRIGEN(aIndices,{ {STR0109,"@C",50} ,  {STR0110,"@C",30 }    , {STR0111,"@C",300 } ,{STR0112,"@C",300 } } ,STR0113) //"Indice/Tabela"###"Ordem"###"Chave"###"Descricao da Chave"###"Por favor Antes de utilizar esta rotina crie os indices abaixo e reinicialize o Topconnect."
   Return
Endif

If  ! PLSALIASEX("B15") 
    aadd(aMsg,{STR0115}) // "Falta criar a tabela B15-Bases INSS Pagto RDA p/ Sefip"
Endif
If  BGQ->(FieldPos("BGQ_CONEMP")) == 0
    aadd(aMsg,{STR0116}) // "Falta criar o campo BGQ_CONEMP"
Endif
If  BGQ->(FieldPos("BGQ_SUBCON")) == 0
    aadd(aMsg,{STR0117}) // "Falta criar o campo BGQ_SUBCON"
Endif
If Len(aMsg) > 0  
   PLSCRIGEN(aMsg,{ {STR0118,"@C",300} } ,STR0119) // "Mensagem" ## "Nao sera possivel prosseguir os calculos em funcao das criticas abaixo:"
   Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SE2->(FieldPos("E2_COFINS")) == 0 .Or. SE2->(FieldPos("E2_PIS")) == 0 .Or. SE2->(FieldPos("E2_CSLL")) == 0
   MsgStop(STR0114)    //"Por favor crie os campos E2_PIS, E2_COFINS e E2_CSLL (SE2) antes de proseguir a utilizacao desta rotina."
   Return
Endif

CriaSX1()  
AjustaSXB()
AjustaSX3()
AjustaSIX()
AjustaSX6()

If ExistBlock("PL470BAF")
	cFilBAF := ExecBlock("PL470BAF",.F.,.F.,cFilBAF)
Endif

BAF->(DbSetOrder(1))
BAF->(MsSeek(xFilial("BAF")))
BAF->(mBrowse(006,001,022,075,"BAF",nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,cFilBAF))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA470NEW ³ Autor ³ Tulio Cesar       ³ Data ³ 29.05.2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gerar um novo lote de pagamento                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA470NEW()
LOCAL   nInd        := 0
LOCAL   cSQL        := ""
LOCAL   cCampos   	:= GetNewPar("MV_PLSFBAU","BAU_CODIGO,BAU_NOME,BAU_CONREG,BAU_TIPPRE")
LOCAL   bEnd      	:= {|| oDlg:End() }
LOCAL   lProcessa 	:= .T. 
LOCAL   aRotiBkp  	:= aClone(aRotina)
LOCAL   aCampos   	:= {}         
LOCAL   aAuxFld   	:= {}
LOCAL   aLegMark  	:= {}
Local 	lRet 		:= .F.
Local 	nI 		:= 0

PRIVATE oMBrwBAU	:= nil
PRIVATE cMarca 		:= ""
PRIVATE cTitulo  	:= STR0008 //"Pagamento a Credenciados"
PRIVATE oDlg        := nil
PRIVATE oBrowse     := nil                         
PRIVATE lCheck   	:= .T.
PRIVATE oCheck      := nil
PRIVATE aTela       := {}
PRIVATE cAno       	:= ""
PRIVATE cMes       	:= ""
PRIVATE dVencto    	:= ctod("")
PRIVATE cFiltro    	:= ""
PRIVATE dDatMvIni  	:= ctod("")
PRIVATE dDatMvFin  	:= ctod("")
PRIVATE dDataPagto 	:= cTod("") 
PRIVATE cLocDigIn  	:= ""
PRIVATE cLocDigFi  	:= ""
PRIVATE cCodPegIn  	:= ""
PRIVATE cCodPegFi  	:= ""
PRIVATE cNumMovIn  	:= ""
PRIVATE cNumMovFi  	:= ""
PRIVATE cCodOpe    	:= PLSINTPAD()
PRIVATE cCdEmpDeS  	:= ""
PRIVATE cCdEmpAteS 	:= ""
PRIVATE cExcessao  	:= ""
PRIVATE lGerPagBlo 	:= .F. 
PRIVATE cLoteImp   	:= ""
PRIVATE cCodDC     	:= ""
PRIVATE cCodDC1    	:= ""
PRIVATE cCodDC2    	:= ""
PRIVATE cCodDC3    	:= ""
PRIVATE cCodDC4    	:= ""
PRIVATE cCodDC5    	:= ""
PRIVATE cCodDC6    	:= ""
PRIVATE cCodNat    	:= ""
PRIVATE lGuiCob    	:= .F.
PRIVATE cCopCre    	:= ""   
PRIVATE cRdaDe     	:= ""
PRIVATE cRdaAte    	:= ""
PRIVATE cGrpPag    	:= ""
PRIVATE lCalcImp   	:= .F.
PRIVATE nApUsDif   	:= 0
PRIVATE cInd       	:= CriaTrab(Nil,.F.)
PRIVATE nIndEsp    	:= 0
PRIVATE cHisTit    	:= ""
PRIVATE cPerg      	:= "PLA470"
PRIVATE cMarkBr    	:= ""
PRIVATE cRdaFiltro 	:= ""
PRIVATE lLimpaTudo	:=.F.
PRIVATE lFirst		:=.T.              
PRIVATE cExcPeg		:= ""
PRIVATE cNoExcPeg		:= "" // Variavel criada para trazer somente as PEG´s não selecionadas. para tratamento de estouro em BD #CAIO MACIENTE
PRIVATE cChaOLP		:= ""
PRIVATE cParOld		:= ""
PRIVATE cProcDe		:= ""
PRIVATE cProcAte		:= ""
PRIVATE lAneste	    := .F.

STATIC lMsgProc		:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Busca parametros...                                                      
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if !A470Perg()
	lMsgProc := .F.
   return
endif   

//Controla a mensagem dos campos referente a rotina de processo - MV_PAR33 e MV_PAR34.
lMsgProc := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Busca campos que serao exibidos no browse...                             
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
STORE FIELDS "BAU" TO aAuxFld FOR AllTrim(SX3->X3_CAMPO) $ cCampos

SX3->(DbSetOrder(2))
If SX3->(MsSeek("BAU_OK"))
   aadd(aCampos,{SX3->X3_CAMPO,,SX3->X3_TITULO,SX3->X3_PICTURE})  
Else
   Help("",1,"PLSA470OK")
Endif   

For nInd := 1 To Len(aAuxFld)
    If SX3->(MsSeek(aAuxFld[nInd]))
       aadd(aCampos,{SX3->X3_CAMPO,,SX3->X3_TITULO,SX3->X3_PICTURE})
    Endif   
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Acessa parametros da opcao...                                            
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

pergunte(cPerg,.f.)

cAno       := mv_par01
cMes       := mv_par02
dVencto    := iif( empty(mv_par03), PLSCHKNCAL(), mv_par03)
cFiltro    := allTrim(mv_par04)
cHisTit    := mv_par05
dDatMvIni  := mv_par06
dDatMvFin  := mv_par07
cLocDigIn  := mv_par08
cLocDigFi  := mv_par09
cCodPegIn  := mv_par10
cCodPegFi  := mv_par11
cNumMovIn  := mv_par12
cNumMovFi  := mv_par13
cCodOpe    := mv_par14
cCdEmpDeS  := mv_par15
cCdEmpAteS := mv_par16
cExcessao  := mv_par17
lGerPagBlo := mv_par18==1
cLoteImp   := mv_par19
cCodDC1    := mv_par20
cCodDC2    := mv_par21
cCodDC3    := mv_par22
cCodDC4    := mv_par23
cCodDC5    := mv_par24
cCodDC6    := mv_par25
cCodNat    := mv_par26
lGuiCob    := mv_par27==1
cCopCre    := fMntPAR24(mv_par28)
cRdaDe     := mv_par29
cRdaAte    := mv_par30
cGrpPag    := AllTrim(mv_par31)
cProcDe    := mv_par33
cProcAte   := mv_par34
lAneste	   := mv_par41==1

lCalcImp   := .F.

if ! empty(cFiltro)
lRet := .T.
endif

If GetNewPar("MV_PLATIOD","0") == '1' .AND. BD7->(Fieldpos("BD7_USDIF")) > 0 
	nApUsDif   := mv_par32
Else
	nApUsDif   := 2
EndIf

aRotina := {	{ STR0002,'BAU->(AxPesqui())'		,  0 , K_Incluir    , 0, Nil},;	//"Pesquisar"	        
				{ STR0148,'A470SldMar()'				,  0 , K_Pesquisar  , 0, .F.},;//"Saldo Selecionado(s)"
            	{ STR0149,'PLSVALPAG("PLSA470")'	,  0 , K_Visualizar , 0, Nil},;	//"Saldo Posicionado"
            	{ STR0150,'A470TitMar()'  			,  0 , K_Incluir    , 0, Nil},;//"Gerar Pgto."
            	{ "Marca/Desmarca todos",'A470Inverte()'  ,  0 , K_Pesquisar    , 0, Nil}}	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Varios pagamentos no mes
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if  getNewPar("MV_PLPGUNI","1") == "3" 
   aadd( aRotina,{ STR0120 ,'A470TitMar(.t.)' , 0 , K_Incluir , 0 , Nil} )	//"Gerar Pgto Selec - Ult Calc Mes"
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ BOPS 102025 - Se o lote de pagamento eh referente a um Lote de Importacao, ³
//³               verifica se todas as guias estao com a fase "3-Pronta".      ³
//³               Caso haja guias que nao estejam prontas, nao gera o lote de  ³
//³               pagamento. Isso se faz necessario para que o Titulo de Con-  ³
//³               testacao seja gerado corretamente, ou seja, no valor total   ³
//³               glosado no Lote de Importacao em questao.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !empty(cLoteImp) .And. !lAneste .AND. GetNewPar("MV_PLFTGLI", .T.) 
	if ! PLSLOTIMP(cLoteImp, @cRdaDe, @cRdaAte, @mv_par29, @mv_par30)
		lProcessa := .F.
	endIf
endIf        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para avaliar a continuidade do processo                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PLS470OK")
   lRet := ExecBLock("PLS470OK",.F.,.F.,{"I",dDataBase})
   If !lRet
      Return
   Endif
EndIf   

If lProcessa
	If  lGuiCob .and. ( BD6->(FieldPos("BD6_NUMSE1")) == 0 .and. BD6->(FieldPos("BD6_NUMTIT")) == 0 )
	    msgalert(STR0009) //"Para tratar apenas as guias ja cobradas, eh necessario ter o campo BD6_NUMSE1 criado e atualizado BD6"
	    lGuiCob := .F.
	Endif             

	If  lGuiCob
	    msgalert(STR0010) //"Atencao: estara sendo gerado pagamento apenas para as guias ja cobradas !"
	Endif             

	If  ! empty(alltrim(cCodDC1) + alltrim(cCodDC2) + alltrim(cCodDC3) + alltrim(cCodDC4) + alltrim(cCodDC5) + alltrim(cCodDC6))
	    cCodDC := alltrim(cCodDC1) + "," + alltrim(cCodDC2)+ "," + alltrim(cCodDC3)+ "," + alltrim(cCodDC4)+ "," + alltrim(cCodDC5)+ "," + alltrim(cCodDC6)
	    cCodDC := strtran(cCodDC,",,",",")
	Else
	    cCodDC := ""
	Endif        
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Executa um filtro no arquivo de credenciados...                          
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	BAU->(dbSetOrder(2))
	BAU->(msSeek(xFilial("BAU")))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ markbrow
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   	oMBrwBAU:= FWMarkBrowse():New()
	oMBrwBAU:SetAlias("BAU")
	oMBrwBAU:SetMenuDef("PLSA470")
	oMBrwBAU:SetDescription("")
	oMBrwBAU:ForceQuitButton()
	oMBrwBAU:SetFieldMark("BAU_OK")
	oMBrwBAU:SetSemaphore(.T.)
	oMBrwBAU:SetAllMark({ ||  A470Inverte(oMBrwBAU) })
	
	// Registra a marca definida para o browse. Esta marca será usada no processamento.
	cMarca := oMBrwBAU:cMark
	oMBrwBAU:Activate()
	
	If cMarca == nil .and. oMBrwBAU:cMark <> nil
		cMarca := oMBrwBAU:cMark
	Endif   
	
	If cMarca <> nil
		// Desmarca tudo que foi marcado. Devido ao controle de semaforo do FWMarkBrowse não podemos usar
		// O update direto no banco. 
		cSql := "Select R_E_C_N_O_ REGISTRO FROM "+RetSqlName("BAU")+" WHERE BAU_FILIAL = '"+xFilial("BAU")+"' "
		cSql += "AND BAU_OK = '"+cMarca+"' "
		cSql += "AND D_E_L_E_T_ = ' '"
		cSQL := ChangeQuery(cSQL)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TRB1",.F.,.T.)
		While !TRB1->( Eof() )
			BAU->( dbGoto(TRB1->REGISTRO) )
			
			// Desmarca
			oMBrwBAU:MarkRec()
			
			TRB1->( dbSkip() )
		Enddo		
		TRB1->( dbCloseArea() )
	Endif		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Fim da Rotina Principal                                                  
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
endIf

aRotina  := aclone(aRotiBkp)

Return (lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A470Inverte  ºAutor  ³Microsiga           º Data ³  22/08/15º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Função para marcar e desmarcar todos da MarkBrowse        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
function A470Inverte()
Local nReg 	 := BAU->(Recno())
BAU->( dbgotop() ) 

While !BAU->(Eof())
	// Marca ou desmarca. Este metodo respeita o controle de semaphoro. 
	oMBrwBAU:MarkRec()
	
	BAU->(dbSkip())
Enddo

BAU->(dbGoto(nReg))
oMBrwBAU:oBrowse:Refresh(.t.)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ A470MARK³ Autor ³ Tulio Cesar          ³ Data ³ 06.06.2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca/Desmarca todos os itens do Browse...                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A470Mark(lObj)
LOCAL cSQL
DEFAULT lObj := .T.

If  lObj
    MsProcTXT(If(lCheck,STR0016,STR0017)+STR0018) //"Marcando"###"Desmarcando"###" Todos os Credenciados ..." //"Marcando"###"Desmarcando"###" Todos os Credenciados ..."
	ProcessMessages()    
Endif    

cSQL := "UPDATE "+RetSQLName("BAU")+" SET BAU_OK = "
If !lCheck .and. BAU->BAU_OK=cMarkBr
   cSQL := cSQL + "'  '"    
Elseif lCheck .and. Empty(BAU->BAU_OK)  
   cSQL := cSQL + "'"+cMarkBr+"'"
Elseif lCheck .and. BAU->BAU_OK<>cMarkBr  
    msginfo(STR0151)
Endif                                               
cSQL += " WHERE BAU_FILIAL = '"+xFilial("BAU")+"' AND D_E_L_E_T_ = ' '"
TCSQLExec(cSQL)

BAU->(DbGoTop())
BAU->(MsSeek(xFilial("BAU")))

If  lObj
    oBrowse:oBrowse:Refresh()
Endif    

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ A470PERG ³ Autor ³ Tulio Cesar         ³ Data ³ 06.06.2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Acessa pergunta no SX1 para a opcao...                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A470Perg()
LOCAL aOldArea := GetArea()
LOCAL lRet     := .F.

lRet := pergunte("PLA470",.T.)

If lRet                       
   	cAno       := mv_par01
   	cMes       := mv_par02
   	dVencto    := iif( empty(mv_par03), PLSCHKNCAL(), mv_par03)
   	cFiltro    := allTrim(mv_par04)
   	dDatMvIni  := mv_par06
   	dDatMvFin  := mv_par07
   	cLocDigIn  := mv_par08
   	cLocDigFi  := mv_par09
   	cCodPegIn  := mv_par10
   	cCodPegFi  := mv_par11
   	cNumMovIn  := mv_par12
   	cNumMovFi  := mv_par13
   	cCodOpe    := mv_par14
   	cCdEmpDeS  := mv_par15
   	cCdEmpAteS := mv_par16
   	cExcessao  := mv_par17
   	lGerPagBlo := mv_par18==1
   	cLoteImp   := mv_par19
   	cCodDC1    := mv_par20
   	cCodDC2    := mv_par21
   	cCodDC3    := mv_par22
   	cCodDC4    := mv_par23
   	cCodDC5    := mv_par24
   	cCodDC6    := mv_par25	   
   	cCodNat    := mv_par26
   	lGuiCob    := mv_par27==1
   	cCopCre    := fMntPAR24(mv_par28)
   	cRdaDe     := mv_par29
   	cRdaAte    := mv_par30
   	cGrpPag    := AllTrim(mv_par31)
	cProcDe    := mv_par33
	cProcAte   := mv_par34
   
	If GetNewPar("MV_PLATIOD","0") == '1' .AND. Fieldpos("BD7_USDIF") > 0
		nApUsDif   := mv_par32
	Else
		nApUsDif   := 2
	EndIf
	
	If (!(empTy(mv_par03)) .AND. mv_par03 < msdate())
	   MsgStop("Data de Vencimento menor que a data de emissão ou em branco")
	   Return(.F.)
	Endif
	
	If ! Empty(aOldArea[1])
		RestArea(aOldArea)
	Endif
	
	If EMPTY(cProcDe) .OR. EMPTY(cProcAte)
		cFiltro := allTrim(mv_par04)
	EndIf
	
	msAguarde({|| A470IND(cFiltro,.T.,,cCopCre,cRdaDe,cRdaAte,cGrpPag, cProcDe, cProcAte, cCodOpe, cCodPegIn, cCodPegFi)})
	
	cHisTit  := mv_par05   
Endif   

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ A470IND  ³ Autor ³ Tulio Cesar         ³ Data ³ 08.06.2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Remonta indice/filtro no arquivo de fornecedores...        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static Function A470IND(cFiltro,lMsg,lImpFol,cCopCre,cRdaDe,cRdaAte,cGrpPag, cProcDe, cProcAte, cCodOpe, cCodPegIn, cCodPegFi)
LOCAL cFor 		:= "BAU_FILIAL = '"+xFilial("BAU")+"'"
LOCAL cMVPLSRDAG	:= GetNewPar("MV_PLSRDAG","999999")
LOCAL	aCodRda  	:= {}
LOCAL	acProc		:= {}
LOCAL cRda		:= ""
LOCAL cSQL		:= ""
LOCAL cProces		:= ''
LOCAL nCont		:= 0

DEFAULT lImpFol  := .F.
DEFAULT cCopCre  := ""
DEFAULT cRdaDe   := ""
DEFAULT cRdaAte  := ""
DEFAULT cGrpPag  := ""
DEFAULT cCodOpe  := ""
DEFAULT cCodPegIn := ""
DEFAULT cCodPegFi := ""
DEFAULT cProcDe  := ""
DEFAULT cProcAte := "ZZZZZZZZ"

If ! Empty(cFiltro)
	cFor := cFor + " .And. Alltrim(BAU_TIPPRE) $ '" + cFiltro + "' .And. BAU_CODIGO <> '" + cMVPLSRDAG + "'"
Else
	cFor := cFor + " .And. BAU_CODIGO <> '" + cMVPLSRDAG + "'"
Endif

// Filtro por processo INICIO
If (!EMPTY(cCodPegFi) .OR. !EMPTY(cProcAte))
	If EMPTY(cCodOpe)
		msgAlert("Preencha o código da operadora.")
		Return .F.
	ElseIf !EMPTY(cCodOpe) 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ query
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		cSql := " SELECT DISTINCT BCI_CODRDA "
		cSql += "  FROM "+BCI->(retSQLName("BCI"))
		cSql += " WHERE BCI_FILIAL = '"+xFilial("BCI")+"' "
		cSql += "   AND BCI_CODOPE = '" + cCodOpe + "' "
		If !EMPTY(cCodPegFi)
			cSql += "   AND BCI_CODPEG BETWEEN '"+cCodPegIn+"' AND '"+cCodPegFi+"' "
		ElseIf !EMPTY(cProcAte)
			cSql += "   AND BCI_PROCES BETWEEN '"+cProcDe+"' AND '"+cProcAte+"' "
		EndIf
		cSql += "   AND BCI_CODRDA BETWEEN '"+cRdaDe+"' AND '"+cRdaAte+"' "
		cSql += "   AND BCI_STTISS = 3 AND D_E_L_E_T_ = ' ' " 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ executa query
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		cSQL := ChangeQuery(cSQL)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TRBFIL",.F.,.T.)

		Do While !TRBFIL->(Eof())
			aAdd(aCodRda,TRBFIL->BCI_CODRDA)
			TRBFIL->(DbSkip())
		EndDo
		
		TRBFIL->(DbCloseArea())
		If !EMPTY(aCodRda)
			nMax := 50
			nLen := len(aCodRda)
			If nLen > nMax
				MsgAlert("O Filtro por PEG/Protocolo resultou em mais de 50 RDAs. Refine o filtro PEG/Processo ou retire-o."+Chr(13)+;
							"Serão exibidas as RDAs de '"+cRdaDe+"' a '"+cRdaAte+ "' ")
				cFor := cFor + " .And. BAU_CODIGO >= '" + cRdaDe + "' .And. BAU_CODIGO <= '" + cRdaAte + "'"
			Else
				cFor := cFor + " .AND. "
				For nCont := 1 To nLen
					if nCont < len(aCodRda)
						cFor := cFor + " BAU_CODIGO = '" + aCodRda[nCont] + "' .OR. "
					Else
						cFor := cFor + " BAU_CODIGO = '" + aCodRda[nCont] + "' "
					EndIf
				Next
			EndIf
			//cFor := cFor + " .AND. BAU_CODIGO $ (" +cSql+ ") "
		ElseIf ! Empty(cRdaDe+cRdaAte)
			cFor := cFor + " .And. BAU_CODIGO >= '" + cRdaDe + "' .And. BAU_CODIGO <= '" + cRdaAte + "'"
		EndIf
	EndIf
ElseIf ! Empty(cRdaDe+cRdaAte)
	cFor := cFor + " .And. BAU_CODIGO >= '" + cRdaDe + "' .And. BAU_CODIGO <= '" + cRdaAte + "'"
EndIf

// Filtro por processo FIM
    
If  lImpFol
	cFor := cFor + " .And. BAU_CALIMP == '3'"
Endif
If ! Empty(cCopCre)
	cFor := cFor + " .And. BAU_COPCRE $ '" + cCopCre + "'"
Endif
                                                   
If ! Empty(cGrpPag)
	If BAU->(FieldPos("BAU_GRPPAG")) > 0
		cFor := cFor + " .And. BAU_GRPPAG $ '" + cGrpPag + "'"
	Endif
EndIf

If lMsg
	/*Ponto de Entrada para a Filtragem inicial das Operadoras através 
	do Botão Novo Lote Pagto  */
	If ExistBlock("PL470MAK")
		cFor :=  ExecBlock("PL470MAK",.F.,.F.,{cFor})
	Endif
Else
	/*Ponto de Entrada colocado no Else pq essa funcao A470IND eh 
	chamado em dois momentos da rotina, e o momento correto para
	alterar o filtro eh na segunda chamada, onde o lMsg eh passado
	como .F. */
	If ExistBlock("PL470FIL")
		cFor := ExecBlock("PL470FIL",.F.,.F.,{cFor})
	Endif
Endif

BAU->(dbSetOrder(1))
BAU->(dbSetFilter({||&cFor},cFor))
BAU->(msSeek(xFilial("BAU")))

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³A470SLDMAR³ Autor ³ Tulio Cesar         ³ Data ³ 09.06.2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe o saldo em determinado mes/ano base (Marcados)       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function A470SldMar()

msAguarde({|| processaMrk()}, "", STR0147, .T.)

Return nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³A470SLDMAR³ Autor ³ Tulio Cesar         ³ Data ³ 09.06.2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe o saldo em determinado mes/ano base (Marcados)       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function processaMrk()
LOCAL aOldArea 	 := GetArea()
LOCAL aSaldo   	 := {}
LOCAL aSoma    	 := {0}
LOCAL nIndBAU  	 := BAU->(IndexOrd())
LOCAL nRecBAU  	 := BAU->(Recno())
LOCAL cCalcImp   := ""
LOCAL aLancPagto := {}
   
// Registra a marca definida para o browse. Esta marca será usada no processamento.
cMarca := oMBrwBAU:cMark

//Monta a matriz aLancPagto 
PLSMONLPGT(aLancPagto,PLSINTPAD()) //BAU->BAU_CALIMP = 1-Pedido de compra

nValorGlo:=0   // esse item foi adicionado para zerar a varivel pois se ficarmos na mesma tela e tirar um novo saldo SELECIONADO ira trazer o saldo da consulta aterior

IF BuscaRDAPag(cCodOpe,cMarca,cRDAde,cRDAAte,cGrpPag,;
				cFiltro,cCopCre,cCodPegIn,cCodPegFi,cProcDe,;
				cProcAte)
   While ! TRBBAU->(Eof())
         
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Despreza RDA com BAU_CALIMP nao preenchido                               ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(TRBBAU->BAU_CALIMP)
			MsgInfo("Rede de atendimento código " + TRBBAU->BAU_CODIGO + " sem Forma de Pagto. (BAU_CALIMP) preenchida. Não será processada!")
           TRBBAU->(DbSkip())
           Loop                              
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exibe mensagem informativa...                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		msProcTXT(STR0020+TRBBAU->BAU_CODIGO+" - "+AllTrim(TRBBAU->BAU_NOME)+"...") //"Saldo -> "
		processMessages()    
         
		cCalcImp := if(Empty(TRBBAU->BAU_CALIMP),"2",TRBBAU->BAU_CALIMP)

		aSaldo   := PLSLDCRE(TRBBAU->BAU_CODIGO,cAno,cMes,dDatMvIni,dDatMvFin,cLocDigIn,cLocDigFi,cCodPegIn,;
                              cCodPegFi,cNumMovIn,cNumMovFi,cCodOpe,TRBBAU->BAU_CODSA2,TRBBAU->BAU_LOJSA2,aLancPagto,cCalcImp,;
                              cCdEmpDeS,cCdEmpAteS,cExcessao,cLoteImp,cCodDC,/*lCalcImp*/,/*cCodNat*/,/*lGuiCob*/,;
                              /*lPgtDiv*/,/*lGerLot*/,/*lMudUs*/,/*nNewU*/,/*nApUsDif*/,/*lAtuGui*/,/*cOpeLote*/,;
                              /*cLote*/,dDataPagto,cExcPeg,,,cNoExcPeg,lAneste)
		if aSaldo[1]
			aSoma[1] := aSoma[1] + aSaldo[4,1]
		endif   

		If len(aSaldo) > 10
			nValorGlo += aSaldo[13]
		Else                                                                                	
			nValorGlo := 0
		EndIf
					 
   TRBBAU->(DbSkip())
   EndDo
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Exibe Saldo dos Marcados...                                              ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                         
   If aSoma[1] < 0 
      msgInfo(STR0021+TransForm(ABS(aSoma[1]),pMoeda)+Chr(13)+STR0022 +CHR(13)+CHR(10)+; 		//"VALOR BRUTO ......... :"pMoeda" (Debito)"
      "VALOR GLOSA ......... : " +TransForm(ABS(nValorGlo),pMoeda))								//"VALOR GLOSA ......... :"nValorGlo"      "
   Else
      msgInfo(STR0021+TransForm(ABS(aSoma[1]),pMoeda)+Chr(13)+STR0023 +CHR(13)+CHR(10)+;		//"VALOR BRUTO ......... :"pMoeda" (Credito)"
      "VALOR GLOSA ......... :" +TransForm(ABS(nValorGlo),pMoeda))								//"VALOR GLOSA ......... :"nValorGlo"       "
   Endif      
Else

	Help("",1,"BuscaRDAPag",,STR0024,1) //"Nao foram selecionados credenciados"
Endif   

TRBBAU->(DbCloseArea())

nValorGlo := 0
BAU->(dbGoTo(nRecBAU))
BAU->(dbSetOrder(nIndBAU))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                           
//³ Restaura area antiga...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aOldArea[1])
   RestArea(aOldArea)
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³BuscaRDAPag³ Autor ³ Tulio Cesar         ³ Data ³ 09.06.2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca as RDAs selecionadas                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function BuscaRDAPag(cCodOpe,cMarca,cRDAde,cRDAAte,cGrpPag,;
		cFiltro,cCopCre,cCodPegIn,cCodPegFi,cProcDe,cProcAte,lCount,nTotRda)

LOCAL cMVPLSRDAG := GetNewPar("MV_PLSRDAG","999999")
LOCAL cSql := ""
LOCAL cFrom := ""
LOCAL cWhere := ""
Local lRet := .F.
LOCAL lJoinBCI:= !Empty(cCodPegFi) .OR. !Empty(cProcAte)
LOCAL cAlias := "TRBBAU"

DEFAULT lCount := .F.
DEFAULT nTotRda := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ query
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := " SELECT DISTINCT BAU.R_E_C_N_O_ RECNO,BAU_CODIGO,BAU_CALIMP,BAU_NOME,BAU_CODSA2,BAU_LOJSA2,BAU_NREDUZ,BAU_DIAPGT,BAU_OK "
cFrom :=   "FROM " + retSQLName("BAU") + " BAU "
If lJoinBCI
	cFrom +=   " , " + retSQLName("BCI") + " BCI "
EndIf
cWhere += "WHERE BAU_FILIAL = '"+xFilial("BAU")+"' "
If lJoinBCI
	cWhere += "AND BCI_FILIAL = '"+xFilial("BCI")+"' "
	cWhere += "AND BCI_CODRDA = BAU_CODIGO "
EndIf
cWhere +=   "AND BAU_CODIGO <> '" + cMVPLSRDAG + "' "
cWhere +=   "AND BAU_OK = '" + cMarca + "' "
If !EMPTY(cRDAAte)
	cWhere += "AND BAU_CODIGO BETWEEN '"+cRDAde+"' AND '"+cRDAAte+"' "
EndIf
If !EMPTY(cGrpPag)
	cWhere += "AND BAU_GRPPAG IN ("+cGrpPag+") "
EndIf
If !EMPTY(cFiltro)
	cFiltro := "'" + cFiltro + "'"
	cFiltro := STRTRAN(cFiltro, ",", "','")
	cWhere += "AND BAU_TIPPRE IN ("+cFiltro+") "
EndIf
If !EMPTY(cCopCre)
	cWhere += "AND BAU_COPCRE IN ("+cCopCre+") "
EndIf
If !EMPTY(cCodPegFi)
	cWhere += "AND BCI_CODPEG BETWEEN '"+cCodPegIn+"' AND '"+cCodPegFi+"' "
ElseIf !EMPTY(cProcAte)
	cWhere += "AND BCI_PROCES BETWEEN '"+cProcDe+"' AND '"+cProcAte+"' "
EndIf
cWhere +=   "AND BAU.D_E_L_E_T_ = ' ' "
If lJoinBCI
	cWhere += "AND BCI.D_E_L_E_T_ = ' ' "
EndIf

//==================
//³ executa query
//==================
cSql += cFrom + cWhere
If Select((cAlias)) > 0
	(cAlias)->(DbCloseArea())
EndIf
cSQL := changeQuery(cSQL)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),cAlias,.F.,.T.)

If (cAlias)->(Eof())
	lRet := .F.
Else
	lRet := .T.
EndIf
If lCount
	cSql := " SELECT COUNT(1) TOTRDA "
	cSql += cFrom + cWhere
	cSQL := changeQuery(cSQL)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TRBCNT",.F.,.T.)
	nTotRda := TRBCNT->TOTRDA
	TRBCNT->(DbCloseArea())
Else
	nTotRda := 0
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³A470SLDMAR³ Autor ³ Tulio Cesar         ³ Data ³ 09.06.2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe o saldo em determinado mes/ano base (Marcados)       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A470TitMar(lUltCalc)
 
If lFirst
	Processa( {|| ProcTite(lUltCalc) }, "Aguarde...", STR0147,.F.)
	lFirst:=.F.
Endif	

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³A470TitMAR³ Autor ³ Tulio Cesar         ³ Data ³ 09.06.2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gerar Titulo em determinado mes/ano base (Marcados)        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ProcTite(lUltCalc)
LOCAL nH
LOCAL cNumLote
LOCAL cExp
LOCAL cVar       
LOCAL cTitulo
LOCAL aOldArea
LOCAL nIndBAU
LOCAL aRetorno
LOCAL nQtdOK
LOCAL nQtdNO
LOCAL aCrit 
LOCAL aResult
LOCAL nNum01
LOCAL nNum02
LOCAL cNumero
LOCAL cPrevixo
LOCAL nAux
LOCAL dVencReal               
LOCAL nValBruAcu	:= 0
LOCAL nValIrAcu	:= 0
LOCAL nValLiqAcu	:= 0
LOCAL cMVPLSRDAG := GetNewPar("MV_PLSRDAG","999999")
LOCAL nSeq   
Local cIdeRot
Local cCodCha
Local cCamSX1
Local dPDat      := date()
Local cPHorini   := time()
Local nHorIni    := Seconds()
Local aRecnBce	 :={}	
Local i			 :=0
Local nY         := 0
Local nTit       := 0   
Local nVlrServ   := 0
Local nVlrTx	 := 0
local nTotRda		:= 0
local nRecBAU		:= 0
Local cCalcImp    := if(BAU->(FieldPos("BAU_CALIMP"))>0,BAU->BAU_CALIMP,"2")
local nRecNewBAF	:= 0
Local nVlrGloAne := 0
Local lNewCal		:= GetNewPar("MV_PLCALPG", "1") == "2"
Local cParcela	:= space(TamSx3("E2_PARCELA")[1])
Local nHNumPag	:= 0
Local nTenta	:= 0
LOCAL cChavePri := "PLSA470.SMF"
LOCAL cChaveSem := ""

Default lUltCalc := .F. 

If !PLSALIASEXI("B4D")
	Aviso(STR0162,STR0163,{STR0164},2) //"Verifique a versão da TISS o Cad. Operadora corrente!"###"Caso não exista o Álias: B4D, execute os compatibilizadores do novo pacote TISS 3.0 conforme boletins técnico."###"Sair"
	Return                                                    
EndIf 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pede a confirmacao do usuario...                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! MsgYesNo(STR0025) //"Confirma a geracao do pagamento com base nos parametros informados"
   Return(.F.)
Endif   

// Registra a marca definida para o browse. Esta marca será usada no processamento.
If Empty(cMarca) //TODO Alteração Claudio
cMarca := oMBrwBAU:cMark
EndIf

nH := PLSAbreSem(cChavePri)

cNumLote := PLSA625Cd("BAF_NUMLOT","BAF",1,"BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT)",cCodOpe+cAno+cMes)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aOldArea := GetArea()
nIndBAU  := BAU->(IndexOrd())
nRecBAU  := BAU->(Recno())
nQtdOK   := 0
nQtdNO   := 0
aCrit    := {}
aResult  := {}
nNum01   := 1
nNum02   := 1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Navega por todos os fornedores da area aberta e busca saldo dos marcados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SE2->(dbSetOrder(1))
BAU->(DbClearFilter())
BAU->(RetIndex("BAU"))
BAU->(DbSetOrder(1))
If BuscaRDAPag(cCodOpe,cMarca,cRDAde,cRDAAte,cGrpPag,;
								cFiltro,cCopCre,cCodPegIn,cCodPegFi,cProcDe,;
								cProcAte,.T.,@nTotRda) 
	
	// TSYLYO - reestruturação do controle de transação:
	// Agora o primeiro passo é gerar o lote, depois ele será incrementador sob demanda.
	BAF->(RecLock("BAF",.T.))
		BAF->BAF_FILIAL	:= xFilial("BAF")
		BAF->BAF_CODOPE 	:= cCodOpe
		BAF->BAF_NUMLOT 	:= cNumLote
		BAF->BAF_ANOLOT 	:= cAno
		BAF->BAF_MESLOT 	:= cMes
		BAF->BAF_OPESIS 	:= PLSRtCdUsr()
		BAF->BAF_NOMOPE 	:= PLRETOPE()
		BAF->BAF_DTDIGI 	:= Date()
		BAF->BAF_HRDIGI 	:= StrTran(Time(),":","")
		BAF->BAF_GRUPOS 	:= cFiltro
		BAF->BAF_HISTIT 	:= cHisTit
		BAF->BAF_DTMVDE 	:= dDatMvIni
		BAF->BAF_DTMVAT 	:= dDatMvFin
		BAF->BAF_LCDGDE 	:= cLocDigIn
		BAF->BAF_LCDGAT 	:= cLocDigFi
		BAF->BAF_PEGDE  	:= cCodPegIn
		BAF->BAF_PEGATE 	:= cCodPegFi
		BAF->BAF_NMMVDE 	:= cNumMovIn
		BAF->BAF_NMMVAT 	:= cNumMovFi
		
		If BAF->(FieldPos("BAF_SEQIMP")) > 0
			BAF->BAF_SEQIMP := cLoteImp
		EndIf
		If BAF->(FieldPos("BAF_DATPAG")) > 0
			BAF->BAF_DATPAG := dDataPagto
		EndIf           	
	BAF->( MsUnlock() )
	
	// Permite novos usuários conectarem na rotina após seleção do usuário e criação da capa de lote 
	PLSFechaSem(nH,cChavePri)
	
	// Registra o recno da BAF para garantir que ele estará posicionado mais abaixo.
	nRecNewBAF := BAF->( Recno() )
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   	//³ Quantidade de registros
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	nRecBAU := BAU->(recno())

	nQtdNO := 0
	aCrit	:= {}
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   	//³ Set regua
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   ProcRegua(nTotRda)
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   	//³ Processa rda
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   While ! TRBBAU->(Eof())// .And. BAU->BAU_FILIAL == xFilial("BAU") .and. BAU->BAU_CODIGO <= cRdaAte
	
		// Redefine as váriaveis de totais
		nValBruAcu	:= 0
		nValLiqAcu	:= 0
		nValIrAcu	:= 0
		nQtdOK 		:= 0
		nQtdNO		:= 0
	   	nVlrServ	:= 0     
		nVlrTx 		:= 0	   

		nTit		:= 1		//Padrao e gerar um titulo
		cTipTitInt	:= "2"		//Padrao e titulo diferente de intercambio
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exibe mensagem informativa...                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncProc('Apurando Prestador: '+TRBBAU->BAU_CODIGO+" - "+allTrim(TRBBAU->BAU_NREDUZ))
		ProcessMessages()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Despreza RDA fora do intervalo informado nos parametros iniciais         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if qtdVldRda(cRdaDe,cRdaAte,cGrpPag,cMVPLSRDAG,cFiltro,cCopCre,cMarca,lGerPagBlo,dVencto,aCrit,@nQtdNO)
			TRBBAU->(DbSkip())
			loop
		endIf
         	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         	//³ Se pagamento de lote de intercambio, verifica se gera Fatura e RDC       ³
         	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	 	If !Empty(cLoteImp) 
    	 		BRJ->(DbSetOrder(1))
				If BRJ->(DbSeek(xFilial("BRJ")+cLoteImp,.F.))     
					Do While !BRJ->(Eof()) .And. BRJ->(BRJ_FILIAL+BRJ_CODIGO) == xFilial("BRJ")+cLoteImp
						If BRJ->BRJ_REGPRI == "1"  //Registro Principal e Status "a Faturar"
							cTipTitInt := BRJ->BRJ_TPCOB 
							If Empty(cTipTitInt)
								cTipTitInt := "2"//Se vazio, assume fatura que e o padrao
							EndIf
							If BRJ->BRJ_TPCOB == "3" //Ambos, gero dois titulos
								nTit := 2  
							EndIf
							Exit	
						EndIf  
						BRJ->(DbSkip())
			        EndDo
				EndIf	 
    	 	EndIf
		
		// TSYLYO - reestruturação do controle de transação:
		// Agora a transação é por prestador. Cada prestador processado abre uma transação, gera o titulo, 
		// atualiza os flags de faturamento, incrementa os totais do lote e depois encerra a transação. 
		// O ciclo se repete a cada prestador. Este processo tornará a geração do lote mais rápida e produtiva.		
		Begin Transaction

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Quando for A500 do tipo '3'-Ambos, gero dois titulos: NDC + Taxas        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nY := 1 to nTit
				cCodNat := mv_par26 //Restaura a natureza informada no pergunte
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Bu)sca dados dos parametros...                                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cTipTitInt == '3' .And. nY == 1
					cPrefixo := GETMV("MV_PLPREND")
					cTipo    := GETMV("MV_PLTIPND")
					cCodNat  := mv_par39
				Else
					cPrefixo := GETMV("MV_PLPREE2")
					cTipo    := GETMV("MV_PLTIPE2")
					cCodNat := mv_par26
				EndIf
				cNumero  := GetMV("MV_PLNUME2")
                cNumero  := Eval({|| &cNumero  })	
                cPrefixo 	:= Eval({|| &cPrefixo })
	         	cTipo		:= Eval({|| &cTipo })
	         	 	
				/// Abre controle de semáforos da numeração do Titulo
				cChaveSem:= "PLSA470E2"+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)+TRBBAU->BAU_CODIGO+".SMF"
				nHNumPag := PLSAbreSem(cChaveSem)

				While ( SE2->(DbSeek(xFilial("SE2")+cPrefixo+cNumero+cParcela+cTipo,.F.)) .or.;
					nHNumPag == 0 ) .and. nTenta < 200
					
					cNumero := Soma1(cNumero)
					/// Abre controle de semáforos da numeração do Titulo
					PLSFechaSem(nHNumPag,cChaveSem)
					nHNumPag := PLSAbreSem(cChaveSem)
					nTenta ++
					 
				EndDo
				
				// Se não conseguiu um numero disponivel, sai do Loop registrando a crítica
				If SE2->(Found()) .and. nHNumPag == 0 .and. nTenta >= 200		
				
					aCrit := {"B","Prefixo+Numero+Parcela+Tipo+Fornecedor+Loja ja existe",0}
				
					/// Fecha controle de semáforos da numeração do Titulo
					PLSFechaSem(nHNumPag,cChaveSem)
					Exit
				EndIf
				
	         // Desfaz o filtro para nao gerar um registro no BAU com o Codigo UNIAO
	         nIndBAU  := BAU->(IndexOrd())
	         nRecBAU  := TRBBAU->(RECNO)                       
	         
	         If ! Empty(dVencto)
	            dVencReal := dVencto
	         Elseif !(lNewCal)
	            nAux := TRBBAU->BAU_DIAPGT
	            While .T.
	                  dVencReal := ctod(StrZero(nAux,2)+"/"+cMes+"/"+cAno)
	                  If ! Empty(dVencReal)
	                     Exit
	                  Endif
	                  nAux --   
	            Enddo
	         else
	         	dVencReal := PLSCHKNCAL()
	         Endif   
	         
			 BAU->(DbGoTo(nRecBAU))
			 aRetorno := PLGERCRE(cCodOpe,TRBBAU->BAU_CODIGO,TRBBAU->BAU_CODSA2,TRBBAU->BAU_LOJSA2,cAno,cMes,dVencReal,;
									cPrefixo,cNumero,cTipo,cHisTit,cCodOpe,cAno+cMes+cNumLote,;
									dDatMvIni,dDatMvFin,cLocDigIn,cLocDigFi,cCodPegIn,cCodPegFi,cNumMovIn,cNumMovFi,cCodOpe,/*aLancPagto*/,;
									cCdEmpDeS,cCdEmpAteS,cExcessao,lGerPagBlo,cLoteImp,cCodDC,lCalcImp,cCodNat,lGuiCob,lUltCalc,;
									nApUsDif,IIF(TRBBAU->BAU_CALIMP $ '1,3,4',.T., NIL) /*lAtuGui*/,cExcPeg,cTipTitInt,nY,lAneste)
	             
		      BAU->(DbGoTo(nRecBAU))
		      BAU->(DbSetOrder(nIndBAU))         
				If Len(aRetorno) = 0 .OR. ValType(aRetorno[1]) <> "C"// Houve erro na geração precisa retornar tudo. Acréscimo do Valtype para situações em que o operador não tem permissão pra gerar pedido de compra (RDA configurada pra pedido de compra)
					/// Fecha controle de semáforos da numeração do Titulo
					PlsFechaSem(nHNumPag,cChaveSem)
					Exit
			  Endif
			  if aRetorno[1] == "1"
					nQtdOK ++
			  else
					nQtdNO ++
					aadd(aCrit,{TRBBAU->BAU_CODIGO,TRBBAU->BAU_NOME,aRetorno[1],aRetorno[2]})
			  endif
			  
			  nValBruAcu += aRetorno[3]
			  
			  If len(aRetorno) > 3 
					If lAneste
						nVlrGloAne += aRetorno[4][13]
					Else
						nVlrServ 	+= aRetorno[4][14]//aRetorno[4][13]
						nVlrTx		+= aRetorno[4][15]//aRetorno[4][14]
					EndIf				
			  EndIf
			  
			  if len(aRetorno) > 4
			  
					nValIrAcu  += aRetorno[6]
				
					If TRBBAU->BAU_CALIMP $ '1'
						nValBruAcu += IIf( ValType(aRetorno[4][4][1]) <> NIL, aRetorno[4][4][1], 0 ) 
						nValLiqAcu += (aRetorno[3] - aRetorno[5])
					Else
						If cTipo == "NDF"//Quanto tem NDF preciso refazer cTipo senao vai buscar o saldo liquido em cima de NDF
							If cTipTitInt == '3'
								cTipo := GETMV("MV_PLTIPND")
							Else
								cTipo := GETMV("MV_PLTIPE2")
							EndIf
							cTipo := Eval({|| &cTipo })
						EndIf
						nValLiqAcu += PLSLDLIQTT(cCodOpe,cAno,cMes,cNumLote,cPrefixo,cTipo)
					EndIf
			  endIf

				/// Fecha controle de semáforos da numeração do Titulo
				PlsFechaSem(nHNumPag,cChaveSem)
				
			Next
			
			// TSYLYO - reestruturação do controle de transação:
			// Ao invez de gerar o lote apenas no final, agora a cada novo titulo gerado, incrementa o lote de pagamento.
			// Assim, a transação fica mais leve.	
			// Garante que o BAF estará posicionado.  
			If nRecNewBAF <> BAF->( Recno() )
				BAF->( dbGoto(nRecNewBAF) )
			Endif		
						
			If !BAF->( Eof() )	
			
				cTipTitInt := ''
				If !Empty(BAF->BAF_SEQIMP)
					
					BRJ->(DbSetOrder(1))
					If BRJ->(DbSeek(xFilial("BRJ")+BAF->BAF_SEQIMP,.F.))
						Do While !BRJ->(Eof()) .And. BRJ->(BRJ_FILIAL+BRJ_CODIGO) == xFilial("BRJ")+BAF->BAF_SEQIMP
							If BRJ->BRJ_REGPRI == "1" 
								cTipTitInt := BRJ->BRJ_TPCOB
								Exit
							EndIf
							BRJ->(DbSkip())
						EndDo
					EndIf
				EndIf
				
				BAF->( RecLock("BAF", .F.) )		
				BAF->BAF_VLRBRU 	+= nValBruAcu
				BAF->BAF_VLRIR		+= nValIrAcu
				BAF->BAF_VLRLIQ 	:= Iif(nValLiqAcu>=0,nValLiqAcu,0)
				BAF->BAF_RDAPAG 	+= nQtdOK
				BAF->BAF_RDACRI 	+= nQtdNO
				BAF->BAF_RESLOT 	:= If(BAF->BAF_VLRLIQ>=0,"2","1")
				
				If BAF->(FieldPos("BAF_VLRGLO")) > 0 .AND. BAF->(FieldPos("BAF_VLTXGL")) > 0 	   					
	   				
	   				If lAneste 
	   					BAF->BAF_VLRGLO += nVlrGloAne	   					
	   				ElseIf cTipTitInt == "3"	                 
				      	// Tipo 3 - Ambos  (BAF_VLRGLO) = Valor Servico e BAF_VLTXPG = Valor Taxa   
						BAF->BAF_VLRGLO += nVlrServ //aRetorno[4][14]     
						BAF->BAF_VLTXGL += nVlrTx //aRetorno[4][15]	   						   
				    ElseIf cTipTitInt $ "1|2"          
				       	// Tipo 1-(NDC) ou 2-(Fatura) (BAF_VLRGLO)= Valor da Glosa e BAF_VLTXGL nao 
				       	// tem valor porque o valor da taxa esta embutido no valor da glosa        
						BAF->BAF_VLRGLO += nVlrServ
				    EndIf
				     			   					   
   				EndIf    					
				BAF->( MsUnlock() )
								
			Endif			
			
			// Redefine as váriaveis de totais
			nValBruAcu	:= 0
			nValLiqAcu	:= 0
			nValIrAcu	:= 0
			nQtdOK 		:= 0
			nQtdNO		:= 0
  		   	nVlrServ	:= 0     
			nVlrTx 		:= 0	   
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   		//³ Grava as criticas...                                                     ³
	   		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   		If Len(aCrit) > 0
		   		For nAux := 1 To Len(aCrit)
		       	BEM->(RecLock("BEM",.T.))
						BEM->BEM_FILIAL := xFilial("BEM")
				    	BEM->BEM_CODOPE := cCodOpe
				    	BEM->BEM_NUMLOT := cNumLote
				    	BEM->BEM_ANOLOT := cAno
				    	BEM->BEM_MESLOT := cMes
				    	BEM->BEM_CODCRI := aCrit[nAux,3]
				    	BEM->BEM_DESCRI := aCrit[nAux,4]
				    	BEM->BEM_CODRDA := aCrit[nAux,1]
				    	BEM->BEM_NOMRDA := aCrit[nAux,2]
				   BEM->(MsUnLock())
			    Next
			    aCrit:={}
			Endif               
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gravando o numero do lote na tabela  de Apontamento Pagamento  BCE       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			   		
   			aRecnBce	:={}
   		
	   		BCE->(dbSetOrder(2))  
	   		BCE->(DbGoTop())  
	   		
			If BCE->(DbSeek(xFilial("BCE")+TRBBAU->BAU_CODIGO+cCodOpe+cAno+cMes))
				While BCE->(!Eof()) .and.  BCE->(BCE_FILIAL+BCE_CODIGO+BCE_CODINT+BCE_ANOPAG+BCE_MESPAG)=(xFilial("BCE")+TRBBAU->BAU_CODIGO+cCodOpe+cAno+cMes)
				    If Empty(BCE->BCE_NUMLOT)
						Aadd(aRecnBce,BCE->(Recno()))
					Endif
			   		BCE->(DbSkip())
			   	Enddo
			Endif 
			
			For i:=1 to Len(aRecnBce)
				BCE->(DbGoTo(aRecnBce[i]))
				
				BCE->(RecLock("BCE",.F.))
					BCE->BCE_NUMLOT :=cAno+cMes+cNumLote
					BCE->BCE_OPELOT :=cCodOpe 
		   		BCE->(MsUnlock())  
			Next i
			
			If TRBBAU->BAU_CALIMP == '2'
				SE2->(ConfirmSX8())
			Endif
			
			If Len(aRetorno) = 0
				DisarmTransaction()
			Endif
						
		End Transaction
		
		TRBBAU->(DbSkip())
	EndDo
	TRBBAU->(DbCloseArea())
Else
	PLSFechaSem(nH,cChavePri)
	Help("",1,"ProcTite",,STR0024,1) //"Nao foram selecionados credenciados"
Endif    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Volta o Filtro
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

A470IND(cFiltro,.T.,,cCopCre,cRdaDe,cRdaAte,cGrpPag, cProcDe, cProcAte, cCodOpe, cCodPegIn, cCodPegFi)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                           
//³ Restaura area antiga...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! Empty(aOldArea[1])
   RestArea(aOldArea)
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso houve resultados...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Garante que o BAF estará posicionado.  
If nRecNewBAF <> BAF->( Recno() )
	BAF->( dbGoto(nRecNewBAF) )
Endif	

// TSYLYO - reestruturação do controle de transação:
// O sistema precisa olhar para os campos do lote.
If BAF->BAF_RDAPAG > 0 .Or. BAF->BAF_RDACRI > 0
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Grava historico de processamento                                         ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cIdeRot := "PLSA470 "
   cCodCha := cCodOpe + cAno + cMes + cNumLote + dtos(dPDat) + cPHorIni

   cHistor := STR0027 + cAno + cMes + cNumLote + STR0028 + dtoc(dPDat) + STR0029 + cPHorIni + STR0030 + Time() //"Geracao Lote Pagto: "###" Data: "###" Inicio: "###" Fim: "
   PLSHISGRV(cIdeRot,cCodCha,"0001",cHistor)

   cHistor := STR0031 + PLSRtCdUsr() + " " + USRRETNAME(PLSRtCdUsr()) //"   Usuario: "
   PLSHISGRV(cIdeRot,cCodCha,"0002",cHistor)

   For nSeq := 1 to 37
       cCamSX1 := "mv_par" + strzero(nSeq,2)
       If ValType(&cCamSX1) == "C"
          cCamSX1 := &cCamSX1
       ElseIf ValType(&cCamSX1) == "N"
          cCamSX1 := AllTrim(Str(&cCamSX1))
       ElseIf ValType(&cCamSX1) == "D"
          cCamSX1 := dtoc(&cCamSX1)
       Endif   
       cHistor := "   " + Posicione("SX1",1,"PLA470"+strzero(nSeq,2),"X1_PERGUNT") + ": " + cCamSX1
       PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq+2,4),cHistor)
   Next
   
ElseIf nRecNewBAF <> 0
	BAF->( Reclock("BAF", .F.) )
		BAF->( dbDelete() )
	BAF->( MsUnlock() )					
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ BOPS 110258: Como a tabela SRC eh utilizada e permanece aberta, a rotina ³
//³              GPEM120 (Fechamentos/Mensal) nao consegue abri-la em modo   ³
//³              exclusivo. Isso causa o transtorno de ser necessario fechar ³
//³              a conexao do usuario que executou esta rotina ou "restart"  ³
//³              do TopConnect. Assim, fecho a tabela no fim da rotina.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Select("SRC") > 0
	SRC->(DbCloseArea())
EndIf

// Garante que o BAF estará posicionado.  
If nRecNewBAF <> BAF->( Recno() )
	BAF->( dbGoto(nRecNewBAF) )
Endif	

// TSYLYO - reestruturação do controle de transação:
// O sistema precisa olhar para os campos do lote.
If BAF->BAF_RDAPAG > 0 .Or. BAF->BAF_RDACRI > 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ BOPS 106128 - Permite tratar tabelas envolvidas na rotina de lote de pagamento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  ExistBlock("PL470FLT")
		ExecBlock("PL470FLT",.F.,.F.)
	Endif

   BGQ->(dbCloseArea())
   
   PLSA470MOV("BAF",BAF->(Recno()),K_Visualizar)
   
	If BAF->BAF_RDAPAG > 0 .And. GetNewPar("MV_PLSEXCO",.F.) //Chama o JOB da central de obrigacoes para o SIP

		cChvOpe 	:= xFilial("BA0")+BAF->BAF_CODOPE
		nTipProc 	:= 1
		aThreads 	:= {}
		
		aAdd(aThreads,{ {2},;								//01-
						"JobSIP"+StrZero(nTipProc,2),;		//02-
						"Nao",;								//03-
						nTipProc,;							//04-
						0,;									//05-
						Time(),;							//06-
						"",;								//07-
						"",;								//08-
						"JobSIPSta"+StrZero(nTipProc,2),;	//09-
						"BR_VERDE",;						//10-
						"JobSIPPerc"+StrZero(nTipProc,2),;	//11-
						Nil,;								//12-
						"JobSIPProc"+StrZero(nTipProc,2),;	//13-
						"JobSIPEvPr"+StrZero(nTipProc,2),;	//14-
						0,;									//15-
						"JobSIPEvDs"+StrZero(nTipProc,2),;	//16-
						0,;									//17-
						"Normal",;							//18-
						0,;									//19-
						0,;									//20-
						.F.,;								//21-
						{},;								//22-
						})
		
		cDataRef 	:= DTOS(BAF->BAF_DTDIGI)
		cTipData 	:= GetNewPar("MV_PLSIPDT","1")
		cRegANS 	:= Posicione("BA0",1,cChvOpe,"BA0_SUSEP")
		lGerRepas 	:= .F.
		nFor 		:= 1
		lCriticado 	:= .F.
		
		aLotePgto := {/*1*/BAF->BAF_CODOPE,/*2*/BAF->BAF_ANOLOT,/*3*/BAF->BAF_MESLOT,/*4*/BAF->BAF_NUMLOT,/*5*/.T.}
		
		StartJob("PLSIPDES",GetEnvServer(),.F.,cEmpAnt,cFilAnt,aThreads,cDataRef,cTipData,cRegANS,lGerRepas,nFor,1,lCriticado,aLotePgto)

	EndIf
   
Else
	MsgInfo(STR0146)//"Não foram encontrado movimentaçoes nesta competencia (Ano e Mês)!"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(.F.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSTIPPRE  ³ Autor ³ Tulio Cesar       ³ Data ³ 22.10.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe os tipos da RDA para uso em um F3                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ F3 BYT                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Padrao do mBrowse                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSTIPPRE(cDado,cCampo)
LOCAL oDlg
LOCAL nOpca     := 0
LOCAL bOK       := { || nOpca := K_OK, oDlg:End() }
LOCAL bCancel   := { || oDlg:End() }
LOCAL oCritica
LOCAL cSQL
LOCAL aCritica  := {}
LOCAL nInd                     
Local nIteMar
Local cBak := cDado
Local lRet := .F.

DEFAULT cCampo  := ""
                                                                                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ coloca virgula no comeco (caso tenha inicializador padrao)               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cDado  := AllTrim(cDado)   
if subs(cDado,len(cDado),1) != "," .AND. cDado != ""
	cDado += ","
endif

cSQL := "SELECT BAG_CODIGO, BAG_DESCRI FROM "+RetSQLName("BAG")+" WHERE "
cSQL += "BAG_FILIAL = '"+xFilial("BAG")+"' AND D_E_L_E_T_ = '' ORDER BY BAG_FILIAL,BAG_DESCRI"
cSQL := ChangeQuery(cSQL)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TrbBAG",.F.,.T.)

While ! TrbBAG->(Eof())
     
      aadd(aCritica,{TrbBAG->BAG_CODIGO,TrbBAG->BAG_DESCRI,If(Alltrim(TrbBAG->BAG_CODIGO)$cDado,.T.,.F.)})

TRBBAG->(DbSkip())
Enddo
TrbBAG->(DbCloseArea())
DbSelectArea("BA1")


DEFINE MSDIALOG oDlg TITLE STR0032 FROM ndLinIni,ndColIni TO ndLinFin,ndColFin OF GetWndDefault() //"Tipos de Rede de Atendimento"

@ 020,012 SAY oSay PROMPT STR0033 SIZE 100,010 OF oDlg PIXEL COLOR CLR_HBLUE //"Selecione o(s) tipo(s)"

oCritica := TcBrowse():New( 035, 012, 330, 150,,,, oDlg,,,,,,,,,,,, .F.,, .T.,, .F., )
                                            
oCritica:AddColumn(TcColumn():New(" ",{ || IF(aCritica[oCritica:nAt,3],LoadBitmap( GetResources(), "LBOK" ),LoadBitmap( GetResources(), "LBNO" )) },;
         "@!",nil,nil,nil,015,.T.,.T.,nil,nil,nil,.T.,nil))     

oCritica:AddColumn(TcColumn():New(STR0034,{ || OemToAnsi(aCritica[oCritica:nAt,1]) },; //"Codigo"
         "@!",nil,nil,nil,020,.F.,.F.,nil,nil,nil,.F.,nil))     

oCritica:AddColumn(TcColumn():New(STR0035,{ || OemToAnsi(aCritica[oCritica:nAt,2]) },; //"Descricao"
         "@!",nil,nil,nil,200,.F.,.F.,nil,nil,nil,.F.,nil))     

oCritica:SetArray(aCritica)         
oCritica:bLDblClick := { || aCritica[oCritica:nAt,3] := Eval( { || nIteMar := 0, aEval(aCritica, {|x| IIf(x[3], nIteMar++, )}), IIf(nIteMar < 12 .Or. aCritica[oCritica:nAt, 3],IF(aCritica[oCritica:nAt,3],.F.,.T.),.F.) })}

ACTIVATE MSDIALOG oDlg ON INIT EnChoiceBar(oDlg,bOK,bCancel,.F.,{})

If nOpca == K_OK
                  
   cDado := ""
   For nInd := 1 To Len(aCritica)
       If aCritica[nInd,3]
          cDado += aCritica[nInd,1]+","
       Endif 
   Next

Endif
                                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ tira a virgula do final                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if subs(cDado,len(cDado),1) == ","
	cDado := subs(cDado,1,len(cDado)-1)
endif                

if !empty(cCampo)
	cCampo  := "M->"+cCampo
	&cCampo := cDado 
endif

If FunName() == "PLSA475"
	mv_par27 := cDado
	mv_par04 := cBak
Endif

If FunName() == "PLSA980" .And. BX4->(FieldPos("BX4_CLARDA")) > 0 	
	Return(cDado)
Endif

if ! empty(cDado)
	lRet := .T.
endif

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSTIPDC   ³ Autor ³ Angelo Sperandio  ³ Data ³ 02.09.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe os tipos da debito/credito para uso em um F3         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ F3 B4T                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Padrao do mBrowse                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSTIPDC(cDado,cCampo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL oDlg
LOCAL nOpca     := 0
LOCAL bOK       := { || nOpca := K_OK, oDlg:End() }
LOCAL bCancel   := { || oDlg:End() }
LOCAL oCritica
LOCAL cSQL
LOCAL aCritica  := {}
LOCAL nInd                     
Local nIteMar
LOCAL lRet := .F.
DEFAULT cCampo  := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ coloca virgula no comeco (caso tenha inicializador padrao)               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cDado  := AllTrim(cDado)   
If  subs(cDado,len(cDado),1) != "," .AND. cDado != ""
	cDado += ","
Endif

cSQL := "SELECT BBB_CODSER, BBB_DESCRI FROM " + RetSQLName("BBB") + " WHERE "
cSQL += "BBB_FILIAL = '" + xFilial("BBB") + "' AND D_E_L_E_T_ = '' ORDER BY BBB_FILIAL,BBB_DESCRI"
cSQL := ChangeQuery(cSQL)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TrbBBB",.F.,.T.)

While ! TrbBBB->(Eof())
     
      aadd(aCritica,{TrbBBB->BBB_CODSER,TrbBBB->BBB_DESCRI,If(TrbBBB->BBB_CODSER$cDado,.T.,.F.)})

TRBBBB->(DbSkip())
Enddo
TrbBBB->(DbCloseArea())

DEFINE MSDIALOG oDlg TITLE STR0036 FROM ndLinIni,ndColIni TO ndLinFin,ndColFin OF GetWndDefault() //"Tipos de Debito/Credito"

@ 020,012 SAY oSay PROMPT STR0033 SIZE 100,010 OF oDlg PIXEL COLOR CLR_HBLUE //"Selecione o(s) tipo(s)"

oCritica := TcBrowse():New( 035, 012, 330, 150,,,, oDlg,,,,,,,,,,,, .F.,, .T.,, .F., )
                                            
oCritica:AddColumn(TcColumn():New(" ",{ || IF(aCritica[oCritica:nAt,3],LoadBitmap( GetResources(), "LBOK" ),LoadBitmap( GetResources(), "LBNO" )) },;
         "@!",nil,nil,nil,015,.T.,.T.,nil,nil,nil,.T.,nil))     

oCritica:AddColumn(TcColumn():New(STR0034,{ || OemToAnsi(aCritica[oCritica:nAt,1]) },; //"Codigo"
         "@!",nil,nil,nil,020,.F.,.F.,nil,nil,nil,.F.,nil))     

oCritica:AddColumn(TcColumn():New(STR0035,{ || OemToAnsi(aCritica[oCritica:nAt,2]) },; //"Descricao"
         "@!",nil,nil,nil,200,.F.,.F.,nil,nil,nil,.F.,nil))     

oCritica:SetArray(aCritica)         
oCritica:bLDblClick := { || aCritica[oCritica:nAt,3] := Eval( { || nIteMar := 0, aEval(aCritica, {|x| IIf(x[3], nIteMar++, )}), IIf(nIteMar < 12 .Or. aCritica[oCritica:nAt, 3],IF(aCritica[oCritica:nAt,3],.F.,.T.),.F.) })}

ACTIVATE MSDIALOG oDlg ON INIT EnChoiceBar(oDlg,bOK,bCancel,.F.,{})

If nOpca == K_OK
                  
   cDado := ""
   For nInd := 1 To Len(aCritica)
       If aCritica[nInd,3]
          cDado += aCritica[nInd,1]+","
       Endif 
   Next

Endif
                                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ tira a virgula do final                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if subs(cDado,len(cDado),1) == ","
	cDado := subs(cDado,1,len(cDado)-1)
endif                

if !empty(cCampo)
	If !"MV_PAR" $ UPPER(cCampo)
		cCampo  := "M->"+cCampo
	EndIf
	&cCampo := cDado
endif
if ! empty(cDado)
	lRet := .T.
endif
Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA470VIS ³ Autor ³ Tulio Cesar       ³ Data ³ 31.08.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Visualiza um lote de pagamento de RDA                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA470MOV(cAlias,nReg,nOpc)
LOCAL nOpca   	:= 0
LOCAL bBotOk     	:= {|| nOpca := 1,oDlg1:End() }
LOCAL bCancel 	:= {|| nOpca := 0, oDlg1:End() }
LOCAL nOrdSE2Esp	:= GetNewPar("MV_PLSOSE2",11)
LOCAL oDlg1
LOCAL oFolder              
LOCAL oEnchoice
LOCAL aRet
LOCAL cChaveSE2  
LOCAL nRecSE2
LOCAL aButtons     	:= {}
LOCAL lConfirm		:= .f.
LOCAL aEstorno		:= {}
LOCAL cIdeRot
LOCAL cCodCha
LOCAL cTitulo
LOCAL cIdeRot2
LOCAL cCodCha2
LOCAL cTitulo2
Local nI           := 0
LOCAL dDataPagto   	:= IIF(BAF->(FieldPos("BAF_DATPAG")) >0 ,BAF->BAF_DATPAG,ctod(""))
Local lTitCont     	:= .F.
Local aCriticas    	:= {}  
Local aColsAux1    	:= {}
Local aColsAux2    	:= {} 
Local aCabec			:= { 	{"Prefixo","@C",30},{"Numero","@C",30},;
							 	{"Parcela","@C",30},{"Tipo","@C",30},;
							 	{"Critica","@C",250} }

Local cFilOrig		:= cFilAnt
Local cFilSRC		:= xFilial('SRC')
Local cFilSC7		:= xFilial('SC7')

Local i				:=0
Local nPosFil		:= 0
Local nPosMat		:= 0
      
Local cGerPtu 		:= GetNewPar("MV_GERPTU","1")//Parametro = 0-Criado para versao 4.1B, NAO gera titulo de Contestacao / 1-GERA titulo Contestacao

PRIVATE aColsSE2   := {}
PRIVATE aHeaderSE2 := {}
PRIVATE aVetSE2    := {}
PRIVATE oBrwSE2                                                               

PRIVATE aColsBGQ   := {}
PRIVATE aHeaderBGQ := {}
PRIVATE aVetBGQ    := {}
PRIVATE oBrwBGQ                                                               

PRIVATE aColsBEM   := {}
PRIVATE aHeaderBEM := {}
PRIVATE aVetBEM    := {}
PRIVATE oBrwBEM                                                               

PRIVATE aColsSE1   := {}
PRIVATE aHeaderSE1 := {}
PRIVATE aVetSE1    := {}
PRIVATE oBrwSE1

PRIVATE aColsSC7   := {}
PRIVATE aHeaderSC7 := {}
PRIVATE aVetSC7    := {}
PRIVATE oBrwSC7

PRIVATE aColsSRC    := {}
PRIVATE aHeaderSRC  := {}
PRIVATE aHeade2SRC  := {}
PRIVATE aVetSRC     := {}
PRIVATE oBrwSRC
PRIVATE aColsSRD    := {}
PRIVATE aHeaderSRD  := {}
PRIVATE aVetSRD     := {}
PRIVATE oBrwSRD

if (nOpc != K_Excluir .and. nOpc != K_Alterar) .or. PLVLDBLQCO(dDataBase, {"PLS006"}, .T.) //verifica se a database está no periodo contabil e se estiver não pode excluir o lote de pagamento
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria botao para permitir consultar historico de processamento do lote    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpc == K_Visualizar .or. nOpc == K_Excluir .or. nOpc == K_Alterar
    cIdeRot  := "PLSA470 "
    cCodCha  := BAF->BAF_CODOPE + BAF->BAF_ANOLOT + BAF->BAF_MESLOT + BAF->BAF_NUMLOT 
    cTitulo  := STR0037 + transform(cCodCha,"@R !!!!.!!!!.!!.!!!!") //"Historico de Processamento - Lote: "
    aadd(aButtons,{"RELATORIO"  ,{|| PLSHISCON(cIdeRot,cCodCha,cTitulo) },STR0038,STR0133}) //"Consulta Historico de Processamento"##"Hist Proc"
    cIdeRot2 := "PLSMPAG "
    cCodCha2 := BAF->BAF_CODOPE + BAF->BAF_ANOLOT + BAF->BAF_MESLOT + BAF->BAF_NUMLOT 
    cTitulo2 := STR0039 + transform(cCodCha,"@R !!!!.!!!!.!!.!!!!") //"Historico de Calculo por RDA - Lote: "
    aadd(aButtons,{"RELATORIO"  ,{|| PLSHISCON(cIdeRot2,cCodCha2,cTitulo2) },STR0040,STR0134}) //"Consulta Historico de Calculo por RDA"##"Hist RDA"
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Analisa a existencia de baixa em um dos titulos a pagar                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == K_Excluir .or. nOpc == K_Alterar
   aRet := PLSA470PEx("SE2")
   
   if !aRet[1]
      PLSCRIGEN(aRet[2],{ {STR0041,"@C",30} ,  {STR0042,"@C",30 }    , {STR0043,"@C",30 }  ,; //"Prefixo"###"Numero"###"Parcela"
                           {"Tipo","@C",30}     , {STR0044,"@C",30} , {"Loja","@C",30     },; //"Fornecedor"
                           {STR0045,"@C",100 }  },; //"Nome Fornecedor"
                           STR0046) //"Os Titulos a Pagar Abaixo Sofreram Baixa. Voce deve cancelar a baixa para excluir o lote"
      Return         
   elseIf !aRet[3]
      PLSCRIGEN(aRet[4],{ {STR0041,"@C",30} ,  {STR0042,"@C",30 }    , {STR0043,"@C",30 }  ,; //"Prefixo"###"Numero"###"Parcela"
                           {"Tipo","@C",30}     , {STR0044,"@C",30} , {"Loja","@C",30     },; //"Fornecedor"
                           {STR0045,"@C",100 }  },; //"Nome Fornecedor"
                           STR0132) //"Os Titulos a Pagar abaixo já foram contabilizados, portanto não será possível excluir o Lote."
      Return         
   Endif                                                       
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Analisa a existencia de titulos de contestacao que foram transferidos    ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If BAF->(FieldPos("BAF_SEQIMP")) > 0 .and. ! Empty(BAF->BAF_SEQIMP) .and. BRJ->(MsSeek(xFilial("BRJ")+BAF->BAF_SEQIMP))
   			
		SE1->(DbSetOrder(1))
		If SE1->(MsSeek(xFilial("SE1")+BRJ->(BRJ_PREFIX+Alltrim(BRJ_NUMTIT)+BRJ_PARCEL+BRJ_TIPTIT)))
		   	   			   			
			While !SE1->(EOF()) .and. SE1->(E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO) == xFilial("SE1")+BRJ->(BRJ_PREFIX+Alltrim(BRJ_NUMTIT)+BRJ_PARCEL+BRJ_TIPTIT)
				// Titulo nao esta em carteira, nao pode excluir o lote...
				If SE1->E1_SITUACA <> '0'
					Aadd(aCriticas, {SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,STR0143})  //"Titulo transferido para banco."
				Endif
				SE1->(DbSkip())
			Enddo
		EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica a existecia de titulos de NDC                                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If BRJ->( FieldPos("BRJ_PRENDC") ) > 0 .And. BRJ->( FieldPos("BRJ_NUMNDC") ) > 0 .And. ;
				BRJ->( FieldPos("BRJ_PARNDC") ) > 0 .And. 	BRJ->( FieldPos("BRJ_TIPNDC") ) > 0 .And. ;
				SE1->(MsSeek(xFilial("SE1")+BRJ->(BRJ_PRENDC+Alltrim(BRJ_NUMNDC)+BRJ_PARNDC+BRJ_TIPNDC)))
		   	   			   			
			while !SE1->(EOF()) .and. SE1->(E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO) == xFilial("SE1")+BRJ->(BRJ_PRENDC+Alltrim(BRJ_NUMNDC)+BRJ_PARNDC+BRJ_TIPNDC)
						// Titulo nao esta em carteira, nao pode excluir o lote...
				If SE1->E1_SITUACA <> '0'
					Aadd(aCriticas, {SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,STR0143})  //"Titulo transferido para banco."
				Endif
				SE1->(DbSkip())
			endDo
		endIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Encontrado titulos que nao estao em carteira...				        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aCriticas) > 0
			PLSCRIGEN(aCriticas,aCabec, STR0144,NIL,NIL,NIL,NIL, NIL,NIL,"G",220) //"Verificacao de integridade."
			Return
   		EndIf
   EndIf
Endif   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Leitura dos titulos a pagar...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lSE2 := .F.
Store Header "SE2" TO aHeaderSE2 For !(AllTrim(SX3->X3_CAMPO) $ "E2_CODAPRO,E2_DATAAGE")
If nOpc == K_Incluir
   Store COLS Blank "SE2" TO aColsSE2 FROM aHeaderSE2
Else
   SE2->(DBOrderNickName('LOTEPLS'))
   If !SE2->(dbSeek(xFilial("SE2")+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)))
      Store COLS Blank "SE2" TO aColsSE2 FROM aHeaderSE2
   Else
      lSE2 := .T.
      Store COLS "SE2" TO aColsSE2 FROM aHeaderSE2 VETTRAB aVetSE2 While SE2->(E2_FILIAL+E2_PLOPELT+E2_PLLOTE) == xFilial("SE2")+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)
   Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Leitura dos debitos ...                                                  
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
lBGQ := .F.
store Header "BGQ" TO aHeaderBGQ For .T.
If nOpc == K_Incluir
   Store COLS Blank "BGQ" TO aColsBGQ FROM aHeaderBGQ
Else  
	cSelBGQ := "SELECT * FROM "	+ RetSqlName("BGQ") + " WHERE BGQ_FILIAL = '" + xFilial("BGQ") + "'"
	cSelBGQ += " AND BGQ_CODOPE = '" + BAF->BAF_CODOPE + "' AND BGQ_ANO = '" + BAF->BAF_ANOLOT + "'"
	cSelBGQ += " AND BGQ_NUMLOT = '" + BAF->(BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT) + "' AND D_E_L_E_T_ = ' '"
	cSelBGQ := ChangeQuery(cSelBGQ)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSelBGQ),"TRBBGQ",.F.,.T.)
	
	If TRBBGQ->(Eof())
		Store COLS Blank "BGQ" TO aColsBGQ FROM aHeaderBGQ
	Else
		lBGQ := .T.
		TRBBGQ->(dbGoTop())
	Endif	
	
	While !TRBBGQ->(Eof())
	 	Store COLS "TRBBGQ" TO aColsBGQ FROM aHeaderBGQ VETTRAB aVetBGQ While !TRBBGQ->(Eof())
		Exit
	Enddo	
	// Preenche a Descrição do Lançamento no AcolsBGQ
	If Len(aColsBGQ) > 0
		BBB->(dbSetOrder(1)) 
		nPos 	:= aScan(aHeaderBGQ,{|x| ALLTRIM(x[2]) == 'BGQ_DESLAN'})
		nPosLct := aScan(aHeaderBGQ,{|x| ALLTRIM(x[2]) == 'BGQ_CODLAN'})
		For i:= 1 to Len(aColsBGQ)
			If Empty(aColsBGQ[i][nPosLct])
				aColsBGQ[i][nPos]:= 'LANCTOS DEB/CRED'
			Else
				BBB->(dbSeek(xFilial('BBB')+aColsBGQ[i][nPosLct]))
				aColsBGQ[i][nPos] := BBB->BBB_DESCRI
			EndIf					
		Next
	EndIf
	TRBBGQ->(DbCloseArea())
Endif 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Leitura das criticas...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Store Header "BEM" TO aHeaderBEM For .T.
If nOpc == K_Incluir
   Store COLS Blank "BEM" TO aColsBEM FROM aHeaderBEM
Else 
   BEM->(DbSetOrder(1))
   If ! BEM->(MsSeek(xFilial("BEM")+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)))
      Store COLS Blank "BEM" TO aColsBEM FROM aHeaderBEM
   Else
      Store COLS "BEM" TO aColsBEM FROM aHeaderBEM VETTRAB aVetBEM While BEM->(BEM_FILIAL+BEM_CODOPE+BEM_ANOLOT+BEM_MESLOT+BEM_NUMLOT) == xFilial("BEM")+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)
   Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pedidos de compra..                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC7")
SC7->(DBOrderNickName("LOTEPLS"))
SC7->(DbGoTop())
lSC7 := .F.
Store Header "SC7" TO aHeaderSC7 For .T.
If nOpc == K_Incluir
	Store COLS Blank "SC7" TO aColsSC7 FROM aHeaderSC7
Else
	If SC7->(MsSeek(xFilial("SC7")+(BAF->(BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT))))
		lSC7 := .T.
		Store COLS "SC7" TO aColsSC7 FROM aHeaderSC7 VETTRAB aVetSC7 While ;
		(Alltrim(xFilial("SC7")+SC7->(C7_LOTPLS))) == cFilSC7+BAF->(BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)
	else
		Store COLS Blank "SC7" TO aColsSC7 FROM aHeaderSC7
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folha de pagamento                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeade2SRC:={}
SRC->(DBOrderNickName("LOTEPLS"))
SRC->(DbGoTop())
Store Header "SRC" TO aHeaderSRC For .T.
For i:=1 to Len(aHeaderSRC)
	If !Alltrim(aHeaderSRC[i,2])$"RC_DESCPD"
		aadd(aHeade2SRC,aHeaderSRC[i])
	Endif	
Next i

aHeade2SRD:={}
SRD->(DBOrderNickName("HISTPLS"))
SRD->(DbGoTop())
Store Header "SRD" TO aHeaderSRD For .T.
For i:=1 to Len(aHeaderSRD)
	If !Alltrim(aHeaderSRD[i,2])$"RD_DESCPD"
		aadd(aHeade2SRD,aHeaderSRD[i])
	Endif	
Next i

If nOpc == K_Incluir
	Store COLS Blank "SRC" TO aColsSRC FROM aHeaderSRC
	aHeade2SRC:={}
	For i:=1 to Len(aHeaderSRC)
		If !Alltrim(aHeaderSRC[i,2])$"RC_DESCPD"
			aadd(aHeade2SRC,aHeaderSRC[i])
		Endif	
	Next i
Else
	lSRC := .F.
	aAreaSM0 := SM0->(GetArea())
	SM0->(dbSetOrder(1))
	SM0->(dbSeek(cEmpAnt,.F.))
	While !SM0->(Eof()) .and. SM0->M0_CODIGO == cEmpAnt
		cFilAnt := SM0->M0_CODFIL
		If SRC->(DbSeek(xFilial('SRC')+(cFilSRC+Space(12-Len(cFilSRC))+BAF->(BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)),.F.))
			lSRC := .T.
			Store COLS "SRC" TO aColsSRC FROM aHeade2SRC VETTRAB aVetSRC While ;
			Alltrim(SRC->RC_LOTPLS) == cFilSRC+Space(12-Len(cFilSRC))+Alltrim(BAF->(BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT))
			Exit
		Endif
		SM0->(dbSkip())
	EndDo

	SM0->(RestArea(aAreaSM0))
	cFilAnt := SM0->M0_CODFIL
	If !lSRC
		aHeade2SRC:={}
		For i:=1 to Len(aHeaderSRC)
			If !Alltrim(aHeaderSRC[i,2])$"RC_DESCPD"
				aadd(aHeade2SRC,aHeaderSRC[i])
			Endif	
		Next i 
		Store COLS Blank "SRC" TO aColsSRC FROM aHeade2SRC
	EndIf

	lSRD := .F.
	If ! SRD->(DbSeek(xFilial("SRD")+BAF->(BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)))
		aHeade2SRD:={}
		For i:=1 to Len(aHeaderSRD)
			If !Alltrim(aHeaderSRD[i,2])$"RD_DESCPD"
				aadd(aHeade2SRD,aHeaderSRD[i])
			Endif	
		Next i 
		Store COLS Blank "SRD" TO aColsSRD FROM aHeade2SRD
	Else
		lSRD := .T.
		Store COLS "SRD" TO aColsSRD FROM aHeade2SRD VETTRAB aVetSRD While ;
		Alltrim(SRD->RD_LOTPLS) == xFilial('SRC')+Space(12-Len(xFilial('SRC')))+Alltrim(BAF->(BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT))
	Endif

	// Preenche o nome no AcolsSRC
	If Len(aColsSRC) > 0
		SRA->(dbSetOrder(1)) 
		nPos 	:= aScan(aHeaderSRC,{|x| ALLTRIM(x[2]) == 'RC_NOME'}) 
		nPosMat := aScan(aHeaderSRC,{|x| ALLTRIM(x[2]) == 'RC_MAT'})
		For i:= 1 to Len(aColsSRC)
			If Empty(aColsSRC[i][nPosMat])
				aColsSRC[i][nPos]	:= 'NAO APLICAVEL'
			Else
				If SRA->(dbSeek(xFilial('SRA')+aColsSRC[i][nPosMat],.F.))
					aColsSRC[i][nPos]	:= SRA->RA_NOME
				Else
					aColsSRC[i][nPos]	:= 'NAO ENCONTRADO'
				EndIf
			EndIf					
		Next
	EndIf
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Leitura dos titulos de contestacao                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 2 .OR. nOpc == 4	 						// nopc = 2 (Visualizar) e  4 (Exclusao)
		If BAF->(FieldPos("BAF_SEQIMP")) > 0
			If ! Empty(BAF->BAF_SEQIMP)
				Store Header "SE1" TO aHeaderSE1 For .T.
				   BRJ->(DbSetOrder(1))
				   If ! BRJ->(MsSeek(xFilial("BRJ")+BAF->BAF_SEQIMP))
				      Store COLS Blank "SE1" TO aColsSE1 FROM aHeaderSE1
				   Else
				      SE1->(DbSetOrder(1))
		    	      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					  //³ Busca novos campos com titulo de NDC                                     ³
					  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	     
				      If BRJ->( FieldPos("BRJ_PRENDC") ) > 0 .And. BRJ->( FieldPos("BRJ_NUMNDC") ) > 0 .And. BRJ->( FieldPos("BRJ_PARNDC") ) > 0 .And. 	BRJ->( FieldPos("BRJ_TIPNDC") ) > 0 
				      	  aColsAux1 := {}
				      	  aColsAux2 := {} 
				      	  aColsSE1  := {}
				      	  
				      	  If ! SE1->(MsSeek(xFilial("SE1")+BRJ->(BRJ_PREFIX+ALLTRIM(BRJ_NUMTIT)+BRJ_PARCEL+BRJ_TIPTIT))) .And. ;
				      	 	 ! SE1->(MsSeek(xFilial("SE1")+BRJ->(BRJ_PRENDC+ALLTRIM(BRJ_NUMNDC)+BRJ_PARCEL+BRJ_TIPNDC))) 
						      Store COLS Blank "SE1" TO aColsSE1 FROM aHeaderSE1
						  Else 
						      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					 		  //³ Monta aCols auxiliares                                                   ³
					 		  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						  	  If SE1->(MsSeek(xFilial("SE1")+BRJ->(BRJ_PREFIX+ALLTRIM(BRJ_NUMTIT)+BRJ_PARCEL+BRJ_TIPTIT)))			      
						      	  Store COLS "SE1" TO aColsAux1 FROM aHeaderSE1 VETTRAB aVetSE1 While ;
						                 SE1->(E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO) == ; 
						                 xFilial("SE1")+BRJ->(BRJ_PREFIX+ALLTRIM(BRJ_NUMTIT)+BRJ_PARCEL+BRJ_TIPTIT) 
						      EndIf            
						      
	 					      If SE1->(MsSeek(xFilial("SE1")+BRJ->(BRJ_PRENDC+ALLTRIM(BRJ_NUMNDC)+BRJ_PARCEL+BRJ_TIPNDC)))            
							      Store COLS "SE1" TO aColsAux2 FROM aHeaderSE1 VETTRAB aVetSE1 While ;
						                 SE1->(E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO) == ; 
						                 xFilial("SE1")+BRJ->(BRJ_PRENDC+ALLTRIM(BRJ_NUMNDC)+BRJ_PARCEL+BRJ_TIPNDC)					                 
						      EndIf                                                                             
						      
						      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					 		  //³ Adiciona para o aCols principal os aCols auxiliares                      ³
					 		  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	     
						      If len(aColsAux1) > 0
						          For nI := 1 to len(aColsAux1)		 
						          	Aadd(aColsSE1,aColsAux1[nI])	
						          Next	
						      EndIf  
						      If len(aColsAux2) > 0  
						      	  For nI := 1 to len(aColsAux2)	
						          	Aadd(aColsSE1,aColsAux2[nI])	
						          Next	
						      EndIf
						                 
						  EndIf
				     Else
					      If ! SE1->(MsSeek(xFilial("SE1")+BRJ->(BRJ_PREFIX+ALLTRIM(BRJ_NUMTIT)+BRJ_PARCEL+BRJ_TIPTIT)))
						      Store COLS Blank "SE1" TO aColsSE1 FROM aHeaderSE1
						  Else	      
						      Store COLS "SE1" TO aColsSE1 FROM aHeaderSE1 VETTRAB aVetSE1 While ;
						                 SE1->(E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO) == ; 
						                 xFilial("SE1")+BRJ->(BRJ_PREFIX+ALLTRIM(BRJ_NUMTIT)+BRJ_PARCEL+BRJ_TIPTIT)
						  EndIf
					  EndIf
				   Endif
				ASort(aColsSE1,,,{|x,y| x[1] + x[2] < y[1] + y[2]})
			EndIf
		EndIf

EndIf                                                                                                    

aSize := MsAdvSize(.T.)
aObjects := {}       
AAdd( aObjects, { 1, 1, .T., .T., .F. } )
AAdd( aObjects, { 1, 1, .T., .T., .T. } )

aInfo 	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects, .T., .F. )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Visualizando Titulo - Quando mostra Aba Titulo de Contestacao				   ³
//³ (Visualizacao e Exclusao) 													   ³
//³ SIM - Se o Titulo foi criado anterior a criacao do MV_GERPTU,sera exibido.	   ³
//³ NAO - Se foi criado posterior, nao tera titulo no SE1 e nao sera exibido a aba ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( (nOpc == 2 .OR. nOpc == 4) .AND. len(aColsAux1) > 0)  .OR.  ( (nOpc == 2 .OR. nOpc == 4) .AND. (len(aColsAux1) > 0 .AND.  len(aColsAux2) > 0) )
	lTitCont := .T.
Else
	lTitCont := .F.		
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Dialog...                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Agora eh possivel ter BAU_CALIMP=2 gerando SE2 e SE7 portanto sempre sera apresentado todas as pastas
DEFINE MSDIALOG oDlg1 TITLE cCadastro FROM aSize[7],0 TO aSize[6],aSize[5] OF GetWndDefault() Pixel
@ aPosObj[2][1],aPosObj[2][2] FOLDER oFolder SIZE aPosObj[2][3],aPosObj[2][4] OF oDlg1 PIXEL PROMPTS STR0048,STR0049,STR0154,Iif(lTitCont,STR0051,STR0155),STR0156,STR0129,STR0054
oEnchoice := BAF->(MSMGET():New("BAF",BAF->(Recno()),K_Visualizar,,,,nil,aPosObj[1],nil,,,,,oDlg1,,,.F.))
oBrwSE2 := TPLSBrw():New(001,002,aPosObj[2][3]-3,aPosObj[2][4]-14,nil  ,oFolder:aDialogs[1],nil    , nil ,nil    ,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aHeaderSE2,aColsSE2,.F.,"SE2",K_Visualizar,STR0052,nil,nil) //"Titulos a Pagar Gerados pelo Lote"
oBrwBGQ := TPLSBrw():New(001,002,aPosObj[2][3]-3,aPosObj[2][4]-14,nil  ,oFolder:aDialogs[2],nil    , nil ,nil    ,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aHeaderBGQ,aColsBGQ,.F.,"BGQ",K_Visualizar,STR0053,nil,nil) //"Debitos" 
oBrwSC7 := TPLSBrw():New(001,002,aPosObj[2][3]-3,aPosObj[2][4]-14,nil  ,oFolder:aDialogs[3],nil    , nil ,nil    ,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aHeaderSC7,aColsSC7,.F.,"SC7",K_Visualizar,"Pedido de Compra",nil,nil) //"Pedido de Compra"
oBrwSRC := TPLSBrw():New(001,002,aPosObj[2][3]-3,aPosObj[2][4]-14,nil  ,oFolder:aDialogs[4],nil    , nil ,nil    ,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aHeade2SRC,aColsSRC,.F.,"SRC",K_Visualizar,"Autonomo",nil,nil) //"Folha"
oBrwSRD := TPLSBrw():New(001,002,aPosObj[2][3]-3,aPosObj[2][4]-14,nil  ,oFolder:aDialogs[5],nil    , nil ,nil    ,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aHeade2SRD,aColsSRD,.F.,"SRD",K_Visualizar,"Hist. Auton.",nil,nil) //"Folha"
oBrwSE1 := TPLSBrw():New(001,002,aPosObj[2][3]-3,aPosObj[2][4]-14,nil  ,oFolder:aDialogs[6],nil    , nil ,nil    ,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aHeaderSE1,aColsSE1,.F.,"SE1",K_Visualizar,STR0130,nil,nil) //"Titulos Contestacao Gerados pelo Lote"
oBrwBEM := TPLSBrw():New(001,002,aPosObj[2][3]-3,aPosObj[2][4]-14,nil  ,oFolder:aDialogs[7],nil    , nil ,nil    ,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aHeaderBEM,aColsBEM,.F.,"BEM",K_Visualizar,STR0054,nil,nil) //"Criticas"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa Dialog...                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE MSDIALOG oDlg1 ON INIT Eval( { || EnChoiceBar(oDlg1,bBotOk,bCancel,.F.,aButtons) } ) Center
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata se for a exclusao do lote...                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpca == K_OK
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Exclusao do lote...                                                      ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If nOpc == K_Excluir .or. nOpc == K_Alterar       
      If ExistBlock("PLS470OK")
          lRet := ExecBLock("PLS470OK",.F.,.F.,{"EL",dDataBase})
          If !lRet
              Return
          Endif
      EndIf

      lConfirm := aRet[5]
      aEstorno := aClone(aRet[6])
      
      If lConfirm .and. Len(aEstorno)>0
			for nI:=1 to len(aEstorno)		
				MaIntBxCP(2,{aEstorno[nI,2]},,{aEstorno[nI,4]},,{.f.,.f.,.f.,.f.,.f.,.f.},,{aEstorno[nI,5]},,aEstorno[nI,6])
			next
      EndIf
	  msAguarde( {|| PLSA470DEL(aVetSE2,aVetBGQ,aVetBEM,aVetSC7,dDataPagto, aVetSRC, cFilSC7) }, STR0055,"", .T.) //"Excluindo lote de pagamento ..."
   Endif   
Endif

EndIf

Return(.F.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA470DEL ³ Autor ³ Tulio Cesar       ³ Data ³ 31.08.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exclusao de lote de pagamento                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA470DEL(aVetSE2,aVetBGQ,aVetBEM,aVetSC7,dDataPagto,aVetSRC,cFilSC7)
LOCAL nInd 
LOCAL cCodRDa          
LOCAL cCodInt
LOCAL cAnoLot
LOCAL cMesLot
LOCAL cLote
LOCAL cIdeRot
LOCAL cCodCha
LOCAL cHorIni := time()
LOCAL cDatIni := dtos(date())
LOCAL nSeq    := 0
Local lExclSE2 := .T.
Local nVlrExc
Local nRDAExc
LOCAL cCodCreUdf    := GetNewPar("MV_PLSCUSD","903")
LOCAL cCodDebUdf    := GetNewPar("MV_PLSDUSD","904")
LOCAL cCodRestUdf   := GetNewPar("MV_PLSRUSD","905")
LOCAL aRet			:= {} 
LOCAL lFieldNDC     := 	BRJ->( FieldPos("BRJ_PRENDC") ) > 0 .And. BRJ->( FieldPos("BRJ_NUMNDC") ) > 0 .And. BRJ->( FieldPos("BRJ_PARNDC") ) > 0 .And. 	BRJ->( FieldPos("BRJ_TIPNDC") ) > 0 
Local cSqlRec		:= ""
Local aDados := {}
LOCAL aPL470LEX := {}	//	Para uso do P.E. PL470LEX - Após exclusão fora da transacao

DEFAULT dDataPagto  := ctod("")
DEFAULT aVetSRC		:= {}
DEFAULT cFilSC7		:= xFilial('SC7')

If PLSALIASEX("B4D")

	B4D->(DbSetOrder(5))
	B4E->(DbSetOrder(2))
	
	//Demorou 1 segundo para retornar 13 linhas.
	cSql := " SELECT DISTINCT BD6_FILIAL, "
	cSql += "                BD6_CODOPE, "
	cSql += "                BD6_CODLDP, "
	cSql += "                BD6_CODPEG, "
	cSql += "                BD6_NUMERO, "
	cSql += "                BD6_ANOPAG, "
	cSql += "                BD6_MESPAG, "
	cSql += "                BD6_SEQUEN, "
	cSql += "                BD6_OPELOT, "
	cSql += "                BD6_NUMLOT  "
	cSql += "  FROM "+RetSQLName("BD6")+" BD6 "
	cSql += " WHERE (BD6_FILIAL = '"+xFilial("BD6")+"')"
	cSql += "   AND (D_E_L_E_T_ = ' ') "
	cSql += "  AND EXISTS (SELECT BD7_FILIAL  "
	cSql += "          FROM "+RetSQLName("BD7")+" BD7 "
	cSql += "         WHERE (BD7_FILIAL = '"+xFilial("BD7")+"')   "
	cSql += "           AND (BD7_CODOPE = '"+BAF->BAF_CODOPE+"') "
	cSql += "           AND (BD7_OPELOT = '"+BAF->BAF_CODOPE+"')"
	cSql += "           AND (BD7_NUMLOT = '"+BAF->(BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)+"' )"
	
	If !Empty(cCodRDA)
		cSQL += " ( BD7_CODRDA = '"+cCodRDA+"' ) AND "
	EndIf
	
	cSql += "           AND (D_E_L_E_T_ = ' ') "
	cSql += "           AND BD6_FILIAL = BD7_FILIAL "
	cSql += "           AND BD6_CODOPE = BD7_CODOPE "
	cSql += "           AND BD6_CODLDP = BD7_CODLDP "
	cSql += "           AND BD6_CODPEG = BD7_CODPEG "
	cSql += "           AND BD6_NUMERO = BD7_NUMERO "
	cSql += "           AND BD6_ORIMOV = BD7_ORIMOV "
	cSql += "           AND BD6_SEQUEN = BD7_SEQUEN "
 	cSql += "           AND BD6_CODPAD = BD7_CODPAD "
	cSql += "           AND BD6_CODPRO = BD7_CODPRO) "
	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TrbBD6",.F.,.T.)
	lRecOpen := .F.
	
	MsProcTxt("Validando Recursos de Glosa...") //Validando Recursos de Glosa
	ProcessMessages()
	
	cSqlRec := "SELECT B4D_STATUS "
	cSqlRec += " FROM " + RetSqlName("B4D") + " B4D, " + RetSqlName("B4E") + " B4E "
	cSqlRec += " WHERE B4D.B4D_FILIAL = '" + xFilial("B4D") + "' AND B4E.B4E_FILIAL = '" + xFilial("B4E") + "' AND B4D.B4D_SEQB4D = B4E.B4E_SEQB4D "
	cSqlRec += " AND B4D.B4D_OPELOT = '" + TrbBD6->BD6_OPELOT + "' AND B4D.B4D_NUMLOT = '" + TrbBD6->BD6_NUMLOT + "' AND (B4D.B4D_STATUS <> '0' OR B4E.B4E_STATUS <> '0') "
	cSqlRec += " AND B4D.D_E_L_E_T_ = ' ' AND B4E.D_E_L_E_T_ = ' '"
	cSqlRec := ChangeQuery(cSqlRec)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSqlRec),"TRBREC",.F.,.T.)

	If !TRBREC->(Eof())
		lRecOpen := .T.
	Else
		lRecOpen := .F.
	EndIf
	
	TRBREC->(dbCloseArea())
	TRBBD6->(dbCloseArea())
	
	If lRecOpen
	 	MsgAlert("Existem Recursos de Glosa em andamento. Este lote de pagamento não poderá ser excluído.")
		Return(.F.)
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava historico de processamento                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIdeRot := "PLSA470 "
cCodCha := BAF->BAF_CODOPE + BAF->BAF_ANOLOT + BAF->BAF_MESLOT + BAF->BAF_NUMLOT + cDatIni + cHorIni
cHistor := STR0056 + BAF->BAF_ANOLOT + BAF->BAF_MESLOT + BAF->BAF_NUMLOT + STR0057 + dtoc(date()) + STR0058 + cHorIni //"Exclusao Lote Pagto - Lote: "###"   Data: "###"   Inicio: "

nSeq += 1

PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
cHistor := STR0031 + PLSRtCdUsr() + " " + USRRETNAME(PLSRtCdUsr()) //"   Usuario: "
nSeq += 1

PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)

For nInd := 1 To Len(aVetSC7)

	SC7->(DbGoTo(aVetSc7[nInd]))
	If SC7->C7_ENCER == 'E'
		MsgStop(STR0170)//"O pedido de compra vinculado se encontra encerrado. Nao sera possivel realizar a exclusao."
		Return .F.
	EndIf
	aCab	:= {}
	aItem	:= {}
	
	AADD(aCab ,{"C7_NUM",SC7->C7_NUM ,Nil})
	AADD(aItem,{{"C7_NUM",SC7->C7_NUM ,Nil}})

	lMsErroAuto := .f.
	lMsHelpAuto := .f. 
	
	If !SC7->(Deleted())
		MSExecAuto({|v,x,y,z| MATA120(v,x,y,z)},1,aCab,aItem,5)
		IF lMsErroAuto
			MostraErro()
			Return(.F.)
		EndIF
	Endif                  
	  
Next nInd

nVlrExc := 0
nRDAExc := 0

For nInd := 1 To Len(aVetSRC)
	
	Begin Transaction
	
	SRC->(DbGoTo(aVetSRC[nInd]))
	cCodRDA := SRC->RC_CODRDA
	cCodInt := BAF->BAF_CODOPE
	cAnoLot := BAF->BAF_ANOLOT
	cMesLot := BAF->BAF_MESLOT
	cLote   := BAF->BAF_NUMLOT
	
	BAU->(DbSetOrder(1))
	If  BAU->(msSeek(xFilial("BAU")+cCodRDA)) .And. BAU->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE")
		MsProcTxt(STR0064) //"Excluindo debitos/creditos (BGQ) ..."
		ProcessMessages()
		BGQ->(DbSetOrder(7))
		If  BGQ->(msSeek(xFilial("BGQ")+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO))) .And. BGQ->BGQ_LANAUT == '1' .And. Empty(BGQ->(BGQ_PREFIX+BGQ_NUMTIT+BGQ_PARCEL+BGQ_TIPTIT))
			BGQ->(RecLock("BGQ",.F.))
			BGQ->(DbDelete())
			BGQ->(MsUnLock())
		Endif
		cHistor := STR0065 + SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA) + STR0066 + time() //"   Titulo: "###"   Fim exclusao BGQ-Debitos/Creditos: "
		nSeq += 1
		PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	Endif
	BAU->(DbSetOrder(1))
	If  (BAU->(msSeek(xFilial("BAU")+cCodRDA))) .And. GetNewPar("MV_PLATIOD","0") == '1' .AND.;
		BGQ->(Fieldpos("BGQ_ATIVO")) > 0
		MsProcTxt(STR0064) //"Excluindo debitos/creditos (BGQ) ..."
		ProcessMessages()
		BGQ->(DbSetOrder(4))
		While ( BGQ->(msSeek(xFilial("BGQ")+PlsIntPad()+BAU->BAU_CODIGO+cAnoLot+cMesLot+cCodCreUdf)) .or.;
			BGQ->(msSeek(xFilial("BGQ")+PlsIntPad()+BAU->BAU_CODIGO+cAnoLot+cMesLot+cCodDebUdf)) .or.;
			BGQ->(msSeek(xFilial("BGQ")+PlsIntPad()+BAU->BAU_CODIGO+cAnoLot+cMesLot+cCodRestUdf)) ) .And. BGQ->BGQ_LANAUT == '1' .And. Empty(BGQ->(BGQ_PREFIX+BGQ_NUMTIT+BGQ_PARCEL+BGQ_TIPTIT))
			BGQ->(RecLock("BGQ",.F.))
			BGQ->(DbDelete())
			BGQ->(MsUnLock())
			
		Enddo
		cHistor := STR0065 + SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA) + STR0066 + time() //"   Titulo: "###"   Fim exclusao BGQ-Debitos/Creditos: "
		nSeq += 1
		PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui BRJ-Lancamentos de Contestacao                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  PLSALIASEX("BRJ") .And. BAU->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE")
		MsProcTxt(STR0067) //"Excluindo lancamentos de contestacao (SE1/BRJ) ..."
		ProcessMessages()
		SIX->(DbSetOrder(1))
		If  SIX->(msSeek("BRJ1")) .And. BAF->(FieldPos("BAF_SEQIMP")) > 0
			BRJ->(DbSetOrder(1))
			If  BRJ->(msSeek(xFilial("BRJ")+BAF->BAF_SEQIMP))
				While ! BRJ->(Eof()) .And. BRJ->(BRJ_FILIAL+BRJ_CODIGO) == xFilial("BRJ")+BAF->BAF_SEQIMP
					If BRJ->BRJ_REGPRI == "1" .And. BRJ->BRJ_STATUS == "2" //Registro Principal e Status "Faturado"
						SE1->(DbSetOrder(1))
						If  SE1->(msSeek(xFilial("SE1")+BRJ->(BRJ_PREFIX+BRJ_NUMTIT+BRJ_PARCEL+BRJ_TIPTIT)))
							//[1] - Contabilizado (.T./.F.)
							//[2] - Movimentado (.T./.F.)
							//[3] - Baixado por cancelamento (.T./.F.)
							//[4] - Ultimo titulo do prefixo (.T./.F.)
							//[5] - Cliente controla sequencia de titulos (.T./.F.)
							
							aRet := PLSA090AE1(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_CLIENTE,SE1->E1_LOJA)
							
							If !aRet[1] .and. !aRet[2] .and. (! aRet[5] .or. aRet[4])
								P629ExcE1(.T.)
							Else
								SE1->(RecLock("SE1",.F.))
								SE1->E1_HIST := "Exclusao contestacao"
								SE1->(MsUnLock())
								PL627BXCAN(.F.)//baixa por cancelamento
							Endif
						Endif
		               	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    				//³ Exclui novos titulos de NDC                                              ³
					    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		               	If lFieldNDC .And. SE1->(msSeek(xFilial("SE1")+BRJ->(BRJ_PRENDC+BRJ_NUMNDC+BRJ_PARNDC+BRJ_TIPNDC)))
	                   			//[1] - Contabilizado (.T./.F.)
					            //[2] - Movimentado (.T./.F.)
					            //[3] - Baixado por cancelamento (.T./.F.)
					            //[4] - Ultimo titulo do prefixo (.T./.F.)
					            //[5] - Cliente controla sequencia de titulos (.T./.F.)
	                		
	                	    aRet := PLSA090AE1(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_CLIENTE,SE1->E1_LOJA)
	                		    
                		    If !aRet[1] .and. !aRet[2] .and. (! aRet[5] .or. aRet[4])                		        	
                		       	P629ExcE1(.T.)
		    	    		Else 
	    						SE1->(RecLock("SE1",.F.))
		    					SE1->E1_HIST := "Exclusao contestacao"
			    				SE1->(MsUnLock())
				    			PL627BXCAN(.F.)//baixa por cancelamento
	    					Endif
		         		Endif 						
						BRJ->(RecLock("BRJ",.F.))
						BRJ->BRJ_STATUS := "1"
						BRJ->BRJ_PREFIX := ""
						BRJ->BRJ_NUMTIT := ""
						BRJ->BRJ_PARCEL := ""
						BRJ->BRJ_TIPTIT := ""
						If BRJ->( FieldPos("BRJ_PRESE2") ) > 0 .And. BRJ->( FieldPos("BRJ_NUMSE2") ) > 0 .And. ;
							BRJ->( FieldPos("BRJ_PARSE2") ) > 0 .And. 	BRJ->( FieldPos("BRJ_TIPSE2") ) > 0
							BRJ->BRJ_PRESE2 := ""
							BRJ->BRJ_NUMSE2 := ""
							BRJ->BRJ_PARSE2 := ""
							BRJ->BRJ_TIPSE2 := ""
						Endif
						If BRJ->( FieldPos("BRJ_PREE2N") ) > 0 .And. BRJ->( FieldPos("BRJ_NUME2N") ) > 0 .And. ;
							BRJ->( FieldPos("BRJ_PARE2N") ) > 0 .And. BRJ->( FieldPos("BRJ_TIPE2N") ) > 0 .And. ;   
						 	BRJ->( FieldPos("BRJ_PRENDC") ) > 0 .And. BRJ->( FieldPos("BRJ_NUMNDC") ) > 0 .And. ;
						    BRJ->( FieldPos("BRJ_PARNDC") ) > 0 .And. BRJ->( FieldPos("BRJ_TIPNDC") ) > 0 
							    	
							BRJ->BRJ_PREE2N := ""
		    	    	   	BRJ->BRJ_NUME2N := ""
			        	   	BRJ->BRJ_PARE2N := ""
			        	   	BRJ->BRJ_TIPE2N := ""        
			        	   	BRJ->BRJ_PRENDC := ""
		    	    	   	BRJ->BRJ_NUMNDC := ""
			        	   	BRJ->BRJ_PARNDC := ""
			        	   	BRJ->BRJ_TIPNDC := ""  
						EndIf
						BRJ->(MsUnLock())
					EndIf
					BRJ->(DbSkip())
				EndDo
			Endif
		Endif
		cHistor := "   BRJ: " + SE2->E2_ANOBASE+SE2->E2_MESBASE+"12" + STR0068 + time() //"   Fim exclusao BRJ-Lancamentos de Contestacao: "
		nSeq += 1
		PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa funcao que atualiza dados nos movimentos limpando o lote...      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsProcTxt(STR0071) //"Atualizando movimentacao ..."
	ProcessMessages()
	
	PLSATUVINP(BAF->BAF_NUMLOT,BAF->BAF_CODOPE,BAF->BAF_CODOPE,nil,nil,;
				nil,nil,nil,nil,nil,nil,cCodRDA,BAF->BAF_ANOLOT,BAF->BAF_MESLOT,"2",;
				"",nil,nil,nil,nil,nil,nil,nil,dDataPagto)
				
	cHistor := STR0065 + SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA) + STR0061 + time() //"   Titulo: "###"   Fim da limpeza da movimentacao: "
	nSeq += 1
	PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui memoria de calculo                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PLSHISDEL("PLSMPAG2 ",cCodInt+cAnoLot+cMesLot+cLote+cCodRda)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ exclusao do arquivo B15 - BASES INSS PAGAMENTOS RDA'S - SEFIP            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsProcTxt(STR0122)
	ProcessMessages()
	B15->(DbSetOrder(1))
	If B15->(MsSeek(xFilial("B15")+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)+cCodRDA))
		While ! B15->(Eof()) .And. B15->(B15_FILIAL+B15_OPERDA+B15_ANOLOT+B15_MESLOT+B15_NUMLOT+B15_CODRDA) == ;
			xFilial("B15")+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)+cCodRDA
			B15->(RecLock("B15",.F.))
			B15->(DbDelete())
			B15->(MsUnLock())
			B15->(DbSkip())
		Enddo
	EndIf
	cHistor := STR0123 + time()
	nSeq += 1
	PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ exclusao do arquivo com a composicao do pagamento...                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsProcTxt(STR0074) //"Excluindo composicao do pagamento (BMR) ..."
	ProcessMessages()
	// Indice 3: BMR_FILIAL+BMR_OPERDA+BMR_CODRDA+BMR_OPELOT+BMR_ANOLOT+BMR_MESLOT+BMR_NUMLOT
	BMR->(DbSetOrder(3))
	If BMR->(dbSeek(xFilial("BMR")+BAF->BAF_CODOPE+cCodRDA+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT),.F.))
		While ! BMR->(Eof()) .And. ;
			BMR->(BMR_FILIAL+BMR_OPERDA+BMR_CODRDA+BMR_OPELOT+BMR_ANOLOT+BMR_MESLOT+BMR_NUMLOT) == ;
			xFilial("BMR")+BAF->BAF_CODOPE+cCodRDA+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)
			BMR->(RecLock("BMR",.F.))
			BMR->(DbDelete())
			BMR->(MsUnLock())
			BMR->(DbSkip())
		Enddo
	EndIf
	cHistor := STR0075 + time() // "   Fim exclusao B15-Bases INSS Pagtos RDAs - SEFIP: "
	nSeq += 1
	PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ exclusao do arquivo com a composicao do pagamento...                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	// Indice 1: BMS_FILIAL+BMS_OPERDA+BMS_CODRDA+BMS_OPELOT+BMS_ANOLOT+BMS_MESLOT+BMS_NUMLOT+BMS_CODLAN+BMS_CODPLA+BMS_CC
	MsProcTxt(STR0076) // "Excluindo composicao do pagamento (BMS) ..."
	ProcessMessages()
	BMS->(DbSetOrder(1))
	If BMS->(dbSeek(xFilial("BMS")+BAF->BAF_CODOPE+cCodRDA+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT),.F.))
		While ! BMS->(Eof()) .And. ;
			BMS->(BMS_FILIAL+BMS_OPERDA+BMS_CODRDA+BMS_OPELOT+BMS_ANOLOT+BMS_MESLOT+BMS_NUMLOT) == ;
			xFilial("BMS")+BAF->BAF_CODOPE+cCodRDA+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)
			BMS->(RecLock("BMS",.F.))
			BMS->(DbDelete())
			BMS->(MsUnLock())
			BMS->(DbSkip())
		Enddo
	EndIf
	cHistor := STR0077 + time() // "   Fim exclusao BMS-Resumo Composicao Pagamento: "
	nSeq += 1
	PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava historico de processamento                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cHistor := STR0078 + BAF->BAF_ANOLOT + BAF->BAF_MESLOT + BAF->BAF_NUMLOT + STR0058 + cHorIni + STR0079 + time() //"   Fim da exclusao - Lote: "###"   Inicio: "###"   Fim: "
	nSeq += 1
	PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	
	If !SRC->(Deleted())
		SRC->(RecLock("SRC",.F.))
		SRC->(DbDelete())
		SRC->(MsUnLock())
	Endif

	End Transaction

Next nInd

For nInd := 1 To Len(aVetSC7)
	
	Begin Transaction
	
	SC7->(DbGoTo(aVetSc7[nInd]))
	cCodRDA := SC7->C7_CODRDA
	cCodInt := BAF->BAF_CODOPE
	cAnoLot := BAF->BAF_ANOLOT
	cMesLot := BAF->BAF_MESLOT
	cLote   := BAF->BAF_NUMLOT
	
	BAU->(DbSetOrder(1))
	If  BAU->(msSeek(xFilial("BAU")+cCodRDA)) .And. BAU->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE")
		MsProcTxt(STR0064) //"Excluindo debitos/creditos (BGQ) ..."
		ProcessMessages()
		BGQ->(DbSetOrder(7))
		If  BGQ->(msSeek(xFilial("BGQ")+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO))) .And. BGQ->BGQ_LANAUT == '1' .And. Empty(BGQ->(BGQ_PREFIX+BGQ_NUMTIT+BGQ_PARCEL+BGQ_TIPTIT))
			BGQ->(RecLock("BGQ",.F.))
			BGQ->(DbDelete())
			BGQ->(MsUnLock())
		Endif
		cHistor := STR0065 + SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA) + STR0066 + time() //"   Titulo: "###"   Fim exclusao BGQ-Debitos/Creditos: "
		nSeq += 1
		PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	Endif
	BAU->(DbSetOrder(1))
	If  (BAU->(msSeek(xFilial("BAU")+cCodRDA))) .And. GetNewPar("MV_PLATIOD","0") == '1' .AND.;
		BGQ->(Fieldpos("BGQ_ATIVO")) > 0
		MsProcTxt(STR0064) //"Excluindo debitos/creditos (BGQ) ..."
		ProcessMessages()
		BGQ->(DbSetOrder(4))
		While ( BGQ->(msSeek(xFilial("BGQ")+PlsIntPad()+BAU->BAU_CODIGO+cAnoLot+cMesLot+cCodCreUdf)) .or.;
			BGQ->(msSeek(xFilial("BGQ")+PlsIntPad()+BAU->BAU_CODIGO+cAnoLot+cMesLot+cCodDebUdf)) .or.;
			BGQ->(msSeek(xFilial("BGQ")+PlsIntPad()+BAU->BAU_CODIGO+cAnoLot+cMesLot+cCodRestUdf)) ) .And. BGQ->BGQ_LANAUT == '1' .And. Empty(BGQ->(BGQ_PREFIX+BGQ_NUMTIT+BGQ_PARCEL+BGQ_TIPTIT))
			BGQ->(RecLock("BGQ",.F.))
			BGQ->(DbDelete())
			BGQ->(MsUnLock())
			
		Enddo
		cHistor := STR0065 + SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA) + STR0066 + time() //"   Titulo: "###"   Fim exclusao BGQ-Debitos/Creditos: "
		nSeq += 1
		PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui BRJ-Lancamentos de Contestacao                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  PLSALIASEX("BRJ") .And. BAU->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE")
		MsProcTxt(STR0067) //"Excluindo lancamentos de contestacao (SE1/BRJ) ..."
		ProcessMessages()
		SIX->(DbSetOrder(1))
		If  SIX->(msSeek("BRJ1")) .And. BAF->(FieldPos("BAF_SEQIMP")) > 0
			BRJ->(DbSetOrder(1))
			If  BRJ->(msSeek(xFilial("BRJ")+BAF->BAF_SEQIMP))
				While ! BRJ->(Eof()) .And. BRJ->(BRJ_FILIAL+BRJ_CODIGO) == xFilial("BRJ")+BAF->BAF_SEQIMP
					If BRJ->BRJ_REGPRI == "1" .And. BRJ->BRJ_STATUS == "2" //Registro Principal e Status "Faturado"
						SE1->(DbSetOrder(1))
						If  SE1->(msSeek(xFilial("SE1")+BRJ->(BRJ_PREFIX+BRJ_NUMTIT+BRJ_PARCEL+BRJ_TIPTIT)))
							//[1] - Contabilizado (.T./.F.)
							//[2] - Movimentado (.T./.F.)
							//[3] - Baixado por cancelamento (.T./.F.)
							//[4] - Ultimo titulo do prefixo (.T./.F.)
							//[5] - Cliente controla sequencia de titulos (.T./.F.)
							
							aRet := PLSA090AE1(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_CLIENTE,SE1->E1_LOJA)
							
							If !aRet[1] .and. !aRet[2] .and. (! aRet[5] .or. aRet[4])
								P629ExcE1(.T.)
							Else
								SE1->(RecLock("SE1",.F.))
								SE1->E1_HIST := "Exclusao contestacao"
								SE1->(MsUnLock())
								PL627BXCAN(.F.)//baixa por cancelamento
							Endif
						Endif  
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		    			//³ Exclui novos titulos de NDC                                              ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			    		If lFieldNDC .And. SE1->(msSeek(xFilial("SE1")+BRJ->(BRJ_PRENDC+BRJ_NUMNDC+BRJ_PARNDC+BRJ_TIPNDC)))
		       				//[1] - Contabilizado (.T./.F.)
						    //[2] - Movimentado (.T./.F.)
						    //[3] - Baixado por cancelamento (.T./.F.)
						    //[4] - Ultimo titulo do prefixo (.T./.F.)
						    //[5] - Cliente controla sequencia de titulos (.T./.F.)
		                		
		                	aRet := PLSA090AE1(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_CLIENTE,SE1->E1_LOJA)
		                		    
	                		If !aRet[1] .and. !aRet[2] .and. (! aRet[5] .or. aRet[4])                		        	
	                		   	P629ExcE1(.T.)
			    	    	Else 
		    					SE1->(RecLock("SE1",.F.))
			    				SE1->E1_HIST := "Exclusao contestacao"
				    			SE1->(MsUnLock())
					    		PL627BXCAN(.F.)//baixa por cancelamento
		    				Endif
			       		Endif 		
						BRJ->(RecLock("BRJ",.F.))
						BRJ->BRJ_STATUS := "1"
						BRJ->BRJ_PREFIX := ""
						BRJ->BRJ_NUMTIT := ""
						BRJ->BRJ_PARCEL := ""
						BRJ->BRJ_TIPTIT := ""
						If BRJ->( FieldPos("BRJ_PRESE2") ) > 0 .And. BRJ->( FieldPos("BRJ_NUMSE2") ) > 0 .And. ;
							BRJ->( FieldPos("BRJ_PARSE2") ) > 0 .And. 	BRJ->( FieldPos("BRJ_TIPSE2") ) > 0
							BRJ->BRJ_PRESE2 := ""
							BRJ->BRJ_NUMSE2 := ""
							BRJ->BRJ_PARSE2 := ""
							BRJ->BRJ_TIPSE2 := ""
						Endif
						If BRJ->( FieldPos("BRJ_PREE2N") ) > 0 .And. BRJ->( FieldPos("BRJ_NUME2N") ) > 0 .And. ;
								BRJ->( FieldPos("BRJ_PARE2N") ) > 0 .And. BRJ->( FieldPos("BRJ_TIPE2N") ) > 0 .And. ;   
							 	BRJ->( FieldPos("BRJ_PRENDC") ) > 0 .And. BRJ->( FieldPos("BRJ_NUMNDC") ) > 0 .And. ;
							    BRJ->( FieldPos("BRJ_PARNDC") ) > 0 .And. BRJ->( FieldPos("BRJ_TIPNDC") ) > 0 
							    	
								BRJ->BRJ_PREE2N := ""
			    	    	   	BRJ->BRJ_NUME2N := ""
				        	   	BRJ->BRJ_PARE2N := ""
				        	   	BRJ->BRJ_TIPE2N := ""        
				        	   	BRJ->BRJ_PRENDC := ""
			    	    	   	BRJ->BRJ_NUMNDC := ""
				        	   	BRJ->BRJ_PARNDC := ""
				        	   	BRJ->BRJ_TIPNDC := ""  
						EndIf						
						BRJ->(MsUnLock())
					EndIf
					BRJ->(DbSkip())
				EndDo
			Endif
		Endif
		cHistor := "   BRJ: " + SE2->E2_ANOBASE+SE2->E2_MESBASE+"12" + STR0068 + time() //"   Fim exclusao BRJ-Lancamentos de Contestacao: "
		nSeq += 1
		PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa funcao que atualiza dados nos movimentos limpando o lote...      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsProcTxt(STR0071) //"Atualizando movimentacao ..."
	ProcessMessages()

	PLSATUVINP(BAF->BAF_NUMLOT,BAF->BAF_CODOPE,BAF->BAF_CODOPE,nil,nil,;
				nil,nil,nil,nil,nil,nil,cCodRDA,BAF->BAF_ANOLOT,BAF->BAF_MESLOT,"2",;
				"",nil,nil,nil,nil,nil,nil,nil,dDataPagto)

	cHistor := STR0065 + SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA) + STR0061 + time() //"   Titulo: "###"   Fim da limpeza da movimentacao: "
	nSeq += 1
	PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui memoria de calculo                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PLSHISDEL("PLSMPAG2 ",cCodInt+cAnoLot+cMesLot+cLote+cCodRda)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ exclusao do arquivo B15 - BASES INSS PAGAMENTOS RDA'S - SEFIP            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsProcTxt(STR0122)
	ProcessMessages()
	B15->(DbSetOrder(1))
	If B15->(MsSeek(xFilial("B15")+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)+cCodRDA))
		While ! B15->(Eof()) .And. B15->(B15_FILIAL+B15_OPERDA+B15_ANOLOT+B15_MESLOT+B15_NUMLOT+B15_CODRDA) == ;
			xFilial("B15")+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)+cCodRDA
			B15->(RecLock("B15",.F.))
			B15->(DbDelete())
			B15->(MsUnLock())
			B15->(DbSkip())
		Enddo
	EndIf
	cHistor := STR0123 + time()
	nSeq += 1
	PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ exclusao do arquivo com a composicao do pagamento...                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsProcTxt(STR0074) //"Excluindo composicao do pagamento (BMR) ..."
	ProcessMessages()
	// Indice 3: BMR_FILIAL+BMR_OPERDA+BMR_CODRDA+BMR_OPELOT+BMR_ANOLOT+BMR_MESLOT+BMR_NUMLOT
	BMR->(DbSetOrder(3))
	If BMR->(MsSeek(xFilial("BMR")+BAF->BAF_CODOPE+cCodRDA+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)))
		While ! BMR->(Eof()) .And. ;
			BMR->(BMR_FILIAL+BMR_OPERDA+BMR_CODRDA+BMR_OPELOT+BMR_ANOLOT+BMR_MESLOT+BMR_NUMLOT) == ;
			xFilial("BMR")+BAF->BAF_CODOPE+cCodRDA+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)
			BMR->(RecLock("BMR",.F.))
			BMR->(DbDelete())
			BMR->(MsUnLock())
			BMR->(DbSkip())
		Enddo
	EndIf
	cHistor := STR0075 + time() // "   Fim exclusao B15-Bases INSS Pagtos RDAs - SEFIP: "
	nSeq += 1
	PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ exclusao do arquivo com a composicao do pagamento...                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	// Indice 1: BMS_FILIAL+BMS_OPERDA+BMS_CODRDA+BMS_OPELOT+BMS_ANOLOT+BMS_MESLOT+BMS_NUMLOT+BMS_CODLAN+BMS_CODPLA+BMS_CC
	MsProcTxt(STR0076) // "Excluindo composicao do pagamento (BMS) ..."
	ProcessMessages()
	BMS->(DbSetOrder(1))
	If BMS->(MsSeek(xFilial("BMS")+BAF->BAF_CODOPE+cCodRDA+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)))
		While ! BMS->(Eof()) .And. ;
			BMS->(BMS_FILIAL+BMS_OPERDA+BMS_CODRDA+BMS_OPELOT+BMS_ANOLOT+BMS_MESLOT+BMS_NUMLOT) == ;
			xFilial("BMS")+BAF->BAF_CODOPE+cCodRDA+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)
			BMS->(RecLock("BMS",.F.))
			BMS->(DbDelete())
			BMS->(MsUnLock())
			BMS->(DbSkip())
		Enddo
	EndIf
	cHistor := STR0077 + time() // "   Fim exclusao BMS-Resumo Composicao Pagamento: "
	nSeq += 1
	PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava historico de processamento                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cHistor := STR0078 + BAF->BAF_ANOLOT + BAF->BAF_MESLOT + BAF->BAF_NUMLOT + STR0058 + cHorIni + STR0079 + time() //"   Fim da exclusao - Lote: "###"   Inicio: "###"   Fim: "
	nSeq += 1
	PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)

	End Transaction

Next nInd


For nInd := 1 To Len(aVetSE2)
	
   SE2->(DbGoTo(aVetSE2[nInd]))
    // Analisa se o registro ja foi deletado pela rotina automatica - caso de tipo "TX", por exemplo.
	if SE2->(Deleted())
		Loop
	endIf
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   	//³ MV_PLPGUNI = '2' gera o pagamento do titulo principal sem impostos
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	if SE2->E2_TIPO $ MVTAXA
		loop
	endIf
    
    Begin Transaction
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Inicializa variaveis                                                     ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    cCodRDA := SE2->E2_CODRDA
    cCodInt := BAF->BAF_CODOPE
    cAnoLot := BAF->BAF_ANOLOT
    cMesLot := BAF->BAF_MESLOT
    cLote   := BAF->BAF_NUMLOT
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Exclui SE2-Contas a Pagar                                                ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    MsProcTxt(STR0069) //"Excluindo contas a pagar (SE2) ..."
	ProcessMessages()    
    If ! (lExclSE2 := PLCANCRE()[1])
	    cHistor := STR0065 + SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA) + STR0135 //"   Titulo: "###"   Título não pode ser excluído!"
	    nSeq += 1
	    PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	Else
		 nRDAExc++
		 nVlrExc += SE2->(E2_VALOR + E2_IRRF + E2_INSS + E2_VRETPIS + E2_VRETCOF + E2_VRETCSL)
	    cHistor := STR0065 + SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA) + STR0070 + time() //"   Titulo: "###"   Fim exclusao SE2-Contas a Pagar: "
	    nSeq += 1
	    PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Exclui BGQ-Debitos/Creditos                                              ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    BAU->(DbSetOrder(1))
	    If  BAU->(msSeek(xFilial("BAU")+cCodRDA)) .And. BAU->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE")
	        MsProcTxt(STR0064) //"Excluindo debitos/creditos (BGQ) ..."
			  ProcessMessages()    
	        BGQ->(DbSetOrder(7))
	        If  BGQ->(msSeek(xFilial("BGQ")+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO))) .And. BGQ->BGQ_LANAUT == '1' .And. Empty(BGQ->(BGQ_PREFIX+BGQ_NUMTIT+BGQ_PARCEL+BGQ_TIPTIT))
                BGQ->(RecLock("BGQ",.F.))
   	            BGQ->(DbDelete())
	            BGQ->(MsUnLock())
	        Endif   
	        cHistor := STR0065 + SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA) + STR0066 + time() //"   Titulo: "###"   Fim exclusao BGQ-Debitos/Creditos: "
	        nSeq += 1
	        PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	    Endif
	  	BAU->(DbSetOrder(1))
	    If  (BAU->(msSeek(xFilial("BAU")+cCodRDA))) .And. GetNewPar("MV_PLATIOD","0") == '1' .AND.;
	        BGQ->(Fieldpos("BGQ_ATIVO")) > 0 
	        MsProcTxt(STR0064) //"Excluindo debitos/creditos (BGQ) ..."
			  ProcessMessages()    
	        BGQ->(DbSetOrder(4))
	        While ( BGQ->(msSeek(xFilial("BGQ")+PlsIntPad()+BAU->BAU_CODIGO+cAnoLot+cMesLot+cCodCreUdf)) .or.;
	        	  BGQ->(msSeek(xFilial("BGQ")+PlsIntPad()+BAU->BAU_CODIGO+cAnoLot+cMesLot+cCodDebUdf)) .or.;
	        	  BGQ->(msSeek(xFilial("BGQ")+PlsIntPad()+BAU->BAU_CODIGO+cAnoLot+cMesLot+cCodRestUdf)) ) .And. BGQ->BGQ_LANAUT == '1' .And. Empty(BGQ->(BGQ_PREFIX+BGQ_NUMTIT+BGQ_PARCEL+BGQ_TIPTIT))
                
            	BGQ->(RecLock("BGQ",.F.))
	   	        BGQ->(DbDelete())
		        BGQ->(MsUnLock())
		        
		    Enddo   
	       cHistor := STR0065 + SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA) + STR0066 + time() //"   Titulo: "###"   Fim exclusao BGQ-Debitos/Creditos: "
	       nSeq += 1
	       PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	    Endif	    
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Exclui BRJ-Lancamentos de Contestacao                                    ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    If  PLSALIASEX("BRJ") .And. BAU->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE")
	        MsProcTxt(STR0067) //"Excluindo lancamentos de contestacao (SE1/BRJ) ..."
			ProcessMessages()    
	        SIX->(DbSetOrder(1))
	        If  SIX->(msSeek("BRJ1")) .And. BAF->(FieldPos("BAF_SEQIMP")) > 0
	            BRJ->(DbSetOrder(1))
	            If  BRJ->(msSeek(xFilial("BRJ")+BAF->BAF_SEQIMP))
			        Do While ! BRJ->(Eof()) .And. BRJ->(BRJ_FILIAL+BRJ_CODIGO) == xFilial("BRJ")+BAF->BAF_SEQIMP
	    	    	 	If BRJ->BRJ_REGPRI == "1" .And. BRJ->BRJ_STATUS == "2" //Registro Principal e Status "Faturado"
		            	    SE1->(DbSetOrder(1))
	                		If  SE1->(msSeek(xFilial("SE1")+BRJ->(BRJ_PREFIX+BRJ_NUMTIT+BRJ_PARCEL+BRJ_TIPTIT)))
	                   			//[1] - Contabilizado (.T./.F.)
					            //[2] - Movimentado (.T./.F.)
					            //[3] - Baixado por cancelamento (.T./.F.)
					            //[4] - Ultimo titulo do prefixo (.T./.F.)
					            //[5] - Cliente controla sequencia de titulos (.T./.F.)
	                		
	                		    aRet := PLSA090AE1(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_CLIENTE,SE1->E1_LOJA)    
	                		    
	                		    If !aRet[1] .and. !aRet[2] .and. (! aRet[5] .or. aRet[4])                		        	
                		        	P629ExcE1(.T.)
		    	    	  		Else 
	    							SE1->(RecLock("SE1",.F.))
		    						SE1->E1_HIST := "Exclusao contestacao"
			    					SE1->(MsUnLock())
				    				PL627BXCAN(.F.)//baixa por cancelamento
	    						Endif  
	    					EndIf			
							 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		    				 //³ Exclui novos titulos de NDC                                              ³
						     //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			               	If lFieldNDC .And. SE1->(msSeek(xFilial("SE1")+BRJ->(BRJ_PRENDC+BRJ_NUMNDC+BRJ_PARNDC+BRJ_TIPNDC)))
		                   			//[1] - Contabilizado (.T./.F.)
						            //[2] - Movimentado (.T./.F.)
						            //[3] - Baixado por cancelamento (.T./.F.)
						            //[4] - Ultimo titulo do prefixo (.T./.F.)
						            //[5] - Cliente controla sequencia de titulos (.T./.F.)
		                		
		                	    aRet := PLSA090AE1(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_CLIENTE,SE1->E1_LOJA)
		                		    
	                		    If !aRet[1] .and. !aRet[2] .and. (! aRet[5] .or. aRet[4])                		        	
	                		       	P629ExcE1(.T.)
			    	    		Else 
		    						SE1->(RecLock("SE1",.F.))
			    					SE1->E1_HIST := "Exclusao contestacao"
				    				SE1->(MsUnLock())
					    			PL627BXCAN(.F.)//baixa por cancelamento
		    					Endif
			         		Endif 							
		                BRJ->(RecLock("BRJ",.F.))
    	        		    BRJ->BRJ_STATUS := "1"
        		    	    BRJ->BRJ_PREFIX := ""
    	    	    	    BRJ->BRJ_NUMTIT := ""
	        	    	    BRJ->BRJ_PARCEL := ""
	        	    	    BRJ->BRJ_TIPTIT := ""
		        	   		If BRJ->( FieldPos("BRJ_PRESE2") ) > 0 .And. BRJ->( FieldPos("BRJ_NUMSE2") ) > 0 .And. ;
								BRJ->( FieldPos("BRJ_PARSE2") ) > 0 .And. 	BRJ->( FieldPos("BRJ_TIPSE2") ) > 0
								BRJ->BRJ_PRESE2 := ""
	    	    	    	    BRJ->BRJ_NUMSE2 := ""
		        	    	    BRJ->BRJ_PARSE2 := ""
		        	    	    BRJ->BRJ_TIPSE2 := "" 
		        	    	Endif 
	        	    	    If BRJ->( FieldPos("BRJ_PREE2N") ) > 0 .And. BRJ->( FieldPos("BRJ_NUME2N") ) > 0 .And. ;
								BRJ->( FieldPos("BRJ_PARE2N") ) > 0 .And. BRJ->( FieldPos("BRJ_TIPE2N") ) > 0 .And. ;   
							 	BRJ->( FieldPos("BRJ_PRENDC") ) > 0 .And. BRJ->( FieldPos("BRJ_NUMNDC") ) > 0 .And. ;
							    BRJ->( FieldPos("BRJ_PARNDC") ) > 0 .And. BRJ->( FieldPos("BRJ_TIPNDC") ) > 0 
							    	
								BRJ->BRJ_PREE2N := ""
			    	    	   	BRJ->BRJ_NUME2N := ""
				        	   	BRJ->BRJ_PARE2N := ""
				        	   	BRJ->BRJ_TIPE2N := ""        
				        	   	BRJ->BRJ_PRENDC := ""
			    	    	   	BRJ->BRJ_NUMNDC := ""
				        	   	BRJ->BRJ_PARNDC := ""
				        	   	BRJ->BRJ_TIPNDC := ""  
							EndIf
		    	   			BRJ->(MsUnLock())
		           		EndIf
		           		BRJ->(DbSkip())
		            EndDo
	            Endif   
	        Endif        
        	cHistor := "   BRJ: " + SE2->E2_ANOBASE+SE2->E2_MESBASE+"12" + STR0068 + time() //"   Fim exclusao BRJ-Lancamentos de Contestacao: "
	        nSeq += 1
    	    PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	    Endif
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Executa funcao que atualiza dados nos movimentos limpando o lote...      ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    MsProcTxt(STR0071) //"Atualizando movimentacao ..."
		 ProcessMessages()    
	    PLSATUVINP(BAF->BAF_NUMLOT,BAF->BAF_CODOPE,BAF->BAF_CODOPE,nil,nil,;
	               nil,nil,nil,nil,nil,nil,cCodRDA,BAF->BAF_ANOLOT,BAF->BAF_MESLOT,"2",;
	               "",nil,nil,nil,nil,nil,nil,nil,dDataPagto)       
	    cHistor := STR0065 + SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA) + STR0061 + time() //"   Titulo: "###"   Fim da limpeza da movimentacao: "
	    nSeq += 1
	    PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Exclui memoria de calculo                                                ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    PLSHISDEL("PLSMPAG ",cCodInt+cAnoLot+cMesLot+cLote+cCodRda)
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ exclusao do arquivo B15 - BASES INSS PAGAMENTOS RDA'S - SEFIP            ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    MsProcTxt(STR0122)
		 ProcessMessages()    
	    B15->(DbSetOrder(1))
	    If B15->(MsSeek(xFilial("B15")+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)+cCodRDA))
	       Do While ! B15->(Eof()) .And. B15->(B15_FILIAL+B15_OPERDA+B15_ANOLOT+B15_MESLOT+B15_NUMLOT+B15_CODRDA) == ;
	                                     xFilial("B15")+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)+cCodRDA
	          B15->(RecLock("B15",.F.))
	          B15->(DbDelete())
	          B15->(MsUnLock())
	          B15->(DbSkip())
	       Enddo
	    EndIf
	    cHistor := STR0123 + time()
	    nSeq += 1
	    PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ exclusao do arquivo com a composicao do pagamento...                     ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MsProcTxt(STR0074) //"Excluindo composicao do pagamento (BMR) ..."
		ProcessMessages()    
	    // Indice 3: BMR_FILIAL+BMR_OPERDA+BMR_CODRDA+BMR_OPELOT+BMR_ANOLOT+BMR_MESLOT+BMR_NUMLOT
	    BMR->(DbSetOrder(3))
	    If BMR->(MsSeek(xFilial("BMR")+BAF->BAF_CODOPE+cCodRDA+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)))
	       While ! BMR->(Eof()) .And. ;
	             BMR->(BMR_FILIAL+BMR_OPERDA+BMR_CODRDA+BMR_OPELOT+BMR_ANOLOT+BMR_MESLOT+BMR_NUMLOT) == ;
	             xFilial("BMR")+BAF->BAF_CODOPE+cCodRDA+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)
	             BMR->(RecLock("BMR",.F.))
	             BMR->(DbDelete())
	             BMR->(MsUnLock())
	             BMR->(DbSkip())
	       Enddo
	    EndIf
	    cHistor := STR0075 + time() // "   Fim exclusao B15-Bases INSS Pagtos RDAs - SEFIP: "
	    nSeq += 1
	    PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	    
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ exclusao do arquivo com a composicao do pagamento...                     ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    // Indice 1: BMS_FILIAL+BMS_OPERDA+BMS_CODRDA+BMS_OPELOT+BMS_ANOLOT+BMS_MESLOT+BMS_NUMLOT+BMS_CODLAN+BMS_CODPLA+BMS_CC
	    MsProcTxt(STR0076) // "Excluindo composicao do pagamento (BMS) ..."
		ProcessMessages()    
	    BMS->(DbSetOrder(1))
	    If BMS->(MsSeek(xFilial("BMS")+BAF->BAF_CODOPE+cCodRDA+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)))
	       While ! BMS->(Eof()) .And. ;
	             BMS->(BMS_FILIAL+BMS_OPERDA+BMS_CODRDA+BMS_OPELOT+BMS_ANOLOT+BMS_MESLOT+BMS_NUMLOT) == ;
	             xFilial("BMS")+BAF->BAF_CODOPE+cCodRDA+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)
	             BMS->(RecLock("BMS",.F.))
	             BMS->(DbDelete())
	             BMS->(MsUnLock())
	             BMS->(DbSkip())
	       Enddo
	    EndIf 
	    cHistor := STR0077 + time() // "   Fim exclusao BMS-Resumo Composicao Pagamento: "
	    nSeq += 1
	    PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Grava historico de processamento                                         ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		 cHistor := STR0078 + BAF->BAF_ANOLOT + BAF->BAF_MESLOT + BAF->BAF_NUMLOT + STR0058 + cHorIni + STR0079 + time() //"   Fim da exclusao - Lote: "###"   Inicio: "###"   Fim: "
	    nSeq += 1
	    PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	EndIf
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ BOPS 113091 - Permite excluir os lancamentos de debito/credito gerados   ³
    //³               pelo ponto de entrada PLSPAG01.                            ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  ExistBlock("PL470EXC")
		ExecBlock("PL470EXC",.F.,.F.,{cCodRda,cAnoLot,cMesLot})
	Endif

	End Transaction

Next

Begin Transaction

If lExclSE2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Trata a exclusao das criticas...                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsProcTxt(STR0072) // "Excluindo criticas (BEM) ..."
	ProcessMessages()    
	For nInd := 1 To Len(aVetBEM)
	    BEM->(DbGoTo(aVetBEM[nInd]))
	    PLSATUVINP(BAF->BAF_NUMLOT,BAF->BAF_CODOPE,BAF->BAF_CODOPE,nil,nil,nil,nil,nil,;
	    			nil,nil,nil,BEM->BEM_CODRDA,BAF->BAF_ANOLOT,BAF->BAF_MESLOT,"2",;
	                "",nil,nil,nil,nil,nil,nil,nil,dDataPagto) 
	    BEM->(RecLock("BEM",.F.))
	    BEM->(DbDelete())
	    BEM->(MsUnLock())           
	Next
	cHistor := STR0073 + time() // "   Fim exclusao BEM-Criticas: "
	nSeq += 1
	PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ exclusao do arquivo com a composicao do pagamento...                     ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    // Indice 1: BMS_FILIAL+BMS_OPELOT+BMS_ANOLOT+BMS_MESLOT+BMS_NUMLOT
    MsProcTxt(STR0076) // "Excluindo composicao do pagamento (BMS) ..."
	ProcessMessages()    
    BMS->(DbSetOrder(2))
    If BMS->(MsSeek(xFilial("BMS")+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)))
		While ! BMS->(Eof()) .And. ;
			BMS->(BMS_FILIAL+BMS_OPELOT+BMS_ANOLOT+BMS_MESLOT+BMS_NUMLOT) == xFilial("BMS")+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)
			
			BMS->(RecLock("BMS",.F.))
			BMS->(DbDelete())
			BMS->(MsUnLock())
			BMS->(DbSkip())

		Enddo
	EndIf 
    cHistor := STR0077 + time() // "   Fim exclusao BMS-Resumo Composicao Pagamento: "
    nSeq += 1
    PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava historico de processamento                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cHistor := STR0078 + BAF->BAF_ANOLOT + BAF->BAF_MESLOT + BAF->BAF_NUMLOT + STR0058 + cHorIni + STR0079 + time() // "   Fim da exclusao - Lote: " ## "   Inicio: " ## "   Fim: "
	nSeq += 1
	PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ exclusao do cabecalho do lote de pagamento                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//Carrega valores chave do lote antes da exclusao da BAF
		aPL470LEX := {BAF->BAF_CODOPE, BAF->BAF_ANOLOT, BAF->BAF_MESLOT, BAF->BAF_NUMLOT}
	BAF->(RecLock("BAF",.F.))
	BAF->(DbDelete())
	BAF->(MsUnLock())   
	
	MsProcTxt("Excluindo Lancamentos (BGQ) ...") 
	ProcessMessages()    
	For nInd := 1 To Len(aVetBGQ)
	    BGQ->(DbGoTo(aVetBGQ[nInd]))
	    PLSATUVINP(BAF->BAF_NUMLOT,BAF->BAF_CODOPE,BAF->BAF_CODOPE,nil,nil,nil,nil,nil,;
	    			nil,nil,nil,BEM->BEM_CODRDA,BAF->BAF_ANOLOT,BAF->BAF_MESLOT,"2",;
	                "",nil,nil,nil,nil,nil,nil,nil,dDataPagto)    
	      
	Next
	
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ ajusta valor do lote de pagamento                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  BAF->BAF_VLRBRU > 0
	    BAF->(RecLock("BAF",.F.))
	    BAF->BAF_VLRBRU -= nVlrExc
		BAF->BAF_VLRLIQ := IIf( BAF->(BAF_VLRBRU-BAF_VLRIR)<0, 0, BAF->(BAF_VLRBRU-BAF_VLRIR) )		//iif(nValLiqAcu>=0,nValLiqAcu,0)
	    BAF->BAF_RDAPAG := IIf( BAF->BAF_RDAPAG - nRDAExc>=0, BAF->BAF_RDAPAG - nRDAExc, 0 ) 
	    BAF->(MsUnLock())
	Endif
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ As informações Pertinentes ao Lote de Pagamento não Foram especificadas      ³
//³ e ao realizar a exclusão do Lote não estava alterando o Status da guia     ³
//³ Permanecendo a guia sempre como Faturada						     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

IF Len(aVetSE2)==0 .and. len(aVetBGQ)==0 .and. len(aVetBEM)==0 .and. len(aVetSC7)==0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa funcao que atualiza dados nos movimentos limpando o lote...      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsProcTxt(STR0071) //"Atualizando movimentacao ..."
	ProcessMessages()
	PLSATUVINP(BAF->BAF_NUMLOT,BAF->BAF_CODOPE,BAF->BAF_CODOPE,nil,nil,nil,nil,nil,;
				nil,nil,nil,BEM->BEM_CODRDA,BAF->BAF_ANOLOT,BAF->BAF_MESLOT,"2",;
				"",nil,nil,nil,nil,nil,nil,nil,dDataPagto)
	
	
	cHistor := STR0065 + SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA) + STR0061 + time() //"   Titulo: "###"   Fim da limpeza da movimentacao: "
	nSeq += 1
	PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava historico de processamento                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cHistor := STR0078 + BAF->BAF_ANOLOT + BAF->BAF_MESLOT + BAF->BAF_NUMLOT + STR0058 + cHorIni + STR0079 + time() // "   Fim da exclusao - Lote: " ## "   Inicio: " ## "   Fim: "
	nSeq += 1
	PLSHISGRV(cIdeRot,cCodCha,strzero(nSeq,4),cHistor)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza transacao...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
End Transaction

//Chamada do ponto de entrada apos a transacao e antes de finalizar a funcao
If !Empty(aPL470LEX) .And. ExistBlock("PL470LEX")
	ExecBlock("PL470LEX",.F.,.F.,aPL470LEX)
Endif

Return()
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA470PEX ³ Autor ³ Tulio Cesar       ³ Data ³ 31.08.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se pode ser excluido o lote. se nao ha baixa      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA470PEx(cTipo)
LOCAL nI				:= 0
LOCAL lPode    		:= .T.
LOCAL aTitulos 		:= {}
LOCAL lPodeCont 		:= .T.
LOCAL aTitCont  		:= {}
LOCAL aTitCri			:= {}
LOCAL aEstorno		:= {}
LOCAL lConfirm		:= .f.
LOCAL lBaixaMA		:= .f.

if cTipo == "SE2"
	
	SE2->(DBOrderNickName('LOTEPLS'))
	
	if SE2->(MsSeek(xFilial("SE2")+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)))
		While !SE2->(Eof()) .And. SE2->(E2_FILIAL+E2_PLOPELT+E2_PLLOTE) == xFilial("SE2")+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)
	      
			if SE2->E2_VALOR <> SE2->E2_SALDO
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				//³ Verifica se teve baixa manual ou automatica
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				aBaixaSE5	:= {}
				Sel080Baixa("VL /BA /CP /",SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,0,.f.,SE2->E2_FORNECE,SE2->E2_LOJA,.f.,.f.,.f.,0,.f.,.t.)
		      
		      lBaixaMA := .f.
	   	   		if len(aBaixaSE5) > 0
			   		for nI:=1 to len(aBaixaSE5) 
			      		if SE5->(msSeek(xFilial("SE5")+aBaixaSE5[nI,21]+aBaixaSE5[nI,1]+aBaixaSE5[nI,2]+aBaixaSE5[nI,3]+aBaixaSE5[nI,4]+DToS(aBaixaSE5[nI,7])+aBaixaSE5[nI,5]+aBaixaSE5[nI,6]+aBaixaSE5[nI,9])) .and. empty(SE5->E5_DOCUMEN)
		      				lBaixaMA := .t.
		      				exit
			      		endIf
			      	next	
			   endIf
		      		
				if lPode
					lPode := .F.
				endif
				
				if SE2->E2_TIPO <> 'NDF' 
					aadd(aEstorno,{SE2->E2_TIPO,SE2->(recno()),'',0,'',0})
				else	
					nPos := len(aEstorno)
					if nPos>0 .and. empty(aEstorno[nPos,3])
						aEstorno[nPos,3] 	:= SE2->E2_TIPO
						aEstorno[nPos,4]	:= SE2->(recno())
						aEstorno[nPos,5]	:= {SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)+space(TamSX3("E5_DOCUMEN")[1]-len(SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)))}
						aEstorno[nPos,6] 	:= SE2->E2_VALOR
					else
						aAdd(aTitCri,{SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,SE2->E2_NOMFOR})
						lBaixaMA := .f.	
					endIf	
				endIf
				
				if lBaixaMA
					aAdd(aTitCri,{SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,SE2->E2_NOMFOR})
				else
					aAdd(aTitulos,{SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,SE2->E2_NOMFOR})
				endIf
			endIf
	                  
			SE2->(dbSkip())
		endDo
	endIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Verifica a presenca de NDF pois o titulo sofreu baixa e confirma a compensação
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	if len(aTitCri)>0
		aTitulos := aClone(aTitCri)
	else
		lConfirm := msgYesNo('Confirmar o estorno da compensação dos titulos?')
		if lConfirm 	
			aTitulos 	:= {} 
			lPode		:= .t.
		endIf	
	endIf		
endIf

return({lPode,aTitulos,lPodeCont,aTitCont,lConfirm,aEstorno})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ PLSA470EXC ³ Autor ³ Tulio Cesar       ³ Data ³ 09.02.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Excluir um ou mais titulos gerados.                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA470EXC(cAlias,nReg,nOpc,cFilSC7)
local nI		:= 0
Local nVez		:= 0
LOCAL aDados    := {}
LOCAL aDadosNDF := {}
LOCAL nOrdSE2Esp:= GetNewPar("MV_PLSOSE2",11)
LOCAL aPos		:= 0
LOCAL nPos  	:= 0
LOCAL nPos2 	:= 0
LOCAL nPos3 	:= 0
LOCAL nPos4 	:= 0
LOCAL nQtd      := 0
local lConfirm	:= .f.
local lBaixaMA	:= .f.
Local lExNFPed	:= .F. //Indica se ja .T. existe ou nao .F. NF vinculada ao pedido e compra
Local lExisPed	:= .F. //Indica se tem encontrou pedido de compra
Local aTitulo   := {}
local aEstorno	:= {}
local aMatAux	:= {}
local aCabec	:= { 	{"Prefixo","@C",30},{"Numero","@C",30},;
					 		{"Parcela","@C",30},{"Tipo","@C",30},;
					 		{"Critica","@C",250} }
                                                                                                                           
Local aCdCores := {	{ 'BR_VERMELHO',STR0138 },; //"Título Baixado"
					{ 'BR_AMARELO', STR0139 },; //"Título Contabilizado"
					{ 'BR_VERDE',   STR0140 }}  //"Título/ Pedido de Compra Liberado para Exclusão"
						
Local aCores   := {	{ 'aDados[oCritica:nAt, 6] <> aDados[oCritica:nAt, 14]',	aCdCores[1,1] },;
					{ 'aDados[oCritica:nAt, 19] == "S"',						aCdCores[2,1] },;
					{ 'aDados[oCritica:nAt, 6] == aDados[oCritica:nAt, 14]',	aCdCores[3,1] }}
						
Local aLegenda  		:= { cCadastro, "Status" } 
Local dDataPagto		:= IIF(BAF->(FieldPos("BAF_DATPAG")) >0 ,BAF->BAF_DATPAG,ctod(""))
local cTipoSE2 		:= GETMV("MV_PLTIPE2")

Default cFilSC7 	:= PADR(xFilial('SC7'),SC7->(FWSizeFilial()))

private aBaixaSE5	:= {}

cTipoSE2 := eval({|| &cTipoSE2 })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Leitura dos titulos a pagar...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SE2->(DbSetOrder(nOrdSE2Esp))
BAU->(DbSetOrder(1))
if  SE2->(MsSeek(xFilial("SE2")+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)))
    while !SE2->(Eof()) .and. SE2->(E2_FILIAL+E2_PLOPELT+E2_PLLOTE) = xFilial("SE2")+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)
		
		if empty(SE2->E2_TITPAI)
			aadd(aMatAux,{SE2->E2_CODRDA,SE2->E2_TIPO,SE2->(Recno()),SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)+space(TamSX3("E5_DOCUMEN")[1]-len(SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA))),SE2->E2_VALOR})
		endIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ verifica se teve baixa manual
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		aBaixaSE5	:= {}
		Sel080Baixa("VL /BA /CP /",SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,0,.f.,SE2->E2_FORNECE,SE2->E2_LOJA,.f.,.f.,.f.,0,.f.,.t.)

      lBaixaMA := .f.
	   if len(aBaixaSE5) > 0
	   		for nI:=1 to len(aBaixaSE5) 
	      		if SE5->(msSeek(xFilial("SE5")+aBaixaSE5[nI,21]+aBaixaSE5[nI,1]+aBaixaSE5[nI,2]+aBaixaSE5[nI,3]+aBaixaSE5[nI,4]+DToS(aBaixaSE5[nI,7])+aBaixaSE5[nI,5]+aBaixaSE5[nI,6]+aBaixaSE5[nI,9])) .and. empty(SE5->E5_DOCUMEN)
      				lBaixaMA := .t.
      				exit
      			endIf
	      	next	
	   endIf
	   
	   		nQtd++
         	BAU->(MsSeek(xFilial("BAU")+SE2->E2_CODRDA))

		// Incluído condição para permitir exclusão de lote com NDF somente 				
		If empty(SE2->E2_TITPAI) .and. AllTrim(SE2->E2_TIPO) <> 'NDF' .or.;
			( AllTrim(SE2->E2_TIPO) == 'NDF' .and. SE2->E2_SALDO > 0 )	
         	aadd(aDados,{"Titulo",;//01
         				 SE2->E2_CODRDA,;//02
                         BAU->BAU_NOME,;//03
                         SE2->(E2_PREFIXO+" "+E2_NUM+" "+E2_PARCELA+" "+E2_TIPO),;//04
                         SE2->E2_VENCTO,;//05
                         SE2->E2_VALOR,;//06
                         SE2->E2_IRRF,;//07
                         SE2->E2_INSS,;//08
                         SE2->E2_ISS,;//09
                         0,;//10
                         SE2->E2_VRETPIS,;//11
                         SE2->E2_VRETCOF,;//12
                         SE2->E2_VRETCSL,;//13
                         SE2->E2_SALDO,;//14
                         SE2->(E2_FORNECE+" "+E2_LOJA),;//15
                         SE2->E2_NOMFOR,;//16
                         SE2->E2_NATUREZ,;//17
                         STR0081,; //"Financeiro"-18
                         SE2->E2_LA,;//19
                         "2",;//20
                         SE2->(Recno()),;//21
                         .f.,;//22
                         SE2->(E2_PREFIXO+E2_NUM)})//23
		EndIf
		If allTrim(SE2->E2_TIPO) == 'NDF' 
         	aadd(aDadosNDF,{"Titulo",;//01	
         					SE2->E2_CODRDA,;//02
                         BAU->BAU_NOME,;//03
                         SE2->(E2_PREFIXO+" "+E2_NUM+" "+E2_PARCELA+" "+E2_TIPO),;//04
                         SE2->E2_VENCTO,;//05
                         SE2->E2_VALOR,;//06
                         SE2->E2_IRRF,;//07
                         SE2->E2_INSS,;//08
                         SE2->E2_ISS,;//09
                         0,;//10
                         SE2->E2_VRETPIS,;//11
                         SE2->E2_VRETCOF,;//12
                         SE2->E2_VRETCSL,;//13
                         SE2->E2_SALDO,;//14
                         SE2->(E2_FORNECE+" "+E2_LOJA),;//15
                         SE2->E2_NOMFOR,;//16
                         SE2->E2_NATUREZ,;//17
                         STR0081,; //"Financeiro"-18
                         SE2->E2_LA,;//19
                         "2",;//20
                         SE2->(Recno()),;//21
                         .f.,;//22
                         SE2->(E2_PREFIXO+E2_NUM)})//23
      endIf
       
      If lBaixaMA
			if (nPos2 := ascan(aDados,{|x| x[23] == SE2->(E2_PREFIXO+E2_NUM)})) > 0
			 	aDados[nPos2, 22] := lBaixaMA
			endIf
	  endIf
			                         
    SE2->(DbSkip())
    endDo
endIf 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pedidos de compra..                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SC7->(DBOrderNickName("LOTEPLS")) //C7_FILIAL+C7_LOTPLS+C7_CODRDA                                                                                                                                   
If SC7->(dbSeek(cFilSC7+BAF->(BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)))
	
	lExisPed := .T.
	If SC7->C7_ENCER == 'E'//Pedido de Compra encerrado - ja existe NF
		lExNFPed := .T.
	EndIf

	while !SC7->(Eof()) .and. SC7->(C7_FILIAL+C7_LOTPLS) = cFilSC7+BAF->(BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)
		nQtd++
     	BAU->(MsSeek(xFilial("BAU")+SC7->C7_CODRDA))

     	aadd(aDados,{"Pedido",;//01 
     				SC7->C7_CODRDA,;//02
                     BAU->BAU_NOME,;//03
                     SC7->(C7_NUM+" "+C7_ITEM+" "+C7_SEQUEN),;//04                                                                                                                           
                     SC7->C7_DATPRF,;//05
                     SC7->C7_TOTAL,;//06
                     SC7->C7_VALIR,;//07
                     SC7->C7_VALINS,;//08
                     SC7->C7_VALISS,;//09
                     0,;//10
                     0,;//11
                     0,;//12
                     0,;//13
                     SC7->C7_TOTAL,;//14
                     SC7->(C7_FORNECE+" "+C7_LOJA),;//15
                     Posicione("SA2",1,xFilial("SA2")+BAU->(BAU_CODSA2+BAU_LOJSA2),"A2_NOME"),;//16
                     Posicione("SA2",1,xFilial("SA2")+BAU->(BAU_CODSA2+BAU_LOJSA2),"A2_NATUREZ"),;//17
                     STR0081,; //"Financeiro"-18
                     "",;//19
                     "2",;//20
                     SC7->(Recno()),;//21
                     .f.,;//22
                     SC7->(C7_NUM+C7_ITEM)})//23
		
		SC7->(DbSkip())
	endDo
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ fOLHA..       			                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SRC->(DbSetOrder(16))                                                                                                                                    
If SRC->(SRC->(DbSeek(xFilial('SRC')+(cFilSC7+Space(12-Len(cFilSC7))+BAF->(BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)),.F.)))
	nQtd++
	while !SRC->(Eof()) .and. SRC->(RC_FILIAL+RC_LOTPLS) = cFilSC7+BAF->(BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)
		
     	BAU->(MsSeek(xFilial("BAU")+SRC->RC_CODRDA))

     	aadd(aDados,{"Folha",;//01 
     				 SRC->RC_CODRDA,;//02
                     BAU->BAU_NOME,;//03
                     SRC->(RC_MAT+" "+RC_PD),;//04                                                                                                                           
                     SRC->RC_DATA,;//05
                     SRC->RC_VALOR,;//06
                     0,;//07
                     0,;//08
                     0,;//09
                     0,;//10
                     0,;//11
                     0,;//12
                     0,;//13
                     SRC->(RC_VALOR),;//14
                     SRC->(RC_CODRDA),;//15
                     Posicione("SA2",1,xFilial("SA2")+BAU->(BAU_CODSA2+BAU_LOJSA2),"A2_NOME"),;//16
                     Posicione("SA2",1,xFilial("SA2")+BAU->(BAU_CODSA2+BAU_LOJSA2),"A2_NATUREZ"),;//17
                     "Folha",; //"Financeiro"-18
                     "",;//19
                     "2",;//20
                     SRC->(Recno()),;//21
                     .f.,;//22
                     SRC->(RC_LOTPLS)})//23
                     
                     nQtd++
		
		SRC->(DbSkip())
	endDo
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe dados do lote de pagamento...                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nQtd > 1 .Or. lExisPed) .And. !lExNFPed

       aDados := ASort(aDados,,, { |x,y| x[2] < y[2] })

       aPos := PLSCRIGEN(aDados,{{"Tipo"     		,"@C"  , 30} ,;	
       						   {"RDA"       		,"@C"  , 30} ,;
                               {STR0082     		,"@C"  ,100} ,; //"Nome da RDA"
                               {STR0083      		,"@C"  , 55} ,; //"Numero"  
                               {STR0084      		,"@D"  , 35} ,; //"Data"
                               {STR0085             ,pMoeda, 30} ,; //"Valor"
                               {"IRRF"              ,pMoeda, 30} ,;
                               {"INSS PF"           ,pMoeda, 30} ,;
                               {"INSS PJ"           ,pMoeda, 30} ,;
                               {"INSS PJ Ent. Fil." ,pMoeda, 50} ,;
                               {"PIS"               ,pMoeda, 30} ,;
                               {"COFINS"            ,pMoeda, 30} ,;
                               {"CSL"               ,pMoeda, 30} ,;
                               {STR0086    ,pMoeda, 50} ,; //"Valor Liquido."
                               {STR0044        ,"@C"           , 36} ,; //"Fornecedor"
                               {STR0045   ,"@C"           , 80} ,; //"Nome Fornecedor"
                               {STR0087          ,"@C"           , 36} ,; //"Natureza"
                               {STR0088,"@C"           , 70},; //"Local de Pagamento"
                               {"LA","@C"           , 15} },; //"Contabilizado"
                               STR0089,.F.,; // "Excluir um Titulo/ Pedido de Compra dentro de um Lote de Pagamento"
                               STR0090,2,,,,,,,,,,,,,,aCores,aCdCores,aLegenda) //"Seleciona o pagamento que devera ser excluido e clique no botao ok"
                                   
       If aPos[1]
          nPos := aPos[2]
          
          If nPos > 0
	         	If aDados[nPos, 1] <> "Pedido"	         	
		         	If aDados[nPos, 6] <> aDados[nPos, 14] .and. !aDados[nPos, 22]
		         		lConfirm := msgYesNo(STR0158)//"Confirmar o estorno da compensação do titulo?"
					endif	
					If aDados[nPos, 6] <> aDados[nPos, 14] .and. !lConfirm
			           	MsgStop(STR0136) //"O título selecionado não poderá ser excluído pois já sofreu baixa."
	          	 	elseIf aDados[nPos, 19] == "S"
	          	 		MsgStop(STR0137) //"O título selecionado não poderá ser excluído pois já foi contabilizado."
	          	 	elseIf 	BAF->(FieldPos("BAF_SEQIMP")) > 0 .and. ! Empty(BAF->BAF_SEQIMP) .and. BRJ->(MsSeek(xFilial("BRJ")+BAF->BAF_SEQIMP)) .and. BRJ->( FieldPos("BRJ_PRESE2") ) > 0 .and.;
						 		BRJ->( FieldPos("BRJ_NUMSE2") ) > 0 .and. BRJ->( FieldPos("BRJ_PARSE2") ) > 0 .and. BRJ->( FieldPos("BRJ_TIPSE2") ) > 0 .and. BRJ->(BRJ_PRESE2)+" "+Alltrim(BRJ->BRJ_NUMSE2)+BRJ->BRJ_PARSE2+"  "+ BRJ->BRJ_TIPSE2== aDados[nPos, 4] //verifica se é titulo de contestação
		
						 	If !Empty(BRJ->BRJ_NIV550) .And. BRJ->BRJ_NIV550 > "1"
						 		If !Empty(BRJ->BRJ_NUMTIT)
						 			aAdd(aCriticas, {BRJ->BRJ_PREFIX,BRJ->BRJ_NUMTIT,BRJ->BRJ_PARCEL,BRJ->BRJ_TIPTIT,STR0171})//Titulo com processamento no AJIUS.
						 		Else
						 			aAdd(aCriticas, {BRJ->BRJ_PRESE2,BRJ->BRJ_NUMSE2,BRJ->BRJ_PARSE2,BRJ->BRJ_TIPSE2,STR0171})//Titulo com processamento no AJIUS.
						 		EndIf
						 	EndIf
		
						 	SE1->(DbSetOrder(1))
							If SE1->(MsSeek(xFilial("SE1")+BRJ->BRJ_PREFIX+Alltrim(BRJ->BRJ_NUMTIT)+BRJ->(BRJ_PARCEL+BRJ_TIPTIT))) .and. SE1->E1_SITUACA <> '0'
								aadd(aTitulo, {SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,STR0143})  //"Titulo transferido para banco."
			   					PLSCRIGEN(aTitulo,aCabec, STR0144,NIL,NIL,NIL,NIL, NIL,NIL,"G",220) //"Verificacao de integridade."
							endif
							
							If BRJ->( FieldPos("BRJ_PRENDC") ) > 0 .And. BRJ->( FieldPos("BRJ_NUMNDC") ) > 0 .And. BRJ->( FieldPos("BRJ_PARNDC") ) > 0 .And. BRJ->( FieldPos("BRJ_TIPNDC") ) > 0 .And. SE1->(MsSeek(xFilial("SE1")+BRJ->BRJ_PREFIX+Alltrim(BRJ->BRJ_NUMTIT)+BRJ->(BRJ_PARCEL+BRJ_TIPTIT))) .And. SE1->E1_SITUACA <> '0'
								aadd(aTitulo, {SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,STR0143})  //"Titulo transferido para banco."
			   					PLSCRIGEN(aTitulo,aCabec, STR0144,NIL,NIL,NIL,NIL, NIL,NIL,"G",220) //"Verificacao de integridade."
							endif
	      			else
		          		 //"Confirma a exclusao deste calculo ?"
		          		 //"   Codigo RDA: "
		          		 //"   Nome RDA..: "
			             if msgYesNo(STR0091 + chr(13) + chr(13) + STR0092 + AllTrim(aDados[nPos,2]) + chr(13) +  STR0093 + AllTrim(aDados[nPos,3]))  
									
								if lConfirm	
									if len(aMatAux)>0
										aMatAux := asort(aMatAux,,, { |x,y| x[1]+x[2] < y[1]+y[2] })
										nPos2 	 := ascan(aMatAux,{|x| x[1] == aDados[nPos,2]})
											
										if nPos2>0
											
											nPos4 := ascan(aDadosNDF,{|x| x[1] == aDados[nPos,2]})
												
											for nI:=nPos2 to len(aMatAux)
												if aMatAux[nI,1] == aDados[nPos,2]
													if allTrim(aMatAux[nI,2]) <> 'NDF' 
														aadd(aEstorno,{aMatAux[nI,2],aMatAux[nI,3],'',0,'',0})
													else
														nPos3 := len(aEstorno)
														aEstorno[nPos3,3]	:= aMatAux[nI,2]
														aEstorno[nPos3,4]	:= aMatAux[nI,3]
														aEstorno[nPos3,5]	:= {aMatAux[nI,4]}
														aEstorno[nPos3,6]	:= aMatAux[nI,5]
													endIf
												else
													exit		
												endIf
											next
										endif	
									endIf                              
											
									for nI:=1 to len(aEstorno)		
										MaIntBxCP(2,{aEstorno[nI,2]},,{aEstorno[nI,4]},,{.f.,.f.,.f.,.f.,.f.,.f.},,{aEstorno[nI,5]},,aEstorno[nI,6])
									next
								endIf	
				               	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			                  	//³ Ponto de entrada para avaliar a continuidade do processo                   ³
			                  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			                  	if ExistBlock("PLS470OK")
			                        lRet := ExecBLock("PLS470OK",.F.,.F.,{"ET",dDataBase})
			                        if !lRet
			                            return
			                        endIf
			                    endIf   
				
				                msAguarde( {|| iif(nPos4>0,PLSA470E01(aDadosNDF,nPos4,dDataPagto,.f.),nil),PLSA470E01(aDados,nPos,dDataPagto,.t.,iif(nPos4>0,aDadosNDF[nPos4,6],0)),  }, STR0094,"", .T.) //"Excluindo calculo ..."
						Endif                                                               
				 	EndIf
          		Else
          			// Exclusao Individual Pedido de Compra
          			//"Confirma a exclusao deste calculo ?"
		          		 //"   Codigo RDA: "
		          		 //"   Nome RDA..: "
			   		If msgYesNo(STR0091 + chr(13) + chr(13) + STR0092 + AllTrim(aDados[nPos,2]) + chr(13) +  STR0093 + AllTrim(aDados[nPos,3]))  
					    msAguarde( {|| PLSA470E01(aDados,nPos,dDataPagto,.T.,0)},STR0094,"",.T.) //"Excluindo calculo ..."
					Endif	
          		Endif
          Endif   
       Else
          msgAlert(STR0159) //"Nenhum Título ou Pedido de Compra foi selecionado, portanto não será excluído!"
       Endif                           
elseIf nQtd == 1
	If !lExNFPed
		msgStop(STR0096) //"Existe somente um pagamento feito. Utilize a rotina de exclusao"
	Else
		MsgStop(STR0170)//"O pedido de compra vinculado se encontra encerrado. Nao sera possivel realizar a exclusao."
	EndIf	
else
	If !lExNFPed
		Help("",1,"RECNO")//Nao existe registro para o arquivo em pauta
	Else
		MsgStop(STR0170)//"O pedido de compra vinculado se encontra encerrado. Nao sera possivel realizar a exclusao."
	EndIf
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ PLSA470E01 ³ Autor ³ Tulio Cesar       ³ Data ³ 09.02.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Excluir calculo selecionado                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA470E01(aDados,nPos,dDataPagto,lNdf,nVlrNDF)
LOCAL cInd
LOCAL cOrd
LOCAL cFor
LOCAL nPosVet                                                   
LOCAL lTipImp
LOCAL cCodRDa          
LOCAL cCodInt
LOCAL cAnoLot
LOCAL cMesLot
LOCAL cLote
LOCAL cIdeRot
LOCAL cCodCha
LOCAL cTipo
Local lExclDoc 	   := .T.
Local lFieldNDC    := BRJ->( FieldPos("BRJ_PRENDC") ) > 0 .And. BRJ->( FieldPos("BRJ_NUMNDC") ) > 0 .And. ;
				   	  BRJ->( FieldPos("BRJ_PARNDC") ) > 0 .And. 	BRJ->( FieldPos("BRJ_TIPNDC") ) > 0
Local lPedido      := aDados[nPos,1] == "Pedido"
Local lFolha       := aDados[nPos,1] == "Folha"
Local lAtuBAF      := .F.
Local xPrefixo 	   := ''
Local xNumero	   := ''
Local xParcela 	   := ''
Local nVlrBruExc	:= 0
Local nVlrIrExc		:= 0
	    
DEFAULT dDataPagto := cTod("")
default lNdf	   := .f.
default nVlrNDF	   := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava historico de processamento                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lPedido
	SC7->(DbGoTo(aDados[nPos,21]))
	cCodRDA := SC7->C7_CODRDA
ElseIf lFolha
	SRC->(DbGoTo(aDados[nPos,21]))
	cCodRDA := SRC->RC_CODRDA
Else
	SE2->(DbGoTo(aDados[nPos,21]))
	cCodRDA := SE2->E2_CODRDA
Endif
cIdeRot := "PLSA470 "
cCodCha := BAF->BAF_CODOPE + BAF->BAF_ANOLOT + BAF->BAF_MESLOT + BAF->BAF_NUMLOT + dtos(date()) + time()
cHistor := STR0097 + cCodRda + STR0057 + dtoc(date()) + STR0098 + time() //"Exclusao Individual Pagto - RDA: "###"   Data: "###"   Hora: "
PLSHISGRV(cIdeRot,cCodCha,"0001",cHistor)
cHistor := STR0031 + PLSRtCdUsr() + " " + USRRETNAME(PLSRtCdUsr()) //"   Usuario: "
PLSHISGRV(cIdeRot,cCodCha,"0002",cHistor)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre a transacao...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Transaction
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lPedido
	SC7->(DbGoTo(aDados[nPos,21]))
	cCodRDA := SC7->C7_CODRDA
ElseIf lFolha
	SRC->(DbGoTo(aDados[nPos,21]))
	cCodRDA := SRC->RC_CODRDA
Else
	SE2->(DbGoTo(aDados[nPos,21]))
	cCodRDA := SE2->E2_CODRDA
Endif
cCodInt := BAF->BAF_CODOPE
cAnoLot := BAF->BAF_ANOLOT
cMesLot := BAF->BAF_MESLOT
cLote   := BAF->BAF_NUMLOT
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o titulo eh de impostos                                      ³
//³ Caso de calculo de impostos atraves da folha com varios pagamentp ref.   ³
//³ um ano/mes base                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if  BAU->BAU_CODIGO <> cCodRDA
    BAU->(DbSetOrder(1))
    BAU->(MsSeek(xFilial("BAU")+cCodRDA))
endif   
cTipo := GETMV("MV_PLTIPE2")
cTipo := Eval({|| &cTipo })

If !lPedido .AND. !lFolha

	If alltrim(SE2->E2_TIPO) == alltrim(cTipo) .or. (SE2->E2_TIPO == "NDF" .and. empty(SE2->E2_PARCELA))
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Excluir titulo gerado...                                                 ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		 MsProcTxt(STR0069) //"Excluindo contas a pagar (SE2) ..."
		 ProcessMessages()    
	    xPrefixo := SE2->E2_PREFIXO
	    xNumero	 := SE2->E2_NUM
	    xParcela := SE2->E2_PARCELA
	    xPlOpeLt := SE2->E2_PLOPELT
	    xPlLote := SE2->E2_PLLOTE
	    xCodRDA := SE2->E2_CODRDA
	    
	    If lExclDoc := PLCANCRE()[1]
		    BAU->(DbSetOrder(1))
		    MsProcTxt(STR0064) //"Excluindo debitos/creditos (BGQ) ..."
			 ProcessMessages()
			     
		    If  BAU->(msSeek(xFilial("BAU")+cCodRDA)) .And. BAU->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE")
		        BGQ->(DbSetOrder(7))
		        If  BGQ->(msSeek(xFilial("BGQ")+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO))) .And. BGQ->BGQ_LANAUT == '1' .And. Empty(BGQ->(BGQ_PREFIX+BGQ_NUMTIT+BGQ_PARCEL+BGQ_TIPTIT))
	  	            BGQ->(RecLock("BGQ",.F.))
		            BGQ->(DbDelete())
		            BGQ->(MsUnLock())           
		        Endif   
		    Endif
		    
		    xRecSE2 := SE2->(Recno())
		    //exclui a ndf se tiver
		    cSql := " SELECT R_E_C_N_O_ RECSE2 FROM "+RetSqlName("SE2")
		    cSql += " WHERE E2_FILIAL = '"+xFilial('SE2')+"' AND "
		    //estou me certificando que vai excluir o titulo do mesmo lote do RDA pois posso ter a mesma numeracao em outro tipo
		    cSql += " E2_PLOPELT = '" + xPlOpeLt + "' AND E2_PLLOTE = '" + xPlLote + "' AND E2_CODRDA = '" + xCodRDA + "' AND "
		    cSql += " E2_PREFIXO = '"+xPrefixo+"' AND "
		    cSql += " E2_NUM = '"+xNumero+"' AND "

		    cSql += " D_E_L_E_T_ <> '*' "
			cSQL := ChangeQuery(cSQL)
			dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TrbNdf",.F.,.T.)		    		    	
		    While !TrbNdf->(Eof())   	
		        SE2->(DbGoTo(TrbNdf->RECSE2))
		        SE2->(Reclock("SE2",.F.))
		        SE2->(DbDelete())
		        SE2->(MsUnlock())		              
		    	TrbNdf->(DbSkip())
		    Enddo
		    TrbNdf->(DbCloseArea())	    
		    
		    If xRecSE2 > 0
		    	SE2->(DbGoTo(xRecSE2))
		    Endif
		    If  PLSALIASEX("BRJ") .And. BAU->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE")
		    
		        MsProcTxt(STR0067) //"Excluindo lancamentos de contestacao (SE1/BRJ) ..."
				  ProcessMessages()    
	
		        SIX->(DbSetOrder(1))
		        If  SIX->(msSeek("BRJ1")) .And. BAF->(FieldPos("BAF_SEQIMP")) > 0
		            BRJ->(DbSetOrder(1))
		            If  BRJ->(msSeek(xFilial("BRJ")+BAF->BAF_SEQIMP))
				        Do While ! BRJ->(Eof()) .And. BRJ->(BRJ_FILIAL+BRJ_CODIGO) == xFilial("BRJ")+BAF->BAF_SEQIMP
								If BRJ->BRJ_REGPRI == "1" .And. BRJ->BRJ_STATUS == "2" //Registro Principal e Status "Faturado"
									SE1->(DbSetOrder(1))
									If  SE1->(msSeek(xFilial("SE1")+BRJ->(BRJ_PREFIX+BRJ_NUMTIT+BRJ_PARCEL+BRJ_TIPTIT)))
										SE1->(RecLock("SE1",.F.))
										SE1->(DbDelete())
										SE1->(MsUnLock())
									Endif
									If lFieldNDC .And. SE1->(msSeek(xFilial("SE1")+BRJ->(BRJ_PRENDC+BRJ_NUMNDC+BRJ_PARNDC+BRJ_TIPNDC)))
										SE1->(RecLock("SE1",.F.))
										SE1->(DbDelete())
										SE1->(MsUnLock())
									Endif
									BRJ->(RecLock("BRJ",.F.))
									BRJ->BRJ_STATUS := "1"
									BRJ->BRJ_PREFIX := ""
									BRJ->BRJ_NUMTIT := ""
									BRJ->BRJ_PARCEL := ""
									BRJ->BRJ_TIPTIT := ""
									If BRJ->( FieldPos("BRJ_PRESE2") ) > 0 .And. BRJ->( FieldPos("BRJ_NUMSE2") ) > 0 .And. ;
												BRJ->( FieldPos("BRJ_PARSE2") ) > 0 .And. 	BRJ->( FieldPos("BRJ_TIPSE2") ) > 0
										BRJ->BRJ_PRESE2 := ""
										BRJ->BRJ_NUMSE2 := ""
										BRJ->BRJ_PARSE2 := ""
										BRJ->BRJ_TIPSE2 := ""
									Endif
									BRJ->(MsUnLock())
								EndIf
								BRJ->(DbSkip())
				        EndDo
		            Endif   
		        Endif        
		    Endif   
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		    //³ Executa funcao que atualiza dados nos movimentos limpando o lote...      ³
		    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    MsProcTxt(STR0071) //"Atualizando movimentacao ..."
		    ProcessMessages()    
		    PLSATUVINP(BAF->BAF_NUMLOT,BAF->BAF_CODOPE,BAF->BAF_CODOPE,nil,nil,nil,nil,nil,;
		    			nil,nil,nil,aDados[nPos,2],BAF->BAF_ANOLOT,BAF->BAF_MESLOT,"2","",;
		    			nil,nil,nil,nil,nil,nil,nil,dDataPagto)       
		EndIf
	Else
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Atencao: falta tratar quando os impostos sao gerados junto do titulo     ³
	    //³          principal - AGS ??? 06/09/2005                                  ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    cCodRDA := SE2->E2_CODRDA
	    BAU->(DbSetOrder(1))
	    MsProcTxt(STR0100) // "Excluindo impostos do contas a pagar (SE2) ..."
		 ProcessMessages()
		     
	    For nPosVet := 1 to len(aDados)
			If  aDados[nPosVet,2] == cCodRda
				SE2->(DbGoTo(aDados[nPosVet,21]))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Excluir titulo gerado...                                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MsProcTxt(STR0069)
				ProcessMessages()
				If lExclDoc := PLCANCRE()[1]
					BAU->(DbSetOrder(1))
					MsProcTxt(STR0064)
					ProcessMessages()
					If  BAU->(msSeek(xFilial("BAU")+cCodRDA)) .And. BAU->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE")
						BGQ->(DbSetOrder(7))
						If  BGQ->(msSeek(xFilial("BGQ")+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO))) .And. BGQ->BGQ_LANAUT == '1' .And. Empty(BGQ->(BGQ_PREFIX+BGQ_NUMTIT+BGQ_PARCEL+BGQ_TIPTIT))
							BGQ->(RecLock("BGQ",.F.))
							BGQ->(DbDelete())
							BGQ->(MsUnLock())
						Endif
					Endif
					If  PLSALIASEX("BRJ") .And. BAU->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE")
						MsProcTxt(STR0067)
						ProcessMessages()
						SIX->(DbSetOrder(1))
						If  SIX->(msSeek("BRJ1")) .And. BAF->(FieldPos("BAF_SEQIMP")) > 0
							BRJ->(DbSetOrder(1))
							If  BRJ->(msSeek(xFilial("BRJ")+BAF->BAF_SEQIMP))
								Do While ! BRJ->(Eof()) .And. BRJ->(BRJ_FILIAL+BRJ_CODIGO) == xFilial("BRJ")+BAF->BAF_SEQIMP
									If BRJ->BRJ_REGPRI == "1" .And. BRJ->BRJ_STATUS == "2" //Registro Principal e Status "Faturado"
										SE1->(DbSetOrder(1))
										If  SE1->(msSeek(xFilial("SE1")+BRJ->(BRJ_PREFIX+BRJ_NUMTIT+BRJ_PARCEL+BRJ_TIPTIT)))
											SE1->(RecLock("SE1",.F.))
											SE1->(DbDelete())
											SE1->(MsUnLock())
										Endif
										If lFieldNDC .And. SE1->(msSeek(xFilial("SE1")+BRJ->(BRJ_PRENDC+BRJ_NUMNDC+BRJ_PARNDC+BRJ_TIPNDC)))
											SE1->(RecLock("SE1",.F.))
											SE1->(DbDelete())
											SE1->(MsUnLock())
										Endif
										BRJ->(RecLock("BRJ",.F.))
										BRJ->BRJ_STATUS := "1"
										BRJ->BRJ_PREFIX := ""
										BRJ->BRJ_NUMTIT := ""
										BRJ->BRJ_PARCEL := ""
										BRJ->BRJ_TIPTIT := ""
			
										If BRJ->( FieldPos("BRJ_PRESE2") ) > 0 .And. BRJ->( FieldPos("BRJ_NUMSE2") ) > 0 .And. ;
												BRJ->( FieldPos("BRJ_PARSE2") ) > 0 .And. 	BRJ->( FieldPos("BRJ_TIPSE2") ) > 0
											BRJ->BRJ_PRESE2 := ""
											BRJ->BRJ_NUMSE2 := ""
											BRJ->BRJ_PARSE2 := ""
											BRJ->BRJ_TIPSE2 := ""
										Endif
										BRJ->(MsUnLock())
									EndIf
									BRJ->(DbSkip())
								EndDo
							Endif
						Endif
					Endif
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Executa funcao que atualiza dados nos movimentos limpando o lote...      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					MsProcTxt(STR0071)
					ProcessMessages()
					PLSATUVINP(BAF->BAF_NUMLOT,BAF->BAF_CODOPE,BAF->BAF_CODOPE,nil,nil,nil,nil,nil,;
								nil,nil,nil,aDados[nPosVet,2],BAF->BAF_ANOLOT,BAF->BAF_MESLOT,"2","",;
								nil,nil,nil,nil,nil,nil,nil,dDataPagto)
				EndIf
			Endif
	    Next
	Endif      
ElseIf lFolha

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Excluir folha... 					                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsProcTxt("Excluindo Registro na Folha de Compra (SRC) ...") 
	ProcessMessages()
	
	lExclDoc:=.F.	    

    For nPosVet := 1 to len(aDados)
    	If  aDados[nPosVet,2] == cCodRda  .and. nPosVet == nPos 
    		SRC->(DbGoTo(aDados[nPosVet,21]))
    		lExclDoc:=.T.

    		SRC->(RecLock("SRC",.F.))
			SRC->(DbDelete())
			SRC->(MsUnLock())
				
    		
    	Endif	
	Next nPosVet
	    
	If lExclDoc 
	    BAU->(DbSetOrder(1))
	    MsProcTxt(STR0064) //"Excluindo debitos/creditos (BGQ) ..."
		ProcessMessages()
		     
	    If  BAU->(msSeek(xFilial("BAU")+cCodRDA)) .And. BAU->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE")
	        BGQ->(DbSetOrder(2))//BGQ_FILIAL, BGQ_CODIGO, BGQ_ANO, BGQ_MES, BGQ_CODOPE, BGQ_OPELOT, BGQ_NUMLOT
	        If BGQ->(msSeek(xFilial("BGQ")+BAU->BAU_CODIGO+Substr(SRC->RC_LOTPLS,1,6)+PlsIntPad()+PlsIntPad()+SRC->RC_LOTPLS)) .And. BGQ->BGQ_LANAUT == '1' .And. Empty(BGQ->(BGQ_PREFIX+BGQ_NUMTIT+BGQ_PARCEL+BGQ_TIPTIT)) 
	            BGQ->(RecLock("BGQ",.F.))
	            BGQ->(DbDelete())
	            BGQ->(MsUnLock())           
	        Endif   
	    Endif
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Executa funcao que atualiza dados nos movimentos limpando o lote...      ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    MsProcTxt(STR0071) //"Atualizando movimentacao ..."
	    ProcessMessages()    
	    PLSATUVINP(BAF->BAF_NUMLOT,BAF->BAF_CODOPE,BAF->BAF_CODOPE,nil,nil,nil,nil,nil,;
	    			nil,nil,nil,aDados[nPos,2],BAF->BAF_ANOLOT,BAF->BAF_MESLOT,"2","",;
	    			nil,nil,nil,nil,nil,nil,nil,dDataPagto)       
	EndIf

Else 
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Excluir Pedido de Compra gerado...                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsProcTxt(STR0160)//"Excluindo Pedido de Compra (SC7) ..." 
	ProcessMessages()    
	 	
	aCab:={}
	aItem:={}
	
	AADD(aCab ,{"C7_NUM",SC7->C7_NUM ,Nil})
	AADD(aItem,{{"C7_NUM",SC7->C7_NUM ,Nil}})

	lMsErroAuto := .f.
	lMsHelpAuto := .f. 
	
	If !SC7->(Deleted())	
		MSExecAuto({|v,x,y,z| MATA120(v,x,y,z)},1,aCab,aItem,5)
		IF lMsErroAuto
			MostraErro()
			lExclDoc:= .F.
		EndIF
	Endif
	    
	If lExclDoc 
	    BAU->(DbSetOrder(1))
	    MsProcTxt(STR0064) //"Excluindo debitos/creditos (BGQ) ..."
		ProcessMessages()
		     
	    If  BAU->(msSeek(xFilial("BAU")+cCodRDA)) .And. BAU->BAU_TIPPRE == GetNewPar("MV_PLSTPIN","OPE")
	        BGQ->(DbSetOrder(2))//BGQ_FILIAL, BGQ_CODIGO, BGQ_ANO, BGQ_MES, BGQ_CODOPE, BGQ_OPELOT, BGQ_NUMLOT
	        If BGQ->(msSeek(xFilial("BGQ")+BAU->BAU_CODIGO+Substr(SC7->C7_LOTPLS,1,6)+PlsIntPad()+PlsIntPad()+SC7->C7_LOTPLS)) .And. BGQ->BGQ_LANAUT == '1' .And. Empty(BGQ->(BGQ_PREFIX+BGQ_NUMTIT+BGQ_PARCEL+BGQ_TIPTIT)) 
	            BGQ->(RecLock("BGQ",.F.))
	            BGQ->(DbDelete())
	            BGQ->(MsUnLock())           
	        Endif   
	    Endif
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    //³ Executa funcao que atualiza dados nos movimentos limpando o lote...      ³
	    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    MsProcTxt(STR0071) //"Atualizando movimentacao ..."
	    ProcessMessages()    
	    PLSATUVINP(BAF->BAF_NUMLOT,BAF->BAF_CODOPE,BAF->BAF_CODOPE,nil,nil,nil,nil,nil,;
	    			nil,nil,nil,aDados[nPos,2],BAF->BAF_ANOLOT,BAF->BAF_MESLOT,"2","",;
	    			nil,nil,nil,nil,nil,nil,nil,dDataPagto)       
	EndIf
Endif	 

If lExclDoc
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui memoria de calculo                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PLSHISDEL("PLSMPAG ",cCodInt+cAnoLot+cMesLot+cLote+cCodRda)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ exclusao do arquivo com a composicao do pagamento...                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsProcTxt(STR0101) //"Excluindo composicao de pagamento (BMR) ..."
	ProcessMessages()    
	BMR->(DbSetOrder(3))
	If BMR->(MsSeek(xFilial("BMR")+BAF->(BAF_CODOPE+cCodRda+BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)))
	   While ! BMR->(Eof()) .And. ;
	         BMR->(BMR_FILIAL+BMR_OPERDA+BMR_CODRDA+BMR_OPELOT+BMR_ANOLOT+BMR_MESLOT+BMR_NUMLOT) == ;
	         xFilial("BMR")+BAF->(BAF_CODOPE+cCodRda+BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)
	         
	         If BMR->BMR_CODLAN == '199'
	         		nVlrIrExc += BMR->BMR_VLRPAG
	         EndIf
	         
	         BMR->(RecLock("BMR",.F.))
	         BMR->(DbDelete())
	         BMR->(MsUnLock())
	         BMR->(DbSkip())
	   Enddo
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclusao do arquivo B15 - BASES INSS PAGAMENTOS RDA'S - SEFIP            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsProcTxt(STR0122)
	ProcessMessages()    
	B15->(DbSetOrder(1))
	If B15->(MsSeek(xFilial("B15")+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)+cCodRDA))
	   Do While ! B15->(Eof()) .And. B15->(B15_FILIAL+B15_OPERDA+B15_ANOLOT+B15_MESLOT+B15_NUMLOT+B15_CODRDA) == ;
	                                 xFilial("B15")+BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)+cCodRDA
	      B15->(RecLock("B15",.F.))
	      B15->(DbDelete())
	      B15->(MsUnLock())
	      B15->(DbSkip())
	   Enddo
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ exclusao do arquivo com a composicao do pagamento...                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsProcTxt(STR0102) //"Excluindo composicao de pagamento (BMS) ..."
	ProcessMessages()    
	BMS->(DbSetOrder(1))
	If BMS->(MsSeek(xFilial("BMS")+BAF->(BAF_CODOPE+cCodRda+BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)))
	   While ! BMS->(Eof()) .And. ;
	         BMS->(BMS_FILIAL+BMS_OPERDA+BMS_CODRDA+BMS_OPELOT+BMS_ANOLOT+BMS_MESLOT+BMS_NUMLOT) == ;
	         xFilial("BMS")+BAF->(BAF_CODOPE+cCodRda+BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT+BAF_NUMLOT)
	         
	         If BMS->BMS_DEBCRE == '2'
	         		nVlrBruExc += BMS->BMS_VLRPAG
	         EndIf
	         
	         BMS->(RecLock("BMS",.F.))
	         BMS->(DbDelete())
	         BMS->(MsUnLock())
	         BMS->(DbSkip())
	   Enddo
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ajusta valor do lote de pagamento                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If BAF->BAF_VLRBRU > 0 
		IF lPedido
			lAtuBAF := .T.
		Else
			lAtuBAF:= allTrim(SE2->E2_TIPO) <> 'NDF'
		Endif
		If lAtuBAF
		    BAF->(RecLock("BAF",.F.))					//E2_VALOR			//impostos
			   	BAF->BAF_VLRBRU := BAF->BAF_VLRBRU - (aDados[nPos,6] + aDados[nPos,7] + aDados[nPos,8] + aDados[nPos,9] + aDados[nPos,11] + aDados[nPos,12] + aDados[nPos,13])
		    	BAF->BAF_RDAPAG := BAF->BAF_RDAPAG - 1
	   			BAF->BAF_VLRIR  := BAF->BAF_VLRIR - aDados[nPos,7]  
				BAF->BAF_VLRLIQ := IIf( BAF->(BAF_VLRBRU-BAF_VLRIR)<0, 0, BAF->(BAF_VLRBRU-BAF_VLRIR) )		//iif(nValLiqAcu>=0,nValLiqAcu,0)
		    BAF->(MsUnLock())
		 Else//Exclusao a partir da NDF
		 	If AllTrim(SE2->E2_TIPO) == 'NDF' .And. (nVlrBruExc > 0 .Or. nVlrIrExc > 0)
		 		BAF->(RecLock("BAF",.F.))
		 		BAF->BAF_VLRBRU := BAF->BAF_VLRBRU - nVlrBruExc
		 		BAF->BAF_RDAPAG := BAF->BAF_RDAPAG - 1
		 		BAF->BAF_VLRIR  := BAF->BAF_VLRIR - nVlrIrExc
		 		BAF->BAF_VLRLIQ := IIf( BAF->(BAF_VLRBRU-BAF_VLRIR)<0, 0, BAF->(BAF_VLRBRU-BAF_VLRIR) )
		 		BAF->(MsUnLock())
		 	EndIf
	    Endif
	Endif
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ BOPS 113091 - Permite excluir os lancamentos de debito/credito gerados   ³
    //³               pelo ponto de entrada PLSPAG01.                            ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  ExistBlock("PL470EXC")
		ExecBlock("PL470EXC",.F.,.F.,{cCodRda,cAnoLot,cMesLot})
	Endif
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza transacao...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
End Transaction

If lExclDoc
	if lNdf
		MsgInfo(STR0103) // "Exclusao concluida com sucesso"
	endIf	
Else 
	If lPedido
		cHistor := STR0161 //"   Pedido de Compra não pode ser excluído!"
	Else
		cHistor := STR0135 //"   Título não pode ser excluído!"
	Endif
	PLSHISGRV(cIdeRot,cCodCha,"0003",cHistor)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ CRIASX1    ³ Autor ³ Otacilio A.Junior ³ Data ³ 25.06.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ajuste o arquivo de perguntas.                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CriaSX1()
LOCAL aRegs	:= {}
LOCAL cPerg 	:= "PLA470    " 
LOCAL nI      := 0

SX1->(dbSetOrder(1))
FOR nI := 1 TO 2	//	Irá validar as perguntas 33 e 34
	IF SX1->(DBSEEK(cPerg+Str(32+nI, 2))) .AND. ALLTRIM(SX1->X1_VALID) <> "vazio() .or. VldProcs()"
		SX1->(RECLOCK("SX1"))
		SX1->(DBDELETE())
		SX1->(MSUNLOCK())	
		SX1->(DBSKIP())
	ENDIF
NEXT
if SX1->(msSeek(cPerg+"26")) .and. alltrim(SX1->X1_VALID) == "ExistCpo('SED')"
	
	while !SX1->(eof()) .and. alltrim(SX1->X1_GRUPO) == alltrim(cPerg)
		SX1->(recLock("SX1",.F.))
			SX1->(dbDelete())
		SX1->(msUnlock())	
	SX1->(DbSkip())
	endDo
	
endIf

AADD(aRegs,{cPerg,"01","Ano Base ?                    ","Año base ?                   ","Base year ?                   ","mv_ch1","C",04,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"02","Mes Base ?                    ","Mes base ?                   ","Base month ?                  ","mv_ch2","C",02,00,00,"G","vazio() .or. PlsVldMes()                                    ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"03","Data de Vencimento ?          ","Fecha de Vencimiento ?       ","Due date ?                    ","mv_ch3","D",08,00,00,"G","vazio() .or. dtos(mv_par03)>=dtos(msdate())                 ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"04","Grupos ?                      ","Grupos ?                     ","Groups ?                      ","mv_ch4","C",50,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","BYTPLS","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"05","Historico do Titulo ?         ","Historial del titulo ?       ","Bill history ?                ","mv_ch5","C",25,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"06","Data Movimento De ?           ","De fecha movimiento ?        ","From movement date ?          ","mv_ch6","D",08,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"07","Data Movimento Ate ?          ","A fecha movimiento ?         ","To movement date ?            ","mv_ch7","D",08,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"08","Local Digitacao De ?          ","De local de digitacion ?     ","From typing location ?        ","mv_ch8","C",04,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"09","Local Digitacao Ate ?         ","A local de digitacion ?      ","To typing location ?          ","mv_ch9","C",04,00,00,"G","                                                            ","mv_par09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"10","Codigo Peg De ?               ","De codigo del PEG ?          ","From PEG code ?               ","mv_cha","C",08,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"11","Codigo Peg Ate ?              ","A codigo del PEG ?           ","To PEG code ?                 ","mv_chb","C",08,00,00,"G","                                                            ","mv_par11       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"12","Numero Movto De ?             ","De numero movimiento ?       ","From movement number ?        ","mv_chc","C",08,00,00,"G","                                                            ","mv_par12       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"13","Numero Movto Ate ?            ","A numero movimiento ?        ","To movement number ?          ","mv_chd","C",08,00,00,"G","                                                            ","mv_par13       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"14","Operadora ?                   ","Operadora ?                  ","Operator ?                    ","mv_che","C",04,00,00,"G","                                                            ","mv_par14       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","B89PLS","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"15","Empresa Pagto De ?            ","De Pago Empresa ?            ","From payment company ?        ","mv_chf","C",04,00,00,"G","                                                            ","mv_par15       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","BJLPLS","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"16","Empresa Pagto Ate ?           ","A Pago Empresa ?             ","To payment company ?          ","mv_chg","C",04,00,00,"G","                                                            ","mv_par16       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","BJLPLS","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"17","Empresas Exceção ?            ","Empresa excepcion ?          ","Exception companies ?         ","mv_chh","C",50,00,00,"G","                                                            ","mv_par17       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"18","Gerar Pg.RDA Bloq ?           ","Generar pg RDA bloq. ?       ","Generate Paym.RDA Block ?     ","mv_chi","N",01,00,01,"C","                                                            ","mv_par18       ","Sim            ","Si             ","Yes            ","                                                            ","               ","Nao            ","No             ","No             ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"19","Lote Import. ?                ","Lote Import. ?               ","Imp. Lot ?                    ","mv_chj","C",08,00,00,"G","                                                            ","mv_par19       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"20","Debitos/Creditos 1 ?          ","Debitos/Creditos 1 ?         ","Debits/Credits 1 ?            ","mv_chk","C",50,00,00,"G","                                                            ","mv_par20       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","B4TPLS","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"21","Debitos/Creditos 2 ?          ","Debitos/Creditos 2 ?         ","Debits/Credits 2 ?            ","mv_chl","C",50,00,00,"G","                                                            ","mv_par21       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","B4UPLS","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"22","Debitos/Creditos 3 ?          ","Debitos/Creditos 3 ?         ","Debits/Credits 3 ?            ","mv_chm","C",50,00,00,"G","                                                            ","mv_par22       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","B4UPLS","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"23","Debitos/Creditos 4 ?          ","Debitos/Creditos 4 ?         ","Debits/Credits 4 ?            ","mv_chn","C",50,00,00,"G","                                                            ","mv_par23       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","B4UPLS","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"24","Debitos/Creditos 5 ?          ","Debitos/Creditos 5 ?         ","Debits/Credits 5 ?            ","mv_cho","C",50,00,00,"G","                                                            ","mv_par24       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","B4UPLS","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"25","Debitos/Creditos 6 ?          ","Debitos/Creditos 6 ?         ","Debits/Credits 6 ?            ","mv_chp","C",50,00,00,"G","                                                            ","mv_par25       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","B4UPLS","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"26","Natureza ?                    ","Modalidad ?                  ","Class ?                       ","mv_chq","C",10,00,00,"G","                                                            ","mv_par26       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","SED   ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"27","Somente guias cobradas ?      ","Solo guias cobradas ?        ","Only charged forms ?          ","mv_chr","N",01,00,02,"C","                                                            ","mv_par27       ","Sim            ","Si             ","Yes            ","                                                            ","               ","Nao            ","No             ","No             ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"28","Tipo de Prestador ?           ","Tipo de Prestador ?          ","Provider Type ?               ","mv_chs","C",10,00,00,"G","fTpPrest()                                                  ","mv_par28       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"29","RDA De ?                      ","De RDA ?                     ","From RDA ?                    ","MV_cht","C",06,00,00,"G","                                                            ","mv_par29       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","BAUPLS","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"30","RDA Ate ?                     ","A DRA ?                      ","To RDA ?                      ","MV_chu","C",06,00,00,"G","                                                            ","mv_par30       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","BAUPLS","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"31","Grupo de Pagamento ?          ","Grupo de Pago ?              ","Payment group ?               ","MV_chv","C",50,00,00,"G","vazio() .Or. PL470VldGP(mv_par31)                           ","mv_par31       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","B1UPLS","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"32","Apura Vlr Us Dif.  ?          ","                             ","                              ","mv_chx","N",01,00,02,"C","                                                            ","mv_par32       ","Sim            ","               ","               ","                                                            ","               ","Nao            ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"33","Processo De ?                 ","                             ","                              ","mv_chy","C",08,00,00,"G","vazio() .or. VldProcs()                                     ","mv_par33       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"34","Processo Ate ?                ","                             ","                              ","mv_chz","C",08,00,00,"G","vazio() .or. VldProcs()                                     ","mv_par34       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"35","Desconsidera Algum  ?         ","                             ","                              ","mv_c10","C",10,00,00,"G","                                                            ","mv_par35       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","BCZPLS","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"36","Produto (SB1) Generico ?      ","                             ","                              ","mv_c11","C",30,00,00,"G","vazio() .or. ExistCpo('SB1')                                ","mv_par36       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","SB1"   ," ","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"37","Cond. Gener.Ped.Compra ?      ","                             ","                              ","mv_c12","C",03,00,00,"G","vazio() .or. ExistCpo('SE4')                                ","mv_par37       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","SE4"   ," ","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"38","TES  Gener.Ped.Compra ?       ","                             ","                              ","mv_c13","C",03,00,00,"G","vazio() .or. ExistCpo('SF4')                                ","mv_par38       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","SF4"   ," ","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"39","Natureza Interc NDC ?         ","                             ","                              ","mv_c14","C",10,00,00,"G","                                                            ","mv_par39       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","SED   ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"40","Provisão de INSS ?            ","                             ","                              ","mv_c15","C",10,00,00,"G","                                                            ","mv_par40       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","SED   ","N","   ","              ","                                        ","      "})
AADD(aRegs,{cPerg,"41","Pagamento Anestesista ?       ","						      ","                              ","mv_c18","N",01,00,02,"C","                                                          ","mv_par41       ","Sim            ","               ","               ","                                                            ","               ","Nao            ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","              ","                                        ","      "})

PlsVldPerg( aRegs )

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA470IMP ³ Autor ³ Angelo Sperandio  ³ Data ³ 27.08.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcular impostos quando existe mais de um pagamento no mes³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA470IMP()
LOCAL   aCampos := {}         
LOCAL   aAuxFld := {}
LOCAL   cCampos := GetNewPar("MV_PLSFBAU","BAU_CODIGO,BAU_NOME,BAU_CONREG,BAU_TIPPRE")
LOCAL   nInd

PRIVATE cTitulo  := STR0124
PRIVATE oDlg
PRIVATE oBrowse                              
PRIVATE lCheck   := .T.
PRIVATE oCheck
PRIVATE aTela
PRIVATE cAno		:= ""
PRIVATE cMes        := ""
PRIVATE dVencto     := cTod("")
PRIVATE cFiltro     := ""
PRIVATE dDatMvIni   := cTod("")
PRIVATE dDatMvFin   := cTod("")
PRIVATE dDataPagto  := cTod("")
PRIVATE cLocDigIn   := ""
PRIVATE cLocDigFi   := ""
PRIVATE cCodPegIn   := ""
PRIVATE cCodPegFi   := ""
PRIVATE cNumMovIn   := ""
PRIVATE cNumMovFi   := ""
PRIVATE cCodOpe     := PLSINTPAD()
PRIVATE cCdEmpDeS   := ""
PRIVATE cCdEmpAteS  := ""
PRIVATE cExcessao   := ""
PRIVATE lGerPagBlo  := .F.
PRIVATE cLoteImp    := ""
PRIVATE lCalcImp    := .F.
PRIVATE cCopCre     := ""
PRIVATE cRdaDe      := ""
PRIVATE cRdaAte     := ""
PRIVATE cGrpPag     := ""
PRIVATE cInd        := CriaTrab(Nil,.F.)
PRIVATE nIndEsp     := 0
PRIVATE cHisTit     := ""
PRIVATE cPerg    	:= "PLA471"
PRIVATE cMarkBr		:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca parametros...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX1471()
AcertaSX1()
If ! A471Perg()
   Return
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca campos que serao exibidos no browse...                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
STORE FIELDS "BAU" TO aAuxFld FOR AllTrim(SX3->X3_CAMPO) $ cCampos

SX3->(DbSetOrder(2))
If SX3->(MsSeek("BAU_OK"))
   aadd(aCampos,{SX3->X3_CAMPO,"  "})
Else
   Help("",1,"PLSA470OK")
Endif   

For nInd := 1 To Len(aAuxFld)

    If SX3->(MsSeek(aAuxFld[nInd]))
       aadd(aCampos,{SX3->X3_CAMPO,X3TITULO()})
    Endif   
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acessa parametros da opcao...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

cAno       := mv_par01
cMes       := mv_par02
cCodOpe    := mv_par14
cFiltro    := AllTrim(mv_par04)
cCopCre    := fMntPAR24(mv_par24)
cRdaDe     := mv_par25
cRdaAte    := mv_par26
cGrpPag    := AllTrim(mv_par27)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa um filtro no arquivo de credenciados...                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BAU->( DbSetOrder(2) )
BAU->( MsSeek(xFilial("BAU")) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Dialog...                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE cTitulo FROM 008.2,010.3 TO 034.4,100.3 OF GetWndDefault()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Botoes de opcoes...                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TButton():New(005,008, STR0002          , , { || BAU->(AxPesqui()) , oBrowse:oBrowse:Refresh() } , 052, 010 ,,,,.T.) //"Pesquisar"

TGroup():New(020,004,170,100,STR0011,, , ,.T.) //"Opcoes"

TButton():New(031,008, STR0125    , , { || MsAguarde ( { || IF(A471TitMar(),oDlg:End(),nil) } ) } , 085, 010 ,,,,.T.) 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Botoes no final do dialogo...                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SButton():New(180 , 322 , 01 , { || oDlg:End() }, oDlg, .T. )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta CheckBox. Marcar desmarcar todos...                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lCheck := .T.
oCheck := IW_CheckBox(005,105,STR0015,"lCheck") //"Marca/Desmarca Todos"
oCheck:bChange := {|| MsAguarde( {|| A470Mark() } ) }
A470Mark(.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta MarkBrowse...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBrowse := IW_Browse(018,105,174,350,"BAU","BAU_OK",nil,aCampos)

oBrowse:oBrowse:bAllMark := {|| MsAguarde( {|| A470Mark() } ) }
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa o Dialogo...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE DIALOG oDlg ON INIT Eval({|| A470IND(cFiltro,.F.,,cCopCre,cRdaDe,cRdaAte,cGrpPag), MsAguarde( {|| cMarkBr := ThisMark() } ), BAU->(DbGoTop()), oBrowse:oBrowse:Refresh() })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ A471PERG ³ Autor ³ Angelo Sperandio    ³ Data ³ 27.08.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Acessa pergunta no SX1 para a opcao...                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A471Perg()

LOCAL aOldArea := GetArea()
LOCAL lRet

lRet := Pergunte("PLA471",.T.)

If lRet
   cAno       := mv_par01
   cMes       := mv_par02
   If ! Empty(aOldArea[1])
      RestArea(aOldArea)
   Endif   
   If cFiltro <> AllTrim(mv_par04)
      cFiltro := AllTrim(mv_par04)
      MsAguarde({|| A470IND(cFiltro,.T.,.T.)})
   Endif   
Endif   

Return(lRet)

Static Function SX1471()

Local aRegs	:=	{}

aadd(aRegs,{"PLA471","01","Ano Base           ?","","","mv_cha","C", 4,0,0,"G",""           ,"mv_par01",""   ,"","",""    ,"",""   ,"","","","","","","","","","","","","","","","","","",""   ,"","",""})
aadd(aRegs,{"PLA471","02","Mes Base           ?","","","mv_chb","C", 2,0,0,"G","PlsVldMes()","mv_par02",""   ,"","",""    ,"",""   ,"","","","","","","","","","","","","","","","","","",""   ,"","",""})
aadd(aRegs,{"PLA471","03","Operadora          ?","","","mv_chc","C", 4,0,0,"G",""           ,"mv_par03",""   ,"","",""    ,"",""   ,"","","","","","","","","","","","","","","","","","",""   ,"","",""})
aadd(aRegs,{"PLA471","04","Grupos             ?","","","mv_chd","C",50,0,0,"G",""           ,"mv_par04",""   ,"","",""    ,"",""   ,"","","","","","","","","","","","","","","","","","","BYTPLS","","",""})
PlsVldPerg( aRegs )
     
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³A471TitMAR³ Autor ³ Angelo Sperandio    ³ Data ³ 27.08.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcular impostos para as RDA's marcadas                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function A471TitMar()
LOCAL nH          	:= ""
LOCAL cNumLote    	:= ""
LOCAL aOldArea    	:= {}
LOCAL nIndBAU     	:= 0
LOCAL nRecBAU     	:= 0
LOCAL aRetorno    	:= {}
LOCAL nQtdOK      	:= 0
LOCAL nQtdNO      	:= 0
LOCAL aCrit       	:= {}
LOCAL nAux        	:= 0
LOCAL cMVPLSRDAG  	:= GetNewPar("MV_PLSRDAG","999999")
LOCAL cAno        	:= ""
LOCAL cMes        	:=""
LOCAL cCodOpe     	:= PLSINTPAD()
LOCAL cFiltro     	:= ""
Local dVencReal   	:= ctod("")
local cTipoTit		:= ''
LOCAL nHNumPag		:= 0
LOCAL cChavePri     := "PLSA470.SMF"
LOCAL cChaveLot     := ""
PRIVATE aVerbas   	:= {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Solicita parametros                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("PLA471",.F.)
cAno       := mv_par01
cMes       := mv_par02
cCodOpe    := mv_par03
cFiltro    := AllTrim(mv_par04)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aOldArea := GetArea()
nIndBAU  := BAU->(IndexOrd())
nRecBAU  := BAU->(Recno())
nQtdOK   := 0
nQtdNO   := 0
aCrit    := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pede a confirmacao do usuario...                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! MsgYesNo(STR0126)
   Return(.F.)
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta indices das tabelas                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BAF->(dbSetOrder(1))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre semaforo                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nH       := PLSAbreSem(cChavePri)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Identifica numero do lote                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNumLote := PLSA625Cd("BAF_NUMLOT","BAF",1,"BAF->(BAF_CODOPE+BAF_ANOLOT+BAF_MESLOT)",cCodOpe+cAno+cMes)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre novo semaforo para numeracao do lote                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cChaveLot := "PLSA470"+AllTrim(cNumLote)+".SMF"
nHNumPag := PLSAbreSem(cChaveLot)
While ( BAF->(DbSeek(xFilial("BAF")+cCodOpe+cAno+cMes+cNumLote,.F.)) .or. nHNumPag == 0 ) .and. nTenta < 200
	If BAF->(Found())
		PLSFechaSem(nHNumPag,cChaveLot)
	EndIf
	cNumLote := Soma1(cNumLote)
	/// Abre controle de semáforos da numeração do lote
	nHNumPag := PLSAbreSem(cChaveLot)
	While nHNumPag == 0
		cNumLote := Soma1(cNumLote)	
		PLSFechaSem(nHNumPag,cChaveLot)
		nHNumPag := PLSAbreSem(cChaveLot)
	End
	nTenta ++ 
EndDo

// Se não conseguiu um numero disponivel, registra a crítica
If BAF->(Found()) .and. nHNumPag == 0 .and. nTenta >= 200		
	aCrit := {"000000","LOTE INVÁLIDO","","Código de lote nesta operadora+ano+mês já existe"}
    PLSFechaSem(nHNumPag,cChaveLot)
    nHNumPag := 0
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha semaforo da Rotina                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PLSFechaSem(nH,cChavePri)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Navega por todos os fornedores da area aberta e busca saldo dos marcados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BAU->(DbSetOrder(1))
BAU->(DbClearFilter())
BAU->(RetIndex("BAU"))
If  BAU->(MsSeek(xFilial("BAU"))) .and. Len(aCrit) == 0
    While ! BAU->(Eof()) .And. BAU->BAU_FILIAL == xFilial("BAU")
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Despreza RDA fora do intervalo informado nos parametros iniciais         ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       If  ! Empty(cRdaDe+cRdaAte) .and. !(BAU->BAU_CODIGO >= cRDADe .And. BAU->BAU_CODIGO <= cRDAAte)
			BAU->(DbSkip())
			Loop                              
       EndIf
      	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Despreza RDA fora do intervalo de Grupos de Pagamento informado nos      ³
      //³ parametros iniciais                                                      ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 	   If ! Empty(cGrpPag) .And. BAU->(FieldPos("BAU_GRPPAG")) > 0 .and. !BAU->BAU_GRPPAG $ cGrpPag
			BAU->(DbSkip())
			Loop
 	   EndIf
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Despreza RDA generica                                                    ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If  BAU->BAU_CODIGO == cMVPLSRDAG
           BAU->(DbSkip())
           Loop                              
      Endif
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Despreza RDA conforme filtro                                             ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If  ! Empty(cFiltro) .and. !BAU->BAU_TIPPRE $ cFiltro
			BAU->(DbSkip())
			Loop                              
      Endif                                        
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Testa se foi marcado o credenciado atual...                              ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If !Empty(BAU->BAU_OK)
			BAU->(DbSkip())
			Loop                              
      Endif
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Exibe mensagem informativa...                                            ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      MsProcTXT("RDA: " + BAU->BAU_CODIGO + " - " + AllTrim(BAU->BAU_NOME)+"...")
	   ProcessMessages()    
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Calcula impostos para a RDA                                              ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       nRecBAU  := BAU->(Recno())

		If !(lNewCal)
	       nAux := BAU->BAU_DIAPGT
	       While .T.
	             dVencReal := ctod(StrZero(nAux,2)+"/"+cMes+"/"+cAno)
	               
	             If ! Empty(dVencReal)
	                Exit
	             Endif
	             nAux --   
	       Enddo
	    else
	    	dVencReal	:= PLSCHKNCAL()
	    EndIf
       
		 cTipoTit := GETMV("MV_PLTIPE2")
		 cTipoTit := Eval({|| &cTipoTit })
		 cPrefixo := GETMV("MV_PLPREE2")
		 cPrefixo := Eval({|| &cPrefixo })

       aRetorno := PLSINTGPE(.T.,BAU->BAU_CODIGO,cAno,cMes,aVerbas,cCodOpe,cAno+cMes+cNumLote,"",BAU->BAU_CODSA2,BAU->BAU_LOJSA2,"",/*nValorBIR*/,/*nValorBIN1*/,/*nValorBIN2*/,/*nInsOutEmp*/,/*lAutonomo*/,dVencReal,/*aImpMes*/,/*lUltCalc*/,/*nVrIRRet*/,/*nBInsJFPls*/,/*lPgtoImp*/,/*aCompPag*/,/*lPgUni4*/,/*cNumero*/,/*lHist*/,cTipoTit)
       
       PLSB15_IMP(cCodOpe, cAno, cMes, BAU->BAU_CODIGO)
       
       BAU->(DbGoTo(nRecBAU))
       BAU->(DbSetOrder(nIndBAU))
                
       If  aRetorno[3]
           nQtdOK ++
       Else
           nQtdNO ++
           aadd(aCrit,{BAU->BAU_CODIGO,BAU->BAU_NOME,"",aRetorno[4]})
       Endif   
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Acessa proximo registro   A                                              ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       BAU->(DbSkip())
    EndDo
Else
    Help(STR0024) //"Nao foram selecionados credenciados"
Endif    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                           
//³ Restaura filtro                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
A470IND(cFiltro,.T.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                           
//³ Restaura area antiga...                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  ! Empty(aOldArea[1])
    RestArea(aOldArea)
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso houve resultados...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nQtdOK > 0 .Or. nQtdNO > 0
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Abre a transacao...                                                 ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    Begin Transaction
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Grava no arquivo de lote de pagto...                                     ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    BAF->(RecLock("BAF",.T.))
	    BAF->BAF_FILIAL := xFilial("BAF")
	    BAF->BAF_CODOPE := cCodOpe
	    BAF->BAF_NUMLOT := cNumLote
	    BAF->BAF_ANOLOT := cAno
	    BAF->BAF_MESLOT := cMes
	    BAF->BAF_OPESIS := PLSRtCdUsr()
	    BAF->BAF_NOMOPE := PLRETOPE()
	    BAF->BAF_RDAPAG := nQtdOK
	    BAF->BAF_RDACRI := nQtdNO
	    BAF->BAF_DTDIGI := Date()
	    BAF->BAF_HRDIGI := StrTran(Time(),":","")
	    BAF->BAF_GRUPOS := cFiltro
	    BAF->BAF_HISTIT := STR0127
    BAF->(MsUnLock())  
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Grava as criticas...                                                     ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    For nAux := 1 To Len(aCrit)
        BEM->(RecLock("BEM",.T.))
  	    	BEM->BEM_FILIAL := xFilial("BEM")
	      	BEM->BEM_CODOPE := cCodOpe
	      	BEM->BEM_NUMLOT := cNumLote
	      	BEM->BEM_ANOLOT := cAno
	      	BEM->BEM_MESLOT := cMes
	      	BEM->BEM_CODCRI := aCrit[nAux,3]
	      	BEM->BEM_DESCRI := aCrit[nAux,4]
	      	BEM->BEM_CODRDA := aCrit[nAux,1]
	      	BEM->BEM_NOMRDA := aCrit[nAux,2]
        BEM->(MsUnLock())
    Next
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Finaliza transacao...                                               ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
    End Transaction 
    PLSA470MOV("BAF",BAF->(Recno()),K_Visualizar)
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha semáforo do Lote                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
If nHNumPag > 0
	PLSFechaSem(nHNumPag,cChaveLot)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³PLSLOTIMP ³ Autor ³ Sandro Hoffman      ³ Data ³ 30.06.2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se ha guias no Lote de Importacao que estao com a ³±±
±±³          ³ fase diferente de "3-Pronta". BOPS 102025                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSLOTIMP(cLoteImp, cRdaDe, cRdaAte, mv_par25, mv_par26)
Local aGuias
Local aCabec
Local lRet  
Local aCampos
Local cCampos
Local cSQL
Local i
                
aGuias  := {}
aCabec  := {}
aCampos := { "BD6_FASE", "BD6_CODLDP", "BD6_CODPEG", "BD6_NUMERO", "BD6_CODPRO", "BD6_DESPRO", "BD6_NUMIMP", "BD6_NUMLOT" }
aCpos   := {}
cSQL    := ""

SX3->(DbSetOrder(2))
For i := 1 To Len(aCampos)
	If SX3->(MsSeek(aCampos[i]))
		aAdd(aCabec, { AllTrim(X3Titulo()), SX3->X3_PICTURE, IIf(Empty(SX3->X3_CBOX), SX3->X3_TAMANHO * 5, 60) })
		aAdd(aCpos, IIf(Empty(SX3->X3_CBOX), "TrbBD6->" + aCampos[i], 'X3Combo("' + aCampos[i] + '", ' + "TrbBD6->" + aCampos[i] + ')'))
		cSQL += IIf(Empty(cSQL), "", ", ") + aCampos[i]
	EndIf
Next i
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta array com as guias com fase diferente de "3-Pronta     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "SELECT " + cSQL
cSQL += "  FROM " + RetSQLName("BD6")
cSQL += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "'"
cSQL += "   AND BD6_SEQIMP = '" + cLoteImp + "'"
cSQL += "   AND BD6_FASE <> '3'"
cSQL += "   AND BD6_SITUAC = '1'"
cSQL += "   AND D_E_L_E_T_ <> '*'"
cSQL := ChangeQuery(cSQL)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TrbBD6",.F.,.T.)

TrbBD6->(DbGoTop())
Do While ! TrbBD6->(Eof())
   aAdd(aGuias, { })
   For i := 1 To Len(aCpos)
		aAdd(aGuias[Len(aGuias)], &(aCpos[i]))
   Next i
   TrbBD6->(DbSkip())
Enddo
TrbBD6->(DbCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe tela com as guias com fase diferente de "3-Pronta"            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  Len(aGuias) > 0
	PlsCriGen(aGuias, aCabec, STR0131)//"Lote de Importação não será faturado pois contém Guias com FASE diferente de 'Pronta'"	
	lRet := .F.
Else
    lRet := .T.
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa qual a RDA que recebera o pagamento deste Lote de Importacao ³
//³ para efetuar o filtro a partir do codigo da RDA.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BRJ->(DbSetOrder(1))
If BRJ->(MsSeek(xFilial("BRJ")+cLoteImp))
	BA0->(DbSetOrder(1))
	If BA0->(MsSeek(xFilial("BAO")+BRJ->BRJ_OPEORI))
		If ! Empty(BA0->BA0_CODRDA)
			cRdaDe   := BA0->BA0_CODRDA
			cRdaAte  := BA0->BA0_CODRDA
			mv_par25 := BA0->BA0_CODRDA
			mv_par26 := BA0->BA0_CODRDA
		Else
			MsgInfo(STR0172 + AllTrim(BA0->BA0_NOMINT) + STR0173)//"Lote de Importação não será processado pois a " + AllTrim(BA0->BA0_NOMINT) + " não possui RDA vinculada."
			lRet := .F.
		EndIf
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da funcao                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³fMntPAR24 ³ Autor ³ Sandro Hoffman      ³ Data ³ 16.08.2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Troca "*" por "" e separa cada "Tipo de Prestador" sele-   ³±±
±±³          ³ cionado com uma virgula.                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fMntPAR24(mv_par24)
Local i, cNewStr := ""

For i := 1 To Len(AllTrim(mv_par24))
	If SubStr(mv_par24, i, 1) <> "*"
		cNewStr += IIf(Empty(cNewStr), "", ",") + SubStr(mv_par24, i, 1)
	EndIf
Next i

Return cNewStr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLS470GP   ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 04.09.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta um "markbrowse" para marcar/desmarcar quais grupos de  ³±±
±±³          ³ pagamento deverao ser retornados pela funcao.                ³±±
±±³          ³ Parametros:                                                  ³±±
±±³          ³ - cDados:  Inicializador (conteudo anterior do campo)        ³±±
±±³          ³ - cCampo:  Campo/variavel que devera ser atualizado(a)       ³±±
±±³          ³ - nTam:    Tamanho maximo da string que sera retornada       ³±±
±±³          ³            (Se nao passado ou passar zero, considera a       ³±±
±±³          ³             string completa)                                 ³±±
±±³          ³ - cCond:   Condicao para filtrar registros                   ³±±
±±³          ³ Retorno:                                                     ³±±
±±³          ³ - cDado: Lista de codigos selecionados pela funcao           ³±±
±±³          ³          Exemplo de retorno: "0001,0003,0004"                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLS470GP(cDado,cCampo,nTam,cCond)
	Local oDlg
	Local nOpca     := 0
	Local bOK       := { || nOpca := K_OK, oDlg:End() }
	Local bCancel   := { || oDlg:End() }
	Local oCritica
	Local cSQL
	Local aCritica  := {}
	Local nInd                     
	Local aPosObj   := {}
	Local aObjects  := {}
	Local aSize     := {}
	Local aInfo     := {}
	local lRet		  := .F.
	Default cCampo  := ""           
	Default nTam    := 0
	Default cCond   := ""
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Coloca virgula no inicio da string (caso tenha inicializador padrao)     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cDado := AllTrim(cDado)   
	If  SubStr(cDado, Len(cDado), 1) != "," .And. cDado != ""
		cDado += ","
	EndIf

    B16->(DbSetOrder(2))
    B16->(DbGoTop())
	While ! B16->(Eof())
	    If ! Empty(cCond)
	       If ! &cCond
	          B16->(DbSkip())
	          Loop
           EndIf 
        EndIf
	    aAdd(aCritica, { B16->B16_CODIGO, B16->B16_DESCRI, IIf(B16->B16_CODIGO $ cDado, .T., .F.) })
		B16->(DbSkip())
	Enddo

	aSize := MsAdvSize()
	aSize[7] := Round(aSize[7] * 0.75, 0)
	aSize[6] := Round(aSize[6] * 0.75, 0)
	aSize[5] := Round(aSize[5] * 0.75, 0)
	aSize[4] := Round(aSize[4] * 0.75, 0)
	aSize[3] := Round(aSize[3] * 0.75, 0)
	aObjects := {}       
	AAdd( aObjects, { 1, 10, .T., .F., .T. } )
	AAdd( aObjects, { 1, 1, .T., .T., .T. } )
	
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )

	DEFINE MSDIALOG oDlg TITLE STR0141 FROM aSize[7],0 To aSize[6],aSize[5] OF GetWndDefault() Pixel // "Grupos de Pagamento"

	@ aPosObj[1][1],aPosObj[1][2]+5 SAY oSay PROMPT STR0142 SIZE aPosObj[1][3],aPosObj[1][4] OF oDlg PIXEL COLOR CLR_HBLUE // "Selecione o(s) Lancamento(s)"

	oCritica := TcBrowse():New( aPosObj[2][1], aPosObj[2][2], aPosObj[2][3], aPosObj[2][4],,,, oDlg,,,,,,,,,,,, .F.,, .T.,, .F., )
                                            
	oCritica:AddColumn(TcColumn():New(" ",{ || IF(aCritica[oCritica:nAt,3],LoadBitmap( GetResources(), "LBOK" ),LoadBitmap( GetResources(), "LBNO" )) },;
         "@!",nil,nil,nil,015,.T.,.T.,nil,nil,nil,.T.,nil))     

	oCritica:AddColumn(TcColumn():New(STR0034,{ || OemToAnsi(aCritica[oCritica:nAt,1]) },; // "Codigo"
         "@!",nil,nil,nil,020,.F.,.F.,nil,nil,nil,.F.,nil))     
	
	oCritica:AddColumn(TcColumn():New(STR0035,{ || OemToAnsi(aCritica[oCritica:nAt,2]) },; // "Descricao"
         "@!",nil,nil,nil,200,.F.,.F.,nil,nil,nil,.F.,nil))     

	oCritica:SetArray(aCritica)         
	oCritica:bLDblClick := { || aCritica[oCritica:nAt,3] := IF(aCritica[oCritica:nAt,3],.F.,.T.) }

	ACTIVATE MSDIALOG oDlg ON INIT EnChoiceBar(oDlg,bOK,bCancel,.F.,{}) Center

	If nOpca == K_OK
                  
	   cDado := ""
	   For nInd := 1 To Len(aCritica)
	       If aCritica[nInd,3]
	          cDado += aCritica[nInd,1]+","
	       Endif 
	   Next nInd

	EndIf
                                  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tira a virgula do final da string                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SubStr(cDado, Len(cDado), 1) == ","
		cDado := SubStr(cDado, 1, Len(cDado) - 1)
	EndIf                

    If nTam > 0
		cDado := SubStr(cDado, 1, nTam)
	EndIf

	If ! Empty(cCampo)
		cCampo  := "M->" + cCampo
		&cCampo := cDado 
	EndIf

if ! empty(cDado)
	lRet := .T.
endif
Return(lRet)

                  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PL470VldGP ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 04.09.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida o conteudo de "cConteudo" que foi digitado ou retor-  ³±±
±±³          ³ nado pela funcao "PLS470GP". Devera conter os codigos dos    ³±±
±±³          ³ grupos de pagamento separados por virgula e validos.         ³±±
±±³          ³ Parametros:                                                  ³±±
±±³          ³ - cConteudo: Codigos dos Grupos de Pagamento a validar       ³±±
±±³          ³              Ex.: "0001,0003,0004"                           ³±±
±±³          ³ Retorno:                                                     ³±±
±±³          ³ - lRet: .T. se encontrou o registro na tabela B16            ³±±
±±³          ³         .F. se nao encontrou o registro na tabela B16        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PL470VldGP(cConteudo)

   Local nPos
   Local lRet  := .T.
   
   B16->(DbSetOrder(1)) 
   
   Do While !Empty(cConteudo)
      nPos := At(",", cConteudo)
      If nPos == 0
         nPos := Len(cConteudo) + 1
      EndIf
      If ! B16->(MsSeek(xFilial("B16")+SubStr(cConteudo, 1, nPos - 1)))
         lRet := .F.
         Exit
       Else
         cConteudo := SubStr(cConteudo, nPos + 1)
      EndIf
   EndDo

Return lRet

Static Function AJUSTASXB()
Local nJ 	:= 0, nI := 0
Local aSXB 	:= {}      
Local aEstrut := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
                             
dbSelectArea("SXB")
SXB->(DbSetOrder(1))

If ( SXB->(MsSeek("B4UPLS"+"2"+"01"+"01")) .and. SXB->XB_CONTEM  <> "PLSTIPDC(&('@'+Alltrim(ReadVar())),Alltrim(ReadVar()))") .Or.;
   ( SXB->(MsSeek("B1UPLS"+"2"+"01"+"01")) .and. AllTrim(SXB->XB_CONTEM  <> "PLS470GP(@mv_par31)"))
   
	aAdd(aSXB,{	"B4UPLS","2","01","01","","","","PLSTIPDC(&('@'+Alltrim(ReadVar() ) ),Alltrim(ReadVar() ) )"})
	aAdd(aSXB,{	"B1UPLS","2","01","01","","","","PLS470GP(@mv_par31)"})

	For nI:= 1 To Len(aSXB)
		If !SXB->(MsSeek(aSXB[nI][1]+aSXB[nI][2]+aSXB[nI][3]+aSXB[nI][4]))
			RecLock("SXB",.T.)
		Else
			RecLock("SXB",.F.)
		Endif               
		
		For nJ:=1 To Len(aSXB[nI])
			If !Empty(FieldName(FieldPos(aEstrut[nJ]))) .And. aSXB[nI,nJ] != NIL
				FieldPut(FieldPos(aEstrut[nJ]),aSXB[nI,nJ])
			EndIf
		Next nJ
		
		dbCommit()
		MsUnLock()
	Next nI
Endif
If SXB->(MsSeek("BYTPLS"+"5"+"01"+"01")) .and. Alltrim(SXB->XB_CONTEM) <> "MV_PAR04"
	RecLock("SXB")
	SXB->XB_CONTEM := "MV_PAR04"
	MsUnLock()
Endif  
If SXB->(MsSeek("B1UPLS"+"5"+"01  ")) .and. !Empty(SXB->XB_CONTEM) 
	SXB->(RecLock("SXB"))
   		SXB->XB_CONTEM := "mv_par31"
	SXB->(MsUnLock())
Endif
Return()
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Darcio R. Sporl       ³ Data ³05/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Local aBtAdd		:={}
Private aRotina := {	{ STR0002,'AxPesqui'    ,  0 , K_Pesquisar  , 0, .F.},; // "Pesquisar"
                        { STR0003,'PLSA470MOV'  ,  0 , K_Visualizar , 0, Nil},; // "Visualizar"
                        { STR0004,'PLSA470NEW'  ,  0 , K_Incluir    , 0, Nil},; // "Novo Lote Pagto"
                        { STR0006,'PLSA470MOV'  ,  0 , K_Excluir    , 0, Nil},; // "Excluir Lote"
                        { STR0007,'PLSA470EXC'  ,  0 , K_Excluir    , 0, Nil}}  // "Exclusao Individual"
                        
if getNewPar("MV_PLPGUNI","1") == "2" 
    aadd(aRotina,       { STR0104   ,'PLSA470IMP'  ,  0 , K_Pesquisar  , 0, Nil}) // "Calculo Impostos"
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ P.E. utilizado para adicionar novas opcoes  ao menu         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PL470BAD")
	aBtAdd := ExecBlock("PL470BAD",.F.,.F.,{aRotina})
	If ValType(aBtAdd) == "A"
		AEval(aBtAdd,{|x| AAdd(aRotina,x)})
	EndIf
EndIf

Return(aRotina)     
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACERTASX1 ºAutor  ³Microsiga           º Data ³  02/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AcertaSX1()
Local aArea:= GetArea()

SX1->(DbSetorder(1))
If SX1->(DbSeek(PAD("PLA471",10)+"04"))
	SX1->(Reclock("SX1",.F.))
	
	SX1->X1_F3:="BYTPLS"

    SX1->(MsUnLock())

Endif
RestArea(aArea)

Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX3    ³ Autor ³Microsiga              ³Data  ³ 08/10/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta campos do SX3                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX3()

dbSelectArea("SX3")
SX3->(dbSetOrder(2))

If SX3->(MsSeek("BAF_VLRBRU")) .And. SX3->X3_PICTURE <> "@E 999,999,999,999.99"
	SX3->(RecLock("SX3",.F.))
	SX3->X3_PICTURE := "@E 999,999,999,999.99"
	SX3->( MsUnlock() )
EndIf

If SX3->(MsSeek("BAF_VLRIR")) .And. SX3->X3_PICTURE <> "@E 999,999,999,999.99"
	SX3->(RecLock("SX3",.F.))
	SX3->X3_PICTURE := "@E 999,999,999,999.99"
	SX3->( MsUnlock() )
EndIf

If SX3->(MsSeek("BAF_VLRLIQ")) .And. SX3->X3_PICTURE <> "@E 999,999,999,999.99"
	SX3->(RecLock("SX3",.F.))
	SX3->X3_PICTURE := "@E 999,999,999,999.99"
	SX3->( MsUnlock() )
EndIf

If SX3->(MsSeek("E2_BASEIRF")) .And. SX3->X3_VALID <> "positivo() .and. fa050nat2()"
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VALID := "positivo() .and. fa050nat2()"
	SX3->( MsUnlock() )
EndIf


If  SX3->(MsSeek("BCZ_CODMUN")) .And. SX3->X3_F3 <> "B57PLS"
	SX3->(RecLock("SX3",.F.))
	SX3->X3_F3 := "B57PLS"
	SX3->( MsUnlock() )
EndIf


Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSDSCPEG    ³ Autor ³Microsiga              ³Data  ³ 08/10/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Mostra tela de peg's 										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSDSCPEG()
LOCAL nI		:= 0
LOCAL aMatCol 	:= {}
LOCAL aMatLin 	:= {}       
LOCAL cParOld   := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ parametros old
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if empty(cParOld) .or. cParOld <> allTrim(MV_PAR14+MV_PAR08+MV_PAR09+MV_PAR10+MV_PAR11+MV_PAR29+MV_PAR30+MV_PAR33+MV_PAR34)
	cParOld := MV_PAR14+MV_PAR08+MV_PAR09+MV_PAR10+MV_PAR11+MV_PAR29+MV_PAR30+MV_PAR33+MV_PAR34
	cChaOLP	:= ""
	cExcPeg	:= ""
endIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ cabecalho
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aadd(aMatCol,{"Tipo Guia"	,'@!',050,.f.} )
aadd(aMatCol,{"Operadora"	,'@!',050,.f.} )
aadd(aMatCol,{"Processo"	,'@!',050,.t.} )
aadd(aMatCol,{"Cod. Local"	,'@!',050,.f.} )
aadd(aMatCol,{"PEG"			,'@!',050,.t.} )
aadd(aMatCol,{"Cod. Rda"	,'@!',040,.t.} )
aadd(aMatCol,{"Nome da Rda"	,'@!',200,.t.} )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ query
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSql := " SELECT BCI_TIPGUI,BCI_CODOPE,BCI_PROCES,BCI_CODLDP,BCI_CODPEG,BCI_CODRDA,BCI_NOMRDA "
cSql += "  FROM "+BCI->(retSQLName("BCI"))
cSql += " WHERE BCI_FILIAL = '"+xFilial("BCI")+"' "
cSql += "   AND BCI_CODOPE = '"+MV_PAR14+"' "
cSql += "   AND BCI_CODLDP BETWEEN '"+MV_PAR08+"' AND '"+MV_PAR09+"' "
cSql += "   AND BCI_CODPEG BETWEEN '"+MV_PAR10+"' AND '"+MV_PAR11+"' "
cSql += "   AND BCI_CODRDA BETWEEN '"+MV_PAR29+"' AND '"+MV_PAR30+"' "
cSql += "   AND BCI_PROCES BETWEEN '"+MV_PAR33+"' AND '"+MV_PAR34+"' "
cSql += "   AND D_E_L_E_T_ = ' ' "
cSql += "   ORDER BY BCI_CODOPE,BCI_PROCES,BCI_CODLDP,BCI_CODPEG "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ executa query
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
cSQL := changeQuery(cSQL)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TRBFIL",.F.,.T.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ monta dados
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
aMatLin := {}
while !TRBFIL->(eof()) 
	aadd(aMatLin,{X3COMBO("BXX_TIPGUI",TRBFIL->BCI_TIPGUI),TRBFIL->BCI_CODOPE,TRBFIL->BCI_PROCES,TRBFIL->BCI_CODLDP,TRBFIL->BCI_CODPEG,TRBFIL->BCI_CODRDA,TRBFIL->BCI_NOMRDA,(TRBFIL->(BCI_CODOPE+BCI_CODLDP+BCI_CODPEG) $ cChaOLP)})
TRBFIL->(dbSkip()) 
endDo
TRBFIL->(dbclosearea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ todos os selecionados
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
lOk := PLSSELOPT( "Processo e PEG(s)", "Marca e Desmarca todos", aMatLin, aMatCol, K_Incluir,.T.,.T.,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ monta os peg que foram selecionados para excluir do pagamento
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if lOk
	cChaOLP	:= ""
	cExcPeg	:= ""
	cNoExcPeg	:= ""
	for nI:=1 to len(aMatLin)
	
		if aMatLin[nI,len(aMatLin[nI])]
			cExcPeg += +aMatLin[nI,5]+","
			cChaOLP += aMatLin[nI,2]+aMatLin[nI,4]+aMatLin[nI,5]+","
		Else
			cNoExcPeg += +aMatLin[nI,5]+","
		endIf
	
	next
	cExcPeg := left(cExcPeg,len(cExcPeg)-1)	
	cNoExcPeg := left(cNoExcPeg,len(cNoExcPeg)-1)
	
	mv_par35 := "Não"
	if !empty(cExcPeg)
		mv_par35 := "Sim"
	endIf	
else
	if empty(cExcPeg)
		mv_par35 := "Não"
	endIf	
endIf	 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(nil)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³AjustaSIX ³ Autor ³ Totvs                   ³ Data ³ 28/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Funcao de processamento da gravacao do SIX                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSIX()
Local aSIX   := {}
Local i      := 0

// Indices do CW1
Aadd(aSIX,{	"SC7","M","LOTEPLS"})
Aadd(aSIX,{	"SRC","I","LOTEPLS"})

dbSelectArea("SIX")
dbSetOrder(1)

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If dbSeek(aSIX[i,1]+aSIX[i,2])
			If Empty( SIX->NICKNAME )
				RecLock( "SIX", .F. )
				SIX->NICKNAME := aSIX[i,3]
				dbCommit()
				MsUnLock()
			EndIf
		EndIf
	EndIf
Next

// No SE2 foi verificado que não havia Nickname e estava chumbado indice 11, porém foi mudado pelo financeiro para o 12
// Necessário checar a chave de índices para fazer a gravação do Nickname
SIX->(dbSeek('SE2',.F.))
While !SIX->(Eof()) .and. AllTrim(SIX->INDICE) == 'SE2'
	If Alltrim(SIX->CHAVE) == 'E2_FILIAL+E2_PLOPELT+E2_PLLOTE+E2_NOMFOR' .AND. AllTrim(SIX->NICKNAME) # 'LOTEPLS'
		RecLock( 'SIX', .F. )
		SIX->NICKNAME := 'LOTEPLS'
		MsUnLock()
		Exit
	EndIf	
	SIX->(dbSkip())
EndDo
Return                




/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX6 ºAutor  ³ Alberto Deviciente º Data ³ 21/Mai/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajuste do dicionario de Parametros.                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Integracao Protheus x RM Classis Net (RM Sistemas)         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºOBS:	  	 ³Funcao antiga chamava-se AjustaSX6 						  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX6()
Local aSx6      := {}						//Array que armazenara os indices
Local aEstrut   := {}				        //Array com a estrutura da tabela SX6
Local i         := 0 						//Contador para laco
Local j         := 0 						//Contador para laco
Local lInclui 	:= .F.
Local cFil 		:= SM0->M0_FILIAL

/*********************************************************************************************
Define estrutura do array
*********************************************************************************************/
aEstrut:= { "X6_FILIAL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1",;
			"X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2", "X6_CONTEUD","X6_CONTSPA", "X6_CONTENG",;
			"X6_PROPRI", "X6_PYME"}

/*********************************************************************************************
Define os dados do parametro
*********************************************************************************************/
aadd(aSx6,{"  ",;											//Filial
		"MV_PLHACON",;										//Var
		"C",;                 								//Tipo
		"Habilita a geracoa do titulo de contestacao    "	,;//Descric
		""													,;//DscSpa
		""													,;//DscEng
		" "													,;//Desc1
		""													,;//DscSpa1
		""													,;//DscEng1
		""													,;//Desc2
		""													,;//DscSpa2
		""													,;//DscEng2
		"0"													,;//Conteud
		"0",;												//ContSpa
		"0",;												//ContEng
		"S",;												//Propri		
		"S"})												//Pyme
		
/*********************************************************************************************
Grava as informacoes do array na tabela SX6
*********************************************************************************************/
dbSelectArea("SX6")
SX6->(DbSetOrder(1))

For i:= 1 To Len(aSx6)
	If DbSeek("  "+aSx6[i,2]) .or. DbSeek(cFil+aSx6[i,2]) 
	    If SX6->X6_TIPO <>"C"
			RecLock("SX6",.F.)
			lInclui := .F.
			For j:=1 To Len(aSx6[i])
				if lInclui .or. !(aEstrut[j] $ "X6_FILIAL|X6_CONTEUD|X6_CONTSPA|X6_CONTENG") //Nao altera os campos jah configurados pelo usuario
					If FieldPos(aEstrut[j])>0
						FieldPut(FieldPos(aEstrut[j]),aSx6[i,j])
					EndIf
				endif
			Next j
			MsUnLock()
		EndIf
	Endif	
Next i

Return
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ VldProcs ³ Autor ³ Thiago Guilherme  ³ Data ³ 05.11.2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Controla mensagem referente aos parâmetro MV_PAR33 e MV_PAR34³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function VldProcs()
LOCAL cProDe  := MV_PAR33
LOCAL cProAte := MV_PAR34

If (!EMPTY(cProDe) .OR. !EMPTY(cProAte)) .AND. !Empty(mv_par14)
	
	If !lMsgProc 
		MsgAlert('Com os parâmetros "Processo de" e "Processo até" preenchidos, apenas os parâmetros "Ano Base", "Mês Base", "Data de Vencimento" e "Operadora" serão considerados para gerar o lote de pagamento.')
		lMsgProc := .T.
	EndIf
EndIf
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³qtdVldRda ºAutor  ³ Totvs			    º Data ³ 26/11/13   	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ verifica rda para pagamento e total de rda                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function qtdVldRda(cRdaDe,cRdaAte,cGrpPag,cMVPLSRDAG,cFiltro,cCopCre,cMarca,lGerPagBlo,dVencto,aCrit,nQtdNO)
local aRet		:= {}
local lRet		:= .F.
default aCrit	:= {}
default nQtdNO	:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Despreza RDA fora do intervalo informado nos parametros iniciais         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cRdaDe+cRdaAte)
	If  !(BAU->BAU_CODIGO >= cRDADe .And. BAU->BAU_CODIGO <= cRDAAte)
		lRet := .t.
	Endif
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Despreza RDA fora do intervalo de Grupos de Pagamento informado nos      ³
//³ parametros iniciais                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRet .and. !Empty(cGrpPag) .And. BAU->(FieldPos("BAU_GRPPAG")) > 0
	If !BAU->BAU_GRPPAG $ cGrpPag
		lRet := .t.
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Despreza RDA generica                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRet .and. BAU->BAU_CODIGO == cMVPLSRDAG
	lRet := .t.
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Despreza RDA conforme filtro                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRet .and. !Empty(cFiltro)
	If !BAU->BAU_TIPPRE $ cFiltro
		lRet := .t.
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Despreza RDA conforme Tipo de Prestador                            	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRet .and. !Empty(cCopCre)
	If !BAU->BAU_COPCRE $ cCopCre
		lRet := .t.
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testa se foi marcado o credenciado atual...                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRet .and. Empty(BAU->BAU_OK)
	lRet := .t.
Endif
         
If !lRet .and. BAU->BAU_OK<>cMarca
	lRet := .t.
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testa caso de rda bloqueada ou nao...                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRet .and. !Empty(BAU->BAU_CODBLO) .and. !lGerPagBlo
	lRet := .t.
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testa vencimento em branco...                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRet .and. Empty(dVencto) .And. ( BAU->BAU_DIAPGT == 0 .Or. BAU->BAU_DIAPGT > 31 )
	nQtdNO ++
	aadd(aCrit,{BAU->BAU_CODIGO,BAU->BAU_NOME,"IN",STR0026}) //"Vencimento invalido para este prestador"
	lRet := .t.
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para analisar se deseja processar a RDA                 ³
//³ Retorno: { lRet , Cod Critica , Descricao Critica }                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !lRet .and. existBlock("PLS470RD")
	aRet := execBLock("PLS470RD",.f.,.f.)
	
	if  ! aRet[1]
		aadd(aCrit,{BAU->BAU_CODIGO,BAU->BAU_NOME,aRet[2],aRet[3]})
		lRet := .t.
	endIf
endIf
         
return(lRet)

//Retorna o saldo liquido de um faturamento gerado para gravacao do campo BAF_VLRLIQ, pois agora posso ter mais de um titulo por rda e o aretorno nao serve mais
Static Function PLSLDLIQTT(cCodOpe,cAno,cMes,cNumLot,cPrefixo,cTipo)
Local cSql			:= ""
Local nSldLiq		:= 0
Default cCodOpe	:= ""
Default cAno		:= ""
Default cMes		:= ""
Default cNumLot	:= ""
Default cPrefixo	:= ""
Default cTipo		:= ""

cSql := "SELECT E2_VALOR, E2_TIPO FROM " + RetSqlName("SE2") + " WHERE E2_FILIAL = '" + xFilial("SE2") + "' AND E2_PLOPELT = '" + cCodOpe + "' AND E2_PLLOTE = '" + cAno+cMes+cNumLot + "' 
cSql += " AND E2_PREFIXO = '" +cPrefixo+ "' AND E2_ORIGEM = 'PLSMPAG' AND D_E_L_E_T_=' '"
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"SLDLIQ",.F.,.T.)

While !SLDLIQ->(Eof())

	If AllTrim(cTipo) == AllTrim(SLDLIQ->E2_TIPO)//Titulo principal - credito
		nSldLiq += SLDLIQ->E2_VALOR
	Else//Demais titulos - debito
		nSldLiq -= SLDLIQ->E2_VALOR
EndIf
	SLDLIQ->(dbSkip())
	
EndDo

SLDLIQ->(dbCloseArea())

Return Iif(nSldLiq >= 0,nSldLiq,0)


Function RetImpTpCo()
Local cTpCo := IIf(!INCLUI,BGQ->BGQ_TIPOCT,M->BGQ_TIPOCT)
Local nRet	:= 20
Local cNat	:= ''

SED->(dbSetOrder(1))
Do Case
	Case cTpCo == '1'
		cNat	:= GetNewPar('MV_PLSNTPF','')
	Case cTpCo == '2'
		cNat	:= GetNewPar('MV_PLSNTPJ','')
	Case cTpCo == '3'
		cNat	:= GetNewPar('MV_PLSNTFT','')
	Case cTpCo == '4'
		cNat	:= GetNewPar('MV_PLSNTHN','')
EndCase		

If !Empty(cNat) .and. SED->(dbSeek(xFilial('SED')+cNat,.F.))
	nRet	:= SED->ED_PERCINS	
EndIf

Return(nRet)	
//-------------------------------------------------------------------
/*/{Protheus.doc} PLSCHKNCAL
Retorna a Data de pagamento atribuída no novo calendário de pagamento para a
o mês atual (olhando o dDataBase)
As 6 regras do novo calendário, por prioridade, são:
1) Informado Ano, Mês e RDA 
2) Informado somente Mês e RDA 
3) Informado somente Ano e RDA
4) Informado somente Ano e Mês
5) Informado somente Mês
6) Informado somente Ano

IMPORTANTE:
Para o funcionamento correto desta função, é necessário estar posicionado no Registro da BAU

@author PLS TEAM
@since 13/05/2016
@version P12
/*/
//-------------------------------------------------------------------
Function PLSCHKNCAL(cMesAux)

Local dRet 	:= CtoD("")
Local cAnoAux	:= AllTrim(Str(Year(dDataBase)))
Local cAnoPag	:= ""
Local cMesPag	:= ""
Local cDiaPag	:= ""
Local lAchou	:= .F.
Local cCalPad	:= ""

//Essas variáveis irão conter o dia encontrado para cada caso, conforme a prioridade definida
Local cDia1	:= "" //Ano + Mês + RDA
Local cDia2	:= "" //Mês + RDA
Local cDia3	:= "" //Ano + RDA
Local cDia4	:= "" //Ano + Mês
Local cDia5	:= "" //Mês
Local cDia6	:= "" //Ano

Default cMesAux	:= StrZero(Month(dDataBase), 2)

B2K->(DbSetOrder(1))

IF !EmpTy(BAU->BAU_CALPGT) //Se há calendário vinculado, já vamos direto nele
	if B2K->(MsSeek(xFilial("B2K")+BAU->BAU_CALPGT))	
		
		//Posicionamos no calendário da referência
		While (B2K->B2K_COD == BAU->BAU_CALPGT) .AND. !(B2K->(EoF()))//(B2K->B2K_ANO <> cAnoAux) .AND. (StrZero(B2K->B2K_MES, 2) <> cMesAux)) .AND. B2K->B2K_STATUS <> "1" .AND. !(B2K->(EoF()))
			
			//Não pode haver situação de incluir o código da RDA em um calendário vinculado, por isso vamos ver só os 3 últimos
			If (B2K->B2K_ANO == cAnoAux) .AND. (B2K->B2K_MES == cMesAux) .AND. B2K->B2K_STATUS == "1"
				cDia4 :=	B2K->B2K_DIAPGT
			elseif (B2K->B2K_MES == cMesAux) .AND. EmpTy(B2K->B2K_ANO) .AND. B2K->B2K_STATUS == "1"
				cDia5 :=	B2K->B2K_DIAPGT
			elseif (B2K->B2K_ANO == cAnoAux) .AND. Empty(B2K->B2K_MES) .AND. B2K->B2K_STATUS == "1"
				cDia6 :=	B2K->B2K_DIAPGT
			EndIf
			
			B2K->(DbSkip())
		EndDo
		
		//Atribui o cDiaX mais específico para o cDia Pag
		If !(empTy(cDia4))
			cDiaPag := StrZero(Val(cDia4), 2)
		elseIf !(empTy(cDia5))
			cDiaPag := StrZero(Val(cDia5), 2)
		elseIf !(empTy(cDia6))
			cDiaPag := StrZero(Val(cDia6), 2)
		EndIf
		
		//Montamos a data, caso haja um cDiaPag
		If !(EmpTy(cDiaPag))
			
			If cMesAux == "12"
				cMesPag := "01"
				cAnoPag := Soma1(cAnoAux)
			else
				cMesPag := Soma1(cMesAux)
				cAnoPag := cAnoAux
			EndIf
			
			dRet 	:= CtoD(cDiaPag + "/" + cMesPag + "/" + cAnoPag)
			lAchou	:= .T.
		EndIf
		
	EndIf
EndIf

//Se não há calendário de pagamento vinculado, ou não foi encontrada referência
If !( lAchou )
	B2J->(DbSetOrder(1))
	
	While (B2J->(B2J_CALPAD) <> "1") .AND. (!(B2J->(EoF())))
		B2J->(Dbskip())
	EndDo
	
	If !(B2J->(Eof()))
		cCalPad := B2J->B2J_COD
		
		If B2K->(MsSeek(xFilial("B2K") + cCalPad))
			//Posicionamos no calendário da referência
			While (B2K->B2K_COD == cCalPad) .AND. !(B2K->(EoF()))//(B2K->B2K_ANO <> cAnoAux) .AND. (StrZero(B2K->B2K_MES, 2) <> cMesAux)) .AND. B2K->B2K_STATUS <> "1" .AND. !(B2K->(EoF()))
				
				If (B2K->B2K_ANO == cAnoAux) .AND. (B2K->B2K_MES == cMesAux) .AND. (B2K->B2K_CODRDA == BAU->BAU_CODIGO) .AND. B2K->B2K_STATUS == "1"
					cDia1 :=	B2K->B2K_DIAPGT
				elseIF (B2K->B2K_MES == cMesAux) .AND. EmpTy(B2K->B2K_ANO) .AND. (B2K->B2K_CODRDA == BAU->BAU_CODIGO) .AND. B2K->B2K_STATUS == "1"
					cDia2 :=	B2K->B2K_DIAPGT
				elseIf (B2K->B2K_ANO == cAnoAux) .AND. Empty(B2K->B2K_MES) .AND. (B2K->B2K_CODRDA == BAU->BAU_CODIGO) .AND. B2K->B2K_STATUS == "1"
					cDia3 :=	B2K->B2K_DIAPGT
				elseIf (B2K->B2K_ANO == cAnoAux) .AND. (B2K->B2K_MES == cMesAux) .AND. EmpTy(B2K->B2K_CODRDA) .AND. B2K->B2K_STATUS == "1"
					cDia4 :=	B2K->B2K_DIAPGT
				elseif (B2K->B2K_MES == cMesAux) .AND. EmpTy(B2K->B2K_ANO) .AND. EmpTy(B2K->B2K_CODRDA) .AND. B2K->B2K_STATUS == "1"
					cDia5 :=	B2K->B2K_DIAPGT
				elseif (B2K->B2K_ANO == cAnoAux) .AND. Empty(B2K->B2K_MES) .AND. EmpTy(B2K->B2K_CODRDA) .AND. B2K->B2K_STATUS == "1"
					cDia6 :=	B2K->B2K_DIAPGT
				EndIf
				
				B2K->(DbSkip())
			EndDo
			
			//Atribui o cDiaX mais específico para o cDia Pag
			If !(empTy(cDia1))
				cDiaPag := StrZero(Val(cDia1), 2)
			elseIf !(empTy(cDia2))
				cDiaPag := StrZerO(Val(cDia2), 2)		
			elseIf !(empTy(cDia3))
				cDiaPag := StrZero(Val(cDia3), 2)	
			elseIf !(empTy(cDia4))
				cDiaPag := StrZero(Val(cDia4), 2)
			elseIf !(empTy(cDia5))
				cDiaPag := StrZero(Val(cDia5), 2)
			elseIf !(empTy(cDia6))
				cDiaPag := Strzero(Val(cDia6), 2)
			EndIf			
			
			//Se não é fim de arquivo, significa que tem registro, então montamos a data
			If !(EmpTy(cDiaPag))
				
				If cMesAux == "12"
					cMesPag := "01"
					cAnoPag := Soma1(cAnoAux)
				else
					cMesPag := Soma1(cMesAux)
					cAnoPag := cAnoAux
				EndIf
				
				dRet 	:= CtoD(cDiaPag + "/" + cMesPag + "/" + cAnoPag)
			EndIf			
		EndIf
	EndIF
EndIf

Return dRet
