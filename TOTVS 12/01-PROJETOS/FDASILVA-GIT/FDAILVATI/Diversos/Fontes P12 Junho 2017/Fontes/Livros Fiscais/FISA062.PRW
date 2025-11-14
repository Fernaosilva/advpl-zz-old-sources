#INCLUDE "FISA062.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWCOMMAND.CH" 

STATIC	   aTipo	:= ProcTipo()
//-------------------------------------------------------------------
/*/{Protheus.doc} Fisa062
Função para geração do arquivo magnético SPED Mineiro, conforme resolução 3884/07.

@param  	
		
@return lRet
			
@author Erick Dias 
@since  22/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function Fisa062()
Local aWizard	:= {}
Local cNomWiz	:= STR0026 + FWGETCODFILIAL //Fisa062
Local cNomeAnt	:= Iif(File(cNomWiz+".cfp"),"",STR0026)
Local cNomeCfp	:= STR0026 + FWGETCODFILIAL
Local cFileDest	:= ""
Local lEnd		:= .F.
//Local oProcess	:=	Nil		

//Monta Wizard de geração do arquivo
If !CriaWizard (cNomWiz,cNomeAnt)
	Return	
EndIF	
//Tratamento do arquivo da wizard por filial
cNomeCFP := Iif(File(cNomeCfp+".cfp"),cNomeCfp,STR0026)    
If !xMagLeWiz(cNomeCfp,@aWizard,.T.)
	Return	//Se por algum motivo a leitura do CFP falhar aborto a rotina.
EndIf

oProcess := FISProgress():New({|lEnd| SpedMin(lEnd,@oProcess,aWizard,@cFileDest)},STR0027)//"Processando arquivo
oProcess:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SpedMin
Função que irá gerar os blocos da resolução RESOLUÇÃO NORMATIVA SEF 3.884/2007,
através das funções desenvolvidas pela equipe de Materiais com base nas informações
do relatório MATR470.

@param  	
		
@return lRet
			
@author Erick Dias 
@since  15/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SpedMin(lEnd,oProcess,aWizard,cFileDest)

//Caracter
Local cAlias		:= ""
Local cEmail		:= ""
Local cDir			:= ""
Local cAlias0210	:= "FISA0620210"
Local cAlias0250	:= "FISA0620250"
Local cAliasH200	:= "FISA062H200"
Local cAliasH220	:= "FISA062H220"
Local cAliasH230	:= "FISA062H230"
Local cAliasH235	:= "FISA062H235"
Local cAliasH250	:= "FISA062H250"
Local cAliasH255	:= "FISA062H255"
Local cAliasH260	:= "FISA062H260"
Local cAliasH265	:= "FISA062H265"
Local cAliasH270	:= "FISA062H270"
Local cAliasH275	:= "FISA062H275
Local cAliasI100	:= "FISA062I100"
Local cAliasI210	:= "FISA062I210"
Local cPer			:= ""

//Array
Local aArq		:=	{}
Local aPerProc	:= {}
Local aReg0000	:= {}
Local aReg0005	:= {}
Local aReg0200	:= {}
Local aReg0205	:= {}
Local aReg0210	:= {}
Local aReg0220	:= {}
Local aReg0250	:= {}
Local aRegH100	:= {}
Local aRegH200	:= {}
Local aRegH220	:= {}
Local aRegH230	:= {}
Local aRegH235	:= {}
Local aRegH250  := {}
Local aRegH255  := {}
Local aRegH260  := {}
Local aRegH265  := {}
Local aRegH270  := {}
Local aRegH275  := {}
Local aRegI100	:= {}
Local aRegI200	:= {}
Local aRegI210	:= {}

//Numérico
Local nTotLin	:= 0
Local nContPer	:= 0
Local nRelacH100:= 0	
Local nRelacI200:= 0	
Local nRetCpy	:= 0
Local	bWhileSM0		:=	{||!SM0->(Eof ()) .And. ((!"1"$aWizard[1][6] .And. cEmpAnt==SM0->M0_CODIGO .And. FWGETCODFILIAL<=cFilAte) .Or. ("1"$aWizard[1][6] .And. Len(aLisFil)>0 .And. cEmpAnt==SM0->M0_CODIGO))}
Local	aAreaSM0		:=	SM0->(GetArea ())
Local	aLisFil			:= {}
                    
//Data
Local dDataDe	:=	CToD ("//")
Local dDataAte	:=	CToD ("//")

//Lógico
Local lRet 		:= .T.
Local lCancel	:= .F.

Private cLib	:= ""

//Ler opções da wizard 
dDataDe		:=	SToD(aWizard[1][1])
dDataAte	:=	SToD(aWizard[1][2])
cEmail		:=  aWizard[1][5]
cDir		:=	AllTrim (aWizard[1][3])
cFileDest	:=	AllTrim(cDir+aWizard[1][4])   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para Linux onde a barra e invertida                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetRemoteType() == 2 // REMOTE_LINUX  
	If (SubStr (cDir, Len (cDir), 1)<>"/")
		cDir	+=	"/"
	EndIf
Else
	If (SubStr (cDir, Len (cDir), 1)<>"\")
		cDir	+=	"\"
	EndIf
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifico se devo abrir a tela para fazer o processamento de multifiliais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If "1" $aWizard[1][6] 
	aLisFil  :=	MatFilCalc( .T. )
	If !Empty(aLisFil)
		cFilDe	:=	PadR("",FWGETTAMFILIAL)
		cFilAte	:=	Repl("Z",FWGETTAMFILIAL)
	Else
		MsgAlert(STR0033)	//"Nenhuma filial foi selecionada para o processamento. Será considerada a filial corrente."
		cFilDe			:=	cFilAnt
		cFilAte			:=	cFilAnt
	EndIf
Else
	cFilDe			:=	cFilAnt
	cFilAte			:=	cFilAnt
EndIF
	
//Verificar se o período informado pelo usuário é superior a um mês
aPerProc:=Periodos(dDataDe, dDataAte)

//Abre arquivo de trabalho
SPDGerTrb(1,@aArq,@cAlias)

//Processa registro 0000
Reg0000(@aReg0000, dDataDe, dDataAte)

//Processa radminegistro 0005
Reg0005(@aReg0005,cEmail)

//Inicia barra de processo com quantidade dos meses que serão processados.
If Type("oProcess")=="O"
	oProcess:Set1Progress(len(aPerProc))
	oProcess:Set2Progress(1)
Else
	ProcRegua(len(aPerProc))
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Irá processar informações e valores para cada período separadamente, conforme previsto no registro H100.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nContPer:=1 to len(aPerProc)
     

	DbSelectArea ("SM0")
	SM0->(DbGoTop ())
	SM0->(DbSeek (cEmpAnt+cFilDe, .T.))	//Pego a filial mais proxima 
	
	Do While Eval(bWhileSM0)
		cFilAnt := FWGETCODFILIAL
		
		If Len(aLisFil)>0 .And. cFilAnt <= cFilAte
	       nFilial := Ascan(aLisFil,{|x|x[2]==cFilAnt})
		   If nFilial==0 .Or. !(aLisFil[nFilial,1])  //Filial não marcada, vai para proxima
				SM0->( dbSkip() ) 
				Loop
			EndIf
		Else
			If "1"$aWizard[1][6]  //Somente faz skip se a opção de selecionar filiais estiver como Sim.
				 SM0->(dbSkip())
				 Loop
			EndIf		
		EndIf   	
		cPer	:=cvaltochar(Month(aPerProc[nContPer][1])) +"/"+ cvaltochar(year(aPerProc[nContPer][1]))    

		If Type("oProcess")=="O"
			oProcess:Inc1Progress(STR0011+cEmpAnt+"/"+cFilAnt + STR0013 + cPer )//"Processando Empresa: Período"
			oProcess:Inc2Progress(STR0012,STR0015 )//"Processando" "Buscando informações do estoque			
			If oProcess:Cancel()
				lCancel:=.T.
				Exit
			EndIf			
		Else
			IncProc(STR0011+cEmpAnt+"/"+cFilAnt + STR0013 + cPer)			
			//Controle do cancelamento da rotina
			If Interrupcao(@lEnd)
				lCancel:=.T.
				Exit
			EndIf
		EndIf
	
		If Type("oProcess")=="O"
			oProcess:Inc2Progress(STR0012,STR0015 )//"Processando" "Buscando informações do estoque
	
			//Controle do cancelamento da rotina
			If oProcess:Cancel()
				lCancel:=.T.
				Exit
			EndIf
		Else
			INcProc(STR0015)
			//Controle do cancelamento da rotina
			If Interrupcao(@lEnd)
				lCancel:=.T.
				Exit
			EndIf
		EndIf
		aTipo	:= ProcTipo()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄX¿
		//³Chama função disponibilizada pela equipe de materiais, codificada no SIGACUS³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄXÙ	
		RCPE_BLOCO (	aPerProc[nContPer][1],;
						aPerProc[nContPer][2],;
						@cAlias0210,;
						@cAlias0250,;
						@cAliasH200,;
						@cAliasH220,;
						@cAliasH230,;
						@cAliasH235,;
						@cAliasH250,;
						@cAliasH255,;
						@cAliasH260,;
						@cAliasH265,;
						@cAliasH270,;
						@cAliasH275,;                                     	
						@cAliasI100,;
						@cAliasI210,;
						.F.)
	
				
		//Coloco a quantidade de registros de registro H200	
		If Type("oProcess")=="O"
			oProcess:Set2Progress((cAliasH200)->(RecCount()))
		Else
			ProcRegua((cAliasH200)->(RecCount()))
		EndIf
	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Processa registr H100 do Período.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		IF (cAliasH200)->(RecCount()) > 0 .OR. (cAliasH220)->(RecCount())>0 .OR. (cAliasH230)->(RecCount())>0 ;
			.OR. (cAliasH250)->(RecCount()) > 0  .OR. (cAliasH270)->(RecCount()) > 0 
			nRelacH100:= RegH100(@aRegH100, aPerProc[nContPer][1], aPerProc[nContPer][2])	
		EndIF
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Processa registro H200 do período - controle Permanente do Estoque³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		DbSelectArea (cAliasH200)
		(cAliasH200)->(DbGoTop ())
		Do While !(cAliasH200)->(Eof ())
	
			If Type("oProcess")=="O"
				oProcess:Inc2Progress(STR0014,STR0016 +(cAliasH200)->COD_ITEM )//"Processando" //Produto		
				//Controle do cancelamento da rotina
				If oProcess:Cancel()
					lCancel:=.T.
					Exit
				EndIf
			Else
				IncProc(STR0016 +(cAliasH200)->COD_ITEM)
				//Controle do cancelamento da rotina
				If Interrupcao(@lEnd)
					lCancel:=.T.
					Exit
				EndIf
			EndIf
	
	 		RegH200(@aRegH200,@aReg0200,@aReg0205,@aReg0210,@aReg0220,@aReg0250,@aRegH260,@aRegH265,@aRegI100,cAliasH200,;
	 				cAliasI100,cAlias0210,cAlias0250,cAliasH260,nRelacH100,aPerProc[nContPer][1],aPerProc[nContPer][2])
					
			(cAliasH200)->(DbSkip()	)
			
		EndDo
	
		//Coloco a quantidade de registros de registro H220	
		If Type("oProcess")=="O"
			oProcess:Set2Progress((cAliasH220)->(RecCount()))
		Else
			ProcRegua((cAliasH220)->(RecCount()))
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Processa registro H220 do período - Outras Movimentações Internar entre Mercadorias³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea (cAliasH220)
		(cAliasH220)->(DbGoTop ())
		Do While !(cAliasH220)->(Eof ())
	
			If Type("oProcess")=="O"
				oProcess:Inc2Progress(STR0017,STR0016 +(cAliasH220)->COD_ITEM_O )//"Processando" //Produto		
				//Controle do cancelamento da rotina
				If oProcess:Cancel()
					lCancel:=.T.
					Exit
				EndIf
			Else
				IncProc(STR0016 +(cAliasH220)->COD_ITEM_O)
				//Controle do cancelamento da rotina
				If Interrupcao(@lEnd)
					lCancel:=.T.
					Exit
				EndIf
			EndIf
	
	 		RegH220(@aRegH220,@aReg0200,@aReg0205,@aReg0210,@aReg0220,@aReg0250,@aRegH260,@aRegH265,cAliasH220,;
	 				cAlias0210,cAlias0250,cAliasH260,nRelacH100,aPerProc[nContPer][1],aPerProc[nContPer][2]) 		
					
			(cAliasH220)->(DbSkip()	)
			
		EndDo	
	
		//Coloco a quantidade de registros de registro H230	
		If Type("oProcess")=="O"
			oProcess:Set2Progress((cAliasH230)->(RecCount()))
		Else
			ProcRegua((cAliasH230)->(RecCount()))
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Processa Registros H230 e H235 do período - Ordem de Produção ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea (cAliasH230)
		(cAliasH230)->(DbGoTop ())
		Do While !(cAliasH230)->(Eof ())
			//Irá gerar 0200, 0250 e H260		
			RegH230(@aRegH230, @aRegH235, @aRegH260,@aRegH265, @aReg0200,@aReg0205,@aReg0210,@aReg0220, @aReg0250,cAlias0250, ;
					cAliasH230 ,cAliasH235, cAliasH260,cAlias0210,cAlias0250, nRelacH100,dDataDe,dDataAte)		
			(cAliasH230)->(DbSkip()	)		
		EndDo
	
		//Coloco a quantidade de registros de registro H250	
		If Type("oProcess")=="O"
			oProcess:Set2Progress((cAliasH250)->(RecCount()))
		Else
			ProcRegua((cAliasH250)->(RecCount()))
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Processa Registros H250 e H255 do período - Industrialização efetuadas por ternceiros.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea (cAliasH250)
		(cAliasH250)->(DbGoTop ())
		Do While !(cAliasH250)->(Eof ())	        					
	
			If Type("oProcess")=="O"
				oProcess:Inc2Progress(STR0018,STR0016 +(cAliasH250)->COD_ITEM)//"Processando" //Produto					
				//Controle do cancelamento da rotina
				If oProcess:Cancel()
					lCancel:=.T.
					Exit
				EndIf
			Else
				IncProc(STR0016 +(cAliasH250)->COD_ITEM)
				//Controle do cancelamento da rotina
				If Interrupcao(@lEnd)
					lCancel:=.T.
					Exit
				EndIf
			EndIf
	
			RegH250(@aRegH250, @aRegH255, @aRegH260,@aRegH265, @aReg0200,@aReg0205,@aReg0220,@aReg0250, @aReg0210,cAlias0210, ;
					cAliasH250,cAlias0250,cAliasH260,cAliasH255,nRelacH100,dDataDe,dDataAte)								
			
			(cAliasH250)->(DbSkip()	)
			
		EndDo	


		//Coloco a quantidade de registros de registro H250	
		If Type("oProcess")=="O"
			oProcess:Set2Progress((cAliasH270)->(RecCount()))
		Else
			ProcRegua((cAliasH270)->(RecCount()))
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Processa Registros H270 e H275 - Produção - acertos de Erro de apontamento.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea (cAliasH270)
		(cAliasH270)->(DbGoTop ())
		Do While !(cAliasH270)->(Eof ())	        									
			
	
			If Type("oProcess")=="O"
				oProcess:Inc2Progress(STR0020,STR0016 +(cAliasH270)->COD_ITEM)//"Processando" //Produto					
				//Controle do cancelamento da rotina
				If oProcess:Cancel()
					lCancel:=.T.
					Exit
				EndIf
			Else
				IncPRoc(STR0016 +(cAliasH270)->COD_ITEM)
				//Controle do cancelamento da rotina
				If Interrupcao(@lEnd)
					lCancel:=.T.
					Exit
				EndIf
			EndIf

			RegH270(@aRegH270,@aRegH275,@aReg0200,@aReg0205,@aReg0210,@aReg0220,@aReg0250,@aRegH260,@aRegH265,cAlias0210,;
					cAliasH270,cAliasH275,cAlias0250,cAliasH260,nRelacH100,dDataDe,dDataAte ) 							
			
			(cAliasH270)->(DbSkip()	)		
		EndDo 
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificação para gerar ou não o bloco I, pois somente poderá ser gerado I200 se houver ao menos algum I210 para o período.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea(cAliasI210)
		(cAliasI210)->(DbGotop())
		
		If !(cAliasI210)->(EOF())		
	

			If Type("oProcess")=="O"
				oProcess:Inc2Progress(STR0020,STR0016 +(cAliasI210)->COD_ITEM)//"Processando" //Produto					
				//Controle do cancelamento da rotina
				If oProcess:Cancel()
					lCancel:=.T.
					Exit
				EndIf
			Else
				IncProc(STR0016 +(cAliasI210)->COD_ITEM)
				//Controle do cancelamento da rotina
				If Interrupcao(@lEnd)
					lCancel:=.T.
					Exit
				EndIf
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gera registro I200 para o período³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			nRelacI200:= RegI200(@aRegI200, aPerProc[nContPer][1], aPerProc[nContPer][2])
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Processa valores do registro I210 - Apuração de Custos - Contabilidade de Custos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			Do while !(cAliasI210)->(EOF())
				
			If Type("oProcess")=="O"
				oProcess:Inc2Progress(STR0020,STR0016 +(cAliasI210)->COD_ITEM)//"Processando" //Produto					
				//Controle do cancelamento da rotina
				If oProcess:Cancel()
					lCancel:=.T.
					Exit
				EndIf
			Else
				IncProc(STR0016 +(cAliasI210)->COD_ITEM)
				//Controle do cancelamento da rotina
				If Interrupcao(@lEnd)
					lCancel:=.T.
					Exit
				EndIf
			EndIf

			RegI210(@aRegI210,@aReg0200,@aReg0205,@aReg0210,@aReg0220,@aReg0250,@aRegH260,@aRegH265,@aRegI100,cAliasI210,nRelacI200,;
					cAlias0210,cAlias0250,cAliasH260,nRelacH100,dDataDe,dDataAte)				
					
				(cAliasI210)->(DbSkip())	
			EndDO
		EndIF
		
		SM0->(DbSkip ())	
	EndDo

	RestArea(aAreaSM0)
	cFilAnt := FWGETCODFILIAL
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³###Termina de processar registros do período###.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
Next nCotper

//Grava registro 0000
GrvRegTrS (cAlias,, aReg0000)

//Grava registro 0005
GrvRegTrS (cAlias,, aReg0005)

//Gravação dos registro do bloco H
SPEDRegs(cAlias,{aRegH100,aRegH200,{aRegH220,1},{aRegH230,1},aRegH235,{aRegH250,1},aRegH255,{aRegH260,1},aRegH265,{aRegH270,1},aRegH275})

//Gravação dos registro 0200 e 0220
GrRegDep(cAlias,aReg0200,aReg0220,.F.,,,,.T.)

//Gravação do registro 0210
GrRegDep(cAlias,aReg0200,aReg0210,.T.,,,,.T.)

//Gravação do registro 0250
GrvRegTrS (cAlias,, aReg0250)

//Gravação do registro I100
GrvRegTrS (cAlias,, aRegI100)

//Gravação dos registros I200/I210
GrRegDep(cAlias,aRegI200,aRegI210,.F.,,,,.T.)

GrvIndMov (cAlias) 

If Type("oProcess")=="O"
	oProcess:Inc1Progress(STR0028,"" )//"Gravando informações no arquivo texto"		
	oProcess:Inc2Progress("","" )//"Processando"			
EndIf

If Type("oProcess")=="O"
	//Controle do cancelamento da rotina
	If !oProcess:Cancel()
		OrgTxt (cAlias, cFileDest, @nRetCpy)
	EndIf
EndIF
nTotLin:= (cAlias)->(RecCount())
SPDGerTrb(2,@aArq,@cAlias)
//Montar Wizard, processar função de Materiais, e ir chamando as funções secundárias para ir processando registros.

If Type("oProcess")=="O"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Condicao implementada para controlar os numeros apresentadas na tela³
	//³  de processamento da rotina, os detalhes.                          ³
	//³Ao final do processamento, para este caso da funcao, atualizo altero³
	//³  o tratamento de registros lidos, pois a funcao utiliza bastante   |		
	//³  a funcao SPDRePorNf e ela nao tem o controle de soma da variavel  ³		
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oProcess:Inc1Progress(STR0008,STR0029 + " " + cFileDest + " " + STR0030)	 // "Gerando arquivo texto"
	oProcess:SetDetProgress(STR0031,nTotLin,;		//"Total de registros do periodo solicitado"
			STR0032,0,;	
			STR0032,0,;	
			STR0032,0)	
EndIf




If Type("oProcess")=="O"

	oProcess:Set1Progress(1)
	oProcess:Inc1Progress(STR0024,)//"Finalizando Processamento"
	oProcess:Set2Progress(1)
	oProcess:Inc2Progress("","")
EndIf

getRemoteType(@cLib)
qOut(cLib)
If (File(cFileDest) .Or. nRetCpy == 0) .AND. !lCancel
	if "QT" $ cLib
		MsgInfo(OemToAnsi(STR0029 + " " + cFileDest + " " + STR0030)) //"Arquivo "###" gerado com sucesso!"
	elseIf "HTML" $ cLib
		MsgInfo(OemToAnsi(STR0029 + " " + STR0030)) //"Arquivo "###" gerado com sucesso!"
	endIf
Else
	MsgAlert(OemToAnsi(STR0025)) //"Não foi possível gerar o arquivo!"
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0000
Função para geração do registro 0000, que é abertura do arquivo magnético, com
informações do SIGAMAT.EMP. Será gerado um registro por arquovo texto.

@param	aReg0000	-> Array com informações do registro 0000
		dDtIni		-> Data inicial da geração do arquivo
		dDtFin		-> Data final da geração do arquivo
		nResolucao	-> Número da resolução, informada na wizard pelo usuário
		
@return Nil
			
@author Erick Dias 
@since  15/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Reg0000(aReg0000, dDtIni, dDtFin)

Local nPos 			:= 0                                                                                  
Local cCodMun		:= Iif(Len(Alltrim(SM0->M0_CODMUN))<=5,UfCodIBGE(SM0->M0_ESTENT),"")+SM0->M0_CODMUN

aAdd(aReg0000, {})
nPos	:=	Len (aReg0000)
aAdd (aReg0000[nPos], "0000")			//01-REG
aAdd (aReg0000[nPos], "LFMG")  			//02-LFMG
aAdd (aReg0000[nPos], 3884) 		   	//03-NUM_RES
aAdd (aReg0000[nPos], dDtIni)  			//04-DT_INI
aAdd (aReg0000[nPos], dDtFin)  			//05-DT_FIN
aAdd (aReg0000[nPos], SM0->M0_NOMECOM) //06-NOME
aAdd (aReg0000[nPos], SM0->M0_CGC)  	//07-CNPJ
aAdd (aReg0000[nPos], SM0->M0_INSC)  	//08-IE
aAdd (aReg0000[nPos], cCodMun)  		//09-COD_MUN
aAdd (aReg0000[nPos], SM0->M0_ESTENT)  //10-UF

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0005
Função para geração do registro 0005, que é abertura do arquivo magnético, com
informações do SIGAMAT.EMP. Será gerado um registro por arquovo texto.

@param	aReg0005 -> Array com informações do registro 0005  	
		cEmail	 -> Email docontribuinte, informado na wizard.. 	
		
@return Nil
			
@author Erick Dias 
@since  15/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Reg0005(aReg0005, cEmail)

Local nPos 		:= 0
Local cNomeFant	:= SM0->M0_FILIAL
Local cNum		:= Iif(!Empty(FisGetEnd(SM0->M0_ENDENT,SM0->M0_ESTENT)[2]),FisGetEnd(SM0->M0_ENDENT,SM0->M0_ESTENT)[3],"SN")
Local cCompl	:= SPEDConType(Iif(!Empty(SM0->M0_COMPENT),SM0->M0_COMPENT,FisGetEnd(SM0->M0_ENDENT,SM0->M0_ESTENT)[4]))

aAdd(aReg0005, {})
nPos	:=	Len (aReg0005)
aAdd (aReg0005[nPos], "0005")													 	//01-REG
aAdd (aReg0005[nPos], cNomeFant)	   											 	//02-FANTASIA
aAdd (aReg0005[nPos], SPEDConType(SM0->M0_CEPENT))    								//03-CEP
aAdd (aReg0005[nPos], SPEDConType(FisGetEnd(SM0->M0_ENDENT,SM0->M0_ESTENT)[1]))	//04-END
aAdd (aReg0005[nPos], cNum)  													 	//05-NUM
aAdd (aReg0005[nPos], cCompl) 														//06-COMPL
aAdd (aReg0005[nPos], SPEDConType(SM0->M0_BAIRENT))  								//07-BAIRRO
aAdd (aReg0005[nPos], SPEDConType(SPEDVldIE(SM0->M0_TEL)) )  						//08-FONE
aAdd (aReg0005[nPos], cEmail)  														//09-EMAIL

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0200
Função para geração do registro 0200, 0205, 0210 identificando os produtos que serão utilizados nos
bloco H, 0  e I.

@param 	aReg0200	->Array com informações do registro 0200  
		aReg0205	->Array com informações do registro 0205 
		aReg0210	->Array com informações do registro 0210 
		aReg0250	->Array com informações do registro 0250 
		aRegH260	->Array com informações do registro H260 
		cAlias0210	->Alias da tabela temporária com informações de 0210
		cAlias0250  ->Alias da tabela temporária com informações de 0205
		cAliasH260  ->Alias da tabela temporária com informações de H260
		cCodPro		->Código do produto que será processado em 0200   
		cFil0250	->xFilial para buscar informações na tabela temporária 0250  
		nRelacH100  ->Número de relacionamento com H100 pai
		dDataDe     ->Data de início do período
		dDataAte	->Data final do período  
		lGera0210 	->indica se irá ou não gerar 0210
		
@return cCod0200	-> Código do produto processado e gravado em 0200
			
@author Erick Dias 
@since  15/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Reg0200(aReg0200,aReg0205,aReg0210,aReg0220,aReg0250,aRegH260,aRegH265,cAlias0210,cAlias0250,cAliasH260,cCodPro,cFil0250,;
						nRelacH100,dDataDe,dDataAte,lGera0210,cCodInsu,cTipo) 						

Local nPos 		:= 0
Local cCod0200	:= ""
Local cUnid		:= ""

Default lGera0210	:= .T.

IF !Empty(cCodPro)

	cCod0200	:= cCodPro	
	//Se o produto já existir não será processado
	nPos := aScan(aReg0200, {|aX| aX[2] == cCod0200})
	
	If nPos == 0
		IF SPEDSeek("SB1",,xFilial("SB1")+cCodPro)
			cTipo	:= TpProd(SB1->B1_TIPO)		
			aAdd(aReg0200, {})
			nPos	:=	Len (aReg0200)	
			aAdd (aReg0200[nPos], "0200") 			//01-REG
			aAdd (aReg0200[nPos], cCod0200)			//02-COD_ITEM
			aAdd (aReg0200[nPos], SB1->B1_DESC)		//03-DESCR_ITEM
			aAdd (aReg0200[nPos], cTipo)			//04-TIPO_ITEM
			aAdd (aReg0200[nPos], SB1->B1_POSIPI)  	//05-COD_NCM
			aAdd (aReg0200[nPos], SB1->B1_EX_NCM) 	//06-EX_IPI   			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Processa unidade de medida no registro 0250.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Reg0250(@aReg0250, cAlias0250, SB1->B1_UM ,cFil0250)		

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Processa alterações de descrição e NCM do produto no registro 0205.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Reg0205(@aReg0205,cCodPro,dDataDe,dDataAte,nPos)
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Buscar registro no alias 0210 e gerar 0210 para como registros filhos deste 0200  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			IF lGera0210  .AND. (cAlias0210)->(MsSeek(xFilial("SD3")+cCodPro))
				Do While !(cAlias0210)->(Eof()) .AND. (cAlias0210)->COD_ITEM ==cCodPro
					cCodInsu:=Reg0210(@aReg0210,@aRegH260,@aRegH265,@aReg0200,@aReg0220,@aReg0250,cAlias0210,cAlias0250,cAliasH260,nPos,nRelacH100)						
					(cAlias0210)->(DbSkip())							
				EndDo				
			EndIF			
			
		EndIF
	EndIF 
EndIF

Return (cCod0200)

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0205
Função para processar registro 0205, considerando o histótico de alterações do produto
na tabela AIF. (MV_HISTTAB)

@param	aReg0205 	->Array do registro 0205
		cProd  		->Produto que será processado	
		dDataDe		->Data inicial do período	
		dDataAte	->Data final do período    
		nRelac0200  ->relacionamento com 0200 pai
		
@return Nil
			
@author Erick Dias 
@since  15/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Reg0205(aReg0205,cProd,dDataDe,dDataAte,nRelac0200)

Local nPos 		:= 0 
Local nX		:= 0
Local aAuxDesc	:= {} 
Local aHist		:= {}
Local cDescProd	:= ""
Local dDataFinal:= ctod("  /  /  ")
Local dDataInici:= ctod("  /  /  ")
Local cNcm		:= ""
Local cExIpi	:= ""

//Busca histórico de alterações do produto. 
aHist := MsConHist("SB1","","",dDataDe,dDataAte,cProd)

If Len(aHist) > 0
	//Passando para um array auxiliar os arrays que são do campo B1_DESC, para ordenar corretamente por DATA e HORA de alteração
	For nX := 1 To Len(aHist)
		If Alltrim(aHist[nX][1]) $ "B1_DESC"
			aAdd(aAuxDesc,aHist[nX])
		EndIf 				
	Next nX

	If len(aAuxDesc) >0
		//Ordenando descrescentemente o array aAuxDesc de acordo com DATA e HORA de alteração
		aAuxDesc := aSort(aAuxDesc,,,{|x,y| Val(Alltrim(dTOs(x[3])))+HoraToInt(Alltrim(x[4])) > Val(Alltrim(dTOs(y[3])))+HoraToInt(Alltrim(y[4])) })
		
		//Atribuindo a variavel cDescProd o valor da 'DESCRIçãO ANTERIOR DO PRODUTO' da ultima alteração
		cDescProd := aAuxDesc[1][2]
		
		//Atribuindo a ultima data de alteração a variavel dDataFinal
		dDataFinal := aAuxDesc[1][3]
		If Len(aAuxDesc)==1
			//Atribuindo a data da criação do produto a variavel dDataInici por ter efetuado uma alteração do produto
			dbSelectArea("SB1")
			dbSetOrder(1)
			If MsSeek(xFilial("SB1")+Substr(cProd,1,TamSx3("B1_COD")[1]))
				TcSetField(cAliasSB1,"B1_DATREF","D",8,0)
				dDataInici := (cAliasSB1)->B1_DATREF
			EndIf
			If Empty(dDataInici)
				dDataInici := aAuxDesc[1][3]
			Endif
		Else
			//Atribuindo a penultima data de alteração a variavel dDataInici independente se houve alteracao ou não no mesmo dia
			dDataInici := aAuxDesc[2][3]
		Endif
	EndIf
	//tratamento na geracao do registro 0205 - Alteracao do Item quando um item for alterado na data final do arquivo do Sped Fiscal
	If dDataFinal <= dDataAte		
		aAdd(aReg0205, {})
		nPos	:=	Len (aReg0205)
		aAdd (aReg0205[nPos], nRelac0200) 	//Relação com registro pai 0200
		aAdd (aReg0205[nPos], "0205") 		//01-REG
		aAdd (aReg0205[nPos], dDataInici) 	//02-DT_INI
		aAdd (aReg0205[nPos], dDataFinal)	//03-DT_FIN
		aAdd (aReg0205[nPos], cDescProd)	//04-DESC_ANT_ITEM
		aAdd (aReg0205[nPos], cNcm) 	 	//05-COD_NCM
		aAdd (aReg0205[nPos], cExIpi) 		//06-EX_IPI 
	EndIf
EndIf  

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0210
Função para processar registro 0210, considerando as informações obtidas através da equipe de Materiais.

@param	aReg0200	->Array do registro 0200 
		aReg0250	->Array do registro 0250 
		cAlias0210	->Alias da tabela 0210
		cAliasH260  ->Alias da tabela H260
		nRelacPai   ->relacionamento com registro 0200 pai
		nRelacH100  ->relacionamento com registro H100 pai
		
@return Nil
			
@author Erick Dias 
@since  15/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Reg0210(aReg0210,aRegH260,aRegH265,aReg0200,aReg0220,aReg0250,cAlias0210,cAlias0250,cAliasH260,nRelacPai,nRelacH100)

Local nPos 			:= 0 
Local cTipo			:= ""
Local cCodFase		:= ""           
Local cCodProd		:= Reg0200(@aReg0200,{},{},@aReg0220, @aReg0250,aRegH260,aRegH265,cAlias0210,cAlias0250,cAliasH260,(cAlias0210)->COD_I_COMP,(cAlias0210)->ALIAS,nRelacH100,,, .F.,,@cTipo)  
Local cUnidCom		:= IIF(SPEDSeek("SB1",,xFilial("SB1")+(cAlias0210)->COD_I_COMP),SB1->B1_UM,(cAlias0210)->UNID_COMP) //Busca unidade de medida do componente conforme validação do importador 
Local cQtdMin		:= alltrim(Transform((cAlias0210)->QTD_C_MIN,"@E 999999999999.999999"))
Local cQtdMax		:= alltrim(Transform((cAlias0210)->QTD_C_MAX,"@E 999999999999.999999"))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procura no H260 linhas com o mesmo produto do 0210 para encontrar a fase³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  (cAliasH260)->(MsSeek (xFilial("SG2")+(cAlias0210)->COD_ITEM))
	cCodFase:=RegH260(@aRegH260, cAliasH260, nRelacH100,aRegH265)	
EndIF

aAdd(aReg0210, {})
nPos	:=	Len (aReg0210)    
aAdd (aReg0210[nPos], nRelacPai)  					//01-REG
aAdd (aReg0210[nPos], "0210")  						//01-REG
aAdd (aReg0210[nPos], (cAlias0210)->UNID_ITEM) 	//02-UNID_ITEM 			- Gera registro 0250 - verificar se é importado
aAdd (aReg0210[nPos], cCodProd)						//03-COD_ITEM_COMP      - Gera registro 0200
aAdd (aReg0210[nPos], cQtdMin)						//04-QTD_COMP_MIN
aAdd (aReg0210[nPos], cQtdMax)  					//05-QTD_COMP_MAX
aAdd (aReg0210[nPos], cUnidCom)					 	//06-UNID_COMP          - Gera registro 0250
aAdd (aReg0210[nPos], cCodFase) 					//07-COD_FASE           - Gera registro H260

Return ("")

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0220
Função para processar registro 0220

@param  	
		
@return Nil
			
@author Erick Dias 
@since  15/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Reg0220(aReg0220,aReg0250, nRelacPai, cUnidTest, cCodItOrim, cUnidOrig,nFatConv)

Local nPos 	:= 0 

nPos:= aScan(aReg0220,{|aX| aX[1]==nRelacPai .AND. aX[3] == cUnidTest .AND. aX[4] ==cCodItOrim .AND. aX[5]==cUnidOrig .AND.;
						 aX[6]== alltrim(Transform(nFatConv,"@E 999999999999.999999"))})
If nPos == 0
	aAdd(aReg0220, {})
	nPos	:=	Len (aReg0220)
	
	aAdd (aReg0220[nPos], nRelacPai)  	//01-Relacionamento com registro pai 0200
	aAdd (aReg0220[nPos], "0220")  		//01-REG
	aAdd (aReg0220[nPos], cUnidTest) 	//02-UNID_EST
	aAdd (aReg0220[nPos], cCodItOrim)	//03-COD_ITEM_ORIG
	aAdd (aReg0220[nPos], cUnidOrig)	//04-UNID_ORIG
	aAdd (aReg0220[nPos], alltrim(Transform(nFatConv,"@E 999999999999.999999")))  	//05-FAT_CONV
	
	//Irá gerar registro 0250 para a unidade de edidade de origem 
	Reg0250(@aReg0250,,cUnidOrig,,.T.)
EndIF

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Reg0250
Função para processar registro 0250

@param 	aReg0250 	-> Array com informações do registro 0250
		cAlias0250  -> Alias da tabela temporária 0250
		cUm			-> Unidade de medida que será processada em 0250    
		cFil0250    -> Código da tabela para fazer seek na tabela 0250.	 	
		
@return Nil
			
@author Erick Dias 
@since  15/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Reg0250(aReg0250,cAlias0250,cUm,cFil0250,lSAH)

Local nPos 		:= 0 

Default lSAH	:= .F. //Define se irá buscar informações da SAH

IF (aScan(aReg0250, {|aX| aX[2] == cUm}))==0 
	IF !lSAH
		IF (cAlias0250)->(MsSeek (xFilial(cFil0250)+cUm))
			aAdd(aReg0250, {})
			nPos	:=	Len (aReg0250)	
			aAdd (aReg0250[nPos], "0250")  					//01-REG
			aAdd (aReg0250[nPos], (cAlias0250)->UNID) 		//02-UNID
			aAdd (aReg0250[nPos], (cAlias0250)->DESCR)		//03-DESCR
			aAdd (aReg0250[nPos], (cAlias0250)->TIPO_UNI)	//04-TIPO_UNIDF
		EndIF	
	ElseIF SAH->(MsSeek (xFilial ("SAH")+cUm))
		aAdd(aReg0250, {})
		nPos	:=	Len (aReg0250)		
		aAdd (aReg0250[nPos], "0250")					//01 - REG
		aAdd (aReg0250[nPos], cUm)						//02 - UNI
		aAdd (aReg0250[nPos], SAH->AH_DESCPO)			//03 - DESCR
		aAdd (aReg0250[nPos], 'S')						//04-TIPO_UNIDF
	
	EndIF
EndIF
	
Return
        
//-------------------------------------------------------------------
/*/{Protheus.doc} RegH100
Função que irá processar informações do registro H100 - Período de Apuração do ICMS

