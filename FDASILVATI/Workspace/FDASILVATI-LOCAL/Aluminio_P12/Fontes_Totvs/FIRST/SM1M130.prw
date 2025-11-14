#INCLUDE "sm1m130.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"	
#Include "FWMVCDEF.CH"
#include "TBICONN.ch"
#include "ISAMQry.ch"


#define COMISSAO_ESTORNO "X"
#define COMISSAO_MANUAL  "M"

/*/{Protheus.doc} sm1m130
Manutenção de comissão

@author Bruno Akyo Kubagawa
@since 23/12/2013
@version 1.0
/*/
Function sm1m130(lManutCall,nCallOpcx) 
Local lRet := .T. 
Local aRotina    := MenuDef()
Local oBrowse

If nCallOpcx<>Nil 
   if nCallOpcx = 6 
   	   lRet := M1M130CO()  
   endif 

else  

		oBrowse := FWMBrowse():New()
		oBrowse:SetAlias("SE3")
		oBrowse:SetaRotina(aRotina)
		
		// Titulo da Browse
		oBrowse:SetDescription(STR0002) // "Manut. Comissões"
			
		//Legenda
		oBrowse:AddLegend( "Empty(SE3->E3_DATA) .AND.  Empty(SE3->E3_NUMCOM)", "BR_VERMELHO", STR0019	)//"Comissão não paga" 
		oBrowse:AddLegend( "Empty(SE3->E3_DATA) .AND. !Empty(SE3->E3_NUMCOM)", "BR_AMARELO"	, STR0021	)//"Comissão gerada para Ctas. Pagar"
		oBrowse:AddLegend( "!Empty(SE3->E3_DATA).AND. !Empty(SE3->E3_NUMCOM)", "BR_VERDE"	, STR0020	)//"Comissão paga " 
		
		// Remove os botões de navegação na edição ou visualização do model
		oBrowse:SetUseCursor(.F.)
		
		oBrowse:Activate()
		
endif 
		
Return(lRet)                  

/*/{Protheus.doc} M1M130Lege
	Função utilizada para legenda da FWmBrowse

@author Bruno Akyo Kubagawa
@since 05/02/2014
@version 1.0
/*/
Function M1M130Lege(cAlias, nReg, nOpc, nTipo)
Local aRet       := {}

aAdd(aRet,{"Empty(SE3->E3_DATA) .AND.  Empty(SE3->E3_NUMCOM)", "BR_VERMELHO", STR0019}	)//"Comissão não paga" 
aAdd(aRet,{"Empty(SE3->E3_DATA) .AND. !Empty(SE3->E3_NUMCOM)", "BR_AMARELO"	, STR0021}	)//"Comissão gerada para Ctas. Pagar"
aAdd(aRet,{"!Empty(SE3->E3_DATA).AND. !Empty(SE3->E3_NUMCOM)", "BR_VERDE"	, STR0020}	)//"Comissão paga "

aRet := SmSubTitle(aRet, aRet, nTipo)

Return aRet


/*/{Protheus.doc} MenuDef
Definição da rotina

@author Bruno Akyo Kubagawa
@since 23/12/2013
@version 1.0
/*/
Static Function MenuDef() 
Local aRet       := {}

ADD OPTION aRet TITLE STR0003	ACTION 'AxPesqui'     		OPERATION 1  ACCESS 0 //"Pesquisar"
ADD OPTION aRet TITLE STR0004	ACTION 'VIEWDEF.SM1M130' 	OPERATION 2  ACCESS 0 //"Visualizar"
ADD OPTION aRet TITLE STR0005	ACTION 'VIEWDEF.SM1M130' 	OPERATION 3  ACCESS 0 //"Incluir"
If IsAdmin(cUsuario())
	ADD OPTION aRet TITLE STR0006 ACTION 'M1M130A' OPERATION 4 ACCESS 0 //"Alterar"
EndIf
ADD OPTION aRet TITLE STR0007	ACTION 'VIEWDEF.SM1M130'	OPERATION 5  ACCESS 0 //"Excluir"
ADD OPTION aRet TITLE STR0008	ACTION 'AxPrint'	 		OPERATION 7  ACCESS 0 //"Imprimir"
ADD OPTION aRet TITLE STR0010	ACTION 'M1M130' 			OPERATION 9  ACCESS 0 //"Gera Ctas a Pagar"

Return aRet

/*/{Protheus.doc} ModelDef
Model MVC

@author Bruno Akyo Kubagawa
@since 23/12/2013
@version 1.0
/*/
Static Function ModelDef()
Local oStruSE3 := FWFormStruct( 1, "SE3", /*bAvalCampo*/,/*lViewUsado*/ )
Local oModel

oModel := MPFormModel():New("SM1M130",/*bPreValidação*/, {|oModel| PosValid (oModel) },{ |oModel| M130Comit(oModel)}/*bCommit*/,/*bCancel*/)
oModel:AddFields( "SE3MASTER", /*cOwner*/, oStruSE3, /*bLinePre*/,  /*bPosValidacao*/, /*bCarga*/ )
oModel:SetDescription(STR0002) // "Manut. Comissões"

//Verifica se pode excluir
oModel:SetVldActivate({|oModel|M130VldExl(oModel)})

Return oModel

/*/{Protheus.doc} ViewDef
View MVC

@author Bruno Akyo Kubagawa
@since 23/12/2013
@version 1.0
/*/
Static Function ViewDef()
Local oModel     := FWLoadModel( "SM1M130" )
Local oStruSE3   := FWFormStruct( 2, "SE3" )
Local oView  

// Cria o objeto de View
oView := FWFormView():New()
// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )
//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_CAPA", oStruSE3, "SE3MASTER" )
// Força o fechamento da tela ao salvar o model
oView:SetViewCanActivate({|oModel|M130ViewVld(oModel,oView)})
oView:SetCloseOnOk({|| .T.})

Return oView

/*/{Protheus.doc} M130Comit
Realiza a gravação

@param oModel, object, objeto do model

@author Bruno Akyo Kubagawa
@since 23/12/2013
@version 1.0
/*/
Static Function M130Comit(oModel)
Local lRet       := .T.
Local nOperation := oModel:GetOperation()
lRet := FWFormCommit( oModel ) // Salva o Model

If lRet .And. nOperation == MODEL_OPERATION_INSERT .And. oModel:GetValue("SE3MASTER","E3_ORIGEM") == COMISSAO_MANUAL 
	GrvSX6Emp(cEmpAnt,"MV_DOCCOMI",oModel:GetValue("SE3MASTER","E3_NUM"))
EndIf

Return lRet

/*/{Protheus.doc} M130ViewVld
Realiza a validação da View

@param oModel, object, objeto do model
@param oView, object, objeto da view

@author Bruno Akyo Kubagawa
@since 23/12/2013
@version 1.0
/*/
Static Function M130ViewVld(oModel,oView)
Local lRet       := .T.
Local nOperation := oModel:GetOperation()

If nOperation == MODEL_OPERATION_DELETE .And. !(SE3->E3_ORIGEM$COMISSAO_MANUAL) 
	Help(2,"EXCLUIR",STR0056,"") // "Não poderá ser excluído o registro. Somente origem M='Manual'"
	lRet := .F.
EndIF

Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M130Legend³Autor  ³ Fabio Alves Silva     ³ Data ³10/10/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Demonstra a legenda das cores da mbrowse                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina monta uma dialog com a descrição das cores da    ³±±
±±³          ³Mbrowse.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SM1M130		                                                ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M130Legend(nReg)
Local uRetorno := .T.
Local aLegenda := {{"BR_VERMELHO", STR0019 },;
{ "BR_AMARELO" , STR0021 },;
{ "BR_VERDE"   , STR0020 }}
If nReg = Nil
	uRetorno := {}
	Aadd(uRetorno, { {|| Empty(SE3->E3_DATA) .AND.  Empty(SE3->E3_NUMCOM) }	, aLegenda[1][1]})
	Aadd(uRetorno, { {|| Empty(SE3->E3_DATA) .AND. !Empty(SE3->E3_NUMCOM) }  	, aLegenda[2][1]})
	Aadd(uRetorno, { {|| !Empty(SE3->E3_DATA).AND. !Empty(SE3->E3_NUMCOM) }   , aLegenda[3][1]})
	
Else
	BrwLegenda(STR0001,STR0009,aLegenda )	//Legenda
Endif
Return uRetorno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1M130 ³ Autor ³ Fabio Alves Silva        ³ Data ³ 04-05-2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gera as comissões  para o Ctas a pagar           			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M130                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß  
*/
	Function M1M130()
