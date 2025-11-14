#include 'totvs.ch'
#include 'logger.ch'

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} Classe Logger 
Tratamento para apresentar mensagens com varias seções e suas ocorrencias
@author Bruno Akyo Kubagawa
@since 24/07/2013
/*/
//--------------------------------------------------------------------------------------
CLASS Logger

DATA cTitle
DATA cSepSect
DATA cSepOcur
DATA aOcurrence
DATA aSection
DATA nPosSection

METHOD New(cTitle, cSepSect, cSepOcur) CONSTRUCTOR
METHOD Put(cSection, cMessage)
METHOD Show(aOrder)
METHOD ChkSection(cSection)
METHOD Finalize()
METHOD Save(cFile)
METHOD SaveDB(cFile)
METHOD ToString()
METHOD IsEmpty()
METHOD Clear()

ENDCLASS

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} New
Metodo construtor da classe Logger
@param 	cTitle - Titulo da janela
@param 	cSepSect, character, Separador de seções
@param 	cSepOcur, character, Separador de ocorrencias
@author Bruno Akyo Kubagawa
@since 24/07/2013
/*/
//--------------------------------------------------------------------------------------
METHOD New(cTitle, cSepSect, cSepOcur) CLASS Logger

Default cTitle     := STR0001 // "Mensagem padrão" 
Default cSepSect   := CRLF + Replic("*",30) + CRLF
Default cSepOcur   := CRLF + Replic("-",30) + CRLF

Self:cTitle := cTitle
Self:cSepSect := cSepSect
Self:cSepOcur := cSepOcur
Self:aSection := {}
Self:aOcurrence := {}
Self:nPosSection := 0

//Cada elemento de aOcurrence deve ser neste formato:
// { cSectionName, { /*Array de mensagens de erro*/ } }

Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} Put
Metódo de inserção de seção e sua ocorrencia
@param 	cSection, character, Id da seção (obrigatorio)
@param cMessage, character, Mensagem de ocorrencia (obrigatorio)
@author Bruno Akyo Kubagawa
@since 24/07/2013
/*/
//--------------------------------------------------------------------------------------
METHOD Put(cSection, cMessage) CLASS Logger
Local nPos

If (nPos := aScan(self:aOcurrence, {|aLine| AllTrim(Upper(aLine[1])) == AllTrim(Upper(cSection)) })) > 0
	aAdd(self:aOcurrence[nPos][2], cMessage)
Else
	aAdd(self:aOcurrence, { cSection, { cMessage } })
	aAdd(Self:aSection, cSection)
EndIf

Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} Show
Metódo de apresentação da seções e suas ocorrencias
@param 	aOrder, Array, Ordem de apresentação da seções
@author Bruno Akyo Kubagawa
@since 24/07/2013
/*/
//--------------------------------------------------------------------------------------
METHOD Show(aOrder) CLASS Logger
Local cLog       := self:ToString(aOrder)

//Exibe o log
If !Empty(cLog)
	VisLog(Self:cTitle, cLog)
EndIf

Return cLog

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} Finalize
Metódo para zerar os vetores de seções e ocorrencias
@author Bruno Akyo Kubagawa
@since 24/07/2013
/*/
//--------------------------------------------------------------------------------------
METHOD Finalize() CLASS Logger
aSize(self:aOcurrence, 0)
aSize(self:aSection, 0)
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ChkSection
Checar se contem informação em uma determinada seção
@param cSection, character, seção da ocorrencia
@return boolean, .T. caso possua ocorrencia.
@author Bruno Akyo Kubagawa
@since 24/07/2013
/*/
//--------------------------------------------------------------------------------------
METHOD ChkSection(cSection) CLASS Logger
Local nPos 
Local lRet      := .F.
Default cSection := ""

	If (Self:nPosSection := aScan(self:aOcurrence, {|aLine| AllTrim(Upper(aLine[1])) == AllTrim(Upper(cSection)) })) > 0
		lRet := Len(self:aOcurrence[Self:nPosSection][2]) > 0
	EndIf

Return lRet

/*/{Protheus.doc} Save
Salva o log acumulado no arquivo indicado
@param cFile, character, Nome do arquivo de destino

@author Bruno Akyo Kubagawa
@since 24/07/2013
/*/
METHOD Save(cFile, aOrder) CLASS Logger
Local oFile      := BufferedWriter():New(cFile)
Local i, j
Default aOrder     := Self:aSection

For i := 1 To Len(aOrder)
	If Self:ChkSection(aOrder[i])
		oFile:Write(Self:cSepSect) //Separador
		oFile:Write(Self:aOcurrence[Self:nPosSection,1]) //Seção
		oFile:Write(Self:cSepSect) //Separador
		For j := 1 To Len(Self:aOcurrence[Self:nPosSection,2])
			If j > 1
				oFile:Write(Self:cSepOcur) //Separador de ocorrência
			EndIf
			oFile:Write(Self:aOcurrence[Self:nPosSection,2,j]) //Ocorrência
		Next
		oFile:Write(CRLF) //Quebra de linha
	EndIf
Next

oFile:Close()

Return

/*/{Protheus.doc} SaveDB
Salva o log acumulado no arquivo indicado
@param cFile, character, Nome do arquivo de destino

@author Bruno Akyo Kubagawa
@since 24/07/2013
/*/
METHOD SaveDB(cFile, aOrder) CLASS Logger
Local cInfo := self:ToString(aOrder)

Return SmSysSet(cFile, cInfo)

METHOD ToString(aOrder) CLASS Logger
Local cLog       := ""
Local i          := 0
Default aOrder     := Self:aSection

//---- Aqui a mensagem de Log é montada, de acordo com aOrder
// Se não informado, vai pegar na ordem que as sessões foram inseridas 

For i := 1 To Len(aOrder)
	If Self:ChkSection(aOrder[i])
		cLog +=  Self:cSepSect + Self:aOcurrence[Self:nPosSection][1] + Self:cSepSect + Join(Self:aOcurrence[Self:nPosSection][2], Self:cSepOcur) + CRLF 
	EndIf
Next

Return cLog

METHOD IsEmpty() CLASS Logger
Local lRet       := .T.
Local nI

For nI := 1 To Len(self:aSection)
	If self:ChkSection(self:aSection[nI])
		lRet := .F.
		Exit
	EndIf
Next

Return lRet

METHOD Clear() CLASS Logger

aSize(Self:aSection, 0)
aSize(Self:aOcurrence, 0)
aSize(Self:nPosSection, 0)

Return