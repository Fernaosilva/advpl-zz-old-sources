// ######################################################################################
// Projeto: Dashboard
// Modulo : DB
// Fonte  : dw2dsh - Classe para execução de exportações para o Dashboard
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// ??.??.?? | 0548-Alan Candido | ???????????????????????????
// --------------------------------------------------------------------------------------

#include "bifwIncs.ch"

/*
--------------------------------------------------------------------------------------
Classe: TDW2Dsh
Uso   : Classe para execução de exportações para o Dashboard
--------------------------------------------------------------------------------------
*/
class TDW2Dsh from bifwObject
  data FConsulta
  data FCols
  data FData
  data FRows
	data faAlerts
	data FAxis

	data faStyles

	data flShowZero

  method TDW2Dsh()
	method FileType()
	method HideTotals()
	method HideEquals()
	method addStyle(acParentStyle, acAdvPLMask)
	method ShowFiltering()
	method WriteInit(anLines, aHeader, acWorksheetName, alDimOrCube) 
	method ShowHeaders()
	method ShowZero()
	method WriteFinish()
	method InfoArray()
	method DescType() 
	method WriteLn(aaCells)
	method procTable(aaCells)
	method procGraph(aaCells)
	method expAlert(alValue)
 	method addAlert(acAlertID, acMsg)
 	
 	method processExp()
 	method exportDim()
 	method exportCube()


/*
	data fcLogFile
	data fnTipo
	data fnID
	data fnIDTipo
	data fcWorkDir
	data fcFileName
	data foFileHandle
	data fcMailList
	data flMzp
	data fnLines
	data fnWriten
	data fnSentPerc
	data fbBeforeExec
	data fbAfterExec
	data flShowZero
	data flHideTotals
	data flHideEquals
	data flShowHeaders
	data flShowFiltering
	data flShowFormat
	data flPercIsInd
	data flExpAlert
	data fcFieldSeparator
	data faInfoArray


	method WorkDir(acWorkDir)
	method FileName(acValue)
	method Mzp(alValue)
	method FieldSeparator(acValue)
	method BeforeExec(abValue)
	method AfterExec(abValue)
	method MailList(acValue)
	method IDTipo(anValue)
	method ShowFormat(alValue)
	method percIsInd(alValue)
	
	method ProcessExp(abLog)
 	method ExportDim(abLog)
	method ExportCube(abLog)
*/
endclass

/*
--------------------------------------------------------------------------------------
Construtor e destrutor da classe
--------------------------------------------------------------------------------------
*/
method TDW2Dsh(aoConsulta, aoCols, aoData) class TDW2Dsh

  paramtype 0 var aoConsulta as object
  paramtype 1 var aoCols as object
  paramtype 2 var aoData as object

  ::bifwObject() 
  aAdd(::FClassesName, "TDW2DSH")
	           
	::FConsulta := aoConsulta
	::FCols := aoCols
	::FData := aoData
	if ::FConsulta:_type() == 1 //TABLE
    ::FRows := ::FData:oAddChild(TBIXMLNode():New("rows"))
  else  
    ::FRows := ::FData:oAddChild(TBIXMLNode():New("axises"))
  endif  
	
	::faStyles := {}
	::faAlerts := {} 
	
	::flShowZero := .T.
	
return

/*
--------------------------------------------------------------------------------------
Processa exportção de arquivos 
--------------------------------------------------------------------------------------
*/                               
method processExp(abLog) class TDW2Dsh
	local lOk := .t., lUpdateExport := .F.

	local cBuffer, aTypes := dwComboOptions(FILE_TYPES)
	local oExport
	
	If !(::fnTipo == EX_CON .OR. ::FileType() == FT_DIRECT_EXCEL)
		oExport := InitTable(TAB_EXPORT)
		If oExport:Seek(1, { ::fnID })
			lUpdateExport := .T.
		EndIf
	EndIf
	
	// Before
	if valType(::BeforeExec()) == "B"
		lOk := __runCB(::BeforeExec())
		if !lOk
//			eval(abLog, IPC_ERRRO, STR0002)  //"Processo de exportação cancelada pela rotina de inicialização"
			return
		endif		
	endif
	
	// Cria destino
	if ::fnTipo != EX_GRAF
