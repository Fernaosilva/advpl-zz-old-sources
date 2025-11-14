#include "PROTHEUS.CH"
#include "PLSMGER.CH"
#include "COLORS.CH"
#include "TCBROWSE.CH"
#include "JPEG.CH"


STATIC cArqTmp := ""
STATIC cIndTmp := ""

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPLSUA100  ╨Autor  ЁThiago Machado Correa ╨ Data Ё  17/06/04   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё PTU - A100 - Movimentacao Cadastral de Beneficiario          ╨╠╠
╠╠╨          Ё                                                              ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP6 - Pls                                                    ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Function PLSUA100()
Local 	nI
LOCAL 	cDirNov
LOCAL   cLayout
Private nOpca    := 0
Private cUniOri  := plsintpad()                                                   	
Private lOk      := .T.
Private cPerg    := "PLSU01    "
Private cBA1Name := RetSQLName("BA1")
Private cBA3Name := RetSQLName("BA3")
Private cBX1Name := RetSQLName("BX1")
Private cNomArq
Private cQuery
Private cDatBlo
Private cCodEmp
Private cNomEmp
Private cNomEmpAbr
Private cCPF
Private cEndEmp
Private cCepEmp
Private cCodEmpPF
Private cEmpAbrPF
Private cCPFPF
Private cEndEmpPF
Private cCepEmpPF
Private cChave
Private cCodPla
Private cVersao
Private cSegPlano
Private cCodPlaInt
Private dDatInc
Private dDatExc
Private cTipNat
Private cTipAbr
Private cTipRep
Private cNivCob
Private cTipPes
Private cR102
Private cR103
Private cR104
Private cR105
Private cSexo
Private cEstCiv  
Private cGraDep
Private cCodTit := Replicate("0",13)
Private nTmp
Private cSeq
Private cProxSeq
Private cEmpres
Private cPlano
Private cUsuarioF
Private cUniDes
Private cUniEnv
Private dDatGer
Private dDatIni
Private dDatFin
Private cEmpIni
Private cEmpFin
Private cEmpAtu
Private cTipEnv
Private nTipEnv
Private aStru   := {}
Private aVetCar := {}     
Private aTipEnv := {"A","M","P"}
Private nTot102 := 0
Private nTot103 := 0
Private nTot104 := 0 
Private nTot105 := 0
Private nTot106 := 0
Private nTot107 := 0 
Private nTot108 := 0
Private lReg102 := .F.
Private lReg103 := .F.
Private lReg104 := .F.
Private lReg105 := .F.
Private lReg108 := .F.
Private aCabecalho 	:= {}
Private aLinha 		:= {}
PRIVATE cMatric	    := ""
PRIVATE Inclui 		:= .T.
PRIVATE cCodMun		:= 0
Static  nBtnBrw 	:= 1 //Controla cor do botao no browse

