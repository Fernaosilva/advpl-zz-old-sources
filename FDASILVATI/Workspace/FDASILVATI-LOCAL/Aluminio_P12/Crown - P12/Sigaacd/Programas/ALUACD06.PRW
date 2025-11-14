#include "apvt100.ch"
                                              
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ALUACD06     ³ Autor ³ Alex Borges       ³ Data ³ 16/11/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Requisição de Tampa Básica. Projeto A028/16                ³±±
±±³          ³ Chamado 355527.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ALUACD06        

Local cMenTop        := "REQ. TAMPA BASICA"

Private aEtiqueta    := {}
Private aEstrutura   := {}
Private cTurno       := ""
Private cLinha       := ""
Private lMsErroAuto  := .f.

While .t.
	cEti         := space(TamSX3("CB0_CODETI")[1])
	cTurno       := Space(TamSX3("CB0_CTURNO")[1])
    cLinha       := Space(TamSX3("CB0_CLINHA")[1])
	
	VTCLEAR
	@ 0,0 VTSAY cMenTop 
	@ 2,0 VTSAY 'Turno:' VTGET cTurno pict "@!" VALID ACD06VldTu()  
	@ 3,0 VTSAY 'Linha:' VTGET cLinha pict "@!" VALID EXISTCPO("PBH",cLinha) 
	@ 4,0 VTSAY 'Etiqueta:' VTGET cEti pict "@!" VALID ACD06VldEt(@cEti)
	VTREAD
	
	If VTLASTKEY()==27
		Exit
	EndIF
	If ! VTYesNo('Confirma a requisição da etiqueta '+Alltrim(cEti)+'?','Atencao',.t.)
		Loop
	EndIf
	
	VTMSG("Aguarde...",1)
	
	Begin Transaction
	
		If !GeraReq()
			DisarmTransaction()
			Break
		EndIf
	
	End Transaction
	
	dbCommitAll()
	
End

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACD06VldEt ³ Autor ³ Alex Borges      ³ Data ³ 16/11/2016  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao para Efetuar Validacao da Etiqueta                  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACD06VldEt(cEti)

aEtiqueta  := CBRetEti(cEti,"01") 
aEstrutura := {}

If empty(cEti)
	Return .F.
EndIF

If Empty(aEtiqueta)
	VTBEEP(2)
	VTALERT("Etiqueta invalida.","AVISO",.T.,4000)
	VtKeyboard(Chr(20))  // zera o get
	Return .f.
EndIf

