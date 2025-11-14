#INCLUDE "PROTHEUS.CH"
#INCLUDE "CTBC060.CH"
#Include "REPORT.CH"

STATIC __aTmpTCFil := {}
STATIC lFWCodFil := FindFunction("FWCodFil")
STATIC nNivelGlb := 1
// PACOTE FNC 00000025102010
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |CTBC060   บAutor  ณMicrosiga           บ Data ณ  30/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConsulta Saldos Contabeis Consolidados                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGACTB                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function CTBC060()        
    
	Local olWizard	:= Nil  
	Local olGNivel	:= Nil      
	
	Local alTitulo	:= {}
	Local alAlias	:= {}    

	Private apRet 	:= {}	 	
	Private aPosEntP:= {}	
	Private aHeader	:= {} 
	Private aCols	:= {}             
	
	Private cRetSX5SL 	:= ""
	
 	//Tela: BEM VINDO 
	olWizard := APWizard():New(STR0001,,,STR0002,{||.T. },{|| .T.},,,,)//"Consulta Consolidada de Entidades contabeis"##"Esta rotina permite a visualizacao do..."
	
	//Etapa: 01                    
 	olWizard:NewPanel(STR0003,STR0004,; //"Selecao de entidades contabeis"##"Selecione as entidades contabeis que serใo demostradas na consulta"
 	{|| .T.}			,;                        
 	{|| CT060WzOk(1)}			,; 
  	{|| .T.}			,; 
 	.T.		   			,;                          
 	{||	aAdd(apRet,{""}),;
 		CT060PBox(@olWizard, 1, @alTitulo, @alAlias)})
	                       
 	//Etapa: 02                                                                        
 	olWizard:NewPanel(STR0005, STR0006,; //"Definicao de nivel das entidades contabeis"##"Configure o nivel para demostracao de saldo entre as entidades contabeis" 
 	{|| .T.} 							,;
 	{|| CT060WzOk(2, olGNivel, alTitulo)}		,; 	
 	{|| .T.}							,; 
 	.T.									,;               
 	{|| aAdd(apRet,{""})				,;
 		aHeader	:= CT060WZMNT("ah")			,;
 		aCols	:= CT060WZMNT("ac")			,;
 		olGNivel:= MsNewGetDados():New(015,015,(olWizard:oDlg:nRight/6)-15,(olWizard:oDlg:nWidth/2)-15,2,,"AlwaysTrue",,{"ENTID"},000,9999,,,,olWizard:oMPanel[olWizard:nPanel],aHeader,aCols),;
 		CT060WZACB(@olGNivel, alTitulo)	,;
 		olGNivel:bChange := {|| CT060WZACB(@olGNivel, alTitulo), olGNivel:Refresh() };
 	}) 	               
	
	//Etapa: 03                    
 	olWizard:NewPanel(STR0007,STR0008,;//"Parametros Gerais"##"Parametros para definicao dos dados a serem visualizados, para as entidades selecionadas"
 	{|| .T.}				,;
 	{|| .T.}		   		,; 
 	{|| .T.} 		   		,; 
 	.T.  	 		   		,;               
 	{|| aAdd(apRet,{""})	,;
 		CT060WZPRB(@olWizard, 3)})

	//Etapa: 04             
	olWizard:NewPanel(STR0009,STR0010,; //"Intervalo de entidades"##"Defina o intervalo para selecao das informacoes das entidades selecionadas"
 	{|| .T.} 				,;
 	{|| .T.}				,; 	
 	{|| CT060WZPLN(alAlias)}	,; 
 	.T.						,;               
 	{||	aAdd(apRet,{""})	,;
 		CT060PBox(@olWizard, 4, @alTitulo, alAlias)}) 	        
 	
 	olWizard:Activate( .T., {||.T.}, {||.T.}, {||.T.})

Return 
                         
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |CT060PBox บAutor  ณMicrosiga           บ Data ณ  30/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao Generica - Wizard CTBC060 - Saldos Consolidados      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGACTB                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function CT060PBox(olWizard, nlTela, alTitulo, alAlias)
	
	Local alPergs	:= {}  

	Local nlCount	:= 0
	Local nlI		:= 0  
	Local nTamEntid	:= 0
	Local nCountPos := 0

	If nlTela == 1 
		alTitulo:= {}
		alAlias	:= {}
		DbSelectArea("CT0")
		CT0->(DbSetOrder(1))
		CT0->(DbGoTop())
		While CT0->(!EOF())
			If CT0->CT0_FILIAL == xFilial("CT0")
				aAdd(alPergs,{4, Transform(UPPER(NOACENTO(CT0->CT0_DESC)), "@!"), .F., Transform(UPPER(NOACENTO(CT0->CT0_DESC)), "@!"), 10, , .F. })
	    		aAdd(alTitulo,Transform(UPPER(NOACENTO(CT0->CT0_DESC)), "@!"))
	    		aAdd(alAlias,CT0->CT0_ALIAS)
	    		aAdd(alAlias,CT0->CT0_ALIAS)
	   		EndIF
			CT0->(DbSkip())
		EndDo
		If Len(apRet[nlTela]) == 1 
			If Len(alPergs) == 0
				Aviso(STR0016, STR0019, {STR0018})//Atencao##Nenhuma entidade cadastrada##Ok
			Else
				apRet[nlTela] := Array(Len(alPergs),1)               
			EndIf
		EndIf 
	ElseIf nlTela == 4       
		DbSelectArea("CT0")
		CT0->(DbSetOrder(1))
		CT0->(DbGoTop())
		While CT0->(!EOF())
			If CT0->CT0_FILIAL == xFilial("CT0") .And. aScan(apRet[2], Alltrim(Transform(UPPER(NOACENTO(CT0->CT0_DESC)), "@!"))) > 0
				IF CT0->CT0_ALIAS == "CT1"
					nTamEntid := TAMSX3("CT1_CONTA")[1]
				ELSEIF CT0->CT0_ALIAS == "CTT"
					nTamEntid := TAMSX3("CTT_CUSTO")[1]
				ELSEIF CT0->CT0_ALIAS == "CTD"				
					nTamEntid := TAMSX3("CTD_ITEM")[1]
				ELSEIF CT0->CT0_ALIAS == "CTH"
					nTamEntid := TAMSX3("CTH_CLVL")[1]
				ELSE
					nTamEntid := 20
				ENDIF
				aAdd(alPergs ,{1,AllTrim(Transform(UPPER(NOACENTO(CT0->CT0_DESC)), "@!"))+' DE'   	,Space(nTamEntid)		,'@!'	,'Iif(!Empty(apRet['+AllTrim(Str(nlTela))+']['+AllTrim(Str(++nlCount))+']),ExistCpo("'+CT0->CT0_ALIAS+'", apRet['+AllTrim(Str(nlTela))+']['+AllTrim(Str(nlCount))+'], 1),)'	   			,AllTrim(CT0->CT0_ALIAS)		,''				,75,.F.})
				aAdd(alPergs ,{1,AllTrim(Transform(UPPER(NOACENTO(CT0->CT0_DESC)), "@!"))+' ATษ'  	,Space(nTamEntid)		,'@!'	,'Iif(!Empty(apRet['+AllTrim(Str(nlTela))+']['+AllTrim(Str(++nlCount))+']) .And. apRet['+AllTrim(Str(nlTela))+']['+AllTrim(Str(nlCount))+'] < "ZZ" ,ExistCpo("'+CT0->CT0_ALIAS+'", apRet['+AllTrim(Str(nlTela))+']['+AllTrim(Str(nlCount))+'], 1),)'	  			,AllTrim(CT0->CT0_ALIAS)		,''				,75,.F.})
				nCountPos++				
				aAdd(aPosEntP,{CT0->CT0_ALIAS,{nCountPos,nCountPos+1}})
				nCountPos++
			 EndIf
			CT0->(DbSkip())
		EndDo
		If Len(apRet[nlTela]) == 1
			apRet[nlTela] := Array(Len(alPergs),1)
			For nlI := 1 to Len(apRet[nlTela])
				apRet[nlTela][nlI] := alPergs[nlI][3]//Space(30)
			Next nlI
		EndIf
	EndIf                                                             
	
	ParamBox(alPergs," " , apRet[nlTela],,, .T.,,,olWizard:oMPanel[olWizard:nPanel],, .F.,)
       
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |CT060WzOk บAutor  ณMicrosiga           บ Data ณ  30/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao Generica - Wizard CTBC060 - Saldos Consolidados      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGACTB                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function CT060WzOk(nlTela, olGNivel, alTitulo)
	
	Local nlI  		:= 1   
	Local nlPos		:= 0
	
	Local llOk 		:= .F.
	
	If nlTela == 1
		For nlI := 1 to Len(apRet[nlTela])
			If apRet[nlTela][nlI]
				llOk := .T.			
			EndIf		
		Next	           
		If !llOk
			Aviso(STR0016, STR0025, {STR0018})//Atencao##Selecione alguma entidade##OK
		EndIf  
	ElseIf nlTela == 2 
		If !(llOk)
			llOk := .T.
		EndIf
		For nlI := 1 to Len(olGNivel:ACOLS)
			nlPos := aScan(alTitulo, olGNivel:ACOLS[nlI][2]) 
			If nlPos == 0
				If Empty(olGNivel:ACOLS[nlI][2])
					Aviso(STR0016,STR0022 , {STR0018})//Atencao##Preencha todos os niveis##OK			
				Else
					Aviso(STR0016, STR0023 +	olGNivel:ACOLS[nlI][2], {STR0018})//Atencao##Entidade invalida: ##OK	
				EndIf
				llOk := .F.
				Exit
			Else
				If !(apRet[1][nlPos])
					Aviso(STR0016, STR0024+	olGNivel:ACOLS[nlI][2], {STR0018})//Atencao##Entidade nใo selecionada anteriormente:  ##OK	
	   				llOk := .F.
					Exit
				EndIf					
			EndIf
		Next nlI	
		If llOk 
			apRet[nlTela] := {}
			For nlI := 1 to Len(olGNivel:ACOLS)
				aAdd(apRet[nlTela], olGNivel:ACOLS[nlI][2])
			Next nlI
		EndIf
	EndIf	

Return llOk  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |CT060WZMNTบAutor  ณMicrosiga           บ Data ณ  30/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao Generica - Wizard CTBC060 - Saldos Consolidados      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGACTB                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                               

Static Function CT060WZMNT(clOpc)
	Local alMonta	:= {} 
	
	Local nlI		:= 0
	Local nlCount	:= 1
	
	If clOpc == "ah"
		aAdd(alMonta,{"Nivel"  		,"NIVEL"	,"@!"				,10	,0,"","","C","","" })
		aAdd(alMonta,{"Entidade"	,"ENTID"	,"@!"				,20	,0,"","","C","","V", , ""})
	Else	          
		For nlI := 1 to Len(apRet[1])
			If apRet[1][nlI]
				aAdd(alMonta,{"Nivel "+ AllTrim(Str(nlCount++)), " ", .F.})  	
			EndIf
		Next nlI
	EndIf
Return alMonta
               
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |CT060WZACBบAutor  ณMicrosiga           บ Data ณ  30/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao Generica - Wizard CTBC060 - Saldos Consolidados      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGACTB                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function CT060WZACB(olGNivel, alTitulo)
	
	Local clCombo	:= ""

	Local nlI		:= 0

	For nlI := 1 to Len(apRet[1])
		If apRet[1][nlI]
			If !Empty(clCombo) .And. aScan(olGNivel:ACOLS, {|x| x[2] == AllTrim(alTitulo[nlI])}) == 0
				clCombo += ";"+AllTrim(alTitulo[nlI])
			ElseIf Empty(clCombo) .And. aScan(olGNivel:ACOLS, {|x| x[2] == AllTrim(alTitulo[nlI])}) == 0
			    clCombo := AllTrim(alTitulo[nlI])
			EndIf
		EndIf
	Next nlI
	olGNivel:AINFO[2][2] := Transform(UPPER(clCombo), "@!")

Return   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |CT060WZPRBบAutor  ณMicrosiga           บ Data ณ  30/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao Generica - Wizard CTBC060 - Saldos Consolidados      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGACTB                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function CT060WZPRB(olWizard, nlTela)
	
	Local alPergs		:= 	{} 
	Local clPicDat		:= 	CtoD("//") 
	Local aSxb			:= 	{'XM0','SLW','SX5SL','CTO'}
	Local alOpcao		:= 	{'1=Sim','2=Nใo'}
	Local cLoad 		:= ProcName(1)
	Local lCanSave 		:= .T.
	Local lUserSave 	:= .T.
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPrepara array para respostas								 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If Len(apRet[nlTela]) == 1
		apRet[nlTela] := Array(Len(alPergs),1)               
	EndIf 
		 
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณIncializa็ใo dos array de resposta do paramboxณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
	aAdd(apRet[nlTela],space(12))	//Filial?
	aAdd(apRet[nlTela],space(12))	//Filial?
	aAdd(apRet[nlTela],date())		//Data?
	aAdd(apRet[nlTela],date())		//Data?
	aAdd(apRet[nlTela],space(01))	//Cons Saldo 'S'/'N'?
	aAdd(apRet[nlTela],space(02))	//Tipo Saldo?
	aAdd(apRet[nlTela],space(75))	//Saldo Cons?
	aAdd(apRet[nlTela],space(02))	//Moeda?
	aAdd(apRet[nlTela],space(02))	//Descricao Moeda?
	aAdd(apRet[nlTela],space(01))	//Pos Ant a LP?
	aAdd(apRet[nlTela],date())		//Data Lucro/Perda?
	aAdd(apRet[nlTela],space(01))	//Saldo zerado?
	aAdd(apRet[nlTela],space(01))	//Descon saldo?
	aAdd(apRet[nlTela],space(10))	//Grupo de Receitas /Despesas
	aAdd(apRet[nlTela],date())		//Data do Saldo a Desconsiderar
	aAdd(apRet[nlTela],space(01))	//Filtro / Sele็ใo ?                                                
				
	aADD(alPergs ,{1,'Filial De'   									,''					,'@!'		,'IIF(!Empty (apRet['+AllTrim(Str(nlTela))+'][1]), CT060VLFIL(apRet['+AllTrim(Str(nlTela))+'][1],1),"")'																						,Alltrim(aSxb[1])	,''	  	,50,.F.})
	aADD(alPergs ,{1,'Filial At้'  									,''		  			,'@!'		,'IIF(!Empty (apRet['+AllTrim(Str(nlTela))+'][2]), CT060VLFIL(apRet['+AllTrim(Str(nlTela))+'][2],2) .AND. apRet['+AllTrim(Str(nlTela))+'][2] >= apRet['+AllTrim(Str(nlTela))+'][1] ,"")'	,Alltrim(aSxb[1])	,''	  	,50,.F.})
	aADD(alPergs ,{1,'Data Inicial'									,clPicDat			,'@!'		,"" ,""					,''	  	,50,.F.})
	aADD(alPergs ,{1,'Data Final'									,clPicDat			,'@!'		,'apRet['+AllTrim(Str(nlTela))+'][4] >= apRet['+AllTrim(Str(nlTela))+'][3]'																												,""					,''	  	,50,.F.})	
	
	aADD(alPergs ,{2,'Consolida Saldo'								,''			   		,alOpcao	,25																																															,'Pertence("12")' 	, .F.})
	
	aADD(alPergs ,{1,'Tipo de Saldo'   								,''					,'@!'		,'IIF(!Empty (apRet['+AllTrim(Str(nlTela))+'][6]), IIF( apRet['+AllTrim(Str(nlTela))+'][6] <> "0" , EXISTCPO("SX5","SL" + apRet['+AllTrim(Str(nlTela))+'][6]) ,.F.) , "" )',Alltrim(aSxb[2])  	,''		,25,.F.})
	
	aADD(alPergs ,{1,'Saldos a Consolidar'							,''					,'@!'		,'IIF(!Empty (apRet['+AllTrim(Str(nlTela))+'][7]), CT060VLSAL(apRet['+AllTrim(Str(nlTela))+'][7]),"")'																						,Alltrim(aSxb[3])	,''		,75,.F.})
	aADD(alPergs ,{1,'Moeda'										,''        			,'99'		,'IIF(!Empty (apRet['+AllTrim(Str(nlTela))+'][8]), EXISTCPO("CTO",apRet['+AllTrim(Str(nlTela))+'][8]),"")'  																				,Alltrim(aSxb[4])	,''		,25,.F.})
	aADD(alPergs ,{1,'Descri็ใo na Moeda'							,''         		,'99'		,'IIF(!Empty (apRet['+AllTrim(Str(nlTela))+'][9]),	EXISTCPO("CTO",apRet['+AllTrim(Str(nlTela))+'][9]),"")' 																				,Alltrim(aSxb[4])	,''	   	,25,.F.})
	
	aADD(alPergs ,{2,'Posi็ใo anterior a LP'						,''       			,alOpcao	,25																																															,'Pertence("12")' 	, .F.})			
	
	aADD(alPergs ,{1,'Data Lucro / Perdas'							,clPicDat         	,'@!'		,''																																															,					,''		,50,.F.})
	                                                                                                                                                                                                                                                                                       	
	aADD(alPergs ,{2,'Saldos Zerados'						   		,''           		,alOpcao	,25																																															,'Pertence("12")' 	, .F.})			
	aADD(alPergs ,{2,'Desconsidera Saldo Ant. receitas/despesas'	,''         		,alOpcao	,25																																															,'Pertence("12")' 	, .F.})	
	
	aADD(alPergs ,{1,'Grupo de receitas e despesas'					,''         		,'@!'		,''																																															,					,''		,50,.F.})	
	aADD(alPergs ,{1,'Data do saldo Ant. a Descartar'				,clPicDat         	,'@!'		,''																																															,					,''		,50,.F.})	
	
	ParamBox(alPergs ,"Substitui recurso",apRet[nlTela],,, .T.,,,olWizard:oMPanel[olWizard:nPanel],cLoad ,lCanSave ,lUserSave)   
	
Return .T.  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |CT060VLFILบAutor  ณMicrosiga           บ Data ณ  30/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao Generica - Wizard CTBC060 - Saldos Consolidados      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGACTB                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function CT060VLFIL(clFil,nlparam)

	Local llResp := .F.
	
	DbselectArea('SM0')
	SM0->(DbSetOrder(1))
	SM0->(DbGoTop())                  
   	While SM0->(!EOF())
		If alltrim(clFil) == alltrim(SM0->M0_CODFIL) .OR. (nlparam == 2 .AND. clFil >= SM0->M0_CODFIL )
			llResp := .T.								
        EndIf
   		SM0->(DbSkip())
	EndDo 
	
	If llResp == .F.
		Aviso(STR0016, STR0020, {STR0018}) //"Atencao"##"Filial Invalida"##"Ok"
	EndIf
		