@param  aRegH100	-> Registro com informações do registro H100
		dDtIni		-> Data inicial do período processado
		dDtFin  	-> Data final do período processado
		
@return nPos		-> Número da posição do array para gravação posterior dos registros filhos.
			
@author Erick Dias 
@since  15/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegH100(aRegH100, dDtIni, dDtFin)

Local nPos	:= 0

nPos	:=  aScan(aRegH100,{|aX| aX[2] == dDtIni .AND. aX[3] == dDtFin} )
If nPos	== 0
	aAdd(aRegH100, {})
	nPos	:=	Len (aRegH100)
	aAdd (aRegH100[nPos], "H100")	//01 - REG
	aAdd (aRegH100[nPos], dDtIni)	//02 - DT_INI
	aAdd (aRegH100[nPos], dDtFin)	//03 - DT_FIN
EndIF

Return (nPos)

//-------------------------------------------------------------------
/*/{Protheus.doc} RegH200
Função que irá processar informações do registro H200 - Controle Permanente de Estoque

@param 	aRegH200	-> Array com informações do registro H200 - Controle permanente de Estoque
		aReg0200	-> Array com informações do registro 0200 - Produto 	
		aReg0205	-> Array com informações do registro 0205 - Alterações do produto  
		aReg0210	-> Array com informações do registro 0210 - Consumo Específico
		aReg0250	-> Array com informações do registro 0250 - Unidade de medida  
		aRegH260	-> Array com informações do registro H260 - Fase
		aRegI100	-> Array com informações do registro I100 - Centro de Custo
		cAliasH200  -> Alias da tabela temporária do H200
		cAliasI100  -> Alias da tabela temporária do I100 
		cAlias0210  -> Alias da tabela temporária do 0210 
		cAlias0250  -> Alias da tabela temporária do 0250 
		cAliasH260  -> Alias da tabela temporária do H260
		nRelacH100  -> Alias da tabela temporária do H100
		dDataDe     -> Data inicial do período processado
		dDataAte    -> data final do período processado
		
@return Nil
			
@author Erick Dias 
@since  15/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegH200(aRegH200,aReg0200,aReg0205,aReg0210,aReg0220,aReg0250,aRegH260,aRegH265,aRegI100,cAliasH200,cAliasI100,;
						cAlias0210,cAlias0250,cAliasH260,nRelacH100,dDataDe,dDataAte)
Local nPos 			:= 0  
Local nCapacArma	:= Iif((cAliasH200)->IND_OPE=="0",(cAliasH200)->CAPAC_ARMZ,"")
Local cCodProd		:= Reg0200(@aReg0200,@aReg0205,@aReg0210,@aReg0220,@aReg0250,@aRegH260,@aRegH265,cAlias0210,cAlias0250,cAliasH260,;
							  (cAliasH200)->COD_ITEM,(cAliasH200)->ALIAS,nRelacH100,dDataDe,dDataAte)  

//Verificar antes se o produto já existe em H200 para incluir ou somar o campo 5-quantidade .

nPos:= aScan(aRegH200,{|aX| aX[3] == (cAliasH200)->DT_MOV .AND. aX[4]==cCodProd .AND. aX[7]==(cAliasH200 )->UNID .AND. aX[8] == (cAliasH200)->IND_OPE .AND. ;
						aX[9] == (cAliasH200)->TIPO_MOV .AND. aX[10] == (cAliasH200)->IND_DOC_OP  .AND. aX[11] == (cAliasH200)->COD_CCUS .AND. aX[1] == nRelacH100 }) 

If nPos == 0
	aAdd(aRegH200, {})
	nPos	:=	Len (aRegH200)
	aAdd (aRegH200[nPos], nRelacH100)				 			//Relação com registro pai H100
	aAdd (aRegH200[nPos], "H200")					   			//01 - REG
	aAdd (aRegH200[nPos], (cAliasH200)->DT_MOV)				//02 - DT_MOV
	aAdd (aRegH200[nPos],  cCodProd)		  					//03 - COD_ITEM - gera registro 0200
	aAdd (aRegH200[nPos], (cAliasH200)->VL_UNIT)				//04 - VL_UNIT
	aAdd (aRegH200[nPos], (cAliasH200)->QTD)					//05 - QTD
	aAdd (aRegH200[nPos], (cAliasH200 )->UNID)					//06 - UNID - gera registro 0220
	aAdd (aRegH200[nPos], (cAliasH200)->IND_OPE)				//07 - IND_OPE
	aAdd (aRegH200[nPos], (cAliasH200)->TIPO_MOV)				//08 - TIPO_MOV
	aAdd (aRegH200[nPos], (cAliasH200)->IND_DOC_OP)			//09 - IND_DOC_OPE
	aAdd (aRegH200[nPos], (cAliasH200)->COD_CCUS)				//10 - COD_CCUS - gera registro I100
	aAdd (aRegH200[nPos], (cAliasH200)->FINALID)				//11 - FINALIDAD
	aAdd (aRegH200[nPos], nCapacArma)		   					//12 - CAPAC_ARMAZ 
Else
	aRegH200[nPos][6] +=(cAliasH200)->QTD 						//05 - QTD
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca na tabela temporária de centro de custo, o centro de custo utilizado no registro H200³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF (cAliasI100)->(MsSeek (xFilial((cAliasH200)->ALIAS)+(cAliasH200)->COD_CCUS))
	RegI100(@aRegI100, cAliasI100)
EndIF

Return    

//-------------------------------------------------------------------
/*/{Protheus.doc} RegH220
Função que irá processar informações do registro H220 - OUTRAS MOVIMENTAÇÕES INTERNAS