//		eval(abLog, IPC_AVISO, STR0003 + ::WorkDir()+::FileName())  //"Criando arquivo destino "
		WFForceDir(::WorkDir())
		::foFileHandle := TDWFileIO():new(::WorkDir()+::FileName())
		if(!::foFileHandle:Create())
//			eval(abLog, IPC_ERRO, STR0004 + dwStr(::foFileHandle:GetError()))  //"Erro no arquivo "
			return 	
		endif
		
		// Executando consulta e gravando
		// Novos tipos de exportação deverão ter uma entrada neste bloco com EXEC APH

		cBuffer := ""          
		if ::fnTipo == EX_DIM
      ::exportDim(abLog)
   	else                                                  
     	exportQuery(TConsulta():New(::fnIDTipo, TYPE_TABLE, .t.), self)
    endif
		if ::FileType() != FT_DIRECT_EXCEL
			::foFileHandle:Close()
			// mzp
			if(::mzp())
//				eval(abLog, IPC_ETAPA, "Compactando...", 0.40)
				wfzipfile(::WorkDir()+::FileName()+aTypes[::FileType(),FT_EXT], ::WorkDir()+::FileName()+".mzp")
				FErase(::WorkDir()+::FileName())
			endif	
		Else
			::foFileHandle:Close()
    	endif
		// Fechando
//		eval(abLog, IPC_ETAPA, "Exportacäo concluida.", 1.00)
	endif
	
	if lUpdateExport
		oExport:Update( {{"dtultima", date()}, {"hrultima", time()}} )
	endif
	
	// Processando lista de e-mails

	// AfterExec
	if valType(::AfterExec()) == "B"
//		eval(abLog, IPC_PROCESSO, "Executando rotina de finalizacäo do usuario", 0.90)
		eval(::AfterExec())
//		eval(abLog, IPC_PROCESSO, "Rotina de finalizacäo do usuario executada", 0.95)
	endif

return

/*
--------------------------------------------------------------------------------------
WriteInit - Cria o gauge para acompanhamento
anLines - Numero total de linhas a serem escritas
--------------------------------------------------------------------------------------
*/
#define AGRAPHS { "BAR", "BAR", "STACKED_BAR", "STACKED_BAR", "LINE", "LINE", "PIE" }

method WriteInit(anLines, aHeader, acWorksheetName, alDimOrCube) class TDW2Dsh
  local aAux, nLen, nInd, nLen2, nInd2
  local oCol, oAux
	local aAttY := ::FConsulta:DimFieldsY()
	local aAttX := ::FConsulta:DimFieldsX()
	local aInd := ::FConsulta:Indicadores()
	local bAddCol, cTag
	
	::FAxis := {}
	if ::FConsulta:_type() == 1
    bAddCol := { |oCol, oAtt|;
      oCol:oAddChild(TBIXMLNode():New("id", oAtt:id())),;
      oCol:oAddChild(TBIXMLNode():New("title", oAtt:Desc())),;
      oCol:oAddChild(TBIXMLNode():New("size", oAtt:Tam() + oAtt:NDec())),;
      oCol:oAddChild(TBIXMLNode():New("sorteable", "false")),;
      oCol:oAddChild(TBIXMLNode():New("searchable", "false")),;
      oCol:oAddChild(TBIXMLNode():New("align", iif(oAtt:Tipo() == "N","RIGHT", "LEFT")));
    }
    cTag := "col"

    nLen := len(aAttY)
    for nInd := 1 to nLen
      eval(bAddCol, ::FCols:oAddChild(TBIXMLNode():New(cTag)), aAttY[nInd])
    next

    nLen := len(aAttX)
    for nInd := 1 to nLen
      eval(bAddCol, ::FCols:oAddChild(TBIXMLNode():New(cTag)), aAttX[nInd])
    next

  else
    bAddCol := { |oCol, oAtt|;
      oCol:oAddChild(TBIXMLNode():New("id", oAtt:id())),;
      oCol:oAddChild(TBIXMLNode():New("titleleg", oAtt:Desc())),;
      oCol:oAddChild(TBIXMLNode():New("position", "yLEFT xBOTTOM")),;
      oCol:oAddChild(TBIXMLNode():New("type", AGRAPHS[dwVal(::FConsulta:GraphClass())+1])),;
    }
    cTag := "axis"
  endif  

  nLen := len(aInd)
  for nInd := 1 to nLen
    eval(bAddCol, ::FCols:oAddChild(TBIXMLNode():New(cTag)), aInd[nInd])
  next
                             
