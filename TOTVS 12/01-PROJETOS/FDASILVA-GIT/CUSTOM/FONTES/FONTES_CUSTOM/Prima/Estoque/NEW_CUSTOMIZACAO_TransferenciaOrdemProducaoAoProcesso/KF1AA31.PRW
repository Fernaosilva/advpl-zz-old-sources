#INCLUDE "RWMAKE.CH"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"

/** ------------------------------------------------------------------------------------------
{Protheus.doc} KF1AA31
WorkProcess
Gerenciamento de Rotas e Regras de Movimentos de Materiais
Atua no resultado do processamento do modelo P01A0MF

@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso: KF1AA31 

------------------------------------------------------------------------------------------ **/
User Function KF1AA31()


Local oBrowse := FWMBrowse():New()                     
Local nRet 			:= 0
Local aButtons 			:= {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.T.,"Confirmar Movimentação"},{.T.,"Cancelar"},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}}
Local nRegistrosProcessados				:= 0
Private aA1ARQTRF_ReportHeader	:= {}
// Tratamento de cores no Browse
oBrowse:AddLegend( "Substr(ARQTRF->P00SERAPRO,1,3) ='SIM'"   , "GREEN" , "Material sera movimentado" )
oBrowse:AddLegend( "Substr(ARQTRF->P00SERAPRO,1,3) ='NAO'"   , "RED"   , "Impedimento de Movimentacao de Materiais" )

nRet := FWExecView('Materiais Para Movimentação/Avaliação'	 																												,'KF1AA31'	,MODEL_OPERATION_UPDATE		, , { || .T. }	, , ,aButtons )
If nRet <> 0 // O Status 0 informa que usuario Confirmou 
			Return(NIL)
Endif

// Informa a quantidades de registros validos para serem processados
dbSelectArea("ARQTRF")
dbGotop()
While !eof()
						If Substr(P00SERAPRO,1,3) ="SIM"
									nRegistrosProcessados	:= nRegistrosProcessados + 1
						Endif
						dbSkip()
Enddo

If nRegistrosProcessados = 0
			MsgBox("Não foi encontrado registros validos para processamento")
			Return(NIL)
Else
	  If MsgYesNo("Confirma Processamento. " + StrZero(nRegistrosProcessados,5) + " Registros","Prima WorkProcess. suporte@primanet.com.br") = .F.
						Return Nil	  
			Endif			
			KF1AMF3()
Endif

Return Nil


Static Function MenuDef() 

// Tratamento de cores no Browse
oBrowse:AddLegend( "Substr(P00SERAPRO,1,3) ='SIM'"   , "GREEN" , "Material sera movimentado" )
oBrowse:AddLegend( "Substr(P00SERAPRO,1,3) ='NAO'"   , "RED"   , "Impedimento de Movimentacao de Materiais" )

Return aRotina








//-------------------------------------------------------------------
/*{Protheus.doc} ModelDef
Modelo de dados do Catalogo de personalizacoes 

@author Prima - Paulo Melo
@since 28/07/2009
@version P11
*/
//-------------------------------------------------------------------

Static Function ModelDef()

Local lAmb003ShowProcNane := .F.
Local oStruct1 := FKF1AA31BModelCriaModel("TMPP01ROTA")       // Gera a Estrutura do modelo de dados principal
Local oModel  := nil
Local cNameModel := "KF1AA31"

//-----------------------------------------
//Monta o modelo do formulario 
//-----------------------------------------
oModel := MPFormModel():New( 'KF1AA31M' , /*bPreValidacao*/, {|oModel|Fun108ModelGeralHeaderCamposValidaModel(oModel) } /*bPosValidacao*/         ,{|oModel|Fun107ModelGravaModel(oModel) } /*bCommit*/, {|oModel|Fun000MODELcancela(oModel)}/*bCancel*/ )
oModel:AddFields("KF1AA31_XX6", Nil/*cOwner*/, oStruct1 ,/*Pre-Validacao*/,/*Pos-Validacao*/,/*Carga*/)

oStruct1 := FWFormModelStruct():New()
oStruct1:AddTable("ARQTRF" ,{"A1B0PROCOD"}, "Resultado Envio Retorno Material Processo") 

// Itens da Grid
oStruct1 := FKF1AA31BModelCriaModel("ARQTRF")                   // Estrutura de visualizacao do cabecalho
//	Original oModel:AddGrid( 'KF1AA31_XX7', 'KF1AA31_XX6'	, oStruct1, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
			oModel:AddGrid( 'KF1AA31_XX7', 'KF1AA31_XX6'	, oStruct1, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, {|oModel|Fun109ModelGeralItensCamposValidaModel(oModel) }  /*bPosVal*/, /*BLoad*/ )

oModel:GetModel("KF1AA31_XX7"):SetNoInsertLine( .T. )
oModel:SetRelation("KF1AA31_XX7",{{"A1B0VERSAO","A1B0VERSAO"},{"A1B0PROCOD","A1B0PROCOD"},{"A1B0PREFIX","A1B0PREFIX"}},"A1B0VERSAO+A1B0PROCOD+A1B0PREFIX")

//----------------------------
// Valida a ativação do model
//----------------------------
oModel:SetVldActivate( { |oModel| Fun106ModelValidaAtivacaoModel( oModel ) } )

//---------------------------------
// Valida apos a Ativação do model
//---------------------------------
oModel:SetActivate( { |oModel| Fun105ModelAposAtivacaoModel( oModel ) } )

Return(oModel)








//-------------------------------------------------------------------
/*{Protheus.doc} ViewDef
Interface do modelo de dados do Catalogo de personalizacoes 

@author Prima - Paulo Melo
@since 28/07/2009
@version P11
*/
//-------------------------------------------------------------------

Static Function ViewDef()

Local oView      	:= Nil                                         // Objeto da View
Local oModel     	:= FWLoadModel("KF1AA31")      // Objeto do Modelo de Dados
Local oStruct2 			:= FKF1AA31CMODELCriaView("ARQTRF")                   // Estrutura de visualizacao do cabecalho

oView := FWFormView():New()
oView:SetModel(oModel)   
oView:EnableControlBar(.T.)      

oView:AddGrid( "KF1AA31_XX7" , oStruct2 )
oView:CreateHorizontalBox( "ITEMS" , 100 )
oView:SetOwnerView( "KF1AA31_XX7" , "ITEMS" )  // com erro oView:SetOwnerView( "KA" , "ITEMS" )

// Limpo os botões
oView:aUserButtons := {}
// Adiciona uma nova opção ao menu "Ações Relacionadas"

oView:AddUserButton("-Relatorio - Materiais Apresentados"                      	,"" ,{|| Fun050Seletor("FUN050SELETOR_100_MATERIAL_APRESENTADOS")}) 
oView:AddUserButton("-Saldos Materiais    "                         												,"" ,{|| Fun050Seletor("FUN050SELETOR_120_SALDOS_MATERIAIS")})
oView:AddUserButton("Marcar como Cancelado"                         												,"" ,{|| Fun050Seletor("FUN050SELETOR_145_MARCAR_COMO_CANCELADO")}) 
oView:AddUserButton("Desmarcar como Cancelado"                         									,"" ,{|| Fun050Seletor("FUN050SELETOR_150_DESMARCAR_CANCELADO")}) 



//Força o fechamento da janela na confirmação
oView:SetCloseOnOk({||.T.})

// oBrowse:SetSeek (.F.)
//		oView:SetWalkThru(.F.)
//		oView:SetAmbiente(.F.)  


// NAO FUNCIOUNOU oBrowse:AddLegend( "Substr(P00SERAPRO,1,3) ='SIM'"   , "GREEN" , "Material sera movimentado" )
// oBrowse:AddLegend( "Substr(P00SERAPRO,1,3) ='NAO'"   , "RED"   , "Impedimento de Movimentacao de Materiais" )

Return oView                    













/** ------------------------------------------------------------------------------------------
{Protheus.doc} Fun102ModelValidaCampos
Gerenciamento de Inclusão de novos Po/Itens a Invoice
Valida a quantidade selecionada no Grid

@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  5.00.00
@Uso: KF1AA31
------------------------------------------------------------------------------------------ **/
Static Function Fun102ModelValidaCampos(oRecModel,y,z)


Local cArea						        := GetArea()
Local lRet    				       := .T. 
Local	oModel					        :=	FWModelActive()	// Local oModel  := oRecModel:GetModel()
Local aSaveLines         := FWSaveRows()
Local oModelXX7			:=	oRecModel:GetModel('KF1AA31_XX7') 

Do Case
Case y = "P12QTENVIA"    // "Qtde.Para Envio ao processo
     If P12QTENVIA(z) = .F.
        RestArea( cArea )
        FWRestRows(aSaveLines)
        Return(.F.) 
      Endif		
Endcase

RestArea( cArea )
FWRestRows(aSaveLines)
Return(.T.) 



/** ------------------------------------------------------------------------------------------
{Protheus.doc} Fun103ModelWhenCampos
Gerenciamento de Master Regras de Mocimentos de Materiais
Valida todos os campos

@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  5.00.00
@Uso: KF1AA31
------------------------------------------------------------------------------------------ **/
Static Function Fun103ModelWhenCampos(oRecModel,y,z)

Local cArea						        := GetArea()
Local aSaveLines         := FWSaveRows()
Local oModel				         :=	FWModelActive()	// Local oModel  := oRecModel:GetModel()
Local lRet    			        := .T. 

RestArea( cArea )
FWRestRows(aSaveLines)
Return(lRet)






/** ------------------------------------------------------------------------------------------
{Protheus.doc} Fun104ModelIniCampos
Gerenciamento de Inclusão de novos Po/Itens a Invoice
Trata de inicializar valores do campo

@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  5.00.00
@Uso: KF1AA31
------------------------------------------------------------------------------------------ **/
Static Function Fun104ModelIniCampos(oRecModel,y,z) 

Local lAchouAtmazem	:= .F.
Local cRet    := ""
Local	oModel				:=	FWModelActive()	// Local oModel  := oRecModel:GetModel()
Local nOperation 		:= oRecModel:GetOperation()

Return(NIL)       












//-------------------------------------------------------------------
/*{Protheus.doc} Fun105ModelAposAtivacaoModel
Atua antes de apresentar a VIEW

Apos o model ser ativado
Como a chamada é feita em modo ALTERAR sera feita atualização com campo QTDITEM que conterar a quantidade de itens selecionados
Desta forma se usuario não alterar nenhum campo da Grid sera possivel gravar o resultado com o botao CONFIRME sinalizando 
que usuario concorda com a seleção. Se isto não for feito Totvs ira retornar com a mensagem de que "Formulario não necessita gravar. Não sofreu alteração
quando usuario confirmar a tela. Alterando o conteudo deste campo o Model ira considerar que hou alteração

Alem disto outras funcionalidades podem ser implementadas para tratar o Modelo


@author Prima - Paulo Melo
@since 28/07/2009
@version P11
*/
//-------------------------------------------------------------------

Static Function Fun105ModelAposAtivacaoModel(oModel)

Local oModelXX7							:=	oModel:GetModel('KF1AA31_XX7') 
Local cArea		     				:= GetArea()
Local lRet		      				:= .T.
Local nLinModel    			:= 0
Local aSaveLines 					:= FWSaveRows()
Local nRegNaoConforme	:= 0								// Contera numero de registros com não conformidade /e/ou impedimentos de movimentação

For nX9 := 1 To oModelXX7:Length() 
    oModelXX7:GoLine( nX9 )
    oModelXX7:SetValue('P56QTDITEM'  , StrZero(nX9,4) )	                   
Next nX9          

///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////// ETAPA DE SEGURANÇA. SUBMETE OS REGISTROS A VALIDAÇÕES / CRITICAS QUE PODEM TER ESCAPADO DAS CRITICAS PADRÃO   //////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

For nX9 := 1 To oModelXX7:Length() 
    oModelXX7:GoLine( nX9 )
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				// CODIGO DO MATERIAL																																																																																															//
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				// Verifica processos que não utilizam o modelo de cricica abaixo
									//-Conteudo
				If Empty(oModelXX7:GetValue("P02CODIGO"))
							oModelXX7:SetValue("P00SERAPRO"  , "NAO-Falta Codigo Material" )	                   				
							oModelXX7:SetValue("P18ACAO"  			, "[KF1AA31_1110]-Campo codigo do material sem conteudo" )	                   				
							oModelXX7:SetValue("CRITICA01"			, "FATAL" )	                   				
							Loop
				Endif
				//-Existencia no Cadastro de material
				dbSelectArea("SB1")
				dbSetOrder(1)
				dbGotop()
				If !dbSeek(xFilial("SB1") + oModelXX7:GetValue("P02CODIGO") )							
							oModelXX7:SetValue("P00SERAPRO"  , "NAO-Não Existe Codigo Material" )	                   				
							oModelXX7:SetValue("P18ACAO"  			, "[KF1AA31_1120]-Campo codigo do material não encontrado no cadastro" )	                   				
							oModelXX7:SetValue("CRITICA01"			, "FATAL" )	                   				
							oModelXX7:DeleteLine()
							Loop
				Endif
    
				////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				// CODIGO ARMAZENS																																																																																																		//
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				//-Conteudo
				If Empty(oModelXX7:GetValue("P05ARMO"))
							oModelXX7:SetValue("P00SERAPRO"  , "NAO-Falta Origem Armazem" )	                   				
							oModelXX7:SetValue("P18ACAO"  			, "[KF1AA31_1130]-Campo codigo Origem Armazem sem conteudo" )	                   				
							oModelXX7:SetValue("CRITICA01"			, "FATAL" )	                   				
							Loop
				Endif
				If Empty(oModelXX7:GetValue("P06ARMD"))
							oModelXX7:SetValue("P00SERAPRO"  , "NAO-Falta Destino Armazem" )	                   				
							oModelXX7:SetValue("P18ACAO"  			, "[KF1AA31_1140]-Campo codigo Destino Armazem sem conteudo" )	                   				
							oModelXX7:SetValue("CRITICA01"			, "FATAL" )	                   				
							Loop
				Endif

				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				// P11SALDOOR					- SB2-Saldo Atual Origem																																																																										//
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				//-VERIFCA A FUNÇÃO EM PROCESSAMENTO
				If oModelXX7:GetValue("P11SALDOOR") < 0
							oModelXX7:SetValue("P00SERAPRO"  , "NAO-Negativo Saldo Origem" )	                   				
							oModelXX7:SetValue("P18ACAO"  			, "[KF1AA31_1150]-Campo Saldo Origem esta com valor negativo" )	                   				
							oModelXX7:SetValue("CRITICA01"			, "FATAL" )	                   				
							Loop
				Endif

				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				// P29B8SALDO					- SB8-Qtd.Lote Origem																																																																													//
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				//-Conteudo
				
				If oModelXX7:GetValue("P29B8SALDO") < 0
							oModelXX7:SetValue("P00SERAPRO"  , "NAO-Negativo Saldo Lote Origem" )	                   				
							oModelXX7:SetValue("P18ACAO"  			, "[KF1AA31_1160]-Campo Saldo Lote Origem esta com valor negativo" )	                   				
							oModelXX7:SetValue("CRITICA01"			, "FATAL" )	                   				
							Loop
				Endif
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				// P30BFQUANT					- SBF-Saldo Endereco Origem																																																																							//
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				//-Conteudo
				If oModelXX7:GetValue("P30BFQUANT") < 0
							oModelXX7:SetValue("P00SERAPRO"  , "NAO-Negativo Saldo Endereco Origem" )	                   				
							oModelXX7:SetValue("P18ACAO"  			, "[KF1AA31_1170]-Campo Saldo Endereco Origem esta com valor negativo" )	                   				
							oModelXX7:SetValue("CRITICA01"			, "FATAL" )	                   				
							Loop
				Endif
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				// P60SLDREOR					- SB2-Saldo RESERVADO NA ORIGEM do material																																																							//
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				//-Conteudo
				If oModelXX7:GetValue("P60SLDREOR") < 0
							oModelXX7:SetValue("P00SERAPRO"  , "NAO-Negativo Saldo RESERVADO Origem" )	                   				
							oModelXX7:SetValue("P18ACAO"  			, "[KF1AA31_1180]-Campo Saldo RESERVADO Origem esta com valor negativo" )	                   				
							oModelXX7:SetValue("CRITICA01"			, "FATAL" )	                   				
							Loop
				Endif
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				// P10QTDCALC					- Qtd.Calculada																																																																																			//
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				//-Conteudo
				If oModelXX7:GetValue("P10QTDCALC") < 0
							oModelXX7:SetValue("P00SERAPRO"  , "NAO-Negativo Qtd.Calculada" )	                   				
							oModelXX7:SetValue("P18ACAO"  			, "[KF1AA31_1200]-Campo Qtd.Calculada esta com valor negativo" )	                   				
							oModelXX7:SetValue("CRITICA01"			, "FATAL" )	                   				
							Loop
				Endif
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				// P13FALTA					- FALTA																																																																																													//
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				//-Conteudo
				If oModelXX7:GetValue("P13FALTA") < 0
							oModelXX7:SetValue("P00SERAPRO"  , "NAO-Negativo FALTA" )	                   				
							oModelXX7:SetValue("P18ACAO"  			, "[KF1AA31_1210]-Campo Qtd.FALTA esta com valor negativo" )	                   				
							oModelXX7:SetValue("CRITICA01"			, "FATAL" )	                   				
							Loop
				Endif
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				// P09TRANSFE					- Qtde.Em Processo																																																																																//
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				//-Conteudo
				If oModelXX7:GetValue("P09TRANSFE") < 0
							oModelXX7:SetValue("P00SERAPRO"  , "NAO-Negativo Qtde.Em Processo" )	                   				
							oModelXX7:SetValue("P18ACAO"  			, "[KF1AA31_1220]-Campo Qtde.Em Processo esta com valor negativo" )	                   				
							oModelXX7:SetValue("CRITICA01"			, "FATAL" )	                   				
							Loop
				Endif
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				// P16SALDODE					- Saldo Atual Destino																																																																													//
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				//-Conteudo
				If oModelXX7:GetValue("P16SALDODE") < 0
							oModelXX7:SetValue("P00SERAPRO"  , "NAO-Negativo Saldo Atual Destino" )	                   				
							oModelXX7:SetValue("P18ACAO"  			, "[KF1AA31_1230]-Campo Saldo Atual Destino esta com valor negativo" )	                   				
							oModelXX7:SetValue("CRITICA01"			, "FATAL" )	                   				
							Loop
				Endif
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				// P31DB8SALD					- Saldo Lote destino																																																																													//
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				//-Conteudo
				If oModelXX7:GetValue("P31DB8SALD") < 0
							oModelXX7:SetValue("P00SERAPRO"  , "NAO-Negativo Saldo Lote destino" )	                   				
							oModelXX7:SetValue("P18ACAO"  			, "[KF1AA31_1240]-Campo Saldo Lote destino esta com valor negativo" )	                   				
							oModelXX7:SetValue("CRITICA01"			, "FATAL" )	                   				
							Loop
				Endif
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				// P32DBFQUAN					- Saldo Lote destino																																																																													//
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				//-Conteudo
				If oModelXX7:GetValue("P32DBFQUAN") < 0
							oModelXX7:SetValue("P00SERAPRO"  , "NAO-Negativo Saldo Endereco destino" )	                   				
							oModelXX7:SetValue("P18ACAO"  			, "[KF1AA31_1240]-Campo Saldo Endereco destino esta com valor negativo" )	                   				
							oModelXX7:SetValue("CRITICA01"			, "FATAL" )	                   				
							Loop
				Endif
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				// P32DBFQUAN					- Saldo Lote destino																																																																														//
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				//-Conteudo
				If oModelXX7:GetValue("P32DBFQUAN") < 0
							oModelXX7:SetValue("P00SERAPRO"  , "NAO-Negativo Saldo Endereco destino" )	                   				
							oModelXX7:SetValue("P18ACAO"  			, "[KF1AA31_1240]-Campo Saldo Endereco destino esta com valor negativo" )	                   				
							oModelXX7:SetValue("CRITICA01"			, "FATAL" )	                   				
							Loop
				Endif
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				// P61SLDREDE					- SB2-Saldo RESERVADO NO DESTINO do material																																																						//
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				//-Conteudo
				If oModelXX7:GetValue("P61SLDREDE") < 0
							oModelXX7:SetValue("P00SERAPRO"  , "NAO-Negativo Saldo RESERVADO DESTINO" )	                   				
							oModelXX7:SetValue("P18ACAO"  			, "[KF1AA31_1250]-Campo Saldo RESERVADO DESTINO esta com valor negativo" )	                   				
							oModelXX7:SetValue("CRITICA01"			, "FATAL" )	                   				
							Loop
				Endif
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				// P15CUSTOME					- Custo Medio																																																						//
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				//-Conteudo
				If oModelXX7:GetValue("P15CUSTOME") < 0
							oModelXX7:SetValue("P00SERAPRO"  , "NAO-Negativo Custo Medio" )	                   				
							oModelXX7:SetValue("P18ACAO"  			, "[KF1AA31_1260]-Campo Custo Medio esta com valor negativo" )	                   				
							oModelXX7:SetValue("CRITICA01"			, "FATAL" )	                   				
							Loop
				Endif
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				// P23TIPO					- Tipo Material																																																																																						//
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				//-Conteudo
				If Empty(oModelXX7:GetValue("P23TIPO"))
							oModelXX7:SetValue("P00SERAPRO"  , "NAO-Falta Codigo Tipo Material" )	                   				
							oModelXX7:SetValue("P18ACAO"  			, "[KF1AA31_1270]-Campo Falta Codigo Tipo Material sem conteudo" )	                   				
							oModelXX7:SetValue("CRITICA01"			, "FATAL" )	                   				
							Loop
				Endif
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				// P25GRUPO					- Grupo Material																																																																																				//
				//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				//-Conteudo
				If Empty(oModelXX7:GetValue("P25GRUPO"))
							oModelXX7:SetValue("P00SERAPRO"  , "NAO-Falta Codigo Grupo Material" )	                   				
							oModelXX7:SetValue("P18ACAO"  			, "[KF1AA31_1280]-Campo Falta Codigo Grupo Material sem conteudo" )	                   				
							oModelXX7:SetValue("CRITICA01"			, "FATAL" )	                   				
							Loop
				Endif
