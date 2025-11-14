////////////////
// Versao 005 //
////////////////

#include "protheus.ch"
#include "VEIXFUNB.CH"

Function VEICLSAU()
Return()

/*/{Protheus.doc} DMS_Util

	Classe com metodos gerais de ajuda, para trabalhar com strings, numeros, datas, etc

	@author Vinicius Gati
	@since 06/03/2015
/*/
Class DMS_Util
	Method New() CONSTRUCTOR
	Method GerExcel()
	Method UltimoDia()
	Method Hora2Centes()
	Method RemoveMeses()
	Method AddMeses()
	Method HorToStr()
	Method NomeMes()
	Method Milisegundos()
EndClass

/*/{Protheus.doc} New
	
	@author Vinicius Gati
	@since  06/03/2015
/*/
Method New() Class DMS_Util
Return Self


/*/{Protheus.doc} GerExcel
	
	@description Gera um arquivo html compatível com excel
	@author Vinicius Gati
	@since  29/06/2016
/*/
Method GerExcel(cfilename, aHeader, aDados) class DMS_Util
	local nidx := 1
	Local nidx2 := 1
	Local oFileStream   := Nil
	Local cPulaLinha := chr(13) + chr(10)
	If FILE(cfilename)
		oFileStream := FOPEN( cfilename, 1 ) // 1 = write FO_WRITE
	Else
		oFileStream := FCREATE( cfilename )
	EndIf
	// 0 FS_SET Ajusta a partir do inicio do arquivo. (Default)
	// 1 FS_RELATIVE Ajuste relativo a posição atual do arquivo.
	// 2 FS_END Ajuste a partir do final do arquivo.
	nFinalPos := FSEEK(oFileStream,0,2)
	FSEEK(oFileStream, nFinalPos)

	FWRITE(oFileStream, " <!DOCTYPE html> " + cPulaLinha)
	FWRITE(oFileStream, " <html> " + cPulaLinha)
	FWRITE(oFileStream, " <head> " + cPulaLinha)
	FWRITE(oFileStream, "   <title></title> " + cPulaLinha)
	FWRITE(oFileStream, " </head> " + cPulaLinha)
	FWRITE(oFileStream, " <body> " + cPulaLinha)
	FWRITE(oFileStream, "    <table>" + cPulaLinha)
	FWRITE(oFileStream, "      <tr>" + cPulaLinha)

	for nidx := 1 to LEN(aHeader)
		FWRITE(oFileStream, "      <td>" + cPulaLinha)
		FWRITE(oFileStream,  aHeader[nidx]  + cPulaLinha)
		FWRITE(oFileStream, "      </td>" + cPulaLinha)
	next
	FWRITE(oFileStream, "      </tr>" + cPulaLinha)

	for nidx := 1 to LEN(aDados)
		aReg := aDados[nidx]
		FWRITE(oFileStream, "  <tr>" + cPulaLinha)
		for nIdx2 := 1 to LEN(aReg)
			FWRITE(oFileStream, "    <td>" + aReg[nIdx2] + "</td>" + cPulaLinha)
		next
		FWRITE(oFileStream, "  </tr>" + cPulaLinha)
	next

	FWRITE(oFileStream, "    </table>" + cPulaLinha)
	FWRITE(oFileStream, " </body> " + cPulaLinha)
	FWRITE(oFileStream, " </html> " + cPulaLinha)
	FCLOSE(oFileStream)
Return .T.

/*/{Protheus.doc} UltimoDia
	
	@description pega ultimo dia de um ano mes passado
	@author Vinicius Gati
	@since  06/07/2015
/*/
Method UltimoDia(nAno, nMes) class DMS_Util
	Local nDia     := 31
	Local dDtUlDia := STOD( STRZERO(nAno, 4) + STRZERO(nMes, 2) + STRZERO(nDia, 2) )
	
	Do While EMPTY(dDtUlDia)
		nDia --
		dDtUlDia := STOD( STRZERO(nAno, 4) + STRZERO(nMes, 2) + STRZERO(nDia, 2) )
	End Do 
Return dDtUlDia

Method Hora2Centes(nTempo) class DMS_Util
If nTempo == 0
	Return 0
EndIf
Return (Int(nTempo/100) * 100 + ( MOD(nTempo,100) / 60 * 100 ))


