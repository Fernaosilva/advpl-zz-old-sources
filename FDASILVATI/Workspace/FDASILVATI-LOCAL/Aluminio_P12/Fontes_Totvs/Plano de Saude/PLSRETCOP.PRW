 #include "PLSMGER.CH"
 #include "PROTHEUS.CH"
 #include "TOPCONN.CH"                                     

// 08/12/2005 
// ATENCAO ESTA PENDENTE A DESATIVACAO DA FUNCAO AnalQtdCOP E SUBSTITU-LA PELA AnalQtdCO2

/*/                 
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Objeto     Ё PLSCALCCOP Ё Autor Ё Tulio Cesar          Ё Data Ё 02.09.2002 Ё╠╠
╠╠цддддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠Ё Descri┤└o  Ё Calcula o valor da Participacao do Usuario                    Ё╠╠
╠╠цддддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso        Ё Advanced Protheus 7.10                                        Ё╠╠
╠╠цддддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Parametros Ё                                                               Ё╠╠
╠╠цддддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё             ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL               Ё╠╠
╠╠цдддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Programador Ё Data   Ё BOPS Ё  Motivo da Altera┤└o                         Ё╠╠
╠╠цдддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Tulio Cesar Ё 140103 Ё 710  Ё  melhorias/ajustes/novos conceitos           Ё╠╠
╠╠юдддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function PLSCALCCOP(cCodPad,cCodPro,cMes,cAno,cCodRDA,cEspec,cSubEsp,cCodLoc,nQtd,dDatPro,lVerPgAto,cObsoleto,;
					nVlrEve,cGrpInt,aDadUsr,cPadInt,cPadCon,aQtdPer,cRegAte,nVlrApr,lVlrNoAto,lCompra,cHorPro,;
					aRdas,cOpeRda,cTipPreFor,cProRel,nPrPrRl,aValAcu,cNivAut,cChvAut,dDatCir,cHorCir,cCid,aUnidsBlo,;
					cTipoGuia,aCobAcu,nVlrAprPag,aVlBloq,cModCob,nVlrPagLiq,nRegBD6,lCirurgico,nPerVia,cRegPag,;
					cRegCob,nQtdReal,nQtdApr,aPacote,cChaveGui,cSequen,aRetCom,cRegInt,cFinAte,aVetPag,cChaveLib,;
					lAuditoria,cDente,cFaces,lMudarFase,cHorPro6C,lAneste)
//cPadInt - Apto ou enfermaria, conforme tabela de cadastro e atributo do produto
//cPadCon - Padrao de conforto, conforme tabela de cadastro e atributo do produto
//cRegAte - 1=Internacao   2=Ambulatorial                    
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorno da Funcao                                                     Ё
//Ё 1  => .T. ou .F. se foi calculado corretamente                        Ё
//Ё 2  => Mensagem caso houver erro                                       Ё          
//Ё 3  => Codigo da tabela especifica encontrada                          Ё
//Ё 4  => Tipo de retorno:                                                Ё
//Ё       1 = Tabela de Honorario especifica da co-participacao           Ё
//Ё       2 = Tabela de Honorario que foi passada como parametro          Ё
//Ё 5  => Percentual de co-participacao                                   Ё
//Ё 6  => Valor quando for tabela especifica                              Ё
//Ё 7  => Valor da taxa administrativa                                    Ё
//Ё 8  => Parametro de retorno obsoleto                                   Ё
//Ё 9  => Valor do participacao por evento                                Ё
//Ё 10 => US usada para calculo do evento                                 Ё
//Ё 11 => Valor Base da Participacao Financeira                           Ё
//Ё 12 => Valor da participacao financeira do usuario                     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
LOCAL nVlrBFranq 	:=0
LOCAL cCodEmp    	:= Subs(aDadUsr[2],atCodEmp[1],atCodEmp[2])          
LOCAL cCodInt    	:= Subs(aDadUsr[2],atCodOpe[1],atCodOpe[2])          
LOCAL cMatric    	:= Subs(aDadUsr[2],atMatric[1],atMatric[2])          
LOCAL cTipReg    	:= Subs(aDadUsr[2],atTipReg[1],atTipReg[2])          
LOCAL cCodPla    	:= aDadUsr[11]
LOCAL cVerPla    	:= aDadUsr[12]
LOCAL cConEmp    	:= aDadUsr[9]
LOCAL cVerCon    	:= aDadUsr[39]
LOCAL cSubCon    	:= aDadUsr[41]
LOCAL cVerSub    	:= aDadUsr[42]
LOCAL cOpeOri    	:= aDadUsr[45]
LOCAL cModPag    	:= aDadUsr[48]
LOCAL lInterc    	:= .F.
LOCAL aRet       	:= {}
LOCAL nInd,nI,nY 	:= 1
LOCAL aRetCalc   	:= {}
LOCAL nPerCop    	:= 0
LOCAL nValCop    	:= 0
LOCAL nTaxa      	:= 0  
LOCAL nValUs     	:= 0
LOCAL nVlrTax    	:= 0
LOCAL nVlrTot    	:= 0
LOCAL nVlrTBES   	:= 0
LOCAL NVLRTPF    	:= 0
LOCAL cAlias     	:= ""
LOCAL cCodTabCop 	:= ""
LOCAL cAliasTbCp 	:= ""
LOCAL cMsg       	:= "Verifique as parametrizaГoes de cobranГa" 
LOCAL cTipoTab   	:= ""
LOCAL nVlrBPF    	:= 0
LOCAL nVlrPF     	:= 0
LOCAL cPgNoAto      := ""
LOCAL cPgDrRDA      := ""
LOCAL cTipPre    	:= ""
LOCAL cMunAte    	:= ""                                          
LOCAL nRegBAU    	:= BAU->(Recno())
LOCAL nOrdBAU    	:= BAU->(IndexOrd())
LOCAL nRegBB8    	:= BB8->(Recno())
LOCAL nOrdBB8    	:= BB8->(IndexOrd())
LOCAL bRest      	:= { || BAU->(DbSetOrder(nOrdBAU)), BAU->(DbGoTo(nRegBAU)), BB8->(DbSetOrder(nOrdBB8)), BB8->(DbGoTo(nRegBB8)) }
LOCAL nFor          := 0                    
LOCAL cPLSREGANVE  	:= GetNewPar("MV_PLSRADP","1")
LOCAL dDatAnalise       
LOCAL nLimFra      	:= 0
LOCAL nSlvBase     	:= 0
LOCAL nSlvPerc     	:= 0
LOCAL nSlvTx       	:= 0
LOCAL nSlvTotal    	:= 0
LOCAL nPerda       	:= 0
LOCAL cFranquia    	:= "0"
LOCAL nSubItens     := 0
LOCAL nPercenSub    := 0
LOCAL lPagDif	   	:= .F.
LOCAL aRetPto       := {}
LOCAL aParPtoEnt    := {}
LOCAL nPerHorEsp  	:= 0
LOCAL cPreHEsp    	:= GetNewPar("MV_PLSPHES","MED,ANE")
LOCAL aCalcAberto   := {}
LOCAL nForBanda1
LOCAL nForBanda2  
LOCAL nBanda
LOCAL nBandaRec		:= 0
LOCAL cConsBd
LOCAL lFlagBd
LOCAL aRetInt
LOCAL aRetCobLiq    
LOCAL lAprPto      	:= .F.
LOCAL cTipPreBD7    := ""
LOCAL cConsFt      	:= "0"
LOCAL nFatMul      	:= 1
LOCAL cModCTX      	:= GetNewPar("MV_PLSMCTA","1")
LOCAL nVlrMaPF	   	:= 0
LOCAL nDif		   	:= 0
LOCAL nSlvApr 	   	:= 0
LOCAL nTotAux	   	:= 0	
LOCAL lExistia     	:= .F.
LOCAL lForcZer 		:= .F.
LOCAL lCopPag      	:= len(aDadUsr) >= 72 .and. aDadUsr[72] == "1" // indica que deve calcular a co-participacao com base no valor pago ao prestador
LOCAL nPosTimbre   	:= 0
LOCAL aTimbre      	:= {}
LOCAL nVlrTimbre   	:= 0
LOCAL nPerMaj	   	:= 0
LOCAL aSvRdas	   	:= {}
local lReembolso		:= .f.
LOCAL lMntVApr       := .F. 
DEFAULT nVlrEve    	:= 0
DEFAULT cRegAte    	:= "" 
DEFAULT nVlrApr    	:= 0
DEFAULT aQtdPer    	:= {}
DEFAULT cPadInt    	:= ""
DEFAULT cPadCon    	:= ""
DEFAULT cCodPad    	:= ""
DEFAULT cCodRDA    	:= ""
DEFAULT cEspec     	:= ""
DEFAULT cSubEsp    	:= ""
DEFAULT cCodLoc    	:= ""
DEFAULT lVerPgAto  	:= .F.
DEFAULT cGrpInt    	:= ""
DEFAULT lVlrNoAto  	:= .F.
DEFAULT lCompra    	:= .F.
DEFAULT cHorPro    	:= ""
DEFAULT aRdas      	:= {}
DEFAULT cOpeRda    	:= PLSINTPAD()
DEFAULT cTipPreFor 	:= ""                                                                        
DEFAULT cProRel    	:= ""
DEFAULT nPrPrRl    	:= 0             
DEFAULT aValAcu    	:= {}
DEFAULT cNivAut    	:= ""
DEFAULT cChvAut    	:= ""
DEFAULT dDatCir    	:= dDatPro
DEFAULT cHorCir    	:= cHorPro
DEFAULT cCid       	:= ""
DEFAULT aUnidsBlo  	:= {}
DEFAULT cTipoGuia  	:= ""
DEFAULT aCobAcu    	:= {}
DEFAULT nVlrAprPag 	:= 0
DEFAULT aVlBloq    	:= {}
DEFAULT cModCob    	:= BA3->BA3_MODPAG
DEFAULT nVlrPagLiq 	:= 0
DEFAULT nRegBD6    	:= 0
DEFAULT lCirurgico 	:= .F.
DEFAULT nPerVia    	:= 100
DEFAULT cRegPag	 	:= ""
DEFAULT cRegCob    	:= ""
DEFAULT nQtd		:= 0
DEFAULT nQtdReal   	:= nQtd
DEFAULT nQtdApr    	:= nQtd
DEFAULT aPacote	   	:= {0,0,{},""}
DEFAULT cChaveGui  	:= ""
DEFAULT cSequen    	:= ""
DEFAULT aRetCom	   	:= {}
DEFAULT cRegInt	   	:= ""
DEFAULT cFinAte	   	:= ""
DEFAULT aVetPag	   	:= {}
DEFAULT cChaveLib  	:= {} 
DEFAULT lAuditoria 	:= .F.
DEFAULT cDente     := ""
DEFAULT cFaces     := ""
DEFAULT lMudarFase := .T. // Criado para definir ser И uma mudanГa de fase(.T.) ou uma valorizaГУa (.F.)
DEFAULT cHorPro6C  := cHorPro //Utilizada no PE PLSRETCP - Solicitacao Vale dos Sinos
DEFAULT lAneste    := .F.

lReembolso	:= (cTipoGuia=='04')

If Len(cCodPro) < Len(BR8->BR8_CODPSA)
	cCodPro := padr(cCodPro,Len(BR8->BR8_CODPSA))
EndIf

If nQtdApr > 0 .And. nQtdApr < nQtd
   nQtd := nQtdApr
EndIf   


If ExistBlock("PLSDATAN")
   cPLSREGANVE := ExecBlock("PLSDATAN",.F.,.F.,{cTipoGuia,cPLSREGANVE})
EndIf

If cPLSREGANVE == "1" //data do evento
   dDatAnalise := dDatPro
Else //data da mudanca de fase/valorizacao
   dDatAnalise := dDataBase                                                             
Endif             
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Busca o tipo de prestador e o municipio do local de atendimento...   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BAU->(DbSetOrder(1))
If BAU->(MsSeek(xFilial("BAU")+cCodRda))
   cTipPre := BAU->BAU_TIPPRE
   
   If cTipPre == GetNewPar("MV_PLSTPIN","OPE") .And. ! Empty(cTipPreFor)
      cTipPre := cTipPreFor
   Endif   
   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Busca o municipio do local de atendimento...                         Ё
   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   BB8->(DbSetOrder(1))
   If BB8->(MsSeek(xFilial("BB8")+cCodRda+cCodInt+cCodLoc))
      cMunAte := BB8->BB8_CODMUN
   Endif
Endif 
//alimento com espaco pois ela faz parte de chave de indices logo abaixo
If Empty(cMunAte)
	cMunAte := space(tamsx3('BB8_CODMUN')[1])
Endif
aRetInt := PLSINTERC("2",cCodRda,cOpeOri,cRegPag,cRegCob)
lInterc := aRetInt[1]
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Ponto de entrada para retornar o valor base da co-participacao
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд 
If ExistBlock("PLSCBVPG")
	aRetCobLiq := ExecBlock("PLSCBVPG",.F.,.F.,{nVlrPagLiq,nVlrApr,cCodPad,cCodPro,cTipPre,nQtd})
	If aRetCobLiq[1]
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё a base da cobranca sera o que for devolvido
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		nVlrApr := aRetCobLiq[2]
		lAprPto := .T. 
		
		If nVlrApr > 0 
			nSlvApr:= nVlrApr
			lMntVApr := .T.
		EndIf		
	Endif
Endif   
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Tabela de Co-participacao
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
aVetTab    := PLSTABCOP(cCodPad,cCodPro,cCodInt,cCodRDA,cEspec,cSubEsp,cCodLoc,;
                        cObsoleto,cCodEmp,cConEmp,cVerCon,cSubCon,cVerSub,cCodPla,;
                        cOpeOri,cVerPla,cGrpInt,cTipPre,cMunAte,lVerPgAto,lCompra,;
                        cMatric,cTipReg,dDatAnalise,cModPag,lInterc,cNivAut,cChvAut,;
                        "",cMes,cAno,dDatPro,cHorPro,cRegAte,cCid,nVlrApr,nQtd,aValAcu,;
                        aCobAcu,nRegBD6,aDadUsr,cFinAte,nil,lAuditoria,lMudarFase,aRdas)

cCodTabCop := aVetTab[1]
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Tabela de honorario
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If ! Empty(cCodTabCop)
   cTipoTab   := "1" //Tabela de Honorarios Espefica de uma co-participacao
   cAliasTbCp := aVetTab[6]
Else 
   cTipoTab   := "2" //Tabela de Honorarios do prestador...
   cAliasTbCp := ""
Endif   

nPerCop  := aVetTab[2]
nValCop  := aVetTab[3]
nTaxa    := aVetTab[4]
nValUs   := aVetTab[5]                                                      
cAlias   := aVetTab[6]
lExistia := aVetTab[7]
cPgNoAto := aVetTab[8]                                                  
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё mesmo que esteja parametrizado para cobrar com base no pagamento,
//Ё se o valor da co-participaГЦo esta em real ele serА o valor da co-part
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If lAprPto .And. nValCop > 0 .And. nPerCop == 0
	nVlrApr := nSlvApr 
	lAprPto := .F.
	lCopPag := .F.
Endif

If Len(aVetTab) >= 9
   cPgDrRDA := aVetTab[9]
Else
   cPgDrRDA := "0"
Endif                   

If Len(aVetTab) >= 10
   nLimFra := aVetTab[10]
   If Len(aVetTab) >= 11
   		lPagDif := aVetTab[11]
   		If Len(aVetTab) >= 12
	   		nVlrMaPF := aVetTab[12]
   		Endif
   Endif
Else
   nLimFra := 0
Endif         
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё valor apresentado para cobrar...
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If ! lExistia .And. nVlrApr > 0 .And. ! lAprPto
   nPerCop    := If(cModCob<>"1",100,0)
   nValCop    := nVlrApr
   nTaxa      := 0
   nValUs     := 0
   cAlias     := "VAP"
   lExistia   := .T.
   cPgNoAto   := "0"
   cPgDrRDA   := "0"
   nLimFra    := 0
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Ponto de entrada para manipular dados de co-participacao...          
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If ExistBlock("PLSRETCP")
   aParPtoEnt := {nPerCop,nValCop,nTaxa,nValUs,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra,cCodInt,cCodEmp,;
                  cMatric,cTipReg,cCodPla,cVerPla,cOpeOri,dDatPro,nQtd,cCodPad,cCodPro,cCodLoc,cCodRda,;
                  lCompra,cRegAte,cCodTabCop,lVerPgAto,nVlrEve,cTipPre,cNivAut,cChvAut,aRdas,aRetCom,cEspec,cDente,cFaces,cHorPro6C}

   aRetPto    := ExecBlock("PLSRETCP",.F.,.F.,aParPtoEnt)

   nPerCop    := aRetPto[1]
   nValCop    := aRetPto[2]
   nTaxa      := aRetPto[3]
   nValUs     := aRetPto[4]
   cAlias     := aRetPto[5]
   lExistia   := aRetPto[6]
   cPgNoAto   := aRetPto[7]
   cPgDrRDA   := aRetPto[8]
   nLimFra    := aRetPto[9]
   lCompra    := aRetPto[10]
   cRegAte    := aRetPto[11]
   cCodTabCop := aRetPto[12]

   If Len(aRetPto) >= 13
      aRdas      := aRetPto[13]
   EndIf   
   
EndIf
     
If !lExistia
	Eval(bRest)
	Return({.F.,cMsg})
ElseIf lVerPgAto .And. ! lVlrNoAto
	Eval(bRest)
	Return({.T.,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,cPgNoAto,cPgDrRDA,0,.F.,0})
EndIf       
cMsg := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Salvo a aRda para tratamento futuro
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд 
If Len(aSvRdas)==0  
	aSvRdas := aClone(aRdas)
EndIf	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё irei analisar o aRdas e buscar a U.S especifica, caso existe para 
//Ё cada rda do aRdas e atualizar seu conteudo para posterior calculo correto no PLSCALCEVE
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд 
For nFor := 1 To Len(aRdas)
   aVetTab := PLSTABCOP(cCodPad,cCodPro,cCodInt,aRdas[nFor,2],aRdas[nFor,4],cSubEsp,aRdas[nFor,3],;
                         cObsoleto,cCodEmp,cConEmp,cVerCon,cSubCon,cVerSub,cCodPla,;
                         cOpeOri,cVerPla,cGrpInt,aRdas[nFor,6],cMunAte,lVerPgAto,lCompra,;
                         cMatric,cTipReg,dDatAnalise,cModPag,lInterc,cNivAut,cChvAut,aRdas[nFor,1],;
                         cMes,cAno,dDatPro,cHorPro,cRegAte,cCid,nVlrApr,nQtd,aValAcu,aCobAcu,nRegBD6,;
                         aDadUsr,cFinAte,nil,lAuditoria,lMudarFase)
    If aVetTab[5] > 0
       aRdas[nFor,5] := aVetTab[5]
    Endif   
Next                               	
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Ponto de entrada 
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд 
If ExistBlock("PLSRTCP1")
   aRdas := ExecBlock("PLSRTCP1",.F.,.F.,{aRdas,aDadUsr,cOpeRda,cTipPreFor,aSvRdas})
Endif   
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Calcula o valor do Evento caso ja nao tenha sido informado nao tenha 
//Ё encontrado tabela no nivel de PF
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд 
If lCopPag .And. nValUs==0
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Caso nao tenha o valor base de pagamento Ex.: Opcao Revalorizar CobranГa
	//Ё Calculo a base do pagamento
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд 
	If Len(aVetPag) == 0
	
		aVetPag := PLSCALCEVE(  cCodPad,cCodPro,cMes,cAno,cCodInt,cCodRDA,cEspec,cSubEsp,;
		                        cCodLoc,nQtd,dDatAnalise,cModPag,cPadInt,cRegAte,nVlrApr,;
		                        aDadUsr,cPadCon,{},nil,nil,nil,nil,cHorPro,aSvRdas,.F.,;
	                        cProRel,nPrPrRl,aValAcu,lReembolso,dDatCir,cHorCir,aUnidsBlo,cTipoGuia,;
		                        lCompra,nVlrAprPag,aVlBloq,nil,lCirurgico,nPerVia,cRegPag,cRegCob,nQtdReal,;
		                        nQtdApr,aPacote,cChaveGui,cSequen,,,cRegInt,cFinAte,cChaveLib,,,,,,,lAneste)
	EndIf
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Informa o nivel onde foi encontrado o percentual de co-participacao
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд 
	If !Empty(cAliasTbCp) .Or. nVlrPagLiq <> aVetPag[2]
	
		For nI:=1 To Len(aVetPag[1])
		
			For nY:=1 To Len(aVetPag[1,nI,5])
			
				If !Empty(cAliasTbCp)
					aVetPag[1,nI,5,nY,2] := cAliasTbCp
				EndIf	                             
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
				//Ё Atualiza o valor da co-participacao proporcional
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд 
				If nVlrPagLiq <> aVetPag[2]
					aVetPag[1,nI,5,nY,4] := round(nVlrPagLiq * (aVetPag[1,nI,5,nY,4]/aVetPag[2]),2)
				EndIf	
			Next
		Next         
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
		//Ё Atualiza o valor total da co-participacao
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд 
		If nVlrPagLiq <> aVetPag[2]
			aVetPag[2] := nVlrPagLiq
		EndIf	
	EndIf	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Composicao do pagamento e a propria composicao da base da co-participacao
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд 
	aRetCalc := aClone(aVetPag)
Else            
	
	aRetCalc := PLSCALCEVE(cCodPad,cCodPro,cMes,cAno,cCodInt,cCodRDA,cEspec,cSubEsp,;
	                        cCodLoc,nQtd,dDatAnalise,cModPag,cPadInt,cRegAte,nVlrApr,;
	                        aDadUsr,cPadCon,aQtdPer,cCodTabCop,cAliasTbCp,nValUs,;
	                        cAlias,cHorPro,aRdas,.T.,cProRel,nPrPrRl,aValAcu,lReembolso,;
	                        dDatCir,cHorCir,aUnidsBlo,cTipoGuia,lCompra,nVlrAprPag,;
	                        aVlBloq,nil,lCirurgico,nPerVia,cRegPag,cRegCob,nQtdReal,;
	                        nQtdApr,aPacote,cChaveGui,cSequen,,,cRegInt,cFinAte,cChaveLib,,,,,,,lAneste)
EndIf	                        
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё URU
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд 
If cPaisLOC == "URU"
   nPosTimbre := ascan(aRetCalc[1],{ | x| x[1] == "TIM"})
   If nPosTimbre > 0
      nVlrTimbre  := aRetCalc[1,nPosTimbre,5,1,1]
      aRetCalc[2] := aRetCalc[2] - nVlrTimbre
   Endif
Endif   
cConsFt := "0"
nFatMul := 1

nVlrTBES   := aRetCalc[2]
nVlrEve    := nVlrTBES
nPerHorEsp := aRetCalc[5]
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fator
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд 
If Len(aRetCalc) >= 7
   cConsFT := aRetCalc[7]                    
Endif
If Len(aRetCalc) >= 8
   nFatMul := aRetCalc[8]
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Neste ponto ele acha o valor base (VlrBPF) e o Valor da PF (VlrPF)   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nVlrApr > 0  .AND. (nValCop == 0 .Or. lMntVApr)     // Foi ADICIONADO nValCop==0  devidos aos casos onde a co-part e informada o seu valor o sistema nЦo estava calculando
   nValCop := nVlrApr
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Quando o valor da cobranca e fechado, ele NAO calculou o valor do horario especial, porque o calculo
//Ё do horario especial e feito pelo plsvlrpro.prw, neste caso eu devo fazer ele aqui baseado no % que ja veio
//Ё AQUI EXISTE UMA POSSIBILIDADE DE NAO-CONFORMIDADE!!! quando acontecer valor fechado e no subitens ter diferenciado por unidade
//Ё se considera horario especial ou nao... 
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If nValCop > 0 .And. nPerHorEsp > 0 .And. !lAprPto
   cTipPreBD7 := cTipPre
   For nFor := 1 To Len(aRdas)
       If  aRdas[nFor,2] <> cCodRda
           cTipPreBD7 := aRdas[nFor,6]
           Exit
       Endif
   Next                               	
   If ( BR8->BR8_ADCNOT == "1" ) .And. ( cTipPreBD7 $ cPreHEsp .Or. PLSAHESP(cTipPreBD7,cCodPad,cCodPro) ) //Somente se considerar horario especial...
      nValCop := nValCop + ((nValCop * nPerHorEsp)/100)
   Else
      nPerHorEsp := 0 //nao tem mais horario
   Endif   
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё quando e um valor fechado e for cbhpm e tiver banda tenho que recalcular aqui neste momento...
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If nValCop > 0 .and. ! lAprPto
	lFlagBd := .F.
	
	If Len(aRetCalc) >= 1
		aCalcAberto := aRetCalc[1]
		
		For nForBanda1 := 1 To Len(aCalcAberto)
			For nForBanda2 := 1 To Len(aCalcAberto[nForBanda1,5])
				If Len(aCalcAberto[nForBanda1,5,nForBanda2]) >= 9
					If aCalcAberto[nForBanda1,5,nForBanda2,10] == "1"
						If Len(aCalcAberto[nForBanda1,5,nForBanda2]) > 12
							nBandaRec := aCalcAberto[nForBanda1,5,nForBanda2,13]
						Else
							nBandaRec := 0
						Endif
						
						If nBandaRec > 0
							Exit
						Endif
					Endif
				Endif
			Next
			If lFlagBd
				Exit
			Endif
		Next
	Endif
	
	If nBandaRec > 0
		nValCop := (nValCop*nBandaRec)/100
	Endif
	
	If cConsFt == "1"
		nValCop       := nValCop*nFatMul
	Endif

	nQtd    := (nPerVia/100)*nQtd	
	nVlrEve := nValCop*nQtd
	nVlrBPF := nValCop*nQtd
	nVlrPF  := nValCop*nQtd
	
	If nPerCop > 0
		nVlrPF   := (( nVlrPF * nPerCop ) /100)
	Endif
	
ElseIf nValCop > 0 .and. lAprPto
	
	nVlrEve := nVlrTBES
	nVlrBPF := nValCop*nQtd
	
	If nPerCop > 0
		nVlrPF  := (( nVlrBPF * nPerCop ) /100)
	Else
		nVlrPF  := nValCop*nQtd
	Endif
	
ElseIf nPerCop > 0
	If nValUs > 0
		nVlrEve := nVlrTBES
	Endif
	
	If nValCop == 0
		nVlrBPF := nVlrEve
	Else
		nVlrBPF := nValCop*nQtd
	Endif
	nVlrPF  := (( nVlrBPF * nPerCop ) /100)
ElseIf nValUS > 0
	nVlrEve := nVlrTBES
	nVlrBPF := nVlrTBES
	nVlrPF  := nVlrTBES
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Adiciona o valor do Timbre (localizacao uruguai)                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If cPaisLoc == "URU" .And. nVlrTimbre > 0
   nVlrEve += nVlrTimbre
   nVlrBPF += nVlrTimbre
   nVlrPF  += nVlrTimbre
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Trata a majoracao.
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If PLSALIASEX("B59") .And. FindFunction("PlsCalMaj") .And. !Empty(cCodRda) .And. !Empty(cCodInt) .And. !Empty(dDatPro)

	nPerMaj := PlsCalMaj(cCodRda, cCodInt, dDatPro, cTipoGuia)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Trata cabecalho
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	If nPerMaj > 0
		nVlrBPF	:= nVlrBPF+(nVlrBPF*nPerMaj/100)
		nVlrPF	:= nVlrPF+(nVlrPF*nPerMaj/100)
		nVlrTPF := nVlrTPF+(nVlrTPF*nPerMaj/100) 
	EndIf
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Trata os itens
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	If nPerMaj>0
		For nFor := 1 To Len(aRetCalc[1])
	       For nInd := 1 To Len(aRetCalc[1,nFor,5])
	           aRetCalc[1,nFor,5,nInd,4] := aRetCalc[1,nFor,5,nInd,4]+(aRetCalc[1,nFor,5,nInd,4]*nPerMaj/100)
	           nTotAux += aRetCalc[1,nFor,5,nInd,4]
	       Next           
	    Next
	    aRetCalc[2] := nTotAux
	EndIf   
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se existir trata a taxa de administracao...                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nTaxa > 0           
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Cobrar a taxa administrativa com base no resultado do valor da co-participacao
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
   	If cModCTX == "1"
      nVlrTax := Round(((nVlrPF*nTaxa)/100),2)
      nVlrTPF := Round(nVlrPF,2) + nVlrTax
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Cobrar a taxa administrativa com base no valor cheio da co-participacao
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
   	Else
      nVlrTax := Round(((nVlrBPF*nTaxa)/100),2)
      nVlrTPF := Round(nVlrPF,2) + nVlrTax
   Endif   
   
Else
   nVlrTPF := nVlrPF
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Ponto de Entrada
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If ExistBlock("PLSMBLF")    
   aParPtoEnt := {nPerCop,nValCop,nTaxa,nValUs,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra,cCodInt,cCodEmp,;
                  cMatric,cTipReg,cCodPla,cVerPla,cOpeOri,dDatPro,nQtd,cCodPad,cCodPro,cCodLoc,cCodRda,;
                  lCompra,cRegAte,cCodTabCop,nVlrEve,cTipPre,nVlrTBES,nVlrBPF,nVlrTPF,nVlrPF,nVlrTax,;
                  nSlvBase,nSlvPerc,nSlvTx,nSlvTotal,nPerda,cFranquia,nPerHorEsp,cNivAut,cChvAut,aRetCom}
                  
   aRetPto := ExecBlock("PLSMBLF",.F.,.F.,aParPtoEnt)
   
   nVlrtPF := aRetPto[1]
Endif   

nVlrBFranq := nVlrtPF

If nLimFra > 0 .And. (nVlrBFranq/nQtd) > nLimFra 
   nSlvBase  := nVlrPF
   nSlvPerc  := nTaxa
   nSlvTx    := nVlrTax
   nSlvTotal := nVlrBFranq
   nPerda    := 100-((nLimFra*100)/nVlrBFranq)
   cFranquia := "1"
   
   If nTaxa == 0                                                          		   
      nVlrPF  := ((nVlrPF-(nVlrPF*nPerda)/100)) 
                                                     
      If GetNewPar("MV_PLSMFQT","1") == "1"
      		nVlrPF := nVlrPF * nQtd
      Endif
      
      nVlrBPF := nVlrPF
      nVlrTPF := nVlrPF
   Else      
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Este parametro visa o calculo da taxa independente da franquia,      |
		//Ё ou seja, cobra-se a taxa sobre o valor base + a franquia			 |
		//| Para tal deve-se colocar no parametro conteudo igual a 0 (char)		 |
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      	If GetNewPar("MV_PLSFCFR","1") == "1"  
      	
	   		nVlrPF  := ((nVlrPF-(nVlrPF*nPerda)/100)) 
	      	nVlrTax := ((nVlrTax-(nVlrTax*nPerda)/100))                           
	      	
		    If GetNewPar("MV_PLSMFQT","1") == "1"      
		    	nVlrPF  := nVlrPF * nQtd
		       	nVlrTax := nVlrTax * nQtd
		    Endif       
		    nVlrBPF := nVlrPF
		    nVlrTPF := nVlrPF + nVlrTax    		    
   		Else	 
   		 	nVlrPF  := nLimFra                     
   		 	
		    If GetNewPar("MV_PLSMFQT","1") == "1"
		    	nVlrPF  := nVlrPF * nQtd
		    	//nVlrTax := nVlrTax * nQtd
		    Endif
		    
		    nVlrBPF := nVlrPF
		    nVlrTPF := nVlrPF + nVlrTax
   		Endif
   Endif    
       
   If nVlrMaPF > 0 .and. lPagDif
   		nDif    := nVlrEve - (nVlrMaPF*nQtd)    
        nVlrPF  += nDif   //nVlrBPF += nDif
      	nVlrTPF += nDif
   Endif   
   
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Valor esta em real, devo colocar 
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If nValCop > 0

   nSubItens   := Len(aRetCalc[1])
   nPercenSub  := 100/nSubItens
   
   If nSubItens == 0
	   nPerCop    := 0
	   nValCop    := 0
	   nTaxa      := 0
	   nValUs     := 0
	   lExistia   := .F.
	   cPgNoAto   := '0'
	   cPgDrRDA   := '0'
	   nLimFra    := 0
	   nVlrTBES	  := 0
	   nVlrBPF	  := 0
	   nVlrTPF	  := 0
	   nVlrPF	  := 0
	   nVlrTax	  := 0
	   nSlvBase	  := 0
	   nSlvPerc	  := 0
	   nSlvTx	  := 0
	   nSlvTotal  := 0
	   nPerda	  := 0
	   cFranquia  := '0'
	   nPerHorEsp := 0
   Else
       aRetCalc[2] := nVlrTPF
   	   aRetCalc[4] := cAlias
	   For nFor := 1 To Len(aRetCalc[1])
	       For nInd := 1 To Len(aRetCalc[1,nFor,5])
	           aRetCalc[1,nFor,5,nInd,1] := (aRetCalc[1,nFor,5,nInd,1]*nPercenSub)/100
	           aRetCalc[1,nFor,5,nInd,2] := cAlias     
	           aRetCalc[1,nFor,5,nInd,5] := (aRetCalc[1,nFor,5,nInd,5]*nPercenSub)/100
	           aRetCalc[1,nFor,5,nInd,7] := GetNewPar("MV_SIMB1","R$")
	       Next
	   Next    
	Endif
Endif                               
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ponto de entrada para manipular dados de co-participacao, depois q 	 |
//| ja sei o valor do procedimento								         |
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
If ExistBlock("PLSRETC2")

   aParPtoEnt := {nPerCop,nValCop,nTaxa,nValUs,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra,cCodInt,cCodEmp,;
                  cMatric,cTipReg,cCodPla,cVerPla,cOpeOri,dDatPro,nQtd,cCodPad,cCodPro,cCodLoc,cCodRda,;
                  lCompra,cRegAte,cCodTabCop,nVlrEve,cTipPre,nVlrTBES,nVlrBPF,nVlrTPF,nVlrPF,nVlrTax,;
                  nSlvBase,nSlvPerc,nSlvTx,nSlvTotal,nPerda,cFranquia,nPerHorEsp,cNivAut,cChvAut,aRetCom}

   aRetPto    := ExecBlock("PLSRETC2",.F.,.F.,aParPtoEnt)

   nPerCop    := aRetPto[1]
   nValCop    := aRetPto[2]
   nTaxa      := aRetPto[3]
   nValUs     := aRetPto[4]                                                                     
   cAlias     := aRetPto[5]
   lExistia   := aRetPto[6]
   cPgNoAto   := aRetPto[7]
   cPgDrRDA   := aRetPto[8]
   nLimFra    := aRetPto[9]
   lCompra    := aRetPto[10]
   cRegAte    := aRetPto[11]
   cCodTabCop := aRetPto[12]
   If Len(aRetPto) >= 13
		nVlrTBES	:= aRetPto[13]
		nVlrBPF		:= aRetPto[14]
		nVlrTPF		:= aRetPto[15]
		nVlrPF		:= aRetPto[16]
		nVlrTax		:= aRetPto[17]
    	nSlvBase	:= aRetPto[18]
     	nSlvPerc	:= aRetPto[19]
      	nSlvTx		:= aRetPto[20]
       	nSlvTotal	:= aRetPto[21]
        nPerda		:= aRetPto[22]
        cFranquia	:= aRetPto[23]    
        nPerHorEsp  := aRetPto[24]    
   Endif
Endif  
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё se existe a co-participacao mas ela indica que nada deve ser cobrado
//| isso normalmente ocorre quando se cadastra, por exemplo...
//| quantidade ate 2 valor R$0,00.  
//| quantidade ate 999 valor R$50,00.
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд 
lForcZer := nPerCop == 0 .and. nValCop == 0 .and. lExistia .and. !Empty(cAlias)

Eval(bRest)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da Rotina
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд 
Return({lExistia,cMsg,cCodTabCop,cTipoTab,round(nPerCop,2),round(nVlrTBES,2),round(nTaxa,2),0,nValCop,;
	    nValUs,round(nVlrBPF,2),round(nVlrTPF,2),round(nVlrPF,2),round(nVlrTax,2),cAlias,;
        cPgNoAto,aRetCalc,cPgDrRDA,round(nLimFra,2),round(nSlvBase,2),round(nSlvPerc,2),;
        round(nSlvTx,2),round(nSlvTotal,2),round(nPerda,2),cFranquia,round(nPerHorEsp,2),;
        lForcZer,lCopPag,nPerMaj})
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Objeto     Ё PLSTABCOP  Ё Autor Ё Tulio Cesar          Ё Data Ё 23.11.2002 Ё╠╠
╠╠цддддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠Ё Descri┤└o  Ё Pesquisa qual a tabela de co-participao e percentual ou valor Ё╠╠
╠╠цддддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso        Ё Advanced Protheus 7.10                                        Ё╠╠
╠╠цддддддддддддеддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Parametros Ё cCodPad    -> Codigo do Tipo de Tabela                        Ё╠╠
╠╠Ё            Ё cCodPro    -> Codigo do Procedimento                          Ё╠╠
╠╠Ё            Ё cCodInt    -> Codigo da Operadora                             Ё╠╠
╠╠Ё            Ё cRDA       -> Codigo da Rede de Atendimento                   Ё╠╠
╠╠Ё            Ё cEspec     -> Codigo da especialidade que a RDA executou      Ё╠╠
╠╠Ё            Ё cSubEsp    -> Codigo da sub-especialidade que a RDA executou  Ё╠╠
╠╠Ё            Ё cCodLoc    -> Codigo do Local de Atendimento da RDA           Ё╠╠
╠╠цддддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё             ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL               Ё╠╠
╠╠цдддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Programador Ё Data   Ё BOPS Ё  Motivo da Altera┤└o                         Ё╠╠
╠╠цдддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠юдддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSTABCOP(cCodPad,cCodPro,cCodInt,cCodRDA,cEspec,cSubEsp,cCodLoc,cObsoleto,;
                   cCodEmp,cConEmp,cVerCon,cSubCon,cVerSub,cCodPla,cOpeOri,cVerPla,cGrpInt,cTipPre,cMunAte,;
                   lVerPgAto,lCompra,cMatric,cTipReg,dDatAnalise,cModPag,lInterc,cNivAut,cChvAut,cCodUnm,;
                   cMes,cAno,dDatPro,cHorPro,cRegAte,cCid,nVlrApr,nQtd,aValAcu,aCobAcu,nRegBD6,aDadUsr,cFinAte,;
                   lRecursivo,lAuditoria,lMudarFase,aRdnB)
// lVerPgAto 
//
// .T. - Somente procuro "Som.Compra" Sim
// .F. - Somente procuro "Som.Compra" Nao
//
// lPagDif
// o usuario paga a diferenca entre a cop-participacao e a franquia?
//
//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё OBS.: em todos os niveis dessa funcao, deveria ser   Ё
//Ё considerado a quantidade de co-participacao.         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local aArea     := GetArea()
LOCAL cSQL      := ""
LOCAL cQRY 		:= ""
LOCAL __aNiveis := PLSESPNIV(cCodPad)
LOCAL nNiveis  	:= (__aNiveis[1]+1)
LOCAL nFor      := 1                 
LOCAL nAte      := 1
LOCAL cNameBT8 	:= BT8->(RetSQLName("BT8"))
LOCAL cNameBYK 	:= BYK->(RetSQLName("BYK"))
LOCAL cNameBHE 	:= BHE->(RetSQLName("BHE"))
LOCAL cNameBHD 	:= BHD->(RetSQLName("BHD"))
LOCAL cNameBB2 	:= BB2->(RetSQLName("BB2"))
LOCAL bCond1    := { |dDatPro,cAlias| AnaDataCOP(dDatPro,cAlias) }
LOCAL bCond2   	:= { |cAlias| &(cAlias+"->"+cAlias+"_SOMCOM") $ If(lCompra,"1","0 ") }
LOCAL bTrtVig	:= { |dDatPro,cAlias,lSql| PlRetVigCP(dDatPro,cAlias,lSql) }
LOCAL cCodTab   := ""                      
LOCAL nPerCop   := 0
LOCAL nValCop   := 0 
LOCAL nTaxa     := 0
LOCAL nValUS    := 0    
LOCAL cAlias    := ""   
LOCAL cPgNoAto  := ""
LOCAL cPgDrRDA  := ""
LOCAL lExistia  := .F.
LOCAL aRetFun   := {}
LOCAL lChkNvLoc := (GetNewPar("MV_PLSCRLI","0") == "1")
LOCAL cDiaSem   := "" 
LOCAL nLimFra   := 0
LOCAL nQtdIni   := 0
LOCAL nQtdFin   := 0
LOCAL nForEsp   := 0
LOCAL nSlvQtd   := 0
LOCAL aFaiQtd   := {}
LOCAL cREGGOP   := ""
LOCAL cGRUOPE   := ""
LOCAL lPagDif	:= .F.
LOCAL nOrdBR8   := 0
LOCAL nRecBR8   := 0
LOCAL lFlag     := .F.
LOCAL nQtdAte   := 0                                    
LOCAL aTmp      := {1,2,3,4,5}
LOCAL nAux      := 0
LOCAL nPos    	:= 0
LOCAL lCond	  	:= .T.
LOCAL cCodPadProPP := ""
LOCAL nVlrMaPF 	:= 0
Local lRetCalc 	:= .F. 
Local lAchou   	:= .F.
Local nX       	:= 0 
Local aBGS 		:= {}
Local nQt   	:= 0       
Local lVig  	:= .T.
Local cVerpro	:=""
Local cTipUsr	:=""
Local cSompro	:=""
Local nPercon	:=0
Local nVlrCop	:=0
Local cTipo		:=""
Local cKeyBGL  	:= ""
Local cCondBGL 	:= ""
Local cKeyBLX  	:= ""
Local cCondBLX 	:= ""
Local cKeyBLW  	:= ""
Local cCondBLW 	:= ""
LOCAL lValZero 	:= GetNewPar("MV_PLSVLZE",.F.)

DEFAULT cGrpInt   := ""
DEFAULT cTipPre   := ""
DEFAULT cMunAte   := ""
DEFAULT lVerPgAto := .F.
DEFAULT lCompra   := .F.
DEFAULT lInterc   := .F.                                                            
DEFAULT cNivAut   := ""
DEFAULT cChvAut   := ""
DEFAULT cCodUnm   := ""    
DEFAULT cMes      := ""    
DEFAULT cAno      := ""    
DEFAULT dDatPro   := dDataBase
DEFAULT cRegAte   := ""
DEFAULT cCid      := ""
DEFAULT nVlrApr   := 0
DEFAULT nQtd      := 1
DEFAULT aValAcu   := {}
DEFAULT aCobAcu   := {}
DEFAULT nRegBD6   := 0
DEFAULT aDadUsr   := PLSGETUSR()
DEFAULT cFinAte	  := ""
DEFAULT lRecursivo:= .T.
DEFAULT lAuditoria:= .F.
DEFAULT lMudarFase :=.T. // Criado para definir ser И uma mudanГa de fase(.T.) ou uma valorizaГУa (.F.)
DEFAULT aRdnB      := {} 

If BR8->(BR8_CODPAD+BR8_CODPSA) != cCodPad+cCodPro
	BR8->(dbSetOrder(1))
	BR8->(msSeek(xFilial("BR8")+cCodPad+cCodPro))
EndIf

/*
	// Familia / Usuario
	(BVM) - Usuario
	(BVJ) - Usuario X Grupo de Cobertura X Co-Participacao
	(BVF) - Familia
	(BVC) - Familia x Grupo de Cobertura X Co-Participacao

	// Subcontrato.
	(BLW) - Subcontrato X Procedimento X CID - Sem Vigencia
	(BLX) - Subcontrato X Procedimento X Especialidade
	(BHE) - Subcontrato X Produto X Procedimento
	(BGL) - Subcontrato X Municipio X Procedimento
	(BS9) - Subcontrato X Unidade - Nao existe tratamento
	(BGS) - Subcontrato X Tipo de Prestador
	(BHG) - Subcontrato X Produto
	(BHF) - Subcontrato X Grupo de Cobertura
	(BNX/BNZ) - Subcontrato X Co-Participacao X Horario
	(BOR) - Subcontrato x rede de atendimento x cobranca de co-participacao

	// Produto
	(BYK) - Produto X Propriedades por tipo de internacao
	(BGD) - Produto X Cobertura X MunicМpio
	(BB2/BHD) - Produto X Procedimento
	(BCW) - Produto X Tipo de Prestador
	(BHI) - Produto X Grupo de Cobertura
	(BHJ) - Produto
	(B86) - Produto x rede de atendimento x co-participacao

	// Grupo de cobertura.
	(BHK) - Grupo de Cobertura X Co	-Participacao
	(BGI) - Grupo de Operadora X Itens
	(BGH) - Grupo de Operadora
	(BHC) - Tabela Padrao
	(BWW) - Operadora X Co-Participacao Padrao
*/                
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 1 - (BOR) - Subcontrato x rede de atendimento x cobranca de co-participacao 
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If PLSALIASEX("BOR") .And. BOR->( FieldPos("BOR_BLOCOP") ) > 0
	BOR->(DbSetOrder(1))
	If ( ! lInterc .Or. lChkNvLoc ) .And. BOR->(MsSeek(xFilial("BOR")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodRDA))
	
		If BOR->BOR_BLOCOP == "1"
			lExistia := .F.
	      	cCodTab  := ""
    	  	nPerCop  := 0
	      	nValCop  := 0
    	  	cPgNoAto := ""
	      	nTaxa    := 0
    	  	nValUS   := 0
    	  	cAlias   := ""
	      	cPgDrRDA := ""
	      	
			Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra})	      	
		Endif
	Endif
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё para tratar erro no calc Co-Part devido posicionamento UsuАrio. 
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If Len(aDadUsr) >= 64 .and. aDadUsr[8] == "2"
   cREGGOP    := aDadUsr[63]
   cGRUOPE    := aDadUsr[64]