Return llResp

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |CT060VLSALบAutor  ณMicrosiga           บ Data ณ  30/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao Generica - Wizard CTBC060 - Saldos Consolidados      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGACTB                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function CT060VLSAL(clCSaldo)

	Local llResp 	:= .T.
	Local alCont 	:= {}
	Local nlA		:=0  
	Local nlB 		:=0 
	
	alCont := Separa( clCSaldo, ";" ) 
	
	For nlA := 1 to Len(alCont)
		If !(EXISTCPO("SX5","SL" + AllTrim(alCont[nlA]) ,1 ))		
			llResp := .F.  
			Exit		
		EndIf
	Next nlA
	
	If llResp != .F.	
		For nlA := 1 to Len(alCont)  
			If !(llResp)
				Exit
			EndIf			
			For nlB := 1 to Len(alCont)			
				If AllTrim(alCont[nlA]) == AllTrim(alCont[nlB]) .AND. nlA <> nlB				
					llResp := .F.
					Aviso(STR0016,STR0021,{STR0018} ) // "Atencao"##"Saldos Duplicados"##"OK" 
					Exit					
				EndIf				 				
			Next nlB
		Next nlA						
	EndIf

Return llResp

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |CT060WZPLNบAutor  ณMicrosiga           บ Data ณ  30/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao Generica - Wizard CTBC060 - Saldos Consolidados      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGACTB                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CT060WZPLN(alAlias)

	Local cArqTmp	:= ""
	Local clAlias	:= ""
	Local clHeader	:= "" 

	Local oMeter	:= Nil
	Local oText		:= Nil
	Local oD8lg		:= Nil
	Local alCont	:= {}
	Local alCFil    := {}
	Local nlAux		:= 0              
	Local nlPos		:= 0
	
	Local aSetOfBook := CTBSetOf("")
	
	Local lEnd  	:= .T.
	       
	Local lEnchBar  := .T. // Se a janela de diแlogo possuirแ enchoicebar (.T.)
	Local lPadrao   := .F. // Se a janela deve respeitar as medidas padr๕es do Protheus (.T.) ou usar o mแximo disponํvel (.F.)
	Local nMinY	    := 400 // Altura mํnima da janela

  	Local aSize		:= MsAdvSize(lEnchBar, lPadrao, nMinY) 

	Local oOk		:= LoadBitmap( GetResources() , 'PMSMAIS'  ) // Sinal de mais ( + )
	Local oNo		:= LoadBitmap( GetResources() , 'PMSMENOS' ) // Sinal de menos( - )
	Local oFnt1		:= Nil
	Local oDlg		:= Nil
	Local olBtn		:= Nil
		
	Local nlJ		:= 0
	Local nX		:= 0  
	Local nlI		:= 0
	Local nlAte		:= 0  
	Local nlOrd		:= 0
	
	Local aHeadLst	:= {}

	Local clAux   	:= ""
	Local clBLine	:= ""
	Local nQtdNiveis:= Len(apRet[2]) // Quantidade de niveis
	Local cOrdNiveis:= "" 
	Local clConGlo 	:= ""               
	
	Local alCampos	:= {}	
	Local alTot		:= {}
	Local aButtons	:= {}
	
	// FSW
	//
   Local aArvore	:= {}
	Local aRamos   := {}
	Local aNivel	:= {}
	local cKeyIDX
	lOCAL i, ii

	Private aNivel2	:= {}
	Private aNivel3	:= {}
	Private aNivel4	:= {}
	Private aNivel5	:= {}
	Private aCols	:= {}
	Private aHeader := {}
	Private oGetDados
   //
	//END FSW


	Private alReturn:= {}	
	Private cpCondic:= "" 
	Private oLbx	:= Nil
	Private aLbx	:= {}
	Private aGlobal	:= {}
	Private nNivelMin:= 5

	AADD(aButtons,{"BMPCPO"		, {|| CT060VIS()}		    	,STR0015,STR0015 })
//	  AADD(aButtons,{"PMSEXCEL"	, {|| CT060EXCEL()}			,STR0028,STR0028 })
//   AADD(aButtons,{"TRIRIGHT" 	, {|| CT060DTREE(1,.F.)}	,STR0029,STR0029 })
//   AADD(aButtons,{"TRILEFT"	, {|| CT060DTREE(2,.F.)}	,STR0030,STR0030 })
//   AADD(aButtons,{"PGNEXT"		, {|| CT060DTREE(1,.T.)}	,STR0031,STR0031 })
//   AADD(aButtons,{"PGPREV"		, {|| CT060DTREE(2,.T.)}	,STR0032,STR0032 })
    AADD(aButtons,{"RELAT"		, {|| CT060REL()}			,STR0036,STR0036 }) //Relatorio

	For nlI := 1 to Len(alAlias) Step 2
		nlAux++
		If !(apRet[1][nlAux])
			alAlias[nlI] := ""
			alAlias[nlI+1]:= ""
		EndIf	
	Next nlI
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ     	Cadastros				Saldos	ณ
	//ณ   CT1 - Plano de Contas			CT7 	ณ
	//ณ   			 							ณ
	//ณ   CTT - Centro de Custos		CT3		ณ
	//ณ   										ณ
	//ณ   CTD - Item Contabil			CT4		ณ
	//ณ   										ณ
	//ณ   CTH - Classe de valor			CTI		ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	                

	If aScan(alAlias, "CT1") > 0	
		clAlias := "CT7" 
	ElseIf aScan(alAlias, "CTT") > 0
		clAlias := "CT3"   
	ElseIf aScan(alAlias, "CTD") > 0
		clAlias := "CT4"  
	ElseIf aScan(alAlias, "CTH") > 0  
		clAlias := "CTI" 
	EndIf
	
	IF ALLTRIM(apRet[2][1]) == "PLANO DE CONTAS"
		clHeader := "CT1"
	ELSEIF ALLTRIM(apRet[2][1]) == "CENTRO DE CUSTO"
		clHeader := "CTT"
	ELSEIF ALLTRIM(apRet[2][1]) == "ITEM CONTABIL"
		clHeader := "CTD"
	ELSEIF ALLTRIM(apRet[2][1]) == "CLASSE DE VALOR"
		clHeader := "CTH"
	ENDIF			
	
	FOR nlI := 1 to Len(apRet[2])

		IF !Empty(cOrdNiveis)	
			cOrdNiveis += "+"
		ENDIF

		IF ALLTRIM(apRet[2][nlI]) == "PLANO DE CONTAS"
			cOrdNiveis += "CONTA"
		ELSEIF ALLTRIM(apRet[2][nlI]) == "CENTRO DE CUSTO"
			cOrdNiveis += "CUSTO"
		ELSEIF ALLTRIM(apRet[2][nlI]) == "ITEM CONTABIL"
			cOrdNiveis += "ITEM"
		ELSEIF ALLTRIM(apRet[2][nlI]) == "CLASSE DE VALOR"
			cOrdNiveis += "CLVL"
		ENDIF			
	
	NEXT nlI
	
	DbSelectArea('SM0')
	SM0->(DbGoTop())
	
	While SM0->(!EOF())	
	    If SM0->M0_CODFIL >= apRet[3][1] .AND. SM0->M0_CODFIL <= apRet[3][2]
	    	aADD(alCFil,SM0->M0_CODFIL)
	    EndIf	    
		SM0->(DbSkip())
	EndDo

	If Select("cArqTmp") > 0
		("cArqTmp")->(DbCloseArea())
	EndIf

	MsgMeter({|	oMeter, oText, oDlg, lEnd | 	;
			CTGerEnt(	/*01-oMeter		*/	oMeter,;
						/*02-oText		*/	oText,;
						/*03-oDlg		*/	oDlg,;
						/*04-lEnd		*/	@lEnd,;
						/*05-cArqTmp	*/	@cArqTmp,;
						/*06-dDataIni	*/ 	apRet[3][3],;
						/*07-dDataFim	*/	apRet[3][4],;
						/*08-cAlias		*/	clAlias,;
						/*09-cIdent		*/	"",;
						/*10-cContaIni	*/	Iif((nlPos:=aScan(aPosEntP,{|x| x[1] == "CT1"})) > 0 , apRet[4][aPosEntP[nlPos][2][1]]	,""	),;
						/*11-cContaFim	*/	Iif((nlPos:=aScan(aPosEntP,{|x| x[1] == "CT1"})) > 0 , apRet[4][aPosEntP[nlPos][2][2]]	,""	),;	
						/*12-cCCIni		*/	Iif((nlPos:=aScan(aPosEntP,{|x| x[1] == "CTT"})) > 0 , apRet[4][aPosEntP[nlPos][2][1]]	,""	),;
						/*13-cCCFim		*/	Iif((nlPos:=aScan(aPosEntP,{|x| x[1] == "CTT"})) > 0 , apRet[4][aPosEntP[nlPos][2][2]]	,""	),;
						/*14-cItemIni	*/	Iif((nlPos:=aScan(aPosEntP,{|x| x[1] == "CTD"})) > 0 , apRet[4][aPosEntP[nlPos][2][1]]	,""	),;  
						/*15-cItemFim	*/	Iif((nlPos:=aScan(aPosEntP,{|x| x[1] == "CTD"})) > 0 , apRet[4][aPosEntP[nlPos][2][2]]	,""	),;
						/*16-cClvlIni	*/	Iif((nlPos:=aScan(aPosEntP,{|x| x[1] == "CTH"})) > 0 , apRet[4][aPosEntP[nlPos][2][1]]	,""	),;
						/*17-cClvlFim	*/	Iif((nlPos:=aScan(aPosEntP,{|x| x[1] == "CTH"})) > 0 , apRet[4][aPosEntP[nlPos][2][2]]	,""	),;
						/*18-cMoeda		*/	apRet[3][8],;
						/*19-cSaldos	*/	Iif(apRet[3][5] == "1", apRet[3][7],apRet[3][6]),;
						/*20-aSetOfBook	*/	aSetOfBook,; 
						/*21-cSegmento	*/	,;
						/*22-cSegIni	*/	,;
						/*23-cSegFim	*/	,;
						/*24-cFiltSegm	*/	,;
						/*25-lNImpMov	*/	apRet[3][12] == "1",;
						/*26-lImpConta	*/	aScan(alAlias, "CT1")>0,;
						/*27-nGrupo		*/	,;
						/*28-cHeader	*/	clHeader,;
						/*29-lImpAntLP	*/	apRet[3][10] == "1",;
						/*30-dDataLP	*/	apRet[3][11],;
						/*31-nDivide	*/	1,;
						/*32-lVlrZerado	*/	.T.,;
						/*33-cFiltroEnt	*/	,;
						/*34-cCodFilEnt	*/	,;
						/*35-cSegmentoG	*/	,;
						/*36-cSegIniG	*/	,;
						/*37-cSegFimG	*/	,;
						/*38-cFiltSegmG	*/	,;
						/*39-lUsGaap	*/	,;
						/*40-cMoedConv	*/	,;
						/*41-cConsCrit	*/	,;
						/*42-dDataConv	*/	,;
						/*43-nTaxaConv	*/	,;
						/*44-aGeren		*/	,;
						/*45-lImpMov	*/	.T.,;
						/*46-lImpSint	*/	.T.,;
						/*47-cFilUSU	*/	,;
						/*48-lRecDesp0	*/	apRet[3][13] == "1",;
						/*49-cRecDesp	*/	apRet[3][14],;
						/*50-dDtZeraRD	*/	apRet[3][15],;
						/*51-lImp3Ent	*/	.T.,;						
	  					/*52-lImp4Ent	*/	,;
						/*53-lImpEntGer	*/	,;
						/*54-lFiltraCC	*/	aScan(alAlias, "CTT")>0,;
						/*55-lFiltraIt	*/	aScan(alAlias, "CTD")>0,;
						/*56-lFiltraCV	*/	aScan(alAlias, "CTH")>0,;
						/*57-cMoedaDsc	*/	apRet[3][9],;
						/*58-lMovPeriodo*/	.T.,;
						/*59-aSelFil	*/	alCFil,;
						/*60-dDtCorte	*/	,;                                   
						/*61-lPlGerSint	*/	,;
						/*62-lConsSaldo	*/	apRet[3][5]=="1",;
						/*63-lCompEnt	*/	,;
						/*64-cArqAux	*/	,;       
						/*65-lUsaNmVis	*/	,;
						/*66-cNomeVis	*/	,;
						/*67-lCttSint	*/ 	.F.,;
						/*68-lTodasFil	*/ 	.T.,;
						/*69-cQuadroCTB	*/	,;
						/*70-aEntidades	*/	,;
						/*71-cCodEntidad*/	,;
						/*72-nQtdNiveis	*/	nQtdNiveis,;
						/*73-cOrdNiveis	*/	cOrdNiveis;
		   				)},'Carregando','Carregando')

	DbSelectArea("cArqTmp")
	("cArqTmp")->(DbGoTop())

	clConGlo := "aAdd(alReturn,{cArqTmp->FILIAL,"
	aAdd(alCampos, "cArqTmp->FILIAL")
	For nlI := 1 to Len(apRet[2])
		IF ALLTRIM(apRet[2][nlI]) == "PLANO DE CONTAS"
			clConGlo += "cArqTmp->CONTA,"
			aAdd(alCampos, "cArqTmp->CONTA")
		ELSEIF ALLTRIM(apRet[2][nlI]) == "CENTRO DE CUSTO"
			clConGlo += "cArqTmp->CUSTO," 
			aAdd(alCampos, "cArqTmp->CUSTO")
		ELSEIF ALLTRIM(apRet[2][nlI]) == "ITEM CONTABIL"
			clConGlo += "cArqTmp->ITEM,"  
			aAdd(alCampos, "cArqTmp->ITEM")
		ELSEIF ALLTRIM(apRet[2][nlI]) == "CLASSE DE VALOR"
			clConGlo += "cArqTmp->CLVL," 
			aAdd(alCampos, "cArqTmp->CLVL")
		ENDIF			 
	Next nlI 
	clConGlo += "cArqTmp->SALDOANT,cArqTmp->MOVIMENTO,cArqTmp->SALDOATU})"                                   
    
	("cArqTmp")->(DbGoTop())
	While ("cArqTmp")->(!EOF())
		&(clConGlo)
		("cArqTmp")->(DbSkip())
	EndDo   
	 
	// Gera os Niveis corretos
	CT060SETNIV(alCampos)
		
	nlAte := Iif(!Empty(aGlobal),Len(aGlobal[1])-4,(Aviso(STR0016 , STR0017,{STR0018}), -1)) //"Atencao"##"Nenhum arquivo encontrado"##"Ok"
	If nlAte == -1
		Return .F.
	EndIf
	For nlI := 4 to nlAte
		clBLine += "Space((aLbx[oLbx:nAt][1]-1)* 2) + aLbx[oLbx:nAt]["+AllTrim(Str(nlI))+"],"
	Next nlI
	nlOrd := Len(apRet[2])+7
	aSort(aGlobal,,,{|aLx,aLy| aLx[nlOrd] < aLy[nlOrd] })
	
	CT060Tot() // Totalizacao dos Valores
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Alimenta a ListBox apenas com o Grupo        ณ
	//ณ neste caso sendo o nivel 1 da Array aGlobal  ณ
	//ณ ignorando os demais niveis que serao abertos ณ
	//ณ quando clicar no sinal de mais(+) da ListBox ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	For nX := 1 To Len(aGlobal)
		If aGlobal[nX][1] == 1
			aAdd(aLbx, aGlobal[nX])
		EndIf
	Next nX 
	 
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCria Cabecalho do TwBrowse |
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aAdd(aHeadLst,''		)
	aAdd(aHeadLst,STR0011	) 	//"EMPRESA"
	For nlI := 1 to Len(apRet[2])
		aAdd(aHeadLst,apRet[2][nlI])
	Next nlI 
	aAdd(aHeadLst,STR0012	)	//"SALDO ANTERIOR"
	aAdd(aHeadLst,STR0013	)	//"MOVIMENTO"
	aAdd(aHeadLst,STR0014	)	//"SALDO ATUAL"
	
	Define MsDialog oDlg Title STR0001 FROM aSize[7],aSize[2] To aSize[6],aSize[5] Pixel  //"Consulta Consolidada de Entidades contabeis"
	
  	aSize		:= MsAdvSize(,.F.,430)
	aObjects	:= {{ 100, 157 , .T., .T. }}
	aInfo		:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
	aPosObj	:= MsObjSize( aInfo, aObjects )
	
	 //////////////////////// Fabrica de software Projeto CNI
    //
      
      oDBTree := dbTree():New(12, 0, aSize[6]-10, 135,oDlg,,,.T.)
      oDBTree:bChange := {|| ProcTrees(oDBTree) }
      
      IMAGE1 := "BMPTABLE"
      
		//Monta GetDados
		CT060MtaGetDad(@oDlg, @oGetDados,aPosObj, @aHeadLst)

		//Monta Tree
		CT060MtaTree(@oDlg, aPosObj)
		
    //
    //////////////////////// Fabrica de software Projeto CNI

//    		oLbx := TWBrowse():New( 12, 0, aSize[3]-3,aSize[4]-12,, ;
//			aHeadLst, {5, 70, 110, 70, 70, 70}, ;
//			oDlg,,,,,{|nRow,nCol,nFlags| CT060ATLBX(aHeadLst) },,,,,,,,, .T.)

