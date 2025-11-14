#include 'Topconn.ch'
#include 'tbiconn.ch'
/**********************************************************************************/
/** Programas de preenchimento dos indicadores do SGI - IP                       **/
/** Autor : Marcelo Bomura Abe													 **/
/** Requisitante : Armando T. Buchina											 **/
/** Data de Criação : 08/08/06													 **/
/** Ambiente : Protheus 8  													     **/
/** Módulo : SigaSGI 															 **/
/**********************************************************************************/

/**********************************************************************************/
/* Função SGIIP_01                                                                */
/* Indicador : Número de Rejeições pelo Líder, por programador                    */
/* Objetivo : Retornar o número de rejeições pelo líder por programador           */ 
/* Parâmetros: 1.Código Analista(obrigat.):Array (xxxx_1)                         */
/*             2.Data Alvo  ( obrigat.  )                                         */
/*                                                                                */
/* Retorno : [n][1]=''                                                            */
/*           [n][2]=Cód.Ind   RETORNA USUARIO_1                                   */
/*           [n][3]=Data Alvo                                                     */
/*           [n][4]=Valor Real                                                    */
/*           [n][5]=Nil                                                           */
/*           [n][6]=Nil                                                           */
/*           [n][7]=Nil                                                           */
/**********************************************************************************/
Function SGIIP_01(dData)
Local cQuery:='',aRet:={}

   ConOut("Iniciando SGIIP_01")
   //Caso não informe data, pego do mês corrente
   if dData=Nil  
      dData:= '01/'+Str(Month(dData))+Str(Year(dData))
   endif

   cQuery += " SELECT ZXD_IDUSER,COUNT(*) QUANT FROM " + RetSQLName('ZXD')  
   cQuery += " WHERE MONTH(ZXD_DATA) = "+STR(MONTH(dData))
   cQuery += " AND YEAR(ZXD_DATA) = "+STR(YEAR(dData))
   cQuery += " AND ZXD_IDUSER  <> ''"
   cQuery += " Group By ZXD_IDUSER "
                                            	
   TcQuery cQuery New Alias "TRB" 
   dbSelectArea("TRB") 
   
   While !Eof() 
     aadd(aRet,{'',ALLTRIM(ZXD_IDUSER)+'_1',dData,STR(QUANT),,,})
     ConOut(ZXD_IDUSER)
     ConOut(dData)
     Conout(STR(QUANT))
     ConOut('')
     dbskip()
   end
   
   dbCloseArea()
   ConOut("Finalizando SGIIP_01")
       
Return aRet

/**********************************************************************************/
/* Função SGIIP_02                                                                */
/* Indicador : Número de Analistas por área                                       */
/* Objetivo : Retornar o número de analistas por GDP                              */ 
/* Parâmetros: 0.Cód. Indicador (obrigat.):Array                                  */
/* Parâmetros: 1.Código GDP     (obrigat.):Array                                  */
/*             2.Data Alvo      opc. Default:dDatabase                            */
/*                                                                                */
/* Retorno : [n][1]=''                                                            */
/*           [n][2]=Cód.Ind                                                       */
/*           [n][3]=Data Alvo                                                     */
/*           [n][4]=Valor Real                                                    */
/*           [n][5]=Nil                                                           */
/*           [n][6]=Nil                                                           */
/*           [n][7]=Nil                                                           */
/* Tabelas : AE8: Recursos dos Projetos											  */	
/**********************************************************************************/
Function SGIIP_02(dData)
Local cQuery:='',aRet:={}

   ConOut("Iniciando SGIIP_02")
   
   cQuery += " SELECT AE8_EQUIP, COUNT(*) ANALISTAS "
   cQuery += " FROM "
   cQuery += RetSQLName('AE8')+" AE8 "
   cQuery += " Group By AE8_EQUIP "
   
   TcQuery cQuery New Alias "TRB" 
   dbSelectArea("TRB")
   dbGotop()
   While !Eof() 
   
     if Substr(AE8_EQUIP,1,2) <> 'N3' 
        dbskip()
        loop       
     endif    
     
     aadd(aRet,{'',ALLTRIM(AE8_EQUIP)+'_01',dData,Str(ANALISTAS),,,})
 
     dbSkip()
   End
   dbCloseArea()   
   ConOut("Finalizando SGIIP_02")
   
Return aRet

/**********************************************************************************/
/* Função SGIIP_03                                                                */
/* Indicador : Bops Novos abertos por N4                                          */
/* Objetivo : Retornar o número de Bops NOVOS abertos por N4 por GDP              */ 
/* Parâmetro: 1. Data Alvo  ( obrigat.  )                                         */
/*                                                                                */
/* Retorno : [n][1]=''                                                            */
/*           [n][2]=Cód.Ind                                                       */
/*           [n][3]=Data Alvo                                                     */
/*           [n][4]=Valor Real                                                    */
/*           [n][5]=Nil                                                           */
/*           [n][6]=Nil                                                           */
/*           [n][7]=Nil                                                           */
/**********************************************************************************/     
Function SGIIP_03(dData)
Local cQuery:='',aRet:={}

   ConOut("Iniciando SGIIP_03")
   
   //Caso não informe data, pego do mês corrente
   if dData=Nil  
      dData:= '01/'+Str(Month(dData))+Str(Year(dData))
   endif

   cQuery += " SELECT ZXD_AREA,COUNT(*) QUANT FROM " + RetSQLName('ZXD')
   cQuery += " WHERE MONTH(ZXD_DATA) = "+STR(MONTH(dData))
   cQuery += " AND YEAR(ZXD_DATA) = "+STR(YEAR(dData))
   cQuery += " AND ZXD_ORIGEM = 'N4' AND ZXD_IDUSER ='' "
   cQuery += " Group By ZXD_AREA "
                                            	
   TcQuery cQuery New Alias "TRB" 
   dbSelectArea("TRB") 
   
   While !Eof() 
     aadd(aRet,{'',ALLTRIM(ZXD_AREA)+'_NOVOSN4',dData,STR(QUANT),,,})
     ConOut(ZXD_AREA)
     dbskip()
   end
   dbCloseArea()   
   ConOut("Finalizando SGIIP_03")    
Return aRet

/**********************************************************************************/
/* Função SGIIP_04                                                                */
/* Indicador : Bops REJEITADOS por N4                                             */
/* Objetivo : Retornar o número de Bops REJEITADOS por N4 por GDP                 */ 
/*             1.Data Alvo  ( obrigat.  )                                         */