Else
	If BA3->BA3_TIPOUS == "2" .And. BQC->(FieldPos("BQC_REGGOP")) > 0 .And. BQC->(FieldPos("BQC_GRUOPE")) > 0
	   cREGGOP  := BQC->BQC_REGGOP
	   cGRUOPE  := BQC->BQC_GRUOPE
	Endif   
Endif

cDiaSem := Upper(Subs(PLSDIASEM(dDatPro),1,3))
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 2 - (BGH) - Grupo de Operadora                       
//Ё 3 - (BGI) - Grupo de Operadora X Itens                
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If lInterc .Or. cREGGOP == "1"
   aRetFun := PLSGRUOPE("1",cOpeOri,dDatAnalise,nNiveis,__aNiveis,cCodPro,cModPag,cCodPad,cEspec,cCodUnm,cCodPla,nVlrApr,IF(cREGGOP=="1",cGRUOPE,""),nil,lVerPgAto,,cCodRda,,aRdnB)

   If aRetFun[7]
      Return(aRetFun)
   Endif
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 4 - (BVM) - Usuario
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддд      
If (! lInterc .Or. lChkNvLoc) .And. ( cNivAut == "BFG" .OR. lAuditoria)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	//Ё Se nao achou o procedimento explicitamente, pesquisa pelos niveis de estrutura de procedimento
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
	aRetFun := PLSVLDCP(__aNiveis,nNiveis,"BVM",cCodInt+cCodEmp+cMatric+cTipReg+cCodPad,cCodPro,;
						cCodPro,lVerPgAto,lCompra,"CODPSA","VALCOP",dDatPro,dDatAnalise,cFinAte,;
						{||PLSINTVAL("BVM",'BVM_VIGDE','BVM_VIGATE',dDatAnalise)})
	
	If aRetFun[1]
		cAlias  := "BVM"
		Return(aRetFun[2])
	Endif
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 5 - (BVJ) - Usuario X Grupo Cobertura X Co-Participacao
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддд      
If ( ! lInterc .Or. lChkNvLoc ) .And. (cNivAut == "BFE" .or. lAuditoria)
	lVig := .T.
	BVJ->(DbSetOrder(1))//BVJ_FILIAL, BVJ_CODINT, BVJ_CODEMP, BVJ_MATRIC, BVJ_TIPREG, BVJ_CODGRU, BVJ_CODTAB
	If BVJ->(MsSeek(xFilial("BVJ")+AllTrim(cChvAut)))                                                       
	
		While ! BVJ->(Eof()) .And. BVJ->(BVJ_FILIAL+BVJ_CODINT+BVJ_CODEMP+BVJ_MATRIC+BVJ_TIPREG+BVJ_CODGRU) == xFilial("BVJ")+AllTrim(cChvAut)

			If nQtd <= BVJ->BVJ_QTD  // nQtd = BE2_QTDPRO
    			//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Tratamento da Vigencia...                          Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды                                                
       			If PLSINTVAL("BVJ",'BVJ_VIGDE','BVJ_VIGATE',dDatAnalise)
	          		//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё   Tratamento para Finalidade de atendimento          Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If BVJ->(FieldPos("BVJ_FINATE")) > 0 .And. !Empty(BVJ->BVJ_FINATE) .And. (allTrim(BVJ->BVJ_FINATE) <> allTrim(cFinAte))
						BVJ->(DbSkip())
						loop
					Endif
					
					If ( Eval(bCond1,dDatPro,"BVJ") ) .And. ( ( BVJ->BVJ_PERCOP > 0 .Or. lValZero ) .Or. BVJ->BVJ_VALCOP > 0 ) .And. ;
						( BVJ->BVJ_TIPO == "3" .Or. BVJ->BVJ_TIPO == cRegAte )
		
						lExistia:= .T.
						cCodTab := Subs(BVJ->BVJ_CODTAB,5,3)
						nPerCop := BVJ->BVJ_PERCOP
						nValCop := BVJ->BVJ_VALCOP
						nTaxa   := BVJ->BVJ_TXADM
						cPgNoAto:= "0"
						nValUS  := BVJ->BVJ_VALUS
						cAlias  := "BVJ"
						cPgDrRDA:= ""
							
						If BVJ->( FieldPos("BVJ_ANOMES") ) > 0 .and. BVJ->( FieldPos("BVJ_VLRANT") ) > 0
							If Substr(dTos(dDatAnalise),1,6) < BVJ->BVJ_ANOMES
								nLimFra := BVJ->BVJ_VLRANT
							Else
								If BVJ->(FieldPos("BVJ_LIMFRA")) > 0
									nLimFra := BVJ->BVJ_LIMFRA
								Endif
							Endif
						Else
							If BVJ->(FieldPos("BVJ_LIMFRA")) > 0
								nLimFra := BVJ->BVJ_LIMFRA
							Endif
						Endif
			                                           
						Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra})
					Endif
				EndIf
			Endif
			BVJ->(dbSkip())
		EndDo
	Endif
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 6 - (BVF) - Familia X Procedimentos                   
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If (! lInterc .Or. lChkNvLoc)  .And. (cNivAut == "BFD" .or. lAuditoria)

	aRetFun := PLSVLDCP(__aNiveis,nNiveis,"BVF",cCodInt+cCodEmp+cMatric+cCodPad,cCodPro,cCodPro,lVerPgAto,;
						lCompra,"CODPSA","VALCOP",dDatPro,dDatAnalise,cFinAte,;
						{|| PLSINTVAL("BVF",'BVF_VIGINI','BVF_VIGFIN',dDatAnalise) })
	
	If aRetFun[1]
		Return(aRetFun[2])
	Endif
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 7 - (BVC) - Familia X Grupo de Cobertura              
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддд      
If ( ! lInterc .Or. lChkNvLoc ) .And. (cNivAut == "BFC" .or. lAuditoria)
	
	If	( BVC->(FieldPos("BVC_SOMPRO")) > 0 .And. BVC->(FieldPos("BVC_TXADM")) > 0 .And. BVC->(FieldPos("BVC_PAGATO")) > 0 .And. ;
		BVC->(FieldPos("BVC_VALUS")) > 0 .And. BVC->(FieldPos("BVC_PAGRDA")) > 0 .And. BVC->(FieldPos("BVC_TIPO")) > 0 )
		
		BVC->(DbSetOrder(1)) //BVC_FILIAL, BVC_CODINT, BVC_CODEMP, BVC_MATRIC, BVC_CODGRU, BVC_CODTAB
		If BVC->(MsSeek(xFilial("BVC")+AllTrim(cChvAut)))
			
			While ! BVC->(Eof()) .And. BVC->(BVC_FILIAL+BVC_CODINT+BVC_CODEMP+BVC_MATRIC+BVC_CODGRU) == xFilial("BVC")+AllTrim(cChvAut)
				If PLSINTVAL("BVC",'BVC_VIGINI','BVC_VIGFIN',dDatAnalise)

					If nQtd <= BVC->BVC_QTD  // nQtd = BE2_QTDPRO
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё   Tratamento para Finalidade de atendimento          Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If BVC->(FieldPos("BVC_FINATE")) > 0 .And. !Empty(BVC->BVC_FINATE) .And. (allTrim(BVC->BVC_FINATE)<> allTrim(cFinAte))
							BVC->(DbSkip())
							loop
						Endif
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё   Tratamento da regra de material e medicamento      Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
						lFlag := .T.
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Se a co-participacao for cadastrada somente para     |
						//| procedimentos e o item nao for um procedimento nem   |
						//| verifico os percentuais						         |
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If BVC->BVC_SOMPRO == "1" .and. !(BR8->BR8_TPPROC $ "0,6")
							lFlag := .F.
						Endif
						
						If ( Eval(bCond2,"BVC") ) .And. ( ( BVC->BVC_PERCOP > 0 .Or. lValZero ) .Or. BVC->BVC_VALCOP > 0 ) .And. ;
							(BVC->BVC_TIPO == "3" .Or. BVC->BVC_TIPO == cRegAte ) .And. lFlag
							
							lExistia:= .T.
							cCodTab := Subs(BVC->BVC_CODTAB,5,3)
							nPerCop := BVC->BVC_PERCOP
							nValCop := BVC->BVC_VALCOP
							nTaxa   := BVC->BVC_TXADM
							cPgNoAto:= BVC->BVC_PAGATO
							nValUS  := BVC->BVC_VALUS
							cAlias  := "BVC"
							cPgDrRDA:= BVC->BVC_PAGRDA
							
							If BVC->( FieldPos("BVC_ANOMES") ) > 0 .and. BVC->( FieldPos("BVC_VLRANT") ) > 0
								If Substr(dTos(dDatAnalise),1,6) < BVC->BVC_ANOMES
									nLimFra := BVC->BVC_VLRANT
								Else
									If BVC->(FieldPos("BVC_LIMFRA")) > 0
										nLimFra := BVC->BVC_LIMFRA
									Endif
								Endif
							Else
								If BVC->(FieldPos("BVC_LIMFRA")) > 0
									nLimFra := BVC->BVC_LIMFRA
								Endif
							Endif
							
							Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra})
						Endif
					Endif
				Endif
				BVC->(dbSkip())
			Enddo
		Endif
	Endif
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 8 - (BNX/BNZ) - Subcontrato X Co-Participacao por Horario
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If PLSALIASEX("BNX")
	If ( ! lInterc .Or. lChkNvLoc )
		BNX->(DbSetOrder(1))
		If BNX->(MsSeek(xFilial("BNX")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub))
			While ! BNX->(Eof()) .And. BNX->(BNX_FILIAL+BNX_SUBCON) == xFilial("BNX")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub
				
				If ( cDiaSem == "SEG" .And. BNX->BNX_SEG == "1" ) .Or. ;
					( cDiaSem == "TER" .And. BNX->BNX_TER == "1" ) .Or. ;
					( cDiaSem == "QUA" .And. BNX->BNX_QUA == "1" ) .Or. ;
					( cDiaSem == "QUI" .And. BNX->BNX_QUI == "1" ) .Or. ;
					( cDiaSem == "SEX" .And. BNX->BNX_SEX == "1" ) .Or. ;
					( cDiaSem == "SAB" .And. BNX->BNX_SAB == "1" ) .Or. ;
					( cDiaSem == "DOM" .And. BNX->BNX_DOM == "1" ) .Or. ;
					( cDiaSem == "FER" .And. PLSFeriado(dDatPro) )
					
					BNZ->(DbSetOrder(1))
					If BNZ->(MsSeek(xFilial("BNZ")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+BNX->BNX_SEQUEN))
						
						While ! BNZ->(Eof()) .And. BNZ->(BNZ_FILIAL+BNZ_SUBCON+BNZ_SEQUEN) == ;
							xFilial("BNZ")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+BNX->BNX_SEQUEN
							
							If PLSINTVAL("BNZ",'BNZ_VIGINI','BNZ_VIGFIN',dDatAnalise)
								
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё   Tratamento para Finalidade de atendimento          Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
								If BNZ->(FieldPos("BNZ_FINATE")) > 0  .And. !Empty(BNZ->BNZ_FINATE).And. (allTrim(BNZ->BNZ_FINATE) <> allTrim(cFinAte))
									BNZ->(DbSkip())
									loop
								Endif
								
								If ( Eval(bCond2,"BNZ") ) .And. ( ( BNZ->BNZ_PERCOP > 0 .Or. lValZero ) .Or. BNZ->BNZ_VLRCOP > 0 )
									If ( cHorPro >= BNZ->BNZ_HORINI .And. cHorPro <= BNZ->BNZ_HORFIN )
										If ( BNZ->BNZ_TIPO == "3" .Or. BNZ->BNZ_TIPO == cRegAte )
											
											lExistia:= .T.
											cCodTab := Subs(BNZ->BNZ_CODTAB,5,3)
											nPerCop := BNZ->BNZ_PERCOP
											nValCop := BNZ->BNZ_VLRCOP
											nTaxa   := BNZ->BNZ_TXADM
											cPgNoAto:= BNZ->BNZ_PAGATO
											nValUS  := BNZ->BNZ_VALUS
											cPgDrRDA:= ""
											cAlias  := "BNZ"
											Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA})
										Endif
									Endif
								Endif
							Endif
							BNZ->( dbSkip() )
						Enddo
					Endif
				EndIf
				BNX->(DbSkip())
			Enddo
		Endif
	Endif
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 9 - (BLW) - Subcontrato Procedimento X Cid...
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If ( ! lInterc .Or. lChkNvLoc )
	        
	For nFor := 1 To nNiveis
		If nFor == 1
			If  BLW->( FieldPos("BLW_VERPRO") ) > 0
				cKeyBLW  := xFilial("BLW")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPla+cVerPla+cCodPad+cCodPro+cCid
				cCondBLW := 'BLW->(BLW_FILIAL+BLW_CODINT+BLW_CODIGO+BLW_NUMCON+BLW_VERCON+BLW_SUBCON+BLW_VERSUB+BLW_CODPRO+BLW_VERPRO+BLW_CODPAD+BLW_CODPSA+BLW_CID)'
			Else
				cKeyBLW  := xFilial("BLW")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPla+cCodPad+cCodPro+cCid
				cCondBLW := 'BLW->(BLW_FILIAL+BLW_CODINT+BLW_CODIGO+BLW_NUMCON+BLW_VERCON+BLW_SUBCON+BLW_VERSUB+BLW_CODPRO+BLW_CODPAD+BLW_CODPSA+BLW_CID)'
			Endif
		Else
			cCodAux := Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])
			cCodAux := cCodAux+Space(Len(BLW->BLW_CDNV01)-Len(cCodAux))
			If  BLW->( FieldPos("BLW_VERPRO") ) > 0
				cKeyBLW  := xFilial("BLW")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPla+cVerPla+cCodPad+cCodAux+cCid
				cCondBLW := 'BLW->(BLW_FILIAL+BLW_CODINT+BLW_CODIGO+BLW_NUMCON+BLW_VERCON+BLW_SUBCON+BLW_VERSUB+BLW_CODPRO+BLW_VERPRO+BLW_CODPAD+BLW_CODPSA+BLW_CID)'
			Else
				cKeyBLW  := xFilial("BLW")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPla+cCodPad+cCodAux+cCid
				cCondBLW := 'BLW->(BLW_FILIAL+BLW_CODINT+BLW_CODIGO+BLW_NUMCON+BLW_VERCON+BLW_SUBCON+BLW_VERSUB+BLW_CODPRO+BLW_CODPAD+BLW_CODPSA+BLW_CID)'
			Endif
		Endif

		SIX->(DbSetOrder(1))
		If SIX->(MsSeek("BLW"+alltrim(str(nFor))))
			BLW->(DbSetOrder(nFor))
			If BLW->(MsSeek(cKeyBLW))
				While !BLW->(Eof()) .And.  &cCondBLW == cKeyBLW
				
					If PLSINTVAL("BLW",'BLW_VIGINI','BLW_VIGFIN',dDatAnalise)

						If !( BLW->BLW_TIPO == "3" .Or. BLW->BLW_TIPO == cRegAte )
							BLW->( dbSkip() )
							Loop
						Endif
			 
						//pode considerar valores zerados..... porque pode ser uma negativa de co-participacao
 						//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё   Tratamento para Finalidade de atendimento          Ё // Validar
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If BLW->(FieldPos("BLW_FINATE")) > 0 .And. !Empty(BLW->BLW_FINATE) .And. (allTrim(BLW->BLW_FINATE) <> allTrim(cFinAte))
							BLW->( dbSkip() )
							loop
						Endif
							
						lExistia := .T.
						cCodTab  := Subs(BLW->BLW_CODTAB,5,3)
						nPerCop  := BLW->BLW_PERCOP
						nValCop  := BLW->BLW_VLRCOP
						cPgNoAto := BLW->BLW_PAGATO
						nTaxa    := BLW->BLW_TXADM
						nValUS   := BLW->BLW_VALUS
						cAlias   := "BLW"
						cPgDrRDA := ""
				
						If BLW->( FieldPos("BLW_ANOMES") ) > 0 .and. BLW->( FieldPos("BLW_VLRANT") ) > 0
							If Substr(dTos(dDatAnalise),1,6) < BLW->BLW_ANOMES
								nLimFra := BLW->BLW_VLRANT
							Else
								If BLW->(FieldPos("BLW_LIMFRA")) > 0
									nLimFra := BLW->BLW_LIMFRA
								Endif
							Endif
						Else
							If BLW->(FieldPos("BLW_LIMFRA")) > 0
								nLimFra := BLW->BLW_LIMFRA
							Endif
						Endif
						Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra})
					Endif
					BLW->( dbSkip() )
				Enddo
			Endif
		Endif
	Next
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 10 - (BLX) - Subcontrato Procedimento X Especialidade  
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддд                                     
If ( ! lInterc .Or. lChkNvLoc ) // Tratado e testado.
	BLX->(DbSetOrder(1))                                                                            
	If BLX->(FieldPos("BLX_VERPRO")) == 0
		cKeyBLX := xFilial("BLX")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPla+cCodPad+cCodPro+cEspec
		cCondBLX := 'BLX->(BLX_FILIAL+BLX_CODINT+BLX_CODIGO+BLX_NUMCON+BLX_VERCON+BLX_SUBCON+BLX_VERSUB+BLX_CODPRO+BLX_CODPAD+BLX_CODPSA+BLX_CODESP)'
	Else
		cKeyBLX := xFilial("BLX")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPla+cVerPla+cCodPad+cCodPro+cEspec
		cCondBLX := 'BLX->(BLX_FILIAL+BLX_CODINT+BLX_CODIGO+BLX_NUMCON+BLX_VERCON+BLX_SUBCON+BLX_VERSUB+BLX_CODPRO+BLX_VERPRO+BLX_CODPAD+BLX_CODPSA+BLX_CODESP)'	
	Endif                    
	
	If BLX->(MsSeek(cKeyBLX))
		While !BLX->(Eof()) .And.  &cCondBLX == cKeyBLX
			If PLSINTVAL("BLX",'BLX_VIGINI','BLX_VIGFIN',dDatAnalise)

				If !( BLX->BLX_TIPO == "3" .Or. BLX->BLX_TIPO == cRegAte )
					BLX->( dbSkip() )
					Loop
				Endif
					
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё   Tratamento para Finalidade de atendimento          Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If BLX->(FieldPos("BLX_FINATE")) > 0 .And. !Empty(BLX->BLX_FINATE) .And. (allTrim(BLX->BLX_FINATE) <> allTrim(cFinAte))
					BLX->( dbSkip() )
					Loop
				Endif
				
				//pode considerar valores zerados..... porque pode ser uma negativa de co-participacao
				lExistia := .T.
	
				cCodTab  := Subs(BLX->BLX_CODTAB,5,3)
				nPerCop  := BLX->BLX_PERCOP
				nValCop  := BLX->BLX_VLRCOP
				cPgNoAto := BLX->BLX_PAGATO
				nTaxa    := BLX->BLX_TXADM
				nValUS   := BLX->BLX_VALUS
				cAlias   := "BLX"
				cPgDrRDA := ""
	
				If BLX->( FieldPos("BLX_ANOMES") ) > 0 .and. BLX->( FieldPos("BLX_VLRANT") ) > 0
					If Substr(dTos(dDatAnalise),1,6) < BLX->BLX_ANOMES
						nLimFra := BLX->BLX_VLRANT
					Else
						If BLX->(FieldPos("BLX_LIMFRA")) > 0
							nLimFra := BLX->BLX_LIMFRA
						Endif
					Endif
				Else
					If BLX->(FieldPos("BLX_LIMFRA")) > 0
						nLimFra := BLX->BLX_LIMFRA
					Endif
				Endif
				Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra})
			Endif
			BLX->( dbSkip() )
		Enddo
	Endif
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 11 - (BGL) - Subcontrato Municipio X Procedimento        
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддд   
BGL->(DbSetOrder(1))//BGL_FILIAL, BGL_CODINT, BGL_CODIGO, BGL_NUMCON, BGL_VERCON, BGL_SUBCON, BGL_VERSUB, BGL_CODPRO, BGL_VERPRO, BGL_CODMUN, BGL_CODPAD, BGL_CDPROC
If ( ! lInterc .Or. lChkNvLoc )  // tratado - testado.
	For nFor := 1 To 2
		// Verifica primeiro pelo procedimento, depois verifica um generico.
		If nFor == 1
			cKeyBGL := cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPla+cVerPla+cMunAte+cCodPad+cCodPro
			cCondBGL := "BGL->(BGL_FILIAL+BGL_CODINT+BGL_CODIGO+BGL_NUMCON+BGL_VERCON+BGL_SUBCON+BGL_VERSUB+BGL_CODPRO+BGL_VERPRO+BGL_CODMUN+BGL_CODPAD+BGL_CDPROC)"
		Else
			cKeyBGL := cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPla+cVerPla+cMunAte
			cCondBGL := "BGL->(BGL_FILIAL+BGL_CODINT+BGL_CODIGO+BGL_NUMCON+BGL_VERCON+BGL_SUBCON+BGL_VERSUB+BGL_CODPRO+BGL_VERPRO+BGL_CODMUN)"
		Endif      
		
		If BGL->(MsSeek(xFilial("BGL")+cKeyBGL))
			While ! BGL->(Eof()) .And.  &cCondBGL == xFilial("BGL")+cKeyBGL
			
				If PLSINTVAL("BGL",'BGL_VIGINI','BGL_VIGFIN',dDatAnalise)

					If BGL->(FieldPos("BGL_FINATE")) > 0 .And. !Empty(BGL->BGL_FINATE) .And. (allTrim(BGL->BGL_FINATE) <> allTrim(cFinAte))
						BGL->(DbSkip())
						loop
					Endif
					
					If ( ( BGL->BGL_PERCOP > 0 .Or. lValZero ) .Or. BGL->BGL_VALCOP > 0) .And. (BGL->BGL_TIPO == "3" .Or. BGL->BGL_TIPO == cRegAte)						
							
						If nQtd <= BGL->BGL_QTD
		  
							lExistia := .T.
							cCodTab  := Subs(BGL->BGL_CODTAB,5,3)
							nPerCop  := BGL->BGL_PERCOP
							nValCop  := BGL->BGL_VALCOP
							cPgNoAto := BGL->BGL_PAGATO
							nTaxa    := BGL->BGL_TXADM
							nValUS   := BGL->BGL_VALUS
							cAlias   := "BGL"
							cPgDrRDA := ""
						
							If BGL->( FieldPos("BGL_ANOMES") ) > 0 .and. BGL->( FieldPos("BGL_VLRANT") ) > 0
								If Substr(dTos(dDatAnalise),1,6) < BGL->BGL_ANOMES
									nLimFra := BGL->BGL_VLRANT
								Else
									If BGL->(FieldPos("BGL_LIMFRA")) > 0
										nLimFra := BGL->BGL_LIMFRA
									Endif
								Endif
							Else
								If BGL->(FieldPos("BGL_LIMFRA")) > 0
									nLimFra := BGL->BGL_LIMFRA
								Endif
							Endif
						
							Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra})
						Endif
					Endif
				Endif
				BGL->(dbSkip())
			EndDo
		Endif
    Next
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 12 - (BHE) - Subcontrato X Produto X Procedimento       
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If ! lInterc .Or. lChkNvLoc
	For nFor := 1 To nNiveis
		
		cSQL := "SELECT BHE_QTD,BHE_LIMFRA,BHE_PAGATO, BT8_CODPSA, BHE_CODTAB, BHE_PERCOP, "
		
		If BHE->(FieldPos("BHE_PAGRDA")) > 0
			cSQL += " BHE_PAGRDA,
		Endif
		
		If BHE->(FieldPos("BHE_TIPUSR")) > 0
			cSQL += " BHE_TIPUSR, "
		EndIf
		
		If BHE->(FieldPos("BHE_FINATE")) > 0
			cSQL += " BHE_FINATE, "
		EndIf

		If BHE->( FieldPos('BHE_VIGINI') ) > 0 .And. BHE->( FieldPos('BHE_VIGFIN') ) > 0		
			cSQL += "BHE_VIGINI, BHE_VIGFIN, "
		Endif
		
		
		If BHE->( FieldPos("BHE_ANOMES") ) > 0 .and. BHE->( FieldPos("BHE_VLRANT") ) > 0
			cSQL += "BHE_ANOMES, BHE_VLRANT, "
		Endif
		
       cSQL += "BHE_VLRCOP, BHE_TXADM, BHE_VALUS, BHE_SOMCOM FROM "+cNameBHE+", "+cNameBT8
		cSQL += " WHERE "
		cSQL += "BHE_FILIAL = '"+xFilial("BHE")+"' AND "
		cSQL += "BHE_CODINT = '"+cCodInt+"' AND "
		cSQL += "BHE_CODIGO = '"+cCodEmp+"' AND "
		cSQL += "BHE_NUMCON = '"+cConEmp+"' AND "
		cSQL += "BHE_VERCON = '"+cVerCon+"' AND "
		cSQL += "BHE_SUBCON = '"+cSubCon+"' AND "
		cSQL += "BHE_VERSUB = '"+cVerSub+"' AND "
		cSQL += "BHE_CODPRO = '"+cCodPla+"' AND "
		
		If BHE->(FieldPos("BHE_VERPRO")) > 0
			cSQL += " BHE_VERPRO = '"+cVerPla+"' AND "
		Endif
		
		cSQL += "BHE_CODPAD = '"+cCodPad+"' AND "
		cSQL += "BHE_CODPSA = BT8_CODPSA AND   "
		cSQL += cNameBHE+".D_E_L_E_T_ = '' AND "
		cSQL += "BT8_CODINT = BHE_CODINT AND "
		cSQL += "BT8_CODIGO = BHE_CODIGO AND "
		cSQL += "BT8_NUMCON = BHE_NUMCON AND "
		cSQL += "BT8_VERCON = BHE_VERCON AND "
		cSQL += "BT8_SUBCON = BHE_SUBCON AND "
		cSQL += "BT8_VERSUB = BHE_VERSUB AND "
		cSQL += "BT8_CODPSA = BHE_CODPSA AND "
		cSQL += "BT8_CODPAD = BHE_CODPAD AND "
		cSQL += "BT8_CODPRO = BHE_CODPRO AND "
		
		If BT8->(FieldPos("BT8_VERPRO")) > 0 .and. BHE->(FieldPos("BHE_VERPRO")) > 0
			cSQL += "BT8_VERPRO = BHE_VERPRO AND "
		Endif
		
		If lCompra
			cSQL += "BHE_SOMCOM = '1' AND "
		Else
			cSQL += "BHE_SOMCOM <> '1' AND "
		Endif
		
		If ! Empty(cGrpInt) .And. BHE->(FieldPos("BHE_GRPINT")) > 0
			cSQL += "( BHE_GRPINT = '"+cGrpInt+"' OR BHE_GRPINT = '"+Space(Len(BHE->BHE_GRPINT))+"' ) AND "
		Endif
		
		If nFor == 1
			cSQL += "BT8_CODPSA = '"+AllTrim(cCodPro)+"' AND "
		Else
			cSQL += "BT8_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])+"' AND "
			cSQL += "BT8_NIVEL = '"+__aNiveis[2,(nFor-1),3]+"' AND "
		Endif
		
		cSQL += "( BHE_TIPO = '3' OR BHE_TIPO = '"+cRegAte+"' ) AND "
		
		cSQL += cNameBT8+".D_E_L_E_T_ = ''"     
		cSQL += " ORDER BY BHE_QTD"
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifico a quantidade para este nivel de copart        Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aFaiQtd := MonQtdCOP(cSQL,"PLSTABCOP","BHE",,,,,lCompra,dDatPro,aDadUsr,cFinAte,;
								{ || BHE->( FieldPos('BHE_VIGINI') ) > 0 .And. BHE->( FieldPos('BHE_VIGFIN') ) > 0 .and.;
								PLSINTVAL("PLSTABCOP","BHE_VIGINI","BHE_VIGFIN",dDatAnalise) },cRegAte)
		
		If Len(aFaiQtd) > 0
			
			aForEsp := aClone(AnalQtdCO2(aFaiQtd,nFor,__aNiveis,cCodPad,cCodPro,dDatPro,cCodInt,cCodEmp,cMatric,cTipReg,nQtd,nRegBD6,cHorPro,cRegAte,cGrpInt,nil,"BHF"))
			
			For nAux:= 1 to len(aForEsp)
				lExistia := .T.
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//| calcula o indice a ser aplicado por exemplo:         |
				//| suponha a parametrizacao                             |
				//| 0-3    -> R$15,00                                    |
				//| 4-9    -> R$25,00                                    |
				//| 10-999 -> R$35,00                                    |
				//| e o usuraio digiou a qtd = 17 logo deve-se cobrar    |
				//| 3*15,00 + 5*25,00 + 9*35,00						  	 |
				//| e nao 17*35,00   	                                 |
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
				cCodTab  := aFaiQtd[ aForEsp[nAux][2] , 3 ]
				nPerCop  += 1/nQtd*( aForEsp[nAux][1] * aFaiQtd[ aForEsp[nAux][2] ,4 ] )
				nValCop  += 1/nQtd*( aForEsp[nAux][1] * aFaiQtd[ aForEsp[nAux][2] ,5 ] )
				cPgNoAto := aFaiQtd[ aForEsp[nAux][2] , 6 ]
				nTaxa    := aFaiQtd[ aForEsp[nAux][2] , 7 ]
				nValUS   := aFaiQtd[ aForEsp[nAux][2] , 8 ]
				cAlias   := "BHE"
				cPgDrRDA := ""
				
				// Franquia...
				If Len(aFaiQtd[aForEsp[nAux][2]]) >= 14
					If Substr(dTos(dDatAnalise),1,6) < aFaiQtd[aForEsp[nAux][2], 14]
						nLimFra := aFaiQtd[aForEsp[nAux][2], 15]
					Else
						nLimFra := aFaiQtd[aForEsp[nAux][2],9]
					Endif
				Else
					nLimFra  := aFaiQtd[aForEsp[nAux][2],9]
				Endif
			Next
			
			If lExistia
				Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra})
			Endif
		Endif
	Next
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 13 - (BGS) - Subcontrato X Tipo de Prestador          
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If ! lInterc .Or. lChkNvLoc
	
	BGS->(DbSetOrder(1))//BGS_FILIAL, BGS_CODINT, BGS_CODIGO, BGS_NUMCON, BGS_VERCON, BGS_SUBCON, BGS_VERSUB, BGS_CODPRO, BGS_VERPRO, BGS_TIPPRE
	If BGS->(MsSeek(xFilial("BGS")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPla+cVerPla+cTipPre))
		
		While ! BGS->(Eof()) .And. BGS->(BGS_FILIAL+BGS_CODINT+BGS_CODIGO+BGS_NUMCON+;
			BGS_VERCON+BGS_SUBCON+BGS_VERSUB+BGS_CODPRO+BGS_VERPRO+BGS_TIPPRE) == ;
			xFilial("BGS")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPla+cVerPla+cTipPre
			
			If PLSINTVAL("BGS",'BGS_VIGINI','BGS_VIGFIN',dDatAnalise)
				If nQtd <= BGS->BGS_QTD
					If ( Eval(bCond2,"BGS") ) .And. ( ( BGS->BGS_PERCOP > 0 .Or. lValZero )  .Or. BGS->BGS_VLRCOP > 0 ) .And. ;
						( BGS->BGS_TIPO == "3" .Or. BGS->BGS_TIPO == cRegAte )
						
						// Tratamento da finalidade de atendimento
						If BGS->(FieldPos("BGS_FINATE")) > 0 .And. !Empty(BGS->BGS_FINATE) .And. (allTrim(BGS->BGS_FINATE) <> allTrim(cFinAte))
							BGS->(DbSkip())
							loop
						Endif
						
						lExistia:= .T.
						cCodTab := Subs(BGS->BGS_CODTAB,5,3)
						nPerCop := BGS->BGS_PERCOP
						nValCop := BGS->BGS_VLRCOP
						nTaxa   := BGS->BGS_TXADM
						cPgNoAto:= BGS->BGS_PAGATO
						nValUS  := BGS->BGS_VALUS
						cAlias  := "BGS"
						cPgDrRDA:= ""
						
						If BGS->( FieldPos("BGS_ANOMES") ) > 0 .and. BGS->( FieldPos("BGS_VLRANT") ) > 0
							If Substr(dTos(dDatAnalise),1,6) < BGS->BGS_ANOMES
								nLimFra := BGS->BGS_VLRANT
							Else
								If BGS->(FieldPos("BGS_LIMFRA")) > 0
									nLimFra := BGS->BGS_LIMFRA
								Endif
							Endif
						Else
							If BGS->(FieldPos("BGS_LIMFRA")) > 0
								nLimFra := BGS->BGS_LIMFRA
							Endif
						Endif
						
						Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra})
					Endif
				Endif
			Endif
			BGS->(dbSkip())
		Enddo
	Endif
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 14 - (BHF) - Subcontrato X Grupo de Cobertura        
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддд      
If ( ! lInterc .Or. lChkNvLoc ) .And. ( cNivAut == "BT7" .or. lAuditoria)
   BHF->(DbSetOrder(1))
   If BHF->(MsSeek(xFilial("BHF")+AllTrim(cChvAut)))
	  cChave := BHF->(BHF_FILIAL+BHF_CODINT+BHF_CODIGO+BHF_NUMCON+BHF_VERCON+BHF_SUBCON+BHF_VERSUB+BHF_CODPRO+BHF_VERPRO+BHF_CODGRU)
	
		// Novo paramentro cFinAte = Tratamento da finalidade de Atendimento.
		aFaiQtd := MonQtdCOP("","","BHF",.F.,;
							"'"+xFilial("BHF")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPla+cVerPla +BHF->BHF_CODGRU+"' == BHF->(BHF_FILIAL+BHF_CODINT+BHF_CODIGO+BHF_NUMCON+BHF_VERCON+BHF_SUBCON+BHF_VERSUB+BHF_CODPRO+BHF_VERPRO+BHF_CODGRU)",;
							'(BHF->BHF_SOMPRO == "1" .And. BR8->BR8_TPPROC $ "0,6") .or. BHF->BHF_SOMPRO <> "1" ',;
							{ || BHF->(BHF_FILIAL+BHF_CODINT+BHF_CODIGO+BHF_NUMCON+BHF_VERCON+BHF_SUBCON+BHF_VERSUB+BHF_CODPRO+BHF_VERPRO+BHF_CODGRU) == xFilial("BHF")+AllTrim(cChvAut) },lCompra,dDatPro,aDadUsr,cFinAte,;
							{ || BHF->( FieldPos('BHF_VIGINI') ) > 0 .And. BHF->( FieldPos('BHF_VIGFIN') ) > 0 .and.;
							PLSINTVAL("BHF","BHF_VIGINI","BHF_VIGFIN",dDatAnalise) },cRegAte)
	
		If Len(aFaiQtd) > 0
			aForEsp := AnalQtdCO2(aFaiQtd,1,__aNiveis,cCodPad,cCodPro,dDatPro,cCodInt,cCodEmp,cMatric,cTipReg,nQtd,nRegBD6,cHorPro,cRegAte,nil,nil,"BHF")
		
			For nAux:= 1 to len(aForEsp)
				lExistia := .T.
				cCodTab  := aFaiQtd[ aForEsp[nAux][2] , 3 ]
				nPerCop  += 1/nQtd*( aForEsp[nAux][1] * aFaiQtd[ aForEsp[nAux][2] ,4 ] )
				nValCop  += 1/nQtd*( aForEsp[nAux][1] * aFaiQtd[ aForEsp[nAux][2] ,5 ] )
				cPgNoAto := aFaiQtd[ aForEsp[nAux][2] , 6 ]
				nTaxa    := aFaiQtd[ aForEsp[nAux][2] , 7 ]
				nValUS   := aFaiQtd[ aForEsp[nAux][2] , 8 ]
				cAlias   := "BHF"
				cPgDrRDA := aFaiQtd[ aForEsp[nAux][2] , 10]
				lPagDif  := aFaiQtd[ aForEsp[nAux][2] , 12]
				nVlrMaPF := aFaiQtd[ aForEsp[nAux][2] , 13]
				
								
				If Len(aFaiQtd[aForEsp[nAux][2]]) >= 14
					If Substr(dTos(dDatAnalise),1,6) < aFaiQtd[aForEsp[nAux][2], 14]
						nLimFra := aFaiQtd[aForEsp[nAux][2], 15]
					Else
						nLimFra := aFaiQtd[aForEsp[nAux][2],9]
					Endif
				Else
					nLimFra  := aFaiQtd[aForEsp[nAux][2],9]
				Endif
			Next
		
			If lExistia
				Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra,lPagDif,nVlrMaPF})
			Endif
		Endif
	Endif
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 15 - (BOR) - Subcontrato x rede de atendimento x cobranca de co-participacao 
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If PLSALIASEX("BOR") .And. BOR->(FieldPos("BOR_PERCOP")) > 0
	BOR->(DbSetOrder(1))
	If ( ! lInterc .Or. lChkNvLoc ) .And. BOR->(MsSeek(xFilial("BOR")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodRDA))
	
		If BOR->BOR_BLOCOP <> "1"
			While !BOR->( Eof() ) .and. BOR->(BOR_CODINT+BOR_CODEMP+BOR_NUMCON+BOR_VERCON+BOR_SUBCON+BOR_VERSUB+BOR_CODCRE) ==;
										cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodRDA
									
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Se a vigencia estiver dentro do limite parametrizado...			     |
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If PLSINTVAL("BOR","BOR_VIGDE","BOR_VIGATE",dDatAnalise)

					If ( Eval(bCond2,"BOR") ) .And. ( ( BGS->BGS_PERCOP > 0 .Or. lValZero )  .Or. BGS->BGS_VLRCOP > 0 )
									
						// Tratamento da finalidade de atendimento
						If BOR->(FieldPos("BOR_FINATE")) > 0 .And. !Empty(BOR->BOR_FINATE) .And. (allTrim(BOR->BOR_FINATE) <> allTrim(cFinAte))
							BOR->(DbSkip())
							loop
						Endif				
				
						lExistia:= .T.
						cCodTab := Subs(BOR->BOR_CODTAB,5,3)
						nPerCop := BOR->BOR_PERCOP
						nValCop := BOR->BOR_VALCOP
						nTaxa   := BOR->BOR_TXADM
						cPgNoAto:= BOR->BOR_PAGATO
						nValUS  := BOR->BOR_VALUS
						cAlias  := "BOR"
						cPgDrRDA:= ""
						
						If BOR->( FieldPos("BOR_ANOMES") ) > 0 .and. BOR->( FieldPos("BOR_VLRANT") ) > 0
							If Substr(dTos(dDatAnalise),1,6) < BOR->BOR_ANOMES
								nLimFra := BOR->BOR_VLRANT
							Else	
								If BOR->(FieldPos("BOR_LIMFRA")) > 0
									nLimFra := BOR->BOR_LIMFRA
								Endif
							Endif
						Else
							If BOR->(FieldPos("BOR_LIMFRA")) > 0
								nLimFra := BOR->BOR_LIMFRA
							Endif
						Endif
						
						Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra})
					Endif
				Endif
				BOR->( dbSkip() )
			Enddo
		Endif
	Endif
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 16 - (BHG) - Subcontrato X Produto                    
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If ! lInterc .Or. lChkNvLoc
	BHG->(DbSetOrder(1))//BHG_FILIAL, BHG_CODINT, BHG_CODIGO, BHG_NUMCON, BHG_VERCON, BHG_SUBCON, BHG_VERSUB, BHG_CODPRO, BHG_VERPRO
	If BHG->(FieldPos("BHG_VERPRO")) == 0
		lCond := BHG->(MsSeek(xFilial("BHG")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPla))
	Else
		lCond := BHG->(MsSeek(xFilial("BHG")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPla+cVerPla))
	Endif
	
	If lCond
		While ! BHG->(Eof()) .And. BHG->(BHG_FILIAL+BHG_CODINT+BHG_CODIGO+BHG_NUMCON+;
				BHG_VERCON+BHG_SUBCON+BHG_VERSUB+BHG_CODPRO) == xFilial("BHG")+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+cCodPla
			                                                         
			If PLSINTVAL("BHG",'BHG_VIGINI','BHG_VIGFIN',dDatAnalise)
			
				If nQtd <= BHG->BHG_QTD
					If BHG->(FieldPos("BHG_VERPRO")) > 0 .and. BHG->BHG_VERPRO <> cVerPla
						BHG->(DbSkip())
						loop
					Endif
							
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё   Tratamento para Finalidade de atendimento          Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If BHG->(FieldPos("BHG_FINATE")) > 0 .And. !Empty(BHG->BHG_FINATE) .And. (allTrim(BHG->BHG_FINATE) <> allTrim(cFinAte))
						BHG->(DbSkip())
						loop
					Endif

					//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё   Tratamento para tipo de usuario                    Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If BHG->(FieldPos("BHG_TIPUSR")) > 0 .And. !Empty(BHG->BHG_TIPUSR) .And. Len(aDadUsr) >= 82 .And. BHG->BHG_TIPUSR <> aDadUsr[82]
						BHG->(DbSkip())
						loop
					Endif
					
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё   Tratamento da regra de material e medicamento      Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
					lFlag := .T.
					If BHG->(FieldPos("BHG_SOMPRO")) > 0
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Se a co-participacao for cadastrada somente para     |
						//| procedimentos e o item nao for um procedimento nem   |
						//| verifico os percentuais						         |
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If BHG->BHG_SOMPRO == "1" .and. !(BR8->BR8_TPPROC $ "0,6")
							lFlag := .F.
						Endif
					Endif
					
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё   Tratamento da regra de considera tab padrao        Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If  BHG->(FieldPos("BHG_CONSTB")) > 0 .and.;
						BR8->(FieldPos("BR8_COBPAR")) > 0
						If  BHG->BHG_CONSTB == "1" .and. BR8->BR8_COBPAR <> "1"
							lFlag := .F.
						Endif
					Endif
						
					If ( Eval(bCond2,"BHG") ) .And. ( ( BHG->BHG_PERCOP > 0 .Or. lValZero ) .Or. BHG->BHG_VLRCOP > 0 ) .And. ;
						( BHG->BHG_TIPO == "3" .Or. BHG->BHG_TIPO == cRegAte ) .And. ;
						lFlag
							
						lExistia:= .T.
						cCodTab := Subs(BHG->BHG_CODTAB,5,3)
						nPerCop := BHG->BHG_PERCOP
						nValCop := BHG->BHG_VLRCOP
						nTaxa   := BHG->BHG_TXADM
						cPgNoAto:= BHG->BHG_PAGATO
						nValUS  := BHG->BHG_VALUS
						cAlias  := "BHG"
								
						If BHG->( FieldPos("BHG_ANOMES") ) > 0 .and. BHG->( FieldPos("BHG_VLRANT") ) > 0
							If Substr(dTos(dDatAnalise),1,6) < BHG->BHG_ANOMES
								nLimFra := BHG->BHG_VLRANT
							Else
								nLimFra := BHG->BHG_LIMFRA
							Endif
						Else
							nLimFra  := BHG->BHG_LIMFRA
						Endif
								
						If BHG->(FieldPos("BHG_PAGRDA")) > 0
							cPgDrRDA:= BHG->BHG_PAGRDA
						Else
							cPgDrRDA:= ""
						Endif
								
						Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra})
					Endif
				Endif
			Endif
			BHG->( dbSkip() )
		Enddo
	Endif
