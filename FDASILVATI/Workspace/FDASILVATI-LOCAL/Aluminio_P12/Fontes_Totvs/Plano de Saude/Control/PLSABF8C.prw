#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Define
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
#DEFINE PLS__ALIAS 	"BF8"
#DEFINE PLS_TITULO 	"Selecione a Tabela de Honorarios"
#DEFINE PLS_MODELO 	"PLSABF8M"

#DEFINE PLS_MD__IDBF8  	"PLSABF8MMD"
#DEFINE PLS_VW__IDBF8  	"PLSABF8MVI"

#DEFINE PLS_VW_OPE	2
#DEFINE PLS_MD_OPE	1


/*/{Protheus.doc} PLSABF8C
Controle das classes

@author Alexander Santos

@since 11/02/2014
@version P11
/*/
class PLSABF8C from PLSCONTR

data cAlias	AS STRING

method new() Constructor   
method	 getFiltro()
method	 getAlias()
method	 getTitulo()
method	 getModel()
method	 getModelId()
method getViewId()
method	 getModelOperation()
method	 getViewOperation()
method MDCommit(oModel)
method MDPosVLD(oModel)

endClass     

/*/{Protheus.doc} New
Construtor da class

@author Alexander Santos
@since 11/02/2014
@version P11
/*/
method new() class PLSABF8C
::cAlias := PLS__ALIAS
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim do metodo
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return Self                  

/*/{Protheus.doc} getFiltro
Retorna o filtro

@author Alexander Santos
@since 11/02/14
@version 1.0
/*/
method getFiltro() class PLSABF8C
local cFil := "BF8_FILIAL = '" + xFilial('BF8') + "' "

return cFil

/*/{Protheus.doc} getAlias
Retorna o alias

@author Alexander Santos
@since 11/02/14
@version 1.0
/*/
method getAlias() class PLSABF8C
return PLS__ALIAS

/*/{Protheus.doc} getTitulo
Retorna o Titulo

@author Alexander Santos
@since 11/02/14
@version 1.0
/*/
method getTitulo() class PLSABF8C
return PLS_TITULO

/*/{Protheus.doc} getModel
Retorna o Modelo

@author Alexander Santos
@since 11/02/14
@version 1.0
/*/
method getModel() class PLSABF8C
return PLS_MODELO

/*/{Protheus.doc} getModelId
Retorna o Id do Modelo

@author Alexander Santos
@since 11/02/14
@version 1.0
/*/
method getModelId() class PLSABF8C
return(PLS_MD__IDBF8) 

/*/{Protheus.doc} getViewId
Retorna o Id da View

@author Alexander Santos
@since 11/02/14
@version 1.0
/*/
method getViewId() class PLSABF8C
return(PLS_VW__IDBF8)
 
/*/{Protheus.doc} getViewOperation
Retorna o Operacacao da View

@author Alexander Santos
@since 11/02/14
@version 1.0
/*/
method getViewOperation() class PLSABF8C
return PLS_VW_OPE

/*/{Protheus.doc} getModeloOperation
Retorna o Operacacao do Modelo

@author Alexander Santos
@since 11/02/14
@version 1.0
/*/
method getModelOperation() class PLSABF8C
return PLS_MD_OPE
 
 
/*/{Protheus.doc} MDPosVLD
Pos validacao do modelo de dados.

@author Alexander Santos
@since 11/02/14
@version 1.0
/*/
method MDPosVLD(oModel) class PLSABF8C
local lRet 		:= .t.
local oModelD 	:= oModel:getModel(oModel:getModelIds()[1])
local nOperation	:= oModelD:getOperation()
local cCodTab		:= ''
local cCodPad		:= ''
local aChave		:= {}
local nQtdLin		:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ DELETAR                   
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if nOperation == MODEL_OPERATION_DELETE

	cCodTab := oModelD:getValue("BF8_CODINT")+oModelD:getValue("BF8_CODIGO")
	cCodPad := oModelD:getValue("BF8_CODPAD")
 
	BA8->(dbSetOrder(1))//BA8_FILIAL+BA8_CODTAB+BA8_CDPADP+BA8_CODPRO
	if BA8->(msSeek(xFilial("BA8")+cCodTab))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ quantidade de registros                   
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		aadd(aChave, {"BA8_CODTAB", '=', cCodTab} )
		
		oGEN	:= PLSREGIC():new()
		nQtdLin:= oGEN:getCountReg("BA8",aChave)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ processamento                   
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		processa({|| lRet := vldRela(cCodTab,cCodPad,nQtdLin)}, 'Aguarde...', '',.f.)	
	endIf
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina															 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(lRet)
  
/*/{Protheus.doc} vldRela
Verifica a possibilidade de exclusao 

@author Alexander Santos
@since 11/02/14
@version 1.0
/*/
static function vldRela(cCodTab,cCodPad,nQtdLin)
local oGEN 	:= nil
local cCodPro	:= ''
local aChave	:= {}
local lRet	:= .t.
local nQtd	:= 0