dbSelectArea("CB0")
If DbSeek(xFilial("CB0")+cEti)
	
	If 	CB0->CB0_SERIES = "REQ"
		VTBEEP(2)
		VTALERT("Etiqueta ja foi Requisitada!" ) 
		VtKeyboard(Chr(20))  // zera o get
		Return .F.	
	EndIf
	
	If !Empty(CB0->CB0_NFSAI)
		VTBEEP(2)
		VTALERT("Etiqueta ja foi faturada!" ) 
		VtKeyboard(Chr(20))  // zera o get
		Return .F.	
	EndIf
	
	If Empty(CB0->CB0_LOCALI)
		VTBEEP(2)
		VTALERT("Etiqueta nao esta endereçada!" ) 
		VtKeyboard(Chr(20))  // zera o get
		Return .F.	
	EndIf
	
	If CB0->CB0_LOCAL <> "01"
		VTBEEP(2)
		VTALERT("Etiqueta nao esta no armazem 01 !" ) 
		VtKeyboard(Chr(20))  // zera o get
		Return .F.	
	EndIf
		
	//Verifica se o produto possui saldo em estoque
	Dbselectarea("SB2")
	Dbsetorder(1)
	If Dbseek(xfilial("SB2")+CB0->CB0_CODPRO+"01") 
		//Verifica se possui saldo disponivel para realizar a baixa.
		If SB2->B2_QATU < CB0->CB0_QTDE
			VTBEEP(2)
			VTALERT("Não há saldo em estoque disponivel para realizar a requisição." )
			VtKeyboard(Chr(20))  // zera o get
			Return .F.	
		EndIf
	EndIf
	
	IF SELECT("TRBSG1") > 0 
		TRBSG1->(dbclosearea())
	Endif
	
	_cQuery  := " SELECT G1_A_PRD1,G1_COMP,G1_QUANT,B1_GRUPO "
	_cQuery  += "   FROM "+ RetSqlName("SG1")+"  G1, "
	_cQuery  += "        "+ RetSqlName("SB1")+" B1 "
	_cQuery  += "  WHERE G1_FILIAL    = B1_FILIAL " 
	_cQuery  += "    AND G1_COMP      = B1_COD "
	_cQuery  += "    AND G1_FILIAL    = '"+ xFilial("SG1") +"' "
	_cQuery  += "    AND G1_COD       = '"+CB0->CB0_CODPRO+"' "
	_cQuery  += "    AND G1.D_E_L_E_T_ <> '*' "
	_cQuery  += "    AND B1.D_E_L_E_T_ <> '*' "
	_cQuery  += "  ORDER BY B1_GRUPO, B1_COD "  
	
	_cQuery  := ChangeQuery(_cQuery)
	
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBSG1", .F., .F. )
	
	cTipo := ""
	lPossuiAL := .F.
	DbSelectArea("TRBSG1")
	While TRBSG1->(!Eof())
		If Empty(TRBSG1->G1_A_PRD1)
			VTBEEP(2)
			VTALERT("O cod. 'Prod em Proc' do componente '"+Alltrim(TRBSG1->G1_COMP)+"' na estrutura do produto "+Alltrim(CB0->CB0_CODPRO)+" nao esta em preenchido." )
			VtKeyboard(Chr(20))  // zera o get
			Return .F.
		EndIf
		
		cTipo := ""
		If Substr(TRBSG1->B1_GRUPO,1,2) $ GETMV("CE_GRPALU")
			cTipo := "A" //A-Aluminio
			lPossuiAL := .T.
		Else
	   		cTipo := "O" //O-Outros		
		EndIf
		
		If Len(aEstrutura) > 0
			If cTipo = "A"
				For i:= i To Len(aEstrutura) 
					If aEstrutura[i][1] = "A"
						VTBEEP(2)
						VTALERT("A estrutura do produto "+Alltrim(CB0->CB0_CODPRO)+" possui mais de 1 item do tipo ALUMINIO." )
						VtKeyboard(Chr(20))  // zera o get
						Return .F.		
					EndIf
				Next
			EndIf
		EndIf
		
		aadd(aEstrutura,{cTipo,TRBSG1->G1_COMP,TRBSG1->G1_A_PRD1, TRBSG1->G1_QUANT}) 
		
		TRBSG1->(dbSkip())   	
	EndDo
	//Verifica se tem o Aluminio na estrutura do produto
	If !lPossuiAL
		VTBEEP(2)
		VTALERT("A estrutura do produto "+Alltrim(CB0->CB0_CODPRO)+" NAO possui o item do tipo ALUMINIO." )
		VtKeyboard(Chr(20))  // zera o get
		Return .F.
	EndIf	
Else
	VTBEEP(2)
	VTALERT("Etiqueta Inexistente na tabela CB0!") 
	VtKeyboard(Chr(20))  // zera o get
	Return .F.
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ACD06VldTu ³ Autor ³ Alex Borges      ³ Data ³ 18/11/2016    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao para Efetuar Validacao do turno                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACD06VldTu()

Local _lRet := .T.
Local _cTpTurno := Alltrim(GetNewPar("MV_TURNOTP","A"))

If _cTpTurno == "A"
	If !cTurno $ "ABCD"
		_lRet := .F.
		If IsTelNet()
			VTBEEP(3)
			VTALERT("Turno Invalido","AVISO",.T.,3500)
		Else
			MsgAlert("Turno Inválido. Informe Turno A, B, C ou D!")
		EndIf
	EndIf
