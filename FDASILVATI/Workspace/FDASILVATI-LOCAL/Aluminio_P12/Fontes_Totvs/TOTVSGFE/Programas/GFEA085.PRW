#INCLUDE "GFEA085.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA085

Aprovação Ajuste de Frete

@author Jorge Matos Valcanaia
@since 10/05/10
@version 1.0

/*/
//-------------------------------------------------------------------

Function GFEA085()
	Local oBrowse
	Local cFiltro
	Local cHoraDe := ""
	Local cHoraAte := ""
	Local cCond := ""
	
	if !Pergunte("GFEA085",.T.)
		Return nil
	endif
	
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("GWO")				// Alias da tabela utilizada
	oBrowse:SetMenuDef("GFEA085")		// Nome do fonte onde esta a função MenuDef
	oBrowse:SetDescription(STR0001)	    // Descrição do browse //"Aprovação Ajuste de Frete"
	
	cHoraDe := MV_PAR06
	cHoraAte := MV_PAR07
		
	cHoraDe := SubStr(cHoraDe, 1, 2) + ":" + SubStr(cHoraDe, 3, 4)
	cHoraAte := SubStr(cHoraAte, 1, 2) + ":" + SubStr(cHoraAte, 3, 4)
	
	cFiltro := " GWO_NRROM >= '" + MV_PAR01 + "' .AND. GWO_NRROM <= '" + MV_PAR02 + "'"
	cFiltro += " .AND. GWO_DTAJUS >= " + DToS(MV_PAR04)  + " .AND. GWO_DTAJUS <= " + DToS(MV_PAR05)
	cFiltro += " .AND. GWO_HRAJUS >= '" + cHoraDe + "' .AND. GWO_HRAJUS <= '" + cHoraAte + "'"
	
	If MV_PAR08 == 1
		cCond := "1"
	Elseif MV_PAR08 == 2
	    cCond := "2"
	Elseif MV_PAR08 == 3
		cCond := "3"
	Elseif MV_PAR08 == 4
		cCond := "123"
	EndIf
	
	cFiltro += " .AND. GWO_SITAJU $ '"+cCond+"'"
	
	If !Empty(MV_PAR03)
		cFiltro += " .And. LowErace(GWO_USRAJU) == '"+LowErace(MV_PAR03)+"'"
	Endif
	
	oBrowse:SetFilterDefault(cFiltro)
	
	oBrowse:Activate()
	
Return(Nil)

//-------------------------------------------------------------------
Static Function MenuDef()
	Local aRotina := {}
	//-------------------------------------------------------
	// Adiciona botões do browse
	//-------------------------------------------------------
	ADD OPTION aRotina TITLE STR0002  ACTION "AxPesqui"        OPERATION 1  ACCESS 0 //"Pesquisar"
	ADD OPTION aRotina TITLE STR0003  ACTION "VIEWDEF.GFEA085" OPERATION 2  ACCESS 0 //"Visualizar"
	ADD OPTION aRotina TITLE STR0004  ACTION "GFEA085APR()"    OPERATION 10 ACCESS 0 //"Aprovar"
	ADD OPTION aRotina TITLE STR0005  ACTION "GFEA085REP()"    OPERATION 11 ACCESS 0 //"Reprovar"
	ADD OPTION aRotina TITLE STR0006  ACTION "GFEA085PAR()"    OPERATION 12 ACCESS 0 //"Parametros"
	ADD OPTION aRotina TITLE STR0007  ACTION "VIEWDEF.GFEA085" OPERATION 6  ACCESS 0 //"Facilitador"
	ADD OPTION aRotina TITLE STR0008  ACTION "VIEWDEF.GFEA085" OPERATION 7  ACCESS 0 //"Ambiente"

Return aRotina

//-------------------------------------------------------------------
Static Function ModelDef()

Local oModel

// cID     Identificador do modelo
// bPre    Code-Block de pre-edição do formulário de edição. Indica se a edição esta liberada
// bPost   Code-Block de validação do formulário de edição
// bCommit Code-Block de persistência do formulário de edição
// bCancel Code-Block de cancelamento do formulário de edição
oModel := MPFormModel():New("GFEA085", /*bPre*/, /*bPost*/, /*bCommit*/, /*bCancel*/)
// cId          Identificador do modelo
// cOwner       Identificador superior do modelo
// oModelStruct Objeto com  a estrutura de dados
// bPre         Code-Block de pré-edição do formulário de edição. Indica se a edição esta liberada
// bPost        Code-Block de validação do formulário de edição
// bLoad        Code-Block de carga dos dados do formulário de edição
oModel:AddFields("GFEA085_GWO", Nil, FWFormStruct(1,"GWO"),/*bPre*/,/*bPost*/,/*bLoad*/)
oModel:SetPrimaryKey({"GWO_FILIAL", "GWO_TPITEM"})

