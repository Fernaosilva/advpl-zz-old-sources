#INCLUDE "PROTHEUS.CH"
#INCLUDE "SM2A170.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ISAMQry.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o     ³ SM2A170  ³ Autor ³                       ³ Data ³ 17/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ Programa de manutecao de Substitucao Tributaria     		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM2A170()

Local aRotAdic   := menudef()

//AxCadastro("SFZ","Substitucao Tributaria", aRotAdic,, "M2A170TDOK()")
oBrowse := FWMBrowse():New()
oBrowse:SetAlias("SFZ")
oBrowse:SetaRotina(aRotAdic)
//oBrowse:SetDescription(STR0001) // "TES Inteligente"
oBrowse:SetUseCursor(.F.)

//Abre o Video de Treinamento da rotina
If FindFunction("WizVideo")
	M2A170Video(.F.)
EndIf	

oBrowse:Activate()
 
Return

Static Function menudef()
Local aRotAdic    := {}
Local lAllMenu := FWIsAllMenu()

ADD OPTION aRotAdic TITLE STR0014	ACTION 'VIEWDEF.SM2A170' OPERATION 2  ACCESS 0 //"Visualizar"
ADD OPTION aRotAdic TITLE STR0015  ACTION 'VIEWDEF.SM2A170' OPERATION 3  ACCESS 0 //"Incluir"
ADD OPTION aRotAdic TITLE STR0016  ACTION 'VIEWDEF.SM2A170' OPERATION 4  ACCESS 0 //"Alterar"
ADD OPTION aRotAdic TITLE STR0017  ACTION 'VIEWDEF.SM2A170' OPERATION 5  ACCESS 0 //"Excluir"
ADD OPTION aRotAdic TITLE STR0002	ACTION 'M2A170UPDT()'    OPERATION 4  ACCESS 0 //""Atualizar MVA"
ADD OPTION aRotAdic TITLE STR0009	ACTION 'M2A170PROD()'    OPERATION 3  ACCESS 0 //"Acelera inclusão"

If FindFunction("WizVideo") .Or. lAllMenu
	ADD OPTION aRotAdic TITLE STR0021	ACTION 'M2A170Video(.T.)'    OPERATION 3  ACCESS 0 //"Vídeo de Treinamento"
EndIf

return aRotAdic

//-------------------------------------------------------------------
/*/{Protheus.doc} M2A170Video()
Faz chamada ao youtube abrindo o vídeo de treinamento da rotina

@Param lForce, lógico, Se .T. força a abertura do vídeo sem a verificar a tabela USRWIZ

@author Rafael Machado
@since 24/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2A170Video(lForce)
Local aPage := {}

Default lForce     := .F.

aPage:= {STR0020, "SMWIZARDCOMPONENT", "001",{ ;
			{"URL", "www.youtube.com/embed/3myJAlH0HLk"},;
			{"SHARE","http://www.youtube.com/watch?v=3myJAlH0HLk"},;
			{"FORCE",lForce}}}

WizVideo(aPage)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo MVC da TES Inteligente
@return object, o modelo do MVC
@author Bruno Akyo Kubagawa
@since 25/07/2013
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruSFM  := FWFormStruct( 1, "SFZ", /*bAvalCampo*/, /*lViewUsado*/ ) 
Local oModel

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New("SM2A170", /*{ |oMdl| M4M010Pre( oMdl ) }*/, { |oMdl| M2A170TDOK( oMdl ) }, /*{ |oMdl| M4M010Grv( oMdl ) }*/, /*{ |oMdl| M4M010Canc( oMdl ) } */)
// Campos do cabeçalho
oModel:AddFields( "SFZMASTER", /*cOwner*/, oStruSFM, /*bLinePre*/,  /*bPosValidacao*/, /*bCarga*/ )
// Adiciona a descricao do Modelo de Dados
//oModel:SetDescription(STR0001)
// Adiciona a descricao do Componente do Modelo de Dados
//oModel:GetModel( "SFMMASTER" ):SetDescription( STR0001 )

Return oModel


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição da view MVC da TES Inteligente
@return Retorna o objeto view do MVC
@author Bruno Akyo Kubagawa
@since 25/07/2013
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel     := FWLoadModel( "SM2A170" )
Local oStruSFM   := FWFormStruct( 2, "SFZ" )
Local oView  

// Cria o objeto de View
oView := FWFormView():New()
// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )
//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_CAPA", oStruSFM, "SFZMASTER" )
// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})

Return oView

