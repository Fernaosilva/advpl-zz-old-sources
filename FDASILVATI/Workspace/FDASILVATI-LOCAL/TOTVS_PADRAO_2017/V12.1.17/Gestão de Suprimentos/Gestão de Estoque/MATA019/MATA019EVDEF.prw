#include "MATA019.CH"
#include "Protheus.CH"
#include "FWMVCDef.CH"

/*/{Protheus.doc} MATA019EVDEF
Eventos padrão do Indicador de Produto, as regras definidas aqui se aplicam a todos os paises.
Se uma regra for especifica para um ou mais paises ela deve ser feita no evento do pais correspondente. 

Todas as validações de modelo, linha, pré e pos, também todas as interações com a gravação
são definidas nessa classe.

Importante: Use somente a função Help para exibir mensagens ao usuario, pois apenas o help
é tratado pelo MVC. 

Documentação sobre eventos do MVC: http://tdn.totvs.com/pages/viewpage.action?pageId=269552294

@type classe
 
@author Juliane Venteu
@since 02/02/2017
@version P12.1.17
 
/*/
CLASS MATA019EVDEF FROM FWModelEvent
	
	DATA cIDSBZ
	DATA cIDSB1
	DATA cIdHist
	
	DATA lHistFiscal
	
	DATA aCmps
	
	DATA bCampoSBZ
	
	METHOD New() CONSTRUCTOR
	
	METHOD GridLinePosVld()
	METHOD GridLinePreVld()
	METHOD GridPosVld()
	METHOD Before()
	METHOD After()
	
ENDCLASS

//-----------------------------------------------------------------
METHOD New(cIDSB1, cIDSBZ) CLASS MATA019EVDEF
Default cIDSB1 := "SB1MASTER"
Default cIDSBZ := "SBZDETAIL"
	
	::cIDSB1 := cIDSB1
	::cIDSBZ := cIDSBZ
	
	::aCmps := {}
	::bCampoSBZ := { |x| SBZ->(Field(x)) }
		
	::lHistFiscal := HistFiscal()
	If ::lHistFiscal
		::cIdHist  := IdHistFis()
	EndIf	
Return

/*/{Protheus.doc} GridPosVld
Obriga que o usuario digite uma filial. 

@type metodo
 
@author Juliane Venteu
@since 27/03/2017
@version P12.1.17
 
/*/
METHOD GridLinePosVld(oSubModel, cID, nLine) CLASS MATA019EVDEF
Local lRet := .T.	
Local nOpc := oSubModel:GetOperation()
	
	If cID == ::cIDSBZ	
		If nOpc == MODEL_OPERATION_INSERT .Or. nOpc == MODEL_OPERATION_UPDATE
			If Empty(oSubModel:GetValue("BZ_FILIAL"))
				Help( ,, 'Help',, STR0010, 1, 0 ) //Campo de Filial Vazio				
				lRet:= .F.
			EndIf
		EndIf		
	EndIf
	
Return lRet

/*/{Protheus.doc} GridPosVld
Pós validação do grid, verifica se o produto existe em todas as filiais, caso
o produto seja exclusivo por filial.

@type metodo
 
@author Juliane Venteu
@since 27/03/2017
@version P12.1.17
 
/*/
METHOD GridPosVld(oSubModel, cID) CLASS MATA019EVDEF
Local lRet := .T.
Local nX
Local nLine
Local aAreaSB1 := SB1->(GetArea())
Local cFilSBZ
Local cProduto 
Local nOpc 
	
	If cID == ::cIDSBZ
		nOpc := oSubModel:getOperation()
		
		If nOpc == MODEL_OPERATION_INSERT .Or. nOpc == MODEL_OPERATION_UPDATE
			If FWModeAccess("SB1",3) == "E"
				
				SB1->(DbSetOrder(1))
													
				For nX:=1 to oSubModel:Length()				
					If !oSubModel:IsDeleted()					
						cFilSBZ := oSubModel:GetValue("BZ_FILIAL", nX)
											
						If SB1->(!DbSeek(xFilial("SB1",cFilSBZ) + M->B1_COD))
							Help( ,, 'Help',, STR0017, 1, 0 )							
							lRet := .F.
							Exit
						EndIf
					EndIf
				Next nX			
			EndIf
		EndIf
	EndIf

RestArea(aAreaSB1)	
Return lRet