/*                                                                                */
/* Retorno : [n][1]=''                                                            */
/*           [n][2]=Cód.Ind                Area_REJEITADON4                       */
/*           [n][3]=Data Alvo                                                     */
/*           [n][4]=Valor Real                                                    */
/*           [n][5]=Nil                                                           */
/*           [n][6]=Nil                                                           */
/*           [n][7]=Nil                                                           */
/**********************************************************************************/     
Function SGIIP_04(dData)
Local cQuery:='',aRet:={}

   ConOut("Iniciando SGIIP_04")
   
   //Caso não informe data, pego do mês corrente
   if dData=Nil  
      dData:= '01/'+Str(Month(dData))+Str(Year(dData))
   endif

   cQuery += " SELECT ZXD_AREA,COUNT(*) QUANT FROM " + RetSQLName('ZXD')
   cQuery += " WHERE MONTH(ZXD_DATA) = "+STR(MONTH(dData))
   cQuery += " AND YEAR(ZXD_DATA) = "+STR(YEAR(dData))
   cQuery += " AND ZXD_ORIGEM = 'N4' AND ZXD_IDUSER <> '' "
   cQuery += " Group By ZXD_AREA "
                                            	
   TcQuery cQuery New Alias "TRB" 
   dbSelectArea("TRB") 
   
   While !Eof() 
     aadd(aRet,{'',ALLTRIM(ZXD_AREA)+'_REJEITADOSN4',dData,STR(QUANT),,,})
     ConOut(ZXD_AREA)
     dbskip()
   end                          
   dbCloseArea()
   ConOut("Finalizando SGIIP_04")    
Return aRet


/**********************************************************************************/
/* Função SGIIP_05                                                                */
/* Indicador : Número total de Bops válidos por GDP                                       */
/* Objetivo : Retornar o número total de Bops por GDP                             */ 
/* Parâmetros: 0.Cód. Indicador (obrigat.):Array                                  */
/* Parâmetros: 1.Código GDP     (obrigat.):Array                                  */
/*             2.De  ( obrigat.  )                                                */
/*             3.Até ( obrigat.  )                                                */
/*                                                                                */
/* Retorno : [n][1]=''                                                            */
/*           [n][2]=Cód.Ind                                                       */
/*           [n][3]=Data Alvo                                                     */
/*           [n][4]=Valor Real                                                    */
/*           [n][5]=Nil                                                           */
/*           [n][6]=Nil                                                           */
/*           [n][7]=Nil                                                           */
/**********************************************************************************/     
Function SGIIP_05(dData)
Local cQuery:='',aRet:={}
          
   ConOut("Iniciando SGIIP_05")

   //Caso não informe data, pego do mês corrente
   if dData=Nil  
      dData:= '01/'+Str(Month(dData))+Str(Year(dData))
   endif

   cQuery += " SELECT ZZ7_AREA, COUNT(*) QUANT FROM "+ RetSQLName('ZZ7')
   cQuery += " WHERE MONTH(ZZ7_DATA) = "+STR(MONTH(dData))
   cQuery += " AND YEAR(ZZ7_DATA) = "+STR(YEAR(dData))
   cQuery += " AND ZZ7_STATUS <> 'R' "
   cQuery += " Group By ZZ7_AREA "
                                            	
   TcQuery cQuery New Alias "TRB" 
   dbSelectArea("TRB") 
   
   While !Eof() 
     aadd(aRet,{'',ALLTRIM(ZZ7_AREA)+'_TOTBOPS',dData,STR(QUANT),,,})
     dbskip()
   end       
   dbCloseArea()   
   ConOut("Finalizando SGIIP_05") 
Return aRet 

/**********************************************************************************/
/* Função SGIIP_06                                                                */
/* Indicador : Tempo Médio de Detecção e correção de Defeitos                     */
/* Objetivo : Retornar o Tempo Médio de Detecção e correção de Defeitos por GDP   */ 
/* Parâmetros: 0.Cód. Indicador (obrigat.):Array                                  */
/* Parâmetros: 1.Código GDP     (obrigat.):Array                                  */
/*             2.De  ( obrigat.  )                                                */
/*             3.Até ( obrigat.  )                                                */
/*             4.Tipo (1-Erro Fatal, 2-Erro Não Fatal )                           */
/* Retorno : [n][1]=''                                                            */
/*           [n][2]=Cód.Ind                                                       */
/*           [n][3]=Data Alvo                                                     */
/*           [n][4]=Valor Real                                                    */
/*           [n][5]=Nil                                                           */
/*           [n][6]=Nil                                                           */
/*           [n][7]=Nil                                                           */
/**********************************************************************************/     
Function SGIIP_06(dData0)