@param 	aRegH220	-> Array com informações do registro H220 - Outras movimentações estoque
		aReg0200	-> Array com informações do registro 0200 - Produto 	
		aReg0205	-> Array com informações do registro 0205 - Alterações do produto  
		aReg0210	-> Array com informações do registro 0210 - Consumo Específico
		aReg0250	-> Array com informações do registro 0250 - Unidade de medida  
		aRegH260	-> Array com informações do registro H260 - Fase
		aRegI100	-> Array com informações do registro I100 - Centro de Custo
		cAliasH220  -> Alias da tabela temporária do H220
		cAlias0210  -> Alias da tabela temporária do 0210 
		cAlias0250  -> Alias da tabela temporária do 0250 
		cAliasH260  -> Alias da tabela temporária do H260
		nRelacH100  -> Alias da tabela temporária do H100
		dDataDe     -> Data inicial do período processado
		dDataAte    -> data final do período processado
		
@return Nil
			
@author Erick Dias 
@since  15/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegH220(aRegH220,aReg0200,aReg0205,aReg0210,aReg0220,aReg0250,aRegH260,aRegH265,cAliasH220,;
						cAlias0210,cAlias0250,cAliasH260,nRelacH100,dDataDe,dDataAte)				

Local nPos 		:= 0
local nPos0200	:= 0
Local cProdO	:= Reg0200(@aReg0200,@aReg0205,@aReg0210,@aReg0220,@aReg0250,@aRegH260,@aRegH265,cAlias0210,cAlias0250,cAliasH260,;
						  (cAliasH220)->COD_ITEM_O ,(cAliasH220)->ALIAS,nRelacH100,dDataDe,dDataAte)  
