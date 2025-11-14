#INCLUDE "TECA880.CH"
#INCLUDE "Protheus.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "MSOle.Ch" 

Static cTab		:= ""
Static aCmpBco	:= {} //Array com os locais de alocação da munição

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TECA880	

Cadastro de Movimentação - TFQ

@author Serviços
@since 20/08/13
@version P11 R9

/*/
//----------------------------------------------------------------------------------------------------------------------
Function TECA880()
Local oBrowse	:= Nil
Local nX		:= 0
Local aCores 		:= {	{ 'TFQ->TFQ_STATUS=="1"' , 'BR_AMARELO', 	STR0002 },; 	//"Agendada"
							{ 'TFQ->TFQ_STATUS=="2"' , 'BR_VERDE', 	STR0003},;	//"Efetivada"
							{ 'TFQ->TFQ_STATUS=="3"' , 'BR_VERMELHO', STR0004}}		//"Cancelada"

Private aRotina	:= MenuDef()
Private cCadastro	:= STR0001 //"Movimentação"
 
oBrowse := FWMBrowse():New()
oBrowse:SetAlias('TFQ')

// Adiciona as legendas.
For nX := 1 To Len(aCores)
	oBrowse:AddLegend(aCores[nX][1],aCores[nX][2],aCores[nX][3]) 
Next nX   

oBrowse:SetDescription(STR0001) //"Movimentação"
oBrowse:Activate()

Return

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Definição do MenuDef

@author Serviços
@since 20/08/13
@version P11 R9

@return ExpO:aRotina
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function MenuDef()

LOCAL aRotina:= FWMVCMenu( "TECA880" )

aAdd( aRotina, { STR0005, 'MSDOCUMENT', 0, 7, 0, NIL } ) //"Bco. Conhecimento"

Return aRotina

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definição do Model 

@author Serviços
@since 20/08/13
@version P11 R9

@return ExpO:oModel
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function ModelDef()

Local oModel
Local oStruTFQ	:= FWFormStruct(1,'TFQ')     //Tabela cadastral
Local oStruTFR  	:= FWFormStruct(1,'TFR')		//Tabela de Funcionarios da ocorrencia	
Local aAux			:= {}
Local aAux1		:= {}
Local aAux2		:= {}
Local aAux3		:= {}
Local aAux4		:= {}

Local bPosValidacao	:= {|oModel|At880PosValid(oModel)}
Local bCommit			:= {|oModel|At880Commit(oModel)}
Local bActivate		:= {|oModel|At880Active(oModel)}
Local bPosTRF			:= {|oModel|At880PosTRF(oModel)}

//Criação de Gatilhos para os campos virtuais
aAux := FwStruTrigger("TFQ_ITARMA","TFQ_DITEM","At880DscArma()",.F.,Nil,Nil,Nil)
oStruTFQ:AddTrigger(aAux[1],aAux[2],aAux[3],aAux[4]) 

aAux1 := FwStruTrigger("TFQ_DESTIN","TFQ_DDESTI","At880Dest()",.F.,Nil,Nil,Nil)
oStruTFQ:AddTrigger(aAux1[1],aAux1[2],aAux1[3],aAux1[4])

aAux2 := FwStruTrigger("TFQ_RESTRA","TFQ_DRESP","At880Resp()",.F.,Nil,Nil,Nil)
oStruTFQ:AddTrigger(aAux2[1],aAux2[2],aAux2[3],aAux2[4])

aAux3 := FwStruTrigger("TFR_CODTEC","TFR_NOMTEC","At880Atend()",.F.,Nil,Nil,Nil)
oStruTFR:AddTrigger(aAux3[1],aAux3[2],aAux3[3],aAux3[4])

aAux4 := FwStruTrigger("TFQ_ORIMUN","TFQ_DSCMUN","At880LocMun()",.F.,Nil,Nil,Nil)
oStruTFQ:AddTrigger(aAux4[1],aAux4[2],aAux4[3],aAux4[4])

//Instancia o cadastro de Ocorrencia
oModel := MPFormModel():New('TECA880',/*bPreValidacao*/,/*bPosValidacao*/,bCommit,/*bCancel*/)

//Instancia o cabeçalho da ocorrencia
oModel:AddFields('TFQMASTER',/*cOwner*/,oStruTFQ,/*bPreValidacao*/,bPosValidacao,/*bCarga*/,/*bFieldAbp*/)

//Instancia o Grid para cadastro de ocorrencia
oModel:AddGrid("TFRFUNC","TFQMASTER",oStruTFR,/*bLinePre*/,/*bLinePost*/,/*bPreValidacao*/,bPosTRF,/*bLoadPrd*/)

//Realiza o relacionamento entre o cabeçalho e os grids Funcionario/Pessoas
oModel:SetRelation("TFRFUNC",{{"TFR_FILIAL","xFilial('TFR')"},{"TFR_CODMOV","TFQ_CODIGO"}},TFR->( IndexKey(1)))  

oModel:SetPrimaryKey( {} )

//Configura o Grid para não duplicar a linha do Grid
oModel:GetModel("TFRFUNC"):SetUniqueLine({"TFR_CODTEC"})

//Valida o Model para Ativa-lo
oModel:SetVldActivate(bActivate)

Return(oModel)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definição da View 

@author Serviços
@since 20/08/13
@version P11 R9

@return ExpO:oView
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function ViewDef()

Local oView
Local oModel   	:= FWLoadModel('TECA880')
Local oStruTFQ	:= FWFormStruct(2,'TFQ')     //Tabela cadastral
Local oStruTFR  	:= FWFormStruct(2,'TFR')		//Tabela de Funcionarios da ocorrencia	

oView:= FWFormView():New()
oView:SetModel(oModel)

oView:AddUserButton(STR0005, 'CLIPS',{|oView|MsDocument('TFQ',TFQ->(RECNO()),oModel:GetOperation() )}) //"Bco. Conhecimento"

//Adiciona o Link para Emissão da Guia
oView:AddUserButton(STR0048,"",{|oView|At880Guia(oModel)},,,) //Guia de Trafego

oStruTFQ:RemoveField("TFQ_ULTSTA")
oStruTFQ:RemoveField("TFQ_ENTIDA")
oStruTFR:RemoveField("TFR_CODMOV")

oView:AddField('VIEW_CAB',oStruTFQ,'TFQMASTER')
oView:AddGrid("VIEW_GRID_TFR",oStruTFR,"TFRFUNC")

oView:CreateHorizontalBox('SUPERIOR',70)
oView:CreateHorizontalBox('INFERIOR',30)

oView:SetOwnerView( 'VIEW_CAB', 'SUPERIOR' )		
oView:SetOwnerView( 'VIEW_GRID_TFR', 'INFERIOR' ) 

oView:AddIncrementField( 'VIEW_GRID_TFR', 'TFR_ITEM' )

oView:SetCloseOnOk({|| .T.} )


Return(oView)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880Active

Verifica se o Status da Movimentação está Efetivada ou cancelada e não permite a sua edição
@author Serviços
@since 17/10/13
@version P11 R9

@return lRet, Retorna .T. se houve sucesso
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At880Active(oModel)
Local nOperation 	:= oModel:GetOperation()
Local lRet			:= .T.

If (nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE) .And. TFQ->TFQ_STATUS <> "1"
	Help( ,, "At880Active",, STR0007, 1, 0 )//"Movimentação",'Não é permitido alterar a Movimentação Efetivada ou Cancelada.'
	lRet := .F.
EndIf

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880PosValid

Pos-Validação do cadastro de Movimentação
@author Serviços
@since 28/08/13
@version P11 R9

@return lRet, Retorna .T. se houve sucesso
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At880PosValid(oModel)
Local lRet	:= .T.
Local nOperation 	:= oModel:GetOperation()

//Verifico se já existe um agendamento para o armamento selecionado
If FwFldGet("TFQ_ITMOV") <> "3" .AND. nOperation == MODEL_OPERATION_INSERT .And. !At880Agend()
	Help( ,, "At880PosValid",, STR0009, 1, 0 )//'Alocação','Já existe um agendamento para esse armamento'
	lRet := .F.	
EndIf

//Verifica se há alocação
If lRet .And. !At880VldAloc()
	Help( ,, "At880PosValid",, STR0010, 1, 0 )//'Alocação','Não há alocação para esse armamento, selecione outro'
	lRet := .F.
EndIf

If lRet .AND. FwFldGet("TFQ_ITMOV") <> "3"
	//Verifica o Status das armas dependendo do motivo
	lRet := At880VldStat()
ElseIf lRet .AND. FwFldGet("TFQ_ITMOV") == "3" 
	//Verifica se a quantidade e o local de origem foram informados
	lRet := At880VldMun()	
	If lRet
		//Verifica o Saldo informado
		lRet := At880VldSaldo()
	EndIf	
EndIf

If lRet	
	//Verifica se foi preenchido o Numero da Guia
	lRet := At880VldGuia(oModel)	
EndIf

If lRet
	//Verifica se o local escolhido como destino é o mesmo da origem
	lRet := At880VldLoc()
EndIf

If lRet
	//Verifica as datas de Retorno e da movimentação
	lRet := At880Status()
EndIf

If lRet .AND. FwFldGet("TFQ_ITMOV") <> "3"
	//Verifica se a arma selecionada possui manutenção em aberto
	lRet := At880MntAbe()
EndIf

If lRet .And. FwFldGet("TFQ_MOTIVO") == "2"
	//Verifica se os campos referente a manutenção estão preenchidos
	lRet := At880MntCmp()
EndIf
	
Return( lRet )

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880PosTRF

Pos-Validação do cadastro de Movimentação - Grid Reponsaveis
@author Serviços
@since 28/08/13
@version P11 R9

@return lRet, Retorna .T. se houve sucesso
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At880PosTRF(oModel)
Local nOperation	:= oModel:GetOperation()
Local lRet			:= .T.
Local nI			:= 0
Local aArea		:= GetArea()

For nI := 1 to oModel:Length()
	oModel:GoLine(nI)
	//Verifica se o campo CNV está preenchido
	If (oModel:IsUpdated() .Or. oModel:IsInserted())
		DbSelectArea("AA1")
		AA1->(DbSetOrder(1))
		
		If AA1->(DbSeek(xFilial("AA1") + FwFldGet("TFR_CODTEC")))
			If Empty(AA1->AA1_CNV)
				Help( ,, "At880PosTRF",, STR0058 + cValToChar(nI) + STR0059, 1, 0 )//"O Atendente selecionado na linha: "##" não está com a CNV preenchida"
				lRet:= .F.	
			EndIf
		EndIf
	EndIf
	
Next nI

RestArea(aArea)

Return(lRet)
//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880Commit

Realiza a gravação da movimentação e alteração de Status dos armamentos
@author Serviços
@since 28/08/13
@version P11 R9

@return lRet, Retorna .T. se houve sucesso
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At880Commit(oModel)
Local lRet 		:= .T.
Local nOperation 	:= oModel:GetOperation()
Local lProtocolo	:= FindFunction("U_Tec880EXE")	//Verifica se o Rdmake de impressão do Protocolo existe
	