Endif	
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 17 - (BS9) - Subcontrato X Unidade			         
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддд      
If ( ! lInterc .Or. lChkNvLoc ) .AND. PLSALIASEX("BS9")

	cSql := "SELECT * FROM "+RetSqlName("BS9")+" WHERE BS9_FILIAL = '"+xFilial("BS9")+"' "
	cSql += "AND BS9_SUBCON = '"+cCodInt+cCodEmp+cConEmp+cVerCon+cSubCon+cVerSub+"' "
	cSql += "AND BS9_CODUNI = '"+cCodUnm+"' "
	cSql += "AND D_E_L_E_T_ = ' '"
	PlsQuery(cSql, "TRBBS9")				
				
	While !TRBBS9->( Eof() )
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se a vigencia estiver dentro do limite parametrizado...			   |
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If PLSINTVAL("TRBBS9","BS9_VIGDE","BS9_VIGATE",dDatAnalise)				
		
			If ( Eval(bCond2,"BS9") ) .And. ( TRBBS9->BS9_PERCOP > 0 .Or. lValZero )
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё   Tratamento para Finalidade de atendimento          Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If BS9->(FieldPos("BS9_FINATE")) > 0 .And. !Empty(TRBBS9->BS9_FINATE) .And. (allTrim(TRBBS9->BS9_FINATE) <> allTrim(cFinAte))
					TRBBS9->(DbSkip())
					loop
				Endif		
		
				lExistia:= .T.
				cCodTab := Subs(TRBBS9->BS9_CODTAB,5,3)
				nPerCop := TRBBS9->BS9_PERCOP
				nValCop := TRBBS9->BS9_VALCOP
				nTaxa   := TRBBS9->BS9_TXADM
				cPgNoAto:= TRBBS9->BS9_PAGATO
				nValUS  := TRBBS9->BS9_VALUS
				cAlias  := "BS9"
				cPgDrRDA:= ""
		
				If BS9->( FieldPos("BS9_ANOMES") ) > 0 .and. BS9->( FieldPos("BS9_VLRANT") ) > 0
					If Substr(dTos(dDatAnalise),1,6) < TRBBS9->BS9_ANOMES
						nLimFra := TRBBS9->BS9_VLRANT
					Else
						If BS9->(FieldPos("BS9_LIMFRA")) > 0
							nLimFra := TRBBS9->BS9_LIMFRA
						Endif
					Endif
				Else
					If BS9->(FieldPos("BS9_LIMFRA")) > 0
						nLimFra := TRBBS9->BS9_LIMFRA
					Endif
				Endif
			                     
				TRBBS9->( dbCloseArea() )
				Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra})
			Endif
		Endif
		TRBBS9->( dbSkip() )
	Enddo
	TRBBS9->( dbCloseArea() )