Local cProdD	:= Reg0200(@aReg0200,@aReg0205,@aReg0210,@aReg0220,@aReg0250,@aRegH260,@aRegH265,cAlias0210,cAlias0250,cAliasH260,;
						  (cAliasH220)->COD_ITEM_D,(cAliasH220)->ALIAS,nRelacH100,dDataDe,dDataAte)  

nPos:= aScan (aRegH220,{|aX| aX[1] ==nRelacH100 .AND. aX[3] ==(cAliasH220)->DT_MOV .AND. aX[4] ==cProdO  .AND. aX[6] ==cProdD })

IF nPos ==0

	aAdd(aRegH220, {})
	nPos	:=	Len (aRegH220)
	aAdd (aRegH220[nPos], nRelacH100)					//Relação com registro pai H100
	aAdd (aRegH220[nPos], "H220")					   	//01 - REG
	aAdd (aRegH220[nPos], (cAliasH220)->DT_MOV)		//02 - DT_MOV
	aAdd (aRegH220[nPos], cProdO)						//03 - COD_ITEM_ORI
	aAdd (aRegH220[nPos], (cAliasH220)->UNID_ORI)		//04 - UNID_ORI
	aAdd (aRegH220[nPos], cProdD) 						//05 - COD_ITEM_DEST
	aAdd (aRegH220[nPos], (cAliasH220)->UNID_DES )	//06 - UNID_DEST
	aAdd (aRegH220[nPos], (cAliasH220)->QTD)			//07 - QTD 