BA0->(DBSetOrder(1)) // Operadora
BA1->(DBSetOrder(2)) // Usuario
BA3->(DBSetOrder(1)) // Familia
BG9->(DBSetOrder(1)) // Empresa
BT5->(DBSetOrder(1)) // Contrato
BQC->(DBSetOrder(1)) // Sub-Contrato
BI3->(DBSetOrder(1)) // Produto
SA1->(DBSetOrder(1)) // Cliente
BRP->(DBSetOrder(1)) // Grau de Parentesco
BF7->(DBSetOrder(1)) // Abrangencia
BID->(dbsetorder(2)) // Municipios
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁAtualiza SX1																						Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
CriaSX1()
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁPerguntas																						Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Pergunte(cPerg,.T.)
    cEmpIni := substr(StrTran(StrTran(mv_par01,"'",),'"',),5,4)
    cEmpFin := substr(StrTran(StrTran(mv_par02,"'",),'"',),5,4)
    dDatIni := mv_par03
    dDatFin := mv_par04
    cTipEnv := aTipEnv[mv_par05]
    nTipEnv := mv_par05
    dDatGer := dDataBase       
    cDirNov := mv_par06  
    cLayout := mv_par07
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁQuery para filtro de selecao																		Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cQuery := " SELECT BA1_OPEDES,COUNT(BA1_MATRIC) nQtdUsr "
	cQuery += " FROM " + cBA1name
	cQuery += " WHERE BA1_FILIAL  = '" + xFilial("BA1") + "'"
	cQuery += "   AND BA1_OPEORI  = '" + cUniOri + "'"
	cQuery += "   AND BA1_CODEMP >= '" + cEmpIni + "'"
	cQuery += "   AND BA1_CODEMP <= '" + cEmpFin + "'"
	cQuery += "   AND BA1_OPEDES <> BA1_OPEORI "
	cQuery += "   AND "+ cBA1name + ".D_E_L_E_T_ <> '*' "
	cQuery += "  GROUP BY BA1_OPEDES "
	PLSQuery(cQuery,"TrbFil")
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁVerifica se tem registro																			Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If TrbFil->( Eof() ) 
		TrbFil->( dbCloseArea() )
		MsgStop("Nenhum registro encontrado para os parametros informados.")   
		Return
	EndIf
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё	Monta o Browse																					Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	While !TrbFil->( Eof() ) 
	   //BA0_FILIAL+BA0_CODIDE+BA0_CODINT
	   AaDd(aLinha,{ AllTrim(TrbFil->BA1_OPEDES+' - '+Posicione("BA0",1,xFilial("BA0")+TrbFil->BA1_OPEDES,"BA0_NOMINT")),StrZero(TrbFil->nQtdUsr,6),Space(04) })
	   TrbFil->( DbSkip() )
	EndDo                        
    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё	Fecha a area																					Ё
    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	TrbFil->( dbCloseArea() )
    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё	Monta Cabecalho																					Ё
    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
  	aadd( aCabecalho , { "Operadora"			, "@!" ,200} )
  	aadd( aCabecalho , { "Qtd. Usuario"			, "@!" ,40} )
  	aadd( aCabecalho , { "Operadora de Envio"	, "@!" ,20} )
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё	Mostra a tela de selecao																		Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
 	PUA100Dlg(aCabecalho,aLinha,'Exportacao PTU 100')  	    
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё	Geracao de arquivo para cada operadora destino													Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If nOpca == 1
	
	    For nI := 1 To Len(aLinha)
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё	Checa se vai pegar os usuarios (operadora de envio foi preenchida)								Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cUniEnv := aLinha[nI,3]
	        If 	!Empty(cUniEnv)
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё	Pega operadora destino																			Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		  	    cUniDes := SubString(aLinha[nI,1],1,4)
		  	    ZeraTot()
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Cria arquivo temporario principal... 	                                 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				aadd(aStru,{"CodInt","C",04,0})
				aadd(aStru,{"CodEmp","C",04,0})
				aadd(aStru,{"Matric","C",06,0})
				aadd(aStru,{"TipReg","C",02,0})
				aadd(aStru,{"Digito","C",01,0})
				aadd(aStru,{"PlaUsu","C",04,0})
				aadd(aStru,{"Versao","C",03,0})
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Nome do Arquivo															 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				cNomArq	 := CriaTrab( aStru, .T. )
				DbUseArea(.T.,,cNomArq,"Tmp",.T.)
				Tmp->(DbCreateInd(cNomArq, "CodEmp+PlaUsu",{|| CodEmp+PlaUsu }))
				DbSelectArea("Tmp")
				Tmp->(DbSetorder(1))
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Inicia novamente para montar strutura da tabela de carencia              Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				aStru := {}
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Cria arquivo temporario carencia... 	                                 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				aadd(aStru,{"TipCob","C",03,0})
				aadd(aStru,{"DatFim","C",08,0})
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё	Processamento																					Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				msAguarde( {|| Plsua100Prep() }, "Aguarde...","Preparando ambiente.", .T.)
		
				Tmp->(DbGoTop())
				
				If Tmp->(EOF())
					MsgStop("Nenhum registro encontrado para os parametros informados.")   
				Else	 
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё	Processamente e criacao do arquivo																Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If cSeq <> "0000"
					    cNomArq := "U" + Substr(cUniOri,2,3) + cSeq + "." + Substr(cUniEnv,2,3)
					    
					    If cUniEnv <> cUniDes
					       cUniDes := cUniEnv
					    EndIf
					    
					    PlsPTU(cLayout,cNomArq,cDirNov)
					Endif    
				EndIf               
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Fecha arquivo temporario...                                              Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				TMP->(dbCloseArea())
			Else
			   MsgAlert("Nao foi informado a operadora de envio para operadora: "+SubString(aLinha[nI,1],1,4) )	
			EndIf	
			
		Next  
		
    EndIf
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo BA1									                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA1->(dbCloseArea())

Return Nil

