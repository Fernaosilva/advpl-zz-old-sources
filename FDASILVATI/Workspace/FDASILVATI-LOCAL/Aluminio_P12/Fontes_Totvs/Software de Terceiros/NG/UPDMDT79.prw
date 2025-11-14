#include "protheus.ch"
#include "updmdtch.ch"
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT79
Update para para as alterações de Medicina, segundo as requisações da OAS

@author Thiago Henrique dos Santo
@since 24/04/2013
@version P10
@return Nil
/*/
//---------------------------------------------------------------------

User Function UPDMDT79()
Local cModulo := "MDT"
Local bPrepar := {|| fUpdIni79() }
Local nVersao := 1
Local bFinish := { || } 
Local bVerEmp := {||fUpdVer79()}

NGCriaUpd( cModulo,bPrepar,nVersao,bFinish, bVerEmp)

Return        



//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdIniC9
Inicializa variáveis para alteração do dicionário.

@author Thiago Henrique dos Santo
@since 24/04/2013
@version P10
@return Nil
/*/
//---------------------------------------------------------------------

Static Function fUpdIni79()

aSX2  := {}
aSIX  := {}
aSX9  := {}

aAdd( aSX2,{ "TM6" } ) 
aAdd( aSX2,{ "TM9" } ) 
aAdd( aSX2,{ "TMY" } ) 
aAdd( aSX2,{ "TN1" } ) 
aAdd( aSX2,{ "TNK" } ) 
aAdd( aSX2,{ "TMT" } ) 
aAdd( aSX2,{ "TKJ" } )
aAdd( aSX2,{ "TKK" } )
aAdd( aSX2,{ "TNC" } )
aAdd( aSX2,{ "TNY" } )
aAdd( aSX2,{ "TKI" } )
aAdd( aSX2,{ "TKJ" } )
aAdd( aSX2,{ "TKK" } ) 

aAdd( aSX2,{ "TM1" } )
aAdd( aSX2,{ "TM4" } )
aAdd( aSX2,{ "TMA" } )
aAdd( aSX2,{ "TMR" } )
aAdd( aSX2,{ "TLG" } )
aAdd( aSX2,{ "TMO" } )
aAdd( aSX2,{ "TL6" } )
aAdd( aSX2,{ "TNP" } )
aAdd( aSX2,{ "TOG" } )                                 
                      

/***************************************************
// -- Alteracao do SIX
***************************************************/

aAdd( aSIX,{ "TM6","3","TM6_FILIAL+TM6_EXAME",STR0328,STR0328,STR0328,"S","S" } ) // #"Código do Exame"

aAdd( aSIX,{ "TM9","4","TM9_FILIAL+TM9_EXAME",STR0328,STR0328,STR0328,"S","S" } ) // #"Código do Exame"

aAdd( aSIX,{ "TMY","5","TMY_FILIAL+TMY_EXAME",STR0328,STR0328,STR0328,"S","S" } ) // #"Código do Exame"

aAdd( aSIX,{ "TN1","2","TN1_FILIAL+TN1_AGENTE",STR0848,STR0848,STR0848,"S","S" } ) // #"Código do Agente"

aAdd( aSIX,{ "TNK","2","TNK_FILIAL+TNK_AGENTE",STR0848,STR0848,STR0848,"S","S" } ) // #"Código do Agente"

aAdd( aSIX,{ "TMT","9","TMT_FILIAL+TMT_CID2",STR1278,STR1278,STR1278,"S","S" } ) // #"CID Complementar"
aAdd( aSIX,{ "TMT","A","TMT_FILIAL+TMT_CIDDEF",STR1279,STR1279,STR1279,"S","S" } ) // #"CID da Deficiência"
aAdd( aSIX,{ "TMT","B","TMT_FILIAL+TMT_GRPCID",STR1281,STR1281,STR1281,"S","S" } ) // #"Grupo CID"
aAdd( aSIX,{ "TMT","C","TMT_FILIAL+TMT_GRPCI2",STR1282,STR1282,STR1282,"S","S" } ) // #"Grupo CID 2"

aAdd( aSIX,{ "TKI","2","TKI_FILIAL+TKI_CID",STR1280,STR1280,STR1280,"S","S" } ) // #"CID"
aAdd( aSIX,{ "TKI","3","TKI_FILIAL+TKI_GRPCID",STR1281,STR1281,STR1281,"S","S" } ) // #"Grupo CID"