local aFatal := {}
local aRet := {}
local nAchou := 0
local x,i
local dDataIni
local dDataFim
local cQuery := ""
local cChave := ""
local cInd2TRB := CriaTrab(Nil, .F.)
local __DWFer:={}
local nDias:=0

    ConOut("Iniciando SGIIP_06")
    
   	aadd(__DWFer,CTOD('01/24/2005'))
	aadd(__DWFer,CTOD('01/25/2005'))
	aadd(__DWFer,CTOD('02/07/2005'))
	aadd(__DWFer,CTOD('02/08/2005'))
	aadd(__DWFer,CTOD('02/09/2005'))
	aadd(__DWFer,CTOD('03/25/2005'))
	aadd(__DWFer,CTOD('04/21/2005'))
	aadd(__DWFer,CTOD('04/22/2005'))
	aadd(__DWFer,CTOD('05/26/2005'))
	aadd(__DWFer,CTOD('05/27/2005'))
	aadd(__DWFer,CTOD('09/07/2005'))
	aadd(__DWFer,CTOD('10/12/2005'))
	aadd(__DWFer,CTOD('11/02/2005'))
	aadd(__DWFer,CTOD('11/14/2005'))
	aadd(__DWFer,CTOD('11/15/2005'))
	aadd(__DWFer,CTOD('01/25/2006'))
	aadd(__DWFer,CTOD('02/27/2006'))
	aadd(__DWFer,CTOD('02/28/2006'))
	aadd(__DWFer,CTOD('02/29/2006'))
	aadd(__DWFer,CTOD('04/14/2006'))
	aadd(__DWFer,CTOD('04/21/2006'))
	aadd(__DWFer,CTOD('05/01/2006'))
	aadd(__DWFer,CTOD('06/15/2006'))
	aadd(__DWFer,CTOD('09/07/2006'))
	aadd(__DWFer,CTOD('10/12/2006'))
	aadd(__DWFer,CTOD('11/02/2006'))
	aadd(__DWFer,CTOD('11/15/2006'))
    
	ChkFile("ZZ7")	// Lotes de Apontamento de Faltas
	ChkFile("ZZI")	// Itens dos Lotes

	dData0 := if(empty(dData0),dDataBase,dData0)
	dDataIni := ctod('01/'+strZero(month(dData0),2)+'/'+str(year(dData0),4))
	if(month(dData0)+1 > 12)
		dDataFim := ctod('01/01/'+str(year(dData0)+1,4)) -1
	else
		dDataFim := ctod('01/'+strZero((month(dData0)+1),2)+'/'+str(year(dData0),4)) -1
	endif

	dbSelectArea("ZZ7")
	dbSelectArea("ZZI")
	IndRegua("ZZI",cInd2TRB,"ZZI_FILIAL+ZZI_NBOPS+ZZI_VERSAO+DTOS(ZZI_DTBOPS)+ZZI_HRBOPS",,,"")
	dbClearIndex()

	cQuery := "SELECT ZZI_DTBOPS, ZZI_HRBOPS, ZZI_NBOPS, ZZI_NUMPRC, ZZI_VERSAO, ZZ7_AREA, ZZI_FILIAL, ZZ7_NUMPRC, ZZ7_VERSAO, ZZ7_DTCQ, ZZ7_STATUS, ZZ7_TPOCOR "
	cQuery += "  from "+RetSQLName("ZZI")+" ZZI, "+RetSQLName("ZZ7")+" ZZ7, "
	cQuery += "WHERE ZZI_DTBOPS >= '"+dTos(dDataIni)+"' AND ZZI_DTBOPS <= '" + dTos(dDataFim)+"' AND ZZI_NBOPS <> '      '"
	cQuery += " AND ZZI_NBOPS = ZZ7_NUMPRC AND ZZI_VERSAO = ZZ7_VERSAO"
	cQuery += " AND ZZ7_TPOCOR='001' AND ZZ7_STATUS = 'E' "
	cQuery += " AND ZZ7_DTCQ<>'        '"
	cQuery += " AND ZZI.D_E_L_E_T_ = ' ' AND ZZ7.D_E_L_E_T_ = ' '"
	cQuery += " ORDER BY ZZI_FILIAL+ZZI_NUMPRC+ZZI_DTBOPS+ZZI_HRBOPS"
	cQuery := ChangeQuery(cQuery)

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T. )

	cChave := ""
	while !eof()
		if(cChave != ZZI_NBOPS+ZZI_VERSAO)
			if(ZZI->(dbSeek(xFilial("ZZI")+TRB->(ZZI_NBOPS+ZZI_VERSAO),.t.)) .and. ZZI->ZZI_DTBOPS >= dDataIni .and. ZZI->ZZI_DTBOPS <= dDataFim )
				nAchou := aScan(aFatal, {|x| x[1]== TRB->(ZZ7_AREA)})
                nDias:=0
  				For i = 0 to stod(ZZ7_DTCQ) - sTod(ZZI_DTBOPS)
		        	if Ascan(__DWFer,stod(ZZI_DTBOPS) + i) = 0 .and. DOW(stod(ZZI_DTBOPS) + i) <> 1 .and. Dow(stod(ZZI_DTBOPS) + i) <> 7
    	      			nDias:=nDias+1
		    	    endif
			    Next
			    if nDias > 0
    	  			nDias := nDias-1
	   			Endif				
//				nDias := stod(ZZ7_DTCQ) - sTod(ZZI_DTBOPS) + 1
				
				if(nAchou>0)
					aFatal[nAchou][2] := aFatal[nAchou][2]+nDias
					aFatal[nAchou][3] := aFatal[nAchou][3]+1
				else	
					aAdd(aFatal,{TRB->(ZZ7_AREA),nDias,1})
				endif
			endif
		endif
		cChave := ZZI_NBOPS+ZZI_VERSAO
		dbSkip()
	endDo
	TRB->(dbCloseArea())
	for x:=1 to len(aFatal)
		aaDD(aRet,{"",alltrim(aFatal[x][1])+"_DETEC_FATAL",dData0,Str(aFatal[x][2] / aFatal[x][3],10,2),,,})
	next

	//Varredura dos Não fatais
	aFatal := {}
	cQuery := "SELECT ZZI_DTBOPS, ZZI_HRBOPS, ZZI_NBOPS, ZZI_NUMPRC, ZZI_VERSAO, ZZ7_AREA, ZZI_FILIAL, ZZ7_NUMPRC, ZZ7_VERSAO, ZZ7_DTCQ, ZZ7_STATUS, ZZ7_TPOCOR "
	cQuery += "  from "+RetSQLName("ZZI")+" ZZI, "+RetSQLName("ZZ7")+" ZZ7, "
	cQuery += "WHERE ZZI_DTBOPS >= '"+dTos(dDataIni)+"' AND ZZI_DTBOPS <= '" + dTos(dDataFim)+"' AND ZZI_NBOPS <> '      '"
	cQuery += " AND ZZI_NBOPS = ZZ7_NUMPRC AND ZZI_VERSAO = ZZ7_VERSAO"
	cQuery += " AND ZZ7_TPOCOR='002' AND ZZ7_STATUS = 'E' "
	cQuery += " AND ZZ7_DTCQ<>'        '"
	cQuery += " AND ZZI.D_E_L_E_T_ = ' ' AND ZZ7.D_E_L_E_T_ = ' '"
	cQuery += " ORDER BY ZZI_FILIAL+ZZI_NUMPRC+ZZI_DTBOPS+ZZI_HRBOPS"
	cQuery := ChangeQuery(cQuery)

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T. )

	cChave := ""
	while !eof()
		if(cChave != ZZI_NBOPS+ZZI_VERSAO)
			if( ZZI->(dbSeek( xFilial("ZZI")+TRB->(ZZI_NBOPS+ZZI_VERSAO),.t.)) .and. ZZI->ZZI_DTBOPS >= dDataIni .and. ZZI->ZZI_DTBOPS <= dDataFim)
				nAchou := aScan(aFatal, {|x| x[1]== TRB->(ZZ7_AREA)})
			    nDias:=0
  				For i = 0 to stod(ZZ7_DTCQ) - sTod(ZZI_DTBOPS)
		        	if Ascan(__DWFer,stod(ZZI_DTBOPS) + i) = 0 .and. DOW(stod(ZZI_DTBOPS) + i) <> 1 .and. Dow(stod(ZZI_DTBOPS) + i) <> 7
    	      			nDias:=nDias+1
		    	    endif
			    Next
			    if nDias > 0
    	  			nDias := nDias-1
	   			Endif				

//				nDias := stod(ZZ7_DTCQ) - sTod(ZZI_DTBOPS) + 1
				if(nAchou>0)
					aFatal[nAchou][2] := aFatal[nAchou][2]+nDias
					aFatal[nAchou][3] := aFatal[nAchou][3]+1
				else	
					aAdd(aFatal,{TRB->(ZZ7_AREA),nDias,1})
				endif
			endif
		endif
		cChave := ZZI_NBOPS+ZZI_VERSAO
		dbSkip()
	endDo
	TRB->(dbCloseArea())
	for x:=1 to len(aFatal)
		aaDD(aRet,{"",alltrim(aFatal[x][1])+"_DETEC_NAO_FATAL",dData0,Str(aFatal[x][2] / aFatal[x][3],10,2),,,})
	next

    ZZI->(dbClearIndex())
    ConOut("Finalizando SGIIP_06")    
return (aRet)