procRegua(nQtdLin)

while !BA8->(eof()) .and. xFilial("BA8")+BA8->BA8_CODTAB == xFilial("BA8")+cCodTab
	aChave	:= {}
	cCodPro:= BA8->BA8_CODPRO
	nQtd++
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   //³ regua                   
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	incProc('Verificando ['+cValToChar(nQtd)+'] de ['+cValToChar(nQtdLin)+']')
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ verifica se pode excluir
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	aadd(aChave, { "BA8_CODPAD", '=', cCodPad } )
	aadd(aChave, { "BA8_CODPRO", '=', cCodPro } )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ verifica quantidade de registros e nao deixa excluir
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	oGEN := PLSREGIC():New()
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   //³ Se existe mais de 1 na tab de eventos pode excluir...                   
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	if oGEN:getCountReg("BA8",aChave) > 1
		lRet := .t.
	else
		aChave := {}
		aadd(aChave,{"BAA","BAA_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BAQ","BAQ_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BB2","BB2_CODPSA",cCodPro}) 
		aadd(aChave,{"BB9","BB9_CODOPC",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BBM","BBM_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BBN","BBN_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BC0","BC0_CODOPC",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BC6","BC6_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BD6","BD6_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BD7","BD7_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BDI","BDI_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BDJ","BDJ_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BDN","BDN_CODOPC",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BDS","BDS_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BDU","BDU_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BDX","BDX_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BDY","BDY_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BDZ","BDZ_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BE2","BE2_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BE6","BE6_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BE9","BE9_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BEF","BEF_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BEH","BEH_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BEI","BEI_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BEJ","BEJ_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BFA","BFA_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BFD","BFD_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BFG","BFG_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BFP","BFP_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BG8","BG8_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BGD","BGD_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BGI","BGI_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BHD","BHD_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BHE","BHE_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BHK","BHK_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BI4","BI4_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BJ4","BJ4_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BKB","BKB_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BKE","BKE_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BKI","BKI_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BLD","BLD_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BLE","BLE_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BLE","BLE_CODOPC",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BLF","BLF_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BLF","BLF_CODOPC",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BLG","BLG_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BLH","BLH_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BLI","BLI_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BLK","BLK_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BLN","BLN_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BLN","BLN_CODOPC",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BLO","BLO_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BLO","BLO_CODOPC",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BLQ","BLQ_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BLQ","BLQ_CODOPC",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BLT","BLT_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BLU","BLU_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BLW","BLW_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BLX","BLX_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BLY","BLY_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BLY","BLY_CODOPC",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BLZ","BLZ_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BMC","BMC_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BME","BME_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BMG","BMG_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BMI","BMI_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BMM","BMM_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BMQ","BMQ_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BMT","BMT_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BMY","BMY_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BQJ","BQJ_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BQK","BQK_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BQM","BQM_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BQM","BQM_CODOPC",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BQN","BQN_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BQN","BQN_CODOPC",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BQO","BQO_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BQO","BQO_CODOPC",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BQV","BQV_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BSM","BSM_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BSU","BSU_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BSZ","BSZ_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BT8","BT8_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BTC","BTC_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BTW","BTW_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BV3","BV3_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BV4","BV4_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BV5","BV5_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BV6","BV6_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BV7","BV7_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BV8","BV8_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BVE","BVE_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BVF","BVF_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BVH","BVH_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BVM","BVM_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BVX","BVX_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BW3","BW3_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BWC","BWC_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BWF","BWF_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BWM","BWM_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BWM","BWM_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BXF","BXF_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BYQ","BYQ_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BYY","BYY_CODPRO",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BZB","BZB_CODOPC",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BZL","BZL_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BZM","BZM_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BZQ","BZQ_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BZR","BZR_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BZS","BZS_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BZT","BZT_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BZU","BZU_CODPSA",cCodPro})                                                                                                                                                      
		aadd(aChave,{"BZV","BZV_CODPSA",cCodPro})                                                                                                                                                      
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	   //³ checa se e possivel excluir                   
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		lRet := PLSCHKDEL(aChave)
		
		if !lRet
   			_Super:exbMHelp("Operação não Realizada!")
   		endIf	
	endif
BA8->(dbSkip())
endDo
	   
oGEN:destroy()

return(lRet)