//		Define Font oFnt1 Name 'COURIER NEW' Size 08, 14
//		oLbx:oFont := oFnt1
//		oLbx:SetArray( aLbx )
//        oLbx:bLine := &("{|| { If( aLbx[oLbx:nAt][1] <= nNivelMin, If( aLbx[oLbx:nAt][2], oNo, oOk ) , NIL ) ,";
//        	+"Space(aLbx[oLbx:nAt][1]-1) + aLbx[oLbx:nAt][3],";
//        	+clBLine;
//        	+"Transform( aLbx[oLbx:nAt][Len(aLbx[oLbx:nAt])-3]	,'@E 99,999,999,999.99') ,";
//        	+"Transform( aLbx[oLbx:nAt][Len(aLbx[oLbx:nAt])-2]	,'@E 99,999,999,999.99') ,";
//       		+"Transform( aLbx[oLbx:nAt][Len(aLbx[oLbx:nAt])-1]	,'@E 99,999,999,999.99')}}")
//		oLbx:lUseDefaultColors := .F.

	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| oDlg:End()},{|| oDlg:End()},,aButtons)
	
Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |CT060SETNIVบAutor  ณMicrosiga           บ Data ณ  10/12/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSeta os niveis no Array 								       บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGACTB                                                      บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CT060SETNIV(alCampos)
	Local alNiv1		:= {{" ","00"}}
	Local alNiv2		:= {{" ","00"}}
	Local alNiv3		:= {{" ","00"}}
	Local alNiv4		:= {{" ","00"}}
	Local alNiv5		:= {{" ","00"}}
	Local nlI			:= 0
	Local nlJ			:= 0
	Local nlK			:= 0
	Local nlPos			:= 0
	Local nlAteAR		:= Len(alReturn)
	Local nlAteAC		:= Len(alCampos)  
	Local clNivel		:= ""          

 	For nlI	:= 1 to nlAteAR
		clNivel := ""	 
		For nlJ := 1 to nlAteAC
			If nlJ == 1                                                         
				If (nlPos:= aScan(alNiv1,{|x| x[1] == alReturn[nlI][nlJ] })) > 0
					clNivel += alNiv1[nlPos][2]
					If nlJ == nlAteAC
						aAdd(aGlobal, {nlJ	, .F.,alReturn[nlI][nlJ]})
						For nlK := 1 to nlAteAC - nlJ
							aAdd(aGlobal[Len(aGlobal)], " ")						                              
						Next nlK

                  while len(aGlobal[Len(aGlobal)]) < 6
						    aAdd(aGlobal[Len(aGlobal)], " " )
                  enddo

						If nlJ == nlAteAC 
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])-2])
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])-1])
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])])
							aAdd(aGlobal[Len(aGlobal)],clNivel)							
						Else
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],clNivel)	
						EndIf 
					EndIf
 				Else
 					aAdd(alNiv1, {alReturn[nlI][nlJ], Soma1(alNiv1[Len(alNiv1)][2])})
 					clNivel += alNiv1[Len(alNiv1)][2]
 					aAdd(aGlobal, {nlJ, .F.,alReturn[nlI][nlJ] })
 					For nlK := 1 to nlAteAC - nlJ
						aAdd(aGlobal[Len(aGlobal)], " ")						                              
					Next nlK
               while len(aGlobal[Len(aGlobal)]) < 6
                   aAdd(aGlobal[Len(aGlobal)], " " )
               enddo

					If nlJ == nlAteAC 
						aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])-2])
						aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])-1])
						aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])])
						aAdd(aGlobal[Len(aGlobal)],clNivel)							
					Else
						aAdd(aGlobal[Len(aGlobal)],0)
						aAdd(aGlobal[Len(aGlobal)],0)
						aAdd(aGlobal[Len(aGlobal)],0)
						aAdd(aGlobal[Len(aGlobal)],clNivel)	
					EndIf 					
 				EndIf 
			ElseIf nlJ == 2    
				If (nlPos:= aScan(alNiv2,{|x| x[1] == alReturn[nlI][nlJ] })) > 0
					clNivel += "."+alNiv2[nlPos][2]
					If nlJ == nlAteAC 
						aAdd(aGlobal, {nlJ, .F.,alReturn[nlI][nlJ-1],alReturn[nlI][nlJ]})
						For nlK := 1 to nlAteAC - nlJ
							aAdd(aGlobal[Len(aGlobal)], " ")						                              
						Next nlK
                  while len(aGlobal[Len(aGlobal)]) < 6
						    aAdd(aGlobal[Len(aGlobal)], " " )
                  enddo
						If nlJ == nlAteAC
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])-2])
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])-1])
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])])
							aAdd(aGlobal[Len(aGlobal)],clNivel)							
						Else
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],clNivel)	
						EndIf 						
					EndIf
 				Else
 					If !Empty(alReturn[nlI][nlJ])
	 					aAdd(alNiv2, {alReturn[nlI][nlJ], Soma1(alNiv2[Len(alNiv2)][2])})
						clNivel += "."+alNiv2[Len(alNiv2)][2]
						aAdd(aGlobal, {nlJ, .F.,alReturn[nlI][nlJ-1],alReturn[nlI][nlJ]})
						For nlK := 1 to nlAteAC - nlJ
							aAdd(aGlobal[Len(aGlobal)], " ")						                              
						Next nlK
                  while len(aGlobal[Len(aGlobal)]) < 6
						    aAdd(aGlobal[Len(aGlobal)], " " )
                  enddo
						If nlJ == nlAteAC
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])-2])
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])-1])
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])])
							aAdd(aGlobal[Len(aGlobal)],clNivel)							
						Else
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],clNivel)	
						EndIf 						
					EndIf
 				EndIf
			ElseIf nlJ == 3 
				If (nlPos:= aScan(alNiv3,{|x| x[1] == alReturn[nlI][nlJ] })) > 0
					clNivel += "."+alNiv3[nlPos][2]
					If nlJ == nlAteAC  .Or. Iif(nlJ < nlAteAC, Empty(alReturn[nlI][nlJ+1]), .F.)
				  		aAdd(aGlobal, {nlJ, .F.,alReturn[nlI][nlJ-2],alReturn[nlI][nlJ-1],alReturn[nlI][nlJ]})
						For nlK := 1 to nlAteAC - nlJ
							aAdd(aGlobal[Len(aGlobal)], " ")						                              
						Next nlK
                  while len(aGlobal[Len(aGlobal)]) < 6
						    aAdd(aGlobal[Len(aGlobal)], " " )
                  enddo
						If nlJ == nlAteAC
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])-2])
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])-1])
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])])
							aAdd(aGlobal[Len(aGlobal)],clNivel)							
						Else
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],clNivel)	
						EndIf 					
					EndIf
 				Else 
 					If !Empty(alReturn[nlI][nlJ])
	 					aAdd(alNiv3, {alReturn[nlI][nlJ], Soma1(alNiv3[Len(alNiv3)][2])})
	 					clNivel += "."+alNiv3[Len(alNiv3)][2]
						aAdd(aGlobal, {nlJ, .F.,alReturn[nlI][nlJ-2],alReturn[nlI][nlJ-1],alReturn[nlI][nlJ]})
						For nlK := 1 to nlAteAC - nlJ
							aAdd(aGlobal[Len(aGlobal)], " ")						                              
						Next nlK
                  while len(aGlobal[Len(aGlobal)]) < 6
						    aAdd(aGlobal[Len(aGlobal)], " " )
                  enddo
						If nlJ == nlAteAC
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])-2])
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])-1])
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])])
							aAdd(aGlobal[Len(aGlobal)],clNivel)							
						Else
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],clNivel)	
						EndIf 						
					EndIf
 				EndIf
			ElseIf nlJ == 4 
				If (nlPos:= aScan(alNiv4,{|x| x[1] == alReturn[nlI][nlJ] })) > 0
					clNivel += "."+alNiv4[nlPos][2]
					If nlJ == nlAteAC 
				 		aAdd(aGlobal, {nlJ, .F.,alReturn[nlI][nlJ-3],alReturn[nlI][nlJ-2],alReturn[nlI][nlJ-1],alReturn[nlI][nlJ]})
						For nlK := 1 to nlAteAC - nlJ
							aAdd(aGlobal[Len(aGlobal)], " ")						                              
						Next nlK
                  while len(aGlobal[Len(aGlobal)]) < 6
						    aAdd(aGlobal[Len(aGlobal)], " " )
                  enddo
						If nlJ == nlAteAC
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])-2])
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])-1])
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])])
							aAdd(aGlobal[Len(aGlobal)],clNivel)							
						Else
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],clNivel)	
						EndIf 						
					EndIf
 				Else
					If !Empty(alReturn[nlI][nlJ])
	 					aAdd(alNiv4, {alReturn[nlI][nlJ], Soma1(alNiv4[Len(alNiv4)][2])})
						clNivel += "."+alNiv4[Len(alNiv4)][2]
						aAdd(aGlobal, {nlJ, .F.,alReturn[nlI][nlJ-3],alReturn[nlI][nlJ-2],alReturn[nlI][nlJ-1],alReturn[nlI][nlJ]})
						For nlK := 1 to nlAteAC - nlJ
							aAdd(aGlobal[Len(aGlobal)], " ")						                              
						Next nlK
                  while len(aGlobal[Len(aGlobal)]) < 6
						    aAdd(aGlobal[Len(aGlobal)], " " )
                  enddo
						If nlJ == nlAteAC
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])-2])
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])-1])
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])])
							aAdd(aGlobal[Len(aGlobal)],clNivel)							
						Else
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],clNivel)	
						EndIf 						
	 				EndIf
				EndIf
		 	ElseIf nlJ == 5 
				If (nlPos:= aScan(alNiv5,{|x| x[1] == alReturn[nlI][nlJ] })) > 0
					clNivel += "."+alNiv5[nlPos][2]
					If nlJ == nlAteAC  
						aAdd(aGlobal, {nlJ, .F.,alReturn[nlI][nlJ-4],alReturn[nlI][nlJ-3],alReturn[nlI][nlJ-2],alReturn[nlI][nlJ-1],alReturn[nlI][nlJ]})
						For nlK := 1 to nlAteAC - nlJ
							aAdd(aGlobal[Len(aGlobal)], " ")						                              
						Next nlK
                  while len(aGlobal[Len(aGlobal)]) < 6
						    aAdd(aGlobal[Len(aGlobal)], " " )
                  enddo
						If nlJ == nlAteAC
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])-2])
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])-1])
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])])
							aAdd(aGlobal[Len(aGlobal)],clNivel)							
						Else
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],clNivel)	
						EndIf 
					EndIf
 				Else
 					If !Empty(alReturn[nlI][nlJ])
	 					aAdd(alNiv5, {alReturn[nlI][nlJ], Soma1(alNiv5[Len(alNiv5)][2])})  
						clNivel += "."+alNiv5[Len(alNiv5)][2]
						aAdd(aGlobal, {nlJ, .F.,alReturn[nlI][nlJ-4],alReturn[nlI][nlJ-3],alReturn[nlI][nlJ-2],alReturn[nlI][nlJ-1],alReturn[nlI][nlJ]})
						For nlK := 1 to nlAteAC - nlJ
							aAdd(aGlobal[Len(aGlobal)], " ")						                              
						Next nlK
                  while len(aGlobal[Len(aGlobal)]) < 6
						    aAdd(aGlobal[Len(aGlobal)], " " )
                  enddo
						If nlJ == nlAteAC
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])-2])
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])-1])
							aAdd(aGlobal[Len(aGlobal)],alReturn[nlI][Len(alReturn[nlI])])
							aAdd(aGlobal[Len(aGlobal)],clNivel)							
						Else
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],0)
							aAdd(aGlobal[Len(aGlobal)],clNivel)	
						EndIf 				
	 				EndIf
				EndIf
			EndIf 
		Next nlJ
	Next nlI

Return		
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |CT060ATLBXบAutor  ณMicrosiga           บ Data ณ  30/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao Generica - Wizard CTBC060 - Saldos Consolidados      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGACTB                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CT060ATLBX(aHeadLst)

	Local nX 		 := 0
	Local nY 	 	 := 0
	Local nSubTrai	 := 0
	Local nNivel     := aLbx[oLbx:nAt][1]
	Local cQuebra    := Len( AllTrim( aLbx[oLbx:nAt][4] ) )
	Local cGrupo 	 := AllTrim( SubStr( aLbx[oLbx:nAt][4], 1, cQuebra ) )
	Local clEmp		 := aLbx[oLbx:nAt][3]    
	
	Local nlOrd		:= Len(apRet[2])+7
	
	Local nlI		:= 1
	Local nlQntCol	:= Len(aGlobal[1]) -4
	
	For nlI := 3 to nlQntCol
		&("cpGrupo"+AllTrim(Str(nlI))) := aLbx[oLbx:nAt][nlI]	
	Next nlI
		                             
	If aLbx[oLbx:nAt][2] // Funcao do Botao (-) Regressao

		nNivel := nNivel - 1
		aLbx[oLbx:nAt][2] := !( aLbx[oLbx:nAt][2] )
		
		nX := oLbx:nAt + 1  
		nY := Len( aLbx ) - ( oLbx:nAt )
		While nY > 0
			If aLbx[nX][3] == clEmp .And. aLbx[nX][1] > aLbx[oLbx:nAt][1]
				aDel( aLbx, nX )
				nSubtrai++
			EndIf           
			nY--
		EndDo
		aSize(aLbx, Len(aLbx)-nSubtrai)
	Else //Funcao do Botao (+) Expandir
		nNivel  := nNivel + 1
		nNivel  := Max( nNivel, nNivelMin )
		aLbx[oLbx:nAt][2] := !( aLbx[oLbx:nAt][2] )
		
		For nX := 1 To Len(aGlobal)
			If aGlobal[nX][3] == clEmp .And. aGlobal[nX][1] <= nNivel
				If CT060VerDup(nlQntCol, nX) .AND. aGlobal[nX][1] == (aLbx[oLbx:nAt][1]+1) 
					aAdd( aLbx, aGlobal[nX] )
					If aGlobal[nX, 1] == (nNivel-1)
						aLbx[Len(aLbx)][2] := .T.
					Else
						aLbx[Len(aLbx)][2] := .F.
					EndIf				
				EndIf
			EndIf
		Next nX
  		aSort(aLbx,,,{|aLx,aLy| aLx[nlOrd] < aLy[nlOrd]} )		 
	EndIf
	oLbx:AARRAY := aLbx
	oLbx:Refresh()

Return .T.
             
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao	 |CT060VerDupบAutor  ณMicrosiga          บ Data ณ  30/11/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica Duplicidade                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CT060VerDup(nlQntCol, nX)
           
	Local nlI		:= 1   
	Local nlInicio	:= 3
	Local nlComp	:= 0                     

	Local llOk		:= .F. 
	
	For nlI := nlInicio to nlQntCol 
		If aGlobal[nX][nlI] != &("cpGrupo"+AllTrim(Str(nlI)))
			If nlComp == (aGlobal[nX][1]-1)
		 		llOk := .T.
				Exit                   
	        EndIf
		Else
			nlComp++		
		EndIf           
	Next nlI    
                 
Return llOk 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao	 |CT060Tot   บAutor  ณMicrosiga          บ Data ณ  10/12/10   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSobre a Arvore e vai totalizando nos niveis superiores      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CT060Tot()  
    
	Local nlNiveis  := Len(apRet[2])
	Local alNiv2	:= {}
	Local alNiv3	:= {}
	Local alNiv4	:= {}
	Local alNiv5	:= {} 
	Local nlI		:= 0
	Local nlJ		:= 0	
   Local aGlClone := aClone(aGlobal)
   Local nPos     := 0

	aSort(aGlobal,,,{|x,y| x[1] > y[1]})
	
	For nlI := Len(aGlobal) to 1 Step -1
       if len(alltrim(aGlobal[nlI,10])) == 15
           nPos:= aScan(aGlClone, {|x| alltrim(x[10]) == substr(aGlobal[nlI,10],1,11)})
           if nPos > 0
              aGlClone[nPos,7]+= aGlobal[nlI,7]
              aGlClone[nPos,8]+= aGlobal[nlI,8]
              aGlClone[nPos,9]+= aGlobal[nlI,9]
           endif
       endif
   Next

   aGlobal:=  aClone(aGlClone)

	For nlI := Len(aGlobal) to 1 Step -1
       if len(alltrim(aGlobal[nlI,10])) == 11
           nPos:= aScan(aGlClone, {|x| alltrim(x[10]) == substr(aGlobal[nlI,10],1,8)})
           if nPos > 0
              aGlClone[nPos,7]+= aGlobal[nlI,7]
              aGlClone[nPos,8]+= aGlobal[nlI,8]
              aGlClone[nPos,9]+= aGlobal[nlI,9]
           endif
       endif
   Next

   aGlobal:=  aClone(aGlClone)

   For nlI := Len(aGlobal) to 1 Step -1
       if len(alltrim(aGlobal[nlI,10])) == 8
           nPos:= aScan(aGlClone, {|x| alltrim(x[10]) == substr(aGlobal[nlI,10],1,5)})
           if nPos > 0
              aGlClone[nPos,7]+= aGlobal[nlI,7]
              aGlClone[nPos,8]+= aGlobal[nlI,8]
              aGlClone[nPos,9]+= aGlobal[nlI,9]
           endif
       endif
   next

   aGlobal:=  aClone(aGlClone)
   
   For nlI := Len(aGlobal) to 1 Step -1
       if len(alltrim(aGlobal[nlI,10])) == 5
           nPos:= aScan(aGlClone, {|x| alltrim(x[10]) == substr(aGlobal[nlI,10],1,2)})
           if nPos > 0
               aGlClone[nPos,7]+= aGlobal[nlI,7]
               aGlClone[nPos,8]+= aGlobal[nlI,8]
               aGlClone[nPos,9]+= aGlobal[nlI,9]
           endif
       endif
   next

   aGlobal:=  aClone(aGlClone)

   aSort(aGlobal,,,{|x,y| x[3] < y[3]})

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ CT060VIS  บ Autor ณ ARNALDO R. JUNIOR  บ Data ณ  ---------- บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบUso       ณ VISUALIZACAO DOS MOVIMENTOS DOS SALDOS CONTABEIS            บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION CT060VIS() 

IF aLbx[oLbx:nAt][1] ==  nNivelMin-1
	CTBC010("")
ELSE
	HELP(" ",1,"CT060VIS",,"Movimentos somente podem ser visualizados a partir do ultimo nivel da แrvore",1,0)
ENDIF

RETURN
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ CT060EXCELบ Autor ณ ARNALDO R. JUNIOR  บ Data ณ  ---------- บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบUso       ณ EXPORTACAO DOS DADOS DA CONSULTA PARA EXCEL                 บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION CT060EXCEL() 

LOCAL aHeader := {}
LOCAL aItensExcel := {}

MsgRun(STR0033, STR0034, {|| CT060IXLS(@aHeader,@aItensExcel)})
MsgRun(STR0033, STR0035, {|| DlgToExcel({{"GETDADOS",STR0001,aHeader,aItensExcel}})}) 

RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ CT060IXLS บ Autor ณ ARNALDO R. JUNIOR  บ Data ณ  ---------- บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบUso       ณ CONVERSAO DO LISTBOX PARA ESTRUTURA DA DLGTOEXCEL           บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

STATIC FUNCTION CT060IXLS(aHeader,aItensExcel)

LOCAL aItem  		:= {}
LOCAL nLbX	 		:= 0
LOCAL nX			:= 0
LOCAL cField		:= ""
LOCAL nlI			:= 0

AADD(aHeader,{STR0026	,"N",18,2}) //Nivel
AADD(aHeader,{""		,"L",01,0}) //Ok -> (+)(-)
AADD(aHeader,{STR0011	,"C",04,0})	//"EMPRESA"

For nlI := 1 to Len(apRet[2])
	IF ALLTRIM(apRet[2][nlI]) == "PLANO DE CONTAS"
		cField := "CT1_CONTA"
	ELSEIF ALLTRIM(apRet[2][nlI]) == "CENTRO DE CUSTO"
		cField := "CTT_CUSTO"
	ELSEIF ALLTRIM(apRet[2][nlI]) == "ITEM CONTABIL"
		cField := "CTD_ITEM"
	ELSEIF ALLTRIM(apRet[2][nlI]) == "CLASSE DE VALOR"
		cField := "CTH_CLVL"
	ENDIF
	aAdd(aHeader,{apRet[2][nlI],"C",TAMSX3(cField)[1],0}) //ENTIDADES