/**********************************************************************************/
/* Função SGIIP_07                                                                */
/* Indicador : SLA Atendido                                                       */
/* Objetivo : SLA Atendido por GDP                                                */ 
/* Parâmetros: 0.Cód. Indicador (obrigat.):Array                                  */
/* Parâmetros: 1.Código GDP     (obrigat.):Array                                  */
/*             2.De  ( obrigat.  )                                                */
/*             3.Até ( obrigat.  )                                                */
/*             4.Tipo (1-Erro Fatal, 2-Erro Não Fatal )                           */
/* Retorno : [n][1]=''                                                            */
/*           [n][2]=Cód.Ind                                                       */
/*           [n][3]=Data Alvo                                                     */
/*           [n][4]=Valor Real                                                    */
/*           [n][5]=Nil                                                           */
/*           [n][6]=Nil                                                           */
/*           [n][7]=Nil                                                           */
/**********************************************************************************/     
Function SGIIP_07(dData0)
local __DWFer:={}
local aSla := {}
local aRet := {}
local nAchou := 0
local x,i
local dDataIni
local dDataFim
local cQuery := "" , nDias:=0

    ConOut("Iniciando SGIIP_07")
    
	aadd(__DWFer,CTOD('01/24/2005'))
	aadd(__DWFer,CTOD('01/25/2005'))
	aadd(__DWFer,CTOD('02/07/2005'))
	aadd(__DWFer,CTOD('02/08/2005'))
	aadd(__DWFer,CTOD('02/09/2005'))
	aadd(__DWFer,CTOD('03/25/2005'))
	aadd(__DWFer,CTOD('04/21/2005'))
	aadd(__DWFer,CTOD('04/22/2005'))
	aadd(__DWFer,CTOD('05/26/2005'))
	aadd(__DWFer,CTOD('05/27/2005'))
	aadd(__DWFer,CTOD('09/07/2005'))
	aadd(__DWFer,CTOD('10/12/2005'))
	aadd(__DWFer,CTOD('11/02/2005'))
	aadd(__DWFer,CTOD('11/14/2005'))
	aadd(__DWFer,CTOD('11/15/2005'))
	aadd(__DWFer,CTOD('01/25/2006'))
	aadd(__DWFer,CTOD('02/27/2006'))
	aadd(__DWFer,CTOD('02/28/2006'))
	aadd(__DWFer,CTOD('02/29/2006'))
	aadd(__DWFer,CTOD('04/14/2006'))
	aadd(__DWFer,CTOD('04/21/2006'))
	aadd(__DWFer,CTOD('05/01/2006'))
	aadd(__DWFer,CTOD('06/15/2006'))
	aadd(__DWFer,CTOD('09/07/2006'))
	aadd(__DWFer,CTOD('10/12/2006'))
	aadd(__DWFer,CTOD('11/02/2006'))
	aadd(__DWFer,CTOD('11/15/2006'))

	ChkFile("ZZ7")

	dData0 := if(empty(dData0),dDataBase,dData0)
	dDataIni := ctod('01/'+strZero(month(dData0),2)+'/'+str(year(dData0),4))
	if(month(dData0)+1 > 12)
		dDataFim := ctod('01/01/'+str(year(dData0)+1,4)) -1
	else
		dDataFim := ctod('01/'+strZero((month(dData0)+1),2)+'/'+str(year(dData0),4)) -1
	endif

	dbSelectArea("ZZ7")
	dbSetOrder(3) //Data do Bops

	cQuery := "SELECT ZZ7_FILIAL, ZZ7_AREA, ZZ7_DATA, ZZ7_DTCONF, ZZ7_DTGER, ZZ7_NUMPRC, ZZ7_VERSAO, ZZ7_STATUS, ZZ7_TPOCOR, ZZ7_IDPASS "
	cQuery += " FROM "+RetSQLName("ZZ7")+" ZZ7, "
	cQuery += "WHERE ZZ7_STATUS <> 'R' AND ZZ7_DATA >='"+dTos(dDataIni)+"' AND ZZ7_DATA <= '" + dTos(dDataFim)+"'"
	cQuery += " AND ZZ7_TPOCOR = '001' "
	cQuery += " AND (ZZ7_DTCONF <>'        ' OR (ZZ7_DTGER <> '        ' AND ZZ7_DTANA <>'        ') ) "
	cQuery += " AND (ZZ7_IDPASS > '000010' OR ZZ7_IDPASS = '000004') "
	cQuery += " AND (ZZ7_CODCLI <> '99401' AND ZZ7_CODCLI <> '99701') "
	cQuery += " AND ZZ7.D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY ZZ7_FILIAL+ZZ7_AREA+ZZ7_NUMPRC+ZZ7_DATA"
	cQuery := ChangeQuery(cQuery)

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T. )

	while !eof()
		
		nAchou := aScan(aSla, {|x| x[1]== TRB->(ZZ7_AREA)})
        nDias:=0
		if(!empty(ZZ7_DTCONF))
			For i = 0 to stod(ZZ7_DTCONF) - stod(ZZ7_DATA)
		        if Ascan(__DWFer,stod(ZZ7_DATA) + i) = 0 .and. DOW(stod(ZZ7_DATA) + i) <> 1 .and. Dow(stod(ZZ7_DATA) + i) <> 7
    	      		nDias:=nDias+1
	    	    endif
		    Next
		    if nDias > 0
    	  		nDias := nDias-1
   			Endif		
		else
			For i = 0 to stod("ZZ7_DTGER") - stod("ZZ7_DATA")
		        if Ascan(__DWFer,stod("ZZ7_DATA") + i) = 0 .and. DOW(stod("ZZ7_DATA") + i) <> 1 .and. Dow(stod("ZZ7_DATA") + i) <> 7
    	      		nDias:=nDias+1
	    	    endif
		    Next
		    if nDias > 0
    	  		nDias := nDias-1
   			Endif				
		endif 
		
		if(nAchou>0)
		    if nDias <= 4 
  			   aSla[nAchou][2] := aSla[nAchou][2]+1
  			endif  
			aSla[nAchou][3] := aSla[nAchou][3]+1
		else
		    if nDias <= 4
 			   aAdd(aSla,{TRB->(ZZ7_AREA),1,1})
 			else                               
  			   aAdd(aSla,{TRB->(ZZ7_AREA),0,1})
  			endif   
		endif                     
		
		dbSkip()
		
	endDo
	TRB->(dbCloseArea())
	for x:=1 to len(aSla)
	    If aSla[x][3]<>0 
  		   aaDD(aRet,{"",alltrim(aSla[x][1])+"_SLA_ERROFAT",dData0,Str(aSla[x][2] / aSla[x][3] * 100),,,})
  		else                                                                                              
		   aaDD(aRet,{"",alltrim(aSla[x][1])+"_SLA_ERROFAT",dData0,"100",,,})  		
		endif   
	next

	//Varredura dos Não fatais
	aSla := {}
	cQuery := "SELECT ZZ7_FILIAL, ZZ7_AREA, ZZ7_DATA, ZZ7_DTCONF, ZZ7_DTGER, ZZ7_NUMPRC, ZZ7_VERSAO, ZZ7_STATUS, ZZ7_TPOCOR, ZZ7_IDPASS "
	cQuery += " FROM "+RetSQLName("ZZ7")+" ZZ7, "
	cQuery += "WHERE ZZ7_STATUS <> 'R' AND ZZ7_DATA >='"+dTos(dDataIni)+"' AND ZZ7_DATA <= '" + dTos(dDataFim)+"'"
	cQuery += " AND ZZ7_TPOCOR = '002'"
	cQuery += " AND (ZZ7_DTCONF <>'        ' OR (ZZ7_DTGER <> '        ' AND ZZ7_DTANA <>'        ') ) "
	cQuery += " AND (ZZ7_IDPASS > '000010' OR ZZ7_IDPASS = '000004') "
	cQuery += " AND ZZ7.D_E_L_E_T_ = ' '"
	cQuery += " ORDER BY ZZ7_FILIAL+ZZ7_AREA+ZZ7_NUMPRC+ZZ7_DATA"
	cQuery := ChangeQuery(cQuery)

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TRB", .F., .T. )

	while !eof()

		nAchou := aScan(aSla, {|x| x[1]== TRB->(ZZ7_AREA)})
		nDias:=0
		if(!empty(ZZ7_DTCONF))
			For i = 0 to stod(ZZ7_DTCONF) - stod(ZZ7_DATA)
		        if Ascan(__DWFer,stod(ZZ7_DATA) + i) = 0 .and. DOW(stod(ZZ7_DATA) + i) <> 1 .and. Dow(stod(ZZ7_DATA) + i) <> 7
    	      		nDias:=nDias+1
	    	    endif
		    Next
		    if nDias > 0
    	  		nDias := nDias-1
   			Endif		
		else
			For i = 0 to stod(ZZ7_DTGER) - stod(ZZ7_DATA)
		        if Ascan(__DWFer,stod(ZZ7_DATA) + i) = 0 .and. DOW(stod(ZZ7_DATA) + i) <> 1 .and. Dow(stod(ZZ7_DATA) + i) <> 7
    	      		nDias:=nDias+1
	    	    endif
		    Next
		    if nDias > 0
    	  		nDias := nDias-1
   			Endif				
		endif
		if(nAchou>0)      
		    if nDias <= 10
  			   aSla[nAchou][2] := aSla[nAchou][2]+1
  			endif   
			aSla[nAchou][3] := aSla[nAchou][3]+1
		else                           		
		    if nDias <= 10
 			   aAdd(aSla,{TRB->(ZZ7_AREA),1,1})
 			else                               
  			   aAdd(aSla,{TRB->(ZZ7_AREA),0,1})
  			endif   
		endif
		dbSkip()
	endDo
	TRB->(dbCloseArea())
	for x:=1 to len(aSla)
	    if aSla[x][3] <> 0 
 		   aaDD(aRet,{"",alltrim(aSla[x][1])+"_SLA_ERRONAOFAT",dData0,Str(aSla[x][2] / aSla[x][3] * 100),,,})
 		else
 		   aaDD(aRet,{"",alltrim(aSla[x][1])+"_SLA_ERRONAOFAT",dData0,"100",,,})
 		endif   
	next


    ConOut("Finalizando SGIIP_07")	
