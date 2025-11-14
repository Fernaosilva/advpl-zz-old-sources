#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"

Function RspDw001(aParam)
	Local cCodEmp	:= aParam[1]			//Empresa
	Local cCodFil	:= aParam[2]  			//Filial
	Local cAliasDw	:= AllTrim(aParam[3])	//Alias

/*	
	//	-- Variaveis para teste --
	Local cCodEmp	:= "99"
	Local cCodFil	:= "01"
	Local cAliasDw	:= "DWRSP19901"
*/
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Preparando o ambiente para execucao                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//-- Evita que se consuma licenca
	RpcSetType(3)
	PREPARE ENVIRONMENT EMPRESA cCodEmp FILIAL cCodFil MODULO "RSP"
	 
	//-- Cria tabela temporaria de periodos
	//-- antes de criá-la deve-se eliminar a tabela.
	CONOUT("Criando Tabela para importação de dados do SIGARSP...")
	RspDw001Create(cAliasDw, cCodEmp, cCodFil)
	
	CONOUT("Tabela: " + cAliasDw)
	CONOUT("Empresa/Filial: " + cCodEmp + "/" + cCodFil)
		
	//-- Alimenta tabela temporaria
	CONOUT("Obtendo dados..." )
	RspDw001Fill(cAliasDw, cCodEmp, cCodFil)
	CONOUT(AllTrim(Str((cAliasDw)->(RecCount()))) + " registros processados")
	
	//-- Finalizando o ambiente para execucao
	CONOUT("Importação de dados finalizada..."  )
	RESET ENVIRONMENT 

Return(.T.)


// TURNOVER
Static Function RspDw001Create	(	cAliasDW	,;	//Alias da tabela temporaria
									cCodEmp		,;	//Codigo da Empresa 
									cCodFil		)	//Codigo da Filial 
 	Local cIndexName:= cAliasDw + "1"
	Local cRdd		:= "TOPCONN"
	Local aFields	:= {}
	 
	//-- Elimina a Tabela Criada
	RspDwDelFile(cAliasDW) 
	 
	AADD(aFields, { "M0_EMPRESA",	"C", 2,							0}	)
	AADD(aFields, { "M0_FILIAL",	"C", TamSX3("CTT_FILIAL")[1],	0}	)
	AADD(aFields, { "CTT_CUSTO",	"C", TamSX3("CTT_CUSTO")[1]	,	0}	)
	AADD(aFields, { "DATA_INI",		"D", 8,							0}	)
	AADD(aFields, { "DATA_FIM",		"D", 8,							0}	)
	
	//Este ponto foi avaliado na época do projeto SOYUZ(sinalizei sobre o MSCreate abaixo) e houve orientação de deixar este MSCREATE para que os dados fiquem disponiveis no banco permanentemente 
	IF (lRet:= MSCreate(cAliasDw, aFields, cRdd ))
	    //-- Abre o arquivo em modo Exclusivo
	    DbUseArea(.T., cRdd, cAliasDw, cAliasDW, .F., .F.)
		dbCreateIndex(cIndexName, "M0_EMPRESA+M0_FILIAL+CTT_CUSTO+DATA_INI", { || M0_EMPRESA+M0_FILIAL+CTT_CUSTO+DATA_INI })
	EndIF
Return

Static Function RspDw001Fill(	cAliasDw,;
								cCodEmp,;	//Codigo da Empresa 
								cCodFil)	//Codigo da Filial 
	Local cAliasTmp:= GetNextAlias()
	Local dDataIni
	Local nCont
	Local aCentCust:= {}

	BEGINSQL ALIAS cAliasTmp
		COLUMN RA_ADMISSA AS DATE
		
		SELECT MIN(RA_ADMISSA) AS RA_ADMISSA
		FROM %Table:SRA%
	ENDSQL

	dDataIni:= (cAliasTmp)->RA_ADMISSA + 1 - DAY((cAliasTmp)->RA_ADMISSA) 
	
	DbSelectArea("CTT")
	DbSetOrder(1)
    
    WHILE !CTT->(EOF()) .AND. CTT->CTT_FILIAL = xFilial("CTT")
		AADD(aCentCust, CTT->CTT_CUSTO)
                             
		CTT->(DBSkip())
    END

    WHILE (dDataIni < DATE())
    	dDataFim:= MonthSum(dDataIni, 1) - 1
    
    	For nCont:= 1 to Len(aCentCust)
	    	RecLock(cAliasDw, .T.)
		
			(cAliasDw)->M0_EMPRESA	:=	cCodEmp
			(cAliasDw)->M0_FILIAL	:=	cCodFil
			(cAliasDw)->CTT_CUSTO	:=	aCentCust[nCont]
			(cAliasDw)->DATA_INI	:=	dDataIni			
			(cAliasDw)->DATA_FIM	:=	dDataFim
			
			MsUnlock()
		Next nCont
		
		dDataIni:= MonthSum(dDataIni, 1)
	END
Return

Static Function RspDwDelFile(cAliasDw)
	Local lRet
 
 	//-- Elimina a Tabela Criada 
	If  (lRet:= TcCanOpen(cAliasDw))
	   MsErase(cAliasDw)
	EndIf   
Return lRet