/*/         
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…ao    ³M2A170COPY³ Autor ³Guilherme Spadaccia    ³ Data ³ 10/10/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ Programa para copia dos registros da SFZ            		³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2A170COPY()
Local aArea		:= GetArea()
Local cTipoOri	:= ""
Local nI		:= 0
Local aStru		:= {}

Local aPerg := {;
	{"M2A17A","01","Produto De         ?","Produto De         ?","Produto De         ?","mv_ch1","C",15,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SB1"},;
	{"M2A17A","02","Produto Ate        ?","Produto Ate        ?","Produto Ate        ?","mv_ch2","C",15,0,0,"G","","mv_par02","","","","ZZZZZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","SB1"},;
	{"M2A17A","03","Grupo de prod. De  ?","Grupo de prod. De  ?","Grupo de prod. De  ?","mv_ch3","C",4,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SBM"},;
	{"M2A17A","04","Grupo de prod. Ate ?","Grupo de prod. Ate ?","Grupo de prod. Ate ?","mv_ch4","C",4,0,0,"G","","mv_par04","","","","ZZZZ","","","","","","","","","","","","","","","","","","","","","SBM"},;
	{"M2A17A","05","NCM De             ?","NCM De             ?","NCM De             ?","mv_ch5","C",10,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","",""},;
	{"M2A17A","06","NCM Ate            ?","NCM Ate            ?","NCM Ate            ?","mv_ch6","C",10,0,0,"G","","mv_par06","","","","ZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","",""},;
	{"M2A17A","07","Tipo               ?","Tipo               ?","Tipo               ?","mv_ch7","N",1,0,1,"C","","mv_par07","Entrada","Entrada","Entrada","","","Saída","Saída","Saída","","","","","","","","","","","","","","","","",""},;
	{"M2A17A","08","UF origem          ?","UF origem          ?","UF origem          ?","mv_ch8","C",2,0,0,"G","ExistCpo('SA8')","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SA8"},;
	{"M2A17A","09","UF destino         ?","UF destino         ?","UF destino         ?","mv_ch9","C",2,0,0,"G","ExistCpo('SA8')","MV_PAR09","","","","","","","","","","","","","","","","","","","","","","","","","SA8"}}

Private cIndex	:= CriaTrab(,.F.)
	
CreateSX1(aPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria estrutura para arquivo temporario               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aStru,{"FILIAL	","C",4,0})
aAdd(aStru,{"CODPROD","C",Len(SFZ->FZ_CODPROD),0})
aAdd(aStru,{"EST	","C",2,0})
aAdd(aStru,{"ESTDEST","C",2,0})
aAdd(aStru,{"TIPO	","C",1,0})
aAdd(aStru,{"OPTANTE","C",1,0})
aAdd(aStru,{"VALOR	","N",14,2})
aAdd(aStru,{"ALIQUF ","N",6,2})
aAdd(aStru,{"DESCONT","N",6,2})
aAdd(aStru,{"FZ_GRPTES","C",2,0})
dbCreate(cIndex,aStru)
dbUseArea(.T.,,cIndex,cIndex,.F.,.F.)
IndRegua(cIndex,cIndex,"FILIAL+CODPROD+EST+TIPO+OPTANTE+ESTDEST+FZ_GRPTES")


If Pergunte("M2A17A",.T.) 

	If mv_par07 == 1
		cTipoOri := "E"
	Else
		cTipoOri := "S"
	EndIf
	
	SB1->( DbSetOrder(1) )

	SFZ->( DbSetOrder(1) )
	SFZ->( DbSeek(xFilial("SFZ") + mv_par01 + Upper(mv_par08) + cTipoOri, .T.) )
	While SFZ->( !EOF() ) .And. SFZ->FZ_FILIAL 	== xFilial("SFZ") .And. SFZ->FZ_CODPROD >= mv_par01 .And. SFZ->FZ_CODPROD <= mv_par02
		
		If 	SFZ->FZ_TIPO == cTipoOri .And.;
		 	SFZ->FZ_EST	== Upper(mv_par08)
		 
			If SB1->( DbSeek(xFilial("SB1") + SFZ->FZ_CODPROD) )
				If 	SB1->B1_CODGRP 	>= mv_par03 .And. SB1->B1_CODGRP 	<= mv_par04 .And.;
					SB1->B1_NCM 	>= mv_par05 .And. SB1->B1_NCM 		<= mv_par06
					
					//carrega tabela temporaria
					If ExistChav("SFZ", SFZ->(FZ_CODPROD + Upper(MV_PAR08) + FZ_TIPO + FZ_OPTANTE + Upper(MV_PAR09) + FZ_GRPTES))
						RecLock(cIndex,.T.)
						(cIndex)->FILIAL	:= xFilial("SFZ")
						(cIndex)->CODPROD	:= SFZ->FZ_CODPROD
						(cIndex)->EST		:= Upper(MV_PAR08)
						(cIndex)->ESTDest	:= Upper(MV_PAR09)
						(cIndex)->TIPO		:= SFZ->FZ_TIPO
						(cIndex)->OPTANTE	:= SFZ->FZ_OPTANTE
						(cIndex)->VALOR		:= SFZ->FZ_VALOR
						(cIndex)->ALIQUF	:= SFZ->FZ_ALIQUF
						(cIndex)->DESCONT	:= SFZ->FZ_DESCONT
						(cIndex)->FZ_GRPTES := SFZ->FZ_GRPTES
						MsUnlock()
					EndIf
				EndIf 
			Else
				Help(2,"COPIA",STR0003,STR0004)//Produto não encontrado###Verifique os parametros informados
			EndIf
		EndIf 
		SFZ->( DbSkip() )
	EndDo
	
	//Adiciona os registros do temporario na tabela SFZ
	dbSelectArea(cIndex)
	dbGoTop()
	If RecCount() > 0
		For nI := 1 To RecCount()
			If ExistChav("SFZ", (cIndex)->(CODPROD + EST + TIPO + OPTANTE  + ESTDEST + FZ_GRPTES))
				RecLock("SFZ", .T.)	
				SFZ->FZ_FILIAL := (cIndex)->FILIAL
				SFZ->FZ_CODPROD:= (cIndex)->CODPROD
				SFZ->FZ_EST	   := (cIndex)->EST
				SFZ->FZ_ESTDEST:= (cIndex)->ESTDEST
				SFZ->FZ_TIPO   := (cIndex)->TIPO
				SFZ->FZ_OPTANTE:= (cIndex)->OPTANTE
				SFZ->FZ_VALOR  := (cIndex)->VALOR
				SFZ->FZ_ALIQUF := (cIndex)->ALIQUF	 
				SFZ->FZ_DESCONT:= (cIndex)->DESCONT
				SFZ->FZ_GRPTES := (cIndex)->FZ_GRPTES
				MsUnlock()
			EndIf
			(cIndex)->( DbSkip() )
		Next
		Msginfo(STR0007)
	EndIf
		
EndIf

dbSelectArea(cIndex)
dbCloseArea()
FErase(cIndex+GetDbExtension())
FErase(cIndex+OrdBagExt())

RestArea(aArea)
Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…ao    ³M2A170UPDT³ Autor ³Guilherme Spadaccia    ³ Data ³ 10/10/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ Programa para alterar o MVA de um grupo de produtos 		    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2A170UPDT()
Local aArea		:= GetArea()
Local cTipoOri	:= ""
Local oDados	:= SmRestContent()
Local lRet		:= .T.

Local aPerg := {;
	{"M2A17B","01","Produto De         ?","Produto De         ?","Produto De         ?","mv_ch1","C",15,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SB1"},;
	{"M2A17B","02","Produto Ate        ?","Produto Ate        ?","Produto Ate        ?","mv_ch2","C",15,0,0,"G","","mv_par02","","","","ZZZZZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","SB1"},;
	{"M2A17B","03","Grupo de prod. De  ?","Grupo de prod. De  ?","Grupo de prod. De  ?","mv_ch3","C",4,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SBM"},;
	{"M2A17B","04","Grupo de prod. Ate ?","Grupo de prod. Ate ?","Grupo de prod. Ate ?","mv_ch4","C",4,0,0,"G","","mv_par04","","","","ZZZZ","","","","","","","","","","","","","","","","","","","","","SBM"},;
	{"M2A17B","05","NCM De             ?","NCM De             ?","NCM De             ?","mv_ch5","C",8,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","",""},;
	{"M2A17B","06","NCM Ate            ?","NCM Ate            ?","NCM Ate            ?","mv_ch6","C",8,0,0,"G","","mv_par06","","","","ZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","",""},;
	{"M2A17B","07","Tipo               ?","Tipo               ?","Tipo               ?","mv_ch7","N",1,0,1,"C","","mv_par07","Entrada","Entrada","Entrada","","","Saída","Saída","Saída","","","","","","","","","","","","","","","","",""},;
	{"M2A17B","08","UF Origem	       ?","UF Origem	      ?","UF Origem	         ?","mv_ch8","C",2,0,0,"G","ExistCpo('SA8')","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SA8"},;
	{"M2A17B","09","UF Destino         ?","UF Destino         ?","UF Destino         ?","mv_ch9","C",2,0,0,"G","ExistCpo('SA8')","MV_PAR09","","","","","","","","","","","","","","","","","","","","","","","","","SA8"},;
	{"M2A17B","10","Optante do Simples ?","Optante do Simples ?","Optante do Simples ?","mv_ch10","N",2,0,0,"C","","MV_PAR10","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","","SA8"},;
	{"M2A17B","11","MVA                ?","MVA                ?","MVA                ?","mv_ch11","N",6,2,0,"G","validaMva(MV_PAR11)","MV_PAR11","","","","","","","","","","","","","","","","","","","","","","","","",""}}

CreateSX1(aPerg)

If Empty( oDados )
	lRet := Pergunte("M2A17B",.T.)
Else
	lRet := AtuPergRest( oDados, "M2A17B" )
EndIf

If lRet 
	If mv_par07 == 1
		cTipoOri := "E"
	Else
		cTipoOri := "S"
	EndIf

	SFZ->( DbSetOrder(1) ) 
	SFZ->( DbSeek(xFilial("SFZ") + mv_par01 + Upper(mv_par08) + cTipoOri + StR(MV_PAR10,1,0)+Upper(MV_PAR09), .T.) )
	
	While SFZ->( !EOF() ) .And. SFZ->FZ_FILIAL	== xFilial("SFZ") .And. SFZ->FZ_CODPROD >= mv_par01 .And. SFZ->FZ_CODPROD <= mv_par02 
	
		If  SFZ->FZ_TIPO	== cTipoOri .And.;
		 	SFZ->FZ_EST 	== Upper(mv_par08)	.And. MV_PAR10 			== Val(SFZ->FZ_OPTANTE) .And.;
		 	SFZ->FZ_ESTDEST == Upper(MV_PAR09)  .And. SFZ->FZ_GRPTES    == "  " //Só permitir alteração em massa de registro sem grupo de TES, por enquanto
		 
			If SB1->( DbSeek(xFilial("SB1") + SFZ->FZ_CODPROD) )
				If 	SB1->B1_CODGRP 	>= mv_par03 .And. SB1->B1_CODGRP 	<= mv_par04 .And.;
					SB1->B1_NCM 	>= mv_par05 .And. SB1->B1_NCM 		<= mv_par06
					RecLock("SFZ", .F.)	
					SFZ->FZ_ALIQUF := MV_PAR11
					MsUnlock()
				EndIf
			EndIf	
				 
		EndIf
		
		SFZ->( DbSkip() )
	EndDo
	
	If Empty( oDados )
		Msginfo(STR0008)
	Else
		SmRestResponse('{"message":"Atualização MVA finalizada com sucesso!"}', .T.)
	EndIf
EndIf

RestArea(aArea)

Return ( lRet ) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…ao    ³validaMva ³ Autor ³Guilherme Spadaccia    ³ Data ³ 10/10/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ Valida se o valor de MVA informado e maior que 100           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function validaMva(nValMva)
Local lRet := .T.

If nValMva < 100
	Help(2,"ATUALIZA",STR0005,STR0006)//Valor de MVA inválido###Informe um valor de MVA superior a 100.
	lRet := .F.
Else
	lRet := .T.
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…ao    ³M2A170PROD³ Autor ³Felipe Santiago       ³ Data ³ 15/05/2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ Programa para carregar os Produtos na SFZ          		    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2A170PROD()
Local oDados	:= SmRestContent()
Local aArea		:= GetArea()
Local cTipoOri	:= ""
Local nI		:= 0
Local aReplace  := {}
Local aStru	    := {}
Local nCount    := 0
Local aHeader	:= {}
Local lInclui

Local aPerg := {;
	{"M2A17C","01","Produto De         ?","Produto De         ?","Produto De         ?","mv_ch1","C",15,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SB1"},;
	{"M2A17C","02","Produto Ate        ?","Produto Ate        ?","Produto Ate        ?","mv_ch2","C",15,0,0,"G","","mv_par02","","","","ZZZZZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","SB1"},;
	{"M2A17C","03","Grupo de prod. De  ?","Grupo de prod. De  ?","Grupo de prod. De  ?","mv_ch3","C",4,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SBM"},;
	{"M2A17C","04","Grupo de prod. Ate ?","Grupo de prod. Ate ?","Grupo de prod. Ate ?","mv_ch4","C",4,0,0,"G","","mv_par04","","","","ZZZZ","","","","","","","","","","","","","","","","","","","","","SBM"},;
	{"M2A17C","05","NCM De             ?","NCM De             ?","NCM De             ?","mv_ch5","C",10,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","",""},;
	{"M2A17C","06","NCM Ate            ?","NCM Ate            ?","NCM Ate            ?","mv_ch6","C",10,0,0,"G","","mv_par06","","","","ZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","",""},;
	{"M2A17C","07","Tipo               ?","Tipo               ?","Tipo               ?","mv_ch7","N",1,0,1,"C","","mv_par07","Entrada","Entrada","Entrada","","","Saída","Saída","Saída","","","","","","","","","","","","","","","","",""},;
	{"M2A17C","08","UF Origem	       ?","UF Origem	      ?","UF Origem	         ?","mv_ch8","C",2,0,0,"G","ExistCpo('SA8')","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SA8"},;
	{"M2A17C","09","UF Destino         ?","UF Destino         ?","UF Destino         ?","mv_ch9","C",2,0,0,"G","ExistCpo('SA8')","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","SA8"},;
	{"M2A17C","10","Optante do Simples ?","Optante do Simples ?","Optante do Simples ?","mv_cha","N",1,0,0,"C","","mv_par10","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""},;
	{"M2A17C","11","Vlr Pauta          ?","Vlr Pauta          ?","Vlr Pauta          ?","mv_chb","N",14,2,0,"G","","mv_par11","","","","101","","","","","","","","","","","","","","","","","","","","",""},;
	{"M2A17C","12","MVA                ?","MVA                ?","MVA                ?","mv_chc","N",6,2,0,"G","validaMva(mv_par12)","mv_par12","","","","101","","","","","","","","","","","","","","","","","","","","",""},;
	{"M2A17C","13","Desconto           ?","Desconto           ?","Desconto           ?","mv_chd","N",6,2,0,"G","","mv_par13","","","","102","","","","","","","","","","","","","","","","","","","","",""},;
	{"M2A17C","14","Grupo de TES       ?","Grupo de TES       ?","Grupo de TES       ?","mv_che","C",2,0,0,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","",""}}

Static cIndex	:= CriaTrab(,.F.)

CreateSX1(aPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria estrutura para arquivo temporario               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aStru,{"FILIAL	","C",4,0})
aAdd(aStru,{"CODPROD","C",Len(SFZ->FZ_CODPROD),0})
aAdd(aStru,{"EST	","C",2,0})
aAdd(aStru,{"ESTDEST","C",2,0})
aAdd(aStru,{"TIPO	","C",1,0})
aAdd(aStru,{"OPTANTE","C",1,0})
aAdd(aStru,{"VALOR	","N",14,2})
aAdd(aStru,{"ALIQUF ","N",6,2})
aAdd(aStru,{"DESCONT","N",6,2})
aAdd(aStru,{"FZ_GRPTES","C",2,0})

dbCreate(cIndex,aStru)
dbUseArea(.T.,,cIndex,cIndex,.F.,.F.)
IndRegua(cIndex,cIndex,"FILIAL+CODPROD+EST+TIPO")

If Empty( oDados )
	While (lInclui := Pergunte("M2A17C",.T.)) .And. !VldAcel()
	End
Else 
	lInclui := AtuPergRest( oDados, "M2A17C" ) .And. VldAcel()
EndIf

If lInclui 
	If mv_par07 == 1
		cTipoOri := "E"
	Else
		cTipoOri := "S"
	EndIf
	
	SB1->( DbSetOrder(1) )
	SB1->( DbSeek(xFilial("SB1") + mv_par01, .T.) )
	While SB1->( !EOF() ) .And. SB1->B1_FILIAL == xFilial("SB1") .And. SB1->B1_CODPROD >= mv_par01 .And. SB1->B1_CODPROD <= mv_par02 
		If 	SB1->B1_ATIVO == "1" .And. ;
			SB1->B1_CODGRP	>= mv_par03 .And. SB1->B1_CODGRP	<= mv_par04 .And. ;
			Alltrim(SB1->B1_NCM) 	>= STRTRAN(mv_par05,".") .And. Alltrim(SB1->B1_NCM) 		<= STRTRAN(mv_par06,".")
					
			RecLock(cIndex,.T.)
			(cIndex)->FILIAL	:= xFilial("SB1")
			(cIndex)->CODPROD	:= SB1->B1_CODPROD
			(cIndex)->EST		:= Upper(mv_par08)
			(cIndex)->ESTDEST	:= Upper(MV_PAR09)
			(cIndex)->TIPO		:= cTipoOri
			(cIndex)->OPTANTE	:= Upper(Alltrim(STR(MV_PAR10)))
			(cIndex)->VALOR		:= MV_PAR11
			(cIndex)->ALIQUF	:= MV_PAR12
			(cIndex)->DESCONT	:= MV_PAR13
			(cIndex)->FZ_GRPTES	:= MV_PAR14
			MsUnlock()
		EndIf 
		SB1->( DbSkip() )
	EndDo
	
	//Adiciona os registros do temporario na tabela SFZ
	dbSelectArea(cIndex)
	dbGoTop()
	If RecCount() > 0
		SFZ->( DbSetOrder(1) )
		For nI := 1 To RecCount()
			//Chave de índice: PK#FZ_FILIAL+FZ_CODPROD+FZ_EST+FZ_TIPO+FZ_OPTANTE+FZ_ESTDEST+FZ_GRPTES
			If !(SFZ->( DbSeek(xFilial("SFZ") + (cIndex)->(CODPROD + EST + TIPO + OPTANTE + ESTDEST + FZ_GRPTES), .T.) ))
				InsAcel(cIndex, .T.)
				nCount++
			Else
				aAdd(aReplace, (cIndex)->({CODPROD, EST, ESTDEST, TIPO, OPTANTE, SFZ->(Recno()) ,Recno()}))
			EndIf
			(cIndex)->( DbSkip() )
		Next nI
		
		If Len(aReplace) > 0
		 	//------------------------------------------------------------
		 	// Se não vier da WEB Monta tela de seleção dos registros
		 	//------------------------------------------------------------
			If Empty( oDados )
				MsgInfo(STR0010) //"Alguns registros já existiam na tabela. Selecione quais deverão ser substituídos"
				aHeader := ArrSetHead("SFZ", {"FZ_CODPROD", "FZ_EST", "FZ_ESTDEST", "FZ_TIPO", "FZ_OPTANTE" })
				aAdd(aHeader, "Registro")
				aReplace := ShowSet(aReplace, aHeader, "Selecione os registros a substituir", 2)
			Else
				//-------------------------------------------------
				// Verifica os produtos que podem ser sobrescritos
				//-------------------------------------------------
				aReplace := M2A170RReplace( oDados , aReplace )
			EndIf
			
			//---------------------------------------
			// Atualiza os registros selecionados
			//---------------------------------------
			If Len( aReplace ) > 0						
				For nI := 1 To Len(aReplace)
					(cIndex)->(dbGoto(aTail(aReplace[nI])))
					If SFZ->( DbSeek(xFilial("SFZ") + (cIndex)->(CODPROD + EST + TIPO + OPTANTE + ESTDEST + FZ_GRPTES), .T.) )
						InsAcel(cIndex, .F.)
						nCount++
					EndIf
				Next nI				
			EndIf
		EndIf
		
		//---------------------------
		// Mesagem de retorno 
		//---------------------------
		If !Empty( oDados ) 
			SmRestResponse('{"message":"Inclusão finalizada com sucesso! ' + Any2Str(nCount) + ' registros"}', .T.)
		Else
			MsgInfo( IIF(nCount > 0, Any2Str(nCount)+STR0008 , STR0019) )
		EndIf
	EndIf
EndIf

dbSelectArea(cIndex)
dbCloseArea()
FErase(cIndex+GetDbExtension())
FErase(cIndex+OrdBagExt())

RestArea(aArea)
Return ( lInclui )

/*/{Protheus} InsAcel
Função auxiliar para incluir ou alterar os registros por meio da rotina de aceleração