Else
	aRegH220[nPos][8] +=(cAliasH220)->QTD
EndIF 

nPos0200:= aScan(aReg0200,{|aX| aX[2] == cProdO })
//Posiciona no produto do insumo para buscar unidade de medida do insumo		//
IF nPos0200 > 0 .AND. SPEDSeek("SB1",,xFilial("SB1")+cProdO)
	//Grava registro 0220 com unidade de medida do produto pai e do insumo
	Reg0220(@aReg0220,@aReg0250, nPos0200,(cAliasH220)->UNID_ORI, cProdO, (cAliasH220)->UNID_DES,1)
EndIF

nPos0200:= aScan(aReg0200,{|aX| aX[2] == cProdD })
//Posiciona no produto do insumo para buscar unidade de medida do insumo		//
IF nPos0200 > 0 .AND. SPEDSeek("SB1",,xFilial("SB1")+cProdD)
	//Grava registro 0220 com unidade de medida do produto pai e do insumo
	Reg0220(@aReg0220,@aReg0250, nPos0200,(cAliasH220)->UNID_DES, cProdO, (cAliasH220)->UNID_ORI,1)
EndIF

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} RegH230
Função que irá processar informações do registro H230 - ORDEM DE PRODUÇÃO - ITENS PRODUZIDOS

@param	aRegH230	->Array registro H230 
		aRegH235	->Array registro H235  
		aRegH260	->Array registro H260 
		aReg0200    ->Array registro 0200   
		aReg0205 	->Array registro 0205 
		aReg0210	->Array registro 0210 
		aReg0250  	->Array registro 0250 
		cAlias0250  ->Alias tabela 0250
		cAliasH230  ->Alias tabela H230
		cAliasH235  ->Alias tabela H235
		cAliasH260  ->Alias tabela H260
		cAlias0210	->Alias tabela 0210
		cAlias0250	->Alias tabela 0250
		nRelacH100  ->Relacionamento com registro pai H100
		dDataDe     ->Data do início do período
		dDataAte    -> Data final do período		
		
@return Nil
			
@author Erick Dias 
@since  15/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegH230(aRegH230,aRegH235,aRegH260,aRegH265,aReg0200,aReg0205,aReg0210,aReg0220,aReg0250,cAlias0250,;
						cAliasH230,cAliasH235,cAliasH260,cAlias0210,cAlias0250,nRelacH100,dDataDe,dDataAte)				

Local nPos 		:= 0
Local cCodFase	:= ""
Local cSegUni	:= ""
Local nPos0200	:= 0
Local nConv		:= 0
Local cCod0220	:= ""
Local cCodProd	:= Reg0200(@aReg0200,@aReg0205,@aReg0210,@aReg0220,@aReg0250,@aRegH260,@aRegH265,cAlias0210,cAlias0250,cAliasH260,;
						  (cAliasH230)->COD_ITEM,(cAliasH230)->ALIAS,nRelacH100,dDataDe,dDataAte)  

//Procura no H260 linhas com o mesmo produto do H230 para encontrar a fase
If (cAliasH260)->(MsSeek (xFilial("SG2")+(cAliasH230)->COD_ITEM))
	cCodFase:=RegH260(@aRegH260, cAliasH260, nRelacH100,@aRegH265)	
EndIF

nPos := aScan(aRegH230,{|aX|  aX[1] == nRelacH100 .AND. aX[3] ==(cAliasH230)->DT_INI_OP .AND. aX[4] == (cAliasH230)->DT_FIN_OP .AND. aX[5] == (cAliasH230)->COD_DOC_OP;
										.AND. aX[6] == cCodprod .AND. aX[7] == (cAliasH230)->UNID .AND. aX[9] == cCodFase})

IF nPos == 0
	aAdd(aRegH230, {})
	nPos	:=	Len (aRegH230)
	aAdd (aRegH230[nPos], nRelacH100)					//Relação com registro pai H100
	aAdd (aRegH230[nPos], "H230")					   	//01 - REG
	aAdd (aRegH230[nPos], (cAliasH230)->DT_INI_OP)		//02 - DT_INI_OP
	aAdd (aRegH230[nPos], (cAliasH230)->DT_FIN_OP)		//03 - DT_FIN_OP
	aAdd (aRegH230[nPos], (cAliasH230)->COD_DOC_OP)	//04 - COD_DOC_OP
	aAdd (aRegH230[nPos], cCodprod)						//05 - COD_ITEM	- Gera 0200
	aAdd (aRegH230[nPos], (cAliasH230)->UNID)			//06 - UNID     - Gera 0250
	aAdd (aRegH230[nPos], (cAliasH230)->QTD_ENC)		//07 - QTD_ENC
	aAdd (aRegH230[nPos], cCodFase)	   					//08 - COD_FASE - Gera H260/H265 
Else
	aRegH230[nPos][8] += (cAliasH230)->QTD_ENC
EndIF

nPos0200:= aScan(aReg0200,{|aX| aX[2] == cCodProd })		
//Processar registro H235 considerando o mesmo COD_DOC_OPdo registro H230
If (cAliasH235)->(MsSeek (xFilial((cAliasH230)->ALIAS)+(cAliasH230)->COD_DOC_OP))

	Do While !(cAliasH235)->(Eof ()) .AND. (cAliasH235)->COD_DOC_OP == (cAliasH230)->COD_DOC_OP		

		//Gera registro H235
		RegH235(@aRegH235, @aReg0200, @aReg0205,@aReg0210,@aReg0220, @aReg0250, @aRegH260,@aRegH265, cAliasH235,  cAlias0210,;
				 cAlias0250, nPos,cAliasH260,cAliasH260,dDataDe,dDataAte )

		//Posiciona no produto do insumo para buscar unidade de medida do insumo		//
		IF nPos0200 > 0 .AND. SPEDSeek("SB1",,xFilial("SB1")+(cAliasH235)->COD_ITEM)		
			cSegUni		:= SB1->B1_UM		
			cCod0220    := (cAliasH235)->COD_ITEM
			nConv		:= SB1->B1_CONV			

			//Grava registro 0220 com unidade de medida do produto pai e do insumo
			Reg0220(@aReg0220,@aReg0250, nPos0200, (cAliasH230)->UNID, cCod0220, cSegUni,nConv)			
		EndIF
				 		
		(cAliasH235)->(DbSkip())	
	EndDo

EndIf

Return  

//-------------------------------------------------------------------
/*/{Protheus.doc} RegH235
Função que irá processar informações do registro H235 - ORDEM DE PRODUÇÃO - INSUMOS CONSUMIDOS

@param  	
		
@return Nil
			
@author Erick Dias 
@since  15/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegH235(aRegH235, aReg0200, aReg0205, aReg0210,aReg0220, aReg0250, aRegH260,aRegH265, cAliasH235, cAlias0210, cAlias0250,;
						 nRelacH230,cAliasH260,nRelacH100,dDataDe,dDataAte )

Local nPos 		:= 0
Local cCodIns	:= ""
Local cCodProd	:= Reg0200(@aReg0200,@aReg0205,@aReg0210,@aReg0220,@aReg0250,@aRegH260,@aRegH265,cAlias0210,cAlias0250,cAliasH260,;
						  (cAliasH235)->COD_ITEM,(cAliasH235)->ALIAS,nRelacH100,dDataDe,dDataAte,@cCodIns)  

nPos	:= aScan(aRegH235,{|aX| aX[1] == nRelacH230 .AND. aX[3] == (cAliasH235)->DT_SAIDA .AND. aX[4]== cCodProd;
								 .AND. aX[6]==(cAliasH235)->UNID .AND. aX[7]==cCodIns  })

If nPos == 0
	aAdd(aRegH235, {})
	nPos	:=	Len (aRegH235)
	aAdd (aRegH235[nPos], nRelacH230)					//Relação com registro pai H230
	aAdd (aRegH235[nPos], "H235")					   	//01 - REG
	aAdd (aRegH235[nPos], (cAliasH235)->DT_SAIDA)		//02 - DT_SAIDA
	aAdd (aRegH235[nPos], cCodProd             )		//03 - COD_ITEM - Gera registro 0200
	aAdd (aRegH235[nPos], (cAliasH235)->QTD)			//04 - QTD
	aAdd (aRegH235[nPos], (cAliasH235)->UNID)			//05 - UNID    	- Gera registro 0250
	aAdd (aRegH235[nPos], cCodIns)						//06 - COD_INS_SUBST   - Gera registro 0210
Else
	aRegH235[nPos][5]+=(cAliasH235)->QTD
EndIF

Return    

//-------------------------------------------------------------------
/*/{Protheus.doc} RegH250
Função que irá processar informações do registro H250 - INDUSTRIALIZAÇÃO EFETUADA POR TERCEIROS - ITENS PRODUZIDOS

@param  	
		
@return Nil
			
@author Erick Dias 
@since  15/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegH250(aRegH250, aRegH255, aRegH260,aRegH265, aReg0200,aReg0205,aReg0220,aReg0250, aReg0210,cAlias0210,;
						 cAliasH250,cAlias0250,cAliasH260,cAliasH255,nRelacH100,dDataDe,dDataAte)
Local nPos 		:= 0  
Local cCodFase	:= ""
Local cSegUni	:= ""
Local nPos0200	:= 0
Local nConv		:= 0
Local cCod0220	:= ""
Local cCodProd	:= Reg0200(@aReg0200,@aReg0205,@aReg0210,@aReg0220,@aReg0250,@aRegH260,@aRegH265,cAlias0210,cAlias0250,cAliasH260,;
						  (cAliasH250)->COD_ITEM,(cAliasH250)->ALIAS,nRelacH100,dDataDe,dDataAte)

//Procura no H260 linhas com o mesmo produto do H230
If (cAliasH260)->(MsSeek (xFilial("SG2")+(cAliasH250)->COD_ITEM))
	cCodFase:=RegH260(@aRegH260, cAliasH260, nRelacH100,@aRegH265)	
EndIF

nPos:= aScan(aRegH250,{|aX| aX[1] == nRelacH100 .AND. aX[3] == (cAliasH250)->DT_PROD .AND. aX[4] == cCodprod .AND. aX[6] == (cAliasH250)->UNID .AND. aX[7] == cCodFase })