If nOperation == MODEL_OPERATION_INSERT .Or. nOperation == MODEL_OPERATION_UPDATE
	
	Do Case
		Case FwFldGet("TFQ_MOTIVO") == "1"  .Or. FwFldGet("TFQ_MOTIVO") == "4" //Implantação ou Reforço
				
				//Verifica se os campos de manutenção estão preenchidos, senão realiza a sua limpeza
				If !Empty(FwFldGet("TFQ_CDRESP")) .Or. !Empty(FwFldGet("TFQ_TPMNT")) .Or. ;
					!Empty(FwFldGet("TFQ_MOTMNT")) 
						At880MntClean()
				EndIf
				
				If FwFldGet("TFQ_ITMOV") == "1" //Arma
					If FwFldGet("TFQ_STATUS") == "2"
						//Altera o Status da Arma para Implantada
						At880SitArma()	
					EndIf		
				ElseIf FwFldGet("TFQ_ITMOV") == "2" //Colete
					If FwFldGet("TFQ_STATUS") == "2"
						//Altera o Status da Arma para Implantada
						At880SitArma()	
					EndIf			
				ElseIf FwFldGet("TFQ_ITMOV") == "3" //Munição
					If FwFldGet("TFQ_STATUS") <> "3" 
						//Altera o Saldo da Munição
						At880IncTFP()	
					EndIf
				EndIf
				
		Case FwFldGet("TFQ_MOTIVO") == "2" //Manutenção
			
			If FwFldGet("TFQ_ITMOV") == "1" .Or. FwFldGet("TFQ_ITMOV") == "2" //Armas ou Colete
				If FwFldGet("TFQ_MOTIVO") == "2" .AND. FwFldGet("TFQ_STATUS") == "2"
					
					//Altera o Status da Arma para Ativa
					At880SitArma()
					
					//Gera o registro de manutenção
					At880IncManut(FwFldGet("TFQ_ITMOV"))
						
				EndIf
			Else
				
				//Atualiza o Saldo do Local indicado para manutenção
				At880IncTFP()
				
				//Gera o registro de manutenção
				At880IncManut(FwFldGet("TFQ_ITMOV"))					
				
			EndIf
		
		Case FwFldGet("TFQ_MOTIVO") == "3" //Descarte
			
			If FwFldGet("TFQ_ITMOV") == "1" .Or. FwFldGet("TFQ_ITMOV") == "2" //Armas ou Colete
				If FwFldGet("TFQ_MOTIVO") == "3" .AND. FwFldGet("TFQ_STATUS") == "2"
					//Altera o Status da Arma para Descartada
					At880SitArma()							
				EndIf
			Else
				//Atualiza o Saldo do Local e cria o saldo para Descarte
				At880IncTFP()
			EndIf
									
	EndCase
		
EndIf

If lProtocolo
	//Quando a Movimentação for efetivada é realizado a impressão sem perguntar ao usuario
	If FwFldGet("TFQ_STATUS") == "2" .And. FwFldGet("TFQ_ENTDES") == "1"
		Tec880ImpProt(FwFldGet("TFQ_CODIGO"),FwFldGet("TFQ_ITMOV"),FwFldGet("TFQ_ITARMA"),FwFldGet("TFQ_DRESP"),FwFldGet("TFQ_QTDMUN"),FwFldGet("TFQ_DDESTI"))
	ElseIf FwFldGet("TFQ_STATUS") == "1"
		//Imprime o Protocolo
		If MsgYesNo(STR0011)//"Deseja Imprimir o Protocolo de Entrega?"
			Tec880ImpProt(FwFldGet("TFQ_CODIGO"),FwFldGet("TFQ_ITMOV"),FwFldGet("TFQ_ITARMA"),FwFldGet("TFQ_DRESP"),FwFldGet("TFQ_QTDMUN"),FwFldGet("TFQ_DDESTI"))
		EndIf
	EndIf
EndIf

FWModelActive( oModel )
FWFormCommit( oModel )	

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FA880F3

Chama a Consulta Padrão conforme o que foi selecionado no campo TFQ_ITMOV
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function FA880F3()

Local oModel		:= FwModelActive()
Local oModelTFQ 	:= oModel:GetModel('TFQMASTER')

Local lRet			:= .T.
Local aArea		:= GetArea()
Local cTpArma		:= oModelTFQ:GetValue("TFQ_ITMOV") 

SaveInter()

Do Case
	Case cTpArma == "1"
		lRet := Conpad1( NIL,NIL,NIL,"TE0")
		
	Case cTpArma == "2"
		lRet := ConPad1(Nil,Nil,Nil,"TE1")
		
	Case cTpArma == "3"
		lRet := ConPad1(Nil,Nil,Nil,"TE2")
									
EndCase

RestInter()

RestArea(aArea)