@param cIndex, character, nome do temporário
@param lInclui, boolean, verdadeiro se deve incluir, falso se alterar

@author Thiago Oliveira Santos
@since 28/11/2013
/*/
Static Function InsAcel(cIndex, lInclui)

RecLock("SFZ", lInclui)	
SFZ->FZ_FILIAL := (cIndex)->FILIAL
SFZ->FZ_CODPROD:= (cIndex)->CODPROD
SFZ->FZ_EST	   := (cIndex)->EST
SFZ->FZ_ESTDEST:= (cIndex)->ESTDEST
SFZ->FZ_TIPO   := (cIndex)->TIPO
SFZ->FZ_OPTANTE:= (cIndex)->OPTANTE
SFZ->FZ_VALOR  := (cIndex)->VALOR
SFZ->FZ_ALIQUF := (cIndex)->ALIQUF	 
SFZ->FZ_DESCONT:= (cIndex)->DESCONT
SFZ->FZ_GRPTES := (cIndex)->FZ_GRPTES

MsUnlock()

Return

/*/{Protheus.doc} M2A170TDOK
Validação de Tudo ok

@param oModel, object, modelo

@author Thiago Oliveira Santos
@since 28/11/2013
/*/
Function M2A170TDOK(oModel)
Local lErro      := .F.

If Inclui
	lErro := EstOk(oModel:GetValue("SFZMASTER", "FZ_EST"), oModel:GetValue("SFZMASTER", "FZ_ESTDEST"))

	If !lErro
		lErro := !ExistChav("SFZ",M->FZ_CODPROD+M->FZ_EST+M->FZ_TIPO+M->FZ_OPTANTE+M->FZ_ESTDEST+M->FZ_GRPTES)
	EndIf
EndIf
	
Return !lErro

/*/{Protheus.doc} EstOK
Verifica se houve erro nos estados

