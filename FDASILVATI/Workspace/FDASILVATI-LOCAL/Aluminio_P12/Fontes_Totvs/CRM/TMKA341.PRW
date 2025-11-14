#INCLUDE "PROTHEUS.CH"
#INCLUDE "TCBROWSE.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "TMKA341.CH"
#INCLUDE 'FWMVCDEF.CH'

/*
  ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Estrutura do Arquivo de mailing padrao	   ³
  ³            											³
  ³ 01 - Nome											³             
  ³ 02 - Nome Fantasia								³
  ³ 03 - Endereco										³
  ³ 04 - Municipio										³
  ³ 05 - Cep												³
  ³ 06 - Estado											³
  ³ 07 - DDD         									³
  ³ 08 - Telefone										³
  ³ 09 - Fax												³
  ³ 10 - EMAIL											³
  ³ 11 - Url												³
  ³ 12 - CGC												³
  ³ 13 - Contato										³
  ³ 14 - Cargo do Contato 				  			³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma   ³TMKA341      ºAutor  ³Vendas Clientes  	 º Data ³ 12/07/2001   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao  ³Cadastro de Suspect                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso        ³Call Center                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function TMKA341(XRotAuto,nOpc)
Local oBrowse
Local aCores   := {	{"VAL(ACH->ACH_STATUS) == 0", "BR_BRANCO"   },;	// Mailing
					{"VAL(ACH->ACH_STATUS) == 1", "BR_MARROM"   },; // Classificado
   					{"VAL(ACH->ACH_STATUS) == 2", "BR_VERMELHO" },; // Desenvolvimento
   					{"VAL(ACH->ACH_STATUS) == 3", "BR_AZUL"     },; // Gerente
					{"VAL(ACH->ACH_STATUS) == 4", "BR_AMARELO"  },; // Standy by
					{"VAL(ACH->ACH_STATUS) == 5", "BR_PRETO"    },; // Cancelado
					{"VAL(ACH->ACH_STATUS) == 6", "BR_VERDE"    },;	// Prospect
					{"Empty(ACH->ACH_STATUS)"	, "BR_BRANCO"   }} 	// Maling (sem status)
Local lTMKMAIL	  := FindFunction("U_TMKMAIL")							// Rdmake padrao para validar a estrutura de importcao
Local lTMKGRVAC   := FindFunction("U_TMKGRVAC") 						// Rdmake padrao para validar a importacao de mailing

Local lTK341MEMO  := FindFunction("U_TK341MEMO")						// P.E  Para capturar os campos memo do usuario para serem atualizados no cadastro de suspects
Local aRotAuto	  := XRotAuto

Private cCadastro := STR0008 	//"Atualizacao de Suspect"
Private aMemos	  := {}			// Campos MEMO do usuario
Private aRotina := MenuDef()    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de variaveis para rotina de inclusao automatica    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lTk341Auto := ( aRotAuto <> NIL )

Static lR7	:= (GetRpoRelease() >= "R7") 

//Tk341Ajusta()
AjustaSX2()

If lTK341MEMO
	aMemos := U_TK341MEMO()
	If (ValType(aMemos) <> "A")
		aMemos := {}
	Endif 
Endif

If (nOpc == NIL)
	nOpc := 3
Else
	nOpc := nOpc
Endif

If !lTMKMAIL
	Help(" ",1,"NO_IX",,"TMKMAIL",3,5)
	Return(.F.)
Endif

If !lTMKGRVAC
	Help(" ",1,"NO_IX",,"TMKGRVAC",3,5)
	Return(.F.)
Endif

If !lR7
	If lTk341Auto
		MsRotAuto(nOpc,aRotAuto,"ACH")
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Endereca a funcao de BROWSE                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectarea("ACH")
		MBrowse(,,,,"ACH",,,,,,aCores)
	Endif
Else
	If XRotAuto == Nil
		oBrowse := FWMBrowse():New()
		oBrowse:SetAlias('ACH')
		oBrowse:SetDescription(STR0008)  // Atualizacao de Suspect
		oBrowse:DisableDetails()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Adiciona a legenda                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oBrowse:AddLegend( "ACH_STATUS =='0'", "WHITE", "STR0052" ) //Mailling
		oBrowse:AddLegend( "ACH_STATUS =='1'", "BROWN", "STR0053" ) // Classificado
		oBrowse:AddLegend( "ACH_STATUS =='2'", "RED", "STR0054" )  //Desenvolvimento
		oBrowse:AddLegend( "ACH_STATUS =='3'", "BLUE", "STR0055" ) //Gerente
		oBrowse:AddLegend( "ACH_STATUS =='4'", "YELLOW", "STR0056" ) //Standy By
		oBrowse:AddLegend( "ACH_STATUS =='5'", "BLACK", "STR0057" ) //Cancelado
		oBrowse:AddLegend( "ACH_STATUS =='6'", "GREEN", "STR0058" ) //Prospect 
		oBrowse:AddLegend( "ACH_STATUS ==''", "WHITE", "" ) // // Maling (sem status)
		oBrowse:Activate()
	Else
		aRotina := MenuDef()
		FWMVCRotAuto(ModelDef(),"ACH",nOpc,{{"ACHMASTER",xRotAuto}})
	EndIf
EndIf
Return (.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³MenuDef   ³ Autor ³ Vendas CRM		      ³ Data ³  02/02/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³Funcao de definicao do aRotina                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³aRotina   retorna a array com lista de aRotina               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TmkA341                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MenuDef()

Local aRotina	:= {}
Local aArea		  := GetArea()
Local aAreaSA3	  := {}
Local aRotAdic	  := {}															// Retorno do P.E. TK341ROT para entrada automatica
Local lTk341Rot   := FindFunction("U_TK341ROT")	

If lR7
	If Select("SA3") > 0
		aAreaSA3	:= SA3->(GetArea())
	EndIf
	If IsInCallStack("FATA320") .AND. FindFunction("FT060Permi")
		aPermissoes := FT060Permi(__cUserId, "ACA_ACSUSP")
	Else
		aPermissoes := {.T.,.T.,.T.,.T.}
	EndIf
	
	If aPermissoes[4]
		ADD OPTION aRotina TITLE STR0002 ACTION 'VIEWDEF.TMKA341'	OPERATION 2	ACCESS 0 //"Visualizar"
	EndIf
	If aPermissoes[1]
		ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.TMKA341'	OPERATION 3	ACCESS 0 //"Incluir"
	EndIf
	If aPermissoes[2]
		ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.TMKA341'	OPERATION 4	ACCESS 0 //"Alterar"
	EndIf
	If aPermissoes[3]
		ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.TMKA341'	OPERATION 5	ACCESS 0 //"Excluir"
	EndIf
	ADD OPTION aRotina TITLE STR0006 ACTION 'Tk341Importa' 		OPERATION 8	ACCESS 0 //"Importar"
	ADD OPTION aRotina TITLE STR0041 ACTION 'FtContato'			OPERATION 4	ACCESS 0 //"Contatos"	
	ADD OPTION aRotina TITLE STR0007 ACTION 'Tk341Prospect'		OPERATION 10	ACCESS 0 //"Prospect"
	ADD OPTION aRotina TITLE STR0050 ACTION 'MsDocument'		OPERATION 11	ACCESS 0 //"Conhecimento"
	ADD OPTION aRotina TITLE STR0051 ACTION 'Tk341Legenda'		OPERATION 12	ACCESS 0 //"Legenda"
Else
	If Select("SA3") > 0
		aAreaSA3	:= SA3->(GetArea())
	EndIf
	
	If IsInCallStack("FATA320") .AND. FindFunction("FT060Permi")
		aPermissoes := FT060Permi(__cUserId, "ACA_ACSUSP")
	Else
		aPermissoes := {.T.,.T.,.T.,.T.}
	EndIf
	
	If aPermissoes[4]
		aAdd( aRotina, { STR0002 ,"Tk341Vis" 		, 0 , 2 , , .T.} )		//"Visualizar"
	EndIf
	If aPermissoes[1]
		aAdd( aRotina, { STR0003 ,"Tk341Inc" 		, 0 , 3	, , .T.} )		//"Incluir"
	EndIf
	If aPermissoes[2]
		aAdd( aRotina, { STR0004 ,"Tk341Alt" 		, 0 , 4, 82 , .T.} ) 	//"Alterar" 	//Alterar Cadastros         
	EndIf
	If aPermissoes[3]
		aAdd( aRotina, { STR0005 ,"Tk341Del" 		, 0 , 5, 56 , .T.} ) 	//"Excluir" 	//Excluir Tabelas           
	EndIf
	aAdd( aRotina, { STR0006 ,"Tk341Importa" 	, 0 , 3 , , .T.} )			//"Importar"
	aAdd( aRotina, { STR0041 ,"FtContato"      , 0 , 4	, , .T.} )			//"Contatos"
	aAdd( aRotina, { STR0007 ,"Tk341Prospect"	, 0 , 4 , , .T.} )			//"Prospect"
	aAdd( aRotina, { STR0050 ,"MsDocument"		, 0 , 4 , , .T.} )			//"Conhecimento"						
	aAdd( aRotina, { STR0051 ,"Tk341Legenda"	, 0 , 2 , , .T.} )			//"Legenda"						
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada - Adiciona rotinas ao aRotina               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTk341Rot
	aRotAdic := U_TK070ROT()
	If ValType(aRotAdic) == "A"
		AEval(aRotAdic,{|x| AAdd(aRotina,x)})
	Endif
Endif

If Len(aAreaSA3) > 0
	RestArea(aAreaSA3)
EndIf

RestArea(aArea)
Return (aRotina)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ModelDef  º Autor ³ Vendas CRM         º Data ³ 02/02/12    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Define o modelo de dados (MVC)                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TmkA341                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ModelDef()
Local oModel
Local oStruACH		:= FWFormStruct(1,'ACH',/*bAvalCampo*/,/*lViewUsado*/)

oModel := MPFormModel():New('TMKA341',/*bPreValidacao*/,{|oMdl| Tk341Pos(oMdl)},/*bCommit*/,/*bCancel*/)
oModel :AddFields('ACHMASTER',/*cOwner*/,oStruACH,/*bPreValidacao*/,/*bPosValidacao*/,/*bCarga*/)
oModel:SetVldActivate({|oMdl|Tk341Pre(oMdl)})
oModel :SetDescription(STR0008)

Return (oModel)
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ViewDef   º Autor ³ Vendas CRM         º Data ³  02/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Define a interface para cadastro em MVC.                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TmkA341                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ViewDef()
Local oView
Local oModel   := FWLoadModel('TMKA341')
Local oStruACH := FWFormStruct(2,'ACH')

oView := FWFormView():New()
oView :SetModel(oModel)
oView :AddField('VIEW_ACH', oStruACH,'ACHMASTER')
oView :CreateHorizontalBox('TELA',100)
oView :SetOwnerView('VIEW_ACH','TELA')

Return(oView)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tk341CGC  ºAutor  ³Vendas Clientes     º Data ³  12/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao do CPF/CNPJ do Suspect                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1 - CGC do Suspect para validacao                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Call Center                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Tk341CGC(cCgc)

Local aArea		:= GetArea()
Local lRet		:= .T.   
Local cTipoVld	:= GetMv("MV_TMKCGC",,"1") //1=Valida CNPJ,2=Apenas Raiz do CNPJ

Default cCgc	:= M->ACH_CGC