aAdd( aSIX,{ "TKJ","2","TKJ_FILIAL+TKJ_CID",STR1280,STR1280,STR1280,"S","S" } ) // #"CID"
aAdd( aSIX,{ "TKJ","3","TKJ_FILIAL+TKJ_GRPCID",STR1281,STR1281,STR1281,"S","S" } ) // #"Grupo CID"

aAdd( aSIX,{ "TKK","2","TKK_FILIAL+TKK_CID",STR1280,STR1280,STR1280,"S","S" } ) // #"CID"                  
aAdd( aSIX,{ "TKK","3","TKK_FILIAL+TKK_GRPCID",STR1281,STR1281,STR1281,"S","S" } ) // #"Grupo CID"

aAdd( aSIX,{ "TNC","B","TNC_FILIAL+TNC_GRPCID",STR1281,STR1281,STR1281,"S","S" } ) // #"Grupo CID"

aAdd( aSIX,{ "TNY","7","TNY_FILIAL+TNY_GRPCID",STR1281,STR1281,STR1281,"S","S" } ) // #"Grupo CID"
aAdd( aSIX,{ "TNY","8","TNY_FILIAL+TNY_CODESP",STR1283,STR1283,STR1283,"S","S" } ) // #"Especialidade"


/***************************************************
// -- Alteracao do SX3
***************************************************/

aSX3Alter := {}
	
aAdd(aSX3Alter, {"TM1","TM1_NOMEDI","X3_WHEN",'MDT010WHEN("TM1_NOMEDI")'})
aAdd(aSX3Alter, {"TM4","TM4_NOMEXA","X3_WHEN",'MDT020WHEN("TM4_NOMEXA")'})
aAdd(aSX3Alter, {"TMA","TMA_NOMAGE","X3_WHEN",'MDT035WHEN("TMA_NOMAGE")'})
aAdd(aSX3Alter, {"TMR","TMR_DOENCA","X3_WHEN",'MDT080WHEN("TMR_DOENCA")'})
aAdd(aSX3Alter, {"TLG","TLG_DESCRI","X3_WHEN",'MDT081WHEN("TLG_DESCRI")'})
aAdd(aSX3Alter, {"TMO","TMO_NOMPRO","X3_WHEN",'MDT114WHEN("TMO_NOMPRO")'})
aAdd(aSX3Alter, {"TL6","TL6_NOMVAC","X3_WHEN",'MDT520WHEN("TL6_NOMVAC")'})
aAdd(aSX3Alter, {"TNP","TNP_NOME","X3_WHEN",'MDT680WHEN("TNP_NOME")'})
aAdd(aSX3Alter, {"TOG","TOG_NOME","X3_WHEN",'MDT930WHEN("TOG_NOME")'})

/***************************************************
// -- Alteracao do SX*
***************************************************/
aAdd( aSX9 , { "TOG" , "" , "TK7" , "TOG_CODESP" , "TK7_CODESP" , "S" , "1" , "N" , "" , "S" , "S" } )//X9_DOM//X9_IDENT//X9_CDOM//X9_EXPDOM//X9_EXPCDOM//X9_PROPRI//X9_LIGDOM//X9_LIGCDOM//X9_CONDSQL//X9_USEFIL//X9_ENABLE

Return 
                                                                                                       


//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdVer79
Verifica se update de que cria o campo de deficiência no diagnóstico
foi aplicado

@author Thiago Santos
@since 26/04/2013
@version P10
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fUpdVer79()    
Local lRet := NGCADICBASE("TMT_CIDDEF","A","TMT",.F.)

If IsInCallStack("NGCRIAUPD")
	If !lRet
		NGUpdObserv(STR1105+" UPDMDT21",.F.) //#"É necessário executar primeiramente o update" //21 no p11
		
		
	Else
	    
		DbSelectArea("SIX")
		If !DbSeek("TNY6")  
		
			NGUpdObserv(STR1105+" UPDMDT40",.F.) //#"É necessário executar primeiramente o update" //40 no p11
			lRet := .F.
		Else
			lRet := NGCADICBASE('TKP_ROTINA','A','TKP',.F.)
			If !lRet
				NGUpdObserv(STR1105+" UPDMDT50",.F.)
			EndIf
		Endif
	
	EndIf   
                                             
EndIf

Return lRet