@param cEstOri, character, Estado origem
@param cEstDest, character, Estado destino
@return boolena, verdadeiro se houve erro, falso senão
@author Thiago Oliveira Santos
@since 28/11/2013
/*/
Static Function EstOK(cEstOri, cEstDest)
Local lErro      := .F.

If lErro := Empty(cEstOri)
	Help(2,"ESTADO",STR0011,STR0013)
EndIf

If !lErro .And. (lErro := Empty(cEstDest))
	Help(2,"ESTADO",STR0012,STR0013)
EndIf

Return lErro

/*/{Protheus.doc} VldAcel
Valida acelerador

@return boolena, verdadeiro se aprovado, falso senão
@author Thiago Oliveira Santos
@since 28/11/2013
/*/
Static Function VldAcel()
Local lErro := EstOk(mv_par08, MV_PAR09)

If !lErro
	lErro := !validaMva(MV_PAR12)
EndIf

Return !lErro

//==============================================================================
/*/{Protheus.doc} AtuPergRest
Função para atualizar o pergunte via serviço REST

@param 	oDados	, objeto	, Conteúdo informado via web
@param 	cPerg	, caracter	, Nome do grupo de perguntas 

@author	Jonatas Martins
@since	22/12/2015
/*/
//==============================================================================
Static Function AtuPergRest( oDados, cPerg )

Local lRetperg	:= .T.
Local aValPerg	:= {}
Local cMensagem	:= ""
Local nA		:= 0 

Local cEndProd	:= VldEndData( oDados[#"endProduct"] , "B1_CODPROD" )
Local cEndGroup	:= VldEndData( oDados[#"endGroupProd"] , "B1_CODGRP" )
Local cEndNCM	:= VldEndData( oDados[#"endNCM"], "B1_NCM" ) 

aAdd( aValPerg, oDados[#"initProduct"]	)		// Produto de ?
aAdd( aValPerg, cEndProd )						// Produto até ?
aAdd( aValPerg, oDados[#"initGroupProd"] )		// Grupo de ?
aAdd( aValPerg, cEndGroup )						// Grupo até ?
aAdd( aValPerg, oDados[#"initNCM"] )			// NCM de ?	
aAdd( aValPerg, cEndNCM  )						// NCM até ?
aAdd( aValPerg, oDados[#"type"] ) 				// Tipo -> Entrada / Saída
aAdd( aValPerg, oDados[#"originState"] ) 		// UF Origem ?
aAdd( aValPerg, oDados[#"destinationState"] ) 	// UF Destino ?
aAdd( aValPerg, oDados[#"optanteOfSimple"] ) 	// Optante do Simples -> Sim / Não

If  cPerg == "M2A17C"  
	aAdd( aValPerg, oDados[#"value"] ) 			 // Vlr. da Pauta
	aAdd( aValPerg, oDados[#"MvaValue"] )		 // MVA ?
	aAdd( aValPerg, oDados[#"discount"]	)		 // Desconto ?
	aAdd( aValPerg, oDados[#"TESgroup"]	)		 // Grupo de TES ?
Else
	aAdd( aValPerg, oDados[#"MvaValue"] )		 // MVA ?
EndIf 

//--------------------
// Atualiza pergunte
//--------------------
lRetperg :=	WritePergunte(cPerg , aValPerg , @cMensagem , @nA , .F. ) 	
	
If !lRetperg 
	Help(2,"AtuPergRest", cMensagem + " " + FieldPar(nA), "Verifique os valores informados.")
EndIf

Pergunte( cPerg, .F. )

Return ( lRetperg )

//==============================================================================
/*/{Protheus.doc} VldEndData
Função que preenche os parâmtros de range quando estiverem vazios

