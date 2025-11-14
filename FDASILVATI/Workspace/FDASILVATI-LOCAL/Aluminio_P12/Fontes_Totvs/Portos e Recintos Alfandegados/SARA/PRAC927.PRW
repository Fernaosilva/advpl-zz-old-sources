#INCLUDE "TOTVS.CH"
#INCLUDE "PRCONST.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "DBINFO.CH"
#INCLUDE "PRAC927.CH"

#define INFO_ZOOM_OBJETO 2

/*/{Protheus.doc} PRAC927
@author   Aline Briesemeister Xavier
@version  P12
@since    23/07/2012
@obs      2.2.14 - Consulta por Sequencial
/*/
Function PRAC927()

	Local oDlg         := nil
	Local aFields      := {}
	Local oPanel       := nil
	Local oLayer       := nil
	Local aFilParser   := {}
	Local aCoors       := FWGetDialogSize(oMainWnd)
	Local oBrowse      := nil
	Private cAliasTb   := SGetNAlias()
	Private nColSize   := 0
	Private aStructDesc
	Private aStruct	
	Private cChave     :=' '
	Private cIndice    :=' '
	Private cDe        :=' '
	Private cAte       :=' ' 
	Private cConsultaEsp  := C927PARAM('CONSULTA_RF_ESPECIFICO')
	Private CtipPesquisa := Strim(SGetParam('PADRAO_PESQUISA_2_14'))

	DEFINE MSDIALOG oDlg PIXEL FROM aCoors[1], aCoors[2] TO aCoors[3], aCoors[4]

		oLayer := FWLayer():new()
		oLayer:init(oDlg,.T.)
		oLayer:addColumn('Col01',100,.F.)
		oLayer:addWindow('Col01','C1_Win01',STR0001,100,.T.,.F.,,,)

		oPanel  := oLayer:getWinPanel('Col01','C1_Win01')
 						//Campo, Descricao, Tipo, Tamanho  , Alias, Mascara  , Nil, Zoom            , Validacao , ValorPadrao
		Aadd(aFields, {"P1"  , STR0002 , "C" , 30        , nil  , nil      , nil, "C927ZOOM_1(o)"   , {|xConteud, o| C927VALIDA(xConteud, o) }       , nil})
				
		if (CtipPesquisa == '0' )
			Aadd(aFields, {"P2"  , STR0006 , "C" , 50        , nil  , nil      , nil, nil   , nil       , nil})			
		else
			Aadd(aFields, {"P2"  , STR0007 , "C" , 50        , nil  , nil      , nil, nil   , nil       , nil})			
		endif
		
		Aadd(aFields, {"P3"  , STR0004 , "C" , 50        , nil  , nil      , nil, nil   , nil       , nil})
		
		
		aStructDesc := C927CTMP(@aStruct)
		
		oBrowse := SCBROWSE(oPanel, cAliasTb, aFields)

		aFilParser := {}
		SAddFilPar("P1","==","%P1%",@aFilParser)
		SAddFilPar("P2","==","%P2%",@aFilParser)
		SAddFilPar("P3","==","%P3%",@aFilParser)		
		oBrowse:AddFilter(STR0002, "P1=='%P1%'.AND. P2=='%P2%' .AND. P3=='%P3%'", .T., .T.,nil,.T., aFilParser)

		oBrowse:Activate()
		DES_FIL_BW(oBrowse)//Desabilita edicao filtros

		oBrowse:oFWFilter:SetExecute({||C927FILTER(oBrowse)})

		oBrowse:oFWFilter:FilterBar(nil,.F.,.F.)

	ACTIVATE MSDIALOG oDlg CENTERED

	SDelTb(cAliasTb)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} C927FILTER
Funcao que sera executada no momento em que o filtro for acionado, para tratar as informações

@param oBrowse Variavel que contem a GRID do programa

