#Include "Plsmger.ch"
#Include "Protheus.ch"
#Include "TopConn.ch"
#Include "Colors.ch"
#Include "Plsm250.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSM250   บAutor  ณMicrosiga           บ Data ณ  02/02/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina implementada p/ aplicar reducao do custo operacional บฑฑ
ฑฑบ          ณ de procedimento medico de acordo com o item 4.2 das instru-บฑฑ
ฑฑบ          ณ coes gerais da CBHPM 5a edicao                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAPLS                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PLSM250()
Local aSays        := {}
Local aButtons     := {}
Local cCadastro    := STR0001 //Reducao do custo de procedimentos
Private cPerg      := "PLSM250   "
Private aRecProc   := {}  
Private aEvePacote := {}
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
//ณ Validacao
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
If !PLSALIASEXI("B65")
	MsgAlert(STR0011 ) //"Nใo ้ possํvel utilizar esta rotina! (Execute o compatibilizador da rotina)" 
	Return                                                  
EndIf
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta texto para janela de processamento                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd(aSays,STR0002)//Aplicacao de reducao de custo nas contas medicas
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta botoes para janela de processamento                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T.)}})
aAdd(aButtons, { 1,.T.,{|| MsAguarde({|| PLSM250Pro(cPerg)}, "", "Processando", .T.),FechaBatch()}}) //Processamento
aAdd(aButtons, { 2,.T.,{|| FechaBatch()}})
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Exibe janela de processamento                                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
FormBatch(cCadastro, aSays, aButtons, , 160)


Return	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSM250ProบAutor  ณMicrosiga           บ Data ณ  02/02/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Processamento da reducao de custo dos procedimentos pagos  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAPLS                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PLSM250Pro(cPerg, lMudFas, cOrigem, aInfRed, lExbMsg)
Local cRdaDe   	:= ""
Local cRdaAte  	:= ""
Local cDtPrDe  	:= ""
Local cDtPrAte 	:= ""
Local cCodGrp  	:= ""
Local cCodInt  	:= ""
Local cMatric  	:= ""
Local cRda	   	:= ""
Local cData	   	:= ""
Local aRetGrp  := {} // Grupo redutor e itens
Local aAtuGrp  := {} // BD7s com seus percentuais a serem atualizados
Local nRetGrp  := 0
Local cProPrin 	:= "" // Codigo do procedimento principal
Local cPrPriBk 	:= "" // Codigo do procedimento principal anterior
Local aPerPrin := {} // Array com a alteracao do percentual principal
Local nNumGrp  := 0  // Numero de grupos de redu็ใo cadastrados
Local cGrupMF	:= ""
Default lMudFas	:= .F.	 //Quando aplicado via mudan็a de fase
Default lExbMsg	:= .F.

Pergunte(cPerg,.F.)  

cRdaDe	:= mv_par01
cRdaAte	:= mv_par02
cDtPrDe	:= Iif( Valtype(mv_par03) == 'D',DtoS(mv_par03),mv_par03)
cDtPrAte := Iif( Valtype(mv_par04) == 'D',DtoS(mv_par04),mv_par04)
cCodGrp	:= IF (!Empty(MV_PAR05), MV_PAR05, "") 
cCodInt	:= PlsIntPad()
aRetGrp 	:= IIF(!lMudFas, GrupRedut(cCodGrp,cCodInt,cDtPrDe,cDtPrAte,lMudFas), {})//Carrego os procedimentos do grupo redutor

If !lMudFas .AND. !aRetGrp[1] // Se nao tenho nenhum procedimento no grupo ja abandono o processamento
	MsgInfo(STR0003)
	Return .F.
EndIf

If !lMudFas
	If !CargaBD7(cRdaDe,cRdaAte,cDtPrDe,cDtPrAte) // Sera criado TRBBD7->
		MsgInfo(STR0004) //"Nenhuma movimenta็ใo encontrada para ser processada."
		Return .F.
	EndIf
	aRetGrp := GrupRedut(cCodGrp,cCodInt,cDtPrDe,cDtPrAte,lMudFas,PlsMntGRed())
ELSE

	IF !PlsBD7Red(cOrigem, aInfRed[1,1], aInfRed[2,1], aInfRed[3,1], aInfRed[4,1], aInfRed[5,1], aInfRed[6,1], aInfRed[7,1], aInfRed[8,1])	//RDA - Cod Operadora - Cod. Emrpesa - Matricula - TipReg - Data
		Return .F.
	ENDIF
	aRetGrp := GrupRedut('',cCodInt,"",cDtPrAte,lMudFas,PlsMntGRed())
EndIf
	 

For nNumGrp := 2 To Len(aRetGrp)

	cPrPriBk := ""
	cProPrin := ""
	cGrupo   := ""
	
	For nRetGrp := 7 To Len(aRetGrp[nNumGrp]) // percorro todos os procedimentos encontrados no grupo redutor
	
		While !TRBBD7->(Eof())
		
 			If !lMudFas
			If !PertGrp(TRBBD7->(BD7_CODPAD+BD7_CODPRO),aRetGrp[nNumGrp]) //Verifica se o procedimento pertence ao grupo
					TRBBD7->(dbSkip())
					Loop
				EndIf
			Else
				IF !(TRBBD7->(B65_CODIGO) == aRetGrp[nNumGrp,4])
					TRBBD7->(dbSkip())
					Loop
				ENDIF
			Endif		

					//EndIf
				//ENDIF
					
			If cMatric <> TRBBD7->(BD7_OPEUSR+BD7_CODEMP+BD7_MATRIC+BD7_TIPREG) .Or.; // Se mudou o usuario ou
				cRda <> TRBBD7->(BD7_CODRDA) .Or. cData <> TRBBD7->BD7_DATPRO ;// mudou a RDA ou Mudou a data do procedimento
				.Or. cGrupo <> aRetGrp[nNumGrp][4]

			   
				IniChvGrp(@cMatric,@cRda,@cData,@cProPrin)
				cGrupo := aRetGrp[nNumGrp][4]
				IIF (cGrupo $ cGrupMF, "", cGrupMF += cGrupo + ",") //Evitar repeti็ใo de um mesmo grupo
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Verifica quando mudar o procedimento principal, se existe BD6_QTDPRO > 1ณ
				//| para criar um divisor do Percentual Principal. Isto porque somente a   	ณ
				//| primeira quantidade tera o percentual principal. Exemplo:				ณ
				//| Proc.Princ.  Perc=[100%:70%] e Qtd=4 --> Perc=(100+70+70+70)/4 = [77,5] ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู  
				If cPrPriBk <> cProPrin 
					cPrPriBk := cProPrin
					aPerPrin := PercPrinc(TRBBD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODPAD+BD7_CODPRO),aRetGrp[nNumGrp])
				 	If aPerPrin[1]
	             		aRetGrp[nNumGrp][5] := .T.
				 		aRetGrp[nNumGrp][6] := aPerPrin[2]
				 	Else
				 		aRetGrp[nNumGrp][5] := .F.	
			 			aRetGrp[nNumGrp][6] := aPerPrin[2]
				 	EndIf
				Else  
	   				aPerPrin := PercPrinc(TRBBD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODPAD+BD7_CODPRO),aRetGrp[nNumGrp])
				 	If aPerPrin[1]
	             		aRetGrp[nNumGrp][5] := .T.
				 		aRetGrp[nNumGrp][6] := aPerPrin[2]
				 	Else
				 		aRetGrp[nNumGrp][5] := .F.	
			 			aRetGrp[nNumGrp][6] := aPerPrin[2]
				 	EndIf		
	            EndIf
			EndIf
	
			/*Se eu encontrar o procedimento e a unidade de medida no grupo, vou aplicar o percentual redutor para este item*/
			If TRBBD7->(BD7_CODPAD+BD7_CODPRO) == aRetGrp[nNumGrp][nRetGrp,1]+aRetGrp[nNumGrp][nRetGrp,2] .And. TRBBD7->(BD7_CODUNM) $ aRetGrp[nNumGrp][nRetGrp,3]
				If cProPrin == TRBBD7->(BD7_CODPAD+BD7_CODPRO)
					If aRetGrp[nNumGrp][5] == .T. .AND. aRetGrp[nNumGrp][6] == aRetGrp[nNumGrp][2] 	// Primeira vez que passa por este procedimento com M้dia
	
						aAdd(aAtuGrp,{.T.,;      	// Evento principal .T. = Sim
										TRBBD7->R_E_C_N_O_,; 	// Recno BD7
										aRetGrp[nNumGrp][2]})   // B66_PERPRI - Percentual a ser aplicado    
							
							aRetGrp[nNumGrp][5] := .F. 		 	// Declaro que jแ calculou M้dia alguma vez
							//aRetGrp[6] := aRetGrp[2]
							
							
					ElseIf aRetGrp[nNumGrp][5] == .F. .AND. aRetGrp[nNumGrp][6] <> aRetGrp[nNumGrp][2] 	// Primeira vez que passa por este procedimento sem M้dia
						aAdd(aAtuGrp,{.T.,;      	// Evento principal .T. = Sim
										TRBBD7->R_E_C_N_O_,; 	// Recno BD7
										aRetGrp[nNumGrp][6]})   // B66_PERPRI - Percentual a ser aplicado*/  
										aRetGrp[nNumGrp][6] := aRetGrp[nNumGrp][2]   // Retorno o  Valor 
					Else
					// Segunda ou mais vezes que passa por este procedimento e jแ teve M้dia
						aAdd(aAtuGrp,{.F.,;      	// Evento principal .T. = Sim
										TRBBD7->R_E_C_N_O_,; 	// Recno BD7
										aRetGrp[nNumGrp][3]})   // B66_PERPRI - Percentual a ser aplicado
					
					EndIf
				Else
					aAdd(aAtuGrp,{.F.,;				// Evento principal .F. = Nao
									TRBBD7->R_E_C_N_O_,;	// Recno BD7
									aRetGrp[nNumGrp][3]}) 	// B66_PERSUB - Percentual a ser aplicado

				EndIf

			EndIf
	
			TRBBD7->(dbSkip())
	
		EndDo
		
		TRBBD7->(dbGoTop()) // Vou percorrer o BD7 de novo para o proximo item do grupo
	
	Next
	
	TRBBD7->(dbGoTop()) // Vou percorrer o BD7 de novo para o proximo item do grupo

