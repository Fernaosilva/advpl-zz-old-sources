#INCLUDE "TOTVS.CH"

/*
{Protheus.doc} PLSMILE
RdMake padrao para utilização de importacao/exportacao da rotina MILE

A declaracao do usuario deve seguir abaixa da PLSMILE

@author Alexander Santos
@since 7/04/2014
@version P11
*/
user function PLSRDMILE()
return(.t.)

/*/ Declaração de funcaoes do usuario /*/
user function MBD4VR(xA,xB)
local cRet := '0'

//valor fraciona
if len(xB)>30
	if xA == 'F'
		cRet := substr(xB,1,8)+"."+substr(xB,9,3)	
	elseIf xA == 'V'
		cRet := substr(xB,12,8)+"."+substr(xB,20,3)
	else
		cRet := substr(xB,23,8)+"."+substr(xB,31,3)
	endIf
//valor nao fracionado
else
	if xA == 'F'
		cRet := substr(xB,1,8)+"."+substr(xB,9,2)	
	elseIf xA == 'V'
		cRet := substr(xB,11,8)+"."+substr(xB,19,2)
	else
		cRet := substr(xB,21,8)+"."+substr(xB,29,2)	
	endIf
endif

return(cRet)


//Pre execucao
user function PLSMPREE()
local aInLay	:= paramixb[1]//Com ou sem interface e o nome do layout
local aInfo		:= paramixb[2]//Vetor com informacoes adicionais
local aDef		:= paramixb[3]//Vetor com definicoes do layout
local oModel	:= paramixb[4]//Modelo de dados preenchido

return(oModel)

//Pos execucao
user function PLSMPOSE()
local aInLay	:= paramixb[1]//Com ou sem interface e o nome do layout
local aInfo		:= paramixb[2]//Vetor com informacoes adicionais
local aDef		:= paramixb[3]//Vetor com definicoes do layout
local oModel	:= paramixb[4]//Modelo de dados preenchido
local lErrImp	:= paramixb[5]//Erro na importacao .t. = erro na importacao, .f. nao tem erro

return()

//Trata dados
user function PLSMTRAD()
local aInLay	:= paramixb[1]//Com ou sem interface e o nome do layout
local aInfo		:= paramixb[2]//Vetor com informacoes adicionais
local aDef		:= paramixb[3]//Vetor com definicoes do layout
local oModel	:= paramixb[4]//Modelo de dados preenchido
local nPos		:= 0
local nI		:= 0
local dDatVIni	:= StoD('')
local dDatVFin	:= StoD('')
local cTable	:= ''
local cLayout	:= aInLay[2]
local oModelD	:= nil
local aStruct	:= aInfo[4]
local aSaveLine := fwSaveRows()

do case
	case cLayout != 'CBHPM'
		if (nPos := ascan(aStruct,{|x| x[4] == 'BD4_VIGINI'}) ) > 0
			cIdModel 	:= aStruct[nPos,1]
			dDatVIni 	:= aStruct[nPos,5]
			dDatVFin	:= dDatVIni - 1
			cTable		:= aStruct[nPos,6]
			oModelD  	:= oModel:getModel(cIdModel)
			
			if oModelD:isInserted() .and. oModelD:length()>1
				
				for nI:=1 to oModelD:length()
					
					oModelD:goLine(nI)
					
					if !empty(oModelD:getValue('BD4_VIGINI')) .and. empty(oModelD:getValue('BD4_VIGFIM')) 

						//necessario para validacao de campo
						BD4->(dbGoTo(oModelD:getDataid(nI)))
						regToMemory(cTable,.f.)

						oModelD:setValue('BD4_VIGFIM',dDatVFin)
					endIf
				
				next
				
			endIf
		endIf
endCase
	
fwRestRows(aSaveLine)

return(oModel)

//Valida Operacao
user function PLSMVALO()
local aInLay		:= paramixb[1]//Com ou sem interface e o nome do layout
local aInfo		:= paramixb[2]//Vetor com informacoes adicionais
local aDef		:= paramixb[3]//Vetor com definicoes do layout
local oModel		:= paramixb[4]//Modelo de dados preenchido
local nI,nY		:= 0
local nPos		:= 0
local nIniArray	:= 0
local cLayout		:= aInLay[2]
local cTable		:= 'BD4'
local nValRef		:= 0
local cField		:= ''
local xConteudo	:= ''
local cUnidade	:= ''
local oModelD		:= nil
local aMatLine	:= aInfo[3]
local aStruct		:= aInfo[4]
local aAux		:= {}
local aSaveLine 	:= fwSaveRows()
local lRet		:= .t.

