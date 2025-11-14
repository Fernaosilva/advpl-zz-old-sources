#include "GCPA320.CH"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "FWEVENTVIEWCONSTS.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} Model
Manutencao de Saldo do Sistema de Registro de Precos

@author Alex Egydio
@since 10/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oModel
 // Cria a estrutura a ser usada no Modelo de Dados
Local oStruCPH := FWFormStruct( 1,'CPH' ) 
Local oStruCPI := FWFormStruct( 1,'CPI' )
Local oStruCPE := FWFormStruct( 1,'CPE' )
//Estruturas auxiliares
Local oStruCO1 := FWFormStruct( 1,'CO1' )
Local oStruCO2 := FWFormStruct( 1,'CO2' )
Local oStruCO3 := FWFormStruct( 1,'CO3' )

oStruCPI:AddField( ;                                                  
                        AllTrim('') , ; 			// [01] C Titulo do campo
                        AllTrim('') , ; 			// [02] C ToolTip do campo
                        'CPI_LEGEND' , ;               // [03] C identificador (ID) do Field
                        'C' , ;                     // [04] C Tipo do campo
                        50 , ;                      // [05] N Tamanho do campo
                        0 , ;                       // [06] N Decimal do campo
                        NIL , ;                     // [07] B Code-block de validação do campo
                        NIL , ;                     // [08] B Code-block de validação When do campo
                        NIL , ;                     // [09] A Lista de valores permitido do campo
                        NIL , ;                     // [10] L Indica se o campo tem preenchimento obrigatório
                        { || IIF(!Inclui .And. CPI->CPI_TIPO == '1',"BR_AZUL","BR_AMARELO") } , ;  		// [11] B Code-block de inicializacao do campo
                        NIL , ;                     // [12] L Indica se trata de um campo chave
                        NIL , ;                     // [13] L Indica se o campo pode receber valor em uma operação de update.
                        .T. )                       // [14] L Indica se o campo é virtual

oModel := MPFormModel():New('GCPA320', /*bPreValidacao*/, /*bPosValidacao*/, {|oModel|GCP320Grv(oModel)} /*bCommit*/, /*bCancel*/ )
// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields( 'CPHMASTER',/*cOwner*/  , oStruCPH, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
oModel:AddFields( 'CO1MASTER', 'CPHMASTER', oStruCO1, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )

oModel:AddGrid( 'CPIDETAIL'  , 'CPHMASTER', oStruCPI, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
oModel:AddGrid( 'CO2DETAIL'  , 'CPIDETAIL', oStruCO2, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
oModel:AddGrid( 'CO3DETAIL'  , 'CO2DETAIL', oStruCO3, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
oModel:AddGrid( 'CPEDETAIL'  , 'CPIDETAIL', oStruCPE, /*bPreValidacao*/, /*{|oMode| GCP320Pos(oModel) }/*bPosValidacao*/, /*bCarga*/ )

oModel:SetRelation('CO1MASTER', { {'CO1_FILIAL','xFilial("CO1")'},{ 'CO1_CODEDT', 'CPH_CODEDT' }, { 'CO1_NUMPRO', 'CPH_NUMPRO' } }, CO1->(IndexKey(1)) )
oModel:SetRelation('CPIDETAIL', { {'CPI_FILIAL','xFilial("CPI")'},{ 'CPI_CODEDT', 'CPH_CODEDT' }, { 'CPI_NUMPRO', 'CPH_NUMPRO' } }, CPI->(IndexKey(1)) )
oModel:SetRelation('CO2DETAIL', { {'CO2_FILIAL','xFilial("CO2")'},{ 'CO2_CODEDT', 'CPH_CODEDT' }, { 'CO2_NUMPRO', 'CPH_NUMPRO' } }, CO2->(IndexKey(1)) )
oModel:SetRelation('CO3DETAIL' ,{ {'CO3_FILIAL','xFilial("CO3")'},{ 'CO3_CODEDT', 'CPH_CODEDT' }, { 'CO3_NUMPRO', 'CPH_NUMPRO' }, { 'CO3_CODPRO', 'CO2_CODPRO' } }, CO3->(IndexKey(3)) )
oModel:SetRelation('CPEDETAIL', { {'CPE_FILIAL','xFilial("CPE")'},{ 'CPE_CODORG', 'CPI_CODORG' }, { 'CPE_TIPO', 'CPI_TIPO' }, { 'CPE_CODEDT', 'CPH_CODEDT' }, { 'CPE_NUMPRO', 'CPH_NUMPRO' },{ 'CPE_CODPRO', 'CPI_CODPRO' } }, CPE->(IndexKey(1)) )

oStruCPI:AddField(STR0001,STR0002 , 'CPI_DSCPRO', 'C',50,,,,,,FWBuildFeature( STRUCT_FEATURE_INIPAD, 'POSICIONE( "SB1", 1, xFilial("SB1")+CPI_CODPRO, "B1_DESC" )'),,.T.,.T. )//'Desc. Prod'//'Descrição do produto'

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription( STR0003 )	//"Manutenção de Saldo"

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( 'CPHMASTER' ):SetDescription( STR0004 )		//"Ata"
oModel:GetModel( 'CPIDETAIL' ):SetDescription( STR0005 )		//"Participantes"
oModel:GetModel( 'CPEDETAIL' ):SetDescription( STR0006 )			//"Reservas"

oModel:GetModel( 'CPHMASTER' ):SetOnlyView(.T.)
oModel:GetModel( 'CO1MASTER' ):SetOnlyView(.T.)
//oModel:GetModel( 'CPIDETAIL' ):SetOnlyView(.T.)
oModel:GetModel( 'CO2DETAIL' ):SetOnlyView(.T.)
oModel:GetModel( 'CO3DETAIL' ):SetOnlyView(.T.)

oModel:GetModel( 'CPEDETAIL' ):SetOptional(.T.)
oModel:GetModel( 'CO3DETAIL' ):SetOptional(.T.)

oModel:GetModel( 'CPEDETAIL' ):SetNoInsertLine(.T.)
oModel:GetModel( 'CPEDETAIL' ):SetNoDeleteLine(.T.)

oModel:GetModel( 'CPIDETAIL' ):SetNoInsertLine(.T.)
oModel:GetModel( 'CPIDETAIL' ):SetNoDeleteLine(.T.)
oModel:GetModel( 'CPIDETAIL' ):SetNoUpdateLine(.T.)

//--Apenas Reservas não consumidas
oModel:GetModel('CPEDETAIL'):SetLoadFilter({{'CPE_OK',"'F'",MVC_LOADFILTER_EQUAL}})

Return oModel

//-------------------------------------------------------------------
/*{Protheus.doc} ViewDef
Manutencao de Saldo do Sistema de Registro de Precos

@author Alex Egydio
@since 10/09/2013
@version P11.90
*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel := ModelDef()

Local oStrCPH:= FWFormStruct(2, 'CPH' )
Local oStrCPI:= FWFormStruct(2, 'CPI' )
Local oStrCPE:= FWFormStruct(2, 'CPE' )

oStrCPI:AddField( ;                                                            // Ord. Tipo Desc.
                                               'CPI_LEGEND' , ;                    // [01] C Nome do Campo
                                               '00' , ;                         // [02] C Ordem
                                               AllTrim('') , ;				   	// [03] C Titulo do campo
                                               AllTrim( 'Teste Bitmap' ) , ;   	// [04] C Descrição do campo
                                               { 'teste bitmap' } , ;           // [05] A Array com Help
                                               'C' , ;                          // [06] C Tipo do campo
                                               '@BMP' , ;                       // [07] C Picture
                                               NIL , ;                          // [08] B Bloco de Picture Var
                                               '' , ;                           // [09] C Consulta F3
                                               .F. , ;                          // [10] L Indica se o campo é evitável
                                               NIL , ;                          // [11] C Pasta do campo
                                               NIL , ;                          // [12] C Agrupamento do campo
                                               NIL , ;                          // [13] A Lista de valores permitido do campo (Combo)
                                               NIL , ;                          // [14] N Tamanho Maximo da maior opção do combo
                                               NIL , ;                          // [15] C Inicializador de Browse
                                               .T. , ;                          // [16] L Indica se o campo é virtual
                                               NIL )                            // [17] C Picture Variável

oView := FWFormView():New()
oView:SetModel(oModel)

oView:AddField('VIEW_CPH', oStrCPH,'CPHMASTER' )
oView:AddGrid('VIEW_CPI' , oStrCPI,'CPIDETAIL')
oView:AddGrid('VIEW_CPE' , oStrCPE,'CPEDETAIL')

oStrCPI:AddField( 'CPI_DSCPRO','09',STR0007,STR0008,, 'Get',,,,.F. )//'Desc. Produto'//'Descrição do Produto'

oView:CreateHorizontalBox( 'SUPERIOR', 30)
oView:CreateHorizontalBox( 'INTERMEDIARIO',30)
oView:CreateHorizontalBox( 'INFERIOR', 40)

oView:SetOwnerView('VIEW_CPH','SUPERIOR')
oView:SetOwnerView('VIEW_CPI','INTERMEDIARIO')
oView:SetOwnerView('VIEW_CPE','INFERIOR')

oView:EnableTitleView('VIEW_CPI' , 'Participantes' ) 
oView:EnableTitleView('VIEW_CPE' , 'Reservas' ) 

oView:SetNoDeleteLine('VIEW_CPE')
oView:SetNoInsertLine('VIEW_CPE')

oView:SetNoUpdateLine('VIEW_CPI')
oView:SetNoDeleteLine('VIEW_CPI')
oView:SetNoInsertLine('VIEW_CPI')

oView:SetViewProperty('VIEW_CPH' , 'ONLYVIEW' )
oView:SetViewProperty('VIEW_CPI' , 'ONLYVIEW' )

//-- Remove Fields
oStrCPH:RemoveField( 'CPH_AVAL' )
oStrCPH:RemoveField( 'CPH_JUSTIF' )
oStrCPH:RemoveField( 'CPH_ETAPA' )
oStrCPH:RemoveField( 'CPH_STATUS' )
oStrCPH:RemoveField( 'CPH_NUMPRO' )
oStrCPH:RemoveField( 'CPH_CODEDT' )
oStrCPH:RemoveField( 'CPH_VGATAF' )
oStrCPH:RemoveField( 'CPH_VGATAI' )

oStrCPH:RemoveField( 'CPH_DTPB1' )
oStrCPH:RemoveField( 'CPH_CANAL1' )
oStrCPH:RemoveField( 'CPH_DTPB2' )
oStrCPH:RemoveField( 'CPH_CANAL2' )
oStrCPH:RemoveField( 'CPH_DTPB3' )
oStrCPH:RemoveField( 'CPH_CANAL3' )
oStrCPH:RemoveField( 'CPH_DTPB4' )
oStrCPH:RemoveField( 'CPH_CANAL4' )

oStrCPI:RemoveField( 'CPI_LOTE' )
oStrCPI:RemoveField( 'CPI_NUMPRO' )
oStrCPI:RemoveField( 'CPI_CODEDT' )
oStrCPI:RemoveField( 'CPI_TIPO' )

oStrCPE:RemoveField( 'CPE_NUMPRO' )
oStrCPE:RemoveField( 'CPE_CODEDT' )
oStrCPE:RemoveField( 'CPE_TIPO' )
oStrCPE:RemoveField( 'CPE_DESORG' )
oStrCPE:RemoveField( 'CPE_CODORG' )
oStrCPE:RemoveField( 'CPE_LOTE' )
oStrCPE:RemoveField( 'CPE_NUMATA' )
oStrCPE:RemoveField( 'CPE_CODPRO' )

oStrCPE:SetProperty('*', 	MVC_VIEW_CANCHANGE,.F.)
oStrCPE:SetProperty('CPE_OK', 	MVC_VIEW_CANCHANGE,.T.)

oView:AddUserButton(STR0009, 'CLIPS', {|oView|  A320Legend()})//"Legenda"

Return oView



//-------------------------------------------------------------------
/*/{Protheus.doc} GCP320Grv()
Funcao para gerar documentos e gravar manutencao dos saldos.	

@author alexandre.gimenez	
@since 16/12/2013
@version 1.0
@return Nil
/*/
//--------------------------------------------------------------------
Static Function GCP320Grv(oModel)
Local lRet 		:= .T.
Local oModOrg		:= oModel:GetModel("CPIDETAIL")
Local oModRes		:= oModel:GetModel("CPEDETAIL")
Local oModAta		:= oModel:GetModel("CPHMASTER")
Local oModCO2		:= oModel:GetModel("CO2DETAIL")
Local oModCO3		:= oModel:GetModel("CO3DETAIL")
Local aPedidos		:= {}
Local aDados		:= {}
Local aQuebra		:= {}
local aOrgao		:= {}
Local cOrgao		:= ""
Local cQuebra		:= ""
Local lNewItem	:= .T.
Local nX			:= 0
Local nY			:= 0
Local nXP			:= 0
Local nYP			:= 0
Local nC			:= 0	
local nPos			:= 0

Local cC7Item		:= ""
Local cC7Num		:= ""
Local aCab			:= {}
Local aItens		:= {}
Local aCTBEnt		:= If(FindFunction("CTBEntArr"),CTBEntArr(),{})
Local oModel300  	:= Nil
Local lGeraCtr	:= .F.
Local lGeraPed	:= .F.    
Local aForns		:= {}

Private lMsErroAuto := .F.
Private lMsHelpAuto := .T.


oModOrg:SetNoUpdateLine(.F.)

// aQuebra[1] = Orgao
// aQuebra[2] = Produto
// aQuebra[3] = Quantidade

For nX := 1 to oModOrg:Length()
	oModOrg:Goline(nX)
	If oModAta:GetValue("CPH_CODORG") == oModOrg:GetValue("CPI_CODORG") //-- Somente orgao Gerenciador
		For nY := 1 To oModRes:Length()
			oModRes:GoLine(nY)
			If oModRes:GetValue('CPE_TIPDOC') == '1' .And. oModRes:GetValue('CPE_OK') 
				lGeraCtr := .T.
				
				For nXP:= 1 To oModCO2:Length()
					oModCO2:GoLine(nXP)				
					If oModCO2:GetValue('CO2_CODPRO') == oModOrg:GetValue("CPI_CODPRO")
						For nYP := 1 To oModCO3:Length()
							oModCO3:GoLine(nYP)
							If 	oModCO3:GetValue('CO3_STATUS') == '5'
								Aadd(aForns, {oModCO3:GetValue('CO3_CODIGO'), oModCO3:GetValue('CO3_LOJA')})
							EndIf		
						Next nYP
					EndIf				
				Next nXP		
									
			ElseIf oModRes:GetValue('CPE_TIPDOC') == '2' .And. oModRes:GetValue('CPE_OK')
				lGeraPed := .T.	
			EndIf			
		Next nY
	EndIf		
Next nX	
 
Begin Transaction 

	If lGeraCtr
		lRet := GCP200Ctrs(oModel,'', aForns)	
	EndIf
	
	If !lRet
		DisarmTransaction()
	EndIf
	
	If lRet
		If lGeraPed
			For nX := 1 to oModOrg:Length()
				oModOrg:Goline(nX)
				lNewItem	:= .T.
				For nY := 1 to oModRes:Length()
					oModRes:GoLine(nY)
					If !Empty(oModRes:GetValue("CPE_ITEM"))
						If oModRes:GetValue("CPE_OK") .And. oModRes:GetValue('CPE_TIPDOC') == '2'//-- Apenas Itens marcados e pedido
							If oModAta:GetValue("CPH_CODORG") == oModOrg:GetValue("CPI_CODORG") //-- Somente orgao Gerenciador
								If lNewItem //-- Primeiro vez Cria Registro
									lNewItem := .F.
									aAdd(aQuebra,{oModOrg:GetValue("CPI_CODORG"),oModOrg:GetValue("CPI_CODPRO"),oModRes:GetValue("CPE_QUANT")})
								Else //-- Depois so Atualiza.
									aQuebra[Len(aQuebra)][3] +=  oModRes:GetValue("CPE_QUANT")
								EndIf	
							EndIf												
						EndIf
					EndIf
				Next nY
			Next nX
			
			oModOrg:SetNoUpdateLine(.F.)
			
			//-- Orgao para gerar Pedido
			For nX := 1 to Len(aQuebra)
				If cOrgao != aQuebra[nX,1]
					cOrgao := aQuebra[nX,1]
					aAdd(aOrgao,cOrgao)
				EndIf
			next nX
			
			aDados := GCPXPedCV()
				//aDados
				//-- 1. Codigo do fornecedor
				//-- 2. Loja do fornecedor
				//-- 3. Codigo do produto 
				//-- 4. Quantidade
				//-- 5. Preço unitario
				//-- 6. Codigo do edital
				//-- 7. Numero do processo
				//-- 8. Centro de custo
				//-- 9. Conta contabil
				//-- 11. Item de conta
				//-- 10. Classe de valor
				//-- 12. Solicitacao
				//-- 13. Item
				//-- 14. Filial de Entrega
				//-- 15. Lote
				//-- [Ultima Pos] == Condição de Pagamento
				
				//-- Monta Estrtura de pedidos para cada Orgao
			For nX := 1 to Len(aOrgao)
				aPedidos := {} 
				cQuebra := ""
				For nY := 1 to Len(aDados)
					//-- Busca se dados de pedido é necessario para orgao 
					If ( nPos := aScan( aQuebra,{|x| x[1] == aOrgao[nX] .and. x[2] = aDados[nY,3]  }) ) > 0 
						aAdd(aPedidos,aDados[nY]) 
						aPedidos[Len(aPedidos),4] := aQuebra[nPos,3] //-- Altera Quantidade.
						// Busca Condição de pagamento
						SA2->(dbSetOrder(1))
						If SA2->( dbSeek( xFilial("SA2")+aDados[nY,1]+aDados[nY,2]) ) .AND. !Empty(SA2->A2_COND)
							aAdd(aPedidos[Len(aPedidos)] , SA2->A2_COND ) 
						Else
							lRet:= .F.
							Help('',1,'A320NOCPAGTO',,STR0010+AllTrim(aDados[nY,1])+STR0011+AllTrim(aDados[nY,2])+ STR0012,4,1)//'O fornecedor:'//' Loja:'//' não possui condição de pagamento cadastrada. Por Favor cadastre para gerar pedido de compra.'
							Exit 
						EndIf			
					EndIf
				Next nY
				
				If !lRet
					Exit
				Else
				//Rotina automatica dos pedidos
					For nXP := 1 to Len(aPedidos)
						If cQuebra != aPedidos[nXP,1]+aPedidos[nXP,2]
							cQuebra := aPedidos[nXP,1]+aPedidos[nXP,2]
							//-- Preenche cabecalho
							cC7Item := StrZero(0,TamSX3("C7_ITEM")[1])
							cC7Num	 := CriaVar("C7_NUM",.T.)
							aCab   	:= {}
							aItens	:= {}
							AAdd(aCab,{"C7_NUM"	,    cC7Num			,NIL})
							AAdd(aCab,{"C7_EMISSAO", dDataBase			,NIL})
							AAdd(aCab,{"C7_FORNECE", aPedidos[nXP,1]	,NIL})
							AAdd(aCab,{"C7_LOJA"   , aPedidos[nXP,2]	,NIL})
							AAdd(aCab,{"C7_CONTATO", " "					,NIL})
							AAdd(aCab,{"C7_COND"   , aPedidos[nXP,len(aPedidos[nXP])] ,NIL})
							AAdd(aCab,{"C7_FILENT" , cFilAnt    		,NIL})	
						EndIf
						cC7Item := Soma1(cC7Item)
						//-- Preenche itens
						aAdd(aItens,{})
						aAdd(aTail(aItens), {"C7_ITEM"		, cC7Item  		, Nil} ) 
						aAdd(aTail(aItens), {"C7_PRODUTO"	, aPedidos[nXP,3]		, Nil} ) 
						aAdd(aTail(aItens), {"C7_NUMSC"		, aPedidos[nXP,12]	, NIL} )
						aAdd(aTail(aItens), {"C7_ITEMSC"	, aPedidos[nXP,13]	, NIL} )
						aAdd(aTail(aItens), {"C7_QUANT"		, aPedidos[nXP,4]	, Nil} ) 
						aAdd(aTail(aItens), {"C7_PRECO"		, aPedidos[nXP,5]	, Nil} ) 
						aAdd(aTail(aItens), {"C7_OBS"		, aOrgao[nX]	, Nil} ) 
						aAdd(aTail(aItens), {"C7_CODED"		, aPedidos[nXP,6]	, Nil} )	
						aAdd(aTail(aItens), {"C7_NUMPR" 	, aPedidos[nXP,7]	, Nil} ) 
						aAdd(aTail(aItens), {"C7_CC"			, aPedidos[nXP,8]	, Nil} )
						aAdd(aTail(aItens), {"C7_CONTA"		, aPedidos[nXP,9]	, Nil} )
						aAdd(aTail(aItens), {"C7_ITEMCTA"	, aPedidos[nXP,10], Nil} )
						aAdd(aTail(aItens), {"C7_CLVL"		, aPedidos[nXP,11], Nil} )
						aAdd(aTail(aItens), {"C7_GCPLT"	, aPedidos[nXP,15]	, Nil} )
						
						For nYP := 1 To Len(aCTBEnt)
							If Len(aDados[nXP])>16 .And. SC7->(FieldPos("C7_EC" +aCTBEnt[nYP] +"CR")) > 0 
								aAdd(aTail(aItens),{"C7_EC"+aCTBEnt[nYP]+"CR", aPedidos[nXP,14 + (nYP * 2)],Nil})
								aAdd(aTail(aItens),{"C7_EC"+aCTBEnt[nYP]+"DB", aPedidos[nXP,15 + (nYP * 2)],Nil})   
							EndIf
						Next nYP
						
						//-- Valida se quebra no proximo e gera pedidos
						If nXP == Len(aPedidos) .Or. cQuebra != aPedidos[nXP+1,1]+aPedidos[nXP+1,2]
							lMsErroAuto := .F.
							lMsHelpAuto := .T.
							MsgRun(STR0013+Alltrim(aOrgao[nX]),, {||MSExecAuto({|v,x,y,z| MATA120(v,x,y,z)},1,aCab,aItens,3)}) //"Gerando Pedido de Compra"//"Gerando Pedido de Compra para o Orgao: "
							If lMsErroAuto
								MostraErro()
								lRet := .F.																	
								Exit
							Else			
								// Grava Pedido gerado
								For nYP := 1 to Len(aItens)
									nPos := MTFindMVC(oModOrg,{{"CPI_CODORG",aOrgao[nX]},{"CPI_CODPRO",aItens[nYP,2,2]}})
									oModOrg:GoLine(nPos)
									For nC := 1 to oModRes:Length()
										oModRes:GoLine(nC)
										If oModRes:GetValue("CPE_OK") .And. oModRes:GetValue("CPE_TIPDOC") == '2'//-- Apenas Itens marcados e Pedido de caompra
											oModRes:LoadValue("CPE_DOCMOV",cC7Num)
										EndIf
									Next nC
								Next nYP 
							EndIf
						EndIf
					Next nXP
				EndIf
				
				If !lRet
					DisarmTransaction()
					Exit
				EndIf
			Next nX		
		EndIf
	EndIf			
End Transaction

If lRet
	For nX := 1 to oModOrg:Length()
		oModOrg:Goline(nX)				
		For nY := 1 to oModRes:Length()
			oModRes:GoLine(nY)
			If !Empty(oModRes:GetValue("CPE_ITEM"))
				If oModRes:GetValue("CPE_OK")// .And. oModRes:GetValue('CPE_TIPDOC') == '2'//-- Apenas Itens marcados e pedido
					//If oModAta:GetValue("CPH_CODORG") == oModOrg:GetValue("CPI_CODORG") //-- Somente orgao Gerenciador							
						//-- Mudar para Baixa
					If oModRes:GetValue("CPE_TIPMOV") == '1'//--Reserva
						oModRes:LoadValue("CPE_TIPMOV",'2')
						oModOrg:SetVaLue("CPI_QTDRES",oModOrg:GetVaLue("CPI_QTDRES")- oModRes:GetValue("CPE_QUANT") )
						oModOrg:SetVaLue("CPI_QTDCON",oModOrg:GetVaLue("CPI_QTDCON")+ oModRes:GetValue("CPE_QUANT") )
						//-- Mudar para reserva
					ElseIf oModRes:GetValue("CPE_TIPMOV") == '2'//--Baixa
						oModRes:LoadValue("CPE_TIPMOV",'1')
						oModOrg:SetVaLue("CPI_QTDRES",oModOrg:GetVaLue("CPI_QTDRES")+ oModRes:GetValue("CPE_QUANT") )
						oModOrg:SetVaLue("CPI_QTDCON",oModOrg:GetVaLue("CPI_QTDCON")- oModRes:GetValue("CPE_QUANT") )
					EndIf						
				EndIf
			EndIf				
		Next nY
	Next nX
EndIf

				
If lRet
	FwFormCommit(oModel)
EndIf	
	
Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} A320Legend()
Funcao para mostrar legendas.	

@author alexandre.gimenez	
@since 16/12/2013
@version 1.0
@return Nil
/*/
//--------------------------------------------------------------------
Function A320Legend()
Local aLeg             := {}

aAdd(aLeg,{"BR_AZUL"     	,STR0014})	//"Participante"
aAdd(aLeg,{"BR_AMARELO"  	,STR0015 })//"Carona"

BrwLegenda(STR0016,STR0017,aLeg) //"Legenda"//"Orgao"

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} A320GetQtC()
Funcao que retorna a quantidade do produto para os itens que gerarão contrato.	

@author matheus.raimundo
@since 16/12/2013
@version 1.0
@return Nil
/*/
//--------------------------------------------------------------------
Function A320GetQtC(oModel, cCodPro)
Local oModCPE		:= oModel:GetModel("CPEDETAIL")
Local oModCPH		:= oModel:GetModel("CPHMASTER")
Local oModCPI		:= oModel:GetModel("CPIDETAIL")
Local nI			:= 0
Local nI2			:= 0
Local nQuant		:= 0
Local aSaveLines	:= FWSaveRows()


For nI := 1 To oModCPI:Length()
	oModCPI:GoLine(nI)
	If oModCPH:GetValue("CPH_CODORG") == oModCPI:GetValue("CPI_CODORG") //-- Somente orgao Gerenciador		
		For nI2 := 1 To oModCPE:Length()
			oModCPE:GoLine(nI2)

			If oModCPE:GetValue('CPE_TIPDOC') == '1' .And. oModCPE:GetValue('CPE_OK') .And. oModCPE:GetValue('CPE_CODPRO') == cCodPro    
				nQuant := nQuant + oModCPE:GetValue('CPE_QUANT')
			EndIf		 
		Next nI2
	EndIf		
Next nI
		 

FWRestRows( aSaveLines )
Return nQuant