return aRet

/**********************************************************************************/
/* Função SGIIP_08                                                                */
/* Indicador : Número de Rejeições pelo Líder por GDP                             */
/* Objetivo : Retornar o número de rejeições pelo líder por GDP                   */ 
/* Parâmetros: 1.Data Alvo  ( obrigat.  )                                         */
/*                                                                                */
/* Retorno : [n][1]=''                                                            */
/*           [n][2]=Cód.Ind   RETORNA USUARIO_1                                   */
/*           [n][3]=Data Alvo                                                     */
/*           [n][4]=Valor Real                                                    */
/*           [n][5]=Nil                                                           */
/*           [n][6]=Nil                                                           */
/*           [n][7]=Nil                                                           */
/**********************************************************************************/
Function SGIIP_08(dData)
Local cQuery:='',aRet:={}

   ConOut("Iniciando SGIIP_08")
   //Caso não informe data, pego do mês corrente
   if dData=Nil  
      dData:= '01/'+Str(Month(dData))+Str(Year(dData))
   endif

   cQuery += " SELECT ZXD_AREA,COUNT(*) QUANT FROM " + RetSQLName('ZXD')  
   cQuery += " WHERE MONTH(ZXD_DATA) = "+STR(MONTH(dData))
   cQuery += " AND YEAR(ZXD_DATA) = "+STR(YEAR(dData))
   cQuery += " AND ZXD_IDUSER  <> ''"
   cQuery += " Group By ZXD_AREA Order By ZXD_AREA "
                                            	
   TcQuery cQuery New Alias "TRB" 
   dbSelectArea("TRB") 
   
   While !Eof() 
     aadd(aRet,{'',ALLTRIM(ZXD_AREA)+'_REJTOTAL',dData,STR(QUANT),,,})
     ConOut(ZXD_AREA)
     dbskip()
   end

   dbCloseArea()   
   ConOut("Finalizando SGIIP_08")
       
Return aRet

/**********************************************************************************/
/* Função SGIIP_09                                                                */
/* Indicador : Número total de Bops de erro (FATAL e NÃO FATAL) por GDP           */
/* Objetivo : Retornar o número total de Bops por GDP                             */ 
/* Parâmetros: 0.Cód. Indicador (obrigat.):Array                                  */
/* Parâmetros: 1.Código GDP     (obrigat.):Array                                  */
/*             2.De  ( obrigat.  )                                                */
/*             3.Até ( obrigat.  )                                                */
/*                                                                                */
/* Retorno : [n][1]=''                                                            */
/*           [n][2]=Cód.Ind                                                       */
/*           [n][3]=Data Alvo                                                     */
/*           [n][4]=Valor Real                                                    */
/*           [n][5]=Nil                                                           */
/*           [n][6]=Nil                                                           */
/*           [n][7]=Nil                                                           */
/**********************************************************************************/     
Function SGIIP_09(dData)
Local cQuery:='',aRet:={}
          
   ConOut("Iniciando SGIIP_09")

   //Caso não informe data, pego do mês corrente
   if dData=Nil  
      dData:= '01/'+Str(Month(dData))+Str(Year(dData))
   endif

   cQuery += " SELECT ZZ7_AREA, COUNT(*) QUANT FROM "+ RetSQLName('ZZ7')
   cQuery += " WHERE MONTH(ZZ7_DATA) = "+STR(MONTH(dData))
   cQuery += " AND YEAR(ZZ7_DATA) = "+STR(YEAR(dData))
   cQuery += " AND (ZZ7_TPOCOR = '001' OR ZZ7_TPOCOR='002')
   cQuery += " AND ZZ7_STATUS <> 'R' " 
   cQuery += " Group By ZZ7_AREA "
                                            	
   TcQuery cQuery New Alias "TRB" 
   dbSelectArea("TRB") 
   
   While !Eof() 
     aadd(aRet,{'',ALLTRIM(ZZ7_AREA)+'_ERROS',dData,STR(QUANT),,,})
     dbskip()
   end       
   dbCloseArea()   
   ConOut("Finalizando SGIIP_09") 
