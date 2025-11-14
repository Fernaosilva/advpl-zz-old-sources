#INCLUDE "PROTHEUS.CH"
#INCLUDE "SM4M130.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM4M130
Rota de Entrega
@author David Moraes
@since 16/12/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function SM4M130()
Local aRotina    := MenuDef()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("SZ2")
oBrowse:SetaRotina(aRotina)

// Titulo da Browse
oBrowse:SetDescription(STR0016)//"Rota de Entrega"

// Remove os botões de navegação na edição ou visualização do model
oBrowse:SetUseCursor(.F.)

//Abre o Video Treinamento da rotina
If FindFunction("WizVideo")
	M4M130Video(.F.)
EndIf	

oBrowse:Activate() 

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M130Video(lForce)
Faz chamada ao youtube abrindo o video treinamento da rotina

@Param lForce, lógico, Se .T. força a abertura do vídeo sem a verificar a tabela USRWIZ

@author Guilherme Spadaccia
@since 17/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function M4M130Video(lForce)
Local aPage := {}

Default lForce     := .F.

aPage:= {STR0016, "SMWIZARDCOMPONENT", "001",{ ;
			{"URL", "www.youtube.com/embed/uRL405QL7AY"},;
			{"GUIA","http://tdn.totvs.com/display/serie1/Rota+de+Entrega"},;
			{"SHARE","http://www.youtube.com/watch?v=uRL405QL7AY"},;
			{"FORCE",lForce}}}

WizVideo(aPage)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDEF
MenuDef
@author David Moraes
@since 16/12/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef() 
Local aRet       := {}

// Utilizando um menu que ja existe em outra aplicacao 
ADD OPTION aRet TITLE STR0017   ACTION 'AxPesqui'      OPERATION 1  ACCESS 0 //"Pesquisar"
ADD OPTION aRet TITLE STR0018   ACTION 'M4M130View(2)' OPERATION 2  ACCESS 0 //"Visualizar"
ADD OPTION aRet TITLE STR0019   ACTION 'M4M130View(3)' OPERATION 3  ACCESS 0 //"Incluir" 
ADD OPTION aRet TITLE STR0020   ACTION 'M4M130View(4)' OPERATION 4  ACCESS 0 //"Alterar"
ADD OPTION aRet TITLE STR0021   ACTION 'M4M130View(5)' OPERATION 5  ACCESS 0 //"Excluir"
ADD OPTION aRet TITLE STR0030   ACTION 'SM4C220(.T.)'  OPERATION 6  ACCESS 0 //"Imprimir Carga"
ADD OPTION aRet TITLE STR0031   ACTION 'SM4C150(,,,.T.,SZ2->Z2_CODROTA)'  OPERATION 6  ACCESS 0 //"Imprimir Pedidos"
ADD OPTION aRet TITLE STR0032   ACTION 'RouteParse(SZ2->Z2_CODROTA)'  OPERATION 6  ACCESS 0 //"Sugerir Rota"

If FindFunction("WizVideo")
	ADD OPTION aRet TITLE STR0033   ACTION 'M4M130Video(.T.)'  OPERATION 3  ACCESS 0 //"Video de Treinamento"
EndIf 

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Model
@author David Moraes
@since 16/12/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruSZ2 := FWFormStruct( 1, "SZ2", /*bAvalCampo*/,/*lViewUsado*/ )
Local oModel 
 
// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New("SM4M130", /*bPreValidacao*/, { |oMdl| M4M130View() }, /*bCommit*/, /*bCancel*/ )

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields( "SZ2MASTER", /*cOwner*/, oStruSZ2, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription(STR0016)

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( "SZ2MASTER" ):SetDescription(STR0016)

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
ViewDef
@author David Moraes
@since 16/12/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel   := FWLoadModel( "SM4M130" )
// Cria a estrutura a ser usada na View
Local oStruSZ2 := FWFormStruct( 2, "SZ2" )
Local oView  
Local cCampos := {}

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_SZ2_CODROTA", oStruSZ2, "SZ2MASTER" )

// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})

Return oView 

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M130View
M4M130View
@author Guilherme Spadaccia
@since 16/12/2011
@version 1.0
@Cria a tela de inclusão e alteração da Rota de Entrega 
/*/
//-------------------------------------------------------------------
Function M4M130View(nOperacao)
Local aArray	:= {}
Local oDlg
Local oTotal
Local nSavQual
Local nOpca      := 0
Local lTodas     := .F.
Local oOk        := LoadBitmap( GetResources(), "LBOK")
Local oNo        := LoadBitmap( GetResources(), "LBNO")
Local cRegiao    := "" 
Local lPergunte  := .F.
Local cCodRot    := ""
Local cPessoa    := 0
Local lContinua  := .T.
Local nI         := 0
Local nX         := 0
Local nPos       := 0
Local cFiltro    := ""
Local cEnd       := ""
Local cBairro    := ""
Local cStatus    := ""
Local aSize      := {}
Local aPosGet    := {}
Local aLenGet    := {}
Local aPerg      := {;
{"M4M130","01",STR0001,STR0001,STR0001,"mv_ch1","C",6,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""},;      //"Pedido de Venda De ?"
{"M4M130","02",STR0002,STR0002,STR0002,"mv_ch2","C",6,0,0,"G","","mv_par02","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","",""},;// "Pedido de Venda Ate?"
{"M4M130","03",STR0003,STR0003,STR0003,"mv_ch3","D",8,0,0,"G","","mv_par03","","","",DtoC(dDataBase()-30),"","","","","","","","","","","","","","","","","","","","",""},;//"Data de Emissão De ?"
{"M4M130","04",STR0004,STR0004,STR0004,"mv_ch4","D",8,0,0,"G","","mv_par04","","","",DtoC(dDataBase()),"","","","","","","","","","","","","","","","","","","","",""},; //"Data de Emissão Ate?"
{"M4M130","05",STR0005,STR0005,STR0005,"mv_ch5","C",6,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SA9"},;//"Região             ?"
{"M4M130","06",STR0034,STR0034,STR0034,"mv_ch6","N",1,0,1,"C","","mv_par05","Todos","Todos","Todos","","","Não Faturados","Não Faturados","Não Faturados","","","","","","","","","","","","","","","","",""}}
Private nTotal     := 0
Private nPesBrut   := 0
Private nValtot    := 0
Private nTotvol    := 0
Private cTransp    := ""
Private aButtons   := {}

CreateSX1(aPerg)

// para incluir e alterar
If nOperacao == 3 .Or. nOperacao == 4
	If Pergunte("M4M130",.T.)
		DbSelectArea("SA2")
		DbSetOrder(1)
		
		DbSelectArea("SC5")
		dbSetOrder(7)
		cCodRot := SZ2->Z2_CODROTA
		DbSeek(xFilial("SC5")+cCodRot)

		DbSelectArea("SZ2")
		DbSeek(xFilial("SZ2")+cCodRot)
		//apenas no caso de alteracao
		If nOperacao == 4
			While !SZ2->( EOF() ) .And. SZ2->Z2_CODROTA == cCodRot .And. SC5->C5_ROTENTR == cCodRot
				If !Empty(SC5->C5_ENDALT)
			   		If SA2->(DbSeek(xFilial("SA2")+SC5->C5_PESSOA+"2"+SC5->C5_ENDALT))
			   			cEnd := SA2->A2_END
			   			If !Empty(SA2->A2_BAIRRO)
			   				cBairro := SA2->A2_BAIRRO
			   			EndIf
			   		EndIf
			   	EndIf
				
				Aadd(aArray,{.T.,;
							  Alltrim(SZ2->Z2_PEDVEND),;
							  Alltrim(SC5->C5_PESSOA),;
							  Alltrim(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_NOME")),;
							  Iif(!Empty(cEnd),cEnd,Alltrim(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_END"))),;
							  Iif(!Empty(cBairro),cBairro,Alltrim(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_BAIRRO"))),;
							  POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_REGIAO"),;
							  SC5->C5_QTDVOL,;
							  SC5->C5_PESBRUT,;
							  SC5->C5_PESLIQ,;
							  SC5->C5_VALBRUT,;
							  SC5->C5_TRANSP})
				nTotal   += 1
				If Empty(cTransp)
					cTransp := Posicione("SA1",1,aArray[nTotal,12],"A1_NOME")
				EndIf
				nPesBrut += aArray[ nTotal,9 ]
				nValtot  += aArray[ nTotal,11 ]
				nTotvol  += aArray[ nTotal,8 ]
				cBairro := ""
				cEnd := ""
				SZ2->( DBSkip() )
				SC5->( DBSkip() )
			EndDo
		EndIf

		DbSelectArea("SC5")
		DbSetOrder(1)
		DbSeek(xFilial("SC5")+mv_par01,.T.)
		lContinua := .T.
	Else
		lContinua := .F.
	EndIf
EndIf

//para visualizar e deletar
If nOperacao == 2 .Or. nOperacao == 5
	DbSelectArea("SA2")
	DbSetOrder(1)
	
	DbSelectArea("SC5")
	dbSetOrder(7)
	cCodRot := SZ2->Z2_CODROTA
	DbSeek(xFilial("SC5")+cCodRot)

	DbSelectArea("SZ2")
	DbSeek(xFilial("SZ2")+cCodRot)
	While !SZ2->( EOF() ) .And. SZ2->Z2_CODROTA == cCodRot .And. SC5->C5_ROTENTR == cCodRot
		   	If !Empty(SC5->C5_ENDALT)
		   		If SA2->(DbSeek(xFilial("SA2")+SC5->C5_PESSOA+"2"+SC5->C5_ENDALT))
		   			cEnd := SA2->A2_END
		   			If !Empty(SA2->A2_BAIRRO)
		   				cBairro := SA2->A2_BAIRRO
		   			EndIf
		   		EndIf
		   	EndIf
		   	
		   	Aadd(aArray,{.T.,;
						  Alltrim(SZ2->Z2_PEDVEND),;
						  Alltrim(SC5->C5_PESSOA),;
						  Alltrim(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_NOME")),;
						  Iif(!Empty(cEnd),cEnd,Alltrim(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_END"))),;
						  Iif(!Empty(cBairro),cBairro,Alltrim(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_BAIRRO"))),;
						  POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_REGIAO"),;
						  SC5->C5_QTDVOL,;
						  SC5->C5_PESBRUT,;
						  SC5->C5_PESLIQ,;
						  SC5->C5_VALBRUT,;
						  SC5->C5_TRANSP})
		nTotal   += 1
		nPesBrut += aArray[ nTotal,9 ]
		nValtot  += aArray[ nTotal,11 ]
		nTotvol  += aArray[ nTotal,8 ]
		If Empty(cTransp)
			cTransp := Posicione("SA1",1,aArray[nTotal,12],"A1_NOME")
		EndIf
		cBairro := ""
		cEnd := ""
		SZ2->( DBSkip() )
		SC5->( DBSkip() )
	EndDo
	lContinua := .F.
EndIf

If lContinua

	cFiltro := " C5_FILIAL == '" + xFilial("SC5") + "' .And. " +;
				" C5_NUM  >= '" + mv_par01 + "' .And. C5_NUM  <= '" + mv_par02 + "' .And. " +;
	            " Dtos(C5_EMISSAO)  >= '"+ Dtos(mv_par03) + "' .And. Dtos(C5_EMISSAO) <= '"+ DTOS(mv_par04)+ "'"
	
	SC5->( DbSetOrder(1) )            
	SC5->( dbSetFilter({|| &cFiltro },cFiltro) ) 
	
	SC5->( dbGoTop() )            
            
	While 	!SC5->( EOF() )
		IF MV_PAR06 == 1
			cStatus := "1|6|3"
		Else
			cStatus := "1"
		EndIf
		If SC5->C5_STATUS $ cStatus .And. Empty(SC5->C5_ROTENTR) .And. !Empty(SC5->C5_TRANSP)
			cRegiao := POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_REGIAO")
			cEnd := ""
			cBairro := ""
			If !Empty(SC5->C5_ENDALT)
		   		If SA2->(DbSeek(xFilial("SA2")+SC5->C5_PESSOA+"2"+SC5->C5_ENDALT))
		   			cEnd := SA2->A2_END
		   			If !Empty(SA2->A2_BAIRRO)
		   				cBairro := SA2->A2_BAIRRO
		   			EndIf
		   		EndIf
		   	EndIf
		   	
			If !Empty(mv_par05)
				If mv_par05 == cRegiao
					If aScan(aArray,{|x| x[2] == Alltrim(SC5->C5_NUM)}) == 0
						
						aadd(aArray,{.F.,;
		                   Alltrim(SC5->C5_NUM),;
                          Alltrim(SC5->C5_PESSOA),;
		                   Alltrim(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_NOME")),;
		                   Iif(!Empty(cEnd),cEnd,Alltrim(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_END"))),;
                          Iif(!Empty(cBairro),cBairro,Alltrim(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_BAIRRO"))),;
		                   cRegiao,;
		                   SC5->C5_QTDVOL,;
		                   SC5->C5_PESBRUT,;
		                   SC5->C5_PESLIQ,;
		                   SC5->C5_VALBRUT,;
		                   SC5->C5_TRANSP})
					EndIf
				EndIf
			Else
				If aScan(aArray,{|x| x[2] == Alltrim(SC5->C5_NUM)}) == 0
				 	Aadd(aArray,{.F.,; 
						         Alltrim(SC5->C5_NUM),;
						         Alltrim(SC5->C5_PESSOA),;
						         Alltrim(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_NOME")),;
						         Iif(!Empty(cEnd),cEnd,Alltrim(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_END"))),;
                              Iif(!Empty(cBairro),cBairro,Alltrim(POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_BAIRRO"))),;
						         cRegiao,;
						         SC5->C5_QTDVOL,;
						         SC5->C5_PESBRUT,;
						         SC5->C5_PESLIQ,;
						         SC5->C5_VALBRUT,;
						         SC5->C5_TRANSP})
				EndIf
			EndIf
		EndIf
		SC5->( DBSkip() )
	EndDo 
	SC5->( DbClearFilter() ) 
EndIf

If !Empty(aArray)

	aSize := MsAdvSize(,.F.)
	
	aPosGet := MsObjGetPos(aSize[6],842,;
		{{390,415},;
		{12,55,212,255,380,423},;
		{325}})
	aLenGet := MsObjGetPos(aSize[5],1266,{{630}})
	
	DEFINE MSDIALOG oDlg From aSize[7],0 to aSize[6],aSize[5] TITLE STR0016 PIXEL //"Roteiro de Entrega"

	If nOperacao == 3 .Or. nOperacao == 4
	@ 20,12 CHECKBOX oTodos VAR lTodas PROMPT "Inverter Seleção" SIZE 53,8 PIXEL ;
			ON CHANGE {|| nCount := 0 ,aEval(aArray,{|x| nCount++, Marca(aArray,nCount,oBrw,@nTotal,oTotal) }),oBrw:Refresh() }
	EndIf

	@ 29,3 LISTBOX oBrw Fields HEADER "",STR0006,STR0007,STR0008,STR0009,STR0010,STR0011,STR0012,STR0014,STR0013;  //"Pedido de Venda # Cliente # Nome do Cliente # Endereço # Bairro # Região # Volume # Peso Bruto # Peso Liquido"
	SIZE aLenGet[1][1], aPosGet[3][1] ON DBLCLICK (If(nOperacao == 3 .Or. nOperacao == 4,Marca(aArray,oBrw:nAt,oBrw,@nTotal,oTotal),.T.) ) PIXEL
	oBrw:SetArray( aArray )

	If !Empty(aArray)
		oBrw:bLine := { || { If(aArray[ oBrw:nAt,1 ],oOk,oNo), aArray[oBrw:nAt,2], aArray[oBrw:nAt,3],;
		                        aArray[oBrw:nAt,4], aArray[oBrw:nAt,5], aArray[oBrw:nAt,6], aArray[oBrw:nAt,7],;
		                        aArray[oBrw:nAt,8], aArray[oBrw:nAt,9], aArray[oBrw:nAt,10], aArray[oBrw:nAt,11]} }
	EndIf

	@ aPosGet[1][1], aPosGet[2][1] SAY STR0024 COLOR CLR_HBLUE SIZE 28, 7 OF oDlg PIXEL //"Valor Total:"
	@ aPosGet[1][1], aPosGet[2][2] MsGet oValtot Var nValtot Picture PesqPict("SC5","C5_VALBRUT") When .F. Size 60,5 PIXEL
	
	@ aPosGet[1][1], aPosGet[2][3] SAY STR0025 COLOR CLR_HBLUE SIZE 28, 7 OF oDlg PIXEL //"Tot. Vols.:"
	@ aPosGet[1][1], aPosGet[2][4] MsGet oTotvol Var nTotvol When .F. Size 60,5 PIXEL
	
	@ aPosGet[1][2], aPosGet[2][1] SAY STR0026 COLOR CLR_HBLUE SIZE 28, 7 OF oDlg PIXEL //"Peso Bruto:"
	@ aPosGet[1][2], aPosGet[2][2] MsGet oPesob Var nPesBrut Picture PesqPict("SC5","C5_PESBRUT") When .F. Size 60,5 PIXEL
	
	@ aPosGet[1][2], aPosGet[2][3] SAY STR0027 COLOR CLR_HBLUE SIZE 28, 7 OF oDlg PIXEL//"Total de PV:"
	@ aPosGet[1][2], aPosGet[2][4] MsGet oTotal Var nTotal When .F. Size 60,5 PIXEL
	
	@ aPosGet[1][1], aPosGet[2][5] SAY STR0028 COLOR CLR_HBLUE SIZE 28, 7 OF oDlg PIXEL //"Transp.:"
	@ aPosGet[1][1], aPosGet[2][6] MsGet oTransp Var cTransp When .F. Size 180,5 PIXEL

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ David - Visualiza pedido
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAdd(aButtons,{STR0015 ,{|| ConsultPed(aArray,oBrw:nAt)},STR0015}) //"Consulta PV"
	AAdd(aButtons,{STR0029 ,{|| ImpPV(aArray,oBrw:nAt)},STR0029}) //"Imprime PV"
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nSavQual:=oBrw:nAT,nOpca:=1,oDlg:End()},{||oDlg:End()},,aButtons)
Else
	Help(2,"VAZIO",STR0022,STR0023)
EndIf

If nOpca == 1 .And. nOperacao == 3 
	Processa({|lEnd| M4M130PROC(aArray)})
ElseIf nOpca == 1 .And. nOperacao == 5
	Processa({|lEnd| M4M130DEL(aArray, cCodRot)})
ElseIf nOpca == 1 .And. nOperacao == 4
	Processa({|lEnd| M4M130ALT(aArray, cCodRot)})
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M130PROC
M4M130PROC
@author Guilherme Spadaccia
@since 16/12/2011
@version 1.0
@Processa as atualizacoes na tabela SZ2 e SC5
/*/
//-------------------------------------------------------------------
Function  M4M130PROC(aArray)
Local nI         := 0
Local cRota      := ""

DbSelectArea("SC5")
DbSetOrder(1)

DbSelectArea("SZ2")
cRota := GetSX8Num("SZ2","Z2_CODROTA")
SZ2->(ConfirmSx8())

For nI := 1 To Len(aArray)
	If aArray[nI][1]
		RecLock("SZ2",.T.)
		SZ2->Z2_FILIAL	:= xFilial("SZ2")
		SZ2->Z2_CODROTA	:= cRota
		SZ2->Z2_PEDVEND	:= aArray[nI][2]
		SZ2->Z2_DATA	:= dDataBase()
		MsUnlock()
		If SC5->( DbSeek(xFilial("SC5")+aArray[nI][2]) )
			RecLock("SC5",.F.)
			SC5->C5_ROTENTR	:= cRota
			MsUnlock()
		EndIf
	EndIf
Next nI

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M130ALT
M4M130ALT
@author Guilherme Spadaccia
@since 16/12/2011
@version 1.0
@Abre a tela para atualização da Rota de Entrega
/*/
//-------------------------------------------------------------------
Function  M4M130ALT(aArray, cCodRot)
Local nI         := 0
Local cPedido    := ""

For nI := 1 To Len(aArray)
	cPedido := aArray[nI][2] 

	If SZ2->( DbSeek(xFilial("SZ2")+cCodRot+cPedido) )
		If !aArray[nI][1]
			RecLock("SZ2",.F.)
			SZ2->( DBDelete() )
			MsUnlock()
			SC5->( DbSetOrder(1) )
			If SC5->( DbSeek(xFilial("SC5")+cPedido) )
				RecLock("SC5",.F.)
				SC5->C5_ROTENTR	:= Space(6) 
				MsUnlock()
			EndIf
		EndIf
	Else
		If aArray[nI][1]
			RecLock("SZ2",.T.)
			SZ2->Z2_FILIAL	:= xFilial("SZ2")
			SZ2->Z2_CODROTA	:= cCodRot
			SZ2->Z2_PEDVEND	:= aArray[nI][2]
			SZ2->Z2_DATA	:= dDataBase()
			MsUnlock()
			SC5->( DbSetOrder(1) )
			If SC5->( DbSeek(xFilial("SC5")+cPedido) )
				RecLock("SC5",.F.)
				SC5->C5_ROTENTR	:= cCodRot
				MsUnlock()
			EndIf
		EndIf
	EndIf
Next nI

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Marca
Marca
@author Guilherme Spadaccia
@since 16/12/2011
@version 1.0
@Faz a selecao do pedido de venda na Listbox e atualiza os campos totalizadores
/*/
//-------------------------------------------------------------------
Static function Marca(aArray,nAt,oBrw,nTotal,oTotal)
Local nI         := 0 
Local lLimpa     := .F.

aArray[nAt,1] := !aArray[nAt,1]

If !Empty(aArray)
	If aArray[nAt,1]
		nTotal   += 1
		nPesBrut += aArray[ nAt,9 ]
		nValtot  += aArray[ nAt,11 ]
		nTotvol  += aArray[ nAt,8 ]
		If Empty(cTransp)
			cTransp := Posicione("SA1",1,aArray[oBrw:nAt,12],"A1_NOME")
		EndIf
	Else
		nTotal   -= 1
		nPesBrut -= aArray[ nAt,9 ]
		nValtot  -= aArray[ nAt,11 ]
		nTotvol  -= aArray[ nAt,8 ]
		If !Empty(cTransp)
			For nI := 1 To Len(aArray)
				If aArray[nI,1]
					lLimpa := .T.
					Exit
				EndIf
			Next nI
			If !lLimpa
				cTransp := ""
			EndIf
		EndIf
		lLimpa := .F.
	EndIf
	oBrw:Refresh() 
	oTotal:Refresh() 
	oPesob:Refresh()
	oValtot:Refresh()
	oTotvol:Refresh()
	oTransp:Refresh()
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M4M130DEL
M4M130DEL
@author Guilherme Spadaccia
@since 16/12/2011
@version 1.0
@Elimina a Rota de Entrega 
/*/
//-------------------------------------------------------------------
Static function M4M130DEL(aArray, cCodRot)
Local nI         := 0

DbSelectArea("SZ2")
DbSeek(xFilial("SZ2")+cCodRot)

DbSelectArea("SC5")
DbSetOrder(7)
DbSeek(xFilial("SC5")+cCodRot)

For nI := 1 To Len(aArray)
	DbSeek(xFilial("SZ2")+cCodRot+aArray[nI][2])
	If SZ2->Z2_CODROTA == cCodRot
		RecLock("SZ2",.F.)
		SZ2->( DBDelete() )
		MsUnlock()
		DbSeek(xFilial("SC5")+cCodRot)
		If SC5->C5_ROTENTR == cCodRot
			RecLock("SC5",.F.)
			SC5->C5_ROTENTR	:= Space(6)
			MsUnlock()
		EndIf
	EndIf
Next nI

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ConsultPed
ConsultPed
@author David Moraes 
@since 16/12/2011
@version 1.0
@Consulta Pedido de Venda 
/*/
//-------------------------------------------------------------------
Static Function ConsultPed(aArray,nAt)
Local aArea := GetArea()
Local oModel

DbSelectArea("SC5")
DbSetOrder(1)
DbSeek(xFilial("SC5")+aArray[nAt][2])

oModel := FWLoadModel("SM4M010")
oModel:SetOperation(MODEL_OPERATION_VIEW)
oModel:activate()		

FWExecView("Visualizar","SM4M010", MODEL_OPERATION_VIEW, , , , , , , , ,oModel)

RestArea( aArea )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} ImpPV
Imprime o Pedido de Venda
@author Guilherme Spadaccia
@since 02/07/2013