return

/*
--------------------------------------------------------------------------------------
WriteLn
--------------------------------------------------------------------------------------
*/                               
method WriteLn(aaCells) class TDW2Dsh

  if ::FConsulta:_type() == 1 //TABLE
    ::procTable(aaCells)
  else
    ::procGraph(aaCells)
  endif
	
return

method procTable(aaCells) class TDW2Dsh
  local aAux, nLen, nInd, nLen2, nInd2
  local oRow, oCols, oAux, aCell
	local aAttY := ::FConsulta:DimFieldsY()
	local aAttX := ::FConsulta:DimFieldsX()
	local aInd := ::FConsulta:Indicadores()
	local nStep := 0
	local bAddCol := { |oCol, oAtt, xValue|;
	    oCol:oAddChild(TBIXMLNode():New("id", oAtt:id())), ;  
	    iif(empty(xValue[2]), nil, oCol:oAddChild(TBIXMLNode():New("style", xValue[2]))),;
    	oCol:oAddChild(TBIXMLNode():New("colData", xValue[1]));
  	}
  
  oRow := ::FRows:oAddChild(TBIXMLNode():New("row"))
  oCols := oRow:oAddChild(TBIXMLNode():New("cols"))

  nLen := len(aAttY)
  for nInd := 1 to nLen                                                       
    aCell := aaCells[nInd + nStep]
    eval(bAddCol, oCols:oAddChild(TBIXMLNode():New("col")), aAttY[nInd], { aCell, "" })
  next
  nStep += nLen
  
  nLen := len(aAttX)
  for nInd := 1 to nLen
    aCell := aaCells[nInd + nStep]
    eval(bAddCol, oCols:oAddChild(TBIXMLNode():New("col")), aAttX[nInd], { aCell, "" })
  next
  nStep += nLen

  nLen := len(aInd)
  for nInd := 1 to nLen
    aCell := dwToken(aaCells[nInd + nStep], "|", .f.)
    aSize(aCell,2)
    if left(aCell[1], 1) == "@"
      aCell[1] := ""
    endif  
    eval(bAddCol, oCols:oAddChild(TBIXMLNode():New("col")), aInd[nInd],  { aCell[2], aCell[1] } )
  next
	
return

method procGraph(aaCells) class TDW2Dsh
  local aAux, nLen, nInd, nLen2, nInd2

	local aAttY := ::FConsulta:DimFieldsY()
	local aInd := ::FConsulta:Indicadores()

  nLen := len(aInd)
  for nInd := 1 to nLen
    aAux := { aInd[nInd]:id(), {}, nil}
    nLen2 := len(aAttY)
    for nInd2 := 1 to nLen2
      aAdd(aAux[2], aaCells[nInd2])
    next
    aAux[2] := dwConcatWSep(" & ", aAux[2])
    aAux[3] := dwToken(aaCells[nLen2 + nInd], "|")[2]
    aAdd(::FAxis, aAux)
  next
	
return

/*
--------------------------------------------------------------------------------------
WriteFinish - Finaliza o acompanhamento da exportação
--------------------------------------------------------------------------------------
*/                               
method WriteFinish(aFooter) class TDW2Dsh
  local oAxis, oXY
  local nInd, nLen, nInd2
  local nLen2 := len(::FAxis)
  
  if ::FConsulta:_type() == 2 //GRAPHIC
    
    nLen := len(aInd)
    for nInd := 1 to nLen
    	oAxis := ::FRows:oAddChild(TBIXMLNode():New("axis"))
      	oAxis:oAddChild(TBIXMLNode():New("id", aInd[nInd]:id()))
      	oCols := oAxis:oAddChild(TBIXMLNode():New("xys"))
      	
      	for nInd2 := 1 to nLen2
        	if ::FAxis[nInd2, 1] == aInd[nInd]:id()
          		oXY := oCols:oAddChild(TBIXMLNode():New("xy"))
          		oXY:oAddChild(TBIXMLNode():New("x", ::FAxis[nInd2, 2]))
          		oXY:oAddChild(TBIXMLNode():New("y", ::FAxis[nInd2, 3]))
        	endif
      	next
    next
  endif
  