@author  Aline Briesemeister Xavier	
@since   24/07/2012
@version P12
@protected
/*/
//-------------------------------------------------------------------
Static Function C927FILTER(oBrowse)

	Local cQuery      := "exec proc_s_campos_tab_log_w"
	Local cParams     := ""
	Local oColumn
	Local nI          := 0
	Local oFilter     := oBrowse:FWFilter()
	Local aFilter     := nil
	Local cMsg := ""
	Local cCampo := ''
	local cAlias := ''
	local cListaCampos := ''
	local aStructSelect
	local i           :=0
	local cExpress :=' '

	if !SVALFILTRO(oFilter)
		Alert(STR0005)
		return
	endif

	aFilter := oFilter:GetFilter(.T.)

	if (!C927GF(aFilter, @cParams, @cMsg))
		if (!SEmpty(cMsg))
			alert(cMsg)
		endif
		return
	endif
	
	cAlias := SGetNAlias()
	
	cQuery += " " + cParams
	conout(cQuery)
	
	dbUseArea(.T., 'TOPCONN', TCGenQry(,,cQuery),cAlias, .F., .T.)
   
   aStructDesc := {}
   aStruct := {}
   
   Aadd(aStructDesc, {cChave, 30})
   Aadd(aStruct,     {'CP1', 'C', 100, 0})
   Aadd(aStructDesc, {'Chave', 30})
   Aadd(aStruct,     {'CP2', 'C', 100, 0})

   i := 3
	While (cAlias)->(!Eof())
		cCampo := STrim((cAlias)->(FieldGet(1)))
       if ((cCampo != cChave).and.(SubStr(cCampo,1,4) != 'log_').and.(cCampo != StrTran(cChave, 'sequencial', 'id')).and.(cCampo != 'lote_filho'))
       	if ('CHAR' $ Upper(STrim((cAlias)->(FieldGet(2)))))
	    		cListaCampos := cListaCampos + "IsNull("+cCampo+", ' '),"
	    	elseif ('DATETIME' $ Upper(STrim((cAlias)->(FieldGet(2)))))
	    		cListaCampos := cListaCampos + "isnull(convert(varchar(10),"+cCampo+",103)++' '++convert(varchar(08),"+cCampo+",108),' '),"
	    	elseif ('TEXT' $ Upper(STrim((cAlias)->(FieldGet(2)))))
	    		cListaCampos := cListaCampos + "IsNull("+cCampo+", ' '),"
	    	else
	    		cListaCampos := cListaCampos + "IsNull("+cCampo+", 0),"
	    	endif
      		Aadd(aStructDesc, {cCampo, 30})
      		Aadd(aStruct,     {'CP'+STransType(i), 'C', 300, 0})
      		i++	
   		endif   		
   		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->( dbCloseArea ())
	(cAliasTb)->( dbCloseArea ())
	SDelTb(cAliasTb)
	SCriaTb(cAliasTb, aStruct)
	(cAliasTb)->(dbCloseArea())

	//cAliasTb := SGetNAlias()
	
	TcSqlExec('delete from '+cAliasTb)
	
	cQuery  = "insert into " + cAliasTb + " " 
	cQuery += " select "
    cQuery += "isNull("+cChave+", '0'), "
		
    do case
		//case cParams == 'tab_acesso'    
		case cIndice == '1'
		      cExpress += "convert(char(4),datepart(year,log_datahora)) + "    
			  cExpress += "isnull(replicate('0', 6 - len(convert(varchar," + cChave+")))"
              cExpress +=  " + convert(varchar,"+StrTran(cChave, 'sequencial', 'id')+"),'') ++ '.' ++ "
 
     	case cIndice == '2'
     	     cExpress += "convert(char(4),datepart(year,log_datahora)) + "
     	     cExpress += "isnull(replicate('0', 6 - len(convert(varchar," + cChave+")))" 
             cExpress +=  " + convert(varchar,"+StrTran(cChave, 'sequencial', 'id')+"),'') ++ '.' ++ "
       
        case cIndice == '3'
              cExpress += "convert(char(4),datepart(year,log_datahora)) + "
     		  cExpress +=  "convert(varchar,substring(" + StrTran(cChave, 'sequencial', 'id') + ",2,11)) ++ '.' ++ "
     		
     	case cIndice == '4'
     		  cExpress += "convert(varchar," + StrTran(cChave, 'sequencial', 'filho') + ") ++ '.' ++ "
     
       case cIndice == '5'
              cExpress += "convert(char(4),datepart(year,log_datahora)) + "
			  cExpress+= "isnull(replicate('0', 6 - len(convert(varchar,apr_sequencial))) + convert(varchar,apr_sequencial),'') ++ '.' ++ "
     
     	case cIndice == '8'
     	      cExpress += "convert(char(4),datepart(year,log_datahora)) + "
     		  cExpress += "isnull(replicate('0', 6 - len(convert(varchar," + cChave+")))"
             cExpress += " + convert(varchar,"+StrTran(cChave, 'sequencial', 'id')+"),'') ++ '.' ++ "
     	
     	case cIndice == '10'
     	      cExpress += "convert(char(4),datepart(year,log_datahora)) + "
     		  cExpress += "isnull(replicate('0', 6 - len(convert(varchar,rgmf_id)))+ convert(varchar,rgmf_id),'') ++ '.' ++ "
     	
     	case cIndice == '11'
     	      cExpress += "convert(char(4),datepart(year,log_datahora)) + "
     		  cExpress += "isnull(replicate('0', 6 - len(convert(varchar,hist_id)))+ convert(varchar,hist_id),'') ++ '.' ++ "
     
     	case cIndice == '12'
     	      cExpress += "convert(char(4),datepart(year,log_datahora)) + "
     		  cExpress += "isnull(replicate('0', 6 - len(convert(varchar,oitem_sequencial)))+ convert(varchar,oitem_sequencial),'') ++ '.' ++ "
		
		case cIndice == '14'
		     cExpress += "convert(char(4),datepart(year,log_datahora)) + "
			 cExpress +=  "isnull(replicate('0', 6 - len(convert(varchar,tloc_id))) + convert(varchar,tloc_id),'') ++ '.' ++ "
     
     	case cIndice == '15'
     	     cExpress += "convert(char(4),datepart(year,log_datahora)) + "
     		 cExpress += "isnull(replicate('0', 6 - len(convert(varchar,tc_id))) + convert(varchar,tc_id),'') ++ '.' ++ "
     
     	case cIndice == '16'
     	      cExpress += "convert(char(4),datepart(year,log_datahora)) + "
			  cExpress += "isnull(replicate('0', 6 - len(convert(varchar,rel_lote_sequencial)))+ convert(varchar,rel_lote_sequencial),'') ++ '.' ++ "

     	otherwise //TAB_CESV, TAB_LOTE, TAB_DOC_ENTRADA, TAB_DOC_SAIDA    
	        if cConsultaEsp <> '1'
	            //cExpress += "convert(varchar, RTRIM(convert(varchar," + StrTran(cChave, 'sequencial', 'id') + "))) ++ '.' ++ "
               if cIndice  = '6'  //TAB_CESV	               
                   cExpress += "convert(varchar, substring(cesv_id, 1, 4) + substring(cesv_id, 6, 7)) ++ '.' ++ "
				endif
				
	           if cIndice  = '7'  //TAB_LOTE
	               cExpress += "convert(varchar, RTRIM(convert(varchar," + StrTran(cChave, 'sequencial', 'id') + "))) ++ '.' ++ "
				endif
				
	           if cIndice  = '9'  //TAB_DOC_ENTRADA
	               cExpress += "convert(varchar, substring(dent_id, 1, 21) + substring(dent_id, 25, len(dent_id) - 24)) ++ '.' ++ "
				endif
				
	           if cIndice  = '13'  //TAB_DOC_SAIDA
	               cExpress += "convert(varchar, substring(dsai_id, 1, 4) + rtrim(substring(dsai_id, 6, len(dsai_id) - 4))) ++ '.' ++ "
	           endif
	        else // 1 = Específico RochaTop

	           if cIndice  = '6'  //TAB_CESV
	               cExpress += "convert(varchar,substring(" + StrTran(cChave, 'sequencial', 'id') + ",1,4)) + "+;
                                 "convert(varchar,substring(" + StrTran(cChave, 'sequencial', 'id') + ",6,7)) ++ '.' ++ "
				endif
				
	           if cIndice  = '7'  //TAB_LOTE
	               cExpress += "convert(varchar," + StrTran(cChave, 'sequencial', 'id') + ") ++ '.' ++ "
				endif
				
	           if cIndice  = '9'  //TAB_DOC_ENTRADA
	               cExpress += 'convert(varchar,substring(' + StrTran(cChave, 'sequencial', 'id') + ",1,4)) + "+;
	               "convert(varchar,substring(" + StrTran(cChave, 'sequencial', 'id') + ",6,16)) + "+;
	               "convert(varchar,substring(" + StrTran(cChave, 'sequencial', 'id') + ",25,6)) ++ '.' ++ "
				endif
				
	           if cIndice  = '13'  //TAB_DOC_SAIDA
	               cExpress += "convert(varchar,rtrim(substring(" + StrTran(cChave, 'sequencial', 'id') + ",1,4))) + "+;
	               "convert(varchar,rtrim(substring(" + StrTran(cChave, 'sequencial', 'id') + ",6,25))) ++ '.' ++ "
	           endif
	       	           
			endif
		end	     		
  
    cExpress += "isnull(replicate('0', 2 - len(convert(varchar, log_registro))) + convert(varchar, log_registro),'') "
    cQuery += cExpress + " as Chave, "
    cQuery += cListaCampos
    cQuery += "' ' as D_E_L_E_T, "
    cQuery += "ROW_NUMBER() OVER(ORDER BY "+cChave+" ASC) AS R_E_C_N_O_ "
    cQuery += " from "
    cQuery += "   sara_log.." +StrTran(cParams,"'")
	cQuery += " where "
	  
	if CtipPesquisa == '0'
      cQuery += cChave + " between " + cDe +" and " + cAte
    else
      cQuery += cExpress+" between " + "'"+cDe+"' and '"+cAte+"'"
    endif
    cQuery += " order by "
    cQuery += cChave + ", "
    cQuery += ' log_registro'	
	
	TcSqlExec(cQuery) 
	DbUseArea(.T.,'TOPCONN',cAliasTb,cAliasTb,.T.,.F.)

	nColSize := Len(oBrowse:aColumns) 
	for nI := 1 to nColSize
		oBrowse:DelColumn(nI)
	next
	nColSize := Len(aStruct)

	for nI := 1 to nColSize
		oColumn := nil
		
		cCampo := STransType(aStruct[nI][1])
		cCampo := "{|| "+cCampo+"}"

		oColumn := FWBrwColumn():New()
		oColumn:SetData(&(cCampo))
		oColumn:SetTitle(aStructDesc[nI][1])
		oColumn:SetSize(aStructDesc[nI][2])

		oBrowse:SetColumns({oColumn})
	next

	oBrowse:UpdateBrowse()

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} C927GF
Processa os filtros para recuperar os parametros para as procedures

@param aFilter Informacoes selecionadas pelo usuario
@param cParams Variavel que retornara os parametros da procedure
@param cMsg Variavel que retorna mensagem de erro caso houver

@author  Aline Briesemeister Xavier
@since   24/07/2012
@version P12
@protected
/*/
//-------------------------------------------------------------------
static function C927GF(aFilter, cParams, cMsg)

	if (aFilter == nil .OR. empty(aFilter))
		cMsg := ""
		return .F.
	endif

	cParams += "'"+STransType(aFilter[1][4][3][1])+"'"
	cDe  = STrim(STransType(aFilter[1][4][6][1]))
	cAte =	STrim(STransType(aFilter[1][4][9][1]))