Else
	If !cTurno $ "123"
		_lRet := .F.
		If IsTelNet()
			VTBEEP(3)
			VTALERT("Turno Invalido","AVISO",.T.,3500)
		Else
			MsgAlert("Turno Inválido. Informe Turno 1, 2, ou 3!")
		EndIf		
	EndIf
EndIf

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ GeraReq ³ Autor ³ Alex Borges           ³ Data ³ 16/11/2016   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera requisição da Tampa Basica                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³Chamado³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³       ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GeraReq()

nQtdTotal   := 0
aMATA250    := {}
lMSErroAuto := .F.

Begin Transaction
//Soma as quantidades dos componentes
If Len(aEstrutura) > 0
	For i:= 1 To Len(aEstrutura) 
		nQtdTotal += aEstrutura[i][4] 
	Next
EndIf

//Processa cada Componente da estrutura
If nQtdTotal > 0
	
	For x:= 1 To Len(aEstrutura) 
		//Garantia de que é aluminio
		If aEstrutura[x][1] <> "A"
			Loop		
		EndIf
		VTCLEAR
		VTMSG("Gerando OP...",1)
		
		cNumOP    := GetSX8Num("SC2","C2_NUM")
	    nQtdAlum  := nQtdTotal * CB0->CB0_QTDE 
	    
	    cMovAlum  := GETMV("CE_MVPRDTP")
	    If Empty(cMovAlum)
	     	VTBEEP(2)
			VTALERT("Problema no parametro CE_MVPRDTP" ) 
			VtKeyboard(Chr(20))  // zera o get
			Return .F.	
	    EndIf
	    
	    cMovCmp   := GETMV("CE_MVPRDCP")  
	    If Empty(cMovCmp)
	     	VTBEEP(2)
			VTALERT("Problema no parametro CE_MVPRDCP" ) 
			VtKeyboard(Chr(20))  // zera o get
			Return .F.	
	    EndIf
	    
	    cReqMv   := GETMV("CE_MVREQTP")
	    If Empty(cReqMv)
	     	VTBEEP(2)
			VTALERT("Problema no parametro CE_MVREQTP" ) 
			VtKeyboard(Chr(20))  // zera o get
			Return .F.	
	    EndIf
	    
		aMata650 := {{"C2_FILIAL"  ,xFilial("SC2")      ,NIL},;
					{"C2_NUM"      ,cNumOP              ,NIL},;	
					{"C2_ITEM"     ,"01"                ,NIL},;
					{"C2_SEQUEN"   ,"001"               ,NIL},;
					{"C2_CLINHA"   ,cLinha              ,NIL},;
					{"C2_CTURNO"   ,cTurno              ,NIL},;
					{"C2_PRODUTO"  ,aEstrutura[x][3]    ,NIL},;
					{"C2_LOCAL"    ,"01"                ,NIL},;			
					{"C2_QUANT"    ,nQtdAlum            ,NIL},;
					{"C2_DATPRI"   ,dDataBase           ,NIL},;
					{"C2_DATPRF"   ,dDataBase           ,NIL},;
					{"C2_EMISSAO"  ,dDataBase           ,NIL},;
					{"C2_CRWTM"    ,cMovAlum            ,NIL}}
		
		msExecAuto({|x,Y| Mata650(x,Y)},aMata650,3)
		
		If lMSErroAuto
			VTBEEP(2)
			VTDispFile(NomeAutoLog(),.t.)
			DisarmTransaction()
			Return .F.	
		Else
			VTCLEAR
			VTMSG("Gerando Apontamento...",1)
			
			cNumOPAlum := SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN 
			
			//Efetua o apontamento de produção
			aMata250 :={{"D3_TM"     ,cMovAlum   		, NIL},;
						{"D3_COD"    ,aEstrutura[x][3]	, NIL},;
						{"D3_OP"     ,cNumOPAlum		, NIL},;
						{"D3_CLINHA" ,cLinha			, NIL},;
						{"D3_CTURNO" ,cTurno			, NIL},;
						{"D3_EMISSAO",dDataBase	        , NIL},;
						{"D3_QUANT"  ,nQtdAlum      	, NIL}}
						
			MSExecAuto({|x|MATA250(x)},aMata250)
						
			If lMsErroAuto		
				VTBEEP(2)
				VTDispFile(NomeAutoLog(),.t.)
				DisarmTransaction()
				Return .F.				
			Else
				If Len(aEstrutura) >= x+1
					//Para cada componente restante da estrutura gera OP e Produção para os "Produtos em Processo"
					For y := x+1 To Len(aEstrutura) 
						//Garantia de que os proximos nao sao aluminio
						If aEstrutura[Y][1] = "A"
							VTBEEP(2)
							VTAlert("Problema na estrutura do produto possui mais de um componente ALUMINIO")
							DisarmTransaction()
							Return .F.			
						EndIf
						VTCLEAR
						VTMSG("Gerando OP...",1)
						
						cNumOP   := GetSX8Num("SC2","C2_NUM")
					    nQtdComp := aEstrutura[y][4] * CB0->CB0_QTDE
					    
						aMata650 :={{"C2_FILIAL"  ,xFilial("SC2")   ,NIL},;
									{"C2_NUM"      ,cNumOP           ,NIL},;	
									{"C2_ITEM"     ,"01"             ,NIL},;
									{"C2_SEQUEN"   ,"001"            ,NIL},;
									{"C2_CLINHA"   ,cLinha           ,NIL},;
									{"C2_CTURNO"   ,cTurno           ,NIL},;
									{"C2_PRODUTO"  ,aEstrutura[y][3] ,NIL},;
									{"C2_LOCAL"    ,"01"             ,NIL},;			
									{"C2_QUANT"    ,nQtdComp         ,NIL},;
									{"C2_DATPRI"   ,dDataBase        ,NIL},;
									{"C2_DATPRF"   ,dDataBase        ,NIL},;
									{"C2_EMISSAO"  ,dDataBase        ,NIL},;
									{"C2_CRWTM"    ,cMovCmp          ,NIL}}
						
						msExecAuto({|x,Y| Mata650(x,Y)},aMata650,3)
						
						If lMSErroAuto
							VTBEEP(2)
							VTDispFile(NomeAutoLog(),.t.)
							DisarmTransaction()
							Return .F.	
						Else
							VTCLEAR
							VTMSG("Gerando Apontamento...",1)
							
							cNumOPComp := SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN 
							
							//Efetua o apontamento de produção
							aMata250 :={{"D3_TM"     ,cMovCmp        	, NIL},;
										{"D3_COD"    ,aEstrutura[y][3]	, NIL},;
										{"D3_OP"     ,cNumOPComp		, NIL},;
										{"D3_CLINHA" ,cLinha			, NIL},;
										{"D3_CTURNO" ,cTurno			, NIL},;
										{"D3_EMISSAO",dDataBase	        , NIL},;
										{"D3_QUANT"  ,nQtdComp      	, NIL}}
										
							MSExecAuto({|x|MATA250(x)},aMata250)
										
							If lMsErroAuto		
								VTBEEP(2)
								VTDispFile(NomeAutoLog(),.t.)
								DisarmTransaction()
								Return .F.				
							Else
								
							VTMSG("Gerando Requisição...",1)
								
								//Efetua requisição do aluminio(Produto em Processo)
								_aMata240:= {{"D3_TM"     ,cReqMv               ,nil},;
								             {"D3_COD"    ,aEstrutura[x][3]     ,nil},;
								             {"D3_QUANT"  ,nQtdComp             ,nil},;
								             {"D3_EMISSAO",dDataBase		    ,nil}}
								        
								lMSErroAuto := .F.
								lMSHelpAuto := .T.
								
								MSEXECAUTO({|x|MATA240(x)},_aMata240)
								
								If lMsErroAuto
	                            	VTBEEP(2)
									VTDispFile(NomeAutoLog(),.t.)
									DisarmTransaction()
									Return .F.	
								Else
									//Atualiza o código da OP da requisição
									aArea := GetArea()
									If Reclock("SD3",.F.) 
										D3_OP := cNumOPComp 
										MsUnlock()
									EndIf
									RestArea(aArea)
																	
									//Efetua a requisição do produto Tampa Basica
									_aMata:= {{"D3_TM"     ,cReqMv              ,nil},;
									          {"D3_COD"    ,CB0->CB0_CODPRO     ,nil},;
									          {"D3_QUANT"  ,CB0->CB0_QTDE       ,nil},;
									          {"D3_LOCAL"  ,CB0->CB0_LOCAL      ,nil},;
									          {"D3_LOCALIZ",CB0->CB0_LOCALI     ,nil},;
									          {"D3_ORIGEM" ,CB0->CB0_NUMSEQ     ,nil},;
									          {"D3_ETIQ"   ,CB0->CB0_CODETI     ,nil},;
									          {"D3_EMISSAO",dDataBase		    ,nil}}
									        
									lMSErroAuto := .F.
									lMSHelpAuto := .T.
									
									MSEXECAUTO({|x|MATA240(x)},_aMata)
									
									If lMsErroAuto
										VTBEEP(2)
										VTDispFile(NomeAutoLog(),.t.)
										DisarmTransaction()
										Return .F.	
									Else
										//Atualiza o código da OP da requisição
										aArea := GetArea()
										If Reclock("SD3",.F.) 
											D3_OP := cNumOPAlum 
											MsUnlock()
										EndIf
										RestArea(aArea)
										
									    CB0->(Reclock("CB0",.F.))
										CB0->CB0_NFSAI  := SD3->D3_DOC
										CB0->CB0_SERIES := "REQ"
										CB0->(msUnlock()) 
										VTCLEAR
										VTALERT("Requisicao Concluída!","AVISO",.T.,2500)
									EndIf	
								EndIf
							EndIf	
						EndIf
					Next
				Else
					//Efetua a requisição do produto Tampa Basica
					_aMata:= {{"D3_TM"     ,cReqMv              ,nil},;
					          {"D3_COD"    ,CB0->CB0_CODPRO     ,nil},;
					          {"D3_QUANT"  ,CB0->CB0_QTDE       ,nil},;
					          {"D3_LOCAL"  ,CB0->CB0_LOCAL      ,nil},;
					          {"D3_LOCALIZ",CB0->CB0_LOCALI     ,nil},;
					          {"D3_ORIGEM" ,CB0->CB0_NUMSEQ     ,nil},;
					          {"D3_ETIQ"   ,CB0->CB0_CODETI     ,nil},;
					          {"D3_EMISSAO",dDataBase		    ,nil}}
					        
					lMSErroAuto := .F.
					lMSHelpAuto := .T.
					
					MSEXECAUTO({|x|MATA240(x)},_aMata)
					
					If lMsErroAuto
						VTBEEP(2)
						VTDispFile(NomeAutoLog(),.t.)
						DisarmTransaction()
						Return .F.	
					Else
						//Atualiza o código da OP da requisição
						aArea := GetArea()
						If Reclock("SD3",.F.) 
							D3_OP := cNumOPAlum 
							MsUnlock()
						EndIf
						RestArea(aArea)
						
					    CB0->(Reclock("CB0",.F.))
						CB0->CB0_NFSAI  := SD3->D3_DOC
						CB0->CB0_SERIES := "REQ"
						CB0->(msUnlock()) 
						VTCLEAR
						VTALERT("Requisicao Concluída!","AVISO",.T.,2500)
					EndIf
				EndIf
			EndIf
		EndIf		 
	Next	
EndIf	

End Transaction
       
Return .T.