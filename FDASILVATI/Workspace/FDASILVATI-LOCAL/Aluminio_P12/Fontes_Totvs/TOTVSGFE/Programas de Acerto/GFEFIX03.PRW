#INCLUDE "Protheus.ch" 

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEFIX03

Fix referente ao formato da Hora, busca os campos selecionados no array, e altera a mascara dos resistros
Ex: antes: 1430 Depois: 14:30

@author Felipe Mendes
@since 27/08/11
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFEFIX03()
	
	Local aCampos := {} //Recebe todos os campos que contém HR
    Local aTemp   := {} 
    Local nCont, nCont2
    Local aArray := {}// Vai ser utilizado para separar os campos pelas suas repectativas tabelas 
    Local cMsg  := ""
	
	If !GFEUFIXCAD("GFEFIX03",, @cMsg)
		Help( ,, 'HELP',, cMsg, 1, 0)
		Return
	EndIf
	
	//Busca na SX3 todos os campos que comecem com HR Ex: GWN_HRIMPL
	dbSelectArea("SX3")
	dbSetOrder(2)
	MsSeek("GU") // DbSeek na primeira tabela do GFE
	While !SX3->(Eof()) .AND. SX3->X3_ARQUIVO <> "GXG"
		If SubStr(SX3->X3_CAMPO, 5, 2) == "HR" //Verifica se o nome do campo nas posições 6 e 7 é igual a "HR"      
			AADD(aCampos,SX3->X3_CAMPO)
		EndIf
		SX3->(DbSkip())
	EndDo
    
    //Cria um array com duas dimensões separando em grupos os campos de cada tabela
	For nCont := 1 to Len(aCampos)
		If nCont != 1 .AND. SubStr(aCampos[nCont-1],1,3) <> SubStr(aCampos[nCont],1,3)   
        	AADD(aArray,aTemp)
       		aTemp := {}  
        Endif
       	AADD(aTemp,aCampos[nCont])
	Next 
	
	//Irá varrer o banco em busca dos campos com Hora  
	For nCont := 1 to Len(aArray)  
		
		dbSelectArea( SubStr(aArray[nCont][1],1,3) )  //Seleciona apenas o Alias que está contido no prefixo do campo
		dbgotop()
		While !Eof()    //Varre todos os registros da tabela     
		
			For nCont2 := 1 to Len(aArray[nCont])  //para cada campo executa a verificação
			    //Verifica se o campos não possiu ":" e se ele não está vazio
			    If SubStr( &( SubStr(aArray[nCont][nCont2],1,3) + "->" + aArray[nCont][nCont2] ), 3,1) != ":" .AND. !Empty(&(SubStr(aArray[nCont][nCont2],1,3) + "->" +aArray[nCont][nCont2]))
			       
			    	RecLock(SubStr(aArray[nCont][nCont2],1,3),.F.)
				    	&( SubStr(aArray[nCont][nCont2],1,3) + "->" +aArray[nCont][nCont2] ) := SubStr( &( SubStr(aArray[nCont][nCont2],1,3) + "->" +aArray[nCont][nCont2] ), 1,2) + ":" + SubStr( &( SubStr(aArray[nCont][nCont2],1,3) + "->" +aArray[nCont][nCont2] ), 3,2)
			    	MsUnlock()		
			    	
				EndIf             
			
			Next nCont2     
			
			&(SubStr(aArray[nCont][1],1,3)+"->(dbSkip())")  //dbSkip do alias corrente
		EndDo
		
	Next 
	
    GFEUFIXATU("GFEFIX03")
	
Return