do case
	//validacao CBHPM e AMB (AMB9092 ou AMB9699)
	case cLayout == 'CBHPM' .or. cLayout == 'AMB9092' .or. cLayout == 'AMB9699'
		//posiciona no primeiro registro da tabela
		if ( nIniArray := ascan(aStruct,{|x| x[6] == cTable}) ) > 0
		
			oModelD := oModel:getModel(aStruct[nIniArray,1])
			
			if cLayout == 'CBHPM'
				
				for nI:=6 to len(aMatLine)
					if ( nValRef := val(strTran(alltrim(aMatLine[nI]),',','.')) ) != 0
						do case
							case nI==6
								cUnidade = 'UCO'
							case nI==7
								cUnidade =	 'AUX'
							case nI==8
								cUnidade =	 'PAP'
							case nI==9
								cUnidade =	 'FIL'
							otherWise
								loop	
						endCase
						
						aadd(aAux,{cUnidade,nValRef})
					endIf
				next
				
			elseIf cLayout == 'AMB9092' .or. cLayout == 'AMB9699'
				
				for nI:=4 to len(aMatLine)
					if ( nValRef := val(strTran(alltrim(aMatLine[nI]),',','.')) ) != 0
						do case
							case nI==4
								cUnidade = iif(cLayout == 'AMB9699','COR','COP')
							case nI==5
								cUnidade =	 'AUX'
							case nI==6
								cUnidade =	 iif(cLayout == 'AMB9699','PAR','PA')
							case nI==7
								cUnidade =	 'FIL'
							otherWise
								loop	
						endCase
						
						aadd(aAux,{cUnidade,nValRef})
					endIf
				next
			endIf

			//alimenta o modelo
			for nI:=1 to len(aAux)
		
				cUnidade 	:= aAux[nI,1]
				nValRef 	:= aAux[nI,2]
						
				if !oModelD:isEmpty()						
					oModelD:addLine()
				endIf	
				if (lRet := oModelD:isInserted())
				
					for nY:=nIniArray to len(aStruct) 	
						cField		:= aStruct[nY,4]
						xConteudo	:= aStruct[nY,5]
						
						if cField == "BD4_CODIGO" 
							xConteudo	:= cUnidade
						elseIf cField == "BD4_VALREF"
							xConteudo	:= nValRef
						elseIf cField == "BD4_PORMED"
							xConteudo	:= ''
						endIf 
						
						if !(lRet := oModelD:setValue(cField, xConteudo))
							exit
						endIf	
					next	
				endIf
				
				if lRet
					if !(lRet := oModel:vldData())
						exit
					endIf	
				endIf
			next
		endIf	
endCase

fwRestRows(aSaveLine)

return(lRet)

//Valida linha a linha apos extração de conteudo
user function PLSMPEXE()
local aReg 		:= paramixb[1]//{cIdModel,cUnico,cType,cField,xConteudo,cTable,nIni,nFim,lSeparador,oModel,lRet}
local lRet 		:= .t.
local cIdModel	:= ''
local oModel		:= ''
local oModelD		:= nil
local nValRef		:= 0
local nPos		:= 0
local nI			:= 0

if len(aReg)>0 .and. len(aReg[1])>3 
	if (nPos := aScan(aReg,{|x| x[4] == 'BD4_VALREF'}))>0
	
		cIdModel	:= aReg[nPos,1]
		oModel		:= aReg[nPos,10]
		
		oModel:activate()
		
		oModelD := oModel:getModel(cIdModel)
		
		for nI:=1 to oModelD:length()
			oModelD:goLine(nI)
			if !empty(oModelD:getValue('BD4_VIGINI')) .and. empty(oModelD:getValue('BD4_VIGFIM'))
				nValRef := oModelD:getValue('BD4_VALREF')
			endIf	
		next
	
		lRet := aReg[nPos,5] > 0 .and. nValRef <> aReg[nPos,5]
		
		oModel:deActivate()
	endIf
endIf

return(lRet)

//valida linha do registro pai (aborta inclusao do registro pai e filho) caso necessario para validar incluisao do pai conforme dados do filho.
user function PLSMPMES()
local aReg := paramixb[1]//Conteudo da linha com campos
local nPos := 0
local lRet := .t.

if (nPos := aScan(aReg,{|x| x[1] == '__VALREF'}))>0
	lRet := aReg[nPos,2] > 0
endIf	

return(lRet)


//dados da movimentacao (contas medicas)
user function PLMOVMI()
local nI			:= 0
local cChaveReg 	:= ''
local cChaveDad 	:= ''
local cErro		:= ''
local aDadCon		:= paramixb[1] //Dados no canal
local aDados		:= {}
local aItens		:= {}
local aBD7		:= {}
local aIte		:= {}
local aMatInfo	:= {}
local aCriticas	:= {}

if Type('___aMatBWT') == 'U'
	BWT->(dbGoTop())     
	BWT->(dbSeek(Xfilial("BWT")))
	
	___aMatBWT := {}
	while !BWT->(eof()) .and. xFilial("BWT") == BWT->BWT_FILIAL
		aadd(___aMatBWT,{ BWT->BWT_CODOPE,BWT->BWT_CODPAR,BWT->BWT_CODEDI } )
	BWT->(dbSkip())
	endDo
	