Next

TRBBD7->(dbCloseArea())	

If Len(aAtuGrp) > 0

	Pl250Atu(aAtuGrp)
	IF !lMudFas
		cMsg := STR0012 + CHR(13)+CHR(10) +; //"Fator redutor de custo aplicado as movimenta็๕es de acordo com os parโmetros: "
				STR0013  + cRdaDe   + CHR(13)+CHR(10) +; //"Rede Atend. de: "
				STR0014  + cRdaAte  + CHR(13)+CHR(10) +; //"Rede Atend. at้: "
			 	STR0015  + DTOC(STOD(cDtPrDe))  + CHR(13)+CHR(10) +; //"Data movto. de: "
			 	STR0016  + DTOC(STOD(cDtPrAte)) + CHR(13)+CHR(10) +; //"Data movto. at้: "
			 	STR0017  + cCodGrp + CHR(13)+CHR(10) + CHR(13)+CHR(10) +; //"Grupo redutor: "
			 	STR0018 //"Processamento finalizado!"
Else
		cMsg := STR0009 + CRLF //Grupo(s) Redutor(es) aplicado(s) com sucesso!
		cMsg += STR0010 + SUBSTR(cGrupMF, 1, (Len(cGrupMF)-1) ) //"Grupos encontrados: "
	ENDIF
Else
	cMsg := STR0019 //"Nenhuma movimenta็ใo para ser atualizada."
EndIf
		 
If !lMudFas
	MsgInfo(cMsg)
ElseIF (lMudFas .AND. Len(aAtuGrp) > 0 .AND. lExbMsg )
	MsgInfo(cMsg)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGrupRedut บAutor  ณMicrosiga           บ Data ณ  02/07/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao criada para retornar os percentuais e procedimentos  บฑฑ
ฑฑบ          ณdo grupo redutor passado como parametro                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณaRetGrp[1] - .T.  	  - Foi encontrado o grupo redutor    บฑฑ
ฑฑบ          ณaRetGrp[2] - B65_PERPRI - Percentual para o evento principalบฑฑ
ฑฑบ          ณaRetGrp[3] - B65_PERSUB - Percentual p/ eventos subsequentesบฑฑ
ฑฑบ          ณaRetGrp[4] - B65_CODIGO - Codigo do grupo redutor           บฑฑ
ฑฑบ          ณaRetGrp[5] - .T.		  - Grupo redutor principal			  บฑฑ
ฑฑบ          ณaRetGrp[6] - 0 		  - M้dia do grupo redutor principal  บฑฑ
ฑฑบ          ณaRetGrp[7,1] - B66_CODTAB - Tipo de Tabela                  บฑฑ
ฑฑบ          ณaRetGrp[7,2] - B66_CODPSA - Codigo do procedimento          บฑฑ
ฑฑบ          ณaRetGrp[7,3] - B66_LISUNM	- Unidades de medida              บฑฑ
ฑฑบ          ณaRetGrp[7,4] - B65_CODIGO - Codigo do grupo redutor         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAPLS                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GrupRedut(cCodGrp,cCodInt,cDtPrDe,cDtPrAte,lMudFas, aArDad)
//Local aRetGrp := {.F.,0,0,0,.T.,0}
Local aRetGrp := {.F.}
Local cSqlGrp := ""
Local cStmGrp := ""
Local cTabB65 := RetSqlName("B65")
Local cTabB66 := RetSqlName("B66")

Local aGruRed := {.F.,0,0,0,.T.,0}
Local cCodGru := ""
Default aArDad:= {}

cSqlGrp := " SELECT B65_CODIGO, B65_PERPRI, B65_PERSUB, B66_CODTAB, B66_CODPSA, B66_LISUNM"
cSqlGrp += " FROM " + cTabB65 + ", " + cTabB66
cSqlGrp += " WHERE B65_FILIAL = '" + xFilial("B65") + "' AND B66_FILIAL = '" + xFilial("B66") + "'"
cSqlGrp += " AND " + cTabB65 + ".D_E_L_E_T_ <> '*' AND " + cTabB66 + ".D_E_L_E_T_ <> '*'"
cSqlGrp += " AND B65_CODINT = '" + cCodInt + "'"
IF !lMudFas
cSqlGrp += " AND B65_CODIGO = B66_CODIGO AND B65_CODIGO IN ('" + StrTran(cCodGrp,",","','") + "')"
cSqlGrp += " AND ((B66_VIGDE >= '" + cDtPrDe + "' AND B66_VIGATE <= '" + cDtPrAte + "') OR (B66_VIGDE <= '" + cDtPrDe + "' AND B66_VIGATE = ' ')) "
	IF (Len(aArDad) > 0)
		cSqlGrp += " AND  B65_CODIGO IN ("  + aArDad[1] + ") " 
		cSqlGrp += " AND  B66_CODTAB IN ("  + aArDad[2] + ") " 
		cSqlGrp += " AND  B66_CODPSA IN ("  + aArDad[3] + ") " 	
	ENDIF	
ELSE  //Se na mudan็a de fase, verificar quais nใo tem vig๊ncia fechada e que estใo sinalizados para serem usados na MF
	cSqlGrp += " AND B65_CODIGO = B66_CODIGO AND B66_VIGATE = '' "
	cSqlGrp += " AND B65_AUTOMA = '1' "
	cSqlGrp += " AND  B65_CODIGO IN ("  + aArDad[1] + ") " 
	cSqlGrp += " AND  B66_CODTAB IN ("  + aArDad[2] + ") " 
	cSqlGrp += " AND  B66_CODPSA IN ("  + aArDad[3] + ") " 	
ENDIF	
cSqlGrp += " ORDER BY  B65_CODIGO, B66_CODPSA, B65_PERPRI, B65_PERSUB, B66_CODTAB, B66_LISUNM "
cStmGrp := ChangeQuery(cSqlGrp)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cStmGrp),"TRBGRP",.F.,.T.)

cCodGru := TRBGRP->B65_CODIGO

While !TRBGRP->(Eof())

	If !aRetGrp[1]
		aRetGrp[1] := .T.
	EndIf
	
	If !aGruRed[1]
		aGruRed[1] := .T.
		aGruRed[2] := TRBGRP->B65_PERPRI
		aGruRed[3] := TRBGRP->B65_PERSUB
		aGruRed[4] := TRBGRP->B65_CODIGO
		aGruRed[5] := .T.
		aGruRed[6] := TRBGRP->B65_PERPRI
	EndIf	
	
	aAdd(aGruRed,{TRBGRP->B66_CODTAB,TRBGRP->B66_CODPSA,TRBGRP->B66_LISUNM,TRBGRP->B65_CODIGO,.F.,0})

	TRBGRP->(dbSkip())
	
	If TRBGRP->(Eof()) .OR. cCodGru <> TRBGRP->B65_CODIGO
	
		aAdd(aRetGrp,aGruRed)
		If !TRBGRP->(Eof())
			aGruRed := {.F.,0,0,0,.T.,0}
			cCodGru := TRBGRP->B65_CODIGO
		EndIf
	
	EndIf
	
EndDo

TRBGRP->(dbCloseArea())