Return aRet 


Function SGIIP_10(dData)
Local cQuery:='',aRet := {},aTotBops:={}, aTotRej:={},nAchou,i,cDataI,cDataF

   ConOut("Iniciando SGIIP_10")

   //Caso não informe data, pego do mês corrente
   if dData=Nil  
      dData:= '01/'+Str(Month(dData))+Str(Year(dData))
   endif
   
   cDataI:=Alltrim(Str(Year(dData)))+Alltrim(Strzero(Month(dData),2))+'01'
   cDataF:=Alltrim(Str(Year(dData)))+Alltrim(Strzero(Month(dData),2))+'31'

   //Pego o total de bops de cada analista resolvidos no mês
   cQuery += " SELECT ZZ7_IDUSER USERCODE, COUNT(*) BOPS FROM ZZ7000"
   cQuery += " WHERE ZZ7_DTANA BETWEEN '"+cDataI+"' and '"+cDataF+"'"
   cQuery += " AND ZZ7_STATUS <> 'R' "
   cQuery += " AND ZZ7000.D_E_L_E_T_ <> '*' "     
   cQuery += " Group By ZZ7_IDUSER "
                                            	
   TcQuery cQuery New Alias "TRB" 
   dbSelectArea("TRB") 
   While !Eof() 
     aadd(aTotBops,{Alltrim(TRB->USERCODE),TRB->BOPS})
     dbskip()
   End

   dbCloseArea()   
   //Pego o total de bops rejeitado de cada analista
   cQuery := ''	
   cQuery += " SELECT ZXD_IDUSER USERCODE,COUNT(*) REJ FROM ZXD000 "
   cQuery += " WHERE ZXD_DATA BETWEEN '"+cDataI+"' and '"+cDataF+"'"
   cQuery += " AND ZXD_IDUSER  <> ''"
   cQuery += " AND ZXD000.D_E_L_E_T_ <> '*' "
   cQuery += " Group By ZXD_IDUSER "
                                            	
   TcQuery cQuery New Alias "TRB" 
   dbSelectArea("TRB") 
   
   While !Eof() 
     nAchou := aScan(aTotBops, {|x| x[1]== Alltrim(TRB->USERCODE)})
     If nAchou <> 0 
        aadd(aTotRej,{Alltrim(TRB->USERCODE)+'_1',TRB->REJ,aTotBops[nAchou][2]})    
     else                                                                   
        aadd(aTotRej,{Alltrim(TRB->USERCODE)+'_1',TRB->REJ,0})    
     endif               
     dbskip()
   End
   dbCloseArea()   
   
   For i:=1 to len(aTotRej)                                           
      if aTotRej[i][3] <>  0
	     aadd(aRet,{'',aTotRej[i][1],dData,STR((aTotRej[i][2]/aTotRej[i][3])*100),,,})
	  else   
	     aadd(aRet,{'',aTotRej[i][1],dData,STR(0),,,})  
	  endif   
   Next i
       
Return aRet

/**********************************************************************************/
/* Função SGIIP_11                                                                */
/* Indicador : % de rejeição por ÁREA                                             */
/* Objetivo : Fórmula : (Bops em solução/fechados / Número de bops realizados)*100*/ 
/* Parâmetros:dData     (obrigat.):Data                                           */
/* Obs : Traz todas as rejeições (N1,N3,N4)                                       */
/* Retorno : [n][1]=''                                                            */
/*           [n][2]=Cód.Ind                                                       */
/*           [n][3]=Data Alvo                                                     */
/*           [n][4]=Valor Real                                                    */
/*           [n][5]=Nil                                                           */
/*           [n][6]=Nil                                                           */
/*           [n][7]=Nil                                                           */
/**********************************************************************************/     
Function SGIIP_11(dData)
Local cQuery:='',aRet := {},aTotBops:={}, aTotRej:={},nAchou,i, cDataI, cDataF

   ConOut("Iniciando SGIIP_11")

   //Caso não informe data, pego do mês corrente
   if dData=Nil  
      dData:= '01/'+Str(Month(dData))+Str(Year(dData))
   endif
   
   cDataI:=Alltrim(Str(Year(dData)))+Alltrim(Strzero(Month(dData),2))+'01'
   cDataF:=Alltrim(Str(Year(dData)))+Alltrim(Strzero(Month(dData),2))+'31'


   //Pego o total de bops de cada analista resolvidos no mês
   cQuery += " SELECT ZZ7_AREA AREA, COUNT(*) BOPS FROM ZZ7000,SA9000"
   cQuery += " WHERE ZZ7_DTANA BETWEEN '"+cDataI+"' and '"+cDataF+"'"
   cQuery += " AND A9_USUARIO=ZZ7_IDUSER AND ZZ7_STATUS <> 'R' "
   cQuery += " AND ZZ7000.D_E_L_E_T_ <> '*' AND SA9000.D_E_L_E_T_ <> '*' "
   cQuery += " AND A9_AREA=ZZ7_AREA"
   cQuery += " Group By ZZ7_AREA "
  
   TcQuery cQuery New Alias "TRB" 
   dbSelectArea("TRB") 
   While !Eof() 
     aadd(aTotBops,{Alltrim(TRB->AREA),TRB->BOPS})
     dbskip()
   End

   dbCloseArea()   
   //Pego o total de bops rejeitado de cada área
   cQuery := ''	
   cQuery += " SELECT ZXD_AREA AREA,COUNT(*) REJ FROM ZXD000,SA9000 "
   cQuery += " WHERE ZXD_DATA BETWEEN '"+cDataI+"' and '"+cDataF+"'"
   cQuery += " AND ZXD_IDUSER <> '' AND ZXD_IDUSER=A9_USUARIO AND ZXD_AREA=A9_AREA"
   cQuery += " AND ZXD000.D_E_L_E_T_ <> '*' AND SA9000.D_E_L_E_T_ <> '*'"   
   cQuery += " Group By ZXD_AREA "
                                            	
   TcQuery cQuery New Alias "TRB" 
   dbSelectArea("TRB") 
   
   While !Eof() 
     nAchou := aScan(aTotBops, {|x| x[1]== Alltrim(TRB->AREA)})
     If nAchou <> 0 
        aadd(aTotRej,{Alltrim(TRB->AREA)+'_1',TRB->REJ,aTotBops[nAchou][2]})    
     else                                                                   
        aadd(aTotRej,{Alltrim(TRB->AREA)+'_1',TRB->REJ,0})    
     endif               
     dbskip()
   End
   dbCloseArea()   
   
   For i:=1 to len(aTotRej)                                           
      if aTotRej[i][3] <>  0
	     aadd(aRet,{'',aTotRej[i][1],dData,STR((aTotRej[i][2]/aTotRej[i][3])*100),,,})
	  else   
	     aadd(aRet,{'',aTotRej[i][1],dData,STR(0),,,})  
	  endif   
   Next i
       