Next nlI 
AADD(aHeader,{STR0012	,"N",18,2})	//"SALDO ANTERIOR"
AADD(aHeader,{STR0013	,"N",18,2})	//"MOVIMENTO"
AADD(aHeader,{STR0014	,"N",18,2})	//"SALDO ATUAL"
AADD(aHeader,{STR0027	,"C",02,0}) // ORDEM
AADD(aHeader,{""		,"C",01,0}) // COLUNA DE COMPATIBILIZACAO COM A EXPORTACAO
                     
FOR nLbX := 1 to Len(aLbx)

	aItem := Array(Len(aHeader))
	
	For nX := 1 to Len(aHeader)
		 IF nX == Len(aHeader)  // Coluna de compatibilizacao com a abertura no EXCEL
			 aItem[nX] := CHR(160)
		 ELSEIF aHeader[nX][2] == "L"
			 aItem[nX] := CHR(160)
		 ELSEIF aHeader[nX][2] == "C"
		 	aItem[nX] := CHR(160)+aLbx[nLbX][nX]
		 ELSE
		 	aItem[nX] := aLbx[nLbX][nX]
		 ENDIF
	Next nX 
	
	AADD(aItensExcel,aItem)
	aItem := {}

NEXT nLbX

RETURN

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCT060DTREE บ Autor ณ ARNALDO R. JUNIOR  บ Data ณ  ---------- บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบUso       ณ EXPANDE OU RECOLHE TODOS OS ITENS DA ARVORE                 บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

STATIC FUNCTION CT060DTREE(nOpc,lAllTree)

	Local nX		 := 0
	Local nY 	 	 := 0
	Local nSubTrai	 := 0
	Local nNivel     := aLbx[oLbx:nAt][1]
	Local cQuebra    := Len( AllTrim( aLbx[oLbx:nAt][3] ) )
	Local cGrupo 	 := AllTrim( SubStr( aLbx[oLbx:nAt][3], 1, cQuebra ) )
	Local clEmp		 := aLbx[oLbx:nAt][3]
	
	Local nlOrd		:= Len(apRet[2]) + 7
	
	Local nlI		:= 1
	Local nlQntCol	:= Len(aGlobal[1]) - 4
	Local nQtdNiveis:= Len(apRet[2])+1 // Quantidade de niveis: Grupo + Entidades
	
	For nlI := 3 to nlQntCol
		&("cpGrupo"+AllTrim(Str(nlI))) := aLbx[oLbx:nAt][nlI]	
	Next nlI
		
	IF nOpc == 2 // RECOLHER
		IF lAllTree
			nNivelGlb := 1
			aLbx := {}
			For nX := 1 To Len(aGlobal)
				If aGlobal[nX][1] == 1
					aAdd(aLbx, aGlobal[nX])
					aLbx[Len(aLbx)][2] := .F.
				EndIf
   			Next nX 
   			aSort(aLbx,,,{|aLx, aLy| aLx[nlOrd] <  aLy[nlOrd] })	
		ELSEIF nNivelGlb > 1      
			nNivelGlb--
			aLbx := {}
			For nX := 1 To Len(aGlobal)
				IF aGlobal[nX][1] <= nNivelGlb
					aAdd(aLbx, aGlobal[nX])
					aLbx[Len(aLbx)][2] := .F.
				ENDIF
  			Next nX 
   			aSort(aLbx,,,{|aLx, aLy| aLx[nlOrd] <  aLy[nlOrd] })	
		ENDIF
	ELSE // EXPANDIR
		IF lAllTree 
			nNivelGlb := nQtdNiveis
			aLbx := {}
			For nX := 1 To Len(aGlobal)
				aAdd(aLbx, aGlobal[nX])
				aLbx[Len(aLbx)][2] := .T.
  			Next nX 
   			aSort(aLbx,,,{|aLx, aLy| aLx[nlOrd] <  aLy[nlOrd] })	
		ELSEIF nNivelGlb < nQtdNiveis
			nNivelGlb++
			aLbx := {}
			For nX := 1 To Len(aGlobal)
				IF aGlobal[nX][1] <= nNivelGlb
					aAdd(aLbx, aGlobal[nX])
					aLbx[Len(aLbx)][2] := IIF(aGlobal[nX][1]<nNivelGlb .OR. aGlobal[nX][1]==nQtdNiveis,.T.,.F.)
				ENDIF
  			Next nX 
   			aSort(aLbx,,,{|aLx, aLy| aLx[nlOrd] <  aLy[nlOrd] })	
		ENDIF
	ENDIF
	oLbx:AARRAY := aLbx
	oLbx:Refresh()

RETURN .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณProgram   ณCtGerEnt  ณ Autor ณ Arnaldo Raymundo Junior        ณ Data ณ 25.08.01 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณGerar Arquivo Temporario para a consulda de saldos consolidados      |ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณ .T. / .F.                                                           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ 01-oMeter      = Controle da regua                                  ณฑฑ
ฑฑณ          ณ 02-oText       = Controle da regua                                  ณฑฑ
ฑฑณ          ณ 03-oDlg        = Janela                                             ณฑฑ
ฑฑณ          ณ 04-lEnd        = Controle da regua -> finalizar                     ณฑฑ
ฑฑณ          ณ 05-cArqTmp     = Arquivo temporario                                 ณฑฑ
ฑฑณ          ณ 06-dDataIni    = Data Inicial de Processamento                      ณฑฑ
ฑฑณ          ณ 07-dDataFim    = Data Final de Processamento                        ณฑฑ
ฑฑณ          ณ 08-cAlias      = Alias do Arquivo                                   ณฑฑ
ฑฑณ          ณ 09-cIdent      = Identificador do arquivo a ser processado          ณฑฑ
ฑฑณ          ณ 10-cContaIni   = Conta Inicial                                      ณฑฑ
ฑฑณ          ณ 11-cContaFim	= Conta Final                                        ณฑฑ
ฑฑณ          ณ 12-cCCIni      = Centro de Custo Inicial                            ณฑฑ
ฑฑณ          ณ 13-cCCFim      = Centro de Custo Final                              ณฑฑ
ฑฑณ          ณ 14-cItemIni    = Item Inicial                                       ณฑฑ
ฑฑณ          ณ 15-cItemFim    = Item Final                                         ณฑฑ
ฑฑณ          ณ 16-cClvlIni    = Classe de Valor Inicial                            ณฑฑ
ฑฑณ          ณ 17-cClvlFim    = Classe de Valor Final                              ณฑฑ
ฑฑณ          ณ 18-cMoeda      = Moeda	                                            ณฑฑ
ฑฑณ          ณ 19-cSaldos     = Tipos de Saldo a serem processados                 ณฑฑ
ฑฑณ          ณ 20-aSetOfBook  = Matriz de configuracao de livros                   ณฑฑ
ฑฑณ          ณ 21-cSegmento   = Indica qual o segmento sera filtrado               ณฑฑ
ฑฑณ          ณ 22-cSegIni     = Conteudo Inicial do segmento                       ณฑฑ
ฑฑณ          ณ 23-cSegFim     = Conteudo Final do segmento                         ณฑฑ
ฑฑณ          ณ 24-cFiltSegm   = Filtra por Segmento   		                       ณฑฑ
ฑฑณ          ณ 25-lNImpMov    = Se Imprime Entidade sem movimento                  ณฑฑ
ฑฑณ          ณ 26-lImpConta   = Se Imprime Conta                                   ณฑฑ
ฑฑณ          ณ 27-nGrupo      = Grupo                                              ณฑฑ
ฑฑณ          ณ 28-cHeader     = Identifica qual a Entidade Principal               ณฑฑ
ฑฑณ          ณ 29-lImpAntLP   = Se imprime lancamentos Lucros e Perdas             ณฑฑ
ฑฑณ          ณ 30-dDataLP     = Data da ultima Apuracao de Lucros e Perdas         ณฑฑ
ฑฑณ          ณ 31-nDivide     = Divide valores por (100,1000,1000000)              ณฑฑ
ฑฑณ          ณ 32-lVlrZerado  = Grava ou nao valores zerados no arq temporario     ณฑฑ
ฑฑณ          ณ 33-cFiltroEnt  = Entidade Gerencial que servira de filtro dentro    ณฑฑ
ฑฑณ          ณ                  de outra Entidade Gerencial. Ex.: Centro de Custo  ณฑฑ
ฑฑณ          ณ                  sendo filtrado por Item Contabil (CTH)             ณฑฑ
ฑฑณ          ณ 34-cCodFilEnt  = Codigo da Entidade Gerencial utilizada como filtro ณฑฑ
ฑฑณ          ณ 35-cSegmentoG  = Filtra por Segmento Gerencial (CC/Item ou ClVl)    ณฑฑ
ฑฑณ          ณ 36-cSegIniG    = Segmento Gerencial Inicial                         ณฑฑ
ฑฑณ          ณ 37-cSegFimG    = Segmento Gerencial Final                           ณฑฑ
ฑฑณ          ณ 38-cFiltSegmG  = Segmento Gerencial Contido em                      ณฑฑ
ฑฑณ          ณ 39-lUsGaap     = Se e Balancete de Conversao de moeda               ณฑฑ
ฑฑณ          ณ 40-cMoedConv   = Moeda para a qual buscara o criterio de conversao  ณฑฑ
ฑฑณ          ณ                  no Pl.Contas                                       ณฑฑ
ฑฑณ          ณ 41-cConsCrit   = Criterio de conversao utilizado: 1-Diario, 2-Medio,ณฑฑ
ฑฑณ          ณ                  3-Mensal, 4-Informada, 5-Plano de Contas           ณฑฑ
ฑฑณ          ณ 42-dDataConv   = Data de Conversao                                  ณฑฑ
ฑฑณ          ณ 43-nTaxaConv   = Taxa de Conversao                                  ณฑฑ
ฑฑณ          ณ 44-aGeren      = Matriz que armazena os compositores do Pl. Ger.    ณฑฑ
ฑฑณ          ณ 			        para efetuar o filtro de relatorio.                ณฑฑ
ฑฑณ          ณ 45-lImpMov     = Nao utilizado                                      ณฑฑ
ฑฑณ          ณ 46-lImpSint    = Se atualiza sinteticas                             ณฑฑ
ฑฑณ          ณ 47-cFilUSU     = Filtro informado pelo usuario                      ณฑฑ
ฑฑณ          ณ 48-lRecDesp0   = Se imprime saldo anterior do periodo anterior      ณฑฑ
ฑฑณ          ณ                  zerado                                             ณฑฑ
ฑฑณ          ณ 49-cRecDesp    = Grupo de receitas e despesas                       ณฑฑ
ฑฑณ          ณ 50-dDtZeraRD   = Data de zeramento de receitas e despesas           ณฑฑ
ฑฑณ          ณ 51-lImp3Ent    = Se e Balancete C.Custo / Conta / Item              ณฑฑ
ฑฑณ          ณ 52-lImp4Ent    = Se e Balancete por CC x Cta x Item x Cl.Valor      ณฑฑ
ฑฑณ          ณ 53-lImpEntGer  = Se e Balancete de Entidade (C.Custo/Item/Cl.Vlr    ณฑฑ
ฑฑณ          ณ                  por Entid. Gerencial)                              ณฑฑ
ฑฑณ          ณ 54-lFiltraCC   = Se considera o filtro das perguntas para C.Custo   ณฑฑ
ฑฑณ          ณ 55-lFiltraIt   = Se considera o filtro das perguntas para Item      ณฑฑ
ฑฑณ          ณ 56-lFiltraCV   = Se considera o filtro das perguntas para Cl.Valor  ณฑฑ
ฑฑณ          ณ 57-cMoedaDsc   = Codigo da moeda para descricao das entidades       ณฑฑ
ฑฑณ          ณ 58-lMovPeriodo = Se imprime movimento do periodo anterior           ณฑฑ
ฑฑณ          ณ 59-aSelFil     = Array de filiais                                   ณฑฑ
ฑฑณ          ณ 60-dDtCorte    = Data de Corte para calculo do saldo anterior       ณฑฑ
ฑฑณ          ณ 61-lPlGerSint  = Imprime visao gerencial sintetica? Padrao .F.      ณฑฑ
ฑฑณ          ณ 62-lConsSaldo  = Consolida saldo ? Padrao .F.                       ณฑฑ
ฑฑณ          ณ 63-lCompEnt    = Consolida saldo entre entidades? Padrao .F.        ณฑฑ
ฑฑณ          ณ 64-cArqAux     = Arquivo auxiliar permitindo a recursividade        ณฑฑ
ฑฑณ          ณ 65-lUsaNmVis   = Usa nome da visao gerencial ? Padrao .F.           ณฑฑ
ฑฑณ          ณ 66-cNomeVis    = Nome da visao gerencial (retorno, passar por ref.) ณฑฑ
ฑฑณ          ณ 67-lCttSint    = Indica se imprime ou nใo C.Custo Sint้ticos	     ณฑฑ
ฑฑณ          ณ 68-lTodasFil   = SE IMPRIME PARA TODAS AS FILIAIS (FACILITADOR)     ณฑฑ
ฑฑณ          ณ 69-cQuadroCTB  = CODIGO DO QUADRO CONTABIL                          ณฑฑ
ฑฑณ          ณ 70-aEntidades  = Array com as entidades de inicio e fim   	        ณฑฑ
ฑฑณ          ณ            Ex. {'Cta Ent. 05 Inicio','Cta. Ent. 05 Final'}  	     ณฑฑ
ฑฑณ          ณ 71-cCodEntidade= Codigo da Entidade                      	        ณฑฑ
ฑฑณ          ณ 72-nQtdNiveis  = Quantidade de niveis de entidades       	        ณฑฑ
ฑฑณ          ณ 73-cOrdNiveis  = Ordenacao das entidades                 	        ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function CTGerEnt(	oMeter,oText,oDlg,lEnd,cArqtmp,dDataIni,dDataFim,cAlias,cIdent,cContaIni,cContaFim,;
					cCCIni,cCCFim,cItemIni,cItemFim,cClvlIni,cClVlFim,cMoeda,cSaldos,aSetOfBook,cSegmento,;
					cSegIni,cSegFim,cFiltSegm,lNImpMov,lImpConta,nGrupo,cHeader,lImpAntLP,dDataLP,;
					nDivide,lVlrZerado,cFiltroEnt,cCodFilEnt,cSegmentoG,cSegIniG,cSegFimG,cFiltSegmG,;
					lUsGaap,cMoedConv,cConsCrit,dDataConv,nTaxaConv,aGeren,lImpMov,lImpSint,cFilUSU,lRecDesp0,;
					cRecDesp,dDtZeraRD,lImp3Ent,lImp4Ent,lImpEntGer,lFiltraCC,lFiltraIt,lFiltraCV,cMoedaDsc,;
					lMovPeriodo,aSelFil,dDtCorte,lPlGerSint,lConsSaldo,lCompEnt,cArqAux,lUsaNmVis,cNomeVis,lCttSint,;
					lTodasFil,cQuadroCTB,aEntidades,cCodEntidade,nQtdNiveis,cOrdNiveis)

Local aTamConta		:= TAMSX3("CT1_CONTA")
Local aTamCtaRes	:= TAMSX3("CT1_RES")
Local aTamCC        := TAMSX3("CTT_CUSTO")
Local aTamCCRes 	:= TAMSX3("CTT_RES")
Local aTamItem  	:= TAMSX3("CTD_ITEM")
Local aTamItRes 	:= TAMSX3("CTD_RES")    
Local aTamClVl  	:= TAMSX3("CTH_CLVL")
Local aTamCvRes 	:= TAMSX3("CTH_RES")
Local aTamVal		:= TAMSX3("CT2_VALOR")

Local aCtbMoeda		:= {}
Local aSaveArea 	:= GetArea()
Local aCampos
Local cChave
Local nTamCta 		:= Len(CriaVar("CT1->CT1_DESC"+cMoeda))
Local nTamItem		:= Len(CriaVar("CTD->CTD_DESC"+cMoeda))
Local nTamCC  		:= Len(CriaVar("CTT->CTT_DESC"+cMoeda))
Local nTamClVl		:= Len(CriaVar("CTH->CTH_DESC"+cMoeda))
Local nTamGrupo		:= Len(CriaVar("CT1->CT1_GRUPO"))
Local nDecimais		:= 0
Local cCodigo		:= ""
Local cCodGer		:= ""
Local cEntidIni		:= ""
Local cEntidFim		:= ""           
Local cEntidIni1	:= ""
Local cEntidFim1	:= ""
Local cEntidIni2	:= ""
Local cEntidFim2	:= ""
Local cArqTmp1		:= ""
Local cMascaraG 	:= ""
Local lCusto		:= CtbMovSaldo("CTT")//Define se utiliza C.Custo
Local lItem 		:= CtbMovSaldo("CTD")//Define se utiliza Item
Local lClVl			:= CtbMovSaldo("CTH")//Define se utiliza Cl.Valor 
Local lAtSldBase	:= Iif(GetMV("MV_ATUSAL")== "S",.T.,.F.) 
Local lAtSldCmp		:= Iif(GetMV("MV_SLDCOMP")== "S",.T.,.F.)
Local nInicio		:= Val(cMoeda)
Local nFinal		:= Val(cMoeda)
Local nCampoLP		:= 0
Local cFilDe		:= xFilial(cAlias)
Local cFilAte		:= xFilial(cAlias), nOrdem := 1
Local cCodMasc		:= ""
Local cMensagem		:= OemToAnsi(STR0002)// O plano gerencial ainda nao esta disponivel nesse relatorio. 
Local nPos			:= 0
Local nCont			:= 0 
Local lTemQuery		:= .F.
Local nX
Local lCriaInd		:= .F.
Local nTamFilial 	:= IIf( lFWCodFil, FWGETTAMFILIAL, 2 ) 
Local lCT1EXDTFIM	:= CtbExDtFim("CT1")
Local lCTTEXDTFIM	:= CtbExDtFim("CTT")
Local lCTDEXDTFIM	:= CtbExDtFim("CTD")
Local lCTHEXDTFIM	:= CtbExDtFim("CTH")

Local nSlAntGap		:= 0	// Saldo Anterior
Local nSlAntGapD	:= 0	// Saldo anterior debito
Local nSlAntGapC	:= 0	// Saldo anterior credito	
Local nSlAtuGap		:= 0	// Saldo Atual           
Local nSlAtuGapD	:= 0	// Saldo Atual debito
Local nSlAtuGapC	:= 0	// Saldo Atual credito
Local nSlDebGap		:= 0	// Saldo Debito
Local nSlCrdGap		:= 0	// Saldo Credito