Return aRetGrp

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |CargaBD7  บAutor  ณMicrosiga           บ Data ณ  02/08/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para carregar todos os BD7 que serao processados paraบฑฑ
ฑฑบ          ณ aplicacao do fator redutor                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAPLS                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CargaBD7(cRdaDe,cRdaAte,cDtPrDe,cDtPrAte, lMudFas, cMatric)

Local cPriGrp := GetNewPar("MV_PLPRGRR","1") // Indica como deve ser escolhido o evento principal: 1=Maior Valor;2=Maior Porte;3=Sequencial dentro da Guia
Local cSqlBD7 := ""
Local cStmBD7 := ""
Local lRet	  := .F.
Local cRetTde	:= ''

If cPriGrp == '1'

	cSqlBD7 := " SELECT " + RetSqlName("BD7") + ".R_E_C_N_O_, BD7_OPEUSR, BD7_CODEMP, BD7_MATRIC, BD7_TIPREG, BD7_CODOPE, BD7_CODUNM, BD7_DATPRO, BD7_CODRDA, BD7_VLRPAG,BD7_CODPAD, "
	cSqlBD7 += " BD7_COEFUT, BD7_CODPEG, BD7_NUMERO, BD7_CODPRO, BD7_CODLDP, BD7_ORIMOV, BD7_SEQUEN, B65_CODIGO"
	cSqlBD7 += " FROM " +  RetSqlName("BD7")
	cSqlBD7 += " INNER JOIN " + RetSqlName("B66")
	cSqlBD7 += " ON BD7_CODPAD = B66_CODTAB AND BD7_CODPRO = B66_CODPSA "
	cSqlBD7 += " INNER JOIN " + RetSqlName("B65")
	cSqlBD7 += " ON B66_CODIGO = B65_CODIGO "
	cSqlBD7 += " WHERE BD7_FILIAL = '" + xFilial("BD7") + "' "
	cSqlBD7 += " AND  " + RetSqlName("BD7") + ".D_E_L_E_T_ <> '*' AND BD7_REDCUS <> '1' AND BD7_VLRPAG > 0 AND  BD7_CODUNM ='UCO' "
	cSqlBD7 += " AND BD7_CODRDA >= '" + cRdaDe + "' AND BD7_CODRDA <= '" + cRdaAte + "' "
	cSqlBD7 += " AND BD7_DATPRO >= '" + cDtPrDe + "' AND BD7_DATPRO <= '" + cDtPrAte + "' "
	cSqlBD7 += " AND BD7_FASE = '3' AND BD7_SITUAC = '1'" // Pronta e Ativa
	cSqlBD7 += " AND BD7_LIBERA <> '1' AND BD7_BLOPAG <> '1'" // Autorizacao e bloqueia pagto = NAO
	cSqlBD7 += " AND B66_FILIAL = '" + xFilial("B66") + "' AND " + RetSqlName("B66") + ".D_E_L_E_T_ = '' "
	cSqlBD7 += " AND B65_FILIAL = '" + xFilial("B65") + "' AND " + RetSqlName("B65") + ".D_E_L_E_T_ = '' "
	//cSqlBD7 += " ORDER BY BD7_OPEUSR, BD7_CODEMP, BD7_MATRIC, BD7_TIPREG, BD7_DATPRO, BD7_CODRDA,BD7_CODPAD,BD7_CODPRO, BD7_VLRPAG DESC, BD7_COEFUT DESC , BD7_SEQUEN "
	cSqlBD7 += " ORDER BY BD7_OPEUSR, BD7_CODEMP, BD7_MATRIC, BD7_TIPREG, BD7_DATPRO, BD7_CODRDA, BD7_VLRPAG DESC "
	
Else

	cSqlBD7 := " SELECT DISTINCT " + RetSqlName("BD7") +".R_E_C_N_O_, BD7_OPEUSR, BD7_CODEMP, BD7_MATRIC, BD7_TIPREG, BD7_CODOPE, BD7_CODUNM, BD7_DATPRO, BD7_CODRDA, BD7_VLRPAG,BD7_CODPAD, " 
	cSqlBD7 += " BD7_COEFUT, BD7_CODPEG, BD7_NUMERO, BD7_CODPRO, BD7_CODLDP, BD7_ORIMOV, BD7_SEQUEN, PORTE, BD7_VLRBPR / BD6_QTDPRO VLRBPR, BD6_VLRAPR, B65_CODIGO "
	cSqlBD7 += " FROM " +  RetSqlName("BD7")
	cSqlBD7 += " INNER JOIN ( "
		cSqlBD7 += " SELECT BD7_CODOPE CODOPE, BD7_CODLDP CODLDP, BD7_CODPEG CODPEG, BD7_NUMERO NUMERO, BD7_SEQUEN SEQUEN, BD7_CODUNM CODUNM, BD7_COEFUT PORTE, BD7_VLRBPR VALOR_CONTRATADO "
		cSqlBD7 += " FROM " + RetSqlName("BD7") + " PPM "
		cSqlBD7 += " WHERE 
			cSqlBD7 += " PPM.D_E_L_E_T_ = ' ' "
			cSqlBD7 += " AND PPM.BD7_FILIAL = '" + xFilial("BD7") + "' "
			cSqlBD7 += " AND PPM.BD7_CODRDA >= '" + cRdaDe + "' AND PPM.BD7_CODRDA <= '" + cRdaAte + "' " 
			cSqlBD7 += " AND PPM.BD7_DATPRO >= '" + cDtPrDe + "' AND PPM.BD7_DATPRO <= '" + cDtPrAte + "' "
			cSqlBD7 += " AND PPM.BD7_FASE = '3' AND PPM.BD7_SITUAC = '1' " // Pronta e Ativa
			cSqlBD7 += " AND PPM.BD7_LIBERA <> '1' AND PPM.BD7_BLOPAG <> '1' " // Autorizacao e bloqueia pagto = NAO
			cSqlBD7 += " AND PPM.BD7_REDCUS <> '1' AND PPM.BD7_VLRPAG > 0 AND BD7_CODUNM = 'PPM' "
	cSqlBD7 += " ) PPM "
	cSqlBD7 += " ON CODOPE = BD7_CODOPE AND CODLDP = BD7_CODLDP AND CODPEG = BD7_CODPEG AND NUMERO = BD7_NUMERO AND SEQUEN = BD7_SEQUEN AND CODUNM = 'PPM' "
		//Inner join
		cSqlBD7+= " INNER JOIN " + RetSqlName("B66")
		cSqlBD7+= " ON BD7_CODPAD = B66_CODTAB AND BD7_CODPRO = B66_CODPSA "
		cSqlBD7+= " INNER JOIN " + RetSqlName("B65")
		cSqlBD7+= " ON B66_CODIGO = B65_CODIGO "
		//Inner Join	
		cSqlBD7 += " INNER JOIN " + RetSqlName("BD6")
		cSqlBD7 += " ON BD6_CODPEG = BD7_CODPEG AND BD6_NUMERO = BD7_NUMERO AND BD6_SEQUEN = BD7_SEQUEN AND BD6_CODLDP = BD7_CODLDP AND BD6_CODOPE = BD7_CODOPE "
		cSqlBD7 += " WHERE "
		cSqlBD7 += " " + RetSqlName("BD7") + ".D_E_L_E_T_ = ' ' "
		cSqlBD7 += " AND BD7_FILIAL = '" + xFilial("BD7") + "' "
		cSqlBD7 += " AND BD7_CODRDA >= '" + cRdaDe + "' AND BD7_CODRDA <= '" + cRdaAte + "' " 
		cSqlBD7 += " AND BD7_DATPRO >= '" + cDtPrDe + "' AND BD7_DATPRO <= '" + cDtPrAte + "' " 
		cSqlBD7 += " AND BD7_FASE = '3' AND BD7_SITUAC = '1' " // Pronta e Ativa
		cSqlBD7 += " AND BD7_LIBERA <> '1' AND BD7_BLOPAG <> '1' " // Autorizacao e bloqueia pagto = NAO
		cSqlBD7 += " AND BD7_REDCUS <> '1' AND BD7_VLRPAG > 0 AND  BD7_CODUNM = 'UCO' "
		cSqlBD7 += " AND B66_FILIAL = '" + xFilial("B66") + "' AND " + RetSqlName("B66") + ".D_E_L_E_T_ = '' "
		cSqlBD7 += " AND B65_FILIAL = '" + xFilial("B65") + "' AND " + RetSqlName("B65") + ".D_E_L_E_T_ = '' "	 
	cSqlBD7 += " ORDER BY BD7_OPEUSR, BD7_CODEMP, BD7_MATRIC, BD7_TIPREG, BD7_DATPRO, BD7_CODRDA, "
	cSqlBD7 += Iif(cPriGrp == '2',"PORTE DESC, VLRBPR DESC, BD6_VLRAPR DESC, BD7_SEQUEN","BD7_SEQUEN")

EndIf

cStmBD7 := ChangeQuery(cSqlBD7)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cStmBD7),"TRBBD7",.F.,.T.)