Next nX9          

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////// INICIA PROCESSO PARA CONTAR REGISTROS COM NÃO CONFORMIDADES ////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
nRegNaoConforme	:= 0
For nX9 := 1 To oModelXX7:Length() 
				oModelXX7:GoLine( nX9 )
				If SubStr(oModelXX7:GetValue("P00SERAPRO"),1,3) = "NAO"
							nRegNaoConforme	:= nRegNaoConforme	+ 1
				Endif
Next nX9          

If nRegNaoConforme	<> 0
   MsgInfo("[KF1AA31]-  POR FAVOR. SUA ATENÇÃO É NECESSARIA  " + substr(cUsuario,7,15) + ". Identificamos " + Str(nRegNaoConforme,5) + " Registros com Não Conformidades de processamento para sua avaliação." )
Endif

FWRestRows( aSaveLines )
Return lRet












//-------------------------------------------------------------------
/*{Protheus.doc} Fun106ModelValidaAtivacaoModel
Atua antes de apresentar a VIEW

Valida a ativação do model
Verifica se Model pode ser Processado
Deve retornar .T.=Pode ser processado    .F.=Não pode ser processado

Alem disto outras funcionalidades podem ser implementadas para tratar o Modelo

@author Prima - Paulo Melo
@since 28/07/2009
@version P11
*/
//-------------------------------------------------------------------

Static Function Fun106ModelValidaAtivacaoModel(oModel)
Local cArea		:= GetArea()
Local lRet		:= .T.

If oModel:GetOperation() == MODEL_OPERATION_UPDATE  
// Processe aqui, exemplo                                                  
EndIf 

RestArea(cArea)	
Return(lRet)










//-------------------------------------------------------------------
/*{Protheus.doc} Fun107ModelGravaModel
Grava resultados do Model e outras necessidades de gravação

Alem disto outras funcionalidades podem ser implementadas para tratar o Modelo

@author Prima - Paulo Melo
@since 28/07/2009
@version P11
*/
//-------------------------------------------------------------------
Static Function Fun107ModelGravaModel(oModel)

Local oModelXX7			:=	oModel:GetModel('KF1AA31_XX7') 
Local nx	        	 := 0
Local lRet					    := .T.
Local aSaveLines 		:= FWSaveRows()
Local nLinModel    := 0
Local cArea		      := GetArea()
LOcal cDOC         := ""
Local nRegistrosInformados:=  0

RestArea( cArea )
FWFormCommit( oModel )
Return(.T.)
















//-------------------------------------------------------------------
/*{Protheus.doc} Fun108ModelGeralHeaderCamposValidaModel
Grava resultados do Model e outras necessidades de gravação

Alem disto outras funcionalidades podem ser implementadas para tratar o Modelo

@author Prima - Paulo Melo
@since 28/07/2009
@version P11
*/
//-------------------------------------------------------------------
Static Function Fun108ModelGeralHeaderCamposValidaModel(oModel)

Local oModelXX7			 :=	oModel:GetModel('KF1AA31_XX7') 
Local nx	        	 := 0
Local lRet					    := .T.
Local aSaveLines 		:= FWSaveRows()
Local nLinModel    := 0
Local cArea		      := GetArea()

RestArea( cArea )
Return(.T.)











/** ------------------------------------------------------------------------------------------
{Protheus.doc} Fun109ModelGeralItensCamposValidaModel
Gerenciamento de Master Regras de Mocimentos de Materiais
Valida todos os campos

@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  5.00.00
@Uso: KF1AA31
------------------------------------------------------------------------------------------ **/
Static Function Fun109ModelGeralItensCamposValidaModel() 


Local cArea						:= GetArea()
Local	oModel				:=	FWModelActive()
Local oModelXX7			:=	oModel:GetModel('KF1AA31_XX7') 

Local lLinAtiva     := Nil
Local aSaveLines    := FWSaveRows()
Local nX            := 0
Local nLinXX7       := Nil
Local nContadeletados := 0
Local nSB8Liberado := 0
Local nSBFLiberado := 0
Local lSBF_Passa	 := .T.
Local	nQtdRegProcZero	:= 0	// Indica a quantidade de registros com campo de valor igual a zero(nao sera processado). Compara com Qtd.Registros do model, se for igual emite mensagem de alerta 

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Verifica a quantidade de registros com campo de valor igual a zero(nao sera processado). Compara com Qtd.Registros do model, se for//
// igual emite alerta ao usuario informando que apesar do mesmo ter confirmado a operação não foi infomado qtd. para movimentação					//

//  PA1050_OPRO1004  PA1050_OPRO1010  -PADRAO-PRIMA-Envia / Retorno Material para Armazem de Proces
//////////////////////////////////////////  TRATAMENTO LOCALIZACAO ENDERECO  ////////////////////////////////////////////////////////
For nX := 1 To oModelXX7:Length()
    oModelXX7:GoLine( nX )
    If Substr(oModelXX7:GetValue("P00SERAPRO"),1,3)	= "NAO"      // Substr(oModelXX7:GetValue("KF1AA31_XX7","P00SERAPRO"),1,3)	= "NAO"
       // oModelXX7:SetValue('P56QTDITEM'  , StrZero(nX,4) )	                   
       // registro sera ignorado/nao transferido
       Loop
    Endif
    If oModelXX7:IsDeleted()
       Loop
    Endif      
    If "FATAL" $ oModelXX7:GetValue("CRITICA01")
        // registro sera ignorado/nao transferido
        Loop
    Endif      
    /*  If ARQTRF->P12QTENVIA	= 0
    // registro sera ignorado/nao transferido
    dbSelectArea("ARQTRF")
    dbskip()
    Loop
    Endif      */

Next nX

RestArea( cArea )
FWRestRows(aSaveLines)
Return(.T.) 	                  





/** ------------------------------------------------------------------------------------------
{Protheus.doc} Fun110ModelLinhaPrevalidaGrid
Valida linhas do Grif
Atua em 2 momentos. 
1-Antes de ser apresentada a VIEW. Esta rotina é chamada para cada linha existente no Model / Processa linha a linha          
2-Ja na VIEW em qualquer alteração de campos

@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  5.00.00
@Uso: KF1AA31
------------------------------------------------------------------------------------------ **/
Static Function Fun110ModelLinhaPrevalidaGrid(oModelGrid, nLine, cAction, cField, xValueNew, xValueOld)     // (oModelGrid,  nLine, cAction,cField)
Local lRet    := .T.
Local oModel  := FWModelActive()

Return lRet







/** ------------------------------------------------------------------------------------------
{Protheus.doc} Fun111ModelLinhaPosValidaGrid
Valida linhas do Grif
Atua na VIEW. 
Esta rotina é chamada para cada mudança de linha e tambem ao ativar atecla DEL
@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  5.00.00
@Uso: KF1AA31
------------------------------------------------------------------------------------------ **/

Static Function Fun111ModelLinhaPosValidaGrid(oModelGrid, nLine, cAction, cField, xValueNew, xValueOld) // (oModelXX7, cAction)
Local lRet 			:= .T.
Local oModel   		   := FWModelActive()
Local oModelXX7			  :=	oModel:GetModel('KF1AA31_XX7') 

Local lLinAtiva     := Nil
Local aSaveLines    := FWSaveRows()
Local nX            := 0
Local nLinXX7       := Nil

lLinAtiva           := !oModelXX7:IsDeleted()
nLinXX7             := oModelXX7:GetLine()

FWRestRows(aSaveLines)

Return lRet












/** ------------------------------------------------------------------------------------------
{Protheus.doc} Fun112SB8TrataLotes
Gerenciamento de materiais com LOtes / Rastreabilidade


@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  5.00.00
@Uso: KF1AA31
------------------------------------------------------------------------------------------ **/
Static Function Fun112SB8TrataLotes() 


Local cArea						:= GetArea()
Local	oModel				:=	FWModelActive()
Local oModelXX7			:=	oModel:GetModel('KF1AA31_XX7') 

Local lLinAtiva     := Nil
Local aSaveLines    := FWSaveRows()
Local nX            := 0
Local nLinXX7       := Nil
Local nContadeletados := 0
Local nSB8Liberado := 0
Local nSBFLiberado := 0
Local lSBF_Passa	 := .T.
Local cArqTrfFiltro     := oModelXX7:GetValue("P02CODIGO") + oModelXX7:GetValue("P05ARMO")
Local cSB8TmpFiltro     := ""
Public oModelBkpArqTrf				:=	FWModelActive()    // Sera utilizada para apoio das funções do novo model a ser chamado

// Verifica se material tem controle por Lote/Rastreabilidade
If oModelXX7:GetValue("P21B1RASTR") <> "L"
			MsgInfo("[KF1AA31]-  Prezado Usuario. Material posicionado não tem controle de rastreabilidade por lote   " +  oModelXX7:GetValue("P02CODIGO") + "-" + oModelXX7:GetValue("P03DESCRIC") ,"Prima Suporte"  ,"INFO")
			Return Nil
Endif

// Baixar Saldo. SB8-Verifica se material tem controle por Lote/Rastreabilidade
If oModelXX7:GetValue("P51SB8SLDE") <> "S"
			MsgInfo("[KF1AA31]-  Prezado Usuario. Material posicionado não ira fazer baixa/movimentação de saldo por lote  " +  oModelXX7:GetValue("P02CODIGO") + "-" + oModelXX7:GetValue("P03DESCRIC") ,"Prima Suporte"  ,"INFO")
			Return Nil
Endif

// Verifica se material tem controle de endereçamento
If oModelXX7:GetValue("P22B1LOCAL") = "S"
			MsgInfo("[KF1AA31]-  Prezado Usuario. Material tem controle por endereço. Selecione opção Endereços/Localização  " +  oModelXX7:GetValue("P02CODIGO") + "-" + oModelXX7:GetValue("P03DESCRIC") ,"Prima Suporte"  ,"INFO")
			Return Nil
Endif




///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////// Preparação de filtro de registro e recriação de indiçoes para adequação deste model ao model Pai ///////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Ajusta indice para Padrão
dbSelectArea("SB8TMP")
dbGotop()
cKey   := "A1B0VERSAO+A1B0PROCOD+A1B0PREFIX"    // Original    cKey   := "A1B0EMPRES+A1B0FILIAL+A1B0PROCOD"
cCond  := ""
cIndex := CriaTrab(NIL,.F.)
IndRegua( "SB8TMP" ,cIndex ,cKey ,,cCond ,"Indexando Arq.Temporario")
dbSelectArea("SB8TMP")
dbGotop()
Set Filter to B8_PRODUTO + B8_LOCAL ==  cArqTrfFiltro
dbGotop()
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////// Preparação de filtro de registro e recriação de indiçoes para adequação deste model ao model Pai ///////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

// Aciona a View/Model de controle de material com tratamento de Rastreabilidade / LOTES
nRet := FWExecView("Tratamento de Rastreabilidade / Lotes" /*  + IIF(lAmb003ShowProcNane= .T., " - " + PROCNAME(),"") */   ,'KAAM050' ,MODEL_OPERATION_UPDATE,,{ || .T.} ,,) //'Alteração'

// Cancela o Filtro
dbSelectArea("SB8TMP")
dbGotop()
Set Filter to
dbGotop()

RestArea( cArea )
FWRestRows(aSaveLines)
Return Nil







/** ------------------------------------------------------------------------------------------
{Protheus.doc} Fun113SBFTrataLocalizacao
Gerenciamento de materiais com Localização / Endereço


@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  5.00.00
@Uso: KF1AA31
------------------------------------------------------------------------------------------ **/
Static Function Fun113SBFTrataLocalizacao() 


Local cArea						:= GetArea()
Local	oModel				:=	FWModelActive()
Local oModelXX7			:=	oModel:GetModel('KF1AA31_XX7') 

Local lLinAtiva     := Nil
Local aSaveLines    := FWSaveRows()
Local nX            := 0
Local nLinXX7       := Nil
Local nContadeletados := 0
Local nSB8Liberado := 0
Local nSBFLiberado := 0
Local lSBF_Passa	 := .T.
Local cArqTrfFiltro     := oModelXX7:GetValue("P02CODIGO") + oModelXX7:GetValue("P05ARMO")
Local cSB8TmpFiltro     := ""
Public oModelBkpArqTrf				:=	FWModelActive()    // Sera utilizada para apoio das funções do novo model a ser chamado

// Verifica se material tem controle de endereçamento
If oModelXX7:GetValue("P22B1LOCAL") <> "S"
			MsgInfo("[KF1AA31]-  Prezado Usuario. Material não tem controle por Endereços/Localização. " +  oModelXX7:GetValue("P02CODIGO") + "-" + oModelXX7:GetValue("P03DESCRIC") ,"Prima Suporte"  ,"INFO")
			Return Nil
Endif


// Baixar Saldo. SBF-Origem Armazem Baixa SBF-Saldo
If oModelXX7:GetValue("P53SBFSLDE") <> "S"
			MsgInfo("[KF1AA31]-  Prezado Usuario. Material posicionado não ira fazer baixa/movimentação de saldo por Endereços/Localização  " +  oModelXX7:GetValue("P02CODIGO") + "-" + oModelXX7:GetValue("P03DESCRIC") ,"Prima Suporte"  ,"INFO")
			Return Nil
Endif

///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////// Preparação de filtro de registro e recriação de indiçoes para adequação deste model ao model Pai ///////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Ajusta indice para Padrão
dbSelectArea("SBFTMP")
dbGotop()
cKey   := "A1B0VERSAO+A1B0PROCOD+A1B0PREFIX"    // Original    cKey   := "A1B0EMPRES+A1B0FILIAL+A1B0PROCOD"
cCond  := ""
cIndex := CriaTrab(NIL,.F.)
IndRegua( "SBFTMP" ,cIndex ,cKey ,,cCond ,"Indexando Arq.Temporario")
dbSelectArea("SBFTMP")
dbGotop()
Set Filter to BF_PRODUTO + BF_LOCAL ==  cArqTrfFiltro
dbGotop()
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////// Preparação de filtro de registro e recriação de indiçoes para adequação deste model ao model Pai ///////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

