#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"

Function CsaDw001(aParam)
	Local cCodEmp	:= aParam[1]			//Empresa
	Local cCodFil	:= aParam[2]  			//Filial
	Local cAliasDw	:= AllTrim(aParam[3])	//Alias

/*	
	//	-- Variaveis para teste --
	Local cCodEmp	:= "99"
	Local cCodFil	:= "01"
	Local cAliasDw	:= "DWCSA19901"
*/
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Preparando o ambiente para execucao                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 
	//-- Evita que se consuma licenca
	RpcSetType(3)
	PREPARE ENVIRONMENT EMPRESA cCodEmp FILIAL cCodFil MODULO "CSA"
	 
	//-- Cria tabela temporaria de periodos
	//-- antes de criá-la deve-se eliminar a tabela.
	CONOUT("Criando Tabela para importação de dados do SIGACSA...")
	CsaDw001Create(cAliasDw, cCodEmp, cCodFil)

	CONOUT("Tabela: " + cAliasDw)
	CONOUT("Empresa/Filial: " + cCodEmp + "/" + cCodFil)

	//-- Alimenta tabela temporaria
	CONOUT("Obtendo dados..." )
	CsaDw001Fill(cAliasDw, cCodEmp, cCodFil)
	CONOUT(AllTrim(Str((cAliasDw)->(RecCount()))) + " registros processados")
	
	//-- Finalizando o ambiente para execucao
	CONOUT("Importação de dados finalizada..."  )
	RESET ENVIRONMENT 

Return(.T.)


Static Function CsaDw001Create(	cAliasDW	,;	//Alias da tabela temporaria
								cCodEmp		,;	//Codigo da Empresa 
								cCodFil	)		//Codigo da Filial 
 	Local cIndexName:= cAliasDw + "1"
	Local cRdd		:= "TOPCONN"
	Local aFields	:= {}
	 
	//-- Elimina a Tabela Criada
	CsaDwDelFile(cAliasDW) 
	 
	AADD(aFields, { "M0_EMPRESA",	"C", 2,							0}	)
	AADD(aFields, { "M0_FILIAL",	"C", TamSX3("CTT_FILIAL")[1],	0}	)
	AADD(aFields, { "CTT_CUSTO",	"C", TamSX3("CTT_CUSTO")[1],	0}	)
	AADD(aFields, { "DATA_INI",		"D", 8,							0}	)
	AADD(aFields, { "DATA_FIM",		"D", 8,							0}	)
	
	AADD(aFields, { "VL_FOLHA",		"N", 12,						2}	)
	AADD(aFields, { "VL_HEADCNT",	"N", 12,						2}	)	
	AADD(aFields, { "VL_ACAO",		"N", 12,						2}	)
   	AADD(aFields, { "VL_SAIDAS",	"N", 12,						2}	) 	
   	AADD(aFields, { "QT_HEADINI",	"N", 6,							0}	)	
	AADD(aFields, { "QT_HEADCNT",	"N", 6,							0}	)	
   	AADD(aFields, { "QT_SAIDAS",	"N", 6,							0}	)
   	
	//Este ponto foi avaliado na época do projeto SOYUZ e houve orientação de deixar este MSCREATE para que os dados fiquem disponiveis no banco permanentemente 
	IF (lRet:= MSCreate(cAliasDw, aFields, cRdd ))
	    //-- Abre o arquivo em modo Exclusivo
	    DbUseArea(.T., cRdd, cAliasDw, cAliasDW, .F., .F.)
		dbCreateIndex(cIndexName, "M0_EMPRESA+M0_FILIAL+CTT_CUSTO+DATA_INI", { || M0_EMPRESA+M0_FILIAL+CTT_CUSTO+DATA_INI })
	EndIF
Return