If TRBBD7->(Eof())
	TRBBD7->(dbCloseArea())
	lRet := .F.
Else
	lRet := .T.
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |IniChvGrp บAutor  ณMicrosiga           บ Data ณ  02/08/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInicializa chave do grupo redutor, mesmo usuario, mesmo RDA บฑฑ
ฑฑบ          ณno mesmo dia                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAPLS                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function IniChvGrp(cMatric,cRda,cData,cProPrin)
cMatric := TRBBD7->(BD7_OPEUSR+BD7_CODEMP+BD7_MATRIC+BD7_TIPREG)
cRda 	:= TRBBD7->BD7_CODRDA
cData 	:= TRBBD7->BD7_DATPRO

If cProPrin != Nil
	cProPrin := TRBBD7->(BD7_CODPAD+BD7_CODPRO)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Pl250Atu บAutor  ณMicrosiga           บ Data ณ  02/08/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLanca uma glosa para o item ( BD7 ) e aplica o fator redutorบฑฑ
ฑฑบ          ณ aAtuGrp[1] - Evento principal?                             บฑฑ
ฑฑบ          ณ aAtuGrp[2] - B66_PERPRI                                    บฑฑ
ฑฑบ          ณ aAtuGrp[3] - B66_PERSUB                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAPLS                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Pl250Atu(aAtuGrp)

Local cMotGlo := GetNewPar("MV_PLGLGRR","001") // Codigo da glosa que sera criada
Local nGrupo := 0
Local nDifVlr := 0
Local nGloCal := 0
Local nNovoVl := 0
Local nGloApl := 0
LOCAL cAliasCab := "" 
Local aArea	:= {}

//Variแveis para tratamento da coparticipa็ใo
Local nBkpBPF := 0
Local nNewBPF := 0
Local nFuturo := 0 //futuro novo total do procedimento
Local nFutCoop := 0
Local nBkpBD6 := 0
Local lAjusta	:= .F.
Local y		:= 0
Local x		:= 0
		
For nGrupo := 1 To Len(aAtuGrp)

	lAjusta := .F.
	// atualizo o BD7 aplicando o fator redutor do grupo
	BD7->(dbGoto(aAtuGrp[nGrupo,2]))

	//posiciono no BD6 para verificar se o prestador ja nao apresentou o valor com reducao	
	dbSelectArea("BD6")
	BD6->(dbSetOrder(1))//BD6_FILIAL + BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_SEQUEN + BD6_CODPAD + BD6_CODPRO
	BD6->(msSeek(xFilial("BD6")+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN+BD7_CODPAD+BD7_CODPRO)))

	nGloCal  := 0
	nNovoVl  := 0
	nGloApl  := 0
	
	// Inicialmente, o valor da Glosa deve ser igual ao valor total calculado pelo sistema para pagamento
	// menos o valor ap๓s o cแlculo referente เ redu็ใo.
	nGloCal := BD7->BD7_VLRBPR - (BD7->BD7_VLRBPR * aAtuGrp[nGrupo,3]/100)
		
	// Caso o valor apresentado/mantido para o evento seja diferente do cแlculado pelo sistema, 
	// deve-se ajustar o valor da Glosa para que o valor pago esteja de acordo com a redu็ใo calculada.
	nNovoVl := BD6->BD6_VLRBPR - nGloCal //BD7->BD7_VLRBPR - nGloCal
//	nVlrRedut	:= (BD7->BD7_VLRBPR * aAtuGrp[nGrupo,3]/100) 	 // Valor ja aplicado a Redu็ใo
	If nNovoVl < BD6->BD6_VLRPAG .AND. abs(nNovoVl - BD6->BD6_VLRPAG) > GetNewPar("MV_PLSDIFA", 0.00)
		If BD6->BD6_VLRAPR < BD6->BD6_VLRBPR //Se o valor apresentado for menor que o valor contratado - ja veio reduzido ou teve um pouco de reducao

			nVlrRedut	:= (BD7->BD7_VLRBPR * aAtuGrp[nGrupo,3]/100) 	 // Valor ja aplicado a Redu็ใo
			if nVlrRedut < BD7->BD7_VLRPAG
				nGloApl := BD7->BD7_VLRPAG -nVlrRedut					 // Retirando a diferen็a do valor pago sem redu็ใo com o valor da redu็ใo para glosar 
			else
				nGloapl := 0
			EndIf

			If nNovoVl > BD6->BD6_VLRPAG - nGloApl						//Para nใo glosar mais do que ficaria o contratado com o custo reduzido
				nGloApl := BD6->BD6_VLRPAG - nNovoVl
			EndIf
		Else//senao fa็o a reducao normal
			nGloApl := BD6->BD6_VLRPAG - nNovoVl //BD6->BD6_VLRMAN - nNovoVl //BD7->BD7_VLRMAN - nNovoVl
		EndIf
