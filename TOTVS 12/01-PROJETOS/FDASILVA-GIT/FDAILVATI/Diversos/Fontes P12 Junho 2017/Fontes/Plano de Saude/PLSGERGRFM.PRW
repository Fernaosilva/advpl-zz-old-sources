#Include 'Protheus.ch'
//-------------------------------------------------------------------
/*/{Protheus.doc} PLSINCGFAM
Função genérica para gerar o grupo familiar
@author Karine Riquena Limp
@since 04/12/2015
@version P12
/*/
//-------------------------------------------------------------------
Function PLSINCGFAM(aDados, nRecnoBa1, cCodFam)
//Formato do adados
//[X][Y]
//[X]			= Posição	
//[X][Y][1]	= Campo 
//[X][Y][2]	= Valor 
local cTipReg := ""
local cCodInt := PLSINTPAD()
local nI := 0
local nJ := 0
local nY := 0
local cMsg := ""
local nPosTit    := 0
local nPosCodEmp := 0
local nPosConemp := 0
local nPosVerCon := 0
local nPosSubCon := 0
local nPosVersub := 0 
local nPosCodPla := 0 
local nPosVersao := 0 
local nPosGraupa := 0
local nPosTipusu := 0
local cMatTit := ""
local lRec := .T.
local lRet := .T.
local aArea 
local aRet := {}
local aMatrics := {} //armazena a matricula dos beneficiarios incluidos
default cCodFam := ""
default nRecnoBa1 := 0
private lJuridico := .F.

lRec := nRecnoBa1 == 0

nJ := 1
while nJ <= len(aDados) .AND. nPosTit == 0
	nPosTit    := aScan(aDados[nJ], { |x| x[1] == "BA1_TIPUSU" .AND. x[2] ==  "T" })
	nJ := iif(nPosTit > 0, nJ , nJ+1) 