If !Empty(cCgc)
	If cTipoVld == "1" //Valida CNPJ
		lRet :=	(CGC(cCgc) .AND. ;
				ExistChav("ACH",cCgc,2,"ACH_CGC") .AND.;
				FreeForUse("ACH",cCgc) .AND.;
				TmkVeEnt(cCgc,"ACH"))
	ElseIf cTipoVld == "2" //Raiz do CNPJ
		lRet := CGC(cCgc) .AND. ExistChav("ACH",SubStr(cCgc,1,8),2,"ACH_CGC") .And. FreeForUse("ACH",SubStr(cCgc,1,8)) .And. TmkVeEnt(SubStr(cCgc,1,8),"ACH")
	EndIf 
EndIf

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tk341Pre  º Autor ³ Vendas CRM         º Data ³  03/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua a validacao antes da gravacao                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TmkA341                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Tk341Pre(oMdl)

Local aArea		 := GetArea()
Local nOpc		 := oMdl:GetOperation()
Local lTMKINCACH := FindFunction("U_TMKINCACH")		// P.E  Depois da inclusao do contato.
Local lAtuADL	 := .F.					   			// Indica se a tabela ADL deve ser atualizada
Local lNewWArea  := ADL->(FieldPos("ADL_CGC")) > 0	// Indica se utiliza a nova workarea
Local lMVC			:= .T.								//Indica o retorno da funcao
//--- Variaveis da alteracao
Local cVendAnt		:= ""
Local cNomeAnt		:= ""
Local cCGCAnt		:= ""
Local lRet	 		:= .F.								// Retorno da funcao
//---Variaveis da exclusão
Local nBusca	:= 0 						// Contador 
Local nRecnoSM0 := SM0->(RecNo())			// Posição do registro na área SM0
Local aSM0CodFil:= {}						// Lista de filiais
Local aParams	:= {{||},{||.T.}, {||}, {||} }	// Códigos de bloco que serão executados, sendo [1] antes da abertura da tela e [2] antes da gravação. Obs. O retorno do [2] irá permitir .T. ou não .F. a gravação da exclusão do suspect.
Local lTKDELACH	:= ExistBlock("TKDELACH")	// Ponto de entrada antes da exclusão do suspect
Local cVend		:= ""						// Vendedor associado ao suspect
Local cCodigo	:= ""						// Codigo do suspect
Local cLoja		:= ""						// Loja do suspect

If IsBlind()	//Ajuste quando for chamado pelo robo de testes
	AjustaSX2()
EndIf

If nOpc == MODEL_OPERATION_INSERT
	
	SX2->(DbSetOrder(1))

	lAtuADL := SX2->(DbSeek("ADL")) .AND. ACH->(FieldPos("ACH_VEND")) > 0

	If ( Type("lTk341Auto") == "U" )
		lTk341Auto := .F.
	EndIf

	If !( lTk341Auto )
		lMVC:= Tk341EdtMVC()
		If lMVC
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se houve confirmacao executa o P.E.   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lTMKINCACH
				U_TMKINCACH()
			Endif
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faz amarracao com a tabela ADL³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lMVC .AND. lAtuADL .AND. !Empty(ACH->ACH_VEND)
		If lNewWArea
			If FindFunction("Ft520Inc")
				Ft520Inc(ACH->ACH_VEND,"ACH",ACH->ACH_CODIGO,ACH->ACH_LOJA)
			EndIf
		Else
			Ft520AltEn(	3				, ACH->ACH_VEND	,"ACH"	, ACH->ACH_CODIGO	,;
			ACH->ACH_LOJA	)
		EndIf
	EndIf
ElseIf nOpc == MODEL_OPERATION_UPDATE
	
	SX2->(DbSetOrder(1))

	lAtuADL := SX2->(DbSeek("ADL")) .AND. ACH->(FieldPos("ACH_VEND")) > 0

	If ACH->ACH_STATUS == "6" // Prospect
		Help(" ",1,"TMKALTS")
	    Return(lRet)
	Endif
	
	lRet 	:= .T.    
	cVendAnt:= ACH->ACH_VEND
	cNomeAnt:= ACH->ACH_RAZAO
	cCGCAnt := ACH->ACH_CGC
	
	If ( Type("lTk341Auto") == "U" .OR. !lTk341Auto )
		lMVC:= Tk341EdtMVC()
	EndIf
	If lMVC .AND. lAtuADL
		If lNewWArea
			If FindFunction("FT520Inc")
				If Empty(cVendAnt) .AND. !Empty(ACH->ACH_VEND)
					Ft520Inc(ACH->ACH_VEND,"ACH",ACH->ACH_CODIGO,ACH->ACH_LOJA)
				ElseIf !Empty(cVendAnt) .AND. ACH->ACH_VEND <> cVendAnt
					Ft520Alt(cVendAnt,ACH->ACH_VEND,"ACH",ACH->ACH_CODIGO,ACH->ACH_LOJA)
				EndIf
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza a tabela de referencia ADL³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				#IFDEF TOP
					If ((cCGCAnt <> ACH->ACH_CGC) .OR. (cNomeAnt <> ACH->ACH_RAZAO)) .AND. FindFunction("Ft520AtuEn")
						Ft520AtuEn("ACH",ACH->ACH_CODIGO,ACH->ACH_LOJA,ACH->ACH_RAZAO,ACH->ACH_CGC)
					EndIf
				#ENDIF
			EndIf
		Else
			Ft520AltEn( 4				, ACH->ACH_VEND	,"ACH"	, ACH->ACH_CODIGO	,;
			ACH->ACH_LOJA	)
		EndIf
	EndIf
Elseif nOpc == MODEL_OPERATION_DELETE
	
	SX2->(DbSetOrder(1))
	
	lAtuADL := SX2->(DbSeek("ADL")) .AND. ACH->(FieldPos("ACH_VEND")) > 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Passa para o AxDeleta a execução do ponto de entrada,³
	//³antes de gravação.                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lTKDELACH
		aParams[2] := {||ExecBlock("TKDELACH",.F.,.F.)}
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Preenche um array com as filiais.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SM0")
	DbGoTop()
	While ! Eof()
		If SM0->M0_CODIGO == cEmpAnt
			Aadd(aSM0CodFil, FWGETCODFILIAL)
		Endif
		DbSkip()
	End
	DBGoTo(nRecnoSM0)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe algum movimento desta entidade no telemarketing ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DBSelectArea("SUC")
	DBSetOrder(2)
	aFiliais := If(FWModeAccess("SUC",3) == "E" .and. FWModeAccess("ACH",3) == "C", aClone(aSM0CodFil), {xFilial()})
	For nBusca := 1 to Len(aFiliais)
	   	If DBSeek(aFiliais[nBusca]+'ACH'+ACH->ACH_CODIGO+ACH->ACH_LOJA)
	   	   Help(" ",1,"TMKNDELREL")
	   	   lRet := .F.
	    EndIf
	Next nBusca
	DbSelectArea("ACH")
	
	If ( Type("lTk341Auto") == "U" .OR. !lTk341Auto )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a tabela ADL existe, pois se não existir não estamos³
		//³no release 1.3 do P10.                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		If ChkFile("ADL")
			cVend	:= ACH->ACH_VEND
			cCodigo	:= ACH->ACH_CODIGO
			cLoja	:= ACH->ACH_LOJA
		EndIf
	Else 
		lRet:= .F.
	EndIf	

	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a tabela ADL existe, pois se não existir não estamos³
		//³no release 1.3 do P10.                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ChkFile("ADL")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Faz amarracao com a tabela ADL³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lAtuADL .AND. !Empty(cVend)
				If lNewWArea
					If FindFunction("Ft520Del")
						Ft520Del(cVend,"ACH",cCodigo,cLoja)
					EndIf
				Else
					Ft520AltEn(	5		, cVend	,"ACH"	, cCodigo	,;
								cLoja	)
				EndIf
			EndIf
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui a amarracao com os contatos                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FtContato( Alias(), RecNo(), 2, , 3 )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui a amarracao com os conhecimentos                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsDocument( Alias(), RecNo(), 2, , 3 )
Endif

RestArea(aArea)

Return lMVC

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tk341EdtMVCº Autor ³ Vendas CRM         º Data ³  03/02/12  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua a validacao antes da gravacao                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TmkA341                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Tk341EdtMVC(cAlias,nReg,nOpc)
Local aArea		 := GetArea()			 					// Salva posicionamento atual
Local nOpcA		 := 0										// Opcao selecionada (1 - confirmou a tela)
Local lMemoria 	 := .F.										// Indica se a enchoice utilizara variaveis de memoria ou os campos da tabela na edicao         
Local cMemo		 := ""										// Conteudo dos campos memo para gravacao
Local nX		 := 0					 					// Auxiliar de loop
Local nLenSX8	 := GetSX8Len()			  					// Posicao atual na pilha de sequenciais de codigos
Local bCampo	 := {|nCPO| Field(nCPO) }  					// Codeblock executado na gravacao dos campos
Local bEndDlg 	 := {|lOk| lOk:=oDlg:End(), nOpcA:=1, lOk}	// Codeblock executado na finalizacao do dialogo
Local oEnch		 := Nil										// Objeto da enchoice
Local aButtons	 := {}										// Botoes especificos da interface
Local cTudoOk	 := ".T."									// Validacao da tela
Local bOk		 := &("{|| "+cTudoOk+"}")					// Codeblock executado na finalizacao da tela
Local oDlg		 := Nil										// Objeto do dialogo
Local cAliasMemo := ""										// Alias do memo
Local lTK341GRV	 := FindFunction("U_TK341GRV")				// Ponto de entrada ao final da gravacao
Local lTKALTACH  := ExistBlock("TKALTACH") 					// Ponto de entrada antes da exclusão do suspect
Local lRet		 := .F.										// Retorno do ponto de entrada TKALTACH
Local lTK341BUT	 := FindFunction("U_TK341BUT")				// Ponto de entrada para criacao de botoes
Local aRetPE	 := {}										// Array contendo os botoes criados no P.E.
Local aSizeAut 	 := MsAdvSize() 							// Array com a dimensao de tela  
Local aObjects   := {}										// Array do objeto
Local aInfo      := {} 										// Array com as coordenadas 
Local aPosObj	 := {}										// Posicao da Tela
Local lMVC := .T.

Private aTELA[0][0]
Private aGETS[0]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o script foi acionado atraves da workarea, verifica se o³
//³grupo do representante atual possui permissao para executar³
//³scripts                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If IsInCallStack("FATA320") .AND. (ACA->(FieldPos("ACA_QUASUS")) > 0)

	ACA->(DbSetOrder(1))	//ACA_FILIAL+ACA_GRPREP

	If 	ACA->(DbSeek(xFilial("ACA") + SA3->A3_GRPREP))	.AND.;
		ACA->ACA_QUASUS == "1"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Adiciona botoes especificos na Enchoice³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Aadd(aButtons,{"SELECT", {|| TMKA342(M->ACH_CODIGO,M->ACH_LOJA, @oDlg, @nOpcA, M->ACH_VEND ) }, STR0067, STR0068})	//"Qualificar suspect" "Qualificar"
	EndIf
EndIf

// Botão com link para o site da Receita Federal
If cPaisLoc == "BRA"
	aAdd( aButtons, { "WEB", {|| Tk341CNPJ( M->ACH_CGC ) }, STR0063, STR0064} )	// "Consultar CNPJ junto à Receita Federal"###"CNPJ"