return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} C927ZOOM
Funcao que seleciona o ZOOM para a tabela

@param oObj Objeto que o resultado do zoom ira retornar
@param nTipoZoom Variavel que distingue o tipo de zoom uilizado

@author  Aline Briesemeister Xavier
@since   24/07/2012
@version P12
@protected
/*/
//-------------------------------------------------------------------
Function C927ZOOM_1(oObj)
	Local aZoom := {}
	Local aRetZoom := {}

	aZoom := SZoomTb()
	aRetZoom := PRAC938(aZoom)
	if !SEmpty(aRetZoom)
		oObj:cText := aRetZoom[2]		
		cChave:=aRetZoom[1]
		cIndice:=aRetZoom[3]
	else
		oObj:cText := nil
	endif

return
//-------------------------------------------------------------------
/*/{Protheus.doc} C927CTB
Funcao que cria a estrutura da tabela

@param aStruct Variave que retornara a estrutura dos campos da tabela
@return aStructDesc Variavel que retornara a descricao dos campos da tabela

@author  Aline Briesemeister Xavier
@since   24/07/2012
@version P12
@protected
/*/
//-------------------------------------------------------------------
static function C927CTMP()  
                      
	aStructDesc := {     ;
	    {STR0002 , 10}, ;
	    {STR0002 , 10}, ;
	    {STR0002 , 10} ;
	}

	aStruct := {    ;
	    {'CP1' ,'C',100 ,0}, ;
	    {'CP2' ,'C',100 ,0}, ;
	    {'CP3' ,'C',100 ,0} ;
	}
         
	SDelTb(cAliasTb)
	SCriaTb(cAliasTb, aStruct)
return aStructDesc 

function C927VALIDA(xConteud, o)
	Local aZooom := SZoomTb()
	Local aPos := 1

	if !Empty(xConteud)
		aPos := Ascan(aZooom[INFO_ZOOM_OBJETO], {|x,y| (x[2] == STrim(xConteud)) })
		if aPos > 0
			cChave := aZooom[INFO_ZOOM_OBJETO][aPos][1]
			cIndice := aZooom[INFO_ZOOM_OBJETO][aPos][4]			
		endif		
	endif
return (aPos > 0)

//-----------------------------------
/*{Protheus.doc}
Retorna parametro SARA

@author Marcelo Nunes
@version P12
@Since	12/04/13
@obs Esta funcao retorna o valor configurado no parametro no sistema SARA
*/
//-----------------------------------

static Function C927PARAM(cParam)
   Local tTabParam := GetNextAlias()
   //Local cParam := ""
   cQuery :=     " SELECT  "
   cQuery +=            " PARAM_VALOR AS PARAMETRO"
   cQuery +=       " FROM TAB_PARAMETRO"
   cQuery +=      " WHERE PARAM_DESC = '"+cParam+"'"
   cQuery := ChangeQuery(cQuery)
   DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),tTabParam,.F.,.T.)

   DbSelectArea(tTabParam)
   cParam := AllTrim((tTabParam)->PARAMETRO)
   (tTabParam)->(DbCloseArea())
Return cParam