Static Function CsaDw001Fill(	cAliasDw,;
								cCodEmp,;	//Codigo da Empresa 
								cCodFil)	//Codigo da Filial 
	Local cAliasTmp:= GetNextAlias()
	Local dDataIni
	Local dDataFim
	Local aHistSal


	BEGINSQL ALIAS cAliasTmp
		COLUMN RA_ADMISSA AS DATE
		
		SELECT MIN(RA_ADMISSA) AS RA_ADMISSA
		FROM %Table:SRA%
	ENDSQL

	dbSelectArea("SRA")
	dbSetOrder(1)
	dbGoTop()
    
    WHILE !SRA->(EOF()) .AND. SRA->RA_FILIAL = xFilial("SRA")
    	dDataIni:= (cAliasTmp)->RA_ADMISSA + 1 - DAY((cAliasTmp)->RA_ADMISSA)    	
    	aHistSal:= fBuscaSal(dDataIni, DATE())
    	nBaseValue:= NIL
    	nHeadCountIni:= NIL
    	   	
	    WHILE (dDataIni < DATE())
	    	dDataFim:= MonthSum(dDataIni, 1) - 1
	    	   	   
	    	RecLock(cAliasDw, .T.)
		
			(cAliasDw)->M0_EMPRESA	:=	cCodEmp
			(cAliasDw)->M0_FILIAL	:=	cCodFil
			(cAliasDw)->CTT_CUSTO	:=	SRA->RA_CC
			(cAliasDw)->DATA_INI	:=	dDataIni			
			(cAliasDw)->DATA_FIM	:=	dDataFim
			
			(cAliasDw)->VL_HEADCNT	:=	0
			(cAliasDw)->VL_ACAO		:=	0
			(cAliasDw)->VL_SAIDAS	:=	0
			(cAliasDw)->QT_HEADCNT	:=	0
			(cAliasDw)->QT_SAIDAS	:=	0			
			
			IF (SRA->RA_ADMISSA > dDataFim)		
				IF (nBaseValue == NIL .OR. nHeadCountIni == NIL .OR. MONTH(dDataIni) == 1)
			    	nBaseValue:= 0
			    	nHeadCountIni:= 0
				EndIf
			Else
				(cAliasDw)->QT_HEADCNT:= GetHeadCount(dDataIni, dDataFim)
			                                
				If ((cAliasDw)->QT_HEADCNT == 1)
					(cAliasDw)->VL_HEADCNT	:=	GetSalary(aHistSal, dDataIni, dDataFim)
	
					If !(SRA->RA_ADMISSA >= dDataIni .AND. SRA->RA_ADMISSA <= dDataFim)
						(cAliasDw)->VL_ACAO:=	GetAction(aHistSal, dDataIni, (cAliasDw)->VL_HEADCNT)
					EndIf
				Else 
					If (SRA->RA_DEMISSA >= dDataIni .AND. SRA->RA_DEMISSA <= dDataFim)
						(cAliasDw)->VL_SAIDAS	:=	GetSalary(aHistSal, dDataIni, dDataFim)
						(cAliasDw)->QT_SAIDAS	:=	1
					EndIf
				EndIf
	
				If (nBaseValue == NIL .OR. nHeadCountIni == NIL .OR. MONTH(dDataIni) == 1)
					nHeadCountIni:= (cAliasDw)->QT_HEADCNT
					nBaseValue:= (cAliasDw)->VL_HEADCNT
				EndIf
	    	EndIf
	    	
			(cAliasDw)->QT_HEADINI	:= nHeadCountIni
			(cAliasDw)->VL_FOLHA	:= nBaseValue
	    								
			MsUnlock()	
			dDataIni:= dDataFim + 1
		END
  
		SRA->(dbSkip())
	END	
Return


Static Function CsaDwDelFile(cAliasDw)
	Local lRet
 
	//-- Elimina a Tabela Criada 
	If  (lRet:= TcCanOpen(cAliasDw))
	   MsErase(cAliasDw)
	EndIf   
Return lRet



Static Function GetSalary(aHistSal, dDataIni, dDataFim)
	Local nSalario:= 0
	
	If Len(aHistSal) > 0
		nPos := Ascan(aHistSal, {|aSal| aSal[3] == MesAno(dDataIni)} )
					
		If nPos > 0
			nSalario:= aHistSal[nPos, 2]
		EndIf
	EndIf
		
	If (nSalario == 0)
		Private Normal:= 1
		Private Descanso:= 0

		fSalario(@nSalario)			
	End
Return nSalario


Static Function GetAction(aHistSal, dDataProc, nSalario)
	Local nAcao:= 0           
	Local nPos:= 0

	If Len(aHistSal) > 0
		nAcao:= nSalario		
		nPos := Ascan(aHistSal, {|aSal| aSal[3] == MesAno(MonthSub(dDataProc, 1))} )
                       
		If nPos > 0
			nAcao-= aHistSal[nPos, 2]
		End
	EndIf
Return nAcao


Static Function GetHeadCount(dDataIni, dDataFim)
	Local nHeadCount:= 0
            
	If (Empty(SRA->RA_DEMISSA) .OR. SRA->RA_DEMISSA > dDataFim)
	   	nHeadCount:= 1
	EndIf
Return nHeadCount