@param		cVal	, caracter	, Valor do parâmetro
@return		cCampos	, caracter	, Nome do campo

@author		Jonatas Martins
@since		22/12/2015
@version	11.8
/*/
//==============================================================================
Static Function VldEndData( cVal, cCampo ) 

If Empty( cVal ) 
	cVal := Replicate( "Z" , TamSX3(cCampo)[1] ) 	
EndIf

Return ( cVal )

//==============================================================================
/*/{Protheus.doc} FieldPar
Função de para código da mensagem vs json

@param		Nenhum
@return		Nenhum

@author		Jonatas Martins
@since		22/12/2015
@version	11.8
/*/
//==============================================================================
Static Function FieldPar(nA)
Local cRet := ""

If nA == 1
	cRet := "initProduct"
ElseIf nA == 2
	cRet := "endProduct"
ElseIf nA == 3
	cRet := "initGroupProd"
ElseIf nA == 4
	cRet := "endGroupProd"
ElseIf nA == 5
	cRet := "initNCM"
ElseIf nA == 6
	cRet := "endNCM"
ElseIf nA == 7
	cRet := "type"
ElseIf nA == 8
	cRet := "originState"
ElseIf nA == 9
	cRet := "destinationState"
ElseIf nA == 10
	cRet := "optanteOfSimple"
ElseIf nA == 11
	cRet := "value"
ElseIf nA == 12
	cRet := "MvaValue"
ElseIf nA == 13
	cRet := "discount"
ElseIf nA == 14
	cRet := "TESgroup"
EndIf

Return ( cRet )

//==============================================================================
/*/{Protheus.doc} M2A170RReplace
Função que avalia os registros de devem ser sobrescritos

