#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PLSMGER.CH"
#INCLUDE "PLSMGER2.CH"
#INCLUDE "PLSMCCR.CH"
#INCLUDE "plsguibco.CH"

#DEFINE __RELIMP PLSMUDSIS(getWebDir() + getSkinPls() + "\relatorios\")
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSGUIBCO ³ Autor ³ Thiago Guilherme		³ Data ³ 25.11.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta o pergunte com as opções de guia			          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSGUIBCO()

LOCAl cTipGui := NIL 
LOCAL nQtdGui := NIL 
LOCAL lRetPerg := .F.

While !lRetPerg
	If Pergunte("PLSGUIBRA", .T.)
	
		cTipGui := ALLTRIM(MV_PAR01) 
		nQtdGui := MV_PAR02
	
		If EMPTY(cTipGui) .OR. EMPTY(nQtdGui)
			Alert(STR0013) //"Preencha todos os parâmetros."
			lRetPerg := .T.
			loop 
		
		EndIf
		
		SX5->(dbSetOrder(1))
		If !SX5->(dbSeek(xFilial('SX5')+'PU'+cTipGui))
			Alert(STR0014) //"Selecione um tipo de guia existente."
			loop
		EndIf
		
		lRetPerg := .T.
		
		If cTipGui == "1" //Consulta	
			MsgRun(STR0001,STR0012,{|| PLIMPGUIB(cTipGui,nQtdGui)})
			
		ElseIf cTipGui == "2" //SADT
			MsgRun(STR0002,STR0012,{|| PLIMPGUIB(cTipGui,nQtdGui)})
		
		ElseIf cTipGui == "3" //Internação 
			MsgRun(STR0003,STR0012,{|| PLIMPGUIB(cTipGui,nQtdGui)})
		
		ElseIf cTipGui == "4" // Prorrog. de internação
			MsgRun(STR0004,STR0012,{|| PLIMPGUIB(cTipGui,nQtdGui)})
		
		ElseIf cTipGui == "5" // Resumo de internação
			MsgRun(STR0005,STR0012,{|| PLIMPGUIB(cTipGui,nQtdGui)})
		
		ElseIf cTipGui == "6" // Odontológica
			MsgRun(STR0006,STR0012,{|| PLIMPGUIB(cTipGui,nQtdGui)})
	
		ElseIf cTipGui == "7" // Odontológica (Solicitação)
			MsgRun(STR0007,STR0012,{|| PLIMPGUIB(cTipGui,nQtdGui)})
		
		ElseIf cTipGui == "8" // Sol. Honorário médico
			MsgRun(STR0008,STR0012,{|| PLIMPGUIB(cTipGui,nQtdGui)})
		
		ElseIf cTipGui == "9" // Sol. radioterapia
			MsgRun(STR0009,STR0012,{|| PLIMPGUIB(cTipGui,nQtdGui)})
		
		ElseIf cTipGui == "10" //Sol. Quimioterapia
			MsgRun(STR0010,STR0012,{|| PLIMPGUIB(cTipGui,nQtdGui)})
		
		ElseIf cTipGui == "11" //Sol. OPME
			MsgRun(STR0011,STR0012,{|| PLIMPGUIB(cTipGui,nQtdGui)})
		EndIf
	Else
		lRetPerg := .T.
	EndIf
EndDo
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLIMPGUIB ³ Autor ³ Thiago Guilherme		³ Data ³ 25.11.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Imprimei a guia de acordo com a opção selecionada          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLIMPGUIB(cTipo, nQtd,lWeb)
	
LOCAL aDados :={}	
LOCAL cRegANS := ""
LOCAL cVerTISS  := PLSTISSVER()
LOCAL cNomArq   := NIL
LOCAL AretRel   := NIL
LOCAL nI
LOCAL nCt		:= 0
LOCAL nCount	:= 0
LOCAL cSQL		:= NIL

DEFAULT nQtd := 1
DEFAULT lWeb := .F.