//	ElseIf nNovoVl > BD6->BD6_VLRPAG //mesmo resuzindo o valor continua maior que o pago	
//		If BD6->BD6_VLRAPR < BD6->BD6_VLRBPR //Se o valor apresentado for menor que o valor contratado 
//			nVlrRedut	:= (BD7->BD7_VLRBPR * aAtuGrp[nGrupo,3]/100)	 // Valor ja aplicado a Redu็ใo			
//			if BD7->BD7_VLRBPR - nVlrRedut < BD7->BD7_VLRPAG
//				nGloApl	:=	BD7->BD7_VLRPAG -nVlrRedut					 // Retirando a diferen็a do valor pago sem redu็ใo com o valor da redu็ใo para glosar 
//			else
//				nGloapl := 0
//			EndIf		 
//		Else//senao fa็o a reducao normal
//			nGloApl := BD6->BD6_VLRPAG - nNovoVl //BD6->BD6_VLRMAN - nNovoVl //BD7->BD7_VLRMAN - nNovoVl
//		EndIf
	Else
		nGloApl := 0
	EndIf	

	//Esse bloco DEVE ser executado
	BD7->(RecLock("BD7",.F.))

	BD7->BD7_VLRGLO += nGloApl
	BD7->BD7_VLRPAG -= nGloApl
		
	If BD6->BD6_PERCOP > 0
		
		nBkpBPF := BD7->BD7_VLRBPF //Guardamos o valor antigo
		nFuturo := BD6->BD6_VLRPAG - nGloApl //futuro novo total do procedimento
		nNewBPF := BD7->BD7_VLRPAG // * BD6->BD6_PERCOP	/100 //v๊ o novo valor de participa็ใo
		nFutCoop := nFuturo * BD6->BD6_PERCOP / 100 //v๊ quanto ficaria a participa็ใo 
	
		x := BD6->BD6_VLRPF
		y := x - BD7->BD7_VLRTPF + BD7->BD7_VLRTAD //participa็ใo financeira das outras composi็๕es
	
		If EmpTy(BD6->BD6_F_VFRA) //Nใo atingiu a franquia na mudan็a de fase
			BD7->BD7_VLRBPF := BD7->BD7_VLRPAG
		else
			BD7->BD7_VLRBPF := IIF( nFutCoop >= BD6->BD6_F_VFRA, nBkpBPF, nNewBPF)
		EndIf
		//BD7->BD7_VLRBPF := IIF( nFutCoop >= BD7->BD7_COEFPF, nBkpBPF, nNewBPF) //Se a coparticipa็ใo futura ficar maior ou igual ao valor da franquia, mant้m o mesmo valor de coparticipa็ใo desta composi็ใo, se ficar menor, atualiza 
	EndIf

	If BD6->BD6_PERTAD > 0
		BD7->BD7_VLRTAD := (BD6->BD6_PERTAD * BD7->BD7_VLRBPF) / 100
	EndIf
		
	If empTy(BD6->BD6_F_VFRA)
		BD7->BD7_VLRTPF := BD7->BD7_VLRTAD + BD7->BD7_VLRBPF * BD6->BD6_PERCOP /100
	else
		if nFutCoop >= BD6->BD6_F_VFRA
			BD7->BD7_VLRTPF :=BD7->BD7_VLRTAD + BD7->BD7_VLRBPF
		else
			BD7->BD7_VLRTPF := nFutCoop - y
			lAjusta := .T.
		EndIf
		//AjuCopart()
		//IIF( , , )//BD7->BD7_VLRTAD + BD7->BD7_VLRBPF * BD6->BD6_PERCOP	/100) 
	EndIf
		
	if nGloApl > 0
		BD7->BD7_REDCUS := '1'
	EndIf
	
	BD7->(msUnLock())		
	
	If nGloApl > 0 // se houve alguma redu็ใo
	
		// crio a glosa do valor abatido no item
		BDX->(RecLock("BDX",.T.))
			BDX->BDX_FILIAL := xFilial("BDX")
			BDX->BDX_IMGSTA := "BR_AMARELO"
		BDX->BDX_CODOPE := BD7->BD7_CODOPE
		BDX->BDX_CODLDP := BD7->BD7_CODLDP
		BDX->BDX_CODPEG := BD7->BD7_CODPEG
		BDX->BDX_NUMERO := BD7->BD7_NUMERO
			BDX->BDX_NIVEL  := "1"
		BDX->BDX_CODPAD := BD7->BD7_CODPAD
		BDX->BDX_CODPRO := BD7->BD7_CODPRO
		BDX->BDX_DESPRO := BR8->(Posicione("BR8",1,xFilial("BR8")+BD7->(BD7_CODPAD+BD7_CODPRO),"BR8_DESCRI"))
		BDX->BDX_SEQUEN := BD7->BD7_SEQUEN
			BDX->BDX_CODGLO := cMotGlo
			BDX->BDX_GLOSIS := cMotGlo
		BDX->BDX_DESGLO := BCT->(Posicione("BCT",1,xFilial("BCT")+BD7->BD7_CODOPE+cMotGlo,"BCT_DESCRI"))
			BDX->BDX_INFGLO := ""
			BDX->BDX_TIPGLO := "1"
		BDX->BDX_ORIMOV := BD7->BD7_ORIMOV
		BDX->BDX_PERGLO := aAtuGrp[nGrupo,3]
		BDX->BDX_VLRGLO += nGloApl //BD7->BD7_VLRGLO
			BDX->BDX_RESPAL := "PLSM250 - Redu็ใo de custo"
			BDX->BDX_TIPREG := '1' // Principal
		BDX->BDX_VLRPAG := BD7->BD7_VLRPAG
		BDX->BDX_VLRAPR := BD7->BD7_VLRAPR
		BDX->BDX_VLRMAN := BD7->BD7_VLRMAN
		BDX->BDX_VLRBPR := BD7->BD7_VLRBPR
		BDX->BDX_ACAO   := '2' // Reconsiderar
		BDX->BDX_ACAOTX := '2' // Reconsiderar taxa
		If BDX->(FieldPos("BDX_DATPRO")) > 0
				BDX->BDX_DATPRO := BD7->BD7_DATPRO
		EndIf
		BDX->(MsUnLock())
			
	EndIf
	
	//atualizo o BD6 de acordo com o BD7
	BD6->(RecLock("BD6",.F.))
	
	BD6->BD6_VLRPAG -= nGloApl //BD7->BD7_VLRGLO
	BD6->BD6_VLRGLO += nGloApl //BD7->BD7_VLRGLO
	
	If BD6->BD6_PERCOP > 0
		nBKPBPF		  := BD6->BD6_VLRBPF
		BD6->BD6_VLRBPF := IIF( !(EmpTy(BD6->BD6_F_VFRA)) .AND. BD6->BD6_VLRPAG * BD6->BD6_PERCOP /100 >= BD6->BD6_F_VFRA, BD6->BD6_F_VFRA, BD6->BD6_VLRPAG)
		nBkpPF 		  := BD6->BD6_VLRPF
		If(EmpTy(BD6->BD6_F_VFRA)) // NรO TEM FRANQUIA
			BD6->BD6_VLRPF  := x -BD6->BD6_VLRGLO
		Else
			BD6->BD6_VLRPF  := IIF( nFutCoop >= BD6->BD6_F_VFRA, BD6->BD6_VLRPF, y + BD7->BD7_VLRTPF/*(BD6->BD6_PERCOP * BD6->BD6_VLRBPF) / 100 */) //Atualiza somente se a coparticipa็ใo nova for ficar abaixo da franquia
		Endif	
	EndIf
	
	If BD6->BD6_PERTAD > 0
		BD6->BD6_VLRTAD := (BD6->BD6_PERTAD * BD6->BD6_VLRPAG) / 100 // A TAXA E SOBRE O VALOR A SER PAGO E NAO O VALOR APRESENTADO
	EndIf
	BD6->BD6_VLRTPF := BD6->BD6_VLRTAD + BD6->BD6_VLRPF
	BD6->(msUnLock())
		
	cAliasCab := PlRetAlias(BD6->BD6_CODOPE, BD6->BD6_TIPGUI)	// Atualizo o cabecalho  
		
	aArea := &(cAliasCab+"->(GetArea())")
	IF !EMPTY(cAliasCab)  
		&(cAliasCab+"->(dbSetOrder(1))")
		&(cAliasCab+'->(dbSeek(xFilial() + BD6->(BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO)))')
		&(cAliasCab+'->(RecLock("'+cAliasCab+'", .F.))')
			//&(cAliasCab+'->'+cAliasCab+'_VLRBPR') -= nGloCal	removendo o abatimento da glsoa para este campo. Aqui fica o valor cheio.
			//&(cAliasCab+'->'+cAliasCab+'_VLRMAN') -= nGloApl //BD7->BD7_VLRGLO removendo o abatimento da glsoa para este campo. Aqui fica o valor cheio.
			&(cAliasCab+'->'+cAliasCab+'_VLRPAG') -= nGloApl //BD7->BD7_VLRGLO
			&(cAliasCab+'->'+cAliasCab+'_VLRGLO') += nGloApl //BD7->BD7_VLRGLO
			IF (BD6->BD6_PERCOP > 0) //Atualizo se tem coparticipa็ใo
				&(cAliasCab+'->'+cAliasCab+'_VLRTPF') -= nBKPPF - BD6->BD6_VLRPF //atualizando a participa็ใo financeira tamb้m
				&(cAliasCab+'->'+cAliasCab+'_VLRPF' ) -= nBKPPF - BD6->BD6_VLRPF
				&(cAliasCab+'->'+cAliasCab+'_VLRBPF') -= nBKPBPF - BD6->BD6_VLRBPF
			EndIf
		&(cAliasCab+'->(msUnLock())')
	ENDIF
	RestArea(aArea)
			
	if lajusta
		AjuCopart()
	EndIf
Next

Return
	


//-------------------------------------------------------------------
/*/{Protheus.doc} PLSGrpRed
F3 da listagem dos grupos redutores
@author Microsiga
@since 10/02/2011
@version P12
/*/
//------------------------------------------------------------------- 
Function PLSGrpRed(cDado,lTela)
Local cTitulo := STR0005
Local cSQL	  := ""
Local cStm	  := ""
Local nInd	  := 0
Local nPos	  := 0
Local nQtd	  := 0
Local bChk	  := {|| nQtd := PlsCntLst(aLista) }
Local aLista  := {}
Local aGrupos := {}
Local nOpca   := 0
Local bOK     := { || nOpca := K_OK, oDlg:End() }
Local bCancel := { || oDlg:End() }
Local oDlg
Local oGrupo
Local lRet := .F.
Default lTela 	:= .T.

//coloca virgula no comeco (caso tenha inicializador padrao)
cDado := AllTrim(cDado)
If Subs(cDado,Len(cDado),1) != "," .And. cDado != ""
	cDado += ","
EndIf

cSql := " SELECT B65_CODIGO,B65_DESCRI "
cSql += "   FROM "+ RetSQLName("B65")
cSql += "  WHERE B65_FILIAL = '" + xFilial("B65") + "' "
cSql += "  	 AND D_E_L_E_T_ <> '*' ORDER BY B65_CODIGO"

cStm := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cStm),"TRB",.F.,.T.)

While !TRB->( Eof() )
	aAdd( aGrupos , { TRB->B65_CODIGO,TRB->B65_DESCRI } )
	TRB->( DbSkip() )
EndDo
TRB->( DbCloseArea() )

For nInd := 1 To Len(aGrupos)
	aAdd( aLista , { aGrupos[nInd,1],aGrupos[nInd,2],If(aGrupos[nInd,1] $ cDado,.T.,.F.) } )
Next

If lTela
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM ndLinIni,ndColIni TO ndLinFin,ndColFin OF GetWndDefault()	//"Grupos Reduores"
	@ 020,012 SAY oSay PROMPT STR0006 SIZE 300,010 OF oDlg PIXEL COLOR CLR_HBLUE //"Selecione o(s) grupo(s) que deseja processar"
	
	oGrupo := TcBrowse():New( 035, 012, 330, 150,,,, oDlg,,,,,,,,,,,, .F.,, .T.,, .F., )
	oGrupo:AddColumn(TcColumn():New(" "		,{ || IF(aLista[oGrupo:nAt,3],LoadBitmap( GetResources(), "LBOK" ),LoadBitmap( GetResources(), "LBNO" )) },"@c",nil,nil,nil,015,.T.,.T.,nil,nil,nil,.T.,nil))
	oGrupo:AddColumn(TcColumn():New(STR0007	,{ || OemToAnsi(aLista[oGrupo:nAt,1]) },"@!",nil,nil,nil,020,.F.,.F.,nil,nil,nil,.F.,nil)) //"Codigo"
	oGrupo:AddColumn(TcColumn():New(STR0008	,{ || OemToAnsi(aLista[oGrupo:nAt,2]) },"@C",nil,nil,nil,200,.F.,.F.,nil,nil,nil,.F.,nil))	//Descricao"
	oGrupo:SetArray(aLista)
	oGrupo:bLDblClick := { || Eval(bChk) , Iif( nQtd<=20 .Or. aLista[oGrupo:nAt,3] , aLista[oGrupo:nAt,3] := IF(aLista[oGrupo:nAt,3],.F.,.T.) , .F. ) }
	
	ACTIVATE MSDIALOG oDlg ON INIT EnChoiceBar( oDlg,bOK,bCancel,.F.,{} )
