#INCLUDE "RWMAKE.CH"
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    ЁPLSAUDFI  Ё Autor Ё Totvs					Ё Data Ё 07/03/11 Ё╠╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Abre o pergunte e retorna filtro conforme selecao  		  Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
User Function PLSAUDFI()
LOCAL aMatFil := {}
LOCAL cTpGui  := ""
LOCAL cTpAdm  := ""                                   
LOCAL nPos	  := 0
LOCAL cExpre  := ""
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Inicia pergunta
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
Pergunte("PLS790PERS",.T.,"ParametrizaГЦo",.T.,,.T.)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Operadora
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If !Empty(MV_PAR01)               
	cExpre := "B53_CODOPE = '" + MV_PAR01 + "'"
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B53" }) ) > 0
		aMatFil[nPos,3] += " .AND. " + cExpre
    Else
		AaDd(aMatFil,{"Operadora","B53",cExpre} )
	Endif	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Empresa
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If !Empty(MV_PAR02)
	cExpre := "SubStr(B53_MATUSU,5,4) = '" + MV_PAR02 + "'"
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B53" }) ) > 0
		aMatFil[nPos,3] += " .AND. " + cExpre
    Else
		AaDd(aMatFil, {"Empresa","B53",cExpre} )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Data Movimento De Ate
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If !Empty(MV_PAR03) .And. !Empty(MV_PAR04)
	cExpre := "B53_DATMOV >= '" + DtoS(MV_PAR03) + "' .AND. B53_DATMOV <= '" + DtoS(MV_PAR04) + "' "
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B53" }) ) > 0
		aMatFil[nPos,3] += " .AND. " + cExpre
    Else
		AaDd(aMatFil, {"MovimentaГЦo De/Ate","B53",cExpre} )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Tipo de Glosa
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If MV_PAR05 > 1
	cExpre := "'"+cValToChar( MV_PAR05-2 )+ "' $ B53_PERAUD "
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B53" }) ) > 0
		aMatFil[nPos,3] += " .AND. " + cExpre
    Else
		AaDd(aMatFil, {"Tipo de Glosa","B53",cExpre} )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Guias sem Analise
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If MV_PAR06 > 1
	cExpre := Iif(MV_PAR06 == 3,"B53_SITUAC = '0' ","B53_SITUAC <> '0' ")
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B53" }) ) > 0
		aMatFil[nPos,3] += " .AND. " + cExpre
    Else
		AaDd(aMatFil, {"Guias sem Analise","B53",cExpre } )
	Endif	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Guia sendo analisada por min
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If MV_PAR07 > 1
	cExpre := Iif(MV_PAR07 == 3,"B53_OPERAD = '" + RETCODUSR() + "' ","B53_OPERAD <> '" + RETCODUSR() + "' ")
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B53" }) ) > 0
		aMatFil[nPos,3] += " .AND. " + cExpre
    Else
		AaDd(aMatFil, {"Guias Reservada por min!","B53",cExpre } )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Departamento
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If !Empty(MV_PAR08)
	cExpre := "B53_CODDEP = '" + MV_PAR08 + "' "
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B53" }) ) > 0
		aMatFil[nPos,3] += " .AND. " + cExpre
    Else
		AaDd(aMatFil, {"Departamento","B53",cExpre } )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Tipo de Atendimento
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If MV_PAR09 > 1
	cExpre := Iif(MV_PAR09 == 3,"B53_TIPO = '5' ","B53_TIPO <> '5' ")
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B53" }) ) > 0
		aMatFil[nPos,3] += " .AND. " + cExpre
    Else
		AaDd(aMatFil, {"Tipo de Atendimento","B53",cExpre } )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Tipo da Guia
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If MV_PAR10 > 1
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Guia Odonto esta na quarta posicao e a selecao no pergunte so vai ate o 3
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	cTpGui := Iif( MV_PAR10<>3,cValToChar( MV_PAR10-1 ),cValToChar(MV_PAR10) )

	cExpre := "B53_ORIMOV = '" + cTpGui + "' "
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B53" }) ) > 0
		aMatFil[nPos,3] += " .AND. " + cExpre
    Else
		AaDd(aMatFil, {"Tipo da Guia","B53", cExpre} )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё JА Autorizada
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If MV_PAR11 > 1
	cExpre := "B53_SITUAC = '" + cValToChar( MV_PAR11-2 ) + "' "
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B53" }) ) > 0
		aMatFil[nPos,3] += " .AND. " + cExpre
    Else
		AaDd(aMatFil, {"JА Autorizada","B53",cExpre } )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Prioridade
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If MV_PAR12 > 1
	cExpre := "B53_PRIORI = '" + cValToChar( MV_PAR12-2 ) + "' " 
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B53" }) ) > 0
		aMatFil[nPos,3] += " .AND. " + cExpre
    Else
		AaDd(aMatFil, {"Prioridade","B53",cExpre} )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Numero da AutorizaГЦo
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If !Empty(MV_PAR13)
	cExpre := "B53_NUMGUI = '" + MV_PAR13 + "' "
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B53" }) ) > 0
		aMatFil[nPos,3] += " .AND. " + cExpre
    Else
		AaDd(aMatFil, {"Numero AutorizaГЦo","B53",cExpre } )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё BeneficiАrio
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If !Empty(MV_PAR14)
	cExpre := "B53_MATUSU = '" + MV_PAR14 + "' "
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B53" }) ) > 0
		aMatFil[nPos,3] += " .AND. " + cExpre
    Else
		AaDd(aMatFil, {"BeneficiАrio","B53",cExpre } )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Rede de Atendimento
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If !Empty(MV_PAR15)
	cExpre := "B53_CODRDA = '" + MV_PAR15 + "' " 
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B53" }) ) > 0
		aMatFil[nPos,3] += " .AND. " + cExpre
    Else
		AaDd(aMatFil, {"Rede de Atendimento","B53",cExpre} )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Solicitante
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If !Empty(MV_PAR16)
	AaDd(aMatFil, {"Solicitante","BD6","BD6_CDPFSO = '" + MV_PAR16 + "' " } )
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Procedimento
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If !Empty(MV_PAR17) .And. !Empty(MV_PAR18)
	AaDd(aMatFil, {"Procedimento","BD6","BD6_CODPAD = '" + MV_PAR17 + "' AND BD6_CODPRO = '" + MV_PAR18 + "'" } )
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Regime InternaГЦo
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If MV_PAR19 > 1
	cExpre := "B53_ORIMOV = '2' .AND. B53_REGINT = '" + cValToChar( MV_PAR19-2 ) + "'"
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B53" }) ) > 0
		aMatFil[nPos,3] += " .AND. " + cExpre
    Else
		AaDd(aMatFil, {"Regime InternaГЦo","B53",cExpre } )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё CondiГЦo de Atendimento
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If MV_PAR20 > 1
	cTpAdm := Iif(MV_PAR20==2,'E','U')          
	cExpre := "B53_CARINT = '" + cTpAdm + "' "
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B53" }) ) > 0
		aMatFil[nPos,3] += " .AND. " + cExpre
    Else
		AaDd(aMatFil, {"CondiГЦo de Atendimento","B53",cExpre } )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Data Agendamento
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If !Empty(MV_PAR21)   
	cExpre := "B70_DATAGE = '" + DtoS(MV_PAR21) + "' "
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B70" }) ) > 0
		aMatFil[nPos,3] += " AND " + cExpre
    Else
		AaDd(aMatFil, {"Dt. Agendamento","B70",cExpre } )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё RealizaГЦo. Confirmada
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If MV_PAR22 > 1       

	cExpre := "B70_RELCON = '" + cValToChar( MV_PAR22-2 ) + "' "
	
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B70" }) ) > 0
		aMatFil[nPos,3] += " AND " + cExpre
    Else
		AaDd(aMatFil, {"Real. Confirmada","B70",cExpre } )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Demanda
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If MV_PAR23 > 1
	cExpre := "B53_DEMAND = '" + cValToChar( MV_PAR23-2 ) + "' "
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B53" }) ) > 0
		aMatFil[nPos,3] += " .AND. " + cExpre
    Else
		AaDd(aMatFil, {"Demanda","B53",cExpre } )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Tipo de Processo
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If !Empty(MV_PAR24)

	cExpre := "B68_TPPROC = '" + MV_PAR24 + "' "

    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B68" }) ) > 0
		aMatFil[nPos,3] += " AND " + cExpre
    Else
		AaDd(aMatFil, {"Tipo de Processo","B68",cExpre } )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Segmento
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If !Empty(MV_PAR25)
	
	cExpre := "B71_SEGMEN = '" + MV_PAR25 + "' "
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B71" }) ) > 0
		aMatFil[nPos,3] += " AND " + cExpre
    Else
		AaDd(aMatFil, {"Segmento","B71",cExpre } )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё InconsistЙncia
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If MV_PAR26 > 1                                                  

	cExpre := "B72_INCONS = '" + cValToChar( MV_PAR26-1 ) + "' "
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B72" }) ) > 0
		aMatFil[nPos,3] += " AND " + cExpre
    Else
		AaDd(aMatFil, {"InconsistЙncia","B72",cExpre } )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Tipo de InconsistЙncia
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If !Empty(MV_PAR27)                             

	cExpre := "B72_TPINCO = '" + MV_PAR27 + "' "
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B72" }) ) > 0
		aMatFil[nPos,3] += " AND " + cExpre
    Else
		AaDd(aMatFil, {"Tipo de InconsistЙncia","B72",cExpre } )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Tipo de Parecer
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If MV_PAR28 > 1
	
	cExpre := "B72_TPPARE = '" + cValToChar( MV_PAR28-2 ) + "' "
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B72" }) ) > 0
		aMatFil[nPos,3] += " AND " + cExpre
    Else
		AaDd(aMatFil, {"Tipo de Parecer","B72",cExpre } )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Guias que analisei
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If MV_PAR29 > 1
	
	cExpre := Iif(MV_PAR29 == 3,"B72_OPERAD = '" + RETCODUSR() + "' ","B72_OPERAD <> '" + RETCODUSR() + "' ")
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B72" }) ) > 0
		aMatFil[nPos,3] += " AND " + cExpre
    Else
		AaDd(aMatFil, {"Guias que Analisei","B72",cExpre } )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Guias pendente de interna-saude
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If MV_PAR30 > 1

	cExpre := Iif(MV_PAR30 == 3,"B72_TPPARE = '0' ","B72_TPPARE <> '0' ")
	
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B72" }) ) > 0
		aMatFil[nPos,3] += " AND " + cExpre
    Else
		AaDd(aMatFil, {"Em Andamento na Interna-SaЗde","B72",cExpre } )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Municipio
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If !Empty(MV_PAR31)                                                       

	cExpre := "B53_CODMUN = '" + cValToChar( MV_PAR31 ) + "' "
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B53" }) ) > 0
		aMatFil[nPos,3] += " AND " + cExpre
    Else
		AaDd(aMatFil, {"Municipio","B53",cExpre } )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё InconsistЙncia por operador
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If MV_PAR32 > 1                                                  

	cExpre := "B72_INCONS = '" + cValToChar( MV_PAR32-1 ) + "' AND B72_OPERAD = '" + RETCODUSR() + "' "
    
    If ( nPos := AsCan(aMatFil,{|x| x[2] == "B72" }) ) > 0
		aMatFil[nPos,3] += " AND " + cExpre
    Else
		AaDd(aMatFil, {"Incon. por Operador","B72",cExpre } )
	EndIf	
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Ajusta filtro
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
aMatFil := aSort(aMatFil,,,{|x,y| x[2] < y[2] } )
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da Rotina															 
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
Return(aMatFil)