If nPos == 0
	aAdd(aRegH250, {})
	nPos	:=	Len (aRegH250)
	aAdd (aRegH250[nPos], nRelacH100)				//Relação com registro pai H100
	aAdd (aRegH250[nPos], "H250")					//01 - REG
	aAdd (aRegH250[nPos], (cAliasH250)->DT_PROD)	//02 - DT_PROD
	aAdd (aRegH250[nPos], cCodprod)					//03 - COD_ITEM - Gera registro 0200
	aAdd (aRegH250[nPos], (cAliasH250)->QTD)		//04 - QTD
	aAdd (aRegH250[nPos], (cAliasH250)->UNID)		//05 - UNID     - Gera registro 0250
	aAdd (aRegH250[nPos], cCodFase)					//06 - COD_FASE 
Else
	aRegH250[nPos][5]+=(cAliasH250)->QTD
EndIF
nPos0200:= aScan(aReg0200,{|aX| aX[2] == cCodProd })		

//Verificar geração do registro H255
//Observação; o indice será alterado para buscar pela chave.
If (cAliasH255)->(MsSeek (xFilial("SD2")+(cAliasH250)->CHAVE))
	
	Do While !(cAliasH255)->(Eof ()) .AND. (cAliasH255) ->CHAVE == (cAliasH250)->CHAVE		
		//Gera registro H255
		//Posicioname no produto do insumo para buscar unidade de medida do insumo		//

		RegH255(@aRegH255, @aReg0200,@aReg0205,@aReg0210,@aReg0220, @aReg0250, cAliasH255,@aRegH260,@aRegH265,nPos,cAlias0210,;
				cAlias0250,cAliasH260,nRelacH100,dDataDe,dDataAte)			

		IF nPos0200 > 0 .AND. SPEDSeek("SB1",,xFilial("SB1")+(cAliasH255)->COD_ITEM)		
			cSegUni		:= SB1->B1_UM		
			cCod0220    := (cAliasH255)->COD_ITEM+xFilial("SB1")
			nConv		:= SB1->B1_CONV			
			Reg0220(@aReg0220,@aReg0250, nPos0200, (cAliasH250)->UNID, cCod0220, cSegUni,nConv)
		EndIF
		
		(cAliasH255)->(DbSkip())
	Enddo	

EndIF

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} RegH255
Função que irá processar informações do registro H255 - INDUSTRIALIZAÇÃO EFETUADA POR TERCEIROS - INSUMOS CONSUMIDOS

@param  	
		
@return Nil
			
@author Erick Dias 
@since  15/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegH255(aRegH255, aReg0200, aReg0205,aReg0210,aReg0220, aReg0250, cAliasH255,aRegH260,aRegH265, nRelacH250,cAlias0210,;
						cAlias0250,cAliasH260,nRelacH100,dDataDe,dDataAte)   
Local nPos := 0 
Local cCodInsu	:= ""
Local cCodProd	:= Reg0200(@aReg0200,@aReg0205,@aReg0210,@aReg0220,@aReg0250,@aRegH260,@aRegH265,cAlias0210,cAlias0250,cAliasH260,;
						  (cAliasH255)->COD_ITEM,(cAliasH255)->ALIAS,nRelacH100,dDataDe,dDataAte,@cCodInsu)  

nPos	:= aScan(aRegH255,{|aX| aX[1] == nRelacH250 .AND. aX[3]==(cAliasH255)->DT_CONS .AND. aX[4] == cCodprod .AND. aX[6] == (cAliasH255)->UNID .AND. aX[7] ==cCodInsu  })

IF nPos == 0
	aAdd(aRegH255, {})
	nPos	:=	Len (aRegH255)
	aAdd (aRegH255[nPos], nRelacH250)					//Relação com registro pai H250
	aAdd (aRegH255[nPos], "H255")						//01 - REG
	aAdd (aRegH255[nPos], (cAliasH255)->DT_CONS)		//02 - DT_CONS
	aAdd (aRegH255[nPos], cCodprod)						//03 - COD_ITEM - Gera registro 0200
	aAdd (aRegH255[nPos], (cAliasH255)->QTD)			//04 - QTD
	aAdd (aRegH255[nPos], (cAliasH255)->UNID)			//05 - UNID     - Gera registro 0250
	aAdd (aRegH255[nPos], cCodInsu)						//06 - COD_INS_SUBST
Else
	aRegH255[nPos][5] +=(cAliasH255)->QTD
EndIF

Return   

//-------------------------------------------------------------------
/*/{Protheus.doc} RegH260
Função que irá processar informações do registro H260 - LINHA, FASE E PROCESSO DE PRODUCAO

@param  	
		
@return Nil
			
@author Erick Dias 
@since  15/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegH260(aRegH260, cAliasH260, nRelacH100,aRegH265)

Local nPos 		:= 0   
Local cOrdem	:= strzero((cAliasH260)->ORD_FASE,4)

nPos:= aScan(aRegH260,{|aX| aX[1] == nRelacH100 .AND. aX[3] == (cAliasH260)->COD_FASE .AND. aX[4]==(cAliasH260)->DESCR_FASE .AND. aX[5]==cOrdem;
										.AND. aX[6] == (cAliasH260)->CAPAC_PROD .AND. aX[7] ==(cAliasH260)->UNID_CAPAC })
//Somente irá incluir se não existir a faze já gravada.
If nPos == 0
	aAdd(aRegH260, {})
	nPos	:=	Len (aRegH260)
	aAdd (aRegH260[nPos], nRelacH100)					//Relação com registro pai H100
	aAdd (aRegH260[nPos], "H260")						//01 - REG
	aAdd (aRegH260[nPos], (cAliasH260)->COD_FASE)		//02 - COD_FASE
	aAdd (aRegH260[nPos], (cAliasH260)->DESCR_FASE)	//03 - DESCR_FASE
	aAdd (aRegH260[nPos],  cOrdem)	 					//04 - ORD_FASE
	aAdd (aRegH260[nPos], (cAliasH260)->CAPAC_PROD)	//05 - CAPAC_PROD
	aAdd (aRegH260[nPos], (cAliasH260)->UNID_CAPAC)	//06 - UNID_CAPAC
	
	//Grava registro H265 por conta do validaro não importar H260 sem filho H265, o Protheus não trata esta informação.
	RegH265(@aRegH265, nPos,(cAliasH260)->COD_ITEM,(cAliasH260)->UNID_CAPAC,1)
	
EndIF

Return  ((cAliasH260)->COD_FASE)

//-------------------------------------------------------------------
/*/{Protheus.doc} RegH265
Função que irá processar informações do registro H265 - ÍNDICES DE CONVERSÃO ENTRE PRODUTO RESULTANTE E FASE DE PRODUÇÃO

@param  	
		
@return Nil
			
@author Erick Dias 
@since  15/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegH265(aRegH265, nRelacH260,cCodItem,cUnidItem,IndConv)

Local nPos 		:= 0
Local cIndConv  := alltrim(Transform(IndConv,"@E 999999999999.999999"))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Materiais não vão gerar este retgistro, pois o padrão do Prtheus não atende³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aRegH265, {})
nPos	:=	Len (aRegH265)
aAdd (aRegH265[nPos], nRelacH260)	//Relação com registro pai H260
aAdd (aRegH265[nPos], "H265")		//01 - REG
aAdd (aRegH265[nPos], cCodItem)		//02 - COD_ITEM
aAdd (aRegH265[nPos], cUnidItem)	//03 - UNID_ITEM
aAdd (aRegH265[nPos], cIndConv)		//04 - IND_CONV

Return  

//-------------------------------------------------------------------
/*/{Protheus.doc} RegH270
Função que irá processar informações do registro H270 - ACERTO DE ERRO DE APONTAMENTO

@param  	
		
@return Nil
			
@author Erick Dias 
@since  15/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegH270(aRegH270, aRegH275, aReg0200,aReg0205, aReg0210,aReg0220, aReg0250, aRegH260,aRegH265,cAlias0210, cAliasH270, cAliasH275,;
						 cAlias0250,cAliasH260, nRelacH100,dDataDe,dDataAte )

Local nPos 		:= 0
Local cCodFase	:= ""
Local cProd		:= Reg0200(@aReg0200,@aReg0205,@aReg0210,@aReg0220,@aReg0250,@aRegH260,@aRegH265,cAlias0210,cAlias0250,cAliasH260,;
						  (cAliasH270)->COD_ITEM,(cAliasH270)->ALIAS,nRelacH100,dDataDe,dDataAte)  

//Procura no H260 linhas com o mesmo produto do H230
If (cAliasH260)->(MsSeek (xFilial("SG2")+(cAliasH270)->COD_ITEM))
	cCodFase:=RegH260(@aRegH260, cAliasH260, nRelacH100,aRegH265)	
EndIF

nPos	:= aScan(aRegH270,{|aX| aX[1]==nRelacH100 .AND. aX[3]==(cAliasH270)->DT_INI .AND. aX[4]==(cAliasH270)->DT_FIN .AND. aX[5] == (cAliasH270)->COD_DOC_OP ;
								.AND. aX[6] == cProd .AND. aX[7] == (cAliasH270)->UNID .AND. aX[10] == cCodFase })

If nPos == 0
	aAdd(aRegH270, {})
	nPos	:=	Len (aRegH270)
	aAdd (aRegH270[nPos], nRelacH100)					//Relação com registro pai H100
	aAdd (aRegH270[nPos], "H270")						//01 - REG
	aAdd (aRegH270[nPos], (cAliasH270)->DT_INI)		//02 - DT_INI
	aAdd (aRegH270[nPos], (cAliasH270)->DT_FIN)		//03 - DT_FIN
	aAdd (aRegH270[nPos], (cAliasH270)->COD_DOC_OP)	//04 - COD_DOC_OP
	aAdd (aRegH270[nPos], cProd)						//05 - COD_ITEM
	aAdd (aRegH270[nPos], (cAliasH270)->UNID)			//06 - UNID
	aAdd (aRegH270[nPos], alltrim(Transform((cAliasH270)->QTD_AC_POS,"@E 999999999999.999")))	//07 - QTD_ACERTO_POS
	aAdd (aRegH270[nPos], alltrim(Transform((cAliasH270)->QTD_AC_NEG,"@E 999999999999.999")))	//08 - QTD_ACERTO_NEG
	aAdd (aRegH270[nPos], cCodFase)						//09 - COD_FASE
Else
	aRegH270[nPos][8]:= alltrim(Transform(val(aRegH270[nPos][8]) + (cAliasH270)->QTD_AC_POS,"@E 999999999999.999"))
	aRegH270[nPos][9]:= alltrim(Transform(val(aRegH270[nPos][9]) + (cAliasH270)->QTD_AC_NEG,"@E 999999999999.999"))
EndIF


//Verificar geração do registro H275
//Observação; o indice será alterado para buscar pelo campo PAI.
If (cAliasH275)->(MsSeek (xFilial("SD3")+(cAliasH270)->COD_ITEM))	
	Do While !(cAliasH275)->(Eof ()) .AND. (cAliasH275)->COD_PAI == (cAliasH270)->COD_ITEM		
		RegH275(@aRegH275, @aReg0205,@aReg0210,@aReg0200,@aReg0220,@aReg0250,@aRegH260,@aRegH265,cAlias0210, ;
			cAliasH275, cAliasH260,cAlias0250, nPos,nRelacH100,dDataDe,dDataAte )		
		(cAliasH275)->(DbSkip())
	Enddo	

EndIF

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} RegH275
Função que irá processar informações do registro H275 - INSUMOS - ACERTOS DE ERRO DE APONTAMENTO

@param  	
		
@return Nil
			
@author Erick Dias 
@since  15/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegH275(aRegH275, aReg0205,aReg0210, aReg0200, aReg0220,aReg0250,aRegH260,aRegH265,cAlias0210, cAliasH275,;
						cAliasH260, cAlias0250, nRelacH270,nRelacH100,dDataDe,dDataAte )

Local nPos 		:= 0
Local cCodinsu	:= ""
Local cCodprod	:= Reg0200(@aReg0200,@aReg0205,@aReg0210,@aReg0220,@aReg0250,@aRegH260,@aRegH265,cAlias0210,cAlias0250,cAliasH260,;
						  (cAliasH275)->COD_ITEM,(cAliasH275)->ALIAS,nRelacH100,dDataDe,dDataAte,@cCodinsu)  
nPos:= aScan(aRegH275,{|aX| aX[1] == nRelacH270 .AND. aX[3] ==cCodprod .AND. aX[4]==(cAliasH275)->UNID .AND. aX[7] == cCodinsu })

If nPos == 0
	aAdd(aRegH275, {})
	nPos	:=	Len (aRegH275)
	aAdd (aRegH275[nPos], nRelacH270)					//Relação com registro pai H270
	aAdd (aRegH275[nPos], "H275")						//01 - REG
	aAdd (aRegH275[nPos], cCodprod)	   					//02 - COD_ITEM
	aAdd (aRegH275[nPos], (cAliasH275)->UNID)			//03 - UNID
	aAdd (aRegH275[nPos], (cAliasH275)->QTD_AC_POS)	//04 - QTD_ACERTO_POS
	aAdd (aRegH275[nPos], (cAliasH275)->QTD_AC_NEG)	//05 - QTD_ACERTO_NEG
	aAdd (aRegH275[nPos], cCodinsu)						//06 - COD_INS_SUBST
Else
	aRegH275[nPos][5] +=(cAliasH275)->QTD_AC_POS
	aRegH275[nPos][6] +=(cAliasH275)->QTD_AC_NEG
EndIF

Return  

//-------------------------------------------------------------------
/*/{Protheus.doc} RegI100
Função que irá processar informações do registro I100 - CENTRO DE CUSTOS

