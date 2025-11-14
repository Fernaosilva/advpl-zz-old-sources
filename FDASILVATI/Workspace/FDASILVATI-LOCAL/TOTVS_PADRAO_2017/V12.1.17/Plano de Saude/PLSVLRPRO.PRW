#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"       	
#INCLUDE "PLSMGER.CH"
#INCLUDE "PLSMCCR.CH"
#INCLUDE "PLSVLRPRO.CH"

STATIC __aNiveis  	 	:= {}
STATIC __cCdTbPd	 	:= ""
STATIC __aCompo 	 	:= {}
STATIC __XbRetTabPre 	:= {| cCampo,cCodInt,cCodPad,cCodPro,;
							  dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,cAlias,cCodEsp,cCodUnd,lCobCoPart | PLVLTBPR(cCampo,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,cAlias,cCodEsp,cCodUnd, lCobCoPart)}
STATIC __aHorEsp	 	:= {}
STATIC __cCodAti	 	:= ""

STATIC cMVPLSCHMP	 	:= getNewPar("MV_PLSCHMP","HM,PPM,HMR")
STATIC cMVPLSCHMA	 	:= getNewPar("MV_PLSCHMA","PA,PAP,PAR")

STATIC UID_RETTAB 		:= 'PLSRETTAB'
STATIC UID_COMEVE 		:= 'PLSCOMEVE'
STATIC UID_CALEVE 		:= 'PLSCALCEVE'

/*/{Protheus.doc} PLSCALCEVE
Calcula o valor do evento
cPadInt - Apto ou enfermaria, conforme tabela de cadastro e atributo do produto
cPadCon - Padrao de conforto, conforme tabela de cadastro e atributo do produto
cRegAte - 1=Internacao   2=Ambulatorial                    
Retorno da Funcao                                                
1 - Conteudo do vetor aRet:                                      
1  => Unidade de Medida que foi calculada                    
2  => Unidade de Valor em que a Unidade de Medida foi calculada  
3  => .t. ou .f. se foi calculado corretamente               
4  => Mensagem caso nao tenha sido calculado corretamente    
5  => Valor calculado                                        
6  => Codigo da Mensagem(Glosa)                              
2  => Valor total do evento                                      

@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSCALCEVE(cCodPad,cCodPro,cMes,cAno,cCodInt,cCodRDA,cCodEsp,cSubEsp,cCodLoc,nQtd,dDatPro,cModPag,;
                    cPadInt,cRegAte,nVlrApr,aDadUsr,cPadCon,aQtdPer,cCodTabHon,cAliasTabH,nUS,cAlUS,cHorPro,aRdas,lCobCoPart,;
                    cProRel,nPrPrRl,aValAcu,lReembolso,dDatCir,cHorCir,aUnidsBlo,cTipoGuia,lCompra,nVlrAprPag,;
                    aVlBloq,cTipPre,lCirurgico,nPerVia,cRegPag,cRegCob,nQtdReal,nQtdApr,aPacote,cChaveGui,cSequen,;
                    lCompara,cUnCompara,cRegInt,cFinAte,cChaveLib,cUFAte,cMunAte,lCalcTX,aRdaAux,cTipAdm,aComEve,lAneste,;
                    cRdaEdi)
local nOrdBAU    		:= BAU->(indexOrd())
local nRecBAU    		:= BAU->(recno())
local bRest      		:= {|| BAU->(dbSetOrder(nOrdBAU)), BAU->(dbGoTo(nRecBAU)) }
local nInd       		:= 1
local nfor       		:= 1
local nI         		:= 1
local nY         		:= 1
local nFatMul    		:= 1
local nPos       		:= 0
local nValor     		:= 0
local nVlrTot    		:= 0
local nAux       		:= 0
local nVlrPacote 		:= 0
local nVlrQtd1   		:= 0
local nQtdPer    		:= 0
local nVlrAcu    		:= 0
local nVlrAcuTot 		:= 0
local nPerHorEsp 		:= 0
local nBckHorEsp 		:= 0
local nUSREA	 		:= 0
local nPosRDA 	 		:= 0
local cRdmake    		:= ""
local cCodTab    		:= ""
local cAliasTab  		:= "" 
local cCodRDAREA 		:= ""
local cCodLocREA 		:= ""
local cCodEspREA 		:= ""
local cAlRea     		:= ""   
local cPLSREGANVE		:= getNewPar("MV_PLSRADP","1")
local cCdProduto 		:= iIf(len(aDadUsr)>=11,aDadUsr[11],"")
local cVrProduto 		:= iIf(len(aDadUsr)>=12,aDadUsr[12],"")
local nFatSlv   		:= 0
local nCatHos      		:= 0
local nPrTxPag     		:= 0
local nPerInss     		:= 0
local nQtdAux  	 		:= 0	
local nNiveis			:= 0
local cTrbTpPre         := ""
local cConsFt      		:= "0"
local cConsBd      		:= ""
local cPorteMed    		:= ""
local cREGGOP			:= ""
local cGRUOPE  			:= ""
local cUndsNegC			:= ""
local cConsViA		 	:= ""
local cCodUnd           := ""
local cRefTDE			:= ""
local cPreHEsp     		:= getNewPar("MV_PLSPHES","MED,ANE")
local cUnPrPrRl    		:= getNewPar("MV_PLSUNPR","")   
local lHorEspec    		:= getNewPar("MV_PLSHESP",.f.) //conceito para pagar horario especial so para urgencia e emergencia 
local cUrgEmer     		:= getNewPar("MV_PLSCDIU ","4,5")  
local cMV_PLSCAUX		:= getNewPar("MV_PLSCAUX","AUX")
local lOk		   		:= .f.
local lCobQtdPer   		:= .t.
local lSaida			:= .f.
local lDoppler     		:= .f.
local lFlag 			:= .t.
local lReturn			:= .f.
local dDatAnalise  		:= ctod("")
local aRet       		:= {}
local aRetExp    		:= {}
local aRetPtEn     		:= {}
local aRetFatM          := {}
local aRetUnd        	:= {}
local aVetAux      		:= {} 
local aVetTab			:= {}
local aRetAux			:= {}
local nPosRAux 			:= 0
local nUnMdRS 			:= 0
local cCodEmp           := subStr(iIf(len(aDadUsr) >= 02,aDadUsr[02],""),5,4) 
local nUNRS				:= 0
local nDecBAS			:= iIf( !lCobCoPart,PLGetDec('BD7_VLRBPR'),PLGetDec('BD7_VLRBPF'))
local nDBD7PHES			:= PLGetDec('BD7_PERHES')
local lPLSFATMP         := existBlock("PLSFATMP")
local lPLMUDQTD         := existBlock("PLMUDQTD")
local cHashCHV			:= ''
local lGHash			:= .f.

default nVlrApr    		:= 0
default nUS        		:= 0
default nPrPrRl    		:= 0             
default nVlrAprPag 		:= 0
default nPerVia    		:= 100
default nQtdReal 		:= nQtd
default nQtdApr  		:= nQtd
default cPadInt    		:= ""
default cPadCon    		:= ""
default cRegAte    		:= "1"
default cCodTabHon 		:= ""
default cAliasTabH 		:= ""
default cAlUS      		:= ""
default cHorPro    		:= ""
default cProRel    		:= ""
default cTipoGuia  		:= ""
default cTipPre	 		:= ""
default cRegPag	 		:= ""
default cRegCob	 		:= ""
default cChaveGui		:= ""
default cSequen  		:= ""
default cUnCompara 		:= ""                
default cRegInt			:= ""
default cFinAte			:= ""
default cChaveLib  		:= ""
default cUFAte			:= ""
default cMunAte			:= ""
default cHorCir    		:= cHorPro
default dDatCir    		:= dDatPro
default aDadUsr    		:= {}
default aQtdPer    		:= {}
default aRdas      		:= {}                              
default aValAcu    		:= {}
default aUnidsBlo  		:= {}
default aVlBloq    		:= {}
default aPacote	 		:= {0,0,{},""}
default lCobCoPart 		:= .f.
default lReembolso 		:= .f.
default lCompra    		:= .f.
default lCirurgico 		:= .f.
default lCompara 		:= .f.
default lCalcTX			:= .t.
default aRdaAux		    := {}
default cTipAdm		 	:= ""
default aComEve		    := {}// 	Caso esse array venha preenchi é devido o  MV_PLCAAUX esta com valor 3 para tratamento de distribuicao de auxiliares nos procedimentos
default lAneste         := .f.//	Desativado na versão 9.1 do PTU Batch
default cRdaEdi         := ""

cHashCHV := md5( UID_CALEVE + allTrim(aDadUsr[2]) + allTrim(cCodPad) + allTrim(cCodPro) + allTrim(cMes) + allTrim(cAno) + allTrim(cCodInt) +;
				 allTrim(cCodRDA) + allTrim(cCodEsp) + allTrim(cCodLoc) + allTrim(cValToChar(nQtd)) + alltrim(dtos(dDatPro)) +;
				 allTrim(cModPag) + allTrim(cPadInt) + allTrim(cRegAte) + allTrim(cPadCon) + allTrim(cCodTabHon) +;
				 allTrim(cAliasTabH) + allTrim(cTipoGuia) + allTrim(cTipPre) + allTrim(cRegPag) + allTrim(cRegCob) +;
				 allTrim(cSequen) + allTrim(cRegInt) + allTrim(cFinAte) + allTrim(cTipAdm) + allTrim(cRdaEdi) + allTrim(cProRel) +;
				 allTrim(dtos(dDatCir)) + allTrim(cUFAte) + allTrim(cMunAte) + allTrim(cUnCompara), 2 )
lGHash	 := PLGetGD(UID_CALEVE, cHashCHV, @aRetAux)

if ! lGHash
	
	if nQtdApr > 0 .and. nQtdApr < nQtd
	   nQtd     := nQtdApr
	   nQtdReal := nQtdApr
	endIf   
	
	if existBlock("PLSDATAN")
	   cPLSREGANVE := execBlock("PLSDATAN",.f.,.f.,{cTipoGuia,cPLSREGANVE})
	endIf 
	
	if existBlock("PLSFIATE")
	   cFinAte := execBlock("PLSFIATE",.f.,.f.,{cFinAte})
	endIf
	
	//data do evento
	if cPLSREGANVE == "1" 
	
	   dDatAnalise := dDatPro
	   
	   if empty(dDatPro)
	      dDatAnalise := dDataBase
	   endIf
	   
	//data da mudanca de fase/valorizacao 
	else 
	   dDatAnalise := dDataBase
	endIf  
	   
	//Posiciona na RDA...                                    
	BAU->(dbSetOrder(1))
	BAU->(msSeek(xFilial("BAU")+cCodRda))
	
	cTipPre := BAU->BAU_TIPPRE
	nCatHos := BAU->BAU_CATHOS
	
	if empty(cCodTabHon)
	
	   //Busca a tabela de pagamento para este prestador...                   
	   aVetTab := PLSRETTAB(cCodPad,cCodPro,dDatAnalise,cCodInt,cCodRDA,cCodEsp,cSubEsp,;
	   						cCodLoc,dDatPro,iIf(lCobCoPart,"2","1"),iIf(len(aDadUsr) >= 45, aDadUsr[45],""),cCdProduto,;
	   						nil,"2",aDadUsr,cTipPre,cRegPag,cRegCob,lReembolso,nil,nil,cRegAte,cFinAte,nil,nil,nil,cCodEmp,cAno,cMes)
	
	   //Verifica se houve algum erro na pesquisa de Tabela de Honorario      
	   if ! aVetTab[1]
	      
	      aadd(aRet,{"","",aVetTab[1],aVetTab[2],{},aVetTab[5],cCodPad,cCodPro})
	      
	      aRetAux := { aRet, nVlrTot,"","",0,0,"",0 } 
	      lReturn := .t.
	      
	   endIf
	   
	   cCodTab   := aVetTab[3]
	   cAliasTab := aVetTab[4]
	   
	else
	   cCodTab   := cCodTabHon
	   cAliasTab := cAliasTabH
	endIf   
	
	if ! lReturn
	
		//Busca a composicao de pagamento para este procedimento...
		// Caso esse array venha preenchi é devido o  MV_PLCAAUX esta com valor 3 para tratamento de distribuicao de auxiliares nos procedimentos            
		if len(aComEve) == 0 
			aComEve  := PLSCOMEVE(cCodTab,cCodPad,cCodPro,cCodInt,dDatPro,cTipoGuia,nil,lCobCoPart,cCodRDA,cCodEsp,cSubEsp,cCodLoc,'1',,lAneste, aVetTab)
		endIf	
		
		if lCompara
		
			aComEveRel := PLSCOMEVE(cCodTab,cCodPad,cProRel,cCodInt,dDatPro,cTipoGuia,nil,lCobCoPart,cCodRDA,cCodEsp,cSubEsp,cCodLoc,'1',,lAneste, aVetTab)
		
		 	for nInd := 1 to len(aComEveRel) 
		 	
				nPos := aScan(aComEve,{|x| x[1] + strZero(x[3],2) == aComEveRel[nInd,1] + strZero(aComEveRel[nInd,3],2)})
				
				if aComEveRel[nInd,1] $ cUnCompara .and. nPos == 0
				
					aadd(aComEve, aComEveRel[nInd])
					aadd(aRdas,{aComEveRel[nInd,1],cCodRDA,cCodLoc,cCodEsp,0,cTipPre,0,0,iIf(allTrim(aComEveRel[nInd,1]) $ cMV_PLSCAUX,strZero(aComEveRel[nInd,3],2),"")})
					
				endIf
					
		 	next
		
		endIf
		
		//Verifica se existe composicao para o procedimento      
		if len(aComEve) == 0
		
		   PLSPOSGLO(PLSINTPAD(),__aCdCri028[1],__aCdCri028[2])
		   cMsg    := __aCdCri028[1]+" - "+PLSBCTDESC()
		   lRet    := .f.
		   
		   aadd(aRet,{"","",lRet,cMsg,{},__aCdCri028[1],cCodPad,cCodPro})
		   
		   aRetAux := { aRet,nVlrTot,"","",0,0,"",0 }
		   lReturn := .t.
		   
		endIf               
		
		if ! lReturn
		
			nFatMul := PLSRFatM(cPadInt,cPadCon,cCodInt)
			nFatSlv := nFatMul
			                          
			for nInd := 1 to len(aComEve)
				
				cConsFt := aComEve[nInd,9]
				nFatMul := nFatSlv
				lSaida  := .f.
				cCodUnd := allTrim(aComEve[nInd,1])
				aRetUnd := PLSA720UND(cCodUnd)
			
				aadd(aRetUnd,cCodUnd)
				
				if ! lSaida
					
					//Trabalhando com unidades bloqueadas
					if  aScan(aUnidsBlo,{ |x| eval( {|x| aVetAux := x, .t.}, x) .and. aScan(aRetUnd, {|y| iIf( allTrim(y) <> "AUX", allTrim(y) == allTrim(aVetAux[1]) , allTrim(y) == allTrim(aVetAux[1]) .and. val(aVetAux[2]) == aComEve[nInd,3] ) } ) > 0  }) > 0
						lSaida := .t.
					endIf
					
				endIf
				
				//Descarta unidade  
				if lSaida
					loop
				endIf
				
				nFatMul  := nFatSlv
				cRdmake  := allTrim(aComEve[nInd,6])
				
				//Executa a funcao de cada unidade de medida para calcular o valor do procedimento 
				//Essa funcao vai sempre retornar:                                                 
				//1- Verificacao se a unidade de medida foi calculada corretamente.                
				//    Conteudo: .t. ou .f.                                                          
				//2- Mensagem que deveria emitir caso o calculo nao for feito corretamente.        
				//    Conteudo: Mensagem(string) a ser exibida.                                     
				//3- Um vetor contendo as seguintes informacoes:                                   
				//   Valor calculado da unidade de medida. Conteudo: Valor(numerico)               
				//    Alias em que a informacao foi encontrada. Conteudo: Alias do arquivo(string)  
				//    Numero do Auxiliar, caso a unidade seja AUX. Conteudo: Num. Auxiliar(numerico)
				//4- Codigo da mensagem(Glosa).                                                    
				//   Conteudo: 01,02,03 (string)     
				                                              
				if ! empty(cRdmake)
			
					nPosRDA := aScan(aRdas,{ |x| allTrim(x[1]) == allTrim(aComEve[nInd,1]) })
					
					//aqui eh o tratamento para valorar os auxiliares agora no novo conceito da 		 
					//Guia de Honorario Individual, aqui o sistema esta buscando o Honorario com base  
					//em outra guia que ele encontrou o valor de referencia - variavel nPosRAux		 		
					nPosRAux := 0
					
					if len(aRdaAux) > 0
						nPosRAux := aScan(aRdaAux,{ |x| allTrim(x[1]) == allTrim(aComEve[nInd,1]) })
					endIf
					
					if nPosRDA == 0
						nPosRDA := aScan(aRdas,{ |x| allTrim(x[1]) == allTrim(PLSA720VND(aComEve[nInd,1])) })
					endIf
					
					if nPosRAux > 0
						cCodRDAREA := aRdaAux[nPosRAux,2]
						cCodLocREA := aRdaAux[nPosRAux,3]
						cCodEspREA := aRdaAux[nPosRAux,4]
						
						if nUS > 0 .and. aRdaAux[nPosRAux,5] == 0 
						
							//na cobranca pode haver na ardas u.s especificas por unidade
							//que tem maior prioridade que a u.s do nivel da co-part que foi
							//encontrado.exemplo: no bhj tem 100% a 0,3 so que p CLI e mais
							//forte a 0,4
							//lembrete-A nUS quando e pagamento sempre vem zerado... so
							//existe esse conceito de vir pro plsvlrpro a u.s sugerido
							//sem ser aRdas para COBRAR...
							nUSREA := nUS
							cAlRea := cAlUs
							
						else
							nUSREA  := aRdaAux[nPosRAux,5]
							cAlRea	:= cAlUs
						endIf	
						
					else
					
						if nPosRDA == 0
						
							cCodRDAREA := cCodRDA
							cCodLocREA := cCodLoc
							cCodEspREA := cCodEsp
							nUSREA     := nUS
							cAlRea     := cAlUS
							
						else
						
							cCodRDAREA := aRdas[nPosRDA,2]
							cCodLocREA := aRdas[nPosRDA,3]
							cCodEspREA := aRdas[nPosRDA,4]
							if nUS > 0 
								nUSREA  := aRdas[nPosRDA,5]
								cAlRea	:= cAlUs
							endIf
							
						endIf
						
					endIf
					
					BAU->(dbSetOrder(1))
					BAU->(msSeek(xFilial("BAU")+cCodRDAREA))
					cTipPre := BAU->BAU_TIPPRE
					
					//Nova implementacao... verificar se no produto x tipo   
					//de prestador tem fator diferente...                    
					BMD->(dbSetOrder(1))
					if BMD->(msSeek(xFilial("BMD")+cCodInt+cCdProduto+cVrProduto+cTipPre))
				
						//Nova implementacao... vou verificar se existe vigencia para o regst. 
						lOk := .f.
						while !BMD->(eof()) .and. !lOk .and. BMD->(BMD_CODIGO+BMD_VERSAO+BMD_TIPPRE) == cCodInt+cCdProduto+cVrProduto+cTipPre
					
							//Vou pegar a data de vigencia q se encaixa no intervalo definido      
							//Se ele entrar eh porque achou o intrevalo, e acaba o loop			 
							
							if (empty(BMD->BMD_VIGDE) .or. BMD->BMD_VIGDE <= dDatAnalise) .and. (empty(BMD->BMD_VIGATE) .or. BMD->BMD_VIGATE >= dDatAnalise)
								
								//Somente entro aqui uma vez										
								if ( BMD->BMD_CONFMT $ "3, " .or. allTrim(BMD->BMD_CONFMT) == allTrim(cRegAte) )
									
									if  empty(BMD->BMD_DATDE) .and. BMD->BMD_FATMUL > 0
										nFatMul := BMD->BMD_FATMUL
									else
										if dtos(dDatAnalise) >= dtos(BMD->BMD_DATDE) .and. BMD->BMD_FATMUL > 0
											nFatMul := BMD->BMD_FATMUL
										elseIf BMD->BMD_FATMUL > 0
											nFatMul := BMD->BMD_FATMUL
										endIf
									endIf
									
								endIf
								
								lOk := .t.
							endIf
							
						BMD->(dbSkip())
						endDo
						
					endIf
					
					//Nova implementacao... verificar se no produto x tipo x procedimento  
					//de prestador tem fator diferente...                                  
					BME->(dbSetOrder(1))
					if BME->(msSeek(xFilial("BME")+cCodInt+cCdProduto+cVrProduto+cTipPre+cCodPad+cCodPro))
						
						lOk := .f.
						while !BME->(eof()) .and. !lOk .and. BME->(BME_CODIGO+BME_VERSAO+BME_TIPPRE+BME_CODPAD+BME_CODPSA) == cCodInt+cCdProduto+cVrProduto+cTipPre+cCodPad+cCodPro
			
							//Vou pegar a data de vigencia q se encaixa no intervalo definido
							//Se ele entrar eh porque achou o intrevalo, e acaba o loop			 
							if (empty(BME->BME_VIGDE)  .or. BME->BME_VIGDE  <= dDatAnalise) .and. (empty(BME->BME_VIGATE) .or. BME->BME_VIGATE >= dDatAnalise)
			
								//Somente entro aqui uma vez											 
								if ( BME->BME_CONFMT $ "3, " .or. allTrim(BME->BME_CONFMT) == allTrim(cRegAte) )
									
									if  empty(BME->BME_DATDE) .and. BME->BME_FATMUL > 0
									
										nFatMul := BME->BME_FATMUL
										
									else
									
										if dtos(dDatAnalise) >= dtos(BME->BME_DATDE) .and. BME->BME_FATMUL > 0
											nFatMul := BME->BME_FATMUL
										elseIf BME->BME_FATMUL > 0
											nFatMul := BME->BME_FATMUL
										endIf
										
									endIf
									
								endIf
								
								lOk := .t.
							endIf
							
						BME->(dbSkip())
						endDo
						
					endIf
					
					cConsFt   := aComEve[nInd,9]
					cConsBd   := aComEve[nInd,11]
					cPorteMed := aComEve[nInd,12]
					
					if len(aComEve[nInd]) >= 14
						cConsViA   := aComEve[nInd,14]
					endIf
					
					if cConsFt == "1"
					
						BAG->(dbSetOrder(1))
						if BAG->(msSeek(xFilial("BAG") + cTipPre)) .and. BAG->BAG_CONSFT == "0"
							cConsFt := "0" //nao
						endIf
						
					endIf
			
					//Se o campo considera fator multipliplador estiver com 
					//nao eu vou colocar 1 na variavel nFatMul somente BE4 tem regime de internacao.
					//SOLICITACAO DE INTERNACAO E RESUMO      
					if cConsFt == "0" .and. ! ( allTrim(cRegInt) $ allTrim( getNewPar("MV_FTREGI","@") ) )
						
						nFatMul := 1                                              
						
					elseIf cConsFt == "1" .and. nFatMul > 1 .and. allTrim(cRegInt) $ allTrim( getNewPar("MV_FTREGI","@") )
						
						nFatMul := 1
						
					endIf
			
					aRetFatM := PLFATM(cCodPad,cCodPro,cCodInt,cCodRDA,cCodEsp,cCodLoc,nQtd,cPadInt,cRegAte,aDadUsr,cPadCon,;
			                    	   lCobCoPart,dDatCir,cHorCir,cTipoGuia,lCompra,cConsFt,cCdProduto,cVrProduto,nFatMul,cCodTab)
			
			        if ValType(aRetFatM) == "A" .and. len(aRetFatM) > 0  
						nFatMul := aRetFatM[1]
						cConsFt := aRetFatM[2]
					endIf	
							
					if lPLSFATMP
			
						aRetFatM := execBlock("PLSFATMP",.f.,.f.,{cCodPad,cCodPro,cCodInt,cCodRDA,cCodEsp,cCodLoc,;
																	nQtd,cPadInt,cRegAte,aDadUsr,cPadCon,;
																	lCobCoPart,dDatCir,cHorCir,cTipoGuia,;
																	lCompra,cConsFt,cCdProduto,cVrProduto,nFatMul,cCodTab})
						if ValType(aRetFatM) == "N"
							nFatMul := aRetFatM
						else
							nFatMul := aRetFatM[1]
							cConsFt := aRetFatM[2]
						endIf
						
					endIf
					
					if lPLMUDQTD
						nQtdAux := execBlock("PLMUDQTD",.f.,.f.,{nQtd,aComEve[nInd,1],lCirurgico,aRdas,nPosRDA,cConsViA})
					else
						
						if lCirurgico .and. (empty(cConsViA) .or. cConsViA == "1")
							
							//percentual da via de acesso no BD7
							if nPosRDA != 0 .and. len(aRdas[nPosRDA]) >= 8 .and. aRdas[nPosRDA,8] > 0 .and. (nQtd > 1 .and. aRdas[nPosRDA,8] < 100)
								// cenario de exemplo
								// calculo é de 206,29 x 2 (QTD) = 412,58 + 30% = 536,75.
								// Nao posso ter quantidade quebrada exemplo BD7_PERVIA = 70 (70/100)*2= 1,4 nao existe quantidade quebrada assim influenciando no calculo
								nQtdAux := Round(( aRdas[nPosRDA,8] / 100 ) * nQtd,0)   
							else
								
								//percentual da via de acesso no BD6
								if nPerVia > 0
									nQtdAux := (nPerVia / 100) * nQtd 
								else
									nQtdAux := nQtd
								endIf
								
							endIf
							
						else
							nQtdAux := nQtd
						endIf
						
					endIf
					
					if ! lDoppler
						lDoppler := aComEve[nInd,1] == "DOP"
					endIf
			
					aRetExp   := {}
					aRetExp   := execBlock(cRdmake,.f.,.f.,{nQtdAux,aComEve[nInd,3],aRet,dDatAnalise,cCodRDARea,cCodInt,cCodLocRea,cCodTab,;
															cCodPad,cCodPro,cMes,cAno,cCodEspRea,cSubEsp,cModPag,aComEve,nVlrApr,;
															cTipPre,aDadUsr,nFatMul,cConsFt,nUSREA,cAlRea,cCodRda,lCobCoPart,;
															cProRel,nPrPrRl,aValAcu,cPadInt,cRegAte,cPadCon,aQtdPer,cHorPro,aRdas,;
															aComEve[nInd,1],lReembolso,nCatHos,cConsBd,cPorteMed,dDatPro,nVlrAprPag,;
															aVlBloq,aComEve,cRegPag,cRegCob,aPacote,cFinAte,cUFAte,cMunAte,cRdaEdi})
				
					//Valor de referencia original da TDE.
					cRefTDE := aComEve[nInd,3]
			
					//Se o valor de referencia foi diferenciado na tabela de preço, utiliza ela.
					if len(aRetExp[3]) > 0 .and. len(aRetExp[3][1]) > 11
					
						if aRetExp[3][1][12] > 0
							cRefTDE := aRetExp[3][1][12]
						endIf
						
					endIf
					
					aadd(aRet,{	aComEve[nInd,1],aComEve[nInd,7],aRetExp[1],aRetExp[2],aRetExp[3],aRetExp[4],cCodPad,cCodPro,cRefTDE,;
						 		aComEve[nInd,10],aComEve[nInd,11],aComEve[nInd,12],aComEve[nInd,13],cConsFt,aComEve[nInd,16],;
								iIf(len(aComEve[nInd])>=18,aComEve[nInd,18],.f.),0,aComEve[nInd,8]})
			
					for nfor := 1 to len(aRetExp[3])
					
						if aRetExp[1]
						
							nVlrTot += aRetExp[3,nFor,4]
							
							// Aplica percentual de aumento ou redução em função da Tecnica Utilizada.
							if aComEve[nInd,1] $ cUnPrPrRl .and. nPrPrRl <> 0
							
								if nPrPrRl > 0
								
									nVlrTot += ( (nVlrTot * nPrPrRl) / 100)
									
								elseIf nPrPrRl < 0
								
									nPrPrRl := (nPrPrRl * -1)
									nVlrTot -= ( (nVlrTot * nPrPrRl) / 100)
									
								endIf
								
							endIf
							
						endIf
						
					next
			
				else
				
					PLSPOSGLO(PLSINTPAD(),__aCdCri046[1],__aCdCri046[2])
					
					cMsg    := PLSBCTDESC()
					cCodCri := __aCdCri046[1]
					
					aadd(aRet,{aComEve[nInd,1],aComEve[nInd,7],.f.,cCodCri+" - "+cMsg,{},cCodCri,cCodPad,cCodPro})
					
				endIf
				
			next
			
			nOrdUnMd 	:= 0 //Variavel ira receber o indice do aRet que possui composicao valorizada em reais
			nContDel 	:= 0 //Quantidade de registros deletados
			nUNRS 	 	:= 0
			
			//Valorizacao parametrizada no BC0
			if cAliasTab == "BC0"
			
				//Percorro o aRet para procurar unidades de medidas em reais (R$)
				for nUnMdRS := 1 to len(aRet)		
				
					aUNRS := strTokArr(getNewPar("MV_PLSUNRS","HMR") , ',')
				
					for nUNRS := 1 to len(aUNRS)
				
						//Verifico se eh a unidade de medida em reais e se esta no nivel BC0		
						if aRet[nUnMdRS,1] == aUNRS[nUNRS] .and. ValType(aRet[nUnMdRS,5,1]) == "A" .and. allTrim(aRet[nUnMdRS,5,1,2]) == cAliasTab .and. aRet[nUnMdRS,5,1,3] == 0
							
							//Guardo o indice do aRet que tem o HMR a ser preservado
							nOrdUnMd := nUnMdRS
							exit
							
						endIf
						
					next 
					
				next nUnMdRS
			
				//Percorro mais uma vez para deletar 
				for nUnMdRS := 1 to len(aRet)
				
					if nUnMdRS == nOrdUnMd .or. nOrdUnMd == 0//Se estou no HMR ou ele nao existe
						loop
					else
						aDel(aRet,nUnMdRS)//Se tem HMR mas nao estou nele deleto
						nContDel++
					endIf
					
				next nUnMdRS
				
				aSize(aRet,len(aRet) - nContDel)//ajusto o tamanho do aRet
			
			endIf
			
			//Buscar taxa administrativa na operadora para PTU ou da rede de atendimento 
			if ! lCobCoPart .and. ! lDoppler .and. lCalcTX
				
				//retorna o valor da taxa administrativa
				nPrTxPag := PLSTXADM(cTipPre,cCodPad,cCodPro,cCodEsp,nVlrApr,nUsrea,cFinate,cCodRda,cRdaEdi,aDadUsr,dDatAnalise)
			
				if nPrTxPag > 0
			   	     
			    	for nInd := 1 to len(aRet)
			    	
			        	for nPos := 1 to len(aRet[nInd,5])
			        	
			            	if len(aRet[nInd,5,nPos]) >= 8
			                	 aRet[nInd,5,nPos,8] := aRet[nInd,5,nPos,4]
			              	endIf
			              	
			          	next
			          	    
			      	next
			      	                 
			   	endIf
					   
			endIf
			
			//retorna o percentual do inss patronal
			nPerInss := plsPeInPt()
			
			//Aqui valorizo o caso de quando e lancado por pacote (valores fechados p/ o procedimento inteiro)    
			for nInd := 1 to len(aRet)
			
			    for nPos := 1 to len(aRet[nInd,5])
			    
			        if aRet[nInd,5,nPos,5] > 0 .and. nVlrPacote == 0
			
			            nVlrPacote := aRet[nInd,5,nPos,5]
			        	exit
			        endIf
			        
			    next
			           
			    if nVlrPacote > 0
			       exit
			    endIf
			       
			next        
			                              
			//Aqui e calculado o valor do conceito qtd x percentual...                                            
			if lCobCoPart
			   lCobQtdPer := getNewPar("MV_PLSARQC","1") == "1" //Cobranca 
			else
			   lCobQtdPer := .t. //Pagamento 
			endIf   
			                               
			if existBlock("PLSQTPER")
				lCobQtdPer := execBlock("PLSQTPER",.f.,.f.,{cCodPad,cCodPro,aQtdPer,nQtdReal,cCodRDA,cCodLoc,cCodEsp,lCobCoPart,xFilial("BD6")+cChaveGui,lCobQtdPer})
			endIf                                                            
			
			if lCobQtdPer .and. len(aQtdPer) == 0 .and. !empty(cChaveGui) .and. !empty(cSequen)
			   	aQtdPer := PlMonQtPer(cSequen,cCodPad,cCodPro,nQtdReal,.f.,xFilial("BD6")+cChaveGui,dDatPro)
			endIf
			
			if lCobQtdPer .and. len(aQtdPer) > 0   
			                                 
			   aeval(aQtdPer,{|x| nQtdPer := nQtdPer + if(x[3] > 0,1,0) })
			   
			   //Aqui e calculado o valor do conceito qtd x percentual...                                            
			   if nQtdPer > 0
			   
			      cUndsNegC := getNewPar("MV_PLSUDCQ","")
			      
			      for nInd := 1 to len(aRet)
			      
			          for nPos := 1 to len(aRet[nInd,5])
			              
			              //Se o subitem for um da lista e for um pagamento vou pagar o valor integral ou seja
			              //o valor unitario do item x a quantidade (ex: R$ 100,00 * qtd 3)
			              if allTrim(aRet[nInd,1]) $ cUndsNegC
			               
			                 nVlrAcuTot += aRet[nInd,5,nPos,4]
			                 
			              else   
			
			                 nVlrQtd1 := aRet[nInd,5,nPos,4] / nQtdReal
			                 nVlrAcu  := 0
			           
			                 for nAux := 1 to len(aQtdPer)
			                 
			                     if aQtdPer[nAux,3] > 0
			                      
			                        //credito
			                        if aQtdPer[nAux,1] == "1"
			                         
			                           nVlrAcu += nVlrQtd1 + (nVlrQtd1 - ( (nVlrQtd1 * aQtdPer[nAux,3]) / 100) )
			                           
			                       	//debito
			                        else 
			                        
			                           nVlrAcu += (nVlrQtd1 * aQtdPer[nAux,3]) / 100
			                           
			                        endIf
			                           
			                     endIf
			                        
			                 next
			                 
			                 aRet[nInd,5,nPos,4] := round(nVlrAcu, nDecBAS)
			                 
			                 nVlrAcuTot += nVlrAcu
			                 
			              endIf
			                 
			          next    
			          
			      next
			                               
			      nVlrTot := nVlrAcuTot
			      
			   endIf  
			    
			endIf
			
			//Calcula o conceito de horario especial
			if BR8->BR8_ADCNOT == "1"
			
				lFlag := .t.
			
				//conceito para pagar horario especial so para urgencia e emergencia
				if lHorEspec
					lFlag := .f.
				 	if allTrim(cTipAdm) $ allTrim(cUrgEmer)
				 		lFlag := .t.
				 	endIf	
				endIf
			
				BY5->(dbSetOrder(1)) //BY5_FILIAL, BY5_CODIGO, BY5_CODINT, BY5_CODHON, BY5_CODATI
				BF8->(dbSetOrder(1)) //BF8_FILIAL, BF8_CODINT, BF8_CODIGO
			
				cCodAti := getNewPar("MV_PLSGHEP","001")
			
				BAS->(dbSetOrder(2))
				if lFlag .and. BY5->(msSeek(xFilial("BY5")+cCodRda+cCodInt+cCodTab))
					
					while !BY5->(eof()) .and. BY5->BY5_CODIGO ==  cCodRda .and. BY5->BY5_CODINT == cCodInt .and. BY5->BY5_CODHON == cCodTab
				
						if  ( (dtos(dDatAnalise) >= dtos( BY5->BY5_VIGINI )) .or. empty( BY5->BY5_VIGINI )) .and.;
							( (dtos(dDatAnalise) <= dtos( BY5->BY5_VIGFIN )) .or. empty( BY5->BY5_VIGFIN )) 
				
							cCodAti		:= BY5->BY5_CODATI
							nPerHorEsp	:= PLCALHE(cCodAti,dDatCir,cHorCir,cCodRda,cCodLoc)
							
						endIf
					
					BY5->(dbSkip())
					endDo
					
				elseIf lFlag .and. BF8->(msSeek(xFilial("BF8")+cCodInt+cCodTab)) .and. !empty(BF8->BF8_CODATI)
					
					cCodAti		:= BF8->BF8_CODATI
					nPerHorEsp	:= PLCALHE(cCodAti,dDatCir,cHorCir,cCodRda,cCodLoc)
					
				elseIf lFlag .and. BAS->(msSeek(xFilial("BAS")+cCodAti))
				
					nPerHorEsp	:= PLCALHE(cCodAti,dDatCir,cHorCir,cCodRDA,cCodLoc)
					
				else
					nPerHorEsp	:= 0
				endIf
				
				if existBlock("PLSHRESP")
					nPerHorEsp := execBlock("PLSHRESP",.f.,.f.,{nPerHorEsp,dDatCir,cHorCir,cCodTab,lCobCoPart,lCompra,cCodPad,cCodPro,lReembolso})
				endIf
			
				//Caso haja horario especial atualiza os valores...                                                   
				if nPerHorEsp > 0
			
					nVlrAcuTot := 0
					nVlrAcu    := 0
					cTrbTpPre  := ""
					nBckHorEsp := nPerHorEsp
			
					for nInd := 1 to len(aRet)
			
						nPos := aScan(aRdas,{ |x| allTrim(x[1]) == allTrim(aRet[nInd,1])})
						
						if nPos == 0
							nPos := aScan(aRdas,{ |x| allTrim(x[1]) == allTrim(PLSA720VND(aRet[nInd,1]))})
						endIf
			
						if nPos > 0
							cTrbTpPre := aRdas[nPos,6]
						else
							cTrbTpPre := cTipPre
							//isso nao e o ideal, o que acontece e que pode haver tabelas (bf8) diferente p pagar e receber
							//so que elas podem ter unidades diferentes para o mesmo procedimento
							//exemplo eu pago pela 001 que e HM e cobro pela 018 que e HMR
							//ai se falhar o aScan acima que e o caso eu nao consigo apurar o horario especial p cobrar
							//o else implementado resolve mais nao e o ideal, o ideal e o sistema sempre entender a estrutura
							//da TDE com base na sua real unidade. No protheus 9 vamos ter o BD7_CODUNM para PAGAR e um
							//outro campo p receber.
						endIf
						
						if ( aRet[nInd,10] == "1" ) .and. ( cTrbTpPre $ cPreHEsp .or. PLAHESP(cTrbTpPre,cCodPad,cCodPro) ) .and. (aRet[nInd,16]) //Somente se considerar horario especial...
						
							for nPos := 1 to len(aRet[nInd,5])
						
								nVlrAcu := aRet[nInd,5,nPos,4] + round( ( ( aRet[nInd,5,nPos,4] * nBckHorEsp) / 100 ), nDecBAS )
						
								aRet[nInd,5,nPos,4] := nVlrAcu
						
								if  len(aRet[nInd,5,nPos]) >= 11 .and. ValType(aRet[nInd,5,nPos,11]) == 'C'
								
									aRet[nInd,5,nPos,11] := '1'
									aRet[nInd,17] := nBckHorEsp
								
								endIf
							
								nVlrAcuTot += nVlrAcu
							
							next
						
						else
					
							for nPos := 1 to len(aRet[nInd,5])
								nVlrAcuTot += aRet[nInd,5,nPos,4]
							next
						
							nPerHorEsp := 0 //se caiu nesse else, quer dizer que não tem horário especial e por isso a porcentagem de hora especial deve ser zero
						
						endIf
					next
				
					nPerHorEsp 	:= round( ( ( nVlrAcuTot / nVlrTot)-1) * 100, nDBD7PHES )
					nVlrTot 	:= nVlrAcuTot
				
				endIf
			
			endIf
			
			//Ponto de Entrada para manipular o aRet...                                                           
			if existBlock("PLCALCEV")
			
			    aRetPtEn := execBlock("PLCALCEV",.f.,.f.,{ lCobCoPart,lCompra,nVlrTot,aRet,cCodInt,aRdas,cCodPad,cCodPro,cCdProduto,nQtd,dDatPro,aDadUsr,nVlrApr,cChaveLib })
				nVlrTot  := round(aRetPtEn[1] , nDecBAS)                                   
				aRet	 := aRetPtEn[2]
				
			endIf
			
			//Restaura areas...
			eval(bRest)
			
		endIf
		
	endIf	
	
	if ! lReturn
		aRetAux := { aRet,nVlrTot,cCodTab,cAliasTab,nPerHorEsp,nPrTxPag,cConsFt,nFatMul,nPerInss }
	endIf
	
	PLSetGD(UID_CALEVE, cHashCHV, aRetAux)
	
endIf

return(aRetAux)



/*/{Protheus.doc} PLSCALRCC
Retorna o valor em real convertido em CH 

@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSCALRCC(paramixb)
local nRef         := paramixb[2]
local cCodInt      := paramixb[6]
local cMes         := paramixb[11]
local cAno         := paramixb[12]
local lOK          := .t.
local cMsg         := ""
local cCodCri      := ""
local aRet         := {lOK,cMsg,cCodCri,{}}
local nQtdCHConver := 0

BFM->(dbSetOrder(1))
if BFM->(msSeek(xFilial("BFM")+cCodInt+cAno+cMes)) .and. BFM->BFM_VALRDA > 0

   nQtdCHConver := nRef / BFM->BFM_VALRDA
   paramixb[2]  := nQtdCHConver
   aRet 		:= PLSRETUSNV(paramixb)
   
endIf

return(aRet)

/*/{Protheus.doc} PLSRETVIN
Retorna o valor da incidencia  

@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSRETVIN(paramixb)
local nFatMul := paramixb[20]
local aRetRea := {}
local cAlias  := "BD4"
local cMsg    := ""
local cCodCri := ""
local lOk     := .t.

//[11] - utilizou horario especial ?
aadd(aRetRea,{0,cAlias,0,0,0,nFatMul,"",0,0,"0",'0'})

return({lOK,cMsg,cCodCri,aRetRea})

/*/{Protheus.doc} PLSRETCRR
Retorna o valor do CRR   

@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSRETCRR(paramixb)
local nFatMul := paramixb[20]
local aRetRea := {}
local cAlias  := "BD4"
local cMsg    := ""
local cCodCri := ""
local lOk     := .t.
local aRdas	  := paramixb[34]
local cCodUnd := paramixb[35]

nPos := aScan(aRdas,{ |x| allTrim(x[1]) == allTrim(cCodUnd) })		
if nPos > 0
	nFatMul := iIf( len(aRdas[nPos])>= 10,iIf(aRdas[nPos,10] <> "0",nFatMul,1) ,nFatMul	)
endIf	

//[11] - utilizou horario especial ?
aadd(aRetRea,{0,cAlias,0,0,0,nFatMul,"",0,0,"0",'0'})

return({lOK,cMsg,cCodCri,aRetRea})

/*/{Protheus.doc} PLSCHMP
Funcao que Retorna o Porte Principal para Valorizacao dos auxiliares.

@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSCHMP( cCodFun )
local cRet := ""

default cCodFun	:= "AUX"

//Portes Medicos
if cCodFun == "AUX" 

	cRet := cMVPLSCHMP

//Portes Anestesicos
elseIf cCodFun == "AUA" 

	cRet := cMVPLSCHMA
	
endIf

return(cRet)

/*/{Protheus.doc} PLSRETVCRN
Retorna o valor da CRR  

@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSRETVCRN(paramixb)
local nFatMul 	:= paramixb[20]
local aRetRea 	:= {}
local cAlias  	:= "BD4"
local cMsg    	:= ""
local cCodCri 	:= ""
local lOk     	:= .t.
local aRdas	  	:= paramixb[34]
local cCodUnd 	:= paramixb[35]

nPos := aScan(aRdas,{ |x| allTrim(x[1]) == allTrim(cCodUnd) })
if nPos > 0
	nFatMul := iIf( len(aRdas[nPos])>= 10,iIf(aRdas[nPos,10]<>"0",nFatMul,1) ,nFatMul	)
endIf	

//[11] - utilizou horario especial ?
aadd(aRetRea,{0,cAlias,0,0,0,nFatMul,"",0,0,"0",'0'})

return({lOK,cMsg,cCodCri,aRetRea})

/*/{Protheus.doc} PLSRETTAUX
Retorna a tabela de auxiliarea para uma TDE. 

@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSRETTAUX(paramixb)
local cCodInt		:= paramixb[6]
local cCodTab		:= paramixb[8]
local nRef			:= paramixb[2]
local aRet			:= paramixb[3] 
local nFatMul		:= paramixb[20]
local cCodFun		:= paramixb[35]
local aVlBloq		:= paramixb[42]
local lCobCoPart	:= paramixb[25]
local aRetAux		:= {}
local nValorHM		:= 0
local nVlrAux		:= 0
local nVlrAuxCal	:= 0
local nInd			:= 0
local nFor			:= 0
local lOK			:= .f.
local cAlias		:= ""
local cMsg			:= ""
local cCodCri		:= ""
local cDataCom		:= ""
local cMvPlCAAua	:= getNewPar("MV_PLCAAUA","1") //Determina o tipo de calculo para os auxiliares anestesistas. 	1-por unidade de saúde configurado. 2-pelo total de procedimentos executados.
local cMvPlCAAux	:= getNewPar("MV_PLCAAUX","1") //Determina o tipo de calculo para os auxiliares médicos. 		1-por unidade de saúde configurado. 2-pelo total de procedimentos executados.
local lMvPlInAUA	:= getNewPar("MV_PLINAUA",.f.) //Determina a regra que permite a inclusão e configuração de mais de um Auxiliar Anestesista.
local cMV_PLSCAUX	:= getNewPar("MV_PLSCAUX","AUX")
local nDecCOF		:= iIf( !lCobCoPart,PLGetDec('BD7_COEFUT'),PLGetDec('BD7_COEFPF'))
local nDecBAS		:= iIf( !lCobCoPart,PLGetDec('BD7_VLRBPR'),PLGetDec('BD7_VLRBPF'))

BP1->(dbSetOrder(1))
if BP1->( msSeek( xFilial("BP1") + cCodInt + cCodTab + cCodFun ) ) .and. !( cCodFun == "AUA" .and. ! lMvPlInAUA .and. nRef > 1 )

   while ! BP1->(eof()) .and. BP1->( BP1_FILIAL + BP1_CODINT + BP1_CODTAB + BP1_CODFUN ) == xFilial("BP1") + cCodInt + cCodTab + cCodFun

         if nRef == BP1->BP1_NUMAUX
         
            nVlrAux	:= BP1->BP1_PERCAX
            lOK		:= .t.
            cAlias	:= "BP1"
            exit
            
         endIf
   
   BP1->(dbSkip())
   endDo
   
endIf

if lOK
        
	for nInd := 1 to len(aRet)
      
		if cCodFun == "AUA" .and. cMvPlCAAua == "2"  // Se for Aux Anestesista e configurado "2" via parametro, calculo pelo total de procedimentos executados.
			
			for nfor := 1 to len(aRet[nInd,5])
			
				if !( allTrim(aRet[nInd,1]) $ cMV_PLSCAUX )
					nValorHM += aRet[nInd,5,nFor,4]
				endIf
				
			next nFor
			
		elseIf cCodFun == "AUX" .and. cMvPlCAAux $ "2,3"  // Se for Aux Medico e configurado "2" via parametro, calculo pelo total de procedimentos executados.
			    
			    
			for nfor := 1 to len(aRet[nInd,5])
			
				if allTrim(aRet[nInd,1]) $ allTrim( PLSCHMP( cCodFun ) ) 
			  		nValorHM += aRet[nInd,5,nFor,4] 
	            endIf
	            
			next nFor
			
		elseIf allTrim(aRet[nInd,1]) $ allTrim( PLSCHMP( cCodFun ) )
       
			for nfor := 1 to len(aRet[nInd,5])
				nValorHM += aRet[nInd,5,nFor,4]
			next nFor	
					
			exit
			
		endIf
       
	next nInd

	if nValorHM == 0 .and. len(aVlBloq) >= 1
   
		aVlBloq := aClone(aVlBloq)[1]
      
		for nInd := 1 to len(aVlBloq)
      
	   		if allTrim(aVlBloq[nInd,1]) $ allTrim( PLSCHMP( cCodFun ) )
          
				for nfor := 1 to len(aVlBloq[nInd,5])
				
					if len(aVlBloq[nInd]) >= 17 .and. aVlBloq[nInd,5,nFor,11] == '1' .and. aVlBloq[nInd,17] > 0
				
				   		nValorHM += aVlBloq[nInd,5,nFor,4] / ( 1 + ( aVlBloq[nInd,17] / 100 ) )
				
					else
				
						nValorHM += aVlBloq[nInd,5,nFor,4]
				
					endIf
					
				next nFor
				
        	  	exit
		
			endIf
			
		next nInd
		
	endIf   
   
 	nVlrAuxCal := ( ( nValorHM * nVlrAux ) / 100 )

	aadd( aRetAux , { round( nVlrAux , nDecCOF ) , cAlias , nRef , round( nVlrAuxCal , nDecBAS ) , 0 , nFatMul , "% PM" , 0 , 0 , "0" , '0' } )
   
else

	PLSPOSGLO( PLSINTPAD() , __aCdCri037[1] , __aCdCri037[2] )
	cCodCri := __aCdCri037[1]
	cMsg    := cCodCri +" - "+ PLSBCTDESC()
   
endIf

//Ponto de Entrada para manipular os valores de AUX                                                          
if existBlock("PLMANIAUX")
    aRetAux := execBlock("PLMANIAUX",.f.,.f.,{aRetAux })
endIf

return( { lOK , cMsg , cCodCri , aRetAux } )

/*/{Protheus.doc} PLSCOMEVE
Busca a composicao do evento da TDE
Retorno da Funcao                                                    
1 => Codigo da unidade de medida de saude                            
2 => Ordem de prioridade da unidade de medida                        
3 => Valor da unidade                                                
4 => Valor medio                                                     
5 => Percentual acima                                                
6 => Expressao ADVPL para calcular o procedimento                    
7 => Unidade de Medida(CH, M2, PA, ...)     
lRetCoC (retorna composicao convertida) - indica se a composicao a ser retornada deve ser a da tabela de conversao

@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSCOMEVE(cCodTab,cCodPad,cCodPro,cCodInt,dDatPro,cTipoGuia,lRetCoC,lCobCoPart,cCodRDA,cCodEsp,cSubEsp,;
				   cCodLoc,cOrigem,aPartic,lAneste,aVetTab,lRegPtu)
local aAreaBR8		:= BR8->(getArea())
                         
local aRet        	:= {}
local nfor        	:= 0
local cConsFat    	:= ""
local cConsBd     	:= ""  
local cBloqPag	  	:= ""
local dDatAnalise   := ctod("")                                      
local cConsHES      := ""
local cCodUnmNeg  	:= getNewPar("MV_PLSUNDS","INC")         
local cPLSREGANVE 	:= getNewPar("MV_PLSRADP","1")
local cPorteMed   	:= ""
local aParPtoEnt  	:= {}    
local nValRef	  	:= 0
local cCodAux 	  	:= ""
local cChave      	:= ""
local cConsViA    	:= ""            
local nPos          := 0
local nValRefBDN	:= 0
local nPerPro 		:= 0
local lFoundBDN		:= .f.
local lConsHE		:= .t.
local lBD4Found		:= .f.
local lUnm			:= .f.
local cCodTpa		:= ""
local cCodTiss		:= ""
local cAliasTB    	:= ""	
local aDadUsr		:= PLSGETUSR()
local aRetTab       := {}
local aUnmAUA		:= {}                            
local lMV_PLSCZDP	:= getNewPar("MV_PLSCZDP",.f.)
local cMV_PLSCAUX	:= getNewPar("MV_PLSCAUX","AUX")
local lMVPLPGPAN 	:= getNewPar("MV_PLPGPAN",.f.)

local cHashCHV		:= ""
local lGHash		:= .f.

default dDatPro    	:= dDataBase
default cTipoGuia  	:= ""
default lRetCoC    	:= .f.
default lAneste     := .f. //	Desativado na versão 9.1 do PTU Batch
default lCobCoPart 	:= .t.
default cCodRDA	   	:= ""
default cCodEsp	   	:= ""
default cSubEsp	   	:= ""
default cCodLoc    	:= ""
default cOrigem    	:= '0'
default aPartic     := {}
default aVetTab		:= {}
default lRegPtu		:= .F.

cCodLoc := subStr(cCodLoc,1,3)

if empty(cCodTab) .and. empty(aVetTab)
	
	if ! empty(cCodRda) .and. BAU->BAU_CODIGO <> cCodRda
		BAU->( dbSetOrder(1))
		BAU->( msSeek(xFilial("BAU") + cCodRda ) )
	endIf	

	aRetTab := PLSRETTAB(cCodPad,cCodPro,dDatPro,cCodInt,cCodRda,cCodEsp,cSubEsp,cCodLoc,;
 					 	 dDatPro,"1",cCodInt,""/*BD6->BD6_CODPLA*/,"1","1",nil,;
 					 	 iIf( ! empty(BAU->BAU_TIPPRE),BAU->BAU_TIPPRE,nil),nil,nil,(cTipoGuia=='04'))
 					 
 	cCodTab := aRetTab[3]
 	cAliasTB:= aRetTab[4]
     					 
elseIf ! empty(aVetTab)

	cCodTab 	:= aVetTab[3]
	cAliasTB 	:= aVetTab[4]
	
endIf

cHashCHV := md5( UID_COMEVE + allTrim(cCodTab) + allTrim(cCodPad) + allTrim(cCodPro) + allTrim(cCodInt), 2 )
lGHash	 := PLGetGD(UID_COMEVE, cHashCHV, @aRet)

if ! lGHash
	
	if existBlock("PLSDATAN")
	   cPLSREGANVE := execBlock("PLSDATAN",.f.,.f.,{cTipoGuia,cPLSREGANVE})
	endIf
	
	if cPLSREGANVE == "1" //data do evento
	
	   dDatAnalise := dDatPro
	
	   if empty(dDatPro)
	      dDatAnalise := dDataBase
	   endIf
	   
	//data da mudanca de fase/valorizacao      
	else 
	   dDatAnalise := dDataBase
	endIf   
	
	//Composicao da TDE                                                            
	BD4->(dbSetOrder(1)) //BD4_FILIAL+BD4_CODTAB+BD4_CDPADP+BD4_CODPRO+BD4_CODIGO+dtos(BD4_VIGINI)
	if BD4->( msSeek(xFilial("BD4") + cCodInt + cCodTab + cCodPad + allTrim(cCodPro) ) )
		   
	   while ! BD4->(eof()) .and. BD4->( BD4_FILIAL + BD4_CODTAB + BD4_CDPADP + allTrim(BD4_CODPRO) ) == xFilial("BD4") + cCodInt + cCodTab + cCodPad + allTrim(cCodPro)
	
			if PLSINTVAL("BD4","BD4_VIGINI","BD4_VIGFIM",dDatAnalise)
			
				lBD4Found := .t.
				
	        	exit
	        	
	     	endIf
	     	
	   BD4->(dbSkip())
	   endDo
	   
	else
		// Esse item se faz necessario devido as Unimeds terem tabelas diferenciandas para medicamentos, materiais e etc.
		//entao é preciso varrer a bd4 para encontrar a composição. 
		If ! BD4->(MsSeek(xFilial("BD4")+cCodInt+cCodTab+cCodPad + AllTrim(cCodPro)))
			
			BD4->(DbSetOrder(2))
			if BD4->(MsSeek(xFilial("BD4") + allTrim(cCodPro)))
				
				While ! BD4->(Eof()) .And. BD4->(BD4_FILIAL+AllTrim(BD4_CODPRO)) == xFilial("BD4")+AllTrim(cCodPro)
					
					If BD4->BD4_CDPADP == cCodPad .And. PLSINTVAL("BD4","BD4_VIGINI","BD4_VIGFIM",dDatAnalise)
						cCodTab := Subs(BD4->BD4_CODTAB,5,3)
						lBD4Found := .t.	
						Exit
					Endif
					
				BD4->(DbSkip())
				endDo
				
			endIf
				
		endIf	
			
	endIf
	
	//Retorna os dados da tabela de conversao.	                                     
	if lBD4Found 
		
		if lRetCoC
		
			//Se existir tabela de conversao pego a composicao da tabela de conversao
			//na verdade eu somente posiciono no procedimento referente na nova tabela
			BF8->(dbSetOrder(1))
			if BF8->(msSeek(xFilial("BF8") + cCodInt + cCodTab)) .and. ! empty(BF8->BF8_TABCON)
	
				BD4->(dbSetOrder(1)) //BD4_FILIAL+BD4_CODTAB+BD4_CDPADP+BD4_CODPRO+BD4_CODIGO+dtos(BD4_VIGINI)                             
				if BD4->(msSeek(xFilial("BD4") + cCodInt + BF8->BF8_TABCON + cCodPad + cCodPro ) )
					cCodTab := BF8->BF8_TABCON
				endIf
				
	 		endIf
	 		
	 	endIf
	 	
	 	BR8->(dbSetOrder(1))
	    BD3->(dbSetOrder(1))
		BDN->(dbSetOrder(1))
	 	
	   	while ! BD4->(eof()) .and. xFilial("BD4") + cCodInt + cCodTab + cCodPad + allTrim(cCodPro) == BD4->(BD4_FILIAL+BD4_CODTAB+BD4_CDPADP+allTrim(BD4_CODPRO))
	   
	         if (BD4->BD4_CODIGO $ cCodUnmNeg) 
	            BD4->(dbSkip())
	            loop
	         endIf 
	         
			 cCodTpa  := BD4->BD4_CODTPA
	   	 	 cConsFat := BD4->BD4_CONSFT
	   	     
	         //A TDE agora e por vigencia...
	         if PLSINTVAL("BD4","BD4_VIGINI","BD4_VIGFIM",dDatAnalise) .Or. lRegPtu
	
	            if BD3->(msSeek(xFilial("BD3")+BD4->BD4_CODIGO))
	         
				   	if empty(cConsFat)
						cConsFat := BD3->BD3_CONSFT
		           	endIf   
	               
	                cConsBd  := BD3->BD3_CONSBD
	                cBloqPag := BD3->BD3_PAGBLO
	
					//Verifica se a Unidade de Medida Considera Calculo de Horario Especial	
					if !( BD3->BD3_CONSHE == "1" )
						lConsHE := .f.
					else
						lConsHE := .t.
					endIf
				
	                cPorteMed := BD4->BD4_PORMED
	                cConsViA  := BD3->BD3_CONSVA
	               
	               	if BR8->(msSeek(xFilial("BR8")+BD4->(BD4_CDPADP+BD4_CODPRO)))
	               
	                  	cConsHES := BR8->BR8_ADCNOT
	                  
	                  	if BR8->BR8_CONSFT == "0" //Nao e para considerar fat.multiplicacao..
	                    	cConsFat := "0"
	                  	endIf   
	                  	
	               	else
	                  	cConsHES := "0" 
	               	endIf
	               
	               	if cOrigem == '1'
	               
					   	cChaveBDN  := xFilial("BDN")+cCodRda+cCodInt+cCodLoc+cCodEsp+cCodTab+cCodPad+cCodPro+BD4->BD4_CODIGO
	
	 	                if BDN->(msSeek(cChaveBDN))
	 	                
					      	nValRef := BDN->BDN_REF
						
							//MV_PLSCZDP = Considera Zero na Diferenciacao do Valor do Procedimento.
							if lMV_PLSCZDP
								lFoundBDN := .t. 
							endIf
							
					   	endIf
					   	
			       	endIf       
			       
			       	if nValRef == 0 .and. ! lFoundBDN 
						nValRef 	:= BD4->BD4_VALREF
						lFoundBDN 	:= .f.
			       	endIf
	         		
	                nPerPro := BD4->BD4_PERPRO
	                  
	               	if !( allTrim(BD4->BD4_CODIGO) $ cMV_PLSCAUX )
	               
						aadd( aRet , {	BD4->BD4_CODIGO					,;	//01
										PLSBD3ORDEM(BD3->BD3_ORDEM)		,;	//02
										nValRef							,;	//03
										BD4->BD4_VLMED					,;	//04
										BD4->BD4_PERACI					,;	//05
										BD3->BD3_RDMAKE					,;	//06
										allTrim(BD3->BD3_UNIDAD)		,;	//07
										BD3->BD3_TIPVAL					,;	//08
										cConsFat						,;	//09
										cConsHES						,;	//10
										cConsBd							,;	//11
										cPorteMed						,;	//12
										cBloqPag						,;	//13
										cConsViA						,;	//14
										cCodTab							,;	//15
										cCodTpa							,;	//16
										cCodTiss						,;	//17
										lConsHE							,;	//18 - Validacao da Aplicacao do HE na Unidade de Medida
										nPerPro							,;	//19
										BD4->BD4_VIGINI					,;	//20
										BD4->BD4_VIGFIM                 ,;  //21
										cAliasTB } )                        //22 Especificacao dos elementos do array no cabecalho da funcao
	               
	               	else
	               
	                   nValRefBDN := BD4->BD4_VALREF
	                   
	                   if lFoundBDN
							nValRefBDN := NoRound(nValRef)
	                   endIf
	
	                   // Se a regra para anestesista for para apenas 1 profissional, altera nValRefBDN						
	                   if allTrim(BD4->BD4_CODIGO) == "AUA" .and. !getNewPar("MV_PLINAUA",.f.)
							nValRefBDN := 1
	                   endIf
	
	                   //Se for auxiliar faz 1 lancto de acordo com a qtd...                          
	                   for nfor := 1 to nValRefBDN      
	
		                    //Ajuste para colocar a participacao correta
	                    	if BD4->BD4_CODIGO = "AUX"  
		                        cCodTpa := allTrim( strZero(nFor, 2) )
		                    endIf 
	                       
							aadd( aRet , {	BD4->BD4_CODIGO					,;
											PLSBD3ORDEM(BD3->BD3_ORDEM)		,;
											nFor							,;
											BD4->BD4_VLMED					,;
											BD4->BD4_PERACI					,;
											BD3->BD3_RDMAKE					,;
											allTrim(BD3->BD3_UNIDAD)		,;
											BD3->BD3_TIPVAL					,;
											cConsFat						,;
											cConsHES						,;
											cConsBd							,;
											cPorteMed						,;
											cBloqPag						,;
											cConsViA						,;
											cCodTab							,;
											cCodTpa							,;
											cCodTiss						,;
											lConsHE							,;//Validacao da Aplicacao do HE na Unidade de Medida
											nPerPro							,;
											BD4->BD4_VIGINI					,;
											BD4->BD4_VIGFIM,;
											cAliasTB } ) // Especificacao dos elementos do array no cabecalho da funcao
		               next
		               
					   nValRefBDN := 0 
			 		   lFoundBDN  := .f.
			 		   
	               	endIf
	                                  
					aVigAtu := {"BD4",BD4->BD4_VIGINI, BD4->BD4_VIGFIM }
	            endIf
	            
	         endIf   
	         
	   nValRef := 0 
	       
	   BD4->(dbSkip())
	   endDo
	   
	   BR8->(restArea(aAreaBR8))
	   
	endIf
	
	//regra 4 cbhpm - inclui unidade PAP caso nao exista na composicao do evento
	if lMVPLPGPAN .and. len(aPartic) > 0
	
		lUnm := .f.
	
		if valtype(aPartic[1,len(aPartic[1])]) == "A" .and. aScan(aPartic[1,len(aPartic[1])],{|x| x == getNewPar("MV_PLUNMAN","PAP")}) > 0 .or. aScan(aRet,{|x| x[1] == getNewPar("MV_PLUNMAN","PAP")}) > 0
			lUnm := .t.
		endIf
		
		if ! lUnm			
	
			aUnmAUA := PLUNMAUA(cCodInt,cCodTab,getNewPar("MV_PLUNMAN","PAP"),getNewPar("MV_PLSQPOR","3"),dDatPro,len(aRet[1]))
			
			if len(aUnmAUA) > 0
				aadd(aRet,aUnmAUA)
			endIf
			
		endIf	
		
	endIf
	
	//ATENCAO:
	//O aRet retornado deve estar na order do BD4. Se for uma ordem diferente do BD7, caso
	//ocorra ajuste de valor (arredondamento) o mesmo pode ser feito em unidade diferente 
	//podendo ocorrer da base da coparticipacao ficar diferente.
	//Coloca os componentes do Evento em ordem de prioridade
	aRet := aSort(aRet,,,{|x,y| x[2] < y[2]})
	
	//Ponto de entrada para manipular regras da composicao do evento 
	if existBlock("PLSCOMEV")
	   aParPtoEnt 	:= {aRet,cCodTab,cCodPad,cCodPro,dDatPro,cCodRDA,cTipoGuia,aPartic}
	   aRet       	:= execBlock("PLSCOMEV",.f.,.f.,aParPtoEnt)
	endIf
	
	PLSetGD(UID_COMEVE, cHashCHV, aRet)
	
endIf

return(aRet)

/*/{Protheus.doc} PLSRETTAB
Busca a tabela de pagamento de uma rda
@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSRETTAB(cCodPad,cCodPro,dDatAnalise,cCodInt,cCodRDA,cEspec,cSubEsp,cCodLoc,;
				   dDatPro,cTipo,cOpeOri,cCodProduto,cModExec,cAcao,aDadUsr,cTipPre,;
				   cRegPag,cRegCob,lReembolso,cUFAte,cMunAte,cRegAte,cFinAte,lObsoleto,lweb,;
				   cTipAte,cCodEmp,cAno,cMes)
local cCodTab 	 	:= ""
local lOk     	 	:= .t.
local cMsg    	 	:= ""
local cAlias  	 	:= ""
local cCodCri 	 	:= ""
local aRetFun		:= {}
local lInterc    	:= .f.
local cCodOpeInt 	:= ""
local aRetInt    	:= {}
local cREGGOP    	:= ""
local cGRUOPE    	:= ""
local nNiveis    	:= 0
local nForBE9    	:= 1
local nForBC0	 	:= 1
local cCodAux    	:= ""
local aOrdensNiv 	:= {} 
local nFor		 	:= 0
local __XaRetTabPre	:= {.f.,{}}
local cTabPre 	 	:= ""
local cSlvTab 	 	:= ""
local cSlvAli	 	:= ""
local lTabEsp 	 	:= .f.
local nTab		 	:= 0
local aTabs		 	:= {}
local nBmb		 	:= 0
local aCodTab    	:= {}
local aRtTab		:= {}
local lFoundBB8		:= .f.
local aVigAtu		:= {}	
local aRetReaprov   := {}           
local cCodPla    	:= ""
local cNameBE9		:= BE9->(retSqlName("BE9"))
local cNameBC0		:= BC0->(retSqlName("BC0"))
local lPLBC0SQL     := existBlock("PLBC0SQL")
local lCobCoPart    := .F.

local cHashCHV 		:= md5( UID_RETTAB + allTrim(cCodPad) + allTrim(cCodPro) + dtos(dDatAnalise) + allTrim(cCodInt), 2 )
local lGHash		:= PLGetGD(UID_RETTAB, cHashCHV, @aRtTab)

default cOpeOri    	:= PLSINTPAD()
default cTipo      	:= "1" //1 Pagar 2 Receber
default cCodProduto	:= ""
default dDatPro    	:= dDatAnalise
default cModExec   	:= "1"
default cAcao      	:= "1"
default aDadUsr    	:= {}                    
default cTipPre    	:= ""                    
default cRegPag		:= ""
default cRegCob		:= ""
default lReembolso 	:= .f.
default cUFAte     	:= ""
default cMunAte    	:= ""
default cRegAte		:= ""
default cFinAte		:= ""
default lObsoleto	:= .f.
default lWeb		:= .f.
default cTipAte   	:= ""
default cCodEmp     := ""  
default cAno        := ""
default cMes        := ""

if ! lGHash

	BMB->(dbSetOrder(1))
	
	// Monta matriz de apoio __aNiveis...
	if __cCdTbPd <> cCodPad .or. len(__aNiveis) == 0
		__cCdTbPd := cCodPad
		__aNiveis := PLSESPNIV(cCodPad)
	endIf
		
	nNiveis := (__aNiveis[1]+1)
	
	if len(aDadUsr) == 0
	   aDadUsr := PlsGetUsr()
	endIf    
	
	if empty(cRegAte) .and. len(aDadUsr) > 0 .and. aDadUsr[1]
		cRegAte := iIf( len(aDadUsr) >= 92 , aDadUsr[92], cRegAte )
	endIf	
	
	cCodLoc := subStr(cCodLoc,1,3)
	cCodPla := iIf( len(aDadUsr) >= 11,aDadUsr[11], "")
	
	if existBlock("PLSFIATE")
	   cFinAte := execBlock("PLSFIATE",.f.,.f.,{cFinAte})
	endIf
	
	BB8->(dbSetOrder(1))
	lFoundBB8 := SeekBB8E(cCodRDA,cCodInt,cCodLoc)
	
	if lFoundBB8
		cUFAte	:= iIf(empty(cUFAte),BB8->BB8_EST,cUFAte)
		cMunAte := iIf(empty(cMunAte),BB8->BB8_CODMUN,cMunAte)
	endIf
	
	//Se for reembolso busco as tabelas para reembolso	 
	if lReembolso
	
		//Ordem de pesquisa:
		//Municipio         
		//Estado     
		//Tabela de vinculo TDES (B7T) x Operadora        
		//Operadora
		aOrdensNiv := { "B13", "B12", "B7T", "BA0" }
		
		//Este P.E. permite alterar a ordem de pesquisa.
		
		if existBlock("PLSTABPA")
		   aOrdensNiv := execBlock("PLSTABPA",.f.,.f.,{aOrdensNiv,lReembolso})                                         
		endIf
		
		// Realiza a busca
		for nfor := 1 to len(aOrdensNiv)
			
			if aOrdensNiv[nFor] == "B13" .and. empty(cCodTab)
			
				// Verifico pelo campo de Estado e Municipio de Atendimento	    
		   		if !empty(cUFAte) .and. !empty(cMunAte)
		   		
					// Depois localiza o municipio com vigencia ativa.
					B13->(dbSetOrder(1)) //B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN+B13_CODTAB+B13_SEQUEN
					if B13->(msSeek(xFilial("B13")+cCodInt+cUFAte+cMunAte))
					
						while !B13->( eof() ) .and. B13->(B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN) == xFilial("B13")+cCodInt+cUFAte+cMunAte
														
							if PLSINTVAL("B13","B13_VIGDE","B13_VIGATE",dDatAnalise)
												
								if ! empty(B13->B13_CODTAB)
								
									if PLCHRETB(cCodPro, B13->B13_CODTAB)
										
										cCodTab := subStr(B13->B13_CODTAB,5,3)
										
									endIf
									
								else
								
									// Trata amarração com a nova tabela de preço.
									if empty(cCodTab) .and. ! empty(B13->B13_TABPRE)
									
										__XaRetTabPre := eval(__XbRetTabPre, B13->B13_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B13',cEspec,nil, lCobCoPart)
										
										if __XaRetTabPre[1]
										
											if PLCHRETB(cCodPro, __XaRetTabPre[2][7])
											
												cCodTab := __XaRetTabPre[2][7]
												
												if empty(cCodTab)
													cCodTab := PLSTBBD4(cCodPad, cCodPro, dDatAnalise)
											endIf
													
											endIf
											
										endIf
										
									endIf
									
								endIf
								
								if PLSRTPTP(aOrdensNiv[nFor], cCodTab, @cAlias, @cSlvTab, @cSlvAli, @aVigAtu, B13->B13_VIGDE, B13->B13_VIGATE)
									exit
								endIf
								
							endIf
							
						B13->( dbSkip() )
						endDo
						
					endIf
										
				endIf
				
			elseIf aOrdensNiv[nFor] == "B12" .and. empty(cCodTab)
			
				if ! empty(cUFAte)
				
					B12->(dbSetOrder(1)) //B12_FILIAL, B12_CODINT, B12_CODEST
					if B12->(msSeek(xFilial("B12")+cCodInt+cUFAte)) //cTabPes
				
						while !B12->( eof() ) .and. B12->(B12_FILIAL+B12_CODINT+B12_CODEST) == xFilial("B12")+cCodInt+cUFAte
				
							if PLSINTVAL("B12","B12_VIGDE","B12_VIGATE",dDatAnalise)					
				
								if !empty(B12->B12_CODTAB)
				
									if PLCHRETB(cCodPro,B12->B12_CODTAB)
										
										cCodTab := subStr(B12->B12_CODTAB,5,3)
										
									endIf
									
								else
									
									if empty(cCodTab) .and. ! empty(B12->B12_TABPRE)
									
										__XaRetTabPre := eval(__XbRetTabPre, B12->B12_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B12',cEspec,nil, lCobCoPart)
										
										if __XaRetTabPre[1]
											
											if PLCHRETB(cCodPro,__XaRetTabPre[2][7])
	
												cCodTab := __XaRetTabPre[2][7]
												
												if empty(cCodTab)
													cCodTab := PLSTBBD4(cCodPad, cCodPro, dDatAnalise)
											endIf
												
											endIf
											
										endIf
										
									endIf
									
								endIf
								
								if PLSRTPTP(aOrdensNiv[nFor], cCodTab, @cAlias, @cSlvTab, @cSlvAli, @aVigAtu, B12->B12_VIGDE, B12->B12_VIGATE)
									exit
								endIf
								
							endIf
							
						B12->( dbSkip() )
						endDo
						
					endIf
				endIf
				
			elseIf aOrdensNiv[nFor] == "BA0" .and. empty(cCodTab)
			
				BA0->(dbSetOrder(1))
				if BA0->(msSeek(xFilial("BA0")+cCodInt)) .and. ! empty(BA0->BA0_TBRFRE)
					
					if PLCHRETB(cCodPro,cCodInt+BA0->BA0_TBRFRE)
	
						cCodTab := BA0->BA0_TBRFRE
						
					endIf
					
					PLSRTPTP(aOrdensNiv[nFor], cCodTab, @cAlias, @cSlvTab, @cSlvAli, @aVigAtu)
					
				endIf
				
			elseIf  aOrdensNiv[nFor] == "B7T" .and. empty(cCodTab)
			
				B7T->(dbSetOrder(1))
				if B7T->(msSeek(xFilial("B7T") + cCodInt + cCodPad))
				
					while B7T->(!eof()) .and. xFilial("B7T")+cCodInt+cCodPad == B7T->(B7T_FILIAL+B7T_CODINT+B7T_CODPAD)
					
						if ! empty(B7T->B7T_TABREE)
					
							if PLCHRETB(cCodPro, cCodInt + B7T->B7T_TABREE)
					
								cCodTab := B7T->B7T_TABREE
								
							endIf
							
							if PLSRTPTP(aOrdensNiv[nFor], cCodTab, @cAlias, @cSlvTab, @cSlvAli, @aVigAtu)
								exit
							endIf
												
						endIf
						
					B7T->(dbSkip())
					endDo
					
				endIf
				
			endIf 
			
			if ! empty(cCodTab)
				exit
			endIf
			
		next
		
	else
	          
	    if empty(cCodTab)
	
			// Quando este parametro esta vazio a ordem segue busca dinamica
			if empty( allTrim(getNewPar("MV_PLSTBPD","") ) )
			 
				//Ordem de pesquisa:                       
				//Vigencias do Grupo Operadora             
				//local de Atendimento X Especialidade X Produto
				//local de Atendimento                     
				//Estado                                   
				//Municipio                                
				//Operad x Tp Prest x Pagto                
				//Operadora x Tdes Pagto e Recto           
				//Operadora                                
				aOrdensNiv := { "BGH", "BBI", "BB8", "B12", "B13", "BMB", "BH0", "B24", "B30", "B85", "B29", "BA0" }
				
			// padrao	
			else         
				
				//Ordem de pesquisa:                       
				//Vigencias do Grupo Operadora             
				//Loc. de Atend. X Espec. X Produto X Proced.  
				//local de Atendimento X Especialidade X Produto
				//Loc. de Atend. X Espec. X Proc. Aut.     
				//local de Atendimento                     
				//Operad x Tp Prest x Pagto                
				//Operadora x Tdes Pagto e Recto           
				//Operadora                                
				//Municipio                                
				//Estado	                                
				aOrdensNiv := { "BGH", "BE9", "BBI", "BC0", "BB8", "BMB", "BC5", "BH0", "B24", "B30", "B13", "B12", "B85", "B29", "BA0" }
				
			endIf
			
			//* = Permite Parametrização de tabela de valorização
			//Este P.E. permite alterar a ordem de pesquisa.
			if existBlock("PLSTABPA")
				aOrdensNiv := execBlock("PLSTABPA",.f.,.f.,{aOrdensNiv,lReembolso,lObsoleto})
			endIf
			
			if len(aDadUsr) == 0
	   			aDadUsr := PlsGetUsr()
	   		endIf	
		   	
		    if len(aDadUsr) >= 45
		    	cOpeOri := aDadUsr[45]     
		    endIf
	    
			aRetInt    := PLINTERC(cTipo,cCodRda,cOpeOri,cRegPag,cRegCob)
			lInterc    := aRetInt[1]
			cCodOpeInt := aRetInt[2]
		
			// Realiza a busca
			for nfor := 1 to len(aOrdensNiv)    
				
				if aOrdensNiv[nFor] == "BGH" .and. empty(cCodTab)	
					
					if len(aDadUsr) >= 63
					   cREGGOP := aDadUsr[63]
					   cGRUOPE := aDadUsr[64]
					endIf
					
					//Verifica se e intercambio atraves de rotina generica
					//Se for intercambio pega do grupo de operadora...
					
					if lInterc .or. cREGGOP == "1"
					
					   if ! empty(cCodOpeInt) .and. BA0->(BA0_CODIDE+BA0_CODINT) <> cCodOpeInt
					      BA0->(dbSetOrder(1))
					      BA0->(msSeek(xFilial("BA0")+cCodOpeInt))
					   endIf
			   
					   if cREGGOP <> "1"
					      cGRUOPE := BA0->BA0_GRUOPE
					   endIf   
			      
					   BGH->(dbSetOrder(1))
					   BGH->(msSeek( xFilial("BGH") + cGRUOPE))
					   
					   while ! BGH->(eof()) .and. BGH->(BGH_FILIAL+BGH_GRUOPE) == xFilial("BGH") + cGRUOPE
					
					         if PLSINTVAL("BGH", "BGH_DATINI", "BGH_DATFIN", dDatAnalise) 
					                        
					            if cTipo == "1" .and.  ( ! empty(BGH->BGH_TABPAG) .and. BAU->BAU_TIPPRE == getNewPar("MV_PLSTPIN","OPE") )
				                   
				                   	cCodTab := BGH->BGH_TABPAG
				                   	
					            elseIf cTipo == "2" .and. ( ! empty(BGH->BGH_TABREC) .and. cOpeOri <> PLSINTPAD() )
									
				                   	cCodTab := BGH->BGH_TABREC
				                   	
					            endIf
					            
					            if PLSRTPTP(aOrdensNiv[nFor], cCodTab, @cAlias, @cSlvTab, @cSlvAli, @aVigAtu, BGH->BGH_DATINI, BGH->BGH_DATFIN)
									exit
								endIf
					               
					         endIf
					
					   BGH->(dbSkip())
					   endDo
			
					endIf        
					      
				elseIf aOrdensNiv[nFor] == "BE9" .and. empty(cCodTab)
					
					//Verifico no nivel de Loc. de Atend. X Espec. X Produto X Proced.     
					cSQL := "SELECT R_E_C_N_O_ REC FROM " + cNameBE9 + " WHERE "
					cSQL += "BE9_FILIAL = '" + xFilial("BE9") + "' AND "
					cSQL += "BE9_CODIGO = '" + cCodRDA + "' AND "
					cSQL += "BE9_CODINT = '" + cCodInt + "' AND "
					cSQL += "BE9_CODLOC = '" + cCodLoc + "' AND "
					cSQL += "BE9_CODESP = '" + cEspec  + "' AND "
					cSQL += "BE9_CODPLA = '" + cCodProduto + "' AND "
					cSQL += "BE9_CODPAD = '" + cCodPad + "' AND "
					cSQL += "BE9_CODTAB <> '' AND "
					
					cSQL += PLREQNI("BE9", "BE9_CODPRO", __aNiveis[2], cCodPro)
					
					cSQL += "( '" + dtos(dDatAnalise) + "' >= BE9_VIGDE  OR BE9_VIGDE  = '' ) AND "
					cSQL += "( '" + dtos(dDatAnalise) + "' <= BE9_VIGATE OR BE9_VIGATE = '' ) AND "
					
					cSQL +=  cNameBE9 + ".D_E_L_E_T_ = ' ' "
					
					dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
	
					if ! PLSAUTPDIR->(eof())
					
						BE9->(dbGoTo(PLSAUTPDIR->(REC)))
						
						cCodTab := BE9->BE9_CODTAB
						
						PLSRTPTP(aOrdensNiv[nFor], cCodTab, @cAlias, @cSlvTab, @cSlvAli, @aVigAtu, BE9->BE9_VIGDE, BE9->BE9_VIGATE)
						
					endIf
					
					PLSAUTPDIR->(dbCloseArea())
				
				elseIf aOrdensNiv[nFor] == "BBI" .and. empty(cCodTab) // testado - ok.
	
					BBI->(dbSetOrder(1))
					if BBI->(msSeek(xFilial("BBI")+cCodRDA+cCodInt+cCodLoc+cEspec+cCodProduto))
		
						while !BBI->( eof() ) .and. BBI->BBI_CODIGO+BBI->BBI_CODINT+BBI->BBI_CODLOC+BBI->BBI_CODESP+BBI->BBI_CODPRO == cCodRDA+cCodInt+cCodLoc+cEspec+cCodProduto
						
							// Faz a analize da vigencia.
							if BBI->BBI_ATIVO <> "0" .and. PLSINTVAL("BBI","BBI_VIGDE","BBI_VIGATE",dDatAnalise)
							
								if ! empty(BBI->BBI_CODTAB)
								
									cCodTab := subStr(BBI->BBI_CODTAB,5,3)
									
								else
									
									// Trata amarração com a nova tabela de preço.
									if empty(cCodTab) .and. !empty(BBI->BBI_TABPRE)
	
										__XaRetTabPre := eval(__XbRetTabPre, BBI->BBI_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BBI',cEspec,nil, lCobCoPart)
										
										if __XaRetTabPre[1]
										
											cCodTab := __XaRetTabPre[2][7]
											
											if empty(cCodTab)
												cCodTab := PLSTBBD4(cCodPad, cCodPro, dDatAnalise)
											endIf
											
										endIf
										
									endIf
									
								endIf
								
								if PLSRTPTP(aOrdensNiv[nFor], cCodTab, @cAlias, @cSlvTab, @cSlvAli, @aVigAtu, BBI->BBI_VIGDE, BBI->BBI_VIGATE)
									exit
								endIf	
								
							endIf
							
						BBI->( dbSkip() )
						endDo
						
					endIf
					
				elseIf aOrdensNiv[nFor] == "BC0" .and. empty(cCodTab)
	
					//Verifico no nivel de Loc. de Atend. X Espec. X Proc. Aut.     		 
					cSQL := "SELECT BC0_CODTAB,BC0_BANDA,BC0_VALREA,BC0_PERDES,BC0_NIVEL,BC0_FORMUL,BC0_VALCH,BC0_EXPRES,BC0_VIGDE,BC0_VIGATE FROM " + cNameBC0 + " WHERE "
					cSQL += "BC0_FILIAL = '" + xFilial("BC0") + "' AND "
					cSQL += "BC0_CODIGO = '" + cCodRDA + "' AND "
					cSQL += "BC0_CODINT = '" + cCodInt + "' AND "
					cSQL += "BC0_CODLOC = '" + cCodLoc + "' AND "
					cSQL += "BC0_CODESP = '" + cEspec  + "' AND "
					cSQL += "BC0_CODPAD = '" + cCodPad + "' AND "
					cSQL += "BC0_CODTAB <> '' AND "
					
					cSQL += PLREQNI("BC0", "BC0_CODOPC", __aNiveis[2], allTrim(cCodPro))
					
					cSQL += "( '" + dtos(dDatAnalise) + "' >= BC0_VIGDE  OR BC0_VIGDE  = '' ) AND "
					cSQL += "( '" + dtos(dDatAnalise) + "' <= BC0_VIGATE OR BC0_VIGATE = '' ) AND "
	              	cSQL += "( BC0_DATBLO = '' OR BC0_DATBLO > '" + dtos(dDatAnalise) + "' ) AND "
					cSql += "( (BC0_FORMUL = '1' AND (BC0_VALREA > 0 OR BC0_VALCH > 0 OR BC0_BANDA > 0 OR BC0_UCO > 0)) OR "
					cSql += "(BC0_FORMUL = '2' AND BC0_EXPRES <> ' ') ) AND "
					cSQL +=  cNameBC0 + ".D_E_L_E_T_ = '' "
					
					if lPLBC0SQL
						cSQL := execBlock("PLBC0SQL",.f.,.f.,{cSQL,cCodRda,cCodInt,cCodLoc,cEspec,cSubEsp,cCodPro,cCodPad})
					endIf
					
					dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
					
					if ! PLSAUTPDIR->(eof())
					
						cCodTab := PLSAUTPDIR->BC0_CODTAB
					    nBanda  := PLSAUTPDIR->BC0_BANDA
	
						PLSRTPTP(aOrdensNiv[nFor], cCodTab, @cAlias, @cSlvTab, @cSlvAli, @aVigAtu, PLSAUTPDIR->BC0_VIGDE, PLSAUTPDIR->BC0_VIGATE)
					
					endIf
					
					PLSAUTPDIR->(dbCloseArea())
					
				elseIf aOrdensNiv[nFor] == "BB8" .and. empty(cCodTab)
	
					//Verifico no nivel de local de Atendimento
					if lFoundBB8 .and. ! empty(BB8->BB8_CODTAB)
					
						cCodTab := BB8->BB8_CODTAB
						
						PLSRTPTP(aOrdensNiv[nFor], cCodTab, @cAlias, @cSlvTab, @cSlvAli, @aVigAtu)
						
					endIf
					
				elseIf aOrdensNiv[nFor] == "BMB" .and. empty(cCodTab)
		
					for nBmb := 1 to 2  
						
						// Primeiro tenta achar parametrização para o tipo de prestador corrente.
						// Se não achar, tenta achar parametrização generica.
		   				if nBmb == 1
							cAuxTipPre := cTipPre
						else
							cAuxTipPre := space(TamSX3("BMB_TIPPRE")[1])
						endIf
						
						if BMB->(msSeek(xFilial("BMB")+cCodInt+cAuxTipPre))
							
							while !BMB->( eof() ) .and. BMB->BMB_CODINT + BMB->BMB_TIPPRE == cCodInt+cAuxTipPre
								
						   			// Faz a analize da vigencia.					
								if PLSINTVAL("BMB","BMB_VIGDE","BMB_VIGATE",dDatAnalise)
									
									if ! empty(BMB->BMB_CODTAB)
										
										cCodTab := BMB->BMB_CODTAB
										
									elseIf ! empty(BMB->BMB_TABPRE)
											
										__XaRetTabPre := eval(__XbRetTabPre, BMB->BMB_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BMB',cEspec,nil, lCobCoPart)
										
										if __XaRetTabPre[1]
										
											cCodTab := __XaRetTabPre[2][7]
											
											if empty(cCodTab)
												cCodTab := PLSTBBD4(cCodPad, cCodPro, dDatAnalise)
											endIf
											
										endIf
											
									endIf
									
									if PLSRTPTP(aOrdensNiv[nFor], cCodTab, @cAlias, @cSlvTab, @cSlvAli, @aVigAtu, BMB->BMB_VIGDE, BMB->BMB_VIGATE)
										exit
									endIf
										
								endIf
								
							BMB->( dbSkip() )
							endDo
							
						endIf
						
						if !empty(cCodTab) 
							exit
						endIf
					next
					
				elseIf aOrdensNiv[nFor] == "BH0" .and. empty(cCodTab)
					
					BH0->(dbSetOrder(1))
					
					if BH0->(msSeek(xFilial("BH0")+cCodInt+cCodPad))
					
						while ! BH0->(eof()) .and. xFilial("BH0")+cCodInt+cCodPad == BH0->(BH0_FILIAL+BH0_CODINT+BH0_CODPAD) 				
	
							if cTipo == "1"
								cCodTab := BH0->BH0_TABPAG
							else
								cCodTab := BH0->BH0_TABREC
							endIf
							
							if PLSRTPTP(aOrdensNiv[nFor], cCodTab, @cAlias, @cSlvTab, @cSlvAli, @aVigAtu)
								exit
							endIf
							
						BH0->(dbSkip())
						endDo
						
					endIf
					
				elseIf aOrdensNiv[nFor] == "BA0" .and. empty(cCodTab)
				
					BA0->(dbSetOrder(1))
					if BA0->(msSeek(xFilial("BA0")+cCodInt)) .and. ! empty(BA0->BA0_CODTAB)
					
						cCodTab := BA0->BA0_CODTAB
						
						PLSRTPTP(aOrdensNiv[nFor], cCodTab, @cAlias, @cSlvTab, @cSlvAli, @aVigAtu)
						
					endIf
					
				elseIf aOrdensNiv[nFor] == "B12" .and. empty(cCodTab)
					
					// Verifico pelo campo de Estado de Atendimento
					if !empty(cUFAte)
					
						B12->(dbSetOrder(1)) //B12_FILIAL, B12_CODINT, B12_CODEST
						if B12->(msSeek(xFilial("B12")+cCodInt+cUFAte))
							
							while !B12->( eof() ) .and. B12->(B12_FILIAL+B12_CODINT+B12_CODEST) == xFilial("B12")+cCodInt+cUFAte
							
								if PLSINTVAL("B12","B12_VIGDE","B12_VIGATE",dDatAnalise)									
									
									if ! empty(B12->B12_CODTAB)
									
										cCodTab := subStr(B12->B12_CODTAB,5,3)
										
									elseIf ! empty(B12->B12_TABPRE)
											
										__XaRetTabPre := eval(__XbRetTabPre, B12->B12_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B12',cEspec,nil, lCobCoPart)                  
										
										if __XaRetTabPre[1]
										
											cCodTab := __XaRetTabPre[2][7]
											
											if empty(cCodTab)
												cCodTab := PLSTBBD4(cCodPad, cCodPro, dDatAnalise)
											endIf
											
										endIf
										
									endIf
			
									if PLSRTPTP(aOrdensNiv[nFor], cCodTab, @cAlias, @cSlvTab, @cSlvAli, @aVigAtu, B12->B12_VIGDE, B12->B12_VIGATE)
										exit
									endIf
									
								endIf   
								
							B12->( dbSkip() )
							endDo
							
						endIf
						
					endIf
					
				elseIf aOrdensNiv[nFor] == "B13" .and. empty(cCodTab)
					
					// Verifico pelo campo de Estado e Municipio de Atendimento	    
			   		if !empty(cUFAte) .and. !empty(cMunAte)
			   		
						// Depois localiza o municipio com vigencia ativa.
						B13->(dbSetOrder(1)) //B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN+B13_CODTAB+B13_SEQUEN
						
						if B13->(msSeek(xFilial("B13")+cCodInt+cUFAte+cMunAte))
						
							while !B13->( eof() ) .and. B13->(B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN) == xFilial("B13")+cCodInt+cUFAte+cMunAte
															
								if PLSINTVAL("B13","B13_VIGDE","B13_VIGATE",dDatAnalise)								
									
									if ! empty(B13->B13_CODTAB)
										
										cCodTab := subStr(B13->B13_CODTAB,5,3)
										
									elseIf ! empty(B13->B13_TABPRE)
											
										__XaRetTabPre := eval(__XbRetTabPre, B13->B13_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B13',cEspec,nil, lCobCoPart)
										
										if __XaRetTabPre[1]
										
											cCodTab := __XaRetTabPre[2][7]
											
											if empty(cCodTab)
												cCodTab := PLSTBBD4(cCodPad, cCodPro, dDatAnalise)
											endIf
											
										endIf
										
									endIf
						
									if PLSRTPTP(aOrdensNiv[nFor], cCodTab, @cAlias, @cSlvTab, @cSlvAli, @aVigAtu, B13->B13_VIGDE, B13->B13_VIGATE)
										exit
									endIf
												
								endIf
								
							B13->( dbSkip() )
							endDo
							
						endIf
						
						if ! empty(cCodTab)
							exit
						endIf
						
					endIf	
									
				elseIf aOrdensNiv[nFor] == "B30" .and. empty(cCodTab)
	
					//Verifico no nivel de local de Atendimento X Especialidade X Produto
					B30->(dbSetOrder(1))
					if B30->(msSeek(xFilial("B30")+cCodRDA+cCodInt+cCodProduto))
					
						while !B30->( eof() ) .and. B30->B30_CODIGO+B30->B30_CODINT+B30->B30_CODPRO == cCodRDA+cCodInt+cCodProduto
						
							// Faz a analize da vigencia.					
							if PLSINTVAL("B30","B30_VIGDE","B30_VIGATE",dDatAnalise)
								
								if ! empty(B30->B30_CODTAB)
								
									cCodTab := subStr(B30->B30_CODTAB,5,3)
									
								elseIf ! empty(B30->B30_TABPRE)
										
									__XaRetTabPre := eval(__XbRetTabPre, B30->B30_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B30',cEspec,nil, lCobCoPart)
									
									if __XaRetTabPre[1]
									
										cCodTab := __XaRetTabPre[2][7]
										
										if empty(cCodTab)
											cCodTab := PLSTBBD4(cCodPad, cCodPro, dDatAnalise)
										endIf
										
									endIf
										
								endIf
								
								if PLSRTPTP(aOrdensNiv[nFor], cCodTab, @cAlias, @cSlvTab, @cSlvAli, @aVigAtu, B30->B30_VIGDE, B30->B30_VIGATE)
									exit
								endIf
								
							endIf
							
						B30->( dbSkip() )
						endDo
							
					endIf
					
				elseIf aOrdensNiv[nFor] == "BC5" .and. empty(cCodTab)
					
					// Redefine as variaveis de controle
					cTabPre := ""
					lTabEsp := .f.
					
					// Verifica se existe tabela de preço no local de atendimento. Esse codigo se refere a tabela de preço X RDA BC5.
					if  lFoundBB8 .and. ! empty(BB8->BB8_TABPRE)
						cTabPre := BB8->BB8_TABPRE
						lTabEsp := .t.
					endIf
					
					// Verifica se existe tabela de preço especifica para esta RDA.
					BC5->(dbSetOrder(1))
					if BC5->( msSeek(xFilial("BC5") + cCodInt + cCodRda) )
						
						// Processa as vigencias.
						while ! BC5->(eof()) .and. BC5->(BC5_FILIAL+BC5_CODINT+BC5_CODRDA) == xFilial("BC5")+cCodInt+cCodRda
							
							if ( lTabEsp .and. cTabPre == BC5->BC5_TABPRE ) .or. ( ! lTabEsp )
							
								if PLSINTVAL("BC5","BC5_DATINI","BC5_DATFIM",dDatAnalise)
								
									if ! empty(BC5->BC5_TABPRE)
										
										__XaRetTabPre := eval(__XbRetTabPre,BC5->BC5_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BC5',cEspec,nil, lCobCoPart)
										
										if __XaRetTabPre[1]
										
											cCodTab	:= __XaRetTabPre[2][7]
											
											if empty(cCodTab)
												cCodTab := PLSTBBD4(cCodPad, cCodPro, dDatAnalise)
											endIf
											
										endIf
			
										if PLSRTPTP(aOrdensNiv[nFor], cCodTab, @cAlias, @cSlvTab, @cSlvAli, @aVigAtu, BC5->BC5_DATINI, BC5->BC5_DATFIM)
											exit
										endIf
										
									endIf
									
								endIf
								
							endIf
						
						BC5->( dbSkip() )
						endDo
						
					endIf
					
				elseIf aOrdensNiv[nFor] == "B24" .and. empty(cCodTab)
					
					// Obtem as tabelas de preço disponiveis para este prestador na tabela B24 - Somente as que estiveram com vigencia em aberto.
					aTabs := aClone(SeekB24(cCodRDA,cCodInt,cCodLoc,dDatAnalise))
					
					// Processa todas as tabelas de preço do prestador.
					for nTab := 1 to len(aTabs)
					
						if ! empty(aTabs[nTab])
							
							__XaRetTabPre := eval(__XbRetTabPre,aTabs[nTab],cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B24',cEspec,nil, lCobCoPart)
							
							if __XaRetTabPre[1]
							
								cCodTab := __XaRetTabPre[2][7]
								
								if empty(cCodTab)
									cCodTab := PLSTBBD4(cCodPad, cCodPro, dDatAnalise)
								endIf
								
							endIf
							
							if PLSRTPTP(aOrdensNiv[nFor], cCodTab, @cAlias, @cSlvTab, @cSlvAli, @aVigAtu, B24->B24_VIGINI, B24->B24_VIGFIN)
								exit
							endIf
							
						endIf
						
					next
					    
				elseIf aOrdensNiv[nFor] == "B29" .and. empty(cCodTab)
					
					// Obtem as tabelas de preço disponiveis para este prestador na tabela B24 - Somente as que estiveram com vigencia em aberto.
					B29->(dbSetOrder(1))
					if B29->(msSeek(xFilial("B29")+cCodRDA+cCodInt))
					
						while !B29->( eof() ) .and. B29->(B29_CODIGO+B29_CODINT) == cCodRDA+cCodInt
						
							if PLSINTVAL("B29","B29_VIGINI","B29_VIGFIN",dDatAnalise)
		
								if ! empty(B29->B29_TABPRE)
									
									__XaRetTabPre := eval(__XbRetTabPre,B29->B29_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B29',cEspec,nil, lCobCoPart)
									
									if __XaRetTabPre[1]
									
										cCodTab := __XaRetTabPre[2][7]
										
										if empty(cCodTab)
											cCodTab := PLSTBBD4(cCodPad, cCodPro, dDatAnalise)
										endIf
										
									endIf
									
									if PLSRTPTP(aOrdensNiv[nFor], cCodTab, @cAlias, @cSlvTab, @cSlvAli, @aVigAtu, B29->B29_VIGINI, B29->B29_VIGFIN)
										exit
									endIf	
									
								endIf
								
							endIf
							
						B29->( dbSkip() )
						endDo
						
					endIf
								
				elseIf aOrdensNiv[nFor] == "B85" .and. empty(cCodTab)
					
					//Verifico no nivel de local de RDA x Associacao.						
					B62->(dbSetOrder(1))
					if B62->( msSeek(xFilial("B62") + cCodRDA + cCodInt))
					
						while ! B62->( eof() ) .and. B62->(B62_CODIGO + B62_CODINT) == cCodRDA + cCodInt
						
							// Faz a analize da vigencia.
							if PLSINTVAL("B62","B62_DTVGIN","B62_DTVGF",dDatAnalise)
						
								B85->( dbSetOrder(01) )
								if B85->( msSeek(xFilial("B85") + B62->B62_ASSCLA) )
						
									while !B85->( eof() ) .and. B85->(B85_CODASS+B85_CLASSE) == B62->B62_ASSCLA
										
										if PLSINTVAL("B85","B85_VIGINI","B85_VIGFIN",dDatAnalise)
											
											if ! empty(B85->B85_TABPRE)
												
												__XaRetTabPre := eval(__XbRetTabPre, B85->B85_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B85',cEspec,nil, lCobCoPart)
												
												if __XaRetTabPre[1] 
												
													cCodTab := __XaRetTabPre[2][7]
													
													if empty(cCodTab)
														cCodTab := PLSTBBD4(cCodPad, cCodPro, dDatAnalise)
													endIf
													
												endIf
												
												if PLSRTPTP(aOrdensNiv[nFor], cCodTab, @cAlias, @cSlvTab, @cSlvAli, @aVigAtu, B85->B85_VIGINI, B85->B85_VIGFIN)
													exit
												endIf	
												
											endIf
											
										endIf
										
									B85->( dbSkip() )
									endDo
									
									if !empty(cCodTab)
										exit
									endIf
									
								endIf
								
							endIf
							
						B62->( dbSkip() )
						endDo
						
					endIf
					
				endIf
				
				//Verifica se encontrou a Tabela e se o procedimento existe para a tabela encontrada.
				if ! empty(cCodTab)
					
					if PLSVLDBA8(cCodInt,cCodPad,cCodPro,@cCodTab,@cAlias,aCodTab,dDatAnalise)
						exit
					endIf
					
				endIf	
				
			next
			
		endIf
	
		if ! empty(cSlvTab) .and. empty(cCodTab) .and. cTipo == "1"
	 
			if ! BD4->(msSeek(xFilial("BD4") + cCodInt + cSlvTab + cCodPad + allTrim(cCodPro)))
			
				BD4->(dbSetOrder(2))
				BD4->(msSeek(xFilial("BD4") + allTrim(cCodPro)))	
			   
				while ! BD4->(eof()) .and. BD4->BD4_FILIAL + allTrim(BD4->BD4_CODPRO) == xFilial("BD4") + allTrim(cCodPro)
				
					if BD4->BD4_CDPADP == cCodPad .and. PLSINTVAL("BD4","BD4_VIGINI","BD4_VIGFIM",dDatAnalise)
							                                   
						cCodTab := subStr(BD4->BD4_CODTAB,5,3)
														
						if PLSRTPTP("BD4", cCodTab, @cAlias, @cSlvTab, @cSlvAli, @aVigAtu, BD4->BD4_VIGINI, BD4->BD4_VIGFIM)
							exit
						endIf
							
					endIf
					
				BD4->(dbSkip())
				endDo
						   
				if ! empty(cCodTab)
					BD4->(dbSetOrder(1))
					BD4->(msSeek(xFilial("BD4")+cCodInt+cCodTab+cCodPad+allTrim(cCodPro)))
				endIf
				
			endIf
				
		endIf
				
	endIf
	
	//Favor nao mexer aqui, consultar o daher antes 22/04/2012
	//O sistema sempre tem q considerar alguma tabela valida se ela existir, tem q manter o legado da 10
	//Pois a funcao que pega a composicao d evento busca outra TDE se o evento nao estiver nela
	if ! empty(cSlvTab) .and. empty(cCodTab)
		cCodTab := cSlvTab
		cAlias  := cSlvAli
	endIf
	
	if existBlock("PLSRTTAB")
	
		aRetFun := execBlock("PLSRTTAB",.f.,.f.,{cCodTab,cAlias,cCodPad,cCodPro,dDatAnalise,cCodInt,cCodRDA,cEspec,cSubEsp,cCodLoc,;
	                                              dDatPro,cTipo,cOpeOri,cCodProduto,cModExec,cAcao,lReembolso, ctipAte})
		cCodTab := aRetFun[1]
		cAlias  := aRetFun[2]
		
	endIf
	
	if empty(cCodTab) .and. !lWeb  
	   
	   PLSPOSGLO(PLSINTPAD(),__aCdCri059[1],__aCdCri059[2])
	   
	   cCodCri	:= __aCdCri059[1]
	   cMsg		:= cCodCri+" - "+PLSBCTDESC()
	   lOk		:= .f.
	   
	   FWLogMsg('WARN',, 'SIGAPLS', funName(), '', '01',cMsg , 0, 0, {})
	   
	endIf
	
	aRtTab := {lOk,cMsg,cCodTab,cAlias,cCodCri,__XaRetTabPre,aVigAtu}
	
	PLSetGD(UID_RETTAB, cHashCHV, aRtTab)
	
endIf

return(aRtTab)
 
 
/*/{Protheus.doc} PLSRETUSNV
Retorna a a U.S de um prestador e o nivel em que ela se encont

@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSRETUSNV(paramixb,lPorteAnestesico,lObsoleto,nPorteOri,lUCONiv)
local nQtd       	:= paramixb[1]
local nRef       	:= paramixb[2]
local aRetExp    	:= paramixb[3]
local dDatAnalise	:= paramixb[4]
local cCodRDA    	:= paramixb[5]
local cCodInt    	:= paramixb[6]         
local cCodEmp    	:= iIf(len(paramixb[19])>0, subStr(paramixb[19,2],atCodEmp[1],atCodEmp[2]), "")
local cCodTab    	:= paramixb[8]
local cCodLoc    	:= subStr(paramixb[7],1,3)
local cCodPad    	:= paramixb[9]
local cCodPro    	:= paramixb[10]
local cMes       	:= paramixb[11]
local cAno       	:= paramixb[12]
local cEspec     	:= paramixb[13]
local cSubEsp    	:= paramixb[14]
local cModPag    	:= paramixb[15]
local aCompo     	:= paramixb[16]  
local cTipPre    	:= paramixb[18]  
local cCdProduto 	:= iIf(len(paramixb[19])>0,paramixb[19,11],"")
local cVrProduto 	:= iIf(len(paramixb[19])>0,paramixb[19,12],"")
local cTipoUsr   	:= iIf(len(paramixb[19])>0,paramixb[19,8],"")
local cConEmp    	:= iIf(len(paramixb[19])>0,paramixb[19,9],"")
local cVerCon    	:= iIf(len(paramixb[19])>0,paramixb[19,39],"")
local cSubCon    	:= iIf(len(paramixb[19])>0,paramixb[19,41],"")
local cVerSub    	:= iIf(len(paramixb[19])>0,paramixb[19,42],"")
local cOpeOri    	:= iIf(len(paramixb[19])>0,paramixb[19,45],"")
local cOpeUsr    	:= iIf(len(paramixb[19])>0,subStr(paramixb[19,2],atCodOpe[1],atCodOpe[2]),"")
local lInterc    	:= .f.
local nFatMul    	:= paramixb[20]
local cConsFt    	:= paramixb[21]
local nNiveis    	:= 0     
local nUSEspec   	:= paramixb[22]
local cAlEspec   	:= paramixb[23]
local cCodRDAReal	:= paramixb[24]
local aRdas		 	:= paramixb[34]
local cCodUnd    	:= paramixb[35]
local lReembolso 	:= paramixb[36]
local cConsBd   	:= paramixb[38]
local cPorteMed  	:= paramixb[39]
local cPadInt    	:= paramixb[29]                                     
local cUFAte	 	:= paramixb[48]                                     
local cMunAte	 	:= paramixb[49]

local lPorteMed  	:= ! empty(cPorteMed)
local cNameBC0   	:= BC0->(retSqlName("BC0"))
local cNameBBM   	:= BBM->(retSqlName("BBM"))
local cNameBME   	:= BME->(retSqlName("BME"))
local cNameBMG   	:= BMG->(retSqlName("BMG"))
local cNameBE9	 	:= BE9->(retSqlName("BE9"))
local cNameBMC	 	:= BMC->(retSqlName("BMC"))
local cNameBS0	 	:= BS0->(retSqlName("BS0"))
local cTabPre		:= ""
local aRetTabPre 	:= {}
local nfor       	:= 1
local nR		 	:= 1
local aRegs		 	:= {} 
local nVlr       	:= 0
local dVigIni	 	:= ctod("")
local dVigFim	 	:= ctod("")
local nVlrRea    	:= 0
local cAlias     	:= ""
local lOK        	:= .f.
local nAux       	:= 0
local nUs    	 	:= 0
local nBanda     	:= 0
local nBandaRec  	:= 0
local nValorPMed 	:= 0
local aRetUS     	:= {}                                                                    
local cMsg       	:= ""                                                                      
local cCodCri	 	:= ""  
local nDesconto  	:= 0
local nAcrescimo 	:= 0
local nTotCH     	:= 0                                                                  
local nVlrTotEve 	:= 0
local aRetFun    	:= {}                        
local nOrdBAU    	:= BAU->(indexOrd())
local nRecBAU    	:= BAU->(recno())
local lChkNvLoc  	:= (getNewPar("MV_PLSCRLI","0") == "1")
local aOrdensNiv 	:= {}
local nForNiv	 	:= 0
local nForBE9    	:= 1      
local cOpeInt	 	:= ""
local cChave	 	:= ""
local cCodAux    	:= ""
local cAuxTipPre 	:= ""
local cTabVlr	 	:= ""
local lCobCoPart 	:= paramixb[25]      
local nVlrApr    	:= paramixb[17]     
local cREGGOP    	:= iIf(len(paramixb[19])>0,paramixb[19,63],"")
local cGRUOPE    	:= iIf(len(paramixb[19])>0,paramixb[19,64],"")
local cRegAte  	 	:= paramixb[30]                                     
local cRegPag	 	:= paramixb[44]                                         
local cRegCob	 	:= paramixb[45]                                         
local aPacote	 	:= paramixb[46]
local aRetAux	 	:= {}           
local aRetPtoEnt 	:= {}
local aRetInt	 	:= {}
local lCoUSEs    	:= .t.        
local lFoundBE9  	:= .f.  
local lFoundBB8	 	:= .f.                                       
local aDadUsr    	:= aClone(paramixb[19])
local lVig       	:= .t.    
local cTipo		 	:= if(!lCobCoPart,"1","2")
local dDatPro	 	:= paramixb[40]
local nBmb 		 	:= 0
local lContinua  	:= .t.      
local nTab		 	:= 0
local aTabs		 	:= 0
local nValDef	 	:= 0
local lUndCop	 	:= .f.
local cFinAte	 	:= paramixb[47]
local lZeraTudo  	:= (getNewPar("MV_PLSGUI0","0") == "1")	// Rever este conceito.
local cCodEstAux 	:= ""
local cCodMunAux	:= ""
local aRETUSNV	 	:= {}
local aVigAtu    	:= {} //array que vai guardar a dataDe e dataAte referemte a vigencia do nivel que achar o valor
local __XaRetTabPre	:= { .f., {} }
local nDecREF		:= iIf( !lCobCoPart,PLGetDec('BD7_REFTDE'),PLGetDec('BD7_RFTDEC'))
local nDecCOF		:= iIf( !lCobCoPart,PLGetDec('BD7_COEFUT'),PLGetDec('BD7_COEFPF'))
local nDecBAS		:= iIf( !lCobCoPart,PLGetDec('BD7_VLRBPR'),PLGetDec('BD7_VLRBPF'))
local lPLSBE9SK     := existBlock("PLSBE9SK")
local lPLESPBC0     := existBlock("PLESPBC0")
local lPLBC0SQL     := existBlock("PLBC0SQL")
local lPLVLBMC      := existBlock("PLVLBMC")

default nPorteOri		 := 0
default	lPorteAnestesico := .f.                           
default lObsoleto		 := .f.
default lUCONiv   		 := .f.

if __cCdTbPd <> cCodPad .or. len(__aNiveis) == 0
	__cCdTbPd := cCodPad
	__aNiveis := PLSESPNIV(cCodPad)
endIf	
nNiveis := (__aNiveis[1]+1)

if existBlock("PLSFIATE")
   cFinAte := execBlock("PLSFIATE",.f.,.f.,{cFinAte})
endIf

//Melhoria: calcular fator de banda utilizando o mesmo alias do Porte
if lUCONiv
	lPorteMed := .t.
endIf

// Tratamento diferenciado para a unidade COP quando for valorizado pela tabela de preço.
// A valorização desta unidade da AMB deve considerar as referencias da UCO.
lUndCop := (allTrim(cCodUnd)=="COP") 

//Verifica se e intercambio atraves de rotina generica
aRetInt    := PLINTERC(cTipo,cCodRda,cOpeOri,cRegPag,cRegCob)
lInterc    := aRetInt[1]
cOpeInt    := aRetInt[2]
cTipPre    := aRetInt[3]

BB8->(dbSetOrder(1))
lFoundBB8 := SeekBB8E(cCodRDA,cCodInt,cCodLoc)

/* 

[GRUPO DE OPERADORA]                                            
BGI - Grupo de Operadora X Itens                                
BGH - Grupo de Operadora                                        
                                                                
[OPERADORA DE SAUDE]                                            
BMC - Operadora X Tipo de Prestador X Procedimento X U.S        
BMB - Operadora X Tipo de Prestador X U.S                       
BFM - Operadora X Valores mensais de U.s                        
                                                                
[SUBCONTRATO]                                                   
BS9 - Subcontrato X Produto X Tipo de Prestador X Proc. X Und X U.S 
BMG - Subcontrato X Produto X Tipo de Prestador X Procedimento X U.S
BMF - Subcontrato X Produto X Tipo de Prestador X U.S           
BMH - Subcontrato X Param. Pag. Prestador                          
BMI - Subcontrato X Param. Pag. Prestador X Procedimento           
BMM - Subcontrato X Param. Pag. Especialidade                      
BML - Subcontrato X Param. Pag. Especialidade X Procedimento       
                                                                
[PRODUTO]                                                       
BME - Produto X Tipo de Prestador X Procedimento X U.S          
BMD - Produto X Tipo de Prestador X U.S                         
BS0 - Produto X X Und X U.S                                     
                                                                
[REDE DE ATENDIMENTO]                                           
BE9 - RDA X local Atend X Especialidade X Planos X Procedimentos... 
BBI - RDA X local Atend X Especialidade X Planos...             
BC0 - RDA X local Atend X Especialidade X Procedimentos         
BCK - RDA X local Atend X U.S por Unidade                       
BC6 - RDA X Tab Precos (Itens)                                  
BC5 - RDA X Tab Precos (Cabecalho)                              
BAX - RDA X local Atend X Especialidade                         
BB8 - RDA X local Atend                                         

[ESPECIALIDADE]                                                 
BBM - Especialidade X Procedimentos                             
BAQ - Especialidade                                             

===> Niveis que permitem parametrização da tabela de valorização.

BS0 - Produto X Und X U.S                        		
BBI - RDA X local Atend X Especialidade X Planos...		
BMB - Operadora X Tipo de Prestador X U.S				

B24 - RDA X Tab Preços Generica							
B29 - Tabela de preço

B12 - Estados X Municipios (Estado)		
B13 - Estados X Municipios (Municipio)	
B30 - RDA X Planos						
B85 - Associacao X Classe X Tabela de Preco
*/

//Pagamento
if   ! lCobCoPart 

     if cTipPre <> getNewPar("MV_PLSTPIN","OPE")

        aOrdensNiv := { "BGI,BGH","BMI","BMH","BE9","BBI","BC0","BCK","BC6","BC5","BS9","BAX","BB8","BMG",;
        				"BMF","BMM","BML","BBM","BAQ","BME","BMD","BS0","BMC","BMB","BHF","B24","B30","B13","B12","B85","B29","BFM"}

     else

        aOrdensNiv := { "BC0","BGI,BGH","BMI","BMH","BE9","BBI","BCK","BC6","BC5","BS9","BAX","BB8","BMG",;
        				"BMF","BMM","BML","BBM","BAQ","BME","BMD","BS0","BMC","BMB","BHF","B24","B30","B13","B12","B85","B29","BFM"}

     endIf   				 

//Recebimento	     
else              
     aOrdensNiv := { "BGI,BGH","BE9","BBI","BC6","BC5","BS9","BS0","BHF","B30","B29","BFM"}
endIf

if existBlock("PLSONVPC")

	aOrdensNiv := execBlock("PLSONVPC",.f.,.f.,{aOrdensNiv,lCobCoPart,cCodRda,cOpeOri,"1"})

	// Garante que o BFM sempre vai estar presente no array.
	if !lZeraTudo
	
		if ValType(aOrdensNiv) == "A"
	
			if (nPosNiv := aScan(aOrdensNiv, "BFM")) == 0
				aadd(aOrdensNiv, "BFM")
			endIf
		
		else
			aOrdensNiv := {"BFM"}
		
		endIf
		
	endIf
	
endIf

if existBlock("PLRDAPGT")
	cCodRda := execBlock("PLRDAPGT",.f.,.f.,{cCodInt,cCodRDAReal,cCodLoc,cEspec,cCodRDA,cSubEsp,cCodTab,cCodPad,lReembolso})
endIf
	   
for nForNiv := 1 to len(aOrdensNiv)
	
	if aOrdensNiv[nForNiv] $ "BGI,BGH"
		
		//a regra de permitir um subcontrato ler dados de cobranca tb tem que ser valida p pagamento
		if lInterc .or. cREGGOP == "1"
		
			if ! lOK
		
				aRetFun := PLSGRUOPE(cTipo,cOpeInt,dDatAnalise,nNiveis,__aNiveis,cCodPro,cModPag,cCodPad,cEspec,cCodUnd,cCdProduto,nVlrApr,if(cREGGOP=="1",cGRUOPE,""),nil,nil,cFinate)
				
				if aRetFun[7]
					
					if aRetFun[5] > 0 .or. aRetFun[3] > 0
						nVlrRea := aRetFun[3]
						nVlr    := aRetFun[5]
						cAlias  := aRetFun[6]
						lOK     := .t.
					endIf
					
				endIf
				
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BE9"
	
		if ( ! lInterc .or. lChkNvLoc ) .and. ( ! lReembolso )
		
			cSQL := "SELECT R_E_C_N_O_ REC FROM "+cNameBE9+" WHERE "
			cSQL += "BE9_FILIAL = '" + xFilial("BE9") + "' AND "
			cSQL += "BE9_CODIGO = '" + cCodRDA + "' AND "
			cSQL += "BE9_CODINT = '" + cCodInt + "' AND "
			cSQL += "BE9_CODLOC = '" + cCodLoc + "' AND "
			cSQL += "BE9_CODESP = '" + cEspec  + "' AND "
			cSQL += "BE9_CODPLA = '" + cCdProduto + "' AND "
			cSQL += "BE9_CODPAD = '" + cCodPad + "' AND "
			
			cSQL += PLREQNI("BE9", "BE9_CODPRO", __aNiveis[2], cCodPro)
			
			cSQL += "( '" + dtos(dDatAnalise) + "' >= BE9_VIGDE  OR BE9_VIGDE  = '' ) AND "
			cSQL += "( '" + dtos(dDatAnalise) + "' <= BE9_VIGATE OR BE9_VIGATE = '' ) AND "
			cSQL +=  cNameBE9 + ".D_E_L_E_T_ = ' ' "
			
			dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)

			if ! PLSAUTPDIR->(eof())
				BE9->(dbGoTo(PLSAUTPDIR->(REC)))
				lFoundBE9 := .t.
			else
				
				if lPLSBE9SK
					execBlock("PLSBE9SK",.f.,.f.,{cCodRda,cCodInt,cCodLoc,cEspec,cCdProduto,cCodPad,cCodAux,nForBE9})
				endIf
				
			endIf
			
			PLSAUTPDIR->(dbCloseArea())
			
			if ! lCobCoPart
				
				if (BE9->(found()) .or. lFoundBE9) .and. BE9->BE9_ATIVO <> "0" .and. ( BE9->BE9_VALCH > 0 .or. ( BE9->BE9_VALREA > 0 ) .or. BE9->BE9_PERDES > 0 )
					
					nBanda 		:= BE9->BE9_BANDA
					nBandaRec 	:= 0
					nVlr    	:= BE9->BE9_VALCH
					nVlrRea 	:= BE9->BE9_VALREA
					
					if (nVlr > 0 .or. nVlrRea > 0) .or. (lPorteMed .and. nBanda>0)
						cAlias  := "BE9"
						lOK     := .t.
					endIf
					
					if nDesconto == 0 .and. BE9->BE9_PERDES > 0
						nDesconto := BE9->BE9_PERDES
					endIf
					
					if nAcrescimo == 0 .and. BE9->BE9_PERACR > 0
						nAcrescimo := BE9->BE9_PERACR
					endIf
					
				endIf
				
			else
				
				if (BE9->(Found()) .or. lFoundBE9) .and. BE9->BE9_ATIVO <> "0" .and. (BE9->BE9_USRECT > 0 .or. BE9->BE9_VLRECT > 0 .or. BE9->BE9_PERDES > 0)
					
					nBanda 		:= BE9->BE9_BANDA
					nBandaRec 	:= 0
					
					nVlr    := BE9->BE9_USRECT
					nVlrRea := BE9->BE9_VLRECT
					
					if (nVlr > 0 .or. nVlrRea > 0) .or. (lPorteMed .and. nBanda>0)
						cAlias  := "BE9"
						lOK     := .t.
					endIf
					
					if nDesconto == 0 .and. BE9->BE9_PERDES > 0
						nDesconto := BE9->BE9_PERDES
					endIf
					
					if nAcrescimo == 0 .and. BE9->BE9_PERACR > 0
						nAcrescimo := BE9->BE9_PERACR
					endIf
					
				endIf
				
			endIf
			
		endIf

	elseIf aOrdensNiv[nForNiv] $ "BBI"

		if ( ! lInterc .or. lChkNvLoc ) .and. ( ! lReembolso )

			BBI->(dbSetOrder(1))
			if BBI->(msSeek(xFilial("BBI")+cCodRda+cCodInt+cCodLoc+cEspec+cCdProduto))
				
				while !BBI->( eof() ) .and. BBI->BBI_CODIGO+BBI->BBI_CODINT+BBI->BBI_CODLOC+BBI->BBI_CODESP+BBI->BBI_CODPRO == cCodRDA+cCodInt+cCodLoc+cEspec+cCdProduto

					// Verifica se a parametrização esta ativa e se esta vigente.
					if BBI->BBI_ATIVO <> "0" .and. PLSINTVAL("BBI","BBI_VIGDE","BBI_VIGATE",dDatAnalise)
						
						// Trata amarração com a nova tabela de preço/valorizacao.
						cTabVlr := iIf(!lCobCoPart, BBI->BBI_TABPRE, BBI->BBI_TABREC)
								
						if !empty(cTabVlr)
							
							__XaRetTabPre := eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BBI',cEspec,cCodUnd, lCobCoPart)
							
							if __XaRetTabPre[1]
							
								// Valor da US.
								if lUndCop    
								
									// Usa o valor da tabela de UCO quando a unidade for COP.S
									if len(__XaRetTabPre[2][14]) > 0
										nVlr := __XaRetTabPre[2][14][3]
									endIf
																	
								else
									
									if len(__XaRetTabPre[2][8]) > 0
										nVlr := __XaRetTabPre[2][8][3]
									endIf
									
								endIf
						
								// Valor da banda da US.
								if __XaRetTabPre[2][10] > 0
									nBanda 		:= __XaRetTabPre[2][iIf(lUCONiv,16,10)]
									nBandaRec 	:= 0
								endIf
								
								// Altera o valor da referencia do procedimento.
								if !lPorteAnestesico
									
									if lUndCop
									
										// Altera o valor da referencia do procedimento.
										if __XaRetTabPre[2][15] > 0
											nRef := __XaRetTabPre[2][15]
										endIf		
																	
									else
									
										if __XaRetTabPre[2][9] > 0
											nRef := __XaRetTabPre[2][9]
										endIf
										
									endIf
									
								else
									
									if __XaRetTabPre[2][18] > 0
										nRef := __XaRetTabPre[2][18]
									endIf
									
								endIf
								
							endIf
							
						else
						
							if nVlr == 0 .and. BBI->BBI_VALCH > 0
							
								if !lCobCoPart
									nVlr := BBI->BBI_VALCH
								else
									nVlr := BBI->BBI_USRECT
								endIf
								
							endIf
					
							if nBanda == 0
								nBanda 	  := BBI->BBI_BANDA
								nBandaRec := 0
							endIf 
							  
						endIf
						
					endIf                      
					
					if nVlr > 0 .or. (lPorteMed .and. nBanda>0) 
						
						lOK    := .t.
						cAlias := "BBI"

						exit
						
					endIf
					
				BBI->( dbSkip() )
				endDo
				
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BC0"

		//BC0 - RDA X local Atend X Especialidade X Procedimentos
		if ! lReembolso

			if ! lOK
			
				//Ponto de Entrada para alterar o codigo da especialidade no nivel BC0
				if lPLESPBC0
				   cEspec := execBlock("PLESPBC0",.f.,.f.,{cCodPad,cCodPro,cCodInt,cCodRDA,cEspec,cSubEsp,cCodLoc,dDatPro,lCobCoPart,lReembolso,cTipPre})
				endIf			
				
				cSQL := "SELECT BC0_BANDA,BC0_PERACR,BC0_VALREA,BC0_PERDES,BC0_NIVEL,BC0_FORMUL,BC0_VALCH,BC0_EXPRES,BC0_VIGDE,BC0_VIGATE FROM "+cNameBC0+" WHERE "
				cSQL += "BC0_FILIAL = '" + xFilial("BC0") + "' AND "
				cSQL += "BC0_CODIGO = '" + cCodRDA + "' AND "
				cSQL += "BC0_CODINT = '" + cCodInt + "' AND "
				cSQL += "BC0_CODLOC = '" + cCodLoc + "' AND "
				cSQL += "BC0_CODESP = '" + cEspec + "' AND "

				cSubEsp := iIf(!empty(cSubEsp), cSubEsp, "")

				cSQL += "BC0_CODSUB = '" + cSubEsp + "' AND "    
				cSQL += "BC0_CODPAD = '" + cCodPad + "' AND "
				
				cSQL += PLREQNI("BC0", "BC0_CODOPC", __aNiveis[2], allTrim(cCodPro))
				
				cSQL += "( '" + dtos(dDatAnalise) + "' >= BC0_VIGDE  OR BC0_VIGDE  = '' ) AND "
				cSQL += "( '" + dtos(dDatAnalise) + "' <= BC0_VIGATE OR BC0_VIGATE = '' ) AND "
                cSQL += "( BC0_DATBLO = ''  OR BC0_DATBLO > '" + dtos(dDatAnalise) + "' ) AND "

				cSQL +=  cNameBC0 + ".D_E_L_E_T_ = '' "
				
				if lPLBC0SQL
					cSQL := execBlock("PLBC0SQL",.f.,.f.,{cSQL,cCodRda,cCodInt,cCodLoc,cEspec,cSubEsp,cCodPro,cCodPad})
				endIf
				
				dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
				
				if ! PLSAUTPDIR->(eof())
					
					plsTField("PLSAUTPDIR",.f.,{ "BC0_BANDA","BC0_VALCH","BC0_VALREA","BC0_PERDES","BC0_PERACR","BC0_VIGDE","BC0_VIGATE" } )
					
					if PLSAUTPDIR->BC0_FORMUL == "1"
						
						nBanda 	  := PLSAUTPDIR->BC0_BANDA
						nBandaRec := 0
						
						nVlr      := PLSAUTPDIR->BC0_VALCH
						nVlrRea   := PLSAUTPDIR->BC0_VALREA
						
						if nDesconto == 0 //porque pode ter desconto num nivel anterior
							nDesconto := PLSAUTPDIR->BC0_PERDES
						endIf
						
						if nAcrescimo == 0 //porque pode ter acrescimo num nivel anterior
							nAcrescimo := PLSAUTPDIR->BC0_PERACR
						endIf
						
						if (nVlrRea>0 .or. nVlr>0) .or. (lPorteMed .and. nBanda>0)
							cAlias    := "BC0"
							lOk       := .t.
							aVigAtu	  := {cAlias,PLSAUTPDIR->BC0_VIGDE, PLSAUTPDIR->BC0_VIGATE}
						endIf
						
					elseIf PLSAUTPDIR->BC0_FORMUL == "2"
					
						//Verifico a consistencia da expressao                 
						aCop 	:= PLSParAna(PLSAUTPDIR->BC0_EXPRES)
						
						lOk  	:= .t.
						aVigAtu	:= {"BC0",PLSAUTPDIR->BC0_VIGDE, PLSAUTPDIR->BC0_VIGATE}

						//Se nao tiver nenhum problema com a expressao, calculo o valor da US 
						if empty(aCop[1])
							
							nBanda 	  := PLSAUTPDIR->BC0_BANDA
							nBandaRec := 0
							
							nVlr      := &(PLSAUTPDIR->BC0_EXPRES)
							cAlias    := "XXX"
							
							//porque pode ter desconto num nivel anterior
							if nDesconto == 0 
								nDesconto := PLSAUTPDIR->BC0_PERDES
							endIf
							
							//porque pode ter acrescimo num nivel anterior
							if nAcrescimo == 0 
								nAcrescimo := PLSAUTPDIR->BC0_PERACR
							endIf
							
							if ValType(nVlr) <> "N"
								nVlr := 0
								lOK  := .f.
							endIf
							
						else
							
							lOK     := .f.
							lRet    := .f.
							
							PLSPOSGLO(PLSINTPAD(),__aCdCri037[1],__aCdCri037[2])
							
							cMsg    := PLSBCTDESC()
							cCodCri := __aCdCri029[1]
						endIf
						
					endIf
					
				endIf
					
				PLSAUTPDIR->(dbCloseArea())
				
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BCK"
	
		if ( ! lInterc .or. lChkNvLoc ) .and. ( ! lReembolso )
		
			if ! lOk
			
				BCK->(dbSetOrder(1))
				if BCK->(msSeek(xFilial("BCK")+cCodRda+cCodInt+cCodLoc+cCodUnd))
				
					while ! BCK->(eof()) .and. BCK->(BCK_FILIAL+BCK_CODIGO+BCK_CODINT+BCK_CODLOC+allTrim(BCK_CODUNI)) == xFilial("BCK")+cCodRda+cCodInt+cCodLoc+cCodUnd
						
						if PLSINTVAL("BCK","BCK_VIGINI","BCK_VIGFIN",dDatAnalise)
							nVlr      := BCK->BCK_US
							cAlias    := "BCK"
							lOk       := .t.
							exit
						endIf
						
					BCK->(dbSkip())
					endDo
				endIf
				
			endIf
		endIf
		
	elseIf aOrdensNiv[nForNiv] == "BC6"
			
		if ( !lInterc .or. lChkNvLoc )
		
			if ! lOk .and. lFoundBB8 .and. ! empty(BB8->BB8_TABPRE)

				cTabPre 	:= BB8->BB8_TABPRE
				aRetTabPre	:= PLSTABPRE(cCodInt,cCodRda,cTabPre,cCodPad,cCodPro,dDatAnalise,cPadInt,cCdProduto,cOpeOri,cCodLoc,lCobCoPart,cRegAte,"",cCodTab,lReembolso,.f.)
			
			//RDA X Tabela de Precos ...                      
			elseIf ! lOK
				aRetTabPre := PLSTABPRE(cCodInt,cCodRda,"",cCodPad,cCodPro,dDatAnalise,cPadInt,cCdProduto,cOpeOri,cCodLoc,lCobCoPart,cRegAte,"",cCodTab,lReembolso,.f.)
			endIf
			
			if len(aRetTabPre) > 0
				if aRetTabPre[1]
				
					//Pre-Pagamento
					if allTrim(cModPag) == "1"
				
						//pagamento 
						if ! lCobCoPart
							nVlr     	:= aRetTabPre[2,5]
							nVlrRea   	:= aRetTabPre[2,6]
							nBanda	  	:= aRetTabPre[2,10]
							nBandaRec 	:= aRetTabPre[2,9]
						else
							nVlr     	:= aRetTabPre[2,7]
							nVlrRea   	:= aRetTabPre[2,8]
							nBanda		:= aRetTabPre[2,9]
							nBandaRec 	:= aRetTabPre[2,9]
						endIf
					else
						if ! lCobCoPart
							nVlr     	:= aRetTabPre[2,1]
							nVlrRea  	:= aRetTabPre[2,2]
							nBanda		:= aRetTabPre[2,10]
							nBandaRec	:= aRetTabPre[2,9]
						else
							nVlr     	:= aRetTabPre[2,3]
							nVlrRea   	:= aRetTabPre[2,4]
							nBanda		:= aRetTabPre[2,9]
							nBandaRec	:= aRetTabPre[2,9]
						endIf
					endIf
					                  
					// Houve alteracao na referencia do procedimento. Atualiza a referencia.
					if len(aRetTabPre[2]) >= 13 .and. aRetTabPre[2][13] > 0
						nRef := aRetTabPre[2][13]
					endIf
					
					if (nVlr > 0 .or. nVlrRea > 0) .or. (lPorteMed .and. nBanda > 0)
					
						cAlias	:= aRetTabPre[3]
						lOk		:= .t.
			        
			            if len(aRetTabPre) >= 4 
			            	aVigAtu	  := { cAlias, aRetTabPre[4][2] ,aRetTabPre[4][3] }
			            endIf
			            
					endIf
					
				endIf
				
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] == "BC5"
	
		if ( !lInterc .or. lChkNvLoc )
			
			// Redefine as variaveis de controle
			cTabPre := ""
			lTabEsp := .f.
			
			// Verifica se existe tabela de preço no local de atendimento. Esse codigo se refere a tabela de preço X RDA BC5.
			if  lFoundBB8 .and. ! empty(BB8->BB8_TABPRE)
				cTabPre := BB8->BB8_TABPRE
				lTabEsp := .t.
			endIf
	
			// Verifica se existe tabela de preço especifica para esta RDA.
			BC5->(dbSetOrder(1))
			if BC5->( msSeek(xFilial("BC5") + cCodInt + cCodRda) )
	
				// Processa as vigencias.
				while ! BC5->(eof()) .and. BC5->(BC5_FILIAL+BC5_CODINT+BC5_CODRDA) == xFilial("BC5")+cCodInt+cCodRda
	
					// Testa regra de tabela especifica.
					if ( lTabEsp .and. cTabPre == BC5->BC5_TABPRE ) .or. ( ! lTabEsp )
						
						// Faz a analize da vigencia.
						if PLSINTVAL("BC5","BC5_DATINI","BC5_DATFIM",dDatAnalise)
	
							// Trata amarração com a nova tabela de preço/valorizacao.
							cTabVlr := iIf(!lCobCoPart, BC5->BC5_TABPRE, BC5->BC5_TABREC)
							
							if ! empty(cTabVlr)
							
								__XaRetTabPre := eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'BC5',cEspec,cCodUnd, lCobCoPart)
								
								if PLSRTPUS(__XaRetTabPre, lUndCop, lPorteAnestesico, lPorteMed, lCobCoPart, aOrdensNiv[nForNiv], cCodUnd, @cAlias, @lOK, @nUSEspec, @nVlr, @nVlrRea,;
				  			 				@nBandaRec, @nBanda, @nRef, @nAcrescimo, @nDesconto, @cCodTab, @cPorteMed, @aVigAtu, BC5->BC5_DATINI, BC5->BC5_DATFIM)
									
									exit
									
								endIf	
								
							else
							
								//pre-pagamento
								if allTrim(cModPag) == "1"
							
									if !lCobCoPart								
										nVlr := BC5->BC5_VPPP	// Us Pagar Pre-Pag
									else
										nVlr := BC5->BC5_VRPP	// Us Receber Pre-Pag
									endIf
									
								else
									
									if !lCobCoPart								
										nVlr := BC5->BC5_VPCO	// Us Pagar custo
									else
										nVlr := BC5->BC5_VRCO	// Us Receber custo
									endIf
																		
								endIf
										
								nVlrRea		:= 0
								nBandaRec 	:= BC5->BC5_BANDAR
								nBanda  	:= BC5->BC5_BANDAP
								nDesconto 	:= 0
								nAcrescimo	:= 0
								
								if nVlr + nVlrRea + nBandaRec + nBanda > 0
					
									cAlias 	:= "BC5"
									lOk 	:= .t.
									aVigAtu	:= { cAlias, BC5->BC5_DATINI, BC5->BC5_DATFIM }
									
									exit
									
								endIf
								
							endIf
							
						endIf
						
					endIf
					
				BC5->( dbSkip() )
				endDo
				
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BAX"

		if ( ! lInterc .or. lChkNvLoc ) .and. ( ! lReembolso )

			BAX->(dbSetOrder(1))
			
			cSubEsp := iIf(!empty(cSubEsp), cSubEsp, "")
			
			if !lOk .and. BAX->(msSeek(xFilial("BAX")+cCodRDA+cCodInt+cCodLoc+cEspec+cSubEsp))
				
				nBanda 		:= BAX->BAX_BANDA
				nBandaRec 	:= 0
				
				if BAX->BAX_FORMUL == "1" .and. BAX->BAX_VALCH > 0
				
					nVlr  := BAX->BAX_VALCH
					lOK   := .t.
					
				elseIf BAX->BAX_FORMUL == "2"
					
					//Verifico a consistencia da expressao            
					aCop := {}
					aCop := PLSParAna(BAX->BAX_EXPRES)
					
					//Se nao tiver nenhum problema com a expressao, calculo o valor da US 
					
					if empty(aCop[1])
						
						nVlr   := &(BAX->BAX_EXPRES)
						
						if ValType(nVlr) <> "N"
							nVlr := 0
							lOk  := .f.
						endIf
						
					else
						
						PLSPOSGLO(PLSINTPAD(),__aCdCri030[1],__aCdCri030[2])

						lRet 	:= .f.
						cMsg    := PLSBCTDESC()
						cCodCri := __aCdCri030[1]
						
					endIf
					
				endIf
				
				// Alimenta o alias caso encontre parametrizacao no BAX.
				if nVlr > 0 .or. ( lPorteMed .and. nBanda > 0 )
					cAlias := "BAX"
					lOk    := .t.
				endIf
				
			endIf 
		endIf

	elseIf aOrdensNiv[nForNiv] $ "BB8"

		if ( ! lInterc .or. lChkNvLoc ) .and. ( ! lReembolso )

			if !lOk .and. lFoundBB8
			
				if BB8->BB8_FORMUL == "1"
				
					nVlr   	  := BB8->BB8_VALCH
					nBanda 	  := BB8->BB8_BANDA
					nBandaRec := 0
					
					if nVlr > 0 .or. (lPorteMed .and. nBanda>0)
						cAlias := "BB8"
						lOk    := .t.
					endIf
					
				elseIf BB8->BB8_FORMUL == "2"
					
					//Verifico a consistencia da expressao            
					
					aCop := {}
					aCop := PLSParAna(BB8->BB8_EXPRES)
					
					//Se nao tiver nenhum problema com a expressao, calculo o valor da US 
					if empty(aCop[1])
						
						nVlr   		:= &(BB8->BB8_EXPRES)
						nBanda 		:= BB8->BB8_BANDA
						nBandaRec 	:= 0
						
						if nVlr > 0 .or. ( lPorteMed .and. nBanda > 0 )
							cAlias := "XXX"
							lOk    := .t.
						endIf
						
						if ValType(nVlr) <> "N"
							nVlr := 0
							lOK  := .f.
						endIf
						
					else
						
						PLSPOSGLO(PLSINTPAD(),__aCdCri031[1],__aCdCri031[2])
						
						lRet 	:= .f.
						cMsg    := PLSBCTDESC()
						cCodCri := __aCdCri031[1]
						
					endIf
					
				endIf
				
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BBM"
		
		if ( ! lInterc .or. lChkNvLoc ) .and. ( ! lReembolso )
		
			nFor := 1
			
			if ! lOk
				
				cSQL := "SELECT BBM_NIVEL,BBM_VALCH,BBM_VALREA,BBM_PERDES,BBM_PERACR, BBM_BANDA "
				cSQL += "FROM "+cNameBBM+" WHERE "
				cSQL += "BBM_FILIAL = '"+xFilial("BBM")+"' AND "
				cSQL += "BBM_CODINT = '"+cCodInt+"' AND "
				cSQL += "BBM_CODESP = '"+cEspec+"' AND "
				cSQL += "BBM_CODPAD = '"+cCodPad+"' AND "
				
				cSQL += PLREQNI("BBM", "BBM_CODPSA", __aNiveis[2], allTrim(cCodPro))

                cSQL += "BBM_ATIVO = '1' AND "
                cSQL += "(BBM_DATVAL = '' OR '" + dtos(dDatAnalise) + "' <= BBM_DATVAL) AND "
				
				cSQL +=  cNameBBM + ".D_E_L_E_T_ = ' ' "
				
				dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
					
				if ! PLSAUTPDIR->(eof())

					plsTField("PLSAUTPDIR",.f.,{ "BBM_VALCH","BBM_VALCH","BBM_PERDES","BBM_PERACR","BBM_BANDA","BBM_VALREA"  } )
				
					if PLSAUTPDIR->BBM_VALCH > 0
					
						nVlr := PLSAUTPDIR->BBM_VALCH
						
						if nDesconto == 0 //porque pode ter desconto num nivel anterior
							nDesconto := PLSAUTPDIR->BBM_PERDES
						endIf
						
						if nAcrescimo == 0 //porque pode ter acrescimo num nivel anterior
							nAcrescimo := PLSAUTPDIR->BBM_PERACR
						endIf
						
						cAlias    := "BBM"
						lOk       := .t.
						
						nBanda 	  := PLSAUTPDIR->BBM_BANDA
						nBandaRec := 0
						
					elseIf PLSAUTPDIR->BBM_VALREA > 0
					
						nVlrRea   := PLSAUTPDIR->BBM_VALREA
						
						if nDesconto == 0 //porque pode ter desconto num nivel anterior
							nDesconto := PLSAUTPDIR->BBM_PERDES
						endIf
						
						if nAcrescimo == 0 //porque pode ter acrescimo num nivel anterior
							nAcrescimo := PLSAUTPDIR->BBM_PERACR
						endIf
						
						cAlias    := "BBM"
						lOk       := .t.
						
						nBanda 	  := PLSAUTPDIR->BBM_BANDA
						nBandaRec := 0
						
					elseIf PLSAUTPDIR->BBM_BANDA > 0 
					
						nBanda 		:= PLSAUTPDIR->BBM_BANDA
						nBandaRec 	:= 0
							
						if nDesconto == 0 //porque pode ter desconto num nivel anterior
							nDesconto := PLSAUTPDIR->BBM_PERDES
						endIf
				
						if nAcrescimo == 0 //porque pode ter acrescimo num nivel anterior
							nAcrescimo := PLSAUTPDIR->BBM_PERACR
						endIf
						
						cAlias    := "BBM"
						lOk       := .t.
					endIf
					
				endIf
				
				PLSAUTPDIR->(dbCloseArea())
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BAQ"
	
		if ( ! lInterc .or. lChkNvLoc ) .and. ( ! lReembolso )
		
			BAQ->(dbSetOrder(1))
			if !lOk .and. BAQ->(msSeek(xFilial("BAQ")+cCodInt+cEspec)) .and. (BAQ->BAQ_VALCH > 0 .or. (lPorteMed .and. BAQ->BAQ_BANDA>0) )
				
				nBanda 		:=  BAQ->BAQ_BANDA
				nBandaRec 	:= 0
				
				nVlr   := BAQ->BAQ_VALCH
				cAlias := "BAQ"
				lOk    := .t.
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BMG"
		
		if ( ! lInterc .or. lChkNvLoc ) .and. ( ! lReembolso )
		
			if cTipoUsr == "2"
		
				if ! lOk
					
					cSQL := "SELECT BMG_BANDA,BMG_NIVEL,BMG_VALUS, BMG_VALUSA, BMG_DATDE, BMG_VLRPAG "
					cSQL += "  FROM " + cNameBMG + " WHERE "
					cSQL += "BMG_FILIAL = '" + xFilial("BMG") + "' AND "
					cSQL += "BMG_CODINT = '" + cCodInt + "' AND "
					cSQL += "BMG_CODEMP = '" + cCodEmp + "' AND "
					cSQL += "BMG_NUMCON = '" + cConEmp + "' AND "
					cSQL += "BMG_VERCON = '" + cVerCon + "' AND "
					cSQL += "BMG_SUBCON = '" + cSubCon + "' AND "
					cSQL += "BMG_VERSUB = '" + cVerSub + "' AND "
					cSQL += "BMG_TIPPRE = '" + cTipPre + "' AND "
					cSQL += "BMG_CODPAD = '" + cCodPad + "' AND "
					
					cSQL += PLREQNI("BMG", "BMG_CODPSA", __aNiveis[2], allTrim(cCodPro))
					
					cSQL += cNameBMG + ".D_E_L_E_T_ = '' "

					cSQL +=  " ORDER BY BMG_DATDE DESC "
					
					dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
					
					if ! PLSAUTPDIR->(eof())
					
						plsTField("PLSAUTPDIR",.f.,{ "BMG_DATDE","BMG_VALUS","BMG_VLRPAG","BMG_BANDA"  } )

						if empty(PLSAUTPDIR->BMG_DATDE) .and. PLSAUTPDIR->BMG_VALUS > 0
							nAux := PLSAUTPDIR->BMG_VALUS
						else
							if dtos(dDatAnalise) >= dtos(PLSAUTPDIR->BMG_DATDE)
								nAux := PLSAUTPDIR->BMG_VALUS
							endIf
						endIf
						
						if empty(PLSAUTPDIR->BMG_DATDE) .and. PLSAUTPDIR->BMG_VLRPAG > 0
							nVlrRea := PLSAUTPDIR->BMG_VLRPAG
						else
							if dtos(dDatAnalise) >= dtos(PLSAUTPDIR->BMG_DATDE)
								nVlrRea := PLSAUTPDIR->BMG_VLRPAG
							endIf
						endIf

						nBanda 	  := PLSAUTPDIR->BMG_BANDA
						nBandaRec := 0
						
						if nAux > 0 .or. (lPorteMed .and. nBanda > 0)

							nVlr      := nAux
							cAlias    := "BMG"
							lOk       := .t.
							aVigAtu	  := {cAlias,PLSAUTPDIR->BMG_DATDE, ctod("")}

						elseIf nVlrRea > 0 .or. (lPorteMed .and. nBanda>0)

							cAlias    := "BMG"
							lOk       := .t.
							aVigAtu	  := {cAlias,PLSAUTPDIR->BMG_DATDE, ctod("")}

						endIf
						
					endIf
					
					PLSAUTPDIR->(dbCloseArea())
				endIf
				
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BMF"
		
		if ( ! lInterc .or. lChkNvLoc ) .and. ( ! lReembolso )
		
			if cTipoUsr == "2"
			
				BMF->(dbSetOrder(1))
				if !lOK .and. BMF->(msSeek(xFilial("BMF")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cTipPre))
					
					aRegs := {}
					while !BMF->(eof()) .and. !lOK .and. xFilial("BMF")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cTipPre == BMF->(BMF_FILIAL+BMF_CODINT + BMF_CODEMP + BMF_NUMCON + BMF_VERCON + BMF_SUBCON + BMF_VERSUB + BMF_TIPPRE)
					
					    aadd(aRegs,{BMF->(recno()),BMF->(BMF_DATDE)})
					
					BMF->(dbSkip())
					endDo   
					                                  
					//Ordeno pelo DATDE maior ou seja vai pegar o de vigencia mais nova primeiro
					aRegs := aSort(aRegs,,,{|x,y| x[2] >= y[2] }) 
					
					for nR:=1 to len(aRegs)	 
					
						BMF->(dbGoTo(aRegs[nR][1]))
						
						if  empty(BMF->BMF_DATDE)
							nAux := BMF->BMF_VALUS
						else
							if dtos(dDatAnalise) >= dtos(BMF->BMF_DATDE)
								nAux := BMF->BMF_VALUS
							else
								nAux := BMF->BMF_VALUSA
							endIf
						endIf
						
						nBanda 		:= BMF->BMF_BANDA
						nBandaRec 	:= 0
						
						if nAux > 0  .or. ( lPorteMed .and. nBanda > 0 )
							
							nVlr      := nAux
							cAlias    := "BMF"
							lOk       := .t.
							aVigAtu	  := {cAlias,BMF->BMF_DATDE, ctod("")}
							
							exit
						endIf
						
					next
				endIf
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BMI"

		if ( ! lInterc .or. lChkNvLoc ) .and. ( ! lReembolso )

			if cTipoUsr == "2"

				BMI->(dbSetOrder(1))
				if !lOK .and. BMI->(msSeek(xFilial("BMI")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodRDA+cCodPad+cCodPro))
				                  
					aRegs := {}
					
					while !BMI->(eof()) .and. !lOK .and. xFilial("BMI")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodRDA+cCodPad+cCodPro ==  BMI->(BMI_FILIAL+BMI_CODINT+BMI_CODEMP+BMI_NUMCON+BMI_VERCON+BMI_SUBCON+BMI_VERSUB+BMI_CODRDA+BMI_CODPAD+BMI_CODPSA)
						
						aadd(aRegs,{BMI->(recno()),BMI->(BMI_DATDE)})
					
					BMI->(dbSkip())
					endDo
					
					//Ordeno pelo DATDE maior ou seja vai pegar o de vigencia mais nova primeiro
					aRegs := aSort(aRegs,,,{|x,y| x[2] >= y[2] }) 
					
					for nR := 1 to len(aRegs)
						 
						BMI->(dbGoTo(aRegs[nR][1]))
						
						if  empty(BMI->BMI_DATDE)
							nVlr := BMI->BMI_VALUS
						else
							
							if dtos(dDatAnalise) >= dtos(BMI->BMI_DATDE)
								nVlr := BMI->BMI_VALUS
							else
								nVlr := BMI->BMI_VALUSA
							endIf
							
						endIf
						
						nBanda 		:= BMI->BMI_BANDA
						nBandaRec 	:= 0
						
						nVlrRea := BMI->BMI_VLRPAG
						
						if (nVlr > 0 .or. nVlrRea > 0) .or. (lPorteMed .and. nBanda>0)
							
							cAlias    := "BMI"
							lOk       := .t.
							aVigAtu	  := {cAlias,BMI->BMI_DATDE, ctod("")}
							
							exit
							
						endIf
						
					next
					
				endIf
				
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BMH"
		
		if ( ! lInterc .or. lChkNvLoc ) .and. ( ! lReembolso )
			
			if cTipoUsr == "2"
			
				BMH->(dbSetOrder(1)) //BMH_FILIAL + BMH_CODINT + BMH_CODEMP + BMH_NUMCON + BMH_VERCON + BMH_SUBCON + BMH_VERSUB + BMH_CODRDA
				if !lOK .and. BMH->(msSeek(xFilial("BMH")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodRDA))
					
					aRegs := {}
					
					while !BMH->(eof()) .and. !lOK .and. xFilial("BMH")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodRDA == BMH->(BMH_FILIAL+BMH_CODINT+BMH_CODEMP+BMH_NUMCON+BMH_VERCON+BMH_SUBCON+BMH_VERSUB+BMH_CODRDA)
					
						 aadd(aRegs,{BMH->(recno()),BMH->(BMH_DATDE)})                                          
					
					BMH->(dbSkip())  
					endDo               
					
					//Ordeno pelo DATDE maior ou seja vai pegar o de vigencia mais nova primeiro
					aRegs := aSort(aRegs,,,{|x,y| x[2] >= y[2] }) 
					
					for nR := 1 to len(aRegs)	 
						
						BMH->(dbGoTo(aRegs[nR][1]))  
						
						if  empty(BMH->BMH_DATDE)
							nAux := BMH->BMH_VALUS
						else
							if dtos(dDatAnalise) >= dtos(BMH->BMH_DATDE)
								nAux := BMH->BMH_VALUS
							else
								nAux := BMH->BMH_VALUSA
							endIf
						endIf
						
						nBanda := BMH->BMH_BANDA
						nBandaRec := 0
						
						if nAux > 0  .or. ( lPorteMed .and. nBanda > 0 )
							
							nVlr      := nAux
							cAlias    := "BMH"
							lOk       := .t.
							aVigAtu	  := {cAlias,BMH->BMH_DATDE, ctod("")}
							
							exit
							
						endIf
						
					next
				endIf
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BMM"
		
		if ( ! lInterc .or. lChkNvLoc ) .and. ( ! lReembolso )
		
			if cTipoUsr == "2"
			
				BMM->(dbSetOrder(1)) //BMM_FILIAL+BMM_CODINT+BMM_CODEMP+BMM_NUMCON+BMM_VERCON+BMM_SUBCON+BMM_VERSUB+BMM_CODESP+BMM_CODPAD+BMM_CODPSA+BMM_NIVEL
				
				if !lOK .and. BMM->(msSeek(xFilial("BMM")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cEspec+cCodPad+cCodPro))
					
					aRegs := {}
					
					while !BMM->(eof()) .and. !lOK .and. xFilial("BMM")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cEspec+cCodPad+cCodPro == BMM->(BMM_FILIAL+BMM_CODINT+BMM_CODEMP+BMM_NUMCON+BMM_VERCON+BMM_SUBCON+BMM_VERSUB+BMM_CODESP+BMM_CODPAD+BMM_CODPSA)
					
					 	aadd(aRegs,{BMM->(recno()),BMM->(BMM_DATDE)})                                          
					
					BMM->(dbSkip())
					endDo
						                                
					//Ordeno pelo DATDE maior ou seja vai pegar o de vigencia mais nova primeiro
					aRegs := aSort(aRegs,,,{|x,y| x[2] >= y[2] }) 
					
					for nR := 1 to len(aRegs)	 
					
						BMM->(dbGoTo(aRegs[nR][1]))  
						
						if  empty(BMM->BMM_DATDE)
							nAux := BMM->BMM_VALUS
						else
							if dtos(dDatAnalise) >= dtos(BMM->BMM_DATDE)
								nAux := BMM->BMM_VALUS
							else
								nAux := BMM->BMM_VALUSA
							endIf
						endIf
						
						nBanda 		:= BMM->BMM_BANDA
						nBandaRec 	:= 0
						
						if nAux > 0  .or. ( lPorteMed .and. nBanda > 0 )
							
							nVlr      := nAux
							cAlias    := "BMM"
							lOk       := .t.
							aVigAtu	  := {cAlias,BMM->BMM_DATDE, ctod("")}
							
							exit
							
						endIf
						
					next
					
				endIf
				
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BML"
		
		if ( ! lInterc .or. lChkNvLoc ) .and. ( ! lReembolso )
		
			if cTipoUsr == "2"

				BML->(dbSetOrder(1)) //BML_FILIAL + BML_CODINT + BML_CODEMP + BML_NUMCON + BML_VERCON + BML_SUBCON + BML_VERSUB + BML_CODESP
				if !lOK .and. BML->(msSeek(xFilial("BML")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cEspec))
           			
           			aRegs := {}
					
					while !BML->(eof()) .and. !lOK .and.  xFilial("BML")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cEspec == BML->(BML_FILIAL+BML_CODINT+BML_CODEMP+BML_NUMCON+BML_VERCON+BML_SUBCON+BML_VERSUB+BML_CODESP)
					
						aadd(aRegs,{BML->(recno()),BML->(BML_DATDE)})                                          
					
					BML->(dbSkip())
					endDo	
					
					//Ordeno pelo DATDE maior ou seja vai pegar o de vigencia mais nova primeiro
					aRegs := aSort(aRegs,,,{|x,y| x[2] >= y[2] }) 
						
					for nR := 1 to len(aRegs)	 
						
						BML->(dbGoTo(aRegs[nR][1]))
						
						if  empty(BML->BML_DATDE)
							nAux := BML->BML_VALUS
						else
							if dtos(dDatAnalise) >= dtos(BML->BML_DATDE)
								nAux := BML->BML_VALUS
							else
								nAux := BML->BML_VALUSA
							endIf
						endIf
						
						
						nBanda 		:= BML->BML_BANDA
						nBandaRec 	:= 0
						
						if nAux > 0  .or. ( lPorteMed .and. nBanda > 0 )
							
							nVlr      := nAux
							cAlias    := "BML"
							lOk       := .t.
							aVigAtu	  := {cAlias,BML->BML_DATDE, ctod("")}
					
							exit
					
						endIf
						
					next
					
				endIf
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BS9"

		if ( ! lInterc .or. lChkNvLoc ) .and. ( ! lReembolso )
		
			if cTipoUsr == "2"
			
				cSql := "SELECT R_E_C_N_O_ REC FROM " + retSqlName("BS9") 
				cSql += " WHERE BS9_FILIAL = '" + xFilial("BS9") + "' "
				cSql += "   AND BS9_SUBCON = '" + cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub + "' "
				cSql += "   AND BS9_CODUNI = '" + cCodUnd + "' "
				cSql += "   AND D_E_L_E_T_ = ' ' "

				dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
				
				while !PLSAUTPDIR->( eof() )

					BS9->( dbGoTo( PLSAUTPDIR->(REC) ) )
					
					//Se a vigencia estiver dentro do limite parametrizado...			 
					if PLSINTVAL("BS9","BS9_VIGDE","BS9_VIGATE",dDatAnalise)				
					
						if !lCobCoPart .and. ! empty(BS9->BS9_TABPRE)
						
							__XaRetTabPre := eval(__XbRetTabPre, BS9->BS9_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BS9',cEspec,cCodUnd, lCobCoPart)
						
							if PLSRTPUS(__XaRetTabPre, lUndCop, lPorteAnestesico, lPorteMed, lCobCoPart, aOrdensNiv[nForNiv], cCodUnd, @cAlias, @lOK, @nUSEspec, @nVlr, @nVlrRea,;
			  			 				@nBandaRec, @nBanda, @nRef, @nAcrescimo, @nDesconto, @cCodTab, @cPorteMed, @aVigAtu, BS9->BS9_VIGDE, BS9->BS9_VIGATE)
								
								exit
								
							endIf	
							
						else
							
							if ! lCobCoPart
								nVlr := BS9->BS9_USPAG
							else
								
								if nUSEspec == 0
									nVlr := BS9->BS9_USREC
								endIf
								
							endIf
							
							if  nVlr > 0  .or. ( lPorteMed .and. nBanda > 0 ) 
						
								cAlias    := "BS9"
								lOk       := .t.    
								aVigAtu	  := { cAlias, BS9->BS9_VIGDE, BS9->BS9_VIGATE }

								exit
						
							endIf
							
						endIf
						
					endIf
											
				PLSAUTPDIR->( dbSkip() )
				endDo
				
				PLSAUTPDIR->( dbCloseArea() )
			endIf
			
		endIf

	elseIf aOrdensNiv[nForNiv] $ "BME"      

		if ( ! lInterc .or. lChkNvLoc )

			if ! lOk
				
				cSQL := "SELECT BME_NIVEL,BME_VALUS, BME_VALUSA, BME_DATDE, BME_VLRPAG, BME_VLRPGA, BME_BANDA "
				cSQL += "  FROM " + cNameBME + " WHERE "
				cSQL += "BME_FILIAL = '" + xFilial("BME") + "' AND "
				cSQL += "BME_CODIGO = '" + cCodInt + cCdProduto + "' AND "
				cSQL += "BME_VERSAO = '" + cVrProduto + "' AND "
				cSQL += "BME_TIPPRE = '" + cTipPre + "' AND "
				
				cSQL += PLREQNI("BME", "BME_CODPSA", __aNiveis[2], allTrim(cCodPro))
				
				cSQL += "( '" + dtos(dDatAnalise) + "' >= BME_VIGDE  OR BME_VIGDE  = '' ) AND "
				cSQL += "( '" + dtos(dDatAnalise) + "' <= BME_VIGATE OR BME_VIGATE = '' ) AND "
				cSQL +=  cNameBME + ".D_E_L_E_T_ = ' ' "
				
				cSql += " ORDER BY BME_DATDE DESC"

				dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
				
				if ! PLSAUTPDIR->(eof())
				
					plsTField("PLSAUTPDIR",.f.,{ "BME_DATDE","BME_VALUS","BME_VLRPAG","BME_BANDA","BME_VALUSA","BME_VLRPGA" } )
					
					if dtos(dDatAnalise) >= dtos(PLSAUTPDIR->BME_DATDE) .and. ( PLSAUTPDIR->BME_VLRPAG > 0 .or. PLSAUTPDIR->BME_VALUS > 0 )
						nAux 	:= PLSAUTPDIR->BME_VALUS
						nVlrRea := PLSAUTPDIR->BME_VLRPAG
					else
						nAux 	:= PLSAUTPDIR->BME_VALUSA
						nVlrRea := PLSAUTPDIR->BME_VLRPGA
					endIf
					
					nBanda 		:= PLSAUTPDIR->BME_BANDA
					nBandaRec 	:= 0
					
					if nAux > 0 .or. (lPorteMed .and. nBanda>0)
						
						nVlr      := nAux
						cAlias    := "BME"
						lOk       := .t.
						aVigAtu	  := {cAlias,PLSAUTPDIR->BME_DATDE, ctod("")}
						
					elseIf nVlrRea > 0  .or. (lPorteMed .and. nBanda>0)
						
						cAlias    := "BME"
						lOk       := .t.
						aVigAtu	  := {cAlias,PLSAUTPDIR->BME_DATDE, ctod("")}
						
					endIf
					
				endIf
				
				PLSAUTPDIR->(dbCloseArea())
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BMD"
		
		if ( ! lInterc .or. lChkNvLoc ) .and. ( ! lReembolso )
		
			BMD->(dbSetOrder(1))
			if ! lOK .and. BMD->(msSeek(xFilial("BMD")+cCodInt+cCdProduto+cVrProduto+cTipPre))
				
				while !BMD->(eof()) .and.  !lOk .and. BMD->(BMD_CODIGO+BMD_VERSAO+BMD_TIPPRE) == cCodInt+cCdProduto+cVrProduto+cTipPre
					
					//Vou pegar a data de vigencia q se encaixa no intervalo definido    
					//Se ele entrar eh porque achou o intrevalo, e acaba o loop		
			
					if PLSINTVAL("BMD","BMD_VIGDE","BMD_VIGATE",dDatAnalise)
			
						if empty(BMD->BMD_DATDE)
			
							nAux 		:= BMD->BMD_VALUS
							nBanda 		:= BMD->BMD_BANDA
							nBandaRec 	:= 0
							
						else
						
							if dtos(dDatAnalise) >= dtos(BMD->BMD_DATDE)
								nAux := BMD->BMD_VALUS
							else
								nAux := BMD->BMD_VALUSA
							endIf
							
							nBanda 		:= BMD->BMD_BANDA
							nBandaRec 	:= 0
							
						endIf
						
						if nAux > 0  .or. ( lPorteMed .and. nBanda > 0 )
						
							nVlr      := nAux
							cAlias    := "BMD"
							lOk       := .t.
							aVigAtu	  := { cAlias, BMD->BMD_DATDE, BMD->BMD_VIGATE }
							
							exit
							
						endIf
						
					endIf
					
				BMD->(dbSkip())
				endDo
					
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BS0"
		
		if ( ! lInterc .or. lChkNvLoc ) .and. ( ! lReembolso )
			
			cSQL := "SELECT R_E_C_N_O_ REC FROM " + cNameBS0 + " WHERE "
			cSQL += "BS0_FILIAL = '" + xFilial("BS0") + "' AND "
			cSQL += "BS0_CODPRO = '" + cCodInt+cCdProduto + "' AND "
			cSQL += "BS0_CODPAD = '" + cCodPad + "' AND "
			cSQL += "BS0_CODUNI = '" + cCodUnd + "' AND "
			
			cSQL += PLREQNI("BS0", "BS0_CODPSA", __aNiveis[2], allTrim(cCodPro))

			cSQL += "( '"+dtos(dDatAnalise)+"' >= BS0_VIGDE  OR BS0_VIGDE = '' ) AND "
			cSQL += "( '"+dtos(dDatAnalise)+"' <= BS0_VIGATE OR BS0_VIGATE = '' ) AND "
			
			cSQL +=  cNameBS0 + ".D_E_L_E_T_ = ' ' "
			
			dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
			
			lFlag := .f.
			
			if ! PLSAUTPDIR->(eof())
				
				lFlag := .t.
				BS0->(dbGoTo(PLSAUTPDIR->(REC)))
					
			endIf	
			
			PLSAUTPDIR->(dbCloseArea())
			
			if lFlag
			
				// Trata amarração com a nova tabela de preço/valorizacao.
				cTabVlr := iIf(!lCobCoPart, BS0->BS0_TABPRE, BS0->BS0_TABREC)
				
				if ! empty(cTabVlr)

					__XaRetTabPre := eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BS0',cEspec,cCodUnd, lCobCoPart)
					
					if PLSRTPUS(__XaRetTabPre, lUndCop, lPorteAnestesico, lPorteMed, lCobCoPart, aOrdensNiv[nForNiv], cCodUnd, @cAlias, @lOK, @nUSEspec, @nVlr, @nVlrRea,;
	  			 				@nBandaRec, @nBanda, @nRef, @nAcrescimo, @nDesconto, @cCodTab, @cPorteMed, @aVigAtu, BS0->BS0_VIGDE, BS0->BS0_VIGATE)
						
						exit
						
					endIf	
					
				else
				
					if ! lCobCoPart
						nVlr := BS0->BS0_USPAG
					else
						if nUSEspec == 0
							nVlr := BS0->BS0_USREC
						endIf
					endIf
					
				endIf
				
				if nAux > 0 .or. ( lPorteMed .and. nBanda > 0 ) 
					
					nUSEspec  := nVlr //quando so parametriza us ela fica mais forte que todas...
					
					cAlias    := "BS0"
					lOk       := .t.
					
					aVigAtu	  := { cAlias, BS0->BS0_VIGDE, BS0->BS0_VIGATE }
					
				endIf
				
			endIf
			
			//Tratamento da diferenciacao da us por produto X unidade			   
			lFlag := .f.

			if !lOK .and. getNewPar("MV_PLBS0UM","1") == "1" 
				
				cSQL := "SELECT R_E_C_N_O_ REC FROM " + cNameBS0 + " WHERE "
				cSQL += "BS0_FILIAL = '" + xFilial("BS0") + "' AND "
				cSQL += "BS0_CODPRO = '" + cCodInt + cCdProduto + "' AND "
				cSQL += "BS0_CODUNI = '" + cCodUnd + "' AND "

				cSQL += "( '"+dtos(dDatAnalise)+"' >= BS0_VIGDE  OR BS0_VIGDE = '' ) AND "
				cSQL += "( '"+dtos(dDatAnalise)+"' <= BS0_VIGATE OR BS0_VIGATE = '' ) AND "
				
				cSQL +=  cNameBS0 + ".D_E_L_E_T_ = ' ' "
				
				dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
				
				lFlag := .f.
			
				if ! PLSAUTPDIR->(eof())
					
					lFlag := .t.
					BS0->(dbGoTo(PLSAUTPDIR->(REC)))
						
				endIf	
				
				PLSAUTPDIR->(dbCloseArea())
				
				if lFlag
				
					// Trata amarração com a nova tabela de preço/valorizacao.
					cTabVlr := iIf(!lCobCoPart, BS0->BS0_TABPRE, BS0->BS0_TABREC)

					if !empty(cTabVlr)

						__XaRetTabPre := eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BS0',cEspec,cCodUnd, lCobCoPart)

						if PLSRTPUS(__XaRetTabPre, lUndCop, lPorteAnestesico, lPorteMed, lCobCoPart, aOrdensNiv[nForNiv], cCodUnd, @cAlias, @lOK, @nUSEspec, @nVlr, @nVlrRea,;
		  			 				@nBandaRec, @nBanda, @nRef, @nAcrescimo, @nDesconto, @cCodTab, @cPorteMed, @aVigAtu, BS0->BS0_VIGDE, BS0->BS0_VIGATE)
							
							exit
							
						endIf	
						
					else
					
						if ! lCobCoPart
							nVlr := BS0->BS0_USPAG
						else
							
							if nUSEspec == 0
								nVlr := BS0->BS0_USREC
							endIf
							
						endIf
						
						if nAux > 0 .or. ( lPorteMed .and. nBanda > 0 ) 

							nUSEspec  := nVlr //quando so parametriza us ela fica mais forte que todas...
							cAlias    := "BS0"
							aVigAtu	  := { cAlias, BS0->BS0_VIGDE, BS0->BS0_VIGATE }
						
							lOk       := .t.
						
						endIf
						
					endIf
					
				endIf
				
			endIf
			
		endIf

	elseIf aOrdensNiv[nForNiv] $ "BMB"

		if ( ! lInterc .or. lChkNvLoc ) .or. (nUSEspec == 0 .and. lReembolso)

			BMB->(dbSetOrder(1))

			for nBmb := 1 to 2  
				
				// Primeiro tenta achar parametrização para o tipo de prestador corrente.
				// Se não achar, tenta achar parametrização generica.
   				if nBmb == 1
					cAuxTipPre := cTipPre
				else
					cAuxTipPre := space(TamSX3("BMB_TIPPRE")[1])
				endIf
				
				if !lOK .and. BMB->(msSeek(xFilial("BMB")+cCodInt+cAuxTipPre))
					
					// Se encontrar na primeira passada, nao permite a segunda passada.
					lContinua := .f.
					
					//Vou varrer o BMB ate encontrar uma vigencia que me atenda 		
					while BMB->(!eof()) .and. !lOk .and. BMB->(BMB_CODINT+BMB_TIPPRE) == cCodInt+cAuxTipPre
						
						//Se a vigencia estiver dentro do limite parametrizado...			 
						if PLSINTVAL("BMB","BMB_VIGDE","BMB_VIGATE",dDatAnalise)
							
							//Se o campo APOS DATA não tiver preenchido vou pegar os valores 	
							//padroes, ao contrario verifico a data do campo com a data base da  
							//analise                                                            
							
							// Tratamento da nova amarração com a tabela de preço/valorização.
							if ! empty(BMB->BMB_TABPRE)
							
								__XaRetTabPre := eval(__XbRetTabPre, BMB->BMB_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BMB',cEspec,cCodUnd, lCobCoPart)
								
								if PLSRTPUS(__XaRetTabPre, lUndCop, lPorteAnestesico, lPorteMed, lCobCoPart, aOrdensNiv[nForNiv], cCodUnd, @cAlias, @lOK, @nUSEspec, @nVlr, @nVlrRea,;
				  			 				@nBandaRec, @nBanda, @nRef, @nAcrescimo, @nDesconto, @cCodTab, @cPorteMed, @aVigAtu, BMB->BMB_VIGDE, BMB->BMB_VIGATE)
									
									exit
									
								endIf	
								
							else
							
								// So vai tratar o nivel se nao for informado a tabela de preço.
								if lReembolso
								
									nVlr := BMB->BMB_VLUSRE
									
								else
								
									if empty(BMB->BMB_DATDE) .or. ( ! empty(BMB->BMB_DATDE) .and. dtos(dDatAnalise) >= dtos(BMB->BMB_DATDE) )
										
										//Pre-Pagto
										if allTrim(cModPag) == "1" 
											
											if nVlr == 0
												nVlr := BMB->BMB_VALUS
											endIf
										
											if nBanda == 0
												nBanda 		:= BMB->BMB_BANDA
												nBandaRec 	:= 0
											endIf
										
										//Custo Operacional
										elseIf allTrim(cModPag) <> "1" 
										
											if nVlr == 0
												nVlr := BMB->BMB_VLUSCO
											endIf
									
											if nBanda == 0
												nBanda 		:= BMB->BMB_BANDA
												nBandaRec 	:= 0
											endIf
											
										endIf
										
									else
									
										if lReembolso
											nVlr := BMB->BMB_VLUSRE
										else
											
											//Pre-Pagto
											if allTrim(cModPag) == "1" 
											
												nVlr := BMB->BMB_VALUSA
											
											//Custo Operacional
											elseIf allTrim(cModPag) <> "1" 
											
												nVlr := BMB->BMB_VLUACO
											
											endIf
											
											nBanda 		:= BMB->BMB_BANDA
											nBandaRec 	:= 0
											
										endIf
										
									endIf
									
								endIf
								
								if  nVlr > 0  .or. ( lPorteMed .and. nBanda > 0 ) 
						
									cAlias    := "BMB"
									lOk       := .t.    
									aVigAtu	  := { cAlias, BMB->BMB_VIGDE, BMB->BMB_VIGATE }
									    
									exit
									
								endIf
								
							endIf
							
						endIf
						
					BMB->(dbSkip())
					endDo 
					   
				endIf
				
				if  nVlr > 0  .or. ( lPorteMed .and. nBanda > 0 ) 
					exit
				endIf
				
			next
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BMC"
		
		if ( ! lInterc .or. lChkNvLoc ) .or. (nUSEspec == 0 .and. lReembolso)
		
			if ! lOk
				
				cSQL := "SELECT BMC_NIVEL,BMC_VALUS, BMC_VALUSA, BMC_DATDE, BMC_VLRPAG, BMC_TABPRE, "
				cSQL += "       BMC_VIGDE, BMC_VIGATE , BMC_VLUSRE, BMC_VLRPGA, BMC_BANDA "
				cSQL += "  FROM " + cNameBMC + " WHERE "
				cSQL += "BMC_FILIAL = '" + xFilial("BMC") + "' AND "
				cSQL += "BMC_CODINT = '" + cCodInt + "' AND "
				cSQL += "BMC_TIPPRE = '" + cTipPre + "' AND "
				cSQL += "BMC_CODPAD = '" + cCodPad + "' AND "
				
				cSQL += PLREQNI("BMC", "BMC_CODPSA", __aNiveis[2], allTrim(cCodPro))
	
				cSQL += "( '" + dtos(dDatAnalise) + "' >= BMC_VIGDE  OR BMC_VIGDE = '' ) AND "
				cSQL += "( '" + dtos(dDatAnalise) + "' <= BMC_VIGATE OR BMC_VIGATE = '' ) AND "
				
				cSQL +=  cNameBMC + ".D_E_L_E_T_ = ' ' "
				
				dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
				
				if ! PLSAUTPDIR->(eof())
			
					plsTField("PLSAUTPDIR",.f.,{ "BMC_VIGDE","BMC_VIGATE","BMC_DATDE","BMC_VALUS","BMC_VLRPAG","BMC_BANDA","BMC_VLRPGA","BMC_VALUSA","BMC_VLUSRE" } )

					//Se a vigencia estiver dentro do limite parametrizado...	
					if PLSINTVAL("PLSAUTPDIR","BMC_VIGDE","BMC_VIGATE",dDatAnalise)
					
						//Se o campo APOS DATA não tiver preenchido vou pegar os valores 	
						//padroes, ao contrario verifico a data do campo com a data base da  
						//analise                                                            
						//Tratamento da nova amarração com a tabela de preço/valorização.
						if ! empty(PLSAUTPDIR->BMC_TABPRE)
						
							__XaRetTabPre := eval(__XbRetTabPre, BMC->BMC_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BMC',cEspec,cCodUnd, lCobCoPart)
						
							PLSRTPUS(__XaRetTabPre, lUndCop, lPorteAnestesico, lPorteMed, lCobCoPart, aOrdensNiv[nForNiv], cCodUnd, @cAlias, @lOK, @nUSEspec, @nVlr, @nVlrRea,;
			  			 			 @nBandaRec, @nBanda, @nRef, @nAcrescimo, @nDesconto, @cCodTab, @cPorteMed, @aVigAtu, PLSAUTPDIR->BMC_VIGDE, PLSAUTPDIR->BMC_VIGATE)
							
						else
										
							if ! lReembolso
								
								if empty(dtos(PLSAUTPDIR->BMC_DATDE))
									nVlr 	:= PLSAUTPDIR->BMC_VALUS
									nVlrRea := PLSAUTPDIR->BMC_VLRPAG	
								elseif dtos(dDatAnalise) >= dtos(PLSAUTPDIR->BMC_DATDE)
									nVlr 	:= PLSAUTPDIR->BMC_VALUS
									nVlrRea := PLSAUTPDIR->BMC_VLRPAG
								else
									nVlr 	:= PLSAUTPDIR->BMC_VALUSA
									nVlrRea := PLSAUTPDIR->BMC_VLRPGA
								endIf
		                       	
								nBanda 	  	:= PLSAUTPDIR->BMC_BANDA
								nBandaRec 	:= 0
		                                 
	                       	else
	                       	
	                    		if PLSAUTPDIR->BMC_VLUSRE > 0
	     							nVlr := PLSAUTPDIR->BMC_VLUSRE             
	        				   	else                              
	        				      	nVlrRea := PLSAUTPDIR->BMC_VLRPAG
								endIf
								
							endIf
							
							if nVlr > 0 .or. nVlrRea > 0 .or. ( lPorteMed .and. nBanda > 0 )

								cAlias    := "BMC"
								lOk       := .t.
								aVigAtu	  := { cAlias, PLSAUTPDIR->BMC_VIGDE, PLSAUTPDIR->BMC_VIGATE }
								
							endIf
							 
						endIf
							
					endIf
				
				endIf
				
				PLSAUTPDIR->(dbCloseArea())
					
			endIf
			
		else

			if lPLVLBMC

				aRetBMC := execBlock("PLVLBMC",.f.,.f.,{lInterc,lChkNvLoc,lReembolso,nNiveis,cCodInt,cTipPre,cCodPro,;
														__aNiveis,dDatAnalise,cNameBMC,lOk})
				
				nVlr      := aRetBMC[1]
				cAlias    := aRetBMC[2]
				lOk       := aRetBMC[3]
				nVlrRea   := aRetBMC[4]
				
			endIf
			
		endIf
		
    elseIf aOrdensNiv[nForNiv] $ "BHF"
        
           if ( ! lInterc .or. lChkNvLoc ) .and. ( ! lReembolso )
        
               BHF->(dbSetOrder(1))
               if !lOK .and. BHF->( msSeek( xFilial("BHF")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCdProduto+cVrProduto+BT7->BT7_CODGRU) )
				   
				   while !BHF->(eof()) .and. !lOK .and. xFilial("BHF")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCdProduto+cVrProduto+BT7->BT7_CODGRU == BHF->(BHF_FILIAL+BHF_CODINT+BHF_CODIGO+BHF_NUMCON+BHF_VERCON+BHF_SUBCON+BHF_VERSUB+BHF_CODPRO+BHF_VERPRO+BHF_CODGRU)                     
					    
					    if !lCobCoPart
					    
							if BHF->BHF_VALUS > 0 
								nVlr := BHF->BHF_VALUS
							endIf
							
						else       
						
							if BHF->BHF_VALCOP > 0
								nVlr := BHF->BHF_VALUS
							else
								nVlr := BHF->BHF_PERCOP
							endIf
							
						endIf           
						
						if nVlr > 0
						
							cAlias := "BHF"
							lOk    := .t.
							aVigAtu:= { cAlias, dVigIni ,dVigFim }

							exit
							
						endIf	
                        
                    BHF->(dbSkip())
                    endDo
                    
                 endIf
                 
           endIf
               
	elseIf aOrdensNiv[nForNiv] $ "BFM"
	
		if ( ! lReembolso ) .or. ( lReembolso .and. nUSEspec == 0 )
    
         	BFM->(dbSetOrder(1))      

			//Parametro criado para cachoeiro la eles usam o parametro == "1" 	   
			//Ele pega a competencia da data de analise							   
			if getNewPar("MV_PLRDBFM","0") == "1"
				
				aRetAux  := PLSXVLDCAL(dDatAnalise,PLSINTPAD(),.t.,"","")
				
				if len(aRetAux) >= 4
					cDataCom := aRetAux[4] + aRetAux[5]
				endIf
				
			else
				cDataCom := cAno + cMes
			endIf               
			
            if !lOk .and. BFM->(msSeek(xFilial("BFM")+cCodInt+cDataCom)) 
            	
            	if ! lPorteMed 
	            
	            	if !lReembolso
	            
	                	if BFM->BFM_VALCOP > 0 .and. allTrim(cCodUnd) == "COP" 

							nVlr := BFM->BFM_VALCOP

						elseIf BFM->BFM_VALRDA > 0

	                        nVlr := BFM->BFM_VALRDA

	                	endIf           
                
                 	else
                
                 		if BFM->BFM_VALREM > 0
	                          nVlr := BFM->BFM_VALREM
	                    endIf
	                       
                 	endIf
                 	
                else
                
	            	if  nBanda == 0
	            
	                	nBanda := PLSRTBANDA(cCodInt,cAno,cMes,lCobCoPart,lInterc,cOpeInt,dDatAnalise,nNiveis,__aNiveis,cCodPro,;
	                                         cModPag,cCodPad,cEspec,cCodUnd,cCdProduto,nVlrApr,if(cREGGOP=="1",cGRUOPE,""),nUSEspec,nil,cFinAte)
                    	
	                endIf
	                   
              	endIf
              	
      		endIf

			if nVlr > 0 .or. ( lPorteMed .and. nBanda > 0 ) 
				
				lOK    		:= .t.
				cAlias 		:= "BFM"
				aVigAtu		:= { cAlias, dVigIni ,dVigFim }
	            nBandaRec 	:= 0
	            
			endIf
								
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "B29"
		
		// Obtem as tabelas de preço disponiveis para este prestador na tabela B29 - Somente as que estiveram com vigencia em aberto.
		B29->(dbSetOrder(1))//B29_FILIAL+B29_CODIGO+B29_CODINT+B29_TABPRE
		if B29->(msSeek(xFilial("B29")+cCodRDA+cCodInt))

			while !B29->( eof() ) .and. B29->B29_CODIGO+B29->B29_CODINT == cCodRDA+cCodInt

				// Faz a analize da vigencia.
				if PLSINTVAL("B29","B29_VIGINI","B29_VIGFIN",dDatAnalise)

					// Trata amarração com a nova tabela de preço/valorização.
					if !empty(B29->B29_TABPRE)

						__XaRetTabPre := eval(__XbRetTabPre, B29->B29_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'B29',cEspec,cCodUnd, lCobCoPart)
						
						if PLSRTPUS(__XaRetTabPre, lUndCop, lPorteAnestesico, lPorteMed, lCobCoPart, aOrdensNiv[nForNiv], cCodUnd, @cAlias, @lOK, @nUSEspec, @nVlr, @nVlrRea,;
			  			 			@nBandaRec, @nBanda, @nRef, @nAcrescimo, @nDesconto, @cCodTab, @cPorteMed, @aVigAtu, B29->B29_VIGINI, B29->B29_VIGFIN)
							exit

						endIf
							
					endIf
					
				endIf
									
			B29->( dbSkip() )
			endDo
			
		endIf   
		
	elseIf aOrdensNiv[nForNiv] $ "B24"

		if ( ! lInterc .or. lChkNvLoc ) .and. ( ! lReembolso ) .and. !lOk
			
			// Obtem as tabelas de preço disponiveis para este prestador na tabela B24 - Somente as que estiveram com vigencia em aberto.
			aTabs := aClone(SeekB24(cCodRDA,cCodInt,cCodLoc,dDatAnalise))

			// Processa todas as tabelas de preço do prestador.
			for nTab := 1 to len(aTabs)                        

				// Trata amarração com a nova tabela de preço/valorizacao.
				if ! empty(aTabs[nTab]) 
					
					__XaRetTabPre := eval(__XbRetTabPre,aTabs[nTab],cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B24',cEspec,cCodUnd, lCobCoPart)
					
					if PLSRTPUS(__XaRetTabPre, lUndCop, lPorteAnestesico, lPorteMed, lCobCoPart, aOrdensNiv[nForNiv], cCodUnd, @cAlias, @lOK, @nUSEspec, @nVlr, @nVlrRea,;
			  			 		@nBandaRec, @nBanda, @nRef, @nAcrescimo, @nDesconto, @cCodTab, @cPorteMed, @aVigAtu, B24->B24_VIGINI, B24->B24_VIGFIN)
				
						exit

					endIf
					
				endIf   
								
			next
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "B85"		
		
		//Verifico no nivel de local de RDA x Associacao.						
		B62->(dbSetOrder(1))
		if B62->(msSeek(xFilial("B62")+cCodRDA+cCodInt))

			while !B62->( eof() ) .and. B62->B62_CODIGO+B62->B62_CODINT == cCodRDA+cCodInt
			
				// Faz a analize da vigencia.
				if PLSINTVAL("B62","B62_DTVGIN","B62_DTVGF",dDatAnalise)
				
					B85->( dbSetOrder(01) )
					if B85->( msSeek(xFilial("B85")+B62->B62_ASSCLA) )

						while !B85->( eof() ) .and. B85->(B85_CODASS+B85_CLASSE) == B62->B62_ASSCLA

							// Faz a analize da vigencia.
							if PLSINTVAL("B85","B85_VIGINI","B85_VIGFIN",dDatAnalise)

								// Tratamento da nova amarração com a tabela de preço/valorização.
								if !empty(B85->B85_TABPRE)

									__XaRetTabPre := eval(__XbRetTabPre, B85->B85_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B85',cEspec,cCodUnd, lCobCoPart)

									if PLSRTPUS(__XaRetTabPre, lUndCop, lPorteAnestesico, lPorteMed, lCobCoPart, aOrdensNiv[nForNiv], cCodUnd, @cAlias, @lOK, @nUSEspec, @nVlr, @nVlrRea,;
			  			 			 			@nBandaRec, @nBanda, @nRef, @nAcrescimo, @nDesconto, @cCodTab, @cPorteMed, @aVigAtu, B85->B85_VIGINI, B85->B85_VIGFIN)

										exit

									endIf
									
         						endIf
         						
         					endIf
         					
	                	B85->( dbSkip() )
	             		endDo
	             	
	             	endIf
	             
	         	endIf
	                 
			 	if nVlr > 0 .or. ( lPorteMed .and. nBanda > 0 ) 
					exit
			 	endIf
			 			            
	        B62->( dbSkip() )
			endDo
			
		endIf
		 
	elseIf aOrdensNiv[nForNiv] $ "B30" .and. !lOk
		
		//Verifico no nivel de local de Atendimento X Especialidade X Produto
		B30->(dbSetOrder(1))
		if B30->(msSeek(xFilial("B30")+cCodRDA+cCodInt+cCdProduto+cVrProduto))
    		
			// Trata amarração com a nova tabela de preço.
			while !B30->( eof() ) .and. B30->B30_CODIGO+B30->B30_CODINT+B30->B30_CODPRO+B30->B30_VERSAO == cCodRDA+cCodInt+cCdProduto+cVrProduto
			
				// Faz a analize da vigencia.					
				if PLSINTVAL("B30","B30_VIGDE","B30_VIGATE",dDatAnalise)			

					// Trata amarração com a nova tabela de preço/valorizacao.
					cTabVlr := iIf(!lCobCoPart, B30->B30_TABPRE, B30->B30_TABREC)
				
					if !empty(cTabVlr)
						
						__XaRetTabPre := eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B30',cEspec,cCodUnd, lCobCoPart)
						
						if PLSRTPUS(__XaRetTabPre, lUndCop, lPorteAnestesico, lPorteMed, lCobCoPart, aOrdensNiv[nForNiv], cCodUnd, @cAlias, @lOK, @nUSEspec, @nVlr, @nVlrRea,;
				  			 		@nBandaRec, @nBanda, @nRef, @nAcrescimo, @nDesconto, @cCodTab, @cPorteMed, @aVigAtu, B30->B30_VIGDE, B30->B30_VIGATE)

							exit
							
						endIf	
						
					else
					
						if nVlr == 0 .and. B30->B30_VALCH > 0
							
							if !lCobCoPart
								nVlr := B30->B30_VALCH
							else
								nVlr := B30->B30_USRECT
							endIf
							
						endIf
				
						if nBanda == 0
							nBanda 	  := B30->B30_BANDA
							nBandaRec := 0
						endIf   
						
						if nVlr > 0 .or. ( lPorteMed .and. nBanda > 0 ) 
				
							lOK    	:= .t.
							cAlias 	:= "B30"
							aVigAtu	:= { cAlias, B30->B30_VIGDE ,B30->B30_VIGATE }
					
							exit
					
						endIf
						
					endIf
					
			  	endIf
			  	
			B30->( dbSkip() )
			endDo	
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "B12" .and. !lOk
		
		// Apenas para pagamento.
		if !lCobCoPart		
			
			if lFoundBB8

				// Se for reembolso, utiliza o estado/municipio informado na guia.
				if lReembolso
				
					cCodEstAux := iIf(empty(cUFAte),BB8->BB8_EST,cUFAte)
					
				// Se não for reembolso, utiliza o esta/municipio do local de atendimento da RDA.
				else
					cCodEstAux := BB8->BB8_EST
				endIf
					
				B12->(dbSetOrder(1)) //B12_FILIAL, B12_CODINT, B12_CODEST
				
				if B12->(msSeek(xFilial("B12")+cCodInt+cCodEstAux))
				
					while !B12->( eof() ) .and. B12->(B12_FILIAL+B12_CODINT+B12_CODEST) == xFilial("B12")+cCodInt+cCodEstAux
					
						if PLSINTVAL("B12","B12_VIGDE","B12_VIGATE",dDatAnalise)									
							
							// Trata amarração com a nova tabela de preço.
							if !empty(B12->B12_TABPRE)
							
								__XaRetTabPre := eval(__XbRetTabPre, B12->B12_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'B12',cEspec,cCodUnd, lCobCoPart)
                    		
								if PLSRTPUS(__XaRetTabPre, lUndCop, lPorteAnestesico, lPorteMed, lCobCoPart, aOrdensNiv[nForNiv], cCodUnd, @cAlias, @lOK, @nUSEspec, @nVlr, @nVlrRea,;
						  			 		@nBandaRec, @nBanda, @nRef, @nAcrescimo, @nDesconto, @cCodTab, @cPorteMed, @aVigAtu, B12->B12_VIGDE, B12->B12_VIGATE)
							
									exit
							
								endIf
									
							endIf
							
						endIf
						
					B12->( dbSkip() )
					endDo
					
				endIf
				
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "B13" .and. !lOk 
		
		// Apenas para pagamento.
		if !lCobCoPart
				
			if lFoundBB8
			
				// Se for reembolso, utiliza o estado/municipio informado na guia.
				if lReembolso
				
					cCodEstAux := iIf(empty(cUFAte),BB8->BB8_EST,cUFAte)
					cCodMunAux := iIf(empty(cMunAte),BB8->BB8_CODMUN,cMunAte)
					
				// Se não for reembolso, utiliza o esta/municipio do local de atendimento da RDA.
				else
					
					cCodEstAux := BB8->BB8_EST
					cCodMunAux := BB8->BB8_CODMUN
					
				endIf
				
				B13->(dbSetOrder(1)) //B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN+B13_CODTAB+B13_SEQUEN
				if B13->(msSeek(xFilial("B13")+cCodInt+cCodEstAux+cCodMunAux))
				
					while !B13->( eof() ) .and. B13->(B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN) == xFilial("B13")+cCodInt+cCodEstAux+cCodMunAux
			    	
						if PLSINTVAL("B13","B13_VIGDE","B13_VIGATE",dDatAnalise)
						
							// Trata amarração com a nova tabela de preço.
							if !empty(B13->B13_TABPRE)
							
								__XaRetTabPre := eval(__XbRetTabPre, B13->B13_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B13',cEspec,cCodUnd, lCobCoPart)
					
								if PLSRTPUS(__XaRetTabPre, lUndCop, lPorteAnestesico, lPorteMed, lCobCoPart, aOrdensNiv[nForNiv], cCodUnd, @cAlias, @lOK, @nUSEspec, @nVlr, @nVlrRea,;
						  			 		@nBandaRec, @nBanda, @nRef, @nAcrescimo, @nDesconto, @cCodTab, @cPorteMed, @aVigAtu, B13->B13_VIGDE, B13->B13_VIGATE)
							
									exit
							
								endIf
								
							endIf
							
						endIf
				
					B13->( dbSkip() )
					endDo
					
				endIf
				
			endIf
			
		endIf
		
    endIf 
    
	if lOK
		exit
	endIf
		
next

if existBlock("PLSALTUV")

	aRetPtoEnt 	:= execBlock("PLSALTUV",.f.,.f.,{nVlr,cAlias,lOK,nVlrRea,cCodRda,cCodInt,cCodLoc,cEspec,cRegAte,lCobCoPart,cCodPro,cCodUnd,dDatAnalise,cCodPad,nBanda})
	nVlr    	:= aRetPtoEnt[1]
	nVlrRea 	:= aRetPtoEnt[2]
	cAlias  	:= aRetPtoEnt[3]

	if len(aRetPtoEnt) >= 4
		lCoUSEs := aRetPtoEnt[4]
	else
		lCoUSEs := .t.
	endIf
	
	if len(aRetPtoEnt) >= 5
		nBanda := aRetPtoEnt[5]
	endIf
	
	if len(aRetPtoEnt) >= 6
		nBandaRec := aRetPtoEnt[6]
	endIf				
					
	if ! lOK .and. (nVlr > 0 .or. nVlrRea > 0)
		lOK := .t.
	endIf
	
endIf

//Ponto de entrada para manipular o valor do Porte
if existBlock("PLSVLRPM")
	aRetPtoEnt := execBlock("PLSVLRPM",.f.,.f.,{aDadUsr,cPorteMed,nVlr,cAlias,lOK,nVlrRea,cCodRda,cCodInt,cCodLoc,cEspec,cRegAte,lCobCoPart,cCodPro,cCodUnd,dDatAnalise,cCodPad})
	cPorteMed  := aRetPtoEnt[1]
endIf

//Busca o porte medico se for o caso...           
BW4->(dbSetOrder(1))
if lPorteMed .and. BW4->(msSeek(xFilial("BW4")+cCodInt+cCodTab+cPorteMed))
	 
	// Definição da regra:                            
	// 1 - Se for PPM  
	// 2 - Se foi valorizado pela tabela de precos
	// 3 - Se o valor de referencia foi preenchido
	// 4 - E a TDE foi deixada em branco
	// 5 = Valor de referencia s`e torna o valor em real.
	if __XaRetTabPre[1]
	
		if len(__XaRetTabPre[2]) > 0	
				
			if __XaRetTabPre[2][9] > 0 .and. empty(__XaRetTabPre[2][7])  
			
				if nVlrRea == 0
					nVlrRea := __XaRetTabPre[2][9]
					lOk 	:= .t.
				endIf			
				
			endIf
			
			if lPorteAnestesico // Estou valorizando porte anestesico pela tabela de preços.
			
				if len(__XaRetTabPre[2]) > 0
				
					if __XaRetTabPre[2][25] > 0		
							
						nVlrRea := __XaRetTabPre[2][25]
						lOk 	:= .t.
						
					endIf
					
				endIf
				
			endIf	
						
		endIf
		
	endIf
		
	while BW4->BW4_CODOPE == cCodInt .and. BW4->BW4_CODTAB == cCodTab .and. BW4->BW4_PORTE == cPorteMed
		
		if PLSINTVAL("BW4",'BW4_VIGINI','BW4_VIGFIN',dDatAnalise)
			
			if lPorteMed
			
				if nVlrRea == 0
					nValorPMed 	:= BW4->BW4_VLRREA
					lOK 		:= .t.
				else
					nValorPMed := nVlrRea
				endIf
				
				if nValorPMED > 0 .and. nBanda == 0
				
					nBanda := PLSRTBANDA(cCodInt,cAno,cMes,lCobCoPart,lInterc,cOpeInt,dDatAnalise,nNiveis,__aNiveis,cCodPro,;
										 cModPag,cCodPad,cEspec,cCodUnd,cCdProduto,nVlrApr,if(cREGGOP=="1",cGRUOPE,""),nUSEspec,nil,cFinAte)
										 
				endIf
				
			endIf
			
			//So uso a vigencia do cadastro do porte se nao foi encontrado variacao de banda em nenhum nivel, do contrario uso do nivel encontrado
			if len(aVigAtu) == 0  
				aVigAtu	  := { "BW4", BW4->BW4_VIGINI, BW4->BW4_VIGFIN }
			endIf
			
		endIf
	
	BW4->(dbSkip())
	endDo
	
	if !lVig
	
		if lPorteMed
	
			if nVlrRea == 0
	
				BW4->(dbSetOrder(1))
				if BW4->(msSeek(xFilial("BW4")+cCodInt+cCodTab+cPorteMed))
					nValorPMed 	:= BW4->BW4_VLRREA
					lOK 		:= .t.
				endIf
				
			else
				nValorPMed := nVlrRea
			endIf
			
			if nValorPMED > 0 .and. nBanda == 0
			
				nBanda := PLSRTBANDA(cCodInt,cAno,cMes,lCobCoPart,lInterc,cOpeInt,dDatAnalise,nNiveis,__aNiveis,cCodPro,;
				  					 cModPag,cCodPad,cEspec,cCodUnd,cCdProduto,nVlrApr,if(cREGGOP=="1",cGRUOPE,""),nUSEspec,nil,cFinAte)
				nBandaRec := 0
				
			endIf
			
		endIf
		
	endIf
	
endIf

//Se for reembolso.....                                
if ! lPorteMed

	if ! lOK .and. lReembolso .and. nUSEspec > 0 .and. lCoUSEs
		nVlr   := nUSEspec
		cAlias := "REM"
		lOk    := .t.
	endIf
	
	if nUSEspec > 0 .and. lCoUSEs
		
		nVlr := nUSEspec
		
		if ! empty(cAlEspec)
			cAlias := cAlEspec
		endIf
		
		lOK := .t.
		
	endIf

	//Antes de tudo eu valorizo o pacote								
	if len(aPacote) >= 4 .and. aPacote[2] > 0
		
		nRef 	:= aPacote[2]
		cAlias := iIf( ! empty(aPacote[4]), aPacote[4], "B43" )
		lOK 	:= .t.
		
	endIf
	
	if lOk .and. ( nVlr > 0 .or. nVlrRea > 0 )
		
		nUS := nVlr
		
		if nVlr > 0
			nVlr := (nVlr * nRef)   
		elseIf nVlrRea > 0
			nVlr := nVlrRea
		endIf
		
		nPos := aScan(aRdas,{ |x| allTrim(x[1]) == allTrim(cCodUnd) })
		
		if nPos > 0
			nFatMul := iIf( len(aRdas[nPos])>= 10,iIf(aRdas[nPos,10] <> "0",nFatMul,1) ,nFatMul	)
		endIf
		
		if nDesconto > 0
		
			if cConsFt == "1"
				nVlr := (nVlr - ( nVlr * nDesconto ) / 100) * nFatMul
			else
				nVlr := (nVlr - ( nVlr * nDesconto ) / 100)
			endIf
			
		elseIf nAcrescimo > 0
			
			if cConsFt == "1"
				nVlr := (nVlr + ( nVlr * nAcrescimo ) / 100) * nFatMul
			else
				nVlr := (nVlr + ( nVlr * nAcrescimo ) / 100)
			endIf
			
		else
		
			if cConsFt == "1"
				nVlr := nVlr * nFatMul
			endIf
			
		endIf
		
		nVlrTotEve := nVlr
		
		// Quando a valorização for feita por meio da tabela de preço, será permitido aplicar a bando sob o argumento de ser um redutor.
		if __XaRetTabPre[1] .and. nVlr > 0
			
			if cConsBd == "1" .and. nBanda > 0
				nVlr := (nVlr * nBanda) / 100
			endIf
			
		endIf
		
		//[11] - utilizou horario especial ?
		aadd(aRetUS,{ round(nRef, nDecREF ), cAlias, nUs, round(nVlr, nDecBAS ) * nQtd , round(nVlrTotEve, nDecBAS ) * nQtd, nFatMul, "U.S", 0, nBanda, cConsBd, '0', nRef, nBandaRec})
	
	endIf
	
else

	if lOk
	
		if nVlrRea == 0
			
			nValDef := nValorPMed
			
			// Multiplica o valor pela referencia. A referencia pode ter vindo da TDE ou da Tabela de Preco.
			if cCodUnd <> "PAP"
				
				//ESSE TRATAMENto É NECESSARIO QUANDO É INFORMADO SOMENTE BANDA
				if nVlr	== 0   
					nVlr := ( nValDef * nRef ) 
				else
					nVlr := ( ( nValDef * nRef ) * nVlr )  
				endIf
					
			else
				nVlr := nValDef
			endIf
			
			if cConsBd == "1" .and. nBanda > 0
				nVlr := (nVlr * nBanda) / 100
			endIf
			
		elseIf nVlrRea > 0
		
			nVlr := nVlrRea
			
			if cConsBd == "1" .and. nBanda > 0
				nVlr := (nVlr * nBanda) / 100
			endIf
			
		endIf
		
		nPos := aScan(aRdas,{ |x| allTrim(x[1]) == allTrim(cCodUnd) })
		
		if nPos > 0
			nFatMul := iIf( len(aRdas[nPos])>= 10,iIf(aRdas[nPos,10] <> "0",nFatMul,1) ,nFatMul	)
		endIf
		
		if nDesconto > 0
			
			if cConsFt == "1"
				nVlr := (nVlr - (nVlr * nDesconto) / 100) * nFatMul
			else
				nVlr := (nVlr - (nVlr * nDesconto) / 100)
			endIf
			
		elseIf nAcrescimo > 0
		
			if cConsFt == "1"
				nVlr := (nVlr + (nVlr * nAcrescimo) / 100) * nFatMul
			else
				nVlr := (nVlr + (nVlr * nAcrescimo) / 100)
			endIf
			
		else
		
			if cConsFt == "1"
				nVlr := nVlr * nFatMul
			endIf
			
		endIf
		
		nVlrTotEve := nVlr
		
		// Se nao tiver o alias, indica o BD4.
		if nVlr > 0 .and. empty(cAlias)
			cAlias := "BD4"
		endIf
		
		//[11] - utilizou horario especial ?
		aadd(aRetUS, {round(nRef, nDecREF ), cAlias, round(nValDef, nDecCOF ), round(nVlr, nDecBAS ) * nQtd, round(nVlrTotEve, nDecBAS ) * nQtd, nFatMul,"P.Med",0,nBanda,cConsBd,'0',nRef,nBandaRec})
	
	endIf
	
endIf

if ! lOk

	PLSPOSGLO(PLSINTPAD(),__aCdCri034[1],__aCdCri034[2])
	
	cCodCri := __aCdCri034[1]
	cMsg    := cCodCri + " - " + PLSBCTDESC()
	
	//[11] - utilizou horario especial ?
	aadd(aRetUS, {0,"",0,0,0,0,"",0,0,"0",'0',0,0} )
	
endIf

aRETUSNV := { lOK, cMsg, cCodCri, aRetUS, round(nVlrTotEve, nDecBAS ) * nQtd, aVigAtu }
	
return(aClone(aRETUSNV))

/*/{Protheus.doc} PLSRETVPA
Retorna o porte anestesico.

@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSRETVPA(paramixb, lObsoleto)
local nQtd       	:= paramixb[1]
local nRef       	:= paramixb[2]
local cCodInt    	:= paramixb[6]
local cCodTab    	:= paramixb[8]
local cMes       	:= paramixb[11]
local cAno       	:= paramixb[12]
local nFatMul    	:= paramixb[20]
local cConsFt    	:= paramixb[21]
local cCodUnd    	:= paramixb[35]
local cCodRDA    	:= paramixb[5]
local cCodLoc    	:= subStr(paramixb[7],1,3)
local aRet       	:= paramixb[3] 
local cOpeOri    	:= iIf(len(paramixb[19])>0, paramixb[19,45], "")
local cAlias     	:= ""
local cSQL			:= ""
local nVlrPA     	:= 0
local nVlrPARea  	:= 0
local nVlrPAAcu  	:= 0
local lOK        	:= .f.     
local cMsg			:= ""
local cCodCri		:= ""
local aRetPA     	:= {}
local cCodEmp    	:= iIf(len(paramixb[19])>0, subStr(paramixb[19,2],atCodEmp[1],atCodEmp[2]), "")
local aDadUsr    	:= iIf(len(paramixb[19])>0, paramixb[19], "")
local cCdProduto 	:= if(len(aDadUsr)>=11,aDadUsr[11],"")
local cVrProduto 	:= if(len(aDadUsr)>=12,aDadUsr[12],"")
local cEspec     	:= paramixb[13]
local nUSPA      	:= 0     
local aVlBloq    	:= paramixb[42]
local cConsBd    	:= paramixb[38]
local nBanda     	:= 0
local lInterc    	:= .f.
local lFoundBB8		:= .f.
local cOpeInt      	:= ""              
local lCobCoPart 	:= paramixb[25]                                                 
local cPadInt    	:= paramixb[29]                                     
local cCodPro    	:= paramixb[10]
local cCodPad    	:= paramixb[9]
local dDatAnalise	:= paramixb[4]                                                        
local nNiveis   	:= 0     
local cModPag    	:= paramixb[15]
local nVlrApr    	:= paramixb[17]                                                 
local cREGGOP    	:= iIf(len(paramixb[19])>0, paramixb[19,63], "")
local cGRUOPE    	:= iIf(len(paramixb[19])>0, paramixb[19,64], "")
local nUSEspec   	:= paramixb[22]
local aRetInt    	:= {}
local aTabs		 	:= {}
local aRetPto		:= {}
local cRegPag 	 	:= paramixb[44]                                                
local cRegCob	 	:= paramixb[45]
local cPorteMed  	:= paramixb[39]
local aRetFunc		:= {}
local nBmb		 	:= 0
local nFor		 	:= 0
local nTab		 	:= 0
local nForNiv 	 	:= 0                   
local nPorte	 	:= 0
local cTipPre    	:= paramixb[18]  
local cCodPla    	:= iIf(len(paramixb[19])>0,paramixb[19][11], "")
local cVersao    	:= iIf(len(paramixb[19])>0,paramixb[19][12], "")
local cRegAte  	 	:= paramixb[30]
local __XaRetTabPre	:= {.f.,{}}
local cFinAte  	 	:= paramixb[47]
local lReembolso 	:= paramixb[36]
local nPos		 	:= 0
local aRdas 	 	:= paramixb[34]
local cTipoUsr   	:= iIf(len(paramixb[19])>0,paramixb[19,8], "")
local cConEmp    	:= iIf(len(paramixb[19])>0,paramixb[19,9], "")
local cVerCon    	:= iIf(len(paramixb[19])>0,paramixb[19,39], "")
local cSubCon    	:= iIf(len(paramixb[19])>0,paramixb[19,41], "")
local cVerSub    	:= iIf(len(paramixb[19])>0,paramixb[19,42], "")   
local aRetAux	 	:= {}
local lZeraTudo  	:= (getNewPar("MV_PLSGUI0","0") == "1")	// Rever este conceito.
local nPorteOri	 	:= nRef
local cNameBS0	 	:= BS0->(retSqlName("BS0"))
local cNameBMC	 	:= BMC->(retSqlName("BMC"))
local aVigAtu		:= {}
local dVigIni	 	:= ctod("")
local dVigFim	 	:= ctod("")
local nDecREF		:= iIf( !lCobCoPart,PLGetDec('BD7_REFTDE'),PLGetDec('BD7_RFTDEC'))
local nDecCOF		:= iIf( !lCobCoPart,PLGetDec('BD7_COEFUT'),PLGetDec('BD7_COEFPF'))
local nDecBAS		:= iIf( !lCobCoPart,PLGetDec('BD7_VLRBPR'),PLGetDec('BD7_VLRBPF'))

default lObsoleto 	:= .f.

if __cCdTbPd <> cCodPad .or. len(__aNiveis) == 0
	__cCdTbPd := cCodPad
	__aNiveis := PLSESPNIV(cCodPad)
endIf	
nNiveis := (__aNiveis[1]+1)
                   
nPos := aScan(aRdas,{ |x| allTrim(x[1]) == allTrim(cCodUnd) }) 

if (nPos > 0) .and. (nPos <= len(aRdas))
	nFatMul := iIf( len(aRdas[nPos])>= 10,iIf(aRdas[nPos,10]<>"0",nFatMul,1) ,nFatMul	)
endIf	

if existBlock("PLSFIATE")
   cFinAte := execBlock("PLSFIATE",.f.,.f.,{cFinAte})
endIf

//Se for porte anestesico com porte de procedimento medico
if ! empty(cPorteMed)
	aRetFunc := PLSRETUSNV(paramixb, .t.,nil,nPorteOri)
else
	
	//Verifica se e intercambio atraves de rotina generica
	aRetInt := PLINTERC(if(!lCobCoPart,"1","2"),cCodRda,cOpeOri,cRegPag,cRegCob)
	lInterc := aRetInt[1]
	cOpeInt := aRetInt[2]
	
	BB8->(dbSetOrder(1))
	lFoundBB8 := SeekBB8E(cCodRDA,cCodInt,cCodLoc)
	
	if cConsBd <> "0"
		nBanda := PLSRTBANDA(cCodInt,cAno,cMes,lCobCoPart,lInterc,cOpeInt,dDatAnalise,nNiveis,__aNiveis,cCodPro,;
							 cModPag,cCodPad,cEspec,cCodUnd,cCdProduto,nVlrApr,if(cREGGOP=="1",cGRUOPE,""),nUSEspec,nil,cFinAte)
	endIf
	
	/*
	tratamento do porte anestesico nos niveis que tratam tabela de preço / valorizacao.
	===> Niveis que permitem parametrização da tabela de valorização.
	
	BS0 - Produto X Und X U.S
	BBI - RDA X local Atend X Especialidade X Planos...
	BMB - Operadora X Tipo de Prestador X U.S
	
	B24 - RDA X Tab Preços Generica
	BC5 - RDA X Tab Precos (Cabecalho)
	B29 - Tabela de preços
	
	B85 - Associacao X Classe X Tabela de Preco
	B12 - Estados X Municipios (Estado)
	B13 - Estados X Municipios (Municipio)
	B30 - RDA X Planos
	*/
	
	aOrdensNiv := { "BBI","BC5","BS9","BS0","BMC","BMB","B24","B30","B13","B12","B85","BCK","B29"}
	
	if existBlock("PLSONVPC")
		aOrdensNiv := execBlock("PLSONVPC",.f.,.f.,{aOrdensNiv,lCobCoPart,cCodRda,cOpeOri,"2"})
	endIf
	
	
	for nForNiv := 1 to len(aOrdensNiv)

		if aOrdensNiv[nForNiv] $ "BBI"

			if !lInterc
				
				BBI->(dbSetOrder(1))
				if BBI->(msSeek(xFilial("BBI")+cCodRda+cCodInt+cCodLoc+cEspec+cCdProduto))
					
					while !BBI->( eof() ) .and. BBI->BBI_CODIGO+BBI->BBI_CODINT+BBI->BBI_CODLOC+BBI->BBI_CODESP+BBI->BBI_CODPRO == cCodRDA+cCodInt+cCodLoc+cEspec+cCdProduto
						
						// Verifica se a parametrização esta ativa e se esta vigente.
						if BBI->BBI_ATIVO <> "0" .and. PLSINTVAL("BBI","BBI_VIGDE","BBI_VIGATE",dDatAnalise)
							
							// Trata amarração com a nova tabela de preço/valorizacao.
							cTabVlr := iIf(!lCobCoPart, BBI->BBI_TABPRE, BBI->BBI_TABREC)

							if !empty(cTabVlr)

								__XaRetTabPre := eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'BBI',cEspec,cCodUnd,lCobCoPart)
								
								if PLSRTPPA(__XaRetTabPre, aOrdensNiv[nForNiv], nPorteOri, @cAlias, @lOK, @nPorte, @nVlrPARea, @nBanda, @aVigAtu, BBI->BBI_VIGDE, BBI->BBI_VIGATE)
									
									exit								
									
								endIf
								
							endIf
							
						endIf
						
					BBI->( dbSkip() )
					endDo
				endIf
			endIf
						
		elseIf aOrdensNiv[nForNiv] $ "BC5"
		
			// Redefine as variaveis de controle
			cTabPre := ""
			lTabEsp := .f.
			
			// Verifica se existe tabela de preço no local de atendimento. Esse codigo se refere a tabela de preço X RDA BC5.
			if  lFoundBB8 .and. ! empty(BB8->BB8_TABPRE)
				cTabPre := BB8->BB8_TABPRE
				lTabEsp := .t.
			endIf
			
			// Verifica se existe tabela de preço especifica para esta RDA.
			BC5->(dbSetOrder(1))
			if BC5->( msSeek(xFilial("BC5")+cCodInt+cCodRda) )
				
				// Processa as vigencias.
				while ! BC5->(eof()) .and. BC5->(BC5_FILIAL+BC5_CODINT+BC5_CODRDA) == xFilial("BC5")+cCodInt+cCodRda
					
					// Testa regra de tabela especifica.
					if ( lTabEsp .and. cTabPre == BC5->BC5_TABPRE ) .or. ( ! lTabEsp )
						
						// Faz a analize da vigencia.
						if PLSINTVAL("BC5","BC5_DATINI","BC5_DATFIM",dDatAnalise)
				
							// Trata amarração com a nova tabela de preço/valorizacao.
							cTabVlr := iIf(!lCobCoPart, BC5->BC5_TABPRE, BC5->BC5_TABREC)

							if !empty(cTabVlr)

								__XaRetTabPre := eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'BC5',cEspec,cCodUnd, lCobCoPart)

								if PLSRTPPA(__XaRetTabPre, aOrdensNiv[nForNiv], nPorteOri, @cAlias, @lOK, @nPorte, @nVlrPARea, @nBanda, @aVigAtu, BC5->BC5_DATINI, BC5->BC5_DATFIM)
									
									exit								
									
								endIf

							endIf
							
						endIf
						
					endIf
					
				BC5->( dbSkip() )
				endDo
				
			endIf
			
		elseIf aOrdensNiv[nForNiv] $ "BMC" .and. !lCobCoPart
		
			if ! lOk .and. nfor <= nNiveis
				
				cSQL := "SELECT BMC_NIVEL,BMC_VALUS, BMC_VALUSA, BMC_DATDE, BMC_VLRPAG, BMC_TABPRE, "
				cSQL += "       BMC_VIGDE, BMC_VIGATE, BMC_VLUSRE, BMC_VLRPGA, BMC_BANDA "
				cSQL += " FROM " + cNameBMC + " WHERE "
				
				cSQL += "BMC_FILIAL = '"+xFilial("BMC")+"' AND "
				cSQL += "BMC_CODINT = '"+cCodInt+"' AND "
				cSQL += "BMC_TIPPRE = '"+cTipPre+"' AND "
				cSQL += "BMC_CODPAD = '" + cCodPad + "' AND "
				
				cSQL += PLREQNI("BMC", "BMC_CODPSA", __aNiveis[2], allTrim(cCodPro))
				
				cSQL += "( '" + dtos(dDatAnalise) + "' >= BMC_VIGDE  OR BMC_VIGDE = '' ) AND "
				cSQL += "( '" + dtos(dDatAnalise) + "' <= BMC_VIGATE OR BMC_VIGATE = '' ) AND "
				
				cSQL +=  cNameBMC + ".D_E_L_E_T_ = ' ' "
				
				dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
					
				if ! PLSAUTPDIR->(eof())

					plsTField("PLSAUTPDIR",.f.,{ "BMC_VIGDE","BMC_VIGATE" } )

					//Se a vigencia estiver dentro do limite parametrizado...			   
					if PLSINTVAL("PLSAUTPDIR","BMC_VIGDE","BMC_VIGATE",dDatAnalise)

						//Se o campo APOS DATA não tiver preenchido vou pegar os valores 	  
						//padroes, ao contrario verifico a data do campo com a data base da    
						//analise                                                              
						// Tratamento da nova amarração com a tabela de preço/valorização.
						if !empty(PLSAUTPDIR->BMC_TABPRE)
							
							__XaRetTabPre := eval(__XbRetTabPre, BMC->BMC_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'BMC',cEspec,cCodUnd,lCobCoPart)
							
							PLSRTPPA(__XaRetTabPre, aOrdensNiv[nForNiv], nPorteOri, @cAlias, @lOK, @nPorte, @nVlrPARea, @nBanda, @aVigAtu, PLSAUTPDIR->BMC_VIGDE, PLSAUTPDIR->BMC_VIGATE)
							
						endIf
						
					endIf
					
				endIf
				
				PLSAUTPDIR->(dbCloseArea())
			endIf

		elseIf aOrdensNiv[nForNiv] $ "BMB" .and. ! lCobCoPart
		
			for nBmb := 1 to 2
				// Primeiro tenta achar parametrização para o tipo de prestador corrente.
				// Se não achar, tenta achar parametrização generica.
				if nBmb == 1
					cAuxTipPre := cTipPre
				else
					cAuxTipPre := space(TamSX3("BMB_TIPPRE")[1])
				endIf
				
				if BMB->(msSeek(xFilial("BMB")+cCodInt+cAuxTipPre))
				
					while !BMB->( eof() ) .and. BMB->BMB_CODINT + BMB->BMB_TIPPRE == cCodInt+cAuxTipPre
						
						// Faz a analize da vigencia.
						if PLSINTVAL("BMB","BMB_VIGDE","BMB_VIGATE",dDatAnalise)
						
							if ! empty(BMB->BMB_TABPRE)
							
								__XaRetTabPre := eval(__XbRetTabPre,BMB->BMB_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'BMB',cEspec,cCodUnd, lCobCoPart)
							
								if PLSRTPPA(__XaRetTabPre, aOrdensNiv[nForNiv], nPorteOri, @cAlias, @lOK, @nPorte, @nVlrPARea, @nBanda, @aVigAtu, BMB->BMB_VIGDE, BMB->BMB_VIGATE)
									
									exit
									
								endIf	

							endIf
							
						endIf
						
					BMB->( dbSkip() )
					endDo
					
				endIf
				
				if lOk
					exit
				endIf
																			
			next
			
		elseIf aOrdensNiv[nForNiv] $ "BS0"
			
			cSQL := "SELECT R_E_C_N_O_ REC FROM " + cNameBS0 + " WHERE "
			cSQL += "BS0_FILIAL = '" + xFilial("BS0") + "' AND "
			cSQL += "BS0_CODPRO = '" + cCodInt+cCdProduto + "' AND "
			cSQL += "BS0_CODPAD = '" + cCodPad + "' AND "
			cSQL += "BS0_CODUNI = '" + cCodUnd + "' AND "
			
			cSQL += PLREQNI("BS0", "BS0_CODPSA", __aNiveis[2], allTrim(cCodPro))

			cSQL += "( '"+dtos(dDatAnalise)+"' >= BS0_VIGDE  OR BS0_VIGDE = '' ) AND "
			cSQL += "( '"+dtos(dDatAnalise)+"' <= BS0_VIGATE OR BS0_VIGATE = '' ) AND "
			
			cSQL +=  cNameBS0 + ".D_E_L_E_T_ = ' ' "
			
			dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
			
			lFlag := .f.
			
			if ! PLSAUTPDIR->(eof())
				
				lFlag := .t.
				BS0->(dbGoTo(PLSAUTPDIR->(REC)))
					
			endIf	
			
			PLSAUTPDIR->(dbCloseArea())
					
			if lFlag
			
				// Trata amarração com a nova tabela de preço/valorizacao.
				cTabVlr := iIf(!lCobCoPart, BS0->BS0_TABPRE, BS0->BS0_TABREC)
				
				if !empty(cTabVlr)

					__XaRetTabPre := eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'BS0',cEspec,cCodUnd, lCobCoPart)

					PLSRTPPA(__XaRetTabPre, aOrdensNiv[nForNiv], nPorteOri, @cAlias, @lOK, @nPorte, @nVlrPARea, @nBanda, @aVigAtu, BS0->BS0_VIGDE, BS0->BS0_VIGATE)

				endIf
				
			endIf
			
			//Tratamento da diferenciacao da us por produto X unidade			   
			lFlag := .f.

			if getNewPar("MV_PLBS0UM","1") == "1"

				cSQL := "SELECT R_E_C_N_O_ REC FROM " + cNameBS0 + " WHERE "
				cSQL += "BS0_FILIAL = '" + xFilial("BS0") + "' AND "
				cSQL += "BS0_CODPRO = '" + cCodInt+cCdProduto + "' AND "
				cSQL += "BS0_CODUNI = '" + cCodUnd + "' AND "
				
				cSQL += "( '"+dtos(dDatAnalise)+"' >= BS0_VIGDE  OR BS0_VIGDE = '' ) AND "
				cSQL += "( '"+dtos(dDatAnalise)+"' <= BS0_VIGATE OR BS0_VIGATE = '' ) AND "
				
				cSQL +=  cNameBS0 + ".D_E_L_E_T_ = ' ' "
				
				dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
				
				lFlag := .f.
				
				if ! PLSAUTPDIR->(eof())
					
					lFlag := .t.
					BS0->(dbGoTo(PLSAUTPDIR->(REC)))
						
				endIf	
				
				PLSAUTPDIR->(dbCloseArea())
				
				if lFlag

					// Trata amarração com a nova tabela de preço/valorizacao.
					cTabVlr := iIf(!lCobCoPart, BS0->BS0_TABPRE, BS0->BS0_TABREC)
					
					if !empty(cTabVlr)

						__XaRetTabPre := eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'BS0',cEspec,cCodUnd, lCobCoPart)

						PLSRTPPA(__XaRetTabPre, aOrdensNiv[nForNiv], nPorteOri, @cAlias, @lOK, @nPorte, @nVlrPARea, @nBanda, @aVigAtu, BS0->BS0_VIGDE, BS0->BS0_VIGATE)

					endIf
					
				endIf
				
			endIf
			
		elseIf aOrdensNiv[nForNiv] $ "B12" .and. !lCobCoPart

			if lFoundBB8

				B12->(dbSetOrder(1))
				
				if B12->(msSeek(xFilial("B12")+cCodInt+BB8->BB8_EST))
		
					while !B12->( eof() ) .and. B12->(B12_FILIAL+B12_CODINT+B12_CODEST) == xFilial("B12")+cCodInt+BB8->BB8_EST
						
						if PLSINTVAL("B12","B12_VIGDE","B12_VIGATE",dDatAnalise)														
							
							// Trata amarração com a nova tabela de preço.
							if ! empty(B12->B12_TABPRE)
						
								__XaRetTabPre := eval(__XbRetTabPre, B12->B12_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'B12',cEspec,cCodUnd, lCobCoPart)
									
								if PLSRTPPA(__XaRetTabPre, aOrdensNiv[nForNiv], nPorteOri, @cAlias, @lOK, @nPorte, @nVlrPARea, @nBanda, @aVigAtu, B12->B12_VIGDE, B12->B12_VIGATE)
								
									exit
								
								endIf	

							endIf
							
						endIf
						
					B12->( dbSkip() )
					endDo
					
				endIf
				
			endIf
			
		elseIf aOrdensNiv[nForNiv] $ "B13" .and. !lCobCoPart
			
			if lFoundBB8
					
				// Depois localiza o municipio com vigencia ativa.
				B13->(dbSetOrder(1)) //B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN+B13_CODTAB+B13_SEQUEN
				
				if B13->(msSeek(xFilial("B13")+cCodInt+BB8->(BB8_EST+BB8_CODMUN)))
				
					while !B13->( eof() ) .and. B13->(B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN) == xFilial("B13")+cCodInt+BB8->(BB8_EST+BB8_CODMUN)
												
						if PLSINTVAL("B13","B13_VIGDE","B13_VIGATE",dDatAnalise)																
							
							// Trata amarração com a nova tabela de preço.
							if ! empty(B13->B13_TABPRE)
							
								__XaRetTabPre := eval(__XbRetTabPre, B13->B13_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'B13',cEspec,cCodUnd, lCobCoPart)
								
								if PLSRTPPA(__XaRetTabPre, aOrdensNiv[nForNiv], nPorteOri, @cAlias, @lOK, @nPorte, @nVlrPARea, @nBanda, @aVigAtu, B13->B13_VIGDE, B13->B13_VIGATE)
								
									exit
								
								endIf	

							endIf
							
						endIf

	                B13->( dbSkip() )
	     			endDo
	     			
	     		endIf
	     		
			endIf

		elseIf aOrdensNiv[nForNiv] $ "B30"

			if B30->(msSeek(xFilial("B30")+cCodRda+cCodInt+cCodPla+cVersao))

				while !B30->( eof() ) .and. B30->B30_CODIGO+B30->B30_CODINT+B30->B30_CODPRO+B30->B30_VERSAO == cCodRda+cCodInt+cCodPla+cVersao
					
					// Verifica se a parametrização esta ativa e se esta vigente.
					if B30->B30_ATIVO <> "0" .and. PLSINTVAL("B30","B30_VIGDE","B30_VIGATE",dDatAnalise)
						
						// Trata amarração com a nova tabela de preço/valorizacao.
						cTabVlr := iIf(!lCobCoPart, B30->B30_TABPRE, B30->B30_TABREC)
						
						if !empty(cTabVlr)

							__XaRetTabPre := eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'B30',cEspec,cCodUnd, lCobCoPart)

							if PLSRTPPA(__XaRetTabPre, aOrdensNiv[nForNiv], nPorteOri, @cAlias, @lOK, @nPorte, @nVlrPARea, @nBanda, @aVigAtu, B30->B30_VIGDE, B30->B30_VIGATE)
									
								exit
									
							endIf	
							
						endIf
						
					endIf
					
				B30->( dbSkip() )
				endDo
				
			endIf
			     
		elseIf aOrdensNiv[nForNiv] $ "B29" .and. !lCobCoPart
			
			// Obtem as tabelas de preço disponiveis para este prestador na tabela B29 - Somente as que estiveram com vigencia em aberto.
			B29->(dbSetOrder(1))
			if B29->(msSeek(xFilial("B29")+cCodRDA+cCodInt))
			
				while !B29->( eof() ) .and. B29->B29_CODIGO+B29->B29_CODINT == cCodRDA+cCodInt
			
					// Faz a analize da vigencia.
					if PLSINTVAL("B29","B29_VIGINI","B29_VIGFIN",dDatAnalise)
			
						// Trata amarração com a nova tabela de preço/valorização.
						if !empty(B29->B29_TABPRE)
						
							__XaRetTabPre := eval(__XbRetTabPre,B29->B29_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'B29',cEspec,cCodUnd, lCobCoPart)
						
							if PLSRTPPA(__XaRetTabPre, aOrdensNiv[nForNiv], nPorteOri, @cAlias, @lOK, @nPorte, @nVlrPARea, @nBanda, @aVigAtu, B29->B29_VIGINI, B29->B29_VIGFIN)
									
								exit
									
							endIf	

						endIf
						
					endIf
					
				B29->( dbSkip() )
				endDo
				
			endIf			                             
			
		elseIf aOrdensNiv[nForNiv] $ "B24" .and. !lCobCoPart
			
			// Obtem as tabelas de preço disponiveis para este prestador na tabela B24 - Somente as que estiveram com vigencia em aberto.
			aTabs := aClone(SeekB24(cCodRDA,cCodInt,cCodLoc,dDatAnalise))
			
			// Processa todas as tabelas de preço do prestador.
			for nTab := 1 to len(aTabs)
			
				// Trata amarração com a nova tabela de preço/valorização.
				if ! empty(aTabs[nTab])
			
					__XaRetTabPre := eval(__XbRetTabPre,aTabs[nTab],cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'B24',cEspec,cCodUnd, lCobCoPart)
			
					if PLSRTPPA(__XaRetTabPre, aOrdensNiv[nForNiv], nPorteOri, @cAlias, @lOK, @nPorte, @nVlrPARea, @nBanda, @aVigAtu, B24->B24_VIGINI, B24->B24_VIGFIN)
									
						exit
									
					endIf	

				endIf
				
			next
			
		elseIf aOrdensNiv[nForNiv] $ "B85" .and. !lCobCoPart
			
			//Verifico no nivel de local de RDA x Associacao.						
			
			B62->(dbSetOrder(1))
			if B62->(msSeek(xFilial("B62")+cCodRDA+cCodInt))
				
				while !B62->( eof() ) .and. B62->B62_CODIGO+B62->B62_CODINT == cCodRDA+cCodInt
					
					// Faz a analize da vigencia.
					if PLSINTVAL("B62","B62_DTVGIN","B62_DTVGF",dDatAnalise)
						
						B85->( dbSetOrder(01) )
						
						if B85->( msSeek(xFilial("B85")+B62->B62_ASSCLA) )
							
							while !B85->( eof() ) .and. B85->(B85_CODASS+B85_CLASSE) == B62->B62_ASSCLA
							
								if PLSINTVAL("B85","B85_VIGINI","B85_VIGFIN",dDatAnalise)

									if !empty(B85->B85_TABPRE)

										__XaRetTabPre := eval(__XbRetTabPre, B85->B85_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'B85',cEspec,cCodUnd, lCobCoPart)

										if PLSRTPPA(__XaRetTabPre, aOrdensNiv[nForNiv], nPorteOri, @cAlias, @lOK, @nPorte, @nVlrPARea, @nBanda, @aVigAtu, B85->B85_VIGINI, B85->B85_VIGFIN)
									
											exit	
									
										endIf	

									endIf
									
								endIf

							B85->( dbSkip() )
							endDo
							
						endIf
						
					endIf
					
					if lOk
						exit
					endIf
					
				B62->( dbSkip() )
				endDo
				
			endIf                                                                         
			
		elseIf aOrdensNiv[nForNiv] $ "BCK"
			
			//BCK - RDA X local Atend X U.S por Unidade       
			BCK->(dbSetOrder(1))                               
			if BCK->(msSeek(xFilial("BCK")+cCodRda+cCodInt+cCodLoc+cCodUnd))
			
			 	while !BCK->(eof())
	      	
	      	   		if empty(BCK->BCK_VIGFIN) .or. BCK->BCK_VIGFIN >= dDataBase
						
						lOk       := .t.
						nVlrPA    := BCK->BCK_US
						cAlias    := "BCK"
						aVigAtu	  := { cAlias, BCK->BCK_VIGINI, BCK->BCK_VIGFIN }
						 
						exit
						
					endIf
						
      			BCK->(dbSkip())                                   	 
  		 		endDo
  		 		    
			endIf
			
		elseIf aOrdensNiv[nForNiv] $ "BS9"

			if ( ! lReembolso )
			
				if cTipoUsr == "2"
			
					cSql := "SELECT BS9_VIGDE,BS9_VIGATE,BS9_TABPRE FROM "+retSqlName("BS9")+" WHERE BS9_FILIAL = '"+xFilial("BS9")+"' "
					cSql += "AND BS9_SUBCON = '"+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+"' "
					cSql += "AND BS9_CODUNI = '"+cCodUnd+"' "
					cSql += "AND D_E_L_E_T_ = ' ' "
					
					dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"TRBBS9",.f.,.t.)
					
					if ! TRBBS9->(eof())
						plsTField("TRBBS9",.f.,{ "BS9_VIGDE","BS9_VIGATE" } )
					endIf
				
					while !TRBBS9->( eof() )
						
						//Se a vigencia estiver dentro do limite parametrizado...			   
						
						if PLSINTVAL("TRBBS9","BS9_VIGDE","BS9_VIGATE",dDatAnalise)				
						
							if !lCobCoPart .and. ! empty(TRBBS9->BS9_TABPRE)
						
								__XaRetTabPre := eval(__XbRetTabPre, TRBBS9->BS9_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nPorteOri,'BS9',cEspec,cCodUnd, lCobCoPart)
								
								if PLSRTPPA(__XaRetTabPre, aOrdensNiv[nForNiv], nPorteOri, @cAlias, @lOK, @nPorte, @nVlrPARea, @nBanda, @aVigAtu, TRBBS9->BS9_VIGDE, TRBBS9->BS9_VIGATE)
									
									exit	
									
								endIf	

							endIf
							
						endIf
						
					TRBBS9->( dbSkip() )
					endDo
					
					TRBBS9->( dbCloseArea() )
				endIf
				
			endIf
						
		endIf
		
		if lOk
			exit
		endIf
		
	next
	
	//BKF - Porte Anestesico...                       
	if ! lOK
	
		// Se estiver tudo certo e o porte tenha sido diferenciado na tabela de preço, o sistema ira considera-lo.
		if nPorte > 0
	
			nRef := nPorte
			
		// Nao encontrou o porte nos niveis de tabela de preço.
		elseIf nPorte == 0	.and. !lCobCoPart	
			
			// Nao eh pra valorizar nada.
			if lZeraTudo						
				nRef := 0
			endIf
			
		endIf
		
		cSQL := "SELECT BKF_COEFIC, BKF_VLRREA, BKF_VIGINI, BKF_VIGFIN "
		cSQL += "  FROM " + retSqlName("BKF")+" WHERE "
		cSQL += "  BKF_FILIAL = '" + xFilial("BKF") + "' AND "
		cSQL += "  BKF_CODINT = '" + cCodInt + "' AND "
		cSQL += "  BKF_CODTAB = '" + cCodTab + "' AND "
		
		if ValType(BKF->BKF_SEQPOR) == "C"
			cSQL += "BKF_SEQPOR = '" + strZero(nRef,1) + "' AND "
		else
			cSQL += "BKF_SEQPOR = " + str(nRef,13,4) + " AND "
		endIf
		cSQL += "D_E_L_E_T_ = ' ' "
		
		dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLstrbPA",.f.,.t.)
					
		if PLstrbPA->(eof())
			lOK := .f.
		else
			
			plsTField("PLstrbPA",.f.,{ "BKF_VIGINI","BKF_VIGFIN" } )

			while !PLstrbPA->(eof())

				if PLSINTVAL("PLstrbPA",'BKF_VIGINI','BKF_VIGFIN',dDatAnalise)
					
					lOk       := .t.
					cAlias	  := 'BKF'
					nVlrPA    := PLstrbPA->BKF_COEFIC
					nVlrPARea := PLstrbPA->BKF_VLRREA  
					aVigAtu	  := { cAlias, PLstrbPA->BKF_VIGINI, PLstrbPA->BKF_VIGFIN }
					
					exit
					
				endIf
		
			PLstrbPA->( dbSkip() )
			endDo

		endIf
		
		PLstrbPA->(dbCloseArea())
		
	else
		
		if lZeraTudo 
		
			lOk       := .f.
			nVlrPA    := 0
			nVlrPARea := 0
			aVigAtu	  := { cAlias, dVigIni, dVigFim}
			
		endIf
				
	endIf
	
	//Testa se achou valores parametrizados...             
	if ! lOK
	
		PLSPOSGLO(PLSINTPAD(),__aCdCri036[1],__aCdCri036[2])
	
		cCodCri := __aCdCri036[1]
		cMsg    := cCodCri + " - " + PLSBCTDESC()
		
	else
		
		//Realiza o calculo...                            
		lOk := .t.

		if nVlrPARea == 0
		
			if cConsFt == "1"
				nUSPA 		:= PLSRETPA(cCodInt,cAno,cMes,aRet,cCodEmp,cCodRDA,cCodLoc,cCdProduto,cVrProduto,cEspec,aVlBloq,paramixb)
				nVlrPAAcu 	:= ( ( nVlrPA * nUSPA ) * nFatMul )
			else
				nUSPA 		:= PLSRETPA(cCodInt,cAno,cMes,aRet,cCodEmp,cCodRDA,cCodLoc,cCdProduto,cVrProduto,cEspec,aVlBloq,paramixb)
				nVlrPAAcu 	:= ( nVlrPA * nUSPA )
			endIf
			
			if cConsBd == "1" .and. nBanda > 0 .and. ! empty(cPorteMed)
				nVlrPAAcu := ( nVlrPAAcu * nBanda ) / 100
			endIf
			
			aadd(aRetPA,{ round(nVlrPA, nDecREF ), cAlias, nUSPA, round(nVlrPAAcu, nDecBAS ) * nQtd, 0,nFatMul,"Vlr.PA",0,nBanda,cConsBd,'0'})
			
		else
		
			if cConsFt == "1"
				nVlrPAAcu := (nVlrPARea * nFatMul)
			else
				nVlrPAAcu := nVlrPARea
			endIf
			
			if cConsBd == "1" .and. nBanda > 0
				nVlrPAAcu := (nVlrPAAcu * nBanda) / 100
			endIf

			if empty(cAlias) .and. nVlrPAAcu > 0
				cAlias    := "BKF"
			endIf
						
			aadd(aRetPA,{ round(nVlrPARea, nDecREF ), cAlias, round(nRef, nDecCOF ), round(nVlrPAAcu, nDecBAS ) * nQtd, 0,nFatMul,"Vlr.PA",0,nBanda,cConsBd,'0'})
			
		endIf
	endIf
	
	if lOK .and. len(aRetPA) > 0 .and. existBlock("PLSVLRPA")
		
		aRetPto := execBlock("PLSVLRPA",.f.,.f.,{aRetPA[1,4],nBanda,cConsBd,cAno,cMes,lCobCoPart,dDatAnalise,cCodPro,cCodPad,cEspec,;
												cCodUnd,cCdProduto,cCodRDA,cCodLoc,cCodTab,cCodInt,nRef,aRetPA,cOpeOri,cConsFt,cCodInt,;
												aRet,cCodEmp,cVrProduto,aVlBloq,nFatMul,nQtd,lOK,cAlias,cMsg})
		
		if aRetPto[1]
		
			//aqui eu soh mudo o valor base
			aRetPA[1,4] := aRetPto[2]
		
			if len(aRetPto) >= 3 .and. valtype(aRetPto[3]) == 'A'
		
				lOK	   := aRetPto[3][1]
				
				if lOK
					cCodCri := ""
				endIf
				
				cAlias := aRetPto[3][2]
				cMsg   := aRetPto[3][3]
				aRetPA := aClone(aRetPto[3,4])
			endIf
			
		endIf
		
	endIf
	
	if existBlock("PLCVLRPA") 
		
		if len(aRetPA) == 0
			pParam1 := 0
			pParam2 := {}			
		else
			pParam1 := aRetPA[1,4]
			pParam2 := aRetPA		
		endIf
		
		aRetPto := execBlock("PLCVLRPA",.f.,.f.,{	pParam1,nBanda,cConsBd,cAno,cMes,lCobCoPart,dDatAnalise,cCodPro,cCodPad,cEspec,;
													cCodUnd,cCdProduto,cCodRDA,cCodLoc,cCodTab,cCodInt,nRef,pParam2,cOpeOri,cConsFt,cCodInt,;
													aRet,cCodEmp,cVrProduto,aVlBloq,nFatMul,nQtd,lOK,cAlias,cMsg})
		
		if aRetPto[1]
			
			//aqui eu soh mudo o valor base
			aRetPA[1,4] := aRetPto[2]
			
			if len(aRetPto) >= 3 .and. valtype(aRetPto[3]) == 'A'
				
				lOK	:= aRetPto[3][1]
				
				if lOK
					cCodCri := ""
				endIf
				
				cAlias := aRetPto[3][2]
				cMsg   := aRetPto[3][3]
				aRetPA := aClone(aRetPto[3,4])
				
			endIf
						
		endIf
				
	endIf

	aRetFunc := { lOK, cMsg, cCodCri, aRetPA, aVigAtu }
	
endIf   

return(aRetFunc)

/*/{Protheus.doc} PLSRETVFIL
Retorna o valor do filme 

@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSRETVFIL(paramixb,lObsoleto)
local nQtd       := paramixb[1]
local cCodInt    := paramixb[6]
local dDatAnalise:= paramixb[4]   
local nRef       := paramixb[2]
local cCodEmp    := iIf(len(paramixb[19])>0, subStr(paramixb[19,2],atCodEmp[1],atCodEmp[2]), "")
local cConEmp    := iIf(len(paramixb[19])>0, paramixb[19,9], "")
local cVerCon    := iIf(len(paramixb[19])>0, paramixb[19,39], "")
local cSubCon    := iIf(len(paramixb[19])>0, paramixb[19,41], "")
local cVerSub    := iIf(len(paramixb[19])>0, paramixb[19,42], "")
local nFatMul    := paramixb[20]
local cConsFt    := paramixb[21]
local cTipoUsr   := iIf(len(paramixb[19])>0, paramixb[19,8], "")
local lCobCoPart := paramixb[25]   
local cCodRDA    := paramixb[5]
local cCodLoc    := subStr(paramixb[7],1,3)                  
local cCodPla    := iIf(len(paramixb[19])>0, paramixb[19,11], "")
local cCodUnd    := paramixb[35]
local cCodPad    := paramixb[9]
local cCodPro    := paramixb[10]
local cEspec     := paramixb[13]
local cVersao    := iIf(len(paramixb[19])>0, paramixb[19][12], "")
local cSQL 
local lOK        := .f.
local nVlrFil    := 0
local cCodCri
local cMsg                                     
local cAlias
local aRetFil    := {}
local nDesconto  := 0
local nAcrescimo := 0
local nForBE9    := 1
local nForBC0
local cChave                                      
local cCodAux    := ""
local nNiveis    := 0                                        
local lFound 	 := .f.
local nVlrFilCalc:= 0
local aRetInt    := {}
local lInterc    := .f.
local cOpeInt    := ""
local cREGGOP    := iIf(len(paramixb[19])>0, paramixb[19,63], "")
local cGRUOPE    := iIf(len(paramixb[19])>0, paramixb[19,64], "")
local cOpeOri	 := iIf(len(paramixb[19])>0, paramixb[19,45], "")
local cModPag	 := paramixb[15]
local cCdProduto := iIf(len(paramixb[19])>0, paramixb[19,11], "")
local nVlrApr	 := paramixb[17]
local nUSEspec	 := paramixb[22]
local cRegPag	 := paramixb[44]                                             
local cRegCob	 := paramixb[45]                                             
local cRegAte	 := paramixb[30]                                             
local cSeqRel	 := ""
local cTabVlr 	 := ""
local cCodTab    := paramixb[8]
local cConsBd    := paramixb[38]  
local cTipPre    := paramixb[18]  
local cTabPre 	 := ""
local lTabEsp 	 := .f.
local lFoundBB8	 := .f.
local nBmb 		 := 0
local cAuxTipPre := ""
local nfor 		 := 0
local nForNiv 	 := 0
local aOrdensNiv := {}
local nBanda	 := 0
local nTab		 := 0
local aTabs		 := 0
local __XaRetTabPre	:= {.f.,{}}
local lFoundTab  := .f.         
local cFinAte  	 := paramixb[47]
local lReembolso := paramixb[36]
local cMes       := paramixb[11]
local cAno       := paramixb[12]
local lZeraTudo  := (getNewPar("MV_PLSGUI0","0") == "1")	// Rever este conceito.
local cNameBS0	 := BS0->(retSqlName("BS0"))
local cNameBC0	 := BC0->(retSqlName("BC0"))
local cNameBE9	 := BE9->(retSqlName("BE9"))
local cNameBMC	 := BMC->(retSqlName("BMC"))
local aVigAtu	 := {}
local dVigIni	 := ctod("")
local dVigFim	 := ctod("")
local nDecREF	 := iIf( !lCobCoPart,PLGetDec('BD7_REFTDE'),PLGetDec('BD7_RFTDEC'))
local nDecCOF	 := iIf( !lCobCoPart,PLGetDec('BD7_COEFUT'),PLGetDec('BD7_COEFPF'))
local nDecBAS	 := iIf( !lCobCoPart,PLGetDec('BD7_VLRBPR'),PLGetDec('BD7_VLRBPF'))

default lObsoleto := .f.

if __cCdTbPd <> cCodPad .or. len(__aNiveis) == 0
	__cCdTbPd := cCodPad
	__aNiveis := PLSESPNIV(cCodPad)
endIf	
nNiveis := (__aNiveis[1]+1)

if existBlock("PLSFIATE")
   cFinAte := execBlock("PLSFIATE",.f.,.f.,{cFinAte})
endIf

//procura por desconto na rda x local x especialidade x plano x procedimento

cSQL := " SELECT R_E_C_N_O_ REC "
cSQL += "   FROM " + cNameBE9 + " WHERE "
cSQL += " BE9_FILIAL = '" + xFilial("BE9") + "' AND "
cSQL += " BE9_CODIGO = '" + cCodRDA + "' AND "
cSQL += " BE9_CODINT = '" + cCodInt + "' AND "
cSQL += " BE9_CODLOC = '" + cCodLoc + "' AND "
cSQL += " BE9_CODESP = '" + cEspec  + "' AND "
cSQL += " BE9_CODPLA = '" + cCodPla + "' AND "
cSQL += " BE9_CODPAD = '" + cCodPad + "' AND "

cSQL += PLREQNI("BE9", "BE9_CODPRO", __aNiveis[2], allTrim(cCodPro))

cSQL += " ( '" + dtos(dDatAnalise) + "' >= BE9_VIGDE  OR BE9_VIGDE  = '' ) AND "
cSQL += " ( '" + dtos(dDatAnalise) + "' <= BE9_VIGATE OR BE9_VIGATE = '' ) AND "
cSQL += " D_E_L_E_T_ = ' ' "

dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)

if ! PLSAUTPDIR->(eof()) 
	lFound 	:= .t.
	BE9->(dbGoTo(PLSAUTPDIR->(REC)))
else

	if existBlock("PLSBE9SK")
		
		if execBlock("PLSBE9SK",.f.,.f.,{cCodRda,cCodInt,cCodLoc,cEspec,cCodPla,cCodPad,cCodAux,nForBE9})
			lFound := .t.
		endIf
		
	endIf
	
endIf

PLSAUTPDIR->(dbCloseArea())

if lFound .and. BE9->BE9_PERDES > 0
   nDesconto := BE9->BE9_PERDES            
endIf                               
          
if existBlock("PLBE9FIL")
	aBE9Fil    := execBlock("PLBE9FIL",.f.,.f.,{cCodRda,cCodInt,cCodLoc,cEspec,cCodPla,cCodPad,cCodPro,nDesconto,nAcrescimo})
	nDesconto  := aBE9Fil[1]
	nAcrescimo := aBE9Fil[2]
endIf                

//procura por desconto/acrescimo na rda x local x especialidade x procedimento...												
//Tratamento Grupo,Subitem,Item...								

lFound := .f.

cSQL := "SELECT R_E_C_N_O_ REC FROM " + cNameBC0 + " WHERE "
cSQL += "BC0_FILIAL = '" + xFilial("BC0") + "' AND "
cSQL += "BC0_CODIGO = '" + cCodRDA + "' AND "
cSQL += "BC0_CODINT = '" + cCodInt + "' AND "
cSQL += "BC0_CODLOC = '" + cCodLoc + "' AND "
cSQL += "BC0_CODESP = '" + cEspec + "' AND "
cSQL += "BC0_CODPAD = '" + cCodPad + "' AND "

cSQL += PLREQNI("BC0", "BC0_CODOPC", __aNiveis[2], allTrim(cCodPro))
 
cSQL += "( '" + dtos(dDatAnalise) + "' >= BC0_VIGDE  OR BC0_VIGDE  = '' ) AND "
cSQL += "( '" + dtos(dDatAnalise) + "' <= BC0_VIGATE OR BC0_VIGATE = '' ) AND "
cSQL += "( BC0_DATBLO = ''  OR BC0_DATBLO > '" + dtos(dDatAnalise) + "' ) AND "

cSQL += "D_E_L_E_T_ = '' "

dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)

if ! PLSAUTPDIR->(eof())

	lFound := .t.
	BC0->(dbGoTo(PLSAUTPDIR->(REC)))
	
endIf

PLSAUTPDIR->(dbCloseArea())

if lFound .and. BC0->BC0_PERDES > 0 .and. nDesconto == 0
   nDesconto := BC0->BC0_PERDES            
endIf

if lFound .and. BC0->BC0_PERACR > 0 .and. nAcrescimo == 0
   nAcrescimo := BC0->BC0_PERACR
endIf

if existBlock("PLBC0FIL")
	aBC0Fil    := execBlock("PLBC0FIL",.f.,.f.,{cCodRda,cCodInt,cCodLoc,cEspec,cCodPla,cCodPad,cCodPro,nDesconto,nAcrescimo})
	nDesconto  := aBC0Fil[1]
	nAcrescimo := aBC0Fil[2]
endIf                

/* 
01 - Grupo de Operadora  (BGH)
02 - Subcontrato x filme (BG6)
03 - RDA X local X Filme (BPI)
04 - Produto X Filme (BF5)
05 - Filme (BP8)

tratamento do filme nos niveis que tratam tabela de preço / valorizacao.
===> Niveis que permitem parametrização da tabela de valorização.

BS0 - Produto X Und X U.S                        
BBI - RDA X local Atend X Especialidade X Planos...
BMB - Operadora X Tipo de Prestador X U.S

B24 - RDA X Tab Preços Generica			
BC5 - RDA X Tab Precos (Cabecalho)      

B85 - Associacao X Classe X Tabela de Preco
B12 - Estados X Municipios (Estado)		
B13 - Estados X Municipios (Municipio)	
B30 - RDA X Planos						
*/

lFoundTab := .f.

// Tripla proteção.
if !lOk .and. nVlrFil == 0 .and. nVlrFilCalc == 0 

	aRetInt := PLINTERC(if(!lCobCoPart,"1","2"),cCodRda,cOpeOri,cRegPag,cRegCob)
	lInterc := aRetInt[1]
	cOpeInt := aRetInt[2]

	BB8->(dbSetOrder(1))
	lFoundBB8 := SeekBB8E(cCodRDA,cCodInt,cCodLoc)

	//Para intercambio adiciona o Alias BGH
	if lInterc			
		aOrdensNiv := {"BGH","BHG","BG6","BPI","BF5","BBI","BC5","BS9","BS0","BMC","BMB","B24","B30","B13","B12","B85","B29"}
	else	
		aOrdensNiv := {"BHG","BG6","BPI","BF5","BBI","BC5","BS9","BS0","BMC","BMB","B24","B30","B13","B12","B85","B29"}
	endIf	
	
	if existBlock("PLSONVPC")
		aOrdensNiv := execBlock("PLSONVPC",.f.,.f.,{aOrdensNiv,lCobCoPart,cCodRda,cOpeOri,"2"})
	endIf

	for nForNiv := 1 to len(aOrdensNiv)
                                         
		if aOrdensNiv[nForNiv] $ "BGH"
			
			//[00] Grupo de Operadora  (BGH)				    
			if lInterc .or. cRegGop == "1"		

				aRetFun := PLSGRUOPE("2",cOpeInt,dDatAnalise,nNiveis,__aNiveis,cCodPro,cModPag,cCodPad,cEspec,cCodUnd,cCdProduto,nVlrApr,if(cREGGOP=="1",cGRUOPE,""),nUSEspec,nil,cFinate)
	
				cSeqRel := iIf( len(aRetFun)>13 , aRetFun[14] , "" )
	
				if len(aRetFun) >= 13 .and. aRetFun[13] > 0
		
					cAlias  := "BGH"
					lOk 	:= .t.
					nVlrFil := aRetFun[13]
				
					if nDesconto > 0
						nVlrFil := nVlrFil - ( ( nVlrFil * nDesconto ) / 100 )
					endIf
		
					if nAcrescimo > 0
						nVlrFil := nVlrFil + ( ( nVlrFil * nAcrescimo ) / 100 )
					endIf
					
					nVlrFilCalc := iIf( cConsFt == "1", round( (nVlrFil * nRef) * nFatMul, nDecBAS ) * nQtd, round( (nVlrFil * nRef), nDecBAS ) * nQtd )
					
				endIf
				
			endIf

		elseIf aOrdensNiv[nForNiv] $ "BG6" .and. cTipoUsr == "2"

			BG6->(dbSetOrder(1))
			if BG6->(msSeek(xFilial("BG6")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub))
		
				while ! BG6->( eof() ) .and. BG6->(BG6_FILIAL+BG6_CODINT+BG6_CODEMP+BG6_NUMCON+BG6_VERCON+BG6_SUBCON+BG6_VERSUB) == xFilial("BG6")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub
			
		            if PLSINTVAL("BG6","BG6_DATINI","BG6_DATFIN",dDatAnalise)
				
						cSeqRel := BG6->BG6_SEQREL
				
						if !lCobCoPart
							nVlrFil := BG6->BG6_VALFIL
						else
							nVlrFil := BG6->BG6_VLRREC
						endIf
				
						if nDesconto > 0
							nVlrFil := nVlrFil - ( ( nVlrFil * nDesconto ) / 100)
						endIf
				
						if nAcrescimo > 0
							nVlrFil := nVlrFil + ( ( nVlrFil * nAcrescimo) / 100)
						endIf
				
						if nVlrFil <> 0
							lOK 		:= .t.
							cAlias      := "BG6"
							nVlrFilCalc := iIf( cConsFt == "1", round( (nVlrFil * nRef) * nFatMul, nDecBAS ) * nQtd, round( (nVlrFil * nRef), nDecBAS ) * nQtd )
					        
							exit
						endIf
						
					endIf
			
				BG6->( dbSkip() )
				endDo
				
			endIf
	
		elseIf aOrdensNiv[nForNiv] $ "BPI"
		
			BPI->(dbSetOrder(1))
		   	if BPI->(msSeek(xFilial("BPI")+cCodRda+cCodInt+cCodLoc))
   
	      		while ! BPI->( eof() ) .and. BPI->(BPI_FILIAL+BPI_CODIGO+BPI_CODINT+BPI_CODLOC) == xFilial("BPI")+cCodRda+cCodInt+cCodLoc
    	  
        		    if PLSINTVAL("BPI","BPI_VIGDE","BPI_VIGATE",dDatAnalise)
               
					 	cSeqRel := BPI->BPI_SEQREL
	    		       	nVlrFil := BPI->BPI_VLRFIL
	
		               	if nDesconto > 0
	    		          	nVlrFil := nVlrFil - ( ( nVlrFil * nDesconto ) / 100 )
		               	endIf   
	
	    		       	if nAcrescimo > 0
	            		  	nVlrFil := nVlrFil + ( ( nVlrFil * nAcrescimo ) / 100 )
		               	endIf   
	
						if nVlrFil <> 0
							lOK 		:= .t.
			   				cAlias  	:= "BPI"
							nVlrFilCalc := iIf( cConsFt == "1", round( (nVlrFil * nRef) * nFatMul, nDecBAS ) * nQtd, round( (nVlrFil * nRef), nDecBAS ) * nQtd )
			            	exit
						endIf
						
            		endIf   

				BPI->( dbSkip() )
     			endDo
     			
   			endIf

		elseIf aOrdensNiv[nForNiv] $ "BCK"
		
			BCK->(dbSetOrder(1))
			if BCK->(msSeek(xFilial("BCK")+cCodRda+cCodInt+cCodLoc+cCodUnd))
				
				while ! BPI->( eof() ) .and. BCK->(BCK_FILIAL+BCK_CODIGO+BCK_CODINT+BCK_CODLOC+BCK_CODUNI) == xFilial("BCK")+cCodRda+cCodInt+cCodLoc+cCodUnd
		
					if PLSINTVAL("BCK","BCK_VIGINI","BCK_VIGFIN",dDatAnalise)
						
						nVlrFil := BCK->BCK_US
			
						if nDesconto > 0
							nVlrFil := nVlrFil - ( ( nVlrFil * nDesconto ) / 100 )
						endIf
			
						if nAcrescimo > 0
							nVlrFil := nVlrFil + ( ( nVlrFil * nAcrescimo ) / 100 )
						endIf
			
					   if nVlrFil <> 0
							cAlias  	:= "BCK"
							nVlrFilCalc := iIf( cConsFt == "1", round( (nVlrFil * nRef) * nFatMul, nDecBAS ) * nQtd, round( (nVlrFil * nRef), nDecBAS ) * nQtd )
							lOk     	:= .t.
							exit
						endIf
						
					endIf
					
				BCK->( dbSkip() )
				endDo
				
			endIf

		elseIf aOrdensNiv[nForNiv] $ "BF5"
			
			//[04] - Produto X Filme (BF5)                         
			BF5->(dbSetOrder(1))
			if BF5->(msSeek(xFilial("BF5")+cCodInt+cCodPla))
		
				while ! BF5->( eof() ) .and. BF5->(BF5_FILIAL+BF5_CODINT+BF5_CODPRO) == xFilial("BF5")+cCodInt+cCodPla
		
					if PLSINTVAL("BF5","BF5_VIGDE","BF5_VIGATE",dDatAnalise)
			
						cSeqRel := BF5->BF5_SEQREL
						
						if !lCobCoPart
							nVlrFil := BF5->BF5_VLRFIL
						else
							nVlrFil := BF5->BF5_VLRFRC
						endIf
			
						if nDesconto > 0
							nVlrFil := nVlrFil - ( ( nVlrFil * nDesconto ) / 100 )
						endIf
			
						if nAcrescimo > 0
							nVlrFil := nVlrFil + ( ( nVlrFil * nAcrescimo ) / 100 )
						endIf
			
					   	if nVlrFil <> 0
					   		lOK   		:= .t.
			            	cAlias  	:= "BF5"
							nVlrFilCalc := iIf( cConsFt == "1", round( (nVlrFil * nRef) * nFatMul, nDecBAS ) * nQtd, round( (nVlrFil * nRef), nDecBAS ) * nQtd )
			            	exit
		            	endIf
		            		
					endIf
					
				BF5->( dbSkip() )
				endDo
				
			endIf

		elseIf aOrdensNiv[nForNiv] $ "BBI"
		
			if !lInterc
				
				BBI->(dbSetOrder(1))
				if BBI->(msSeek(xFilial("BBI")+cCodRda+cCodInt+cCodLoc+cEspec+cCdProduto))
				
					while !BBI->( eof() ) .and. BBI->BBI_CODIGO+BBI->BBI_CODINT+BBI->BBI_CODLOC+BBI->BBI_CODESP+BBI->BBI_CODPRO == cCodRDA+cCodInt+cCodLoc+cEspec+cCdProduto
						
						// Verifica se a parametrização esta ativa e se esta vigente.
						if BBI->BBI_ATIVO <> "0" .and. PLSINTVAL("BBI","BBI_VIGDE","BBI_VIGATE",dDatAnalise)
							
							// Trata amarração com a nova tabela de preço/valorizacao.
							cTabVlr := iIf(!lCobCoPart, BBI->BBI_TABPRE, BBI->BBI_TABREC)
							
							if !empty(cTabVlr)
							
								__XaRetTabPre := eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BBI',cEspec,cCodUnd, lCobCoPart)
								
								if PLSRTPFI(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @lOK, @nVlrFil, nBanda, @nRef, @aVigAtu, BBI->BBI_VIGDE, BBI->BBI_VIGATE)
									
									exit
									
								endIf
								
							endIf
							
						endIf                      
						
					BBI->( dbSkip() )
					endDo
					
				endIf
				
			endIf
			
		elseIf aOrdensNiv[nForNiv] $ "BC5"
			
			// Redefine as variaveis de controle
			cTabPre := ""
			lTabEsp := .f.
			
			// Verifica se existe tabela de preço no local de atendimento. Esse codigo se refere a tabela de preço X RDA BC5.
			if  lFoundBB8 .and. ! empty(BB8->BB8_TABPRE)
				cTabPre := BB8->BB8_TABPRE
				lTabEsp := .t.
			endIf
			
			// Verifica se existe tabela de preço especifica para esta RDA.
			BC5->(dbSetOrder(1))
			if BC5->( msSeek(xFilial("BC5") + cCodInt + cCodRda) )
				
				// Processa as vigencias.
				while ! BC5->(eof()) .and. BC5->(BC5_FILIAL+BC5_CODINT+BC5_CODRDA) == xFilial("BC5")+cCodInt+cCodRda
					
					// Testa regra de tabela especifica.
					if ( lTabEsp .and. cTabPre == BC5->BC5_TABPRE ) .or. ( ! lTabEsp )
						
						// Faz a analize da vigencia.
						if PLSINTVAL("BC5","BC5_DATINI","BC5_DATFIM",dDatAnalise)
							
							cTabVlr := iIf(!lCobCoPart, BC5->BC5_TABPRE, BC5->BC5_TABREC)
							
							if ! empty(cTabVlr)
							
								__XaRetTabPre := eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BC5',cEspec,cCodUnd, lCobCoPart)
								
								if PLSRTPFI(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @lOK, @nVlrFil, nBanda, @nRef, @aVigAtu, BC5->BC5_DATINI, BC5->BC5_DATFIM)
									
									exit
									
								endIf
								
							endIf
							
						endIf
						
					endIf
					
				BC5->( dbSkip() )
				endDo
				
			endIf                                           
			
		elseIf aOrdensNiv[nForNiv] $ "BMC" .and. !lCobCoPart			
			
			if ! lOk
				
				cSQL := "SELECT BMC_NIVEL,BMC_VALUS, BMC_VALUSA, BMC_DATDE, BMC_VLRPAG, BMC_TABPRE, BMC_VIGDE, BMC_VIGATE, "
				cSQL += "       BMC_VLUSRE, BMC_VLRPGA, BMC_BANDA "
				cSQL += "  FROM " + cNameBMC + " WHERE "
				cSQL += "BMC_FILIAL = '" + xFilial("BMC") + "' AND "
				cSQL += "BMC_CODINT = '" + cCodInt + "' AND "
				cSQL += "BMC_TIPPRE = '" + cTipPre + "' AND "
				cSQL += "BMC_CODPAD = '" + cCodPad + "' AND "
				
				cSQL += PLREQNI("BMC", "BMC_CODPSA", __aNiveis[2], allTrim(cCodPro))
				
				cSQL += "( '" + dtos(dDatAnalise) + "' >= BMC_VIGDE  OR BMC_VIGDE = '' ) AND "
				cSQL += "( '" + dtos(dDatAnalise) + "' <= BMC_VIGATE OR BMC_VIGATE = '' ) AND "
				
				cSQL +=  cNameBMC + ".D_E_L_E_T_ = ' ' "
				
				dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
					
				if !PLSAUTPDIR->(eof())
				
					plsTField("PLSAUTPDIR",.f.,{ "BMC_VIGDE","BMC_VIGATE" } )

					//Se a vigencia estiver dentro do limite parametrizado...			   
					if PLSINTVAL("PLSAUTPDIR","BMC_VIGDE","BMC_VIGATE",dDatAnalise)
						
						// Se o campo APOS DATA não tiver preenchido vou pegar os valores 	  
						// padroes, ao contrario verifico a data do campo com a data base da    
						// analise                                                              
						// Tratamento da nova amarração com a tabela de preço/valorização.
						if ! empty(PLSAUTPDIR->BMC_TABPRE)
							
							__XaRetTabPre := eval(__XbRetTabPre, PLSAUTPDIR->BMC_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BMC',cEspec,cCodUnd, lCobCoPart)
							
							PLSRTPFI(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @lOK, @nVlrFil, nBanda, @nRef, @aVigAtu, PLSAUTPDIR->BMC_VIGDE, PLSAUTPDIR->BMC_VIGATE)
							
						endIf
						
					endIf   
					
				endIf
				
				PLSAUTPDIR->(dbCloseArea())
			endIf
						
		elseIf aOrdensNiv[nForNiv] $ "BMB" .and. !lCobCoPart
		
			for nBmb := 1 to 2
			
				// Primeiro tenta achar parametrização para o tipo de prestador corrente.
				// Se não achar, tenta achar parametrização generica.
				if nBmb == 1
					cAuxTipPre := cTipPre
				else
					cAuxTipPre := space(TamSX3("BMB_TIPPRE")[1])
				endIf
				
				if BMB->(msSeek(xFilial("BMB")+cCodInt+cAuxTipPre))
				
					while !BMB->( eof() ) .and. BMB->BMB_CODINT + BMB->BMB_TIPPRE == cCodInt+cAuxTipPre
						
						// Faz a analize da vigencia.
						if PLSINTVAL("BMB","BMB_VIGDE","BMB_VIGATE",dDatAnalise)
						
							if !empty(BMB->BMB_TABPRE)
								
								__XaRetTabPre := eval(__XbRetTabPre,BMB->BMB_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BMB',cEspec,cCodUnd, lCobCoPart)
								
								if PLSRTPFI(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @lOK, @nVlrFil, nBanda, @nRef, @aVigAtu, BMB->BMB_VIGDE, BMB->BMB_VIGATE)
									
									exit
								
								endIf
								
							endIf
							
						endIf
						
					BMB->( dbSkip() )
					endDo
					
				endIf                                                                                  
				
				if lOk
					exit
				endIf
				
			next
			
		elseIf aOrdensNiv[nForNiv] $ "BS0"
			
			cSQL := "SELECT R_E_C_N_O_ REC FROM " + cNameBS0 + " WHERE "
			cSQL += "BS0_FILIAL = '" + xFilial("BS0") + "' AND "
			cSQL += "BS0_CODPRO = '" + cCodInt+cCdProduto + "' AND "
			cSQL += "BS0_CODPAD = '" + cCodPad + "' AND "
			cSQL += "BS0_CODUNI = '" + cCodUnd + "' AND "
			
			cSQL += PLREQNI("BS0", "BS0_CODPSA", __aNiveis[2], allTrim(cCodPro))

			cSQL += "( '" + dtos(dDatAnalise) + "' >= BS0_VIGDE  OR BS0_VIGDE = '' ) AND "
			cSQL += "( '" + dtos(dDatAnalise) + "' <= BS0_VIGATE OR BS0_VIGATE = '' ) AND "
			
			cSQL +=  cNameBS0 + ".D_E_L_E_T_ = ' ' "
			
			dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
			
			lFlag := .f.
			
			if ! PLSAUTPDIR->(eof())
				
				lFlag := .t.
				BS0->(dbGoTo(PLSAUTPDIR->(REC)))
					
			endIf	
			
			PLSAUTPDIR->(dbCloseArea())
					
			if lFlag
				
				cTabVlr := iIf(!lCobCoPart, BS0->BS0_TABPRE, BS0->BS0_TABREC)
				
				if ! empty(cTabVlr)
					
					__XaRetTabPre := eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BS0',cEspec,cCodUnd, lCobCoPart)
					
					PLSRTPFI(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @lOK, @nVlrFil, nBanda, @nRef, @aVigAtu, BS0->BS0_VIGDE, BS0->BS0_VIGATE)

				endIf
				
			endIf
			
			//Tratamento da diferenciacao da us por produto X unidade			     
			lFlag := .f.
			
			if getNewPar("MV_PLBS0UM","1") == "1"
			
				cSQL := "SELECT R_E_C_N_O_ REC FROM " + cNameBS0 + " WHERE "
				cSQL += "BS0_FILIAL = '" + xFilial("BS0") + "' AND "
				cSQL += "BS0_CODPRO = '" + cCodInt+cCdProduto + "' AND "
				cSQL += "BS0_CODUNI = '" + cCodUnd + "' AND "
				
				cSQL += "( '"+dtos(dDatAnalise)+"' >= BS0_VIGDE  OR BS0_VIGDE = '' ) AND "
				cSQL += "( '"+dtos(dDatAnalise)+"' <= BS0_VIGATE OR BS0_VIGATE = '' ) AND "
				
				cSQL +=  cNameBS0 + ".D_E_L_E_T_ = ' ' "
				
				dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
				
				lFlag := .f.
				
				if ! PLSAUTPDIR->(eof())
					
					lFlag := .t.
					BS0->(dbGoTo(PLSAUTPDIR->(REC)))
						
				endIf	
				
				PLSAUTPDIR->(dbCloseArea())
				
				if lFlag
					
					cTabVlr := iIf(!lCobCoPart, BS0->BS0_TABPRE, BS0->BS0_TABREC)
					
					if ! empty(cTabVlr)
						
						__XaRetTabPre := eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BS0',cEspec,cCodUnd, lCobCoPart)

						PLSRTPFI(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @lOK, @nVlrFil, nBanda, @nRef, @aVigAtu, BS0->BS0_VIGDE, BS0->BS0_VIGATE)

					endIf
					
				endIf
				
			endIf
			
		elseIf aOrdensNiv[nForNiv] $ "B12" .and. !lCobCoPart
			
			if lFoundBB8
			
				B12->(dbSetOrder(1))
				
				if B12->(msSeek(xFilial("B12")+cCodInt+BB8->BB8_EST))
					
					while !B12->( eof() ) .and. B12->(B12_FILIAL+B12_CODINT+B12_CODEST) == xFilial("B12")+cCodInt+BB8->BB8_EST
					
						if PLSINTVAL("B12","B12_VIGDE","B12_VIGATE",dDatAnalise)														
					
							if ! empty(B12->B12_TABPRE)

								__XaRetTabPre := eval(__XbRetTabPre, B12->B12_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B12',cEspec,cCodUnd, lCobCoPart)
									
								if PLSRTPFI(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @lOK, @nVlrFil, nBanda, @nRef, @aVigAtu, B12->B12_VIGDE, B12->B12_VIGATE)
								
									exit
							
								endIf
								
							endIf
							
						endIf
						   
					B12->( dbSkip() )
					endDo
					
				endIf
				
			endIf
			
		elseIf aOrdensNiv[nForNiv] $ "B13" .and. !lCobCoPart
			
			if lFoundBB8
			
				// Depois localiza o municipio com vigencia ativa.
				B13->(dbSetOrder(1)) //B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN+B13_CODTAB+B13_SEQUEN
				
				if B13->(msSeek(xFilial("B13")+cCodInt+BB8->(BB8_EST+BB8_CODMUN)) )
				
					while !B13->( eof() ) .and. B13->(B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN) == xFilial("B13")+cCodInt+BB8->(BB8_EST+BB8_CODMUN)
											
						if PLSINTVAL("B13","B13_VIGDE","B13_VIGATE",dDatAnalise)	
																									
							// Trata amarração com a nova tabela de preço.
							if ! empty(B13->B13_TABPRE)
							
								__XaRetTabPre := eval(__XbRetTabPre, B13->B13_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B13',cEspec,cCodUnd, lCobCoPart)
								
								if PLSRTPFI(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @lOK, @nVlrFil, nBanda, @nRef, @aVigAtu, B13->B13_VIGDE, B13->B13_VIGATE)
								
									exit
							
								endIf
								
							endIf
							
						endIf
						
					B13->( dbSkip() )
					endDo
					
				endIf
				
			endIf
			
		elseIf aOrdensNiv[nForNiv] $ "B30"
			
			if B30->(msSeek(xFilial("B30")+cCodRda+cCodInt+cCodPla+cVersao))
			
				while !B30->( eof() ) .and. B30->B30_CODIGO+B30->B30_CODINT+B30->B30_CODPRO+B30->B30_VERSAO == cCodRda+cCodInt+cCodPla+cVersao
					
					// Verifica se a parametrização esta ativa e se esta vigente.
					if B30->B30_ATIVO <> "0" .and. PLSINTVAL("B30","B30_VIGDE","B30_VIGATE",dDatAnalise)
						
						cTabVlr := iIf(!lCobCoPart, B30->B30_TABPRE, B30->B30_TABREC)
						
						if ! empty(cTabVlr)
							
							__XaRetTabPre := eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B30',cEspec,cCodUnd, lCobCoPart)
							
							if PLSRTPFI(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @lOK, @nVlrFil, nBanda, @nRef, @aVigAtu, B30->B30_VIGDE, B30->B30_VIGATE)
									
								exit
								
							endIf
							
						endIf
						
					endIf
					
				B30->( dbSkip() )
				endDo
				
			endIf

		elseIf aOrdensNiv[nForNiv] $ "B29" .and. !lCobCoPart
			
			// Obtem as tabelas de preço disponiveis para este prestador na tabela B29 - Somente as que estiveram com vigencia em aberto.
			B29->(dbSetOrder(1))
			if B29->(msSeek(xFilial("B29")+cCodRDA+cCodInt))
			
				while !B29->( eof() ) .and. B29->B29_CODIGO+B29->B29_CODINT == cCodRDA+cCodInt
					
					// Faz a analize da vigencia.
					if PLSINTVAL("B29","B29_VIGINI","B29_VIGFIN",dDatAnalise)

						// Trata amarração com a nova tabela de preço/valorização.
						if ! empty(B29->B29_TABPRE)
							
							__XaRetTabPre := eval(__XbRetTabPre,B29->B29_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B29',cEspec,cCodUnd, lCobCoPart)

							if PLSRTPFI(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @lOK, @nVlrFil, nBanda, @nRef, @aVigAtu, B29->B29_VIGINI, B29->B29_VIGFIN)
									
								exit
								
							endIf

						endIf
						
					endIf

				B29->( dbSkip() )
				endDo
				
			endIf
						
		elseIf aOrdensNiv[nForNiv] $ "B24" .and. !lCobCoPart  //Apenas para pagamento.
			
			// Obtem as tabelas de preço disponiveis para este prestador na tabela B24 - Somente as que estiveram com vigencia em aberto.
			aTabs := aClone(SeekB24(cCodRDA,cCodInt,cCodLoc,dDatAnalise))
			
			for nTab := 1 to len(aTabs)
				
				if ! empty(aTabs[nTab])
				
					__XaRetTabPre := eval(__XbRetTabPre,aTabs[nTab],cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B24',cEspec,cCodUnd, lCobCoPart)
					
					if PLSRTPFI(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @lOK, @nVlrFil, nBanda, @nRef, @aVigAtu, B24->B24_VIGINI, B24->B24_VIGFIN)
									
						exit
								
					endIf
					
				endIf
				
			next
			
		elseIf aOrdensNiv[nForNiv] $ "B85" .and. !lCobCoPart

			//Verifico no nivel de local de RDA x Associacao.						
			B62->(dbSetOrder(1))
			if B62->(msSeek(xFilial("B62")+cCodRDA+cCodInt))
				
				while !B62->( eof() ) .and. B62->B62_CODIGO+B62->B62_CODINT == cCodRDA+cCodInt
					
					// Faz a analize da vigencia.
					if PLSINTVAL("B62","B62_DTVGIN","B62_DTVGF",dDatAnalise)
						
						B85->( dbSetOrder(01) )
						
						if B85->( msSeek(xFilial("B85")+B62->B62_ASSCLA) )
							
							while !B85->( eof() ) .and. B85->(B85_CODASS+B85_CLASSE) == B62->B62_ASSCLA
						
								// Faz a analize da vigencia.
								if PLSINTVAL("B85","B85_VIGINI","B85_VIGFIN",dDatAnalise)
						
									// Tratamento da nova amarração com a tabela de preço/valorização.
									if ! empty(B85->B85_TABPRE)
						
										__XaRetTabPre := eval(__XbRetTabPre, B85->B85_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B85',cEspec,cCodUnd,lCobCoPart)

										if PLSRTPFI(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @lOK, @nVlrFil, nBanda, @nRef, @aVigAtu, B85->B85_VIGINI, B85->B85_VIGFIN)
									
											exit
								
										endIf
										
									endIf
									
								endIf        
								
							B85->( dbSkip() )
							endDo
							
						endIf
						
					endIf

					if lOk
						exit
					endIf
					
				B62->( dbSkip() )
				endDo
				
			endIf
		
		elseIf aOrdensNiv[nForNiv] $ "BS9" .and. !lCobCoPart

			if ( ! lReembolso )
				
				if cTipoUsr == "2"

					cSql := "SELECT BS9_VIGDE,BS9_VIGATE,BS9_TABPRE FROM "+retSqlName("BS9")+" WHERE BS9_FILIAL = '"+xFilial("BS9")+"' "
					cSql += "AND BS9_SUBCON = '"+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+"' "
					cSql += "AND BS9_CODUNI = '"+cCodUnd+"' "
					cSql += "AND D_E_L_E_T_ = ' ' "
					
					dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"TRBBS9",.f.,.t.)
					
					if !TRBBS9->(eof())
						plsTField("TRBBS9",.f.,{ "BS9_VIGDE","BS9_VIGATE" } )
					endIf
				
					while !TRBBS9->( eof() )
						
						//Se a vigencia estiver dentro do limite parametrizado...			   
						if PLSINTVAL("TRBBS9","BS9_VIGDE","BS9_VIGATE",dDatAnalise)	
									
							if  ! empty(TRBBS9->BS9_TABPRE)
							
								__XaRetTabPre := eval(__XbRetTabPre,TRBBS9->BS9_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BS9',cEspec,cCodUnd, lCobCoPart)
							
								if PLSRTPFI(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @lOK, @nVlrFil, nBanda, @nRef, @aVigAtu, TRBBS9->BS9_VIGDE, TRBBS9->BS9_VIGATE)
									
									exit
								
								endIf
								
							endIf
							
						endIf

					TRBBS9->( dbSkip() )
					endDo
					
					TRBBS9->( dbCloseArea() )
				endIf
				
			endIf
					
		endIf
		
		if nVlrFil > 0 .or. nBanda > 0
			
			// Calcula o filme utilizando a formula padrao da funcao PLSRETVFIL().
			nVlrFilCalc := iIf( cConsFt == "1", round( (nVlrFil * nRef) * nFatMul, nDecBAS ) * nQtd, round( (nVlrFil * nRef), nDecBAS ) * nQtd )
			
			// Aplica a banda.
			// cConsBd = Considera Banda ? - Este parametro vem do cadastro de unidades de medida de saude (BD3).
			if cConsBd == "1" .and. nBanda > 0
				nVlrFilCalc := (nVlrFilCalc * nBanda) / 100
			endIf
			
			exit
		endIf
		
	next
	
endIf

//Se nao encontrar tabela de preço e valor de filme em lugar nenhum, busca na tabela de filme. 
//Este é o nivel mais generico para filme (BP8)
if !lOK

	if (!lCobCoPart .and. !lZeraTudo) .or. lCobCoPart
	
		cSQL := "SELECT BP8_VLRFIL,BP8_VLRREC,BP8_VIGDE,BP8_VIGATE FROM "+retSqlName("BP8")+" WHERE "
		cSQL += "BP8_FILIAL = '"+xFilial("BP8")+"' AND "
		cSQL += "BP8_CODINT = '"+cCodInt+"' AND "
		
		if !empty(cSeqRel)
			cSQL += " BP8_SEQFIL = '"+cSeqRel+"' AND "
		else
			cSQL += " ( ('" + dtos( dDatAnalise ) + "' BETWEEN BP8_VIGDE AND BP8_VIGATE) OR BP8_VIGATE = '')  AND "
		endIf
		
		cSQL += " D_E_L_E_T_ = '' "
		
		dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLstrbM2",.f.,.t.)
					
		if !PLstrbM2->( eof() )
			
			plsTField("PLstrbM2",.f.,{ "BP8_VLRFIL","BP8_VLRREC","BP8_VIGDE","BP8_VIGATE" } )
			
			if !lCobCoPart
				
				nVlrFil := PLstrbM2->BP8_VLRFIL
				
			else
				
				nVlrFil := PLstrbM2->BP8_VLRREC
				
			endIf
			
			if nDesconto > 0
				nVlrFil := nVlrFil - ((nVlrFil * nDesconto) / 100)
			endIf
			
			if nAcrescimo > 0
				nVlrFil := nVlrFil + ((nVlrFil * nAcrescimo) / 100)
			endIf
			
			if nVlrFil <> 0
				lOK     	:= .t.
				cAlias  	:= "BP8"
				nVlrFilCalc := iIf( cConsFt == "1", round( (nVlrFil * nRef) * nFatMul, nDecBAS ) * nQtd, round( (nVlrFil * nRef), nDecBAS ) * nQtd )
				aVigAtu		:= { cAlias, PLstrbM2->BP8_VIGDE, PLstrbM2->BP8_VIGATE }
			endIf
			
		endIf
		
		PLstrbM2->( dbCloseArea() )
	endIf
	
endIf

if existBlock("PLSALTM2")
   
   aRetPtoEnt := execBlock("PLSALTM2",.f.,.f.,{nRef,cAlias,lOK,nVlrFil,nVlrFilCalc,cCodRda,cCodInt,cCodLoc,cEspec,;
   												cRegAte,lCobCoPart,cCodPro,cCodUnd,dDatAnalise,cCodPad,nQtd,lReembolso,nFatMul,cConsFt})

   nVlrFilCalc	:= aRetPtoEnt[1]
   nVlrFil		:= aRetPtoEnt[2]   
   cAlias  		:= aRetPtoEnt[3]
   
   if !lOK .and. ( nVlrFil > 0 .or. nVlrFilCalc > 0)
   		lOK := .t.
   endIf
   
endIf

//[Nao achou em nivel nenhum...                        
if ! lOK

   PLSPOSGLO(PLSINTPAD(),__aCdCri030[1],__aCdCri030[2])

   cCodCri 	:= __aCdCri030[1]
   cMsg    	:= cCodCri+" - "+PLSBCTDESC()
   
   lOK 		:= .f.
   
endIf   

//[11] - utilizou horario especial 
aadd(aRetFil,{round(nRef, nDecREF ) ,cAlias, round(nVlrFil, nDecCOF ), round(nVlrFilCalc, nDecBAS ), 0,nFatMul,"Vr.Fil",0,0,"0",'0',nRef})

return( { lOK, cMsg, cCodCri, aRetFil, aVigAtu } )

/*/{Protheus.doc} PLSRETVREA
Retorna o valor em real

@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSRETVREA(paramixb,lObsoleto)
local aRetGruOpe 	:= {}
local nI			:= 0
local nQtd       	:= paramixb[1]
local nRef       	:= paramixb[2]
local dDatAnalise	:= paramixb[4]
local nVlrApr    	:= paramixb[17]
local nFatMul    	:= paramixb[20]
local cConsFt    	:= paramixb[21]
local aRetRea    	:= {}
local cAlias     	:= "BD4"
local cMsg       	:= ""
local cCodCri    	:= ""
local lOk        	:= .f.
local nRefOri    	:= nRef
local aRetTabPre
local aRdas      	:= paramixb[34]
local cCodInt    	:= paramixb[6]
local cCodRDA    	:= paramixb[5]
local cCodPad    	:= paramixb[9]
local cCodPro    	:= paramixb[10]
local cModPag    	:= paramixb[15]
local cPadInt    	:= paramixb[29]
local cCdProduto 	:= iIf(len(paramixb[19])>0, paramixb[19,11], "")
local cCodEsp	 	:= paramixb[13]
local cOpeOri    	:= iIf(len(paramixb[19])>0, paramixb[19,45], "")
local cTipPre    	:= paramixb[18]
local lInterc
local cOpeInt
local cREGGOP    	:= iIf(len(paramixb[19])>0, paramixb[19,63], "")
local cGRUOPE    	:= iIf(len(paramixb[19])>0, paramixb[19,64], "")
local nNiveis    	:= 0
local cEspec     	:= paramixb[13]
local cCodUnd    	:= paramixb[35]
local lCobCoPart 	:= paramixb[25]
local cCodLoc    	:= subStr(paramixb[7],1,3)
local cTipo      	:= if(!lCobCoPart,"2","1")
local nOrdBAU    	:= BAU->(indexOrd())
local nRecBAU    	:= BAU->(recno())
local nVlrAprPag 	:= paramixb[41]
local cSubEsp    	:= paramixb[14]
local cCodTab    	:= paramixb[8]
local aRetPtoEnt 	:= {}
local cRegAte    	:= paramixb[30]
local lInformada	:= .f.
local nPos			:= 0
local aRetInt		:= {}
local nPrTxPag		:= 0
local nForBE9   	:= 1
local nForBC0   	:= 1
local nForBMC 		:= 1
local nForBMG   	:= 1
local cNameBE9  	:= BE9->(retSqlName("BE9"))
local cNameBC0  	:= BC0->(retSqlName("BC0"))
local cNameBMG		:= BMG->(retSqlName("BMG"))
local cNameBMC		:= BMC->(retSqlName("BMC"))
local nDesconto 	:= 0
local nAcrescimo	:= 0
local aComEve   	:= paramixb[43]
local cRegPag		:= paramixb[44]
local cRegCob		:= paramixb[45]
local aPacote	  	:= paramixb[46]
local lReembolso  	:= paramixb[36]
local cFinAte	  	:= iIf(len(paramixb)>= 47,paramixb[47],"")
local cTipoUsr   	:= iIf(len(paramixb[19])>0, paramixb[19,8], "")
local cConEmp    	:= iIf(len(paramixb[19])>0, paramixb[19,9], "")
local cVerCon    	:= iIf(len(paramixb[19])>0, paramixb[19,39], "")
local cSubCon    	:= iIf(len(paramixb[19])>0,paramixb[19,41], "")
local cVerSub    	:= iIf(len(paramixb[19])>0, paramixb[19,42], "")
local cCodEmp    	:= iIf(len(paramixb[19])>0, subStr(paramixb[19,2],5,4), "")
local cPorteMed  	:= paramixb[39]
local lPorteMed  	:= ! empty(cPorteMed)
local cRdaEdi       := iIf(len(paramixb) > 49,paramixb[50],"")
local nBanda 		:= 0
local lVlrapr		:= .f.
local aVigAtu		:= {}
local dVigIni	 	:= ctod("")
local dVigFim	 	:= ctod("")

local aReturn		:= {}
local aRetReaprov	:= {}
local cMes          := paramixb[11]
local cAno          := paramixb[12]
local dDatPro	    := iIf(len(paramixb)>=40,paramixb[40],"")
local cCodPla    	:= iIf(len(paramixb[19])>0,paramixb[19,11],"")
local aRetTabZ	    := {}
local nDecREF		:= iIf( !lCobCoPart,PLGetDec('BD7_REFTDE'),PLGetDec('BD7_RFTDEC'))
local nDecCOF		:= iIf( !lCobCoPart,PLGetDec('BD7_COEFUT'),PLGetDec('BD7_COEFPF'))
local nDecBAS		:= iIf( !lCobCoPart,PLGetDec('BD7_VLRBPR'),PLGetDec('BD7_VLRBPF'))

default lObsoleto	:= .f.

if __cCdTbPd <> cCodPad .or. len(__aNiveis) == 0
	__cCdTbPd := cCodPad
	__aNiveis := PLSESPNIV(cCodPad)
endIf	
nNiveis := (__aNiveis[1]+1)

if len(aReturn) >= 5 .and. len(aReturn[5]) > 0
	
	//Se a data da analise nao estiver dentro da vigencia encontrada enteriormente, preciso calcular de novo
	if ! ( ( empty(aReturn[5][2]) .or.  aReturn[5][2] <= dDatAnalise) .and.;  //dataDe
		( empty(aReturn[5][3]) .or.  aReturn[5][3] >= dDatAnalise) )		  //dataAte
	
		aReturn := {}
		
	endIf
	
else
	aReturn	:= {}
endIf
	
//Vou precisar da vigencia da composicao caso o nivel seja o BD4
if (nPcCodUnd :=  aScan(aComEve,{|x| x[1] == cCodUnd }) ) > 0

	dVigIni := aComEve[nPcCodUnd][20]
	dVigFim := aComEve[nPcCodUnd][21]
	
endIf

nPos := aScan(aRdas,{ |x| allTrim(x[1]) == allTrim(cCodUnd) })

if nPos > 0
	
	nFatMul := iIf( len(aRdas[nPos])>= 10,iIf(aRdas[nPos,10]<>"0",nFatMul,1) ,nFatMul	)
	
elseIf nFatMul == 0
	
	nFatMul := 1
	
endIf

aRetInt := PLINTERC(if(!lCobCoPart,"1","2"),cCodRda,cOpeOri,cRegPag,cRegCob)
lInterc := aRetInt[1]
cOpeInt := aRetInt[2]

//Se for pagamento e o valor apresentado padrao do bd6 for zero,     
//procurar tambem no aRdas que agora tambem tem o valor apresentado do |
//BD7                                                                

if nVlrApr == 0
	
	nPos := aScan(aRdas,{ |x| allTrim(x[1]) == allTrim(cCodUnd) })
	
	if nPos == 0
		nPos := aScan(aRdas,{ |x| allTrim(x[1]) == allTrim(PLSA720VND(cCodUnd)) })
	endIf
	
	if nPos > 0
		
		if len(aRdas[nPos]) >= 7
			
			if ! lCobCoPart
				
				if aRdas[nPos,7] > 0
					nVlrApr    := aRdas[nPos,7] //Valor apresentado do BD7 (BD7_VLRAPR)
				endIf
				
			else
				
				if aRdas[nPos,7] > 0
					nVlrAprPag := aRdas[nPos,7] //Valor apresentado do BD7 (BD7_VLRAPR)
				endIf
				
			endIf
			
		endIf
		
	endIf
	
endIf

lInformada := PLMFORCA(cCodUnd,nVlrApr,lInterc,cTipPre,nVlrAprPag,lCobCoPart,cOpeOri,cCodPad,cCodPro,cCodEmp,cCodLoc,cAno,cMes,aRetTabZ) // Diz se eh informada ou calculada.

//Se for uma unidade informada, for uma cobranca de CO e o valor     
//apresentado para cobranca for zero porem existe valor apr          
//de pagamento este sera o valor base de cobranca...                 

if lInformada .and. lCobCoPart .and. nVlrApr == 0 .and. nVlrAprPag > 0
	nVlrApr    := nVlrAprPag
endIf

if lInformada
	
	//Antes de tudo eu valorizo o pacote								
	if len(aPacote) >= 4 .and. aPacote[1] > 0
		
		nRef 	:= aPacote[1]
		cAlias	:= iIf( ! empty(aPacote[4]), aPacote[4], "B43" )
		lOK		:= .t.
		aVigAtu	:= { cAlias, dVigIni, dVigFim }
		
	else
		
		if cConsFt == "1"
			
			if nVlrApr > 0
				nRef := ( nVlrApr * nFatMul )
			endIf
			
		else
			
			If nVlrApr > 0
				nRef := nVlrApr
			endIf

		endIf
		
		lOK := .t.
	endIf
	
else
	
	//Antes de tudo eu valorizo o pacote
	if len(aPacote) >= 4 .and. aPacote[1] > 0
	
		nRef 	:= aPacote[1]
		cAlias	:= iIf( ! empty(aPacote[4]), aPacote[4], "B43" )
		lOK 	:= .t.
		aVigAtu	:= { cAlias, dVigIni, dVigFim }
		
	endIf
	
	if lInterc .and. !lOK
		
		aRetGruOpe := PLSGRUOPE(cTipo,cOpeInt,dDatAnalise,nNiveis,__aNiveis,cCodPro,cModPag,cCodPad,cEspec,;
								cCodUnd,cCdProduto,nVlrApr,nil,nil,nil,cFinAte,cCodRda,cRdaEdi)
		
		if aRetGruOpe[7]
			
			if aRetGruOpe[3] > 0
			
				nRef 	:= aRetGruOpe[3]
				cAlias 	:= aRetGruOpe[6]
				lOK 	:= .t.
				aVigAtu	:= { cAlias, dVigIni, dVigFim }
				
			endIf
			
		endIf
		
	endIf
	
	//(BE9) RDA X local X Espec X Plano X Procedimento
	if ! lOK
	
		cSQL := "SELECT R_E_C_N_O_ REC FROM " + cNameBE9 + " WHERE "
		cSQL += "BE9_FILIAL = '"+xFilial("BE9")+"' AND "
		cSQL += "BE9_CODIGO = '"+cCodRdA+"' AND "
		cSQL += "BE9_CODINT = '"+cCodInt+"' AND "
		cSQL += "BE9_CODLOC = '"+cCodLoc+"' AND "
		cSQL += "BE9_CODESP = '"+cEspec+"' AND "
		cSQL += "BE9_CODPLA = '"+cCdProduto+"' AND "
		cSQL += "BE9_CODPAD = '"+cCodPad+"' AND "
		
		cSQL += PLREQNI("BE9", "BE9_CODPRO", __aNiveis[2], allTrim(cCodPro))

		cSQL += "( '"+dtos(dDatAnalise)+"' >= BE9_VIGDE  OR BE9_VIGDE = '' ) AND "
		cSQL += "( '"+dtos(dDatAnalise)+"' <= BE9_VIGATE OR BE9_VIGATE = '' ) AND "
		
		cSQL +=  cNameBE9+".D_E_L_E_T_ = ' ' "
		
		dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
			
		if ! PLSAUTPDIR->(eof())
			
			BE9->(dbGoTo(PLSAUTPDIR->(REC)))
			
			if !lCobCoPart

				if BE9->BE9_VALREA > 0
					nRef := BE9->BE9_VALREA
				endIf

			else

				if BE9->BE9_VLRECT > 0
					nRef := BE9->BE9_VLRECT
				endIf

			endIf
			
			if nDesconto == 0 .and. BE9->BE9_PERDES > 0
				nDesconto := BE9->BE9_PERDES
			endIf
			
			if nAcrescimo == 0 .and. BE9->BE9_PERACR > 0
				nAcrescimo := BE9->BE9_PERACR
			endIf
			
			if existBlock("PLSREA01")
			
				aRetREA01 := execBlock("PLSREA01",.f.,.f.,{aComEve,nRef,cCodUnd})
				nRef      := aRetREA01[1]
				
			endIf

			if nRef > 0
			
				lOK 	:= .t.
				cAlias	:= "BE9"
				aVigAtu	:= { cAlias, BE9->BE9_VIGDE, BE9->BE9_VIGATE }
			
			endIf
			
		endIf
		
		PLSAUTPDIR->(dbCloseArea())
	endIf

	//BC0 - RDA X local Atend X Especialidade X Procedimentos
	if ! lOk
		
		cSQL := "SELECT R_E_C_N_O_ REC FROM "+cNameBC0+" WHERE "
		cSQL += "BC0_FILIAL = '"+xFilial("BC0")+"' AND "
		cSQL += "BC0_CODIGO = '"+cCodRdA+"' AND "
		cSQL += "BC0_CODINT = '"+cCodInt+"' AND "
		cSQL += "BC0_CODLOC = '"+cCodLoc+"' AND "
		cSQL += "BC0_CODESP = '"+cEspec+"' AND "
		cSQL += "BC0_CODTAB = '"+cCodTab+"' AND "
		cSQL += "BC0_CODPAD = '"+cCodPad+"' AND "
		
		cSQL += PLREQNI("BC0", "BC0_CODOPC", __aNiveis[2], allTrim(cCodPro))

		cSQL += "( '"+dtos(dDatAnalise)+"' >= BC0_VIGDE  OR BC0_VIGDE = '' ) AND "
		cSQL += "( '"+dtos(dDatAnalise)+"' <= BC0_VIGATE OR BC0_VIGATE = '' ) AND "
		cSQL += "(BC0_DATBLO = ''  OR BC0_DATBLO > '"+dtos(dDatAnalise)+"' ) AND "
		cSql += "( (BC0_FORMUL = '1' AND (BC0_VALREA > 0 OR BC0_VALCH > 0 OR BC0_BANDA > 0 OR BC0_UCO > 0)) OR "
		cSql += "(BC0_FORMUL = '2' AND BC0_EXPRES <> ' ') ) AND "
		cSQL +=  cNameBC0+".D_E_L_E_T_ = ' ' "
		
		dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
		
		if ! PLSAUTPDIR->(eof())
			
			BC0->(dbGoTo(PLSAUTPDIR->(REC)))
			
			if !lCobCoPart
				
				if BC0->BC0_VALREA > 0
					nRef := BC0->BC0_VALREA
				endIf
				
				if nDesconto == 0 .and. BC0->BC0_PERDES > 0
					nDesconto := BC0->BC0_PERDES
				endIf
				
				if nAcrescimo == 0 .and. BC0->BC0_PERACR > 0
					nAcrescimo := BC0->BC0_PERACR
				endIf
				
				if nRef > 0
			
					lOK 	:= .t.
					cAlias 	:= "BC0"
					aVigAtu	:= {cAlias, BC0->BC0_VIGATE, BC0->BC0_VIGATE }
			
				endIf
				
			endIf
			
		endIf
		
		PLSAUTPDIR->(dbCloseArea())
	endIf
	
	//Nova implementacao... antes de retornar o valor que esta definido na
	//referencia da TDE eu vou buscar na RDA X Tabela de Precos
	//BC6 e BC5
	
	if ! lOK
		
		//Nova implementacao... antes de retornar o valor que esta definido na referencia da TDE eu vou buscar na RDA X Tabela de Precos
		aRetTabPre := PLSTABPRE(cCodInt,cCodRda,"",cCodPad,cCodPro,dDatAnalise,cPadInt,cCdProduto,cOpeOri,cCodLoc,lCobCoPart,cRegAte,"",cCodTab,lReembolso)
		
		if aRetTabPre[1]
			
			//Pagamento
			if ! lCobCoPart
				
				//Pre-Pagamento
				if allTrim(cModPag) == "1"
					
					if aRetTabPre[2,6] > 0
						nRef := aRetTabPre[2,6]
					endIf
					
				else
					
					if aRetTabPre[2,2] > 0
						nRef := aRetTabPre[2,2]
					endIf
				endIf
				
			//Cobranca
			else
				
				// Pre-Pagamento
				if allTrim(cModPag) == "1"
					
					if aRetTabPre[2,8] > 0
						nRef := aRetTabPre[2,8]
					endIf
					
				else
					
					if aRetTabPre[2,4] > 0
						nRef := aRetTabPre[2,4]
					endIf
					
				endIf
				
			endIf
			
			// Desconto ou Acrescimo
			if len(aRetTabPre[2]) > 10 .and. nDesconto == 0 .and. aRetTabPre[2,11] > 0
				nDesconto 	:= aRetTabPre[2,11]
			endIf
			
			if len(aRetTabPre[2]) > 11 .and. nAcrescimo == 0 .and. aRetTabPre[2,12] > 0
				nAcrescimo	:= aRetTabPre[2,12]
			endIf
			
			if nRef > 0 .or. ( lPorteMed .and. nBanda > 0 )
				
				lOK    := .t.
				cAlias := aRetTabPre[3]
				
				if len(aRetTabPre) >= 4
					aVigAtu	:= { cAlias, aRetTabPre[4][2] ,aRetTabPre[4][3] }
				else
					aVigAtu	:= { cAlias, dVigIni, dVigFim }
				endIf
				
			endIf
			
		endIf
		
	endIf
	
	//nao existia na tabela de precos p essa rda entao o valor e a ref x o 
	//fator multiplicador..                                                
	if ! lCobCoPart 
		
		if ! lOk
			
			cSQL := "SELECT BMC_NIVEL,BMC_VALUS, BMC_VALUSA, BMC_DATDE, BMC_VLRPAG, BMC_TABPRE, "
			cSQL += "       BMC_VIGDE, BMC_VIGATE, BMC_VLRPGA, BMC_BANDA "
			cSQL += " FROM " + cNameBMC + " WHERE "
			cSQL += "BMC_FILIAL = '" + xFilial("BMC") + "' AND "
			cSQL += "BMC_CODINT = '" + cCodInt + "' AND "
			cSQL += "BMC_TIPPRE = '" + cTipPre + "' AND "
			cSQL += "BMC_CODPAD = '" + cCodPad + "' AND "
			
			cSQL += PLREQNI("BMC", "BMC_CODPSA", __aNiveis[2], allTrim(cCodPro))

			cSQL += "( '" + dtos(dDatAnalise) + "' >= BMC_VIGDE  OR BMC_VIGDE = '' ) AND "
			cSQL += "( '" + dtos(dDatAnalise) + "' <= BMC_VIGATE OR BMC_VIGATE = '' ) AND "
			
			cSQL +=  cNameBMC + ".D_E_L_E_T_ = ' ' "
			
			dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
			
			if !PLSAUTPDIR->(eof())

				plsTField("PLSAUTPDIR",.f.,{ "BMC_VIGDE","BMC_VIGATE","BMC_DATDE","BMC_VLRPAG","BMC_VLRPGA","BMC_PERDES","BMC_PERACR" } )
				
				// Se a vigencia estiver dentro do limite parametrizado...			   
				if PLSINTVAL( "PLSAUTPDIR","BMC_VIGDE","BMC_VIGATE",dDatAnalise)
					
					// Tratamento da nova amarração com a tabela de preço/valorização.
					if empty(PLSAUTPDIR->BMC_DATDE) .or. ! empty(PLSAUTPDIR->BMC_TABPRE)
						
						if dtos(dDatAnalise) >= dtos(PLSAUTPDIR->BMC_DATDE)
							
							__XaRetTabPre := eval(__XbRetTabPre, PLSAUTPDIR->BMC_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BMC',cEspec,cCodUnd, lCobCoPart)
							
							if __XaRetTabPre[1]
						
								// Valor em real para pagamento
								if __XaRetTabPre[2][29] > 0  .and. ! lCobCoPart
									nRef := __XaRetTabPre[2][29]
								endIf
								
								// Valor em real para recebimento
								if __XaRetTabPre[2][30] > 0 .and. lCobCoPart
									nRef := __XaRetTabPre[2][30]
								endIf
								
							elseif (empty(PLSAUTPDIR->BMC_DATDE) .and. PLSAUTPDIR->BMC_VLRPAG > 0) //Se data vazia, mas o campo possui o valor atual, deve considerar o valor de pagamento atual.
								nRef := PLSAUTPDIR->BMC_VLRPAG
							endIf
					
						endIf
						
					else

						if dtos(dDatAnalise) >= dtos(PLSAUTPDIR->BMC_DATDE)
							nRef := PLSAUTPDIR->BMC_VLRPAG
						else
							nRef := PLSAUTPDIR->BMC_VLRPGA
						endIf

						// Desconto - Acrescimo
						if nDesconto == 0 .and. BMC->BMC_PERDES > 0
							nDesconto := BMC->BMC_PERDES
						endIf
						
						if nAcrescimo == 0 .and. BMC->BMC_PERACR > 0
							nAcrescimo := BMC->BMC_PERACR
						endIf
						
						dVigIni := PLSAUTPDIR->BMC_VIGDE
						dVigFim := PLSAUTPDIR->BMC_VIGATE
						
					endIf
					
				endIf
				
				if nRef > 0 .or. ( lPorteMed .and. nBanda > 0 )
					
					lOk       := .t.
					cAlias    := "BMC"
					aVigAtu	  := { cAlias, dVigIni ,dVigFim }
					
				endIf
				
			endIf
			
			PLSAUTPDIR->(dbCloseArea())
			
		endIf
		
	endIf
	
	//BMG - Emp x Tp Prest x Proc x Pagto
	if ! lOk .and. !lCobCoPart
		
		cSQL := "SELECT BMG_BANDA,BMG_NIVEL,BMG_VALUS, BMG_VALUSA, BMG_DATDE, BMG_VLRPAG "
		cSQL += "  FROM " + cNameBMG + " WHERE "
		cSQL += "BMG_FILIAL = '"+xFilial("BMG")+"' AND "
		cSQL += "BMG_CODINT = '"+cCodInt+"' AND "
		cSQL += "BMG_CODEMP = '"+cCodEmp+"' AND "
		cSQL += "BMG_NUMCON = '"+cConEmp+"' AND "
		cSQL += "BMG_VERCON = '"+cVerCon+"' AND "
		cSQL += "BMG_SUBCON = '"+cSubCon+"' AND "
		cSQL += "BMG_VERSUB = '"+cVerSub+"' AND "
		cSQL += "BMG_TIPPRE = '"+cTipPre+"' AND "
		cSQL += "BMG_CODPAD = '"+cCodPad+"' AND "
		
		cSQL += PLREQNI("BMG", "BMG_CODPSA", __aNiveis[2], allTrim(cCodPro))
		
		cSQL += cNameBMG + ".D_E_L_E_T_ = ' ' "

		dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)

		if ! PLSAUTPDIR->(eof())
			
			plsTField("PLSAUTPDIR",.f.,{ "BMG_DATDE","BMG_VALUS","BMG_VALUS","BMG_VALUSA","BMG_VLRPAG","BMG_BANDA" } )
			
			if dtos(dDatAnalise) >= dtos(PLSAUTPDIR->BMG_DATDE)
				
				if PLSAUTPDIR->BMG_VALUS > 0
					nRef := PLSAUTPDIR->BMG_VALUS
				endIf
				
				if PLSAUTPDIR->BMG_VLRPAG > 0	
					nRef := PLSAUTPDIR->BMG_VLRPAG
				endIf
					
			else
				
				if PLSAUTPDIR->BMG_VALUSA > 0
					nRef := PLSAUTPDIR->BMG_VALUSA
				endIf
				
				if PLSAUTPDIR->BMG_VLRPGA > 0	
					nRef := PLSAUTPDIR->BMG_VLRPGA
				endIf
					
			endIf
			
			nBanda 		:= PLSAUTPDIR->BMG_BANDA
			nBandaRec 	:= 0
			
			if nRef > 0 .or. ( lPorteMed .and. nBanda > 0 )
				
				lOk       := .t.
				cAlias    := "BMG"
				aVigAtu	  := { cAlias, PLSAUTPDIR->BMG_DATDE, ctod("") }
				
			endIf
			
		endIf
		
		PLSAUTPDIR->(dbCloseArea())
		
	endIf
	
	//B29 - Busco na nova tabela de precos
	B29->(dbSetOrder(1))
	if !lOk .and. B29->(msSeek(xFilial("B29")+cCodRda+cCodInt))
		
		while ! B29->( eof() ) .and. B29->(B29_CODIGO+B29_CODINT) == cCodRda+cCodInt
			
			// Faz a analize da vigencia.
			if PLSINTVAL("B29","B29_VIGINI","B29_VIGFIN",dDatAnalise)
				
				// Trata amarração com a nova tabela de preço/valorização.
				if ! empty(B29->B29_TABPRE)
					
					__XaRetTabPre := eval(__XbRetTabPre,B29->B29_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B29',cEspec,cCodUnd, lCobCoPart)
					
					if __XaRetTabPre[1]
						
						// Valor em real para pagamento
						if __XaRetTabPre[2][29] > 0  .and. ! lCobCoPart
							nRef := __XaRetTabPre[2][29]
						endIf
						
						// Valor em real para recebimento
						if __XaRetTabPre[2][30] > 0 .and. lCobCoPart
							nRef := __XaRetTabPre[2][30]
						endIf
						
						exit
							
					endIf
					
				endIf
				
			endIf
			
		B29->( dbSkip() )
		endDo
		
		if nRef > 0 .or. ( lPorteMed .and. nBanda > 0 )
		
			lOk		:= .t.
			cAlias 	:=  "B29"
			aVigAtu	:= { cAlias, B29->B29_VIGINI, B29->B29_VIGFIN }
			
		endIf
	
	endIf
	
	//Busco o valor de referencia da BD4
	if ! lOk .and. nRefOri > 0
	
		lOK		:= .t.
		nRef	:= nRefOri
		cAlias	:= "BD4"
		
		aVigAtu	:= { cAlias, dVigIni, dVigFim }
		
	endIf
	
	//Esta definido como calculado, mais nao achou valor em nenhum nivel,
	//entao se tiver apresentado vou considerar ele                      
	
	BD3->(dbSetOrder(1))
	if ! empty(cCodUnd) .and. BD3->(msSeek(xFilial("BD3")+cCodUnd))
		lVlrapr := iIf(BD3->BD3_TIPVAL == "2", .t., .f.)
	endIf
	
	//para entrar aqui a referencia na TDE tem que estar igual a 0 e Ser unidade do tipo Informada
	if ! lOK .and. nVlrApr > 0 .and. lVlrapr

		lOK    := .t.
		nRef   := nVlrApr
		cAlias := "VAP"

		aVigAtu	:= { cAlias, dVigIni, dVigFim }
		
	endIf
		
	//procura por descontos no nivel da rda (BCK)						
	BCK->(dbSetOrder(1))
	if nDesconto == 0
		
		if BCK->(msSeek(xFilial("BCK")+cCodRda+cCodInt+cCodLoc+cCodUnd)) .and. BCK->BCK_DESCON > 0
			nDesconto := BCK->BCK_DESCON
		endIf
		
	endIf
	
	if existBlock("PLSALTRE")
		
		aRetPtoEnt := execBlock("PLSALTRE",.f.,.f.,{nRef,cAlias,lOK,lInformada,cCodRda,cCodInt,cCodLoc,cEspec,cRegAte,lCobCoPart,cCodPro,cCodUnd,dDatAnalise,cCodPad})
		
		nRef    := aRetPtoEnt[1]
		cAlias  := aRetPtoEnt[2]
		
		if !lOK .and. nRef > 0
			
			lOK 	:= .t.
			aVigAtu	:= {cAlias, dVigIni, dVigFim }
			
		endIf
		
	endIf
	
	//Aplica o desconto se ele existir								
	if nDesconto > 0
		nRef := ( nRef - ( nRef * nDesconto ) / 100 )
	endIf
	
	
	//Aplica o acrescimo se ele existir								
	if nAcrescimo > 0
		nRef := ( nRef + ( nRef * nAcrescimo ) / 100 )
	endIf
	
endIf

//[11] - utilizou horario especial ?
aadd(aRetRea,{ round(nRef, nDecREF ), cAlias, round(nRef, nDecCOF ), if(cConsFt == "1" .and. ! lInformada ,round( (nRef * nFatMul), nDecBAS ) * nQtd, round(nRef, nDecBAS ) * nQtd ),0, nFatMul, getNewPar("MV_SIMB1","R$"),0,0,"0",'0'})

aReturn := { lOK, cMsg, cCodCri, aRetRea, aVigAtu }

return(aClone(aReturn))

/*/{Protheus.doc} PLSRETTCR
Retorna o tempo cirurgico  

@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSRETTCR(paramixb)
local nQtd       	:= paramixb[1]
local dDatAnalise 	:= paramixb[4]
local cCodPad		:= paramixb[9]
local cCodInt    	:= paramixb[6]
local cCodTab    	:= paramixb[8]
local nFatMul    	:= paramixb[20]
local cConsFt    	:= paramixb[21]
local nCatHos    	:= paramixb[37]
local cCodRDA    	:= paramixb[5]
local cCodLoc    	:= subStr(paramixb[7],1,3)
local cEspec     	:= paramixb[13]
local cCodPro    	:= paramixb[10]
local cHorPro    	:= paramixb[33]                                     
local dDatPro    	:= paramixb[40] //mudar aqui
local cSQL
local nVlrTCRea  	:= 0
local nVlrTCAcu  	:= 0
local lOK                
local cMsg
local cCodCri
local aRetTC     	:= {}
local nPorteCir  	:= 0
local cCodProPrin	:= ""
local cCodPadPrin	:= ""
local aCodProAcu 	:= paramixb[28]
local nFor
local nOrdBR8    	:= BR8->(indexOrd())
local nRecBR8    	:= BR8->(recno())
local cAlias     	:= ""
local aRetTabPre
local cPadInt    	:= paramixb[29]                                     
local cCdProduto 	:= iIf(len(paramixb[19])>0, paramixb[19,11], "")
local cOpeOri    	:= iIf(len(paramixb[19])>0, paramixb[19,45], "")
local cModPag    	:= paramixb[15]
local cCodEmp    	:= iIf(len(paramixb[19])>0, subStr(paramixb[19,2],atCodEmp[1],atCodEmp[2]), "")
local cEmpNaoCons	:= getNewPar("MV_PLSENCT","")
local nForBE9    	:= 1
local nNiveis    	:= 0     
local cChave
local cCodAux    	:= ""
local lCobCoPart 	:= paramixb[25]      
local lFoundBE9  	:= .f.    
local cNameBE9   	:= BE9->(retSqlName("BE9"))
local aRdas	  	 	:= paramixb[34]
local cCodUnd 	 	:= paramixb[35]
local lReembolso 	:= paramixb[36]
local dVigIni	 	:= ctod("")
local dVigFim	 	:= ctod("")
local aVigAtu		:= {}
local nDecREF		:= iIf( !lCobCoPart,PLGetDec('BD7_REFTDE'),PLGetDec('BD7_RFTDEC'))
local nDecCOF		:= iIf( !lCobCoPart,PLGetDec('BD7_COEFUT'),PLGetDec('BD7_COEFPF'))
local nDecBAS		:= iIf( !lCobCoPart,PLGetDec('BD7_VLRBPR'),PLGetDec('BD7_VLRBPF'))

if __cCdTbPd <> cCodPad .or. len(__aNiveis) == 0
	__cCdTbPd := cCodPad
	__aNiveis := PLSESPNIV(cCodPad)
endIf	
nNiveis := (__aNiveis[1]+1)

nPos := aScan(aRdas,{ |x| allTrim(x[1]) == allTrim(cCodUnd) })		

if nPos > 0
	nFatMul := iIf( len(aRdas[nPos])>= 10,iIf(aRdas[nPos,10]<>"0",nFatMul,1) ,nFatMul	)
endIf	

if ( len(aCodProAcu) > 0 )  .and. ( ! cCodEmp $ cEmpNaoCons ) 

   BR8->(dbSetOrder(1))

   for nfor := 1 to len(aCodProAcu)

       cCodProPrin := aCodProAcu[nFor,2]
       cCodPadPrin := aCodProAcu[nFor,1]
       
       if dtos(aCodProAcu[nFor,4])+aCodProAcu[nFor,5] == dtos(dDatpro)+cHorPro
          
          if BR8->(msSeek(xFilial("BR8")+cCodPadPrin+cCodProPrin)) .and. BR8->BR8_TMPCIR > nPorteCir
             nPorteCir := BR8->BR8_TMPCIR
          endIf
             
       endIf
          
   next
   
   BR8->(dbSetOrder(nOrdBR8))
   BR8->(dbGoTo(nRecBR8))
   
endIf   

if nCatHos > 0 .and. nPorteCir > 0

   	cSQL := "SELECT BTM_COEFIC, BTM_VLRREA FROM " + retSqlName("BTM") + " WHERE "
   	cSQL += "BTM_FILIAL = '" + xFilial("BTM") + "' AND "
   	cSQL += "BTM_CODINT = '" + cCodInt + "' AND "
   	cSQL += "BTM_CODTAB = '" + cCodTab + "' AND "
   	cSQL += "BTM_CATHOS = '" + allTrim(str(nCatHos)) + "' AND "
   	cSQL += "BTM_SEQPOR = " +  allTrim(str(nPorteCir)) + " AND "
   	cSQL += "D_E_L_E_T_ = ' ' "

	dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLstrbTC",.f.,.t.)
  	
   	if PLstrbTC->(eof())
      	lOK := .f.
   	else
		
		plsTField("PLSAUTPDIR",.f.,{ "BTM_VLRREA" } )
		
      	lOk       := .t.
      	nVlrTCRea := PLstrbTC->BTM_VLRREA
      	cAlias    := "BTM"
		aVigAtu	  := { cAlias, dVigIni, dVigFim }
		
   	endIf

   	PLstrbTC->(dbCloseArea())
   	
endIf       

//RDA X local X Especialidade X Produto X Procedimento

if ! lOK

  	if ! lFoundBE9
  	
  		cSQL := "SELECT R_E_C_N_O_ REC FROM "+cNameBE9+" WHERE "
    	cSQL += "BE9_FILIAL = '" + xFilial("BE9") + "' AND "
     	cSQL += "BE9_CODIGO = '" + cCodRDA + "' AND "
      	cSQL += "BE9_CODINT = '" + cCodInt + "' AND "
       	cSQL += "BE9_CODLOC = '" + cCodLoc + "' AND "
       	cSQL += "BE9_CODESP = '" + cEspec  + "' AND "
       	cSQL += "BE9_CODPLA = '" + cCdProduto + "' AND "
       	cSQL += "BE9_CODPAD = '" + cCodPad + "' AND "
               
		cSQL += PLREQNI("BE9", "BE9_CODPRO", __aNiveis[2], allTrim(cCodPro))
               
        cSQL += "( '" + dtos(dDatAnalise)+"' >= BE9_VIGDE  OR BE9_VIGDE  = '' ) AND "
        cSQL += "( '" + dtos(dDatAnalise)+"' <= BE9_VIGATE OR BE9_VIGATE = '' ) AND "
               
        cSQL +=  cNameBE9 + ".D_E_L_E_T_ = ' ' "
               
		dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
               
        if ! PLSAUTPDIR->(eof())                           
        	BE9->(dbGoTo(PLSAUTPDIR->(REC)))
         	lFoundBE9 := .t.
        else
           	if existBlock("PLSBE9SK")
            	execBlock("PLSBE9SK",.f.,.f.,{cCodRda,cCodInt,cCodLoc,cEspec,cCdProduto,cCodPad,cCodAux,nForBE9})
            endIf  
                
        endIf
     	PLSAUTPDIR->(dbCloseArea())
	endIf
              
	if (BE9->(found()) .or. lFoundBE9) .and. BE9->BE9_ATIVO <> "0" 
	  	
	  	if BE9->BE9_VALREA > 0 .and. ! lCobCoPart
			 nVlrTCRea	:= BE9->BE9_VALREA
	  	elseIf BE9->BE9_VLRECT > 0 .and. lCobCoPart
			 nVlrTCRea	:= BE9->BE9_VLRECT
		endIf
	  
	endIf
      
	if nVlrTCRea > 0 
		lOK		:= .t.
		cAlias	:= "BE9"
		aVigAtu	:= { cAlias, BE9->BE9_VIGDE, BE9->BE9_VIGATE }
	endIf
	
endIf   

//procurar na rda x procedimentos autorizados...
if ! lOK

   BC0->(dbSetOrder(2))
   if BC0->(msSeek(xFilial("BC0")+cCodRda+cCodInt+cCodLoc+cEspec+cCodPad+cCodPro))

    	while !BC0->(eof()) .and. !lOK .and. BC0->(BC0_FILIAL+BC0_CODIGO+BC0_CODINT+BC0_CODLOC+BC0_CODESP+BC0_CODPAD+BC0_CODOPC) == xFilial("BC0")+cCodRda+cCodInt+cCodLoc+cEspec+cCodPad+cCodPro 
			
			//Somente seto o flag se a data estiver na vigencia definida		
			           	 	             
		     if (empty(BC0->BC0_VIGDE)  .or. BC0->BC0_VIGDE  <= dDatAnalise) .and. (empty(BC0->BC0_VIGATE) .or. BC0->BC0_VIGATE >= dDatAnalise) 
		         
		        if empty(BC0->BC0_DATBLO) .or. BC0->BC0_DATBLO > dDatAnalise
		        	
		        	lOK       	:= .t.
				    cAlias    	:= "BC0"
				    nVlrTCRea 	:= BC0->BC0_VALREA	
				    aVigAtu		:= { cAlias, BC0->BC0_VIGDE, BC0->BC0_VIGATEE }
				    					
          		endIf
			    
			 endIf   
			        	
         	BC0->(dbSkip())
       	endDo
    	 	
   endIf 
     
endIf

//procurar na rda x tabela de precos...            
if ! lOK

   aRetTabPre := PLSTABPRE(cCodInt,cCodRda,"",cCodPad,cCodPro,dDatPro,cPadInt,cCdProduto,cOpeOri,cCodLoc,lReembolso)

   if len(aRetTabPre) > 0
   
      if aRetTabPre[1] 
		 
		 // Pre-Pagamento
         if allTrim(cModPag) == "1" 
            nVlrTCRea := aRetTabPre[2,6] 
         else                                
            nVlrTCRea := aRetTabPre[2,2] 
         endIf   

         if nVlrTCRea > 0
            cAlias    := aRetTabPre[3] 
            lOk       := .t.
            
            if len(aRetTabPre)>= 4
            	aVigAtu	 := { cAlias, aRetTabPre[4][2] ,aRetTabPre[4][3] }
            else
            	aVigAtu	 := { cAlias, dVigIni, dVigFim }
            endIf
            
         endIf
            
      endIf
         
   endIf
   
endIf

if ! lOK

   PLSPOSGLO(PLSINTPAD(),__aCdCri063[1],__aCdCri063[2])

   cCodCri := __aCdCri063[1]
   cMsg    := cCodCri+" - "+PLSBCTDESC()
   
else
   
   lOk	:= .t.
   
   if cConsFt == "1"
      nVlrTCAcu := ( nVlrTCRea * nFatMul )
   else
      nVlrTCAcu := nVlrTCRea
   endIf   
   
   //[11] - utilizou horario especial ?
   aadd(aRetTC, { round(nVlrTCAcu, nDecREF ), cAlias, round(nVlrTCAcu, nDecCOF ), round(nVlrTCAcu, nDecBAS ) * nQtd, 0, nFatMul, "Tmp Cirurgico", 0, 0, "0", "0" } )
   
endIf          

return( { lOK, cMsg, cCodCri, aRetTC, aVigAtu } )

/*/{Protheus.doc} PLSCALDP
Calcula o Doppler 

@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSRETCDP
local cCodInt  		:= paramixb[6]
local nQtd     		:= paramixb[1]
local nRef     		:= paramixb[2]
local cProRel  		:= paramixb[26] 
local nPrPrRl  		:= paramixb[27] 
local nFatMul  		:= paramixb[20]
local cConsFt  		:= paramixb[21]
local aValAcu  		:= paramixb[28]                                     
local cPadInt  		:= paramixb[29]                                     
local cRegAte  		:= paramixb[30]                                     
local cPadCon  		:= paramixb[31]                                     
local cCodPad  		:= paramixb[9]
local cCodPro  		:= paramixb[10]
local cMes     		:= paramixb[11]
local cAno     		:= paramixb[12]
local cCodRDA  		:= paramixb[5]
local cEspec   		:= paramixb[13]
local cSubEsp  		:= paramixb[14]
local cCodLoc  		:= subStr(paramixb[7],1,3)
local dDatAnalise  	:= paramixb[4]
local aDadUsr  		:= paramixb[19]
local nVlrApr  		:= paramixb[17]
local lCobCoPart 	:= paramixb[25]
local aQtdPer  		:= paramixb[32]                                     
local cHorPro  		:= paramixb[33]                                     
local aRdas    		:= paramixb[34]                                     
local cCodUnd  		:= paramixb[35]
local aRetDOP  		:= {}
local cAlias   		:= "BD4"
local cMsg    		:= ""
local cCodCri 		:= ""
local lOk     		:= .t.
local nPos      	:= 0
local aVetVal      	:= {}
local nValInt  		:= 0         
local nValCalc 		:= 0
local aValorEvR		:= {}
local aAux			:= {}
local nAux			:= 0
local nFor			:= 0
local cMVPLSUNCD 	:= getNewPar("MV_PLSUNCD","FIL")
local nDecREF		:= iIf( !lCobCoPart,PLGetDec('BD7_REFTDE'),PLGetDec('BD7_RFTDEC'))
local nDecCOF		:= iIf( !lCobCoPart,PLGetDec('BD7_COEFUT'),PLGetDec('BD7_COEFPF'))
local nDecBAS		:= iIf( !lCobCoPart,PLGetDec('BD7_VLRBPR'),PLGetDec('BD7_VLRBPF'))

nPos := aScan(aRdas,{ |x| allTrim(x[1]) == allTrim(cCodUnd) })	
	
if nPos > 0
	nFatMul := iIf( len(aRdas[nPos])>= 10,iIf(aRdas[nPos,10] <> "0",nFatMul,1) ,nFatMul	)
endIf

nPos := aScan(aValAcu,{ |x| x[1]+x[2] == cCodPad+cProRel })

if nPos > 0 //veio o valor acumulado... e achei ele p o procedimento atual...
	
	aVetVal  := aValAcu[nPos,3]
   
	aAux := aClone(aVetVal[1])
	for nAux := 1 to len(aAux) 
	
		if ! (allTrim(aAux[nAux,1]) $ cMVPLSUNCD)
	
			for nfor := 1 to len(aAux[nAux,5])
				nValInt += aAux[nAux,5,nFor,4]
			next
			    
		endIf
		   
	next
	
endIf

nValCalc := (nValInt * nPrPrRl) / 100

//[11] - utilizou horario especial ?
aadd(aRetDOP,{ round(nValCalc, nDecREF ), cAlias, round(nPrPrRl, nDecCOF ), round(nValCalc, nDecBAS ), round(nValCalc, nDecBAS ), nFatMul,"%",0,0,"0",'0'})

return({lOK,cMsg,cCodCri,aRetDOP})

/*/{Protheus.doc} PLSTABPRE
Retorna o valor de um evento baseado na tab de preco BC6

@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSTABPRE(	cCodInt,cCodRda,cTabPre,cCodPad,cCodPro,dDatAnalise,cPadInt,cCdProduto,cOpeOri,cCodLoc,lCobCoPart,cRegAte,cFinAte,cCodTab,lReembolso,lBC5)
local aRetFun 	:= {.f.,{}}
local cSQL    	:= ""                                                                                            
local nfor    	:= 1   
local lTabEsp   := ! empty(cTabPre)              
local nNiveis 	:= 0
local nUSPCO  	:= 0
local nVRPCO  	:= 0
local nUSRCO  	:= 0
local nVRRCO  	:= 0
local nUSPPP  	:= 0
local nVRPPP  	:= 0
local nUSRPP  	:= 0
local nVRRPP  	:= 0
local aDados  	:= {}
local nPos	  	:= 0
local nRecno  	:= 0
local nBanRe  	:= 0
local nBanPa  	:= 0
local nUCO	  	:= 0
local lContinua	:= .t.
local lRet		:= .f.
local nDesconto	:= 0
local nAcrescimo:= 0
local cTabVlr	:= ""
local nRef		:= 0
local __XaRetTabPre	:= {.f.,{}}
local cAlias			:= ""

default cPadInt    	:= ""
default dDatAnalise	:= dDataBase
default cCdProduto 	:= ""
default cOpeOri	   	:= ""
default cCodLoc		:= ""
default cRegAte		:= ""
default cFinAte		:= ""
default cCodTab		:= ""
default lReembolso	:= .f.
default lBC5			:= .t.
default lCobCoPart    := .F.

if __cCdTbPd <> cCodPad .or. len(__aNiveis) == 0
	__cCdTbPd := cCodPad
	__aNiveis := PLSESPNIV(cCodPad)
endIf	
nNiveis := (__aNiveis[1]+1)

if existBlock("PLSFIATE")
   cFinAte := execBlock("PLSFIATE",.f.,.f.,{cFinAte})
endIf

//Procura no item da tabela...                                   
if lContinua
	
	aDados := {}
	 
  	if ! existBlock('PLSSELBC6')
		cSQL := "SELECT BC6_CODACO,BC6_CODPLA,BC6_CODOPE, R_E_C_N_O_ REG "
  	else 
    	cSQL := execBlock('PLSSELBC6',.f.,.f.,{cSql})
  	endIf      
	
	cSQL += "FROM " + retSqlName("BC6") + " WHERE "
	cSQL += "BC6_FILIAL = '" + xFilial("BC6") + "' AND "
	cSQL += "BC6_CODINT = '" + cCodInt + "' AND "
	cSQL += "BC6_CODRDA = '" + cCodRDA + "' AND "
	cSQL += "BC6_CODPAD = '" + cCodPad + "' AND "
	
	cSQL += PLREQNI("BC6", "BC6_CODPRO", __aNiveis[2], allTrim(cCodPro))
	
	cSQL += " ( "
	cSQL += " ( '"+dtos(dDatAnalise)+"' >= BC6_VIGINI ) AND "
	cSQL += " ( ( '"+dtos(dDatAnalise)+"' <= BC6_VIGFIM OR BC6_VIGFIM = '' ) OR ( BC6_VIGINI = '' AND BC6_VIGFIM = '' ) ) "
	cSQL += " ) AND " 
	
	if existBlock('PLSQRYBC6')
		cSQL += execBlock('PLSQRYBC6',.f.,.f.)			
	endIf 
	
	cSQL += "D_E_L_E_T_ = ' ' "		
	cSQL += "ORDER BY BC6_FILIAL,BC6_CODACO,BC6_CODPLA"
	
	dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSTABPRE",.f.,.t.)
	
	if ! PLSTABPRE->(eof())
		while ! PLSTABPRE->(eof()) 	
			aadd(aDados,{allTrim(PLSTABPRE->BC6_CODACO),PLSTABPRE->BC6_CODPLA,PLSTABPRE->REG,allTrim(PLSTABPRE->BC6_CODOPE)})
			PLSTABPRE->(dbskip())
		enddo	
	endIf
	PLSTABPRE->(dbCloseArea())

	//Plano (preenchido) e Acomodacao (preenchido) e Cod Operadora (preenchido)|
	nPos := aScan(aDados,{|x| allTrim(x[1]) == allTrim(cPadInt) .and. allTrim(x[2]) == allTrim(cCdProduto) .and. allTrim(x[4]) == allTrim(cOpeOri)})
	
	if nPos > 0
		nRecno := aDados[nPos,3]
	endIf

	//Plano (preenchido) e Acomodacao (branco) e Cod Operadora (preenchido)	 
	if nRecno == 0
		
		nPos := aScan(aDados,{|x| empty(x[1]) .and. allTrim(x[2]) == allTrim(cCdProduto) .and. allTrim(x[4]) == allTrim(cOpeOri)})
		
		if nPos > 0
			nRecno := aDados[nPos,3]
		endIf
		
		//Plano (branco) e Acomodacao (preenchido) e Cod Operadora (preenchido)  
		
		if nRecno == 0
		
			nPos := aScan(aDados,{|x| allTrim(x[1]) == allTrim(cPadInt) .and. empty(x[2]) .and. allTrim(x[4]) == allTrim(cOpeOri)})
		
			if nPos > 0
				nRecno := aDados[nPos,3]
			endIf
			
			//Plano (preenchido) e Acomodacao (preenchido) Cod Operadora (branco)    
			
			if nRecno == 0
				nPos := aScan(aDados,{|x| allTrim(x[1]) == allTrim(cPadInt) .and. allTrim(x[2]) == allTrim(cCdProduto) .and. empty(x[4]) })
				
				if nPos > 0
					nRecno := aDados[nPos,3]
				endIf
				
				//Plano (preenchido) e Acomodacao (branco) Cod Operadora (branco)        
				
				if nRecno == 0
				
					nPos := aScan(aDados,{|x| empty(x[1]) .and. allTrim(x[2]) == allTrim(cCdProduto) .and. empty(x[4]) })
				
					if nPos > 0
						nRecno := aDados[nPos,3]
					endIf
					
					//Plano (branco) e Acomodacao (preenchido) Cod Operadora (branco)        
					
					if nRecno == 0
						
						nPos := aScan(aDados,{|x| allTrim(x[1]) == allTrim(cPadInt) .and. empty(x[2]) .and. empty(x[4]) })
						
						if nPos > 0
							nRecno := aDados[nPos,3]
						endIf
						
						//Plano (branco) e Acomodacao (branco) Cod Operadora (preenchido)        
						
						if nRecno == 0
							nPos := aScan(aDados,{|x| empty(x[2]) .and. empty(x[1]) .and. allTrim(x[4]) == allTrim(cOpeOri)  })
							if nPos > 0
								nRecno := aDados[nPos,3]
							endIf
							
							//Plano (branco) e Acomodacao (branco) Cod Operadora (branco)            
							
							if nRecno == 0
								nPos := aScan(aDados,{|x| empty(x[1]) .and. empty(x[2]) .and. empty(x[4]) })
								if nPos > 0
									nRecno := aDados[nPos,3]
								endIf
								
							endIf
							
						endIf
						
					endIf
					
				endIf
				
			endIf
			
		endIf
		
	endIf
	
	if nRecno > 0
	
		BC6->(dbGoTo(nRecno))
	
		nUSPCO  := BC6->BC6_USPCO
		nVRPCO  := BC6->BC6_VRPCO
		nUSRCO  := BC6->BC6_USRCO
		nVRRCO  := BC6->BC6_VRRCO
		nUSPPP  := BC6->BC6_USPPP
		nVRPPP  := BC6->BC6_VRPPP
		nUSRPP  := BC6->BC6_USRPP
		nVRRPP  := BC6->BC6_VRRPP
		nBanRe  := BC6->BC6_BANDAR
		nBanPa  := BC6->BC6_BANDAP
		nUCO	:= BC6->BC6_UCO

		if BC6->BC6_PERDES > 0
  			nDesconto := BC6->BC6_PERDES
     	endIf
     	
    	if BC6->BC6_PERACR > 0
        	nAcrescimo := BC6->BC6_PERACR
		endIf      
		
		if (nUSPCO + nVRPCO + nUSRCO + nVRRCO + nUSPPP + nVRPPP + nUSRPP + nVRRPP + nBanRe + nBanPa + nUCO) > 0
			lRet 	  := .t.
			lContinua := .f.
		endIf
		
		cAlias 	:= "BC6"
		aVigAtu	:= {cAlias,BC6->BC6_VIGINI,BC6->BC6_VIGFIM}
		aRetFun := {lRet,{nUSPCO,nVRPCO,nUSRCO,nVRRCO,nUSPPP,nVRPPP,nUSRPP,nVRRPP,nBanRe,nBanPa,nDesconto,nAcrescimo,nRef,nUCO,0},cAlias,aVigAtu}
		
	endIf
	
	//Se olha a bc5 tb
	if lBC5
		
		//Se nao achou no item procura no cabecalho...                   
		
		if lContinua       
		   
			// Redefine as variaveis para que sejam atualizadas apenas aquelas que serão necessárias.
			nUSPCO  := 0; nVRPCO  := 0; nUSRCO  := 0
			nVRRCO  := 0; nUSPPP  := 0; nVRPPP  := 0       
			nUSRPP  := 0; nVRRPP  := 0; nBanRe  := 0
			nBanPa  := 0; nUCO	  := 0
			lRet	:= .f.
			
			BC5->(dbSetOrder(1))
			if BC5->(msSeek(xFilial("BC5") + cCodInt + cCodRda))
			
				while ! BC5->(eof()) .and. BC5->(BC5_FILIAL+BC5_CODINT+BC5_CODRDA) == xFilial("BC5")+cCodInt+cCodRda
					
					if ( lTabEsp .and. cTabPre == BC5->BC5_TABPRE ) .or. ( ! lTabEsp )
					
						if PLSINTVAL("BC5","BC5_DATINI","BC5_DATFIM",dDatAnalise) 
							                
							cTabVlr := iIf( ! lCobCoPart, BC5->BC5_TABPRE, BC5->BC5_TABREC)
							
							if ! empty(cTabVlr)
								
								__XaRetTabPre := eval(__XbRetTabPre, cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab)
								
								if __XaRetTabPre[1]
									
									if lCobCoPart

										if len(__XaRetTabPre[2][8]) > 0 .and. __XaRetTabPre[2][8][3] > 0
											nUSRCO  := __XaRetTabPre[2][8][3]	// Us Receber custod
											nUSRPP  := __XaRetTabPre[2][8][3]	// Us Receber Pre-Pag
										endIf

										if len(__XaRetTabPre[2]) >= 29
											nVRRCO  := __XaRetTabPre[2][32]		// Valor Receber custo.
											nVRRPP  := __XaRetTabPre[2][30]		// Valor Receber Pre-Pag.
										endIf

										if len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0			
											nUCO 	:= __XaRetTabPre[2][14][3]
										endIf
											
									else
										
										if len(__XaRetTabPre[2][8]) > 0 .and. __XaRetTabPre[2][8][3] > 0
											nUSPCO  := __XaRetTabPre[2][8][3]	// Us Pagar custo
										endIf
										
										if len(__XaRetTabPre[2]) >= 29
											nVRPCO  := __XaRetTabPre[2][31]		// Valor Pagar custo
											nVRPPP  := __XaRetTabPre[2][29]		// Valor Pagar Pre-Pag.
										endIf
										
										if len(__XaRetTabPre[2][14]) > 0 .and. __XaRetTabPre[2][14][3] > 0
											nUCO := __XaRetTabPre[2][14][3]
										endIf
										
									endIf
									
									// Valor da banda da US.
									if __XaRetTabPre[2][10] > 0
									
										if lCobCoPart
											nBanRe  := __XaRetTabPre[2][10]
											nBanPa  := 0
										else
											nBanRe  := 0
											nBanPa  := __XaRetTabPre[2][10]
										endIf
										
									endIf
		                            
									// Altera o valor da referencia do procedimento.
									if __XaRetTabPre[2][9] > 0
										nRef := __XaRetTabPre[2][9]
									endIf
											
									nDesconto  := 0
									nAcrescimo := 0
									
								endIf
								
							else
							
								
								nUSPCO  	:= BC5->BC5_VPCO	// Us Pagar custo
								nUSRCO  	:= BC5->BC5_VRCO	// Us Receber custo
								nVRPCO  	:= 0				// Valor Pagar custo
								nVRRCO  	:= 0				// Valor Receber custo.
										
								nUSPPP  	:= BC5->BC5_VPPP	// Us Pagar Pre-Pag
								nUSRPP  	:= BC5->BC5_VRPP	// Us Receber Pre-Pag
								nVRPPP  	:= 0				// Valor Receber Pre-Pag.
								nVRRPP  	:= 0				// Valor Receber Pre-Pag.
										
								nBanRe  	:= BC5->BC5_BANDAR
								nBanPa  	:= BC5->BC5_BANDAP
								nDesconto 	:= 0
								nAcrescimo 	:= 0
								
								nUCO  		:= BC5->BC5_UCO
								
							endIf
							
							if (nUSPCO + nVRPCO + nUSRCO + nVRRCO + nUSPPP + nVRPPP + nUSRPP + nVRRPP + nBanRe + nBanPa + nUCO) > 0
								lRet 	  := .t.
								lContinua := .f.
							endIf

							cAlias 		:= "BC5"
							aVigAtu		:= { cAlias, BC5->BC5_DATINI, BC5->BC5_DATFIM }
							aRetFun 	:= { lRet, { nUSPCO, nVRPCO, nUSRCO, nVRRCO, nUSPPP, nVRPPP, nUSRPP, nVRRPP, nBanRe, nBanPa, nDesconto, nAcrescimo, nRef, nUCO, 0}, cAlias, aVigAtu }
							
						endIf
						
					endIf
					
				BC5->(dbSkip())
				endDo
				
			endIf
			
		endIf
			
	endIf
	
endIf
                  
// Tratamento personalizado para a tabela de preço.
if existBlock("PLSTBRDA")     
	aRetFun := execBlock("PLSTBRDA",.f.,.f.,{cCodInt,cCodRda,cTabPre,cCodPad,cCodPro,dDatAnalise,cPadInt,cCdProduto,cOpeOri,cCodLoc,nUSPCO,nVRPCO,nUSRCO,nVRRCO,nUSPPP,nVRPPP,nUSRPP,nVRRPP,nBanRe,nBanPa,nDesconto,nAcrescimo,cAlias,lReembolso,nRef,cRegAte})		      
endIf

return(aRetFun)     

/*/{Protheus.doc} PLSCALUCO
Calcula Unidade de Custo Operacional UCO 

@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSCALUCO(paramixb)
local lOK        := .f.
local nBanda     := 0
local nUCO       := 0
local aRet		 := {}
local cCodInt    := paramixb[6]         
local nQtd       := paramixb[1]
local nRef       := paramixb[2]
local cMes       := paramixb[11]
local cOpeOri    := iIf(len(paramixb[19])>0, paramixb[19,45], "")
local cAno       := paramixb[12]
local cConsBd    := paramixb[38]                 
local lCobCoPart := paramixb[25]      
local cCodRDA    := paramixb[5]
local aRetUS     := {}
local cMsg
local cCodCri   
local nVlr       := 0
local cAlias     := ""
local nFatMul    := 1
local nVlrRea    := 0 //sempre zero                      
local lInterc
local cOpeInt                                                                 
local dDatAnalise:= paramixb[4]                                                      
local cCodPad    := paramixb[9]
local nNiveis    := 0     
local cCodPro    := paramixb[10]
local cModPag    := paramixb[15]
local cEspec     := paramixb[13]                  
local cCodUnd    := paramixb[35]                              
local cCdProduto := iIf(len(paramixb[19])>0, paramixb[19,11], "")
local nVlrApr    := paramixb[17]                                                 
local cREGGOP    := iIf(len(paramixb[19])>0, paramixb[19,63], "")
local cGRUOPE    := iIf(len(paramixb[19])>0, paramixb[19,64], "")
local nUSEspec   := paramixb[22]
local aRetInt	 := {}
local cRegPag	 := paramixb[44]
local cRegCob	 := paramixb[45]
local nValDef	 := 0
local aRdas		 := paramixb[34]  
local cFinAte    := iIf(len(paramixb)>= 47,paramixb[47],"")
local aRetReaprov:= {}               
local cCodLoc    := subStr(paramixb[7],1,3)
local cCodEsp    := paramixb[13]
local cCodEmp    := iIf(len(paramixb[19])>0, subStr(paramixb[19,2],atCodEmp[1],atCodEmp[2]),"")
local dDatPro	 := paramixb[40]
local cCodPla    := iIf(len(paramixb[19])>0,paramixb[19,11],"")
local nDecREF	 := iIf( !lCobCoPart,PLGetDec('BD7_REFTDE'),PLGetDec('BD7_RFTDEC'))
local nDecCOF	 := iIf( !lCobCoPart,PLGetDec('BD7_COEFUT'),PLGetDec('BD7_COEFPF'))
local nDecBAS	 := iIf( !lCobCoPart,PLGetDec('BD7_VLRBPR'),PLGetDec('BD7_VLRBPF'))
local lZeroUCO := getNewPar("MV_PLZEUCO",.f.)

if __cCdTbPd <> cCodPad .or. len(__aNiveis) == 0
	__cCdTbPd := cCodPad
	__aNiveis := PLSESPNIV(cCodPad)
endIf	

nNiveis := (__aNiveis[1]+1)

nPos := aScan(aRdas,{ |x| allTrim(x[1]) == allTrim(cCodUnd) })
if nPos > 0
	nFatMul := iIf( len(aRdas[nPos])>= 10,iIf(aRdas[nPos,10]<>"0",nFatMul,1) ,nFatMul	)
endIf	

if cConsBd <> "0"
	
	aRetInt := PLINTERC( iIf(!lCobCoPart,"1","2"), cCodRda, cOpeOri, cRegPag, cRegCob )
	lInterc := aRetInt[1]
	cOpeInt := aRetInt[2]  

	nBanda := PLSRTBANDA(cCodInt,cAno,cMes,lCobCoPart,lInterc,cOpeInt,dDatAnalise,nNiveis,__aNiveis,cCodPro,;
                     	 cModPag,cCodPad,cEspec,cCodUnd,cCdProduto,nVlrApr,iIf(cRegGop == "1",cGruOpe,""),nUseSpec,paramixb,cFinAte)
endIf                     
	
if !lOk

	aRet := PLSRTUCO(cCodInt,cAno,cMes,cCodRDA,cCodPad,cCodPro,cEspec,cCdProduto,lCobCoPart)
	
	if aRet[1][2] > 0 .or. (! empty(aRet[1][1]) .and. lZeroUCO) 
	
		// Trata Referencia e Banda vindas da nova tabela de valorizacao.
		if len(aRet[1]) > 2  
		  
			 // Trata Banda da tabela de preço/valorizacao
			if aRet[1][3] > 0
				nBanda  := aRet[1][3]
			endIf
			
			 // Trata Referencia da tabela de preço/valorizacao
			if aRet[1][4] > 0
				nRef	:= aRet[1][4]
			endIf
			
		endIf
		
		lOK     := .t.
		cAlias  := aRet[1][1]
		nValDef := aRet[1][2]
		nVlr    := (nValDef * nRef)
		
	endIf
	     
endIf 

// cConsBd = Considera Banda ? - Este parametro vem do cadastro de unidades de medida de saude (BD3).
if cConsBd == "1" .and. nBanda > 0
	nVlr := (nVlr * nBanda) / 100
endIf   

if lOK
	
	//[11] - utilizou horario especial ?
   aadd(aRetUS,{ round(nRef, nDecREF ), cAlias, round(nValDef, nDecCOF ), round(nVlr, nDecBAS ) * nQtd, round(nVlrRea, nDecBAS ), nFatMul,"UCO",0,nBanda,cConsBd,'0',nRef})
   
else
   
   PLSPOSGLO(PLSINTPAD(),__aCdCri034[1],__aCdCri034[2])
   
   cCodCri := __aCdCri034[1]
   cMsg    := cCodCri+" - "+PLSBCTDESC()
   
   //[11] - utilizou horario especial ?
   aadd(aRetUS,{0,"",0,0,0,0,"",0,0,"0",'0',0})
   
endIf

return({lOK,cMsg,cCodCri,aRetUS,nVlrRea})

/*/{Protheus.doc} PLSRTBANDA
Retorna a banda de calculo para a CBHPM 
@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSRTBANDA(cCodOpe,cAno,cMes,lCobCoPart,lInterc,cOpeInt,dDatAnalise,nNiveis,aNiveis,cCodPro,cModPag,cCodPad,cEspec,;
                    cCodUnd,cCdProduto,nVlrApr,cGRUOPE,nUSEspec,aParam,cFinAte)
local nBanda   	:= 0
local aArea		:= getArea()
local cTipo    	:= if(lCobCoPart,"1","2")
local cAlias	:= ""
local aRetFun	:= {}           
local aBanda   	:= {}

default aParam 	:= {}
default cFinAte	:= ""

if getNewPar("MV_PLBAUCO","0") == "1" .and. len(aParam) > 0

	aBanda := PLSRETUSNV(aParam,nil,.f.,nil,.t.)
	 
	if aBanda[1] .and. len(aBanda[4]) > 0 .and. aBanda[4][1][9] > 0  
		nBanda := aBanda[4][1][9] 
	    cAlias := aBanda[4][1][2]
	endIf
	
endIf

if lInterc .or. ! empty(cGRUOPE)
   
   aRetFun := PLSGRUOPE(cTipo,cOpeInt,dDatAnalise,nNiveis,aNiveis,cCodPro,cModPag,cCodPad,cEspec,cCodUnd,cCdProduto,nVlrApr,cGRUOPE,nUSEspec,nil,cFinAte)
   
   if len(aRetFun) >= 12
      nBanda := aRetFun[12]
      cAlias := "BGH"
   endIf   
   
endIf

if nBanda == 0 .and. BFM->(msSeek(xFilial("BFM")+cCodOpe+cAno+cMes)) .and. BFM->BFM_BANDA > 0
   nBanda	:= BFM->BFM_BANDA
   cAlias	:= "BFM"
endIf   

restArea(aArea)

if existBlock("PLSRTBND")

   nBanda := execBlock("PLSRTBND",.f.,.f.,{nBanda,cAlias,cCodOpe,cAno,cMes,lCobCoPart,lInterc,cOpeInt,dDatAnalise,nNiveis,aNiveis,cCodPro,cModPag,cCodPad,cEspec,;
                                            cCodUnd,cCdProduto,nVlrApr,cGRUOPE,nUSEspec})

endIf

return(nBanda)
    
/*/{Protheus.doc} PLSRTUCO
Retorna o UCO para a CBHPM 
@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSRTUCO(cCodInt,cAno,cMes,cCodRDA,cCodPad,cCodPro,cEspec,cCdProduto,lCobCoPart,lObsoleto)
local cAlias      	:= ""
local nUCO        	:= 0
local nBanda	  	:= 0
local nRef		  	:= 0
local aRet        	:= {}
local aRetUco	  	:= {}
local cCodLoc     	:= subStr(paramixb[7],1,3)
local cCodTab     	:= paramixb[8] 
local cSubEsp     	:= paramixb[14]
local cTipPre     	:= paramixb[18]
local cCodPla     	:= iIf(len(paramixb[19])>0, paramixb[19][11], "")
local cVersao     	:= iIf(len(paramixb[19])>0, paramixb[19][12], "")
local cCodEmp     	:= iIf(len(paramixb[19])>0, subStr(paramixb[19,2],atCodEmp[1],atCodEmp[2]),"")
local cConEmp     	:= iIf(len(paramixb[19])>0,paramixb[19,9], "")
local cVerCon     	:= iIf(len(paramixb[19])>0, paramixb[19,39], "")
local cSubCon     	:= iIf(len(paramixb[19])>0, paramixb[19,41], "")
local cVerSub     	:= iIf(len(paramixb[19])>0, paramixb[19,42], "")
local cOpeOri     	:= iIf(len(paramixb[19])>0, paramixb[19,45], "")
local dDatAnalise 	:= paramixb[4]
local cTipoUsr    	:= iIf(len(paramixb[19])>0, paramixb[19,8], "")
local cPadInt     	:= paramixb[29]
local cModPag     	:= paramixb[15]
local nOrdBFM     	:= BFM->(indexOrd())
local nRecBFM     	:= BFM->(recno())

local nOrdBC5     	:= BC5->(indexOrd())
local nRecBC5     	:= BC5->(recno())

local aArea			:= getArea()

local lFoundBB8		:= .f.
local nForBE9     	:= 1
local nfor        	:= 0 
local nForNiv	  	:= 0
local nNiveis     	:= 0  
local aOrdensNiv  	:= {}
local cTabVlr	  	:= ""
local cRegAte  	  	:= paramixb[30]                                     
local cTabPre 	  	:= ""
local lTabEsp 	  	:= .f.
local lRet			:= .f.
local nBmb		  	:= 0
local nTab		  	:= 0
local aTabs			:= {}
local cCodUnd     	:= paramixb[35]
local cEspec     	:= paramixb[13]
local cFinAte     	:= paramixb[47]
local __XaRetTabPre	:= {.f.,{}}
local lReembolso 	:= paramixb[36]
local nUSEspec   	:= paramixb[22]
local aVigAtu		:= {}
local dVigIni	 	:= ctod("")
local dVigFim	 	:= ctod("")
local cNameBS0		:= BS0->(retSqlName("BS0"))
local lZeraTudo 	:= (getNewPar("MV_PLSGUI0","0") == "1")	// Rever este conceito.

default lObsoleto 	:= .f.
default lCobCoPart  := .F.

if __cCdTbPd <> cCodPad .or. len(__aNiveis) == 0
	__cCdTbPd := cCodPad
	__aNiveis := PLSESPNIV(cCodPad)
endIf	
nNiveis := (__aNiveis[1]+1)

BE9->(dbSetOrder(1))
BBI->(dbSetOrder(1))
BC6->(dbSetOrder(1))
BC5->(dbSetOrder(1))
BAX->(dbSetOrder(1))
BB8->(dbSetOrder(1))  
BAQ->(dbSetOrder(1))
BMF->(dbSetOrder(1))
BMI->(dbSetOrder(1))
BMH->(dbSetOrder(1))
BMM->(dbSetOrder(1))
BML->(dbSetOrder(1))
BMD->(dbSetOrder(1))
BMB->(dbSetOrder(1))

/*                                                               
===> Niveis que permitem parametrização da tabela de valorização.

BS0 - Produto X Und X U.S                        	
BBI - RDA X local Atend X Especialidade X Planos...	
BMB - Operadora X Tipo de Prestador X U.S			

B24 - RDA X Tab Preços Generica						
BC5 - RDA X Tab Precos (Cabecalho)                  

B85 - Associacao X Classe X Tabela de Preco
B12 - Estados X Municipios (Estado)		
B13 - Estados X Municipios (Municipio)	
B30 - RDA X Planos						
*/

aOrdensNiv := { "BC0","BMI","BMH","BE9","BBI","BC6","BC5","BS9","BAX","BB8","BMG","BMF",;
        		"BMM","BML","BBM","BAQ","BME","BMD","BS0","BMC","BMB","B24","B30","B13","B12","B85","B29","BFM" }    
        		  
if existBlock("PLSONVPC")

	aOrdensNiv := execBlock("PLSONVPC",.f.,.f.,{aOrdensNiv,lCobCoPart,cCodRda,cOpeOri,"3"})
	
	if ! lZeraTudo
	
		if ValType(aOrdensNiv) == "A"
			if (nPosNiv := aScan(aOrdensNiv, "BFM")) == 0
				aadd(aOrdensNiv, "BFM")
			endIf
		else
			aOrdensNiv := {"BFM"}
		endIf
			
	endIf
	
endIf

BB8->(dbSetOrder(1))
lFoundBB8 := SeekBB8E(cCodRDA,cCodInt,cCodLoc)
 
for nForNiv := 1 to len(aOrdensNiv)
	
	if aOrdensNiv[nForNiv] $ "BE9"
		
		cSQL := " SELECT R_E_C_N_O_ REC, BE9_UCO, BE9_VIGDE, BE9_VIGATE "
		cSQL += "   FROM " + retSqlName("BE9") + " WHERE "
		cSQL += " BE9_FILIAL = '" + xFilial("BE9") + "' AND "
		cSQL += " BE9_CODIGO = '" + cCodRDA + "' AND "
		cSQL += " BE9_CODINT = '" + cCodInt + "' AND "
		cSQL += " BE9_CODLOC = '" + cCodLoc + "' AND "
		cSQL += " BE9_CODESP = '" + cEspec  + "' AND "
		cSQL += " BE9_CODPLA = '" + cCodPla + "' AND "
		cSQL += " BE9_CODPAD = '" + cCodPad + "' AND "
		cSQL += " BE9_UCO > 0 AND "
		
		cSQL += PLREQNI("BE9", "BE9_CODPRO", __aNiveis[2], allTrim(cCodPro))
		
		cSQL += " ( '" + dtos(dDatAnalise) + "' >= BE9_VIGDE  OR BE9_VIGDE  = '' ) AND "
		cSQL += " ( '" + dtos(dDatAnalise) + "' <= BE9_VIGATE OR BE9_VIGATE = '' ) AND "
		cSQL += " D_E_L_E_T_ = ' ' "
		
		dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
		
		if ! PLSAUTPDIR->(eof()) 

	 		plsTField("PLSAUTPDIR",.f.,{ "BE9_UCO","BE9_VIGATE","BE9_VIGATE" } )

			nUCO := PLSAUTPDIR->BE9_UCO
			
			if PLSRTPUC( {}, "BE9", @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, PLSAUTPDIR->BE9_VIGATE, PLSAUTPDIR->BE9_VIGATE )
				
				PLSAUTPDIR->(dbCloseArea())				
				exit
									
			endIf				
				
		endIf
		
		PLSAUTPDIR->(dbCloseArea())
		                             
	elseIf aOrdensNiv[nForNiv] $ "BS9"

		if ( ! lReembolso )
			
			if cTipoUsr == "2"
			
				cSql := "SELECT BS9_VIGDE,BS9_VIGATE,BS9_TABPRE FROM " + retSqlName("BS9") + " WHERE BS9_FILIAL = '"+xFilial("BS9")+"' "
				cSql += "AND BS9_SUBCON = '" + cCodInt + cCodEmp + cConEmp + cVerCon + cSubCon + cVerSub + "' "
				cSql += "AND BS9_CODUNI = '" + cCodUnd + "' "
				cSql += "AND D_E_L_E_T_ = ' ' "
				
				dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"TRBBS9",.f.,.t.)
			  	
			  	if !TRBBS9->(eof())
					plsTField("TRBBS9",.f.,{ "BS9_VIGDE","BS9_VIGATE" } )
				endIf
				
				while ! TRBBS9->( eof() )

					//Se a vigencia estiver dentro do limite parametrizado...			 
					if PLSINTVAL("TRBBS9","BS9_VIGDE","BS9_VIGATE",dDatAnalise)	
								
						if !lCobCoPart .and. ! empty(TRBBS9->BS9_TABPRE)
						
							__XaRetTabPre := eval(__XbRetTabPre,TRBBS9->BS9_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BS9',cEspec,cCodUnd, lCobCoPart)
							
							if PLSRTPUC(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, TRBBS9->BS9_VIGDE, TRBBS9->BS9_VIGATE)
								
								exit
								
							endIf
							
						endIf
						
					endIf
					
				TRBBS9->( dbSkip() )
				endDo
				
				TRBBS9->( dbCloseArea() )
			endIf
			
		endIf

	elseIf aOrdensNiv[nForNiv] $ "BBI"      
	
		//BBI_FILIAL, BBI_CODIGO, BBI_CODINT, BBI_CODLOC, BBI_CODESP, BBI_CODPRO, BBI_VERSAO
		if BBI->(msSeek(xFilial("BBI")+cCodRda+cCodInt+cCodLoc+cEspec+cCodPla+cVersao)) 
	
			while !BBI->( eof() ) .and. BBI->BBI_CODIGO+BBI->BBI_CODINT+BBI->BBI_CODLOC+BBI->BBI_CODESP+BBI->BBI_CODPRO+BBI->BBI_VERSAO == cCodRda+cCodInt+cCodLoc+cEspec+cCodPla+cVersao
                                          
				// Verifica se a parametrização esta ativa e se esta vigente.
				if BBI->BBI_ATIVO <> "0" .and. PLSINTVAL("BBI","BBI_VIGDE","BBI_VIGATE",dDatAnalise)
						
					// Trata amarração com a nova tabela de preço/valorizacao.
					cTabVlr := iIf(!lCobCoPart, BBI->BBI_TABPRE, BBI->BBI_TABREC)
								
					if ! empty(cTabVlr)
						
						__XaRetTabPre := eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BBI',cEspec,cCodUnd, lCobCoPart)
						
						if PLSRTPUC(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, BBI->BBI_VIGDE, BBI->BBI_VIGATE)
								
							exit
								
						endIf
						
					else				

						// Executa regra do modo antigo.
						nUCO 	:= BBI->BBI_UCO
						dVigIni := BBI->BBI_VIGDE
						dVigFim := BBI->BBI_VIGATE							

						if PLSRTPUC( {}, "BBI", @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, dVigIni, dVigFim )
							
							exit
									
						endIf				
						
					endIf
					
				endIf
				
			BBI->( dbSkip() )
			endDo
			
	  	endIf
	  	
	elseIf aOrdensNiv[nForNiv] $ "B30"
		
		if B30->(msSeek(xFilial("B30")+cCodRda+cCodInt+cCodPla+cVersao)) 
		
			while !B30->( eof() ) .and. B30->B30_CODIGO+B30->B30_CODINT+B30->B30_CODPRO+B30->B30_VERSAO == cCodRda+cCodInt+cCodPla+cVersao
                                          
				// Verifica se a parametrização esta ativa e se esta vigente.
				if B30->B30_ATIVO <> "0" .and. PLSINTVAL("B30","B30_VIGDE","B30_VIGATE",dDatAnalise)
						
					// Trata amarração com a nova tabela de preço/valorizacao.
					cTabVlr := iIf(!lCobCoPart, B30->B30_TABPRE, B30->B30_TABREC)
								
					if !empty(cTabVlr)
					
						__XaRetTabPre := eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B30',cEspec,cCodUnd, lCobCoPart)
						
						if PLSRTPUC(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, B30->B30_VIGDE, B30->B30_VIGATE)
								
							exit
								
						endIf
						
					else			
						
						// Executa regra do modo antigo.
						nUCO 	:= B30->B30_UCO
						dVigIni := B30->B30_VIGDE
						dVigFim := B30->B30_VIGATE							
						
						if PLSRTPUC( {}, "B30", @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, dVigIni, dVigFim )
							
							exit
									
						endIf				
					
					endIf
					
				endIf

			B30->( dbSkip() )
			endDo
			
	  	endIf
	  	
	elseIf aOrdensNiv[nForNiv] $ "BC0"
	
		cSQL := "SELECT BC0_UCO,BC0_PERACR, BC0_VALREA,BC0_PERDES,BC0_NIVEL,BC0_FORMUL,BC0_VALCH,BC0_EXPRES, BC0_VIGDE, BC0_VIGATE "
		cSQL += "FROM "+retSqlName("BC0")
		cSQL += " WHERE "
		cSQL += "BC0_FILIAL = '"+xFilial("BC0")+"' AND "
		cSQL += "BC0_CODIGO = '"+cCodRDA+"' AND "
		cSQL += "BC0_CODINT = '"+cCodInt+"' AND "
		cSQL += "BC0_CODLOC = '"+cCodLoc+"' AND "
		cSQL += "BC0_CODESP = '"+cEspec+"' AND "
		
		cSubEsp := iIf(! empty(cSubEsp), cSubEsp, "")
		
		cSQL += "BC0_CODSUB = '" + cSubEsp + "' AND "
		
		cSQL += PLREQNI("BC0", "BC0_CODOPC", __aNiveis[2], allTrim(cCodPro))
		
		cSQL += "( '"+dtos(dDatAnalise)+"' >= BC0_VIGDE  OR BC0_VIGDE  = '' ) AND "
		cSQL += "( '"+dtos(dDatAnalise)+"' <= BC0_VIGATE OR BC0_VIGATE = '' ) AND "
   		cSQL += "( BC0_DATBLO = ''  OR BC0_DATBLO > '"+dtos(dDatAnalise)+"' ) AND "
		
		cSQL +=  " D_E_L_E_T_ = ' ' "
		
		dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
	  	
		if ! PLSAUTPDIR->(eof()) 

			plsTField("PLSAUTPDIR",.f.,{ "BC0_UCO","BC0_VIGDE","BC0_VIGATE" } )
			
			nUCO := PLSAUTPDIR->BC0_UCO

			if PLSRTPUC( {}, "BC0", @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, PLSAUTPDIR->BC0_VIGDE, PLSAUTPDIR->BC0_VIGATE )
				PLSAUTPDIR->(dbCloseArea())
				exit		
			endIf				
			
		endIf
		
		PLSAUTPDIR->(dbCloseArea())
	
	elseIf aOrdensNiv[nForNiv] $ "BC6"
		
		cSQL := "SELECT BC6_UCO,BC6_PERDES,BC6_NIVEL,BC6_BANDAP,BC6_BANDAR,BC6_VIGINI, BC6_VIGFIM "
		cSQL += "FROM " + retSqlName("BC6")
		
		cSQL += " WHERE BC6_FILIAL = '" + xFilial("BC6") + "' AND "
		cSQL += "       BC6_CODINT = '" + cCodInt + "' AND "
		cSQL += "       BC6_CODRDA = '" + cCodRDA + "' AND "
		cSQL += "       BC6_CODPAD = '" + cCodPad + "' AND "
		
		cSQL += PLREQNI("BC6", "BC6_CODPRO", __aNiveis[2], allTrim(cCodPro))
		
		cSQL += "( '"+dtos(dDatAnalise)+"' >= BC6_VIGINI  OR BC6_VIGINI = '' ) AND "
		cSQL += "( '"+dtos(dDatAnalise)+"' <= BC6_VIGFIM OR BC6_VIGFIM = '' ) AND "
		cSQL +=  " D_E_L_E_T_ = ' ' "
		
		dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
		
		if ! PLSAUTPDIR->(eof()) 

			plsTField("PLSAUTPDIR",.f.,{ "BC6_UCO","BC6_BANDAP","BC6_BANDAR","BC6_VIGINI","BC6_VIGFIM" } )
			
			nUCO 		:= PLSAUTPDIR->BC6_UCO
			nBanda		:= PLSAUTPDIR->BC6_BANDAP
			nBandaRec	:= PLSAUTPDIR->BC6_BANDAR

			if PLSRTPUC( {}, "BC6", @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, PLSAUTPDIR->BC6_VIGINI, PLSAUTPDIR->BC6_VIGFIM )
				PLSAUTPDIR->(dbCloseArea())
				exit		
			endIf				
				
		endIf
		
		PLSAUTPDIR->(dbCloseArea())
		
	elseIf aOrdensNiv[nForNiv] $ "BC5"
	
		// Redefine as variaveis de controle
		cTabPre := ""
		lTabEsp := .f.
		
		// Verifica se existe tabela de preço no local de atendimento. Esse codigo se refere a tabela de preço X RDA BC5.
		if  lFoundBB8 .and. ! empty(BB8->BB8_TABPRE)
			cTabPre := BB8->BB8_TABPRE
			lTabEsp := .t.
		endIf
		
		// Verifica se existe tabela de preço especifica para esta RDA.
		BC5->(dbSetOrder(1))
		if BC5->( msSeek(xFilial("BC5") + cCodInt + cCodRda) )
			
			// Processa as vigencias.
			while ! BC5->(eof()) .and. BC5->(BC5_FILIAL+BC5_CODINT+BC5_CODRDA) == xFilial("BC5")+cCodInt+cCodRda
				
				// Testa regra de tabela especifica.
				if ( lTabEsp .and. cTabPre == BC5->BC5_TABPRE ) .or. ( ! lTabEsp )
					
					// Faz a analize da vigencia.
					if PLSINTVAL("BC5","BC5_DATINI","BC5_DATFIM",dDatAnalise)
						
						// Trata amarração com a nova tabela de preço/valorizacao.
						cTabVlr := iIf(!lCobCoPart, BC5->BC5_TABPRE, BC5->BC5_TABREC)
						
						if !empty(cTabVlr)
						
							__XaRetTabPre := eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BC5',cEspec,cCodUnd, lCobCoPart)
							
							if PLSRTPUC(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, BC5->BC5_DATINI, BC5->BC5_DATFIM)
								
								exit
								
							endIf
							
						else
						
							nUCO	:= BC5->BC5_UCO
							nBanda	:= BC5->BC5_BANDAP
							
							if PLSRTPUC( {}, "BC5", @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, BC5->BC5_DATINI, BC5->BC5_DATFIM )
								
								exit	
									
							endIf			
							
						endIf
						
					endIf
					
				endIf
				
			BC5->( dbSkip() )
			endDo
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BAX"
	
		//BAX_FILIAL, BAX_CODIGO, BAX_CODINT, BAX_CODLOC, BAX_CODESP, BAX_CODSUB
		cSubEsp := iIf(!empty(cSubEsp), cSubEsp, "")
	
		if BAX->(msSeek(xFilial("BAX") + cCodRda + cCodInt + cCodLoc + cEspec + cSubEsp))

			nUCO := BAX->BAX_UCO
			
			if PLSRTPUC( {}, "BAX", @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, BAX->BAX_VIGDE, dVigFim )
				exit
			endIf			
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BB8"
		
		if BB8->(msSeek(xFilial("BB8")+cCodRda+cCodInt+cCodLoc))
			
			nUCO := BB8->BB8_UCO
			
			if PLSRTPUC( {}, "BB8", @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, dVigIni, dVigFim )
				exit
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BBM"
	
		cSQL := "SELECT BBM_NIVEL,BBM_VALCH,BBM_VALREA,BBM_PERDES,BBM_PERACR, BBM_UCO, BBM_DATVAL "
		cSQL += " FROM " + retSqlName("BBM")
		cSQL += " WHERE BBM_FILIAL = '" + xFilial("BBM") + "' AND "
		cSQL += "       BBM_CODINT = '" + cCodInt + "' AND "
		cSQL += "       BBM_CODESP = '" + cEspec  + "' AND "
		cSQL += "       BBM_CODPAD = '" + cCodPad + "' AND "
		
		cSQL += PLREQNI("BBM", "BBM_CODPSA", __aNiveis[2], allTrim(cCodPro))
		
        cSQL += " BBM_ATIVO = '1' AND "
        cSQL += " (BBM_DATVAL = '' OR '" + dtos(dDataBase) + "' <= BBM_DATVAL) AND "
		
		cSQL += " D_E_L_E_T_ = ' ' "

		dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
		
		if ! PLSAUTPDIR->(eof()) 
		
			plsTField("PLSAUTPDIR",.f.,{ "BBM_UCO","BBM_DATVAL" } )
			
			nUCO := PLSAUTPDIR->BBM_UCO
			
			if PLSRTPUC( {}, "BBM", @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, dVigIni, PLSAUTPDIR->BBM_DATVAL)
				PLSAUTPDIR->(dbCloseArea())
				exit
			endIf
							
		endIf
			
		PLSAUTPDIR->(dbCloseArea())
		
	elseIf aOrdensNiv[nForNiv] $ "BAQ"
	
		//BAQ_FILIAL, BAQ_CODINT, BAQ_CODESP
		if BAQ->(msSeek(xFilial("BAQ")+cCodInt+cEspec))
			
			nUCO := BAQ->BAQ_UCO
			
			if PLSRTPUC( {}, "BAQ", @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, dVigIni, dVigFim)
				exit
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BMG"
	
		if cTipoUsr == "2"
		
			cSQL := "SELECT BMG_UCO,BMG_VLRPGA, BMG_NIVEL,BMG_VALUS, BMG_VALUSA, BMG_DATDE, BMG_VLRPAG "
			cSQL += " FROM "+retSqlName("BMG")
			cSQL += " WHERE "
			cSQL += "BMG_FILIAL = '"+xFilial("BMG")+"' AND "
			cSQL += "BMG_CODINT = '"+cCodInt+"' AND "
			cSQL += "BMG_CODEMP = '"+cCodEmp+"' AND "
			cSQL += "BMG_NUMCON = '"+cConEmp+"' AND "
			cSQL += "BMG_VERCON = '"+cVerCon+"' AND "
			cSQL += "BMG_SUBCON = '"+cSubCon+"' AND "
			cSQL += "BMG_VERSUB = '"+cVerSub+"' AND "
			cSQL += "BMG_TIPPRE = '"+cTipPre+"' AND "
			cSQL += "BMG_CODPAD = '"+cCodPad+"' AND "
			
			cSQL += PLREQNI("BMG", "BMG_CODPSA", __aNiveis[2], allTrim(cCodPro))
			
			cSQL += " D_E_L_E_T_ = ' ' "
			
			dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)

			if ! PLSAUTPDIR->(eof()) 

				plsTField("PLSAUTPDIR",.f.,{ "BMG_UCO","BMG_DATDE" } )
				
				nUCO := PLSAUTPDIR->BMG_UCO
				
				if PLSRTPUC( {}, "BMG", @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu,PLSAUTPDIR->BMG_DATDE, ctod(""))
					PLSAUTPDIR->(dbCloseArea())
					exit
				endIf
				
			endIf
			
			PLSAUTPDIR->(dbCloseArea())
				
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BMF"
	
		if BMF->(msSeek(xFilial("BMF")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cTipPre))
			
			nUCO := BMF->BMF_UCO
			
			if PLSRTPUC( {}, "BMF", @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, dVigIni, dVigFim )
				exit
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BMI"
	
		if BMI->(msSeek(xFilial("BMI")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodRda+cCodPad+cCodPro))
			
			nUCO := BMI->BMI_UCO
			
			if PLSRTPUC( {}, "BMI", @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, BMI->BMI_DATDE, dVigFim )
				exit
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BMH"
	
		if BMH->(msSeek(xFilial("BMH")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodRda))

			nUCO := BMH->BMH_UCO
			
			if PLSRTPUC( {}, "BMH", @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, BMH->BMH_DATDE, dVigFim )
				exit
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BMM"

		if BMM->(msSeek(xFilial("BMM")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cEspec+cCodPad+cCodPro))

			nUCO := BMM->BMM_UCO
			
			if PLSRTPUC( {}, "BMM", @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, BMM->BMM_DATDE, dVigFim)
				exit
			endIf

		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BML"
	
		if BML->(msSeek(xFilial("BML")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cEspec))

			nUCO := BML->BML_UCO
			
			if PLSRTPUC( {}, "BML", @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, BML->BML_DATDE, dVigFim)
				exit
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BME"
	
		cSQL := "SELECT BME_NIVEL,BME_VALUS, BME_VALUSA, BME_DATDE, BME_VLRPAG, BME_UCO,BME_VIGDE, BME_VIGATE, BME_VLRPGA "
		cSQL += " FROM "+retSqlName("BME")
		cSQL += " WHERE "
		
		cSQL += "BME_FILIAL = '"+xFilial("BME")+"' AND "
		cSQL += "BME_CODIGO = '"+cCodInt+cCodPla+"' AND "
		cSQL += "BME_VERSAO = '"+cVersao+"' AND "
		cSQL += "BME_TIPPRE = '"+cTipPre+"' AND "
		cSQL += "BME_CODPAD = '" + allTrim(cCodPad) + "' AND "
		
		cSQL += PLREQNI("BME", "BME_CODPSA", __aNiveis[2], allTrim(cCodPro))
		
		cSQL += "( '"+dtos(dDatAnalise)+"' >= BME_VIGDE  OR BME_VIGDE = '' ) AND "
		cSQL += "( '"+dtos(dDatAnalise)+"' <= BME_VIGATE OR BME_VIGATE = '' ) AND "
		cSQL += " D_E_L_E_T_ = ' ' "
		
		dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)

		if ! PLSAUTPDIR->(eof()) 

			plsTField("PLSAUTPDIR",.f.,{ "BME_UCO","BME_VIGDE","BME_VIGATE" } )					
			
			nUCO := PLSAUTPDIR->BME_UCO
			
			if PLSRTPUC( {}, "BME", @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, PLSAUTPDIR->BME_VIGDE, PLSAUTPDIR->BME_VIGATE)
				PLSAUTPDIR->(dbCloseArea())
				exit
			endIf
			
		endIf
		
		PLSAUTPDIR->(dbCloseArea())
		
	elseIf aOrdensNiv[nForNiv] $ "BMD"
	
		if BMD->( msSeek(xFilial("BMD")+cCodInt+cCodPla+cVersao+cTipPre) )

			nUCO := BMD->BMD_UCO
						
			if PLSRTPUC( {}, "BMD", @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, BMD->BMD_DATDE, dVigFim )
				exit
			endIf
			
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BMB" .and. !lCobCoPart
		
		lRet := .f.
		
		for nBmb := 1 to 2  

			// Primeiro tenta achar parametrização para o tipo de prestador corrente.
			// Se não achar, tenta achar parametrização generica.
			if nBmb == 1
				cAuxTipPre := cTipPre
			else
				cAuxTipPre := space(TamSX3("BMB_TIPPRE")[1])
			endIf
				
			if BMB->(msSeek(xFilial("BMB")+cCodInt+cAuxTipPre))
			
				while !BMB->( eof() ) .and. BMB->BMB_CODINT + BMB->BMB_TIPPRE == cCodInt+cAuxTipPre
					
					// Faz a analize da vigencia.					
					if PLSINTVAL("BMB","BMB_VIGDE","BMB_VIGATE",dDatAnalise)

						if ! empty(BMB->BMB_TABPRE)
						
							__XaRetTabPre := eval(__XbRetTabPre,BMB->BMB_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BMB',cEspec,cCodUnd, lCobCoPart)
							
							lRet := PLSRTPUC(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, BMB->BMB_VIGDE, BMB->BMB_VIGATE)
							
						else		
								
							nUCO := BMB->BMB_UCO
							
							lRet := PLSRTPUC( {}, "BMB", @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, BMB->BMB_VIGDE, BMB->BMB_VIGATE )

						endIf
						
					endIf
    				
    				if lRet
    					exit
    				endIf
    					
				BMB->( dbSkip() )    				
				endDo
				
			endIf
			
	    	if lRet
    			exit
    		endIf
			
		next
				
	elseIf aOrdensNiv[nForNiv] $ "BMC" 
		
		cSQL := "SELECT BMC_NIVEL,BMC_VALUS, BMC_VALUSA, BMC_DATDE, BMC_VLRPAG, BMC_UCO, BMC_TABPRE, "
		cSQL += "       BMC_VIGDE, BMC_VIGATE, BMC_VLUSRE, BMC_VLRPGA, BMC_BANDA "
		cSQL += " FROM " + retSqlName("BMC")
		cSQL += " WHERE "
		cSQL += "BMC_FILIAL = '" + xFilial("BMC") + "' AND "
		cSQL += "BMC_CODINT = '" + cCodInt + "' AND "
		cSQL += "BMC_TIPPRE = '" + cTipPre + "' AND "
		cSQL += "BMC_CODPAD = '" + allTrim(cCodPad) + "' AND "
		
		cSQL += PLREQNI("BMC", "BMC_CODPSA", __aNiveis[2], allTrim(cCodPro))
		
		cSQL += "( '" + dtos(dDatAnalise) + "' >= BMC_VIGDE  OR BMC_VIGDE = '' ) AND "
		cSQL += "( '" + dtos(dDatAnalise) + "' <= BMC_VIGATE OR BMC_VIGATE = '' ) AND "
		
		cSQL += " D_E_L_E_T_ = ' ' "
		
		dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)

		if ! PLSAUTPDIR->(eof()) 

			plsTField("PLSAUTPDIR",.f.,{ "BMC_VIGDE","BMC_VIGATE" } )					

			//Se a vigencia estiver dentro do limite parametrizado...			   
			if PLSINTVAL("PLSAUTPDIR","BMC_VIGDE","BMC_VIGATE",dDatAnalise)

				//Se o campo APOS DATA não tiver preenchido vou pegar os valores 	  
				//padroes, ao contrario verifico a data do campo com a data base da   
				//analise                                                              
				// Tratamento da nova amarração com a tabela de preço/valorização.
				if ! empty(PLSAUTPDIR->BMC_TABPRE)
				
					__XaRetTabPre := eval(__XbRetTabPre, PLSAUTPDIR->BMC_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BMC',cEspec,cCodUnd, lCobCoPart)
		 
					if PLSRTPUC(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, PLSAUTPDIR->BMC_VIGDE, PLSAUTPDIR->BMC_VIGATE)
						exit
		            endIf
		            
		    	else
		    		
		    		nUCO := PLSAUTPDIR->BMC_UCO
					
					if PLSRTPUC( {}, "BMC", @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, PLSAUTPDIR->BMC_VIGDE, PLSAUTPDIR->BMC_VIGATE)
						PLSAUTPDIR->(dbCloseArea())
						exit
					endIf
					
		   		endIf
		   		
        	endIf
        	
			
		endIf
		
		PLSAUTPDIR->(dbCloseArea())
		
	elseIf aOrdensNiv[nForNiv] $ "B29" .and. !lCobCoPart
	
		// Obtem as tabelas de preço disponiveis para este prestador na tabela B29 - Somente as que estiveram com vigencia em aberto.
		B29->(dbSetOrder(1))
		if B29->(msSeek(xFilial("B29")+cCodRDA+cCodInt))
		
			while !B29->( eof() ) .and. B29->B29_CODIGO+B29->B29_CODINT == cCodRDA+cCodInt
			
				// Faz a analize da vigencia.
				if PLSINTVAL("B29","B29_VIGINI","B29_VIGFIN",dDatAnalise)
				
					// Trata amarração com a nova tabela de preço/valorização.
					if ! empty(B29->B29_TABPRE)
					
						__XaRetTabPre := eval(__XbRetTabPre,B29->B29_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B29',cEspec,cCodUnd, lCobCoPart)
						
						if PLSRTPUC(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, B29->B29_VIGINI, B29->B29_VIGFIN)
							
							exit
							
						endIf	
						
					endIf
					
				endIf
				
			B29->( dbSkip() )
			endDo
			
		endIf
						
	elseIf aOrdensNiv[nForNiv] $ "B24" .and. !lCobCoPart  //Apenas para pagamento.
		
		// Obtem as tabelas de preço disponiveis para este prestador na tabela B24 - Somente as que estiveram com vigencia em aberto.
		aTabs := aClone(SeekB24(cCodRDA,cCodInt,cCodLoc,dDatAnalise))
		
		// Processa todas as tabelas de preço do prestador.
		for nTab := 1 to len(aTabs)

			// Trata amarração com a nova tabela de preço/valorização.
			if !empty(aTabs[nTab])

				__XaRetTabPre := eval(__XbRetTabPre,aTabs[nTab],cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B24',cEspec,cCodUnd, lCobCoPart)
	
				if PLSRTPUC(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, B24->B24_VIGINI, B24->B24_VIGFIN)
							
					exit
							
				endIf	
				
			endIf
			
		next
        
	elseIf aOrdensNiv[nForNiv] $ "B85" .and. !lCobCoPart
	
		//Verifico no nivel de local de RDA x Associacao.
		B62->(dbSetOrder(1))
		if B62->(msSeek(xFilial("B62")+cCodRDA+cCodInt))
			
			while !B62->( eof() ) .and. B62->B62_CODIGO+B62->B62_CODINT == cCodRDA+cCodInt
				
				// Faz a analize da vigencia.
				if PLSINTVAL("B62","B62_DTVGIN","B62_DTVGF",dDatAnalise)
					
					B85->( dbSetOrder(01) )
					
					if B85->( msSeek(xFilial("B85")+B62->B62_ASSCLA) )
						
						while !B85->( eof() ) .and. B85->(B85_CODASS+B85_CLASSE) == B62->B62_ASSCLA
							
							// Faz a analize da vigencia.
							if PLSINTVAL("B85","B85_VIGINI","B85_VIGFIN",dDatAnalise)
								
								if PLSRTPUC(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, B85->B85_VIGINI, B85->B85_VIGFIN)
							
									exit
							
								endIf	
								
							endIf
							
						B85->( dbSkip() )
						endDo
						
					endIf
					
				endIf
				
				if nUCO > 0 .or. nBanda > 0
					exit
				endIf
				
			B62->( dbSkip() )
			endDo
			
		endIf
		    
	elseIf aOrdensNiv[nForNiv] $ "BS0" .and. !lCobCoPart
		
		//Tratamento da diferenciacao da UCO p/ produto X procedimento X unidade|
		lRet := .f.
		
		cSQL := "SELECT R_E_C_N_O_ REC FROM " + cNameBS0 + " WHERE "
		cSQL += "BS0_FILIAL = '" + xFilial("BS0") + "' AND "
		cSQL += "BS0_CODPRO = '" + cCodInt+cCdProduto + "' AND "
		cSQL += "BS0_CODPAD = '" + cCodPad + "' AND "
		cSQL += "BS0_CODUNI = '" + cCodUnd + "' AND "
		
		cSQL += PLREQNI("BS0", "BS0_CODPSA", __aNiveis[2], allTrim(cCodPro))

		cSQL += "( '"+dtos(dDatAnalise)+"' >= BS0_VIGDE  OR BS0_VIGDE = '' ) AND "
		cSQL += "( '"+dtos(dDatAnalise)+"' <= BS0_VIGATE OR BS0_VIGATE = '' ) AND "
		
		cSQL +=  cNameBS0 + ".D_E_L_E_T_ = ' ' "
		
		dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
		
		lFlag := .f.
		
		if ! PLSAUTPDIR->(eof())
			
			lFlag := .t.
			BS0->(dbGoTo(PLSAUTPDIR->(REC)))
				
		endIf	
		
		PLSAUTPDIR->(dbCloseArea())
				
		if lFlag
			
			// Trata amarração com a nova tabela de preço/valorizacao.
			cTabVlr := iIf(!lCobCoPart, BS0->BS0_TABPRE, BS0->BS0_TABREC)
			
			if ! empty(cTabVlr)
			
				__XaRetTabPre := eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BS0',cEspec,cCodUnd, lCobCoPart)
			
				lRet := PLSRTPUC(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, BS0->BS0_VIGDE, BS0->BS0_VIGATE)

    		endIf									

		endIf
		
		//Tratamento da diferenciacao da us por produto X unidade			     
		lFlag := .f.
		
		if getNewPar("MV_PLBS0UM","1") == "1" 
		
			cSQL := "SELECT R_E_C_N_O_ REC FROM " + cNameBS0 + " WHERE "
			cSQL += "BS0_FILIAL = '" + xFilial("BS0") + "' AND "
			cSQL += "BS0_CODPRO = '" + cCodInt+cCdProduto + "' AND "
			cSQL += "BS0_CODUNI = '" + cCodUnd + "' AND "
			
			cSQL += "( '"+dtos(dDatAnalise)+"' >= BS0_VIGDE  OR BS0_VIGDE = '' ) AND "
			cSQL += "( '"+dtos(dDatAnalise)+"' <= BS0_VIGATE OR BS0_VIGATE = '' ) AND "
			
			cSQL +=  cNameBS0 + ".D_E_L_E_T_ = ' ' "
			
			dbUseArea(.t.,"TOPCONN",tcGenQry(,,changeQuery(cSql)),"PLSAUTPDIR",.f.,.t.)
			
			lFlag := .f.
			
			if ! PLSAUTPDIR->(eof())
				
				lFlag := .t.
				BS0->(dbGoTo(PLSAUTPDIR->(REC)))
					
			endIf	
			
			PLSAUTPDIR->(dbCloseArea())
			
			if lFlag
				
				// Trata amarração com a nova tabela de preço/valorizacao.
				cTabVlr := iIf(!lCobCoPart, BS0->BS0_TABPRE, BS0->BS0_TABREC)

				if ! empty(cTabVlr)
				
					__XaRetTabPre := eval(__XbRetTabPre,cTabVlr,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'BS0',cEspec,cCodUnd, lCobCoPart)
				
					lRet := PLSRTPUC(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, BS0->BS0_VIGDE, BS0->BS0_VIGATE)
					
	    		endIf
	    											
			endIf
			
		endIf
						
		if lRet
			exit
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "B12" .and. !lCobCoPart  //Apenas para pagamento.

		if lFoundBB8

			B12->(dbSetOrder(1)) //B12_FILIAL, B12_CODINT, B12_CODEST
			
			if B12->(msSeek(xFilial("B12")+cCodInt+BB8->BB8_EST))
				
				while !B12->( eof() ) .and. B12->(B12_FILIAL+B12_CODINT+B12_CODEST) == xFilial("B12")+cCodInt+BB8->BB8_EST
					
					if PLSINTVAL("B12","B12_VIGDE","B12_VIGATE",dDatAnalise)
					
						// Trata amarração com a nova tabela de preço.
						if !empty(B12->B12_TABPRE)
						 	
						 	__XaRetTabPre := eval(__XbRetTabPre, B12->B12_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B12',cEspec,cCodUnd, lCobCoPart)
							
							if PLSRTPUC(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, B12->B12_VIGDE, B12->B12_VIGATE)
							
								exit
							
							endIf	

						endIf
						
					endIf
					
				B12->( dbSkip() )
				endDo
				
			endIf
			    
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "B13" .and. !lCobCoPart  //Apenas para pagamento.

		if lFoundBB8
		
			B13->(dbSetOrder(1)) //B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN+B13_CODTAB+B13_SEQUEN
			
			if B13->(msSeek(xFilial("B13")+cCodInt+BB8->(BB8_EST+BB8_CODMUN)) )
			
				while !B13->( eof() ) .and. B13->(B13_FILIAL+B13_CODINT+B13_CODEST+B13_CODMUN) == xFilial("B13")+cCodInt+BB8->(BB8_EST+BB8_CODMUN)
														
					if PLSINTVAL("B13","B13_VIGDE","B13_VIGATE",dDatAnalise)	
						
						// Trata amarração com a nova tabela de preço.
						if ! empty(B13->B13_TABPRE)
					
							__XaRetTabPre := eval(__XbRetTabPre, B13->B13_TABPRE,cCodInt,cCodPad,cCodPro,dDatAnalise,cRegAte,cFinAte,cCodTab,lObsoleto,nil,'B13',cEspec,cCodUnd, lCobCoPart)
					
							if PLSRTPUC(__XaRetTabPre, aOrdensNiv[nForNiv], @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, B13->B13_VIGDE, B13->B13_VIGATE)
							
								exit
							
							endIf	
							
						endIf
						
					endIf	 
					
            	B13->( dbSkip() )
     			endDo
     			
	     	endIf
	     	
		endIf
		
	elseIf aOrdensNiv[nForNiv] $ "BFM"
	
		BFM->(dbSetOrder(1)) //BFM_FILIAL+BFM_CODINT+BFM_ANO+BFM_MES
		if BFM->(msSeek(xFilial("BFM")+cCodInt+cAno+cMes))

		   	nUCO	:= BFM->BFM_UCO
		   	nBanda 	:= BFM->BFM_BANDA
					
			if PLSRTPUC( {}, "BFM", @cAlias, @nUCO, @nBanda, @nRef, @aVigAtu, stod(cAno + cMes + "01"), lastDate( stod(cAno + cMes+"01") ) )
				exit
			endIf
		
		endIf
		
   endIf
    
	// Finaliza o processamento quando encontrar uma parametrização que atenda ao contexto.	
	if nUCO > 0 .or. nBanda > 0 .or. ! empty(cAlias)
		exit
	endIf
	
next nForNiv

aadd(aRetUco,{ cAlias, nUCO, nBanda, nRef, aVigAtu } )

restArea(aArea)

return(aClone(aRetUco))
     
/*/{Protheus.doc} PLSCALINS
Retorna o total do instrumentador
@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
function PLSCALINS(paramixb)
local lOK      	:= .f.
local cCodInt   := paramixb[6]         
local cMes      := paramixb[11]
local cAno      := paramixb[12]
local aRetUS    := {}
local cMsg
local cCodCri   
local nVlr      := 0
local cAlias   	:= ""
local nFatMul   := paramixb[20]
local nVlrRea  	:= 0 //sempre zero                      
local nValorHM	:= 0
local nInd		:= 1
local nFor      := 1
local aRet      := paramixb[3] 
local aRdas		:= paramixb[34]
local cCodUnd	:= paramixb[35]
local aPerIns	:= {}

nPos := aScan(aRdas,{ |x| allTrim(x[1]) == allTrim(cCodUnd) })

if nPos > 0
	nFatMul := iIf( len(aRdas[nPos])>= 10,iIf(aRdas[nPos,10] <> "0",nFatMul,1) ,nFatMul	)
endIf

aPerIns := PLRTINS(cCodInt,cAno,cMes)

for nInd := 1 to len(aRet)

	if allTrim(aRet[nInd,1]) $ allTrim( PLSCHMP() )
	
 		for nFor := 1 to len(aRet[nInd,5])
   			nValorHM += aRet[nInd,5,nFor,4]
 		next 
 		   
 		exit
 		
	endIf
	
next      
   
if aPerIns[1] > 0

   lOK    := .t.    
   nVlr   := (aPerIns[1]/100) * nValorHM
   cAlias := aPerIns[2]
   
endIf   

if lOK
	
	//[11] - utilizou horario especial ?
   aadd(aRetUS,{aPerIns[1], cAlias, aPerIns[1], nVlr, nVlrRea, nFatMul,"INS",0,0,'0','0'})
   
else

   PLSPOSGLO(PLSINTPAD(),__aCdCri034[1],__aCdCri034[2])
   
   cCodCri := __aCdCri034[1]
   cMsg    := cCodCri+" - "+PLSBCTDESC()
   
   //[11] - utilizou horario especial ?
   aadd(aRetUS,{0,"",0,0,0,0,"",0,0,"0",'0'})
   
endIf

return({lOK,cMsg,cCodCri,aRetUS,nVlrRea})

/*/{Protheus.doc} PLSBD3ORDEM
Funcao para tratar o campo "BD3_ORDEM" de acordo com o tipo  ±±
definido no dicionario de dados. Esta funcao foi criada para ±±
que fosse possivel manter o funcionamento do sistema nos ±±
clientes que possuem o sistema em producao, pois o tipo deste±±
campo foi alterado de "numerico" para "caracter".        ±±
@type function
@author PLS TEAM
@since 02.09.2002
@version 1.0
/*/
static function PLSBD3ORDEM(cCampo, nTam, cOper, __ContCpo)
local __Ret

default cCampo    := BD3->BD3_ORDEM
default nTam      := TamSX3("BD3_ORDEM")[1]
default cOper     := "1"
default __ContCpo := 0
               
if cOper == "1"

	if ValType(cCampo) == "N"
		__Ret := strZero(cCampo, nTam, 0)
	elseIf ValType(cCampo) == "C"
		__Ret := cCampo
	endIf
	
else

	if ValType(cCampo) == "N"   
	 
		if ValType(__ContCpo) == "N"
			__Ret := __ContCpo
		else
			__Ret := val(__ContCpo)
		endIf
		
	elseIf ValType(cCampo) == "C"
	
		if ValType(__ContCpo) == "N"
			__Ret := strZero(__ContCpo, nTam, 0)
		else
			__Ret := __ContCpo
		endIf
		
	endIf
	
endIf

return __Ret

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSDISTAUX   ºAutor  ³Microsiga        º Data ³  06/09/13     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Tratamento para os casos em que há dois ou mais procedimentos º±±
±±º          ³cirurgicos na mesma Guia Devemos pegar o procedimento de maiorº±±
±±º          ³valor e verificar a quantidade de AUX  e aplicar aos outros   º±±   
±±º          ³procedimentos	que tenham menos AUX, para atender as regras da º±±
±±º          ³ CBHPM item 5.2.(CAPESSESP)								    º±±   
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                   	    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ //Aplica regra para guias que vieram de XML
Function PLSDISTAUX(cChvBD6,aCompTmp,aDadUsr,aAuxCBHPM)
Local aAreaBD6 		:= BD6->(GetArea())
Local aAreaBD7 		:= BD7->(GetArea())
Local aPrcsCir 		:= {.F.,{}} //Procedimentos cirurgicos encontrados
Local nCompTmp 		:= 0 //Indice para percorrer o array da composicao
Local aVetAux  		:= {} //Quantidade de auxiliares no evento
Local cPortEve 		:= "" //Porte do evento
Local nRecBD6  		:= 0 //Primeiro registro do BD6 encontrado
Local nTamFld  		:= TamSX3("BD4_PORMED")[1]
Local nPosEve  		:= 0 //Posicao do evento
Local i		    	:= 0
Local nPosBD7   	:= 0
Local nVlrAux   	:= 0 
Local aAreaUNL  	:= {}
Local cUniAux		:= GetNewPar("MV_PLSCAUX","AUX")
Local nPosCBHPM		:= 0
Local nNumGuiZ		:= 0
Local nSequenZ		:= 0
Local aMaiorPorte	:= {} //O procedimento de maior porte pode estar esparramado em guias pelo PEG... cada uma com uma composição..
Local nI			:= 1
Local aColsPEG		:= {}

Private aTrbBD7 	:= {}
Private aCols   	:= {}
Private aHeader 	:= {}
Default aCompTmp 	:= {} //Composicao do procedimento
Default aDadUsr		:= {}
Default aAuxCBHPM	:= {}


dbSelectArea("BR8")
BR8->(dbSetOrder(1))
dbSelectArea("BD6")
BD6->(dbSetOrder(1))
BD6->(msSeek(cChvBD6))
nRecBD6 := BD6->(Recno())

If !(empTy(aAuxCBHPM))

	nPosCBHPM := aScan(aAuxCBHPM, {|x| x[1] == BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO) .AND. x[2] == BD6->BD6_DATPRO})
	
	If nPosCBHPM > 0
	
		For nI := 1 To Len(aAuxCBHPM)
			If aAuxCBHPM[nI][1] == aAuxCBHPM[nPosCBHPM][1] .AND. aAuxCBHPM[nI][2] == aAuxCBHPM[nPosCBHPM][2] .AND. aAuxCBHPM[nI][5] == aAuxCBHPM[nPosCBHPM][5]
				Aadd(aMaiorPorte, nI)
			EndIf
		Next
		aPrcsCir := aClone(aAuxCBHPM[nPosCBHPM][3])
		aCompTmp := aClone(aAuxCBHPM[nPosCBHPM][4])
	
	EndIf
EndIf

//BD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO)
BP1->(DbSetOrder(1))
If Len(aPrcsCir[2]) > 0
	
	aPrcsCir[1] := .T. //Indicao de que a guia possui eventos cirurgico com AUX
 	aSort(aPrcsCir[2],,,{|x,y| AllTrim(Str(Len(x[6])))+AllTrim(x[5]) < AllTrim(Str(Len(y[6])))+AllTrim(y[5])})//Ordeno os eventos pelo porte e qtde de auxiliares
	nPosEve := Len(aPrcsCir[2]) //Posicao do evento com maior porte e qtde de auxiliares
	If EmpTy(aCompTmp)
		aCompTmp := PLSCOMEVE(aPrcsCir[2,nPosEve,6,1,4],aPrcsCir[2,nPosEve,1],aPrcsCir[2,nPosEve,2],aPrcsCir[2,nPosEve,3],aPrcsCir[2,nPosEve,4])//Carrego a composicao do evento
	EndIf	
	
	If !(Empty(aMaiorPorte))

		BD7->(dbSetOrder(2))//BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_CODPAD+BD7_CODPRO+BD7_CODUNM+BD7_NLANC
		Store Header "BD7" TO aHeader For .T.

		For nI := 1 To Len(aMaiorPorte)
		
			//BD6->(dbGoTo(aPrcsCir[2,nPosEve,7]))  // posiciono no evento que tem o maior numero de auxiliares
			BD6->(DbGoTo(aAuxCBHPM[aMaiorPorte[nI]][3][2,1,7]))
			BD7->( msSeek( BD6->( BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+aPrcsCir[2,nPosEve,1]+aPrcsCir[2,nPosEve,2]+cUniAux)))//Posiciona no evento de maior porte e qtde de auxiliares
			cChvBD7 := BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_SEQUEN+BD7_ORIMOV+BD7_CODPAD+BD7_CODPRO)
			
			Store COLS "BD7" TO aCols FROM aHeader VETTRAB aTrbBD7 While BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_SEQUEN+BD7_ORIMOV+BD7_CODPAD+BD7_CODPRO) == cChvBD7 ;
			for BD7->BD7_CODUNM == cUniAux
			If Len(aCols) > 0
				AAdd(aColsPEG, aCols)
			EndIf
	
		Next
	
	EndIf	
	//Tratamento para que o pagamento dos auxiliares seja somente o que esta vindo no arquivo xml, caso a composição não tenha AUX abaixo o sistema ira pegar a composição UNL
	// e transformar em AUX de acordo com BD7_CODTPA que foi preenchido na importação do XNL (CEMIG).
	for nI := 1 To Len(aColsPEG)
		aCols	  := aClone(aColsPEG[nI])
		aColsBkp := aClone(aCols)
		nCodPro  := aScan(aHeader,{|x| x[2] == "BD7_CODPRO"})
		nNlanc   := aScan(aHeader,{|x| x[2] == "BD7_NLANC "})
		nSequen  := aScan(aHeader,{|x| x[2] == "BD7_SEQUEN"})
		nAnoPag  := aScan(aHeader,{|x| x[2] == "BD7_ANOPAG"})
		nMesPag  := aScan(aHeader,{|x| x[2] == "BD7_MESPAG"})
		nNumGuiZ := aScan(aHeader,{|x| x[2] == "BD7_NUMERO"})
		nSequenZ := aScan(aHeader,{|x| x[2] == "BD7_SEQUEN"})
		nCoefUti := aScan(aHeader,{|x| x[2] == "BD7_COEFUT"})
		nVlrMan  := aScan(aHeader,{|x| x[2] == "BD7_VLRMAN"})   
		nVlrPag  := aScan(aHeader,{|x| x[2] == "BD7_VLRPAG"})   
		nVlrBpr  := aScan(aHeader,{|x| x[2] == "BD7_VLRBPR"})   
		nAliasUs := aScan(aHeader,{|x| x[2] == "BD7_ALIAUS"})   
		nCodTpa  := aScan(aHeader,{|x| x[2] == "BD7_CODTPA"})   
		nVlrApr  := aScan(aHeader,{|x| x[2] == "BD7_VLRAPR"})   
		nCodUnm  := aScan(aHeader,{|x| x[2] == "BD7_CODUNM"})
		
		BD6->(dbSeek(cChvBD6))//vou para o primeiro procedimento da guia
		While !BD6->(Eof()) .And. cChvBD6 == BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV)
			
			If BR8->(MsSeek(xFilial("BR8")+BD6->(BD6_CODPAD+BD6_CODPRO))) .And. BR8->BR8_TIPEVE == "2" //Evento cirurgico
				
				aCols := aClone(aColsBkp)
				
				For nCompTmp := 1 TO Len(aCompTmp)//Vou percorrer a composicao do procedimento de maior porte
					
					If aCompTmp[nCompTmp,1] != cUniAux//Se nao for auxiliar ja descarto
						Loop
					EndIf
					
					cSqlBD7 := "SELECT R_E_C_N_O_ FROM " + RetSqlName("BD7") + " WHERE BD7_FILIAL = '" + xFilial("BD7") + "' AND "
					cSqlBD7 += "BD7_CODOPE = '" + BD6->BD6_CODOPE + "' AND BD7_CODLDP = '" + BD6->BD6_CODLDP + "' AND "
					cSqlBD7 += "BD7_CODPEG = '" + BD6->BD6_CODPEG + "' AND  BD7_NUMERO = '" + BD6->BD6_NUMERO + "' AND "
					cSqlBD7 += "BD7_ORIMOV = '" + BD6->BD6_ORIMOV + "' AND BD7_CODPAD = '" + BD6->BD6_CODPAD + "' AND "
					cSqlBD7 += "BD7_CODPRO = '" + BD6->BD6_CODPRO + "' AND "
					cSqlBD7 += "(( BD7_CODUNM != '" + aCompTmp[nCompTmp,1] + "' AND BD7_NLANC != '" + StrZero(aCompTmp[nCompTmp,3],2) + "' ) AND "
					cSqlBD7 += "( BD7_CODUNM = 'UNL' AND BD7_CODTPA =  '" + StrZero(aCompTmp[nCompTmp,3],2) + "' )) AND  "
					cSqlBD7 += "D_E_L_E_T_ = ' '"
					cSqlBD7 := ChangeQuery(cSqlBD7)
					dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSqlBD7),"TRBBD7",.F.,.T.)
					nPosBD7 := aScan(aCols,{|x| x[nNlanc] == StrZero(aCompTmp[nCompTmp,3],2)})//Encontro posicao do auxiliar no acols
					
					While !TRBBD7->(Eof()) //.And. nPosBD7 > 0//Se nao encontrou BD7 para esse auxiliar, vou gravar BD7
						BD7->(DbGoTo(TRBBD7->(R_E_C_N_O_)))
							
						BD7->(RecLock("BD7", .F.))
						BD7->BD7_CODUNM := aCompTmp[nCompTmp,1]
						BD7->BD7_NLANC  := StrZero(aCompTmp[nCompTmp,3],2)
						BD7->(MsUnLock())
							
						TRBBD7->(dbSkip())
					Enddo
					
					TRBBD7->(dbCloseArea())
					
				Next nCompTmp
	
			Else
				aCols := {}
			EndIf
			BD6->(dbSkip())		
		EndDo
	Next
EndIf

RestArea(aAreaBD6)
RestArea(aAreaBD7)

Return({aCompTmp,Iif(nPosEve > 0,aPrcsCir[2,nPosEve,1],""),Iif(nPosEve > 0,aPrcsCir[2,nPosEve,2],"")})

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLEQUAAUX ºAutor  ³Totvs           	 º Data ³  15/01/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Esta funcao equaliza a composicao do evento a ser valoriza º±±
±±º          ³ do com o evento de referencia                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLEQUAAUX(aCompRef,cCodPadRef,cCodProRef,aComEve,cCodPad,cCodPro)
Local nEveRef := 0 //Indice do evento referencia
Local nEveVlr := 0 //Indice do evento que esta sendo valorizado

For nEveRef := 1 To Len(aCompRef)

	If aCompRef[nEveRef,1] != "AUX" //So me interessa os auxiliares
		Loop
	EndIf
	If aScan(aComEve,{|x| x[1] == aCompRef[nEveRef,1] .And. x[3] == aCompRef[nEveRef,3]}) == 0
		aAdd(aComEve,aCompRef[nEveRef])
	EndIf

Next nEveRef

Return