Local aEntidIni		:= {}
Local aEntidFim		:= {}

#IFDEF TOP
	Local aStruTmp		:= {}
	Local lTemQry		:= .F.
	Local nTrb			:= 0	                              
#ENDIF

Local nDigitos		:= 0
Local nMeter		:= 0
Local nPosG			:= 0
Local nDigitosG		:= 0 
Local aAreaAnt		:= Nil  

Local _lCtbIsCube	:= FindFunction( "CtbIsCube" ) .And. CtbIsCube()

//Variaveis para atualizar a regua desde as rotinas de geracao do arquivo temporario
Private oMeter1 		:= oMeter
Private oText1 		:= oText

DEFAULT lConsSaldo   := .F.
DEFAULT lPlGerSint   := .F.
DEFAULT cSegmentoG 	:= ""
DEFAULT lUsGaap		:=.F.
DEFAULT cMoedConv	:= ""
DEFAULT	cConsCrit	:= ""
DEFAULT dDataConv	:= CTOD("  /  /  ")
DEFAULT nTaxaConv	:= 0
DEFAULT lImpSint	:= .T.                                              
DEFAULT lImpMov		:= .T.
DEFAULT cSegmento	:= ""
DEFAULT cFilUsu		:= ".T."
DEFAULT lRecDesp0	:= .F.
DEFAULT cRecDesp 	:= ""                
DEFAULT dDtZeraRD	:= CTOD("  /  /  ")
DEFAULT lImp3Ent	:= .F.
DEFAULT lImp4Ent	:= .F.
DEFAULT lImpEntGer	:= .F.
DEFAULT lImpConta	:= .T.
DEFAULT lFiltraCC	:= .F.
DEFAULT lFiltraIt	:= .F.
DEFAULT lFiltraCV	:= .F.
DEFAULT cMoedaDsc	:= '01'
DEFAULT lMovPeriodo := .F.
DEFAULT aSelFil 	:= {}
DEFAULT dDtCorte 	:= CTOD("  /  /  ")
DEFAULT lCompEnt	:= .F.
DEFAULT cArqAux		:= "cArqTmp"
DEFAULT cArqTmp 	:= Nil
DEFAULT lUsaNmVis	:= .F. 
DEFAULT lCttSint	:= .F.
DEFAULT cQuadroCTB:= ""
DEFAULT lTodasFil   := .F.
DEFAULT aEntidades  := {}
DEFAULT cCodEntidade:= ""
DEFAULT nQtdNiveis  := 0
DEFAULT cOrdNiveis  := ""

__aTmpTCFil	:=	{}

If lRecDesp0 .And. ( Empty(cRecDesp) .Or. Empty(dDtZeraRD) )
	lRecDesp0 := .F.
EndIf

If FindFunction( "IsCtbJob" ) .And. IsCtbJob()
	DbSelectArea("CVO")
	CTBJobsStart()
	CheckCVO()
Endif

cIdent		:=	Iif(cIdent == Nil,'',cIdent)
nGrupo		:=	Iif(nGrupo == Nil,2,nGrupo)                                                 
cHeader		:= Iif(cHeader == Nil,'',cHeader)
cFiltroEnt	:= Iif(cFiltroEnt == Nil,"",cFiltroEnt)
cCodFilEnt	:= Iif(cCodFilEnt == Nil,"",cCodFilEnt)
Private nMin			:= 0
Private nMax			:= 0 

// Retorna Decimais
aCtbMoeda := CTbMoeda(cMoeda)
nDecimais := aCtbMoeda[5]
dMinData := CTOD("")

aCampos := { { "CONTA"		, "C", aTamConta[1], 0 },;  			// Codigo da Conta
			 { "SUPERIOR"	, "C", aTamConta[1], 0 },;				// Conta Superior
	 		 { "NORMAL"		, "C", 01			, 0 },;				// Situacao
			 { "CTARES"		, "C", aTamCtaRes[1], 0 },;  			// Codigo Reduzido da Conta
			 { "DESCCTA"	, "C", nTamCta		, 0 },;  			// Descricao da Conta        
			 { "CUSTO"		, "C", aTamCC[1]	, 0 },; 	 		// Codigo do Centro de Custo
			 { "CCRES"		, "C", aTamCCRes[1], 0 },;  			// Codigo Reduzido do Centro de Custo
			 { "DESCCC" 	, "C", nTamCC		, 0 },;  			// Descricao do Centro de Custo
	         { "ITEM"		, "C", aTamItem[1]	, 0 },; 	 		// Codigo do Item          
			 { "ITEMRES" 	, "C", aTamItRes[1], 0 },;  			// Codigo Reduzido do Item
			 { "DESCITEM" 	, "C", nTamItem		, 0 },;  			// Descricao do Item
             { "CLVL"		, "C", aTamClVl[1]	, 0 },; 	 		// Codigo da Classe de Valor
    	         { "CLVLRES"	, "C", aTamCVRes[1], 0 },; 		 	// Cod. Red. Classe de Valor
			 { "DESCCLVL"   , "C", nTamClVl		, 0 },;  			// Descricao da Classe de Valor
			 { "SALDOANT"	, "N", aTamVal[1]+2	, nDecimais},; 		// Saldo Anterior
   		 	 { "SALDOANTDB"	, "N", aTamVal[1]+2	, nDecimais},; 		// Saldo Anterior Debito
 				 { "SALDOANTCR"	, "N", aTamVal[1]+2	, nDecimais},; 		// Saldo Anterior Credito
			 { "SALDODEB"	, "N", aTamVal[1]+2	, nDecimais },;  	// Debito
			 { "SALDOCRD"	, "N", aTamVal[1]+2	, nDecimais },;  	// Credito
			 { "SALDOATU"	, "N", aTamVal[1]+1	, nDecimais },;  	// Saldo Atual               
			 { "SALDOATUDB"	, "N", aTamVal[1]+2	, nDecimais },;  	// Saldo Atual Debito
			 { "SALDOATUCR"	, "N", aTamVal[1]+2	, nDecimais },;  	// Saldo Atual Credito
			 { "MOVIMENTO"	, "N", aTamVal[1]+2	, nDecimais },;  	// Movimento do Periodo
			 { "TIPOCONTA"	, "C", 01			, 0 },;				// Conta Analitica / Sintetica           
 				 { "TIPOCC"  	, "C", 01			, 0 },;				// Centro de Custo Analitico / Sintetico
 			 { "TIPOITEM"	, "C", 01			, 0 },;				// Item Analitica / Sintetica			 
 				 { "TIPOCLVL"	, "C", 01			, 0 },;				// Classe de Valor Analitica / Sintetica			 
 			 { "CCSUP"		, "C", aTamCC[1]	, 0 },;				// Codigo do Centro de Custo Superior
			 { "ITSUP"		, "C", aTamItem[1]	, 0 },;				// Codigo do Item Superior
 			 { "CLSUP"	    , "C", aTamClVl[1] , 0 },;				// Codigo da Classe de Valor Superior
			 { "ORDEM"		, "C", 10			, 0 },;				// Ordem
			 { "GRUPO"		, "C", nTamGrupo	, 0 },;				// Grupo Contabil
		     { "IDENTIFI"	, "C", 01			, 0 },;			 
		     { "TOTVIS"		, "C", 01			, 0 },;			 
		     { "SLDENT"		, "C", 01			, 0 },;			 
		     { "FATSLD"		, "C", 01			, 0 },;			 
		     { "VISENT"		, "C", 01			, 0 },;			 
   			     { "ESTOUR" 	, "C", 01			, 0 },;			 	//Define se a conta esta estourada ou nao
			 { "NIVEL1"		, "L", 01			, 0 },; 
		 	 { "NATCTA"     , "C", 02           , 0 }}             //NATCTA -campo de natureza da conta para relatorio CTBR047					 
				                                                 	// Logico para identificar se 
																	// eh de nivel 1 -> usado como
   		                                                           // totalizador do relatorio]
	   		                                                           
If _lCtbIsCube	 
	aAreaAnt := GetArea() 
		DbSelectArea('CT0')
		DbSetOrder(1)
		If DbSeek( xFilial('CT0') + '05' )
			While CT0->(!Eof()) .And. CT0->CT0_FILIAL == xFilial('CT0') 
		   		                                                         
		      	AADD( aCampos,{ "CODENT"+CT0->CT0_ID	, "C", TamSx3(CT0->CT0_CPOCHV)[1]	, 0 } )
		      	AADD( aCampos,{ "DESCENT"+CT0->CT0_ID  	, "C", TamSx3(CT0->CT0_CPODSC)[1]	, 0 } )
		      	AADD( aCampos,{ "TIPOENT"+CT0->CT0_ID  	, "C", 01	, 0 } )    
		      	
				CT0->(DbSkip())			   		 	                                                        
			EndDo			   		                                                           
   		EndIf                                                           
	RestArea(aAreaAnt)	   		      
EndIf	   		                                                           

// Usado no mutacoes de patrimonio liquido inclui campo que alem da descricao da entidade
// Que esta no DESCCTA tem tambem a descricao da conta inicial CTS_CT1INI
If 	Type("lTRegCts") # "U" .And. ValType(lTRegCts) = "L" .And. lTRegCts
	Aadd(aCampos, { "DESCORIG"	, "C", nTamCta		, 0 } )	// Descricao da Origem do Valor
Endif

Aadd(aCampos, { "FILIAL"	, "C", nTamFilial, 0 } )	// Cria Filial do Sistema
If CTS->(FieldPos("CTS_COLUNA")) > 0
	Aadd(aCampos, { "COLUNA"   	, "N", 01			, 0 })
Endif
If 	Type("dSemestre") # "U" .And. ValType(dSemestre) = "D"
	Aadd(aCampos, { "SALDOSEM"	, "N", 17		, nDecimais }) 	// Saldo semestre
Endif

If Type("dPeriodo0") # "U" .And. ValType(dPeriodo0) = "D"
	Aadd(aCampos, { "SALDOPER"	, "N", 17		, nDecimais }) 	// Saldo Periodo determinado
	Aadd(aCampos, { "MOVIMPER"	, "N", 17		, nDecimais }) 	// Saldo Periodo determinado
Endif

If Type("lComNivel") # "U" .And. ValType(lComNivel) = "L"
	Aadd(aCampos, { "NIVEL"   	, "N", 01			, 0 })		// Nivel hieraquirco - Quanto maior mais analitico
Endif	

If ( cAlias = "CT7" .And. SuperGetMv("MV_CTASUP") = "S" )
	Aadd(aCampos, { "ORDEMPRN" 	, "N", 06			, 0 })		// Ordem para impressao
Endif

If lMovPeriodo
	Aadd(aCampos, { "MOVPERANT"		, "N" , 17			, nDecimais }) 	// Saldo Periodo Anterior
EndIf
     
///// TRATAMENTO PARA ATUALIZAวรO DE SALDO BASE
//Se os saldos basicos nao foram atualizados na dig. lancamentos
If !lAtSldBase
	dIniRep := ctod("")
  	If Need2Reproc(dDataFim,cMoeda,cSaldos,@dIniRep) 
		//Chama Rotina de Atualizacao de Saldos Basicos.
		oProcess := MsNewProcess():New({|lEnd|	CTBA190(.T.,dIniRep,dDataFim,cFilAnt,cFilAnt,cSaldos,.T.,cMoeda) },"","",.F.)
		oProcess:Activate()						
	EndIf
Endif	

Do Case
Case cAlias  == "CT7"            

	Do Case 
	
		Case nQtdNiveis  == 0 .OR. nQtdNiveis == 1
		
			cEntidIni	:= cContaIni
			cEntidFim	:= cContaFim
			cCodMasc	:= aSetOfBook[2]
			
			If !Empty(cOrdNiveis)
				cChave := cOrdNiveis
			ElseIf nGrupo == 2
				cChave := "CONTA"
			Else									// Indice por Grupo -> Totaliza por grupo
				cChave := "GRUPO+CONTA"
			EndIf
		
			#IFDEF TOP   
				If TcSrvType() != "AS/400"                     			
					//Se nao tiver plano gerencial. 
					If Empty(aSetOfBook[5])
						If cFilUsu == ".T."
							cFilUsu := ""
						EndIf
						CT7BlnQry(dDataIni,dDataFim,cAlias,cEntidIni,cEntidFim,cMoeda,;
									cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLp,dDataLP,cFilUsu,cMoedaDsc,aSelFil,dDtCorte,lTodasFil)
						If Empty(cFilUSU)
							cFILUSU := ".T."
						Endif						
						lTemQuery := .T.
					Endif
				EndIf
			#ENDIF
    
		Case nQtdNiveis  == 2 .AND. cHeader == "CT1"

			cEntidIni	:= cContaIni
			cEntidFim	:= cContaFim
			cCodMasc	:= aSetOfBook[2]
			
			If !Empty(cOrdNiveis)
				cChave := cOrdNiveis
			ElseIf nGrupo == 2
				cChave := "CONTA+CUSTO"
			Else									// Indice por Grupo -> Totaliza por grupo
				cChave := "GRUPO+CONTA+CUSTO"
			EndIf
		
			#IFDEF TOP   
				If TcSrvType() != "AS/400"                     			
					//Se nao tiver plano gerencial. 
					If Empty(aSetOfBook[5])
						If cFilUsu == ".T."
							cFilUsu := ""
						EndIf
						CT3BlnQryC(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cMoeda,;
								cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLp,dDataLP,cFilUSU,aSelFil)
						If Empty(cFilUSU)
							cFILUSU := ".T."
						Endif						
						lTemQuery := .T.
					Endif
				EndIf
			#ENDIF


		Case nQtdNiveis  == 3 .AND. cHeader == "CT1"

			cEntidIni	:= cContaIni
			cEntidFim	:= cContaFim
			cCodMasc	:= aSetOfBook[2]

			If !Empty(cOrdNiveis)
				cChave := cOrdNiveis
			ElseIf nGrupo == 2
				cChave := "CONTA+CUSTO+ITEM"
			Else									// Indice por Grupo -> Totaliza por grupo
				cChave := "GRUPO+CONTA+CUSTO+ITEM"
			EndIf
		
			#IFDEF TOP   
				If TcSrvType() != "AS/400"                     			
					//Se nao tiver plano gerencial. 
					If Empty(aSetOfBook[5])
						If cFilUsu == ".T."
							cFilUsu := ""
						EndIf
						CT4Bln3Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,cMoeda,;
								cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLp,dDataLP,cFilUSU,aSelFil,lTodasFil)
						If Empty(cFilUSU)
							cFILUSU := ".T."
						Endif						
						lTemQuery := .T.
					Endif
				EndIf
			#ENDIF

		Case nQtdNiveis  == 4 .AND. cHeader == "CT1"

			cEntidIni	:= cContaIni
			cEntidFim	:= cContaFim
			cCodMasc	:= aSetOfBook[2]

			If !Empty(cOrdNiveis)
				cChave := cOrdNiveis
			ElseIf nGrupo == 2
				cChave := "CONTA+CUSTO+ITEM+CLVL"
			Else									// Indice por Grupo -> Totaliza por grupo
				cChave := "GRUPO+CONTA+CUSTO+ITEM+CLVL"
			EndIf
		
			#IFDEF TOP   
				If TcSrvType() != "AS/400"                     			
					//Se nao tiver plano gerencial. 
					If Empty(aSetOfBook[5])
						If cFilUsu == ".T."
							cFilUsu := ""
						EndIf
						CTIBln4Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,;
								cClVlIni,cClVlFim,cMoeda,cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLp,dDataLP,aSelFil,lTodasFil)						
						If Empty(cFilUSU)
							cFILUSU := ".T."
						Endif						
						lTemQuery := .T.
					Endif
				EndIf
			#ENDIF

	EndCase

Case cAlias == 'CT3'    

	Do Case 
	
		Case nQtdNiveis  == 0 .OR. nQtdNiveis == 1
		
			cEntidIni	:= cCCIni
			cEntidFim	:= cCCFim
			cCodMasc	:= aSetOfBook[2]
			cMascaraG	:= aSetOfBook[6]
			
			If !Empty(cOrdNiveis)
				cChave := cOrdNiveis
			ElseIf nGrupo == 2
				cChave := "CONTA"
			Else									// Indice por Grupo -> Totaliza por grupo
				cChave := "GRUPO+CONTA"
			EndIf
		
			#IFDEF TOP   
				If TcSrvType() != "AS/400"                     			
					//Se nao tiver plano gerencial. 
					If Empty(aSetOfBook[5])
						If cFilUsu == ".T."
							cFilUsu := ""
						EndIf
						Ct3Bln1Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cMoeda,;
									cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLP,dDataLP,cFilUsu,;
									lRecDesp0,cRecDesp,dDtZeraRD,aSelFil,lTodasFil)	
						If Empty(cFilUSU)
							cFILUSU := ".T."
						Endif						
						lTemQuery := .T.
					Endif
				EndIf
			#ENDIF
    
		Case nQtdNiveis  == 2 /*.AND. cHeader == "CTT"*/

			cEntidIni	:= cCCIni
			cEntidFim	:= cCCFim
			cCodMasc	:= aSetOfBook[2]
			cMascaraG	:= aSetOfBook[6]
			
			If !Empty(cOrdNiveis)
				cChave := cOrdNiveis
			ElseIf nGrupo == 2
				cChave := "CUSTO+CONTA"
			Else									// Indice por Grupo -> Totaliza por grupo
				cChave := "GRUPO+CUSTO+CONTA"
			EndIf
		
			#IFDEF TOP   
				If TcSrvType() != "AS/400"                     			
					//Se nao tiver plano gerencial. 
					If Empty(aSetOfBook[5])
						If cFilUsu == ".T."
							cFilUsu := ""
						EndIf
						Ct3Bln1Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cMoeda,;
									cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLP,dDataLP,cFilUsu,;
									lRecDesp0,cRecDesp,dDtZeraRD,aSelFil,lTodasFil)
						If Empty(cFilUSU)
							cFILUSU := ".T."
						Endif						
						lTemQuery := .T.
					Endif
				EndIf
			#ENDIF

		Case nQtdNiveis  == 3 .AND. cHeader == "CTT"

			cEntidIni	:= cCCIni
			cEntidFim	:= cCCFim
			cCodMasc	:= aSetOfBook[2]
			cMascaraG	:= aSetOfBook[6]

			If !Empty(cOrdNiveis)
				cChave := cOrdNiveis
			ElseIf nGrupo == 2
				cChave := "CUSTO+CONTA+ITEM"
			Else									// Indice por Grupo -> Totaliza por grupo
				cChave := "GRUPO+CUSTO+CONTA+ITEM"
			EndIf
		
			#IFDEF TOP   
				If TcSrvType() != "AS/400"                     			
					//Se nao tiver plano gerencial. 
					If Empty(aSetOfBook[5])
						If cFilUsu == ".T."
							cFilUsu := ""
						EndIf
						CT4Bln3Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,cMoeda,;
								cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLp,dDataLP,cFilUSU,aSelFil,lTodasFil)
						If Empty(cFilUSU)
							cFILUSU := ".T."
						Endif						
						lTemQuery := .T.
					Endif
				EndIf
			#ENDIF

		Case nQtdNiveis  == 4 .AND. cHeader == "CTT"

			cEntidIni	:= cCCIni
			cEntidFim	:= cCCFim
			cCodMasc	:= aSetOfBook[2]
			cMascaraG	:= aSetOfBook[6]

			If !Empty(cOrdNiveis)
				cChave := cOrdNiveis
			ElseIf nGrupo == 2
				cChave := "CUSTO+CONTA+ITEM+CLVL"
			Else									// Indice por Grupo -> Totaliza por grupo
				cChave := "GRUPO+CUSTO+CONTA+ITEM+CLVL"
			EndIf
		
			#IFDEF TOP   
				If TcSrvType() != "AS/400"                     			
					//Se nao tiver plano gerencial. 
					If Empty(aSetOfBook[5])
						If cFilUsu == ".T."
							cFilUsu := ""
						EndIf
						CTIBln4Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,;
								cClVlIni,cClVlFim,cMoeda,cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLp,dDataLP,aSelFil,lTodasFil)						
						If Empty(cFilUSU)
							cFILUSU := ".T."
						Endif						
						lTemQuery := .T.
					Endif
				EndIf
			#ENDIF

	EndCase