Return aRet

/**********************************************************************************/
/**********************************************************************************/
/**********************************************************************************/
/*      Funções para uso nos INDICADORES IP DA QUALIDADE / ENGENHARIA			  */
/**********************************************************************************/
/**********************************************************************************/
/**********************************************************************************/
Function IP_M2(dData)  //Rejeição de Tarefas no Monitor de tarefas. Retorna as rejeições pelos líderes de N3,de toda área
                       //Dividir cada valor de cada mês pelo número de analistas passado pela Maurren
Local cQuery:='',aRet:={},cDataI,cDataF

   ConOut("Iniciando IP_M2")
   //Caso não informe data, pego do mês corrente
   if dData=Nil  
      dData:= '01/'+Str(Month(dData))+Str(Year(dData))
   endif
   
   cDataI:=Alltrim(Str(Year(dData)))+Alltrim(Strzero(Month(dData),2))+'01'
   cDataF:=Alltrim(Str(Year(dData)))+Alltrim(Strzero(Month(dData),2))+'31'

   cQuery += " SELECT COUNT(*) QUANT FROM ZXD000"  
   cQuery += " WHERE ZXD_DATA BETWEEN '"+cDataI+"' and '"+cDataF+"'"
   cQuery += " AND ZXD_IDUSER  <> '' AND ZXD_ORIGEM = 'N3'"
   cQuery += " AND ZXD000.D_E_L_E_T_ <> '*'
                                            	
   TcQuery cQuery New Alias "TRB" 
   dbSelectArea("TRB") 
   
   While !Eof() 
     aadd(aRet,{'','REJEICOES_N3',dData,STR(QUANT),,,})
     ConOut(dData)
     Conout(STR(QUANT))
     ConOut('')
     dbskip()
   end
   
   dbCloseArea()
   ConOut("Finalizando IP_M2")
Return aRet       

Function IP_M3(dData)  //Rejeição de patch emergencial por parte do cliente. Retrabalhos gerados via Help desk
					   //Dividir pelo número de bops resolvidos no mês, pela área IP. Pegar os números da consulta Bops-Tabela
Local cQuery:='',aRet:={}, cDataI,cDataF

   ConOut("Iniciando IP_M3")
   //Caso não informe data, pego do mês corrente
   if dData=Nil  
      dData:= '01/'+Str(Month(dData))+Str(Year(dData))
   endif

   cDataI:=Alltrim(Str(Year(dData)))+Alltrim(Strzero(Month(dData),2))+'01'
   cDataF:=Alltrim(Str(Year(dData)))+Alltrim(Strzero(Month(dData),2))+'31'

   cQuery += " SELECT COUNT(*) QUANT FROM ZXD000"  
   cQuery += " WHERE ZXD_DATA BETWEEN '"+cDataI+"' and '"+cDataF+"'"
   cQuery += " AND ZXD_ORIGEM = 'N1'"
   cQuery += " AND ZXD000.D_E_L_E_T_ <> '*'   
                                            	
   TcQuery cQuery New Alias "TRB" 
   dbSelectArea("TRB") 
   
   While !Eof() 
     aadd(aRet,{'','REJEICOES_N1',dData,STR(QUANT),,,})
     ConOut(dData)
     Conout(STR(QUANT))
     ConOut('')
     dbskip()
   end
   
   dbCloseArea()
   ConOut("Finalizando IP_M3")
Return aRet       
                                                                                    
Function IP_M4(dData)  //Rejeição da Alteração por N4 - Nova Versão. Bops Novos
  					   //Dividir cada mês pelo número de fontes passado pela Mauren
Local cQuery:='',aRet:={}, cDataI,cDataF

   ConOut("Iniciando IP_M4")
   //Caso não informe data, pego do mês corrente
   if dData=Nil  
      dData:= '01/'+Str(Month(dData))+Str(Year(dData))
   endif

   cDataI:=Alltrim(Str(Year(dData)))+Alltrim(Strzero(Month(dData),2))+'01'
   cDataF:=Alltrim(Str(Year(dData)))+Alltrim(Strzero(Month(dData),2))+'31'

   cQuery += " SELECT COUNT(*) QUANT FROM ZXD000"  
   cQuery += " WHERE ZXD_DATA BETWEEN '"+cDataI+"' and '"+cDataF+"'"
   cQuery += " AND ZXD_ORIGEM = 'N4' AND ZXD_IDUSER = ''"
   cQuery += " AND ZXD000.D_E_L_E_T_ <> '*'   
                                            	
   TcQuery cQuery New Alias "TRB" 
   dbSelectArea("TRB") 
   
   While !Eof() 
     aadd(aRet,{'','REJEICOES_N4_NOVOS',dData,STR(QUANT),,,})
     ConOut(dData)
     Conout(STR(QUANT))
     ConOut('')
     dbskip()
   end
   
   dbCloseArea()
   ConOut("Finalizando IP_M4")
Return aRet       

Function IP_M5(dData)  //Rejeição da Alteração por N4 - Reprovados
					   //Dividir pelo número de bops resolvidos no mês, pela área IP. Pegar os números da consulta Bops-Tabela
Local cQuery:='',aRet:={}, cDataI,cDataF

   ConOut("Iniciando IP_M5")
   //Caso não informe data, pego do mês corrente
   if dData=Nil  
      dData:= '01/'+Str(Month(dData))+Str(Year(dData))
   endif

   cDataI:=Alltrim(Str(Year(dData)))+Alltrim(Strzero(Month(dData),2))+'01'
   cDataF:=Alltrim(Str(Year(dData)))+Alltrim(Strzero(Month(dData),2))+'31'

   cQuery += " SELECT COUNT(*) QUANT FROM ZXD000"  
   cQuery += " WHERE ZXD_DATA BETWEEN '"+cDataI+"' and '"+cDataF+"'"
   cQuery += " AND ZXD_ORIGEM = 'N4' AND ZXD_IDUSER <> ''"
   cQuery += " AND ZXD000.D_E_L_E_T_ <> '*'   
                                            	
   TcQuery cQuery New Alias "TRB" 
   dbSelectArea("TRB") 
   
   While !Eof() 
     aadd(aRet,{'','REJEICOES_N4_REJ',dData,STR(QUANT),,,})
     ConOut(dData)
     Conout(STR(QUANT))
     ConOut('')
     dbskip()
   end
   
   dbCloseArea()
   ConOut("Finalizando IP_M5")
