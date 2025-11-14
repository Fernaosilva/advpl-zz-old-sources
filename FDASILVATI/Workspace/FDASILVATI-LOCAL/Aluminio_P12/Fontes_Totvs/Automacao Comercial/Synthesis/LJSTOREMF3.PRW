#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'LJSTOREMF3.CH'

//--------------------------------------------------------
/*/{Protheus.doc} LJSTOREMF3

Cria registros na tabela intermediaria MF3 para popular uma
nova loja no Bridge
@author  Carlos.Gorgulho
@since   06/07/2015
@version P11.8

/*/
//--------------------------------------------------------
Function LJSTOREMF3()

Local aArea			:= GetArea()		// Armazena ultima area utilizada
Local cPerg			:= "LJSTOREMF3"		// Nome do Pergunte da rotina    
Local cNewStore		:= ""      
Local lOk			:= .F.                                                 
Private oProcess  	:= NIL


// Define parametros
PutSX1(cPerg,"01",STR0001,STR0001,STR0001,"MV_CH1","C",02,0,0,"C","","SLJ","","","MV_PAR01","","","","","","","","","","","","","","","","")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza o pergunte: Exportacao ou Importacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.T.)

cNewStore := AllTrim(MV_PAR01)

If !Empty(cNewStore)		  

	SLJ->(DbSetOrder(1))
	If !SLJ->(DbSeek(xFilial("SLJ")+cNewStore))  	        
		MsgStop(STR0010,"LJSTOREMF3")//"Codigo de Loja não encontrado no cadastro de lojas (SLJ)"
		Return Nil
	Else 
	    If Empty(SLJ->LJ_POSDTEX)
			MsgStop(STR0011,"LJSTOREMF3")//"A loja ainda nao foi exportada ao Bridge. Verifique!"                                                                  
			Return Nil		
		EndIf
	EndIf	
	
	If MsgNoYes(STR0003, "LJSTOREMF3") //"Confirma geracao dos dados para nova loja?" 
		oProcess := MsNewProcess():New( { | lEnd | lOk := LJNEWST( @lEnd, cNewStore) }, STR0004, STR0005, .F. ) //"Atualizando"###"Aguarde, atualizando ..."
		oProcess:Activate()

		If lOk
			MsgAlert(STR0006) //"Atualização Concluída."
		Else
			MsgAlert(STR0007) //"Atualização não Realizada."
		EndIf
	
	Else
	
		MsgStop(STR0007, "LJSTSCLIE") //"Atualização não Realizada."
	
	EndIf

Else

	MsgStop(STR0002, "LJSTOREMF3")//"Deve ser informado um codigo de loja."		

EndIf

RestArea(aArea)

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} LJNEWST
Cria registros na tabela intermediaria MF3 para popular uma
nova loja no Bridge
@author  Carlos.Gorgulho
@since   06/07/2015
@version P11.8
/*/
//--------------------------------------------------------------------
Static Function LJNEWST( lEnd, cNewStore)

Local lRet		:= .T.
Local cAlias	:= GetNextAlias()	// Alias para a query  
Local cQuery	:= ""				// Query para filtrar os dados do log
Local cWSName 	:= ""	      
Local cOrdem 	:= ""
Local cMetodo 	:= ""
Local cAlsPai 	:= ""            
Local cEcInd	:= "" 
Local cKeyInt 	:= ""              
Local cKeyMF3	:= ""
Local cMsgProc	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta query para filtrar os dados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT * "
cQuery += "	FROM " + RetSQLName("MF3") + " MF3 "
cQuery += "WHERE "
cQuery += "MF3_LOJA = '01' "
cQuery += "AND MF3_STFLAG = 'X' "
cQuery += "AND MF3_ECORD <> '11' " 
cQuery += "AND D_E_L_E_T_ <> '*'	"
cQuery += "ORDER BY MF3_ECORD"

cQuery := ChangeQuery(cQuery)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .T., .T.)

While (cAlias)->( !EOF() )

	oProcess:SetRegua1( 8 )
	
	cWSName := (cAlias)->MF3_ECWS	      
	cOrdem 	:= (cAlias)->MF3_ECORD
	cMetodo := (cAlias)->MF3_ECMETO
	cAlsPai := (cAlias)->MF3_ECALIA             
	cEcInd	:= (cAlias)->MF3_ECIND 
	cKeyInt := (cAlias)->MF3_ECVCHV               

	If AllTrim(FWModeAccess(cAlsPai, 3)) ==  "C"   

		oProcess:IncRegua1( STR0008 + " - " + cOrdem + " - " + cAlsPai + " - " + cKeyInt +" ..." ) //"Carga en la tabla intermedia" 
		oProcess:IncRegua2( STR0009 ) //"Actualizando las tablas" 
         
		cKeyMF3 := FWxFilial("MF3") + cWSName + cOrdem + cAlsPai + cEcInd+ Pad(cKeyInt,TamSX3("MF3_ECVCHV")[1]) + cNewStore

		DbSelectArea("MF3")
		MF3->( DbSetOrder(4) ) //MF3_FILIAL+MF3_ECWS+MF3_ECORD+MF3_ECALIA+MF3_ECIND+MF3_ECVCHV+MF3_LOJA
		If !MF3->(DbSeek(cKeyMF3))
		
			If !Lj742GMF3(cWSName ,cOrdem	,cMetodo	,cAlsPai	,;
							cEcInd ,cKeyInt	,@cMsgProc	, "A"		,;
							dDataBase ,cNewStore	)
				(cAlias)->( dbSkip() )
				
		    EndIf
	    Else
	
		    (cAlias)->( dbSkip() )
	
	    EndIf
    
    EndIf

	(cAlias)->( dbSkip() )
	
End 

(cAlias)->( dbCloseArea() )

Return lRet