Case cAlias == 'CT4'

	Do Case 
	
		Case nQtdNiveis  == 0 .OR. nQtdNiveis == 1
		
			cEntidIni	:= cItemIni
			cEntidFim	:= cItemFim
			cCodMasc	:= aSetOfBook[2]
			cMascaraG	:= aSetOfBook[6]
						
			If !Empty(cOrdNiveis)
				cChave := cOrdNiveis
			ElseIf nGrupo == 2
				cChave := "ITEM"
			Else									// Indice por Grupo -> Totaliza por grupo
				cChave := "GRUPO+ITEM"
			EndIf
		
			#IFDEF TOP   
				If TcSrvType() != "AS/400"                     			
					//Se nao tiver plano gerencial. 
					If Empty(aSetOfBook[5])
						If cFilUsu == ".T."
							cFilUsu := ""
						EndIf
						Ct4Bln1Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,;
									cMoeda,cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLP,dDataLP,cFilUsu,;
									lRecDesp0,cRecDesp,dDtZeraRD,aSelFil,lTodasFil)	
						If Empty(cFilUSU)
							cFILUSU := ".T."
						Endif						
						lTemQuery := .T.
					Endif
				EndIf
			#ENDIF
    
		Case nQtdNiveis  == 2 .AND. cHeader == "CTD"

			cEntidIni	:= cItemIni
			cEntidFim	:= cItemFim
			cCodMasc	:= aSetOfBook[2]
			cMascaraG	:= aSetOfBook[6]
			
			If !Empty(cOrdNiveis)
				cChave := cOrdNiveis
			ElseIf nGrupo == 2
				cChave := "ITEM+CONTA"
			Else									// Indice por Grupo -> Totaliza por grupo
				cChave := "GRUPO+ITEM+CONTA"
			EndIf
		
			#IFDEF TOP   
				If TcSrvType() != "AS/400"                     			
					//Se nao tiver plano gerencial. 
					If Empty(aSetOfBook[5])
						If cFilUsu == ".T."
							cFilUsu := ""
						EndIf
						Ct4Bln1Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,;
									cMoeda,cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLP,dDataLP,cFilUsu,;
									lRecDesp0,cRecDesp,dDtZeraRD,aSelFil,lTodasFil)	
						If Empty(cFilUSU)
							cFILUSU := ".T."
						Endif						
						lTemQuery := .T.
					Endif
				EndIf
			#ENDIF


		Case nQtdNiveis  == 3 /*.AND. cHeader == "CTD"*/

			cEntidIni	:= cItemIni
			cEntidFim	:= cItemFim
			cCodMasc	:= aSetOfBook[2]
			cMascaraG	:= aSetOfBook[6]

			If !Empty(cOrdNiveis)
				cChave := cOrdNiveis
			ElseIf nGrupo == 2
				cChave := "ITEM+CONTA+CUSTO"
			Else									// Indice por Grupo -> Totaliza por grupo
				cChave := "GRUPO+ITEM+CONTA+CUSTO"
			EndIf
		
			#IFDEF TOP   
				If TcSrvType() != "AS/400"                     			
					//Se nao tiver plano gerencial. 
					If Empty(aSetOfBook[5])
						If cFilUsu == ".T."
							cFilUsu := ""
						EndIf
						CT4Bln3Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,cMoeda,;
								cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLp,dDataLP,cFilUSU,aSelFil,lTodasFil)
						If Empty(cFilUSU)
							cFILUSU := ".T."
						Endif						
						lTemQuery := .T.
					Endif
				EndIf
			#ENDIF

		Case nQtdNiveis  == 4 .AND. cHeader == "CTD"

			cEntidIni	:= cItemIni
			cEntidFim	:= cItemFim
			cCodMasc	:= aSetOfBook[2]
			cMascaraG	:= aSetOfBook[6]

			If !Empty(cOrdNiveis)
				cChave := cOrdNiveis
			ElseIf nGrupo == 2
				cChave := "ITEM+CONTA+CUSTO+CLVL"
			Else									// Indice por Grupo -> Totaliza por grupo
				cChave := "GRUPO+ITEM+CONTA+CUSTO+CLVL"
			EndIf
		
			#IFDEF TOP   
				If TcSrvType() != "AS/400"                     			
					//Se nao tiver plano gerencial. 
					If Empty(aSetOfBook[5])
						If cFilUsu == ".T."
							cFilUsu := ""
						EndIf
						CTIBln4Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,;
								cClVlIni,cClVlFim,cMoeda,cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLp,dDataLP,aSelFil,lTodasFil)						
						If Empty(cFilUSU)
							cFILUSU := ".T."
						Endif						
						lTemQuery := .T.
					Endif
				EndIf
			#ENDIF

	EndCase
	
Case cAlias == 'CTI'     

	Do Case 
	
		Case nQtdNiveis  == 0 .OR. nQtdNiveis == 1
		
			cEntidIni	:= cClVlIni
			cEntidFim	:= cClVlFim
			cCodMasc	:= aSetOfBook[2]
			cMascaraG	:= aSetOfBook[6]
			
			If !Empty(cOrdNiveis)
				cChave := cOrdNiveis
			ElseIf nGrupo == 2
				cChave := "CLVL"
			Else									// Indice por Grupo -> Totaliza por grupo
				cChave := "GRUPO+CLVL"
			EndIf
		
			#IFDEF TOP   
				If TcSrvType() != "AS/400"                     			
					//Se nao tiver plano gerencial. 
					If Empty(aSetOfBook[5])
						If cFilUsu == ".T."
							cFilUsu := ""
						EndIf
						CtIBln1Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,;
							cClVlIni,cClVlFim,cMoeda,cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLP,dDataLP,cFilUsu,;
							lRecDesp0,cRecDesp,dDtZeraRD,aSelFil,lTodasFil)						
						If Empty(cFilUSU)
							cFILUSU := ".T."
						Endif						
						lTemQuery := .T.
					Endif
				EndIf
			#ENDIF
    
		Case nQtdNiveis  == 2 .AND. cHeader == "CTH"

			cEntidIni	:= cClVlIni
			cEntidFim	:= cClVlFim
			cCodMasc	:= aSetOfBook[2]
			cMascaraG	:= aSetOfBook[6]
			
			If !Empty(cOrdNiveis)
				cChave := cOrdNiveis
			ElseIf nGrupo == 2
				cChave := "CLVL+CONTA"
			Else									// Indice por Grupo -> Totaliza por grupo
				cChave := "GRUPO+CLVL+CONTA"
			EndIf
		
			#IFDEF TOP   
				If TcSrvType() != "AS/400"                     			
					//Se nao tiver plano gerencial. 
					If Empty(aSetOfBook[5])
						If cFilUsu == ".T."
							cFilUsu := ""
						EndIf
						CtIBln1Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,;
							cClVlIni,cClVlFim,cMoeda,cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLP,dDataLP,cFilUsu,;
							lRecDesp0,cRecDesp,dDtZeraRD,aSelFil,lTodasFil)						
						If Empty(cFilUSU)
							cFILUSU := ".T."
						Endif						
						lTemQuery := .T.
					Endif
				EndIf
			#ENDIF


		Case nQtdNiveis  == 3 .AND. cHeader == "CTH"

			cEntidIni	:= cClVlIni
			cEntidFim	:= cClVlFim
			cCodMasc	:= aSetOfBook[2]
			cMascaraG	:= aSetOfBook[6]

			If !Empty(cOrdNiveis)
				cChave := cOrdNiveis
			ElseIf nGrupo == 2
				cChave := "CLVL+CONTA+CUSTO"
			Else									// Indice por Grupo -> Totaliza por grupo
				cChave := "GRUPO+CLVL+CONTA+CUSTO"
			EndIf
		
			#IFDEF TOP   
				If TcSrvType() != "AS/400"                     			
					//Se nao tiver plano gerencial. 
					If Empty(aSetOfBook[5])
						If cFilUsu == ".T."
							cFilUsu := ""
						EndIf
						CTIBln4Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,;
								cClVlIni,cClVlFim,cMoeda,cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLp,dDataLP,aSelFil,lTodasFil)						
						If Empty(cFilUSU)
							cFILUSU := ".T."
						Endif						
						lTemQuery := .T.
					Endif
				EndIf
			#ENDIF

		Case nQtdNiveis  == 4/* .AND. cHeader == "CTH"*/

			cEntidIni	:= cClVlIni
			cEntidFim	:= cClVlFim
			cCodMasc	:= aSetOfBook[2]
			cMascaraG	:= aSetOfBook[6]

			If !Empty(cOrdNiveis)
				cChave := cOrdNiveis
			ElseIf nGrupo == 2
				cChave := "CLVL+CONTA+CUSTO+ITEM"
			Else									// Indice por Grupo -> Totaliza por grupo
				cChave := "GRUPO+CLVL+CONTA+CUSTO+ITEM"
			EndIf
		
			#IFDEF TOP   
				If TcSrvType() != "AS/400"                     			
					//Se nao tiver plano gerencial. 
					If Empty(aSetOfBook[5])
						If cFilUsu == ".T."
							cFilUsu := ""
						EndIf
						CTIBln4Ent(dDataIni,dDataFim,cAlias,cContaIni,cContaFim,cCCIni,cCCFim,cItemIni,cItemFim,;
								cClVlIni,cClVlFim,cMoeda,cSaldos,aSetOfBook,lImpMov,lVlrZerado,lImpAntLp,dDataLP,aSelFil,lTodasFil)						
						If Empty(cFilUSU)
							cFILUSU := ".T."
						Endif						
						lTemQuery := .T.
					Endif
				EndIf
			#ENDIF

	EndCase

EndCase

If Empty( aCampos )
	ConOut("Erro na criacao da tabela temporaria")
	Return .F.
EndIf

cArqTmp := CriaTrab(aCampos, .T.)
dbUseArea( .T.,, cArqTmp, cArqAux, .F., .F. )
lCriaInd := .T.

DbSelectarea(cArqAux)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria Indice Temporario do Arquivo de Trabalho 1.             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lCriaInd
	cArqInd	:= CriaTrab(Nil, .F.)
	IndRegua(cArqAux,cArqInd,cChave,,,OemToAnsi(STR0001))  //"Selecionando Registros..."

	dbSelectArea(cArqAux)
	DbClearIndex()
	dbSetIndex(cArqInd+OrdBagExt())
