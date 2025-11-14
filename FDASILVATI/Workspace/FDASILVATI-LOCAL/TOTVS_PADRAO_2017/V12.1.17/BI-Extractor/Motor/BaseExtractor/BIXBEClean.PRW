#include "BIXDefs.ch"
#include "BIXBASEEXTRACTOR.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCleanStage
Responsável pela limpeza da tabela do Stage. Os registros são fisicamente excluídos.
@param cTablename	Nome da tabela no Protheus
@param cDestAlias	Area de dados no Stage
@param aFields		Definição dos campos da tabela
@param cDataDe		Data inícial para a limpeza do stage
@param cDateAte		Data final para a limpeza do stage
@param aPKOrig		Array contendo as Primary Keys com o campo único no SX2 de Origem (Protheus)
@param cPrimaryKey 	Primary Key com o campo único no SX2 de Destino (Stage)

@protected
@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXBEClean(cTablename, cDestAlias, aFields, cDataDe, cDateAte, aPKOrig, cPrimaryKey) 
  	Local cSQL			:= ""
  	Local cValue		:= ""
  	Local aFldDel		:= {}
  	Local nInd			:= 0
  	Local cCompProt 	:= ""
  	Local cWhere		:= ""
  	Local aArea 		:= getArea()
  	Local cTpFil		:= ""
  	Local aTmpTab 		:= BIXGetDimensao()
  	Local lIsDim  		:= aScan(aTmpTab, {|x| x[1] == cTableName }) > 0
  	Local cBixIstcia 	:= BIXBEInstancia()
  	Local cBixLinPro 	:= BIXBELinPro()
  	Local cBixGrpEmp 	:= FWGrpCompany()
  	Local cBixCDUneg 	:= FWUnitBusiness()
  	Local cBixCDEmpr 	:= FWCompany()
	Local lNoEmp	 	:= .F.
	Local cOrigAlias	:= BIXMainTable( cTableName )

  	BIXSysOut("BIXCleanStage", STR0017) //"Inicio do processo de limpeza"

  	cSQL := "DELETE FROM " + cDestAlias

	//Verifica se é uma tabela com tratamento diferenciado de exclusão
  	aFldDel := BIXBEDelField(cDestAlias, cDataDe, cDateAte)

  	For nInd := 1 to len( aFldDel )
    	If !Empty( cWhere )
      		cWhere += " AND "
    	Else
      		cWhere += " WHERE "
    	EndIf

    	do case
    		case aFldDel[nInd] == "_FILIAL"
				//Tratamento para FILIAL das dimensoes que sao excecoes, e nao possuem o campo FILIAL na chave.
      			If lIsDim
        			nTmpSeek := aScan(aPKOrig,{|x|  x[3] != LK_EMPTY})
        			if nTmpSeek > 0
          				cTpFil := xFilial( aPKOrig[nTmpSeek, 3] )
						cBixCDEmpr	:= FWCompany( aPKOrig[nTmpSeek, 3] )
						cBixCDUneg	:= FWUnitBusiness( aPKOrig[nTmpSeek, 3] )	
        			Else
          				cTpFil := Space( fwSizeFilial() )
						cBixCDEmpr	:= ""
						cBixCDUneg	:= ""
        			EndIf

        			If cTableName == "HKK"
          				cTpFil := cFilAnt
					EndIf
					
					If cTableName $ "HJ4|HJ1|HKK"
						cBixCDEmpr 	:= FWCompany()
						cBixCDUneg 	:= FWUnitBusiness()
        			EndIf
      			Else
					// Tratamento para obter a filial da tabela fato, conforme compartilhamento do Protheus
		        	cCompProt := IIf( !Empty( xFilial(cOrigAlias) ), xFilial( cOrigAlias ), cFilAnt )
		        	cTpFil    := IIf( Empty(cCompProt), "__", cCompProt )
      			EndIf

				cWhere += cDestAlias + "_FILIAL = '" + PADR(cTpFil, FWSizeFilial()) + "'"

    		case aFldDel[nInd] == "_ISTCIA"
				cWhere += cDestAlias + "_ISTCIA = '" + PADR(cBixIstcia,2) + "'"

		    case aFldDel[nInd] == "_LINPRO"
				cWhere += cDestAlias + "_LINPRO = '" + PADR(cBixLinPro,2) + "'"

		    case aFldDel[nInd] == "_EMPRES"
		      	cValue := cBixGrpEmp + "|"
		      	cValue += cBixCDEmpr + "|"

      			If empty (trim(Replace(cValue, '|','')))
        			cValue := LK_EMPTY
      			EndIf

				cValue := BIXBEDoKey(cValue) 

				cWhere += cDestAlias + "_EMPRES = '" + PADR(cValue,32) + "'"

	 		Case aFldDel[nInd] == '_UNDNEG' 
				cValue := ''

				If LK_EMPTY $ cBixCDUneg
					lNoEmp := .T.

					cValue += cBixUndNeg
				Else
					if !Empty(cBixCDEmpr)
						cValue += cBixCDEmpr + "|"
					endif

					if !Empty(cBixCDUneg)
						cValue += cBixCDUneg + "|"
					endif
	 		    EndIf

				cValue := BIXBEDoKey(cValue, lNoEmp) 

				cWhere += cDestAlias + "_UNDNEG = '" + PADR(cValue, 32) + "'"
						
		    case aFldDel[nInd] == "_GRPEMP"
				cWhere += cDestAlias + "_GRPEMP = '" + PADR(cBixGrpEmp, 10) + "'"

		    case aFldDel[nInd] == "_CDUNEG"
				cWhere += cDestAlias + "_CDUNEG = '" + PADR(cBixCDUneg, 10) + "'"

		    case aFldDel[nInd] == "_CDEMPR"
				cWhere += cDestAlias + "_CDEMPR = '" + PADR(cBixCDEmpr, 10) + "'"

		    otherwise
		      	cWhere += aFldDel[nInd]
    	EndCase
  	Next

	cSQL += cWhere

	//--------------------------------------------------------------------
	// Executa a instrução. 
	//--------------------------------------------------------------------
	If ( TcSQLExec( cSQL ) < 0 )
		BIXSysOut("BIXBEClean", "TCSQLError():" + TCSQLError(), ERROR)
	Else
		TcRefresh( cTablename )
	EndIf

	//--------------------------------------------------------------------
	// Loga o fim do processo de limpeza. 
	//--------------------------------------------------------------------
	BIXSysOut("BIXBEClean", STR0018) //"Fim do processo de limpeza"