@param		oDados	 , objeto	, Dados enviado via REST
@param		aReplace , array	, Registros que já existem na base

@return		aUpdVal	 , array	, Registros que serão sobrescritos

@author		Jonatas Martins
@since		22/12/2015
@version	11.8
/*/
//==============================================================================
Static Function M2A170RReplace( oDados, aReplace )

Local aArea		:= GetArea()
Local aAreaSFZ	:= SFZ->( GetArea() )
Local aUpdVal	:= {}
Local cAvalId	:= ""
Local nPos		:= 0
Local nId		:= 0

For nId := 1 To Len( oDados[#"overwrite"] )
	//--------------------------------------------------
	// Descriptografa Id para obter a chave do registro
	//--------------------------------------------------
	cAvalId	:= DescriptID( oDados[#"overwrite"][nId] , "taxSubstitution" )
	
	//--------------------------
	// Posiciona no registro
	//--------------------------
	SFZ->( DbSetOrder(1) )
	If SFZ->( DbSeek( xFilial("SFZ") + cAvalId ) )
		nPos := aScan( aReplace, {|x| x[6] == SFZ->(Recno())} )
		
		//-----------------------------------------------------
		// Monta array com resgistro que serão sobrescritos
		//-----------------------------------------------------
		If nPos > 0	
			aAdd( aUpdVal, aReplace[nPos] )
		EndIf
	EndIf
Next nId

RestArea( aAreaSFZ )
RestArea( aArea )

Return ( aUpdVal )

//==============================================================================
/*/{Protheus.doc} DescriptID
Função que decodifica o ID enviado via REST

@param		cId	 	, caracter	, ID codigicado 
@param		cLayout , caracter	, Layout GET que contém o índice

@return		cKey	, caracter	, Chave decodificada

@author		Jonatas Martins
@since		22/12/2015
@version	11.8
/*/
//==============================================================================
Static Function DescriptID( cId, cLayout )

Local aKey	:= {}
Local cKey	:= ""
	
aKey := SmParentKey( cId , cLayout  )
	
cKey := PadR( aKey[1] , TamSX3("FZ_CODPROD")[1] )
cKey += PadR( aKey[2] , TamSX3("FZ_EST")[1] )
cKey += PadR( aKey[3] , TamSX3("FZ_TIPO")[1] )
cKey += PadR( aKey[4] , TamSX3("FZ_OPTANTE")[1] )
cKey += PadR( aKey[5] , TamSX3("FZ_ESTDEST")[1] )
cKey += PadR( aKey[6] , TamSX3("FZ_GRPTES")[1] )

Return ( cKey )

//==============================================================================