// Aciona a View/Model de controle de material com tratamento de Rastreabilidade / LOTES
nRet := FWExecView("Tratamento de Endereços / Localização" /*  + IIF(lAmb003ShowProcNane= .T., " - " + PROCNAME(),"") */   ,'KAAM055' ,MODEL_OPERATION_UPDATE,,{ || .T.} ,,) //'Alteração'

// Cancela o Filtro
dbSelectArea("BF_LOCAL")
dbGotop()
Set Filter to
dbGotop()

RestArea( cArea )
FWRestRows(aSaveLines)
Return Nil


























////////////////////////////////////////////////////////// VALIDAÇÃO DE CAMPOS DO MODEL /////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////// VALIDAÇÃO DE CAMPOS DO MODEL /////////////////////////////////////////////////////////////////////////////////////////////////

/** ------------------------------------------------------------------------------------------
{Protheus.doc} P12QTENVIA
Gerenciamento de materiais com Localização / Endereço
Gera validação para quantidade enviada ao processo

@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  5.00.00
@Uso: KF1AA31
------------------------------------------------------------------------------------------ **/
Static Function P12QTENVIA(nValorCampo)

Local cArea						 := GetArea()
Local	oModel				  :=	FWModelActive()
Local oModelXX7			:=	oModel:GetModel('KF1AA31_XX7') 
// Local oModelARQTRF:=	oModelBkpArqTrf:GetModel('KF1AA31_XX7') 

Local lRet								:= .T.
Local aSaveLines  := FWSaveRows()

// P11SALDOOR	- Saldo Atual Origem
// P60SLDREOR	- Saldo Reservado Origem

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////// Aplica regra de validação / calculo em função do tipo de movimento que se esta fazendo /////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
If nValorCampo	< 0
   MsgInfo("[KF1AA31A]-  Quantidade invalida !"   ,"Prima Suporte"  ,"STOP")
   RestArea( cArea )
   FWRestRows(aSaveLines)
   Return(.F.) 
Endif

   If nValorCampo		> oModel:GetValue("KF1AA31_XX7","P11SALDOOR")   -                                                 oModel:GetValue("KF1AA31_XX7","P60SLDREOR")   
      MsgInfo("[KF1AA31B]-  Quantidade para envio não pode maior que saldo no armazem menos saldo reservado"   ,"Prima Suporte"  ,"STOP")
      RestArea( cArea )
      FWRestRows(aSaveLines)
      Return(.F.) 
   Endif		

			// Verifica se o saldo informado é maior que o saldo do empenho
   If nValorCampo		> oModel:GetValue("KF1AA31_XX7","P08SALDOAP") 
      MsgInfo("[KF1AA31C]-  Quantidade para envio não pode maior que saldo do empenho" + Str(oModel:GetValue("KF1AA31_XX7","P08SALDOAP"), 14,4)   ,"Prima Suporte"  ,"STOP")
      RestArea( cArea )
      FWRestRows(aSaveLines)
      Return(.F.) 
   Endif		

RestArea( cArea )
FWRestRows(aSaveLines)
Return(lRet) 






/** ------------------------------------------------------------------------------------------
{Protheus.doc} BC_LOTECTL
Tratamento de informar perda de material ao processo 
Valida campo numero do LOte

@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  5.00.00
@Uso: KF1AA31
------------------------------------------------------------------------------------------ **/
Static Function BC_LOTECTL(cValorCampo)

Local cArea						 := GetArea()
Local	oModel				  :=	FWModelActive()
Local oModelXX7			:=	oModel:GetModel('KF1AA31_XX7') 
Local lRet								:= .T.
Local aSaveLines  := FWSaveRows()
Local  cSQLQUERY  := ""

RestArea( cArea )
FWRestRows(aSaveLines)
Return(.T.)








/** ------------------------------------------------------------------------------------------
{Protheus.doc} 
WorkProcess
Retorna array com lista de combo

@param: cPar01TipoFiltro 
Implementa Filtro para exibição
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso:    7.30   
------------------------------------------------------------------------------------------ **/
Static Function Fun050Seletor(cPar01TipoFiltro)

Local oModel					        :=	FWModelActive()	// Local oModel  := oRecModel:GetModel()

Local nx	        	 := 0
Local lRet					    := .T.
Local aSaveLines 		:= FWSaveRows()
Local nLinModel    := 0
Local cArea		      := GetArea()
LOcal cDOC         := ""
Local nRegistrosInformados:=  0

Do Case
Case  UPPER(cPar01TipoFiltro) = "LISTA01SEPARACAO"
						U_KF1AR16()
Case  UPPER(cPar01TipoFiltro) = "LISTA02FALTAMATERIAL"
						U_KF1AR17()
Case  UPPER(cPar01TipoFiltro) = "FUN050SELETOR_120_SALDOS_MATERIAIS"
						MsgInfo("[KF1AA31]-  Por favor Aguarde. Recurso ainda não disponibilizado"  ,"Prima Suporte"  ,"INFO")



Case  UPPER(cPar01TipoFiltro) = "FUN050SELETOR_100_MATERIAL_APRESENTADOS"
						///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
						// Inicia processo para definição de qual função esta sendo processda e definir seu processo de ordem e exibição	//
						// Processa rotina de emissão de relatorio com posição do Model em uso
						///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
											// Movimentação de material entre armazens	
											FunR310ReportStart()				// ARQTRF_ArmazToArmaz
						//EndCase    					

Case  UPPER(cPar01TipoFiltro) = "FUN050SELETOR_130_FUN112SB8TRATALOTES"
						FUN112SB8TRATALOTES()
Case  UPPER(cPar01TipoFiltro) = "FUN050SELETOR_140_FUN113SBFTRATALOCALIZACAO"
						Fun113SBFTrataLocalizacao()
Case  UPPER(cPar01TipoFiltro) = "FUN050SELETOR_145_MARCAR_COMO_CANCELADO"
						FunR91TrataMarca(cPar01TipoFiltro)
Case  UPPER(cPar01TipoFiltro) = "FUN050SELETOR_150_DESMARCAR_CANCELADO"
						FunR91TrataMarca(cPar01TipoFiltro)
EndCase


RestArea( cArea )
FWRestRows(aSaveLines)

Return Nil





 




Static Function Fun000MODELcancela(oObj)


FWFormCancel(oObj)

Return .T.











/** ------------------------------------------------------------------------------------------
{Protheus.doc} 
WorkProcess  - KQA1R_Report

@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso: KQA1P100

KQA1P100     8 Caracter
KQ A 1 P 100
KQ A 1 P 100
|  | | | |----------> Sequencial - Ocorre em Passos de 5
|  | | |------------> M=Model  F=Função Prima   B=Bliblioteca  C=Função Cliente    P=Cadastros Processos cliente  L=LICENCIAMENTO AUTENTICAÇÃO R=REPORT
|  | | -------------> Versao do Produto
|  |----------------> Prefixo do Produto A = WorkProcess
|-------------------> Prefixo Prima
------------------------------------------------------------------------------------------ **/
Static Function KQA1R140()

Local oModel					        :=	FWModelActive()	// Local oModel  := oRecModel:GetModel()
Local nx	        	 := 0
Local lRet					    := .T.
Local aSaveLines 		:= FWSaveRows()
Local nLinModel    := 0
Local cArea		      := GetArea()
LOcal cDOC         := ""
Local nRegistrosInformados:=  0


/** ------------------------------------------------------------------------------------------
Força a gravação do modelo para uso em Report. Em seguida aplica Filtro
------------------------------------------------------------------------------------------ **/
FWFormCommit( oModel )

dbSelectArea("ARQTRF")
dbGotop()
SET FILTER TO 	
dbGotop()

U_KQA1R140()
dbSelectArea("ARQTRF")
dbGotop()
SET FILTER TO 	
dbGotop()
RestArea( cArea )
FWRestRows(aSaveLines)
Return Nil








//-------------------------------------------------------------------
/*{Protheus.doc} FKF1AA31B
Cria estrutura do Model

@Prima SoluÃ§Ãµes Precisas em GestÃ£o Empresarial
@Paulo Melo
@since 14/10/2015
@version P11 R4
*/
//-------------------------------------------------------------------
Static Function FKF1AA31BModelCriaModel( cModel )
Local oModelStruct := FWFormModelStruct():New()	// Estrutura do modelo de dados
Local lk2 									:= 0
Local aArea    := GetArea()
Local bValid   := Nil
Local bWhen    := Nil
Local bRelac   := Nil
Local aCombo   := {}
Local aFieldsApoio	:= {}

DEFAULT cModel := "" // Identificador da estrutura que sera retornada

/*
------------------------------------------------------------------------
Gera Dicionario de Dados para tabela temporaria de apoio aos processos
------------------------------------------------------------------------
*/
aFieldsApoio	:= u_KF1AA23A()

Do Case
Case cModel == "TMPP01ROTA"

//			oModelStruct 			:= FWFormModelStruct():New()


					oModelStruct:AddTable("TMPP01ROTA",{"A1B0PROCOD"},  __CUSERID + "-" + substr(cUsuario,7,15)	 + "-/-   " +  " [www.primanet.com.br / suporte@primanet.com.br]")				// u_KF1AB41("1", __CUSERID, PROCNAME())  )																		// [03] DescriÃ§Ã£o da tabela ### "Configurador do Gerenciador de Log" )     

     oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0VERSAO"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0VERSAO"  	})][13]	/*[02]*/	,"A1B0VERSAO"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0VERSAO"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0VERSAO"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0VERSAO"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
     oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PROCOD"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PROCOD"  	})][13]	/*[02]*/	,"A1B0PROCOD"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PROCOD"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PROCOD"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PROCOD"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
     oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PREFIX"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PREFIX"  	})][13]	/*[02]*/	,"A1B0PREFIX"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PREFIX"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PREFIX"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PREFIX"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
  			oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PRODES"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PRODES"  	})][13]	/*[02]*/	,"A1B0PRODES"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PRODES"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PRODES"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PRODES"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
  			oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPARMORIG"	  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPARMORIG"	  	})][13]	/*[02]*/	,"OPARMORIG"			/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPARMORIG"	  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPARMORIG"	  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPARMORIG"	  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
  			oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPARMDEST"  		})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPARMDEST"  		})][13]	/*[02]*/	,"OPARMDEST"			/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPARMDEST"  		})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPARMDEST"  		})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPARMDEST" 	 	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
     oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPB1_COD" 		 	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPB1_COD" 		 	})][13]	/*[02]*/	,"OPB1_COD"				/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPB1_COD" 		 	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPB1_COD" 	 		})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPB1_COD" 		 	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
  			oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPB1_DESC" 	 	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPB1_DESC" 	 	})][13]	/*[02]*/	,"OPB1_DESC"			/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPB1_DESC" 	 	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPB1_DESC" 	 	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPB1_DESC" 	 	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
  			oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB2QUANT"  			})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB2QUANT"  			})][13]	/*[02]*/	,"SB2QUANT"				/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB2QUANT"  			})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB2QUANT"  			})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB2QUANT"  			})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,/*{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
  			oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SLDZEROYN" 	 	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SLDZEROYN" 	 	})][13]	/*[02]*/	,"SLDZEROYN"			/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SLDZEROYN" 	 	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SLDZEROYN" 	 	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SLDZEROYN" 	 	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
  			oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="B1_TIPO" 	 			})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="B1_TIPO" 	 			})][13]	/*[02]*/	,"B1_TIPO"					/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="B1_TIPO" 	 			})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="B1_TIPO" 	 			})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="B1_TIPO" 	 			})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
  			oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="B1_GRUPO" 	 		})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="B1_GRUPO" 	 		})][13]	/*[02]*/	,"B1_GRUPO"				/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="B1_GRUPO" 	 		})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="B1_GRUPO" 	 		})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="B1_GRUPO" 	 		})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
  			oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="TIPOTRF" 	 			})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="TIPOTRF" 	 			})][13]	/*[02]*/	,"TIPOTRF"					/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="TIPOTRF" 	 			})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="TIPOTRF" 	 			})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="TIPOTRF" 	 			})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					//oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPNIVEL" 	 			})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPNIVEL" 	 			})][13]	/*[02]*/	,"OPNIVEL"					/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPNIVEL" 	 			})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPNIVEL" 	 			})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPNIVEL" 	 			})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
  			oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPITEM" 	 				})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPITEM" 	 				})][13]	/*[02]*/	,"OPITEM"						/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPITEM" 	 				})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPITEM" 	 				})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPITEM" 	 				})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
  			oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPNUMERO" 	 		})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPNUMERO" 	 		})][13]	/*[02]*/	,"OPNUMERO"				/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPNUMERO" 	 		})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPNUMERO" 	 		})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPNUMERO" 	 		})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
  			oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPPRODUTO" 	 	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPPRODUTO" 	 	})][13]	/*[02]*/	,"OPPRODUTO"			/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPPRODUTO" 	 	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPPRODUTO" 	 	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPPRODUTO" 	 	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
  			oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPPRONOME" 	 	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPPRONOME" 	 	})][13]	/*[02]*/	,"OPPRONOME"			/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPPRONOME" 	 	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPPRONOME" 	 	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPPRONOME" 	 	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
  			oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPQTDEORI" 	 	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPQTDEORI" 	 	})][13]	/*[02]*/	,"OPQTDEORI"			/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPQTDEORI" 	 	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPQTDEORI" 	 	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPQTDEORI" 	 	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
  			oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPSALDO" 	 			})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPSALDO" 	 			})][13]	/*[02]*/	,"OPSALDO"					/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPSALDO" 	 			})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPSALDO" 	 			})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPSALDO" 	 			})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
	   	oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPQUANT" 	 			})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPQUANT" 	 			})][13]	/*[02]*/	,"OPQUANT"					/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPQUANT" 	 			})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPQUANT" 	 			})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="OPQUANT" 	 			})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					
Case cModel == "ARQTRF"
					/*
					------------------------------------------------------------------------
					Gera Dicionario de Dados para tabela temporaria de apoio aos processos
					------------------------------------------------------------------------
					*/
					aFieldsApoio	:= u_KF1AA23H()

					oModelStruct:AddTable("ARQTRF" 	,;																												// [01] Alias da tabela
																											{"A1B0PROCOD"}			,;																																			// [02] Array com os campos que correspondem a primary key
																											"RESULTADO SEPARAÇÃO"  )																		// [03] DescriÃ§Ã£o da tabela ### "Configurador do Gerenciador de Log"