Return (lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880RetArma

Retorna a variavel da memoria do model, para a consulta especifica
@sample 	At780RetArma() 
@since		11/09/2013
@version P11 R9
     
@return 	cCodigo, CHARACTER, codigo do Armamento.
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880RetArma()
Local cCodigo	:= ""		

Do Case
	Case FwFldGet("TFQ_ITMOV") == "1
	
		cCodigo := TE0->TE0_COD

	Case FwFldGet("TFQ_ITMOV") == "2"
	
		cCodigo := TE1->TE1_CODCOL
		
	Case FwFldGet("TFQ_ITMOV") == "3"
	
		cCodigo := TE2->TE2_CODMUN
		
EndCase

Return(cCodigo)
//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880DescPro

Realiza o preenchimento da descrição do Armamento
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880DscArma()
Local cDesc		:= ""
Local cLocal		:= ""
Local cDscLocal	:= ""
Local aArea		:= GetArea()
Local cArma		:= ""

Do Case
 	Case FwFldGet("TFQ_ITMOV") == "1"
		
		DbSelectArea("TE0")
		TE0->(DbSetOrder(1))
		
		If TE0->(DbSeek(xFilial("TE0") + FwFldGet("TFQ_ITARMA")))		
			cArma := TE0->TE0_CODPRO
			cDesc := Posicione("SB1",1,xFilial("SB1") + cArma,"SB1->B1_DESC")
			cLocal		:= TE0->TE0_LOCAL
			cDscLocal	:= TE0->TE0_CLIDES
			
			
			//Atribiu o valor para os campos de origem
			At880DscOrigem(cLocal,cDscLocal)
			
	 	EndIf
	 
	 Case FwFldGet("TFQ_ITMOV") == "2"
		
		DbSelectArea("TE1")
		TE1->(DbSetOrder(1))
		
		If TE1->(DbSeek(xFilial("TE1") + FwFldGet("TFQ_ITARMA")))		
			cArma := TE1->TE1_CODPRO
			cDesc := Posicione("SB1",1,xFilial("SB1") + cArma,"SB1->B1_DESC")
			cLocal		:= TE1->TE1_LOCAL
			cDscLocal	:= TE1->TE1_CLIDES
			
			//Atribiu o valor para os campos de origem
			At880DscOrigem(cLocal,cDscLocal)
	 	EndIf
	
	Case FwFldGet("TFQ_ITMOV") == "3"
		
		DbSelectArea("TE2")
		TE2->(DbSetOrder(1))
		
		If TE2->(DbSeek(xFilial("TE2") + FwFldGet("TFQ_ITARMA")))		
			cArma := TE2->TE2_CODPRO
			cDesc := Posicione("SB1",1,xFilial("SB1") + cArma,"SB1->B1_DESC")
			cLote		:= TE2->TE2_LOTE
			
			//Atribiu o valor para o campo de Lote
			At880DscOrigem(Nil,Nil,cLote)
	 	EndIf		
EndCase

RestArea(aArea)

Return(cDesc)
//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880DscOrigem

Seta os valores para os campos de Origem e descrição da Origem
@author Serviços
@since 28/08/13
@version P11 R9

@return lRet, Retorna .T. se houve sucesso
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At880DscOrigem(cLocal,cDesc,cLote)
Local oModel	:= FWModelActive()

Default cLocal	:= ""
Default cDesc		:= ""
Default cLote		:= ""

If !Empty(cLocal)
	oModel:SetValue("TFQMASTER","TFQ_ORIGEM", cLocal)
EndIf

If !Empty(cDesc)
	oModel:SetValue("TFQMASTER","TFQ_DSCLOC", cDesc)	
EndIf

If !Empty(cLote)
	oModel:SetValue("TFQMASTER","TFQ_LOTE", cLote)
EndIf

Return(.T.)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880Agend

Verifica se a arma escolhida possui Movimentação Agendada
@author Serviços
@since 28/08/13
@version P11 R9

@return lRet, Retorna .T. se houve sucesso
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At880Agend()
Local lRet		:= .T.
Local aArea	:= GetArea()

DbSelectArea("TFQ")
TFQ->(DbSetOrder(2))

If TFQ->(DbSeek(xFilial("TFQ") + FwFldGet("TFQ_ITMOV") + FwFldGet("TFQ_ITARMA")  + "1" ))
	lRet := .F.
EndIf

RestArea(aArea)

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880VldAloc

Verifica se a arma escolhida possui alocação
@author Serviços
@since 28/08/13
@version P11 R9

@return lRet, Retorna .T. se houve sucesso
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At880VldAloc()
Local lRet		:= .T.
Local aArea	:= GetArea()	

Do Case
	Case FwFldGet("TFQ_ITMOV") == "1"
		DbSelectArea("TE0")
		TE0->(DbSetOrder(1))
				
		If TE0->(DbSeek(xFilial("TE0") + FwFldGet("TFQ_ITARMA")))		
			If Empty(TE0->TE0_LOCAL)
				lRet := .F.
			EndIf
		EndIf
	Case FwFldGet("TFQ_ITMOV") == "2"
		DbSelectArea("TE1")
		TE1->(DbSetOrder(1))
				
		If TE1->(DbSeek(xFilial("TE1") + FwFldGet("TFQ_ITARMA")))		
			If Empty(TE1->TE1_LOCAL)
				lRet := .F.
			EndIf
		EndIf
	Case FwFldGet("TFQ_ITMOV") == "3"
		DbSelectArea("TE2")
		TE2->(DbSetOrder(1))
				
		If TE2->(DbSeek(xFilial("TE2") + FwFldGet("TFQ_ITARMA")))		
			If Empty(TE2->TE2_LOCAL)
				lRet := .F.
			EndIf
		EndIf	
EndCase

RestArea(aArea)
	 
Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880VldGuia

Verifica se o Numero da Guia ou a justificativa foram preenchidas
@author Serviços
@since 28/08/13
@version P11 R9

@return lRet, Retorna .T. se houve sucesso
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At880VldGuia(oModel)
Local lRet	:= .T.

If FwFldGet("TFQ_GUIA") == "1" //Sim	
	//Verifica se o campo Numero da Guia está preenchido
	If Empty(FwFldGet("TFQ_NGUIA"))
		Help( ,, "At880VldGuia",, STR0012, 1, 0 ) //'Alocação','Preencha o Numero da Guia'
		lRet	:= .F.
	EndIf
ElseIf FwFldGet("TFQ_GUIA") == "2" //Não
		//Verifica se o campo Numero da Guia está preenchido
	If Empty(FwFldGet("TFQ_JUSTIF"))
		Help( ,, "At880VldGuia",, STR0013, 1, 0 ) //'Alocação','Preencha a Justificativa'
		lRet	:= .F.
	EndIf
EndIf
	
//Limpa os campos de guia e justificativa, dependendo do selecionado
If FwFldGet("TFQ_GUIA") == "1"
	If !Empty(FwFldGet("TFQ_JUSTIF"))
		oModel		:= FwModelActive()
		oModel:LoadValue("TFQMASTER","TFQ_JUSTIF", "")
	EndIf 
ElseIf FwFldGet("TFQ_GUIA") == "2"
	If !Empty(FwFldGet("TFQ_NGUIA"))
		oModel		:= FwModelActive()
		oModel:LoadValue("TFQMASTER","TFQ_NGUIA", "")
	EndIf	
EndIf
		
Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880VldStat

Verifica o Status da Arma ou Colete e verifica se é possivel a sua movimentação
@author Serviços
@since 28/08/13
@version P11 R9

@return lRet, Retorna .T. se houve sucesso
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At880VldStat()
Local lRet		:= .F.
Local aArea	:= GetArea()

Do Case
	Case FwFldGet("TFQ_ITMOV") == "1"
		DbSelectArea("TE0")
		TE0->(DbSetOrder(1))
				
		If TE0->(DbSeek(xFilial("TE0") + FwFldGet("TFQ_ITARMA")))
			//Verifica o tipo do motivo e verifica o Status		
			If FwFldGet("TFQ_MOTIVO") == "1" .Or. FwFldGet("TFQ_MOTIVO") == "2" .Or. FwFldGet("TFQ_MOTIVO") == "4"
				If TE0->TE0_SITUA == "1" .Or. TE0->TE0_SITUA == "2" .Or. TE0->TE0_SITUA == "8"
					lRet := .T.
				EndIf
			ElseIf FwFldGet("TFQ_MOTIVO") == "3"
				If TE0->TE0_SITUA == "1" .Or. TE0->TE0_SITUA == "2" .Or. TE0->TE0_SITUA == "8" .Or. TE0->TE0_SITUA == "9"
					lRet := .T.
				EndIf
			EndIf
			
			If !lRet
				Help( ,, "At880VldStat",, STR0014, 1, 0 ) //'Alocação','O Status do Armamento não permite movimentação!'
			EndIf
		EndIf
	Case FwFldGet("TFQ_ITMOV") == "2"
		DbSelectArea("TE1")
		TE1->(DbSetOrder(1))
				
		If TE1->(DbSeek(xFilial("TE1") + FwFldGet("TFQ_ITARMA")))
			//Verifica o tipo do motivo e verifica o Status		
			If FwFldGet("TFQ_MOTIVO") == "1" .Or. FwFldGet("TFQ_ITMOV") == "2" .Or. FwFldGet("TFQ_ITMOV") == "4"
				If TE1->TE1_SITUA == "1" .Or. TE1->TE1_SITUA == "2" .Or. TE1->TE1_SITUA == "8"
					lRet := .T.
				EndIf
			ElseIf FwFldGet("TFQ_MOTIVO") == "3"
				If TE1->TE1_SITUA == "1" .Or. TE1->TE1_SITUA == "2" .Or. TE1->TE1_SITUA == "8" .Or. TE1->TE1_SITUA == "9"
					lRet := .T.
				EndIf
			EndIf
			
			If !lRet
				Help( ,, "At880VldStat",, STR0014, 1, 0 )//'Alocação','O Status do Armamento não permite movimentação!'
			EndIf
		EndIf
		
EndCase

RestArea(aArea)

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880VldMun

Verifica se o campo de quantidade e origem foram preenchidos
@author Serviços
@since 28/08/13
@version P11 R9

@return lRet, Retorna .T. se houve sucesso
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At880VldMun()
Local lRet		:= .T.

If Empty(FwFldGet("TFQ_ORIMUN"))
	Help( ,, "At880VldMun",, STR0016, 1, 0 )//'Origem','É Necessario informar o Local de Origem da Munição'
	lRet := .F.	
EndIf

If lRet .And. FwFldGet("TFQ_QTDMUN") == 0
	Help( ,, "At880VldMun",, STR0017, 1, 0 )//'Origem','É Necessario informar a quantidade de munições para a Movimentação'
	lRet := .F.
EndIf

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880VldSaldo

Verifica o Saldo do local de origem informado
@author Serviços
@since 28/08/13
@version P11 R9

@return lRet, Retorna .T. se houve sucesso
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At880VldSaldo()
Local lRet			:= .T.
Local aArea		:= GetArea()


If FwFldGet("TFQ_ENTORI") == "1"
	//Atualiza o Saldo do Local Interno Selecionada para a Movimentação
	DbSelectArea("TFP")
	TFP->(DbSetOrder(2))
Else
	//Atualiza o Saldo do Local de Alocação Selecionada para a Movimentação
	DbSelectArea("TFP")
	TFP->(DbSetOrder(4))
EndIf

//Verifica se a quantidade informada é maior que o saldo	
If TE2->(DbSeek(xFilial("TE2") + FwFldGet("TFQ_ITARMA")))	
	If TFP->(DbSeek(xFilial("TFP") + FwFldGet("TFQ_ENTORI") + FwFldGet("TFQ_ORIMUN") + TE2->TE2_LOTE))
		If TFP->TFP_SALDO < FwFldGet("TFQ_QTDMUN")
			Help( ,, "At880VldSaldo",, STR0018, 1, 0 )//'Alocação','A quantidade informada é maior do que está alocado!'
			lRet := .F.
		EndIf
	EndIf
EndIf

RestArea(aArea)			

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AtVldLocMun

Valida se o local informado realmente existe para a munição informada
@sample AtVldLocMun(cCodigo) 
@author Serviços
@since 28/08/13
@version P11 R9
@Param cCodigo, Codigo do Local informado no campo TFQ_ORIMUN

@return lRet, Retorna .T. se houve sucesso
/*/
//--------------------------------------------------------------------------------------------------------------------
Function AtVldLocMun(cCodigo)
Local lRet		:= .T.
Local nY		:= 0	
Local oModel	:= Nil
Local aArea	:= GetArea()

aCmpBco := At880QryLoc()
	
If FwFldGet("TFQ_ENTORI") == "1"
		//Faz a Busca para Locais Internos
	nY := aScan(aCmpBco,{|x| AllTrim(x[3]) == Alltrim(cCodigo)})
		
	If nY == 0
		Help( ,, "AtVldLocMun",, STR0020, 1, 0 )//"Codigo",'O codigo informado não está relacionado'
		lRet := .F.
	EndIf
Else
		//Faz a Busca para Locais de Atendimento
	nY := aScan(aCmpBco,{|x| AllTrim(x[4]) == Alltrim(cCodigo)})
		
	If nY == 0
		Help( ,, "AtVldLocMun",, STR0020, 1, 0 )//"Codigo",'O codigo informado não está relacionado'
		lRet := .F.
	EndIf
		
EndIf

RestArea(aArea)

Return(lRet)
//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880VldLoc

Verifica se o local de destino não é igual ao de origem
@author Serviços
@since 28/08/13
@version P11 R9

@return lRet, Retorna .T. se houve sucesso
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880VldLoc()
Local lRet 	:= .T.
Local aArea	:= GetArea()

Do Case
	Case FwFldGet("TFQ_ITMOV") == "1"
		DbSelectArea("TE0")
		TE0->(DbSetOrder(1))
				
		If TE0->(DbSeek(xFilial("TE0") + FwFldGet("TFQ_ITARMA")))
			If TE0->TE0_ENTIDA == "TER" .And. FwFldGet("TFQ_ENTDES") == "2"
				
				DbSelectArea("TER")
				TER->(DbSetOrder(1))
				
				If TER->(DbSeek(xFilial("TER") + FwFldGet("TFQ_DESTIN")))
					If Alltrim(FwFldGet("TFQ_DESTIN")) == Alltrim(FwFldGet("TFQ_ORIGEM"))
						Help( ,, "At880VldLoc",, STR0021, 1, 0 )//'Alocação','Local de Origem é o mesmo de destino'
						lRet := .F.
					EndIf	
				EndIf
			ElseIf TE0->TE0_ENTIDA == "ABS" .And. FwFldGet("TFQ_ENTDES") == "1"
				
				DbSelectArea("ABS")
				ABS->(DbSetOrder(1))
				
				If ABS->(DbSeek(xFilial("ABS") + FwFldGet("TFQ_DESTIN")))
					If Alltrim(FwFldGet("TFQ_DESTIN")) == Alltrim(FwFldGet("TFQ_ORIGEM"))
						Help( ,, "At880VldLoc",, STR0021, 1, 0 )//'Alocação','Local de Origem é o mesmo de destino'
						lRet := .F.
					EndIf	
				EndIf	
			EndIf
		EndIf
	Case FwFldGet("TFQ_ITMOV") == "2"
		DbSelectArea("TE1")
		TE1->(DbSetOrder(1))
				
		If TE1->(DbSeek(xFilial("TE1") + FwFldGet("TFQ_ITARMA")))
			If TE1->TE1_ENTIDA == "TER" .And. FwFldGet("TFQ_ENTDES") == "2"
				
				DbSelectArea("TER")
				TER->(DbSetOrder(1))
				
				If TER->(DbSeek(xFilial("TER") + FwFldGet("TFQ_DESTIN")))
					If Alltrim(FwFldGet("TFQ_DESTIN")) == Alltrim(FwFldGet("TFQ_ORIGEM"))
						Help( ,, "At880VldLoc",, STR0021, 1, 0 )//'Alocação','Local de Origem é o mesmo de destino'
						lRet := .F.
					EndIf	
				EndIf
			ElseIf TE1->TE1_ENTIDA == "ABS" .And. FwFldGet("TFQ_ENTIDA") == "1"
				
				DbSelectArea("ABS")
				ABS->(DbSetOrder(1))
				
				If ABS->(DbSeek(xFilial("ABS") + FwFldGet("TFQ_DESTIN")))
					If Alltrim(FwFldGet("TFQ_DESTIN")) == Alltrim(FwFldGet("TFQ_ORIGEM"))
						Help( ,, "At880VldLoc",, STR0021, 1, 0 )//'Alocação','Local de Origem é o mesmo de destino'
						lRet := .F.
					EndIf	
				EndIf	
			EndIf
		EndIf
		
		
	Case FwFldGet("TFQ_ITMOV") == "3"
		
		If FwFldGet("TFQ_ENTORI") == "1" .AND. FwFldGet("TFQ_ENTDES") == "2"
				
				DbSelectArea("TER")
				TER->(DbSetOrder(1))
				
				If TER->(DbSeek(xFilial("TER") + FwFldGet("TFQ_DESTIN")))
					If Alltrim(FwFldGet("TFQ_DESTIN")) == Alltrim(FwFldGet("TFQ_ORIMUN"))
						Help( ,, "At880VldLoc",, STR0021, 1, 0 )//'Alocação','Local de Origem é o mesmo de destino'
						lRet := .F.
					EndIf	
				EndIf
		ElseIf FwFldGet("TFQ_ENTORI") == "2" .AND. FwFldGet("TFQ_ENTDES") == "1"
			DbSelectArea("ABS")
			ABS->(DbSetOrder(1))
				
			If ABS->(DbSeek(xFilial("ABS") + FwFldGet("TFQ_DESTIN")))
				If Alltrim(FwFldGet("TFQ_DESTIN")) == Alltrim(FwFldGet("TFQ_ORIMUN"))
					Help( ,, "At880VldLoc",, STR0021, 1, 0 )//'Alocação','Local de Origem é o mesmo de destino'
					lRet := .F.
				EndIf	
			EndIf		
		EndIf
		
EndCase

RestArea(aArea)


Return(lRet)
//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880VldCons

Validação do campo de codigo das Armas conforme o que foi selecionado no campo TEU_TPARMA
@sample 	At780VldCons() 
@since		11/09/2013 
@version P11 R9
     
@return 	lRet, Retorno do ExistCPO de acordo com o que foi selecionado no campo TEU_TPARMA
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880VldCons()
Local lRet	:= .F.

Do Case
	Case FwFldGet("TFQ_ITMOV") == "1
	
		lRet := ExistCpo("TE0")

	Case FwFldGet("TFQ_ITMOV") == "2"
	
		lRet := ExistCpo("TE1")
		
	Case FwFldGet("TFQ_ITMOV") == "3"
	
		lRet := ExistCpo("TE2")
	
EndCase

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FA880ENT

Chama a Consulta Padrão conforme o que foi selecionado no campo TFQ_ENTDES
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function FA880ENT()

Local oModel		:= FwModelActive()
Local oModelTFQ 	:= oModel:GetModel('TFQMASTER')

Local lRet			:= .T.
Local aArea		:= GetArea()
Local cTpArma		:= oModelTFQ:GetValue("TFQ_ENTDES") 

SaveInter()

Do Case
	Case cTpArma == "1"
		lRet := Conpad1( NIL,NIL,NIL,"ABS")
		
	Case cTpArma == "2"
		lRet := ConPad1(Nil,Nil,Nil,"TER")
								
EndCase

RestInter()

RestArea(aArea)

Return (lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880RetEnt

Retorna a variavel da memoria do model, para a consulta especifica
@sample 	At880RetEnt() 
@since		11/09/2013
@version P11 R9
     
@return 	cCodigo, CHARACTER, codigo do Armamento.
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880RetEnt()
Local cCodigo	:= ""		

Do Case
	Case FwFldGet("TFQ_ENTDES") == "1
	
		cCodigo := ABS->ABS_LOCAL

	Case FwFldGet("TFQ_ENTDES") == "2"
	
		cCodigo := TER->TER_CODIGO
		
EndCase

Return(cCodigo)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880Dest

Realiza o preenchimento da descrição do Armamento
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880Dest()
Local cDesc		:= ""
Local aArea		:= GetArea()

Do Case
 	Case FwFldGet("TFQ_ENTDES") == "1"
		
		cDesc := Alltrim(Posicione("ABS",1,xFilial("ABS")+FwFldGet("TFQ_DESTIN"),"ABS_DESCRI"))
	 
	 Case FwFldGet("TFQ_ENTDES") == "2"
		
		cDesc := Alltrim(Posicione("TER",1,xFilial("TER")+FwFldGet("TFQ_DESTIN"),"TER_DESCRI"))

EndCase

RestArea(aArea)

Return(cDesc)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880VldEnt

Validação do campo de codigo de destino
@sample 	At780VldEnt() 
@since		11/09/2013 
@version P11 R9
     
@return 	lRet, Retorno do ExistCPO de acordo com o que foi selecionado no campo TEU_TPARMA
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880VldEnt()
Local lRet	:= .F.

Do Case
	Case FwFldGet("TFQ_ENTDES") == "1"
	
		lRet := ExistCpo("ABS")

	Case FwFldGet("TFQ_ENTDES") == "2"
	
		lRet := ExistCpo("TER")
	
EndCase

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880Resp

Realiza o preenchimento da descrição do Responsavel
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880Resp()
Local cDesc		:= ""
Local aArea		:= GetArea()

cDesc := Alltrim(Posicione("AA1",1,xFilial("AA1")+FwFldGet("TFQ_RESTRA"),"AA1_NOMTEC"))

RestArea(aArea)

Return(cDesc)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880Atend

Realiza o preenchimento do nome e dados do atendente responsavel pelo armamento
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880Atend()
Local cDesc		:= ""
Local aArea		:= GetArea()
Local oModel		:= Nil

DbSelectArea("AA1")
AA1->(DbSetOrder(1))

If AA1->(DbSeek(xFilial("AA1")+FwFldGet("TFR_CODTEC")))
	oModel := FWModelActive()

	oModel:setValue("TFRFUNC","TFR_FUNCAO"	,AA1->AA1_FUNCAO)
	oModel:setValue("TFRFUNC","TFR_CDFUNC"	,AA1->AA1_CDFUNC)
	oModel:setValue("TFRFUNC","TFR_TURNO"	,AA1->AA1_TURNO)

	cDesc := AA1->AA1_NOMTEC
	
EndIf

RestArea(aArea)

Return(cDesc)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880IniArma 

Realiza a Inicialização padrão do armamento
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpC:Retorna a descrição da Arma
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880IniArma(cItem,cArma)
Local cDesc		:= ""
Local aArea		:= GetArea()
Local cProd		:= ""

Default cItem		:= ""
Default cArma		:= ""

If !INCLUI .And. !Empty(cItem) .And. !Empty(cArma)

	Do Case
		Case cItem == "1
			cProd := Posicione("TE0",1,xFilial("TE0") + cArma ,"TE0->TE0_CODPRO")	
			cDesc := Posicione("SB1",1,xFilial("SB1") + cProd ,"SB1->B1_DESC")

		Case cItem == "2"
			cProd := Posicione("TE1",1,xFilial("TE1") + cArma ,"TE1->TE1_CODPRO")
			cDesc := Posicione("SB1",1,xFilial("SB1") + cProd ,"SB1->B1_DESC")
		
		Case cItem == "3"
			cProd := Posicione("TE2",1,xFilial("TE2") + cArma ,"TE2->TE2_CODPRO")
			cDesc := Posicione("SB1",1,xFilial("SB1") + cProd ,"SB1->B1_DESC")
	
	EndCase
	
EndIf

RestArea(aArea)

Return(cDesc)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880IniDscLoc 

Realiza a Inicialização padrão da descrição do local 
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpC:Retorna a descrição do local de origem
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880IniDscLoc(cItem,cArma)
Local cDesc		:= ""
Local aArea		:= GetArea()

Default cItem		:= ""
Default cArma		:= ""

If !INCLUI .And. !Empty(cItem) .And. !Empty(cArma)

	Do Case
		Case cItem == "1

			cDesc := Posicione("TE0",1,xFilial("TE0") + cArma ,"TE0->TE0_CLIDES")

		Case cItem == "2"
	
			cDesc := Posicione("TE1",1,xFilial("TE1") + cArma ,"TE1->TE1_CLIDES")
	
	EndCase
	
EndIf

RestArea(aArea)

Return(cDesc)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880IniEnt 

Realiza a Inicialização padrão da descrição do local destino
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpC:Retorna a descrição do Local de destino
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880IniEnt(cEntida,cLocal)
Local cDesc		:= ""
Local aArea		:= GetArea()

Default cEntida		:= ""
Default cLocal		:= ""

If !INCLUI .And. !Empty(cEntida) .And. !Empty(cLocal)

	Do Case
		Case cEntida == "1

			cDesc := Alltrim(Posicione("ABS",1,xFilial("ABS")+ cLocal ,"ABS_DESCRI"))

		Case cEntida == "2"
	
			cDesc := Alltrim(Posicione("TER",1,xFilial("TER")+ cLocal ,"TER_DESCRI"))
	
	EndCase
	
EndIf

RestArea(aArea)

Return(cDesc)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880WGuia 

Habilita ou desabilita o campo de numero de guia, conforme selecione no campo emite guia
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. para habilitar o campo
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880WGuia()
Local lRet	:= .F.

If FwFldGet("TFQ_GUIA") == "1"
	lRet := .T.
EndIf

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880WJust 

Habilita ou desabilita o campo de Justificativa, conforme selecione no campo emite guia
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. para habilitar o campo
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880WJust()   
Local lRet	:= .F.

If FwFldGet("TFQ_GUIA") == "2"
	lRet := .T.
EndIf

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880WDtRet 

Habilita ou desabilita o campo de Justificativa, conforme selecione no campo emite guia
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. para habilitar o campo
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880WDtRet()  
Local lRet	:= .F.

If FwFldGet("TFQ_PRVRET") == "1"
	lRet := .T.
EndIf

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880WLoc

Função para controlar o When dos campos de Munição
@sample 	At780WLoc() 
@since		11/09/2013 
@version P11 R9
     
@return lRet, Retorna .T. se houve sucesso
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880WLoc()  
Local lRet := .F.

If FwFldGet("TFQ_ITMOV") == "3" .And. !Empty(FwFldGet("TFQ_ENTORI"))
	lRet := .T.
EndIF

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880WEntOr

Função para controlar o When do campo de Entidade de Origem
@sample 	At880WEntOr() 
@since		11/09/2013 
@version P11 R9
     
@return lRet, Retorna .T. se houve sucesso
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880WEntOr()  
Local lRet := .F.

If FwFldGet("TFQ_ITMOV") == "3" .And. !Empty(FwFldGet("TFQ_ITARMA"))
	lRet := .T.
EndIF

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880WMnt

Habilita ou desabilita os campos de manutenção 
@sample 	At880WMnt() 
@since		11/09/2013 
@version P11 R9
     
@return lRet, Retorna .T. se houve sucesso
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880WMnt()                                                   
Local lRet := .F.

If FwFldGet("TFQ_MOTIVO") == "2"
	lRet := .T.
EndIF

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880ConsLoc

Realiza a Consulta especifica para os Locais de origem da Munição
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880ConsLoc()
Local lRet			:= .T.
Local cQuery		:= ""
Local cDscCmp		:= ""
Local cConteudo	:= ""
Local cCodigo		:= ""
Local cEntida		:= ""
Local cLocal		:= ""
Local lOk			:= .F.
Local aArea		:= GetArea()

Local oModel				//Modelo atual
Local oDlgCmp				//Dialog
Local oPanel 				//Objeto Panel
Local oFooter				//Rodapé
Local oListBox			//Grid campos
Local oOk					//Objeto Confirma 
Local oCancel				//Objeto Cancel

aCmpBco := At880QryLoc()

If !Empty(aCmpBco)

	//	Cria a tela para a pesquisa dos campos e define a area a ser utilizada na tela 
	Define MsDialog oDlgCmp FROM 000, 000 To 350, 550 Pixel
			
	// Cria o panel principal
	@ 000, 000 MsPanel oPanel Of oDlgCmp Size 250, 340 // Coordenada para o panel
	oPanel:Align := CONTROL_ALIGN_ALLCLIENT //Indica o preenchimento e alinhamento do panel (nao necessita das coordenadas)
		
	// Criação do grid para o panel	
	oListBox := TWBrowse():New( 40,05,204,100,,{STR0019,STR0022,STR0023,STR0024,STR0025,STR0026,STR0027},,oPanel,,,,,,,,,,,,.F.,,.T.,,.F.,,,) // "Codigo","Entidade","Codigo Interno","Codigo do Local", "Movimentação", "Saldo", "Lote"
	oListBox:SetArray(aCmpBco) // Atrela os dados do grid com a matriz
	oListBox:bLine := { ||{aCmpBco[oListBox:nAT][1],aCmpBco[oListBox:nAT][2],aCmpBco[oListBox:nAT][3],aCmpBco[oListBox:nAT][4],aCmpBco[oListBox:nAT][5],aCmpBco[oListBox:nAT][6],aCmpBco[oListBox:nAT][7]}} // Indica as linhas do grid
	oListBox:bLDblClick := { ||Eval(oOk:bAction), oDlgCmp:End()} // Duplo clique executa a ação do objeto indicado
	oListBox:Align := CONTROL_ALIGN_ALLCLIENT //Indica o preenchimento e alinhamento do browse
		
	// Cria o panel para os botoes	
	@ 000, 000 MsPanel oFooter Of oDlgCmp Size 000, 010 // Corrdenada para o panel dos botoes (size)
	oFooter:Align   := CONTROL_ALIGN_BOTTOM //Indica o preenchimento e alinhamento do panel (nao necessita das coordenadas)
			
	// Botoes para o grid auxiliar	
	@ 000, 000 Button oCancel Prompt STR0028  Of oFooter Size 030, 000 Pixel //Cancelar
	oCancel:bAction := { || lOk := .F., oDlgCmp:End() }
	oCancel:Align   := CONTROL_ALIGN_RIGHT
		
	@ 000, 000 Button oOk     Prompt STR0029 Of oFooter Size 030, 000 Pixel //Confirmar
	oOk:bAction     := { || lOk := .T.,cCodigo:=aCmpBco[oListBox:nAT][3],cEntida:=aCmpBco[oListBox:nAT][2],cLocal:=aCmpBco[oListBox:nAT][4],oDlgCmp:End() } // Acao ao clicar no botao
	oOk:Align       := CONTROL_ALIGN_RIGHT // Alinhamento do botao referente ao panel
		
		// Ativa a tela exibindo conforme a coordenada
	Activate MsDialog oDlgCmp Centered
			
	//Utilizar o modelo ativo para substituir os valores das variaves de memoria		
	oModel	:= FWModelActive()
		
	If lOk
		If cEntida == "1"
			cTab	:= "TER"
			oModel:SetValue("TFQMASTER","TFQ_ENTIDA", cEntida)
			oModel:SetValue("TFQMASTER","TFQ_ORIMUN", cCodigo)
		ElseIf cEntida == "2"
			cTab := "ABS"
			oModel:SetValue("TFQMASTER","TFQ_ENTIDA", cEntida)
			oModel:SetValue("TFQMASTER","TFQ_ORIMUN", cLocal)
		EndIf
	EndIf
Else
	Help( ,, "At880ConsLoc",, STR0030, 1, 0 )//"Alocação,'Não há alocação para essa munição, selecione outro lote'
EndIf

RestArea(aArea)

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AT880RetLoc

Retorna a variavel da memoria do model, para a consulta especifica
@sample 	AT840RetLoc() 
@since		11/09/2013
@version P11 R9
     
@return 	cCodigo, CHARACTER, conteudo da variavel de memoria.
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880RetLoc()
Return (FwFldGet("TFQ_ORIMUN"))

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880QryLoc

Realiza a Query para a consulta especifica do Local de Alocação da Munição
@sample 	At780Query() 
@since		11/09/2013 
@version P11 R9
     
@return 	aRet, Array com os Responsaveis
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At880QryLoc()
Local aRet		:= {}
Local cAlias	:= GetNextAlias()
Local cCond	:= FwFldGet("TFQ_ITARMA")	//Codigo do Armamento
Local cEntida	:= FwFldGet("TFQ_ENTORI") 	//1=Local Interno, 2=Local de Atendimento
Local cMovim	:= ""							//1=Saldo Cofre,2=Saldo no Cliente(Local de Atendimento)	

If Select("cAlias") > 0 
	(cAlias)->(DbCloseArea())
Endif

If !Empty(cEntida)
	
	If cEntida == "1"
		cMovim := "1"
	ElseIf cEntida == "2"
		cMovim := "2"
	EndIf
	
	BeginSQL alias cAlias		
		SELECT TFP.*
		FROM
			%Table:TFP% TFP
		WHERE
			TFP.TFP_FILIAL = %xfilial:TFP%
			AND
			TFP.TFP_ENTIDA = %Exp:cEntida% 
			AND
			TFP.TFP_MOVIM = %Exp:cMovim% 
			AND
			TFP.TFP_SALDO > 0
			AND
			TFP.TFP_CODMUN = %Exp:cCond%
			AND 
			TFP.%NotDel%  	
	EndSQL	
	
	While (cAlias)->(!Eof())
	
		AAdd( aRet, { 	(cAlias)->TFP_CODIGO,;
							(cAlias)->TFP_ENTIDA,;
							(cAlias)->TFP_CODINT,;
							(cAlias)->TFP_CODLOC,;
							(cAlias)->TFP_MOVIM,;
							(cAlias)->TFP_SALDO,;
							(cAlias)->TFP_LOTE } )
		
		(cAlias)->(DbSkip())
		
	EndDo
	(cAlias)->(DbCloseArea())
EndIf

Return(aRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880LocMun

Realiza o preenchimento da descrição do Local
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880LocMun()
Local cDescLoc 	:= ""
Local aArea		:= GetArea()

If FwFldGet("TFQ_ENTORI") == "1"
	
	cDescLoc	:= Posicione("TER",1,xFilial("TER") + FwFldGet("TFQ_ORIMUN"),"TER->TER_DESCRI")
	
ElseIf FwFldGet("TFQ_ENTORI") == "2"
	
	cDescLoc	:= Posicione("ABS",1,xFilial("ABS") + FwFldGet("TFQ_ORIMUN"),"ABS->ABS_DESCRI")
	
EndIf

RestArea(aArea)

Return(cDescLoc)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880VldMov

Limpa os campos de descrição codigo dependendo da seleção do campo TFQ_ITMOV
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880VldMov()
Local lRet			:= .T.
Local oModel		:= FWModelActive()

If 	FwFldGet("TFQ_ITMOV") == "1" .Or. FwFldGet("TFQ_ITMOV") == "2"
	
	//Limpa o codigo da arma quando ela for alterada
	If !Empty(FwFldGet("TFQ_ITARMA"))
		oModel:LoadValue("TFQMASTER","TFQ_ITARMA", "")
		oModel:LoadValue("TFQMASTER","TFQ_DITEM", "")
	EndIf
	
	//Limpa a Origem da Arma
	If !Empty(FwFldGet("TFQ_ORIGEM")) .OR. !Empty(FwFldGet("TFQ_DSCLOC"))
		oModel:LoadValue("TFQMASTER","TFQ_ORIGEM", "")
		oModel:LoadValue("TFQMASTER","TFQ_DSCLOC", "")
	EndIf
	
	//Tira o valor do campo lote quando for selecionado Arma ou colete
	If !Empty(FwFldGet("TFQ_LOTE"))
		oModel:SetValue("TFQMASTER","TFQ_LOTE", "")
	EndIf
	
	If !Empty(FwFldGet("TFQ_ENTORI"))
		oModel:SetValue("TFQMASTER","TFQ_ENTORI", "")
	EndIf
	
	If !Empty(FwFldGet("TFQ_ORIMUN"))
		oModel:SetValue("TFQMASTER","TFQ_ORIMUN", "")
	EndIf
	
	If !Empty(FwFldGet("TFQ_DSCMUN"))
		oModel:LoadValue("TFQMASTER","TFQ_DSCMUN", "")
	EndIf
	
	If !Empty(FwFldGet("TFQ_QTDMUN"))
		oModel:LoadValue("TFQMASTER","TFQ_QTDMUN", 0)
	EndIf
	
ElseIf	FwFldGet("TFQ_ITMOV") == "3" 
	
	//Limpa o codigo da arma quando ela for alterada
	If !Empty(FwFldGet("TFQ_ITARMA"))
		oModel:LoadValue("TFQMASTER","TFQ_ITARMA", "")
		oModel:LoadValue("TFQMASTER","TFQ_DITEM", "")
	EndIf
	
	//Limpa a Origem da Arma
	If !Empty(FwFldGet("TFQ_ORIGEM")) .OR. !Empty(FwFldGet("TFQ_DSCLOC"))
		oModel:LoadValue("TFQMASTER","TFQ_ORIGEM", "")
		oModel:LoadValue("TFQMASTER","TFQ_DSCLOC", "")
	EndIf
	
	//Tira o valor do campo Origem e descrição da origem quando for selecionado munição
	If !Empty(FwFldGet("TFQ_ORIGEM"))
		oModel:SetValue("TFQMASTER","TFQ_ORIGEM", "")
	EndIf
	
	If !Empty(FwFldGet("TFQ_DSCLOC"))
		oModel:SetValue("TFQMASTER","TFQ_DSCLOC", "")
	EndIf	
		
EndIf
	
Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880CleanEnt

Limpa os campos de descrição codigo dependendo da seleção do campo TFQ_ENTDES
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880CleanEnt()
Local lRet			:= .T.
Local oModel		:= FWModelActive()

//Antes de Limpar verifica se é manutenção, onde só será permitida
//a movimentação para a empresa
If FwFldGet("TFQ_ENTDES") == "1" .And. (FwFldGet("TFQ_MOTIVO") == "2" .Or. FwFldGet("TFQ_MOTIVO") == "3")
	Help( ,, "At880CleanEnt",, STR0031, 1, 0 )//'Para movimentação de Manutenção ou Descarte, só será possivel selecionar a Empresa'
	lRet := .F.	
EndIf

//Para a movimentação de reforco só será possivel selecionar o cliente
If FwFldGet("TFQ_ENTDES") == "2" .And. FwFldGet("TFQ_MOTIVO") == "4"
	Help( ,, "At880CleanEnt",, STR0032, 1, 0 )//'Para movimentação de Reforço, só será possivel selecionar o cliente'
	lRet := .F.	
EndIf

If 	lRet .And. (FwFldGet("TFQ_ENTDES") == "1" .Or. FwFldGet("TFQ_ENTDES") == "2")
	
	//Limpa o codigo de destino e sua descrição	
	If !Empty(FwFldGet("TFQ_DESTIN"))
		oModel:LoadValue("TFQMASTER","TFQ_DESTIN", "")
		oModel:LoadValue("TFQMASTER","TFQ_DDESTI", "")
	EndIf
			
EndIf
	
Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880ClnOri

Limpa os campos de descrição codigo dependendo da seleção do campo TFQ_ENTORI
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880ClnOri()
Local lRet		:= .T.
Local oModel	:= FWModelActive()

If (FwFldGet("TFQ_ENTORI") == "1" .Or. FwFldGet("TFQ_ENTORI") == "2")
	
	//Limpa o codigo de Origem e sua descrição	
	If !Empty(FwFldGet("TFQ_ORIMUN"))
		oModel:LoadValue("TFQMASTER","TFQ_ORIMUN", "")
		oModel:LoadValue("TFQMASTER","TFQ_DSCMUN", "")
	EndIf
			
EndIf
	
Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880MntClean

Limpa os campos de descrição codigo dependendo da seleção do campo TFQ_ENTDES
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At880MntClean()
Local lRet			:= .T.
Local oModel		:= FWModelActive()

oModel:LoadValue("TFQMASTER","TFQ_CDRESP", "")
oModel:LoadValue("TFQMASTER","TFQ_TPMNT" , "")
oModel:LoadValue("TFQMASTER","TFQ_MOTMNT", "")

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880Status

Verifica a Data de movimentação para realizar a efetivação da movimentação
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880Status()
Local lRet	:= .T.

If FwFldGet("TFQ_STATUS") == "1"
	//Verifica se a data de movimentação é menor ou igual a database
	If FwFldGet("TFQ_DMOVIM") < DDataBase
		Help( ,, "At880Status",, STR0033, 1, 0 )//'Não é possivel agendar uma movimentação com data menor que a database'
		lRet := .F.
	EndIf
EndIf

If FwFldGet("TFQ_STATUS") == "2"
	//Verifica se a data de movimentação é menor ou igual a database
	If FwFldGet("TFQ_DMOVIM") > DDataBase
		Help( ,, "At880Status",, STR0034, 1, 0 )//'A data de movimentação não pode ser maior que a database para ser efetivada'
		lRet := .F.
	EndIf	
EndIf

//Valida se a data de retorno foi preenchida quando foi selecionado previsão de retorno
If lRet .And. FwFldGet("TFQ_PRVRET") == "1" .And. Empty(FwFldGet("TFQ_DTRETO")) 
	Help( ,, "At880Status",, STR0035, 1, 0 ) //'Informe uma data de retorno'
	lRet := .F.	
EndIf

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880DtMovim

Valida a data de retorno e de movimentação
@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880DtMovim()
Local lRet	:= .T.

If !Empty(FwFldGet("TFQ_DTRETO"))
	If !FwFldGet("TFQ_DTRETO") > dDataBase
		Help( ,, "At880DtMovim",, STR0036, 1, 0 )
		lRet := .F.	
	EndIf
EndIf

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880SitArma

Função para alterar o Status das Armas
@sample 	At780SitArma() 
@since		11/09/2013 
@version P11 R9

@Param lIniciada,lFinalizado,Indica se o Status voltará ao antigo ou par Em Manutenção
     
@return lRet, Retorna .T. se houve sucesso
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At880SitArma()
Local aArea		:= GetArea()
Local oModel		:= Nil
Local cSubLoc		:= ""			//Codigo do SubLocal
Local cDscSub		:= ""			//Descrição do SubLocal
Local cStatus		:= ""			//Status de Armamento

Do Case	
	Case FwFldGet("TFQ_ITMOV") == "1" //Arma
		
		DbSelectArea("TE0")
		TE0->(DbSetOrder(1))
							
		If TE0->(DbSeek(xFilial("TE0")+FwFldGet("TFQ_ITARMA")))									
			
			//Antes de Alterar, armazena o Ultimo Status
			oModel := FWModelActive()
			oModel:setValue("TFQMASTER",'TFQ_ULTSTA',TE0->TE0_SITUA)	
			
			Begin Transaction
				//Altera o Status para Implantado	
				RecLock("TE0",.F.)
			
				If FwFldGet("TFQ_ENTDES") == "1"
					REPLACE TE0_SITUA WITH "2"
				
					//Altera o local de alocação
					REPLACE TE0_LOCAL 	WITH FwFldGet("TFQ_DESTIN")
					REPLACE TE0_CLIDES 	WITH FwFldGet("TFQ_DDESTI")
						
					//Verifica se a origem é sublocal e grava o local
					cSubLoc := At880SubLoc(FwFldGet("TFQ_DESTIN"),@cDscSub)
					
					If !Empty(cSubLoc)
						REPLACE TE0_POSTAL 	WITH cSubLoc
						REPLACE TE0_DSCPOS	WITH cDscSub
					Else
						REPLACE TE0_POSTAL 	WITH ""
						REPLACE TE0_DSCPOS	WITH ""
					EndIf	
					
					REPLACE TE0_ENTIDA WITH "ABS"
					
					REPLACE TE0_DTALOC WITH FwFldGet("TFQ_DMOVIM")
					
					REPLACE TE0_PRVRET WITH FwFldGet("TFQ_DTRETO")
					
					REPLACE TE0_CODMOV 	With FwFldGet("TFQ_CODIGO")
					
					//Grava o registro de Alteração do FREAR
					At880Hist(FwFldGet("TFQ_ITARMA"),Nil,.T.,.F.,"2")
					
				ElseIf FwFldGet("TFQ_ENTDES") == "2"
					
					If FwFldGet("TFQ_MOTIVO") == "3" //Descarte
						//Retorna para Ativo
						REPLACE TE0_SITUA WITH "A"
						cStatus := "A"							
					Else
						//Retorna para Ativo
						REPLACE TE0_SITUA WITH "1"
						cStatus := "1"	
					EndIf
					
					//Altera o local de alocação
					REPLACE TE0_LOCAL 	WITH FwFldGet("TFQ_DESTIN")
					REPLACE TE0_CLIDES 	WITH FwFldGet("TFQ_DDESTI")
					
					REPLACE TE0_POSTAL 	WITH ""
					REPLACE TE0_DSCPOS	WITH ""	
					
					REPLACE TE0_ENTIDA WITH "TER"
					
					REPLACE TE0_DTALOC WITH FwFldGet("TFQ_DMOVIM")
					
					REPLACE TE0_PRVRET WITH FwFldGet("TFQ_DTRETO")
					
					REPLACE TE0_CODMOV 	With FwFldGet("TFQ_CODIGO")
					
					//Grava o registro de Alteração do FREAR
					At880Hist(FwFldGet("TFQ_ITARMA"),Nil,.T.,.F.,cStatus)
					
				EndIf
				
				MsUnLock()	
			End Transaction
						
		EndIf

	Case FwFldGet("TFQ_ITMOV") == "2"
	
		DbSelectArea("TE1")
		TE1->(DbSetOrder(1))
							
		If TE1->(DbSeek(xFilial("TE1")+FwFldGet("TFQ_ITARMA")))									
			
			//Antes de Alterar, armazena o Ultimo Status
			oModel := FWModelActive()
			oModel:setValue("TFQMASTER",'TFQ_ULTSTA',TE1->TE1_SITUA)	
			
			Begin Transaction
				//Altera o Status para Implantado	
				RecLock("TE1",.F.)
			
				If FwFldGet("TFQ_ENTDES") == "1"
					REPLACE TE1_SITUA WITH "2"
				
					//Altera o local de alocação
					REPLACE TE1_LOCAL 	WITH FwFldGet("TFQ_DESTIN")
					REPLACE TE1_CLIDES 	WITH FwFldGet("TFQ_DDESTI")
						
					//Verifica se a origem é sublocal e grava o local
					cSubLoc := At880SubLoc(FwFldGet("TFQ_DESTIN"),@cDscSub)
					
					If !Empty(cSubLoc)
						REPLACE TE1_POSTAL 	WITH cSubLoc
						REPLACE TE1_DSCPOS	WITH cDscSub
					Else
						REPLACE TE1_POSTAL 	WITH ""
						REPLACE TE1_DSCPOS	WITH ""
					EndIf	
					
					REPLACE TE1_ENTIDA WITH "ABS"
					
					REPLACE TE1_DTALOC WITH FwFldGet("TFQ_DMOVIM")
					
					REPLACE TE1_PRVRET WITH FwFldGet("TFQ_DTRETO")
					
					REPLACE TE1_CODMOV 	With FwFldGet("TFQ_CODIGO")
					
					//Grava o registro de Alteração do FREAR
					At880Hist(Nil,FwFldGet("TFQ_ITARMA"),.F.,.T.,"2")
					
				ElseIf FwFldGet("TFQ_ENTDES") == "2"
					
					If FwFldGet("TFQ_MOTIVO") == "3" //Descarte
						//Retorna para Ativo
						REPLACE TE1_SITUA WITH "A"
						cStatus := "A"							
					Else
						//Retorna para Ativo
						REPLACE TE1_SITUA WITH "1"
						cStatus := "1"	
					EndIf
				
					//Altera o local de alocação
					REPLACE TE1_LOCAL 	WITH FwFldGet("TFQ_DESTIN")
					REPLACE TE1_CLIDES 	WITH FwFldGet("TFQ_DDESTI")
					
					REPLACE TE1_POSTAL 	WITH ""
					REPLACE TE1_DSCPOS	WITH ""	
					
					REPLACE TE1_ENTIDA WITH "TER"
					
					REPLACE TE1_DTALOC WITH FwFldGet("TFQ_DMOVIM")
					
					REPLACE TE1_PRVRET WITH FwFldGet("TFQ_DTRETO")
					
					REPLACE TE1_CODMOV 	With FwFldGet("TFQ_CODIGO")
					
					//Grava o registro de Alteração do FREAR
					At880Hist(Nil,FwFldGet("TFQ_ITARMA"),.F.,.T.,cStatus)
					
				EndIf
				
				MsUnLock()	
			End Transaction
						
		EndIf
	
	Case FwFldGet("TFQ_ITMOV") == "3"
					
EndCase

RestArea(aArea)
			
Return(.T.)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880Hist

Atualiza a Tabela TIO para armazenar toda troca de Status dos Armamentos

@author Serviços
@since 20/08/13
@version P11 R9

@param cArma,Codigo da Arma
@Param cColete,Codigo do Colete
@Param lArma,Indica se deve Atualizar a Arma
@Param lColete,Indica se deve atualizar o Colete
@Param cStatus,Indica o Status que foi alterado

@return ExpL:Retorna .T. 
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At880Hist(cArma,cColete,lArma,lColete,cStatus)
Local cMotivo		:= ""
Local aArea		:= GetArea()

Default cArma		:= ""
Default cColete	:= ""
Default lArma		:= .F.	
Default lColete	:= .F.
Default cStatus	:= ""

If cStatus == "2"
	//Concatena o Movimentação mais o codigo
	cMotivo	:= STR0037 + FwFldGet("TFQ_CODIGO") //"Movimentação para implantação, Codigo: "
ElseIf cStatus == "1" .Or. cStatus == "A"
	//Concatena Retorno mais o codigo
	cMotivo	:= STR0038 + FwFldGet("TFQ_CODIGO") //"Retorno para Empresa, Codigo: "		
EndIf

//Grava o TIO para controle do FREAR
Begin Transaction
	DbSelectArea("TIO")
	RecLock("TIO",.T.)
		REPLACE TIO_FILIAL 	With xFilial("TIO")
		REPLACE TIO_CODIGO 	With GetSXENum("TIO","TIO_CODIGO")
		REPLACE TIO_CODMOV 	With FwFldGet("TFQ_CODIGO")
		REPLACE TIO_DTALT 	With dDataBase		
		If lArma
			REPLACE TIO_ARMA 		With cArma
			REPLACE TIO_MOTIVO 	With cMotivo
			REPLACE TIO_FREAR		With cStatus 
		ElseIf lColete
			REPLACE TIO_COLETE 	With cColete
			REPLACE TIO_MOTIVO 	With cMotivo
			REPLACE TIO_FREAR		With cStatus
		EndIf
		REPLACE TIO_CODUSU 	With __cUserId
	MsUnlock()
	ConfirmSX8()
End Transaction	

RestArea(aArea)
	
Return(.T.)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880SubLoc

Verifica se o destino possui sublocal para preencher
@sample 	At880SubLoc() 
@since		11/09/2013 
@version P11 R9

@Param cLocal, Codigo do Local de Atendimento
     
@return cCodLoc, Codigo do SubLocal
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At880SubLoc(cLocal,cDesc)
Local cCodLoc	:= ""
Local aArea	:= GetArea()

DbSelectArea("ABS")
ABS->(DbSetOrder(1))
				
If ABS->(DbSeek(xFilial("ABS") + cLocal))
	If !Empty(ABS->ABS_LOCPAI)
		cCodLoc	:= ABS->ABS_LOCPAI
		If ABS->(DbSeek(xFilial("ABS") + cCodLoc))
			cDesc		:= ABS->ABS_DESCRI	
		EndIf	
	EndIf
EndIf

RestArea(aArea)

Return(cCodLoc)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880IncManut

Realiza a Inclusão da manutenção
@sample 	At880IncManut() 
@since		11/09/2013 
@version P11 R9

@Param cArma, Codigo do Armamento
     
@return lRet, Retorna .T. se houve sucesso
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At880IncManut(cArma)
Local lRet 	:= .T.
Local aCampos	:= {}

Default cArma	:= ""		

Private lMsHelpAuto := .T.			// Variavel de controle interno do ExecAuto
Private lMsErroAuto := .F.	

If !Empty(cArma)
	If cArma <> "3"
		//Monta o Array para inclusão da manutenção
		aCampos:= 	{{"TEU_CODIGO"		,GetSXENum("TEU","TEU_CODIGO")			,NIL},; //Codigo
					{"TEU_TPARMA"     	,cArma     								,NIL},; //Tipo da Arma
					{"TEU_CDARM"      	,FwFldGet("TFQ_ITARMA")     			,NIL},; //Codigo da Arma
					{"TEU_CDRESP"			,FwFldGet("TFQ_CDRESP")      			,NIL},; //Responsavel
					{"TEU_RESPON"			,At780DescRes(FwFldGet("TFQ_CDRESP"))	,NIL},; //Nome do Responsavel
					{"TEU_DTABER"			,FwFldGet("TFQ_DMOVIM")        			,NIL},; //Data de Abertura
					{"TEU_TPMNT"			,FwFldGet("TFQ_TPMNT")         			,NIL},; //Tipo de Manutenção
					{"TEU_LOCAL" 			,"2"         								,NIL},; //Manutenção no Local, 2 = Não
					{"TEU_MOTIVO"    		,FwFldGet("TFQ_MOTMNT") 					,NIL},;  //Motivo da Manutenção
					{"TEU_ORIGEM"    		,"TECA880" 								,NIL}}  //Origem da Manutenção
	Else
		//Monta o Array para inclusão da manutenção
		aCampos:= 	{{"TEU_CODIGO"		,GetSXENum("TEU","TEU_CODIGO")			,NIL},; //Codigo
					{"TEU_TPARMA"     	,cArma     								,NIL},; //Tipo da Arma
					{"TEU_CDARM"      	,FwFldGet("TFQ_ITARMA")     			,NIL},; //Codigo da Arma
					{"TEU_ENTORI"      	,"1"						     			,NIL},; //Entidade do local de Manutenção
					{"TEU_CODLOC"      	,FwFldGet("TFQ_DESTIN")     			,NIL},; //Codigo do Local de Manutenção
					{"TEU_DSCLOC"      	,FwFldGet("TFQ_DDESTI")     			,NIL},; //Descrição do Local
					{"TEU_QTDMUN"      	,FwFldGet("TFQ_QTDMUN")     			,NIL},; //Quantidade de Munições
					{"TEU_CDRESP"			,FwFldGet("TFQ_CDRESP")      			,NIL},; //Responsavel
					{"TEU_RESPON"			,At780DescRes(FwFldGet("TFQ_CDRESP"))	,NIL},; //Nome do Responsavel
					{"TEU_DTABER"			,FwFldGet("TFQ_DMOVIM")        			,NIL},; //Data de Abertura
					{"TEU_TPMNT"			,FwFldGet("TFQ_TPMNT")         			,NIL},; //Tipo de Manutenção
					{"TEU_LOCAL" 			,"2"         								,NIL},; //Manutenção no Local, 2 = Não
					{"TEU_MOTIVO"    		,FwFldGet("TFQ_MOTMNT") 					,NIL},;  //Motivo da Manutenção
					{"TEU_ORIGEM"    		,"TECA880" 								,NIL}}  //Origem da Manutenção
		
	EndIf		
	
	Processa( { || TECA780(aCampos,3) },STR0039,STR0040,.F.) //'Aguarde','Processando...'
			
	If lMsErroAuto
		MostraErro()
		DisarmTransaction()
		lRet := .F.
	Else
		ApMsgInfo( STR0041, STR0042 ) //'Manutenção incluida com sucesso.','ATENÇÃO'
	EndIf
			
	ConfirmSX8()
	
EndIf

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880MntCmp

Verifica se os campos de Manutenção estão preenchidos
@sample 	At880MntCmp() 
@since		11/09/2013 
@version P11 R9

@Param cArma, Codigo do Armamento
     
@return cCodLoc, Codigo do SubLocal
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At880MntCmp()
Local lRet	:= .T.

//Verifica se o campo de responsavel está preenchido
If Empty(FwFldGet("TFQ_CDRESP"))
	Help( ,, "At880MntCmp",, STR0043, 1, 0 ) //'O campo de responsavel pela manutenção não está preenchido'
	lRet := .F.
EndIf

//Verifica se o campo tipo da manutenção está preenchido
If lRet .And. Empty(FwFldGet("TFQ_TPMNT"))
	Help( ,, "At880MntCmp",, STR0044, 1, 0 ) //'O campo tipo da manutenção não está preenchido'
	lRet := .F.
EndIf

//Verifica se o campo de motivo da manutenção está preenchido
If lRet .And. Empty(FwFldGet("TFQ_MOTMNT"))
	Help( ,, "At880MntCmp",, STR0045, 1, 0 )//'O campo motivo da manutenção não está preenchido'
	lRet := .F.
EndIf

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880MntAbe

Verifica se a arma selecionada possui alguma manutenção em aberto
@sample 	At880MntAbe() 
@since		11/09/2013 
@version P11 R9

@Param cArma, Codigo do Armamento
     
@return cCodLoc, Codigo do SubLocal
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At880MntAbe()
Local lRet		:= .T.
Local aRet		:= {}
Local cAlias	:= GetNextAlias()
Local cArma	:= FwFldGet("TFQ_ITARMA")
Local cTipo	:= FwFldGet("TFQ_ITMOV")
Local cStatus	:= "1"

If Select("cAlias") > 0 
	(cAlias)->(DbCloseArea())
Endif

BeginSQL alias cAlias		
	SELECT TEU.TEU_CODIGO,
			TEU.TEU_TPARMA,
			TEU.TEU_CDARM,
			TEU.TEU_CDRESP,
			TEU.TEU_DTABER 
	FROM
		%Table:TEU% TEU
	WHERE
		TEU.TEU_FILIAL = %xfilial:TEU%
		AND
		TEU.TEU_TPARMA = %Exp:cTipo%
		AND
		TEU.TEU_CDARM = %Exp:cArma%
		AND
		TEU.TEU_STATUS = %Exp:cStatus%
		AND
		TEU.%NotDel%	   	
EndSQL	

While (cAlias)->(!Eof())

	AAdd( aRet, { 	(cAlias)->TEU_CODIGO,;
						(cAlias)->TEU_CDARM } )
	
	(cAlias)->(DbSkip())
	
EndDo

(cAlias)->(DbCloseArea())

If Len(aRet) > 0
	Help( ,, "At880MntAbe",, STR0046, 1, 0 )	//'A Arma selecionada possui uma manutenção em aberto, Exclua ou encerre a manutenção'
	lRet := .F.
EndIf

Return(lRet)



//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880MntAbe

Retorna os dados da Arma
@sample 	At880MntAbe() 
@since		11/09/2013 
@version P11 R9

@Param cArma, Codigo do Armamento
     
@return cCodLoc, Codigo do SubLocal
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880RetDados(cArma,cDesc,aCarac)
Local aArea		:= GetArea()
Local cMarca		:= ""
Local cEspecie	:= ""
Local cProd		:= ""

Do Case
	Case FwFldGet("TFQ_ITMOV") == "1"
		
		DbSelectArea("TE0")
		TE0->(DbSetOrder(1))
		
		If TE0->(DbSeek(xFilial("TE0") + cArma ))
			cProd := TE0->TE0_CODPRO	
			
			cDesc := Posicione("SB1",1,xFilial("SB1") + cProd ,"SB1->B1_DESC")
			
			cMarca	:= Posicione("SX5",1,xFilial("SX5")+"79"+TE0->TE0_MARCA,"SX5->X5_DESCRI")
			
			If TE0->TE0_ESPEC == "1"
				cEspecie := "Revolver"
			Else
				cEspecie := "Pistola"
			EndIf
			
			AAdd( aCarac, TE0->TE0_ATIVO )
			AAdd( aCarac, cEspecie )
			AAdd( aCarac, cMarca )
			AAdd( aCarac, TE0->TE0_CALIBR )
			AAdd( aCarac, TE0->TE0_MODELO )
			AAdd( aCarac, TE0->TE0_NUMREG )
			AAdd( aCarac, TE0->TE0_SINARM )
	
		EndIf
	Case FwFldGet("TFQ_ITMOV") == "2"
		
		DbSelectArea("TE1")
		TE1->(DbSetOrder(1))
		
		If TE1->(DbSeek(xFilial("TE1") + cArma ))
			cProd := TE1->TE1_CODPRO	
			
			cDesc := Posicione("SB1",1,xFilial("SB1") + cProd ,"SB1->B1_DESC")
			
			AAdd( aCarac, TE1->TE1_MARCA )
			AAdd( aCarac, TE1->TE1_VALIDA )
			AAdd( aCarac, TE1->TE1_NUMCOL )
			AAdd( aCarac, TE1->TE1_NUMSER )
			AAdd( aCarac, TE1->TE1_SINARM )
			AAdd( aCarac, TE1->TE1_PLCDIA )
			AAdd( aCarac, TE1->TE1_PLCTRA )
		
		EndIf
		
	Case FwFldGet("TFQ_ITMOV") == "3"
		DbSelectArea("TE2")
		TE2->(DbSetOrder(1))
		
		If TE2->(DbSeek(xFilial("TE2") + cArma ))
			cProd := TE2->TE2_CODPRO	
			
			cDesc := Posicione("SB1",1,xFilial("SB1") + cProd ,"SB1->B1_DESC")
			
			If TE2->TE2_ESPEC == "1"
				cEspecie := "Revolver"
			ElseIf TE2->TE2_ESPEC == "2"
				cEspecie := "Pistola"
			Else
				cEspecie := "Espingarda"
			EndIf
			
			AAdd( aCarac, TE2->TE2_LOTE )
			AAdd( aCarac, TE2->TE2_VALIDA )
			AAdd( aCarac, cEspecie )
			AAdd( aCarac, TE2->TE2_MARCA )
			AAdd( aCarac, TE2->TE2_CALIBR )
			AAdd( aCarac, TE2->TE2_MODELO )
			AAdd( aCarac, TE2->TE2_SINARM )
	
		EndIf
EndCase

RestArea(aArea)

Return(.T.)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880RetResp

Retorna os responsaveis pela alocação
@sample 	At880RetResp() 
@since		11/09/2013 
@version P11 R9
     
@return aARet, Array com o retorno
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880RetResp()
Local aRet			:= {}
Local oModel 		:= FWModelActive()
Local oModelTFR	:= oModel:GetModel('TFRFUNC')	//Model do Grid Pai
Local nX			:= 0

For nX := 1 To oModelTFR:Length()
			
	oModelTFR:GoLine(nX)
	
	AAdd( aRet, FwFldGet("TFR_NOMTEC") )
	
Next nX

Return(aRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880Guia

Realiza a abertura do Link para verificação do C.A do Fornecedor
@author Serviços
@since 20/08/13
@version P11 R9

@Param oModel,Model do Cadastro
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880Guia(oModel)
Local oDlg		:= Nil
Local aSize	:=	{}
Local cUrl		:= SuperGetMV("MV_TECGUIA",,"") //"http://www.sgte.eb.mil.br/guiatrafego/index.jsp"	

aSize	:=	MsAdvSize()

oMainWnd:CoorsUpdate()  // Atualiza as corrdenadas da Janela MAIN
nMyWidth  := oMainWnd:nClientWidth - 10
nMyHeight := oMainWnd:nClientHeight - 30

DEFINE DIALOG oDlg TITLE STR0047 From aSize[7],00 To nMyHeight,nMyWidth PIXEL //"Movimentação"

oTIBrowser := TIBrowser():New(05,05,nMyHeight-250, nMyWidth-820,cUrl,oDlg )
oTIBrowser:GoHome()

ACTIVATE DIALOG oDlg CENTERED 

Return

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880IncTFP

Atualiza a Tabela TFP e registra a movimentação

@author Serviços
@since 20/08/13
@version P11 R9

@return ExpL:Retorna .T. 
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At880IncTFP()
Local lRet			:= .T.
Local lContinua	:= .F.
Local aAreaTFP	:= TFP->(GetArea())
Local aAreaTE2	:= TE2->(GetArea())
Local cLote		:= ""
Local cEntDes		:= "" 		//Variavel com a Entidade de Destino

Do Case
	Case FwFldGet("TFQ_ENTDES") == "1"
	
		If FwFldGet("TFQ_ENTORI") == "1"
			//Atualiza o Saldo do Local Interno Selecionada para a Movimentação
			DbSelectArea("TFP")
			TFP->(DbSetOrder(2))
		Else
			//Atualiza o Saldo do Local de Alocação Selecionada para a Movimentação
			DbSelectArea("TFP")
			TFP->(DbSetOrder(4))
		EndIf
		
		DbSelectArea("TE2")
		TE2->(DbSetOrder(1))
		
		If TE2->(DbSeek(xFilial("TE2") + FwFldGet("TFQ_ITARMA")))
		
			If TFP->(DbSeek(xFilial("TFP") + FwFldGet("TFQ_ENTORI") + FwFldGet("TFQ_ORIMUN") + TE2->TE2_LOTE))
				cLote	:= TFP->TFP_LOTE
				Begin Transaction
					RecLock("TFP",.F.)
						REPLACE TFP_SALDO		With (TFP->TFP_SALDO - FwFldGet("TFQ_QTDMUN"))
					MsUnlock()
				End Transaction
				lContinua	:= .T.	
			EndIf
		EndIf
		
		//Inclui local de alocação da munição
		If lContinua
			Begin Transaction
				
				If FwFldGet("TFQ_ENTDES") == "2"
					//Atualiza o Saldo do Local Interno Selecionada para a Movimentação
					TFP->(DbSetOrder(2))
					cEntDes := "1"
				Else
					//Atualiza o Saldo do Local de Alocação Selecionada para a Movimentação
					TFP->(DbSetOrder(4))
					cEntDes := "2"
				EndIf
				
				//Se Local de Destino já existe Atualiza os dados e soma o saldo
				If TFP->(DbSeek(xFilial("TFP") + cEntDes + FwFldGet("TFQ_DESTIN") + TE2->TE2_LOTE))
					RecLock("TFP",.F.)
					REPLACE TFP_SALDO		With (TFP->TFP_SALDO + FwFldGet("TFQ_QTDMUN"))
				Else
					RecLock("TFP",.T.)
					REPLACE TFP_SALDO		With FwFldGet("TFQ_QTDMUN")
				EndIf	
					REPLACE TFP_FILIAL 	With xFilial("TFP")
					REPLACE TFP_CODIGO 	With GetSXENum("TFP","TFP_CODIGO")
					REPLACE TFP_ENTIDA 	With "2" 								//1=Empresa, 2= Cliente
					REPLACE TFP_CODLOC 	With FwFldGet("TFQ_DESTIN")		
					REPLACE TFP_MOVIM 	With "2"								//Saldo Cliente
					REPLACE TFP_CODMUN	With FwFldGet("TFQ_ITARMA")
					REPLACE TFP_LOTE		With cLote
					REPLACE TFP_STATUS	With "1"								//Efetivada
					REPLACE TFP_DTHIST	With FwFldGet("TFQ_DMOVIM")
					REPLACE TFP_CODMOV	With FwFldGet("TFQ_CODIGO")	
				MsUnlock()
				ConfirmSX8()
			End Transaction
			
			
		EndIf
	
	Case FwFldGet("TFQ_ENTDES") == "2" //Local Interno
		
		Do Case
			Case FwFldGet("TFQ_MOTIVO") == "1"
				If FwFldGet("TFQ_ENTORI") == "1"
					//Atualiza o Saldo do Local Interno Selecionada para a Movimentação
					DbSelectArea("TFP")
					TFP->(DbSetOrder(2))
				Else
					//Atualiza o Saldo do Local de Alocação Selecionada para a Movimentação
					DbSelectArea("TFP")
					TFP->(DbSetOrder(4))
				EndIf
				
				DbSelectArea("TE2")
				TE2->(DbSetOrder(1))
				
				If TE2->(DbSeek(xFilial("TE2") + FwFldGet("TFQ_ITARMA")))
				
					If TFP->(DbSeek(xFilial("TFP") + FwFldGet("TFQ_ENTORI") + FwFldGet("TFQ_ORIMUN") + TE2->TE2_LOTE))
						cLote	:= TFP->TFP_LOTE
						Begin Transaction
							RecLock("TFP",.F.)
								REPLACE TFP_SALDO		With (TFP->TFP_SALDO - FwFldGet("TFQ_QTDMUN"))
							MsUnlock()
						End Transaction
						lContinua	:= .T.	
					EndIf
				EndIf
				
				//Inclui local de alocação da munição
				If lContinua
					Begin Transaction
						
						If FwFldGet("TFQ_ENTDES") == "2"
							//Atualiza o Saldo do Local Interno Selecionada para a Movimentação
							TFP->(DbSetOrder(2))
							cEntDes := "1"
						Else
							//Atualiza o Saldo do Local de Alocação Selecionada para a Movimentação
							TFP->(DbSetOrder(4))
							cEntDes := "2"
						EndIf
						
						//Se Local de Destino já existe Atualiza os dados e soma o saldo
						If TFP->(DbSeek(xFilial("TFP") + cEntDes + FwFldGet("TFQ_DESTIN") + TE2->TE2_LOTE))
							RecLock("TFP",.F.)
							REPLACE TFP_SALDO		With (TFP->TFP_SALDO + FwFldGet("TFQ_QTDMUN"))
						Else
							RecLock("TFP",.T.)
							REPLACE TFP_SALDO		With FwFldGet("TFQ_QTDMUN")
						EndIf	
							REPLACE TFP_FILIAL 	With xFilial("TFP")
							REPLACE TFP_CODIGO 	With GetSXENum("TFP","TFP_CODIGO")
							REPLACE TFP_ENTIDA 	With "1" 								//1=Empresa, 2= Cliente
							REPLACE TFP_CODINT 	With FwFldGet("TFQ_DESTIN")		
							REPLACE TFP_MOVIM 	With "1"								//Saldo Empresa		
							REPLACE TFP_CODMUN	With FwFldGet("TFQ_ITARMA")			
							REPLACE TFP_LOTE		With cLote
							REPLACE TFP_STATUS	With "1"								//Efetivada
							REPLACE TFP_DTHIST	With FwFldGet("TFQ_DMOVIM")
							REPLACE TFP_CODMOV	With FwFldGet("TFQ_CODIGO")	
						MsUnlock()
						ConfirmSX8()
					End Transaction
					
					
				EndIf
			Case FwFldGet("TFQ_MOTIVO") == "2" //Manutenção
			
				If FwFldGet("TFQ_ENTORI") == "1"
					//Atualiza o Saldo do Local Interno Selecionada para a Movimentação
					DbSelectArea("TFP")
					TFP->(DbSetOrder(2))
				Else
					//Atualiza o Saldo do Local de Alocação Selecionada para a Movimentação
					DbSelectArea("TFP")
					TFP->(DbSetOrder(4))
				EndIf
				
				DbSelectArea("TE2")
				TE2->(DbSetOrder(1))
				
				If TE2->(DbSeek(xFilial("TE2") + FwFldGet("TFQ_ITARMA")))
				
					If TFP->(DbSeek(xFilial("TFP") + FwFldGet("TFQ_ENTORI") + FwFldGet("TFQ_ORIMUN") + TE2->TE2_LOTE))
						cLote	:= TFP->TFP_LOTE
						Begin Transaction
							RecLock("TFP",.F.)
								REPLACE TFP_SALDO		With (TFP->TFP_SALDO - FwFldGet("TFQ_QTDMUN"))
							MsUnlock()
						End Transaction
						lContinua	:= .T.	
					EndIf
				EndIf
				
				//Inclui local de alocação da munição
				If lContinua
					Begin Transaction
						
						//Atualiza o Saldo do Local Interno Selecionada para a Movimentação
						TFP->(DbSetOrder(2))
						cEntDes := "1"
						
						//Se Local de Destino já existe Atualiza os dados e soma o saldo
						If TFP->(DbSeek(xFilial("TFP") + cEntDes + FwFldGet("TFQ_DESTIN") + TE2->TE2_LOTE))
							RecLock("TFP",.F.)
							REPLACE TFP_SALDO		With (TFP->TFP_SALDO + FwFldGet("TFQ_QTDMUN"))
						Else
							RecLock("TFP",.T.)
							REPLACE TFP_SALDO		With FwFldGet("TFQ_QTDMUN")
						EndIf	
							REPLACE TFP_FILIAL 	With xFilial("TFP")
							REPLACE TFP_CODIGO 	With GetSXENum("TFP","TFP_CODIGO")
							REPLACE TFP_ENTIDA 	With "1" 								//1=Empresa, 2= Cliente
							REPLACE TFP_CODINT 	With FwFldGet("TFQ_DESTIN")		
							REPLACE TFP_MOVIM 	With "1"								//Saldo Empresa		
							REPLACE TFP_CODMUN	With FwFldGet("TFQ_ITARMA")			
							REPLACE TFP_LOTE		With cLote
							REPLACE TFP_STATUS	With "1"								//Efetivada
							REPLACE TFP_DTHIST	With FwFldGet("TFQ_DMOVIM")
							REPLACE TFP_CODMOV	With FwFldGet("TFQ_CODIGO")	
						MsUnlock()
						ConfirmSX8()
					End Transaction
						
				EndIf	
			Case FwFldGet("TFQ_MOTIVO") == "3" //Descarte
				 
				 If FwFldGet("TFQ_ENTORI") == "1"
					//Atualiza o Saldo do Local Interno Selecionada para a Movimentação
					DbSelectArea("TFP")
					TFP->(DbSetOrder(2))
				Else
					//Atualiza o Saldo do Local de Alocação Selecionada para a Movimentação
					DbSelectArea("TFP")
					TFP->(DbSetOrder(4))
				EndIf
				
				DbSelectArea("TE2")
				TE2->(DbSetOrder(1))
				
				If TE2->(DbSeek(xFilial("TE2") + FwFldGet("TFQ_ITARMA")))
				
					If TFP->(DbSeek(xFilial("TFP") + FwFldGet("TFQ_ENTORI") + FwFldGet("TFQ_ORIMUN") + TE2->TE2_LOTE))
						cLote	:= TFP->TFP_LOTE
						Begin Transaction
							RecLock("TFP",.F.)
								REPLACE TFP_SALDO		With (TFP->TFP_SALDO - FwFldGet("TFQ_QTDMUN"))
							MsUnlock()
						End Transaction
						lContinua	:= .T.	
					EndIf
				EndIf
				
				//Inclui local de alocação da munição
				If lContinua
					Begin Transaction
						
						//Atualiza o Saldo do Local Interno Selecionada para a Movimentação
						TFP->(DbSetOrder(2))
						cEntDes := "1"
						
						RecLock("TFP",.T.)
						
							
							REPLACE TFP_FILIAL 	With xFilial("TFP")
							REPLACE TFP_CODIGO 	With GetSXENum("TFP","TFP_CODIGO")
							REPLACE TFP_ENTIDA 	With "1" 								//1=Empresa, 2= Cliente
							REPLACE TFP_CODINT 	With FwFldGet("TFQ_DESTIN")		
							REPLACE TFP_MOVIM 	With "8"								//Saldo Empresa		
							REPLACE TFP_SALDO		With FwFldGet("TFQ_QTDMUN")
							REPLACE TFP_CODMUN	With FwFldGet("TFQ_ITARMA")			
							REPLACE TFP_LOTE		With cLote
							REPLACE TFP_STATUS	With "1"								//Efetivada
							REPLACE TFP_DTHIST	With FwFldGet("TFQ_DMOVIM")
							REPLACE TFP_CODMOV	With FwFldGet("TFQ_CODIGO")	
						
						MsUnlock()
						ConfirmSX8()
					End Transaction
						
				EndIf	
		EndCase				
EndCase

RestArea(aAreaTFP)
RestArea(aAreaTE2)

Return(lRet)
//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880IniPad

Inicializador do local de origem da munição

@author Serviços
@since 20/08/13
@version P11 R9

@return ExpC:Descrição do Local de origem
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880IniPad(cEntOri,cOriMun)
Local cDesc 	:= ""
Local aArea	:= GetArea()

If !INCLUI .And. !Empty(cENTORI) .And. !Empty(cORIMUN)

	Do Case
		Case cEntOri == "2"

			cDesc := Alltrim(Posicione("ABS",1,xFilial("ABS")+ cOriMun ,"ABS_DESCRI"))

		Case cEntOri == "1"
	
			cDesc := Alltrim(Posicione("TER",1,xFilial("TER")+ cOriMun ,"TER_DESCRI"))
	
	EndCase
	
EndIf

RestArea(aArea)

Return(cDesc)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At880IniLote

Inicializador do Lote da munição

@author Serviços
@since 20/08/13
@version P11 R9

@return ExpC:Descrição do Lote
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At880IniLote(cITMOV,cITARMA)
Local cDesc 	:= ""
Local aArea	:= GetArea()

If !Inclui .And. !Empty(cITMOV) .And. !Empty(cITARMA)
	If cITMOV == "3"
		cDesc := Posicione("TE2",1,xFilial("TE2") + cITARMA ,"TE2->TE2_LOTE") 
	EndIf	
EndIf

RestArea(aArea)

Return(cDesc)