Local nOpca := 0
Local aSays:={}, aButtons:={}
Local aPerg := {;
{"M1M130","01",STR0052,STR0052,STR0052,"mv_ch1","D",8,0,0,"G","","mv_par01","","","",DtoC(dDataBase()),"","","","","","","","","","","","","","","","","","","","",""},;
{"M1M130","02",STR0053,STR0053,STR0053,"mv_ch2","D",8,0,0,"G","","mv_par02","","","",DtoC(dDataBase()+30),"","","","","","","","","","","","","","","","","","","","",""},;
{"M1M130","03",STR0044,STR0044,STR0044,"mv_ch3","C",6,0,0,"G","","mv_par03","","","","      ","","","","","","","","","","","","","","","","","","","","","SAV"},;
{"M1M130","04",STR0048,STR0048,STR0048,"mv_ch4","C",6,0,0,"G","","mv_par04","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SAV"},;
{"M1M130","05",STR0045,STR0045,STR0045,"mv_ch5","D",8,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","",""},;
{"M1M130","06",STR0046,STR0046,STR0046,"mv_ch6","C",10,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","EDE"},;
{"M1M130","07",STR0042,STR0042,STR0042,"mv_ch7","D",8,0,0,"G","","mv_par07","","","",DtoC(dDataBase()),"","","","","","","","","","","","","","","","","","","","",""},;
{"M1M130","08",STR0043,STR0043,STR0043,"mv_ch8","D",8,0,0,"G","","mv_par08","","","",DtoC(dDataBase()+30),"","","","","","","","","","","","","","","","","","","","",""}}

CreateSX1(aPerg)

Pergunte("M1M130",.F.)
AADD(aSays,OemToAnsi( STR0038) )   //"Clique em parãmetros para filtrar os registros."
AADD(aSays,OemToAnsi( STR0032) )   //"As comissões resultantes desse filtro serão agrupadas em um único "
AADD(aSays,OemToAnsi( STR0033) )   //"título que será posteriormente enviado para a área de contas a    "
AADD(aSays,OemToAnsi( STR0034) )   //"pagar. O valor desse título será igual a soma das comissões	    "
AADD(aSays,OemToAnsi( STR0035) )   //"selecionadas neste filtro. O código desse título será  	    "
AADD(aSays,OemToAnsi( STR0036) )   //"automaticamente criado e poderá ser visualizado após a confirmação"
AADD(aSays,OemToAnsi( STR0037) )   //"final desta operação.                                             "

AADD(aButtons, { 5,.T.,{|| Pergunte("M1M130",.T. ) } } )
AADD(aButtons, { 1,.T.,{|o| nOpca:= 1, If( CA130Ok(), o:oWnd:End(), nOpca:=0 ) }} )
AADD(aButtons, { 2,.T.,{|o| o:oWnd:End() }} )
FormBatch( STR0013, aSays, aButtons ,,255,430)  //"Gerar Contas a Pagar"

	If nOpca == 1
		Processa({|lEnd| 	M1M130CO ()})
	Endif
Return ( aPerg )
	
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a data de pagamento está correta e abre  ³
//³ uma caixa de mensagem para confirmar pagamento       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static Function ca130Ok()
Local lRet := .T.
Local aComiss :={}

If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
	dbSelectArea("SE3")
	If MV_PAR03 != SPACE(6)
		dbSetOrder(2)
		dbSeek(xFilial("SE3")+mv_par03+DTOS(mv_par07), .T.)
	Else
		dbSetOrder(4)
		dbSeek(xFilial("SE3")+DTOS(mv_par07), .T.)
	EndIf
	While SE3->(!Eof()) .AND. SE3->E3_DTCOMIS <= mv_par08 .And. SE3->E3_FILIAL == xFilial("SE3") .And. (SE3->E3_PESSOA >= mv_par03 .And. SE3->E3_PESSOA <= mv_par04)
		If Empty(SE3->E3_NUMCOM)
			AAdd( aComiss,{SE3->E3_PESSOA,SE3->E3_NUM, SE3->E3_PARCELA,SE3->E3_SERIE,DTOC(SE3->E3_DTCOMIS),;
			SE3->E3_BASE,SE3->E3_PORC,SE3->E3_COMISS})
		Endif
		dbSelectArea("SE3")
		dbSkip()
	EndDo
	If !M130DCODCAT()
		lRet := .F.
	EndIf	
	If mv_par05 < dDataBase .OR. Len(aComiss)==0
		Help(2,STR0039,STR0040,STR0041)
		lRet := .F.
	Endif
ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
	dbselectarea("SE3")
	dbSetOrder(2)
	If MV_PAR03 != SPACE(6)
		dbSetOrder(2)
		dbSeek(xFilial("SE3")+mv_par03+DTOS(mv_par07), .T.)
	Else
		dbSetOrder(4)
		dbSeek(xFilial("SE3")+DTOS(mv_par07), .T.)
	EndIf
	If mv_par08 < SE3->E3_DTCOMIS .OR. mv_par05 < dDataBase .OR.  !M130DCODCAT()
 		Help(2,STR0039,STR0040,STR0041)
		lRet := .F.  
	Endif   	
EndIf

Return lRet
	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ m130Processa()³ Autor ³ Fabio Alves Silva³ Data ³11.05.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa o pagamento  de Comissoes                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1M130                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function  m130Processa(aArrayE3)
Local oDados     := SmRestContent() 
Local aArrayRet	:= {} 
Local lRet    := .F.
Local aAreaSE3:= SE3->( GetArea() )
Local nCount  := 0
Local nValor  := 0
Local cTitulo := ""
Local lGravou := .F.
Begin Transaction

cTitulo := GetSx8Num("SE2","E2_NUM")
For nCount:=1 to len(aArrayE3)
	If aArrayE3[nCount,1]
		SE3->( DbgoTo(aArrayE3[nCount,13]) )
		Reclock("SE3",.F.)
		SE3->E3_NUMCOM	:= cTitulo
		SE3->( MsUnLock() )
		lGravou := .T.
		nValor += aArrayE3[nCount,14]
	EndIf
Next
If lGravou
	GravaE2(aArrayE3,nCount-1,cTitulo,nValor)
Else
	RollbackSx8()
EndIf
End Transaction

If lGravou

	lRet    := .T.  
	AAdd( aArrayRet,{lRet,cTitulo}) 
	
	if empty(oDados) 
		Aviso(STR0017, STR0016+SE3->E3_NUMCOM,{STR0018})
	endif 
	
EndIf

RestArea(aAreaSe3)

Return(aArrayRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1M130CO  ºAutor  ³Fabio Alves Silva   º Data ³  05/24/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Lista as comissões que estão sendo pagas.                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M1M130CO ()
Local oDados     := SmRestContent() 
Local cTitret  
Local aCampos
Local aHeadCpos:= {}
Local aArrayE3	:= {}
Local aArrayRet := {} 
Local oBrw
Local nSavQual
Local oDlg
Local nOpca    := 0
Local cFilter
Local aAreaSE3:= SE3->( GetArea() )
Local oOk     := LoadBitmap( GetResources(), "LBOK")
Local oNo     := LoadBitmap( GetResources(), "LBNO")
Local lTodas  := .T.
Local oTodos
Local oTotal
Local lRet    := .T.
Local aSize 
Local aObjs 
Local aPosObj 
Local aInfo 
Local lCompart := ( IsAceCentr(1) .AND. !(IsAceCentr(4)) )

if empty(oDados) 
	//Variáveis criadas para fazer o cálculo automático de dimensões da Tela
	aSize 	:= MsAdvSize() 
	aObjs 	:= {}  
	aPosObj 	:= {} 
	aInfo		:={ aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ],0,0} 
endif	


Private nTotal := 0
Private nCount := 0


If Empty(oDados) 
		//--------------------------------------------------
		//Cálculo Automático das Dimensões da Janela        
		//--------------------------------------------------  
		
		//Parte Superior( Marca Todos e Comissao Total) - Fixo 20 Pixels de Altura
		Aadd(aObjs,{100,20,.T.,.F.}) 
		//Grid - Altura e largura calculados dinamicamente.
		Aadd(aObjs,{100,100,.T.,.T.})   
		aPosObj:=MsObjSize(aInfo,aObjs,.F.,.F.)
endif 


If !Empty(oDados)	
	mv_par07 := ctod(oDados[#"iniIssue"]) 
	mv_par08 := ctod(oDados[#"endIssue"]) 
	mv_par03 := oDados[#"iniPersonId"]    
	mv_par04 := oDados[#"endPersonId"]    
	mv_par05 := ctod(oDados[#"payday"]) 
	mv_par06 := oDados[#"categoryCode"] 
	
	If !(M130DCODCAT())
		Help(2,"Código da Categoria Inválido!","Código da Categoria Inválido!","Digite um Código de Categoria válido!")  
		lRet := .F. 
		Return(lRet)
	Endif
		
	If mv_par05 < dDataBase  
		Help(2,STR0039,STR0040,STR0041)  
		lRet := .F.  
		Return(lRet)
	Endif
	
	
Endif 

dbSelectArea("SE3")
SE3->( DbSetOrder(1) )

cFilter := " E3_FILIAL == '" + xFilial("SE3") + "' .And. "
cFilter += " DtoS(E3_DTCOMIS) >= '" + Dtos(mv_par07) + "' .And. Dtos(E3_DTCOMIS) <= '" + Dtos(mv_par08) + "' .And. "
cFilter += " E3_PESSOA  >= '" + mv_par03 + "' .And. E3_PESSOA  <= '" + mv_par04 + "' .And. "
cFilter += " Empty(E3_NUMCOM) " 

SE3->( dbSetFilter({|| &cFilter },cFilter)  ) 
SE3-> ( dbGoTop() )
cVend := SE3->E3_PESSOA
While SE3->( !Eof() ) 
	SF2->( DbSetOrder(1) )
	If (IIF(lCompart, SF2->(MsSeek( SE3->E3_FILORIG + SE3->E3_NUM + SE3->E3_SERIE )) ,;
				 SF2->( MsSeek( xFilial("SF2") + SE3->E3_NUM + SE3->E3_SERIE  ) )) .And. ;
		SF2->F2_EMISSAO >= mv_par01 .And. SF2->F2_EMISSAO <= mv_par02) .Or. SE3->E3_ORIGEM == COMISSAO_MANUAL
	
		AAdd( aArrayE3,{.T.,SE3->E3_PESSOA,SE3->E3_CLIENTE,POSICIONE("SA1",1,SE3->E3_CLIENTE,"A1_NOME"),SE3->E3_NUM, SE3->E3_PARCELA,SE3->E3_SERIE,DTOC(SE3->E3_DTCOMIS),;
		Transform(SE3->E3_BASE,"@E 999,999,999,999.99"),Transform(SE3->E3_PORC,"@E 99.99"),Transform(SE3->E3_COMISS,"@E 999,999,999,999.99"), SE3->E3_PORC2,;
		SE3->( Recno() ), SE3->E3_COMISS})
		
		nTotal += SE3->E3_COMISS
	EndIf
	SE3->( dbSkip() )
	If cVend <> SE3->E3_PESSOA .Or. SE3->( Eof() )
		If Len(aArrayE3) > 0 
			If Empty(oDados)	 
				DEFINE MSDIALOG oDlg FROM aSize[7],0  TO aSize[6],aSize[5] TITLE STR0030 PIXEL //"Comissão Selecionada"
			
				@ aPosObj[1][1]+10,aPosObj[1][2]+12 CHECKBOX oTodos VAR lTodas PROMPT "Marca todos" SIZE 53,8 PIXEL ;
						ON CHANGE {|| nCount := 0 ,aEval(aArrayE3,{|x| nCount++, Marca(aArrayE3,nCount,oBrw,@nTotal,oTotal) }),oBrw:Refresh() } //"Selecionar Todas"
				                  
				@ aPosObj[1][1]+9,aPosObj[1][2]+155 Say " Comissao total:" Size 50,8 Pixel
				@ aPosObj[1][1]+9,aPosObj[1][2]+220 MsGet oTotal Var nTotal Picture PesqPict("SE1","E1_VALOR") When .F. Size 60,5 PIXEL
				
				@ aPosObj[2][1],aPosObj[2][2] LISTBOX oBrw Fields HEADER "",STR0022,STR0083,STR0084,STR0023,STR0024,STR0025,STR0026,STR0027,STR0028,STR0029,STR0085;  //"Vendedor"#"Cliente"#"Nome do Cliente"#"Nr.Título"#"Parcela"#"Série"#"Dt.Comissão"#"Vlr.Base"#"% Vlr.Base"#"Comissão"#"%Base Anterior"
				SIZE aPosObj[2][4]-aPosObj[2][2],aPosObj[2][3]-aPosObj[2][1] ON DBLCLICK (Marca(aArrayE3,oBrw:nAt,oBrw,@nTotal,oTotal) ) PIXEL
				oBrw:SetArray( aArrayE3 )
				oBrw:bLine := { || { If(aArrayE3[ oBrw:nAT,1 ],oOk,oNo) ,aArrayE3[ oBrw:nAT,2 ],aArrayE3[ oBrw:nAT,3 ],aArrayE3[ oBrw:nAT,4 ],aArrayE3[ oBrw:nAT,5 ],aArrayE3[ oBrw:nAT,6 ],aArrayE3[ oBrw:nAT,7 ],aArrayE3[ oBrw:nAT,8 ],aArrayE3[ oBrw:nAT,9 ],aArrayE3[ oBrw:nAT,10 ],aArrayE3[ oBrw:nAT,11 ],aArrayE3[ oBrw:nAT,12 ] } }
			                                             
				ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(VldTotCom(nTotal),(nSavQual:=oBrw:nAT,nOpca:=1,oDlg:End()),)},{||oDlg:End()})
			Else  			  
				nOpca := 1  
			Endif			  
			If nOpca == 1
				Processa({|lEnd| aArrayRet := m130Processa(aArrayE3)}) 
			Endif
			nOpca := 0
			nTotal:= 0
			lTodas:= .T.
				
		EndIf	
		aArrayE3 := {}
		cVend    := SE3->E3_PESSOA
	EndIf	
End

SE3->( DbClearFilter() )

RestArea(aAreaSE3)

if lRet .and. LEN(aArrayRet) > 0
	lRet := aArrayRet[1,1] 
	cTitret := aArrayRet[1,2] 
endif


If !Empty(oDados) 
  if lRet 
     smrestresponse('{"msg":' + SmTrimJson("Título no. " + cTitret + " no contas a pagar foi gerado com sucesso !") + ',' +;
					'"id":' +SmTrimJson(SmRestKeyId({'SE2->E2_NUM','SE2->E2_PARCELA','SE2->E2_TIPO','SE2->E2_PESSOA','SE2->E2_SERIE'}))+ '}')  
  else
  	 smrestresponse('{"msg":"Nenhum título processado através do filtro enviado!"}')  
  endif
Endif 
		


Return(lRet) 

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M130DCODCAT()      ³Fabio Alves Silva     ³ Data ³ 28/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Código da categoria 					             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³		     ³                                                            ³±±
±±³			 ³							                                  ³±±
±±³          ³             												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1M130                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M130DCODCAT()

Local lRet 	:= .T.
Local aArea := {}

If !Empty( mv_par06 )
	
	aArea := getArea()
	
	dbSelectArea("SED")
	dbSeek(xFilial("SED")+mv_par06)
	If !eof() .And. SED->ED_TPCART<>"1" .And. SED->ED_TPCART<>"7"
		mv_par06 := SED->ED_CODCAT
	Else
		Help(2,STR0039,STR0054,STR0055)
		lRet := .F.
	EndIf
	restArea(aArea)
Else
	Help(2,STR0039,STR0054,STR0055)	
  	lRet:=.F.
EndIf

Return ( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M130IncCom ºAutor  ³Rafael Almeida    º Data ³  11/01/10    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±                       
±±ºDesc.     ³Função para inclusão de registros de comissão               º±±
±±³                                                                       ³±±
±±³Parametros³		ExpC1	= Filial.                                     ³±±
±±³					ExpC2	= Código do vendedor.                         ³±±
±±³					ExpC3	= Número da NF de saída.                      ³±±
±±³					ExpC4	= Série da NF de saída.                       ³±±
±±³					ExpC5	= Código do cliente.                          ³±±
±±³					ExpC6	= Código do produto.                          ³±±
±±³					ExpN1	= Valor Bruto.                                ³±±
±±³					ExpN2	= Valro da mercadoria.                        ³±±
±±³					ExpN3	= Percentual de pagamento de acordo com o     ³±±
±±³							  tipo de pagamento. (baixa ou emissão)       ³±±
±±³					ExpC7	= Tipo de pagamento da comissão.              ³±±
±±³                                                                       ³±±
±±³					ExpC8	= Tipo de comissão (V = Venda, P =  Produto,  ³±±
±±³                                             C =  Cliente).            ³±±
±±³					ExpN4	= Percentual de comissao sobre venda, produto ³±±
±±³                           ou cliente.                                 ³±±
±±³					ExpC9	= Número da parcela.                          ³±±
±±³					ExpC10	= Controle para relacionar com a baixa.       ³±±
±±³                                                                       ³±±
±±³                                                                       ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M130IncCom(cFilComi,cVendedor,cDocumento,cSerie,cCliente,cProduto,nValBrut,nValMerc,nPercTip,cTipCom,nPercCom,cParcela,cCtrCom,lBaixa,cDocOrig,cSerOrig,cParcOrig,cItem)
Local	aAreaOld	:= GetArea()                                                                         
Local	nBaseCom	:= 0

Default cVendedor	:= ""
Default cDocumento	:= ""
Default cSerie		:= ""
Default cCliente	:= ""
Default cProduto	:= ""
Default nValBrut	:= 0
Default nValMerc	:= 0
Default nPercTip	:= 0
Default cTipCom		:= ""
Default nPercCom 	:= 0  
Default cParcela	:= ""                                          
Default cCtrCom		:= ""
Default lBaixa    := .F.
Default cDocOrig     := ""
Default cSerOrig     := ""
Default cParcOrig    := ""
Default cItem        := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consiste as variáveis de vendedor, documento e serie.   ³
//³Não gravar caso elas estejam vazias.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cVendedor) .Or. (Empty(cDocumento) .And. Empty(cSerie))
	Help(2,"ERRCOM1",STR0057,"") // "Erro na exclusão da comissão!"
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consiste as variáveis de valor bruto e valor da         ³
//³mercadoria. Não gravar caso elas estejam vazias.        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(nValBrut) .And. Empty(nValMerc)
	Help(2,"ERRCOM2",STR0057,"") // "Erro na exclusão da comissão!"
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consiste a variáveL de percentual. Não gravar caso      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(nPercTip)
	Help(2,"ERRCOM3",STR0057,"") // "Erro na exclusão da comissão!"
	Return Nil
EndIf                                                      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consiste as variáveis de tipo  de comissão (venda,      ³
//³produto ou cliente) e seu percentual. Não gravar caso   ³
//³elas estejam vazias.                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cTipCom) .Or. Empty(nPercCom)
	Help(2,"ERRCOM4",STR0057,"") // "Erro na exclusão da comissão!"
	Return Nil
EndIf        

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a base da comissão será o valor bruto ou o  ³
//³valor da mercadoria.                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nBaseCom := Iif (GetMv("MV_GERCOM") == "1",nValBrut,nValMerc)

dbSelectArea("SE3")
dbSetOrder(1)
Begin Transaction
	RecLock("SE3",.T.)
	SE3->E3_FILIAL  := xFilial("SE3")
	SE3->E3_PESSOA  := cVendedor
	SE3->E3_PORC    := ((nPercCom/100)*nPercTip)
	SE3->E3_NUM     := cDocumento
	SE3->E3_PARCELA := cParcela
	SE3->E3_SERIE   := cSerie
	
	If isInCallStack("PF110Comis")
		SE3->E3_DTCOMIS := IIf(GetMV("MV_DTCOMIS") == 1 .And. !Empty(cCtrCom), Posicione("SE5", 12, cCtrCom, "E5_DTCRED"), dDataBase())
	Else
		If lBaixa .And. SE1->E1_STATUS <> "4" .And. !Empty(cCtrCom)
			SE3->E3_DTCOMIS := Posicione("SE5", 12, cCtrCom, "E5_DTCRED") //Utilizar o Identificador unico da SE5, para verificar corretamente a Dt. em caso de baixa parcial.
		Else
			SE3->E3_DTCOMIS := dDataBase()
		EndIf
	EndIf
		
	SE3->E3_BASE    := nBaseCom
	SE3->E3_COMISS  := SE3->E3_PORC*SE3->E3_BASE/100
	SE3->E3_FILORIG := Iif(Empty(cFilComi),cFilAnt,cFilComi)  
	SE3->E3_CLIENTE := Iif(cTipCom$"C",cCliente,"")
	SE3->E3_PRODUTO := Iif(cTipCom$"P",cProduto,"")
	SE3->E3_TIPO    := cTipCom
	SE3->E3_CTRCOM  := cCtrCom
	If !lBaixa
		SE3->E3_ORIGEM  := "E"
	Else
		SE3->E3_ORIGEM  := "B"
		SE3->E3_TITORIG := cDocOrig
		SE3->E3_SERORIG := cSerOrig
		SE3->E3_PARORIG := cParcOrig
	EndIf
	SE3->E3_ITEM := cItem
	SE3->(MsUnlock())
		
End Transaction

RestArea(aAreaOld)
	
Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M130ExcCom ºAutor  ³Rafael Almeida    º Data ³  11/01/10    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±                       
±±ºDesc.     ³Função para exclusão de registros de comissão               º±±
±±³                                                                       ³±±
±±³Parametros³		ExpC1	= Código do vendedor.                         ³±±
±±³					ExpC2	= Número da NF de saída.                      ³±±
±±³					ExpC3	= Série da NF de saída.                       ³±±
±±³                                                                       ³±±
±±³                                                                       ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M130ExcCom(cVendedor,cDocumento,cSerie,cCtrCom)
	
Local	aAreaOld	:= GetArea()                                                                         
//Local	nBaseCom	:= 0

Default cVendedor	:= ""
Default cDocumento	:= ""
Default cSerie		:= ""     
Default cCtrCom		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consiste as variáveis de vendedor, documento e serie.   ³
//³Não gravar caso elas estejam vazias.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cVendedor) .Or. (Empty(cDocumento) .And. Empty(cSerie))
	Help(2,"ERRCOM1",STR0057,"") // "Erro na exclusão da comissão!"
	Return .F.
EndIf   

dbSelectArea("SE2")  
dbSetOrder(1)

If Empty(cCtrCom)
	Begin Transaction
		dbSelectArea("SE3")
		dbSetOrder(1)
		dbSeek(xFilial("SE3")+cVendedor+cDocumento+cSerie)
		While SE3->(!Eof()) .And. cVendedor == SE3->E3_PESSOA .And. cDocumento == SE3->E3_NUM .And. cSerie == SE3->E3_SERIE
			If !Empty(SE3->E3_NUMCOM)             
				dbSelectArea("SE2")
				dbSeek(xFilial("SE2")+SE3->E3_NUMCOM+SE3->E3_PARCELA+"9"+SE3->E3_PESSOA+SE3->E3_SERIE)
				If SE2->(!Eof())                                          		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se existe baixa no contas a pagar da comissão. ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If SE2->E2_SALDO <> SE2->E2_VALOR 
						Help(2,"EXCCOM1",STR0057,STR0058) // "Erro na exclusão da comissão!" ### "Já existem baixas para a comissão!"
						Return .F.
					EndIf    
					RecLock("SE2",.F.)
					SE2->(dbDelete())
					SE2->(MsUnlock())           
					
				EndIf
				
			EndIf  
			RecLock("SE3",.F.)
			SE3->(dbDelete())
			SE3->(MsUnlock())
		
			SE3->(dbSkip())
		EndDo
	End Transaction
Else
	Begin Transaction
		dbSelectArea("SE3")
		dbSetOrder(7)
		dbSeek(xFilial("SE3")+cCtrCom)
		While SE3->(!Eof()) .And. cCtrCom == SE3->E3_CTRCOM
			If !Empty(SE3->E3_NUMCOM)             
				dbSelectArea("SE2")
				dbSeek(xFilial("SE2")+SE3->E3_NUMCOM+SE3->E3_PARCELA+"9"+SE3->E3_PESSOA+SE3->E3_SERIE)
				If SE2->(!Eof())                                          		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se existe baixa no contas a pagar da comissão. ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If SE2->E2_SALDO <> SE2->E2_VALOR 
						Help(2,"EXCCOM1",STR0057,STR0058) // "Erro na exclusão da comissão!" ### "Já existem baixas para a comissão!"
						Return .F.
					EndIf    
					RecLock("SE2",.F.)
					SE2->(dbDelete())
					SE2->(MsUnlock())           
					
				EndIf
				
			EndIf  
			RecLock("SE3",.F.)
			SE3->(dbDelete())
			SE3->(MsUnlock())
		
			SE3->(dbSkip())
		EndDo
	End Transaction
EndIf
RestArea(aAreaOld)
	
Return .T.   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M130VExcCo ºAutor  ³Rafael Almeida    º Data ³  13/01/10    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±                       
±±ºDesc.     ³Função para exclusão de registros de comissão               º±±
±±³                                                                       ³±±
±±³Parametros³		ExpC1	= Código do vendedor.                         ³±±
±±³					ExpC2	= Número da NF de saída.                      ³±±
±±³					ExpC3	= Série da NF de saída.                       ³±±
±±³                                                                       ³±±
±±³                                                                       ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M130VExcCo(cVendedor,cDocumento,cSerie)
Local aAreaOld := GetArea()       
Local lRet     := .T.

dbSelectArea("SE3")
dbSetOrder(1)

dbSeek(xFilial("SE3")+cVendedor+cDocumento+cSerie)

While SE3->(!Eof()) .And. cVendedor == SE3->E3_PESSOA .And.;
                        cDocumento == SE3->E3_NUM .And. cSerie == SE3->E3_SERIE .and. lRet

	If !Empty(SE3->E3_NUMCOM)            
		Help(2,"EXCCOM1",STR0049,STR0050 + cVendedor + " " + STR0051 + "     " + SE3->E3_NUMCOM) 
  		lRet:=  .F.
	Endif

    SE3->(dbSkip())

EndDo
RestArea(aAreaOld)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M130ComBx ºAutor  ³Rafael Almeida    º Data ³  19/01/10     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±                       
±±ºDesc.     ³Função para gerar comissão na baixa.                        º±±
±±³                                                                       ³±±
±±³Parametros³		ExpC1	= Número da NF de saída.                      ³±±
±±³					ExpC2	= Série da NF de saída.                       ³±±
±±³                                                                       ³±±
±±³                                                                       ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºCálculo para base de comissão:                                         º±±
±±ºBase de Cálculo :=                                                     º±±
±±º	(Valor do produto ou venda / Quantidade de parcelas * percentual pago º±±
±±º	do título)                                                            º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M130ComBx(cDocumento, cSerie, nValTit, nValPag, cCtrCom, cDocOrig, cSerOrig, cParcOrig, lVend, nVlRen, nVlRenTot, nVlBaixa, nImpIPI, nImpST, cPessoa, nDesc, nJuros, cFilOrig)

Local aAreaOld 	 := GetArea()
Local nPercPag	 := 1   
Local nValBrut	 := 0
Local nValMerc	 := 0  
Local nPropor    := 0
Local nComiss    := 0
Local cParcela	 := 0
Local nImpTot    := 0
Local nImpIte    := 0
Local nImposto   := nImpIPI + nImpST
Local dEmiss     := GetMv("MV_DTCOM")
Local aFilial    := {}
Local nX         := 0
Local aAreaX2    := XX2->( GetArea() )
Local lComBaix	:= GetMv("MV_COMBAIX")

Default cDocumento	:= ""
Default cSerie		:= ""
Default nValTit		:= 1
Default nValPag		:= 1              
Default cCtrCom		:= ""
Default cDocOrig     := ""
Default cSerOrig     := ""
Default cParcOrig    := ""
Default lVend        := .F.
Default nVlRen       := 1
Default nVlRenTot    := 1
Default nVlBaixa     := 1
DEFAULT cPessoa		:= ""
Default nDesc			:= 0
Default nJuros		:= 0
Default cFilOrig		:= ""

//Caso o modulo financeiro seja centralizado, mas o modulo de faturamento não seja,
//é necessário verificar filial a filial na SF2
If SmModCent(xFilial(), "Financeiro") .And. !SmModCent(xFilial(), "Faturamento")
	DbSelectArea("XX2")
	DbSetOrder(1)
	DbSeek(AllTrim(xFilial("SE1")))
	While XX2->(!Eof()) .And. XX2->XX2_GRUPO == AllTrim(xFilial("SE1"))
		Aadd(aFilial, XX2->XX2_GRUPO+XX2->XX2_CODFIL)
		XX2->(DbSkip())
	EndDo
	RestArea(aAreaX2)
Else
	aFilial := {xFilial("SF2")}
	cPessoa		:= ""
EndIf

For nX := 1 to Len(aFilial)
	dbSelectArea("SF2")
	dbSetOrder(1)
	dbSeek(aFilial[nX]+cDocumento+cSerie+cPessoa)
	 
	If Empty(cDocumento) .Or. (nValTit == nImposto .And. GetMv("MV_GERCOM") == "2" .And. SF2->F2_DTDIGIT >= dEmiss)
		Loop
	EndIf  
	
	If !Empty(cFilOrig) .And. SF2->F2_FILORIG <> cFilOrig
		Loop
	EndIF
	 
	If SF2->(!Eof()) .And. SF2->F2_FILIAL == aFilial[nX] .And. SF2->F2_DOC == cDocumento .And. SF2->F2_SERIE == cSerie 
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Não gerar comissão para notas sem vendedor.             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(SF2->F2_VEND1) .And. Empty(SF2->F2_VEND2) .And. Empty(SF2->F2_VEND3)
			Loop
		EndIf 
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula a base da comissão de acordo com a proporcao    ³
		//³de uma possivel baixa parcial e com o valor base        ³
		//³da comissao com impostos ou sem impostos (MV_GERCOM)    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
		nPropor  := (nValTit/SF2->F2_BASEDUP)
		nPercPag := (nValPag/nValTit)
		nValBrut := nValPag - nPropor * nPercPag * (SF2->F2_FRETE + SF2->F2_DESPESA)
		nValMerc := nValBrut - nImposto * nPercPag
		cParcela := cParcOrig
		
		If lVend 
			nValBrut := nVlBaixa*(nVlRen/nVlRenTot)
		EndIf
		
		If lComBaix
			If nDesc != 0 .Or. nJuros != 0
				nValBrut := nValBrut - nDesc + nJuros
				nValMerc := nValMerc - nDesc + nJuros
			EndIf
		EndIf
	
		If !Empty(SF2->F2_VEND1) .And. SF2->F2_PBAIXA1 > 0          
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Comissão sobre a venda na baixa.  Vendedor 1            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SF2->F2_COMIS1 > 0
				M130IncCom(SE1->E1_FILORIG,SF2->F2_VEND1,SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_PESSOA,,nValBrut,;
							nValMerc,SF2->F2_PBAIXA1,"V",SF2->F2_COMIS1,cParcela,cCtrCom,.T.,cDocOrig,cSerOrig,cParcOrig)
			EndIf
			
			If SF2->F2_COMCLI > 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Comissão sobre o cliente na baixa.  Vendedor 1           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				M130IncCom(SE1->E1_FILORIG,SF2->F2_VEND1,SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_PESSOA,,nValBrut,;
							nValMerc,SF2->F2_PBAIXA1,"C",SF2->F2_COMCLI,cParcela,cCtrCom,.T.,cDocOrig,cSerOrig,cParcOrig)
			EndIf
		EndIf
		
		If !Empty(SF2->F2_VEND2) .And. SF2->F2_PBAIXA2 > 0 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Comissão sobre a venda na baixa.  Vendedor 2            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SF2->F2_COMIS2 > 0
				M130IncCom(SE1->E1_FILORIG,SF2->F2_VEND2,SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_PESSOA,,nValBrut,;
							nValMerc,SF2->F2_PBAIXA2,"V",SF2->F2_COMIS2,cParcela,cCtrCom,.T.,cDocOrig,cSerOrig,cParcOrig)
			EndIf
			
			If SF2->F2_COMCLI > 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Comissão sobre o cliente na baixa.  Vendedor 2           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				M130IncCom(SE1->E1_FILORIG,SF2->F2_VEND2,SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_PESSOA,,nValBrut,;
							nValMerc,SF2->F2_PBAIXA2,"C",SF2->F2_COMCLI,cParcela,cCtrCom,.T.,cDocOrig,cSerOrig,cParcOrig)
			EndIf
	
		EndIf
		
		If !Empty(SF2->F2_VEND3) .And. SF2->F2_PBAIXA3 > 0 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Comissão sobre a venda na baixa.  Vendedor 3            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SF2->F2_COMIS3 > 0
				M130IncCom(SE1->E1_FILORIG,SF2->F2_VEND3,SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_PESSOA,,nValBrut,;
							nValMerc,SF2->F2_PBAIXA3,"V",SF2->F2_COMIS3,cParcela,cCtrCom,.T.,cDocOrig,cSerOrig,cParcOrig)
			EndIf
			
			If SF2->F2_COMCLI > 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Comissão sobre o cliente na baixa.  Vendedor 3           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				M130IncCom(SE1->E1_FILORIG,SF2->F2_VEND3,SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_PESSOA,,nValBrut,;
							nValMerc,SF2->F2_PBAIXA3,"C",SF2->F2_COMCLI,cParcela,cCtrCom,.T.,cDocOrig,cSerOrig,cParcOrig)
			EndIf
		EndIf                                          
	
		If nImpIPI > 0 
			nImpTot += SF2->F2_VALIPI
		EndIf
		If nImpST > 0 
			nImpTot += SF2->F2_ICMSRET
		EndIf
		dbSelectArea("SD2")
		dbSetOrder(1)
		dbSeek(aFilial[nX]+SF2->F2_DOC+SF2->F2_SERIE)
		While SD2->(!Eof()) .And. SF2->F2_DOC == SD2->D2_DOC .And. SF2->F2_SERIE == SD2->D2_SERIE
			If SF2->F2_DTDIGIT >= dEmiss  
				nValBrut := (( SD2->D2_BASEDUP - (SD2->D2_FRETE + SD2->D2_DESPESA)) * nPropor) * nPercPag
				nImpIte := 0
				If nImpIPI > 0 
					nImpIte += SD2->D2_VALIPI
				EndIf
				If nImpST > 0 
					nImpIte += SD2->D2_ICMSRET
				EndIf	
				nValMerc := nValBrut - (nImposto * nImpIte / nImpTot) * nPercPag
			Else
				nValBrut := (( SD2->D2_BASEDUP - SD2->D2_FRETE - SD2->D2_DESPESA ) * nPropor) * nPercPag
				nValMerc := ( ( SD2->D2_TOTAL - SD2->D2_VALDESC ) * nPropor) * nPercPag
			EndIf
			If SD2->(D2_COMISS) > 0 .And. SD2->D2_BASEDUP > 0
				
				If !Empty(SF2->F2_VEND1) .And. SF2->F2_PBAIXA1 > 0                  
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Comissão sobre o produto na baixa.  Vendedor 1          ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					M130IncCom(SE1->E1_FILORIG,SF2->F2_VEND1,SD2->D2_DOC,SD2->D2_SERIE,SF2->F2_PESSOA,SD2->D2_CODPROD,nValBrut,;
								nValMerc,SF2->F2_PBAIXA1,"P",SD2->D2_COMISS,cParcela,cCtrCom,.T.,cDocOrig,cSerOrig,cParcOrig,SD2->D2_ITEM)
			
				EndIf
				
				If !Empty(SF2->F2_VEND2) .And. SF2->F2_PBAIXA2 > 0 
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Comissão sobre o produto na baixa.  Vendedor 2          ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					M130IncCom(SE1->E1_FILORIG,SF2->F2_VEND2,SD2->D2_DOC,SD2->D2_SERIE,SF2->F2_PESSOA,SD2->D2_CODPROD,nValBrut,;
								nValMerc,SF2->F2_PBAIXA2,"P",SD2->D2_COMISS,cParcela,cCtrCom,.T.,cDocOrig,cSerOrig,cParcOrig,SD2->D2_ITEM)
				EndIf
				
				If !Empty(SF2->F2_VEND3) .And. SF2->F2_PBAIXA3 > 0              
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Comissão sobre o produto na baixa.  Vendedor 3          ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					M130IncCom(SE1->E1_FILORIG,SF2->F2_VEND3,SD2->D2_DOC,SD2->D2_SERIE,SF2->F2_PESSOA,SD2->D2_CODPROD,nValBrut,;
								nValMerc,SF2->F2_PBAIXA3,"P",SD2->D2_COMISS,cParcela,cCtrCom,.T.,cDocOrig,cSerOrig,cParcOrig,SD2->D2_ITEM)
				EndIf            
			EndIf
			
			//-------------------------------------------------------------------------------
			//Caso possua regra de comissão inclui o valor APENAS para o PRIMEIRO vendedor.
			//-------------------------------------------------------------------------------
			If SD2->D2_RGCOMIS > 0 .And. SD2->D2_BASEDUP > 0			
				If !Empty(SF2->F2_VEND1) .And. SF2->F2_PBAIXA1 > 0                  
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Comissão sobre o produto na baixa.  Vendedor 1          ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nComiss :=  SD2->(D2_COMISS+D2_RGCOMIS)	
					M130IncCom(SE1->E1_FILORIG,SF2->F2_VEND1,SD2->D2_DOC,SD2->D2_SERIE,SF2->F2_PESSOA,SD2->D2_CODPROD,nValBrut,;
								nValMerc,SF2->F2_PBAIXA1,"P",nComiss,cParcela,cCtrCom,.T.,cDocOrig,cSerOrig,cParcOrig,SD2->D2_ITEM)
			
				EndIf
			EndIf
			
			SD2->(dbSkip())
		EndDo

	EndIf
Next nX

RestArea(aAreaOld)
Return Nil


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GravE2        ³Wellington A dos Santos    ³ Data ³ 28/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava pagamento da comissao                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³		     ³                                                            ³±±
±±³			 ³							                                  ³±±
±±³          ³             												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1M130                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaE2(aArrayE3,nCount,cTitulo,nValor,cFilComi)
Local oDados     := SmRestContent() 

If !Empty(oDados)	
	mv_par05 := ctod(oDados[#"payday"]) 
	mv_par06 := oDados[#"categoryCode"] 
Endif	
      
Reclock ("SE2",.T.)
SE2->E2_FILIAL := xFilial("SE2")
SE2->E2_NUM 	:= cTitulo
SE2->E2_TIPO 	:=  "9"
SE2->E2_PESSOA  := aArrayE3[nCount,2]
SE2->E2_NOME 	:= Posicione ("SA1",1,aArrayE3[nCount,2],"A1_NOME")
SE2->E2_EMISSAO := dDataBase()
SE2->E2_CODCAT  := mv_par06
SE2->E2_VENCORI := mv_par05
SE2->E2_VENCTO  := mv_par05
SE2->E2_VENCREA := mv_par05
SE2->E2_VALOR   := nValor
SE2->E2_SALDO   := SE2->E2_VALOR
SE2->E2_ORIGEM  := "SM1M130"
SE2->E2_FILORIG := Iif(Empty(cFilComi),cFilAnt,cFilComi)
SE2->E2_FLUXO	:= "1" //"Sim"
SE2->E2_CNAB 	:= "2" //"Nao"
SE2->E2_MOEDA	:= "1"
MsUnlock()

If __lSx8
	ConfirmSx8()
Else
	RollBackSx8()
EndIf

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GravE2        ³Wellington A dos Santos    ³ Data ³ 28/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava pagamento da comissao                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³		     ³                                                            ³±±
±±³			 ³							                                  ³±±
±±³          ³             												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1M130                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static function Marca(aArrayE3,nAt,oBrw,nTotal,oTotal)

If !aArrayE3[nAt,1]
	nTotal += aArrayE3[nAt,14]
Else
	nTotal -= aArrayE3[nAt,14]
EndIf
aArrayE3[nAt,1] := !aArrayE3[nAt,1] 
oBrw:Refresh() 
oTotal:Refresh() 
Return

/*/{Protheus.doc} M130EstCom
Realiza a execução, a partir da inclusão do documento de devolução, a gravação das comissoes

@param lInc, logic, indica se é inclusao ou exclusao
@param aColsSD1, array, array com informações dos itens do documento de devolução
@param aHdrSD1,  array, array com campos dos itens do documento de devolução
@param cDoc, caracter, Numero do documento de devolução
@param cSerie, caracter, Seire do documento de devolução
@param cPessoa, caracter, Codigo da pessoa

@author Bruno Akyo Kubagawa
@since 23/12/2013
@version 1.0
/*/
Function M130EstCom(lInc,aColsSD1,aHdrSD1,cDoc,cSerie,cPessoa)
Local nRecSF2    := 0
Local nOrdSF2    := 0
Local i
Local aComissoes := {}
Local aComOrig   := {}
Local cCtrCom    := ""
Local nNFOri     :=	0
Local nSerieOri  := 0
Local nItemOri   := 0
Local nItemTot   := 0
Local aAux       := {}
Local aNotas     := {}
Local aTpCom     := {}
Local lSalva     := .F.
Local oLog       := Logger():New(STR0066) // "Estorno de Comissão"
Local nOpc       := 0
Local nPosVlCom  := 0

If lInc
	nOpc := 3
Else
	nOpc := 5
EndIf

Default aHdrSD1  := {}
Default aColsSD1 := {}
Default cDoc     := ""
Default cSerie   := ""
Default cPessoa  := ""
Default lInc     := .T. 

// Busca todos os documentos de saída que foram vinculados com o documento de devoluçao
nNFOri     := aScan(aHdrSD1,{|x| AllTrim(x[2]) == "D1_NFORI"})
nSerieOri  := aScan(aHdrSD1,{|x| AllTrim(x[2]) == "D1_SERIORI"})
nItemOri   := aScan(aHdrSD1,{|x| AllTrim(x[2]) == "D1_ITEMORI"})
nItemTot   := aScan(aHdrSD1,{|x| AllTrim(x[2]) == "D1_TOTAL"})

dbSelectArea("SF2")
nRecSF2 := SF2->(Recno())
nOrdSF2 := SF2->(IndexOrd())

// Busca todas comissoes
SF2->(DbSetOrder(1)) // F2_FILIAL+F2_DOC+F2_SERIE+F2_PESSOA+F2_TIPO
For i := 1 To Len(aColsSD1)
	
	If !aColsSD1[i][Len(aColsSD1[i])]
		lSalva := .F.
		If lInc .And. aScan(aNotas, { |X| X == xFilial("SF2")+aColsSD1[i][nNFOri]+aColsSD1[i][nSerieOri]+cPessoa+"1"} ) == 0  
			aAdd(aNotas, xFilial("SF2")+aColsSD1[i][nNFOri]+aColsSD1[i][nSerieOri]+cPessoa+"1" ) 
			cCtrCom := SmGetSX8("SE5", "E5_CTRCOM", 12)
			lSalva := .T.
		EndIf
		
		If SF2->(DbSeek(xFilial("SF2")+aColsSD1[i][nNFOri]+aColsSD1[i][nSerieOri]+cPessoa+"1"))
			GetRegSE3(lInc, SF2->F2_VEND1, SF2->F2_COMIS1, SF2->F2_DOC, SF2->F2_SERIE, i, aColsSD1[i][nItemOri], cDoc, cSerie, cPessoa, cCtrCom, @aComissoes, @aComOrig ,@aAux)
			GetRegSE3(lInc, SF2->F2_VEND2, SF2->F2_COMIS2, SF2->F2_DOC, SF2->F2_SERIE, i, aColsSD1[i][nItemOri], cDoc, cSerie, cPessoa, cCtrCom, @aComissoes, @aComOrig ,@aAux)
			GetRegSE3(lInc, SF2->F2_VEND3, SF2->F2_COMIS3, SF2->F2_DOC, SF2->F2_SERIE, i, aColsSD1[i][nItemOri], cDoc, cSerie, cPessoa, cCtrCom, @aComissoes, @aComOrig ,@aAux)
		EndIf
		
		If lSalva 
			If __lSX8
				ConfirmSx8()
			Else
				RollBackSx8()
			EndIf
		EndIf
	EndIf	
Next

SF2->(DbSetOrder(nOrdSF2))
SF2->(DbGoTo(nRecSF2))

If lInc .And. Len(aComissoes) > 0 .And. Len(aComOrig) > Len(aComissoes)
	aComOrig := ChkComissao(aComOrig)
	nPosVlCom  := aScan(aComissoes[1],{ |X| X[1] == "E3_COMISS"})
	aTpCom := aClone(aComissoes)
	aTpCom := ChkComissao(aTpCom)
	For i := 1 To Len(aComOrig)
		If (nPos := aScan(aTpCom,{ |X| X[1] == aComOrig[i][1]})) > 0
			nDif := ABS(aComOrig[i][3]) - ABS(aTpCom[nPos][3])
			If nDif == 0.01 
				aComissoes[aTpCom[nPos][2]][nPosVlCom][2] -= nDif
			ElseIf nDif == -0.01
				aComissoes[aTpCom[nPos][2]][nPosVlCom][2] += nDif
			EndIf
		EndIf
	Next
EndIf

For i := 1 To Len(aComissoes)
	EstComi(aComissoes[i],nOpc,oLog)
Next

oLog:Show()
oLog:Finalize()

Return nil

/*/{Protheus.doc} GetRegSE3
Realiza o tratamento de buscas das comissoes geradas para cada vendedor
@param lInc, logic, indica se é inclusao ou exclusao
@param cVend, caracter, codigo do vendedor
@param nComis, numeric, valor da comissao do vendedor
@param cDoc, caracter, documento de saida
@param cSerie, caracter, serie do documento de saida
@param nItem, numeric, numeracao do item do documento de entrada
@param cItemOri, caracter, numero do item do documento de saida
@param cDocEntr, caracter, documento de entrada
@param cSerEntr, caracter, serie documento de entrada
@param cPessoa, caracter, codigo da pessoa
@param cCtrCom, caracter, numero de controle
@param aComissoes, array, array para armazenar as comissoes estornadas
@param aComOrig, array, array para armazenar as comissoes geradas
@param aAux, array, array auxiliar

@author Bruno Akyo Kubagawa
@since 23/12/2013
@version 1.0
/*/
Static Function GetRegSE3(lInc, cVend, nComis, cDoc, cSerie, nItem, cItemOri, cDocEntr, cSerEntr, cPessoa, cCtrCom, aComissoes, aComOrig, aAux)
Local nEstComi   := GetMv("MV_ESTCOMI")
Local aReg       := {}
Local nTotDev    := 0
Local nTotItDev  := 0
Local nValBrut   := 0
Local nValMerc   := 0
Local nTotVenda  := 0
Local nItValBrut := 0
Local nItValMerc := 0
Local nTotItVenda:= 0
DbSelectArea("SE3")
SE3->(DbSetOrder(1)) //E3_FILIAL+E3_PESSOA+E3_NUM+E3_SERIE

DbSelectArea("SD2")
SD2->(DbSetOrder(1)) //D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO+D2_ITEM
If !Empty(cVend) .And. nComis > 0 .And. ;
	SE3->(DbSeek(xFilial("SE3") + cVend + cDoc + cSerie))
	nTotDev    := MaFisRet(,"NF_TOTAL")
	nTotItDev  := MaFisRet(nItem,"IT_TOTAL")
	nValBrut := SF2->F2_BASEDUP - SF2->F2_FRETE - SF2->F2_DESPESA
	nValMerc := SF2->F2_VALMERC - SF2->F2_VALDESC
	nTotVenda := Iif (GetMv("MV_GERCOM") == "1", nValBrut, nValMerc)
	If SD2->(DbSeek(xFilial("SE3") + cDoc + cSerie + cPessoa + SF2->F2_TIPO + cItemOri))
		nItValBrut := SD2->D2_BASEDUP - SD2->D2_FRETE - SD2->D2_DESPESA
		nItValMerc := SD2->D2_TOTAL - SD2->D2_VALDESC
		nTotItVenda := Iif (GetMv("MV_GERCOM") == "1",nItValBrut,nItValMerc)
	EndIf

	While SE3->(!Eof()) .And. SE3->(E3_FILIAL+E3_PESSOA+E3_NUM+E3_SERIE) == xFilial("SE3") + cVend + cDoc + cSerie
		

		// Inclusão de documento de entrada (devolução), que não tenha sido gerado manualmente e nem estorno e
		// Que a data da geração do documento de entrada (devolução) menos a data da comissão respeite o parametro MV_ESTCOMI
		If lInc 
			If AllTrim(SE3->E3_TIPO) == "P" 
				If (aScan(aAux,{|X| X == SE3->(E3_FILIAL+E3_PESSOA+E3_NUM+E3_SERIE+E3_ITEM+E3_ORIGEM+E3_PARCELA+E3_TIPO+AllTrim(STR(SE3->E3_PORC)))}) > 0) .Or. ;
					(AllTrim(SE3->E3_TIPO) == "P" .And. !Empty(SE3->E3_ITEM) .And. !AllTrim(SE3->E3_ITEM) == AllTrim(cItemOri))
					SE3->(DbSkip())
					Loop
				EndIf
				aAdd(aAux,SE3->(E3_FILIAL+E3_PESSOA+E3_NUM+E3_SERIE+E3_ITEM+E3_ORIGEM+E3_PARCELA+E3_TIPO+AllTrim(STR(SE3->E3_PORC))))
			Else
				If (aScan(aAux,{|X| X == SE3->(E3_FILIAL+E3_PESSOA+E3_NUM+E3_SERIE+E3_ITEM+E3_ORIGEM+E3_PARCELA+E3_TIPO)}) > 0)
					SE3->(DbSkip())
					Loop
				EndIf
				aAdd(aAux,SE3->(E3_FILIAL+E3_PESSOA+E3_NUM+E3_SERIE+E3_ITEM+E3_ORIGEM+E3_PARCELA+E3_TIPO))
			EndIf

			If !(SE3->E3_ORIGEM $ COMISSAO_ESTORNO+"|"+COMISSAO_MANUAL) .And. ; 
				nEstComi <> 0 .And. (nEstComi == - 1 .Or. ((dDataBase() - SE3->E3_DTCOMIS) <= nEstComi)) 
							
				If AllTrim(SE3->E3_TIPO) == "P"
					nValor := nTotItDev/nTotItVenda
				ElseIf AllTrim(SE3->E3_TIPO) $ "C|V"
					nValor := nTotDev/nTotVenda
				Else
					If GetMv("MV_GERCOM") != "2"
						nValor := nTotDev/nTotVenda
					Else
						nValor := 1
					Endif
				EndIf
	
				aReg := {}
				aAdd(aReg, {"E3_FILIAL" ,xFilial("SE3")} ) 
				aAdd(aReg, {"E3_PESSOA" ,SE3->E3_PESSOA} )
				aAdd(aReg, {"E3_NUM"    ,SE3->E3_NUM} )
				aAdd(aReg, {"E3_SERIE"  ,SE3->E3_SERIE} )
				aAdd(aReg, {"E3_PARCELA",SE3->E3_PARCELA} )
				aAdd(aReg, {"E3_ORIGEM" ,COMISSAO_ESTORNO}) // Estorno
				aAdd(aReg, {"E3_ITEM"   ,SE3->E3_ITEM})
				aAdd(aReg, {"E3_PORC"   ,SE3->E3_PORC})
				aAdd(aReg, {"E3_DTCOMIS",dDataBase()})
				aAdd(aReg, {"E3_BASE"   ,SE3->E3_BASE*nValor})
				aAdd(aReg, {"E3_COMISS" ,((SE3->E3_BASE*nValor)*(SE3->E3_PORC/100))*-1}) 
				aAdd(aReg, {"E3_FILORIG",SE3->E3_FILORIG}) 
				aAdd(aReg, {"E3_TIPO"   ,SE3->E3_TIPO})
				aAdd(aReg, {"E3_CTRCOM" ,cCtrCom})
				aAdd(aReg, {"E3_PRODUTO",SE3->E3_PRODUTO})
				aAdd(aReg, {"E3_CLIENTE",SE3->E3_CLIENTE})
				aAdd(aReg, {"E3_FILSF1" ,xFilial('SF1')})
				aAdd(aReg, {"E3_DOCSF1" ,cDocEntr})
				aAdd(aReg, {"E3_SERSF1" ,cSerEntr})
				aAdd(aReg, {"E3_PESSF1" ,cPessoa})
				aAdd(aComissoes,aReg)
			EndIf
				
			If !(SE3->E3_ORIGEM $ COMISSAO_MANUAL)
				aReg := {}
				aAdd(aReg, {"E3_FILIAL" ,xFilial("SE3")} ) 
				aAdd(aReg, {"E3_PESSOA" ,SE3->E3_PESSOA} )
				aAdd(aReg, {"E3_NUM"    ,SE3->E3_NUM} )
				aAdd(aReg, {"E3_SERIE"  ,SE3->E3_SERIE} )
				aAdd(aReg, {"E3_PARCELA",SE3->E3_PARCELA} )
				aAdd(aReg, {"E3_ORIGEM" ,SE3->E3_ORIGEM})
				aAdd(aReg, {"E3_ITEM"   ,SE3->E3_ITEM})
				aAdd(aReg, {"E3_PORC"   ,SE3->E3_PORC})
				aAdd(aReg, {"E3_BASE"   ,SE3->E3_BASE})
				aAdd(aReg, {"E3_COMISS" ,SE3->E3_COMISS}) 
				aAdd(aReg, {"E3_TIPO"   ,SE3->E3_TIPO})
				aAdd(aReg, {"E3_PRODUTO",SE3->E3_PRODUTO})
				aAdd(aReg, {"E3_CLIENTE",SE3->E3_CLIENTE})
				aAdd(aComOrig,aReg)
			EndIf

		// Não seja Inclusão e que seja estorno
		ElseIf SE3->E3_ORIGEM $ COMISSAO_ESTORNO  
		
			If xFilial('SF1')+cDocEntr+cSerEntr+cPessoa == SE3->(E3_FILSF1+E3_DOCSF1+E3_SERSF1+E3_PESSF1)
				If (aScan(aAux,{|X| X == SE3->(Recno())}) > 0)
					SE3->(DbSkip())
					Loop
				EndIf
					
				aAdd(aAux,SE3->(Recno()))
					
				aReg := {}
				aAdd(aReg, {"R_E_C_N_O_" ,SE3->(Recno())} )
				aAdd(aComissoes,aReg)
			EndIf
		EndIf
		SE3->(DbSkip())		
	EndDo
EndIf

Return Nil

/*/{Protheus.doc} EstComi
Realiza a gravação da comissão
@param aCpoMaster, array, vetor com as informaçoes do ExecAuto
@param nOpc, numeric, opção de inclusao (3) ou exclusao (5)
@param oLog, object, objeto da classo Logger

@author Bruno Akyo Kubagawa
@since 23/12/2013
@version 1.0
/*/
Static Function EstComi(aCpoMaster,nOpc,oLog)
Local oMdl       := FWLoadModel( 'SM1M130' )
Local lRet       := .T.
Local lSeek      := .F.
Local lProd      := .F.
Local nI
Local cDesc      := ""
Local cDscTp     := ""
Local cValor     := ""
Local nDecimal   := TamSx3("E3_COMISS")[2]

Default nOpc       := 3

If nOpc == 3
	oMdl:SetOperation( nOpc )
	oMdl:Activate()
	oAuxSE3 := oMdl:GetModel( 'SE3MASTER' )
	oStrSE3 := oAuxSE3:GetStruct()
	aStrSE3 := oStrSE3:GetFields()
	For nI := 1 To Len( aCpoMaster )
		If ( nPos := aScan( aStrSE3, { |x| AllTrim( x[3] ) ==  AllTrim( aCpoMaster[nI][1] ) } ) ) > 0

			If AllTrim(aCpoMaster[nI][1]) == "E3_PESSOA"
				cDesc := AllTrim(Posicione("SA1",1,aCpoMaster[nI][2],"A1_NOME"))
			EndIf

			If AllTrim(aCpoMaster[nI][1]) == "E3_TIPO"
				cDscTp := DescrTip(aCpoMaster[nI][2])
				lProd := aCpoMaster[nI][2] == "P" 
			EndIf

			If lProd .And. AllTrim(aCpoMaster[nI][1]) == "E3_PRODUTO" .And. !Empty(aCpoMaster[nI][2]) 
				cDscTp += CHR(13)+CHR(10) + STR0077 + AllTrim(aCpoMaster[nI][2])
			EndIf
			
			If AllTrim(aCpoMaster[nI][1]) == "E3_COMISS"
				cValor :=  Alltrim(Str(Round(aCpoMaster[nI][2],nDecimal))) 
			EndIf
		
			If !(oMdl:GetValue("SE3MASTER", aCpoMaster[nI][1]) == aCpoMaster[nI][2]) ;
				.And. !(oMdl:SetValue("SE3MASTER", aCpoMaster[nI][1], aCpoMaster[nI][2]))
				lRet    := .F.
				Exit
			EndIf
		EndIf
	Next
Else
	SE3->(DbGoTo(aCpoMaster[1][2]))
	cDesc := AllTrim(Posicione("SA1",1,SE3->E3_PESSOA,"A1_NOME"))
	cDscTp := DescrTip(SE3->E3_TIPO)
	lProd := SE3->E3_TIPO == "P" 
	If SE3->E3_TIPO == "P" .And. !Empty(SE3->E3_PRODUTO) 
		cDscTp += CHR(13)+CHR(10) + STR0077 + AllTrim(SE3->E3_PRODUTO) // "Codigo do produto: "
	EndIf
	cValor := Alltrim(Str(Round(SE3->E3_COMISS,nDecimal)))
	oMdl:SetOperation( nOpc )
	oMdl:Activate()
EndIf

If lRet
	// Faz-se a validação dos dados, note que diferentemente das tradicionais "rotinas automáticas"
	// neste momento os dados não são gravados, são somente validados.
	If ( lRet := oMdl:VldData() )
		// Se o dados foram validados faz-se a gravação efetiva dos dados (commit)
		lRet := oMdl:CommitData()
	EndIf
EndIf

If !lRet 
	// Se os dados não foram validados obtemos a descrição do erro para gerar LOG ou mensagem de aviso
	aErro   := oMdl:GetErrorMessage()
	oLog:Put(STR0063,STR0061 + AllTrim(aErro[6])) // "Inconsistencia" ### "Erro: " 
	oLog:Put(STR0063,STR0062 + AllTrim(aErro[7])) // "Inconsistencia" ###  "Solução: "
Else
	oLog:Put(STR0072+cDesc,STR0073+cDscTp+CHR(13)+CHR(10)+STR0074 + cValor) // "Vendedor: " ### "Tipo: " ### "Valor: "
EndIf

// Desativamos o Model
oMdl:DeActivate()

Return lRet

/*/{Protheus.doc} VldTotCom
Valida o total de comissão ao gerar o titulo a pagar
@param nTotal, numeric, total da comissao

@author Bruno Akyo Kubagawa
@since 23/12/2013
@version 1.0
/*/
Static Function VldTotCom(nTotal)
Local lRet      := .T.

If nTotal <= 0
	lRet := .F.
	Help(2,"PAGMENTO COMISSAO",STR0059,STR0060) // "Total das comissões igual a zero ou negativa." ### "Verifique as comissoes selecionadas."
EndIf

Return lRet

/*/{Protheus.doc} DescrTip
Retornar a descrição do tipo da comissão
@param cTipo, caracter, codigo do tipo da comissao

@author Bruno Akyo Kubagawa
@since 23/12/2013
@version 1.0
/*/
Static Function DescrTip(cTipo)
Local cRet      := ""

Default cTipo      := ""

cTipo := AllTrim(Upper(cTipo))

Do Case 
	Case cTipo == "V" 
		cRet := STR0067 // "Comissão do vendedor"		
	Case cTipo == "C" 
		cRet := STR0068 // "Comissão sobre o cliente"		
	Case cTipo == "P" 
		cRet := STR0069 // "Comissão sobre o produto"	
EndCase

Return cRet

/*/{Protheus.doc} M130DscOri
Retornar a descrição da origem da comissão
@param cOrigem, caracter, codigo da origem da comissao

@author Bruno Akyo Kubagawa
@since 23/12/2013
@version 1.0
/*/
Function M130DscOri(cOrigem)
Local cRet      := ""

Default cOrigem      := ""

cOrigem := AllTrim(Upper(cOrigem))

Do Case 
	Case cOrigem == "B"  
      	cRet := STR0076 // "Comissão Gerada na baixa"  	
	Case cOrigem == "E" 
		cRet := STR0075 // "Comissão Gerada na emissão"		
	Case cOrigem == "X" 
		cRet := STR0070 // "Estorno de comissão"
	Case cOrigem == "M" 
		cRet := STR0071 // "Comissão Manual"		
EndCase

Return cRet

/*/{Protheus.doc} ChkComissao
Realiza a soma dos tipos de comissoes geradas (V-Vendedor, C-Cliente, E-Estornadas, P-Produto)
@param aComissao, array, vetor com todas as comissoes geradas

@author Bruno Akyo Kubagawa
@since 23/12/2013
@version 1.0
/*/
Static Function ChkComissao(aComissao)
Local nDecimal   := TamSx3("E3_COMISS")[2]
Local aTpComOrig := {}
Local aRet       := {}
Local nPosDoc    := aScan(aComissao[1],{ |X| X[1] == "E3_NUM"})
Local nPosSer    := aScan(aComissao[1],{ |X| X[1] == "E3_SERIE"})
Local nPosTp     := aScan(aComissao[1],{ |X| X[1] == "E3_TIPO"})
Local nPosProd   := aScan(aComissao[1],{ |X| X[1] == "E3_PRODUTO"})
Local nPosVlCom  := aScan(aComissao[1],{ |X| X[1] == "E3_COMISS"})
Local i	
	
For i := 1 To Len(aComissao)
	If (nPos := aScan(aTpComOrig,{ |X| X[1] = aComissao[i][nPosDOc][2]+aComissao[i][nPosSer][2]+aComissao[i][nPosTp][2]+aComissao[i][nPosProd][2]} )) == 0
		aAdd(aTpComOrig, {aComissao[i][nPosDOc][2]+aComissao[i][nPosSer][2]+aComissao[i][nPosTp][2]+aComissao[i][nPosProd][2],i,Round(aComissao[i][nPosVlCom][2],nDecimal)})
	Else
		aTpComOrig[nPos][3] += Round(aComissao[i][nPosVlCom][2],nDecimal)
	EndIf
Next
aRet := aTpComOrig
Return aRet

/*/{Protheus.doc} M130AtuVlr
Realiza a atualização dos campos da comissão
@param nBase, numeric, valor da base
@param nPorc, numeric, valor do percentual
@param nComissao, numeric, valor da comissao
@param cTpCpo, caracter, tipo de retorno

@author Bruno Akyo Kubagawa
@since 23/12/2013
@version 1.0
/*/
Function M130AtuVlr(nBase,nPorc,nComissao,cTpCpo)
Local nRet       := 0

If cTpCpo == "C"  // Realiza o gatilho do valor da comissao
	nRet := nComissao
	If nBase > 0
		nRet := (nBase*nPorc) / 100
	ElseIf (nBase == 0 .And. nPorc == 0)
		nRet := 0 
	EndIf
ElseIf cTpCpo == "P" // Realiza o gatilho da porcetagem da comissao
	nRet := nPorc
	If nComissao <> 0
		If (nBase == 0 .And. nPorc == 0) .Or. nPorc == 100  
			nRet := 100
		EndIf
	EndIf
ElseIf cTpCpo == "B"
	nRet := nBase
	If nPorc == 100
		nRet := nComissao
	Else
		nRet := (nComissao*100) / nPorc 
	EndIf
EndIf

Return nRet

/*/{Protheus.doc} M130VldMot
Realiza a validação do campo E3_MOTIVO

@author Bruno Akyo Kubagawa
@since 23/12/2013
@version 1.0
/*/
Function M130VldMot(cOrigem, cMotivo)
Local lRet       := .T.
Default cOrigem := M->E3_ORIGEM
Default cMotivo := M->E3_MOTIVO

If cOrigem == "M" .And. Len(AllTrim(cMotivo)) < 10 
	lRet := .F.
	Help(2,"MOTIVO",STR0078,"") // "Campo Motivo deve ser preenchido com mais de 10 caracteres." ###
EndIf

Return lRet

/*/{Protheus.doc} M130GtlTp
Realiza o gatilho para o campo E3_TIPO

@author Bruno Akyo Kubagawa
@since 23/12/2013
@version 1.0
/*/
Function M130GtlTp()
Local cRet       := "V"

If !Empty(M->E3_CLIENTE)  
	cRet := "C"
ElseIf !Empty(M->E3_PRODUTO)
	cRet := "P"
EndIf

Return cRet

/*/{Protheus.doc} PosValid
Validações efetuadas antes da gravação.
@param oModel, object, Modelo de dados.
@return boolean, se passou na validação.
@author Janaina de Jesus
@since 02/01/2014
@version 1.0
/*/
Static Function PosValid (oModel)
Local lRet       := .T.

lRet := M130VldMot(oModel:GetValue("SE3MASTER", "E3_ORIGEM"), oModel:GetValue("SE3MASTER", "E3_MOTIVO"))

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} M130VldExl - Verifica se pode excluir
@author Alessandro Figueiredo
@since 18/12/2015
/*/
//-------------------------------------------------------------------

Static Function M130VldExl(oModel)
Local lRet       := .T.
Local nOperation := oModel:GetOperation()

If !isInCallStack("M2M040Dlg") .OR. !isInCallStack("M130EstCom")

	If nOperation == MODEL_OPERATION_DELETE 
		if !SE3->E3_ORIGEM == 'M' 
			Help(2,"EXCLUIR",STR0056,"") // "Não poderá ser excluído o registro. Somente origem M='Manual'"
			lRet := .F.
		ElseIf !Empty(SE3->E3_DATA) 
			Help(2,"EXCLUIR",STR0080,"") // "Não é possível excluir uma comissão já paga"
			lRet := .F.
		ElseIf !Empty(SE3->E3_NUMCOM)
			Help(2,"EXCLUIR",STR0079,"") // "Não é possível excluir uma comissão com título já gerado"
			lRet := .F.
		EndIf
	EndIf
	
EndIf

Return lRet

/*/{Protheus.doc} M1M130A
	Função para alteração de % base das comissões

@author Jefferson.Dias
@since 13/01/2017
@version 1.0
/*/
Function M1M130A(cAlias,nReg)
Local lRet	:= .F.
Local aButtons := {}
Local aCpos    := {"E3_PORC","E3_MOTIVO"}

If Empty(SE3->E3_DATA) .AND.  Empty(SE3->E3_NUMCOM)
	lRet := AxAltera(cAlias,nReg,4,aCpos,aCpos,,,aButtons)
ElseIf Empty(SE3->E3_DATA) .AND. !Empty(SE3->E3_NUMCOM)
	SmHelp(2,"M1M130A",STR0081,"")
Else
	SmHelp(2,"M1M130A",STR0082,"")
EndIf

Return lRet