//			oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="MATCUSTO"  			})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="MATCUSTO"  			})][13]	/*[02]*/	,"MATCUSTO"				/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="MATCUSTO"    	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="MATCUSTO"    	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="MATCUSTO"    	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="MATCUSTO"  			})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="MATCUSTO"  			})][13]	/*[02]*/	,"MATCUSTO"				/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="MATCUSTO"    	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="MATCUSTO"    	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="MATCUSTO"    	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0VERSAO"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0VERSAO"  	})][13]	/*[02]*/	,"A1B0VERSAO"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0VERSAO"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0VERSAO"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0VERSAO"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0EMPRES"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0EMPRES"  	})][13]	/*[02]*/	,"A1B0EMPRES"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0EMPRES"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0EMPRES"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0EMPRES"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0FILIAL"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0FILIAL"  	})][13]	/*[02]*/	,"A1B0FILIAL"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0FILIAL"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0FILIAL"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0FILIAL"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0A2TIPO"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0A2TIPO"  	})][13]	/*[02]*/	,"A1B0A2TIPO"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0A2TIPO"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0A2TIPO"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0A2TIPO"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PROCOD"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PROCOD"  	})][13]	/*[02]*/	,"A1B0PROCOD"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PROCOD"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PROCOD"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PROCOD"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PREFIX"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PREFIX"  	})][13]	/*[02]*/	,"A1B0PREFIX"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PREFIX"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PREFIX"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PREFIX"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PRODES"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PRODES"  	})][13]	/*[02]*/	,"A1B0PRODES"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PRODES"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PRODES"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PRODES"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0REGRAM"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0REGRAM"  	})][13]	/*[02]*/	,"A1B0REGRAM"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0REGRAM"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0REGRAM"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0REGRAM"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0VIRT1"  		})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0VIRT1"  		})][13]	/*[02]*/	,"A1B0VIRT1"			/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0VIRT1"   	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0VIRT1"   	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0VIRT1"   	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0VIRT2"  		})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0VIRT2"  		})][13]	/*[02]*/	,"A1B0VIRT2"			/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0VIRT2"   	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0VIRT2"   	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0VIRT2"   	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P00SERAPRO"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P00SERAPRO"  	})][13]	/*[02]*/	,"P00SERAPRO"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P00SERAPRO"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P00SERAPRO"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P00SERAPRO"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P01ORDEMPR"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P01ORDEMPR"  	})][13]	/*[02]*/	,"P01ORDEMPR"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P01ORDEMPR"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P01ORDEMPR"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P01ORDEMPR"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P02CODIGO"  		})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P02CODIGO"  		})][13]	/*[02]*/	,"P02CODIGO"			/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P02CODIGO"  		})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P02CODIGO"  		})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P02CODIGO" 	 	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P03DESCRIC"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P03DESCRIC"  	})][13]	/*[02]*/	,"P03DESCRIC"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P03DESCRIC"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P03DESCRIC"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P03DESCRIC"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P04UM"  						})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P04UM"  						})][13]	/*[02]*/	,"P04UM"							/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P04UM"  						})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P04UM"  						})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P04UM"  						})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P05ARMO"  				})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P05ARMO"  				})][13]	/*[02]*/	,"P05ARMO"					/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P05ARMO" 			 	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P05ARMO" 			 	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P05ARMO" 			 	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P06ARMD"  				})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P06ARMD"  				})][13]	/*[02]*/	,"P06ARMD"					/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P06ARMD" 			 	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P06ARMD" 			 	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P06ARMD" 			 	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P21B1RASTR"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P21B1RASTR"  	})][13]	/*[02]*/	,"P21B1RASTR"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P21B1RASTR"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P21B1RASTR"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P21B1RASTR"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P22B1LOCAL"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P22B1LOCAL"  	})][13]	/*[02]*/	,"P22B1LOCAL"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P22B1LOCAL"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P22B1LOCAL"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P22B1LOCAL"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P12QTENVIA"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P12QTENVIA"  	})][13]	/*[02]*/	,"P12QTENVIA"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P12QTENVIA"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P12QTENVIA"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P12QTENVIA"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,.F.	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P11SALDOOR"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P11SALDOOR"  	})][13]	/*[02]*/	,"P11SALDOOR"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P11SALDOOR"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P11SALDOOR"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P11SALDOOR"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P10QTDCALC"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P10QTDCALC"  	})][13]	/*[02]*/	,"P10QTDCALC"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P10QTDCALC"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P10QTDCALC"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P10QTDCALC"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P13FALTA"  			})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P13FALTA"  			})][13]	/*[02]*/	,"P13FALTA"				/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P13FALTA" 				})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P13FALTA" 		 	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P13FALTA"  			})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P09TRANSFE"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P09TRANSFE"  	})][13]	/*[02]*/	,"P09TRANSFE"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P09TRANSFE"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P09TRANSFE"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P09TRANSFE"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P07QTDORIG"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P07QTDORIG"  	})][13]	/*[02]*/	,"P07QTDORIG"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P07QTDORIG"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P07QTDORIG"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P07QTDORIG"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P64QTDABAS"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P64QTDABAS"  	})][13]	/*[02]*/	,"P64QTDABAS"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P64QTDABAS"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P64QTDABAS"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P64QTDABAS"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P65QTDPROD"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P65QTDPROD"  	})][13]	/*[02]*/	,"P65QTDPROD"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P65QTDPROD"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P65QTDPROD"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P65QTDPROD"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P08SALDOAP"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P08SALDOAP"  	})][13]	/*[02]*/	,"P08SALDOAP"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P08SALDOAP"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P08SALDOAP"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P08SALDOAP"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P14SCPCSAL"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P14SCPCSAL"  	})][13]	/*[02]*/	,"P14SCPCSAL"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P14SCPCSAL"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P14SCPCSAL"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P14SCPCSAL"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P15CUSTOME"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P15CUSTOME"  	})][13]	/*[02]*/	,"P15CUSTOME"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P15CUSTOME"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P15CUSTOME"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P15CUSTOME"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P16SALDODE"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P16SALDODE"  	})][13]	/*[02]*/	,"P16SALDODE"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P16SALDODE"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P16SALDODE"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P16SALDODE"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P17LOCORIG"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P17LOCORIG"  	})][13]	/*[02]*/	,"P17LOCORIG"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P17LOCORIG"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P17LOCORIG"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P17LOCORIG"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P23TIPO"  				})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P23TIPO"  				})][13]	/*[02]*/	,"P23TIPO"					/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P23TIPO" 					})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P23TIPO"  				})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P23TIPO"  				})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P24NOMETIP"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P24NOMETIP"  	})][13]	/*[02]*/	,"P24NOMETIP"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P24NOMETIP"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P24NOMETIP"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P24NOMETIP"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P25GRUPO"  			})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P25GRUPO"  			})][13]	/*[02]*/	,"P25GRUPO"				/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P25GRUPO" 		 	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P25GRUPO"  			})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P25GRUPO" 		 	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P26NOMEGRP"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P26NOMEGRP"  	})][13]	/*[02]*/	,"P26NOMEGRP"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P26NOMEGRP"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P26NOMEGRP"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P26NOMEGRP"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P18ACAO"  				})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P18ACAO"  				})][13]	/*[02]*/	,"P18ACAO"					/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P18ACAO"  				})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P18ACAO"  				})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P18ACAO" 			 	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P19D4TRT"		  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P19D4TRT"  			})][13]	/*[02]*/	,"P19D4TRT"				/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P19D4TRT"  			})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P19D4TRT" 		 	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P19D4TRT"  			})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P20ARMORG"  		})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P20ARMORG"  		})][13]	/*[02]*/	,"P20ARMORG"			/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P20ARMORG"  		})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P20ARMORG" 	 	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P20ARMORG"  		})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P27SQUEN"  			})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P27SQUEN"  			})][13]	/*[02]*/	,"P27SQUEN"				/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P27SQUEN"    	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P27SQUEN"    	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P27SQUEN"    	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P28CHAVE" 		 	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P28CHAVE"  			})][13]	/*[02]*/	,"P28CHAVE"				/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P28CHAVE"    	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P28CHAVE"    	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P28CHAVE"    	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P29B8SALDO"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P29B8SALDO"  	})][13]	/*[02]*/	,"P29B8SALDO"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P29B8SALDO"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P29B8SALDO"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P29B8SALDO"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P30BFQUANT"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P30BFQUANT"  	})][13]	/*[02]*/	,"P30BFQUANT"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P30BFQUANT"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P30BFQUANT"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P30BFQUANT"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P31DB8SALD"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P31DB8SALD"  	})][13]	/*[02]*/	,"P31DB8SALD"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P31DB8SALD"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P31DB8SALD"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P31DB8SALD"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P32DBFQUAN"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P32DBFQUAN"  	})][13]	/*[02]*/	,"P32DBFQUAN"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P32DBFQUAN"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P32DBFQUAN"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P32DBFQUAN"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="CRITICA01"  		})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="CRITICA01"  		})][13]	/*[02]*/	,"CRITICA01"			/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="CRITICA01"  		})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="CRITICA01"  		})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="CRITICA01" 	 	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P33DEL" 				 	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P33DEL"  					})][13]	/*[02]*/	,"P33DEL"						/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P33DEL"  					})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P33DEL" 				 	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P33DEL"  					})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P34SB2SLDE"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P34SB2SLDE"  	})][13]	/*[02]*/	,"P34SB2SLDE"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P34SB2SLDE"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P34SB2SLDE"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P34SB2SLDE"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P35SB2EMPE"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P35SB2EMPE"  	})][13]	/*[02]*/	,"P35SB2EMPE"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P35SB2EMPE"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P35SB2EMPE"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P35SB2EMPE"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P36SB8SLDE"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P36SB8SLDE"  	})][13]	/*[02]*/	,"P36SB8SLDE"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P36SB8SLDE"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P36SB8SLDE"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P36SB8SLDE"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P37SB8EMPE"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P37SB8EMPE"  	})][13]	/*[02]*/	,"P37SB8EMPE"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P37SB8EMPE"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P37SB8EMPE"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P37SB8EMPE"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P38SBFSLDE"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P38SBFSLDE"  	})][13]	/*[02]*/	,"P38SBFSLDE"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P38SBFSLDE"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P38SBFSLDE"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P38SBFSLDE"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P39SBFEMPE"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P39SBFEMPE"  	})][13]	/*[02]*/	,"P39SBFEMPE"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P39SBFEMPE"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P39SBFEMPE"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P39SBFEMPE"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P40TRFOK"  			})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P40TRFOK"  			})][13]	/*[02]*/	,"P40TRFOK"				/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P40TRFOK"  			})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P40TRFOK"  			})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P40TRFOK" 		 	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P41TRFERRO"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P41TRFERRO"  	})][13]	/*[02]*/	,"P41TRFERRO"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P41TRFERRO"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P41TRFERRO"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P41TRFERRO"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P42EMPETRF"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P42EMPETRF"  	})][13]	/*[02]*/	,"P42EMPETRF"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P42EMPETRF"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P42EMPETRF"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P42EMPETRF"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P43TMENTRA"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P43TMENTRA"  	})][13]	/*[02]*/	,"P43TMENTRA"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P43TMENTRA"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P43TMENTRA"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P43TMENTRA"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P44TMSAIDA"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P44TMSAIDA"  	})][13]	/*[02]*/	,"P44TMSAIDA"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P44TMSAIDA"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P44TMSAIDA"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P44TMSAIDA"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P45SD3ENTR"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P45SD3ENTR"  	})][13]	/*[02]*/	,"P45SD3ENTR"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P45SD3ENTR"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P45SD3ENTR"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P45SD3ENTR"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P46SD3SAID"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P46SD3SAID"  	})][13]	/*[02]*/	,"P46SD3SAID"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P46SD3SAID"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P46SD3SAID"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P46SD3SAID"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P47SD3PREF"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P47SD3PREF"  	})][13]	/*[02]*/	,"P47SD3PREF"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P47SD3PREF"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P47SD3PREF"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P47SD3PREF"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P48SD3FIEL"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P48SD3FIEL"  	})][13]	/*[02]*/	,"P48SD3FIEL"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P48SD3FIEL"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P48SD3FIEL"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P48SD3FIEL"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P49SB2SLDE"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P49SB2SLDE"  	})][13]	/*[02]*/	,"P49SB2SLDE"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P49SB2SLDE"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P49SB2SLDE"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P49SB2SLDE"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P50SB2EMPE"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P50SB2EMPE"  	})][13]	/*[02]*/	,"P50SB2EMPE"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P50SB2EMPE"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P50SB2EMPE"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P50SB2EMPE"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P51SB8SLDE"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P51SB8SLDE"  	})][13]	/*[02]*/	,"P51SB8SLDE"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P51SB8SLDE"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P51SB8SLDE"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P51SB8SLDE"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P52SB8EMPE"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P52SB8EMPE"  	})][13]	/*[02]*/	,"P52SB8EMPE"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P52SB8EMPE"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P52SB8EMPE"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P52SB8EMPE"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P53SBFSLDE"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P53SBFSLDE"  	})][13]	/*[02]*/	,"P53SBFSLDE"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P53SBFSLDE"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P53SBFSLDE"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P53SBFSLDE"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P54SBFEMPE"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P54SBFEMPE"  	})][13]	/*[02]*/	,"P54SBFEMPE"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P54SBFEMPE"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P54SBFEMPE"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P54SBFEMPE"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P55EMPTRAN"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P55EMPTRAN"  	})][13]	/*[02]*/	,"P55EMPTRAN"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P55EMPTRAN"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P55EMPTRAN"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P55EMPTRAN"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P56QTDITEM"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P56QTDITEM"  	})][13]	/*[02]*/	,"P56QTDITEM"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P56QTDITEM"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P56QTDITEM"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P56QTDITEM"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="PAR_A00104"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="PAR_A00104"  	})][13]	/*[02]*/	,"PAR_A00104"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="PAR_A00104"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="PAR_A00104"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="PAR_A00104"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="PAR_A00105"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="PAR_A00105"  	})][13]	/*[02]*/	,"PAR_A00105"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="PAR_A00105"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="PAR_A00105"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="PAR_A00105"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P59B2QEMP"  		})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P59B2QEMP"  		})][13]	/*[02]*/	,"P59B2QEMP"			/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P59B2QEMP" 	 	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P59B2QEMP"  		})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P59B2QEMP"  		})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P60SLDREOR"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P60SLDREOR"  	})][13]	/*[02]*/	,"P60SLDREOR"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P60SLDREOR"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P60SLDREOR"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P60SLDREOR"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P61SLDREDE"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P61SLDREDE"  	})][13]	/*[02]*/	,"P61SLDREDE"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P61SLDREDE"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P61SLDREDE"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P61SLDREDE"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P62B2DQNEG"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P62B2DQNEG"  	})][13]	/*[02]*/	,"P62B2DQNEG"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P62B2DQNEG"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P62B2DQNEG"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P62B2DQNEG"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P63B2DCNEG"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P63B2DCNEG"  	})][13]	/*[02]*/	,"P63B2DCNEG"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P63B2DCNEG"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P63B2DCNEG"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P63B2DCNEG"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D3_DOC"  					})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D3_DOC"  					})][13]	/*[02]*/	,"D3_DOC"						/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D3_DOC"  					})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D3_DOC" 				 	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D3_DOC"  					})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D3_EMISSAO"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D3_EMISSAO"  	})][13]	/*[02]*/	,"D3_EMISSAO"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D3_EMISSAO"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D3_EMISSAO"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D3_EMISSAO"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D3_USUARIO"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D3_USUARIO"  	})][13]	/*[02]*/	,"D3_USUARIO"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D3_USUARIO"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D3_USUARIO"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D3_USUARIO"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D3_CUSTO1"  		})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D3_CUSTO1"  		})][13]	/*[02]*/	,"D3_CUSTO1"			/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D3_CUSTO1"   	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D3_CUSTO1"  		})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D3_CUSTO1"  		})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_COD" 				 	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_COD"  					})][13]	/*[02]*/	,"D4_COD"						/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_COD"  					})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_COD"  					})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_COD"  					})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_LOCAL"  			})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_LOCAL"  			})][13]	/*[02]*/	,"D4_LOCAL"				/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_LOCAL"  			})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_LOCAL" 		 	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_LOCAL"  			})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_OP"  						})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_OP"  						})][13]	/*[02]*/	,"D4_OP"							/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_OP"  						})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_OP"  						})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_OP"					  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_SITUACA"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_SITUACA"  	})][13]	/*[02]*/	,"D4_SITUACA"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_SITUACA"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_SITUACA"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_SITUACA"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_QTDEORI"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_QTDEORI"  	})][13]	/*[02]*/	,"D4_QTDEORI"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_QTDEORI"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_QTDEORI"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_QTDEORI"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_QUANT"  			})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_QUANT"  			})][13]	/*[02]*/	,"D4_QUANT"				/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_QUANT"  			})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_QUANT" 		 	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_QUANT"  			})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_PRIMA01"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_PRIMA01"  	})][13]	/*[02]*/	,"D4_PRIMA01"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_PRIMA01"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_PRIMA01"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_PRIMA01"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_TRT" 				 	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_TRT"  					})][13]	/*[02]*/	,"D4_TRT"						/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_TRT"  					})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_TRT"  					})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_TRT"  					})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_LOTECTL"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_LOTECTL"  	})][13]	/*[02]*/	,"D4_LOTECTL"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_LOTECTL"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_LOTECTL"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_LOTECTL"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_OPORIG"	  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_OPORIG"  		})][13]	/*[02]*/	,"D4_OPORIG"			/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_OPORIG"  		})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_OPORIG"  		})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_OPORIG"  		})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_NUMLOTE"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_NUMLOTE"  	})][13]	/*[02]*/	,"D4_NUMLOTE"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_NUMLOTE"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_NUMLOTE"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_NUMLOTE"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_DTVALID"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_DTVALID"  	})][13]	/*[02]*/	,"D4_DTVALID"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_DTVALID"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_DTVALID"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_DTVALID"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_POTENCI"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_POTENCI"  	})][13]	/*[02]*/	,"D4_POTENCI"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_POTENCI"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_POTENCI"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_POTENCI"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_SLDEMP"  		})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_SLDEMP"  		})][13]	/*[02]*/	,"D4_SLDEMP"			/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_SLDEMP" 	 	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_SLDEMP"  		})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_SLDEMP"  		})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_EMPROC"	  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_EMPROC"  		})][13]	/*[02]*/	,"D4_EMPROC"			/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_EMPROC" 	 	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_EMPROC"  		})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_EMPROC"  		})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_PRIMA02"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_PRIMA02"  	})][13]	/*[02]*/	,"D4_PRIMA02"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_PRIMA02"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_PRIMA02"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="D4_PRIMA02"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 

					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SA1RECNO" 		 	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SA1RECNO"  			})][13]	/*[02]*/	,"SA1RECNO"				/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SA1RECNO"    	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SA1RECNO"    	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SA1RECNO"    	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SA2RECNO"  			})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SA2RECNO"  			})][13]	/*[02]*/	,"SA2RECNO"				/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SA2RECNO"    	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SA2RECNO"    	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SA2RECNO"    	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB1RECNO"  			})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB1RECNO"  			})][13]	/*[02]*/	,"SB1RECNO"				/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB1RECNO"    	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB1RECNO"    	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB1RECNO"    	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB2RECNOOR"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB2RECNOOR"  	})][13]	/*[02]*/	,"SB2RECNOOR"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB2RECNOOR"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB2RECNOOR"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB2RECNOOR"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB2RECNODE"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB2RECNODE"  	})][13]	/*[02]*/	,"SB2RECNODE"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB2RECNODE"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB2RECNODE"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB2RECNODE"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB8RECNOOR"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB8RECNOOR"  	})][13]	/*[02]*/	,"SB8RECNOOR"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB8RECNOOR"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB8RECNOOR"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB8RECNOOR"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB8RECNODE"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB8RECNODE"  	})][13]	/*[02]*/	,"SB8RECNODE"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB8RECNODE"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB8RECNODE"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SB8RECNODE"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SBFRECNOOR"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SBFRECNOOR"  	})][13]	/*[02]*/	,"SBFRECNOOR"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SBFRECNOOR"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SBFRECNOOR"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SBFRECNOOR"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
					oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SBFRECNODE"  	})][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SBFRECNODE"  	})][13]	/*[02]*/	,"SBFRECNODE"		/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SBFRECNODE"  	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SBFRECNODE"  	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SBFRECNODE"  	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
     oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SBCRECNO"  	  })][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SBCRECNO"    	})][13]	/*[02]*/	,"SBCRECNO"				/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SBCRECNO"    	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SBCRECNO"    	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SBCRECNO"    	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
     oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SD4RECNO"  	  })][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SD4RECNO"    	})][13]	/*[02]*/	,"SD4RECNO"				/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SD4RECNO"    	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SD4RECNO"    	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SD4RECNO"    	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
     oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SC1RECNO"  	  })][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SC1RECNO"    	})][13]	/*[02]*/	,"SC1RECNO"				/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SC1RECNO"    	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SC1RECNO"    	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SC1RECNO"    	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
     oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SC2RECNO"  	  })][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SC2RECNO"    	})][13]	/*[02]*/	,"SC2RECNO"				/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SC2RECNO"    	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SC2RECNO"    	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SC2RECNO"    	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
     oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SC7RECNO"  	  })][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SC7RECNO"    	})][13]	/*[02]*/	,"SC7RECNO"				/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SC7RECNO"    	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SC7RECNO"    	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="SC7RECNO"    	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 
     oModelStruct:AddField(aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="MRG_A00199"  	  })][12]	/*[01]*/,	aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="MRG_A00199"    	})][13]	/*[02]*/	,"MRG_A00199"				/*[03]*/			,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="MRG_A00199"    	})][02]	/*[04]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="MRG_A00199"    	})][03]	/*[05]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="MRG_A00199"    	})][04]	/*[06]*/,{ |x,y,z| Fun102ModelFieldValid(x,y,z) }		/*[07]*/	,NIL		/*[08]*/,NIL		/*[09]*/,.F.		/*[10]*/,{ |x,y,z| Fun120ModelFieldInit(x,y,z) }	/*[11]*/,Nil	/*[12]*/,NIL	/*[13]*/,.F. /*[14]*/	) 

