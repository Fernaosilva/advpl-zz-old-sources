#INCLUDE "PROTHEUS.CH"
#INCLUDE "PFSLOAD.CH"

Static __aSituac	   := {} // Array com as Situações da pré-fatura

//-------------------------------------------------------------------
/*/{Protheus.doc} PFSLOAD()
Rotina para carregar as situações no menu de pré-fatura 

@Return		nil

@author Luciano Pereira dos Santos
@since 07/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function PFSLOADEXEC()

	MsgRun(STR0001, ,{|| JurSitLoad()} ) // "Carregando situações..."
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc}  JurSitLoad()
Rotina para carregar o array de situações de pré-fatura 

@Return	 nil

@author Luciano Pereira dos Santos
@since 07/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurSitLoad()
Local aArea	:= GetArea()

If Empty(__aSituac)

	DbSelectArea("SX5")

	If DbSeek(xFilial("SX5") + "JS")
		While SX5->(!Eof()) .And. SX5->X5_TABELA == "JS" 
			aAdd(__aSituac, {AllTrim(SX5->X5_CHAVE), Capital(AllTrim(X5Descri()))} )
			SX5->(dbSkip())
		EndDo
	Else
		aAdd(__aSituac, {"",""} )
	EndIf

EndIf

RestArea(aArea)

Return (__aSituac)

//-------------------------------------------------------------------
/*/{Protheus.doc}  JurSitGet()
Rotina para recuperar a descrição de uma situação contida no array de 
situações de pré-fatura. 

@Params    cCodSit  - Código da chave da tabela de situação de pré-fatura. 

@Return		cRet	- Descrição da Situação

@author Luciano Pereira dos Santos
@since 07/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurSitGet(cCodSit)
Local nPos := 0                       
Local cRet := ""                 

Default cCodSit := ''

If !Empty(cCodSit)
	If (nPos := aScan( __aSituac, {|x| x[1] == cCodSit} ) ) > 0
	
		cRet := __aSituac[nPos][2]
	
	EndIf	
EndIf

Return cRet
