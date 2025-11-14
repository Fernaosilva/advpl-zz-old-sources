#INCLUDE "protheus.ch"
#INCLUDE "apvt100.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} ESTV001
Função responsavel por efetuar as convocações para o inventário 

@author Bruno.Schmidt
@since  18/05/2016
@version 11.80
@return 
/*/
//-------------------------------------------------------------------	
Function ESTV001()
Local aContagem	:= {}
Local aSize		:= {10,3,10}
Local aSave		:= VTSAVE()
Local aCab		:= {"Inventario","Contagem","Planilha"} 
Local nItem     :=""
Private cCodOpe	:= RetCodUsr()

VTAlert("Verificando se o operador possui contagens a executar... aguarde...","[-]",.T.,3000)

// Função para verificar se o operador possui contagens
aContagem:= V001Contagem()
VTClear()

If len(aContagem) > 0
	VTAlert("Selecione a contagem que deseja iniciar","[-]",.T.,2000)
	VtClear()
	nItem := VTaBrowse(0,0,7,19,aCab,aContagem,aSize)
	
	//Função quando o suário pressiona esc
	If !VTLastkey() == 27
		//			Cod invent 	       ,planilha	         ,Sequencia
		VXFUNInstru(aContagem[nItem][1],aContagem[nItem][3],aContagem[nItem][2])
	EndIf
	
Else
	VTAlert("No momento não existe nenhuma contagem para ser executada","[-]",.T.,2000)
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} V001Contagem
Função responsavel por verificar se possui contagens para o inventário 

@author Bruno.Schmidt
@since  18/05/2016
@version 11.80
@return 
/*/
//-------------------------------------------------------------------	
Function V001Contagem()
Local aContagem := {}
Local cAliasTMP := ""


cAliasTMP := GetNextAlias()	
BeginSQL Alias cAliasTMP
	SELECT IN4_CODINV,IN4_SEQUEN,IN4_PLANIL FROM %Table:IN4%
	WHERE IN4_FILIAL = %xFilial:IN4%
	AND IN4_CODOPE = %Exp:cCodOpe%
	AND IN4_SITUAC = '1' AND %NotDel%
	GROUP BY IN4_CODINV,IN4_SEQUEN,IN4_PLANIL
EndSQL

While (cAliasTMP)->(!(Eof()))
	AADD(aContagem,{(cAliasTMP)->IN4_CODINV,(cAliasTMP)->IN4_SEQUEN,(cAliasTMP)->IN4_PLANIL})	
	(cAliasTMP)->(DbSkip())
EndDo

Return aContagem