/*/{Protheus.doc} GridLinePreVld
Validações especificas do campo BZ_FILIAL, se naõ atender a todas as condições, não
deixa o usuario finalizar a edição do campo.

@type metodo
 
@author Juliane Venteu
@since 27/03/2017
@version P12.1.17
 
/*/
METHOD GridLinePreVld(oSubModel, cID, nLine, cAction, cFieldID, xValue, xCurrentValue) CLASS MATA019EVDEF
Local lRet := .T.	
Local cFilSBZ
Local aAreaSB1
	
	If cID == ::cIDSBZ
		If cAction == "SETVALUE"
			If cFieldID == "BZ_FILIAL"
				cFilSBZ := xValue
				
				If Empty(cFilSBZ)
					Help( ,, 'Help',, STR0010, 1, 0 ) //"O campo filial deve ser preenchido"					
					lRet := .F.					
				ElseIf !FWFilExist(,cFilSBZ)
					Help( ,, 'Help',, STR0013, 1, 0 ) //Campo de Filial não cadastrada
					lRet := .F.					
				ElseIf FWModeAccess("SB1",3) == "E"	
					aAreaSB1 := SB1->(GetArea())
					SB1->(dbSetOrder(1))
					
					If SB1->(!dbSeek(xFilial("SB1", cFilSBZ) + M->B1_COD))
						Help( ,, 'Help',, STR0014, 1, 0 ) //Não existe produto cadastrado para esta filial
						lRet := .F.
					EndIf
					
					RestArea(aAreaSB1)
				EndIf
				
				If lRet
					cFilAnt := cFilSBZ
				EndIf			
			EndIf
		EndIf
	EndIf

Return lRet

/*/{Protheus.doc} Before
Antes da gravação de cada linha do indicador, carrega os campos para
gravação do historico de alteração.

@type metodo
 
@author Juliane Venteu
@since 27/03/2017
@version P12.1.17
 
/*/
METHOD Before(oSubModel, cID, cAlias, lNewRecord) CLASS MATA019EVDEF
Local nOpc := oSubModel:GetOperation()

	If cID == ::cIDSBZ
		cFilAnt := oSubModel:GetValue("BZ_FILIAL")
		
		If nOpc == MODEL_OPERATION_INSERT .Or. nOpc == MODEL_OPERATION_UPDATE
			 If ::lHistFiscal
			 	oSubModel:LoadValue("BZ_IDHIST", ::cIdHist)			 	 
				::aCmps :=  RetCmps("SBZ",::bCampoSBZ)		
			EndIf
		EndIf
	EndIf
	
Return

/*/{Protheus.doc} After
Após a gravação de cada linha do indicador, integra com o Loja
e grava o historico fiscal

@type metodo
 
@author Juliane Venteu
@since 27/03/2017
@version P12.1.17
 
/*/
METHOD After(oSubModel, cID, cAlias, lNewRecord) CLASS MATA019EVDEF
Local oProcessOff 	:= Nil				   							//Objeto do tipo LJCProcessoOffLine
Local lAmbOffLn 	:= SuperGetMv("MV_LJOFFLN", Nil, .F.)			//Identifica se o ambiente esta operando em offline
Local nOpc
Local cTipo 

	If cID == ::cIDSBZ
		//Verifica se o ambiente esta em off-line
		If lAmbOffLn
			//Instancia o objeto LJCProcessoOffLine
			oProcessOff := LJCProcessoOffLine():New("031")
			                                                               
			
			//Determina o tipo de operacao, quando não enviado no parametro
			If nOpc == MODEL_OPERATION_INSERT
				cTipo := "INSERT"
			ElseIf nOpc == MODEL_OPERATION_UPDATE
				cTipo := "UPDATE"
			Else
				cTipo := "DELETE"		
			
				//Considera os registros deletados
				SET DELETED OFF			                
			EndIf
					    
			//Insere os dados do processo (registro da tabela)
			oProcessOff:Inserir("SBZ", xFilial("SBZ") + SBZ->BZ_COD, 1, cTipo)	
		
			//Processa os dados 
			oProcessOff:Processar()	
		
			//Desconsidera os registros deletados
			SET DELETED ON
		EndIf
		
		If nOpc == MODEL_OPERATION_DELETE .Or. nOpc == MODEL_OPERATION_UPDATE
			If ::lHistFiscal
				GrvHistFis("SBZ", "SS6", ::aCmps)
			EndIf
		EndIf
	EndIf
Return