Endif						
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 18 - (BYK) - Produto X Propriedades p/ Grp de Internacao
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
SIX->(DbSetOrder(1))
If (! lInterc .Or. lChkNvLoc) .And.;
	SIX->(MsSeek("BYK2"))
	
	If SIX->(MsSeek("BQR2"))
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё  Se neste prod existe o conceito					 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
		BQR->(DbSetOrder(2))
		If !Empty(cGrpInt) .and. BQR->(MsSeek(xFilial("BQR")+cGrpInt))		
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё  Verifico se para este grp de internacao existe a	 |
			//|  algum procedimento relacionado						 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
			For nFor := 1 To (nNiveis+2)
				
				If nFor == 1
					cChave  := xFilial("BYK")+cCodInt+cCodPla+cVerPla+cGrpInt+cCodPad+cCodPro
					
				Elseif nFor <= nNiveis
					cCodAux := Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])
					cChave  := xFilial("BYK")+cCodInt+cCodPla+cVerPla+cGrpInt+cCodPad+cCodAux
				
				ElseIf nFor == (nNiveis+1)
					cChave  := xFilial("BYK")+cCodInt+cCodPla+cVerPla+cGrpInt+cCodPad+Space(Len(cCodPro))
					                                                             
				ElseIf nFor == (nNiveis+2)
					cChave  := xFilial("BYK")+cCodInt+cCodPla+cVerPla+cGrpInt+Space(Len(cCodPad))+Space(Len(cCodPro))					
					
				Endif
				
				BYK->(DbSetOrder(2))
				If BYK->(MsSeek(cChave))

					//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё  crio o aFaiQtd via Seek					    		Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
					aFaiQtd := aClone(MonQtdCOP("","","BYK",.F.,;
												"'"+cChave+"' == BYK->(BYK_FILIAL+BYK_CODIGO+BYK_VERSAO+BYK_GRPINT+BYK_TIPINT+BYK_CODPAD+BYK_CODPSA)",;
												,,,dDatPro,aDadUsr,cFinAte,{ || BYK->( FieldPos('BYK_VIGDE') ) > 0 .And. BYK->( FieldPos('BYK_VIGATE') ) > 0 .and.;
												PLSINTVAL("BYK","BYK_VIGDE","BYK_VIGATE",dDatAnalise) },cRegAte))
					
					If Len(aFaiQtd) > 0
						
						aForEsp := aClone(AnalQtdCO2(aFaiQtd,nFor,__aNiveis,cCodPad,cCodPro,dDatPro,cCodInt,cCodEmp,cMatric,cTipReg,nQtd,nRegBD6,cHorPro,cRegAte,cGrpInt,nil,"BYK"))
						
						For nAux:= 1 to len(aForEsp)
							lExistia := .T.
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//| calcula o indice a ser aplicado por exemplo:         |
							//| suponha a parametrizacao                             |
							//| 0-3    -> R$15,00                                    |
							//| 4-9    -> R$25,00                                    |
							//| 10-999 -> R$35,00                                    |
							//| e o usuraio digiou a qtd = 17 logo deve-se cobrar    |
							//| 3*15,00 + 5*25,00 + 9*35,00						  	 |
							//| e nao 17*35,00   	                                 |
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
							cCodTab  := aFaiQtd[ aForEsp[nAux][2] , 3 ]
							nPerCop  += 1/nQtd*( aForEsp[nAux][1] * aFaiQtd[ aForEsp[nAux][2] ,4 ] )
							nValCop  += 1/nQtd*( aForEsp[nAux][1] * aFaiQtd[ aForEsp[nAux][2] ,5 ] )
							cPgNoAto := aFaiQtd[ aForEsp[nAux][2] , 6 ]
							nTaxa    := aFaiQtd[ aForEsp[nAux][2] , 7 ]
							nValUS   := aFaiQtd[ aForEsp[nAux][2] , 8 ]
							cAlias   := "BYK"
							cPgDrRDA := ""
							
							// Franquia...
							If Len(aFaiQtd[aForEsp[nAux][2]]) >= 14
								If Substr(dTos(dDatAnalise),1,6) < aFaiQtd[aForEsp[nAux][2], 14]
									nLimFra := aFaiQtd[aForEsp[nAux][2], 15]
								Else
									nLimFra := aFaiQtd[aForEsp[nAux][2],9]
								Endif
							Else
								nLimFra  := aFaiQtd[aForEsp[nAux][2],9]
							Endif
							
						Next
						If lExistia
							Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra})
						Endif
					Endif
				Endif
			Next
		Endif
	Endif
	
	If  SIX->(MsSeek("BYK3"))     .And.;
		SIX->(MsSeek("BYK4"))     .And.;
		SIX->(MsSeek("BYK5"))     .And.;
		BYK->(FieldPos("BYK_NIVCID")) > 0
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё  Se neste prod existe o conceito					 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
		BYK->(DbSetOrder(2))
		If BYK->(MsSeek(xFilial("BYK")+cCodInt+cCodPla+cVerPla+cGrpInt)) .and. !Empty(cGrpInt)
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё  Checo a regra do PROCEDIMENTO + CID				 |
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
			For nFor := 1 To (nNiveis+2)
				
				cSQL := "SELECT BYK_QTD,BYK_LIMFRA,BYK_PAGATO,BYK_CODTAB,BYK_PERCOP,BYK_PAGRDA, "
				
		        If BYK->( FieldPos("BYK_ANOMES") ) > 0 .and. BYK->( FieldPos("BYK_VLRANT") ) > 0
	               cSQL += "BYK_ANOMES, BYK_VLRANT, "
		        Endif
		        
		        If BYK->(FieldPos("BYK_TIPUSR")) > 0        
                   cSQL += " BYK_TIPUSR, "
                EndIf 
                
                If BYK->(FieldPos("BYK_FINATE")) > 0        
                   cSQL += " BYK_FINATE, "
                EndIf 
                
				cSQL += "BYK_VLRCOP,BYK_TXADM,BYK_VALUS,BYK_SOMCOM FROM "+cNameBYK+" "
				cSQL += "WHERE "
				cSQL += "BYK_FILIAL = '"+xFilial("BHE")+"' AND "
				cSQL += "BYK_CODIGO = '"+cCodInt+cCodPla+"' AND "
				cSQL += "BYK_VERSAO = '"+cVerPla+"' AND "
				cSQL += "BYK_GRPINT = '"+subs(cGrpInt,1,1)+"' AND "
				cSQL += "BYK_TIPINT = '"+subs(cGrpInt,2,2)+"' AND "
				If nFor == 1
					cSQL += "BYK_CODPAD = '"+cCodPad+"' AND "
					cSQL += "BYK_CODPSA = '"+AllTrim(cCodPro)+"' AND "
					
				Elseif nFor <= nNiveis
					cSQL += "BYK_CODPAD = '"+cCodPad+"' AND "
					cSQL += "BYK_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])+"' AND "
					cSQL += "BYK_NIVEL = '"+__aNiveis[2,(nFor-1),3]+"' AND "
					
				ElseIf nFor == (nNiveis+1)
					cSQL += "BYK_CODPAD = '"+cCodPad+"' AND "
					cSQL += "BYK_CODPSA = '' AND "
					                                                             
				ElseIf nFor == (nNiveis+2)
					cSQL += "BYK_CODPAD = ' ' AND "
					cSQL += "BYK_CODPSA = ' ' AND "
					
				Endif
				
				If lCompra
					cSQL += "BYK_SOMCOM = '1' AND "
				Else
					cSQL += "BYK_SOMCOM <> '1' AND "
				Endif
				cSQL += cNameBYK+".D_E_L_E_T_ = '' AND "
				
				cSQL += "(BYK_CODDOE ='" + cCid + "'"
				cSQL += " OR (BYK_CDCD01='"+ subs(cCid,1,aTmp[1]) +"' AND BYK_NIVCID = '1')      "
				cSQL += " OR (BYK_CDCD02='"+ subs(cCid,1,aTmp[2]) +"' AND BYK_NIVCID = '2')      "
				cSQL += " OR (BYK_CDCD03='"+ subs(cCid,1,aTmp[3]) +"' AND BYK_NIVCID = '3')      "
				cSQL += " OR (BYK_CDCD04='"+ subs(cCid,1,aTmp[4]) +"' AND BYK_NIVCID = '4')      "
				cSQL += " OR (BYK_CDCD05='"+ subs(cCid,1,aTmp[5]) +"' AND BYK_NIVCID = '5')) AND "
				
				cSQL += "( BYK_TIPO = '3' OR BYK_TIPO = '"+cRegAte+"' )"
				cSQL += " ORDER BY BYK_QTD"
				
				aFaiQtd := MonQtdCOP(cSQL,"PLSRETBYK","BYK",,,,,,dDatPro,aDadUsr,cFinAte,;
									{ || BYK->( FieldPos('BYK_VIGINI') ) > 0 .And. BYK->( FieldPos('BYK_VIGFIN') ) > 0 .and.;
									PLSINTVAL("PLSRETBYK","BYK_VIGINI","BYK_VIGFIN",dDatAnalise) },cRegAte)
				
				If Len(aFaiQtd) > 0
					
					aForEsp := AnalQtdCO2(aFaiQtd,nFor,__aNiveis,cCodPad,cCodPro,dDatPro,cCodInt,cCodEmp,cMatric,cTipReg,nQtd,nRegBD6,cHorPro,cRegAte,cGrpInt,nil,"BYK")
					
					For nAux:= 1 to len(aForEsp)
						lExistia := .T.
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//| calcula o indice a ser aplicado por exemplo:         |
						//| suponha a parametrizacao                             |
						//| 0-3    -> R$15,00                                    |
						//| 4-9    -> R$25,00                                    |
						//| 10-999 -> R$35,00                                    |
						//| e o usuraio digiou a qtd = 17 logo deve-se cobrar    |
						//| 3*15,00 + 5*25,00 + 9*35,00						  |
						//| e nao 17*35,00   	                                  |
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
						cCodTab  := aFaiQtd[ aForEsp[nAux][2] , 3 ]
						nPerCop  += 1/nQtd*( aForEsp[nAux][1] * aFaiQtd[ aForEsp[nAux][2] ,4 ] )
						nValCop  += 1/nQtd*( aForEsp[nAux][1] * aFaiQtd[ aForEsp[nAux][2] ,5 ] )
						cPgNoAto := aFaiQtd[ aForEsp[nAux][2] , 6 ]
						nTaxa    := aFaiQtd[ aForEsp[nAux][2] , 7 ]
						nValUS   := aFaiQtd[ aForEsp[nAux][2] , 8 ]
						cAlias   := "BYK"
						cPgDrRDA := ""

						// Franquia...
						If Len(aFaiQtd[aForEsp[nAux][2]]) >= 14
							If Substr(dTos(dDatAnalise),1,6) < aFaiQtd[aForEsp[nAux][2], 14]
								nLimFra := aFaiQtd[aForEsp[nAux][2], 15]
							Else
								nLimFra := aFaiQtd[aForEsp[nAux][2],9]
							Endif
						Else
							nLimFra  := aFaiQtd[aForEsp[nAux][2],9]
						Endif						
					Next
					If lExistia
						Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra})
					Endif
				Endif
			Next
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё  Checo a regra do PROCEDIMENTO						 |
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
			For nFor := 1 To (nNiveis+2)
				
				cSQL := "SELECT BYK_QTD,BYK_LIMFRA,BYK_PAGATO,BYK_CODTAB,BYK_PERCOP,BYK_PAGRDA, "
				
				If BYK->(FieldPos("BYK_TIPUSR")) > 0        
                   cSQL += " BYK_TIPUSR, "
                EndIf 
                      
                If BYK->(FieldPos("BYK_FINATE")) > 0        
                   cSQL += " BYK_FINATE, "
                EndIf 
                       
				cSQL += "BYK_VLRCOP,BYK_TXADM,BYK_VALUS,BYK_SOMCOM FROM "+cNameBYK+" "
				cSQL += "WHERE "
				cSQL += "BYK_FILIAL = '"+xFilial("BHE")+"' AND "
				cSQL += "BYK_CODIGO = '"+cCodInt+cCodPla+"' AND "
				cSQL += "BYK_VERSAO = '"+cVerPla+"' AND "
				cSQL += "BYK_GRPINT = '"+subs(cGrpInt,1,1)+"' AND "
				cSQL += "BYK_TIPINT = '"+subs(cGrpInt,2,2)+"' AND "
				cSQL += "BYK_CODPAD = '"+cCodPad+"' AND "
				If nFor == 1
					cSQL += "BYK_CODPSA = '"+AllTrim(cCodPro)+"' AND "
					
				ElseIf nFor <= nNiveis
					cSQL += "BYK_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])+"' AND "
					cSQL += "BYK_NIVEL = '"+__aNiveis[2,(nFor-1),3]+"' AND "
					
				ElseIf nFor == (nNiveis+1)
					cSQL += "BYK_CODPAD = '"+cCodPad+"' AND "
					cSQL += "BYK_CODPSA = '' AND "
					                                                             
				ElseIf nFor == (nNiveis+2)
					cSQL += "BYK_CODPAD = ' ' AND "
					cSQL += "BYK_CODPSA = ' ' AND "
								
				Endif
				cSQL += "BYK_CODDOE = '' AND "
				
				If lCompra
					cSQL += "BYK_SOMCOM = '1' AND "
				Else
					cSQL += "BYK_SOMCOM <> '1' AND "
				Endif
				cSQL += cNameBYK+".D_E_L_E_T_ = '' AND "
				
				cSQL += "( BYK_TIPO = '3' OR BYK_TIPO = '"+cRegAte+"' ) "
				cSQL += " ORDER BY BYK_QTD"
				
				aFaiQtd := MonQtdCOP(cSQL,"PLSRETBYK","BYK",,,,,,dDatPro,aDadUsr,cFinAte,;
					{ || BYK->( FieldPos('BYK_VIGINI') ) > 0 .And. BYK->( FieldPos('BYK_VIGFIN') ) > 0 .and.;
					PLSINTVAL("PLSRETBYK","BYK_VIGINI","BYK_VIGFIN",dDatAnalise) },cRegAte)
				
				If Len(aFaiQtd) > 0
					
					aForEsp := AnalQtdCO2(aFaiQtd,nFor,__aNiveis,cCodPad,cCodPro,dDatPro,cCodInt,cCodEmp,cMatric,cTipReg,nQtd,nRegBD6,cHorPro,cRegAte,cGrpInt,nil,"BYK")
					
					For nAux:= 1 to len(aForEsp)
						lExistia := .T.
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//| calcula o indice a ser aplicado por exemplo:         |
						//| suponha a parametrizacao                             |
						//| 0-3    -> R$15,00                                    |
						//| 4-9    -> R$25,00                                    |
						//| 10-999 -> R$35,00                                    |
						//| e o usuraio digiou a qtd = 17 logo deve-se cobrar    |
						//| 3*15,00 + 5*25,00 + 9*35,00						  |
						//| e nao 17*35,00   	                                  |
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
						cCodTab  := aFaiQtd[ aForEsp[nAux][2] , 3 ]
						nPerCop  += 1/nQtd*( aForEsp[nAux][1] * aFaiQtd[ aForEsp[nAux][2] ,4 ] )
						nValCop  += 1/nQtd*( aForEsp[nAux][1] * aFaiQtd[ aForEsp[nAux][2] ,5 ] )
						cPgNoAto := aFaiQtd[ aForEsp[nAux][2] , 6 ]
						nTaxa    := aFaiQtd[ aForEsp[nAux][2] , 7 ]
						nValUS   := aFaiQtd[ aForEsp[nAux][2] , 8 ]
						cAlias   := "BYK"
						cPgDrRDA := ""

						// Franquia...
						If Len(aFaiQtd[aForEsp[nAux][2]]) >= 14
							If Substr(dTos(dDatAnalise),1,6) < aFaiQtd[aForEsp[nAux][2], 14]
								nLimFra := aFaiQtd[aForEsp[nAux][2], 15]
							Else
								nLimFra := aFaiQtd[aForEsp[nAux][2],9]
							Endif
						Else
							nLimFra  := aFaiQtd[aForEsp[nAux][2],9]
						Endif						
					Next
					If lExistia
						Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra})
					Endif
				Endif
			Next
		Endif
	Endif