return

/*
--------------------------------------------------------------------------------------
Exporta dados da dimensão
--------------------------------------------------------------------------------------
*/                               
method ExportDim(abLog) class TDW2Dsh
  local oDim := oSigaDW:OpenDim(::fnIDTipo)
  local aHeader := {}, nTotal := oDim:recCount(), nLote
  local nRec := 0
    
  aEval(oDim:Fields(), { |x| aAdd(aHeader, x[FLD_NAME]) })

  ::writeInit(nTotal, aHeader, oDim:Alias(), .t.)

  nLote := int(nTotal / 0.05)
  if nLote == 0
     nLote := 1
  endif
  
  while !oDim:eof()                     
    nRec++
    if mod(nRec, 50) == 0
      eval(abLog, IPC_AVISO_SP, nRec, nTotal)
    endif
    ::writeLn(oDim:Record(8))
    oDim:_next()
  enddo
  
  ::writeFinish()
  
  oSigaDW:CloseDim(::fnIDTipo)
return

/*
--------------------------------------------------------------------------------------
Exporta dados do cubo
--------------------------------------------------------------------------------------
*/                               
method ExportCube(abLog) class TDW2Dsh
  local oCube := oSigaDW:OpenCube(::fnIDTipo)
  local oQuery := oCube:Query()
  local aHeader := {}, nRec := 0
  local nTotal := oQuery:recCount(), nLote

  nLote := int(nTotal / 0.05)
  if nLote == 0
     nLote := 1
  endif

  aEval(oQuery:Fields(), { |x| aAdd(aHeader, x[FLD_NAME]) })

  ::writeInit(nTotal, aHeader, oCube:Name(), .t.)

  while !oQuery:eof()
    nRec++
    if mod(nRec, 50) == 0
      eval(abLog, IPC_AVISO_SP, nRec, nTotal)
    endif
    ::writeLn(oQuery:Record(8))
    oQuery:_next()
  enddo
  
  ::writeFinish()
  
  oSigaDW:CloseCube(::fnIDTipo)
return
           
/*
--------------------------------------------------------------------------------------
Adiciona códigos de estilo
--------------------------------------------------------------------------------------
*/                               
method addStyle(acParentStyle, acAdvPLMask, acMask) class TDW2Dsh

return acAdvPLMask

/*
--------------------------------------------------------------------------------------
Adiciona mensagens de alertas
--------------------------------------------------------------------------------------
*/                               
method addAlert(acAlertID, acMsg) class TDW2Dsh
	local nPos
	
	nPos := ascan(::faAlerts, { |x| x[1] == acAlertID })

	if nPos == 0
		aAdd(::faAlerts, { acAlertID, acMsg })
		nPos := len(::faAlerts)
	endif
	
return nPos

/*
--------------------------------------------------------------------------------------
Tipo do arquivo
--------------------------------------------------------------------------------------
*/
method FileType() class TDW2Dsh
	
return 7 //FT_CSV

method HideTotals() class TDW2Dsh

return .f.

method HideEquals() class TDW2Dsh

return .f.

method ShowFiltering(alValue) class TDW2Dsh

return .f.

method ShowZero() class TDW2Dsh

return .t.

method ShowHeaders() class TDW2Dsh

return .t.

/*
--------------------------------------------------------------------------------------
Propriedade InfoArray
--------------------------------------------------------------------------------------
*/
method InfoArray() class TDW2Dsh
	
return {}

/*
--------------------------------------------------------------------------------------
Propriedade DescType()
--------------------------------------------------------------------------------------
*/
method DescType() class TDW2Dsh

return "TOTVS Dashboard"

/*
--------------------------------------------------------------------------------------
Propriedade ExpAlert
--------------------------------------------------------------------------------------
*/
method ExpAlert() class TDW2Dsh

return .t.