Function Plsua100Prep()
Local lAltera
                                              
	cQuery := " SELECT DISTINCT BA1_CODINT, BA1_CODEMP, BA1_MATRIC, BA1_TIPREG, BA1_DIGITO, "
	cQuery += "        BA1_CODPLA, BA1_VERSAO, BA3_CODPLA, BA3_VERSAO "
	cQuery += " FROM " + cBA1name + "," + cBA3name
	cQuery += " WHERE BA1_FILIAL  = '" + xFilial("BA1") + "'"
	cQuery += "   AND BA1_OPEORI  = '" + cUniOri + "'"
	cQuery += "   AND BA1_OPEDES  = '" + cUniDes + "'"
	cQuery += "   AND BA1_CODEMP >= '" + cEmpIni + "'"
	cQuery += "   AND BA1_CODEMP <= '" + cEmpFin + "'"
	cQuery += "   AND BA1_OPEDES <> BA1_OPEORI "
	cQuery += "   AND "+ cBA1name + ".D_E_L_E_T_ <> '*' "
	cQuery += "   AND BA3_FILIAL  = '" + xFilial("BA3") + "'"
	cQuery += "   AND BA3_CODINT = BA1_CODINT "
	cQuery += "   AND BA3_CODEMP = BA1_CODEMP "
	cQuery += "   AND BA3_MATRIC = BA1_MATRIC " 
	cQuery += "   AND "+ cBA3name + ".D_E_L_E_T_ <> '*' "
	cQuery += " ORDER BY BA1_CODINT, BA1_CODEMP, BA1_MATRIC, BA1_TIPREG "
	PLSQuery(cQuery,"QRY")
	
	While ! QRY->(Eof())
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Posiciona Usuario...							                         Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    If ! BA1->(MsSeek(xFilial("BA1")+QRY->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)))
	    	QRY->(DbSkip())
	    	Loop
	    Endif
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Posiciona Cadastro de Vida...					                         Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды    		
		BTS->(DbSetOrder(1))
		If BTS->(DbSeek(xFilial("BTS")+BA1->BA1_MATVID))
			cNomCart := BTS->BTS_NOMCAR
			cNumCart := BTS->BTS_NRCRNA
		EndIf 
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Busca dados do Produto...						                         Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    If BI3->(MsSeek(xFilial("BI3")+QRY->(BA1_CODINT+BA1_CODPLA+BA1_VERSAO)))
			cCodPla    := QRY->BA1_CODPLA
			cVersao    := QRY->BA1_VERSAO
		Else
		    If BI3->(MsSeek(xFilial("BI3")+QRY->(BA1_CODINT+BA3_CODPLA+BA3_VERSAO)))
				cCodPla    := QRY->BA3_CODPLA
				cVersao    := QRY->BA3_VERSAO
			Else
		    	QRY->(DbSkip())
		    	Loop
			Endif	
		Endif
	    
 	    cSegPlano := "00"
		BI6->(DbSetOrder(1))//BI6_FILIAL + BI6_CODSEG  
		If BI3->(Found()) .And. BI6->(DbSeek(xFilial("BI6")+BI3->BI3_CODSEG)) .And. !Empty(BI6->BI6_CODEDI)
			cSegPlano := BI6->BI6_CODEDI	
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Checa data de bloqueio													 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cDatBlo := VeUsuBloq(QRY->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC),QRY->BA1_TIPREG,dDatFin)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Nao envia usuarios bloqueados no periodo...    							 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    If (cTipEnv == "A") .and. (cDatBlo <> Space(8))
	    	QRY->(DbSkip())
	    	Loop
	    Endif
	        
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Pula usuarios sem Inclusao, Exclusao ou Alteracao no Periodo...          Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If cTipEnv == "P"
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica se usuario teve alteracao no periodo...	                     Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cQryLog  := " SELECT COUNT(*) QTD FROM " + cBX1Name
			cQryLog  += " WHERE BX1_FILIAL = '" + xFilial("BX1") + "' AND BX1_ALIAS = 'BA1' AND BX1_TIPO = 'A' AND "
			cQryLog  += " BX1_DATA >= '" + dtos(dDatIni) + "' AND "
			cQryLog  += " BX1_DATA <= '" + dtos(dDatFin) + "' AND "
			cQryLog  += " BX1_RECNO = '" + alltrim( str( BA1->(Recno()) ) ) + "' AND "
			cQryLog  += cBX1name + ".D_E_L_E_T_ <> '*' "
			PLSQuery(cQryLog,"QRYLOG")
			
			If QRYLOG->QTD = 0
				lAltera := .F.
			Else
				lAltera := .T.
			Endif	
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Fecha o arquivo temporario...					                         Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			QRYLOG->(dbCloseArea())

			If ! lAltera
				If ! (cDatBlo <> Space(8) .and. cDatBlo >= dtos(dDatIni) .and. cDatBlo <= dtos(dDatFin))
					If ! (BA1->BA1_DATINC >= dDatIni .and. BA1->BA1_DATINC <= dDatFin)
						If ! (BA1->BA1_DATREP >= dDatIni .and. BA1->BA1_DATREP <= dDatFin)
					    	QRY->(DbSkip())
					    	Loop
						Endif
					Endif
				Endif
			Endif
	
		Endif
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Grava arquivo temporario...						                         Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    Tmp->(Reclock("Tmp",.T.))
	    Tmp->CodInt := QRY->BA1_CODINT
	    Tmp->CodEmp := QRY->BA1_CODEMP
	    Tmp->Matric := QRY->BA1_MATRIC
	    Tmp->TipReg := QRY->BA1_TIPREG
	    Tmp->Digito := QRY->BA1_DIGITO
	    Tmp->PlaUsu := cCodPla
	    Tmp->Versao := cVersao
	    Tmp->(MsUnlock())
	
		QRY->(DbSkip())
	Enddo
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Fecha o arquivo QRY...							                         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	QRY->(dbCloseArea())    
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Alimenta sequencial para nome do arquivo...		                         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If BA0->(MsSeek(xFilial("BA0")+cUniEnv))
	
		cSeq := BA0->BA0_A100
	
	    If val(cSeq) < 9999
	    	cProxSeq := strzero(val(cSeq)+1,4)
	    	cSeq     := cProxSeq
	    Else
	    	cProxSeq := "0000"
	    	cSeq     := "9999"
	    Endif
		
		BA0->(Reclock("BA0",.F.))
		BA0->BA0_A100 := cProxSeq
		BA0->(MsUnlock())
	
	Else     
		MsgAlert("Unimed Destino nao encontrada!")
		cSeq := "0000"
	Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona Operadora...							                         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	BA0->( MsSeek(xFilial("BA0")+cUniOri) ) 	
	
Return Nil