Endif   
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 19 - (BGD) - Produto X Cobertura X MunicМpio
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If ! lInterc .Or. lChkNvLoc

	If BGD->(FieldPos("BGD_CODPRO")) > 0
		BGD->(DbSetOrder(1))//BGD_FILIAL, BGD_CODIGO, BGD_VERSAO, BGD_CODMUN, BGD_CODPAD, BGD_CODPRO
		If BGD->(MsSeek(xFilial("BGD")+cCodInt+cCodPla+cVerPla+cMunAte+cCodPad+cCodPro))
			
			While ! BGD->(Eof()) .And. BGD->(BGD_FILIAL+BGD_CODIGO+BGD_VERSAO+BGD_CODMUN+BGD_CODPAD+BGD_CODPRO) == xFilial("BGD")+cCodInt+cCodPla+cVerPla+cMunAte+cCodPad+cCodPro
				                                                                       
				If PLSINTVAL("BGD",'BGD_VIGINI','BGD_VIGFIN',dDatAnalise)
        	        
					If nQtd <= BGD->BGD_QTD
								
						If ( ( BGD->BGD_PERCOP > 0 .Or. lValZero ) .Or. BGD->BGD_VALCOP > 0 ) .And. ;
							( BGD->BGD_TIPO == "3" .Or. BGD->BGD_TIPO == cRegAte )
										
							If BGD->(FieldPos("BGD_FINATE")) > 0 .And. !Empty(BGD->BGD_FINATE) .And. (allTrim(BGD->BGD_FINATE) <> allTrim(cFinAte))
								BGD->(DbSkip())
								loop
							Endif									
									
							lExistia:= .T.
							cCodTab := Subs(BGD->BGD_CODTAB,5,3)
							nPerCop := BGD->BGD_PERCOP
							nValCop := BGD->BGD_VALCOP
							nTaxa   := BGD->BGD_TXADM
							nValUS  := BGD->BGD_VALUS
							cPgNoAto:= BGD->BGD_PAGATO
							cAlias  := "BGD"
							cPgDrRDA:= ""
									
							Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA})
						Endif
					Endif	
				Endif
				BGD->(dbSkip())
			EndDo
		EndIf 
	Endif
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 20 - (BGD) - Produto X Municipio                      
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If ! lInterc .Or. lChkNvLoc     

	BGD->(DbSetOrder(1))
	If BGD->(MsSeek(xFilial("BGD")+cCodInt+cCodPla+cVerPla+cMunAte))
		While ! BGD->(Eof()) .And. BGD->(BGD_FILIAL+BGD_CODIGO+BGD_VERSAO+BGD_CODMUN) == xFilial("BGD")+cCodInt+cCodPla+cVerPla+cMunAte
			
			If PLSINTVAL("BGD",'BGD_VIGINI','BGD_VIGFIN',dDatAnalise)
				If nQtd <= BGD->BGD_QTD
					If ( ( BGD->BGD_PERCOP > 0 .Or. lValZero ) .Or. BGD->BGD_VALCOP > 0 ) .And. ;
						( BGD->BGD_TIPO == "3" .Or. BGD->BGD_TIPO == cRegAte )
						
						If BGD->(FieldPos("BGD_FINATE")) > 0 .And. !Empty(BGD->BGD_FINATE) .And. (allTrim(BGD->BGD_FINATE) <> allTrim(cFinAte))
							BGD->(DbSkip())
							loop
						Endif
						
						lExistia:= .T.
						cCodTab := Subs(BGD->BGD_CODTAB,5,3)
						nPerCop := BGD->BGD_PERCOP
						nValCop := BGD->BGD_VALCOP
						nTaxa   := BGD->BGD_TXADM
						nValUS  := BGD->BGD_VALUS
						cPgNoAto:= BGD->BGD_PAGATO
						cAlias  := "BGD"
						cPgDrRDA:= ""
						
						Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA})
					Endif
				Endif
			Endif
			BGD->(DbSkip())
		Enddo
	Endif
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 21 - (BB2/BHD) - Produto X Procedimento                     
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If ! lInterc .Or. lChkNvLoc
	nAte := IF(Empty(cGrpInt),1,2)
	For nAux := 1 To nAte
		For nFor := 1 To nNiveis
			
			cSQL := "SELECT BB2_CODPSA, BHD_PAGATO, BHD_CODTAB, BHD_PERCOP, BHD_VLRCOP, BHD_TXADM, BHD_VALUS, BHD_QTD "
			If BHD->(FieldPos("BHD_PAGRDA")) > 0
				cSQL += ",BHD_PAGRDA "
			Endif
			
			If BHD->(FieldPos("BHD_PAGDIF")) > 0
				cSQL += ",BHD_PAGDIF "
			Endif
			
			If BHD->(FieldPos("BHD_LIMFRA")) > 0
				cSQL += ",BHD_LIMFRA "
			Endif
			
			If BHD->(FieldPos("BHD_VLRATE")) > 0
				cSQL += ",BHD_VLRATE "
			Endif
			
			If BHD->(FieldPos("BHD_TIPUSR")) > 0        
                cSQL += ",BHD_TIPUSR "
            EndIf 
			    
	      	If BHD->(FieldPos("BHD_FINATE")) > 0        
    	    	cSQL += ", BHD_FINATE "
        	EndIf 					
        	
        	If BHD->( FieldPos('BHD_VIGDE') ) > 0 .And. BHD->( FieldPos('BHD_VIGATE') ) > 0
	        	cSQL += ", BHD_VIGDE, BHD_VIGATE "
	        Endif
	        
			If BHD->(FieldPos("BHD_ANOMES")) > 0 .and. BHD->(FieldPos("BHD_VLRANT")) > 0 
				cSQL += ",BHD_ANOMES, BHD_VLRANT "
			Endif
			If BHD->(FieldPos("BHD_SOMCOM")) > 0 
				cSQL += ",BHD_SOMCOM "
			Endif  
			
			cSQL += " FROM "+cNameBHD+", "+cNameBB2
			
			cSQL += " WHERE "
			cSQL += "BHD_FILIAL = '"+xFilial("BHD")+"' AND "
			cSQL += "BHD_CODIGO = '"+cCodInt+cCodPla+"' AND "
			cSQL += "BHD_VERSAO = '"+cVerPla+"' AND "
			cSQL += "BHD_CODPAD = '"+cCodPad+"' AND "
			cSQL += "BHD_CODPSA = BB2_CODPSA AND   "
			cSQL += cNameBHD+".D_E_L_E_T_ = '' AND "
			cSQL += "BB2_CODIGO = BHD_CODIGO AND "
			
			If nAux == 1 //testa com o Grp de Internacao...
				If BHD->(FieldPos("BHD_GRPINT")) > 0
					If ! Empty(cGrpInt)
						cSQL += "BHD_GRPINT = '"+cGrpInt+"' AND "
					Else
						cSQL += "BHD_GRPINT = '' AND "
					Endif
				Endif
			Else //teste sempre sem o grupo de cobertura
				If BHD->(FieldPos("BHD_GRPINT")) > 0
					cSQL += "BHD_GRPINT = '' AND "
				Endif
			Endif
			
			If nFor == 1
				cSQL += "BB2_CODPSA = '"+AllTrim(cCodPro)+"' AND "
			Else
				cSQL += "BB2_CDNV0"+StrZero(nFor-1,1)+" = '"+Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])+"' AND "
				cSQL += "BB2_NIVEL = '"+__aNiveis[2,(nFor-1),3]+"' AND "
			Endif
			
			If lCompra
				cSQL += "BHD_SOMCOM = '1' AND "
			Else
				cSQL += "BHD_SOMCOM <> '1' AND "
			Endif
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё   Tratamento da vigencia								      Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cSQL += Eval(bTrtVig,dDatPro,"BHD",.T.)
			cSQL += "( BHD_TIPO = '3' OR BHD_TIPO = '"+cRegAte+"' ) AND "
			
			cSQL += cNameBB2+".D_E_L_E_T_ = ''"
			
			aFaiQtd := MonQtdCOP(cSQL,"PLSTABCOP","BHD",,,,,lCompra,dDatPro,aDadUsr,cFinAte,;
									{ || BHD->( FieldPos('BHD_VIGDE') ) > 0 .And. BHD->( FieldPos('BHD_VIGATE') ) > 0 .and.;
									PLSINTVAL("PLSTABCOP","BHD_VIGDE","BHD_VIGATE",dDatAnalise) },cRegAte)
			
			If Len(aFaiQtd) > 0
				
				aForEsp := AnalQtdCO2(aFaiQtd,nFor,__aNiveis,cCodPad,cCodPro,dDatPro,cCodInt,cCodEmp,cMatric,cTipReg,nQtd,nRegBD6,cHorPro,cRegAte,nil,nil,"BHD")
				
				For nAux:= 1 to len(aForEsp)
					lExistia := .T.
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//| calcula o indice a ser aplicado por exemplo:         |
					//| suponha a parametrizacao                             |
					//| 0-3    -> R$15,00                                    |
					//| 4-9    -> R$25,00                                    |
					//| 10-999 -> R$35,00                                    |
					//| e o usuraio digiou a qtd = 17 logo deve-se cobrar    |
					//| 3*15,00 + 5*25,00 + 9*35,00						     |
					//| e nao 17*35,00   	                                 |
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
					cCodTab  := aFaiQtd[ aForEsp[nAux][2] , 3 ]
					nPerCop  += 1/nQtd*( aForEsp[nAux][1] * aFaiQtd[ aForEsp[nAux][2] ,4 ] )
					nValCop  += 1/nQtd*( aForEsp[nAux][1] * aFaiQtd[ aForEsp[nAux][2] ,5 ] )
					cPgNoAto := aFaiQtd[ aForEsp[nAux][2] , 6 ]
					nTaxa    := aFaiQtd[ aForEsp[nAux][2] , 7 ]
					nValUS   := aFaiQtd[ aForEsp[nAux][2] , 8 ]
					cAlias   := "BHD"

					cPgDrRDA := aFaiQtd[ aForEsp[nAux][2] , 10]
					lPagDif  := aFaiQtd[ aForEsp[nAux][2] , 12]
					nVlrMaPF := aFaiQtd[ aForEsp[nAux][2] , 13] 
					
					If Len(aFaiQtd[aForEsp[nAux][2]]) >= 14
						If Substr(dTos(dDatAnalise),1,6) < aFaiQtd[aForEsp[nAux][2], 14]
							nLimFra := aFaiQtd[aForEsp[nAux][2], 15]
						Else
							nLimFra := aFaiQtd[aForEsp[nAux][2],9]
						Endif
					Else
						nLimFra  := aFaiQtd[aForEsp[nAux][2],9]
					Endif
				Next
				If lExistia
					Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra,lPagDif,nVlrMaPF})
				Endif
			Endif
		Next
	Next
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 22 - (BCW) - Produto X Tipo de Prestador              
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If ! lInterc .Or. lChkNvLoc
	BCW->(DbSetOrder(1))  //BCW_FILIAL, BCW_CODIGO, BCW_VERSAO, BCW_TIPPRE
	If BCW->(MsSeek(xFilial("BCW")+cCodInt+cCodPla+cVerPla+cTipPre))
		
		While ! BCW->(Eof()) .And. BCW->(BCW_FILIAL+BCW_CODIGO+BCW_VERSAO+BCW_TIPPRE) == ;
			xFilial("BCW")+cCodInt+cCodPla+cVerPla+cTipPre
			
			If PLSINTVAL("BCW",'BCW_VIGINI','BCW_VIGFIN',dDatAnalise)
				
				If nQtd <= BCW->BCW_QTD
					
					If ( Eval(bCond2,"BCW") ) .And. ( ( ( BCW->BCW_PERCOP > 0 .Or. lValZero ) .Or. BCW->BCW_VALCOP > 0 ) ) .And. ;
						( BCW->BCW_TIPO == "3" .Or. BCW->BCW_TIPO == cRegAte )
						
						If BCW->(FieldPos("BCW_FINATE")) > 0 .And. !Empty(BCW->BCW_FINATE) .And. (allTrim(BCW->BCW_FINATE) <> allTrim(cFinAte))
							BCW->(DbSkip())
							loop
						Endif
						
						lExistia:= .T.
						cCodTab := Subs(BCW->BCW_CODTAB,5,3)
						nPerCop := BCW->BCW_PERCOP
						nValCop := BCW->BCW_VALCOP
						nTaxa   := BCW->BCW_TXADM
						nValUS  := BCW->BCW_VALUS
						cPgNoAto:= BCW->BCW_PAGATO
						
						If BCW->( FieldPos("BCW_ANOMES") ) > 0 .and. BCW->( FieldPos("BCW_VLRANT") ) > 0
							If Substr(dTos(dDatAnalise),1,6) < BCW->BCW_ANOMES
								nLimFra := BCW->BCW_VLRANT
							Else
								If BCW->(FieldPos("BCW_LIMFRA")) > 0
									nLimFra := BCW->BCW_LIMFRA
								Endif
							Endif
						Else
							If BCW->(FieldPos("BCW_LIMFRA")) > 0
								nLimFra := BCW->BCW_LIMFRA
							Endif
						Endif
						
						cPgDrRDA:= ""
						cAlias  := "BCW"
						
						BCW->(dbCloseArea())
						Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra})
					Endif
				Endif
			Endif
			BCW->(dbSkip())
		EndDo
	EndIf
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 23 - (BHI) - Produto X Grupo de Cobertura...          
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If ( ! lInterc .Or. lChkNvLoc ) .And. (cNivAut $ "BRV|BBK" .or. lAuditoria)
	lVig := .T.
	
	cSQL := "SELECT BHI_QTD,BHI_LIMFRA,BHI_PAGATO, BHI_CODTAB, BHI_PERCOP, "
		
		If BHI->(FieldPos("BHI_PAGRDA")) > 0
			cSQL += " BHI_PAGRDA,
		Endif
		
		If BHI->(FieldPos("BHI_TIPUSR")) > 0
			cSQL += " BHI_TIPUSR, "
		EndIf
		
	
		If BHI->( FieldPos('BHI_VIGDE') ) > 0 .And. BHI->( FieldPos('BHI_VIGATE') ) > 0		
			cSQL += "BHI_VIGDE, BHI_VIGATE, "
		Endif
				
       	cSQL += "BHI_VLRCOP, BHI_TXADM, BHI_VALUS, BHI_SOMCOM FROM "+RetSqlName("BHI")+" "
		cSQL += " WHERE "
		cSQL += "BHI_FILIAL = '"+xFilial("BHI")+"' AND "
        
        If Alltrim(TCGETDB())$'ORACLE/DB2'
			cSQL+="BHI_CODINT||BHI_CODPLA||BHI_VERSAO||BHI_CODGRU ='"+cChvAut+"' AND "
		Else
			cSQL+="BHI_CODINT+BHI_CODPLA+BHI_VERSAO+BHI_CODGRU ='"+cChvAut+"' AND "
		Endif
		If lCompra
			cSQL += "BHI_SOMCOM = '1' AND "
		Else
			cSQL += "BHI_SOMCOM <> '1' AND "
		Endif
						
		cSQL += "( BHI_TIPO = '3' OR BHI_TIPO = '"+cRegAte+"' ) AND "
		
		cSQL += " D_E_L_E_T_ = ''"     
		
		
		If ExistBlock("PLSPFBHI")
		   cSQL := ExecBlock("PLSPFBHI",.F.,.F.,cSQL)
		Endif
		
		cSQL += " ORDER BY BHI_QTD"
		
		aFaiQtd := MonQtdCOP(cSQL,"PLSRETBHI","BHI",.T.,'.T.',,,;
							lCompra,dDatPro,aDadUsr,cFinAte,;
							{ || BHI->( FieldPos('BHI_VIGDE') ) > 0 .And. BHI->( FieldPos('BHI_VIGATE') ) > 0 .and.;
							PLSINTVAL("PLSRETBHI","BHI_VIGDE","BHI_VIGATE",dDatAnalise) },cRegAte)
		
		If Len(aFaiQtd) > 0
			aForEsp := AnalQtdCO2(aFaiQtd,1,__aNiveis,cCodPad,cCodPro,dDatPro,cCodInt,cCodEmp,cMatric,cTipReg,nQtd,nRegBD6,cHorPro,cRegAte,nil,lMudarFase,"BHI")
			For nAux:= 1 to len(aForEsp)
				lExistia := .T.
				cCodTab  := aFaiQtd[ aForEsp[nAux][2] , 3 ]
				If BD6->(FieldPos("BD6_CNTCOP")) > 0  
	         	    If BD6->BD6_CNTCOP <> "1" 
	         	    	nPerCop  += 1/nQtd*( aForEsp[nAux][1] * aFaiQtd[ aForEsp[nAux][2] ,4 ] ) 
	         	    Else
	         	    	nPerCop+=BD6->BD6_PERCOP
	                Endif
                Else
	                nPerCop  += 1/nQtd*( aForEsp[nAux][1] * aFaiQtd[ aForEsp[nAux][2] ,4 ] ) 
	            Endif   
				nValCop  += 1/nQtd*( aForEsp[nAux][1] * aFaiQtd[ aForEsp[nAux][2] ,5 ] )
				cPgNoAto := aFaiQtd[ aForEsp[nAux][2] , 6 ]
				nTaxa    := aFaiQtd[ aForEsp[nAux][2] , 7 ]
				nValUS   := aFaiQtd[ aForEsp[nAux][2] , 8 ]
				cAlias   := "BHI"
				cPgDrRDA := aFaiQtd[ aForEsp[nAux][2] , 10]
				lPagDif  := aFaiQtd[ aForEsp[nAux][2] , 12]
				nVlrMaPF := aFaiQtd[ aForEsp[nAux][2] , 13]
				
				If Len(aFaiQtd[aForEsp[nAux][2]]) >= 14
					If Substr(dTos(dDatAnalise),1,6) < aFaiQtd[aForEsp[nAux][2], 14]
						nLimFra := aFaiQtd[aForEsp[nAux][2], 15]
					Else
						nLimFra := aFaiQtd[aForEsp[nAux][2],9]
					Endif
				Else
					nLimFra  := aFaiQtd[aForEsp[nAux][2],9]
				Endif
			Next
			If lExistia
				Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra,lPagDif,nVlrMaPF})
			Endif
		Endif
	
Endif
   
If PLSALIASEX("B86")
	B86->(DbSetOrder(1))
	If ( ! lInterc .Or. lChkNvLoc ) .And. B86->(MsSeek(xFilial("B86")+cCodInt+cCodPla+cVerPla+cCodRDA))
		
		While !B86->( Eof() ) .and. B86->(B86_FILIAL+B86_CODINT+B86_CODPLA+B86_VERSAO+B86_CODRDA) ==;
			xFilial("B86")+cCodInt+cCodPla+cVerPla+cCodRDA
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Se a vigencia estiver dentro do limite parametrizado...			     |
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If PLSINTVAL("B86","B86_VIGDE","B86_VIGATE",dDatAnalise)
			
				If ( Eval(bCond2,"B86") ) .And. ( ( ( B86->B86_PERCOP > 0 .Or. lValZero ) .Or. B86->B86_VALCOP > 0 ) )

					If B86->(FieldPos("B86_FINATE")) > 0 .And. !Empty(B86->B86_FINATE) .And. (allTrim(B86->B86_FINATE) <> allTrim(cFinAte))
						B86->(DbSkip())
						loop
					Endif
									
					lExistia:= .T.
					cCodTab := Subs(B86->B86_CODTAB,5,3)
					nPerCop := B86->B86_PERCOP
					nValCop := B86->B86_VALCOP
					nTaxa   := B86->B86_TXADM
					cPgNoAto:= B86->B86_PAGATO
					nValUS  := B86->B86_VALUS
					cAlias  := "B86"
					cPgDrRDA:= ""
					
					If B86->( FieldPos("B86_ANOMES") ) > 0 .and. B86->( FieldPos("B86_VLRANT") ) > 0
						If Substr(dTos(dDatAnalise),1,6) < B86->B86_ANOMES
							nLimFra := B86->B86_VLRANT
						Else    	
							If B86->(FieldPos("B86_LIMFRA")) > 0
								nLimFra := B86->B86_LIMFRA
							Endif
						Endif
					Else
						If B86->(FieldPos("B86_LIMFRA")) > 0
							nLimFra := B86->B86_LIMFRA
						Endif
					Endif
					
					Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra})	
				Endif
			Endif
			B86->( dbSkip() )			
		Enddo
	Endif
Endif
			

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё 10 (BHJ) - Produto                                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! lInterc .Or. lChkNvLoc
	BHJ->(DbSetOrder(1))//BHJ_FILIAL, BHJ_CODINT, BHJ_CODPLA, BHJ_VERSAO
	If BHJ->(MsSeek(xFilial("BHJ")+cCodInt+cCodPla+cVerPla))
		aFaiQtd := MonQtdCOP("","","BHJ",.F.,'.T.',;
							'(BHF->BHF_SOMPRO == "1" .And. BR8->BR8_TPPROC $ "0,6, ") .or. BHF->BHF_SOMPRO <> "1" ',;
							{ || BHJ->(BHJ_FILIAL+BHJ_CODINT+BHJ_CODPLA+BHJ_VERSAO) == xFilial("BHJ")+cCodInt+cCodPla+cVerPla},;
							lCompra,dDatPro,aDadUsr,cFinAte,,cRegAte)
		
		If Len(aFaiQtd) > 0
			aForEsp := AnalQtdCO2(aFaiQtd,1,__aNiveis,cCodPad,cCodPro,dDatPro,cCodInt,cCodEmp,cMatric,cTipReg,nQtd,nRegBD6,cHorPro,cRegAte,nil,nil,"BHF")
			For nAux:= 1 to len(aForEsp)
				lExistia := .T.
				cCodTab  := aFaiQtd[ aForEsp[nAux][2] , 3 ]
				nPerCop  += 1/nQtd*( aForEsp[nAux][1] * aFaiQtd[ aForEsp[nAux][2] ,4 ] )
				nValCop  += 1/nQtd*( aForEsp[nAux][1] * aFaiQtd[ aForEsp[nAux][2] ,5 ] )
				cPgNoAto := aFaiQtd[ aForEsp[nAux][2] , 6 ]
				nTaxa    := aFaiQtd[ aForEsp[nAux][2] , 7 ]
				nValUS   := aFaiQtd[ aForEsp[nAux][2] , 8 ]
				cAlias   := "BHJ"
				cPgDrRDA := aFaiQtd[ aForEsp[nAux][2] , 10]
				lPagDif  := aFaiQtd[ aForEsp[nAux][2] , 12]
				nVlrMaPF := aFaiQtd[ aForEsp[nAux][2] , 13]
				
				If Len(aFaiQtd[aForEsp[nAux][2]]) >= 14
					If Substr(dTos(dDatAnalise),1,6) < aFaiQtd[aForEsp[nAux][2], 14]
						nLimFra := aFaiQtd[aForEsp[nAux][2], 15]
					Else
						nLimFra := aFaiQtd[aForEsp[nAux][2],9]
					Endif
				Else
					nLimFra  := aFaiQtd[aForEsp[nAux][2],9]
				Endif
			Next
			If lExistia
				Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra,lPagDif,nVlrMaPF})
			Endif
		Endif
	Endif
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 26 - (BHK) - Grupo de Cobertura X Co-Participacao...  
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If ( ! lInterc .Or. lChkNvLoc ) .And. (cNivAut $ "BFE,BFC,BT7,BRV"  .or. lAuditoria )
	lVig := .T.
	
	BHK->(DbSetOrder(1))//BHK_FILIAL, BHK_CODINT, BHK_CODGRU, BHK_CODPAD, BHK_CODPSA
	If BHK->(MsSeek(xFilial("BHK")+SubStr(cChvAut,1,4)+Right(AllTrim(cChvAut),3)+cCodpad+cCodpro))
		
		While !BHK->(Eof()) .And. BHK->(BHK_FILIAL+BHK_CODINT+BHK_CODGRU+BHK_CODPAD+BHK_CODPSA) == xFilial("BHK")+substr(cChvAut,1,4)+right(alltrim(cChvAut),3)+cCodpad+cCodpro
			If PLSINTVAL("BHK",'BHK_VIGINI','BHK_VIGFIN',dDatAnalise)
				If nQtd <= BHK->BHK_QTD
							
					If ( Eval(bCond2,"BHK") ) .And. ( ( ( BHK->BHK_PERCOP > 0 .Or. lValZero ) .Or. BHK->BHK_VLRCOP > 0 ) ).And. ;
						( BHK->BHK_TIPO == "3" .Or. BHK->BHK_TIPO == cRegAte )

						If BHK->(FieldPos("BHK_FINATE")) > 0 .And. !Empty(BHK->BHK_FINATE) .And. (allTrim(BHK->BHK_FINATE) <> allTrim(cFinAte))
							BHK->(DbSkip())
							loop
						Endif
													
						lExistia:= .T.
						cCodTab := Subs(BHK->BHK_CODTAB,5,3)
						nPerCop := BHK->BHK_PERCOP
						nValCop := BHK->BHK_VLRCOP
						nTaxa   := BHK->BHK_TXADM
						nValUS  := BHK->BHK_VALUS
						cPgNoAto:= BHK->BHK_PAGATO
								
						If BHK->(FieldPos("BHK_LIMFRA")) > 0
							nLimFra := BHK->BHK_LIMFRA
						Endif
								
						cAlias  := "BHK"
						Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra,lPagDif,nVlrMaPF})
					Endif
				Endif
			Endif
			BHK->(dbSkip())
		EndDo
	EndIf
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 27 - (BSY) - Local de atendimento                    
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If PLSALIASEX("BSY") .And. ! lInterc .Or. lChkNvLoc
   If ( BA3->BA3_TIPOUS == "1" .And. BI3->(FieldPos("BI3_CPFM")) > 0 .And. BI3->BI3_CPFM == "1" ) .Or. ;
      ( BA3->BA3_TIPOUS == "2" .And. BT6->(FieldPos("BT6_CPFM")) > 0 .And. BT6->BT6_CPFM == "1" )   

      BSY->(DBSetOrder(1))
      If BSY->(MsSeek(xFilial("BSY")+cCodInt+cCodLoc)) 
         While ! BSY->(Eof()) .And. BSY->(BSY_FILIAL+BSY_CODINT+BSY_CODLOC) == ;
                                     xFilial("BSY")+cCodInt+cCodLoc

               If ( Eval(bCond2,"BSY") ) .And. ( BSY->BSY_TIPO == "3" .Or. BSY->BSY_TIPO == cRegAte )            
                  lExistia:= .T.
                  cCodTab := Subs(BSY->BSY_CODTAB,5,3)
                  nPerCop := BSY->BSY_PERCOP
                  nValCop := BSY->BSY_VLRCOP              
                  nTaxa   := BSY->BSY_TXADM
                  nValUS  := BSY->BSY_VALUS                              
                  cPgNoAto:= BSY->BSY_PAGATO
                  cPgDrRDA:= BSY->BSY_PAGRDA
                  cAlias  := "BSY"                                       
                  Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA})
               Endif
         BSY->(DbSkip())
         Enddo      
      Endif
   Endif   
Endif   
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 28 - (BHC) - Tabela Padrao                           
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If ! lInterc .Or. lChkNvLoc    
	BHC->(DBSetOrder(1))//BHC_FILIAL, BHC_CODPAD, BHC_CODPSA, BHC_TIPO
	If BHC->(MsSeek(xFilial("BHC")+cCodPad+cCodPro))
		While ! BHC->(Eof()) .And. BHC->(BHC_FILIAL+BHC_CODPAD+BHC_CODPSA) == xFilial("BHC")+cCodPad+cCodPro
		
			If PLSINTVAL("BHC",'BHC_VIGINI','BHC_VIGFIN',dDatAnalise)
				If nQtd <= BHC->BHC_QTD
							
					If ( Eval(bCond2,"BHC") ) .And. ( ( BHC->BHC_PERCOP > 0 .Or. lValZero ) .Or. BHC->BHC_VLRCOP > 0 ) .And. ;
						( BHC->BHC_TIPO == "3" .Or. BHC->BHC_TIPO == cRegAte )
								
						If BHC->(FieldPos("BHC_FINATE")) > 0 .And. !Empty(BHC->BHC_FINATE) .And. (allTrim(BHC->BHC_FINATE) <> allTrim(cFinAte))
							BHC->(DbSkip())
							loop
						Endif								
								
						lExistia:= .T.
						cCodTab := Subs(BHC->BHC_CODTAB,5,3)
						nPerCop := BHC->BHC_PERCOP
						nValCop := BHC->BHC_VLRCOP
						nTaxa   := BHC->BHC_TXADM
						nValUS  := BHC->BHC_VALUS
						If BHC->(FieldPos("BHC_PAGATO")) == 0
							cPgNoAto := "0" //Neste nivel nao tem esse conceito
						Else
							cPgNoAto := BHC->BHC_PAGATO
						Endif
						
						If BHC->(FieldPos("BHC_PAGRDA")) > 0
							cPgDrRDA:= BHC->BHC_PAGRDA
						Else
							cPgDrRDA:= "0" //Neste nivel nao tem esse conceito
						Endif
							
						cAlias  := "BHC"
								
						Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA})
					Endif
				Endif
			Endif
			BHC->(dbSkip())
		EndDo
	EndIf   
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё 29 - (BWW) - Operadora X Co-Part. Padrao             
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддд
If ! lInterc .Or. lChkNvLoc    
	 lVig := .T.
	 
	BWW->(DBSetOrder(1))//BWW_FILIAL, BWW_CODINT, BWW_ANO, BWW_MES
	If BWW->(MsSeek(xFilial("BWW")+cCodInt+cAno+cMes))
		While ! BWW->(Eof()) .And. BWW->(BWW_FILIAL+BWW_CODINT+BWW_ANO+BWW_MES) == ;
			xFilial("BWW")+cCodInt+cAno+cMes
			
			If BWW->( FieldPos('BWW_VIGINI') ) > 0 .And. BWW->( FieldPos('BWW_VIGFIN') ) > 0 .And.;
				BWW->BWW_VIGINI <> CTOD(" / / ") .And. BWW->BWW_VIGINI <= dDataBase
				
				cQRY := " SELECT BWW_QTD, BWW_TIPO, BWW_CODTAB, BWW_PERCOP, BWW_VLRCOP, BWW_TXADM, BWW_PAGATO, BWW_VALUS "
				
				If BWW->(FieldPos("BWW_FINATE")) > 0 
					cQRY +=	", BWW_FINATE "
				Endif
				
				cQRY += " FROM "+RetSQLName("BWW")+" WHERE "
				cQRY += " BWW_FILIAL = '"+xFilial("BWW")+"'"
				cQRY += " AND BWW_CODINT = '"+cCodInt+"' "
				cQRY += " AND BWW_ANO = '"+cAno+"' "
				cQRY += " AND BWW_MES = '"+cMes+"' "				
				cQRY += " AND BWW_VIGINI <> ' '"
				cQRY += " AND BWW_VIGINI <= '"+DTOS(dDatAnalise)+"' "
				cQRY += " AND (BWW_VIGFIN = ' '"
				cQRY += " OR BWW_VIGFIN >= '"+DTOS(dDatAnalise)+"') "
				cQRY += " AND D_E_L_E_T_ = ' '"
				cQRY += " ORDER BY BWW_QTD "
				
				cQRY := ChangeQuery(cQRY)
				
				If Select("TRBBWW") > 0
			        TRBBWW->( DbcloseArea())
			    Endif
				
				dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQRY),"TRBBWW",.F.,.T.)
				
				If TRBBWW->(!Eof())
					While TRBBWW->(!Eof())
						If nQtd <= TRBBWW->BWW_QTD
							
							If ( Eval(bCond2,"BWW") ) .And. ( ( TRBBWW->BWW_PERCOP > 0 .Or. lValZero ) .Or. TRBBWW->BWW_VLRCOP > 0 ) .And. ;
								( TRBBWW->BWW_TIPO == "3" .Or. TRBBWW->BWW_TIPO == cRegAte )
								lExistia:= .T.                      
								
								If TRBBWW->(FieldPos("BWW_FINATE")) > 0 .And. !Empty(TRBBWW->BWW_FINATE) .And. (allTrim(TRBBWW->BWW_FINATE) <> allTrim(cFinAte))
									TRBBWW->(DbSkip())
									loop
								Endif								
																
								cCodTab := Subs(TRBBWW->BWW_CODTAB,5,3)
								nPerCop := TRBBWW->BWW_PERCOP
								nValCop := TRBBWW->BWW_VLRCOP
								nTaxa   := TRBBWW->BWW_TXADM
								nValUS  := TRBBWW->BWW_VALUS
								cPgNoAto:= TRBBWW->BWW_PAGATO
								cPgDrRDA:= ""
								cAlias  := "BWW"
								
								TRBBWW->(dbCloseArea())
								Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA})
							Endif
							Exit
						Endif
						TRBBWW->(dbSkip())
					EndDo
					TRBBWW->(dbCloseArea())
				EndIf
				
			Else
			
				If lVig
					While ! BWW->(Eof()) .And. BWW->(BWW_FILIAL+BWW_CODINT+BWW_ANO+BWW_MES) == xFilial("BWW")+cCodInt+cAno+cMes .And.;
					 	BWW->( FieldPos('BWW_VIGINI') ) > 0 .And. BWW->( FieldPos('BWW_VIGFIN') ) > 0
						
						If BWW->BWW_VIGINI  == CTOD(" / / ") .And. BWW->BWW_VIGFIN  == CTOD(" / / ")
						   lVig := .T.
						Else
							lVig := .F.
							Exit
						EndIf
						BWW->(dbSkip())
					EndDo
				EndIf
			
				If lVig .And. BWW->(MsSeek(xFilial("BWW")+cCodInt+cAno+cMes)) .AND.;
							( Eval(bCond2,"BWW") ) .And. ( ( BWW->BWW_PERCOP > 0 .Or. lValZero ) .Or. BWW->BWW_VLRCOP > 0 ) .And. ;
							( BWW->BWW_TIPO == "3" .Or. BWW->BWW_TIPO == cRegAte )
					
					If BWW->(FieldPos("BWW_FINATE")) > 0 .And. !Empty(BWW->BWW_FINATE) .And. (allTrim(BWW->BWW_FINATE) <> allTrim(cFinAte))
						BWW->(DbSkip())
						loop
					Endif	
													
					lExistia:= .T.
					cCodTab := Subs(BWW->BWW_CODTAB,5,3)
					nPerCop := BWW->BWW_PERCOP
					nValCop := BWW->BWW_VLRCOP
					nTaxa   := BWW->BWW_TXADM
					nValUS  := BWW->BWW_VALUS
					cPgNoAto:= BWW->BWW_PAGATO
					cPgDrRDA:= ""
					cAlias  := "BWW"
					
					Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA})
				Endif           
			EndIf
				
			BWW->(DbSkip())
		Enddo
	Endif
