#include 'protheus.ch'
#include 'parmtype.ch'
#include 'TopConn.ch'

#Define STR_PULA	chr(13)+chr(10)

/*/{Protheus.doc} zEXSLDIN
//Acerto dos Saldos Iniciais
@author Fernando Silva - Global
@since 14/08/2018
@version 1.0

@type function
/*/

user function zEXSLDIN()

Local aArea 	:= GetArea()
Local cQuery	:= ''
Local cArquivo	:=CriaTab(,.F.)
Local cTeste	:= ''

DbSelectArea("SB9")
DbSetorder(1) //B9_FILIAL+B9_COD+B9_LOCAL+B9_DATA

While !SB9->(Eof()) //w-1
	
	IF dTos(B9_DATA) <> '20180731' //if-1
		SB9->(DbSkip())
	
	Else //if-1
		//MsgInfo(SB9->B9_FILIAL+' '+SB9->B9_COD+' '+SB9->B9_LOCAL+' '+dTos(SB9->B9_DATA))
		DbSelectArea("SBJ")
		DbSetOrder(1)
		
		If DbSeek(xFilial("SB9")+SB9->B9_COD+SB9->B9_LOCAL+dTos(SB9->B9_DATA)) //if-2
			MsgInfo("Sbj Encontrada.")
			SBJ->(DbSkip())
		Else //if-2
			SBJ->(DbSkip())
		End If //if-2
		
	END IF //if-1
	
	SB9->(DbSkip())

End Do //w-1

DBCLOSEAREA()	
	
return