@param	aRegI100 	->Array com informações do registro I100.  		
		cAliasI100  ->alias com tabela I100.
		
@return Nil
			
@author Erick Dias 
@since  15/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegI100(aRegI100, cAliasI100 )

Local nPos := 0

IF (aScan(aRegI100, {|aX| aX[3] == (cAliasI100)->COD_CCUS})) == 0

	aAdd(aRegI100, {})
	nPos	:=	Len (aRegI100)
	aAdd (aRegI100[nPos], "I100")						//01 - REG
	aAdd (aRegI100[nPos], (cAliasI100)->DT_ALT)		//02 - DT_ALT
	aAdd (aRegI100[nPos], (cAliasI100)->COD_CCUS)		//03 - COD_CCUS
	aAdd (aRegI100[nPos], (cAliasI100)->CCUS)			//04 - CCUS
EndIF

Return  

//-------------------------------------------------------------------
/*/{Protheus.doc} RegI200
Função que irá processar informações do registro I200 - PERÍODO DE APURAÇÃO DO ICMS

@param  	
		
@return Nil
			
@author Erick Dias 
@since  15/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegI200(aRegI200, dDtIni, dDtFin )

Local nPos := 0

aAdd(aRegI200, {})
nPos	:=	Len (aRegI200)
aAdd (aRegI200[nPos], "I200")	//01 - REG
aAdd (aRegI200[nPos], dDtIni)	//02 - DT_INI
aAdd (aRegI200[nPos], dDtFin)	//03 - DT_FIN

Return nPos

//-------------------------------------------------------------------
/*/{Protheus.doc} RegI210
Função que irá processar informações do registro I210 - APURAÇÃO DE CUSTOS - CONTABILIDADE DE CUSTOS

@param  	
		
@return Nil
			
@author Erick Dias 
@since  15/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegI210(aRegI210,aReg0200,aReg0205,aReg0210,aReg0220,aReg0250,aRegH260,aRegH265,aRegI100,cAliasI210,nRelacI200,;
						cAlias0210,cAlias0250,cAliasH260,nRelacH100,dDataDe,dDataAte)

Local nPos 		:= 0
Local cUnid		:= ""  
Local cCodProd	:= Reg0200(@aReg0200,@aReg0205,@aReg0210,@aReg0220,@aReg0250,@aRegH260,@aRegH265,cAlias0210,cAlias0250,cAliasH260,;
							  (cAliasI210)->COD_ITEM,(cAliasI210)->ALIAS,nRelacH100,dDataDe,dDataAte)  

IF SPEDSeek("SB1",,xFilial("SB1")+(cAliasI210)->COD_ITEM)
	cUnid	:= SB1->B1_UM
EndIF

aAdd(aRegI210, {})
nPos	:=	Len (aRegI210)
aAdd (aRegI210[nPos], nRelacI200)					//Relacionamento com registro Pai I200
aAdd (aRegI210[nPos], "I210")						//01 - REG
aAdd (aRegI210[nPos], cCodProd)						//02 - COD_ITEM
aAdd (aRegI210[nPos], cUnid)						//03 - UNID_ITEM
aAdd (aRegI210[nPos], (cAliasI210)->CUSTO_PROD)	//04 - CUSTO_PROD
aAdd (aRegI210[nPos], (cAliasI210)->CUSTO_EST)		//05 - CUSTO_ESTOQUE

Return 