Endif

If GetNewPar("MV_PLSCPRC","0") == "1" .and. lRecursivo
	// Se chegou ate aqui, eh porque nao achou nada pela finalidade de atendimento.
	// Entao executa a funcao recursivamente para encontrar pela finalidade em branco.
	aRet := {}
	aRet := PLSTABCOP(cCodPad,cCodPro,cCodInt,cCodRDA,cEspec,cSubEsp,cCodLoc,cObsoleto,;
                   cCodEmp,cConEmp,cVerCon,cSubCon,cVerSub,cCodPla,cOpeOri,cVerPla,cGrpInt,cTipPre,cMunAte,;
                   lVerPgAto,lCompra,cMatric,cTipReg,dDatAnalise,cModPag,lInterc,cNivAut,cChvAut,cCodUnm,;
                   cMes,cAno,dDatPro,cHorPro,cRegAte,cCid,nVlrApr,nQtd,aValAcu,aCobAcu,nRegBD6,aDadUsr," ",.F.,lAuditoria)
 
 	// Testa contexto da variavel lExistia. Se for .T. И porque encontrou um nivel valido com finalidade de atendimento em branco.
 	If aRet[7]
		cCodTab := aRet[1]
		nPerCop := aRet[2]
		nValCop := aRet[3]
		nTaxa	:= aRet[4]
		nValUS	:= aRet[5]
		cAlias	:= aRet[6]
		lExistia:= aRet[7]
		cPgNoAto:= aRet[8]
		cPgDrRDA:= aRet[9]
		nLimFra	:= Iif(Len(aRet) >= 10, aRet[10], 0)
		lPagDif	:= Iif(Len(aRet) >= 11, aRet[11], .F.)
		nVlrMaPF:= Iif(Len(aRet) >= 12, aRet[12], 0)
		
		Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra,lPagDif,nVlrMaPF}) 		
	Endif
Endif

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Testa o novo campo de co-partic. para mat/med relacionado ao proc. principal... Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ! lCompra .And. Len(aValAcu) > 0 .And. BR8->(FieldPos("BR8_COBMDP")) > 0 .And. !(BR8->BR8_TPPROC $ "0,6") .And. ! Empty(BR8->BR8_TPPROC) .And. ;
   BR8->BR8_COBMDP == "1"

   nOrdBR8 := BR8->(IndexOrd())
   nRecBR8 := BR8->(Recno())
   
   lFlag := .F.
   
   For nFor := 1 To Len(aValAcu)
       BR8->(DbSetOrder(1))
       If BR8->(DbSeek(xFilial("BR8")+aValAcu[nFor,1]+aValAcu[nFor,2])) .And. BR8->BR8_COBMDP == "1" .And. (BR8->BR8_TPPROC == "0" .or. BR8->BR8_TPPROC == "6")
          cCodPadProPP := BR8->(BR8_CODPAD+BR8_CODPSA)															
          lFlag := .T.
          Exit
       Endif
   Next
   
   BR8->(DbSetOrder(nOrdBR8))
   BR8->(DbGoTo(nRecBR8))

   If lFlag
      nPos := Ascan(aCobAcu,{|x| x[1]+x[2] == cCodPadProPP})
      If nPos == 0
         nPerCop := 100
      Else
         If aCobAcu[nPos,3,1]
            nPerCop  := aCobAcu[nPos,3,5]
            nValCop  := aCobAcu[nPos,3,9]
            nTaxa    := aCobAcu[nPos,3,7]
            lExistia := .T.
            nLimFra  := aCobAcu[nPos,3,19]
         Else
            nPerCop  := 0
            nValCop  := 0
            nTaxa    := 0
            lExistia := .F.
            nLimFra  := 0
         Endif   
      Endif
      
      If lExistia
         cCodTab  := ""
         nValUS   := 0
         cPgNoAto := "0"
         cPgDrRDA := ""
         cAlias   := "CMM"                                       
         Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra})
      Endif   
   Endif   
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da Rotina
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
Return({"",0,0,0,0,"",.F.,""})
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PLSVLDCP   Ё Autor Ё Tulio Cesar         Ё Data Ё 23.01.04 Ё╠╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Realiza uma validacao generica de copartcipacao em qq nivelЁ╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSVLDCP(__aNiveis,nNiveis,cAlias,cChaveAux,cChavePro,;
                   cCodPro,lVerPgAto,lCompra,cNameCpo,cNameVlr,dDatPro,dDatAnalise,cFinAte,bVldGen)
LOCAL nFor       
LOCAL cChave
LOCAL bChaveProc:= { || If(nFor == 1,cCodPro,Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])) }
LOCAL aRetGer   := {.F.,{"",0,0,0,0,"",.F.,""}}
LOCAL bRest     := { || If(!Empty(cOldAlias),(DbSelectArea(cOldAlias),DbSetOrder(nOldOrdem),DbGoTo(nOldRecno)),nil) }
LOCAL cOldAlias := Alias()
LOCAL nOldOrdem := IndexOrd()
LOCAL nOldRecno := Recno()
LOCAL cFilSeek  := xFilial(cAlias)
LOCAL lAchou    := .F.
LOCAL bCond1    := { || AnaDataCOP(dDatPro,cAlias) }
LOCAL bCond2    := { || &(cAlias+"->"+cAlias+"_SOMCOM") == If(lCompra,"1","0") }
LOCAL lExistia  := .F.
LOCAL cCodTab
LOCAL nPerCop
LOCAL nValCop
LOCAL nTaxa
LOCAL nValUS
LOCAL cPgNoAto
LOCAL cPgDrRDA  := ""                         
LOCAL lExistNiv := Type(cAlias+"->"+cAlias+"_NIVEL") == "C"
LOCAL nOrdBR8
LOCAL nRecBR8
LOCAL nLimFra	:= 0
LOCAL lValZero  := GetNewPar("MV_PLSVLZE",.F.)

DEFAULT dDatPro 	:= dDataBase
DEFAULT dDatAnalise := dDataBase
DEFAULT cFinAte		:= ""       
DEFAULT bVldGen 	:= { || .T. }

For nFor := 1 To nNiveis
	
	cChave := cFilSeek+cChaveAux+Eval(bChaveProc)
	
	DbSelectArea(cAlias)
	DbSetOrder(nFor)
	MsSeek(cChave)
	
	If Found()
		DbSelectArea(cAlias)
		While cChave == subs(&(IndexKey()),1,Len(cChave))
			
			If nFor == 1
				lAchou := .T.
			Else
				If lExistNiv
					lAchou := (__aNiveis[2,(nFor-1),3] == &(cAlias+"->"+cAlias+"_NIVEL"))
				Else
					nOrdBR8 := BR8->(IndexOrd())
					nRecBR8 := BR8->(Recno())
					BR8->(DbSetOrder(1))
					BR8->(MsSeek(xFilial("BR8")+(&(cAlias+"->"+cAlias+"_CODPAD")+&(cAlias+"->"+cAlias+"_"+cNameCpo))))
					lAchou := __aNiveis[2,(nFor-1),3] == BR8->BR8_NIVEL
					
					BR8->(DbSetOrder(nOrdBR8))
					BR8->(DbGoTo(nRecBR8))
				Endif
			Endif
			
			If lAchou

				If &(cAlias)->(FieldPos(cAlias+"_FINATE")) > 0 .And. !Empty(&(cAlias+"->"+cAlias+"_FINATE")) .And. (allTrim(&(cAlias+"->"+cAlias+"_FINATE")) <> allTrim(cFinAte))
						
					DbSkip()
					loop
				Endif
			
				If ( Eval(bCond2) ) .And. ( Eval(bCond1) ) .And. ( Eval(bVldGen) ) .and.;
					( ( &(cAlias+"->"+cAlias+"_PERCOP") > 0 .Or. lValZero ) .Or. &(cAlias+"->"+cAlias+"_"+cNameVlr) > 0 )
					
					Eval(bRest)
					lExistia:= .T.
					cCodTab := Subs(&(cAlias+"->"+cAlias+"_CODTAB"),5,3)
					nPerCop := &(cAlias+"->"+cAlias+"_PERCOP")
					nValCop := &(cAlias+"->"+cAlias+"_"+cNameVlr)
					nTaxa   := &(cAlias+"->"+cAlias+"_TXADM")
					nValUS  := &(cAlias+"->"+cAlias+"_VALUS")
					cPgNoAto:= &(cAlias+"->"+cAlias+"_PAGATO")
					
					If &(cAlias)->( FieldPos(cAlias+"_ANOMES") ) > 0 .and. &(cAlias)->( FieldPos(cAlias+"_VLRANT") ) > 0
						If Substr(dTos(dDatAnalise),1,6) < &(cAlias+"->"+cAlias+"_ANOMES")
							nLimFra := &(cAlias+"->"+cAlias+"_VLRANT")
						Else
							If &(cAlias)->(FieldPos(cAlias+"_LIMFRA")) > 0
								nLimFra := &(cAlias+"->"+cAlias+"_LIMFRA")
							Endif
						Endif
					Else
						If &(cAlias)->(FieldPos(cAlias+"_LIMFRA")) > 0
							nLimFra := &(cAlias+"->"+cAlias+"_LIMFRA")
						Endif
					Endif
					cPgDrRDA:= ""
					Return({.T.,{cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lExistia,cPgNoAto,cPgDrRDA,nLimFra}})
				Endif
			Endif
			DbSelectArea(cAlias)
			DbSkip()
		Enddo
	Endif
Next