Return oModel

Static Function ViewDef()

Local oModel := FWLoadModel("GFEA085")
Local oView  := Nil

oView := FWFormView():New()
// Objeto do model a se associar a view.
oView:SetModel(oModel)
// cFormModelID - Representa o ID criado no Model que essa FormField irá representar
// oStruct - Objeto do model a se associar a view.
// cLinkID - Representa o ID criado no Model ,Só é necessári o caso estamos mundando o ID no View.
oView:AddField( "GFEA085_GWO" , FWFormStruct(2,"GWO"), /*cLinkID*/ )	//
// cID		  	Id do Box a ser utilizado
// nPercHeight  Valor da Altura do box( caso o lFixPixel seja .T. é a qtd de pixel exato)
// cIdOwner 	Id do Box Vertical pai. Podemos fazer diversas criações uma dentro da outra.
// lFixPixel	Determina que o valor passado no nPercHeight é na verdade a qtd de pixel a ser usada.
// cIDFolder	Id da folder onde queremos criar o o box se passado esse valor, é necessário informar o cIDSheet
// cIDSheet     Id da Sheet(Folha de dados) onde queremos criar o o box.
oView:CreateHorizontalBox( "MASTER" , 100,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
// Associa um View a um box
oView:SetOwnerView( "GFEA085_GWO" , "MASTER" )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA085APR

Função que trata a aprovação do Ajuste feito para o cálculo

@author Jorge Matos Valcanaia
@since 11/05/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA085APR()
	// Início Ponto de Entrada
	If ExistBlock("GFEA0851")
	   	ExecBlock("GFEA0851",.F.,.F.)
	EndIf
	// Fim Ponto de Entrada
	//Se estiver com situação diferente de 1 que é Solicitado apresenta mensagem de erro
	If GWO->GWO_SITAJU <> "1"
		Help( ,, 'HELP',, STR0009, 1, 0) //"Ajuste de Frete já foi Aprovado/Reprovado"
		Return .F.
	Else
		//Se estiver com situação 1 Altera o Registro de Solicitado para Aprovado
		RecLock("GWO",.F.)
			GWO->GWO_DTAPRP := DDATABASE
			GWO->GWO_HRAPRP := TIME()
			GWO->GWO_SITAJU	:= "2"
			GWO->GWO_USAPRP	:= cUserName
		MsUnLock("GWO")

		//Chama a função para Atualização de Cálculo/Movimentos do Cálculo/Rareio do Cálculo
		GFEA85ATAJ(GWO->GWO_NRCALC,GWO->GWO_VLAJUS)
	Endif
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA085REP

Função que trata a Reprovação do Ajuste feito para o cálculo

@author Jorge Matos Valcanaia
@since 11/05/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA085REP()
Local oDlg
Local oGet
Local cMovRep

    //Se o Ajuste estiver com situação diferente de Solicitado apresenta mensagem de erro
	If GWO->GWO_SITAJU <> "1"
		Help( ,, 'HELP',, STR0009, 1, 0) //"Ajuste de Frete já foi Aprovado/Reprovado"
		Return .F.
	Else
		//Se a situação estiver como Solicitado então abre a tela para se informar o motivo da reprovação
		DEFINE MSDIALOG oDlg TITLE STR0010 From 4,0 To 16,60 OF oMainWnd //"Reprovamento Ajuste de Frete"
		@ 4, 006  SAY STR0011 SIZE 70,7 PIXEL OF oDlg //"Motivo da Reprovação:"

		oTMultiget1 := TMultiget():New(13,06,{|u|if(Pcount()>0,cMovRep:=u,cMovRep)},oDlg,225,60,,,,,,.T.)
		oTMultiget1:EnableVScroll( .T. )
		oTMultiget1:GoEnd()

		oButtonOK :=tButton():New(75,5,'OK',oDlg,{|| if(GFEA085ROK(cMovRep),oDlg:End(),NIL)},25,10,,,,.T.)
		oButtonCanc :=tButton():New(75, 35, STR0013, oDlg, {||(oDlg:End())},25,10,,,,.T.) //"Cancelar"

		ACTIVATE MSDIALOG oDlg CENTERED
	Endif
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA085ROK(cMovRep)

Função do botão de OK da tela do motivo da reprovação

@Param cMovRep -> Recebe o Motivo do Reprovamento

@author Jorge Matos Valcanaia
@since 11/05/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA085ROK(cMovRep)
	//Faz validação para que se o motivo da reprovação não tenha sido informado apresente mensagem de erro
	If Empty(cMovRep)
		Help( ,, 'HELP',, STR0012, 1, 0) //"Motivo da Reprovação deve ser informado"
		Return .F.
	Else
		//Se estiver com Motivo da Reprovação então Grava os campos abaixo
		RecLock("GWO",.F.)
		GWO->GWO_DTAPRP := DDATABASE
		GWO->GWO_HRAPRP := TIME()
		GWO->GWO_SITAJU := "3"
		GWO->GWO_USAPRP := cUserName
		GWO->GWO_MOTREP := cMovRep
		MsUnLock("GWO")
	Endif
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA085PAR

Função do botão de parametros da tela principal do programa

@Param cMovRep -> Recebe o Motivo do Reprovamento

@author Jorge Matos Valcanaia
@since 11/05/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEA085PAR()
Local cCond := ""
Local cFiltro := ""

	//Abre o grupo de perguntas
	If !Pergunte("GFEA085",.T.)
		return
	Else
		//Verifica qual é a situação dos registros que se querem ser visualizados
		If MV_PAR08 == 1 //Solicitado
			cCond := "1"
		Elseif MV_PAR08 == 2 //Aprovado
		    cCond := "2"
		Elseif MV_PAR08 == 3 //Reprovado
			cCond := "3"
		Elseif MV_PAR08 == 4 //Todos
			cCond := "123"
		EndIf

		//Acessa a Tabela de Ajustes de Frete para o filtro
		dbSelectArea("GWO")

		//Verifica se o parametro MV_PAR03 está preenchido
		If Empty(MV_PAR03)
			//Se não estiver preenchido então não considera o parametro na pesquisa
			Set Filter To
			Set Filter To GWO->GWO_NRROM  >= MV_PAR01 .And. GWO->GWO_NRROM  <= MV_PAR02 .And.;
						  GWO->GWO_DTAJUS >= MV_PAR04 .And. GWO->GWO_DTAJUS <= MV_PAR05 .And.;
						  GWO->GWO_HRAJUS >= MV_PAR06 .And. GWO->GWO_HRAJUS <= MV_PAR07 .And.;
						  (GWO->GWO_SITAJU $ cCond)
		Else
			//Se tiver algum conteudo para o parametro então inclui a verificação do parametro
			Set Filter To
			Set Filter To GWO->GWO_NRROM  >= MV_PAR01 .And. GWO->GWO_NRROM  <= MV_PAR02 .And.;
						  GWO->GWO_DTAJUS >= MV_PAR04 .And. GWO->GWO_DTAJUS <= MV_PAR05 .And.;
						  GWO->GWO_HRAJUS >= MV_PAR06 .And. GWO->GWO_HRAJUS <= MV_PAR07 .And.;
						  (GWO->GWO_SITAJU $ cCond)   .And. LowErace(GWO->GWO_USRAJU) == LowErace(MV_PAR03)
		Endif

		//Acessa a Tabela novamente e posiciona no primeiro registro
		dbSelectArea("GWO")
		dbGoTop()
	Endif
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA85ATAJ(nNrCalc,nVlAjust,nVlFret)

Função que trata o Ajuste do cálculo/movimento do cálculo/rateio do cálculo

@Param nNrCalc  ->Número do cálculo
@Param nVlAjust ->Valor Ajuste
@Param nVlFret  ->Valor Frete

@author Jorge Matos Valcanaia
@since 11/05/10
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFEA85ATAJ(nNrCalc,nVlAjust)
	Local nNovoVlAjust := 0 		// Novo Valor Ajuste
	Local nNovoVlBaseImp := 0		// Novo Valor da Base de Imposto
	Local nValorImp  := 0			// Valor do Imposto
	Local nPcApli := 0 				// Percentual Aplicado Valor Frete
	Local nPcApliImp := 0 			// Percentual Aplicado Imposto
	Local nPcApliPISCOF := 0 		// Percentual Aplicado Imposto
	Local lAltRat := .F. 			// Altera Rateio?
	Local nVlFret := 0
	Local cAdiss   := "0"
	Local cAdicms  := "0"
	Local lAddImp	:= .F.			// Adiciona ICMS/ISS ao valor do frete
	
	//TQRCES
	nVlFrete 		:= 0
	nVlTotAj 		:= 0
	lImpEmbutido	:= .F.
	nImpValor		:= 0
	cJustIfi := ""


	dbSelectArea("GWF")
	dbSetOrder(1)
	If dbSeek(xFilial("GWF") + nNrCalc)
		IF GWF->GWF_ADICIS == "1"
    		lAddImp := .T.
    		
    		If GWF->GWF_IMPOST == "1"
				nValorImp := GWF->GWF_PCICMS
	       ElseIf GWF->GWF_IMPOST == "2"
				nValorImp := GWF->GWF_PCISS
	       EndIf
    	EndIf
		
		If lAddImp
			nNovoVlAjust := nVlAjust / (1 - nValorImp /100)
		Else
			nNovoVlAjust := nVlAjust
		EndIf

		nVlFret := VLTOTFRET(nNrCalc)
		nPcApli	:= (nVlFret + nNovoVlAjust) / nVlFret
		
		RecLock("GWF", .F.)
			// ICMS/ISS
			If GWF->GWF_IMPOST == "1" .AND. GWF->GWF_VLICMS != 0 
				nPcApliImp 		:= (GWF->GWF_BASICM + nNovoVlAjust) / GWF->GWF_BASICM
				GWF->GWF_VLICMS *= nPcApliImp
				GWF->GWF_BASICM += nNovoVlAjust
			ElseIf GWF->GWF_IMPOST == "2" .AND. GWF->GWF_VLISS != 0
				nPcApliImp 		:= (GWF->GWF_BASISS + nNovoVlAjust) / GWF->GWF_BASISS
				GWF->GWF_VLISS *= nPcApliImp
				GWF->GWF_BASISS += nNovoVlAjust
			EndIf
			
			// PIS/COFINS
			nPcApliPISCOF	:= (GWF->GWF_BAPICO + nNovoVlAjust) / GWF->GWF_BAPICO
			
			If GWF->GWF_BAPICO != 0
				GWF->GWF_BAPICO += nNovoVlAjust
			EndIf
			
			If GWF->GWF_VLPIS != 0
				GWF->GWF_VLPIS  *= nPcApliPISCOF
			EndIf
			
			If GWF->GWF_VLCOFI != 0
				GWF->GWF_VLCOFI *= nPcApliPISCOF
			EndIf
			
			// Valor do Ajutes		
			GWF->GWF_VLAJUS += nNovoVlAjust
		MsUnLock("GWF")

        GFERatCal(.F.,GWF->GWF_NRCALC)

	Endif


Return