endIf


for nI:=1 to len(aDadCon)

	if aDadCon[nI,1] == 'CAB'
		aDados := aDadCon[nI,2]
	else

		aIte 	:= aDadCon[nI,2]
		cPosPro:= PLSRETDAD(aIte,'POSPRO','')
		
		if !empty(cPosPro)
		
			cChaveReg	:= PLSRETDAD(aIte,"SEQMOV",'')+PLSRETDAD(aIte,"CODPAD",'')+PLSRETDAD(aIte,"CODPRO",'')
			
			if cChaveReg != cChaveDad
				
				if len(aBD7)>0
					aadd(aAuxIte,{"REGBD7",aBD7})
					aadd(aItens,aAuxIte)
					
					aBD7 := {}
				endIf	

				cChaveDad	:= cChaveReg
				aAuxIte 	:= aIte
			endIf
			
			if cChaveReg == cChaveDad 
				if (nPos := aScan( ___aMatBWT,{ |x| x[3] == cPosPro })) > 0
				
					aadd( aBD7,{ 	___aMatBWT[nPos,2],;				//01
									PLSRETDAD(aIte,"CODUNM",''),;	//02
									PLSRETDAD(aIte,"NLANC",''),;	//03
									PLSRETDAD(aIte,"REFTDE",0),;	//04
									PLSRETDAD(aIte,"UNITDE",''),;	//05
									PLSRETDAD(aIte,"PERPRO",0),;	//06
									PLSRETDAD(aIte,"SIGLA",''),;	//07
									PLSRETDAD(aIte,"REGPRE",''),;	//08
									PLSRETDAD(aIte,"ESTPRE",''),;	//09
									PLSRETDAD(aIte,"CDPFPR",''),;	//10
									PLSRETDAD(aIte,"CDRDAC",''),;	//11
									PLSRETDAD(aIte,"NMRDAC",''),; 	//12
									PLSRETDAD(aIte,"EPEXEC",''),;	//13
									PLSRETDAD(aIte,"VLGLOC",0),; 	//14
									PLSRETDAD(aIte,"VLPAGC",0),; 	//15
									PLSRETDAD(aIte,"VLTPFC",0),; 	//16
									PLSRETDAD(aIte,"VLAPRC",0) })	//17
				endIf
			endIf
		else
			if len(aBD7)>0
				aadd(aAuxIte,{"REGBD7",aBD7})
				aadd(aItens,aAuxIte)
				aBD7 := {}
			else
				aadd(aItens,aIte)
			endIf	
		endIf
		
	endIf	
next

if len(aBD7)>0
	aadd(aAuxIte,{"REGBD7",aBD7})
	aadd(aItens,aAuxIte)
endIf	


aRet := PLSXAUTP(aDados,aItens)

//Caso queira retornar criticas ou informacoes do XMOVs
aCriticas 	:= aRet[4]

for nI:=1 to len(aCriticas)
	cErro += allTrim(aCriticas[nI,1]) + ' - ' + allTrim(aCriticas[nI,2])+chr(13)
next

if !aRet[1]
	aMatInfo := aRet[10]
	
	for nI:=1 to len(aMatInfo)
		cErro += allTrim(aMatInfo[nI,1]) + iif(upper(aMatInfo[nI,2])<>'NIL', ' - ' + allTrim(aMatInfo[nI,2]),'')+chr(13)
	next
endIf

if !empty(cErro)
	cErro := 'Necessário analisar as inconsistências do arquivo:'+chr(13)+cErro
endIf

return(cErro)


//Valida Operacao na movimentacao (contas medicas)
user function PLMOVAO()
local aInfo		:= paramixb[2]//Vetor com registro da linha
local aDadCon		:= aInfo[4]
local aReg		:= aInfo[6]
local lRet		:= (len(aDadCon)>0)
local cChaveReg 	:= ''
local cChaveDad 	:= ''

if lRet
	cChaveReg := PLSRETDAD(aReg,"OPEMOV",'')+PLSRETDAD(aReg,"USUARIO",'')+PLSRETDAD(aReg,"CODRDA",'')+dtos(PLSRETDAD(aReg,"DATPRO",ctod('')))+PLSRETDAD(aReg,"GUIORI",'')    
	cChaveDad := PLSRETDAD(aDadCon[1,2],"OPEMOV",'')+PLSRETDAD(aDadCon[1,2],"USUARIO",'')+PLSRETDAD(aDadCon[1,2],"CODRDA",'')+dtos(PLSRETDAD(aDadCon[1,2],"DATPRO",ctod('')))+PLSRETDAD(aDadCon[1,2],"GUIORI",'')

	lRet := cChaveReg <> cChaveDad 
endIf

return(lRet)