@Imprime Pedido de Venda 
/*/
//-------------------------------------------------------------------
Static Function ImpPV(aArray,nAt)
Local nX := 0

//ativa os perguntes do pedido de venda
Pergunte("M4C150",.F.)

SC5->(DbSetOrder(1))
If SC5->(DbSeek(xFilial("SC5")+aArray[nAt][2]))
	//altera os valores dos perguntes 
	mv_par01 := SC5->C5_NUM
	mv_par02 := SC5->C5_NUM
	mv_par03 := SC5->C5_EMISSAO
	mv_par04 := SC5->C5_EMISSAO
	
	SX1->(DbSetOrder(1))
	If SX1->(DbSeek("M4C150"+"01"))
		For nX := 1 To 4
			If nX <= 2
				RecLock("SX1", .F.)
				SX1->X1_CNT01 := SC5->C5_NUM
				MsUnlock()
			Else
				RecLock("SX1", .F.)
				SX1->X1_CNT01 := "'"+cValToChar(SC5->C5_EMISSAO)+"'"
				MsUnlock()
			EndIf
			SX1->(DbSkip())
		Next nX
	EndIf
	
	SM4C150(,,,.T.)
EndIf

//ativa os perguntes da rota de entrega
Pergunte("M4M130",.F.)

Return