/*/{Protheus.doc} MDCommit
Faz o commit necessario do modelo

@author Alexander Santos
@since 11/02/14
@version 1.0
/*/
method MDCommit(oModel) class PLSABF8C
local aArea 		:= BF8->(getArea())
local oModelD 	:= oModel:getModel(oModel:getModelIds()[1])
local nOperation	:= oModelD:getOperation()
local nQtdLin		:= 0
local aChave		:= {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ DELETE                   
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if nOperation == MODEL_OPERATION_DELETE
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   //³ deleta BA8, BD4 e BDY                   
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	BA8->(dbSetOrder(1))//BA8_FILIAL+BA8_CODTAB+BA8_CDPADP+BA8_CODPRO
	if BA8->(msSeek(xFilial("BA8")+BF8->(BF8_CODINT+BF8_CODIGO)))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ quantidade de registros                   
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		aadd(aChave, {"BA8_CODTAB", '=', BA8->BA8_CODTAB} )
		
		oGEN	:= PLSREGIC():new()
		nQtdLin:= oGEN:getCountReg("BA8",aChave)
		
		BEGIN TRANSACTION
		
		processa({|| delRela(nQtdLin) }, "Aguarde...", "",.f.)
		
		END TRANSACTION

	endIf
endIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Commit 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
FWFormCommit(oModel)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Rest nas linhas do browse e na area										 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
BF8->(restArea(aArea))                   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina															 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
return(.t.)

/*/{Protheus.doc} delRela
Deleta registros relacionados BF8,BA8,BD4 e BDY

@author Alexander Santos
@since 11/02/14
@version 1.0
/*/
static function delRela(nQtdLin)
local oGEN 	:= nil
local aChave	:= {}
local nQtd	:= 0

procRegua(nQtdLin)

while !BA8->(eof()) .and. xFilial("BA8")+BA8->BA8_CODTAB == xFilial("BA8")+BF8->(BF8_CODINT+BF8_CODIGO)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   //³ regua                   
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	nQtd++
	incProc('Deletando ['+cValToChar(nQtd)+'] de ['+cValToChar(nQtdLin)+']')
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   //³ BD4                   
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	BD4->(dbSetOrder(1))//BD4_FILIAL+BD4_CODTAB+BD4_CDPADP+BD4_CODPRO+BD4_CODIGO+DTOS(BD4_VIGINI)
	if BD4->(msSeek(xFilial("BD4")+BA8->(BA8_CODTAB+BA8_CDPADP+BA8_CODPRO)))

		while !BD4->(eof()) .and. xFilial("BD4")+BD4->(BD4_CODTAB+BD4_CDPADP+BD4_CODPRO) == xFilial("BA8")+BA8->(BA8_CODTAB+BA8_CDPADP+BA8_CODPRO)
			
			oGEN := PLSSTRUC():new("BD4",MODEL_OPERATION_DELETE,,BD4->(recno()))
			oGEN:crud()   
				
		BD4->(dbSkip())
		endDo
	endIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   //³ BDY                   
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	BDY->(dbSetOrder(1))//BDY_FILIAL+BDY_CODTAB+BDY_CDPADP+BDY_CODPRO+BDY_CDTBPD+BDY_CDPRO
	if BDY->(msSeek(xFilial("BDY")+BA8->(BA8_CODTAB+BA8_CDPADP+BA8_CODPRO)))

		while !BDY->(eof()) .and. xFilial("BDY")+BDY->(BDY_CODTAB+BDY_CDPADP+BDY_CODPRO) == xFilial("BA8")+BA8->(BA8_CODTAB+BA8_CDPADP+BA8_CODPRO)
			
			oGEN := PLSSTRUC():new("BDY",MODEL_OPERATION_DELETE,,BDY->(recno()))
			oGEN:crud()   
				
		BDY->(dbSkip())
		endDo
	endIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   //³ BR8                   
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	aChave := {}
	aadd(aChave, {"BA8_CODPAD", '=', BA8->BA8_CODPAD})
	aadd(aChave, {"BA8_CODPRO", '=', BA8->BA8_CODPRO})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ verifica quantidade de registros e nao deixa excluir
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	oGEN := PLSREGIC():new()
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   //³ Se existe mais de 1 na tab de eventos pode excluir...                   
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	if oGEN:getCountReg("BA8",aChave) == 1
			   
		BR8->(dbSetOrder(1))//BR8_FILIAL+BR8_CODPAD+BR8_CODPSA+BR8_ANASIN
		if BR8->(msSeek(xFilial("BR8")+BA8->(BA8_CODPAD+BA8_CODPRO)))
			oGEN := PLSSTRUC():new("BR8",MODEL_OPERATION_DELETE,,BR8->(recno()) )
			oGEN:crud()   
		endIf
		
	endIf
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
   //³ BA8                   
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	oGEN := PLSSTRUC():new("BA8",MODEL_OPERATION_DELETE,,BA8->(recno()))
	oGEN:crud()   
		
BA8->(dbSkip())
endDo

oGEN:destroy()                                               

return
 
/*/{Protheus.doc} PLSABF8C
Somente para compilar a class

@author Alexander Santos
@since 11/02/14
@version 1.0
/*/
function PLSABF8C
return