//-------------------------------------------------------------------
/*/{Protheus.doc} CriaWizard
Função que irá criar a Wizard de geração do arquivo, com informações para processamento do arquivo magnético.

@param  	
		
@return Nil
			
@author Erick Dias 
@since  15/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function CriaWizard (cNomWiz,cNomeAnt)	

Local 	lRet		:= .F.
Local	aTxtApre	:=	{}
Local	aPaineis	:=	{}
Local	cTitObj1	:=	""
Local	cTitObj2	:=	""	
Local   aItens1		:= {}
//
aAdd (aTxtApre, STR0001)
aAdd (aTxtApre, "")	
aAdd (aTxtApre, STR0002)
aAdd (aTxtApre, STR0003)

//ÚÄÄÄÄÄÄÄÄ¿
//³Painel 0³
//ÀÄÄÄÄÄÄÄÄÙ	
aAdd (aPaineis, {})
nPos	:=	Len (aPaineis)
aAdd (aPaineis[nPos], STR0005)
aAdd (aPaineis[nPos], "")
aAdd (aPaineis[nPos], {})
//
cTitObj1	:=	STR0005 ;								   			cTitObj2	:=	STR0006 //Data de - Data Ate 
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})
//
aAdd (aPaineis[nPos][3], {2,,,3,,,,});							aAdd (aPaineis[nPos][3], {2,,,3,,,,}) 
//
aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})

//
cTitObj1	:=	STR0007 ;					   					    cTitObj2	:=	STR0008   //Diretorio do Arquivo Destino / Nome arquivo Destino
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})
//
cTitObj1	:=	Replicate ("X", 50);								cTitObj2	:=	Replicate ("X", 50)
aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,50});					aAdd (aPaineis[nPos][3], {2,,cTitObj2,1,,,,20})

aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})


cTitObj1	:=	STR0009 ;					   					    cTitObj2	:=	STR0021   //Email do Contribuinte / Número da Resolução
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});					aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})
//

																	aItens1	:=	{}
																	aAdd (aItens1, STR0022) //1-Sim	
																	aAdd (aItens1, STR0023)	 //2-não
cTitObj1	:=	Replicate ("X", 50);								cTitObj2	:=	Replicate ("X", 20)
aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,50});					aAdd (aPaineis[nPos][3], {3,,,,,aItens1,,,,,})

aAdd (aPaineis[nPos][3], {0,"",,,,,,});							aAdd (aPaineis[nPos][3], {0,"",,,,,,})





lRet	:=	xMagWizard (aTxtApre, aPaineis, cNomWiz, cNomeAnt)

Return (lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} OrgTxt
Função para organizar todos os registros considerando a regra hierarquica no arquivo txt.

@param  	
		
@return Nil
			
@author Erick Dias 
@since  16/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function OrgTxt (cAlias, cFile, nRetCpy)

	Local	nHandle		:=	-1
	Local   cTrab	    := CriaTrab(,.F.)+".TXT"	
	Local	cDrive		:=	""                                            	
	Local	cPath		:=	""
	Local	cNewFile	:=	""
	Local	cExt		:=	""
	Local 	cStartPath 	:= 	GetSrvProfString("StartPath","")
	Local   cRelac		:= ""
	Local   lGravaReg9	:= .F.
	Local   aAreaLoc	:= {}
	
	nHandle	:=	MsFCreate (cTrab)
	//
	DbSelectArea (cAlias)  
	(cAlias)->(DbSetOrder (1))
	ProcRegua ((cAlias)->(RecCount ()))
	(cAlias)->(DbGoTop ()) 
	
	Do While !(cAlias)->(Eof ())
		If (Empty((cAlias)->TRB_FLAG))
			cRelac	 :=	(cAlias)->TRB_RELAC
			aAreaLoc :=	(cAlias)->(GetArea ())			
			If ("0000"$(cAlias)->TRB_TPREG)		
				SPEDGrvLin(nHandle,cAlias)
			ElseIf ("0005"$(cAlias)->TRB_TPREG)		
				SPEDGrvLin(nHandle,cAlias)			
			ElseIf ("0200"$(cAlias)->TRB_TPREG)		
				SPEDGrvLin(nHandle,cAlias)
				SPDRePorNf(nHandle,cAlias,"0210",cRelac,(cAlias)->TRB_ITEM)			
				SPDRePorNf(nHandle,cAlias,"0220",cRelac,(cAlias)->TRB_ITEM)			
			ElseIf ("0250"$(cAlias)->TRB_TPREG)		
				SPEDGrvLin(nHandle,cAlias)
			ElseIf ("H100"$(cAlias)->TRB_TPREG)									
			SPEDGrvLin(nHandle,cAlias)
//			SPEDLeRegs(nHandle,cAlias,{"H200",{"H220",0},{"H230",0},{"H235",3},{"H250",0},{"H255",5}, {"H260",0},{"H265",7}, {"H270",0},{"H275",9}},cRelac)					

			SPEDLeRegs(nHandle,cAlias,{"H200"},cRelac)						
			SPEDLeRegs(nHandle,cAlias,{"H220"},cRelac)									
			SPEDLeRegs(nHandle,cAlias,{"H230","H235"},cRelac)						
			SPEDLeRegs(nHandle,cAlias,{"H230","H235"},cRelac)						
			SPEDLeRegs(nHandle,cAlias,{"H250","H255"},cRelac)									
			SPEDLeRegs(nHandle,cAlias,{"H260","H265"},cRelac)												
			SPEDLeRegs(nHandle,cAlias,{"H270","H275"},cRelac)
			ElseIf ("I100"$(cAlias)->TRB_TPREG)		
				SPEDGrvLin(nHandle,cAlias)				
			ElseIf ("I200"$(cAlias)->TRB_TPREG)		
				SPEDGrvLin(nHandle,cAlias)								
				SPDRePorNf(nHandle,cAlias,"I210",cRelac,(cAlias)->TRB_ITEM)						
			ElseIf ( "9" $ Substr((cAlias)->TRB_TPREG,1,1))
				lGravaReg9 := .T.
			Else
				SPEDGrvLin(nHandle,cAlias)
			EndIF                         
			RestArea (aAreaLoc)
		EndIF
		(cAlias)->(DbSkip ())
	EndDo

	If lGravaReg9
		(cAlias)->(MsSeek("9"))
		Do While !(cAlias)->(Eof ()) .And. Substr((cAlias)->TRB_TPREG,1,1) == "9"
			If (Empty ((cAlias)->TRB_FLAG))
				SPEDGrvLin (nHandle, cAlias)
			EndIf
			(cAlias)->(DbSkip ())
		EndDo
	EndIf

	If (nHandle>=0)
		FClose (nHandle)
	Endif
	
	If (File(cFile))		
		FErase (cFile)
	Endif             
	
	SplitPath(cFile,@cDrive,@cPath, @cNewFile,@cExt)
	cNewFile	:=	cNewFile+cExt                    
	
	getRemoteType(@cLib)
	qOut(cLib)
	If Empty(cDrive)
		if "QT" $ cLib  
			lCopied := __CopyFile(cTrab,cDrive+cPath+cNewFile)
			If lCopied
				FErase (cTrab)
				If File(cDrive+cPath+cTrab)
					FRename(cDrive+cPath+cTrab,cFile)
				EndIf
			EndIf
		elseIf "HTML" $ cLib
			cMsg := FISMSG("HTML")
			msgAlert(cMsg)
			nRetCpy := CPYS2TW(cStartPath+cTrab)
			if nRetCpy == 0
				FErase (cStartPath+cTrab)
				If File(cStartPath+cTrab)
					FRename(cStartPath+cTrab,cFile)
				EndIf
			endIf 
		endIf 
	Else                  
		If Substr(cStartPath,Len(AllTrim(cStartPath)),1) <> "\"
			cStartPath := cStartPath + "\"
		EndIf
		if "QT" $ cLib
			lCopied := CpyS2T(cStartPath+cTrab,cDrive+cPath, .F. )
			If lCopied
				FErase (cTrab)
				If File(cDrive+cPath+cTrab)
					FRename(cDrive+cPath+cTrab,cFile)
				EndIf
			EndIf
		elseIf "HTML" $ cLib
			cMsg := FISMSG("HTML")
			msgAlert(cMsg)
			nRetCpy := CPYS2TW(cStartPath+cTrab) 
			if nRetCpy == 0
				FErase (cStartPath+cTrab)
				If File(cStartPath+cTrab)
					FRename(cStartPath+cTrab,cFile)
				EndIf
			endIf
		endIf
	EndIf                           	

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GrvIndMov
Função para processar os contadores dos registros.

@param  	
		
@return Nil
			
@author Erick Dias 
@since  16/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GrvIndMov (cAlias)
Local	nQtd0990	:=	0
Local   nQtdH990    :=  0
Local   nQtdI990    :=  0
Local 	nQtd9990	:=	0
Local	nPos		:=	0
Local	aReg9900	:=	{} 
   	
DbSelectArea (cAlias) 
(cAlias)->(DbSetOrder (1))
(cAlias)->(DbGoTop ())

Do While !(cAlias)->(Eof ())
	
	If (nPos := aScan (aReg9900, {|aX| aX[2]==(cAlias)->TRB_TPREG}))==0
		aAdd (aReg9900, {"9900",(cAlias)->TRB_TPREG,"1"})
	Else
		aReg9900[nPos][3] := Alltrim(STR( Val( aReg9900[nPos][3] )+1))
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³REGISTROS - 0³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (Left ((cAlias)->TRB_TPREG, 1)$"0")
		nQtd0990++                        
	elseIf (Left ((cAlias)->TRB_TPREG, 1)$"H")
		nQtdH990++
	elseIf (Left ((cAlias)->TRB_TPREG, 1)$"I")
		nQtdI990++
	EndIf
	
	(cAlias)->(DbSkip ())
EndDo 	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravacao do indicador de movimento do bloco 0.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BlAbEnc ("A", cAlias, "0001", Iif (nQtd0990>0, "0", "1"),)
BlAbEnc ("E", cAlias, "0990",, nQtd0990)
aAdd (aReg9900, {"9900","0001","1"})       		
aAdd (aReg9900, {"9900","0990","1"})
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravacao do indicador de movimento do bloco H ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BlAbEnc ("A", cAlias, "H001", Iif (nQtdH990>0, "0", "1"),)
BlAbEnc ("E", cAlias, "H990",, nQtdH990)
aAdd (aReg9900, {"9900","H001","1"})
aAdd (aReg9900, {"9900","H990","1"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravacao do indicador de movimento do bloco I ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BlAbEnc ("A", cAlias, "I001", Iif (nQtdI990>0, "0", "1"),)
BlAbEnc ("E", cAlias, "I990",, nQtdI990)
aAdd (aReg9900, {"9900","I001","1"})
aAdd (aReg9900, {"9900","I990","1"})
                                                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Outros registros que devem ser totalizados       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
aAdd (aReg9900, {"9900","9001","1"})
aAdd (aReg9900, {"9900","9990","1"})
aAdd (aReg9900, {"9900","9999","1"})
aAdd (aReg9900, {"9900","9900",STR(len(aReg9900)+1)})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravacao do bloco 9 (Totalizacao dos registros)  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Reg9900 (cAlias, aReg9900)
nQtd9990 := len(aReg9900) + 1
BlAbEnc ("A", cAlias, "9001", Iif (nQtd9990>0, "0", "1"),)
BlAbEnc ("E", cAlias, "9990",, nQtd9990)	
Reg9999 (cAlias)   

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} BlAbEnc
Função para processar regsitrso de abertura e encerramento dos registros.

@param  	
		
@return Nil
			
@author Erick Dias 
@since  16/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Static function BlAbEnc (cAbEnc, cAlias, cReg, cIndMov, nQtdLin)
	Local	lRet		:=	.T.
	Local	aBlAbEnc	:=	{}
	//
	aAdd(aBlAbEnc, {})
	nPos	:=	Len (aBlAbEnc)
	//
	If ("A"$cAbEnc)
		aAdd (aBlAbEnc[nPos], cReg)
		aAdd (aBlAbEnc[nPos], cIndMov)
	Else
		aAdd (aBlAbEnc[nPos], cReg)
		aAdd (aBlAbEnc[nPos], Alltrim(STR(nQtdLin+ Iif( nQtdLin>=2 .AND. !cReg $ "H990/I990" ,1,2))))	// O +2 eh para somar o registro de abertura mais o registro de encerramento		
	EndIf
	//
	GrvRegTrS (cAlias,,aBlAbEnc,)
Return (lRet)



//-------------------------------------------------------------------
/*/{Protheus.doc} Reg9900
Função para Processar os registros 9900 com contadores de todos os blocos.

@param  	
		
@return Nil
			
@author Erick Dias 
@since  16/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Reg9900 (cAlias, aReg9900)
	Local	lRet	:=	.T.
	GrvRegTrS (cAlias,,aReg9900,)
Return (lRet)
Static Function Reg9999 (cAlias)
Local	lRet	:=	.T.
Local	nPos	:=	0
Local	aReg	:= {}

aAdd(aReg, {})
nPos	:=	Len (aReg)
nTotLin := (cAlias)->(RecCount()) + 1
aAdd (aReg[nPos], "9999")					//01 - REG
aAdd (aReg[nPos], Alltrim(STR(nTotLin)))	//02 - QTD_LIN
GrvRegTrS (cAlias,,aReg,)
Return (lRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} Periodo
Função para processar quais período serão priocessados, prevendo hipótese de gerar arquivo magnético
para mais de um mês.

@param	dDtIni 	-> Data inicial informada pelo usuário na Wizard
		dDtFin 	-> Data final informada pelo usuário na Wizard
		
@return aPeriodos -> Array formatado contendo os dias iniciais e finais de cada mês informado pelo usuário
			
@author Erick Dias 
@since  16/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Periodos(dDtIni, dDtFin)

Local aPeriodos	:= {}
Local nPos		:= 0
Local dDataAux	:= CToD ("//")

dDataAux	:= dDtIni

//Adiciono o primeiro mês 
aAdd(aPeriodos, {})
nPos	:=	Len (aPeriodos)
aAdd (aPeriodos[nPos], firstday(dDataAux))
aAdd (aPeriodos[nPos], lastday(dDataAux))	
dDataAux:= lastday(dDataAux)+1

//Se o usuário informar período que abrange mais de um mês, irei adicionando mês a mês, para posteriormente
//gerar registro H100 para cada período.
While lastday(dDataAux)<=lastday(dDtFin)
	aAdd(aPeriodos, {})
	nPos	:=	Len (aPeriodos)
	aAdd (aPeriodos[nPos], firstday(dDataAux))
	aAdd (aPeriodos[nPos], lastday(dDataAux))	
	dDataAux:= lastday(dDataAux)+1
Enddo

Return (aPeriodos)

//-------------------------------------------------------------------
/*/{Protheus.doc} TpProd
Função para tratar qual código será gerado no registro 0200 em função do tipo gravado na tabela SB1

@param	cTipo 	-> Tipo do prodto gravado
		
@return cRet -> Código do tipo para geração do registro 0200
			
@author Erick Dias 
@since  23/10/2013
@version 11.80
/*/
//------------------------------------------------------------------
Static Function TpProd(cTipo)

Local cRet	:= ""

Do case
	Case cTipo $ aTipo[1] // 00 - Mercadoria para Revenda
		cRet:= "00"	
	Case cTipo $ aTipo[2] // 01 - Materia-prima
		cRet:= "01"	
	Case cTipo $ aTipo[3] // 02 - Embalagem
		cRet:= "02"	
	Case cTipo $ aTipo[4] // 03 - Produto em Processo
		cRet:= "03"	
	Case cTipo $ aTipo[5] // 04 - Produto Acabado
		cRet:= "04"	
	Case cTipo $ aTipo[6] // 05 - SubProduto
		cRet:= "05"	
	Case cTipo $ aTipo[7] // 06 - Produto Intermediario
		cRet:= "06"
EndCase

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ProcTipo
Função para popular o array atipo, que será utilizado na geração do registro 0200
		
@return aRet -> Array com os códigos dos tipos válidos para geração do arquivo
			
@author Erick Dias 
@since  23/10/2013
@version 11.80
/*/
//-------------------------------------------------------------------
Static Function ProcTipo()

Local cTipo00  := SuperGetMv("MV_RCPETP0",.F.,"'ME'")	// 00 - Mercadoria para Revenda
Local cTipo01  := SuperGetMv("MV_RCPETP1",.F.,"'MP'")	// 01 - Materia-prima
Local cTipo02  := SuperGetMv("MV_RCPETP2",.F.,"'EM'")	// 02 - Embalagem
Local cTipo03  := SuperGetMv("MV_RCPETP3",.F.,"'PP'")	// 03 - Produto em Processo
Local cTipo04  := SuperGetMv("MV_RCPETP4",.F.,"'PA'")	// 04 - Produto Acabado
Local cTipo05  := SuperGetMv("MV_RCPETP5",.F.,"'SP'")	// 05 - SubProduto
Local cTipo06  := SuperGetMv("MV_RCPETP6",.F.,"'PI'")	// 06 - Produto Intermediario
Local aRet	  := {}

AADD(aRet,cTipo00)
AADD(aRet,cTipo01)
AADD(aRet,cTipo02)
AADD(aRet,cTipo03)
AADD(aRet,cTipo04)
AADD(aRet,cTipo05)
AADD(aRet,cTipo06)

Return aRet