EndCase
Return oModelStruct		



//-------------------------------------------------------------------
/*{Protheus.doc} FKF1AA31C
Define e Cria View estrutura

@param   cView - Identificador da estrutura
@author  Prima - Paulo Melio
@since   18/11/2015
@version 12.0
*/
//-------------------------------------------------------------------
Static Function FKF1AA31CMODELCriaView( cView )
Local oViewStruct 	:= FWFormViewStruct():New()  // Estrutura de Visualizacao
Local lk2 									:= 0
Local cNoViewField	:= "     A1B0VIRT1  A1B0VIRT2  "			// Campos que não necessitam estar na VIEW, apenas devem estar presente no MOdel
Local	cIDFIELD					:= ""
Local aVarViewA1B0PROCOD					:= {}	// define os campos que irão participar da VIEW, bem como define sua ordem de exibição
Local	n10MVC_VIEW_ORDEM						:= 0

DEFAULT cView 					:= ""  // Identificador da estrutura que sera retornada

aFieldsApoio	:= u_KF1AA23H()



Do Case
Case Upper(AllTrim(cView)) = 	"ARQTRF"
					///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
					// Inicia processo para definição de qual função esta sendo processda e definir seu processo de ordem e exibição	//
					///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				// Movimentação de material entre armazens	

										aVarViewA1B0PROCOD					:= {  "P56QTDITEM", "P00SERAPRO",		 	"P02CODIGO", "P23TIPO", "P04UM", "P05ARMO","P06ARMD", "P07QTDORIG", "P08SALDOAP","P12QTENVIA",   "P11SALDOOR",  "P16SALDODE" , 	"P03DESCRIC", 	"P15CUSTOME",   "P24NOMETIP", "P25GRUPO", "P26NOMEGRP", "P18ACAO"   }


					aA1ARQTRF_ReportHeader	:= aVarViewA1B0PROCOD
					
					oViewStruct:AddField( "P56QTDITEM"		/*[01]*/,"1100"		/*[02]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PRODES"  	})][12]	/*[03]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PRODES"  	})][13]/*[04]*/	,NIL				/*[05]*/	,"GET"					/*[06]*/	,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="A1B0PRODES"  	})][05]		/*[07]*/	,NIL	 	/*[08]*/,	NIL 		/*[09]*/,			.F.			/*[10]*/,					NIL		/*[11]*/,	NIL		/*[12]*/,NIL					/*[13]*/,NIL			/*[14]*/,NIL			/*[15]*/,.F.			/*[16]*/,NIL	/*[17]*/)					
					oViewStruct:AddField( "P00SERAPRO"		/*[01]*/,"1200"		/*[02]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P00SERAPRO"  	})][12]	/*[03]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P00SERAPRO"  	})][13]/*[04]*/	,NIL				/*[05]*/	,"GET"					/*[06]*/	,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P00SERAPRO"  	})][05]		/*[07]*/	,NIL	 	/*[08]*/,	NIL 		/*[09]*/,			.F.			/*[10]*/,					NIL		/*[11]*/,	NIL		/*[12]*/,NIL					/*[13]*/,NIL			/*[14]*/,NIL			/*[15]*/,.F.			/*[16]*/,NIL	/*[17]*/)										
					oViewStruct:AddField( "P02CODIGO"			/*[01]*/,"1300"		/*[02]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P02CODIGO"  		})][12]	/*[03]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P02CODIGO"  		})][13]/*[04]*/	,NIL				/*[05]*/	,"GET"					/*[06]*/	,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P02CODIGO"  		})][05]		/*[07]*/	,NIL	 	/*[08]*/,	NIL 		/*[09]*/,			.F.			/*[10]*/,					NIL		/*[11]*/,	NIL		/*[12]*/,NIL					/*[13]*/,NIL			/*[14]*/,NIL			/*[15]*/,.F.			/*[16]*/,NIL	/*[17]*/)					
					oViewStruct:AddField( "P23TIPO"					/*[01]*/,"1400"		/*[02]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P23TIPO"  				})][12]	/*[03]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P23TIPO"  				})][13]/*[04]*/	,NIL				/*[05]*/	,"GET"					/*[06]*/	,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P23TIPO"  				})][05]		/*[07]*/	,NIL	 	/*[08]*/,	NIL 		/*[09]*/,			.F.			/*[10]*/,					NIL		/*[11]*/,	NIL		/*[12]*/,NIL					/*[13]*/,NIL			/*[14]*/,NIL			/*[15]*/,.F.			/*[16]*/,NIL	/*[17]*/)										
					oViewStruct:AddField( "P04UM"							/*[01]*/,"1500"		/*[02]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P04UM"  						})][12]	/*[03]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P04UM"  						})][13]/*[04]*/	,NIL				/*[05]*/	,"GET"					/*[06]*/	,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P04UM"  						})][05]		/*[07]*/	,NIL	 	/*[08]*/,	NIL 		/*[09]*/,			.F.			/*[10]*/,					NIL		/*[11]*/,	NIL		/*[12]*/,NIL					/*[13]*/,NIL			/*[14]*/,NIL			/*[15]*/,.F.			/*[16]*/,NIL	/*[17]*/)					
					oViewStruct:AddField( "P05ARMO"					/*[01]*/,"1600"		/*[02]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P05ARMO"  				})][12]	/*[03]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P05ARMO"  				})][13]/*[04]*/	,NIL				/*[05]*/	,"GET"					/*[06]*/	,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P05ARMO"  				})][05]		/*[07]*/	,NIL	 	/*[08]*/,	NIL 		/*[09]*/,			.F.			/*[10]*/,					NIL		/*[11]*/,	NIL		/*[12]*/,NIL					/*[13]*/,NIL			/*[14]*/,NIL			/*[15]*/,.F.			/*[16]*/,NIL	/*[17]*/)										
					oViewStruct:AddField( "P06ARMD"					/*[01]*/,"1700"		/*[02]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P06ARMD"  				})][12]	/*[03]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P06ARMD"  				})][13]/*[04]*/	,NIL				/*[05]*/	,"GET"					/*[06]*/	,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P06ARMD"  				})][05]		/*[07]*/	,NIL	 	/*[08]*/,	NIL 		/*[09]*/,			.F.			/*[10]*/,					NIL		/*[11]*/,	NIL		/*[12]*/,NIL					/*[13]*/,NIL			/*[14]*/,NIL			/*[15]*/,.F.			/*[16]*/,NIL	/*[17]*/)					

					oViewStruct:AddField( "P07QTDORIG"		/*[01]*/,"1800"		/*[02]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P07QTDORIG"  	})][12]	/*[03]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P07QTDORIG"  	})][13]/*[04]*/	,NIL				/*[05]*/	,"GET"					/*[06]*/	,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P07QTDORIG"  	})][05]		/*[07]*/	,NIL	 	/*[08]*/,	NIL 		/*[09]*/,			.T.			/*[10]*/,					NIL		/*[11]*/,	NIL		/*[12]*/,NIL					/*[13]*/,NIL			/*[14]*/,NIL			/*[15]*/,.F.			/*[16]*/,NIL	/*[17]*/)										
					oViewStruct:AddField( "P08SALDOAP"		/*[01]*/,"1800"		/*[02]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P08SALDOAP"  	})][12]	/*[03]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P08SALDOAP"  	})][13]/*[04]*/	,NIL				/*[05]*/	,"GET"					/*[06]*/	,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P08SALDOAP"  	})][05]		/*[07]*/	,NIL	 	/*[08]*/,	NIL 		/*[09]*/,			.T.			/*[10]*/,					NIL		/*[11]*/,	NIL		/*[12]*/,NIL					/*[13]*/,NIL			/*[14]*/,NIL			/*[15]*/,.F.			/*[16]*/,NIL	/*[17]*/)										



					oViewStruct:AddField( "P12QTENVIA"		/*[01]*/,"1800"		/*[02]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P12QTENVIA"  	})][12]	/*[03]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P12QTENVIA"  	})][13]/*[04]*/	,NIL				/*[05]*/	,"GET"					/*[06]*/	,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P12QTENVIA"  	})][05]		/*[07]*/	,NIL	 	/*[08]*/,	NIL 		/*[09]*/,			.T.			/*[10]*/,					NIL		/*[11]*/,	NIL		/*[12]*/,NIL					/*[13]*/,NIL			/*[14]*/,NIL			/*[15]*/,.F.			/*[16]*/,NIL	/*[17]*/)										
					oViewStruct:AddField( "P11SALDOOR"		/*[01]*/,"1900"		/*[02]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P11SALDOOR"  	})][12]	/*[03]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P11SALDOOR"  	})][13]/*[04]*/	,NIL				/*[05]*/	,"GET"					/*[06]*/	,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P11SALDOOR"  	})][05]		/*[07]*/	,NIL	 	/*[08]*/,	NIL 		/*[09]*/,			.F.			/*[10]*/,					NIL		/*[11]*/,	NIL		/*[12]*/,NIL					/*[13]*/,NIL			/*[14]*/,NIL			/*[15]*/,.F.			/*[16]*/,NIL	/*[17]*/)					
					oViewStruct:AddField( "P16SALDODE"		/*[01]*/,"2000"		/*[02]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P16SALDODE"  	})][12]	/*[03]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P16SALDODE"  	})][13]/*[04]*/	,NIL				/*[05]*/	,"GET"					/*[06]*/	,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P16SALDODE"  	})][05]		/*[07]*/	,NIL	 	/*[08]*/,	NIL 		/*[09]*/,			.F.			/*[10]*/,					NIL		/*[11]*/,	NIL		/*[12]*/,NIL					/*[13]*/,NIL			/*[14]*/,NIL			/*[15]*/,.F.			/*[16]*/,NIL	/*[17]*/)										
					oViewStruct:AddField( "P03DESCRIC"		/*[01]*/,"2100"		/*[02]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P03DESCRIC"  	})][12]	/*[03]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P03DESCRIC"  	})][13]/*[04]*/	,NIL				/*[05]*/	,"GET"					/*[06]*/	,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P03DESCRIC"  	})][05]		/*[07]*/	,NIL	 	/*[08]*/,	NIL 		/*[09]*/,			.F.			/*[10]*/,					NIL		/*[11]*/,	NIL		/*[12]*/,NIL					/*[13]*/,NIL			/*[14]*/,NIL			/*[15]*/,.F.			/*[16]*/,NIL	/*[17]*/)					
					oViewStruct:AddField( "P15CUSTOME"		/*[01]*/,"2200"		/*[02]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P15CUSTOME"  	})][12]	/*[03]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P15CUSTOME"  	})][13]/*[04]*/	,NIL				/*[05]*/	,"GET"					/*[06]*/	,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P15CUSTOME"  	})][05]		/*[07]*/	,NIL	 	/*[08]*/,	NIL 		/*[09]*/,			.F.			/*[10]*/,					NIL		/*[11]*/,	NIL		/*[12]*/,NIL					/*[13]*/,NIL			/*[14]*/,NIL			/*[15]*/,.F.			/*[16]*/,NIL	/*[17]*/)										
					oViewStruct:AddField( "P24NOMETIP"		/*[01]*/,"2300"		/*[02]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P24NOMETIP"  	})][12]	/*[03]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P24NOMETIP"  	})][13]/*[04]*/	,NIL				/*[05]*/	,"GET"					/*[06]*/	,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P24NOMETIP"  	})][05]		/*[07]*/	,NIL	 	/*[08]*/,	NIL 		/*[09]*/,			.F.			/*[10]*/,					NIL		/*[11]*/,	NIL		/*[12]*/,NIL					/*[13]*/,NIL			/*[14]*/,NIL			/*[15]*/,.F.			/*[16]*/,NIL	/*[17]*/)					
					oViewStruct:AddField( "P25GRUPO"				/*[01]*/,"2400"		/*[02]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P25GRUPO"  			})][12]	/*[03]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P25GRUPO"  			})][13]/*[04]*/	,NIL				/*[05]*/	,"GET"					/*[06]*/	,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P25GRUPO"  			})][05]		/*[07]*/	,NIL	 	/*[08]*/,	NIL 		/*[09]*/,			.F.			/*[10]*/,					NIL		/*[11]*/,	NIL		/*[12]*/,NIL					/*[13]*/,NIL			/*[14]*/,NIL			/*[15]*/,.F.			/*[16]*/,NIL	/*[17]*/)										
					oViewStruct:AddField( "P26NOMEGRP"		/*[01]*/,"2500"		/*[02]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P26NOMEGRP"  	})][12]	/*[03]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P26NOMEGRP"  	})][13]/*[04]*/	,NIL				/*[05]*/	,"GET"					/*[06]*/	,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P26NOMEGRP"  	})][05]		/*[07]*/	,NIL	 	/*[08]*/,	NIL 		/*[09]*/,			.F.			/*[10]*/,					NIL		/*[11]*/,	NIL		/*[12]*/,NIL					/*[13]*/,NIL			/*[14]*/,NIL			/*[15]*/,.F.			/*[16]*/,NIL	/*[17]*/)					
					oViewStruct:AddField( "P18ACAO"					/*[01]*/,"2600"		/*[02]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P18ACAO"  				})][12]	/*[03]*/,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P18ACAO"  				})][13]/*[04]*/	,NIL				/*[05]*/	,"GET"					/*[06]*/	,aFieldsApoio[aScan(aFieldsApoio,{|x|x[1]=="P18ACAO"  				})][05]		/*[07]*/	,NIL	 	/*[08]*/,	NIL 		/*[09]*/,			.F.			/*[10]*/,					NIL		/*[11]*/,	NIL		/*[12]*/,NIL					/*[13]*/,NIL			/*[14]*/,NIL			/*[15]*/,.F.			/*[16]*/,NIL	/*[17]*/)										
					
					
					
					
EndCase
Return oViewStruct









/** ------------------------------------------------------------------------------------------
{Protheus.doc} FunR91TrataMarca
WorkProcess
Marca / Desmarca registros do Model com Excluido / não exluido

@param: cPar01TipoFiltro 
Implementa Filtro para exibição
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso:    NIL   
------------------------------------------------------------------------------------------ **/
Static Function FunR91TrataMarca(cPar01FuncaoExecutar)

Local aArea							:= GetArea()
Local	oModel						:=	FWModelActive()
Local oModelXX7			:=	oModel:GetModel('KF1AA31_XX7') 
Local lRet		      				:= .T.
Local nLinModel    			:= 0
Local aSaveLines 					:= FWSaveRows()

// EXEMPLO PARA PESQUISA FUTURA nLin := oModelFNE:AddLine()

For nX9 := 1 To oModelXX7:Length() 
    oModelXX7:GoLine( nX9 )
				Do Case
				Case UPPER(AllTrim(cPar01FuncaoExecutar)) = "FUN050SELETOR_145_MARCAR_COMO_CANCELADO"
									oModelXX7:SetValue("P33DEL"  , "DEL" )	
									oModelXX7:DeleteLine()
				Case UPPER(AllTrim(cPar01FuncaoExecutar)) = "FUN050SELETOR_150_DESMARCAR_CANCELADO"
									If oModelXX7:IsDeleted() 
												oModelXX7:UnDeleteLine()
												oModelXX7:SetValue("P33DEL"  , "" )	
									Endif
				EndCase					
Next nX9          

FWRestRows( aSaveLines )
Return lRet












//-------------------------------------------------------------------
/*/{Protheus.doc} 
Gereciamento de ARQTRF_ArmazToArmaz
          
@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  5.00.00
@Uso: KQC1B025
/*/
//-------------------------------------------------------------------
Static Function FunR310ReportStart()

Local oReport
Local   aArea						     := GetArea()
Private	oModel				      :=	FWModelActive()
Private oModelXX7			    :=	oModel:GetModel('KF1AM45_XX7') 
Private lLinAtiva       := Nil
Private aSaveLines      := FWSaveRows()
Private nX              := 0
Private nLinXX7         := Nil
Private nContadeletados := 0
Private aFieldsApoio				:= u_KF1AA23H()
Private aAmb007ARQTRF_ViewCampos := {}
Private cNomeArq								:=	""

//aFieldsApoio	:= {}


	
//////////////////////////////////////////////////////////////////////////
// Gera arquivo temporario		                     																							//
//////////////////////////////////////////////////////////////////////////
cAliasTMP01 := FunR320ReportCriaTabTmp()
	
//////////////////////////////////////////////////////////////////////////
// Atualiza/Popula arquivo temporario		          																							//
//////////////////////////////////////////////////////////////////////////
FunR330ReportAtualTabTmp()

DBSelectArea("cAliasTMP01")
dbGotop()

	//If FindFunction("TRepInUse") .And. TRepInUse()
				oReport := ReportDef()
				oReport:PrintDialog()
	//EndIf

// Fecha tabela temporaria	
dbSelectArea("cAliasTMP01")
cAliasTMP01->(DbCloseArea())
// Exclui tabela tem´poraria
If TCCanOpen(cNomeArq)
	TCDelFile(cNomeArq)
EndIf




	
RestArea(aArea)	
FWRestRows(aSaveLines)
Return Nil


//--------------------------------------------------------------------------------------------------------
/*/ {Protheus.doc}  ReportDef
A funcao estatica ReportDef devera ser criada para todos os relatorios que poderao ser agendados pelo usuario. 

@author siegklenes.beulke
@version 1.0
@since 25/07/2013
@return oReport Objeto do Relatorio.

/*/
//--------------------------------------------------------------------------------------------------------

Static Function ReportDef()
Local oReport, oSection  // , oSection2
Local cNameReport   := "Prima_Work_" 	+ "_" + Dtos(Date()) + Substr(Time(),1,2)+Substr(Time(),4,2)+Substr(Time(),7,2) 
Local cTituloReport := cNameReport

	//+------------------------------------------------------------------------+
//| "Criacao do componente de impressao                                      | "
//| "                                                                        | "
//| "TReport():New                                                           | "
//| "ExpC1 : Nome do relatorio                                               | "
//| "ExpC2 : Titulo                                                          | "
//| "ExpC3 : Pergunte                                                        | "
//| "ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  | "
//| "ExpC5 : Descricao                                                       | "
//| "                                                                        | "
//+------------------------------------------------------------------------+

//oReport := TReport():New(cNameReport,cTituloReport,"cAliasTMP01", {|oReport| ReportPrint(oReport)}, "Prima_WP5_" } )	  /*Descricao do relatório*/)	
oReport := TReport():New(cNameReport,cTituloReport,"cAliasTMP01", {|oReport| ReportPrint(oReport)}, "Prima_WP5_" )	//  /*Descricao do relatório*/)	



oReport:SetLandscape(.T.)   //Define a oriadmientação de página do relatório como paisagem  ou retrato. .F.=Retrato; .T.=Paisagem
oReport:SetTotalInLine(.T.) //Define se os totalizadores serão impressos em linha ou coluna 
// oReport:HideParamPage() //Oculta página de parametros

oSection := TRSection():New(oReport,"Prima_Work_"  	 ,{"(cAliasTMP01)","cAliasTMP01"},{"Prima_WP5_"  }/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oSection:SetTotalInLine(.T.)  //Define se os totalizadores serão impressos em linha ou coluna. .F.=Coluna; .T.=Linha
	
//+------------------------------------------------------------------------+
//|Criacao da celulas da secao do relatorio                                |
//|                                                                        |
//|TRCell():New                                                            |
//|ExpO1 : Objeto TSection que a secao pertence                            |
//|ExpC2 : Nome da celula do relatório. O SX3 será consultado              |
//|ExpC3 : Nome da tabela de referencia da celula                          |
//|ExpC4 : Titulo da celula                                                |
//|        Default : X3Titulo()                                            |
//|ExpC5 : Picture                                                         |
//|        Default : X3_PICTURE                                            |
//|ExpC6 : Tamanho                                                         |
//|        Default : X3_TAMANHO                                            |
//|ExpL7 : Informe se o tamanho esta em pixel                              |
//|        Default : False                                                 |
//|ExpB8 : Bloco de código para impressao.                                 |
//|        Default : ExpC2                                                 |
//|                                                                        |
//+------------------------------------------------------------------------+
//	GetSx3Inf @return aRetorno Array {cTitulo,cCbox,cPicture}
//TRCell():New(oSection,/*X3_CAMPO*/,/*Tabela*/,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

///////////////////////////////////////////////////////////
// Define campos participantes																											//
///////////////////////////////////////////////////////////
aAmb007ARQTRF_ViewCampos := aA1ARQTRF_ReportHeader

For nProc1Run := 1 To Len(aAmb007ARQTRF_ViewCampos)
    // Procura inicialmente no array de Campos Online aFieldsApoio
				For Lk1Next := 1 To Len(aFieldsApoio)
        If aFieldsApoio[Lk1Next][01] = aAmb007ARQTRF_ViewCampos[nProc1Run]
											//TRCell():New(oSection,/*X3_CAMPO*/              ,/*Tabela*/ 			,/*Titulo*/                ,/*Picture*/               ,/*Tamanho*/                     ,/*lPixel*/,/*{|| code-block de impressao }*/)
											TRCell():New(oSection  ,aFieldsApoio[Lk1Next][01] ,"cAliasTMP01" ,aFieldsApoio[Lk1Next][12] ,aFieldsApoio[Lk1Next][05] ,aFieldsApoio[Lk1Next][03] ,/*lPixel*/,/*{|| code-block de impressao }*/)	
           Exit
        Endif
    Next Lk1Next    
Next nProc1Run

Return oReport









//--------------------------------------------------------------------------------------------------------
/*/ {Protheus.doc}  ReportPrint
A funcao estatica ReportDef devera ser criada para todos os relatorios que poderao ser agendados pelo usuario.  

@param oReport Objeto do relatório  
@author Siegklenes.beulke
@version 1.0
@since 01/08/2013
@return Nil
/*/
//--------------------------------------------------------------------------------------------------------
Static Function ReportPrint(oReport)

Local oSection  := oReport:Section(1)
//	Local oSection2  := oReport:Section(1):Section(1)
Local   aArea := GetArea()

dbSelectArea("cAliasTMP01")
	While !Eof()
		oSection:Init()
		oReport:IncMeter()
		oSection:PrintLine()
		
		dbSkip()
		// oSection:Finish()  // totalizador quando relatorio tiver 2 seção
	EndDo

	RestArea(aArea)
Return Nil













//-------------------------------------------------------------------
/*/{Protheus.doc} 

Gera/Prepara arquivo temporario
          
@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso: KQC1P100
/*/
//-------------------------------------------------------------------

Static Function FunR320ReportCriaTabTmp()

Local aCampos := {}
Local cAlias  := ""
Local aFieldsApoio				:= u_KF1AA23H()

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Tratamento exibir campos conforme a  função que esta sendo executada bem como sua ordem de apresentação na VIEWDEF		//
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
For nProc1Run := 1 To Len(aA1ARQTRF_ReportHeader)
				// Procura inicialmente no array de Campos Online aFieldsApoio
				For Lk1Next := 1 To Len(aFieldsApoio)
   					If Upper(AllTrim(aFieldsApoio[Lk1Next][01])) = Upper(AllTrim(aA1ARQTRF_ReportHeader[nProc1Run]))
											//             01-Nome do Campo                										,02-Tipo Campo                    									,03-Tamanho campo         				    									,04-Decimais Campo
											AADD(aCampos, {aFieldsApoio[Lk1Next][01] ,aFieldsApoio[Lk1Next][02] ,aFieldsApoio[Lk1Next][03]	,aFieldsApoio[Lk1Next][04] })	
      					Exit
   					Endif
				Next Lk1Next    
Next nProc1Run


//----------------------------------------------------------------+
// Cria Arquivo Temporario no Banco de Dados                                      +
//----------------------------------------------------------------+

cNomeArq:=CriaTrab(Nil,.F.)
IF TCCanOpen(cNomeArq)
	TCDelFile(cNomeArq)
ENDIF
DBCreate(cNomeArq,aCampos, "TOPCONN")
DbUseArea(.T.,"TOPCONN",cNomeArq,"cAliasTMP01")
DBSelectArea("cAliasTMP01")
cChave := "P02CODIGO"
cAliasTMP01->(DbCreateIndex(cNomeArq, cChave,{|| &cChave},.F.))
Return Nil









//-------------------------------------------------------------------
/*/{Protheus.doc} 
Gera/Prepara arquivo temporario
          
@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso: KQC1P100
/*/
//-------------------------------------------------------------------
Static Function FunR330ReportAtualTabTmp()

Local oModelXX7							:=	oModel:GetModel('KF1AA31_XX7') 
Local cArea		     				:= GetArea()
Local lRet		      				:= .T.
Local nLinModel    			:= 0
Local aSaveLines 					:= FWSaveRows()

For nX := 1 To oModelXX7:Length()
  	 oModelXX7:GoLine( nX )
				If oModelXX7:IsDeleted() 
							Loop
				Endif						
				/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				// Tratamento exibir campos conforme a  função que esta sendo executada bem como sua ordem de apresentação na VIEWDEF		//
				/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
				DBSelectArea("cAliasTMP01")
				Reclock("cAliasTMP01",.T.)
				For nProc1Run := 1 To Len(aA1ARQTRF_ReportHeader)
								// Procura inicialmente no array de Campos Online aFieldsApoio
								For Lk1Next := 1 To Len(aFieldsApoio)
   									If aFieldsApoio[Lk1Next][01] = aA1ARQTRF_ReportHeader[nProc1Run]
															xVar01NomeVar	:= Nil
															xVar02Result		:= Nil

															xVar01NomeVar	:= aFieldsApoio[Lk1Next][01]
															xVar02Result		:= oModelXX7:GetValue(aFieldsApoio[Lk1Next][01])

															Replace 	&xVar01NomeVar	With xVar02Result
      									Exit
   									Endif
								Next Lk1Next    
				Next nProc1Run
				DBSelectArea("cAliasTMP01")
   	MsUnlock()				
Next nX				


Return Nil



/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////// BLOCO RESPONSAVEL POR EFETUAR MOVIMENTAÇÃO ///////////////////////////////////////////////////////////////////


/** ------------------------------------------------------------------------------------------
{Protheus.doc} KF1AMF3   KF1AMF3_01_ArmToArmPadrao
WorkProcess  - A finaliadde desta função é possibilitar a execução das etapas de processamento
de movimentação de materiais


@param: Nil
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso: KQA1F100

KQA1F100     8 Caracter
KQ A 1 P 100
KQ A 1 P 100
|  | | | |----------> Sequencial - Ocorre em Passos de 5
|  | | |------------> M=Model  F=Função Prima   B=Bliblioteca  C=Função Cliente    P=Cadastros Processos cliente  L=LICENCIAMENTO AUTENTICAÇÃO  I=Interface de Processameto
|  | | -------------> Versao do Produto
|  |----------------> Prefixo do Produto A = WorkProcess
|-------------------> Prefixo Prima


LEGADO - User Function KQA1F115()
------------------------------------------------------------------------------------------ **/
Static Function KF1AMF3()


Local aArea							:= GetArea()
Local aButtons				:= {}
Local lOk       		:= .T.

Private cRLF	    	:= CHR(13) + CHR(10)
Private nOPCA   		:=	1
Private cPICT     :=	"@E 9,999,999.9999"
Private c2PICT    :=	"@E 9,999,999.9999"

oProcess := MsNewProcess():New( { | lEnd | lOk := F01A406( @lEnd) }, "Atualizando", "Aguarde, atualizando ...", .F. )
oProcess:Activate()
RestArea( aArea )
Return(.T.)












/** ------------------------------------------------------------------------------------------
{Protheus.doc} F01A406
WorkProcess - Processa movimentação de materiais
@param: Array
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso: F01A406 
------------------------------------------------------------------------------------------ **/
Static Function F01A406()

local lRET           := .T.
local P19D4TRT
local lAchouD4TRT
local   cNumPV
local   ni
PRIVATE cITEM 				:= '00'
PRIVATE lSldPedidoOk	:= .T.
PRIVATE lPcoPedidoOk	:= .T.
Private lTemOrigem		:= .T.
Private lTemdestino		:= .T.
Private D3LOCALIZ			:= ""
Private D3LOTECTL			:= ""
Private D3NUMLOTE			:= ""
Private D3NUMSERI			:= ""
Private D3POTENCI			:= 0
Private D3DTVALID     := Ctod("  /  /  ")
PRIVATE lSB2SldOk			:= .T.

_cTipoSeparacao			:= "" //       PRIMA ALTEROU 27/04/2015 c10ProcessoOriginal

nEmpTransferidos  		:= 0
nTransferidos					:= 0
nEmpTransferidos			:= 0

dbSelectArea("ARQTRF")
dbGotop()
While !eof()
						// Todas as regras de negocios ficam na tabela ARQTRF
						If Substr(P00SERAPRO,1,3) <> "SIM"
									dbSelectArea("ARQTRF")		
									dbSkip()
									Loop
						Endif			
      If ARQTRF->P33DEL = "DEL"
         // registro sera ignorado/nao transferido
         dbSelectArea("ARQTRF")
         dbskip()
         Loop
      Endif
      If "FATAL" $ ARQTRF->CRITICA01
         // registro sera ignorado/nao transferido
         dbSelectArea("ARQTRF")
         dbskip()
         Loop
      Endif
      If ARQTRF->P12QTENVIA	= 0
      			// registro sera ignorado/nao transferido
      			dbSelectArea("ARQTRF")
      			dbskip()
      			Loop
      Endif      

      /////////////////// INICIO TRATA SB2-SALDOS FISICOS E FINANCEIRO E EMPENHOS  //////////////////////////
      SB2TrfMovimenta()
      /////////////////// INICIO TRATA SB2-SALDOS FISICOS E FINANCEIRO E EMPENHOS  //////////////////////////


      /////////////////// FIM  TRATA SD3-MOVIMENTOS    //////////////////////////
	     If ARQTRF->P21B1RASTR  <> "L" .AND.  ARQTRF->P22B1LOCAL <> "S"
     		  /////////////////// SD3 INICIO   SE MATERIAL NAO TEM CONTROLE DE LOTE/RASTREABILIDADE   GERA MOVIMENTOS EM SD3   ////////////////////////
	        // LOTE     M->P21B1RASTR P21B1RASTRO-Rastreabilidade
  	      // ENDERECO P22B1LOCAL P22B1LOCALIZ-Enderecamento
 	 	     D3LOCALIZ		:= ""
				     D3LOTECTL		:= ""
		 		    D3NUMLOTE		:= ""
				     D3NUMSERI		:= ""
				     D3POTENCI		:= 0
	        D3DTVALID      := Ctod("  /  /")
         Do Case
         Case ARQTRF->P45SD3ENTR  = "S" .AND. ARQTRF->P46SD3SAID  = "S"
              // P45SD3ENTR      SD3-Gera Movimento Entrada S/N
              // P46SD3SAID      SD3-Gera Movimento Saida S/N

         	    // Gera movimenros em SD3, REQUISICAO E DEVOLUCAO
	             cDOC   := NextNumero("SD3",2,"D3_DOC",.T.)
         	    cDOC   := A261RetINV(cDoc)
	             cNUMSEQ := ProxNum()
  	           // SD3-GERA MOVIMENTO DE SAIDA DO ARMAZEM ORIGEM
    	         SD3Gera(ARQTRF->P44TMSAIDA,ARQTRF->P02CODIGO,ARQTRF->P12QTENVIA,"RE4",ARQTRF->P05ARMO,cDOC,dDATABASE,(ARQTRF->P12QTENVIA * ARQTRF->P15CUSTOME),cNUMSEQ,SubStr(cUsuario,7,15),"00",ARQTRF->P01ORDEMPR,D3LOCALIZ, D3LOTECTL,  D3NUMLOTE, D3NUMSERI , D3POTENCI,D3DTVALID)
      	       // SD3-GERA MOVIMENTO DE ENTRADA NO ARMAZEM DESTINO
        	     SD3Gera(ARQTRF->P43TMENTRA,ARQTRF->P02CODIGO,ARQTRF->P12QTENVIA,"DE4",ARQTRF->P06ARMD,cDOC,dDATABASE,(ARQTRF->P12QTENVIA * ARQTRF->P15CUSTOME),cNUMSEQ,SubStr(cUsuario,7,15),"00",ARQTRF->P01ORDEMPR,D3LOCALIZ, D3LOTECTL,  D3NUMLOTE, D3NUMSERI , D3POTENCI,D3DTVALID)

         Case ARQTRF->P45SD3ENTR  = "S"
              // P45SD3ENTR      SD3-Gera Movimento Entrada S/N           
         	    // Gera movimenros em SD3, REQUISICAO E DEVOLUCAO
	             cDOC   := NextNumero("SD3",2,"D3_DOC",.T.)
         	    cDOC   := A261RetINV(cDoc)
	             cNUMSEQ := ProxNum()
      	       // SD3-GERA MOVIMENTO DE ENTRADA NO ARMAZEM DESTINO
        	     SD3Gera(ARQTRF->P43TMENTRA,ARQTRF->P02CODIGO,ARQTRF->P12QTENVIA,"DE4",ARQTRF->P06ARMD,cDOC,dDATABASE,(ARQTRF->P12QTENVIA * ARQTRF->P15CUSTOME),cNUMSEQ,SubStr(cUsuario,7,15),"00",ARQTRF->P01ORDEMPR,D3LOCALIZ, D3LOTECTL,  D3NUMLOTE, D3NUMSERI , D3POTENCI,D3DTVALID)

         Case ARQTRF->P46SD3SAID  = "S"
              // P46SD3SAID      SD3-Gera Movimento Saida S/N           
         	    // Gera movimenros em SD3, REQUISICAO E DEVOLUCAO
	             cDOC   := NextNumero("SD3",2,"D3_DOC",.T.)
         	    cDOC   := A261RetINV(cDoc)
	             cNUMSEQ := ProxNum()
  	           // SD3-GERA MOVIMENTO DE SAIDA DO ARMAZEM ORIGEM
    	         SD3Gera(ARQTRF->P44TMSAIDA,ARQTRF->P02CODIGO,ARQTRF->P12QTENVIA,"RE4",ARQTRF->P05ARMO,cDOC,dDATABASE,(ARQTRF->P12QTENVIA * ARQTRF->P15CUSTOME),cNUMSEQ,SubStr(cUsuario,7,15),"00",ARQTRF->P01ORDEMPR,D3LOCALIZ, D3LOTECTL,  D3NUMLOTE, D3NUMSERI , D3POTENCI,D3DTVALID)
         EndCase
      Endif
      /////////////////// FIM  TRATA SD3-MOVIMENTOS    //////////////////////////

      /////////////////// INICIO TRATA SB8-SALDOS LOTE RASTREABILIDADE  //////////////////////////
      // Verifica se material tem controle por Lote/rastreabilidade
      If ARQTRF->P21B1RASTR  = "L"  //  Rastreabilidade"
         If ARQTRF->P36SB8SLDE     = "S"            // Transfere SB8-SALDO para processamento de transferencia, contera S/N
            // DIMINUE/AUMENTA  SALDO EM SALDOS LOTE RASTREABILIDADE
            SB8OrigemDestino(ARQTRF->P02CODIGO,ARQTRF->P05ARMO, ARQTRF->P06ARMD)
         Endif   
      Endif   
      /////////////////// INICIO TRATA SB8-SALDOS LOTE RASTREABILIDADE  //////////////////////////

      /////////////////// INICIO TRATA SBF-SALDOS ENDERECOS/LOCALIZACA  //////////////////////////
      // Verifica se material tem controle por Lote/rastreabilidade
      If ARQTRF->P22B1LOCAL     = "S"    // P22B1LOCALIZ-Enderecamento
         If ARQTRF->P38SBFSLDE  = "S"    // Transfere SBF-SALDO para processamento de transferencia, contera S/N
            // DIMINUE/AUMENTA  SALDO EM SALDOS LOTE RASTREABILIDADE
            SBFOrigemDestino(ARQTRF->P02CODIGO,ARQTRF->P05ARMO, ARQTRF->P06ARMD)
         Endif   
      Endif   
      /////////////////// FIM TRATA BF-SALDOS ENDERECOS/LOCALIZACA  //////////////////////////////

     dbSelectArea("ARQTRF")
     dbSkip()
Enddo





RETURN()

If nTransferidos	<> 0
   MsgAlert("Foram transferidos para Processo" + Transform(nTransferidos,"@E 999999") + "     Documento de transferencia = "+cDOC) 
Endif  

If nEmpTransferidos	<> 0
   MsgAlert("APENAS EMPENHO TRANSFERIDO" + Transform(nEmpTransferidos,"@E 999999") ) 
Endif  

Return(lRET)








/** ------------------------------------------------------------------------------------------
{Protheus.doc} SB2TrfMovimenta
WorkProcess
Para registros com impedimentos de movimentos por falta de saldo ou por critica de processamento
esta rotina gera bloqueio nas tabelas de movimento. Seta as permissões como Nao
          
@param: Array
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso: SB2TrfMovimenta 
------------------------------------------------------------------------------------------ **/
Static Function SB2TrfMovimenta()

Local lSB2	:= .T.
Local BaixaEmpenho     := "NAO"
Local SomaEmpenho      := "NAO"
Local QtdEmpenho       := 0

/////////////////////////////////// INICIO SALDO TRATA A ORIGEM DO MATERIAL ////////////////////////////////////////////////
// SALDO ORIGEM POSICIONA - REGISTRO DEVE EXISTIR//
dbSelectArea("SB2")
dbSetOrder(1)
dbGotop()
If !dbSeek(xFilial("SB2") + ARQTRF->P02CODIGO + ARQTRF->P05ARMO )
   lSB2	:= .F.
   MsgBox("ERRO GRAVE.. A rotina SB2TrfMovimenta(SALDO ORIGEM) responsavel pela diminuição de saldos/valores Nao conseguiu localizar na tabela SB2 o componente "+ARQTRF->P02CODIGO+"  no Armazem "+ARQTRF->P05ARMO)
   MsgBox("Solicite Suporte, relate esta ocorrencia. Os saldos ficaram comprometidos")
   Return(lSB2)
Endif

If ARQTRF->P49SB2SLDE = "S"
   // PAR_A00112    // M->P49SB2SLDE -       SB2-ORIGEM ARMAZEM  BAIXAR SB2-SALDO para processamento de transferencia, contera S/N
   SB2->(RECLOCK("SB2",.F.))
   SB2->B2_QATU    := SB2->B2_QATU  -  ARQTRF->P12QTENVIA			// SB2->B2_QATU  -  M->P12QTENVIA
   SB2->B2_QTSEGUM := SB2->B2_QATU  *  SB1->B1_CONV
   SB2->B2_VATU1   := SB2->B2_CM1  *  SB2->B2_QATU
   SB2->B2_VATU2   := SB2->B2_VATU1  / SM2->M2_MOEDA2
   SB2->B2_VATU3   := SB2->B2_VATU1  / SM2->M2_MOEDA3
   SB2->B2_VATU3   := SB2->B2_VATU1  / SM2->M2_MOEDA4
   SB2->B2_VATU4   := SB2->B2_VATU1  / SM2->M2_MOEDA5
   SB2->B2_CM2     := SB2->B2_VATU2  / SB2->B2_QATU
   SB2->B2_CM3     := SB2->B2_VATU3  / SB2->B2_QATU
   SB2->B2_CM4     := SB2->B2_VATU4  / SB2->B2_QATU
   SB2->B2_CM5     := SB2->B2_VATU5  / SB2->B2_QATU
   SB2->B2_USAI    := dDataBase
   SB2->(MSUNLOCK())
Endif



// TRATA ORIGEM EMPENHO //
If ARQTRF->P50SB2EMPE = "S"
        // PC1050_MNCO1020 - PADRAO-PRIMA-Reposicao de Perda de Material ao Processo Prod 
        // PB1050_MOV1010 - PADRAO-PRIMA-Movimentacao de Materiais entre Armazens
        // Inicio tratamento do campo M->P42EMPETRF     := PRIMA12ROT_Rota->PAR_A00114  T=" + "Baixar todo saldo empenhado do material" ,"P=" + "Baixa proporcional ao saldo transferido do material"  }})
        SB2->(RECLOCK("SB2",.F.))
        SB2->B2_QEMP    := SB2->B2_QEMP  - ARQTRF->P12QTENVIA		// //  *QTD. A TRANSFERIR
        SB2->(MSUNLOCK())
Endif
///////////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////// Trata ORIGEM ARMAZEM SALDO E EMPENHO /////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////




///////////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////// Trata DESTINO ARMAZEM SALDO E EMPENHO /////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////////
// SALDO DESTINO //
// SALDO DESTINO POSICIONA - SE NAO EXITIR ENTÃO CRIA REGISTRO COM DADOS PADRÃO

// Posiciona e/ou cria
dbSelectArea("SB2")
dbSetOrder(1)
dbGotop()
If !dbSeek(xFilial("SB2") + ARQTRF->P02CODIGO + ARQTRF->P06ARMD )
   SB2->(RECLOCK("SB2",.T.))
   SB2->B2_FILIAL  := xFilial("SB2")
   SB2->B2_COD     := ARQTRF->P02CODIGO
   SB2->B2_LOCAL   := ARQTRF->P06ARMD
   SB2->(MSUNLOCK())
Endif

If ARQTRF->P34SB2SLDE = "S"
   // PAR_A00115    // M->P34SB2SLDE -      SB2-DESTINO ARMAZEM Transfere SALDO S/N
   SB2->(RECLOCK("SB2",.F.))
   SB2->B2_CM1     := ((SB2->B2_QATU *   SB2->B2_CM1) + (ARQTRF->P12QTENVIA * ARQTRF->P15CUSTOME)) / (SB2->B2_QATU + ARQTRF->P12QTENVIA)
   SB2->B2_QATU    := SB2->B2_QATU  +  ARQTRF->P12QTENVIA
   SB2->B2_QTSEGUM := SB2->B2_QATU  *  SB1->B1_CONV
   SB2->B2_VATU1   := SB2->B2_QATU  *  SB2->B2_CM1
   SB2->B2_VATU2   := SB2->B2_VATU1  / SM2->M2_MOEDA2
   SB2->B2_VATU3   := SB2->B2_VATU1  / SM2->M2_MOEDA3
   SB2->B2_VATU3   := SB2->B2_VATU1  / SM2->M2_MOEDA4
   SB2->B2_VATU4   := SB2->B2_VATU1  / SM2->M2_MOEDA5
   SB2->B2_CM2     := SB2->B2_VATU2  / SB2->B2_QATU
   SB2->B2_CM3     := SB2->B2_VATU3  / SB2->B2_QATU
   SB2->B2_CM4     := SB2->B2_VATU4  / SB2->B2_QATU
   SB2->B2_CM5     := SB2->B2_VATU5  / SB2->B2_QATU
   SB2->B2_USAI    := dDataBase
   SB2->(MSUNLOCK())
Endif


If ARQTRF->P35SB2EMPE = "S"

        SB2->(RECLOCK("SB2",.F.))
        Do Case
        Case ARQTRF->P42EMPETRF = "P" // P=" + "Baixa proporcional ao saldo transferido do material
             SB2->B2_QEMP    := SB2->B2_QEMP  + ARQTRF->P12QTENVIA		// //  *QTD. A TRANSFERIR
        Case ARQTRF->P42EMPETRF = "T" // T="  + "Baixar todo saldo empenhado do material"
             // Solicitou o envio total do empenho na primeira transferencia.
             // Se houver um segundo envio de saldo a rotina bão deve enviar mais empenho, utiliza campo ARQTRF->P09TRANSFE (Quantidade ja transferida)
             // Verifica se ja houve transferencia de saldo/empenho
             If ARQTRF->P09TRANSFE    = 0    // ARQTRF->P09TRANSFE = 0
                // Nunca houve uma transferencia, então baixa todo o empenho
                SB2->B2_QEMP    := SB2->B2_QEMP  + ARQTRF->P08SALDOAP  // ERRADO ARQTRF->P09TRANSFE   // Qtde.Enviada ao Processo  // ARQTRF->P08SALDOAP    // SD4TMP->D4_QUANT			// /// ARQTRF->P12QTENVIA		// //  *QTD. A TRANSFERIR
              Endif   
        Endcase     
        SB2->B2_USAI    := dDataBase
        SB2->(MSUNLOCK())

Endif
Return()







/** ------------------------------------------------------------------------------------------
{Protheus.doc} SD3Gera
WorkProcess
Gera movimentos de materiais           
@param: Array
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso: SD3Gera 
------------------------------------------------------------------------------------------ **/
Static Function SD3Gera(D3TM,D3COD,D3QUANT,D3CF,D3LOCAL,D3DOC,D3EMISSAO,D3CUSTO1,D3NUMSEQ,D3USUARIO,D3CHAVE,D3PRIMA01,D3LOCALIZ, D3LOTECTL,  D3NUMLOTE, D3NUMSERI , D3POTENCI, D3DTVALID)

dbSelectArea('SD3')
SD3->(RECLOCK("SD3",.T.))
SD3->D3_FILIAL  := xFilial("SD3")
SD3->D3_TM      := D3TM	
SD3->D3_COD     := D3COD	
SD3->D3_UM      := SB1->B1_UM
SD3->D3_QUANT   := D3QUANT	
SD3->D3_CF      := D3CF	  	
SD3->D3_CONTA   := SB1->B1_CONTA
SD3->D3_LOCAL   := D3LOCAL	
SD3->D3_DOC     := D3DOC	
SD3->D3_EMISSAO := D3EMISSAO	
SD3->D3_GRUPO   := SB1->B1_GRUPO
SD3->D3_CUSTO1  := D3CUSTO1		
SD3->D3_CC      := SB1->B1_CC
SD3->D3_NUMSEQ  := D3NUMSEQ		
SD3->D3_USUARIO := D3USUARIO	
SD3->D3_CHAVE   := D3CHAVE 		
SD3->D3_SEGUM   := SB1->B1_SEGUM
SD3->D3_QTSEGUM := SD3->D3_QUANT * SB1->B1_CONV
SD3->D3_TIPO    := SB1->B1_TIPO
SD3->D3_PRIMA01 := D3PRIMA01	// P01ORDEMPR

SD3->D3_CUSTO2  := SD3->D3_CUSTO1 / SM2->M2_MOEDA2
SD3->D3_CUSTO3  := SD3->D3_CUSTO1 / SM2->M2_MOEDA3
SD3->D3_CUSTO4  := SD3->D3_CUSTO1 / SM2->M2_MOEDA4
SD3->D3_CUSTO5  := SD3->D3_CUSTO1 / SM2->M2_MOEDA5
SD3->D3_LOCALIZ	:= D3LOCALIZ
SD3->D3_LOTECTL	:= D3LOTECTL
SD3->D3_NUMLOTE	:= D3NUMLOTE
SD3->D3_NUMSERI	:= D3NUMSERI
SD3->D3_POTENCI	:= D3POTENCI
SD3->D3_DTVALID := D3DTVALID
SD3->(MSUNLOCK())
   
dbSelectArea('SD3')   
Return()



             
             
             
             
             
             
             
             

/** ------------------------------------------------------------------------------------------
{Protheus.doc} SB8OrigemDestino
WorkProcess
Gera movimentos para tabela de Saldos de Lotes / Rastreabilidade

@param: Array
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso: SB8OrigemDestino 
------------------------------------------------------------------------------------------ **/             
Static Function SB8OrigemDestino(B8COD,B8ORILOCAL,B8DESLOCAL)

Local lSB8  := .T.
Local lSb8ExistDestino := .F.
Local nSB8RecNoOrigemLote := 0
Local D3LOCALIZ       := ""
Local D3LOTECTL       := ""
Local D3NUMLOTE       := ""
Local D3NUMSERI       := ""
Local D3POTENCI       := 0

If ARQTRF->P21B1RASTR  <> "L"  //  Rastreabilidade"
   // Nao Tem Controle de Rastreabilidade
   Return(lSB8)
Endif

cDOC   := NextNumero("SD3",2,"D3_DOC",.T.)
cDOC   := A261RetINV(cDoc)

// Posiciona na tabela temporaria que contem os lotes selecionados
dbSelectArea("SB8TMP")
dbGotop()
While !eof()
      If SB8TMP->B8_PRODUTO + SB8TMP->B8_LOCAL <> B8COD + B8ORILOCAL
         dbSelectArea("SB8TMP")
         dbskip()
         Loop
      Endif
      // Verifica se para o lote separado houve liberacao para transferencia
      If SB8TMP->B8QTDLIB = 0
         // Nao houve liberacao
         dbSelectArea("SB8TMP")
         dbskip()
         Loop
      Endif

      // Busca o Produto + Armazem na tabela oficial de lotes
      dbSelectArea("SB8")
      dbSetOrder(1)
      dbGotop()
      dbSeek(xFilial("SB8") + B8COD + B8ORILOCAL )
      While !eof()
            // Trata Origem
            If SB8->B8_PRODUTO + SB8->B8_LOCAL <> B8COD + B8ORILOCAL
               Exit
            Endif
            If SB8->B8_LOTECTL + SB8->B8_NUMLOTE <> SB8TMP->B8_LOTECTL + SB8TMP->B8_NUMLOTE
               dbSelectArea("SB8")
               dbSkip()
               Loop
            Endif
            // Achou Lote elegivel, entao processa
            dbSelectArea("SB8")
            SB8->(RECLOCK("SB8",.F.))

            // ORIGEM ARMAZEM - Inicia Tratamento de SALDO
            If ARQTRF->P51SB8SLDE  = "S"
               // PAR_A00123 // M->P51SB8SLDE -       SB8-ORIGEM ARMAZEM  BAIXAR SB8-SALDO para processamento de transferencia, contera S/N
               Replace SB8->B8_SALDO With SB8->B8_SALDO - SB8TMP->B8QTDLIB
            Endif

            // ORIGEM ARMAZEM - Inicia Tratamento de EMPENHO
            If ARQTRF->P52SB8EMPE  = "S"
               // PAR_A00124")))    // M->P52SB8EMPE -       SB8-ORIGEM ARMAZEM  BAIXAR SB8-EMPENHO para processamento de transferencia, contera S/N
               Replace SB8->B8_EMPENHO With SB8->B8_EMPENHO - SB8TMP->B8QTDLIB
            Endif

            SB8->(MSUNLOCK())

            // Guarda posicao fisica do registro para dar continuidade ao processo
            nSB8RecNoOrigemLote := RECNO()
            cFilial             := SB8->B8_FILIAL
            cNumLote            := SB8->B8_NUMLOTE
            cProduto            := SB8->B8_PRODUTO
            cLocal              := SB8->B8_LOCAL
            dData               := SB8->B8_DATA
            dDtValid            := SB8->B8_DTVALID
            nQuant              := SB8->B8_SALDO
            nQuant2UM           := SB8->B8_SALDO2
            cOrigLan            := SB8->B8_ORIGLAN
            cLoteFor            := SB8->B8_LOTEFOR
            cDoc                := SB8->B8_DOC
            cSerie              := SB8->B8_SERIE
            cCliFor             := SB8->B8_CLIFOR
            cLoja               := SB8->B8_LOJA
            cProduto            := SB8->B8_PRODUTO
            nQuant              := SB8->B8_QTDORI
            nQuant2UM           := SB8->B8_QTDORI2
            cLoteCtl            := SB8->B8_LOTECTL
            nPotencia       	:= SB8->B8_POTENCI
            dDataFabric       	:= SB8->B8_DFABRIC
            nNumDesp       		:= SB8->B8_NUMDESP

            // DESTINO Repete a busca, agora a procura do mesmo lote
            dbSelectArea("SB8")
            dbSetOrder(1)
            dbGotop()
            dbSeek(xFilial("SB8") + B8COD + B8DESLOCAL )
            While !eof()
                  // Trata DESTINO
                  If SB8->B8_PRODUTO + SB8->B8_LOCAL <> B8COD + B8DESLOCAL
                     Exit
                  Endif
                  If SB8->B8_LOTECTL + SB8->B8_NUMLOTE <> SB8TMP->B8_LOTECTL + SB8TMP->B8_NUMLOTE
                     dbSelectArea("SB8")
                     dbSkip()
                     Loop
                  Endif
                  // DESTINO Achou Lote elegivel, entao processa
                  dbSelectArea("SB8")
                  SB8->(RECLOCK("SB8",.F.))

                  If ARQTRF->P36SB8SLDE   = "S"
                     // PAR_A00125")))    // M->P36SB8SLDE -      SB8-DESTINO ARMAZEM Rastreabilidade Transfere SALDO S/N
                     Replace SB8->B8_SALDO   With SB8->B8_SALDO   + SB8TMP->B8QTDLIB
                     Replace SB8->B8_QTDORI  With SB8->B8_QTDORI  + SB8TMP->B8QTDLIB
                  Endif

                  // Inicia Tratamento de EMPENHO
                  If ARQTRF->P37SB8EMPE  = "S"
                     // PAR_A00126")))    // M->P37SB8EMPE -      SB8-DESTINO ARMAZEM Rastreabilidade Transfere EMPENHO S/N
                     Replace SB8->B8_EMPENHO With SB8->B8_EMPENHO + SB8TMP->B8QTDLIB
                  Endif

                  SB8->(MSUNLOCK())
                  lSb8ExistDestino := .T.
                  Exit
            Enddo
            // DESTINO Verifica se achou
            If lSb8ExistDestino = .F.
               // DESTINO. nao achou, entao incluir novo resgistro no destino
               If ARQTRF->P36SB8SLDE   = "S"   .OR. ARQTRF->P37SB8EMPE  = "S"
                  // Cria o registro apenas se existir necessidade
                  dbSelectArea("SB8")
                  SB8->(RECLOCK("SB8",.T.))

                  Replace SB8->B8_FILIAL  with cFilial
                  Replace SB8->B8_NUMLOTE with cNumLote
                  Replace SB8->B8_PRODUTO with cProduto
                  Replace SB8->B8_LOCAL   with B8DESLOCAL
                  Replace SB8->B8_DATA    with dData
                  Replace SB8->B8_DTVALID with dDtValid
                  //Replace SB8->B8_SALDO   with SB8TMP->B8QTDLIB
                  Replace SB8->B8_SALDO2  with nQuant2UM
                  Replace SB8->B8_ORIGLAN with cOrigLan
                  Replace SB8->B8_LOTEFOR with cLoteFor
                  Replace SB8->B8_DOC     with cDoc
                  Replace SB8->B8_SERIE   with cSerie
                  Replace SB8->B8_CLIFOR  with cCliFor
                  Replace SB8->B8_LOJA    with cLoja
                  Replace SB8->B8_PRODUTO with cProduto
                  //Replace SB8->B8_QTDORI  with SB8TMP->B8QTDLIB
                  Replace SB8->B8_QTDORI2 with nQuant2UM
                  Replace SB8->B8_LOTECTL with cLoteCtl
                  Replace SB8->B8_POTENCI with nPotencia
                  Replace SB8->B8_DFABRIC with dDataFabric
                  Replace SB8->B8_NUMDESP with nNumDesp
                  SB8->(MSUNLOCK())
               Endif
               If ARQTRF->P36SB8SLDE   = "S"
                  // SB8-DESTINO ARMAZEM Rastreabilidade Transfere SALDO S/N"        		, PAR_A00125
                  SB8->(RECLOCK("SB8",.F.))
                  Replace SB8->B8_SALDO   With SB8TMP->B8QTDLIB
                  Replace SB8->B8_QTDORI  With SB8TMP->B8QTDLIB
                  SB8->(MSUNLOCK())
               Endif

               // Inicia Tratamento de EMPENHO
               If ARQTRF->P37SB8EMPE  = "S"
                  // Transfere SB8-EMPENHO para processamento de transferencia, contera S/N
                  SB8->(RECLOCK("SB8",.F.))
                  Replace SB8->B8_EMPENHO With SB8TMP->B8QTDLIB
                  SB8->(MSUNLOCK())
               Endif
            Endif
            // Inicio processo para gerar movimentacao para SD3
            // Verifica se o material tem controle de localicacao/endereco, se sim, entao a movimentacao sdera feita pela rotina de  tratamento de endereco
            If ARQTRF->P22B1LOCAL <> "S"  // P22B1LOCALIZ-Enderecamento
               // Nao tem controle de enderecamento/localizacao, neste caso gera movimento em SD3
               Do Case
               Case ARQTRF->P45SD3ENTR  = "S" .AND. ARQTRF->P46SD3SAID  = "S"
                    // P45SD3ENTR      SD3-Gera Movimento Entrada S/N
                    // P46SD3SAID      SD3-Gera Movimento Saida S/N
              	    // Gera movimenros em SD3, REQUISICAO E DEVOLUCAO
	                 cNUMSEQ := ProxNum()
                   // SD3-GERA MOVIMENTO DE SAIDA DO ARMAZEM ORIGEM
                   SD3Gera(ARQTRF->P44TMSAIDA,ARQTRF->P02CODIGO,SB8TMP->B8QTDLIB,"RE4",ARQTRF->P05ARMO,cDOC,dDATABASE,(SB8TMP->B8QTDLIB * ARQTRF->P15CUSTOME),cNUMSEQ,SubStr(cUsuario,7,15),"00",ARQTRF->P01ORDEMPR,D3LOCALIZ, SB8->B8_LOTECTL,  SB8->B8_NUMLOTE, SB8->B8_SERIE , SB8->B8_POTENCI,SB8->B8_DTVALID)
                   // SD3-GERA MOVIMENTO DE ENTRADA NO ARMAZEM DESTINO
                   SD3Gera(ARQTRF->P43TMENTRA,ARQTRF->P02CODIGO,SB8TMP->B8QTDLIB,"DE4",ARQTRF->P06ARMD,cDOC,dDATABASE,(SB8TMP->B8QTDLIB * ARQTRF->P15CUSTOME),cNUMSEQ,SubStr(cUsuario,7,15),"00",ARQTRF->P01ORDEMPR,D3LOCALIZ, SB8->B8_LOTECTL,  SB8->B8_NUMLOTE, SB8->B8_SERIE , SB8->B8_POTENCI,SB8->B8_DTVALID)

               Case ARQTRF->P45SD3ENTR  = "S"
                    // P45SD3ENTR      SD3-Gera Movimento Entrada S/N           
         	          // Gera movimenros em SD3, REQUISICAO E DEVOLUCAO
	                 cNUMSEQ := ProxNum()
      	           // SD3-GERA MOVIMENTO DE ENTRADA NO ARMAZEM DESTINO
                   SD3Gera(ARQTRF->P43TMENTRA,ARQTRF->P02CODIGO,SB8TMP->B8QTDLIB,"DE4",ARQTRF->P06ARMD,cDOC,dDATABASE,(SB8TMP->B8QTDLIB * ARQTRF->P15CUSTOME),cNUMSEQ,SubStr(cUsuario,7,15),"00",ARQTRF->P01ORDEMPR,D3LOCALIZ, SB8->B8_LOTECTL,  SB8->B8_NUMLOTE, SB8->B8_SERIE , SB8->B8_POTENCI,SB8->B8_DTVALID)

               Case ARQTRF->P46SD3SAID  = "S"
                    // P46SD3SAID      SD3-Gera Movimento Saida S/N           
         	          // Gera movimenros em SD3, REQUISICAO E DEVOLUCAO
	                 cNUMSEQ := ProxNum()
  	               // SD3-GERA MOVIMENTO DE SAIDA DO ARMAZEM ORIGEM
                   SD3Gera(ARQTRF->P44TMSAIDA,ARQTRF->P02CODIGO,SB8TMP->B8QTDLIB,"RE4",ARQTRF->P05ARMO,cDOC,dDATABASE,(SB8TMP->B8QTDLIB * ARQTRF->P15CUSTOME),cNUMSEQ,SubStr(cUsuario,7,15),"00",ARQTRF->P01ORDEMPR,D3LOCALIZ, SB8->B8_LOTECTL,  SB8->B8_NUMLOTE, SB8->B8_SERIE , SB8->B8_POTENCI,SB8->B8_DTVALID)
               EndCase
            EndIf
            Exit
      Enddo
      // Volta a posicao original da ORIGEM
      dbSelectArea("SB8")
      dbSetOrder(1)
      dbGotop()
      dbGoto(nSB8RecNoOrigemLote)
      dbSelectArea("SB8TMP")
      dbSkip()
Enddo
Return(lSB8)








/** ------------------------------------------------------------------------------------------
{Protheus.doc} SBFOrigemDestino
WorkProcess
mentos para tabela de Saldos por Endereço
@param: Array
@author: Prima - Paulo Melo
@since: 01/10/2018
@version:  P01A
@Uso: SBFOrigemDestino 
------------------------------------------------------------------------------------------ **/
Static Function SBFOrigemDestino()

Local lSBF  := .T.
Local lSBFExistDestino := .F.
Local nSBFRecNoOrigemLote := 0
Local D3LOCALIZ       := ""
Local D3LOTECTL       := ""
Local D3NUMLOTE       := ""
Local D3NUMSERI       := ""
Local D3POTENCI       := 0

// Verifica se material tem controle por Lote/rastreabilidade
If ARQTRF->P22B1LOCAL  <> "S"    // P22B1LOCALIZ-Enderecamento
   Return(lSBF)
EndIf

cDOC   := NextNumero("SD3",2,"D3_DOC",.T.)
cDOC   := A261RetINV(cDoc)

// Posiciona na tabela temporaria que contem os ENDERECOS selecionados
dbSelectArea("SBFTMP")
dbGotop()
While !eof()
      If SBFTMP->BF_PRODUTO + SBFTMP->BF_LOCAL <> ARQTRF->P02CODIGO + ARQTRF->P05ARMO
         dbSelectArea("SBFTMP")
         dbskip()
         Loop
      Endif
      // Verifica se para o ENDERECO  separado houve liberacao para transferencia
      If SBFTMP->BFQTDLIB = 0
         // Nao houve liberacao
         dbSelectArea("SBFTMP")
         dbskip()
         Loop
      Endif

      // Busca o Produto + Armazem na tabela oficial de ENDERECOS
      dbSelectArea("SBF")
      dbSetOrder(2)
      dbGotop()
      dbSeek(xFilial("SBF") + ARQTRF->P02CODIGO + ARQTRF->P05ARMO )
      While !eof()
            // Trata Origem
            If SBF->BF_PRODUTO + SBF->BF_LOCAL <> ARQTRF->P02CODIGO + ARQTRF->P05ARMO
               Exit
            Endif
            If SBF->BF_LOTECTL + SBF->BF_NUMLOTE + SBF->BF_LOCALIZ <> SBFTMP->BF_LOTECTL + SBFTMP->BF_NUMLOTE + SBFTMP->BF_LOCALIZ
               dbSelectArea("SBF")
               dbSkip()
               Loop
            Endif
            // Achou ENDERECO elegivel, entao processa
            dbSelectArea("SBF")
            SBF->(RECLOCK("SBF",.F.))

            If ARQTRF->P53SBFSLDE  = "S"
              // PAR_A00127")))    // M->P53SBFSLDE -       SBF-ORIGEM ARMAZEM  BAIXAR SBF-SALDO para processamento de transferencia, contera S/N
               Replace SBF->BF_QUANT With SBF->BF_QUANT - SBFTMP->BFQTDLIB
            Endif

            // Inicio Tratamento EMPENHO
            If ARQTRF->P54SBFEMPE  = "S"
               // PAR_A00128")))    // M->P54SBFEMPE -       SBF-ORIGEM ARMAZEM  BAIXAR SBF-EMPENHO para processamento de transferencia, contera S/N
               Replace SBF->BF_EMPENHO With SBF->BF_EMPENHO - SBFTMP->BFQTDLIB
            Endif   

            SBF->(MSUNLOCK())

            // Guarda posicao fisica do registro para dar continuidade ao processo de BUSCA DO DESTINO
            nSBFRecNoOrigemLote := RECNO()
            cFilial             := SBF->BF_FILIAL
            cNumLote            := SBF->BF_NUMLOTE
            cProduto            := SBF->BF_PRODUTO
            cLocal              := SBF->BF_LOCAL
            dDtVenc             := SBF->BF_DATAVEN
            nQuant              := SBF->BF_QUANT
            cNumSerie           := SBF->BF_NUMSERI
            cLoteCtl            := SBF->BF_LOTECTL
            cEndereco           := SBF->BF_LOCALIZ
            cPrioridade         := SBF->BF_PRIOR
            //cAlmoxDestino       := SBFTMP->DBFLOCAL
            //cLocalizDestino     := SBFTMP->DBFLOCALIZ            
                          
						//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
            ////////////////DESTINO INICIO BUSCA Repete a busca, agora a procura do mesmo ENDERECO INFORMADO NA TABELA SBFTMP //////////////////////////
						// As informacoes do almox e endereco destino ja estao definido no proprio registro da tabela temporaria SBFTMP	
						//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
            dbSelectArea("SBF")
            dbSetOrder(2)
            dbGotop()
            dbSeek(xFilial("SBF") + ARQTRF->P02CODIGO + SBFTMP->DBFLOCAL )
            While !eof()
                  // Trata DESTINO
                  If SBF->BF_PRODUTO + SBF->BF_LOCAL <> ARQTRF->P02CODIGO + SBFTMP->DBFLOCAL
                     Exit
                  Endif
                  If SBF->BF_LOTECTL + SBF->BF_NUMLOTE + SBF->BF_LOCALIZ <> SBFTMP->BF_LOTECTL + SBFTMP->BF_NUMLOTE + SBFTMP->DBFLOCALIZ
                     dbSelectArea("SBF")
                     dbSkip()
                     Loop
                  Endif
                  // DESTINO Achou Lote/ENDERECO elegivel, entao processa
                  dbSelectArea("SBF")
                  SBF->(RECLOCK("SBF",.F.))

                  If ARQTRF->P38SBFSLDE  = "S"
                     // PAR_A00129    // M->P38SBFSLDE -      SBF-DESTINO ARMAZEM Enderecos Transfere SALDO S/N
                     Replace SBF->BF_QUANT   With SBF->BF_QUANT   + SBFTMP->BFQTDLIB
                  Endif

            	// Inicio Tratamento EMPENHO
            	If ARQTRF->P39SBFEMPE  = "S"
            	   // PAR_A00130    // M->P39SBFEMPE -      SBF-DESTINO ARMAZEM Enderecos Transfere EMPENHO S/N
               	   Replace SBF->BF_EMPENHO With SBF->BF_EMPENHO + SBFTMP->BFQTDLIB
            	Endif

                  SBF->(MSUNLOCK())
                  lSBFExistDestino := .T.
                  Exit
            Enddo
            // DESTINO Verifica se achou
            If lSBFExistDestino = .F.
               If ARQTRF->P38SBFSLDE  = "S"  .OR. ARQTRF->P39SBFEMPE  = "S"
                  // Inclui apenas se necessario
                  // DESTINO. nao achou, entao incluir novo resgistro no destino
                  dbSelectArea("SBF")
                  SBF->(RECLOCK("SBF",.T.))
                  Replace SBF->BF_FILIAL       With        cFilial
                  Replace SBF->BF_NUMLOTE      With        cNumLote
                  Replace SBF->BF_PRODUTO      With        cProduto
                  Replace SBF->BF_LOCAL        With        SBFTMP->DBFLOCAL
                  Replace SBF->BF_DATAVEN      With        dDtVenc
                  // Replace SBF->BF_QUANT        With        SBFTMP->BFQTDLIB
                  Replace SBF->BF_NUMSERI      With        cNumSerie
                  Replace SBF->BF_LOTECTL      With        cLoteCtl
                  Replace SBF->BF_LOCALIZ      With        SBFTMP->DBFLOCALIZ
                  Replace SBF->BF_PRIOR        With        cPrioridade
                  SBF->(MSUNLOCK())
               Endif
               If ARQTRF->P38SBFSLDE  = "S"    // Transfere SBF-SALDO para processamento de transferencia, contera S/N
                  SBF->(RECLOCK("SBF",.F.))
                  Replace SBF->BF_QUANT   With SBFTMP->BFQTDLIB
                  SBF->(MSUNLOCK())
               Endif

            	 // Inicio Tratamento EMPENHO
            	 If ARQTRF->P39SBFEMPE  = "S" // Transfere SBF-EMPENHO para processamento de transferencia, contera S/N
                     SBF->(RECLOCK("SBF",.F.))
                     Replace SBF->BF_EMPENHO With SBFTMP->BFQTDLIB
                     SBF->(MSUNLOCK())
            	 Endif
            Endif
            // Inicio processo para gerar movimentacao para SD3
            Do Case
            Case ARQTRF->P45SD3ENTR  = "S" .AND. ARQTRF->P46SD3SAID  = "S"
                 // P45SD3ENTR      SD3-Gera Movimento Entrada S/N
                 // P46SD3SAID      SD3-Gera Movimento Saida S/N
                 // Gera movimenros em SD3, REQUISICAO E DEVOLUCAO
	               cNUMSEQ := ProxNum()
                 // SD3-GERA MOVIMENTO DE SAIDA DO ARMAZEM ORIGEM
                 SD3Gera(ARQTRF->P44TMSAIDA,ARQTRF->P02CODIGO,SBFTMP->BFQTDLIB,"RE4",ARQTRF->P05ARMO ,cDOC,dDATABASE,(SBFTMP->BFQTDLIB * ARQTRF->P15CUSTOME),cNUMSEQ,SubStr(cUsuario,7,15),"00",ARQTRF->P01ORDEMPR,cEndereco         , SBF->BF_LOTECTL,  SBF->BF_NUMLOTE, SBF->BF_NUMSERI , D3POTENCI ,SBF->BF_DATAVEN )
                 // SD3-GERA MOVIMENTO DE ENTRADA NO ARMAZEM DESTINO
                 SD3Gera(ARQTRF->P43TMENTRA,ARQTRF->P02CODIGO,SBFTMP->BFQTDLIB,"DE4",SBFTMP->DBFLOCAL,cDOC,dDATABASE,(SBFTMP->BFQTDLIB * ARQTRF->P15CUSTOME),cNUMSEQ,SubStr(cUsuario,7,15),"00",ARQTRF->P01ORDEMPR,SBFTMP->DBFLOCALIZ, SBF->BF_LOTECTL,  SBF->BF_NUMLOTE, SBF->BF_NUMSERI , D3POTENCI ,SBF->BF_DATAVEN )

            Case ARQTRF->P45SD3ENTR  = "S"
                 // P45SD3ENTR      SD3-Gera Movimento Entrada S/N
         	       // Gera movimenros em SD3, REQUISICAO E DEVOLUCAO
	               cNUMSEQ := ProxNum()
                 // SD3-GERA MOVIMENTO DE ENTRADA NO ARMAZEM DESTINO
                 SD3Gera(ARQTRF->P43TMENTRA,ARQTRF->P02CODIGO,SBFTMP->BFQTDLIB,"DE4",SBFTMP->DBFLOCAL,cDOC,dDATABASE,(SBFTMP->BFQTDLIB * ARQTRF->P15CUSTOME),cNUMSEQ,SubStr(cUsuario,7,15),"00",ARQTRF->P01ORDEMPR,SBFTMP->DBFLOCALIZ, SBF->BF_LOTECTL,  SBF->BF_NUMLOTE, SBF->BF_NUMSERI , D3POTENCI ,SBF->BF_DATAVEN )

            Case ARQTRF->P46SD3SAID  = "S"
                 // P46SD3SAID      SD3-Gera Movimento Saida S/N
         	       // Gera movimenros em SD3, REQUISICAO E DEVOLUCAO
	               cNUMSEQ := ProxNum()
                 SD3Gera(ARQTRF->P44TMSAIDA,ARQTRF->P02CODIGO,SBFTMP->BFQTDLIB,"RE4",ARQTRF->P05ARMO ,cDOC,dDATABASE,(SBFTMP->BFQTDLIB * ARQTRF->P15CUSTOME),cNUMSEQ,SubStr(cUsuario,7,15),"00",ARQTRF->P01ORDEMPR,cEndereco         , SBF->BF_LOTECTL,  SBF->BF_NUMLOTE, SBF->BF_NUMSERI , D3POTENCI ,SBF->BF_DATAVEN )
            Endcase
            Exit
      Enddo
      // Volta a posicao original da ORIGEM
      dbSelectArea("SBF")
      dbSetOrder(2)
      dbGotop()
      dbGoto(nSBFRecNoOrigemLote)
      dbSelectArea("SBFTMP")
      dbSkip()
Enddo
Return(lSBF)













