/*/{Protheus.doc} RemoveMeses
	
	@description Remove N meses de uma data X

	@param nRemover, remover de 1 a 12 meses de uma data, não remove mais de 12 se precisar disso chame 2 vezes
	@author Vinicius Gati
	@since  06/07/2015
/*/
Method RemoveMeses(dData, nRemover) class DMS_Util
	Local nAno       := YEAR(dData)
	Local nMes       := MONTH(dData)
	Local nDia       := DAY(dData)

	Default nRemover := 1

	If nMes > nRemover
		nMes := nMes - nRemover
	Else
		nMes  := (nMes - nRemover) + 12
		nAno  := nAno - 1
	EndIf

	If nDia > 28
		If nMes == 2
			nDia := DAY(::UltimoDia(nAno, nMes))
		EndIf
	EndIf
	if EMPTY( STOD( STRZERO(nAno, 4) + STRZERO(nMes, 2) + STRZERO(nDia, 2) ) )
		return ::UltimoDia(nAno, nMes)
	EndIf
Return STOD( STRZERO(nAno, 4) + STRZERO(nMes, 2) + STRZERO(nDia, 2) )


/*/{Protheus.doc} AddMeses
	
	@description Adiciona N meses em uma data X

	@param nAdicionar, adiciona de 1 a 12 meses de uma data, não adicionar mais de 12 se precisar disso chame 2 vezes
	@author Vinicius Gati
	@since  21/07/2015
/*/
Method AddMeses(dData, nAdicionar) class DMS_Util
	Local nAno       := YEAR(dData)
	Local nMes       := MONTH(dData)
	Local nDia       := DAY(dData)

	Default nAdicionar := 1

	nQtdAnos := INT((nMes+nAdicionar)/12) // basicamente pego o total e divido por 12 que são os anos que devo subtrair
	if (nMes + nAdicionar) <= 12
		nMes := nMes+nAdicionar
	Else
		nMes := (nMes+nAdicionar)-(nQtdAnos*12) // somo tudo e tiro 12 pra cada ano ultrapassado
		nAno += nQtdAnos
	EndiF

	If nDia > 28
		If nMes == 2
			nDia := DAY(::UltimoDia(nAno, nMes))
		EndIf
	EndIf
	if EMPTY( STOD( STRZERO(nAno, 4) + STRZERO(nMes, 2) + STRZERO(nDia, 2) ) )
		return ::UltimoDia(nAno, nMes)
	EndIf
Return STOD( STRZERO(nAno, 4) + STRZERO(nMes, 2) + STRZERO(nDia, 2) )

/*/{Protheus.doc} HorToStr
	
	@description Formata uma hora para exibição ao usuário

	@param nHora, hora numerica ou string 1 = 00:01 , 100 = 01:00, 2359 = 23:59
	@author Vinicius Gati
	@since  21/07/2015
/*/
Method HorToStr(nHora) class DMS_Util
	If Empty(nHora)
		return ""
	Endif
	if VALTYPE(nHora) == "C"
		nHora := VAL(nHora)
	EndIf
	cHora := STRZERO(nHora, 4)
Return LEFT(cHora, 2) + ":" + RIGHT(cHora, 2)

/*/{Protheus.doc} NomeMes
Retorna o nome do mes

@author Rubens
@since 09/06/2016
@version undefined
@param nMes, numeric, Mes no formato numerico
@type function
/*/
Method NomeMes(nMes) class DMS_Util
Do Case
	Case nMes == 1  ; Return "Jan"
	Case nMes == 2  ; Return "Fev"
	Case nMes == 3  ; Return "Mar"
	Case nMes == 4  ; Return "Abr"
	Case nMes == 5  ; Return "Mai"
	Case nMes == 6  ; Return "Jun"
	Case nMes == 7  ; Return "Jul"
	Case nMes == 8  ; Return "Ago"
	Case nMes == 9  ; Return "Set"
	Case nMes == 10 ; Return "Out"
	Case nMes == 11 ; Return "Nov"
	Case nMes == 12 ; Return "Dez"
EndCase
Return ""

/*/{Protheus.doc} Milisegundos
Retorna milisegundos
@author Rubens
@since 09/06/2016
@version 1.0

@type function
/*/
Method Milisegundos() class DMS_Util
	Local nMiliSegundo := Seconds() 
Return ( ( nMiliSegundo - Int(nMilisegundo) ) * 1000 ) 