Endif
#IFDEF TOP
	If FunName() <> "CTBR195" .or. (FunName() == "CTBR195" .and. !lImpAntLP)
		//// SE FOR DEFINIวรO TOP 
		If TcSrvType() != "AS/400" .and. lTemQuery .and. Select("TRBTMP") > 0 	/// E O ALIAS TRBTMP ESTIVER ABERTO (INDICANDO QUE A QUERY FOI EXECUTADA)							
			If !Empty(cSegmento)
				If Len(aSetOfBook) == 0 .or. Empty(aSetOfBook[1])
					Help("CTN_CODIGO")
					Return(cArqTmp)
				Endif
				dbSelectArea("CTM")
				dbSetOrder(1)
				If MsSeek(xFilial()+cCodMasc)
					While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == cCodMasc
						nPos += Val(CTM->CTM_DIGITO)
						If CTM->CTM_SEGMEN == strzero(val(cSegmento),2)
							nPos -= Val(CTM->CTM_DIGITO)
							nPos ++
							nDigitos := Val(CTM->CTM_DIGITO)      
							Exit
						EndIf	
						dbSkip()
					EndDo	
				Else
					Help("CTM_CODIGO")
					Return(cArqTmp)
				EndIf	
			EndIf	
			
			If cAlias == "CT3" .And. cHeader == "CTT" .And. !Empty(cMascaraG)
				If !Empty(cSegmentoG)
					dbSelectArea("CTM")
					dbSetOrder(1)
					If MsSeek(xFilial()+cMascaraG)
						While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == cMascaraG
							nPosG += Val(CTM->CTM_DIGITO)
							If CTM->CTM_SEGMEN == cSegmentoG
								nPosG -= Val(CTM->CTM_DIGITO)
								nPosG ++
								nDigitosG := Val(CTM->CTM_DIGITO)      
								Exit
							EndIf	
							dbSkip()
						EndDo	
					EndIf	
				EndIf		
			EndIf	
			
  			dbSelectArea("TRBTMP")
			aStruTMP := dbStruct()			/// OBTEM A ESTRUTURA DO TMP

			nCampoLP	 := Ascan(aStruTMP,{|x| x[1]=="SLDLPANTDB"})
			dbSelectArea("TRBTMP")
			If ValType(oMeter) == "O"				
				oMeter:SetTotal(TRBTMP->(RecCount()))
				oMeter:Set(0)
			EndIf

			dbGoTop()						/// POSICIONA NO 1บ REGISTRO DO TMP
			While TRBTMP->(!Eof())			/// REPLICA OS DADOS DA QUERY (TRBTMP) PARA P/ O TEMPORARIO EM DISCO
		
				//Se nao considera apuracao de L/P sera verificado na propria query
				dbSelectArea("TRBTMP")								
				If !lVlrZerado .And. lImpAntLP
					If TRBTMP->((SALDOANTDB - SLDLPANTDB) - (SALDOANTCR - SLDLPANTCR)) == 0 .And. ;
						TRBTMP->(SALDODEB-MOVLPDEB) == 0 .And. TRBTMP->(SALDOCRD-MOVLPCRD) == 0					
						dbSkip()
						Loop  				
					EndIf				
				ElseIf !lVlrZerado
					If TRBTMP->(SALDOANTDB - SALDOANTCR) == 0 .And. TRBTMP->SALDODEB == 0 .And. TRBTMP->SALDOCRD == 0
						dbSkip()
						Loop				
					EndIf								
				EndIf					

				//Verificacao da  Data Final de Existencia da Entidade somente se imprime saldo zerado 
				// e se realemten nao tiver saldo e movimento para a entidade. Caso tenha algum movimento
				//ou saldo devera imprimir.  												
				If lVlrZerado 
					If lImpAntLP 					
						If ((SALDOANTDB - SLDLPANTDB) == 0 .And. (SALDOANTCR - SLDLPANTCR) == 0 .And. ;
							(SALDODEB-MOVLPDEB) == 0 .And. (SALDOCRD-MOVLPCRD) == 0)
							//Se a data de existencia final  da entidade estiver preenchida e a data inicial do
							//relatorio for maior, nao ira imprimir a entidade. 
							If  cAlias $ "CT7/CT3/CT4/CTI" 
								If lCT1EXDTFIM .AND. type( 'TRBTMP->CT1DTEXSF' ) # 'U'
									IF !Empty(TRBTMP->CT1DTEXSF) .And. (dDataIni > TRBTMP->CT1DTEXSF)  
										dbSelectArea("TRBTMP")
										dbSkip()
										Loop													
									EndIf
								EndIf
							Endif
							
							If cAlias == "CT3" .Or. ( cAlias == "CTU" .And. cIdent == "CTT")  .Or. ( cAlias == "CTI" .And. lImp4Ent)
								If lCTTEXDTFIM .and. type( 'TRBTMP->CTTDTEXSF' ) # 'U'
									If !Empty(TRBTMP->CTTDTEXSF) .And. (dDataIni > TRBTMP->CTTDTEXSF)  
										dbSelectArea("TRBTMP")
										dbSkip()
										Loop													
									EndIf                     
								Endif
							EndIf                               
					
							If cAlias == "CT4" .Or. ( cAlias == "CTU" .And. cIdent == "CTD") .Or. ( cAlias == "CTI" .And. lImp4Ent)
								If lCTDEXDTFIM .AND. type( 'TRBTMP->CTDDTEXSF' ) # 'U'
									IF !Empty(TRBTMP->CTDDTEXSF) .And. (dDataIni > TRBTMP->CTDDTEXSF)  
										dbSelectArea("TRBTMP")
										dbSkip()
										Loop													
									EndIf
			                    EndIf                           
			      			Endif

							If cAlias == "CTI"	.Or. ( cAlias == "CTU" .And. cIdent == "CTH")
								If lCTHEXDTFIM .AND. type( 'TRBTMP->CTHDTEXSF' ) # 'U'
									If !Empty(TRBTMP->CTHDTEXSF) .And. (dDataIni > TRBTMP->CTHDTEXSF)  
										dbSelectArea("TRBTMP")
										dbSkip()
										Loop													
									Endif
								EndIf
							EndIf 										
						EndIf
					Else                            
						If (SALDOANTDB  == 0 .And. SALDOANTCR  == 0 .And. SALDODEB == 0 .And. SALDOCRD == 0) 
							If cAlias $ "CT7/CT3/CT4/CTI" .AND. type( 'TRBTMP->CT1DTEXSF' ) # 'U'
				 				If lCT1EXDTFIM .AND. !Empty(TRBTMP->CT1DTEXSF) .And. (dDataIni > TRBTMP->CT1DTEXSF)  
									dbSelectArea("TRBTMP")
									dbSkip()
									Loop													
								EndIf																								
							EndIf                                                               																
							
							If cAlias == "CT3" .Or. ( cAlias == "CTU" .And. cIdent == "CTT") .Or. ( cAlias == "CTI" .And. lImp4Ent)
								If lCTTEXDTFIM .AND. type( 'TRBTMP->CTTDTEXSF' ) # 'U'
									IF !Empty(TRBTMP->CTTDTEXSF) .And. (dDataIni > TRBTMP->CTTDTEXSF)  
										dbSelectArea("TRBTMP")
										dbSkip()
										Loop													
									Endif
								EndIf							
							EndIf														
						
							If cAlias == "CT4" .Or. ( cAlias == "CTU" .And. cIdent == "CTD")  .Or. ( cAlias == "CTI" .And. lImp4Ent)
					 			If lCTDEXDTFIM .AND. type( 'TRBTMP->CTDDTEXSF' ) # 'U'
					 				IF !Empty(TRBTMP->CTDDTEXSF) .And. (dDataIni > TRBTMP->CTDDTEXSF)  
										dbSelectArea("TRBTMP")
										dbSkip()
										Loop
									EndIf   
								Endif
		                    EndIf                           
		
							If cAlias == "CTI"	.Or. ( cAlias == "CTU" .And. cIdent == "CTH")
					 			If lCTHEXDTFIM .AND. type( 'TRBTMP->CTHDTEXSF' ) # 'U' 
					 				IF !Empty(TRBTMP->CTHDTEXSF) .And. (dDataIni > TRBTMP->CTHDTEXSF)  
										dbSelectArea("TRBTMP")
										dbSkip()
										Loop													
									EndIf
								Endif
							EndIf	                    								
						EndIf
					EndIf
				EndIf
			
				If lImpConta .Or. cAlias == "CT7"
					cCodigo	:= TRBTMP->CONTA
				Else
					If cAlias == "CT3"
						cCodigo	:= TRBTMP->CUSTO							
					ElseIf cAlias == "CT4"
						cCodigo	:= TRBTMP->ITEM							
					ElseIf cAlias == "CTI"
						cCodigo	:= TRBTMP->CLVL												
					EndIf
				EndIf
				If cAlias == "CT3" .And. cHeader == "CTT"
					cCodGer	:= TRBTMP->CUSTO						
				EndIf
			
				If !Empty(cSegmento)
					If Empty(cSegIni) .And. Empty(cSegFim) .And. !Empty(cFiltSegm)
						If  !(Substr(cCodigo,nPos,nDigitos) $ (cFiltSegm) ) 
							dbSkip()
							Loop
						EndIf	
					Else
						If Substr(cCodigo,nPos,nDigitos) < Alltrim(cSegIni) .Or. ;
							Substr(cCodigo,nPos,nDigitos) > Alltrim(cSegFim)
							dbSkip()
							Loop
						EndIf	
					Endif
				EndIf		

				//Caso faca filtragem por segmento gerencial,verifico se esta dentro 
				//da solicitacao feita pelo usuario. 
				If cAlias == "CT3" .And. cHeader == "CTT"
					If !Empty(cSegmentoG)
						If Empty(cSegIniG) .And. Empty(cSegFimG) .And. !Empty(cFiltSegmG)
							If  !(Substr(cCodGer,nPosG,nDigitosG) $ (cFiltSegmG) ) 
								dbSkip()
								Loop
							EndIf	
						Else
		 					If Substr(cCodGer,nPosG,nDigitosG) < Alltrim(cSegIniG) .Or. ;
								Substr(cCodGer,nPosG,nDigitosG) > Alltrim(cSegFimG)
								dbSkip()
								Loop
							EndIf	
						Endif
					EndIf						
				EndIf
									
				If &("TRBTMP->("+cFILUSU+")")				
					RecLock(cArqAux,.T.)   
					
					For nTRB := 1 to Len(aStruTMP)
						Field->&(aStruTMP[nTRB,1]) := TRBTMP->&(aStruTMP[nTRB,1])			
						If Subs(aStruTmp[nTRB][1],1,6) $ "SALDODEB/SALDOCRD/SALDOANTDB/SALDOANTCR/SLDLPANTCR/SLDLPANTDB/MOVLPDEB/MOVLPCRD" .And. nDivide > 0 
							Field->&(aStruTMP[nTRB,1])	:=((TRBTMP->&(aStruTMP[nTRB,1])))/ndivide                   
						EndIf										
					Next                    
					(cArqAux)->FILIAL	:= cFilAnt 
			
					If cAlias	== "CTU"            
						Do Case
						Case cIdent	== "CTT"
						    If Empty(TRBTMP->DESCCC)
								(cArqAux)->DESCCC		:= TRBTMP->DESCCC01
						    EndIf						    
						Case cIdent == "CTD"
							If Empty(TRBTMP->DESCITEM)
								(cArqAux)->DESCITEM	:= TRBTMP->DESCIT01							
							EndIf						
						Case cIdent == "CTH"
							If Empty(TRBTMP->DESCCLVL)							
								(cArqAux)->DESCCLVL	:= TRBTMP->DESCCV01							
							EndIf						
						EndCase					
					Else
						If lImpConta .or. cAlias == "CT7"
							If Empty(TRBTMP->DESCCTA) .AND. Valtype( TRBTMP->DESCCTA01 ) # "U"
								(cArqAux)->DESCCTA	:= TRBTMP->DESCCTA01
							EndIf
						EndIf
			             
						If cAlias == "CT4"            
							If !lImp3Ent 
								If cMoeda <> '01' .And. Empty(TRBTMP->DESCITEM)
									(cArqAux)->DESCITEM	:= TRBTMP->DESCIT01
								EndIf    
							EndIf    
								
							If lImp3Ent	//Balancete CC / Conta / Item								             
								If Empty(TRBTMP->DESCCC)
									(cArqAux)->DESCCC	:= TRBTMP->DESCCC01
								EndIf        								
								
								If TRBTMP->ALIAS == 'CT4'
									If Empty(TRBTMP->DESCITEM)
										(cArqAux)->DESCITEM	:= TRBTMP->DESCIT01																			
								    EndIf
								EndIf
							EndIf
						EndIf
						
						If cAlias == "CTI" .And. lImp4Ent
							If !Empty(CLVL)
								If Empty(TRBTMP->DESCCLVL)							
									(cArqAux)->DESCCLVL	:= TRBTMP->DESCCV01							
								EndIf						
							EndiF
							
						    If !Empty(ITEM)
								If Empty(TRBTMP->DESCITEM)
									(cArqAux)->DESCITEM	:= TRBTMP->DESCIT01
								EndIf
							Endif
							                           
							If !Empty(CUSTO)
							    If Empty(TRBTMP->DESCCC)
									(cArqAux)->DESCCC		:= TRBTMP->DESCCC01													    
							    EndIf						    
							EndIf					
						EndIf
					EndIf
					
					If Empty( dDtCorte )
						If nCampoLP > 0 
							(cArqAux)->SALDOANTDB	:= SALDOANTDB - SLDLPANTDB
							(cArqAux)->SALDOANTCR	:= SALDOANTCR - SLDLPANTCR
							(cArqAux)->SALDODEB	:= SALDODEB - MOVLPDEB
							(cArqAux)->SALDOCRD	:= SALDOCRD - MOVLPCRD
						EndIf					
				 		
				 		(cArqAux)->SALDOANT	:= SALDOANTCR - SALDOANTDB
						(cArqAux)->SALDOATUDB	:= SALDOANTDB + SALDODEB
						(cArqAux)->SALDOATUCR	:= SALDOANTCR + SALDOCRD 				 	
						(cArqAux)->SALDOATU	:= SALDOATUCR - SALDOATUDB			
						(cArqAux)->MOVIMENTO	:= SALDOCRD   - SALDODEB			
					Else 
						nSaldoCrt := 0

						If lImpAntLP .And. nCampoLP > 0  
							IF Type( "(cArqAux)->SLLPATCTDB" ) # "U" .AND.Type( "(cArqAux)->SLLPATCTCR" ) # "U" 
								nSaldoCrt := ((cArqAux)->SLLPATCTDB - (cArqAux)->SLLPATCTCR)
							Endif

							(cArqAux)->SALDOANTDB	:= (SALDOANTDB - SLDLPANTDB ) + iif( nSaldoCrt > 0 , Abs( nSaldoCrt ) , 0 ) 
							(cArqAux)->SALDOANTCR	:= (SALDOANTCR - SLDLPANTCR ) + iif( nSaldoCrt < 0 , Abs( nSaldoCrt ) , 0 ) 
							(cArqAux)->SALDODEB	:= SALDODEB - MOVLPDEB
							(cArqAux)->SALDOCRD	:= SALDOCRD - MOVLPCRD
						Else
							IF Type( "(cArqAux)->SLDANTCTDB" ) # "U" .AND.Type( "(cArqAux)->SLDANTCTCR" ) # "U" 
								nSaldoCrt := ((cArqAux)->SLDANTCTDB - (cArqAux)->SLDANTCTCR)
							Endif

							(cArqAux)->SALDOANTDB	:= SALDOANTDB + iif( nSaldoCrt > 0 , Abs( nSaldoCrt ) , 0 ) 
							(cArqAux)->SALDOANTCR	:= SALDOANTCR + iif( nSaldoCrt < 0 , Abs( nSaldoCrt ) , 0 ) 
						EndIf					
				 		
				 		(cArqAux)->SALDOANT	:= SALDOANTCR - SALDOANTDB
						(cArqAux)->SALDOATUDB	:= SALDOANTDB + SALDODEB
						(cArqAux)->SALDOATUCR	:= SALDOANTCR + SALDOCRD 				 	
						(cArqAux)->SALDOATU	:= SALDOATUCR - SALDOATUDB			
						(cArqAux)->MOVIMENTO	:= SALDOCRD   - SALDODEB			    
					
					Endif
					
					
				    //Se imprime saldo anterior do periodo anterior zerado, verificar o saldo atual da data de zeramento.                
					If ( lImpConta .Or. cAlias == "CT7") .And. lRecDesp0 .And. Subs(TRBTMP->CONTA,1,1) $ cRecDesp		
					
						If cAlias == "CT7" .Or. ( cAlias == "CT3" .And. cHeader == "CT1" )
							aSldRecDes	:= SaldoCT7Fil(TRBTMP->CONTA,dDtZeraRD,cMoeda,cSaldos,'CTBXFUN',.F.,nil,aSelFil,nil,lTodasFil)		
						ElseIf cAlias == "CT3" .And. cHeader == "CTT"
							aSldRecDes	:= SaldoCT3Fil(TRBTMP->CONTA,TRBTMP->CUSTO,dDtZeraRD,cMoeda,cSaldos,'CTBXFUN',.F.,Nil,aSelFil,lTodasFil)									
						ElseIf cAlias == "CT4" .And. cHeader == "CTD"
							cCusIni		:= ""
							cCusFim		:= Repl("Z",aTamCC[1])
							aSldRecDes	:= SaldTotCT4(TRBTMP->ITEM,TRBTMP->ITEM,cCusIni,cCusFim,TRBTMP->CONTA,TRBTMP->CONTA,dDtZeraRD,cMoeda,cSaldos,aSelFil,,,,,,,,lTodasFil)
						Elseif cAlias == "CTI" .And. cHeader == "CTH"
							cCusIni		:= ""
							cCusFim		:= Repl("Z",aTamCC[1])
							
							cItIni  	:= ""
							cItFim   	:= Repl("z",aTamItem[1])
					
							aSldRecDes := SaldTotCTI(TRBTMP->CLVL,TRBTMP->CLVL,cItIni,cItFim,cCusIni,cCusFim,;
							TRBTMP->CONTA,TRBTMP->CONTA,dDtZeraRD,cMoeda,cSaldos,aSelFil,,,,,,,,lTodasFil)
						EndIf                        

						If nDivide > 1
							For nCont := 1 To Len(aSldRecDes)
								aSldRecDes[nCont] := Round(NoRound((aSldRecDes[nCont]/nDivide),3),2)
							Next nCont		
						EndIf								

						nSldRDAtuD	:=	aSldRecDes[4] 
						nSldRDAtuC	:=	aSldRecDes[5]
						nSldAtuRD	:= nSldRDAtuC - nSldRDAtuD			
                                                
						(cArqAux)->SALDOANT		-= nSldAtuRD
						(cArqAux)->SALDOANTDB	-= nSldRDAtuD
						(cArqAux)->SALDOANTCR	-= nSldRDAtuC 	
						(cArqAux)->SALDOATU		-= nSldAtuRD
						(cArqAux)->SALDOATUDB	-= nSldRDAtuD
						(cArqAux)->SALDOATUCR	-= nSldRdAtuC			
					EndIf                        

					IF (cArqAux)->( FieldPos( "NATCTA" ) ) > 0
						(cArqAux)->NATCTA := NATCTA   // Faz retorno do campo CT1_NATCTA
					Endif

					(cArqAux)->(MsUnlock())
				EndIf					
				TRBTMP->(dbSkip())     
				If ValType(oMeter) == "O"					
					nMeter++
			    	oMeter:Set(nMeter)				
			  	EndIf
			Enddo

			dbSelectArea("TRBTMP")
			dbCloseArea()					/// FECHA O TRBTMP (RETORNADO DA QUERY)
			lTemQry := .T.
		Endif
	EndIf
#ENDIF


dbSelectArea(cArqAux)
dbSetOrder(1)

If cAlias $ 'CT3/CT4/CTI' //Se imprime CONTA+ ENTIDADE
	If cHeader == "CT1"	//Se for Balancete Conta/Entidade
		//Atualizacao de sinteticas para codebase e topconnect
		If lImpSint	//Se atualiza sinteticas
			CtCtEntSup(oMeter,oText,oDlg,cAlias,lNImpMov,cMoeda)
		EndIf
	Else
		If !lImp3Ent	.And. !lImp4Ent //Se nใo for Balancete CC / Conta / Item
			If lImpConta
				If lImpSint	//Se atualiza sinteticas
					If cAlias == 'CT3' .And. FunName() == 'CTBR180'
						CtEntCtSup(oMeter,oText,oDlg,cAlias,lNImpMov,cMoeda,,cEntidIni,cEntidFim,lCttSint)
					ElseIf	cAlias == 'CT4' .And. FunName() == 'CTBR100'
						CtEntCtSup(oMeter,oText,oDlg,cAlias,lNImpMov,cMoeda,,cEntidIni,cEntidFim,lCttSint)
					Else
						CtEntCtSup(oMeter,oText,oDlg,cAlias,lNImpMov,cMoeda)
					EndIf
				EndIf
			Else
				If lImpSint
					If cAlias == "CT3"
						cIdent := "CTT"
					ElseIf cAlias == "CT4"
						cIdent := "CTD"
					ElseIf cAlias == "CTI"
						cIdent := "CTH"
					EndIf
					CtbCTUSup(oMeter,oText,oDlg,lNImpMov,cMoeda,cIdent)
				EndIf
				
			EndIf
		Else	//Se for Balancete CC / Conta / Item
			If lImp3Ent
				If lImpSint
				
					cCadastro := cHeader
   			   cEntid 	 := cArqTmp->CUSTO
   			   cCodRes	 := cArqTmp->CCRES
   		   	cTipoEnt  := cArqTmp->TIPOCC
   	    		cDescEnt  := cArqTmp->DESCCC
      			cCpoSup	 := "CTT_CCSUP"
      			
					Ctb3CtaSup(oMeter,oText,oDlg,cAlias,lNImpMov,cMoeda,cHeader)
				Endif
			ElseIf cAlias == "CTI" .And. lImp4Ent .And. cHeader == "CTT"
				If lImpSint
					Ctb4CtaSup(oMeter,oText,oDlg,cAlias,lNImpMov,cMoeda,cHeader)
				Endif
			EndIf
		EndIf
	EndIf
	
Else
	If cAlias $ 'CTU/CT7' .Or. (!Empty(aSetOfBook[5]) .And. Empty(cAlias))		//So Imprime Entidade ou demonstrativos
		If lImpSint	//Se atualiza sinteticas
			Do Case
				Case cAlias =="CT7"
					//Atualizacao de sinteticas para codebase e topconnect
					CtContaSup(oMeter,oText,oDlg,lNImpMov,cMoeda,cMoedaDsc)
				Case cAlias == "CTU"
					CtbCTUSup(oMeter,oText,oDlg,lNImpMov,cMoeda,cIdent)
			EndCase
		EndIf
		
		dbSelectArea(cArqAux)
		
		If FieldPos("ORDEMPRN") > 0
			If lCriaInd
				dbSelectArea(cArqAux)
				IndRegua(cArqAux,Left(cArqInd, 7) + "A","ORDEMPRN",,,OemToAnsi(STR0001))  //"Selecionando Registros..."
				If cAlias == "CT7"
					IndRegua(cArqAux,Left(cArqInd, 7) + "B","SUPERIOR+CONTA",,,OemToAnsi(STR0001))  //"Selecionando Registros..."
				ElseIf cAlias == "CTU"
					If cIdent == "CTT"
						IndRegua(cArqAux,Left(cArqInd, 7) + "B","CCSUP+CUSTO",,,OemToAnsi(STR0001))  //"Selecionando Registros..."
					ElseIf cIdent == "CTD"
						IndRegua(cArqAux,Left(cArqInd, 7) + "B","ITSUP+ITEM",,,OemToAnsi(STR0001))  //"Selecionando Registros..."
					ElseIf cIdent == "CTH"
						IndRegua(cArqAux,Left(cArqInd, 7) + "B","CLSUP+CLVL",,,OemToAnsi(STR0001))  //"Selecionando Registros..."
					EndIf
				EndIf
				DbClearIndex()
				dbSetIndex(cArqInd+OrdBagExt())
				dbSetIndex(Left(cArqInd,7)+"A"+OrdBagExt())
				dbSetIndex(Left(cArqInd,7)+"B"+OrdBagExt())
			Endif
			
			DbSetOrder(1)
			DbGoTop()
			While ! Eof()
				If cAlias == "CT7"
					If Empty(SUPERIOR)
						CtGerSup(CONTA, @nOrdem, cAlias)
					EndIf
				ElseIf cAlias == "CTU"
					If cIdent == "CTT"
						If Empty(CCSUP)
							CtGerSup(CUSTO, @nOrdem,"CTU","CTT")
						EndIf
					ElseIf cIdent == "CTD"
						If Empty(ITSUP)
							CtGerSup(ITEM, @nOrdem,"CTU","CTD")
						EndIf
					ElseIf cIdent == "CTH"
						If Empty(CLSUP)
							CtGerSup(CLVL, @nOrdem,"CTU","CTH")
						Endif
					EndIf
				EndIf
				DbSkip()
			Enddo
			DbSetOrder(2)
		Endif
	Else    	//Imprime Relatorios com 2 Entidades
		If cAlias == 'CTY'		//Se for Relatorio de 2 Entidades filtrado pela 3a Entidade
			Ct2EntFil(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni1,cEntidFim1,cEntidIni2,;
			cEntidFim2,cHeader,cMoeda,cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
			lNImpMov,cAlias,lCusto,lItem,lClVl,lAtSldBase,lAtSldCmp,nInicio,nFinal,;
			cFilDe,cFilAte,lImpAntLP,dDataLP,nDivide,lVlrZerado,cFiltroEnt,cCodFilEnt,aSelFil,lTodasFil)
		ElseIf  cAlias <> 'CVY'
			CtEntComp(oMeter,oText,oDlg,lEnd,dDataIni,dDataFim,cEntidIni1,cEntidFim1,cEntidIni2,;
			cEntidFim2,cHeader,cMoeda,cSaldos,aSetOfBook,cSegmento,cSegIni,cSegFim,cFiltSegm,;
			lNImpMov,cAlias,lCusto,lItem,lClVl,lAtSldBase,lAtSldCmp,nInicio,nFinal,;
			cFilDe,cFilAte,lImpAntLP,dDataLP,nDivide,lVlrZerado,cFiltroEnt,cCodFilEnt,cFilUsu,aSelFil,lTodasFil)
		EndIf
	Endif