endDo

   Begin Transaction 
      
   //SE INCLUI TITULAR
   if(nPosTit > 0 .AND. lRec)
   
   		nPosCodEmp := aScan(aDados[nJ], { |x| x[1] == "BA1_CODEMP" }) 
		nPosConemp := aScan(aDados[nJ], { |x| x[1] == "BA1_CONEMP" }) 
		nPosVerCon := aScan(aDados[nJ], { |x| x[1] == "BA1_VERCON" }) 
		nPosSubCon := aScan(aDados[nJ], { |x| x[1] == "BA1_SUBCON" }) 
		nPosVersub := aScan(aDados[nJ], { |x| x[1] == "BA1_VERSUB" }) 
		nPosCodPla := aScan(aDados[nJ], { |x| x[1] == "BA1_CODPLA" }) 
		nPosVersao := aScan(aDados[nJ], { |x| x[1] == "BA1_VERSAO" })
     
   		if(nPosCodEmp > 0 .and. nPosCodPla > 0)
   		
   			cMatric := PLPROXMAT(cCodInt,aDados[nJ][nPosCodEmp][2]) 
	
   			BA3->(RecLock("BA3",.T.))
   			BA3->BA3_FILIAL := xFilial("BA3")
   			BA3->BA3_CODINT := cCodInt
   			BA3->BA3_CODEMP := aDados[nJ][nPosCodEmp][2]
   			BA3->BA3_CONEMP := iif(nPosConemp > 0, aDados[nJ][nPosConemp][2], "")
   			BA3->BA3_VERCON := iif(nPosVerCon > 0, aDados[nJ][nPosVerCon][2], "")
   			BA3->BA3_SUBCON := iif(nPosSubCon > 0, aDados[nJ][nPosSubCon][2], "")
   			BA3->BA3_VERSUB := iif(nPosVersub > 0, aDados[nJ][nPosVersub][2], "")
   			BA3->BA3_CODPLA := iif(nPosCodPla > 0, aDados[nJ][nPosCodPla][2], "")
   			BA3->BA3_VERSAO := iif(nPosVersao > 0, aDados[nJ][nPosVersao][2], "")
   			BA3->BA3_MATRIC := cMatric
   			BA3->BA3_HORACN := SubStr(Time(),1,5)
   			BA3->BA3_VENCTO := iif(!empty(GetNewPar("MV_DATVENP", 1)), GetNewPar("MV_DATVENP", 1) ,1)
   			BA3->BA3_DATBAS := dDataBase
   			BA3->BA3_DATCIV := dDataBase
   			BA3->BA3_USUOPE := BA3->(RETCODUSR())
   			BA3->BA3_DATCON := ddatabase
   			BA3->BA3_HORCON := SubStr(Time(),1,5)
			
   			BG9->(DbSetOrder(1))
			if(BG9->(MsSeek(xFilial("BG9")+cCodInt+aDados[nJ][nPosCodEmp][2])))
   				BA3->BA3_TIPOUS := BG9->BG9_TIPO
   				//pessoa fisica ou juridica
   				if(BA3->BA3_TIPOUS == "1")
   					aRet := PLFORPAGPF(BA3->BA3_CODPLA, BA3->BA3_VERSAO, , , .T.)
   				else
   					aRet := PLFORPAGPJ(BA3->BA3_CODPLA, BA3->BA3_VERSAO, , , .T., BA3->BA3_CODEMP, BA3->BA3_CONEMP, BA3->BA3_VERCON, BA3->BA3_SUBCON, BA3->BA3_VERSUB)
   				endIf
	
				BA3->BA3_FORPAG := aRet[1]
				BA3->BA3_ROTINA := aRet[2]
				BA3->BA3_FORCTX := aRet[3]
				BA3->BA3_MODPAG := aRet[4]
				BA3->BA3_RATSAI := aRet[5]
			
   			endIf
   			BG9->(dbCloseArea())
   			BA3->(MsUnLock())
   		else 
   			lRet := .F.
   			cMsg := "Para incluir uma familia no sistema é necessário informar o código da empresa, o codigo do plano"
   		endIf
   	else
   	
   		nPosCodEmp := aScan(aDados[1], { |x| x[1] == "BA1_CODEMP" }) 
		nPosConemp := aScan(aDados[1], { |x| x[1] == "BA1_CONEMP" }) 
		nPosVerCon := aScan(aDados[1], { |x| x[1] == "BA1_VERCON" }) 
		nPosSubCon := aScan(aDados[1], { |x| x[1] == "BA1_SUBCON" }) 
		nPosVersub := aScan(aDados[1], { |x| x[1] == "BA1_VERSUB" }) 
		nPosCodPla := aScan(aDados[1], { |x| x[1] == "BA1_CODPLA" }) 
		nPosVersao := aScan(aDados[1], { |x| x[1] == "BA1_VERSAO" })
	
   		//BA3_FILIAL, BA3_CODINT, BA3_CODEMP, BA3_MATRIC, BA3_CONEMP, BA3_VERCON, BA3_SUBCON, BA3_VERSUB, R_E_C_N_O_, D_E_L_E_T_
   		BA3->(dbSetOrder(1))
   		if(BA3->(msSeek(xFilial("BA3")+cCodFam)))
   			cMatric := BA3->BA3_MATRIC
   			BA1->(dbSetOrder(1))
			If BA1->(MsSeek(xFilial("BA1")+cCodInt+aDados[1][nPosCodEmp][2]+cMatric + "T"))
				cMatTit := BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC+BA1->BA1_TIPREG+BA1->BA1_DIGITO
			EndIf
			BA1->(dbCloseArea())
   		else
   			lRet := .F.
   		endIf
   		
   	endIf
   
   //------------------------------------------------------------------------
   // Agora inclui o usuario...                                                
   //------------------------------------------------------------------------
   if lRet
   		//ordeno o array para que o titular seja o primeiro a ser incluido
   		if nPosTit > 0
   			aDados := aSort(aDados, , , { |x, y| x[nPosTit][2] > y[nPosTit][2]})
   		endIf
   		
   		for nI := 1 to len(aDados)
   		    
   		    //campos que não dependem do aDados
   			nPosGraupa := aScan(aDados[nI], { |x| x[1] == "BA1_GRAUPA" }) 
			nPosTipusu := aScan(aDados[nI], { |x| x[1] == "BA1_TIPUSU" })
			nPosCodEmp := aScan(aDados[nI], { |x| x[1] == "BA1_CODEMP" }) 
			nPosDatNas := aScan(aDados[nI], { |x| x[1] == "BA1_DATNAS" })
   		    aArea := GetArea()
   				cTipReg := xLSTipReg(cCodInt, aDados[nI][nPosCodEmp][2], cMatric, aDados[nI][nPosGraupa][2], aDados[nI][nPosTipUsu][2] )
   			RestArea(aArea)
   					
   		    if !lRec
   		    	BA1->(dbGoTo(nRecnoBa1))
   		    endIf
   		       			
   			BA1->(RecLock("BA1",lRec))
			
   			if(lRec) // se RECLOCK true, ou seja se é uma inclusao
   				if(nPosGraupa > 0 .and. nPosTipusu > 0)
   					//codint, codemp, matric, graupa, tipusu   					
   					BA1->BA1_FILIAL := xFilial("BA1")
   					BA1->BA1_CODINT := cCodInt
   					BA1->BA1_MATRIC := cMatric
   					BA1->BA1_IMAGE  := "ENABLE"
   					BA1->BA1_TIPREG := cTipReg[1]
  					BA1->BA1_DIGITO := Modulo11(cCodInt + aDados[nI][nPosCodEmp][2] + cMatric + cTipReg[1])
   					BA1->BA1_DATINC := dDataBase
   					BA1->BA1_DATCAR := dDataBase
   					BA1->BA1_OPEORI := cCodInt
   					BA1->BA1_OPEDES := cCodInt
   					BA1->BA1_OPERES := cCodInt
   					
   					//BA1->BA1_ORIEND := 
   					BA1->BA1_LOJFOR := "01" 
   					BA1->BA1_LOJA   := "01"
   					BA1->BA1_COBNIV := "0"
   					if(BA3->BA3_TIPOUS == "2")
   						lJuridico := .T.
   						BA1->BA1_STAEDI  == "1"
   						if(BQC->(msSeek(xFilial("BQC")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB))))
   							BA1->BA1_INFANS := BQC->BQC_INFANS
   							//preciso colocar no if e no else por causa da BQC em pessoa juridica
   							BA1->BA1_DTVLCR := PL260VLD() 
   						endIf
   					else
   						BA1->BA1_STAEDI := "4"
   						BA1->BA1_INFANS := "1"
   						BA1->BA1_DTVLCR := PL260VLD()
   					endIf
   					BA1->BA1_FXCOB  := 0  					
   					BA1->BA1_INFSIB := "1" 
   					BA1->BA1_USRVIP := "0"
   					BA1->BA1_INFPRE := "0"
   					BA1->BA1_INSALU := "0"
   					BA1->BA1_INTERD := "0"
   					BA1->BA1_MUDFAI := "0"
   					BA1->BA1_10ANOS := "0"
   					BA1->BA1_RECNAS := iif(nPosDatNas > 0 .and. dDataBase - aDados[nI][nPosDatNas][2] <= 28, "1", "0")
   				else
   					cMsg := "Para incluir um beneficiário no sistema é necessário informar o código da empresa, o grau de parentesco e o tipo do usuário!"
   				endIf
   			endIf
   				
   			for nY := 1 to len(aDados[nI])
   				&("BA1->" + aDados[nI][nY][1]) :=  aDados[nI][nY][2]
   			next nY
   				
   			BA1->(MsUnLock())
   			
   			if(lRec)
   				aadd(aMatrics, BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC+BA1->BA1_TIPREG+BA1->BA1_DIGITO)
   				//------------------------------------------------------------------------
   				// Esta funcao analisa a criacao de uma nova vida ou nao...                 
  				//------------------------------------------------------------------------
   				PLSA766ANV()
   				//------------------------------------------------------------------------
   				// Grava no usuario a vida criada ou a ja existente...                      
   				//------------------------------------------------------------------------
   				BA1->(RecLock("BA1",.F.))
   					BA1->BA1_MATVID := BTS->BTS_MATVID
   				BA1->(MsUnLock())
   	   			
   				//como ordenei o array, o titular sera o primeiro a ser inserido
   				if(nI == 1 .AND. nPosTit > 0)
   					cMatTit := BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC+BA1->BA1_TIPREG+BA1->BA1_DIGITO
   				endIf
   			endIf
   			
   		next nI
   		
   	endIf
   
   End Transaction
   
   BA1->(dbCloseArea())
   
Return {lRet, cMatTit, cMsg, aMatrics}