Else
	nOpca := K_OK
EndIf

lRet := !empty(cDado)

If nOpca == K_OK
	cDado := ""
	For nInd := 1 To Len(aLista)
		If aLista[nInd,3]
			cDado += aLista[nInd,1]+","
		EndIf
	Next
EndIf

If Subs(cDado,Len(cDado),1) == ","
	cDado := Subs(cDado,1,Len(cDado)-1)
EndIf
MV_PAR05 := Alltrim(cDado) 

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณ PlVlGrRd   ณ Autor ณMicrosiga          ณ Data ณ 20/10/2011 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Valida o cadastro de procedimento no grupo redutor         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ SIGAPLS                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function PlVlGrRd()

If !PlsCkInd("B662",STR0020 + Chr(10) + STR0021,"SIGAPLS")  //"Rotina desatualizada. อndice B662 nใo encontrado." - "Execute o compatibilizador UPDPLS0F."
	Return .F.
EndIf

B66->(dbSetOrder(2))
If B66->(dbSeek(xFilial("B66")+M->B66_CODTAB+M->B66_CODPSA))
	MsgInfo(STR0022 + B66->B66_CODIGO) //"Procedimento jแ cadastrado no grupo redutor "
	Return .F.
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณ PertGrp    ณ Autor ณMicrosiga          ณ Data ณ 09/08/2012 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Verifica se o procedimento posicionado pertence ao grupo   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function PertGrp(cProc,aGrp)
Local lRet := .F.
Local nFor := 0

For nFor := 7 To Len(aGrp)
	If cProc == aGrp[nFor,1]+aGrp[nFor,2]
		lRet := .T.
		Exit
	EndIf
Next nFor

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} PercPrinc
Ajusta o Percentual Principal quando a quantidade do procedimento na tabela BD6 for maior que 1. 
@author Microsiga
@since 09/08/2012
@version P12
/*/
//-------------------------------------------------------------------
Static Function PercPrinc(cChave,aRetGrp)
Local aRet 		:= {.T.,aRetGrp[2]} // [1]-Se houve alteracao -- [2]-Qual o novo valor
Local nQuant	:= 0
Local nPercPrin	:= aRetGrp[2]
Local nPercSub	:= aRetGrp[3]
Local aArea		:= GetArea()
Local aAreaBD6 	:= BD6->( GetArea() )

dbSelectArea("BD6")
BD6->(dbSetOrder(1))//BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO
If BD6->(dbSeek( xFilial("BD6")+cChave ))
	nQuant := BD6->(BD6_QTDPRO)
	
	If nQuant > 1
		//Perc=[100%:70%] e Qtd=4 --> Perc=(100+70+70+70)/4 = [77,5]
		nPercPrin := (nPercPrin + ( (nQuant-1)*nPercSub ))/nQuant
		aRet:={.F., nPercPrin}
	EndIf
EndIf	
BD6->(RestArea(aAreaBD6))
RestArea( aArea )

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} AjuCopart
Fun็ใo para tratar situa็ao em que a coparticipa็ใo de um procedimento que tinha ficado no valor da franquia,
fica com valor menor que a franquia ap๓s a aplica็ใo da redu็ใo de custo.
Estamos consertando o valor base de participa็ใo financeira aqui, as demais partes jแ fora
acertadas no Pl250Atu
Obs: Estamos posicionados na BD6 quando chamamos essa fun็ใo
@author Oscar Zanin
@since 07/09/2016
@version P12
/*/
//-------------------------------------------------------------------
Static Function AjuCopart()

Local aArea6 := BD6->(GetArea())
Local aarea7 := BD7->(GetArea())
Local cChave := BD6->( BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN )

BD6->(RecLock("BD6", .F.))
	BD6->BD6_F_VFRA := 0
	BD6->BD6_CONSFR := '0'
	BD6->BD6_F_VLOR := 0
BD6->(MsUnLock())

BD7->(dbSetOrder(1))
BD7->(MsSeek(xfilial("BD7") + cChave))

While( !(BD7->(EoF())) .AND. BD7->BD7_FILIAL == xFilial("BD7") .AND. BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == cChave)
//BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN
	If BD7->BD7_REDCUS <> "1"
		BD7->(RecLock("BD7", .F.))
			BD7->BD7_VLRBPF := BD7->BD7_VLRPAG
		BD7->(MsUnLock())
	EndIf
	BD7->(Dbskip())
EndDo

RestArea(aArea6)
RestArea(aArea7)
return 


//-------------------------------------------------------------------
/*/{Protheus.doc} PLSRCAUTMF
Fun็ใo para realizar o cแlculo de Redu็ใo de Custo de forma automแtica, quando realizada a mudan็a de fase (Guia ou PEG).
@author Renan Martins	
@since 09/2016
@version P12
/*/
//-------------------------------------------------------------------
Function PLSRCAUTMF(cOrigem, cAlias, aInfRed)
Local lNLocDig 	:= IIF ( (&(cAlias+"->"+cAlias+"_CODLDP") $ GetNewPar("MV_PLSDIGP","9999")) .OR. (&(cAlias+"->"+cAlias+"_CODLDP") $ GetNewPar("MV_PLSLLIB","9999")), .T., .F.) 
Local aInfMF		:= {}

IF (!lNLocDig .AND. Len(aInfRed) > 0)
	PLSM250Pro("PLSM250   ", .T., cOrigem, aInfRed)