return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBEDelField
Retorna campos utilizados na limpeza de tabelas
@param cAlias	Nome da tabela
@param cDataDe	Data início
@param cDataAte	Data final

@author  Márcia Junko
@version P12 
@since   03/07/2015
@param aEsp	Vetor com os campos utilizados na limpeza
/*/
//-------------------------------------------------------------------
function BIXBEDelField( cAlias, cDataDe, cDataAte )
  	local aEsp := {}

  	do case
  		case cAlias == "HK2" //Período
    		aAdd( aEsp, "HK2_DATA>='" + cDataDe + "'" )
    		aAdd( aEsp, "HK2_DATA<='" + cDataAte + "'" )

  		case cAlias == "HJ1" //Unidade de negócio
		    aAdd( aEsp, "_FILIAL" )
		    aAdd( aEsp, "_ISTCIA" )
		    aAdd( aEsp, "_LINPRO" )
		    aAdd( aEsp, "_GRPEMP" )
		    aAdd( aEsp, "_CDEMPR" )
		    aAdd( aEsp, "_UNDNEG" )

  		case cAlias == "HJ4" //Empresa
		    aAdd( aEsp, "_ISTCIA" )
		    aAdd( aEsp, "_LINPRO" )
		    aAdd( aEsp, "_GRPEMP" )
			aAdd( aEsp, "_EMPRES" )

		otherwise
			if aScan( BIXGetFato(), {|x| x[1] == cAlias} ) > 0 //Fato
		      	aAdd( aEsp, "_FILIAL" )
		      	aAdd( aEsp, "_EMPRES" )
		      	aAdd( aEsp, "_LINPRO" )
			else //Dimensão
		      	aAdd( aEsp, "_FILIAL" )
		      	aAdd( aEsp, "_ISTCIA" )
		      	aAdd( aEsp, "_LINPRO" )
		      	aAdd( aEsp, "_GRPEMP" )
		      	aAdd( aEsp, "_CDEMPR" )
		      	aAdd( aEsp, "_CDUNEG" )
    		endif
  		endcase
return aEsp