EndIf

#IFDEF TOP                           
  	CTDelTmpFil()
#ENDIF

RestArea(aSaveArea)
Return cArqTmp

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณ NoAcento ณ Autor ณ --------------------- ณ Data ณ -------- ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณRetira acento dos caracteres                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ      
ฑฑณRetorno   ณExpC1: Retorna String sem Acento                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณExpC1: Recebe String com Acento                             ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
STATIC FUNCTION NoAcento(cString)

Local nConta := 0           
Local cLetra := ""        
Local cRet   := ""
cString := Upper(cString)
For nConta:= 1 To Len(cString)	
	cLetra := SubStr(cString, nConta, 1)
	Do Case
		Case (Asc(cLetra) >= 191 .and. Asc(cLetra) <= 198) .or. (Asc(cLetra) >= 223 .and. Asc(cLetra) <= 230)
			cLetra := "A"
		Case (Asc(cLetra) >= 199 .and. Asc(cLetra) <= 204) .or. (Asc(cLetra) >= 231 .and. Asc(cLetra) <= 236)
			cLetra := "E"
		Case (Asc(cLetra) >= 204 .and. Asc(cLetra) <= 207) .or. (Asc(cLetra) >= 235 .and. Asc(cLetra) <= 240)
			cLetra := "I"
		Case (Asc(cLetra) >= 209 .and. Asc(cLetra) <= 215) .or. (Asc(cLetra) == 240) .or. (Asc(cLetra) >= 241 .and. Asc(cLetra) <= 247)
			cLetra := "O"
		Case (Asc(cLetra) >= 216 .and. Asc(cLetra) <= 221) .or. (Asc(cLetra) >= 248 .and. Asc(cLetra) <= 253)
			cLetra := "U"
		Case Asc(cLetra) == 199 .or. Asc(cLetra) == 231
			cLetra := "C"
		Case Asc(cLetra) == 35 // "#"
			cLetra := "?"
		Case Asc(cLetra) == 63 // "?"
			cLetra := "?" 
	EndCase   
	cRet := cRet+cLetra
Next
Return UPPER(cRet)

//-----------------------------------------

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCTBC060   บAutor  ณWanderley Monteiro  บ Data ณ  11/05/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta Tree para tela de consulta.                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function CT060MtaTree(oDlg, aPosObj)
Local nX		 := 0
Local n1		 := 0
Local n2		 := 0
Local n3		 := 0
Local n4		 := 0
Local n5		 := 0
Local nLenAG := 0

	//Prepara arrays de sub-niveis
	For nX := 1 to Len(aGlobal)

      nLenAG:= Len(aGlobal[nX])
		//Verifica nao eh primeiro nivel
		If !( Len( aGlobal[nX][nLenAG]) = 2 )

			If Len( aGlobal[nX][nLenAG] ) = 5
				aAdd( aNivel2, aGlobal[nX] )
			ElseIf Len( aGlobal[nX][nLenAG] ) = 8
				aAdd( aNivel3, aGlobal[nX] )
			ElseIf Len( aGlobal[nX][nLenAG] ) = 11
				aAdd( aNivel4, aGlobal[nX] )
			ElseIf	 Len( aGlobal[nX][nLenAG] ) = 14
				aAdd( aNivel5, aGlobal[nX] )
			End If

		End If

	Next

   //Monta objeto tree
   oDbTree := DbTree():New(13, 3,(aPosObj[1,3]-32) , 170 ,oDlg,,,.T.) // Cria a Tree
	oDbTree:bChange := {|| ProcTrees(oDbTree) }

	oDbTree:AddTree("Filiais"+space(40), .T., , , , , "00"+space(20) )

	//Adiciona itens da Tree
	For n1 := 1 to Len(aLbx)

		//Adiciona Nivel 1
		oDbTree:AddTree(aLbx[n1][3], .T.,"BMPTABLE","BMPTABLE", , , aLbx[n1][Len(aLbx[n1])])

		For n2 := 1 to Len(aNivel2)
			//Adiciona Nivel 2
			If Left(aNivel2[n2][Len(aNivel2[n2])], 2 ) == aLbx[n1][Len(aLbx[n1])]
				oDbTree:AddTree(aNivel2[n2][4], .T.,"BMPTABLE","BMPTABLE", , , aNivel2[n2][Len(aNivel2[n2])])

				For n3 := 1 to Len(aNivel3)

					//Adiciona Nivel 3
					If Left(aNivel3[n3][Len(aNivel3[n3])], 5 ) == aNivel2[n2][Len(aNivel2[n2])]
						oDbTree:AddTree(aNivel3[n3][5], .T.,"BMPTABLE","BMPTABLE", , , aNivel3[n3][Len(aNivel3[n3])])

						For n4 := 1 to Len(aNivel4)

							//Adiciona Nivel 4
							If Left(aNivel4[n4][Len(aNivel4[n4])], 8 ) == aNivel3[n3][Len(aNivel3[n3])]
								oDbTree:AddTreeItem(aNivel4[n4][6],"BMPTRG","BMPTRG",aNivel4[n4][Len(aNivel4[n4])])
							End If

						Next

						oDbTree:EndTree()
    				End If

				Next

				oDbTree:EndTree()
			End If
		Next
		oDbTree:EndTree()

	Next

	oDbTree:EndTree()

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCT060MtaGetDad บAutor  ณWanderley Monteiro  บ Data ณ11/05/11 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta get dados para visualizacao do item selecionado na    บฑฑ
ฑฑบ          ณtree.                                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CT060MtaGetDad(oDlg, oGetDados, aPosObj, aHeadLst)

Local lEnchBar  := .F. // Se a janela de diแlogo possuirแ enchoicebar (.T.)
Local lPadrao   := .F. // Se a janela deve respeitar as medidas padr๕es do Protheus (.T.) ou usar o mแximo disponํvel (.F.)
Local nMinY	    := 400 // Altura mํnima da janela
Local aSize		:= MsAdvSize(lEnchBar, lPadrao, nMinY)
Local i

Private aRotina := {{"Pesquisar"	, "AxPesqui", 0, 1},;
                    {"Visualizar"	, "AxVisual", 0, 2},;
                    {"Incluir"		, "AxInclui", 0, 3},;
                    {"Alterar"		, "AxAltera", 0, 4},;
                    {"Excluir"		, "AxDeleta", 0, 5}}

	//Monta aHeader
	                            
	
    i:= len(aHeadLst)-2
   aAdd(aHeader, {aHeadLst[i++] 		, "", "@E 999,999,999.99", 20, 2, .T., "", "N", "", ""} )
	aAdd(aHeader, {aHeadLst[i++]		, "", "@E 999,999,999.99", 20, 2, .T., "", "N", "", ""} )
	aAdd(aHeader, {aHeadLst[i++]		, "", "@E 999,999,999.99", 20, 2, .T., "", "N", "", ""} )
	//Monta aCols
	aCols := {}
	aAdd( aCols, {0,0,0,.F.})

	
//      oLbx:bLine := &("{|| { If( aLbx[oLbx:nAt][1] <= nNivelMin, If( aLbx[oLbx:nAt][2], oNo, oOk ) , NIL ) ,";
//       	+"Space(aLbx[oLbx:nAt][1]-1) + aLbx[oLbx:nAt][3],";
//        	+clBLine;
//        	+"Transform( aLbx[oLbx:nAt][Len(aLbx[oLbx:nAt])-3]	,'@E 99,999,999,999.99') ,";
//        	+"Transform( aLbx[oLbx:nAt][Len(aLbx[oLbx:nAt])-2]	,'@E 99,999,999,999.99') ,";
//     		+"Transform( aLbx[oLbx:nAt][Len(aLbx[oLbx:nAt])-1]	,'@E 99,999,999,999.99')}}")

	//Monta GetDados
	oGetDados := MsGetDados():New(13, 170+2, (aPosObj[1,3]-32), (aPosObj[1,4]-10), 4, ".T.", ".T.", "", .T.,{}, , .F., 200, ".T.", ".T.", , ".T.", oDlg)


Return .T.

//
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProcTrees     บAutor  ณWanderley Monteiro  บ Data ณ11/05/11 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo d egerenciamento da DBtree                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ProcTrees(oDBtree)
Local nPos := 0
Local cCargo := ""
Local alabel := aclone(aglobal)
Local nLen   := 0

   cCargo := Trim(oDBtree:GetCargo())
	aCols  := {}
	
   nLen:= 10


   If Len(cCargo) = 2

		If cCargo == "00"
         aAdd( aCols, {0,0,0,.F.})
		Else

			//Busca item selecionado
			nPos := aScan( aLbx, {|x| x[nLen] = cCargo } )

			//Atualiza aCols
			aAdd(aCols, { 	aLbx[nPos][nLen-3], ;
							   aLbx[nPos][nLen-2], ;
						   	aLbx[nPos][nLen-1], ;
						   	.F.} )

		Endif

	ElseIf Len( cCargo ) = 5

		//Busca item selecionado
		nPos := aScan( aNivel2, {|x| x[nLen] = cCargo } )

		//Atualiza aCols
     aAdd(aCols, { aNivel2[nPos][nLen-3],;
   					 aNivel2[nPos][nLen-2],;
   					 aNivel2[nPos][nLen-1],;
   					   	.F.} )
	ElseIf Len( cCargo ) = 8

		//Busca item selecionado
		nPos := aScan( aNivel3, {|x| x[nLen] = cCargo } )

		//Atualiza aCols
		aAdd(aCols, { aNivel3[nPos][nLen-3], ;
					     aNivel3[nPos][nLen-2],;
					     aNivel3[nPos][nLen-1],;
					   	.F.} )

	ElseIf Len( cCargo ) = 11

		//Busca item selecionado
		nPos := aScan( aNivel4, {|x| x[nLen] = cCargo } )

		//Atualiza aCols
		aAdd(aCols, { aNivel4[nPos][nLen-3],;
					     aNivel4[nPos][nLen-2],;
					     aNivel4[nPos][nLen-1],;
					    	.F.} )

	End If

	oGetDados:ForceRefresh()

Return

//------------------------------------------------------------------------------

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCT060REL  บAutor  ณWanderley Monteiro  บ Data ณ  05/17/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEmite relatorio dos dados apresentados em tela              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CT060REL()

	Local cPerg	     := "CT060REL"
	Local cTitulo    := STR0001 //"Cons Geral Ctas Pagar"

	Local oDados1
	Local oReport
	Local aDados  	 := {aLbx, aNivel2, aNivel3, aNivel4, aNivel5}
	Local cTrb 		 := GetNextAlias()
	Local nNivMax 	 := 0
	Local bTabulacao := {|| Space( TRB_IDNV * 4 ) + TRB_NIVEL }
	Local bLimpaANT  := {|| If( Empty(TRB_NIVEL), NIL, TRB_SLANT ) }
	Local bLimpaMVM  := {|| If( Empty(TRB_NIVEL), NIL, TRB_MVMTO ) }
	Local bLimpaATU  := {|| If( Empty(TRB_NIVEL), NIL, TRB_SLATU ) }
	Local aOrd		 := {}

	CriaSX1( cPerg )
	Pergunte( cPerg, .F. )

	oReport := TReport():New("CT060REL",cTitulo,cPerg,;
	{|oReport| DefPrint( oReport, aOrd, cTitulo, aDados, mv_par01, cTrb )}, STR0037) //"Este relat๓rio irแ imprimir informa็๕es do contas a pagar conforme dados aprensentados na tela de consulta."

	DEFINE SECTION oDados1 OF oReport TABLES cTrb TITLE cTitulo ORDERS aOrd
	DEFINE CELL NAME "TRB_NIVEL"	OF oDados1 ALIAS cTrb TITLE STR0038 SIZE 30 BLOCK bTabulacao  									            		//"NIVEL"
	DEFINE CELL NAME "TRB_SLANT"	OF oDados1 ALIAS cTrb TITLE STR0039 SIZE 10 BLOCK bLimpaANT PICTURE	"@E 999,999,999.99"	ALIGN CENTER 	//"SALDO ANTERIOR"
	DEFINE CELL NAME "TRB_MVMTO"	OF oDados1 ALIAS cTrb TITLE STR0040 SIZE 10 BLOCK bLimpaMVM PICTURE	"@E 999,999,999.99"	ALIGN CENTER 	//"MOVIMENTO"
	DEFINE CELL NAME "TRB_SLATU"	OF oDados1 ALIAS cTrb TITLE STR0041 SIZE 10 BLOCK bLimpaATU PICTURE	"@E 999,999,999.99"	ALIGN CENTER	//"SALDO ATUAL"

	oReport:PrintDialog()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDefPrint  บAutor  ณWanderley Monteiro  บ Data ณ  05/17/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEstrutura dados para impressao.                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณCT060REL                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function DefPrint( oReport, aOrd, cTitulo, aDados, nNivMax, cTrb)
Local cOrder := ""
Local oSection1 := oReport:Section(1)

	//Cria arquivo de trabalho
	aStru := {}
   AADD(aStru,{"TRB_IDNV"     , "N",  1, 0})
   AADD(aStru,{"TRB_NIVEL"		, "C", 15, 0})
	AADD(aStru,{"TRB_SLANT"		, "N", 15, 2})
	AADD(aStru,{"TRB_MVMTO"		, "N", 15, 2})
	AADD(aStru,{"TRB_SLATU"		, "N", 15, 2})

	cArqTrab := CriaTrab(aStru, .T.)
	USE &cArqTrab ALIAS &(cTrb) NEW

	//Preenche arquivo de trabalho conforme dados da tela
	PreencheTRB(aDados, cTrb, nNivMax)

   DbGoTop()
   
   oReport:SetTitle(cTitulo)

	oSection1:Print()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPreencheTRBบAutor  ณWanderley Monteiro บ Data ณ  05/19/11   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPreenche arquivo de trabalho utilizado para relatorio       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PreencheTRB(aDados, cAlias, nNivMax)
Local n1, n2, n3, n4, n5 := 0
Local aLinBranco := {"", "", "", "", "", "", 0, 0, 0, ""}
Local nLen := 0
Default nNivMax := 0

nNivMax++

	//Varre array de dados e grava informacoes na tabela temporaria
	For n1 := 1 to Len(aDados[1])

		//Adiciona Nivel 1
		GravaRecTRB(aLinBranco, cAlias, 1)
		GravaRecTRB(aDados[1][n1], cAlias, 1)
      nLen := Len(aDados[1][n1])
		For n2 := 1 to Len(aDados[2])

			//Adiciona Nivel 2
			If Left(aDados[2][n2][nLen], 2 ) == aDados[1][n1][nLen] .And. nNivMax > 1

				GravaRecTRB(aLinBranco, cAlias , 2)
				GravaRecTRB(aDados[2][n2], cAlias, 2)

				For n3 := 1 to Len(aNivel3)

					//Adiciona Nivel 3
					If Left(aDados[3][n3][nLen], 5 ) == aDados[2][n2][nLen] .And. nNivMax > 2

						GravaRecTRB(aLinBranco, cAlias, 3)
						GravaRecTRB(aDados[3][n3], cAlias, 3)

						For n4 := 1 to Len(aDados[4])

							//Adiciona Nivel 4
							If Left(aDados[4][n4][nLen], 8 ) == aDados[3][n3][nLen] .And. nNivMax > 3

								GravaRecTRB(aLinBranco, cAlias, 4)
								GravaRecTRB(aDados[4][n4], cAlias, 4)
								GravaRecTRB(aLinBranco, cAlias, 4)

								For n5 := 1 to Len(aDados[5])

									//Adiciona Nivel 5
									If Left(aDados[5][n5][nLen], 11 ) == aDados[4][n4][nLen] .And. nNivMax > 4
										GravaRecTRB(aDados[5][n5], cAlias)
									End If

								Next
								
							End If

						Next

    				End If

				Next

			End If

		Next

	Next

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGravaRecTRB บAutor  ณWanderley Monteiroบ Data ณ  05/19/11   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao auxiliar para gravacao em arquivo de trabalho do relaบฑฑ
ฑฑบ          ณtorio.                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PreencheTRB                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GravaRecTRB(aDados, cAlias, nNivel)

Local  nLen:= Len(aDados)

	DbSelectArea(cAlias)
	RecLock(cAlias,.T.)
		(cAlias)->( TRB_IDNV   ) := nNivel
		(cAlias)->( TRB_NIVEL  ) := aDados[nNivel+2]
		(cAlias)->( TRB_SLANT  ) := aDados[nLen-3]
		(cAlias)->( TRB_MVMTO  ) := aDados[nLen-2]
		(cAlias)->( TRB_SLATU  ) := aDados[nLen-1]
	MsUnlock()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFINC330   บAutor  ณWanderley Monteiro  บ Data ณ  05/20/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CriaSx1( cPerg )
Local aP := {}
Local i := 0
Local cSeq
Local cMvCh
Local cMvPar
Local aHelp := {}

aAdd(aP,{"Informe o nivel max do rel","N",2,0,"G","(mv_par01 > 0 .and. mv_par01 <6)","",""   ,""   ,"","",""})

aAdd(aHelp,{"Informe o nivel max do relatorio.",""})

For i:=1 To Len(aP)
	cSeq   := StrZero(i,2,0)
	cMvPar := "mv_par"+cSeq
	cMvCh  := "mv_ch"+IIF(i<=9,Chr(i+48),Chr(i+87))

	PutSx1(cPerg,;
	cSeq,;
	aP[i,1],aP[i,1],aP[i,1],;
	cMvCh,;
	aP[i,2],;
	aP[i,3],;
	aP[i,4],;
	0,;
	aP[i,5],;
	aP[i,6],;
	aP[i,7],;
	"",;
	"",;
	cMvPar,;
	aP[i,8],aP[i,8],aP[i,8],;
	"",;
	aP[i,9],aP[i,9],aP[i,9],;
	aP[i,10],aP[i,10],aP[i,10],;
	aP[i,11],aP[i,11],aP[i,11],;
	aP[i,12],aP[i,12],aP[i,12],;
	aHelp[i],;
	{},;
	{},;
	"")
Next i

Return