ENDIF

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} PlsBD7Red
Query para verificar BD7 itens que tem como unidade o UCO. Inner join com as tabelas de redutores, para economizar tempo e recursos.
@author Renan Martins	
@since 09/2016
@version P12
/*/
//-------------------------------------------------------------------
Static Function PlsBD7Red(cOrigem, cCodRda, cCodOpe, cCodEmp, cMatric, cTipReg, cCodPeg, cCodNum, dDatPro, cGrupos)

Local cPriGrp := GetNewPar("MV_PLPRGRR","1") // Indica como deve ser escolhido o evento principal: 1=Maior Valor;2=Maior Porte;3=Sequencial dentro da Guia
Local cSqlBD7 := ""
Local cStmBD7 := ""
Local lNumGuiR:= .F.
Local lRet	  	:= .F.
Local aMaMeDt	:= IIF( cOrigem == "2", PlsBsDBd7(cCodPeg), {}) //Maior - Menor data
Default cGrupos := "" //cGrupos ้ quando tenho outras guias na mesma PEG, mas com nบ diferentes e preciso revalorar

IF ( cOrigem == "2" .AND. (!Len(aMaMeDt) > 0) )
	Return lRet
ENDIF	

If cPriGrp == '1'

	cSqlBD7 := " SELECT " + RetSqlName("BD7") + ".R_E_C_N_O_,BD7_OPEUSR,BD7_CODEMP,BD7_MATRIC,BD7_TIPREG,BD7_CODOPE,BD7_CODUNM,BD7_DATPRO,BD7_CODRDA, "
	cSqlBD7 += " BD7_VLRPAG,BD7_CODPAD,BD7_COEFUT,BD7_CODPEG,BD7_NUMERO,BD7_CODPRO,BD7_CODLDP,BD7_ORIMOV,BD7_SEQUEN, B65_CODIGO 
	cSqlBD7 += " FROM " + RetSqlName("BD7")
	cSqlBD7 += " INNER JOIN " + RetSqlName("B66")
	cSqlBD7 += " ON BD7_CODPAD = B66_CODTAB AND BD7_CODPRO = B66_CODPSA "
	cSqlBD7 += " INNER JOIN " + RetSqlName("B65")
	cSqlBD7 += " ON B66_CODIGO = B65_CODIGO "
	cSqlBD7 += " WHERE  BD7_FILIAL = '" + xFilial("BD7") + "' " 
	cSqlBD7 += " AND " + RetSqlName("BD7") + ".D_E_L_E_T_ <> '*' AND BD7_REDCUS <> '1' AND BD7_VLRPAG > 0 AND BD7_CODUNM = 'UCO' "
	IF cOrigem == "1" //Por Guia - Nใo usado neste momento.
		cSqlBD7 += " AND BD7_CODPEG = '" + cCodPeg + "' " 
		IF (Empty(cGrupos))
			cSqlBD7 += " AND BD7_NUMERO= '" + cCodNum + "' " 
		ELSE
			cSqlBD7 += " AND BD7_NUMERO= '" + cGrupos + "' " 
		ENDIF	
		cSqlBD7 += " AND BD7_OPEUSR = '" + cCodOpe + "' AND BD7_CODEMP = '" + cCodEmp + "' "  //Matrํcula, pois ้ por guia
		cSqlBD7 += " AND BD7_MATRIC = '" + cMatric + "' AND BD7_TIPREG = '" + cTipReg + "' "  //Matrํcula, pois ้ por guia
		cSqlBD7 += " AND BD7_CODRDA = '" + cCodRDA + "' " 
		cSqlBD7 += " AND BD7_DATPRO = '" + DtoS(dDatPro) + "' "
	ELSE  //Por PEG
		cSqlBD7 += " AND BD7_CODPEG = '" + cCodPeg + "' "
		cSqlBD7 += " AND BD7_CODRDA = '" + cCodRDA + "' " 
		cSqlBD7 += " AND BD7_DATPRO >= '" + aMaMeDt[2] + "' AND BD7_DATPRO <= '" + aMaMeDt[1] + "' "
	ENDIF	
	cSqlBD7 += " AND BD7_FASE = '3' "	
	cSqlBD7 += " AND BD7_SITUAC = '1' AND BD7_LIBERA <> '1' AND BD7_BLOPAG <> '1' "
	cSqlBD7 += " AND B66_FILIAL = '" + xFilial("B66") + "' AND " + RetSqlName("B66") + ".D_E_L_E_T_ <> '*' "
	cSqlBD7 += " AND B65_FILIAL = '" + xFilial("B65") + "' AND " + RetSqlName("B65") + ".D_E_L_E_T_ <> '*' "
	cSqlBD7 += " AND B65_AUTOMA = '1' "                      
	cSqlBD7 += " ORDER BY  BD7_OPEUSR, BD7_CODEMP, BD7_MATRIC, BD7_TIPREG, BD7_DATPRO, BD7_CODRDA, BD7_VLRPAG DESC "

Else

	cSqlBD7 := " SELECT DISTINCT " + RetSqlName("BD7") +".R_E_C_N_O_, BD7_OPEUSR, BD7_CODEMP, BD7_MATRIC, BD7_TIPREG, BD7_CODOPE, BD7_CODUNM, BD7_DATPRO, BD7_CODRDA, BD7_VLRPAG,BD7_CODPAD, " 
	cSqlBD7 += " BD7_COEFUT, BD7_CODPEG, BD7_NUMERO, BD7_CODPRO, BD7_CODLDP, BD7_ORIMOV, BD7_SEQUEN, PORTE, BD7_VLRBPR / BD6_QTDPRO VLRBPR, BD6_VLRAPR, B65_CODIGO "
	cSqlBD7 += " FROM " +  RetSqlName("BD7")
	cSqlBD7 += " INNER JOIN ( "
		cSqlBD7 += " SELECT BD7_CODOPE CODOPE, BD7_CODLDP CODLDP, BD7_CODPEG CODPEG, BD7_NUMERO NUMERO, BD7_SEQUEN SEQUEN, BD7_CODUNM CODUNM, BD7_COEFUT PORTE, BD7_VLRBPR VALOR_CONTRATADO "
		cSqlBD7 += " FROM " + RetSqlName("BD7") + " PPM "
		cSqlBD7 += " WHERE "
			cSqlBD7 += " PPM.BD7_FILIAL = '" + xFilial("BD7") + "' "
			cSqlBD7 += " AND PPM.BD7_CODRDA = '" + cCodRDA + "'" 
			IF cOrigem == "1" //Por Guia
				cSqlBD7 += " AND PPM.BD7_OPEUSR = '" + cCodOpe + "' AND PPM.BD7_CODEMP = '" + cCodEmp + "' " //Matrํcula, pois ้ por guia
				cSqlBD7 += " AND PPM.BD7_MATRIC = '" + cMatric + "' AND PPM.BD7_TIPREG = '" + cTipReg + "' " //Matrํcula, pois ้ por guia
				cSqlBD7 += " AND PPM.BD7_CODPEG = '" + cCodPeg + "' " 
				cSqlBD7 += " AND PPM.BD7_NUMERO= '" + cCodNum + "' " 
				cSqlBD7 += " AND PPM.BD7_DATPRO = '" + DtoS(dDatPro) + "' "
			ELSE  //Por PEG
				cSqlBD7 += " AND PPM.BD7_CODPEG = '" + cCodPeg + "' "	
				cSqlBD7 += " AND PPM.BD7_DATPRO >= '" + aMaMeDt[2] + "' AND PPM.BD7_DATPRO <= '" + aMaMeDt[1] + "' "
			ENDIF	
			
			cSqlBD7 += " AND PPM.BD7_FASE = '3' AND PPM.BD7_SITUAC = '1' " // Pronta e Ativa
			cSqlBD7 += " AND PPM.BD7_LIBERA <> '1' AND PPM.BD7_BLOPAG <> '1' " // Autorizacao e bloqueia pagto = NAO
			cSqlBD7 += " AND PPM.BD7_REDCUS <> '1' AND PPM.BD7_VLRPAG > 0 AND BD7_CODUNM = 'PPM' "
			cSqlBD7 += " AND PPM.D_E_L_E_T_ = ' ' "
	cSqlBD7 += " ) PPM "
	cSqlBD7 += " ON CODOPE = BD7_CODOPE AND CODLDP = BD7_CODLDP AND CODPEG = BD7_CODPEG AND NUMERO = BD7_NUMERO AND SEQUEN = BD7_SEQUEN AND CODUNM = 'PPM' "
	//Join com B65 e B65 - Grupos e itens redutores
	cSqlBD7+= " INNER JOIN " + RetSqlName("B66")
	cSqlBD7+= " ON BD7_CODPAD = B66_CODTAB AND BD7_CODPRO = B66_CODPSA "
	cSqlBD7+= " INNER JOIN " + RetSqlName("B65")
	cSqlBD7+= " ON B66_CODIGO = B65_CODIGO "
	//Fim do Join
	cSqlBD7 += " INNER JOIN " + RetSqlName("BD6")
	cSqlBD7 += " ON BD6_CODPEG = BD7_CODPEG AND BD6_NUMERO = BD7_NUMERO AND BD6_SEQUEN = BD7_SEQUEN AND BD6_CODLDP = BD7_CODLDP AND BD6_CODOPE = BD7_CODOPE "	
	cSqlBD7 += " WHERE "
		cSqlBD7 += " BD7_FILIAL = '" + xFilial("BD7") + "' "
		cSqlBD7 += " AND BD7_CODRDA = '" + cCodRDA + "' " 
		IF cOrigem == "1" //Por Guia
			cSqlBD7 += " AND BD7_OPEUSR = '" + cCodOpe + "' AND BD7_CODEMP = '" + cCodEmp + "' " //Matrํcula, pois ้ por guia
			cSqlBD7 += " AND BD7_MATRIC = '" + cMatric + "' AND BD7_TIPREG = '" + cTipReg + "' " //Matrํcula, pois ้ por guia
			cSqlBD7 += " AND BD7_CODPEG = '" + cCodPeg + "' " 
			cSqlBD7 += " AND BD7_NUMERO= '" + cCodNum + "' " 
			cSqlBD7 += " AND BD7_DATPRO = '" + DtoS(dDatPro) + "'
		ELSE  //Por PEG
			cSqlBD7 += " AND BD7_CODPEG = '" + cCodPeg + "' "
			cSqlBD7 += " AND BD7_DATPRO >= '" + aMaMeDt[2] + "' AND BD7_DATPRO <= '" + aMaMeDt[1] + "' "	
		ENDIF	
		cSqlBD7 += " AND BD7_FASE = '3' AND BD7_SITUAC = '1' " // Pronta e Ativa
		cSqlBD7 += " AND BD7_LIBERA <> '1' AND BD7_BLOPAG <> '1' " // Autorizacao e bloqueia pagto = NAO
		cSqlBD7 += " AND BD7_REDCUS <> '1' AND BD7_VLRPAG > 0 AND  BD7_CODUNM = 'UCO' "
		cSqlBD7 += " AND " + RetSqlName("BD7")+".D_E_L_E_T_ = ' ' "
		cSqlBD7 += " AND B66_FILIAL = '" + xFilial("B66") + "' AND " + RetSqlName("B66") + ".D_E_L_E_T_ = '' "
		cSqlBD7 += " AND B65_FILIAL = '" + xFilial("B65") + "' AND " + RetSqlName("B65") + ".D_E_L_E_T_ = '' "
		cSqlBD7 += " AND B65_AUTOMA = '1' "	 
	cSqlBD7 += " ORDER BY BD7_OPEUSR, BD7_CODEMP, BD7_MATRIC, BD7_TIPREG, BD7_DATPRO, BD7_CODRDA, "
	cSqlBD7 += Iif(cPriGrp == '2',"PORTE DESC, VLRBPR DESC, BD6_VLRAPR DESC, BD7_SEQUEN","BD7_SEQUEN")

EndIf

cStmBD7 := ChangeQuery(cSqlBD7)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cStmBD7),"TRBBD7",.F.,.T.)

If TRBBD7->(Eof())
	TRBBD7->(dbCloseArea())
	lRet := .F.
Else
	lRet := .T.
	//Chamada para fun็ใo para verificar na BD7 se nใo existe outro atendimento para a mesma RDA, na mesma data e bene-
	//ficiแrio, pois se sim, devemos alertar o usuแrio, indicando a guia, para retornar a fase e calcular de maneira correta
	IF (IsInCallStack('PLSA500FAS'))  //Somente quando for chamada do Digita็ใo de Contas, MF por guia
		lNumGuiR := PlsVrGRCA(cCodRDA, cCodPeg, DtoS(dDatPro), cCodOpe, cCodEmp, cMatric, cTipReg, cCodNum, cPriGrp )
		IIF (lNumGuiR, lRet := .F., "")  //Se verdadeiro, impedimos o processamento da redu็ใo de custo
	ENDIF
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} PlsMntGRed
Fun็ใo que monta os c๓digos da tabela BD7 achada para informar no grupo redutor, trazendo apenas os dados existentes.
@author Renan Martins	
@since 09/2016
@version P12
/*/
//-------------------------------------------------------------------
Static Function PlsMntGRed ()
Local cRet := ""
Local cCodPrs := ""
Local cCodPds := ""