EndIf

If ALTERA
	// Botão para acessar Script de Campanha
	aAdd( aButtons, { "PRODUTO", {|| TkLstScr( nOpc, cAlias, M->ACH_CODIGO, M->ACH_LOJA) }, STR0065, STR0066 } ) //"Scripts de Campanha"###"Scripts"

	// Botao para associar contatos
	aAdd(aButtons,{"CLIENTE",{|| SaveInter(),FtContato( cAlias, nReg, nOpc ),RestInter()}, STR0072, STR0072 } ) //"Contatos"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para criacao de botoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTK341BUT 
	aRetPe	:= U_Tk341But()
	If ValType(aRetPE) == "A"
		For nX := 1 to Len(aRetPE)
			AAdd(aButtons,aClone(aRetPE[nX]))
		Next nX
	EndIf
EndIf

DbSelectArea(cAlias)
RegToMemory(cAlias, INCLUI, lMemoria )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para campos Memos Virtuais ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("aMemos")=="A"
	For nX :=1 To Len(aMemos)
		cMemo := aMemos[nX][2]
		If ExistIni(cMemo)
			&cMemo := InitPad(SX3->X3_RELACAO)
		Else
			&cMemo := ""
		EndIf
	Next nX
EndIf

//<bEndDlg := {|lOk| If(lOk:=oDlg:End(),nOpcA:=1,nOpcA:=3), lOk}

If lTKALTACH .And. nOpc == 4
	lRet := ExecBlock("TKALTACH",.F.,.F.)
	If ValType(lRet) == "L"
		If !lRet
			nOpcA := 0
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada apos a gravacao do suspect³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTK341GRV
	U_TK341GRV(nOpc,ACH->(Recno()))
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura a area apenas quando nao for a propria tabela ACH³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aArea[1] <> "ACH"
	RestArea(aArea)
EndIf

Return lMVC

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tk341DelCMM  ºAutor  ³Vendas Clientes  º Data ³  04/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Commit da rotina exclusao                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CALL CENTER                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Tk341DelCMM(oMdl)

Local lMVC := .T.
Local nOpc := oMdl:GetOperation()
Local lAtuADL	 := .F.					   			// Indica se a tabela ADL deve ser atualizada
Local lNewWArea  := ADL->(FieldPos("ADL_CGC")) > 0	// Indica se utiliza a nova workarea

FWFormCommit( oMdl )

If nOpc == MODEL_OPERATION_DELETE
	If lMVC
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a tabela ADL existe, pois se não existir não estamos³
		//³no release 1.3 do P10.                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ChkFile("ADL")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Faz amarracao com a tabela ADL³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lAtuADL .AND. !Empty(cVend)
				If lNewWArea
					If FindFunction("Ft520Del")
						Ft520Del(cVend,"ACH",cCodigo,cLoja)
					EndIf
				Else
					Ft520AltEn(	5		, cVend	,"ACH"	, cCodigo	,;
								cLoja	)
				EndIf
			EndIf
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exclui a amarracao com os contatos                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FtContato( Alias(), RecNo(), 2, , 3 )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exclui a amarracao com os conhecimentos                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MsDocument( Alias(), RecNo(), 2, , 3 )
	Endif
EndIf

Return lMVC


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TK341Legenda ºAutor  ³Vendas Clientes  º Data ³  28/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Legendas do browse de cadastro de suspect                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CALL CENTER                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Tk341Legenda()
Local lTk341Leg := ExistBlock("TK341LEG")			// Ponto de entrada para alterar a legenda
Local aCores	:= { 	{"BR_BRANCO"   ,STR0052} ,; // Mailing 
						{"BR_MARROM"   ,STR0053} ,; // Classificado
				    	{"BR_VERMELHO" ,STR0054} ,; // Desenvolvimento
						{"BR_AZUL"     ,STR0055} ,; // Gerente
						{"BR_AMARELO"  ,STR0056} ,; // Standy by
						{"BR_PRETO"    ,STR0057} ,; // Cancelado
						{"BR_VERDE"    ,STR0058} }  // Prospect

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada para alterar cores da legenda    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTk341Leg
	aCores := ExecBlock("TK341LEG",.F.,.F.,aCores)
	If ValType(aCores) <> "A"
		aCores := {}	
	Endif
Endif	

BrwLegenda(cCadastro,STR0051,aCores )   // Legenda

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ TK341Importa  ³ Autor ³Vendas Clientes   ³ Data ³ 12/07/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina de importacao de mailing                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USO       ³ CALL CENTER                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Tk341Importa()

Local oDlg											// Objeto da Tela
Local oBar               							// Botao superior
Local oArquivo 										// Objeto do GET para o nome arquivo
Local cArquivo 	  	:= ""							// Variavel de memoria para o nome do arquivo
Local oMailing                                      // Objeto para GET do arquivo de mailing que sera importado
Local cMailing		:= CRIAVAR("X5_CHAVE",.F.)		// Variavel de memoria do arquivo de mailing que sera importado
Local aMailing    	:= {}							// Estrutura do arquivo de mailing que sera convertido para dentro do sistema
Local cDir			:= ""							// ??
Local aBtn        	:= Array(10)					// Array para criacao dos botoes da toolbar superior

Local aSize 	:= {}
Local aObjects 	:= {}
Local aInfo		:= {}
Local aPosGet	:= {}
Local aButtons	 := {}
     


/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³  ARRAY ASIZE - Tamannhos da Dialog e Area de Trabalho									³
³                        																³
³ 1 - Linha inicial area trabalho														³
³ 2 - Coluna inicial area trabalho														³
³ 3 - Linha final area trabalho														    ³
³ 4 - Coluna final area trabalho														³
³ 5 - Coluna final dialog																³
³ 6 - Linha final dialog																³
³ 7 - Linha inicial dialog																³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³																						³
³  ARRAY AOBJECTS - Tamanhos Default dos Objetos para o calculo das posicoes			³
³                        																³
³ 1 - Tamanho X																			³
³ 2 - Tamanho Y																			³
³ 3 - Dimensiona X																		³
³ 4 - Dimensiona Y																		³
³ 5 - Retorna dimensoes X e Y (SIZE) ao inves de linha / coluna final					³	
³																						³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³  ARRAY AINFO - Tamanhos da Area onde sera calculado as posicoes dos objetos			³
³                        																³
³ 1 - Posicao Inicial X																	³
³ 2 - Posicao Inicial Y                                                                 ³ 
³ 3 - Posicao Final X																	³
³ 4 - Posicao Final Y                                                                   ³ 
³ 5 - Espaco lateralmente entre os objetos                                              ³ 
³ 6 - Espaco verticalmente entre os objetos                                             ³ 
³																						³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

aSize := MsAdvSize( .T., .F., 400 )
aObjects := {}
AAdd( aObjects, { 100, 100, .t., .t. } )
AAdd( aObjects, { 100, 100, .t., .t. } )

aInfo 	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
aPosObj := MsObjSize( aInfo, aObjects,  , .F. )

aPosGet := MsObjGetPos( aSize[3]-aSize[1],315,{{003,033,160,200,240,265}} )

DEFINE MSDIALOG oDlg TITLE STR0011 FROM aSize[7],0 TO aSize[6],aSize[5] OF oMainWnd PIXEL

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria os botoes da toolbar superior³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	AADD( aButtons, {"SDURECALL", {|| Tk341LeArq(oMailing,@aMailing,cDir,cArquivo,cMailing)}, STR0020,STR0020,{|| .T.}} )
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria os objetos da tela de importacao   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 15,05 TO 35,aSize[3] LABEL "" OF oDlg PIXEL
	
	@ 21,10 SAY STR0024 SIZE 50,7 OF oDlg PIXEL  //"Escolha a Empresa"
	@ 20,70 MSGET oMailing VAR cMailing   SIZE 50,10 OF oDlg PIXEL Picture "@!" F3 "T7" 
	
	@ 21,140 SAY STR0047 SIZE 50,7 OF oDlg PIXEL  //"Arquivo"
	@ 20,170 MSGET oArquivo VAR cArquivo SIZE 60,10 OF oDlg PIXEL Picture "@!" WHEN .F.
	
	DEFINE SBUTTON FROM 019,240 TYPE 14 ENABLE OF oDlg ACTION Tk341Arquivo(@cDir,@cArquivo,@oArquivo)
	
	oMailing := TCBrowse():New(3,0,(aSize[5]/2.0),(aSize[6]/2.8),,{STR0025},{5,5,5,5,5},oDlg) //"Titulos dos campos"
	oMailing:SetArray( aMailing )

	ADD COLUMN TO oMailing HEADER STR0026 OEM DATA {|| aMailing[oMailing:nAt,1]}  ALIGN LEFT SIZE 80 PIXEL // Nome
	ADD COLUMN TO oMailing HEADER STR0027 OEM DATA {|| aMailing[oMailing:nAt,2]}  ALIGN LEFT SIZE 80 PIXEL // Nome Fantasia
	ADD COLUMN TO oMailing HEADER STR0028 OEM DATA {|| aMailing[oMailing:nAt,3]}  ALIGN LEFT SIZE 80 PIXEL // Endereco
	ADD COLUMN TO oMailing HEADER STR0029 OEM DATA {|| aMailing[oMailing:nAt,4]}  ALIGN LEFT SIZE 40 PIXEL // Municipio
	ADD COLUMN TO oMailing HEADER STR0030 OEM DATA {|| aMailing[oMailing:nAt,5]}  ALIGN LEFT SIZE 35 PIXEL // Cep
	ADD COLUMN TO oMailing HEADER STR0031 OEM DATA {|| aMailing[oMailing:nAt,6]}  ALIGN LEFT SIZE 15 PIXEL // Estado
	ADD COLUMN TO oMailing HEADER STR0044 OEM DATA {|| aMailing[oMailing:nAt,7]}  ALIGN LEFT SIZE 20 PIXEL // DDD
	ADD COLUMN TO oMailing HEADER STR0032 OEM DATA {|| aMailing[oMailing:nAt,8]}  ALIGN LEFT SIZE 35 PIXEL // Telefone
	ADD COLUMN TO oMailing HEADER STR0033 OEM DATA {|| aMailing[oMailing:nAt,9]}  ALIGN LEFT SIZE 35 PIXEL // Fax
	ADD COLUMN TO oMailing HEADER STR0034 OEM DATA {|| aMailing[oMailing:nAt,10]} ALIGN LEFT SIZE 30 PIXEL // EMAIL
	ADD COLUMN TO oMailing HEADER STR0035 OEM DATA {|| aMailing[oMailing:nAt,11]} ALIGN LEFT SIZE 40 PIXEL // Url
	ADD COLUMN TO oMailing HEADER STR0036 OEM DATA {|| aMailing[oMailing:nAt,12]} ALIGN LEFT SIZE 30 PIXEL // CGC
	ADD COLUMN TO oMailing HEADER STR0037 OEM DATA {|| aMailing[oMailing:nAt,13]} ALIGN LEFT SIZE 50 PIXEL // Contato
	ADD COLUMN TO oMailing HEADER STR0038 OEM DATA {|| aMailing[oMailing:nAt,14]} ALIGN LEFT SIZE 50 PIXEL // Cargo do Contato
	