Return aRet       



/**********************************************************************************/
/*                          Funções chamadas pelo SGI							  */
/**********************************************************************************/

User function IP_01
Local i,j,aAux:={},aRet:={}
   If Select("SX6") =0 
      Prepare Environment Empresa '99' Filial '01'
   endif   
   
   For i:=1 to 12 
   
      aAux:={}
      aAux:=SGIIP_01(CTOD('01/'+str(i)+'/2007'))

      For j:=1 to Len(aAux)
        AAdd(aRet,aAux[j])
      Next j
      
   next i      
   
Return aRet

User function IP_02
Local i,j,aAux:={},aRet:={}

   If Select("SX6") =0 
      Prepare Environment Empresa '99' Filial '01'
   endif   
   
   For i:=1 to 12 
   
      aAux:={}
      aAux:=SGIIP_02(CTOD('01/'+str(i)+'/2007'))

      For j:=1 to Len(aAux)
        AAdd(aRet,aAux[j])
      Next j
      
   next i      

   ConOut(len(aRet))	
Return aRet
                   
User function IP_03
Local i,j,aAux:={},aRet:={}
   If Select("SX6") =0 
      Prepare Environment Empresa '99' Filial '01'
   endif   
   
   For i:=1 to 12 
   
      aAux:={}
      aAux:=SGIIP_03(CTOD('01/'+str(i)+'/2007'))

      For j:=1 to Len(aAux)
        AAdd(aRet,aAux[j])
      Next j
      
   next i      
   
Return aRet

User function IP_04
Local i,j,aAux:={},aRet:={}
   If Select("SX6") =0 
      Prepare Environment Empresa '99' Filial '01'
   endif   

   For i:=1 to 12 
   
      aAux:={}
      aAux:=SGIIP_04(CTOD('01/'+str(i)+'/2007'))

      For j:=1 to Len(aAux)
        AAdd(aRet,aAux[j])
      Next j
      
   next i      
   
Return aRet

User function IP_05        
Local i,j,aAux:={},aRet:={}
   If Select("SX6") =0 
      Prepare Environment Empresa '99' Filial '01'
   endif   

   For i:=1 to 12 
   
      aAux:={}
      aAux:=SGIIP_05(CTOD('01/'+str(i)+'/2007'))

      For j:=1 to Len(aAux)
        AAdd(aRet,aAux[j])
      Next j
      
   next i      
   
Return aRet
                                   
User function IP_06
Local i,j,aAux:={},aRet:={}
   If Select("SX6") =0 
      Prepare Environment Empresa '99' Filial '01'
   endif   

   For i:=1 to 12 
   
      aAux:={}
      aAux:=SGIIP_06(CTOD('01/'+str(i)+'/2007'))

      For j:=1 to Len(aAux)
        AAdd(aRet,aAux[j])
      Next j
      
   next i      
     
Return aRet

User function IP_07
Local i,j,aAux:={},aRet:={}
   If Select("SX6") =0 
      Prepare Environment Empresa '99' Filial '01'
   endif   
   
   For i:=1 to 12
   
      aAux:={}
      aAux:=SGIIP_07(CTOD('01/'+str(i)+'/2007'))

      For j:=1 to Len(aAux)
        AAdd(aRet,aAux[j])
      Next j
      
   next i      
      
Return aRet

User function IP_08
Local i,j,aAux:={},aRet:={}
   If Select("SX6") =0 
      Prepare Environment Empresa '99' Filial '01'
   endif   
   
   For i:=1 to 12 
   
      aAux:={}
      aAux:=SGIIP_08(CTOD('01/'+str(i)+'/2007'))

      For j:=1 to Len(aAux)
        AAdd(aRet,aAux[j])
      Next j
      
   next i      

Return aRet

User function IP_09
Local i,j,aAux:={},aRet:={}
   If Select("SX6") =0 
      Prepare Environment Empresa '99' Filial '01'
   endif   
   
   For i:=1 to 12 
   
      aAux:={}
      aAux:=SGIIP_09(CTOD('01/'+str(i)+'/2007'))

      For j:=1 to Len(aAux)
        AAdd(aRet,aAux[j])
      Next j
      
   next i      

Return aRet

User function IP_10                           	
Local i,j,aAux:={},aRet:={}
   If Select("SX6") =0 
      Prepare Environment Empresa '99' Filial '01'
   endif   
   
   For i:=1 to 12 
   
      aAux:={}
      aAux:=SGIIP_10(CTOD('01/'+str(i)+'/2007'))

      For j:=1 to Len(aAux)
        AAdd(aRet,aAux[j])
      Next j
      
   next i      

Return aRet

User function IP_11                           	
Local i,j,aAux:={},aRet:={}
   If Select("SX6") =0 
      Prepare Environment Empresa '99' Filial '01'
   endif   
   
   For i:=1 to 12 
   
      aAux:={}
      aAux:=SGIIP_11(CTOD('01/'+str(i)+'/2007'))

      For j:=1 to Len(aAux)
        AAdd(aRet,aAux[j])
      Next j
      
   next i      

Return aRet

User function IP_M2                           	
Local i,j,aAux:={},aRet:={}
   If Select("SX6") =0 
      Prepare Environment Empresa '99' Filial '01'
   endif   
   
   For i:=1 to 12 
   
      aAux:={}
      aAux:=IP_M2(CTOD('01/'+str(i)+'/2007'))

      For j:=1 to Len(aAux)
        AAdd(aRet,aAux[j])
      Next j
      
   next i      
Return aRet

User function IP_M3                           	
Local i,j,aAux:={},aRet:={}
   If Select("SX6") =0 
      Prepare Environment Empresa '99' Filial '01'
   endif   
   
   For i:=1 to 12 
   
      aAux:={}
      aAux:=IP_M3(CTOD('01/'+str(i)+'/2007'))

      For j:=1 to Len(aAux)
        AAdd(aRet,aAux[j])
      Next j
      
   next i      
Return aRet

User function IP_M4                           	
Local i,j,aAux:={},aRet:={}
   If Select("SX6") =0 
      Prepare Environment Empresa '99' Filial '01'
   endif   
   
   For i:=1 to 12 
   
      aAux:={}
      aAux:=IP_M4(CTOD('01/'+str(i)+'/2007'))

      For j:=1 to Len(aAux)
        AAdd(aRet,aAux[j])
      Next j
      
   next i      
Return aRet

User function IP_M5                           	
Local i,j,aAux:={},aRet:={}
   If Select("SX6") =0 
      Prepare Environment Empresa '99' Filial '01'
   endif   
   
   For i:=1 to 12 
   
      aAux:={}
      aAux:=IP_M5(CTOD('01/'+str(i)+'/2007'))

      For j:=1 to Len(aAux)
        AAdd(aRet,aAux[j])
      Next j
      
   next i      
Return aRet