Return(aRetGer)
/*/                 
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддддбддддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠Ё Funcao     Ё PLSGRUOPE  Ё Autor Ё Totvs		           Ё Data Ё 02.09.2002 Ё╠╠
╠╠цддддддддддддеддддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠Ё Descri┤└o  Ё Grupo operadora											   Ё╠╠
╠╠юддддддддддддаддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSGRUOPE(cTipo,cOpeOri,dDatAnalise,nNiveis,__aNiveis,cCodPro,cModPag,cCodPad,cEspec,cCodUnd,cCodPla,nVlrApr,cGruOpe,nValUS,lVerPgAto,cFinAte,cCodRda,cRdaEdi,aRdnB)
LOCAL cCodSeq	 := ""
LOCAL cSeqRel    := ""
LOCAL nTaxGruOpe := 0
LOCAL cNvTxVld   := "0"
LOCAL nFor
LOCAL cCodTab    := ""
LOCAL cPgNoAto   := "0"
LOCAL cPgDrRDA   := ""
LOCAL nPerCop    := 0
LOCAL nValCop    := 0
LOCAL nTaxa      := 0
LOCAL nVlrFil	 := 0
LOCAL nBanda     := 0
LOCAL nOrdBA0    := BA0->(IndexOrd())
LOCAL nRecBA0    := BA0->(Recno())                                             
LOCAL bRest      := { || BA0->(DbGoTo(nRecBA0)), BA0->(DbSetOrder(nOrdBA0)) }
LOCAL lOK        := .F.                                  
LOCAL cCodAux      
LOCAL lPesUnd    := .F. 
LOCAL cNivTax    := ""
LOCAL aRetpto
LOCAL aRetB7U    := {}     
Local nBmq       := 0     
Local cCdUde     := ""
Local nRecBMQ    := 0                    
Local nRecBD3    := 0     
Local lAcFor     := .F.
DEFAULT cCodPla  := ""
DEFAULT nVlrApr  := 0
DEFAULT cGruOpe  := ""
DEFAULT nValUS   := 0
DEFAULT lVerPgAto:= .F.
DEFAULT cFinAte	 := ""
DEFAULT cCodRda  := ""
DEFAULT cRdaEdi  := ""   
DEFAULT aRdnB    := {}

If cTipo == "1" //Recebimento
   lPesUnd := .T.
Else
   lPesUnd := !Empty(cCodUnd)
Endif                  

BD3->(DbSetOrder(1))

If Empty(cGruOpe)
   BA0->(DbSetOrder(1))
   BA0->(MsSeek(xFilial("BA0")+cOpeOri))
   cGruOpe := BA0->BA0_GRUOPE
Endif   

If ExistBlock("PLSGROPE")
   aRetPto := ExecBlock("PLSGROPE",.F.,.F.,{cTipo,cOpeOri,dDatAnalise,cCodPro,cCodPad,cCodPla,cGruOpe})
   If aRetPto[1]
      cGruOpe := aRetpto[2]
   Endif
Endif      

BGH->(DbSetOrder(1))
If BGH->(MsSeek(xFilial("BGH")+cGruOpe))
   While ! BGH->( Eof() ) .And. BGH->(BGH_FILIAL+BGH_GRUOPE) == xFilial("BGH")+cGruOpe

		 If PLSINTVAL("BGH","BGH_DATINI","BGH_DATFIN",dDatAnalise)
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Tratamento da finalidade de atendimento.             Ё
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If BGH->(FieldPos("BGH_FINATE")) > 0 .And. !Empty(BGH->BGH_FINATE) .And. (allTrim(BGH->BGH_FINATE) <> allTrim(cFinAte))
				BGH->(DbSkip())
				loop
			Endif									
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Neste momento achei a vigencia e a taxa padrao...    Ё
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддды            
            If BGH->(FieldPos("BGH_VLRTRC")) == 0
            	nTaxGruOpe:= BGH->BGH_VLRTAX
            Else       
               If   cTipo == "1" //Recebimento
                    nTaxGruOpe:= BGH->BGH_VLRTRC
                    nTaxa     := nTaxGruOpe
                    cNivTax   := "BGH"
               Else              //pagamento
                    nTaxGruOpe:= BGH->BGH_VLRTAX
                    nTaxa     := nTaxGruOpe
                    cNivTax   := "BGH"
               Endif
            Endif   
            //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Sequencia relacionada no primeiro nivel BP8 - Vlr Filme Ё
            //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
            If BGH->(FieldPos("BGH_SEQREL")) == 0
            	cSeqRel := BGH->BGH_SEQREL
            EndIf
			
            cCodSeq   := BGH->BGH_CODSEQ
            cNvTxVld  := BGH->BGH_NIVVAL  
            nVlrFil   := BGH->BGH_VLRFIL
            
            If     cTipo == "1" .And. BGH->(FieldPos("BGH_BANDAR")) > 0 //Recebimento
                   nBanda := BGH->BGH_BANDAR
            ElseIf cTipo == "2" .And. BGH->(FieldPos("BGH_BANDAP")) > 0 //Pagamento
                   nBanda := BGH->BGH_BANDAP
            Endif       
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Agora procuro nos itens por PLANO/UNIDADE (BSX)...   Ё
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
            If PLSALIASEX("BSX") .And. lPesUnd
	            For nFor := 1 To nNiveis
	                  
	                If nFor == 1
	                   cChave  := xFilial("BSX")+cGruOpe+cCodSeq+cCodPad+cCodPro+cCodPla+cCodUnd
	                Else
	                   cCodAux := Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])
	                   cCodAux := cCodAux+Space(Len(BSX->BSX_CDNV01)-Len(cCodAux))
	                   cChave  := xFilial("BSX")+cGruOpe+cCodSeq+cCodPad+cCodAux+cCodPla+cCodUnd
	                Endif
	                
	                BSX->(DbSetOrder(nFor))
	                BSX->(MsSeek(cChave))
	    
	                If BSX->(Found())
	                   If nFor <> 1 .And. __aNiveis[2,(nFor-1),3] <> BSX->BSX_NIVEL
	                      Loop
	                   Endif              
	                   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	                   //Ё Caso ele encontre agora vou navegar para achar por acomodacao (se existir) Ё
	                   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	                   cCodTab  := ""  //nao existe neste nivel
	                   cPgNoAto := "0" //nao existe neste nivel
	                   cPgDrRDA := ""
	                   nPerCop  := 0   //nao existe neste nivel
	                  
	                   If cTipo == "1" //recebimento
	                      If AllTrim(cModPag) == "1" //Pre Pagamento
	                         If     BSX->(FieldPos("BSX_VRRPP")) > 0 .And. BSX->BSX_VRRPP > 0
	                                nValCop := BSX->BSX_VRRPP  //Valor Recebimento Pre-Pagamento
	                                nPercop := 100
	                                lOK     := .T.
	                         ElseIf BSX->BSX_USRPP > 0 
	                                nValUS  := BSX->BSX_USRPP  //U.S Recebimento Pre-Pagamento
	                                nPerCop := 100 //sempre 100 neste nivel
	                                lOK     := .T.
	                         Endif  
	                      Else //Custo Operacional  
	                         If     BSX->(FieldPos("BSX_VRRCO")) > 0 .And. BSX->BSX_VRRCO > 0
	                                nValCop := BSX->BSX_VRRCO  //Valor Recebimento Pre-Pagamento
	                                nPercop := 100
	                                lOK     := .T.
	                         ElseIf BSX->BSX_USRCO > 0
	                                nValUS  := BSX->BSX_USRCO  //U.S Recebimento Custo Operacional
	                                nPerCop := 100 //sempre 100 neste nivel
	                                lOK     := .T.
	                         Endif                
	                      Endif   
	                      //valor da taxa para recebimento
	                      If BSX->(FieldPos("BSX_TXADPP")) > 0
	                            If     BSX->BSX_TXADPP > 0
	                                   nTaxa   := BSX->BSX_TXADPP 
	                                   cNivTax := "BSX"
	                            ElseIf BSX->BSX_NVVLPP == "1"
	                                   nTaxa := 0
	                            ElseIf BSX->BSX_NVVLPP <> "1"
	                                   nTaxa := If(nTaxGruOpe>0,nTaxGruOpe,0)
	                            Endif       
	                      Endif   
	                      
	                   Else
	                      If AllTrim(cModPag) == "1" //Pre Pagamento
	                         If     BSX->(FieldPos("BSX_VRPPP")) > 0 .And. BSX->BSX_VRPPP > 0
	                                nValCop := BSX->BSX_VRPPP
	                                nPercop := 100
	                                lOK     := .T.
	                         ElseIf BSX->BSX_USPPP > 0
	                                nValUS  := BSX->BSX_USPPP
	                                nPercop := 100
	                                lOK     := .T.
	                         Endif  
	                      Else //Custo Operacional  
	                         If    BSX->(FieldPos("BSX_VRPCO")) > 0 .And. BSX->BSX_VRPCO > 0
	                                nValCop := BSX->BSX_VRPCO
	                                nPercop := 100
	                                lOK     := .T.
	                         ElseIf BSX->BSX_USPCO > 0
	                                nValUS  := BSX->BSX_USPCO
	                                nPercop := 100
	                                lOK     := .T.
	                         Endif                
	                      Endif   
	                      //valor da taxa para pagamento
	                      If BSX->(FieldPos("BSX_TXADCO")) > 0
	                            If     BSX->BSX_TXADCO > 0
	                                   nTaxa   := BSX->BSX_TXADCO 
	                                   cNivTax := "BSX"
	                            ElseIf BSX->BSX_NVVLCO == "1"
	                                   nTaxa := 0
	                            ElseIf BSX->BSX_NVVLCO <> "1"
	                                   nTaxa := If(nTaxGruOpe>0,nTaxGruOpe,0)
	                            Endif       
	                      Endif   
	                   Endif                      
	                   
	                   If ! lOK .And. nTaxa > 0 .And. cTipo == "1"
	                      lOK     := .T.
	                      nPerCop := 100
	                   Endif   
	                   
	                   If lOK
	                      cAlias  := "BSX"
	                      Eval(bRest)
	                      Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lOK,cPgNoAto,cPgDrRDA,0,.F.,nBanda,nVlrFil})
	                   Endif   
	               Endif    
	            Next
            Endif
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Agora procuro nos itens por procedimentos (B7U)...   Ё
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
            If PLSALIASEX("B7U")   
		        
		        aRetB7U := VldPreB7S(cCodRda,cOpeOri,cRdaEdi)
		        
	            If aRetB7U[1]
		            
		            For nFor := 1 To nNiveis
		                  
		                If nFor == 1
		                	cChave := xFilial("B7U")+cGruOpe+cCodSeq+cCodPad+cCodPro+aRetB7U[2]
		                Else
		                	cCodAux := Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])
		                	cCodAux := cCodAux+Space(Len(B7U->B7U_CDNV01)-Len(cCodAux))+__aNiveis[2,(nFor-1),3]
		                	cChave  := xFilial("B7U")+cGruOpe+cCodSeq+cCodPad+cCodAux+aRetB7U[2]
		                Endif
		                
		                B7U->(DbSetOrder(nFor))
		                B7U->(MsSeek(cChave))
		    
		                If B7U->(Found())
		                    //здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			    	        //Ё Tratamento da finalidade de atendimento.             Ё
		        		    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
							If B7U->(FieldPos("B7U_FINATE")) > 0 .And.  !Empty(B7U->B7U_FINATE) .And.  (allTrim(B7U->B7U_FINATE) <> allTrim(cFinAte))
								loop
							Endif									                   
							
		                   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		                   //Ё Caso ele encontre agora vou navegar para achar por acomodacao (se existir) Ё
		                   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		                   cCodTab  := ""  //nao existe neste nivel
		                   cPgNoAto := "0" //nao existe neste nivel
		                   cPgDrRDA := ""
		                   nPerCop  := 0   //nao existe neste nivel
		                 
		                   If cTipo == "1" //recebimento
		                      If AllTrim(cModPag) == "1" //Pre Pagamento
		                         If     B7U->B7U_VRRPP > 0
		                                nValCop := B7U->B7U_VRRPP  //Valor Recebimento Pre-Pagamento
		                                nPerCop := 100 //sempre 100 neste nivel
		                                lOK     := .T.
		                         ElseIf B7U->B7U_USRPP > 0 
		                                nValUS  := B7U->B7U_USRPP  //U.S Recebimento Pre-Pagamento
		                                nPerCop := 100 //sempre 100 neste nivel
		                                lOK     := .T.
		                         Endif  
		                         
		                         If ! lOK .And. nVlrApr > 0
		                            nValCop := nVlrApr
		                            nPerCop := 100
		                            lOK     := .T.
		                         Endif    
		                      	     
		                      Else //Custo Operacional  
		                         If     B7U->B7U_VRRCO > 0
		                                nValCop := B7U->B7U_VRRCO  //Valor Recebimento Custo Operacional
		                                nPerCop := 100 //sempre 100 neste nivel
		                                lOK     := .T.
		                         ElseIf B7U->B7U_USRCO > 0
		                                nValUS  := B7U->B7U_USRCO  //U.S Recebimento Custo Operacional
		                                nPerCop := 100 //sempre 100 neste nivel
		                                lOK     := .T.
		                         Endif                
		
		                         If ! lOK .And. nVlrApr > 0
		                            nValCop := nVlrApr
		                            nPerCop := 100
		                            lOK     := .T.
		                         Endif            
		
		                      Endif   
		                      //VALOR DA TAXA PARA RECEBIMENTO
		                      If     B7U->B7U_TXADPP > 0
		                             nTaxa   := B7U->B7U_TXADPP 
		                             cNivTax := "B7U"
		                      ElseIf B7U->B7U_NVVLPP == "1"
		                             nTaxa    := 0                      
		                             cNvTxVld := "1"
		                      ElseIf B7U->B7U_NVVLPP <> "1"
		                             nTaxa := If(nTaxGruOpe>0,nTaxGruOpe,0)
		                      Endif       
		                         
		                         
		                   Else
		                      If AllTrim(cModPag) == "1" //Pre Pagamento
		                         If     B7U->B7U_VRPPP > 0
		                                nValCop := B7U->B7U_VRPPP
		                                lOK     := .T.
		                         ElseIf B7U->B7U_USPPP > 0
		                                nValUS  := B7U->B7U_USPPP
		                                lOK     := .T.
		                         Endif  
		
		                         If ! lOK .And. nVlrApr > 0
		                            nValCop := nVlrApr
		                            nPerCop := 100
		                            lOK     := .T.
		                         Endif   
		
		                      Else //Custo Operacional  
		                         If     B7U->B7U_VRPCO > 0
		                                nValCop := B7U->B7U_VRPCO
		                                lOK     := .T.
		                         ElseIf B7U->B7U_USPCO > 0
		                                nValUS  := B7U->B7U_USPCO
		                                lOK     := .T.
		                         Endif                
		
		                         If ! lOK .And. nVlrApr > 0
		                            nValCop := nVlrApr
		                            nPerCop := 100
		                            lOK     := .T.
		                         Endif   
		
		                      Endif
		                      //VALOR DA TAXA PARA PAGAMENTO
		                      If     B7U->B7U_TXADCO > 0
		                             nTaxa   := B7U->B7U_TXADCO
		                             cNivTax := "B7U"
							  ElseIf B7U->B7U_NVVLCO == "1"
			                         nTaxa    := 0                      
			                         cNvTxVld := "1"
			                  ElseIf B7U->B7U_NVVLPP <> "1"
			                         nTaxa := If(nTaxGruOpe>0,nTaxGruOpe,0)
			                  Endif       
			                     
		                   Endif                      
		
		                   If ( ! lOK ) .And. ;
		                      ( cTipo == "1" ) .And. ;
		                      ( ( nTaxa > 0  ) .Or. ( nTaxa == 0 .And. cNvTxVld == "1" ) )
		                      lOK     := .T.
		                      nPerCop := 100
		                   Endif                     
		                   
		                   If lOK
		                      cAlias  := "B7U"
		                      Eval(bRest)
		                      Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lOK,cPgNoAto,cPgDrRDA,0,.F.,nBanda,nVlrFil})
		                   Endif   
		                Endif    
		            Next
	            EndIf
            EndIf
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Agora procuro nos itens por UNIDADE (BMQ)...         Ё
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
            If lPesUnd
            
               For nFor := 1 To nNiveis
                  
                   If nFor == 1
                      cChave  := xFilial("BMQ")+cGruOpe+cCodSeq+cCodPad+cCodPro+cCodUnd
                   Else
                      cCodAux := Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])
                      cCodAux := cCodAux+Space(Len(BMQ->BMQ_CDNV01)-Len(cCodAux))
                      cChave  := xFilial("BMQ")+cGruOpe+cCodSeq+cCodPad+cCodAux+cCodUnd
                   Endif
                
                   BMQ->(DbSetOrder(nFor))
                   BMQ->(MsSeek(cChave))
    
                   If BMQ->(Found())
                      If nFor <> 1 .And. __aNiveis[2,(nFor-1),3] <> BMQ->BMQ_NIVEL
                         Loop
                      Endif              
                      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
                      //Ё Caso ele encontre agora vou navegar para achar por acomodacao (se existir) Ё
                      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
                      cCodTab  := ""  //nao existe neste nivel
                      cPgNoAto := "0" //nao existe neste nivel
                      cPgDrRDA := ""
                      nPerCop  := 0   //nao existe neste nivel
                  
                      If cTipo == "1" //recebimento 

                      	 If Empty(cCodUnd) .And. nFor = 1 .And. Len(aRdnB) > 0
	                        nRecBMQ:= BMQ->(Recno())
	                        nRecBD3:= BD3->(Recno())

	                        If BMQ->(FieldPos("BMQ_TXADPP")) > 0
		                         If     BMQ->BMQ_TXADPP > 0
			                         nTaxa   += BMQ->BMQ_TXADPP 
			                         cNivTax := "BMQ"
			                      ElseIf BMQ->BMQ_NVVLPP == "1"
			                         nTaxa := 0
			                      ElseIf BMQ->BMQ_NVVLPP <> "1"
			                         nTaxa += If(nTaxGruOpe>0,nTaxGruOpe,0)
			                      Endif       
			                Endif   
	
						 	For nBmq:=1 To Len(aRdnB)						 						 	
								lAcFor := .F.
						 	    cCdUde := aRdnB[nBmq][1]
			 					If !Empty (cCdUde) .And. BD3->(MsSeek(xFilial("BD3")+cCdUde))
									If Alltrim(BD3->BD3_UNIDAD) $ "CH,HM"
										lAcFor := .T.
									EndIf
									
								EndIf	
								
								If lAcFor .And. BMQ->(DbSeek(xFilial("BMQ")+cGruOpe+cCodSeq+cCodPad+cCodPro+cCdUde))    
			                         If AllTrim(cModPag) == "1" //Pre Pagamento
			                            If     BMQ->(FieldPos("BMQ_VRRPP")) > 0 .And. BMQ->BMQ_VRRPP > 0
			                                   nValCop += BMQ->BMQ_VRRPP  //Valor Recebimento Pre-Pagamento
			                                   nPercop := 100
			                                   lOK     := .T.
			                            ElseIf BMQ->BMQ_USRPP > 0 
			                                   nValUS  := BMQ->BMQ_USRPP  //U.S Recebimento Pre-Pagamento
			                                   nPerCop := 100 //sempre 100 neste nivel
			                                   lOK     := .T.
			                            Endif  
			                         Else //Custo Operacional  
			                            If     BMQ->(FieldPos("BMQ_VRRCO")) > 0 .And. BMQ->BMQ_VRRCO > 0
			                                   nValCop += BMQ->BMQ_VRRCO  //Valor Recebimento Pre-Pagamento
			                                   nPercop := 100
			                                   lOK     := .T.
			                            ElseIf BMQ->BMQ_USRCO > 0
			                                   nValUS  := BMQ->BMQ_USRCO  //U.S Recebimento Custo Operacional
			                                   nPerCop := 100 //sempre 100 neste nivel
			                                   lOK     := .T.
			                            Endif                
			                         Endif   
		                        	BMQ->(DbSkip())
	                            EndIf	
		                 	Next    	        
							BMQ->(DbGoTo(nRecBMQ))
							BD3->(DbGoTo(nRecBD3))

		                    If lOK
		                       cAlias  := "BMQ"
		                       Eval(bRest)
		                       Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lOK,cPgNoAto,cPgDrRDA,0,.F.,nBanda,nVlrFil})
		                    Endif   
                         EndIf
                                                                         
                         If AllTrim(cModPag) == "1"                  //Pre Pagamento
                            If     BMQ->(FieldPos("BMQ_VRRPP")) > 0 .And. BMQ->BMQ_VRRPP > 0
                                   nValCop := BMQ->BMQ_VRRPP  //Valor Recebimento Pre-Pagamento
                                   nPercop := 100
                                   lOK     := .T.
                            ElseIf BMQ->BMQ_USRPP > 0 
                                   nValUS  := BMQ->BMQ_USRPP  //U.S Recebimento Pre-Pagamento
                                   nPerCop := 100 //sempre 100 neste nivel
                                   lOK     := .T.
                            Endif  
                         Else //Custo Operacional  
                            If     BMQ->(FieldPos("BMQ_VRRCO")) > 0 .And. BMQ->BMQ_VRRCO > 0
                                   nValCop := BMQ->BMQ_VRRCO  //Valor Recebimento Pre-Pagamento
                                   nPercop := 100
                                   lOK     := .T.
                            ElseIf BMQ->BMQ_USRCO > 0
                                   nValUS  := BMQ->BMQ_USRCO  //U.S Recebimento Custo Operacional
                                   nPerCop := 100 //sempre 100 neste nivel
                                   lOK     := .T.
                            Endif                
                         Endif   
                         //valor da taxa para cobranГa
                         If BMQ->(FieldPos("BMQ_TXADPP")) > 0
                               If     BMQ->BMQ_TXADPP > 0
                                      nTaxa   := BMQ->BMQ_TXADPP 
                                      cNivTax := "BMQ"
                               ElseIf BMQ->BMQ_NVVLPP == "1"
                                      nTaxa := 0
                               ElseIf BMQ->BMQ_NVVLPP <> "1"
                                      nTaxa := If(nTaxGruOpe>0,nTaxGruOpe,0)
                               Endif       
                         Endif   
                      Else
                         If AllTrim(cModPag) == "1" //Pre Pagamento
                            If     BMQ->(FieldPos("BMQ_VRPPP")) > 0 .And. BMQ->BMQ_VRPPP > 0
                                   nValCop := BMQ->BMQ_VRPPP
                                   nPercop := 100
                                   lOK     := .T.
                            ElseIf BMQ->BMQ_USPPP > 0
                                   nValUS  := BMQ->BMQ_USPPP
                                   nPercop := 100
                                   lOK     := .T.
                            Endif  
                         Else //Custo Operacional  
                            If    BMQ->(FieldPos("BMQ_VRPCO")) > 0 .And. BMQ->BMQ_VRPCO > 0
                                   nValCop := BMQ->BMQ_VRPCO
                                   nPercop := 100
                                   lOK     := .T.
                            ElseIf BMQ->BMQ_USPCO > 0
                                   nValUS  := BMQ->BMQ_USPCO
                                   nPercop := 100
                                   lOK     := .T.
                            Endif                
                         Endif   
                         //valor da taxa para pagamento
                         If BMQ->(FieldPos("BMQ_TXADCO")) > 0
                               If     BMQ->BMQ_TXADCO > 0
                                      nTaxa   := BMQ->BMQ_TXADCO 
                                      cNivTax := "BMQ"
                               ElseIf BMQ->BMQ_NVVLCO == "1"
                                      nTaxa := 0
                               ElseIf BMQ->BMQ_NVVLCO <> "1"
                                      nTaxa := If(nTaxGruOpe>0,nTaxGruOpe,0)
                               Endif       
                         Endif   
                      Endif                      
                   
                      If ! lOK .And. nTaxa > 0 .And. cTipo == "1"
                         lOK     := .T.
                         nPerCop := 100
                      Endif   

                      If lOK
                         cAlias  := "BMQ"
                         Eval(bRest)
                         Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lOK,cPgNoAto,cPgDrRDA,0,.F.,nBanda,nVlrFil})
                      Endif   
                  Endif    
               Next
            Endif   
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Agora procuro nos itens por especialidades (BMT)...  Ё
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
            For nFor := 1 To nNiveis
                  
                If nFor == 1
                   cChave := xFilial("BMT")+cGruOpe+cCodSeq+cCodPad+cCodPro+cEspec
                Else
                   cCodAux := Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])
                   cCodAux := cCodAux+Space(Len(BMQ->BMQ_CDNV01)-Len(cCodAux))
                   cChave  := xFilial("BMT")+cGruOpe+cCodSeq+cCodPad+cCodAux+cEspec
                Endif
                
                BMT->(DbSetOrder(nFor))
                BMT->(MsSeek(cChave))
    
                If BMT->(Found())
                   If nFor <> 1 .And. __aNiveis[2,(nFor-1),3] <> BMT->BMT_NIVEL
                      Loop
                   Endif              
                   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
                   //Ё Caso ele encontre agora vou navegar para achar por acomodacao (se existir) Ё
                   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
                   cCodTab  := ""  //nao existe neste nivel
                   cPgNoAto := "0" //nao existe neste nivel
                   cPgDrRDA := ""                   
                   nPerCop  := 0   //nao existe neste nivel
                 
                   If cTipo == "1" //recebimento
                      If AllTrim(cModPag) == "1" //Pre Pagamento
                         If BMT->BMT_USRPP > 0 
                            nValUS  := BMT->BMT_USRPP  //U.S Recebimento Pre-Pagamento
                            nPerCop := 100 //sempre 100 neste nivel
                            lOK     := .T.
                         Endif  
                      Else //Custo Operacional  
                         If BMT->BMT_USRCO > 0
                            nValUS  := BMT->BMT_USRCO  //U.S Recebimento Custo Operacional
                            nPerCop := 100 //sempre 100 neste nivel
                            lOK     := .T.
                         Endif                
                      Endif   
                   Else
                      If AllTrim(cModPag) == "1" //Pre Pagamento
                         If BMT->BMT_USPPP > 0
                            nValUS  := BMT->BMT_USPPP
                            lOK     := .T.
                         Endif  
                      Else //Custo Operacional  
                         If BMT->BMT_USPCO > 0
                            nValUS  := BMT->BMT_USPCO
                            lOK     := .T.
                         Endif                
                      Endif   
                   Endif                      

                   If ! lOK .And. nTaxa > 0 .And. cTipo == "1"
                      lOK     := .T.
                      nPerCop := 100
                   Endif   

                   If lOK
                      cAlias  := "BMT"
                      Eval(bRest)
                      Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lOK,cPgNoAto,cPgDrRDA,0,.F.,nBanda,nVlrFil})
                   Endif   
                Endif   
            Next
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Agora procuro nos itens por plano (BSM)...           Ё
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
            If PLSALIASEX("BSM") //retirar no futuro
            For nFor := 1 To nNiveis
                  
                If nFor == 1
                   cChave := xFilial("BSM")+cGruOpe+cCodSeq+cCodPad+cCodPro+cCodPla
                Else
                   cCodAux := Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])
                   cCodAux := cCodAux+Space(Len(BMQ->BMQ_CDNV01)-Len(cCodAux))
                   cChave  := xFilial("BSM")+cGruOpe+cCodSeq+cCodPad+cCodAux+cCodPla
                Endif
                
                BSM->(DbSetOrder(nFor))
                BSM->(MsSeek(cChave))
    
                If BSM->(Found())
                   If nFor <> 1 .And. __aNiveis[2,(nFor-1),3] <> BSM->BSM_NIVEL
                      Loop
                   Endif              
                   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
                   //Ё Caso ele encontre agora vou navegar para achar por acomodacao (se existir) Ё
                   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
                   cCodTab  := ""  //nao existe neste nivel
                   cPgNoAto := "0" //nao existe neste nivel
                   cPgDrRDA := ""
                   nPerCop  := 0   //nao existe neste nivel
                 
                   If cTipo == "1" //recebimento
                      If AllTrim(cModPag) == "1" //Pre Pagamento
                         If     BSM->(FieldPos("BSM_VRRPP")) > 0 .And. BSM->BSM_VRRPP > 0
                                nValCop := BSM->BSM_VRRPP  //Valor Recebimento Pre-Pagamento
                                nPercop := 100
                                lOK     := .T.
                         ElseIf BSM->BSM_USRPP > 0 
                                nValUS  := BSM->BSM_USRPP  //U.S Recebimento Pre-Pagamento
                                nPerCop := 100 //sempre 100 neste nivel
                                lOK     := .T.
                         Endif  
                      Else //Custo Operacional  
                         If     BSM->(FieldPos("BSM_VRRCO")) > 0 .And. BSM->BSM_VRRCO > 0
                                nValCop := BSM->BSM_VRRCO  //VR  Recebimento Custo Operacional
                                nPerCop := 100 //sempre 100 neste nivel
                                lOK     := .T.
                         ElseIf BSM->BSM_USRCO > 0
                                nValUS  := BSM->BSM_USRCO  //U.S Recebimento Custo Operacional
                                nPerCop := 100 //sempre 100 neste nivel
                                lOK     := .T.
                         Endif                
                      Endif   

                      If BSM->(FieldPos("BSM_VLRTRC")) > 0
                         nTaxa   := BSM->BSM_VLRTRC
                         cNivTax := "BSM"
                      Endif   
                      
                      If ! lOK .And. nVlrApr > 0
                         nValCop := nVlrApr
                         nPerCop := 100
                         lOK     := .T.
                      Endif   
                   Else

                      If BSM->(FieldPos("BSM_VLRTAX")) > 0
                         nTaxa   := BSM->BSM_VLRTAX
                         cNivTax := "BSM"
                      Endif   

                      If AllTrim(cModPag) == "1" //Pre Pagamento
                         If     BSM->(FieldPos("BSM_VRPPP")) > 0 .And. BSM->BSM_VRPPP > 0
                                nValCop := BSM->BSM_VRPPP
                                nPercop := 100
                                lOK     := .T.
                         ElseIf BSM->BSM_USPPP > 0
                                nValUS  := BSM->BSM_USPPP
                                lOK     := .T.
                         Endif  
                      Else //Custo Operacional  
                         If     BSM->(FieldPos("BSM_VRPCO")) > 0 .And. BSM->BSM_VRPCO > 0
                                nValCop := BSM->BSM_VRPCO
                                nPercop := 100
                                lOK     := .T.
                         Elseif BSM->BSM_USPCO > 0
                                nValUS  := BSM->BSM_USPCO
                                lOK     := .T.
                         Endif                
                      Endif   
                   Endif                      

                   If ! lOK .And. nTaxa > 0 .And. cTipo == "1"
                      lOK     := .T.
                      nPerCop := 100
                   Endif   

                   If lOK
                      cAlias  := "BSM"
                      Eval(bRest)
                      Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lOK,cPgNoAto,cPgDrRDA,0,.F.,nBanda,nVlrFil})
                   Endif   
                Endif   
            Next
            Endif
            //здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
            //Ё Agora procuro nos itens por procedimentos (BGI)...   Ё
            //юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
            For nFor := 1 To nNiveis
                  
                If nFor == 1
                   cChave := xFilial("BGI")+cGruOpe+cCodSeq+cCodPad+cCodPro
                Else
                   cCodAux := Subs(cCodPro,__aNiveis[2,(nFor-1),1],__aNiveis[2,(nFor-1),2])
                   cCodAux := cCodAux+Space(Len(BGI->BGI_CDNV01)-Len(cCodAux))+__aNiveis[2,(nFor-1),3]
                   cChave  := xFilial("BGI")+cGruOpe+cCodSeq+cCodPad+cCodAux
                Endif
                
                BGI->(DbSetOrder(nFor))
                BGI->(MsSeek(cChave))
    
                If BGI->(Found())
                                                    
		            //здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	    	        //Ё Tratamento da finalidade de atendimento.             Ё
        		    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If BGI->(FieldPos("BGI_FINATE")) > 0 .And.  !Empty(BGI->BGI_FINATE) .And.  (allTrim(BGI->BGI_FINATE) <> allTrim(cFinAte))
						loop
					Endif									                   
					
                   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
                   //Ё Caso ele encontre agora vou navegar para achar por acomodacao (se existir) Ё
                   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
                   cCodTab  := ""  //nao existe neste nivel
                   cPgNoAto := "0" //nao existe neste nivel
                   cPgDrRDA := ""
                   nPerCop  := 0   //nao existe neste nivel
                 
                   If cTipo == "1" //recebimento
                      If AllTrim(cModPag) == "1" //Pre Pagamento
                         If     BGI->BGI_VRRPP > 0
                                nValCop := BGI->BGI_VRRPP  //Valor Recebimento Pre-Pagamento
                                nPerCop := 100 //sempre 100 neste nivel
                                lOK     := .T.
                         ElseIf BGI->BGI_USRPP > 0 
                                nValUS  := BGI->BGI_USRPP  //U.S Recebimento Pre-Pagamento
                                nPerCop := 100 //sempre 100 neste nivel
                                lOK     := .T.
                         Endif  
                         
                         If ! lOK .And. nVlrApr > 0
                            nValCop := nVlrApr
                            nPerCop := 100
                            lOK     := .T.
                         Endif    
                      	     
                      Else //Custo Operacional  
                         If     BGI->BGI_VRRCO > 0
                                nValCop := BGI->BGI_VRRCO  //Valor Recebimento Custo Operacional
                                nPerCop := 100 //sempre 100 neste nivel
                                lOK     := .T.
                         ElseIf BGI->BGI_USRCO > 0
                                nValUS  := BGI->BGI_USRCO  //U.S Recebimento Custo Operacional
                                nPerCop := 100 //sempre 100 neste nivel
                                lOK     := .T.
                         Endif                

                         If ! lOK .And. nVlrApr > 0
                            nValCop := nVlrApr
                            nPerCop := 100
                            lOK     := .T.
                         Endif            

                      Endif   
                      //VALOR DA TAXA PARA RECEBIMENTO
                      If     BGI->BGI_TXADPP > 0
                             nTaxa   := BGI->BGI_TXADPP 
                             cNivTax := "BGI"
                      ElseIf BGI->BGI_NVVLPP == "1"
                             nTaxa    := 0                      
                             cNvTxVld := "1"
                      ElseIf BGI->BGI_NVVLPP <> "1"
                             nTaxa := If(nTaxGruOpe>0,nTaxGruOpe,0)
                      Endif       
                         
                         
                   Else
                      If AllTrim(cModPag) == "1" //Pre Pagamento
                         If     BGI->BGI_VRPPP > 0
                                nValCop := BGI->BGI_VRPPP
                                lOK     := .T.
                         ElseIf BGI->BGI_USPPP > 0
                                nValUS  := BGI->BGI_USPPP
                                lOK     := .T.
                         Endif  

                         If ! lOK .And. nVlrApr > 0
                            nValCop := nVlrApr
                            nPerCop := 100
                            lOK     := .T.
                         Endif   

                      Else //Custo Operacional  
                         If     BGI->BGI_VRPCO > 0
                                nValCop := BGI->BGI_VRPCO
                                lOK     := .T.
                         ElseIf BGI->BGI_USPCO > 0
                                nValUS  := BGI->BGI_USPCO
                                lOK     := .T.
                         Endif                

                         If ! lOK .And. nVlrApr > 0
                            nValCop := nVlrApr
                            nPerCop := 100
                            lOK     := .T.
                         Endif   

                      Endif
                      //VALOR DA TAXA PARA PAGAMENTO
                      If     BGI->BGI_TXADCO > 0
                             nTaxa   := BGI->BGI_TXADCO
                             cNivTax := "BGI"
					  ElseIf BGI->BGI_NVVLCO == "1"
	                         nTaxa    := 0                      
	                         cNvTxVld := "1"
	                  ElseIf BGI->BGI_NVVLPP <> "1"
	                         nTaxa := If(nTaxGruOpe>0,nTaxGruOpe,0)
	                  Endif       
	                     
                   Endif                      

                   If ( ! lOK ) .And. ;
                      ( cTipo == "1" ) .And. ;
                      ( ( nTaxa > 0  ) .Or. ( nTaxa == 0 .And. cNvTxVld == "1" ) )
                      lOK     := .T.
                      nPerCop := 100
                   Endif                     
                   
                   If lOK
                      cAlias  := "BGI"
                      Eval(bRest)
                      Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lOK,cPgNoAto,cPgDrRDA,0,.F.,nBanda,nVlrFil})
                   Endif   
                Endif    
            Next
         Endif                        
         
   BGH->(DbSkip())
   Enddo
Endif       

//recebimento, achei a taxa, entao o % e 100 + a taxa
If ( cTipo == "1" ) .And. ( nTaxa > 0 ) .Or. ( nTaxa == 0 .And. cNvTxVld == "1" )
   nPerCop := 100
   cAlias  := cNivTax
   lOK     := .T.
   Eval(bRest)
   Return({cCodTab,nPerCop,nValCop,nTaxa,nValUS,cAlias,lOK,cPgNoAto,cPgDrRDA,0,.F.,nBanda,nVlrFil,cSeqRel})
Endif

Eval(bRest)
Return({"",0,0,nTaxa,0,"",.F.,"","",0,.F.,nBanda,nVlrFil,cSeqRel})
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё AnalQtdCOP Ё Autor Ё Tulio Cesar         Ё Data Ё 23.01.04 Ё╠╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Retorna a quantidade de vezes que um usuario realizou um   Ё╠╠╠ 
╠╠Ё			 | procedimento												  Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function AnalQtdCOP(aFaiQtd,nIndice,aNiveis,cCodPad,cCodPro,dDatPro,cCodInt,cCodEmp,cMatric,cTipReg,nQtd,nRegBD6,cHorPro,cRegAte)
Local   aArea   := GetArea()
LOCAL   cSQL    := "" 
LOCAL   cDatIni := subs(dtos(dDatPro),1,4)+"0101"
LOCAL   nPos    := 0
LOCAL   cCodNiv := ""
LOCAL   nGravi  := 1
LOCAL   i := 1
LOCAL   cRegPro := ""
LOCAL   aRetAux	:= {}
DEFAULT nQtd    := 1     
DEFAULT dDatPro := dDataBase
DEFAULT nRegBD6 := 0
DEFAULT cHorPro := ""
DEFAULT cRegAte := ""

cSQL := "SELECT BD6_QTDPRO,BD6_DATPRO,BD6_HORPRO,BD6_ORIMOV FROM "+RetSQLName("BD6")+" WHERE "
cSQL += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
cSQL += "BD6_OPEUSR = '"+cCodInt+"' AND "
cSQL += "BD6_CODEMP = '"+cCodEmp+"' AND "
cSQL += "BD6_MATRIC = '"+cMatric+"' AND "
cSQL += "BD6_TIPREG = '"+cTipReg+"' AND "

If ! Empty(cHorPro) .And. GetNewPar("MV_PLSCHAQ","0") == "1"
	cSQL += "( ( BD6_DATPRO >= '"+cDatIni      +"' AND BD6_DATPRO < '"+dtos(dDatPro)+"' )   OR "
    cSQL += "  ( BD6_DATPRO  = '"+dtos(dDatPro)+"' AND BD6_HORPRO < '"+cHorPro      +"' ) ) AND "
Else
	cSQL += "( BD6_DATPRO >= '"+cDatIni+"' AND BD6_DATPRO <= '"+dtos(dDatPro)+"' ) AND "
Endif

If ! ExistBlock("PLSQD6CT")
   cSQL += "BD6_CODPAD = '"+cCodPad+"' AND "    
Else
   cSQL += ExecBlock("PLSQD6CT",.F.,.F.,{cCodPad})
Endif   

If ! ExistBlock("PLSQD6CP")
   If nIndice == 1
      cSQL += "BD6_CODPRO = '"+AllTrim(cCodPro)+"' AND "
   Else
      cSQL += "BD6_CDNV0"+StrZero(nIndice-1,1)+" = '"+Subs(cCodPro,aNiveis[2,(nIndice-1),1],aNiveis[2,(nIndice-1),2])+"' AND "
      cSQL += "BD6_NIVEL = '"+aNiveis[2,(nIndice-1),3]+"' AND "
   Endif   
Else
   If len(aNiveis) > 0 
   	   nNiveis := (aNiveis[1]+1)
	   while i <= len(aNiveis[2])
		     if val(aNiveis[2,i,3]) == nIndice
			    cCodNiv := aNiveis[2,i,4]
			    nGravi  := i  
		     endif
		     i++ 
	   enddo
   Endif
   cSQL += ExecBlock("PLSQD6CP",.F.,.F.,{BR8->BR8_NIVEL,nIndice,cCodNiv,nGravi,aNiveis,cCodPad,cCodPro})   
Endif        

cSQL += "( BD6_FASE = '3' OR BD6_FASE = '4') AND " 

If FindFunction("PlReChvEst")
	aRetAux  := PlReChvEst("BD6",.T.,.F.,.T.,.F.)   
 	cSQL     += aRetAux[1]
Endif

cSQL += "( ( BD6_SITUAC = '1' ) OR ( BD6_SITUAC = '3' AND BD6_LIBERA = '1') ) AND "

If nRegBD6 > 0
   cSQL += "R_E_C_N_O_ <> "+AllTrim(Str(nRegBD6))+" AND "
Endif   

cSQL += "D_E_L_E_T_ = ''"

PLSQuery(cSQl,"AnalQtdCOP")  
                             
While ! AnalQtdCOP->(Eof())
	If Empty(cRegAte) .or. cRegAte == '3'
   		nQtd += AnalQtdCOP->BD6_QTDPRO
   	Else   
   		If AnalQtdCOP->BD6_ORIMOV == "2"
   		   cRegPro := "1"
   		Else   
   		   cRegPro := If(PLSUSRINTE(cCodInt+cCodEmp+cMatric+cTipReg,AnalQtdCOP->BD6_DATPRO,AnalQtdCOP->BD6_HORPRO,.F.,.T.),"1","2") 
   		Endif
   		If  cRegPro == cRegAte
   			nQtd += AnalQtdCOP->BD6_QTDPRO
   		Endif
   	Endif
	AnalQtdCOP->(DbSkip())
EndDo
AnalQtdCOP->(DbCloseArea())   
RestArea(aArea)

nPos := Ascan(aFaiQtd, {|x| nQtd >= x[1] .And. nQtd <= x[2]} )

Return(nPos)  

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё MonQtdCOP  Ё Autor Ё Daher		        Ё Data Ё 23.01.04 Ё╠╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Funcao generica que monta uma array com os intervalos de cpЁ╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
//retorno : array com a estrutura parametrizada pelo usuario para coparticipacao           
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//| Exemplo de parametrizacao 		                       |
//| XXX_QTD                              XXX_PERCOP        |                                     
//| 4.0                                  0.00              |
//| 9.0                                  25.0              |
//| 999.0                                50.0              |
//|дддддддддддддддддддддддддддддддддддддддддддддддддддддддд|
//| outra forma:                                           |
//| 5.0									 100.0			   |
//|                                                        |
//| aqui ele entende q ate a quinta ele paga 100% depois   |
//| disso ele paga 0%, mas esta analise eh feita no		   |
//| AnalQtdCOP                                             |
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
//lQuery - indica se a pesquisa deve ser feita via query ou via seek
//cChave- caso seja via seek indica a chave de parada do seek, observe que o msseek tem q ser dado fora da funcao

Function MonQtdCOP(cSQL,cTrab,cAlias,lQuery,cChave,cCondAdic,bCondic,lCompra,dDatPro,aDadUsr,cFinAte,bCondVig,cRegAte)
LOCAL aArea    := GetArea()                                   
LOCAL nQtdFin  := 0
LOCAL nQtdIni  := 1
LOCAL aFaiQtd  := {}         
LOCAL cCpoCop  := ""
//LOCAL bCond1   := { || IIf(Empty(dDatPro),.T.,AnaDataCOP(dDatPro,cAlias))}
//LOCAL bCond2   := { || Iif(lQuery,&(cTrab+"->"+cAlias+"_SOMCOM") $ If(lCompra,"1","0 "),&(cAlias+"->"+cAlias+"_SOMCOM") $ If(lCompra,"1","0 ")) }
//LOCAL bCond3   := { || IIF( &(cTrab)->(FieldPos(cAlias+"_TIPUSR" )) > 0 ,IIF((&(cTrab+"->"+cAlias+"_TIPUSR") == aDadUsr[82] .Or. Empty(&(cTrab+"->"+cAlias+"_TIPUSR")) ),.T.,.F.),.T.) }
//LOCAL bCond4   := { || IIF( &(cTrab)->(FieldPos(cAlias+"_TIPO" )) > 0 ,IIF((&(cTrab+"->"+cAlias+"_TIPO") == cRegAte .Or. Empty(cRegAte) .Or. &(cTrab+"->"+cAlias+"_TIPO") == '3' ),.T.,.F.),.T.) }
LOCAL dDtIni   := CTOD(" / / ")
LOCAL dDtFin   := CTOD(" / / ")
LOCAL lValZero := GetNewPar("MV_PLSVLZE",.F.)
LOCAL lLoop    := .F.
LOCAL cCompra  := ""
LOCAL cSomCom  := ""

DEFAULT lQuery   := .T.         
DEFAULT cChave   := ".T."                           
DEFAULT cCondAdic:= ".T."                         
DEFAULT bCondic  := { || .T. }
DEFAULT lCompra  := .F.  
DEFAULT dDatPro	 := CtoD("")  
DEFAULT aDadUsr  := PLSGETUSR()
DEFAULT cFinAte	 := ""
DEFAULT bCondVig := {|| .T. }
DEFAULT cRegAte  := ""

If !aDadUsr[1] .Or. Len(aDadUsr) < 82
    bCond3   := { || .T. }
EndIf

if lQuery                           
	PLSQuery(cSQL,cTrab)
else
	cTrab := cAlias
endif          

If &(cTrab)->(FieldPos(cAlias+"_VLRCOP")) > 0
   cCpoCop := "VLRCOP"
Else 
   cCpoCop := "VALCOP"
Endif   

If ! &(cTrab)->(Eof())                                      
	If    &(cTrab)->(FieldPos(cAlias+"_QTD"   )) > 0 .and.;
		  &(cTrab)->(FieldPos(cAlias+"_CODTAB")) > 0 .and.;
	 	  &(cTrab)->(FieldPos(cAlias+"_"+cCpoCop)) > 0 .and.;
	  	  &(cTrab)->(FieldPos(cAlias+"_PAGATO")) > 0 .and.;
	   	  &(cTrab)->(FieldPos(cAlias+"_TXADM" )) > 0 .and.;
	      &(cTrab)->(FieldPos(cAlias+"_VALUS" )) > 0 

	     While ! &(cTrab)->(Eof()) .and. &(cChave) .And. Eval(bCondic)
			
			//nao cobra co participacao para eventos diferentes de procedimento (ex: ortese, materiais, ...) e pacote quando ???_SOMPRO = 1 (Sim) (somente procedimento)
			If &(cTrab)->(FieldPos(cAlias+"_SOMPRO")) > 0 .And. &(cAlias+"->"+cAlias+"_SOMPRO") == "1" .And. !(BR8->BR8_TPPROC $ " ,0,6")
				lLoop := .T.
			EndIf
    	    
    	    //se nao tenho a data do evento nao tem como verificar vigencia, verifica se tem vigencia e esta cumprida
    	    If !lLoop .And. ( !Empty(dDatPro) .and. !(AnaDataCOP(dDatPro,cAlias)) )
    	    	lLoop := .T.
    	    EndIf

			//nao compra co participacao quando ???_SOMCOM = 1 (somente para compra)
			cSomCom := Iif(lQuery,&(cTrab+"->"+cAlias+"_SOMCOM"),&(cAlias+"->"+cAlias+"_SOMCOM"))
			cCompra := Iif(lCompra,"1","0")
    	    If !lLoop .And. !(cSomCom == cCompra)
    	    	lLoop := .T.
    	    EndIf

			//verifica se a co participacao se aplica ao tipo de usuario que esta sendo atendido
    	    If !lLoop .And. &(cTrab)->(FieldPos(cAlias+"_TIPUSR" )) > 0
    	    	If !( &(cTrab+"->"+cAlias+"_TIPUSR") == aDadUsr[82] .Or. Empty(&(cTrab+"->"+cAlias+"_TIPUSR")) )
	    	    	lLoop := .T.
	    	    EndIf
    	    EndIf

			//verifica se a co participacao se aplica ao regime de atendimento que esta sendo efetuado o atendimento
    	    If !lLoop .And. &(cTrab)->(FieldPos(cAlias+"_TIPO" )) > 0
    	    	cTipoRgAte := &(cTrab+"->"+cAlias+"_TIPO")
    	    	//se nao sei o regime de atendimento, ou se nao e cobrado para ambos e o regime parametrizado e diferente do de atendimento
    	    	If Empty(cRegAte) .Or. ( cTipoRgAte != '3' .And. cTipoRgAte != cRegAte )
	    	    	lLoop := .T.
    	    	EndIf
    	    EndIf

    	    If !lLoop .And. !(Eval(bCondVig))
    	    	lLoop := .T.
    	    EndIf

			//verifica o percentual se for compra de procedimento
    	    If !lLoop .And. (lCompra .And. !( ( &(cTrab+"->"+cAlias+"_PERCOP") > 0 .Or. lValZero ) .Or. &(cTrab+"->"+cAlias+"_"+cCpoCop) > 0 ) )
    	    	lLoop := .T.
    	    EndIf
				      
			// Tratamento da finalidade de atendimento
			If !lLoop .And. &(cTrab)->(FieldPos(cAlias+"_FINATE")) > 0 .And. !Empty(&(cTrab+"->"+cAlias+"_FINATE")) .And. (allTrim(&(cTrab+"->"+cAlias+"_FINATE")) <> allTrim(cFinAte))
				lLoop := .T.
			Endif

   	    	If lLoop
   	    		&(cTrab)->(dbSkip())
   	    		lLoop := .F.
   	    		Loop
   	    	EndIf
                        
			nQtdFin := &(cTrab+"->"+cAlias+"_QTD")
			aadd(aFaiQtd,{nQtdIni,;
							nQtdFin,;
							Subs(&(cTrab+"->"+cAlias+"_CODTAB"),5,3),;
							&(cTrab+"->"+cAlias+"_PERCOP"),;
							&(cTrab+"->"+cAlias+"_"+cCpoCop),;
							&(cTrab+"->"+cAlias+"_PAGATO"),;
							&(cTrab+"->"+cAlias+"_TXADM"),;
							&(cTrab+"->"+cAlias+"_VALUS"),;
							Iif(&(cTrab)->(FieldPos(cAlias+"_LIMFRA")) > 0,&(cTrab+"->"+cAlias+"_LIMFRA"),0),;
							Iif(&(cTrab)->(FieldPos(cAlias+"_PAGRDA")) > 0,&(cTrab+"->"+cAlias+"_PAGRDA"),'0'),;
							nQtdFin-nQtdIni+1,;// quantidade de itens
							Iif(&(cTrab)->(FieldPos(cAlias+"_PAGDIF")) > 0,Iif(Empty(&(cTrab+"->"+cAlias+"_PAGDIF")),.F.,&(cTrab+"->"+cAlias+"_PAGDIF") == '1'),.F.),;
							Iif(&(cTrab)->(FieldPos(cAlias+"_VLRATE")) > 0 .And. &(cTrab)->(FieldPos(cAlias+"_PAGDIF")) > 0 .And. &(cTrab+"->"+cAlias+"_PAGDIF") == '1',&(cTrab+"->"+cAlias+"_VLRATE"),0),;
							Iif(&(cTrab)->(FieldPos(cAlias+"_ANOMES")) > 0,&(cTrab+"->"+cAlias+"_ANOMES"),''),;
							Iif(&(cTrab)->(FieldPos(cAlias+"_VLRANT")) > 0,&(cTrab+"->"+cAlias+"_VLRANT"),0),;
							dDtIni,;
							dDtFin})
  
			nQtdIni := &(cTrab+"->"+cAlias+"_QTD") + 1
			&(cTrab)->(DbSkip())

	     Enddo                        
	     lLoop := .F.
    Endif
    &(cTrab)->(DbCloseArea())       
    RestArea(aArea)
Else
   &(cTrab)->(DbCloseArea())       
   RestArea(aArea)
Endif
return (aFaiQtd)


Static Function AnaDataCOP(dDatPro,cAlias)
LOCAL lRet := .F.
LOCAL dCpoDat1
LOCAL dCpoDat2

DbSelectArea(cAlias)
If FieldPos(cAlias+"_VIGDE") == 0 .Or. FieldPos(cAlias+"_VIGATE") == 0
   lRet := .T.
ElseIf FieldPos(cAlias+"_VIGINI") == 0 .Or. FieldPos(cAlias+"_VIGFIN") == 0
   lRet := .T.
Else
   dCpoDat1 := &(cAlias+"->"+cAlias+"_VIGDE")
   dCpoDat2 := &(cAlias+"->"+cAlias+"_VIGATE")
   
   If     Empty(dCpoDat1) .And. Empty(dCpoDat2)
          lRet := .T.
   ElseIf dtos(dDatPro) >= dtos(dCpoDat1) .And. (dtos(dDatPro) <= dtos(dCpoDat2) .Or. Empty(dCpoDat2))
          lRet := .T.
   Endif
Endif

Return(lRet)
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё AnalQtdCO2 Ё Autor Ё Daher		        Ё Data Ё 18.06.05 Ё╠╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё No futuro a AnalQtdCOP tem q ser subs. por essa aqui		  Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function AnalQtdCO2(aFaiQtd,nIndice,aNiveis,cCodPad,cCodPro,dDatPro,cCodInt,cCodEmp,cMatric,cTipReg,nQtd,nRegBD6,cHorPro,cRegAte,cGrpInt,lMudarFase,cAliasNiv)
Local   aArea   := GetArea()
LOCAL   cSQL    := "" 
LOCAL   cDatIni := subs(dtos(dDatPro),1,4)+"0101"
LOCAL   cDatFim := subs(dtos(dDatPro),1,4)+"1231"
LOCAL   nAux    := 0   
LOCAL   aRet    := {} 
LOCAL   aQtds   := {}  
LOCAL   aRetAux := {}                                    
LOCAL   nQtdSol := 0                                     
LOCAL   nFor	:= 0
LOCAL   cCodNiv := ""
LOCAL   nGravi  := 1
LOCAL   i 		:= 1      
LOCAL   nTot 	:= 0
LOCAL   cRegPro := ""                               
LOCAL   nOrdBE4 := BE4->(IndexOrd())
LOCAL   nRecBE4 := BE4->(Recno())
LOCAL   bRestBE4:= { || BE4->(DbSetOrder(nOrdBE4)), BE4->(DbGoTo(nRecBE4)) }
LOCAL   cFilBE4 := xFilial("BE4")
LOCAL   cMVPLCOPAC	:= GetNewPar("MV_PLCOPAC","0")
LOCAL 	cMVPLSCHAQ	:= GetNewPar("MV_PLSCHAQ","0")
LOCAL   aReturn	:={}

//Habilita a criaГЦo de array utilizando o objeto HashMap na importaГЦo de arquivos TISS
//e na mudanГa de fase, assim otimizando tempo de execuГЦo.
LOCAL 	lHabThasMap	:= GetNewPar("MV_PLTHMP",.F.)
LOCAL 	__xRetFun	:= NIL
LOCAL 	lGet		:= .F.
LOCAL   cChavePar	:=''

DEFAULT nQtd    := 1              
DEFAULT dDatPro := dDataBase
DEFAULT nRegBD6 := 0
DEFAULT cHorPro := ""
DEFAULT cRegAte := ""
DEFAULT cGrpInt := ""
DEFAULT lMudarFase:=.T.
DEFAULT cAliasNiv	:=""

If lHabThasMap
	__xRetFun := P498RetHx(6)
	
	PlArrToS(aFaiQtd,Alltrim(@cChavePar))
	cChavePar += AllTrim(Str(nIndice))	
	PlArrToS(aNiveis,@cChavePar)
	cChavePar += cCodPad	
	cChavePar += cCodPro	
	cChavePar += dToc(dDatPro)	
	cChavePar += cCodInt	
	cChavePar += cHorPro	
	cChavePar += cRegAte	
	cChavePar += cGrpInt	
	cChavePar += cAliasNiv		
	
	//Gero um hash com a chave para que fique menor, assim И mais rapida a pesquisa no Get
	cChavePar := MD5( cChavePar, 2 )
	
	lGet := PLSGetHash(cChavePar,@aReturn,__xRetFun)
Endif

If !lGet 

	BE4->(DbSetOrder(1))
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se o usuario considera ano civil ou contratual para |   
	//Ё para calculo de quantidades na co-participacao               |
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	  
	BA1->(DbSetOrder(2))//BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO
	If BA1->(DbSeek(xFilial("BA1")+cCodInt+cCodEmp+cMatric+cTipReg)) .And. cMVPlCoPac == "1"    
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se ano posterior a inclusao, verifica se a data do procedimento (dia/mes)|  
		//Ё И superior a data de inclusao. Se inferior, considera ano -1 , superior  |
		//Ё considera ano vigente do evento                                          |
	   	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
	    If (Val(Substr(DtoS(dDatPro),1,4)) - Val(Substr(DtoS(BA1->BA1_DATINC),1,4))) > 0                 
	    	If dDatPro > Stod(cValToChar(Val(Substr(DtoS(dDatPro),1,4)))+Substr(DtoS(BA1->BA1_DATINC),5,4) )
	            cDatIni := Alltrim(Substr(DtoS(dDatPro),1,4) + Substr(DtoS(BA1->BA1_DATINC),5,4))
		    Else
				cDatIni := cValToChar(Val(Substr(DtoS(dDatPro),1,4))- 1)+Substr(DtoS(BA1->BA1_DATINC),5,4) 
			EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Mesmo ano da inclusao utiliza ano do evento			 |
	   	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды	
		Else
	    	cDatIni := cValToChar(Val(Substr(DtoS(dDatPro),1,4))) + Substr(DtoS(BA1->BA1_DATINC),5,4) 
		EndIf
		cDatFim:=dtos((stod(cDatIni)+365)-1)
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Vetor de quantidades								 |
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды	
	For nFor := 1 to len(aFaiQtd)
		aadd(aQtds,{aFaiQtd[nFor][11],aFaiQtd[nFor][4],"",aFaiQtd[nFor][1],aFaiQtd[nFor][2],0})
	Next     
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Seleciono  a quantidade de procedimentos que ja fez  |
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If BD6->(FieldPos("BD6_CNTCOP")) > 0 
		cSQL := "SELECT R_E_C_N_O_,BD6_CNTCOP,BD6_DATPRO,BD6_HORPRO,BD6_QTDPRO,BD6_CODOPE,BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6_ORIMOV,BD6_FASE,BD6_SEQUEN,BD6_PERCOP FROM "+RetSQLName("BD6")+" WHERE "
	Else	
		cSQL := "SELECT R_E_C_N_O_,BD6_DATPRO,BD6_HORPRO,BD6_QTDPRO,BD6_CODOPE,BD6_CODLDP,BD6_CODPEG,BD6_NUMERO,BD6_ORIMOV,BD6_FASE,BD6_SEQUEN,BD6_PERCOP FROM "+RetSQLName("BD6")+" WHERE "
	Endif	
	cSQL += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
	cSQL += "BD6_OPEUSR = '"+cCodInt+"' AND "
	cSQL += "BD6_CODEMP = '"+cCodEmp+"' AND "
	cSQL += "BD6_MATRIC = '"+cMatric+"' AND "
	cSQL += "BD6_TIPREG = '"+cTipReg+"' AND "
	
	If ! Empty(cHorPro) .And. cMVPLSCHAQ == "1"
		cSQL += "( ( BD6_DATPRO >= '"+cDatIni      +"' AND BD6_DATPRO < '"+cDatFim+"' )   OR "
	    cSQL += "  ( BD6_DATPRO  = '"+dtos(dDatPro)+"' AND BD6_HORPRO < '"+cHorPro      +"' ) ) AND "
	Else         
		If !FindFunction("PLSA500ACT") // MUDANгA DE FASE SEM ANALISE DE GLOSA
			cSQL += "( BD6_DATPRO >= '"+cDatIni+"' AND BD6_DATPRO <= '"+cDatFim+"' ) AND "
		Else 
		  
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁDevido a Guia estar em analise de glosa o sistema tem que enteder que ela perdeu a     Ё
			//Ёsua ordem natural portanto, temos que analisar nЦo somente as guias anteriores e simЁ 
			//Ёconsiderar ano civil ou contratual para  calculo de quantidades na co-participaГЦo  Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды Ё
			If cMVPLCOPAC == "0"			//GetNewPar("MV_PLCOPAC","0") == "0"   // por ano civil
				cSQL += "( BD6_DATPRO >= '"+dTos(cTod("01/01/"+alltrim(str(Year(dDatPro)))))+"' AND BD6_DATPRO <= '"+dTos(cTod("31/12/"+alltrim(str(Year(dDatPro)))))+"' ) AND "	
			Else							// por data de inclusao do usuario      
		   	   cSQL += " BD6_DATPRO BETWEEN  '"+cDatIni+"' AND '"+cDatFim+"' AND "
			Endif	   
		Endif		
	Endif
	
	If ! ExistBlock("PLSQD6CT")
	   cSQL += "BD6_CODPAD = '"+cCodPad+"' AND "    
	Else
	   cSQL += ExecBlock("PLSQD6CT",.F.,.F.,{cCodPad})
	Endif   
	
	
	If ! ExistBlock("PLSQD6CP")
	   If nIndice == 1
	      cSQL += "BD6_CODPRO = '"+AllTrim(cCodPro)+"' AND "
	   Else
	      cSQL += "BD6_CDNV0"+StrZero(nIndice-1,1)+" = '"+Subs(cCodPro,aNiveis[2,(nIndice-1),1],aNiveis[2,(nIndice-1),2])+"' AND "
	      cSQL += "BD6_NIVEL = '"+aNiveis[2,(nIndice-1),3]+"' AND "
	   Endif   
	Else
	
	   If len(aNiveis) > 0 
	  	   nNiveis := (aNiveis[1]+1)
		   while i <= len(aNiveis[2])
			   if val(aNiveis[2,i,3]) == nIndice
				  cCodNiv := aNiveis[2,i,4]
				  nGravi  := i  
			   endif
			   i++ 
		   enddo
	   Endif
	   cSQL += ExecBlock("PLSQD6CP",.F.,.F.,{BR8->BR8_NIVEL,nIndice,cCodNiv,nGravi,aNiveis,cCodPad,cCodPro})   
	Endif   
	
	If BD6->(FieldPos("BD6_CNTCOP")) > 0 
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁO campo BD6_CNTCOP  foi criado devido no momento              Ё
		//Ёque esta passando pelo calculo da co-participaГЦo o campo     Ё
		//ЁBD6_FASE ainda nao foi preenchido e numa guia com varios      Ё
		//Ёprocedimentos do mesmo nЦo estava contando os itens anterioresЁ
		//Ёda Guia.                                                      Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
	
		If !lMudarFase
			cSQL += "( BD6_FASE = '3' OR BD6_FASE = '4' ) AND BD6_CNTCOP  = '1'  AND "
		Else
			cSQL += "( BD6_FASE = '3' OR BD6_FASE = '4' OR BD6_CNTCOP  = '1' ) AND "	
		Endif	
	Else
		cSQL += "( BD6_FASE = '3' OR BD6_FASE = '4'  ) AND "
	Endif	
	If FindFunction("PlReChvEst")
		aRetAux  := PlReChvEst("BD6",.T.,.F.,.T.,.F.)   
	 	cSQL     += aRetAux[1]
	Endif
	cSQL += "( BD6_FASE <> '2' AND BD6_SITUAC = '1'  OR  BD6_SITUAC = '3' )  AND "
	cSQL += "( BD6_ENVCON <> '1' OR BD6_BLOPAG <> '1' ) AND " 
	If nRegBD6 > 0
	   cSQL += "R_E_C_N_O_ <> "+AllTrim(Str(nRegBD6))+" AND "
	Endif   
	
	cSQL += "D_E_L_E_T_ = '' "  
	
	cSQL += "ORDER BY BD6_NUMERO,BD6_SEQUEN "
	
	PLSQuery(cSQl,"AnalQtdCOP") 
	
	
	While !AnalQtdCOP->(Eof())
			
	    If AnalQtdCOP->BD6_ORIMOV == "2"
	       BE4->(DbSeek(cFilBE4+AnalQtdCOP->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO)))
	    Endif
	
		If Empty(cRegAte) .or. cRegAte == '3'
	   		If AnalQtdCOP->BD6_ORIMOV <> "2"
	   		   nTot += AnalQtdCOP->BD6_QTDPRO 
	   		Else
	   		   If Empty(cGrpInt)
	   		      nTot += AnalQtdCOP->BD6_QTDPRO 
	   		   Else
	   		      If BE4->(BE4_GRPINT+BE4_TIPINT) == cGrpInt
	    		     nTot += AnalQtdCOP->BD6_QTDPRO 
	   		      Endif
	   		   Endif   
	   		Endif   
	   	Else   
	   		
		 	If AnalQtdCOP->BD6_ORIMOV == "2"
		  		cRegPro := "1"
		  	Else   
	   			cRegPro := If(PLSUSRINTE(cCodInt+cCodEmp+cMatric+cTipReg,AnalQtdCOP->BD6_DATPRO,AnalQtdCOP->BD6_HORPRO,.F.,.T.),"1","2") 
	   		Endif
	   		
	   		If  cRegPro == cRegAte
	   		    If AnalQtdCOP->BD6_ORIMOV <> "2"
	   		       nTot += AnalQtdCOP->BD6_QTDPRO 
	   		    Else
	   		       If Empty(cGrpInt)
	   		          nTot += AnalQtdCOP->BD6_QTDPRO 
	   		       Else
	   		          If BE4->(BE4_GRPINT+BE4_TIPINT) == cGrpInt
	    		         nTot += AnalQtdCOP->BD6_QTDPRO 
	   		          Endif
	   		       Endif   
	   		    Endif   
	   		Endif
	   	Endif
		AnalQtdCOP->(DbSkip())
	Enddo
	
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁCaso ja tenha informaГУes de item com co-participaГЦo para    		 Ё
	//Ёo usuario, verifico se essa informaГЦo se esta acompanhando a   		 Ё
	//Ёa ordem estabelecida na BHI com os intervalos, esse tratamento  	     Ё	   		
	//Ёse dА para as guias que tiveram sua fase retornada ou recalculadas.	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
	AnalQtdCOP->(DbGotop())
	
	If !AnalQtdCOP->(Eof())
		nTot := VerInterCp(nTot,aQtds) // Verifico se a Guia esta dentro dos intervalos estabelecidos na BHI 
	Endif
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁSe a guia corrente estiver 100% glosada nao podemos contarЁ
	//Ёpois nЦo sabemos se serА Glosada ou reconsiderada caso sejaЁ
	//Ёglosada nЦo poderА sera contada.                          Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	
	If BD6->BD6_VLRGLO > 0 .and. BD6->BD6_VLRGLO=BD6->BD6_VLRMAN
		nTot:= 0
	endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Vetor de quantidades atualizado (qtd-qtd realizada)  |
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nAux := 0        
	For nFor := 1 to len(aQtds)
	      if nTot == 0
	      	exit
	      endif                  
	      nAux += aQtds[nFor,1]
	      if nAux >= nTot
	      		aQtds[nFor,1] := nAux - nTot
	      		exit
	      else
	      		aQtds[nFor,1] := 0 
	      endif
	Next
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Quantidade Solicitada							     |
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nQtdSol := nQtd                                           
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Essa array ja retorna as qtdes a serem realizadas    |
	//| por nivel							 				 |
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды          
	for nFor := 1 to len(aQtds)
		if aQtds[nFor,1] < nQtdSol .and. aQtds[nFor,1] != 0
			aadd(aRet,{aQtds[nFor,1],nFor})
			nQtdSol -= aQtds[nFor,1]
		elseif aQtds[nFor,1] != 0
	 		aadd(aRet,{nQtdSol,nFor})		
			exit
		endif
	next
	
	AnalQtdCOP->(DbCloseArea())
	
	If lHabThasMap
		//Alimenta o HashMap com a composicao ja calculada para buscas posteriores do mesmo procedimento.
		PLSSetHash(cChavePar,aRet,@__xRetFun)
	Endif
		
Else	
	aRet:= aClone(aReturn) // ja encontro retorno o valor
Endif	
Eval(bRestBE4)

RestArea(aArea)

Return(aRet)  
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PlRetVigCP Ё Autor Ё Daher		        Ё Data Ё 18.06.05 Ё╠╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Retorna se o intervalo eh valido							  Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function PlRetVigCP(dDatPro,cAlias,lSQL)
LOCAL aRet    := {.T.,""}
LOCAL dVigDe  := ctod('')
LOCAL dVigAte := ctod('')

If &(cAlias+"->(FieldPos('"+cAlias+"_VIGDE"+"'))") > 0 .and.;
	&(cAlias+"->(FieldPos('"+cAlias+"_VIGATE"+"'))") > 0
	
	dVigDe := &(cAlias+"->"+cAlias+"_VIGDE")
	dVigAte:= &(cAlias+"->"+cAlias+"_VIGATE")
	
	If !lSQl .and. ( ( !Empty(dVigDe) .and. !Empty(dVigAte) .and. ((dDatPro < dVigDe) .or. (dDatPro > dVigAte))) .or. ;
		( !Empty(dVigDe) .and. Empty(dVigAte) .and. dDatPro < dVigDe  ) .or.;
		( Empty(dVigDe) .and. !Empty(dVigAte) .and. dDatPro > dVigAte  ))
		aRet[1] := .F.
	Elseif lSql
		aRet[2] += " ( '"+dtos(dDatPro)+"' >= "+cAlias+"_VIGDE  OR "+cAlias+"_VIGDE = '' ) AND "
		aRet[2] += " ( '"+dtos(dDatPro)+"' <= "+cAlias+"_VIGATE OR "+cAlias+"_VIGATE = '' ) AND "
	Endif
Endif

If !lSQL
	return aRet[1]
Else
	return aRet[2]
Endif
return 



/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁVerInterCp╨Autor  ЁMicrosiga           ╨ Data Ё  02/19/13   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁVerifico se a Guia esta dentro dos intervalos estabelecidos ╨╠╠
╠╠╨          Ё na BHI                                                     ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                        ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠  
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCaso ja tenha informaГУes de item com co-participaГЦo para    		 Ё
//Ёo usuario, verifico se essa informaГЦo se esta acompanhando a   		 Ё
//Ёa ordem estabelecida na BHI com os intervalos, esse tratamento  	     Ё	   		
//Ёse dА para as guias que tiveram sua fase retornada ou recalculadas.	 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Static function VerInterCp(nTot,aQtds)

Local nQtds		:=0
Local i			:=0          
Local lAnterBrc :=.F.
Local nPos		:=0

While !AnalQtdCOP->(Eof()) 
    nPos := Ascan(aQtds,{|x| x[2]==(AnalQtdCOP->(BD6_PERCOP))})
    If nPos > 0
		aQtds[nPos][6]+=AnalQtdCOP->(BD6_QTDPRO)     
	    If ((aQtds[nPos][5]-aQtds[nPos][4])+1)=aQtds[nPos][6]
	    	aQtds[nPos][3]:="S"
	    Endif
    Endif	
   	AnalQtdCOP->(DbSkip())
Enddo      


AnalQtdCOP->(DbGotop())  
While !AnalQtdCOP->(Eof()) 
    lAnterBrc:=.F.
    nPos := Ascan(aQtds,{|x| x[2]==(AnalQtdCOP->(BD6_PERCOP))})
    If nPos > 0 
	    For i:=1 to nPos
            If aQtds[i][3] =""
               lAnterBrc:=.T. // Hа FAIXAS ANTERIORES EM BRANCO E PRECISA SER PREECNHER RESPEITANDO O CADASTRO
               exit
            Endif
    	Next i
    Endif	

	If !lAnterBrc 
   		nQtds+=AnalQtdCOP->(BD6_QTDPRO)  // conto somente os itens que nao foram calculados a co-participaГao
    Endif
    
	AnalQtdCOP->(DbSkip())
Enddo      


nTot:= nQtds

Return nTot

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё VldPreB7S  Ё Autor Ё Totvs 		        Ё Data Ё 15.12.15 Ё╠╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Verifica se vai verificar parametrizacao na B7S			  Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/       
Static Function VldPreB7S(cCodRda,cOpeOri,cRdaEdi)
Local lRet       := .F.
Local aAreaBAU   := BAU->(GetArea())     
Local aAreaBA0   := BA0->(GetArea())
Local aAreaBK6   := BK6->(GetArea()) 
Local cCodNivHos := ""   
Local cUFOpeOri  := ""  
Default cCodRda  := ""
Default cOpeOri  := ""
Default cRdaEdi  := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Analisando uma guia importadada via A500             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды	
If !Empty(cRdaEdi)

	BAU->(DbSetOrder(1))//BAU_FILIAL + BAU_CODIGO
	If BAU->(DbSeek(xFilial("BAU")+cCodRda)) .And. !Empty(	BAU->BAU_CODOPE)
		BK6->(DbSetOrder(5))//BK6_FILIAL + BK6_CODEDI + BK6_OPEEDI 
		If BK6->(DbSeek(xFilial("BK6")+	cRdaEdi+BAU->BAU_CODOPE)) .And. !Empty(BK6->BK6_HOSINT) 
			cCodNivHos := BK6->BK6_HOSINT	
		EndIf
	EndIf  

	BA0->(DbSetOrder(1))//BA0_FILIAL+BA0_CODIDE+BA0_CODINT
	If BA0->(DbSeek(xFilial("BA0")+BAU->BAU_CODOPE))
		cUFOpeOri := BA0->BA0_EST	            
	EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Analisando uma guia de solicitacao intercambio       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды		
Else
	BAU->(DbSetOrder(1))//BAU_FILIAL + BAU_CODIGO
	If BAU->(DbSeek(xFilial("BAU")+cCodRda)) .And. !Empty(BAU->BAU_HOSINT)
		cCodNivHos := BAU->BAU_HOSINT
	EndIf
		
	BA0->(DbSetOrder(1))//BA0_FILIAL+BA0_CODIDE+BA0_CODINT
	If BA0->(DbSeek(xFilial("BA0")+cOpeOri))
		cUFOpeOri := BA0->BA0_EST	            
	EndIf
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se a operadora anlisada pertence ao mesmo estado Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	     
If !Empty(cCodNivHos) .And. BA0->(DbSeek(xFilial("BA0")+PlsIntPad())) .And. BA0->BA0_EST == cUFOpeOri
	lRet := .T.
EndIf  

RestArea(aAreaBAU)    
RestArea(aAreaBA0)
RestArea(aAreaBK6)

Return({lRet,cCodNivHos})