ACTIVATE MSDIALOG oDlg CENTERED ON INIT (EnchoiceBar(oDlg, {|| ( Processa({||U_TMKGRVAC(aMailing)},STR0022,,.T.),oDlg:End())},{||oDlg:End()},,@aButtons))


Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ Tk341LeArq  º Autor ³ Vendas Clientes  º Data ³  12/07/01  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Executa a leitura do arquivo de mailing                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CALL CENTER				                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Tk341LeArq(oMailing,aMailing,cDir,cArquivo,cMailing)

Local lRet := .T.		// Retorno da funcao
Local nQtdCol := Len(oMailing:GetColSizes())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o arquivo .CSV existe e se seu nome coincide com a empresa selecionada  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cDir) .AND. (Upper((Alltrim(cMailing)+".CSV")) == Upper((cArquivo)) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa a regua de processamento                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa({|| aMailing := Tk341LeTexto(cDir,nQtdCol) },STR0009,,.T.) //"Importando Mailing..."

	If (Len(aMailing) > 0)
		oMailing:SetArray(aMailing)
		oMailing:Refresh()
	Endif
	
Else
	Help(" ",1,"NAO_CSV")
	lRet := .F.
Endif

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Tk341LeTexto  º Autor ³ Vendas Clientes    º Data ³12/07/01 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Leitura do arquivo de texto para conversao em tabela		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Uso       ³ CALL CENTER                                                ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TK341LeTexto(cDir,nQtdCol)

Local aEstrutura := {}		// Estrutura com os campos do mailing

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para estruturacao do array importado do arquivo de mailing  ³
//³Retorna o Array aMailing.            								        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEstrutura := U_TMKMAIL(cDir,nQtdCol)

Return(aEstrutura)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TK341Arquivo ³ Autor ³Vendas Clientes     ³ Data ³09/08/01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Abre uma janela do tipo "Open File" para selecao de arquivo ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso	     ³CALL CENTER                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Tk341Arquivo(cDir,cArquivo,oArquivo)

Local cTipoArq:= ""

cTipoArq := STR0042			//"Todos os Arquivos (*.CSV)     | *.CSV | "
cDir	 := cGetFile(cTipoArq,STR0043,0,"SERVIDOR\",.T.,GETF_LOCALFLOPPY + GETF_LOCALHARD + GETF_NETWORKDRIVE) //"Selecione o arquivo de Mailing"

cArquivo := SubStr(cDir,RAT("\",cDir) + 1,Len(cDir))
oArquivo:Refresh()

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Tk341Prospect ³ Autor ³ Vendas Clientes   ³ Data ³ 12/07/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Seleciona os Suspects e executa a conversao para Prospect   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CALL CENTER                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Tk341Prospect()
Local lRet := .T.

If Pergunte("TMK341",.T.)
	Processa({||Tk341GrvPros()},STR0039,,.T.)  // Gravando o Prospect...
Else
	lRet := .F.
Endif

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Tk341GrvPros  ³ Autor ³ Vendas Clientes   ³ Data ³ 12/07/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Gravacao dos Prospects a partir da tabela ACH(Suspects)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CALL CENTER                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Tk341GrvPros()

ProcRegua(RecCount())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava informacoes do ACH990 para o cadastro de Prospect³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectarea("ACH")
DbSetorder(1)
DbSeek(xFilial("ACH")+ ALLTRIM(MV_PAR03),.T.) // Codigo inicial

While ((!ACH->(Eof())) .AND. (xFilial("ACH") == ACH->ACH_FILIAL) .AND. (ACH->ACH_CODIGO <= MV_PAR04)) //Codigo Final
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa as validacoes para gravacao	               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (mv_par01 == 1) //Validacao de Prospect pelo CGC = SIM
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o CGC do SUSPECT estiver VAZIO nao converte  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(AllTrim(ACH->ACH_CGC))
			DbSelectArea("ACH")
			ACH->(DbSkip())
			IncProc()
			Loop
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se existir um PROSPECT ja cadastradado com o mesmo CGC avanca para o proximo SUSPECT³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SUS")
		DbSetOrder(4)
		If DbSeek(xFilial("SUS") + ACH->ACH_CGC)
			DbSelectArea("ACH")
			ACH->(DbSkip())
			IncProc()
			Loop
		Endif
	Endif
	
	If (MV_PAR02 == 1) //Validacao de Cliente pelo CGC
		
		If Empty(AllTrim(ACH->ACH_CGC))
			DbSelectArea("ACH")
			ACH->(DbSkip())
			IncProc()
			Loop
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se existir um cliente com esse CGC nao grava no PROSPECT  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SA1")
		DbSetOrder(3)
		If DbSeek(xFilial("SA1") + ACH->ACH_CGC)
			DbSelectArea("ACH")
			ACH->(DbSkip())
			IncProc()
			Loop
		Endif
	Endif
	
	BEGIN TRANSACTION

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava um novo registro no SUS com as informacoes desse Suspect atual³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TK341GrvSTP(ACH->ACH_CODIGO,ACH->ACH_LOJA,NIL)
	    
	END TRANSACTION

	DbSelectArea("ACH")
	ACH->(DbSkip())
	IncProc()
End

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TK341Tipo     ³ Autor ³ Vendas Clientes   ³ Data ³ 22/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Conversao do tipo de consumidor 						      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CALL CENTER                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Tk341Tipo(cTipo)

If cTipo == "1"
	cTipo := "F"
ElseIf cTipo == "2"
	cTipo := "L"
ElseIf cTipo == "3"
	cTipo := "R"
ElseIf cTipo == "4"
	cTipo := "S"
ElseIf cTipo == "5"
	cTipo := "X"
ElseIf cTipo == "6"		// Esse tipo e usado para localizacoes
	cTipo := "M"
Endif

Return(cTipo)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tk341GrvSTPºAutor  ³Vendas Clientes  	  º Data ³  31/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³                                                             º±±
±±º          ³Objetivo:                                                    º±±
±±º          ³Funcao para gravar um novo prospect a partir de um suspect   º±±
±±º          ³sem apagar o suspect e atualizando a classificacao do mesmo  º±±
±±º          ³                                                             º±±
±±º          ³Premissas:                                                   º±±
±±º          ³Todas as validacoes ja foram feitas antes de executar essa   º±±
±±º          ³funcao no programa de origem                                 º±±
±±º          ³                                                             º±±
±±º          ³Observacoes Importantes:                                     º±±
±±º          ³Essa funcao e executada pelo Cadastro de Suspect (no momento º±±
±±º          ³de passar para "Prospect" e no atendimento de Telemarketing  º±±
±±º          ³para fazer o mesmo processo (Converter de Suspect para       º±±
±±º          ³Prospect                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³CADASTRO DE SUSPECT e TELEMARKETING                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Tk341GrvSTP(cCodigo,cLoja,lProspect)

Local cCodPro 		:= CRIAVAR("US_COD",.F.)		// Futuro codigo do novo prospect que sera INCLUIDO no SUS
Local lRet 	  		:= .T.							// Retorno da gravacao
Local nCont     	:= 0 							// Contador de campos
Local nSaveSx8 		:= GetSX8Len()					// Funcao de numeracao
Local aContato		:= {}							// Dados dos contatos copiados

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pontos de entrada da gravacao de Suspect para Prospect³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lTMKSUSP  	:= FindFunction("U_TMKSUSP")	// P.E. ANTES da gravacap de Suspect para Prospect
Local lTMKGRSP		:= FindFunction("U_TMKGRSP")	// P.E. DEPOIS da gravacao de Suspect para Prospect
Local lAtuADL		:= .F.
Local lNewWArea     := ADL->(FieldPos("ADL_CGC")) > 0	// Indica se utiliza a nova workarea

Local aRegs			:= {}							// Retorno esperado do P.E. TK341GPROS 
Local lTK341GPROS	:= FindFunction("U_TK341GPROS")	// P.E. DEPOIS da gravacao de Suspect para Prospect 

SX2->(DbSetOrder(1))

lAtuADL := SX2->(DbSeek("ADL")) .AND. (SUS->(FieldPos("US_VEND")) > 0) .AND. (ACH->(FieldPos("ACH_VEND")) > 0)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada antes da conversao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTMKSUSP              		
   lRet :=	U_TMKSUSP(cCodigo+cLoja)
   If ValType(lRet) <> "L"
      lRet := .F.
   Endif   
Endif
If !lRet											// SOMENTE para campos do usuario no cadastro de Prospect
   Return(lRet)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada para pegar o conteudo dos campos especificos do SUS ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTK341GPROS
	aRegs := U_TK341GPROS()  
    If ValType(aRegs) <> "A"
      aRegs := {}
   Endif   
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava informacoes do ACH para o cadastro de Prospect	            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectarea("ACH")
DbSetorder(1)
If DbSeek(xFilial("ACH")+ cCodigo + cLoja)
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida se realmente nao tem um PROSPECT com o mesmo codigo no cadastro atual³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Begin Transaction
	
	cCodPro := TkNumero("SUS","US_COD")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia a Gravacao no SUS                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectarea("SUS")
	Reclock("SUS",.T.)
	Replace US_FILIAL	With xFilial("SUS")
	Replace US_COD	    With cCodPro
	Replace US_LOJA	    With ACH->ACH_LOJA
	Replace US_TIPO	    With Tk341Tipo(ACH->ACH_TIPO)
	Replace US_NOME	    With ACH->ACH_RAZAO
	Replace US_NREDUZ   With IIf(Empty(ACH->ACH_NFANT),ACH->ACH_RAZAO,ACH->ACH_NFANT)
	Replace US_END      With ACH->ACH_END
	Replace US_MUN      With ACH->ACH_CIDADE
	Replace US_BAIRRO   With ACH->ACH_BAIRRO		
	Replace US_CEP      With ACH->ACH_CEP
	Replace US_EST 	    With ACH->ACH_EST
	Replace US_DDD	    With ACH->ACH_DDD
	Replace US_DDI	    With ACH->ACH_DDI
	Replace US_TEL	    With SgLimpaTel(ACH->ACH_TEL)
	Replace US_FAX      With ACH->ACH_FAX
	Replace US_EMAIL    With ACH->ACH_EMAIL
	Replace US_URL	    With ACH->ACH_URL
	Replace US_CGC      With Tk341AjCGC( ACH->ACH_CGC )
	Replace US_STATUS   With "1"			// "Classificado" - Status inicial quando o suspect passa para Prospect
	Replace US_ORIGEM   With "1"			// "Mailing" - Origem desse prospect
	
	If(SUS->(FieldPos("US_DTCAD"))>0)	
		Replace US_DTCAD   With Date()		// Data de cadastro com a data atual
		Replace US_HRCAD   With Time()		// Hora do cadastro com a hora atual
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao dos campos CNAE, Faturamento, Funcionarios³
	//³Pais e midia                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (SUS->(FieldPos("US_CNAE")) > 0) .AND. (ACH->(FieldPos("ACH_CNAE")) > 0)
		Replace US_CNAE		With ACH->ACH_CNAE
	EndIf
	
	If (SUS->(FieldPos("US_FATANU")) > 0) .AND. (ACH->(FieldPos("ACH_FATANU")) > 0) 
		Replace US_FATANU	With ACH->ACH_FATANU
	EndIf

	If (SUS->(FieldPos("US_QTFUNC")) > 0) .AND. (ACH->(FieldPos("ACH_QTFUNC")) > 0)
		Replace US_QTFUNC	With ACH->ACH_QTFUNC
	EndIf
	
	If (SUS->(FieldPos("US_PAIS")) > 0) .AND. (ACH->(FieldPos("ACH_PAIS")) > 0)
		Replace US_PAIS		With ACH->ACH_PAIS
	EndIf	

	If (SUS->(FieldPos("US_MIDIA")) > 0) .AND. (ACH->(FieldPos("ACH_MIDIA")) > 0)
		Replace US_MIDIA	With ACH->ACH_MIDIA
	EndIf	

	If (SUS->(FieldPos("US_VEND")) > 0) .AND. (ACH->(FieldPos("ACH_VEND")) > 0)
		Replace US_VEND	With ACH->ACH_VEND
	EndIf		

	/*	
	  ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	  ³Grava os campos de usuario atraves do retorno do P.E.  			³
	  ³Porque os campos podem nao tem o mesmo nome no SUS iguais ao ACH ³
	  ³                                                                 ³
	  ³Estrutura do Array de Retorno                                    ³
	  ³aRegs[1][1]  =  Codigo do Suspect   Ex: ACH->ACH_CODIGO          ³
	  ³aRegs[1][2]  =  Campo               Ex: "US_xxxxxx"				³
	  ³aRegs[1][3]  =  Conteudo 		   Ex: "Microsiga Software SA"  ³
	  ³                                                                 ³
	  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/  
	If Len(aRegs) > 0
		For nCont := 1 TO Len(aRegs)
			If aRegs[nCont][1] == ACH->ACH_CODIGO   // Se este item pertencer ao registro posicionado grava.
				Replace &(aRegs[nCont][2]) With aRegs[nCont][3]
			Endif
		Next nCont
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao dos campos para mapear a origem do prospect³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If  SUS->(FieldPos("US_ORIGEM")) > 0 .And. SUS->(FieldPos("US_ENTORI"))>0                                                    
		Replace US_ORIGEM   With ACH->ACH_ORIGEM		
   		Replace US_ENTORI   With ACH->ACH_ENTORI
	EndIf
		
	MsUnlock()
	FkCommit()
	While (GetSx8Len() > nSaveSx8)
		ConfirmSX8()
	End	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza o Prospect   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lProspect <> NIL
		lProspect := .T.
	Endif
	
	lRet := .T.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alteracao da entidade ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("AC8")
	DbSetOrder(2) 				//AC8_FILIAL+AC8_ENTIDA+AC8_FILENT+AC8_CODENT+AC8_CODCON
	If DbSeek(xFilial("AC8")+("ACH")+(xFilial("ACH"))+ALLTRIM(cCodigo+cLoja))
		
		While (!Eof()) 								.AND. ;
			(AC8->AC8_FILIAL == xFilial("AC8")) 	.AND. ;
			(AC8->AC8_ENTIDA == "ACH") 				.AND. ;
			(AC8->AC8_FILENT == xFilial("ACH")) 	.AND. ;
			(ALLTRIM(AC8->AC8_CODENT) == ALLTRIM(cCodigo+cLoja))

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Armazena os contatos ja existentes no suspect para copia³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AAdd(aContato,{	xFilial("AC8")			,;
							"SUS"					,;
							xFilial("SUS")			,;
							cCodPro + ACH->ACH_LOJA	,;
							AC8->AC8_CODCON			})
			AC8->(DbSkip())
		End
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Copia os contatos para o prospect³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nCont := 1 to Len(aContato)
			Reclock("AC8",.T.)
			Replace AC8_FILIAL  With aContato[nCont][1]
			Replace AC8_ENTIDA  With aContato[nCont][2]
			Replace AC8_FILENT  With aContato[nCont][3]
			Replace AC8_CODENT	With aContato[nCont][4]
			Replace AC8_CODCON	With aContato[nCont][5]
			MsUnlock()
			FkCommit()
		Next nCont

	Endif
	
	DbSelectArea("ACH")
	Reclock( "ACH" ,.F.,.T.)
	Replace ACH->ACH_CODPRO With cCodPro
	Replace ACH->ACH_LOJPRO With ACH->ACH_LOJA
	Replace ACH->ACH_STATUS With "6"
	Replace ACH->ACH_DTCONV With Date()
	If(ACH->(FieldPos("ACH_HRCONV"))>0)
		Replace ACH->ACH_HRCONV With Time()
	End    
	MsUnlock()
	FkCommit()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza o relacionamento com o ADL (conta do vendedor)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAtuADL
		If lNewWArea
			If FindFunction("Ft520UpdEn")
				Ft520UpdEn("ACH"			, "SUS"	   		, ACH->ACH_CODIGO, SUS->US_COD	,;
							ACH->ACH_LOJA	, SUS->US_LOJA	)
			EndIf
		Else
			Ft520AltEn(	4			, ACH->ACH_VEND	,	 "SUS"	, SUS->US_COD	,;
			 			SUS->US_LOJA)
		EndIf
	EndIf
	
    End Transaction
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de Entrada depois da conversao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lTMKGRSP
		U_TMKGRSP(cCodPro,ACH->ACH_LOJA)
	Endif
Endif 

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tk341AjuCGCºAutor  ³Vendas Clientes  	  º Data ³  10/09/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Objetivo:                                                    º±±
±±º          ³Funcao para gravar no cadatro de prospect o CGC sem picture  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³CADASTRO DE SUSPECT                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³cCGC - CGC do suspect para retirar a formatacao              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Tk341AjCGC( cCGC )
Default	cCGC := ""		// Variavel com o CGC

If !Empty( cCGC )
	cCGC := StrTran(cCGC,".","")
	cCGC := StrTran(cCGC,"-","")
	cCGC := StrTran(cCGC,"/","")   
	          
	cCGC := PadR( cCGC, TamSX3("A1_CGC")[1] )
Endif
Return cCGC

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tk341Edit  ºAutor  ³Vendas Clientes     º Data ³ 27/11/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Tela de edicao dos registros do prospect, substituindo a     º±±
±±º          ³AxAltera e AxInclui, para permitir que outro botao feche a   º±±
±±º          ³tela.                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³CADASTRO DE SUSPECT                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³cAlias - Alias do suspect                                    º±±
±±º          ³nReg   - Numero do registro editado (na alteracao)           º±±
±±º          ³nOpc   - Opcao do menu selecionada                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Tk341Edit(cAlias,nReg,nOpc)

Local aArea		 := GetArea()			 					// Salva posicionamento atual
Local nOpcA		 := 0										// Opcao selecionada (1 - confirmou a tela)
Local lMemoria 	 := .F.										// Indica se a enchoice utilizara variaveis de memoria ou os campos da tabela na edicao         
Local cMemo		 := ""										// Conteudo dos campos memo para gravacao
Local nX		 := 0					 					// Auxiliar de loop
Local nLenSX8	 := GetSX8Len()			  					// Posicao atual na pilha de sequenciais de codigos
Local bCampo	 := {|nCPO| Field(nCPO) }  					// Codeblock executado na gravacao dos campos
Local bEndDlg 	 := {|lOk| lOk:=oDlg:End(), nOpcA:=1, lOk}	// Codeblock executado na finalizacao do dialogo
Local oEnch		 := Nil										// Objeto da enchoice
Local aButtons	 := {}										// Botoes especificos da interface
Local cTudoOk	 := ".T."									// Validacao da tela
Local bOk		 := &("{|| "+cTudoOk+"}")					// Codeblock executado na finalizacao da tela
Local oDlg		 := Nil										// Objeto do dialogo
Local cAliasMemo := ""										// Alias do memo
Local lTK341GRV	 := FindFunction("U_TK341GRV")				// Ponto de entrada ao final da gravacao
Local lTKALTACH  := ExistBlock("TKALTACH") 					// Ponto de entrada antes da exclusão do suspect
Local lRet		 := .F.										// Retorno do ponto de entrada TKALTACH
Local lTK341BUT	 := FindFunction("U_TK341BUT")				// Ponto de entrada para criacao de botoes
Local aRetPE	 := {}										// Array contendo os botoes criados no P.E.
Local aSizeAut 	 := MsAdvSize() 							// Array com a dimensao de tela  
Local aObjects   := {}										// Array do objeto
Local aInfo      := {} 										// Array com as coordenadas 
Local aPosObj	 := {}										// Posicao da Tela
// Criacao de variaveis 
Local lTk341WkUsr	:= ExistBlock("TK341WKUSR")
Local lTk341TOK	    := ExistBlock("TK341TOK")
Local cWrkUsr		:= "" 
Local bOkPE	   		:= {}

Private aTELA[0][0]
Private aGETS[0] 

// PE para colocar a area de trabalho
If lTk341WkUsr
	cWrkUsr := ExecBlock("TK341WKUSR",.F.,.F.)
	If ValType(cWrkUsr) <> "C"
		cWrkUsr := ""
	EndIf
EndIf 

If lTk341TOK
	bOkPE := ExecBlock("TK341TOK",.F.,.F.,{nOpc,bOk})
	If ValType(bOkPE) == "B"
		bOk := bOkPE 
	Else 
   		bOk := &("{|| "+cTudoOk+"}")		
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o script foi acionado atraves da workarea, verifica se o³
//³grupo do representante atual possui permissao para executar³
//³scripts                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( IsInCallStack("FATA320") .OR. ( lTk341WkUsr .AND. !Empty(cWrkUsr) .AND. IsInCallStack(cWrkUsr) ) ) .AND. (ACA->(FieldPos("ACA_QUASUS")) > 0)

	ACA->(DbSetOrder(1))	//ACA_FILIAL+ACA_GRPREP

	If 	ACA->(DbSeek(xFilial("ACA") + SA3->A3_GRPREP))	.AND.;
		ACA->ACA_QUASUS == "1"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Adiciona botoes especificos na Enchoice³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Aadd(aButtons,{"SELECT", {|| TMKA342(M->ACH_CODIGO,M->ACH_LOJA, @oDlg, @nOpcA, M->ACH_VEND ) }, STR0067, STR0068})	//"Qualificar suspect" "Qualificar"
	EndIf
EndIf

// Botão com link para o site da Receita Federal
If cPaisLoc == "BRA"
	aAdd( aButtons, { "WEB", {|| Tk341CNPJ( M->ACH_CGC ) }, STR0063, STR0064} )	// "Consultar CNPJ junto à Receita Federal"###"CNPJ"
EndIf

If ALTERA
	// Botão para acessar Script de Campanha
	aAdd( aButtons, { "PRODUTO", {|| TkLstScr( nOpc, cAlias, M->ACH_CODIGO, M->ACH_LOJA) }, STR0065, STR0066 } ) //"Scripts de Campanha"###"Scripts"

	// Botao para associar contatos
	aAdd(aButtons,{"CLIENTE",{|| SaveInter(),FtContato( cAlias, nReg, nOpc ),RestInter()}, STR0072, STR0072 } ) //"Contatos"

	//Botão para visualizar imagem integrada com o uMov.me
	If FindFunction("Tk710VerImg") .AND. FieldPos("ACH_IMGUMO") > 0
		aAdd(aButtons,{"IMG.uMov.me",{|| SaveInter(),Tk710VerImg(M->ACH_IMGUMO),RestInter()}, STR0077, STR0077 } ) //"IMG.uMov.me"
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para criacao de botoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTK341BUT 
	aRetPe	:= U_Tk341But()
	If ValType(aRetPE) == "A"
		For nX := 1 to Len(aRetPE)
			AAdd(aButtons,aClone(aRetPE[nX]))
		Next nX
	EndIf
EndIf

DbSelectArea(cAlias)
RegToMemory(cAlias, INCLUI, lMemoria )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para campos Memos Virtuais ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("aMemos")=="A"
	For nX :=1 To Len(aMemos)
		cMemo := aMemos[nX][2]
		If ExistIni(cMemo)
			&cMemo := InitPad(SX3->X3_RELACAO)
		Else
			&cMemo := ""
		EndIf
	Next nX
EndIf

bEndDlg := {|lOk| If(lOk:=oDlg:End(),nOpcA:=1,nOpcA:=3), lOk}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da interface e da enchoice³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] PIXEL OF oMainWnd

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dimensionamento variavel da tela ³          
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(aObjects,{100,100,.T.,.T.})
aInfo   := {aSizeAut[1],aSizeAut[2],aSizeAut[3],aSizeAut[4],3,3} 
aPosObj := MsObjSize(aInfo,aObjects,.T.)

oEnch := MsMGet():New( cAlias,nReg,nOpc,Nil,Nil,Nil,Nil,aPosObj[1],Nil,Nil,Nil,Nil,cTudoOk,oDlg,.F.,lMemoria)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela).And.Eval(bOk),Eval(bEndDlg),(nOpcA:=3,.f.))},{|| nOpcA := 3,oDlg:End()},,aButtons)

If lTKALTACH .And. nOpc == 4
	lRet := ExecBlock("TKALTACH",.F.,.F.)
	If ValType(lRet) == "L"
		If !lRet
			nOpcA := 0
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao da enchoice                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcA == 1
	Begin Transaction
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava os campos da tabela³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock(cAlias,INCLUI)
		For nX := 1 TO FCount()
			If "_FILIAL"$FieldName(nX)
				FieldPut(nX,xFilial(cAlias))
			Else
				FieldPut(nX,M->&(EVAL(bCampo,nX)))
			EndIf
		Next nX
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava os campos Memos Virtuais         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Type("aMemos") == "A"
			For nX := 1 to Len(aMemos)
				cAliasMemo := If(len(aMemos[nX]) == 3,aMemos[nX][3],Nil)
				MSMM(,TamSx3(aMemos[nX][2])[1],,&aMemos[nX][2],1,,,cAlias,aMemos[nX][1],cAliasMemo)
			Next nX
		EndIf

		MsUnLock()
		
		While ( GetSX8Len() > nLenSX8 )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Confirma a numeracao com a verificacao do numero gravado ativado  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ConfirmSx8()
		EndDo

	End Transaction
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de entrada apos a gravacao do suspect³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lTK341GRV
		U_TK341GRV(nOpc,ACH->(Recno()))
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inclusao do Suspect ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If INCLUI
		If FindFunction("TMKA520O")
			ExecCRMPro("000004")
		Endif
		If ACH->( FieldPos("ACH_RESERV") ) > 0

			If ACH->ACH_RESERV == "1"
				If FindFunction("TMKA520O")
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Reserva do Suspect ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					ExecCRMPro("000005")
				Endif
			Endif
		Endif
	Endif

Else
	While ( GetSX8Len() > nLenSX8 )
		RollBackSX8()
	EndDo
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura a area apenas quando nao for a propria tabela ACH³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aArea[1] <> "ACH"
	RestArea(aArea)
EndIf

Return nOpcA
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Tk341Vis  ³Autor  ³ Rafael Rodrigues      ³ Data ³ 27/11/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Programa de Visualizacao de Suspects                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³CALL CENTER                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Tk341Vis(cAlias,nReg,nOpc)

Local aButtons	:= {}								// Botões adicionais para a EnchoiceBar
Local lTK341BUT	:= FindFunction("U_TK341BUT")		// Ponto de entrada para criacao de botoes
Local nX		:= 0

// Botão para acessar Script de Campanha
aAdd( aButtons, { "PRODUTO", {|| TkLstScr( nOpc, cAlias, M->ACH_CODIGO, M->ACH_LOJA) }, STR0065, STR0066 } ) //"Scripts de Campanha"###"Scripts"

// Botao para associar contatos
aAdd( aButtons, {"CLIENTE", {|| SaveInter(),FtContato( cAlias, nReg, nOpc ),RestInter()}, STR0072, STR0072 } ) //"Contatos"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para criacao de botoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTK341BUT 
	aRetPe	:= U_Tk341But()
	If ValType(aRetPE) == "A"
		For nX := 1 to Len(aRetPE)
			AAdd(aButtons,aClone(aRetPE[nX]))
		Next nX
	EndIf
EndIf

// Botão com link para o site da Receita Federal
If cPaisLoc == "BRA"
	aAdd( aButtons, { "WEB", {|| Tk341CNPJ( M->ACH_CGC ) }, STR0063, STR0064} )	// "Consultar CNPJ junto à Receita Federal"###"CNPJ"
EndIf
						
AxVisual(cAlias,nReg,nOpc,/*aAcho*/,/*nColMens*/,/*cMensagem*/,/*cFunc*/,aButtons)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tk341CNPJ ºAutor  ³Rafael Rodrigues    º Data ³  30/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua link com o site da Receita Federal para consulta da  º±±
±±º          ³situacao do CNPJ da empresa.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³cCNPJ - CNPJ a ser consultado                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³CALL CENTER - TMKA341                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Tk341CNPJ( cCNPJ )
Local cURL := GetNewPar( "MV_TMKURLR", "http://www.receita.fazenda.gov.br/PessoaJuridica/CNPJ/cnpjreva/Cnpjreva_Solicitacao2.asp" )

ShellExecute("open", cURL+"?cnpj="+Alltrim(cCNPJ), "", "", 1)

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TK341RESV    ³ Autor ³ Vendas CRM         ³ Data ³18/01/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Codigo do Vendedor corrente                         ³±±
±±³          ³ExpC2 - Reserva Sim/Nao                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao para controlar a quantidade maxima de contas  de    ³±±
±±³          ³ cliente do vendedor.                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TK341RESV(cCodRepres,cReserva)

Local AreaAnt	:=	GetArea()
Local nMaxCota 	:= 0         // nr. maximo de conta do cleinte
Local aRet      := {}       // retono da função Ft520Total()
Local nSomaConta:= 0
Local nContador := 0
Local lRet		:= .T.

If SA3->( FieldPos("A3_QTCONTA") ) = 0 .OR. ACH->( FieldPos("ACH_RESERV") ) = 0 .OR.  ACH->( FieldPos("ACH_VEND") ) = 0
	RestArea(AreaAnt)
	Return(lRet)
Endif
  
If Empty(cCodRepres) .and. cReserva <> "2"
	Aviso( STR0071, STR0070, { STR0021 } ) //"Atencao"###"Preencher o codigo do vendedor antes de definir a reserva'###"Ok""
	M->ACH_RESERV  := Space(TamSX3("ACH_RESERV")[1])
	RestArea(AreaAnt)
	lRet :=	.F.
	Return(lRet)
Endif

nMaxCota:= SuperGetMv("MV_FATCON",,0)

Posicione("SA3",1,xFilial("SA3") + cCodRepres,"A3_COD")

If cReserva = "1"
	
	If SA3->A3_QTCONTA > 0 // caso esteja informado no SA3
		aRet := Ft520Total(cCodRepres)
		
		For nContador:=1 to Len(aRet)
			nSomaConta+=aRet[nContador]
		Next nContador
		
		If Inclui
			nSomaConta++ // Atribui mais um referente ao atual
		Endif
		
		If nSomaConta > SA3->A3_QTCONTA
			Aviso( STR0071, STR0069 , { STR0021 } ) //"Atencao"###"Numero maximo de contas de clinte para esse vendedor foi atingida"###"Ok"
			M->ACH_VEND    := Space(TamSX3("ACH_VEND")[1])
			M->ACH_RESERV  := Space(TamSX3("ACH_RESERV")[1])
		Endif
	Else  // se não Pegar do Parametro
		
		aRet := Ft520Total(cCodRepres)
		
		For nContador:=1 to Len(aRet)
			nSomaConta+=aRet[nContador]
		Next nContador
		
		If Inclui
			nSomaConta++ // Atribui mais um referente ao atual
		Endif
		
		If nSomaConta > nMaxCota
			Aviso( STR0071, STR0069 , { STR0021 } ) //"Atencao"###"Numero maximo de contas de cliente para esse vendedor foi atingida"###"Ok"
			M->ACH_VEND    := Space(TamSX3("ACH_VEND")[1])
			M->ACH_RESERV  := Space(TamSX3("ACH_RESERV")[1])
			lRet :=	.F.
		Endif
	Endif
Endif
RestArea(AreaAnt)

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TmkA341RotºAutor  ³Vendas CRM          º Data ³  15/09/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o array aRotina do Tmka341                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MATA030                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TmkA341Rot()
Return MenuDef()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tk341AjustºAutor  ³ Vendas Clientes    º Data ³  02/02/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Correcoes pontuais nos dicionarios da versao 10             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Tk341Ajusta()


DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("ACH_OBS")  .AND. SX3->X3_TAMANHO > 250
	RecLock("SX3",.F.)
	Replace SX3->X3_TAMANHO With 250
	MsUnlock()
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Tk341Inc  ³Autor  ³Vendas Clientes  	    ³ Data ³ 23/09/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Programa de Inclusao de Suspects                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³CALL CENTER                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Tk341INC(cAlias,nReg,nOpc)

Local nOpcA 	 := 0								// Retorno da confirmacao de inclusao / alteracao
Local lTMKINCACH := FindFunction("U_TMKINCACH")		// P.E  Depois da inclusao do contato.
Local lAtuADL	 := .F.					   			// Indica se a tabela ADL deve ser atualizada
Local lNewWArea  := ADL->(FieldPos("ADL_CGC")) > 0	// Indica se utiliza a nova workarea

SX2->(DbSetOrder(1))

lAtuADL := SX2->(DbSeek("ADL")) .AND. ACH->(FieldPos("ACH_VEND")) > 0

If ( Type("lTk341Auto") == "U" )
	lTk341Auto := .F.
EndIf

If !( lTk341Auto )

	nOpcA := Tk341Edit(cAlias,nReg,nOpc)

	If nOpcA == 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se houve confirmacao executa o P.E.   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lTMKINCACH
			U_TMKINCACH()
		Endif
	Endif
Else
	nOpcA := AxIncluiAuto(cAlias)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz amarracao com a tabela ADL³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcA == 1 .AND. lAtuADL .AND. !Empty(ACH->ACH_VEND)
	If lNewWArea
		If FindFunction("Ft520Inc")
			Ft520Inc(ACH->ACH_VEND,"ACH",ACH->ACH_CODIGO,ACH->ACH_LOJA)
		EndIf
	Else
		Ft520AltEn(	3				, ACH->ACH_VEND	,"ACH"	, ACH->ACH_CODIGO	,;
					ACH->ACH_LOJA	)
	EndIf
EndIf
	
DbSelectArea(cAlias)

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Tk341Alt  ³Autor  ³Vendas Clientes  	    ³ Data ³ 27/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Programa de Alteracao de Suspects                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³CALL CENTER                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Tk341Alt(cAlias,nReg,nOpc)

Local nOpcA	 		:= 0								// Retorno da confirmacao de inclusao / alteracao
Local lRet	 		:= .F.								// Retorno da funcao					
Local lAtuADL		:= .F.							// Indica se a tabela ADL deve ser atualizada
Local cVendAnt		:= ""                                              
Local cNomeAnt		:= ""
Local cCGCAnt		:= ""
Local lNewWArea     := ADL->(FieldPos("ADL_CGC")) > 0	// Indica se utiliza a nova workarea

SX2->(DbSetOrder(1))

lAtuADL := SX2->(DbSeek("ADL")) .AND. ACH->(FieldPos("ACH_VEND")) > 0

If ACH->ACH_STATUS == "6" // Prospect
	Help(" ",1,"TMKALTS")
    Return(lRet)
Endif

lRet 	:= .T.    
cVendAnt:= ACH->ACH_VEND
cNomeAnt:= ACH->ACH_RAZAO
cCGCAnt := ACH->ACH_CGC

If ( Type("lTk341Auto") == "U" .OR. !lTk341Auto )
	nOpcA := Tk341Edit(cAlias,nReg,nOpc)
Else
	nOpcA := AxIncluiAuto(cAlias,NIL,NIL,nOpc,ACH->(RecNo()))
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz amarracao com a tabela ADL³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcA == 1 .AND. lAtuADL
	If lNewWArea
		If FindFunction("FT520Inc")
			If Empty(cVendAnt) .AND. !Empty(ACH->ACH_VEND)
				Ft520Inc(ACH->ACH_VEND,"ACH",ACH->ACH_CODIGO,ACH->ACH_LOJA)
			ElseIf !Empty(cVendAnt) .AND. ACH->ACH_VEND <> cVendAnt
				Ft520Alt(cVendAnt,ACH->ACH_VEND,"ACH",ACH->ACH_CODIGO,ACH->ACH_LOJA)
			EndIf
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza a tabela de referencia ADL³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			#IFDEF TOP
				If ((cCGCAnt <> ACH->ACH_CGC) .OR. (cNomeAnt <> ACH->ACH_RAZAO)) .AND. FindFunction("Ft520AtuEn")
					Ft520AtuEn("ACH",ACH->ACH_CODIGO,ACH->ACH_LOJA,ACH->ACH_RAZAO,ACH->ACH_CGC)
				EndIf
			#ENDIF
		EndIf
	Else
		Ft520AltEn( 4				, ACH->ACH_VEND	,"ACH"	, ACH->ACH_CODIGO	,;
					ACH->ACH_LOJA	)
	EndIf
EndIf

DbSelectArea(cAlias)
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³TK341Del  ºAutor  ³ Vendas Clientes  	 º Data ³  07/12/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de Exclusao de suspect                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Uso       ³ CALL CENTER                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Tk341Del(cAlias,nReg,nOpc)

Local lRet      := .T.						// Retorno da funcao
Local nBusca	:= 0 						// Contador
Local nOpcA		:= 0						// Escolha do usuario 
Local nRecnoSM0 := SM0->(RecNo())			// Posição do registro na área SM0
Local aSM0CodFil:= {}						// Lista de filiais
Local aParams	:= {{||},{||.T.}, {||}, {||} }	// Códigos de bloco que serão executados, sendo [1] antes da abertura da tela e [2] antes da gravação. Obs. O retorno do [2] irá permitir .T. ou não .F. a gravação da exclusão do suspect.
Local lTKDELACH	:= ExistBlock("TKDELACH")	// Ponto de entrada antes da exclusão do suspect
Local lAtuADL	:= .F.						// Indica se a tabela ADL deve ser atualizada
Local cVend		:= ""						// Vendedor associado ao suspect
Local cCodigo	:= ""						// Codigo do suspect
Local cLoja		:= ""						// Loja do suspect
Local lNewWArea := ADL->(FieldPos("ADL_CGC")) > 0	// Indica se utiliza a nova workarea

SX2->(DbSetOrder(1))

lAtuADL := SX2->(DbSeek("ADL")) .AND. ACH->(FieldPos("ACH_VEND")) > 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Passa para o AxDeleta a execução do ponto de entrada,³
//³antes de gravação.                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTKDELACH
	aParams[2] := {||ExecBlock("TKDELACH",.F.,.F.)}
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preenche um array com as filiais.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SM0")
DbGoTop()
While ! Eof()
	If SM0->M0_CODIGO == cEmpAnt
		Aadd(aSM0CodFil, FWGETCODFILIAL)
	Endif
	DbSkip()
End
DBGoTo(nRecnoSM0)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe algum movimento desta entidade no telemarketing ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DBSelectArea("SUC")
DBSetOrder(2)
aFiliais := If(FWModeAccess("SUC",3) == "E" .and. FWModeAccess("ACH",3) == "C", aClone(aSM0CodFil), {xFilial()})
For nBusca := 1 to Len(aFiliais)
   	If DBSeek(aFiliais[nBusca]+'ACH'+ACH->ACH_CODIGO+ACH->ACH_LOJA)
   	   Help(" ",1,"TMKNDELREL")
   	   lRet := .F.
    EndIf
Next nBusca
DbSelectArea("ACH")

If ( Type("lTk341Auto") == "U" .OR. !lTk341Auto )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a tabela ADL existe, pois se não existir não estamos³
	//³no release 1.3 do P10.                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If ChkFile("ADL")
		cVend	:= ACH->ACH_VEND
		cCodigo	:= ACH->ACH_CODIGO
		cLoja	:= ACH->ACH_LOJA
	EndIf
	//----
	nOpcA := AxDeleta(cAlias,nReg,nOpc,,,,aParams)
	If nOpcA == 1 
		lRet := .F.
	Endif	
Else          
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se for entrada automatica - exclui o registro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nOpcA := 2
Endif
	
If lRet
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a tabela ADL existe, pois se não existir não estamos³
	//³no release 1.3 do P10.                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ChkFile("ADL")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Faz amarracao com a tabela ADL³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lAtuADL .AND. !Empty(cVend)
			If lNewWArea
				If FindFunction("Ft520Del")
					Ft520Del(cVend,"ACH",cCodigo,cLoja)
				EndIf
			Else
				Ft520AltEn(	5		, cVend	,"ACH"	, cCodigo	,;
							cLoja	)
			EndIf
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui a amarracao com os contatos                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FtContato( Alias(), RecNo(), 2, , 3 )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui a amarracao com os conhecimentos                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsDocument( Alias(), RecNo(), 2, , 3 )
Endif

Return(lRet)  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tk341Pos  º Autor ³ Vendas CRM         º Data ³  09/05/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua a validacao antes da gravacao                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TmkA341                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Tk341Pos(oMdl) 

Local lRet := .T.
Local aArea		 := GetArea()			 					// Salva posicionamento atual

If  ACH->(FieldPos("ACH_ORIGEM")) > 0 .And. ACH->(FieldPos("ACH_ENTORI")) > 0  

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida o campo ACH_ENTORI como obrigatorio se a origem for um Mailing³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	If ( oMdl:GetValue("ACHMASTER","ACH_ORIGEM") $ "1|2|5|7" ) .And. Empty(oMdl:GetValue("ACHMASTER","ACH_ENTORI")) 
	 	Help(,,STR0071,,STR0073,1,0) //"O campo Ent. Origem tem que ser preenchido"
	 	//MsgAlert(STR0073)//"O campo Ent. Origem tem que ser preenchido"
	 	lRet := .F. 
	EndIf  
EndIf

RestArea(aArea)	
Return (lRet)       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tk341VldEntº Autor ³ Vendas CRM        º Data ³  22/05/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua a validacao da origem para saber se o campo          º±±
±±º          ³ACH_ENTORI pode ser editavel.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TmkA341                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Tk341VldEnt()
Local lRet := .F.

If M->ACH_ORIGEM $ "1|2|5|7" 
	 lRet := .T. 
EndIf

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TK341VldCd º Autor ³ Vendas CRM        º Data ³  22/05/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua a validacao para saber se o codigo que o usuario     º±±
±±º          ³digitou existe na tabela	                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TmkA341                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                
Function TK341VldCd()   
Local lRet	:=	.F. 

Do Case
	Case M->ACH_ORIGEM == "1" .AND. !Empty(M->ACH_ENTORI)		//1=Mailing
		lRet := ExistCpo("SA2", M->ACH_ENTORI)
	Case M->ACH_ORIGEM == "2" .AND. !Empty(M->ACH_ENTORI) 	//2=Campanha
		lRet := ExistCpo("SUO", M->ACH_ENTORI)
	Case M->ACH_ORIGEM == "5" .AND. !Empty(M->ACH_ENTORI)		//5=Evento
		lRet := ExistCpo("ACD", M->ACH_ENTORI)
	Case M->ACH_ORIGEM == "7" .AND. !Empty(M->ACH_ENTORI)		//7=Parceiro 
		lRet := ExistCpo("AC4", M->ACH_ENTORI)
	Case Empty(M->ACH_ENTORI)
		lRet := .T.
EndCase
Return(lRet)


//------------------------------------------------------------------------------
/*/{Protheus.doc} Tk341Mile

Importa layout do acelerador MILE referente ao adapter TMKA341 (Suspect)

@sample 	Tk341Mile() 

@param		
	
@return	Verdadeiro ou Falso

@author	Aline Kokumai
@since		20/06/2013       
@version	P11.80   
/*/
//------------------------------------------------------------------------------
Function Tk341Mile()

Local lRetorno 	:= .T.									//Retorno da função
Local cCode 		:= 'ACHLAY01' 							//Codigo do layout
Local cDesc 		:= STR0074								//Descrição do layout: 'LAYOUT IMPORTACAO DE SUSPECT'
Local cAdapter		:= 'TMKA341' 							//Nome do adapter
Local cType		:= '1'									//Código tipo
Local cAtivo		:= '1'									//Código ativo
Local cLayout 		:= ""

	cLayout := 		'<?xml version="1.0" encoding="UTF-8"?><CFGA600 Operation="4" version="1.01">'+;
						'<XZ1MASTER modeltype="FIELDS" >'+;
							'<XZ1_LAYOUT order="1"><value>ACHLAY01</value></XZ1_LAYOUT>'+;
							'<XZ1_TYPE order="2"><value>2</value></XZ1_TYPE>'+;
							'<XZ1_DESC order="3"><value>'+STR0074+'</value> </XZ1_DESC>'+;
							'<XZ1_ADAPT order="4"><value>TMKA341</value></XZ1_ADAPT>'+;
							'<XZ1_STRUC order="5"><value>2</value></XZ1_STRUC>'+;
							'<XZ1_SEPARA order="6"><value>;</value></XZ1_SEPARA>'+;
							'<XZ1_TYPEXA order="7"><value>1</value></XZ1_TYPEXA>'+;
							'<XZ1_SEPINI order="8"><value>2</value></XZ1_SEPINI>'+;
							'<XZ1_SEPFIN order="9"><value>2</value></XZ1_SEPFIN>'+;
							'<XZ1_TABLE order="10"><value>ACH</value></XZ1_TABLE>'+;
							'<XZ1_DESTAB order="11"><value>'+STR0075+'</value></XZ1_DESTAB>'+; //SUSPECTS
							'<XZ1_ORDER order="12"><value>1</value></XZ1_ORDER>'+;
							'<XZ1_SOURCE order="13"><value>0000</value></XZ1_SOURCE>'+;
							'<XZ1_TIPDAT order="17"><value>1</value></XZ1_TIPDAT>'+;
							'<XZ1_DECSEP order="18"><value>2</value></XZ1_DECSEP>'+;
							'<XZ1_EMULTC order="19"><value>2</value></XZ1_EMULTC>'+;
							'<XZ1_DETOPC order="20"><value>2</value></XZ1_DETOPC>'+;
							'<XZ1_IMPEXP order="22"><value>1</value></XZ1_IMPEXP>'+;
							'<XZ1_VERSIO order="23"><value>1.0</value></XZ1_VERSIO>'+;
							'<XZ1_MVCOPT order="24"><value>2</value></XZ1_MVCOPT>'+;
							'<XZ1_MVCMET order="25"><value>1</value></XZ1_MVCMET>'+;
						'<XZ2DETAIL modeltype="GRID">'+;
							'<struct>'+;
								'<XZ2_LAYOUT order="1"></XZ2_LAYOUT><XZ2_SEQ order="2"></XZ2_SEQ>'+;
								'<XZ2_CHANEL order="3"></XZ2_CHANEL>'+;
								'<XZ2_SUPER order="4"></XZ2_SUPER>'+;
							'</struct>'+;
							'<items>'+;
								'<item id="1" deleted="0" >'+;
									'<XZ2_SEQ>01</XZ2_SEQ>'+;
									'<XZ2_CHANEL>01</XZ2_CHANEL>'+;
										'<XZ3DETAIL modeltype="FIELDS" >'+;
											'<XZ3_CHANEL order="2"><value>01</value></XZ3_CHANEL>'+;
											'<XZ3_DESC order="3"><value>'+STR0076+'</value></XZ3_DESC>'+; //CANAL 01
											'<XZ3_IDOUT order="4"><value>ACHMASTER</value></XZ3_IDOUT>'+;
											'<XZ3_OCCURS order="5"><value>1</value></XZ3_OCCURS></XZ3DETAIL>'+;
												'<XZ4DETAIL modeltype="GRID" optional="1">'+;
													'<struct>'+;
														'<XZ4_LAYOUT order="1"></XZ4_LAYOUT>'+;
														'<XZ4_CHANEL order="2"></XZ4_CHANEL>'+;
														'<XZ4_SEQ order="3"></XZ4_SEQ>'+;
														'<XZ4_FIELD order="4"></XZ4_FIELD>'+;
														'<XZ4_TYPFLD order="5"></XZ4_TYPFLD>'+;
														'<XZ4_EXEC order="6"></XZ4_EXEC>'+;
														'<XZ4_COND order="7"></XZ4_COND>'+;
														'<XZ4_NOVAL order="8"></XZ4_NOVAL>'+;
														'<XZ4_DESC order="9"></XZ4_DESC>'+;
														'<XZ4_OBS order="10"></XZ4_OBS>'+;
														'<XZ4_SOURCE order="11"></XZ4_SOURCE>'+;
													'</struct>'+;
													'<items>'+;
														'<item id="1" deleted="0" >'+;
															'<XZ4_SEQ>001</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_CODIGO</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_COND>.F.</XZ4_COND>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_CODIGO"), "@!")+'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0001</XZ4_SOURCE>'+;
														'</item>'+;
														'<item id="2" deleted="0" >'+;
															'<XZ4_SEQ>002</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_LOJA</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_LOJA"), "@!")+'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0002</XZ4_SOURCE>'+;
														'</item>'+;
														'<item id="3" deleted="0" >'+;
															'<XZ4_SEQ>003</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_RAZAO</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_RAZAO"), "@!")+'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0003</XZ4_SOURCE>'+;
														'</item>'+;
														'<item id="4" deleted="0" >'+;
															'<XZ4_SEQ>004</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_CGC</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_EXEC>IIF(!Empty(xA),Strtran(Strtran(Strtran( xA, &quot;-&quot;, &quot;&quot; ),&quot;/&quot;,&quot;&quot;),&quot;.&quot;,&quot;&quot;),&quot;&quot;)</XZ4_EXEC>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_CGC"), "@!")+'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0004</XZ4_SOURCE>'+;
														'</item>'+;
														'<item id="5" deleted="0" >'+;
															'<XZ4_SEQ>005</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_TIPO</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_TIPO"), "@!")+'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0005</XZ4_SOURCE>'+;
														'</item>'+;
														'<item id="6" deleted="0" >'+;
															'<XZ4_SEQ>006</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_STATUS</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_STATUS"), "@!")+'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0006</XZ4_SOURCE>'+;
														'</item>'+;
														'<item id="7" deleted="0" >'+;
															'<XZ4_SEQ>007</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_NFANT</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_NFANT"), "@!")+'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0007</XZ4_SOURCE>'+;
														'</item>'+;
														'<item id="8" deleted="0" >'+;
															'<XZ4_SEQ>008</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_END</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_END"), "@!")+'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0008</XZ4_SOURCE>'+;
														'</item>'+;
														'<item id="9" deleted="0" >'+;
															'<XZ4_SEQ>009</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_BAIRRO</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_BAIRRO"), "@!")+'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0009</XZ4_SOURCE>'+;
														'</item>'+;
														'<item id="10" deleted="0" >'+;
															'<XZ4_SEQ>010</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_CIDADE</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_CIDADE"), "@!")+'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0010</XZ4_SOURCE>'+;
														'</item>'+;
														'<item id="11" deleted="0" >'+;
															'<XZ4_SEQ>011</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_EST</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_EST"), "@!")+'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0011</XZ4_SOURCE>'+;
														'</item>'+;
														'<item id="12" deleted="0" >'+;
															'<XZ4_SEQ>012</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_CEP</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_EXEC>IIF(!Empty(xA),Strtran(Strtran(Strtran( xA, &quot;-&quot;, &quot;&quot; ),&quot;/&quot;,&quot;&quot;),&quot;.&quot;,&quot;&quot;),&quot;&quot;)</XZ4_EXEC>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_CEP"), "@!")+'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0012</XZ4_SOURCE>'+;
														'</item>'+;
														'<item id="13" deleted="0" >'+;
															'<XZ4_SEQ>013</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_PAIS</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_PAIS"), "@!")+'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0013</XZ4_SOURCE>'+;
														'</item>'+;
														'<item id="14" deleted="0" >'+;
															'<XZ4_SEQ>014</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_DDI</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_DDI"), "@!")+'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0014</XZ4_SOURCE>'+;
														'</item>'+;
														'<item id="15" deleted="0" >'+;
															'<XZ4_SEQ>015</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_DDD</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_DDD"), "@!")+'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0015</XZ4_SOURCE>'+;
														'</item>'+;
														'<item id="16" deleted="0" >'+;
															'<XZ4_SEQ>016</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_TEL</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_EXEC>IIF(!Empty(xA),Strtran(Strtran(Strtran( xA, &quot;-&quot;, &quot;&quot; ),&quot;/&quot;,&quot;&quot;),&quot;.&quot;,&quot;&quot;),&quot;&quot;)</XZ4_EXEC>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_TEL"), "@!")+'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0016</XZ4_SOURCE>'+;
														'</item>'+;
														'<item id="17" deleted="0" >'+;
															'<XZ4_SEQ>017</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_FAX</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_EXEC>IIF(!Empty(xA),Strtran(Strtran(Strtran( xA, &quot;-&quot;, &quot;&quot; ),&quot;/&quot;,&quot;&quot;),&quot;.&quot;,&quot;&quot;),&quot;&quot;)</XZ4_EXEC>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_FAX"), "@!")+'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0017</XZ4_SOURCE>'+;
														'</item>'+;
														'<item id="18" deleted="0" >'+;
															'<XZ4_SEQ>018</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_EMAIL</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_EMAIL"), "@!")+'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0018</XZ4_SOURCE>'+;
														'</item>'+;
														'<item id="19" deleted="0" >'+;
															'<XZ4_SEQ>019</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_URL</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_URL"), "@!")+'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0019</XZ4_SOURCE>'+;
														'</item>'+;
														'<item id="20" deleted="0" >'+;
															'<XZ4_SEQ>020</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_MIDIA</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_MIDIA"), "@!")+'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0020</XZ4_SOURCE>'+;
														'</item>'+;
														'<item id="21" deleted="0" >'+;
															'<XZ4_SEQ>021</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_CNAE</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_CNAE"), "@!")+'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0021</XZ4_SOURCE>'+;
														'</item>'+;
														'<item id="22" deleted="0" >'+;
															'<XZ4_SEQ>022</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_FATANU</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_FATANU"), "@!")+'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0022</XZ4_SOURCE>'+;
														'</item>'+;
														'<item id="23" deleted="0" >'+;
															'<XZ4_SEQ>023</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_ORIGEM</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_ORIGEM"), "@!")+'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0023</XZ4_SOURCE>'+;
														'</item>'+;
														'<item id="24" deleted="0" >'+;
															'<XZ4_SEQ>024</XZ4_SEQ>'+;
															'<XZ4_FIELD>ACH_ENTORI</XZ4_FIELD>'+;
															'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
															'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
															'<XZ4_DESC>'+ Transform(RetTitle("ACH_ENTORI"), "@!") +'</XZ4_DESC>'+;
															'<XZ4_SOURCE>0024</XZ4_SOURCE>'+;
														'</item>'+;
													'</items>'+;
												'</XZ4DETAIL>'+;
										'<XZ5DETAIL modeltype="GRID" optional="1">'+;
											'<struct>'+;
												'<XZ5_LAYOUT order="1"></XZ5_LAYOUT>'+;
												'<XZ5_CHANEL order="2"></XZ5_CHANEL>'+;
												'<XZ5_SEQ order="3"></XZ5_SEQ>'+;
												'<XZ5_FIELD order="4"></XZ5_FIELD>'+;
												'<XZ5_TYPFLD order="5"></XZ5_TYPFLD>'+;
												'<XZ5_EXEC order="6"></XZ5_EXEC>'+;
												'<XZ5_COND order="7"></XZ5_COND>'+;
												'<XZ5_OBS order="8"></XZ5_OBS>'+;
												'<XZ5_SOURCE order="9"></XZ5_SOURCE>'+;
											'</struct></XZ5DETAIL>'+;
										'</item>'+;
									'</items>'+;
								'</XZ2DETAIL>'+;
							'</XZ1MASTER>'+;
						'</CFGA600>'

DbSelectArea("XXJ")
RecLock("XXJ",.T.)
XXJ->XXJ_CODE 		:= cCode
XXJ->XXJ_DESC 		:= cDesc
XXJ->XXJ_ADAPT	:= cAdapter
XXJ->XXJ_LAYOUT	:= cLayout
XXJ->XXJ_TYPE		:= cType
XXJ->XXJ_ACTIVE	:= cAtivo
XXJ->(MsUnLock())

Return(lRetorno)  

//------------------------------------------------------------------------------
/*/{Protheus.doc} AjustaSX2

Ajusta a tabela SX2

@sample 	AjustaSX2() 
@param		
@return	Nil

@author	Vendas/CRM
@since		21/09/2016       
@version	P11.80   
/*/
//------------------------------------------------------------------------------
Static Function AjustaSX2()

Local aArea	:= GetArea()

dbSelectArea("SX2")
dbSetOrder(1)
If  dbSeek("ACH") .And. AllTrim(X2_UNICO) <> "ACH_FILIAL+ACH_CODIGO+ACH_LOJA"
	RecLock("SX2",.F.)
	Replace X2_UNICO With "ACH_FILIAL+ACH_CODIGO+ACH_LOJA"
	MsUnLock()
EndIf

RestArea( aArea )

Return