While !TRBBD7->(Eof())
	IIF (TRBBD7->B65_CODIGO $ cRet	  	, "", cRet 	+= "'" + TRBBD7->B65_CODIGO + "',") //Evitar repeti็ใo de um mesmo c๓digo
	IIF (TRBBD7->BD7_CODPAD $ cCodPds	, "", cCodPds += "'" + TRBBD7->BD7_CODPAD + "',") //Evitar repeti็ใo de uma mesma tabela
	IIF (TRBBD7->BD7_CODPRO $ cCodPrs 	, "", cCodPrs += "'" + TRBBD7->BD7_CODPRO + "',") //Evitar repeti็ใo de um mesmo procedimento
	TRBBD7->(dbSkip())
ENDDO
TRBBD7->(dbGoTop())

cRet 		:= Substr(cRet,1, (Len(cRet)-1))
cCodPds 	:= Substr(cCodPds,1, (Len(cCodPds)-1))
cCodPrs	:= Substr(cCodPrs,1, (Len(cCodPrs)-1))
Return	{cRet,cCodPds,cCodPrs}


//-------------------------------------------------------------------
/*/{Protheus.doc} PlsBsDBd7
Fun็ใo para buscar maior e menor data de guias num intervalo de PEG
@author Renan Martins	
@since 09/2016
@version P12
/*/
//-------------------------------------------------------------------
Static Function PlsBsDBd7(cCodPeg)
Local cSql := ""
Local aVal := {}

cSql := " SELECT MAX(BD7_DATPRO) MAIOR, MIN(BD7_DATPRO) MENOR"
cSql += " FROM " + RetSqlname("BD7")
cSql += " WHERE BD7_FILIAL = '" +xFilial("BD7") + "' "
cSql += " AND BD7_CODPEG = '" + cCodPeg + "' "

cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRMMBD7",.F.,.T.)

If !TRMMBD7->(Eof())
	aVal := {TRMMBD7->MAIOR, TRMMBD7->MENOR}
ENDIF
TRMMBD7->(dbCloseArea())
Return	aVal


//-------------------------------------------------------------------
/*/{Protheus.doc} PlsVrGRCA
Fun็ใo para verificar se existe guia com custo jแ reduzido de menor porte/valor que a guia atual, para alertar usuแrio
@author Renan Martins	
@since 09/2016
@version P12
/*/
//-------------------------------------------------------------------
Function PlsVrGRCA( cCodRDA, cCodPeg, cDatPro, cCodOpe, cCodEmp, cMatric, cTipReg, cCodNum, cTipGrupo )
Local aGetBD7 	:= BD7->(GetArea())
Local cDatPro 	:= IIF (ValType(cDatPro) == "D", DtoS(cDatPro), cDatPro)
Local cChave 		:= (xFilial("BD7") + cCodOpe + cCodRDA + cCodOpe + cCodEmp + cMatric + cTipReg + cDatPro)
Local cCodGuias	:= ""
Local cRet			:= ""
Local cMsg			:= ""
Local lRet			:= .F.

While !TRBBD7->(Eof())
	IIF (TRBBD7->B65_CODIGO $ cRet, "", cRet 	+= TRBBD7->B65_CODIGO + ",") //Evitar repeti็ใo de um mesmo c๓digo
	TRBBD7->(dbSkip())
ENDDO
TRBBD7->(dbGoTop())

BD7->(dbSetOrder(14))  // filial + cCodOpe + RDA + Opeusr +codEmp + matric + tipreg +datapro
BD7->(DbSeek(xFilial("BD7") + cCodOpe + cCodRDA + cCodOpe + cCodEmp + cMatric + cTipReg + cDatPro) )

While (!BD7->(EOF()) .AND. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODRDA+BD7_OPEUSR+BD7_CODEMP+BD7_MATRIC+BD7_TIPREG)+DtoS(BD7->(BD7_DATPRO)) == cChave )

	IF BD7->BD7_NUMERO <> cCodNum  //Se for o mesmo n๚mero nใo preciso analisar
		B66->(DbSetOrder(2))
		IF B66->( DbSeek(xFilial("B66") + BD7->(BD7_CODPAD + BD7_CODPRO)) )	//Verifico se encontro o procedimento em algum grupo redutor
		  
			//Caso a BD7 encontrada contenha um procedimento de grupo redutor jแ existente em outra guia e satisfa็a os crit้rios abaixo, depois ้ avaliado
			//se houve redu็ใo. Se nใo houve, significa que a guia nใo foi reduzida e serแ considerada. Se jแ foi reduzida, precisamos alertar o analista
			//que essa guia deve ter a fase retornada, para que realize e MF e considetre al้m desta, a guia atual. 
			IF (B66->B66_CODIGO $ cRet .AND. cTipGrupo == "1" .AND. TRBBD7->BD7_VLRPAG > BD7->BD7_VLRPAG ;
			              .AND. BD7->BD7_FASE = '3' .AND. BD7->BD7_SITUAC = '1' .AND. BD7->BD7_LIBERA <> '1' ;
			              .AND. BD7->BD7_BLOPAG <> '1' ) 
				IIF (BD7->BD7_REDCUS == "1", cCodGuias += BD7->BD7_NUMERO + ", ", "") //Adicionar apenas as que tiveram redu็ใo de custo
			
			ELSEIF (TRBBD7->B65_CODIGO == B66->B66_CODIGO .AND. cTipGrupo == "2" .AND. TRBBD7->PORTE > BD7->BD7_COEFUT ;
			              .AND. BD7->BD7_FASE = '3' .AND. BD7->BD7_SITUAC = '1' .AND. BD7->BD7_LIBERA <> '1' ;
			              .AND. BD7->BD7_BLOPAG <> '1' ) 
				IIF (BD7->BD7_REDCUS == "1", cCodGuias += BD7->BD7_NUMERO + ", " , "")  //Adicionar apenas as que tiveram redu็ใo de custo	
			ENDIF
			
		ENDIF
	ENDIF
BD7->(DBSkip())	
ENDDO	

IF (Len(cCodguias) > 0) //caiu em alguns dos casos	
	lRet := .T.
	cMsg += STR0023 + SUBSTR(cCodGuias, 1, (Len(cCodguias)-2)) + CRLF  //"A guia de n๚mero: "
	cMsg += STR0024 + CRLF //"possue atendimento para o mesmo Prestador, na mesma data e beneficiแrio, com procedimentos onde o foram calculados os devidos Grupos Redutores"
	cMsg += STR0025 + CRLF //"Serแ necessแrio que retorne a fase desta guia e mude novamente, pois a guia atual tem procedimentos de maior porte/valor"
	cMsg += STR0026 + CRLF //" para os mesmos grupos jแ aplicados, sendo necessแrio uma revaloriza็ใo dessa redu็ใo." 
	cMsg += STR0027 + CRLF //"O sistema irแ interromper agora o processamento de redu็ใo, para que seja feitos os procedimentos descritos"

	MsgInfo(cMsg,STR0028)  //Aten็ใo
	TRBBD7->(dbCloseArea())
ENDIF 

Return	(lRet)