//Pega o registro na ANS de acordo com a operadora
BA0->(dbSetOrder(1))
BA0->(dbSeek(xFilial("BA0")+PlsIntPad()))
cRegANS := BA0->BA0_SUSEP
	
	//Esta parte da rotina só será executada para estes tipos de guias
	//ja que as outras não geram dinamicamente o array de acordo com a
	//versão da TISS
	If cTipo $ "1,2,3,4,5,6,8"
	
		If cTipo $ "1,2,6" 
			cSQL := "select MAX(R_E_C_N_O_) AS RECNO from " +  RetSqlName('BEA')
			cSQL += " where D_E_L_E_T_ = '' "
			
			If cTipo $ "1,2"
				cSQL += " AND BEA_TIPO = '" + cTipo + "'"
			
			ElseIf cTipo == "4"
				cSQL += " AND BEA_TIPO = '" + cTipo + "'"
			EndIf
			
			PlsQuery(cSQL,'TrbBEA')
		
			BEA->(dbGoto(TrbBEA->RECNO))
			
			TrbBEA->(DbCloseArea())
			
			For nI := 1 To nQtd
				
				//Gera o array dinamico de acordo com a versão da TISS
				AADD(aDados, MtaDados(cTipo))
				
				//altera o registro na ANS e insere o sequencial da guia impressa
				aDados[nI][1] := cRegANS
				aDados[nI][2] := GETSXENUM('BEA', 'BEA_NUMIMP',9)
				ConfirmSX8()
			Next 
			
		ElseIf cTipo $ "3,4,5"
		
			cSQL := "select MAX(R_E_C_N_O_) AS RECNO from " +  RetSqlName('BE4')
			cSQL += " where D_E_L_E_T_ = '' "
		
			PlsQuery(cSQL,'TrbBE4')
		
			BE4->(dbGoto(TrbBE4->RECNO))
			
			TrbBE4->(DbCloseArea())
			
			For nI := 1 To nQtd
				
				//Gera o array dinamico de acordo com a versão da TISS
				AADD(aDados, MtaDados(cTipo))
				
				//altera o registro na ANS e insere o sequencial da guia impressa
				aDados[nI][1] := cRegANS
				aDados[nI][2] := GETSXENUM('BE4', 'BE4_NUMIMP',6)
				ConfirmSX8()
			Next 
		
		ElseIf cTipo == "8"
			
			cSQL := "select MAX(R_E_C_N_O_) AS RECNO from " +  RetSqlName('B0D')
			cSQL += " where D_E_L_E_T_ = '' "
		
			PlsQuery(cSQL,'TrbB0D')
		
			BE4->(dbGoto(TrbB0D->RECNO))
			
			TrbB0D->(DbCloseArea())
			
			For nI := 1 To nQtd
				
				//Gera o array dinamico de acordo com a versão da TISS
				AADD(aDados, MtaDados(cTipo))
				
				/*################################################################
									ATENÇÃO
				O indice 8 (B0D_FILIAL + B0D_NUMIMP) da B0D existe apenas na V11, na V12 o indice
				correspondente é o indice 9, se fez necessário pois
				o índice 8 não existia na 11, por isso foi criado. Já na V12
				o índice 8 ja existia e se fez necessário alterar os fontes 
				onde utiliza o indice.
				
				Tomar cuidado pois o índice B0D_FILIAL + B0D_NUMIMP estão em ordem
				diferente entre a 11 e a 12.
				
				###################################################################*/
				
				//altera o registro na ANS e insere o sequencial da guia impressa
				aDados[nI][1] := cRegANS
				aDados[nI][2] := GETSXENUM('B0D', 'B0D_NUMIMP',8)
				ConfirmSX8()
			Next
		EndIf
		
		//o array dinámico vem preenchido de acordo com o posicionamento da tabela
		//o for se faz necessário para limpar todas as posições do array.
		For nI := 1 To nQtd
		
			For nCt := 3 To Len(aDados[nI]) 
				
				If ValType(aDados[nI][nCt]) == "C"
					aDados[nI][nCt] := Replicate(" ",Len(aDados[nI][nCt]))
				
				ElseIf ValType(aDados[nI][nCt]) == "N"
					aDados[nI][nCt] := VAL("")
					
				ElseIf ValType(aDados[nI][nCt]) == "D"
					aDados[nI][nCt] := CtoD("   /   /   ")
				
				ElseIf ValType(aDados[nI][nCt]) == "A"
					
					For nCount := 1 To Len(aDados[nI][nCt])
						
						If ValType(aDados[nI][nCt][nCount]) == "C"
							aDados[nI][nCt][nCount] := Replicate(" ",Len(aDados[nI][nCt][nCount]))
						
						ElseIf ValType(aDados[nI][nCt][nCount]) == "N"
							aDados[nI][nCt][nCount] := VAL("")
						
						ElseIf ValType(aDados[nI][nCt][nCount]) == "D"
							
							aDados[nI][nCt][nCount] := CtoD("   /   /   ")
						EndIf
					Next
				EndIf
			Next
		Next
	EndIf
	
	If cTipo == "1" // Consulta
		
		If cVerTISS >= "3" 
			cNomArq := PlsTISSD(aDados,,,,lWeb,__RELIMP)
			
		Else
			cNomArq := PlsTISS1(aDados,,,,lWeb,__RELIMP)
		EndIf
		
	ElseIf cTipo == "2" //SADT

		If cVerTISS >= "3"
			
			cNomArq := PlsTISSC(aDados, .F.,,, lWeb, __RELIMP)
		Else  
			cNomArq := PLSTISS2(aDados, .F.,,, lWeb, __RELIMP)
		EndIf
		
	ElseIf cTipo == "3" //Solicitação de Internação
		
		If  cVerTISS >= "3" 
			
			AretRel := PLSTISSE(aDados,,,,,lWeb,__RELIMP)
			cNomArq  := AretRel[3]
		Else
			
			cNomArq := PLSTISS3(aDados,,,,lWeb,__RELIMP)
		EndIf
	
	ElseIf cTipo == "4" //Prorrog. de Internação
	
		If PLSTISSVER() >= "3"
			AretRel := PLSTISSP(aDados,,,,,lWeb,__RELIMP)
			cNomArq  := AretRel[3]
		Else
			PlsTISS4(aDados)
		EndIf
	
	ElseIf cTipo == "5" //resumo de Internação
		
		If  cVerTISS >= "3" 
		
			cNomArq := PLSTISSF(aDados,,,,lWeb,__RELIMP) 
		Else
			
			PlsTISS4(aDados)
		EndIf
	
	ElseIf cTipo == "6" //Odontologico (cobrança)

		cNomArq := PLSTISS9(aDados,,,,lWeb,__RELIMP)
	
	ElseIf cTipo == "7" //Odontológica (Solicitação)
				
		If  cVerTISS >= "3" 
			
			For nI := 1 To nQtd
			
				AADD(aDados, { ;
							cRegANS,; 				 
							GETSXENUM('BEA', 'BEA_NUMIMP',9),;   
							"",; 
							"",; 					 
							Replicate(" ",70),;      
							Replicate(" ",20),;		
							"",;			         
							"",;					 
							"",;   		 			 
							"",;				 	 
							Replicate(" ",500),;  	
							CtoD("    /     /    "),;   	 
							"",;			     	 
							CtoD("    /    /     "),; 		 
							"",;					 
							CtoD("    /    /    ")}  )	 
							
				ConfirmSX8()
			Next
			
			AretRel := PLSSOLINI(aDados,,,,lWeb,__RELIMP)
			cNomArq  := AretRel[3]
		Else
			AADD(aDados, { ;
						"",;
						"",;
						"",;
						"",;
						Replicate(" ",40),;
						Replicate(" ",40),;
						CtoD("   /   /   "),;
						Replicate(" ",70),;
						"",;
						Replicate(" ",40),;
						"    .    .     /       -   ",;
						Replicate(" ",70),;
						"",;
						"",;
						"",;
						Replicate(" ",70),;
						"",;
						"",;
						"",;
						"",;
						"",;
						Replicate(" ", 240),;
					 	CtoD("   /    /     "),;
					 	Replicate(" ",30),;
						CtoD("   /    /    "),;
						Replicate(" ",30),;
						CtoD("   /     /     "),;
						Replicate(" ",30)})
						
			PLSTISSA(aDados)
		EndIf
		
	ElseIf cTipo == "8" //Honorário médico
		
		If PLSTISSVER() >= "3"
    		cNomArq := PlSTISSG(aDados,,,,lWeb,__RELIMP,.T.)
   		 Else
    		cNomArq := PlSTISS5(aDados,,,,lWeb,__RELIMP)
    	EndIf
	
	//As guias de anexos não possuem geração dinámica do aDados
	//por isto deverão ser alterada de acordo com as alterações da TISS.	
	ElseIf cTipo == "9" //Solic. Radioterapia
			
		For nI := 1 To nQtd
		
			/*################################################################
									ATENÇÃO
			O indice 5 (B4A_FILIAL + B4A_NUMIMP) da B4A existe apenas na V11, na V12 
			o indice correspondente é o indice 6, se fez necessário pois
			o índice 5 não existia na 11, por isso foi criado. Já na V12
			o índice 5 ja existia e se fez necessário alterar os fontes 
			onde utiliza o indice.
			
			Tomar cuidado pois o índice filial + B4A_NUMIMP estão em ordem
			diferente entre a 11 e a 12.
			
			###################################################################*/
		
			AADD(aDados, {;
				cRegANS,;
				{GETSXENUM('B4A', 'B4A_NUMIMP',5)},; //2 - N Guia no Prestador
				{""},; //3 - Numero da Guia Referenciada
				{""},; //4 - Senha
				{CtoD("   /   /   ")},; //5 - Data da Autorizacao
				{""},; //6 - Numero da Guia Atribuido pela Operadora
				{""},; //7 - Número da Carteira
				{Replicate(" ", 70)},; //8 - Nome
				{VAL("")},; //9 - Idade
				{""},; //10 - Sexo
				{Replicate("", 70)},; //11 - Nome do Profissional Solicitante
				{""},; //12 - Telefone
				{Replicate(" ", 60)},; //13 - E-mail
				{CtoD("   /   /   ")},; //14 - Data do diagnóstico
				{""},; //15 - CID 10 Principal
				{""},; //16 - CID 10 (2)
				{""},; //17 - CID 10 (3)
				{""},; //18 - CID 10 (4)
				{""},; //19 - Diagnóstico por Imagem
				{""},; //20 - Estadiamento
				{""},; //21 - ECOG
				{""},; //22 - Finalidade
				{Replicate(" ", 1000)},; //23 - Diagnóstico Cito/Histopatológico
				{Replicate(" ", 1000)},; //24 - Informações relevantes
				{Replicate(" ", 40)},; //25 - Cirurgia
				{CtoD("   /   /   ")},; //26 - Data da Realização
				{Replicate(" ", 40)},; //27 - Quimioterapia
				{CtoD("   /   /   ")},; //28 - Data da Aplicação
				{VAL("")},; //29 - Número de Campos
				{VAL("")},; //30 - Dose por dia (em Gy)
				{VAL("")},; //31 - Dose Total ( em Gy)
				{VAL("")},; //32 - Número de Dias
				{CtoD("   /   /   ")},; //33 - Data Prevista para Início da Administração
				{Replicate(" ", 500)},; //34-Observação/Justificativa
				{CtoD("   /   /   ")},; //35 - Data da Solicitação
				{{}},; //36-Assinatura do Profissional Solicitante
				{{}} })  //37-Assinatura do Autorizador da Operadora
				
			ConfirmSX8()
		Next			
		
		cNomArq := PLTISARADI(aDados,,,lWeb,__RELIMP,.T.)
	
	ElseIf cTipo == "10" //Solic. Quimioterapia

		For nI := 1 To nQtd
		
			/*################################################################
									ATENÇÃO
			O indice 5 (B4A_FILIAL + B4A_NUMIMP) da B4A existe apenas na V11, na V12 
			o indice correspondente é o indice 6, se fez necessário pois
			o índice 5 não existia na 11, por isso foi criado. Já na V12
			o índice 5 ja existia e se fez necessário alterar os fontes 
			onde utiliza o indice.
			
			Tomar cuidado pois o índice filial + B4A_NUMIMP estão em ordem
			diferente entre a 11 e a 12.
			
			###################################################################*/
		
			AADD(aDados, {;
				cRegANS,;
				{GETSXENUM('B4A', 'B4A_NUMIMP',5)},; //2 - N Guia no Prestador
				{""},; //3 - Numero da Guia Referenciada
				{""},; //4 - Senha
				{CtoD("   /   /   ")},; //5 - Data da Autorizacao
				{""},; //6 - Numero da Guia Atribuido pela Operadora
				{""},; //7 - Número da Carteira
				{Replicate(" ", 70)},; //8 - Nome
				{""},; //9 - Peso (Kg)
				{""},; //10 - Altura (Cm)
				{""},; //11 - Superfície Corporal (m²)
				{""},; //12 - Idade
				{""},; //13 - Sexo
				{Replicate(" ", 70)},; //14 - Nome do Profissional Solicitante
				{""},; //15 - Telefone
				{Replicate(" ", 60)},; //16 - E-mail
				{CtoD("   /   /     ")},; //17 - Data do diagnóstico
				{""},; //18 - CID 10 Principal
				{""},; //19 - CID 10 (2)
				{""},; //20 - CID 10 (3)
				{""},; //21 - CID 10 (4)
				{""},; //22 - Estadiamento
				{""},; //23 - Tipo de Quimioterapia
				{""},; //24 - Finalidade
				{""},; //25 - ECOG
				{""},; //26 - Tumor
				{""},; //27 - Nódulo
				{""},; //28 - Metastase
				{Replicate(" ", 1000)},; //29 - PlanoTerapêutico
				{Replicate(" ", 1000)},; //30 - Diagnóstico Cito/Histopatológico
				{Replicate(" ", 1000)},; //31 - Informações relevantes
				{{CtoD("   /   /     "),CtoD("   /   /     "),CtoD("   /   /     "),CtoD("   /   /     "),CtoD("   /   /     "),CtoD("   /   /     "),CtoD("   /   /     "),CtoD("   /   /     ")}},; //32-Data Prevista para Administração
				{{"","","","","","","",""}},; //33-Tabela
				{{"","","","","","","",""}},; //34-Código do Medicamento
				{{Replicate(" ", 150),Replicate(" ", 150),Replicate(" ", 150),Replicate(" ", 150),Replicate(" ", 150),Replicate(" ", 150),Replicate(" ", 150),Replicate(" ", 150)}},; //35-Descrição
				{{VAL(""), VAL(""), VAL(""), VAL(""), VAL(""), VAL(""), VAL(""), VAL("")}},; //36-Doses
				{{"", "", "", "", "", "", "", ""}},; //37 - Unidade de Medida
				{{"", "", "", "", "", "", "", ""}},; //38-Via Adm
				{{VAL(""), VAL(""), VAL(""), VAL(""), VAL(""), VAL(""), VAL(""), VAL("")}},; //39-Frequência
				{Replicate(" ", 40)},; //40- Cirurgia
				{CtoD("   /   /    ")},; //41 - Data da Realização
				{Replicate(" ", 40)},; //42 - Área Irradiada
				{CtoD("   /   /    ")},; //43 - Data da Aplicação
				{Replicate(" ", 500)},; //44 - Observação
				{VAL("")},; //45 - Número de Ciclos Previstos
				{VAL("")},; //46 - Ciclo Atual
				{VAL("")},; //47 - Dias Ciclo Atual
				{VAL("")},; //48-Intervalo entre Ciclos ( em dias)
				{CtoD("   /   /    ")},; //49 - Data da Solicitação
				{""},; //50-Assinatura do Profissional Solicitante
				{""} })  //51-Assinatura do Responsável pela Autorização
				
			ConfirmSX8()
		Next			
		
		cNomArq := PLTISAQUIM(aDados,,,lWeb,__RELIMP,.T.)

	ElseIf cTipo == "11" //Solic. OPME
		
		For nI := 1 To nQtd
		
			/*################################################################
									ATENÇÃO
			O indice 5 (B4A_FILIAL + B4A_NUMIMP) da B4A existe apenas na V11, na V12 
			o indice correspondente é o indice 6, se fez necessário pois
			o índice 5 não existia na 11, por isso foi criado. Já na V12
			o índice 5 ja existia e se fez necessário alterar os fontes 
			onde utiliza o indice.
			
			Tomar cuidado pois o índice filial + B4A_NUMIMP estão em ordem
			diferente entre a 11 e a 12.
			
			###################################################################*/
		
			AADD(aDados, {;
				cRegANS,;
				{GETSXENUM('B4A', 'B4A_NUMIMP',5)},; //2 - N Guia no Prestador
				{""},; //3 - Numero da Guia Referenciada
				{""},; //4 - Senha
				{CtoD("   /   /   ")},; //5 - Data da Autorizacao
				{""},; //6 - Numero da Guia Atribuido pela Operadora
				{""},; //7 - Numero da Carteira
				{Replicate(" ", 70)},; //8 - Nome
				{Replicate(" ", 70)},; //9- Nome do Profissional Solicitante
				{""},; //10 - Telefone
				{Replicate(" ", 60)},; //11 - E-mail
				{Replicate(" ", 1000)},; //12 - Justificativa Tecnica
				{{"", "","", "","", ""}},; //13-Tabela
				{{"", "","", "","", ""}},; //14-Codigo do Material
				{{Replicate(" ", 150), Replicate(" ", 150),Replicate(" ", 150), Replicate(" ", 150),Replicate(" ", 150), Replicate(" ", 150)}},; //15-Descricao
				{{"", "","", "","", ""}},; //16-Opcao
				{{VAL(""), VAL(""), VAL(""), VAL(""), VAL(""), VAL("")}},; //17-Qtde. Solicitada
				{{VAL(""), VAL(""),VAL(""), VAL(""),VAL(""), VAL("")}},; //18-Valor Unitario Solicitado
				{{VAL(""), VAL(""), VAL(""), VAL(""), VAL(""), VAL("")}},; //19-Qtde. Autorizada
				{{VAL(""), VAL(""), VAL(""), VAL(""), VAL(""), VAL("")}},; //20-Valor Unitario Autorizado
				{{"","","","","",""}},; //21-Registro ANVISA do Material
				{{Replicate(" ", 30), Replicate(" ", 30), Replicate(" ", 30), Replicate(" ", 30), Replicate(" ", 30), Replicate(" ", 30)}},; //22-Referencia do material no fabricante
				{{Replicate(" ", 30), Replicate(" ", 30), Replicate(" ", 30), Replicate(" ", 30), Replicate(" ", 30), Replicate(" ", 30)}},; //23-N Autorizacao de Funcionamento
				{Replicate(" ", 500)},; //24 - Especificacao do Material
				{Replicate(" ", 500)},; //25- Observacao / Justificativa
				{CtoD("   /   /   ")},; //26 - Data da Solicitacao
				{""},; //27- Assinatura do Profissional Solicitante
				{""} })
				
			ConfirmSX8()
		Next			
		
		cNomArq := PLTISAOPME(aDados,,,lWeb,__RELIMP,.T.)
	Endif
Return cNomArq

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MtaDados ³ Autor ³ Thiago Ribas     ³ Data ³ 22/03/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
																		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLSGUIBCO                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MtaDados(cTipo)
LOCAL aDados := {}

If cTipo $ "1,2"
	aDados := PLSGSADT(cTipo) 	// Funcao que monta o array com os dados da guia de CONSULTA ou SP/SADT
ElseIf cTipo $ "3"
	aDados := PLSGINT(1) 		// Funcao que monta o array com os dados da guia de Sol. Internaçao 
ElseIf cTipo $ "4"
	aDados := PLSGINT(3) 		// Funcao que monta o array com os dados da guia de prorrog. Internaçao
ElseIf cTipo $ "5"
	aDados := PLSGINT(2) 		// Funcao que monta o array com os dados da guia de resumo de Internaçao
ElseIf cTipo == "6"
	aDados := PLSGODCO() 		// Funcao que monta o array com os dados da guia Cobranca Odonto
ElseIf cTipo == "8"				
	aDados := PLSGHONI(1)	//Funcao que monta o array com os dados da guia de honorário médico
EndIf

return aDados