Function ValidaR102()
	Local lRetorno
   	lRetorno := .T.
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona Empresa...							                         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If ! BG9->( MsSeek(xFilial("BG9")+TMP->(CodInt+CodEmp) ) )
    	lRetorno := .F.
    Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona Produto...							                         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If ! BI3->( MsSeek(xFilial("BI3")+TMP->(CodInt+PlaUsu+Versao) ) )
    	lRetorno := .F.
    Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona Usuario...							                         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If ! BA1->( MsSeek(xFilial("BA1")+TMP->(CodInt+CodEmp+Matric+TipReg+Digito) ) )
    	lRetorno := .F.
    Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona Familia...							                         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If ! BA3->( MsSeek(xFilial("BA3")+TMP->(CodInt+CodEmp+Matric) ) )
    	lRetorno := .F.
    Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona somente os PJ...						                         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If BG9->BG9_TIPO=="2"
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Posiciona Contrato...						                         Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    If ! BT5->(MsSeek(xFilial("BT5")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
	    	lRetorno := .F.
	    Endif
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Posiciona Sub-Contrato...						                         Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    If ! BQC->(MsSeek(xFilial("BQC")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
	    	lRetorno := .F.
	    Endif
    Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona Cliente... Se o cliente nao existir nao pode deixar de importarЁ
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If ! SA1->(MsSeek(xFilial("SA1")+BG9->(BG9_CODCLI+BG9_LOJA)))
	    If BG9->BG9_TIPO=="2"
		    If ! SA1->(MsSeek(xFilial("SA1")+BT5->(BT5_CODCLI+BT5_LOJA)))
			    If ! SA1->(MsSeek(xFilial("SA1")+BQC->(BQC_CODCLI+BQC_LOJA)))
				    If ! SA1->(MsSeek(xFilial("SA1")+BA3->(BA3_CODCLI+BA3_LOJA)))
//					    If ! SA1->(MsSeek(xFilial("SA1")+BA1->(BA1_CODCLI+BA1_LOJA)))
					    	//lRetorno := .F.
//						Endif
					Endif
				Endif
			Endif
		Else
		    If ! SA1->(MsSeek(xFilial("SA1")+BA3->(BA3_CODCLI+BA3_LOJA)))
//			    If ! SA1->(MsSeek(xFilial("SA1")+BA1->(BA1_CODCLI+BA1_LOJA)))
			    	//lRetorno := .F.
//				Endif
			Endif
		Endif	
    Endif
    
    If BG9->BG9_TIPO == "2"                
    	If BID->(MsSeek(xFilial("BID") + SA1->A1_MUN))                                 				
			cCodMun := retCodEst(BID->BID_EST)+BID->BID_CODMUN              
		EndIf
    Else
    	cCodMun	:= retCodEst(BA0->BA0_EST)+BA0->BA0_CODMUN
    EndIf      
    
   	If Empty(cCodMun)
		cCodMun := Replicate("0",7)
	EndIf            
	        
	lReg102 := lRetorno    

Return lRetorno

Function ValidaR103()
	Local lRetorno

   	lRetorno := .T.
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona Produto...							                         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If ! BI3->( MsSeek(xFilial("BI3")+TMP->(CodInt+PlaUsu+Versao) ) )
    	lRetorno := .F.
    Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona Usuario...							                         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If ! BA1->( MsSeek(xFilial("BA1")+TMP->(CodInt+CodEmp+Matric+TipReg+Digito) ) )
    	lRetorno := .F.
    Endif

	If lReg102
		lReg103 := lRetorno    
    Else
		lReg103 := .F.
    Endif
    
Return lRetorno


Function ValidaR104()
Local lRetorno, nTmp
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё lRetorno estava retornando o valor .F. com isso nao pega os usuarios     Ё
	//Ё Alexander 25/04/2005													 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
   	lRetorno := .F.
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Posiciona Usuario...							                         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If BA1->( MsSeek( xFilial("BA1")+TMP->(CodInt+CodEmp+Matric+TipReg+Digito) ) )
    	lRetorno := .T.
    Endif

	If lRetorno
		If BA1->BA1_TIPREG== GETMV("MV_PLCDTGP")
			cCodTit := BA1->(BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)
		Endif
	Endif          
	
	
	If lReg102 .and. lReg103 
		lReg104 := lRetorno    
    Else
		lReg104 := .F.
    Endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Cria arquivo temporario carencia... 	                                 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lReg104              
		cNomArq	 := CriaTrab( aStru, .T. )
		If Select("CaU")>0
			Cau->(dbCloseArea())
		EndIf
		DbUseArea(.T.,,cNomArq,"CaU",.T.)
    Endif     
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Checa e pega a carencia... 				                                 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	UA100Caren()
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Vai para o primeiro registro											 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	CAR->(DbGoTop())	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verificar a carencia... 				                                 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If !CAR->(EOF())
	    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Checa carencia															 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		For nTmp:=1 to CAR->(RecCount())
		    CaU->(RecLock("CaU",.T.))
		    CaU->TipCob := CAR->CAR_TIPCOB   		// Tipo da Cobertura
		    CaU->DatFim := dtos(CAR->CAR_DATCAR)   // Data Final da Cobertura
		    CaU->(MsUnlock())
		    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Nao estava mudando o registro 				                             Ё
			//Ё Alexander 26/04/2005													Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		    CAR->( dbskip() )
	    Next                  
    	CaU->(DbGoTop())
    Endif                                           

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Cria arquivo temporario PRE-EXISTENCIA	                                 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aStruccc := {{"CCC_CODIGO","C",8,0},;
                {"CCC_DATA","C",8,0}}
             
	If Select("CCC") > 0
		CCC->(DbCloseArea())
	Endif
	If lReg104              
		cArqCCC	 := CriaTrab( aStruccc, .T. )
		DbUseArea(.T.,,cArqCCC,"CCC",.T.)
    Endif   
        
    cSQL := "SELECT BF3_CODDOE, BF3_MESAGR, BF3_UNAGR, BF3_DATCPT  "  
    cSQL += "FROM "
    cSQL += RetSqlName("BF3")+" WHERE "
    cSQL += "BF3_FILIAL = '"+xFilial("BF3")+"' AND "
    cSQL += "BF3_CODINT = '"+BA1->BA1_CODINT+"' AND "
    cSQL += "BF3_CODEMP = '"+BA1->BA1_CODEMP+"' AND "
    cSQL += "BF3_MATRIC = '"+BA1->BA1_MATRIC+"' AND "           
    cSQL += "BF3_TIPREG = '"+BA1->BA1_TIPREG+"' AND "
    cSQL += "D_E_L_E_T_ = '' "
     
    PLSQuery(cSQL,"PLSTRATCar") //OTIMIZADA
               
    If ! PLSTRATCar->(Eof())              
       
       While ! PLSTRATCar->(Eof())                                                   
       
         CCC->(RecLock("CCC",.T.))
		    CCC->CCC_CODIGO := PADL(PLSTRATCar->BF3_CODDOE,4)	// Tipo da Cobertura
		    CCC->CCC_DATA   := dtos(PLSTRATCar->BF3_DATCPT)   // Data Final da Cobertura
		 CCC->(MsUnlock())    
		 
		 PLSTRATCar->(DbSkip())
       
       Enddo
       CCC->(DbGoTop())
    Endif
    PLSTRATCar->(DbCloseArea())
                                               
Return lRetorno


Function ValidaR105()
Local lRetorno

    If CaU->(Eof())
	   	lRetorno := .F.
    Else
	   	lRetorno := .T.
    Endif

	lReg105 := lRetorno
    
Return lRetorno                            

Function ValidaR108()
Local lRetorno

    If CCC->(Eof())
	   	lRetorno := .F.
    Else
	   	lRetorno := .T.
    Endif

	lReg108 := lRetorno
    
Return lRetorno                            

Function A100Abrange(cCodAbra)                                      
LOCAL cAbrang := "0"

   If BF7->( MsSeek(xFilial("BF7")+cCodAbra) )
      cAbrang := Substring(Alltrim(Str(Val(BF7->BF7_CODAUX))),1,1)
   EndIf
   
Return cAbrang

Function A100FechaCarUsu()
	CaU->(DbCloseArea())
Return .F.

Function A100FCCC()
	CCC->(DbCloseArea())
Return .T.

Function A100EstCiv(cEstCiv)
Local cRetorno
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Alimenta estado civil...					                         	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    Do Case
       	Case cEstCiv == "C"
       		cRetorno := "M"
       	Case cEstCiv == "D"
       		cRetorno := "D"
       	Case cEstCiv == "M"
       		cRetorno := "M"
       	Case cEstCiv == "Q"
       		cRetorno := "D"
       	Case cEstCiv == "S"
       		cRetorno := "S"
       	Case cEstCiv == "V"
       		cRetorno := "W"
       	Otherwise
       		cRetorno := "S"
    EndCase	

Return cRetorno

Function VEUSOPBLOQ(cMatricula,cTipoReg,dFim,cBlqOpc)
Local cDtBlo := VeUsuBloq(cMatricula,cTipoReg,dFim)
Default cBlqOpc := Space(8)

If Empty(cDtBlo) .And. !Empty(cBlqOpc)
	cDtBlo := cBlqOpc
EndIf

Return cDtBlo

Function VeUsuBloq(cMatricula,cTipoReg,dFim)
Local cBCAName, cQryBloq, dDatBlo
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se o usuario esta bloqueado. 							      Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    dDatBlo  := stod("        ")
    cBCAName := RetSQLName("BCA")
	
    cQryBloq  := " SELECT BCA_TIPO, BCA_DATA, BCA_MOTBLO, BCA_NIVBLQ FROM " + cBCAName
    cQryBloq  += " WHERE BCA_FILIAL = '" + xFilial("BCA") + "' AND BCA_MATRIC = '" + cMatricula + "' AND"
    cQryBloq  += " BCA_TIPREG = '" + cTipoReg + "' AND"
    cQryBloq  += " BCA_DATA <= '" + dtos(dFim) + "' AND "	
    cQryBloq  += cBCAName + ".D_E_L_E_T_ <> '*' "
    cQryBloq  += " ORDER BY R_E_C_N_O_, BCA_DATA"
    PLSQuery(cQryBloq,"BCAQRY")

    While ! BCAQRY->(eof())
			
	    If BCAQRY->BCA_TIPO == "0" // Bloqueio
	        dDatBlo := BCAQRY->BCA_DATA
	    Else
	        dDatBlo := stod("        ")
	    Endif 

	    BCAQRY->(DbSkip())
    Enddo

    BCAQRY->(DbCloseArea())

Return dtos(dDatBlo)


Function A100TipRep(cModPag, cCpfm)
Local cTipRep  

	If AllTrim(cModPag) == "1"
   		cTipRep := "P" // Pre-Pagamento
    Else            
   		cTipRep := "C" // Custo Operacional
	Endif
	
Return cTipRep


Function A100CodDep(cTipReg, cGrauPa)
Local cGraDep
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Alimenta codigo de dependecia PTU...			                         Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    If cTipReg == "00"
    	cGraDep := "00" //Titular
    Else                     
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Usado na Importacao														 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        If Empty(cGrauPa)
	       cGrauPa :=  cTipReg
        EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Procura																	 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    If BRP->(MsSeek(xFilial("BRP")+cGrauPa))
	    	cGraDep := BRP->BRP_CODPTU
	    Else                          
	    	cGraDep := "60" //Outros dependentes
	    Endif
    Endif

Return cGraDep
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Criacao para tratamento na importacao			                         Ё
//Ё Alexander 19/04/2005													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Function A100TipSex()
Return Iif( BA1->BA1_SEXO == "1","M","F" )
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Criacao para tratamento na importacao			                         Ё
//Ё Alexander 19/04/2005													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Function A100Matric(cMatric)  
DEFAULT cMatric := ""       

If  ExistBlock("PLSUA1MT")
    cMatric := ExecBlock("PLSUA1MT",.F.,.F.)
ElseIf Empty(cMatric)
    cMatric := BA1->(BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)
EndIf    

Return(cMatric)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Criacao para tratamento na importacao			                         Ё
//Ё Alexander 05/05/2005													 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Function A100ClaCar(cEntrada)
LOCAL cRet 
	If Type('CAU->TIPCOB') == 'U'
	   cRet := 	Posicione("BDL",3,xFilial("BDL")+PlsIntPad()+cEntrada,"BDL_CODIGO")	
	Else    
	   cRet := CAU->TIPCOB
	EndIf    
Return      
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Acumula valores															 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
function AcumulaA109(cLayOut)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acumula valores para registro A109	 							      Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Do Case 
		Case cLayOut == "102"
			nTot102++
		Case cLayOut == "103"
			nTot103++
		Case cLayOut == "104"
			nTot104++
		Case cLayOut == "105"
			nTot105++
		Case cLayOut == "107"
			nTot107++	
		Case cLayOut == "108"
			nTot108++
	EndCase
	
	cEmpres   := Tmp->CodEmp
	cPlano    := Tmp->PlaUsu
	cUsuarioF := Tmp->(CodEmp+Matric+TipReg+Digito)

Return

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁUA100Caren╨Autor  ЁEduardo Motta       ╨ Data Ё  12/09/03   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁGera a Carencia dos beneficiarios				              ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP6 -  SIGAPLS                                             ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/          

Function UA100Caren(lClose)
Local aStru := {{"CAR_TIPO","C",1,0},;
                {"CAR_TIPCOB","C",3,0},;
                {"CAR_DATCAR","D",8,0}}

Local   aRetCla := {}                                       	
Local   aClasse := {}
Local   nI
Local   cTipCob 
Local   nRecno	

Default lClose := .F.

If Select("CAR") > 0
   CAR->(DbCloseArea())
   FErase(cArqTmp)
   FErase(cIndTmp)
EndIf

If lClose
   Return
EndIf

cArqTmp := CriaTrab(aStru,.t.)
cIndTmp := CriaTrab(NIL,.f.)
DbUseArea(.t.,nil,cArqTmp,"CAR",.F.)
Index On CAR_TIPO+CAR_TIPCOB To &cIndTmp
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁEstava perdendo a posicao do BA1	apos chamar a plsclacar						Ё
//ЁAlexander 26/04/2005            												Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nRecno := BA1->(recno())                     
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ёa chave passada na funcao plsclacar estava errada faltando  operadora		Ё
//ЁAlexander 26/04/2005                                                         Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aRetCla := PLSCLACAR(BA1->BA1_CODINT,BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),BA1->BA1_DATINC)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ёretorna a posicao original													Ё
//ЁAlexander 26/04/2005            												Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA1->( dbgoto(nRecno) )
If aRetCla[1]
	aClasse := aClone(aRetCla[2])
	For nI := 1 to Len(aClasse)
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁSomente de existir carencia a cumprir										Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	   If !aClasse[nI,5]
		   cTipCob := Posicione("BDL",1,xFilial("BDL")+Tmp->CodInt+aClasse[nI,1],"BDL_CODEDI")
		   If Empty(cTipCob)
		      Loop
		   EndIf   
		   If CAR->(MsSeek("C"+cTipCob))
		      If CAR->CAR_DATCAR > aClasse[nI,3]
		         CAR->(RecLock("CAR",.F.))
		         CAR->CAR_DATCAR := aClasse[nI,3]
		      EndIf   
		   Else   
		      CAR->(RecLock("CAR",.T.))
		      CAR->CAR_TIPO   := "C"
		      CAR->CAR_TIPCOB := cTipCob
		      CAR->CAR_DATCAR := aClasse[nI,3]
		   EndIf
	  	   CAR->(MsUnlock())
	   EndIf	  	   
	Next
EndIf

Return ""

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё CriaSX1  Ё Autor Ё Angelo Sperandio      Ё Data Ё 05/02/05 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Atualiza perguntas                                         Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё CriaSX1()                                                  Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function CriaSX1()
Local lAtu := .F.

If  !SX1->(msSeek(cPerg+"07"))  
	lAtu := .T.
    While .T.
       If  SX1->(msSeek(cPerg))
           SX1->(RecLock("SX1",.F.))
           SX1->(dbDelete())
           SX1->(msUnLock())
       Else
           Exit
       Endif
    Enddo
Endif    
If  SX1->(msSeek(cPerg+"01")) .AND. ALLTRIM(SX1->(X1_F3)) <> "BG9PLS"
    lAtu := .T.
    While .T.
       If  SX1->(msSeek(cPerg))
           SX1->(RecLock("SX1",.F.))
           SX1->(dbDelete())
           SX1->(msUnLock())
       Else
           Exit
       Endif
    Enddo
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                                                      					Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aRegs :=	{}
aadd(aRegs,{cPerg,"01","Empresa Inicial"  		,"","","mv_ch1","C",08,0,0,"G","","mv_par01",""			,"","","","",""			   	,"","","","",""			     ,"","","","","","","","","","","","","","BG9PLS",""})
aadd(aRegs,{cPerg,"02","Empresa Final"    		,"","","mv_ch2","C",08,0,0,"G","","mv_par02",""			,"","","","",""			   	,"","","","",""			     ,"","","","","","","","","","","","","","BG9PLS",""})
aadd(aRegs,{cPerg,"03","Movimento Inicial"		,"","","mv_ch3","D",08,0,0,"G","","mv_par03",""			,"","","","",""			   	,"","","","",""			     ,"","","","","","","","","","","","","",""	  ,""})
aadd(aRegs,{cPerg,"04","Movimento Final"  		,"","","mv_ch4","D",08,0,0,"G","","mv_par04",""			,"","","","",""			   	,"","","","",""			     ,"","","","","","","","","","","","","",""	  ,""})
aadd(aRegs,{cPerg,"05","Tipo de envio"    		,"","","mv_ch5","N",01,0,2,"C","","mv_par05","Cad. Ativos","","","","","Cad. Completo","","","","","Mov. Periodica","","","","","","","","","","","","","",""	  ,""})
aadd(aRegs,{cPerg,"06","Diretorio de Gravacao?","","","mv_ch6","C",50,0,2,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","",""	  ,""})
aadd(aRegs,{cPerg,"07","Layout?"               ,"","","mv_ch7","C",06,0,2,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","",""	  ,""})
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza SX1                                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lAtu
	PlsVldPerg(aRegs)
EndIf
	
Return
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPUA100Dlg ╨Autor  ЁAlexander           ╨ Data Ё  13/04/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁMonta o browse										  	  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function PUA100Dlg(aCabecalho,aLinha,cTitulo)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁDeclaracao de variavel																		Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	LOCAL nI	
	LOCAL oDlg    
	PRIVATE cOpeDes   := Space(4)
	PRIVATE bOK       := {|| ( nOpca := 1,oDlg:End(), .T.) }//{|| Processa( ProcessaOK(aLinha) ,'Aguarde.','IMPORTANDO...',.T.) }
	PRIVATE bCancel   := {|| ( nOpca := 0,oDlg:End(), .T.) }
	PRIVATE lcheck	  := .F.
	PRIVATE oSay                   
	PRIVATE oLista                                                      
	PRIVATE oCheck
	PRIVATE aTELA[0][0]
	PRIVATE aGETS[0]                               
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Monta a tela																				Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	DEFINE MsDialog oDlg Title cTitulo From ndLinIni,ndColIni to ndLinFin,ndColFin  of GetWndDefault()
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Exibe operadora																				Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ 037,005 Say oSay Prompt "Operadora de Envio"	 Size 220,010 of oDlg Pixel 
	@ 045,005 MsGet cOpeDes				 			 Size 050,010 of oDlg Pixel 
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Exibe o browse																				Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	PUA100Brw(aLinha,aCabecalho,50,283,oDlg,oLista,060,003,351,140)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Ativa a tela																				Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	ACTIVATE MSDIALOG oDlg ON INIT Eval( { || EnChoiceBar(oDlg,bOK,bCancel,.F.,{}) })
	
Return          
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPUA100Brw ╨Autor  ЁAlexander           ╨ Data Ё  21/09/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁCria o browse dinamicamente							  	  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function PUA100Brw(aLinha,aCabecalho,nCheLi,nCheCo,oDlg,oLista,nPosLI,nPosCI,nPosCF,nPosLF)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁDeclaracao de variavel																		Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Local nFor                  
	Local bBlock
	Local nI                                                                 
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Checa se vai ter checkbox																	Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	@ nCheLi,nCheCo CHECKBOX oCheck VAR lCheck PROMPT "Copia/Limpa Todos" OF oDlg SIZE 100,8
	oCheck:bChange 	:= {|| MsAguarde( {|| Iif(nBtnBrw == 1 ,PUA100MLin('',aLinha,lCheck),.F.),oCheck:Refresh(),oLista:Refresh() } ) }
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Monta o TcBrowse																			Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	oLista := TcBrowse():New( nPosLI,nPosCI,nPosCF,nPosLF,,,, oDlg,,,,,,,,,,,, .F.,, .T.,, .F., )
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Se vai exibir colunas img e checkbox														Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	add COLUMN to oLista BitMap Data { || LoadBitMap( GetResources(), Iif(nBtnBrw == 1, "BR_VERDE" ,Iif(nBtnBrw == 2 , "BR_AZUL" , "BR_VERMELHO" ) ) ) } Title "" WIDTH 015 NOHILITE
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Carrega o cabecalho																			Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nFor := 1 to Len(aCabecalho)
	     bBlock := "{ || aLinha[oLista:nAt, "+Str(nFor,4)+"] }"
	     bBlock := &bBlock
	     oLista:AddColumn(TcColumn():New(aCabecalho[nFor,1],bBlock,aCabecalho[nFor,2],Nil,Nil,Nil,aCabecalho[nFor,3],.F.,.F.,Nil,Nil,Nil,.F.,Nil))     
	Next
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Carrega os dados																			Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	oLista:SetArray(aLinha)   
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Duploclick na linha																			Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    oLista:BLDBLCLICK := { || Iif(nBtnBrw == 1,PUA100MLin(oLista:nAt,aLinha,lCheck),.T.) , oLista:Refresh() }

Return                             
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPUA100MLin╨Autor  ЁAlexander           ╨ Data Ё  21/09/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁMarca ou desmarca todas ou uma linha(s)				  	  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function PUA100MLin(nLinha,aLinha,lCheck,lVerifica)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁDeclaracao de variavel																		Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    Local nI   
    Local nTamanho
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Checa se uma linha ou todas																	Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Empty(nLinha)
       nTamanho := Len(aLinha)
       nJ	 	:= 1
    Else    
       lCheck   := Empty(aLinha[nLinha,3])
       nJ		:= nLinha
       nTamanho := nJ
    EndIf    
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Marca as linhas	uma ou todas																Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    For nI := nJ to nTamanho
       If Empty(cOpeDes)
          MsgInfo("Informe a OPERADORA ENVIO")
          lCheck := .F.
          Return
       EndIf    
	   //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Coloca ou retira o coteudo nas colunas que recebem Valor									Ё
	   //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
       If lCheck           
	 	  aLinha[nI,3]  := cOpeDes
	   Else 
     	  aLinha[nI,3]  := ''
	   EndIf	  
    Next                       

Return 

Static Function ZeraTot()
	nTot102	:= 0 
	nTot103	:= 0 
	nTot104	:= 0 
	nTot105 := 0
	nTot107 := 0
	nTot108 := 0
    PTULN("A100",.T.,.T.)
Return
            
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPLSPTU100E╨Autor  Ё Microsiga          ╨ Data Ё  10/06/14   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁMarca ou desmarca todas ou uma linha(s)				  	  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function PLSPTU100E(cTipo)
Local nFor
Local cRet   := ""  
Local cAux   := ""
Local lAjust := .F.
BG9->(DbSetOrder(1))
If BG9->(DbSeek(xFilial("BG9")+BA1->(BA1_CODINT+BA1_CODEMP)))
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Retorna o numero                                      									 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If cTipo == "N"    
		If BG9->BG9_TIPO == "1"   
		    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	 	    //Ё Verifica se os ultimos caracteres sao numericos        									 Ё
	   		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			For nFor := 1 to len(Alltrim(SA1->A1_END))
				If Substr(Alltrim(SA1->A1_END),len(Alltrim(SA1->A1_END))-nFor+1,1) $ "0123456789"
					cAux += Substr(Alltrim(SA1->A1_END),len(Alltrim(SA1->A1_END))-nFor+1,1)  
				Else
					Exit
				EndIf			
			Next  
			If !Empty(cAux)	
				For nFor := 1 to len(cAux)  
					cRet += Substr(cAux,len(cAux)-nFor+1,1)	
				Next
			EndIf
	  	    cRet := Padr(cRet,6)
	  	    
	  	ElseIf BG9->BG9_TIPO == "2" .And. !Empty(BA0->BA0_NUMEND)
	    	cRet := Padr(BA0->BA0_NUMEND,6)
		Endif 
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    	//Ё Padrao para o campo sem numero e S/N                  									 Ё
   		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
		If Empty(cRet)
			cRet := Padr("S/N",6)
		EndIf	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Retorna o endereco                                     									 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
	ElseIf cTipo == "E"    
		If BG9->BG9_TIPO == "1" 
			For nFor := 1 to len(Alltrim(SA1->A1_END))  
				If !Substr(Alltrim(SA1->A1_END),len(Alltrim(SA1->A1_END))-nFor+1,1) $ "0123456789"   
					If nFor <> 1 
						lAjust := .T.
					EndIf
					Exit
				EndIf
		    Next  
		    If lAjust
		    	cRet := Alltrim(Substr(Alltrim(SA1->A1_END),1,len(Alltrim(SA1->A1_END))-nFor)) 
		    	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			    //Ё Remove virgula                                       									 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
				If Substr(Alltrim(cRet),len(Alltrim(cRet)),1) == "," 
					cRet := Substr(cRet,1,len(cRet)-1)
				EndIf  
				cRet := Padr(cRet,40)
		    EndIf   
		   	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		    //Ё Se nao ajustou utiliza todo conteudo do campo         									 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
		    If Empty(cRet) 
		    	cRet := SUBSTR((SA1->A1_END+SPACE(40)),1,40)
		    EndIf    
		    
		ElseIf BG9->BG9_TIPO == "2"  
			cRet := SUBSTR((BA0->BA0_END+SPACE(40)),1,40)
		Endif   

	EndIf
EndIf   
		
Return(cRet)  

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁretCodEst ╨Autor  Ё Microsiga          ╨ Data Ё  21/09/15   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Retorna codigo IBGE do Estado         				  	  ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/                  
Static Function retCodEst(cEst)
Local cRet := "00"

Do Case
	Case cEst == "RO"
		cRet := "11"
	Case cEst == "AC"
		cRet := "12"
	Case cEst == "AM"
		cRet := "13"
	Case cEst == "RR"
		cRet := "14"
	Case cEst == "PA"
		cRet := "15"
	Case cEst == "AP"
		cRet := "16"
	Case cEst == "TO"
		cRet := "17"
	Case cEst == "MA"
		cRet := "21"
	Case cEst == "PI"
		cRet := "22"
	Case cEst == "CE"
		cRet := "23"
	Case cEst == "RN"
		cRet := "24"
	Case cEst == "PB"
		cRet := "25"
	Case cEst == "PE"
		cRet := "26"
	Case cEst == "AL"
		cRet := "27"   
	Case cEst == "SE"
		cRet := "28"
	Case cEst == "BA"
		cRet := "29"	
	Case cEst == "MG"
		cRet := "31"
	Case cEst == "ES"
		cRet := "32"
	Case cEst == "RJ"
		cRet := "33"
	Case cEst == "SP"
		cRet := "35"
	Case cEst == "PR"
		cRet := "41"
	Case cEst == "SC"
		cRet := "42"
	Case cEst == "RS"
		cRet := "43"
	Case cEst == "MS"
		cRet := "50"
	Case cEst == "MT"
		cRet := "51"
	Case cEst == "GO"
		cRet := "52"
	Case cEst == "DF"
		cRet := "53"
EndCase                              

Return cRet
