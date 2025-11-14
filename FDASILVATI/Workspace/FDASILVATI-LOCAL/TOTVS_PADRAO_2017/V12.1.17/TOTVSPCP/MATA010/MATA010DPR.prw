#include 'protheus.ch'
#include 'FWMVCDef.ch'
#include 'MATA010.ch'

/*/{Protheus.doc} MATA010DPR
Classe de eventos relacionados com produto x sigaDPR e produto x sigaSFC

@author Juliane Venteu
@since 02/03/2017
@version P12.1.17
 
/*/
CLASS MATA010DPR FROM FWModelEvent
	
	DATA nOpc
	DATA oModelSFC
	DATA cNome
	DATA cError
	
	METHOD New() CONSTRUCTOR
	METHOD InTTS()	
	METHOD ModelPosVld()
	METHOD Destroy()
	
	METHOD Exec()
	METHOD getError()
	
ENDCLASS

//-----------------------------------------------------------------
METHOD New(oModelBase, cNome, cError) CLASS MATA010DPR

	If oModelBase <> NIL
		::oModelSFC := oModelBase
	EndIf	
	
	::cNome := cNome
	::cError := cError
	::nOpc := NIL
Return

/*/{Protheus.doc} ModelPosVld
Esse metodo ativa o modelo de dados, inputa os dados do produto e valida

@author Juliane Venteu
@since 02/03/2017
@version P12.1.17
 
/*/
METHOD ModelPosVld(oModel, cID) CLASS MATA010DPR
Local lRet := .T.
Local aCampos := {}			// Array dos campos a serem atualizados pelo modelo
Local aAux    := {}			// Array auxiliar com o conteudo dos campos
Local nX	  := 0			// Indexadora de laco For/Next
Local aArea   := GetArea()	// Salva area atual para posterior restauracao
	
	If ::oModelSFC == NIL 
		::oModelSFC := FWLoadModel("SFCC101")
	EndIf
	
	If ::nOpc == NIL
		::nOpc := oModel:GetOperation()
	EndIf
	
	If ::oModelSFC:lActivate
		::oModelSFC:Deactivate()
	EndIf
	
	If ::nOpc == MODEL_OPERATION_INSERT
		aAdd(aCampos,{"CZ3_CDAC",M->B1_COD})
		aAdd(aCampos,{"CZ3_DTBG",dDataBase})
		aAdd(aCampos,{"CZ3_TPAC","1"})
	EndIf
	
	If ::nOpc # MODEL_OPERATION_DELETE
		aAdd(aCampos,{"CZ3_DSAC"	,M->B1_DESC })
		aAdd(aCampos,{"CZ3_CDUN"	,M->B1_UM})
		aAdd(aCampos,{"CZ3_DSUN"	,Posicione("SAH",1,xFilial("SAH")+M->B1_UM,"AH_DESCPO")})
		aAdd(aCampos,{"CZ3_CDGR"	,M->B1_GRUPO })
		aAdd(aCampos,{"CZ3_DSGR"	,Posicione("SBM",1,xFilial("SBM")+M->B1_GRUPO,"BM_DESC")})
		aAdd(aCampos,{"CZ3_CDFA"	,M->B1_TIPO })
		aAdd(aCampos,{"CZ3_DSFA"	,PadR(Posicione("SX5",1,xFilial("SX5")+"02"+M->B1_TIPO,"X5_DESCRI"),TamSX3("CZ3_DSFA")[1])})
		aAdd(aCampos,{"CZ3_CDDP"	,M->B1_LOCPAD })
		aAdd(aCampos,{"CZ3_QTLOEC"	,M->B1_LE })
		aAdd(aCampos,{"CZ3_QTLOMI"	,M->B1_LM })
		aAdd(aCampos,{"CZ3_VLPSBR"	,M->B1_PESBRU })
		aAdd(aCampos,{"CZ3_VLPSLQ"	,M->B1_PESO })
	EndIf
	
	::oModelSFC:SetOperation(::nOpc)

	If ::nOpc # MODEL_OPERATION_INSERT
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando se tratar de alteracao ou exclusao primeiramente o registro devera ser posicionado ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CZ3->(dbSetOrder(1))
		CZ3->(dbSeek(xFilial("CZ3")+SB1->B1_COD))
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ativa o modelo de dados ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (lRet := ::oModelSFC:Activate())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Obtem a estrutura de dados do Model ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAux := ::oModelSFC:GetModel("CZ3MASTER"):GetStruct():GetFields()
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Loop para validacao e atribuicao de dados dos campos do Model ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 To Len(aCampos)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Valida os campos existentes na estrutura do Model ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aScan(aAux,{|x| AllTrim(x[3]) ==  AllTrim(aCampos[nX,1])}) > 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atribui os valores aos campos do Model caso passem pela validacao do formulario ³
				//³referente a tipos de dados, tamanho ou outras incompatibilidades estruturais.   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !(::oModelSFC:SetValue("CZ3MASTER",aCampos[nX,1],aCampos[nX,2]))
					lRet := .F.
					Exit
				EndIf
			EndIf
		Next nX
	Endif
	
	If lRet
		lRet := ::oModelSFC:VldData()
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera log de erro caso nao tenha passado pela validacao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lRet
		A010SFCErr(::oModelSFC,@::cError,NIL,::cNome,SB1->B1_COD)
	EndIf
	
RestArea(aArea)
Return lRet

/*/{Protheus.doc} InTTS
Realiza a gravação da integração

@author Juliane Venteu
@since 02/03/2017
@version P12.1.17
 
/*/
METHOD InTTS(oModel, cID) CLASS MATA010DPR
	::oModelSFC:CommitData()
	::oModelSFC:DeActivate()
Return

/*/{Protheus.doc} Destroy
//TODO Destroi o objeto
@author reynaldo
@since 04/12/2017
@version 1.0
@return ${return}, ${return_description}

@type method
/*/
METHOD Destroy() CLASS MATA010DPR
	If ::oModelSFC <> NIL	
		::oModelSFC:Deactivate()
		::oModelSFC:Destroy()
	EndIf
Return

/*/{Protheus.doc} Exec
Esse metodo foi criado devido para a função A010IntSFC que chama a integração
sem usar o modelo de dados MATA010.

Como a integração esta isolada aqui nessa classe, esse metodo foi criado
para que a função possa usar o objeto de integração.

@author Juliane Venteu
@since 02/03/2017
@version P12.1.17
 
/*/
METHOD Exec(nOpc) CLASS MATA010DPR
	::nOpc := nOpc
	If ::ModelPosVld()
		::InTTS()
	EndIf
Return

METHOD getError() CLASS MATA010DPR
Return ::cError