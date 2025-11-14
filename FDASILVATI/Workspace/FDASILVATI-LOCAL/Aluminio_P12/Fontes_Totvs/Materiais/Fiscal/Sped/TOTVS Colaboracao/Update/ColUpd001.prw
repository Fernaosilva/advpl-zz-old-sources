#INCLUDE "Protheus.ch"

#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"
#DEFINE X3_OBRIGAT "Á€"
#DEFINE X3_NAOOBRIGAT "šÀ" 

//------------------------------------------------------------------------
/*/{Protheus.doc} CoUpd001
Funcao que atualiza as tabelas da NF-e e NFS-e Protheus 10

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0 

@param		cUpdate		Nome do Update que deve ser executado.
			aOrdem		Array com a tabela e proxima ordem do campo 

@return		Nil
@obs		
/*/
//-------------------------------------------------------------------------
Function ColUpd001(cUpdate, aOrdem) 
Local aRet      := {{},{},{},{},{},{},{},{},{}}

//+----------------------------------------------------------------------+
//| ESTRUTURA DO ARRAY aRET:                                             |
//+----------------------------------------------------------------------+
//| aRet[01] - Array com os dados SX2                                    |
//| aRet[02] - Array com os dados SIX                                    |
//| aRet[03] - Array com os dados SX3                                    |
//| aRet[04] - Array com os dados SX5                                    |
//| aRet[05] - Array com os dados SX6                                    |
//| aRet[06] - Array com os dados SX7                                    |
//| aRet[07] - Array com os dados SXA                                    |
//| aRet[08] - Array com os dados SXB                                    |
//| aRet[09] - Array com os dados SX1                                    |
//+----------------------------------------------------------------------+

aRet[1] := ColAtuSX2(cUpdate)
aRet[2] := ColAtuSIX(cUpdate)
aRet[3] := ColAtuSX3(cUpdate,@aOrdem)
aRet[4] := ColAtuSX5(cUpdate)
aRet[5] := ColAtuSX6(cUpdate)
aRet[6] := ColAtuSX7(cUpdate)
aRet[7] := ColAtuSXA(cUpdate)
aRet[8] := ColAtuSXB(cUpdate)
aRet[9] := ColAtuSX1(cUpdate)

//-- Atualizacao dos Helps
ColAtuHlp(cUpdate)

Return(aRet)     

//-----------------------------------------------------------------------
/*/{Protheus.doc} ColAtuSX2
Retorna os dados para atualizacao do SX2 conforme update selecionado.

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0 

@param		cUpdate		Nome do Update que deve ser executado.

@return		aSX2		Array com dados para atualizacao do SX2
@obs		
/*/
//-----------------------------------------------------------------------
Static Function ColAtuSX2(cUpdate)
Local aSX2      := {}
/* Ainda nao utilizado, quando for necessario utilizar modelo abaixo como exemplo.
Local cPath     := ""
Local cNome     := ""


Do Case
	
	Case "NFE11R101" $ cUpdate
		
		cNome:= SubStr(Posicione('SX2',1,'DT6','X2_ARQUIVO'),4,5)
		cPath:= Posicione('SX2',1,'DT6','X2_PATH')
		
		AAdd(aSX2,{	"DWY",; 					//Chave
						cPath,;					//Path
						"DWY"+cNome,;			//Nome do Arquivo
						"Feriados Regionais",;	//Nome Port
						"Feriados Relionales",;	//Nome Esp
						"Regional Holidays",;	//Nome Ing
						0,;						//Delete
						"C",;					//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;					//TTS
						"",;					//Rotina
						"S"})					//Pyme	
EndIF 
EndCase				
*/
Local cPath     := ""
Local cNome     := ""

Do Case
	Case "UPDCOL001" $ cUpdate
		cNome:= SubStr(Posicione('SX2',1,'SF2','X2_ARQUIVO'),4,5)
		cPath:= Posicione('SX2',1,'SF2','X2_PATH')
		
		AAdd(aSX2,{	"CKQ",; 					//Chave
						cPath,;					//Path
						"CKQ"+cNome,;			//Nome do Arquivo
						"Monitor Doc. TOTVS Colaboração",;	//Nome Port
						"Monitor Doc. TOTVS Colaboração",;	//Nome Esp
						"Monitor Doc. TOTVS Colaboração",;	//Nome Ing
						0,;						//Delete
						"E",;					//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;					//TTS
						"",;					//Rotina
						"S",;					//Pyme	
						"CKQ_FILIAL+CKQ_MODELO+CKQ_TP_MOV+CKQ_IDERP"})//Unico
		
		AAdd(aSX2,{	"CKO",; 					//Chave
						cPath,;					//Path
						"CKO"+"COL",;			//Nome do Arquivo
						"Controle de Arq.TOTVS Colab.",;	//Nome Port
						"Controle de Arq.TOTVS Colab.",;	//Nome Esp
						"Controle de Arq.TOTVS Colab.",;	//Nome Ing
						0,;						//Delete
						"C",;					//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;					//TTS
						"",;					//Rotina
						"S",;					//Pyme	
						"CKO_ARQUIV"})//Unico
		
		AAdd(aSX2,{	"CKP",; 					//Chave
						cPath,;					//Path
						"CKP"+cNome,;			//Nome do Arquivo
						"Parametros TOTVS Colaboracao   ",;	//Nome Port
						"Parametros TOTVS Colaboracao   ",;	//Nome Esp
						"Parametros TOTVS Colaboracao   ",;	//Nome Ing
						0,;						//Delete
						"E",;					//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;					//TTS
						"",;					//Rotina
						"S",;					//Pyme	
						"CKP_FILIAL+CKP_PARAM"})//Unico
				
						
		AAdd(aSX2,{	"DHJ",; 				//Chave
						cPath,;				//Path
						"DHJ"+cNome,;			//Nome do Arquivo
						"Relação Tp e CFOP",;//Nome Por
						"Relação Tp e CFOP",;//Nome Esp
						"Relação Tp e CFOP",;//Nome Ing
						0,;						//Delete
						"E",;					//Modo - (C)Compartilhado ou (E)Exclusivo
						"",;					//TTS
						"",;					//Rotina
						"S",;					//Pyme	
						"DHJ_FILIAL+DHJ_TPOP+DHJ_CFOP"})					//Unico
				
EndCase				
		
Return(aSX2)
                                                                         

//-----------------------------------------------------------------------
/*/{Protheus.doc} CoAtuSIX
Retorna os dados para atualizacao do SIX conforme update selecionado.

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0 

@param		cUpdate		Nome do Update que deve ser executado.

@return		aSIX		Array com dados para atualizacao do SIX
@obs		
/*/
//-----------------------------------------------------------------------
Static Function ColAtuSIX(cUpdate)

Local aSIX := {}

/* Ainda nao utilizado, quando for necessario utilizar modelo abaixo como exemplo.
Do Case
	
	Case "NFE11R101" $ cUpdate
		//+--------------------+
		//| OPERADORAS x ROTAS |
		//+--------------------+
		aadd(aSIX,{	"DEK",; 										//Indice
					"3",;                  							//Ordem
					"DEK_FILIAL+DEK_ROTA+DEK_FROVEI+DEK_CODOPE",;	//Chave
					"Rota + Frota + Cod. Operad. ",; 				//Descricao Port.
					"",;											//Descricao Spa.
					"",;											//Descricao Eng.
					"S",;											//Proprietario
					"",; 											//F3
					"",; 											//NickName
					"S"})											//ShowPesq
EndCase				
*/

Do Case
	Case "UPDCOL001" $ cUpdate
		//+--------------------+
		//| OPERADORAS x ROTAS |
		//+--------------------+
		//////////////////////
		//Índices tabela CKQ//
		//////////////////////
		aadd(aSIX,{"CKQ",; 										//Indice
					"1",;                  							//Ordem
					"CKQ_FILIAL+CKQ_MODELO+CKQ_TP_MOV+CKQ_IDERP",;//Chave
					"Filial + Modelo + Tipo Movimento + ID do ERP",;	//Descricao Port.
					"Filial + Modelo + Tipo Movimento + ID do ERP",;	//Descricao Spa.
					"Filial + Modelo + Tipo Movimento + ID do ERP",;	//Descricao Eng.
					"S",;											//Proprietario
					"",; 											//F3
					"",; 											//NickName
					"S"})											//ShowPesq
					
		aadd(aSIX,{"CKQ",; 													//Indice
					"2",;                  										//Ordem
					"CKQ_FILIAL+CKQ_MODELO+CKQ_TP_MOV+CKQ_SERIE+CKQ_NUMERO",;//Chave
					"Filial + Modelo + Tipo Movimento + Serie +  Numero",;	//Descricao Port.
					"Filial + Modelo + Tipo Movimento + Serie +  Numero",;	//Descricao Spa.
					"Filial + Modelo + Tipo Movimento + Serie +  Numero",;	//Descricao Eng.
					"S",;											//Proprietario
					"",; 											//F3
					"",; 											//NickName
					"S"})											//ShowPesq
		
		aadd(aSIX,{"CKQ",; 											//Indice
					"3",;                  								//Ordem
					"CKQ_FILIAL+CKQ_MODELO+CKQ_TP_MOV+CKQ_STATUS",;	//Chave
					"Filial + Modelo + Tipo Movimento + Status",;		//Descricao Port.
					"Filial + Modelo + Tipo Movimento + Status",;		//Descricao Spa.
					"Filial + Modelo + Tipo Movimento + Status",;		//Descricao Eng.
					"S",;											//Proprietario
					"",; 											//F3
					"",; 											//NickName
					"S"})											//ShowPesq
		
		aadd(aSIX,{"CKQ",; 											//Indice
					"4",;                  								//Ordem
					"CKQ_FILIAL+CKQ_MODELO+CKQ_TP_MOV+CKQ_CODEDI",;	//Chave
					"Filial + Modelo + Tipo Movimento + Codigo EDI",;	//Descricao Port.
					"Filial + Modelo + Tipo Movimento + Codigo EDI",;	//Descricao Spa.
					"Filial + Modelo + Tipo Movimento + Codigo EDI",;	//Descricao Eng.
					"S",;											//Proprietario
					"",; 											//F3
					"",; 											//NickName
					"S"})											//ShowPesq
		
		aadd(aSIX,{"CKQ",; 											//Indice
					"5",;                  								//Ordem
					"CKQ_FILIAL+DTOS(CKQ_DT_GER)+CKQ_HR_GER",;	//Chave
					"Filial + Modelo + Data de Geração + Hora da geração",;	//Descricao Port.
					"Filial + Modelo + Data de Geração + Hora da geração",;	//Descricao Spa.
					"Filial + Modelo + Data de Geração + Hora da geração",;	//Descricao Eng.
					"S",;											//Proprietario
					"",; 											//F3
					"",; 											//NickName
					"S"})											//ShowPesq
					
		//////////////////////
		//Índices tabela CKO//
		//////////////////////						
	
		aadd(aSIX,{"CKO",; 										//Indice
					"1",;                  							//Ordem
					"CKO_ARQUIV",;//Chave
					"Arquivo",;	//Descricao Port.
					"Arquivo",;	//Descricao Spa.
					"Arquivo",;	//Descricao Eng.
					"S",;											//Proprietario
					"",; 											//F3
					"",; 											//NickName
					"S"})											//ShowPesq
				
	
		aadd(aSIX,{"CKO",; 											//Indice
					"2",;                  								//Ordem
					"CKO_ARQUIV+CKO_TP_MOV+CKO_FLAG",;						//Chave
					"Arquivo + Tipo Movimento + Flag de retorno",;	//Descricao Port.
					"Arquivo + Tipo Movimento + Flag de retorno",;	//Descricao Spa.
					"Arquivo + Tipo Movimento + Flag de retorno",;	//Descricao Eng.
					"S",;											//Proprietario
					"",; 											//F3
					"",; 											//NickName
					"S"})											//ShowPesq
		
		aadd(aSIX,{"CKO",; 										//Indice
					"3",;                  							//Ordem
					"CKO_IDERP+DTOS(CKO_DT_GER)",;			//Chave
					"ID do ERP + Data de geração",;	//Descricao Port.
					"ID do ERP + Data de geração",;	//Descricao Spa.
					"ID do ERP + Data de geração",;	//Descricao Eng.
					"S",;											//Proprietario
					"",; 											//F3
					"",; 											//NickName
					"S"})											//ShowPesq
		
		aadd(aSIX,{"CKO",; 										//Indice
					"4",;                  							//Ordem
					"CKO_CODEDI+CKO_FLAG+DTOS(CKO_DT_RET)",;		//Chave
					"Código EDI + Flag de retorno +Data de retorno",;	//Descricao Port.
					"Código EDI + Flag de retorno +Data de retorno",;	//Descricao Spa.
					"Código EDI + Flag de retorno +Data de retorno",;	//Descricao Eng.
					"S",;											//Proprietario
					"",; 											//F3
					"",; 											//NickName
					"S"})											//ShowPesq
		//////////////////////
		//Índices tabela CKP//
		//////////////////////
	
		aadd(aSIX,{	"CKP",; 						//Indice
					"1",;                  			//Ordem
					"CKP_FILIAL + CKP_PARAM",;		//Chave
					"Filial + Parâmetro",;			//Descricao Port.
					"Filial + Parâmetro",;			//Descricao Port.
					"Filial + Parâmetro",;			//Descricao Port.
					"S",;								//Proprietario
					"",; 								//F3
					"",; 								//NickName
					"S"})								//ShowPesq
		
		//////////////////////
		//Indices tabela DHJ//
		//////////////////////
	
		aadd(aSIX,{"DHJ",; 									//Indice
					"1",;                  				//Ordem
					"DHJ_FILIAL+DHJ_TPOP+DHJ_CFOP",;			//Chave
					"Filial + Tipo de Operação + CFOP",;	//Descricao Port.
					"Filial + Tipo de Operação + CFOP",;	//Descricao Port.
					"Filial + Tipo de Operação + CFOP",;	//Descricao Port.
					"S",;										//Proprietario
					"",; 										//F3
					"",; 										//NickName
					"S"})										//ShowPesq
					
		aadd(aSIX,{"DHJ",; 									//Indice
					"2",;                  				//Ordem
					"DHJ_FILIAL+DHJ_CFOP+DHJ_TPOP",;			//Chave
					"Filial  + CFOP + Tipo de Operação",;	//Descricao Port.
					"Filial  + CFOP + Tipo de Operação",;	//Descricao Port.
					"Filial  + CFOP + Tipo de Operação",;	//Descricao Port.
					"S",;										//Proprietario
					"",; 										//F3
					"",; 										//NickName
					"S"})
		
		aadd(aSIX,{"SDT",; 									//Indice
					"4",;                  				//Ordem
					"DT_FILIAL+DT_FORNEC+DT_LOJA+DT_DOC+DT_SERIE+DT_ITEM",;			//Chave
					"Filial  + Prov/Clien+Tienda + Documento + Serie + Item",;	//Descricao Port.
					"Filial  + Prov/Clien+Tienda + Documento + Serie + Item",;	//Descricao Port.
					"Filial  + Prov/Clien+Tienda + Documento + Serie + Item",;	//Descricao Port.
					"S",;										//Proprietario
					"",; 										//F3
					"",; 										//NickName
					"S"})
EndCase
					
Return(aSIX)
//-----------------------------------------------------------------------
/*/{Protheus.doc} CoAtuSX3
Retorna os dados para atualizacao do SX3 conforme update selecionado.

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0 

@param		cUpdate		Nome do Update que deve ser executado.

@return		aSX3		Array com dados para atualizacao do SX3
@obs		
/*/
//-----------------------------------------------------------------------
Static Function ColAtuSX3(cUpdate, aOrdem)

Local aSX3      := {}
Local aPropCpos	:= {}

Local lExist		:= .F.

Local cOrdem		:= ""
Local cOrdem2		:= ""

Private aOrdAli := {}

Default	aOrdem	:= {}

//+-----------------------------------+
//|VERIFICA AS PROPRIEDADES DOS CAMPOS|
//+-----------------------------------+
aPropCpos	:= getPropSX3()

Do Case
	
	Case "UPDCOL001" $ cUpdate
	
		/////////////////////
		//Campos tabela CKQ//
		/////////////////////
	
		cOrdem:=RetornaOrdem("CKQ",@aOrdem)
		IF (cOrdem == "01")
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKQ_FILIAL')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKQ",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"CKQ_FILIAL",;				//Campo
					"C",;						//Tipo
					FWSizeFilial(),;						//Tamanho
					0,;					   		//Decimal
					"Filial",;			       	//Titulo
					"Filial",;						//Titulo SPA
					"Filial",;						//Titulo ENG
					"Filial do Sistema",;    	//Descricao
					"Filial do Sistema",;		//Descricao SPA
					"Filial do Sistema",;		//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[1][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {"Filial do Sistema	"} 
					   					  
		aPHelpEng := {"System Branch		"}  
					  
		aPHelpSpa := {"Sucursal del sistema		"}   
		
		PutHelp("PCKQ_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		IF !lExist .or. (CKQ->(FieldPos('CKQ_MODELO')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKQ_MODELO')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{	"CKQ",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKQ_MODELO",;				//Campo
					"C",;						//Tipo
					003,;						//Tamanho
					0,;					   		//Decimal
					"Modelo",;			       	//Titulo
					"Modelo",;						//Titulo SPA
					"Modelo",;						//Titulo ENG					
					"Modelo do Documento",; 	//Descricao
					"Modelo do Documento",;	//Descricao SPA
					"Modelo do Documento",;	//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {"Modelo do documento                    "}					
					  
		aPHelpEng := {"Modelo do documento                    "}					
					  
		aPHelpSpa := {"Modelo do documento                    "}
		
		PutHelp("PCKQ_MODELO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
		
		IF !lExist .or. (CKQ->(FieldPos('CKQ_TP_MOV')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
				cOrdem2 := GetOrdem('CKQ_TP_MOV')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKQ",;					//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"CKQ_TP_MOV",	;			//Campo
					"C",;						//Tipo
					001,;						//Tamanho
					0,;					   		//Decimal
					"Tp. Mov",;		       //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG					
					"Tipo do Movimento",; 	//Descricao
					"Tipo do Movimento",;	//Descricao SPA
					"Tipo do Movimento",;	//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
		
		aPHelpPor := {"Tipo do movimento: 1 - Emissao e       ",;
					"2 - Recebimento.                       "}
					
					  
		aPHelpEng := {"Tipo do movimento: 1 - Emissao e       ",;
					"2 - Recebimento.                       "}					
					  
		aPHelpSpa := {"Tipo do movimento: 1 - Emissao e       ",;
					"2 - Recebimento.                       "}
		
		PutHelp("PCKQ_TP_MOV",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
								
		
		IF !lExist .or. (CKQ->(FieldPos('CKQ_CODEDI')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKQ_CODEDI')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{	"CKQ",;				//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKQ_CODEDI",	;			//Campo
					"C",;						//Tipo
					003,;						//Tamanho
					0,;					   		//Decimal
					"Codigo EDI",;		       //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG					
					"Codigo do EDI",;		 	//Descricao
					"Codigo do EDI",;			//Descricao SPA
					"Codigo do EDI",;			//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor := {"Codigo do EDI, este código se refere   ",;
					"ao tipo de documento/ transação que a  ",;
					"NeoGrid aguarda receber.               "}
										  
		aPHelpEng := {"Codigo do EDI, este código se refere   ",;
					"ao tipo de documento/ transação que a  ",;
					"NeoGrid aguarda receber.               "}					
					  
		aPHelpSpa := {"Codigo do EDI, este código se refere   ",;
					"ao tipo de documento/ transação que a  ",;
					"NeoGrid aguarda receber.               "}
		
		PutHelp("PCKQ_CODEDI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		
		IF !lExist .or. (CKQ->(FieldPos('CKQ_ARQUIV')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKQ_ARQUIV')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKQ",;				//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKQ_ARQUIV",	;			//Campo
					"C",;						//Tipo
					Iif(lExist,TamSX3("CKQ_ARQUIV")[1],30),;						//Tamanho
					0,;					   		//Decimal
					"Nome Arquivo",;	       //Titulo
					"Nome Arquivo",;			//Titulo SPA
					"Nome Arquivo",;			//Titulo ENG					
					"Nome do arquivo gerado",;//Descricao
					"Nome do arquivo gerado",;//Descricao SPA
					"Nome do arquivo gerado",;//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor := {"Nome do arquivo gerado no diretório,   ",;
					"para transmissão pelo Integrador da    ",;
					"NeoGrid.                               "}
										  
		aPHelpEng := {"Nome do arquivo gerado no diretório,   ",;
					"para transmissão pelo Integrador da    ",;
					"NeoGrid.                               "}					
					  
		aPHelpSpa := {"Nome do arquivo gerado no diretório,   ",;
					"para transmissão pelo Integrador da    ",;
					"NeoGrid.                               "}
		
		PutHelp("PCKQ_ARQUIV",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		IF !lExist .or. (CKQ->(FieldPos('CKQ_STATUS')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKQ_STATUS')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{	"CKQ",;				//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKQ_STATUS",	;			//Campo
					"C",;						//Tipo
					2,;							//Tamanho
					0,;					   		//Decimal
					"Status Doc.",; 			//Titulo
					"Status Doc.",;						//Titulo SPA
					"Status Doc.",;						//Titulo ENG					
					"Status do Documento",;	//Descricao
					"Status do Documento",;	//Descricao SPA
					"Status do Documento",;	//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor := {"Código do STATUS do documento.         "}					
										  
		aPHelpEng := {"Código do STATUS do documento.         "}
					  
		aPHelpSpa := {"Código do STATUS do documento.         "}
							
		PutHelp("PCKQ_STATUS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		
		IF !lExist .or. (CKQ->(FieldPos('CKQ_DESSTA')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKQ_DESSTA')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKQ",;				//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKQ_DESSTA",	;			//Campo
					"C",;						//Tipo
					40,;							//Tamanho
					0,;					   		//Decimal
					"Desc.STATUS",; 			//Titulo
					"Desc.STATUS",;			//Titulo SPA
					"Desc.STATUS",;			//Titulo ENG					
					"Descrição do STATUS",;	//Descricao
					"Descrição do STATUS",;	//Descricao SPA
					"Descrição do STATUS",;	//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor := {"Descrição sobre o STATUS do documento. "}
					
		aPHelpEng := {"Descrição sobre o STATUS do documento. "}				
					  
		aPHelpSpa := {"Descrição sobre o STATUS do documento. "}
		
		PutHelp("PCKQ_DESSTA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		
		IF !lExist .or. (CKQ->(FieldPos('CKQ_IDERP')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKQ_IDERP')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{	"CKQ",;				//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKQ_IDERP",;				//Campo
					"C",;						//Tipo
					50,;						//Tamanho
					0,;					   		//Decimal
					"ID ERP",;		 			//Titulo
					"ID ERP",;						//Titulo SPA
					"ID ERP",;						//Titulo ENG					
					"ID gerado pela ERP",;	//Descricao
					"ID gerado pela ERP",;	//Descricao SPA
					"ID gerado pela ERP",;	//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor :=  {"ID gerado pelo ERP, utilizado para man-",;
					"ter as funcionalidades anteriores do   ",;
					"ERP sem o uso do novo TOTVS Colaboracao"}
					
		aPHelpEng :=  {"ID gerado pelo ERP, utilizado para man-",;
					"ter as funcionalidades anteriores do   ",;
					"ERP sem o uso do novo TOTVS Colaboracao"}				
					  
		aPHelpSpa :=  {"ID gerado pelo ERP, utilizado para man-",;
					"ter as funcionalidades anteriores do   ",;
					"ERP sem o uso do novo TOTVS Colaboracao"}
		
		PutHelp("PCKQ_IDERP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		IF !lExist .or. (CKQ->(FieldPos('CKQ_SERIE')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKQ_SERIE')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKQ",;				//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKQ_SERIE",;				//Campo
					"C",;						//Tipo
					TamSx3("F2_SERIE")[1],;	//Tamanho
					0,;					   		//Decimal
					"Serie",;		 			//Titulo
					"Serie",;						//Titulo SPA
					"Serie",;						//Titulo ENG					
					"Serie do documento",;	//Descricao
					"Serie do documento",;	//Descricao SPA
					"Serie do documento",;	//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor := {"Serie do documento, gerado somente    ",;
					"para documentos que tenham esta infor- ",;
					"mação.                                 "}
					
		aPHelpEng := {"Serie do documento, gerado somente    ",;
					"para documentos que tenham esta infor- ",;
					"mação.                                 "}				
					  
		aPHelpSpa := {"Serie do documento, gerado somente    ",;
					"para documentos que tenham esta infor- ",;
					"mação.                                 "}
		
		PutHelp("PCKQ_SERIE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		
		IF !lExist .or. (CKQ->(FieldPos('CKQ_NUMERO')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKQ_NUMERO')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKQ",;					//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKQ_NUMERO",;				//Campo
					"C",;						//Tipo
					TamSx3("F2_DOC")[1],;		//Tamanho
					0,;					   		//Decimal
					"Numero",;		 			//Titulo
					"Numero",;						//Titulo SPA
					"Numero",;						//Titulo ENG					
					"Serie do documento",;	//Descricao
					"Serie do documento",;	//Descricao SPA
					"Serie do documento",;	//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor := {"Numero do documento, gerado somente   ",;
					"para documentos que tenham esta infor- ",;
					"mação.                                 "}
					
		aPHelpEng := {"Numero do documento, gerado somente   ",;
					"para documentos que tenham esta infor- ",;
					"mação.                                 "}				
					  
		aPHelpSpa := {"Numero do documento, gerado somente   ",;
					"para documentos que tenham esta infor- ",;
					"mação.                                 "}
		
		PutHelp("PCKQ_NUMERO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		IF !lExist .or. (CKQ->(FieldPos('CKQ_DT_GER')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKQ_DT_GER')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKQ",;					//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKQ_DT_GER",	;			//Campo
					"D",;						//Tipo
					008,;						//Tamanho
					0,;					   		//Decimal
					"Data Geração",;		    //Titulo
					"Data Geração",;						//Titulo SPA
					"Data Geração",;						//Titulo ENG					
					"Data de Geração Arquivo",;		//Descricao
					"Data de Geração Arquivo",;		//Descricao SPA
					"Data de Geração Arquivo",;		//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor := {"Data de geração do arquivo no         ",;
						"diretório para ser lido pelo integra- ",;
						"dor NeoGrid.                          "}					
										  
		aPHelpEng := {"Data de geração do arquivo no         ",;
						"diretório para ser lido pelo integra- ",;
						"dor NeoGrid.                          "}				
					  
		aPHelpSpa := {"Data de geração do arquivo no         ",;
						"diretório para ser lido pelo integra- ",;
						"dor NeoGrid.                          "}
		
		PutHelp("PCKQ_DT_GER",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		IF !lExist .or. (CKQ->(FieldPos('CKQ_HR_GER')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKQ_HR_GER')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKQ",;					//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKQ_HR_GER",	;			//Campo
					"C",;						//Tipo
					008,;						//Tamanho
					0,;					   		//Decimal
					"Hora Geração",;		    //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG					
					"Hora da Geração",;		//Descricao
					"Hora da Geração",;		//Descricao SPA
					"Hora da Geração",;		//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor := {"Hora de geração do arquivo no         ",;
						"diretório para ser lido pelo integra- ",;
						"dor NeoGrid.                          "}					
										  
		aPHelpEng := {"Hora de geração do arquivo no         ",;
						"diretório para ser lido pelo integra- ",;
						"dor NeoGrid.                          "}				
					  
		aPHelpSpa := {"Hora de geração do arquivo no         ",;
						"diretório para ser lido pelo integra- ",;
						"dor NeoGrid.                          "}
		
		PutHelp("PCKQ_HR_GER",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		IF !lExist .or. (CKQ->(FieldPos("CKQ_AMBIEN")) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else
			cOrdem2 := GetOrdem("CKQ_AMBIEN")
			lExist  := .T.
		EndIf

		Aadd(aSX3,{"CKQ",;							//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKQ_AMBIEN",;					//Campo
					"C",;							//Tipo
					001,;							//Tamanho
					0,;						   		//Decimal
					"Ambiente",;					//Titulo
					"",;							//Titulo SPA
					"",;							//Titulo ENG					
					"Ambiente",;					//Descricao
					"Ambiente",;					//Descricao SPA
					"Ambiente",;		 			//Descricao ENG
					"",;				 			//Picture
					"Pertence('12')",;	 			//VALID
					aPropCpos[4][2][1],;			//USADO
					"",;							//RELACAO
					"",;	   						//F3
					1,;		   						//NIVEL
					aPropCpos[4][2][2],;			//RESERV
					"",;							//CHECK
					"",;							//TRIGGER
					"S",;							//PROPRI
					"N",;							//BROWSE
					"A",;							//VISUAL
					"R",;							//CONTEXT
					"",;							//OBRIGAT
					"",;							//VLDUSER
					"1=Producao;2=Ambiente",;		//CBOX
					"1=Producao;2=Ambiente",;		//CBOX SPA
					"1=Producao;2=Ambiente",;		//CBOX ENG
					"",;							//PICTVAR
					"",;							//WHEN
					"",;							//INIBRW
					"",;							//SXG
					"",;							//FOLDER
					"S"})							//PYME
			
		aPHelpPor := {	"Indica ambiente em que ",;
						"documento foi enviado. " }

		aPHelpEng :=  {	"Indica ambiente em que ",;
						"documento foi enviado. " }
 
		aPHelpSpa :=  {	"Indica ambiente em que ",;
						"documento foi enviado. " }

		PutHelp("PCKQ_AMBIEN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		///////////////////////
		//Alteração Materiais//
		///////////////////////
		
		IF !lExist .or. (CKQ->(FieldPos('CKQ_CODERR')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKQ_CODERR')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKQ",;					//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKQ_CODERR",	;			//Campo
					"C",;						//Tipo
					006,;						//Tamanho
					0,;					   		//Decimal
					"Codigo do Erro",;		    //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG					
					"Codigo do Erro",;		//Descricao
					"Codigo do Erro",;		//Descricao SPA
					"Codigo do Erro",;		//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor := {"Código do erro de processamento       ",;
						"do XML Neogrid específico    ",;
						"para cada módulo.                     "}					
										  
		aPHelpEng := {"Código do erro de processamento       ",;
						"do XML Neogrid específico    ",;
						"para cada módulo.                     "}			
					  
		aPHelpSpa := {"Código do erro de processamento       ",;
						"do XML Neogrid específico    ",;
						"para cada módulo.                     "}
		
		PutHelp("PCKQ_CODERR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		IF !lExist .or. (CKQ->(FieldPos('CKQ_FILPRO')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKQ_FILPRO')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKQ",;					//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKQ_FILPRO",	;			//Campo
					"C",;						//Tipo
					008,;						//Tamanho
					0,;					   		//Decimal
					"Filial de Proc.",;		    //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG					
					"Filial de Processamento",;		//Descricao
					"Filial de Processamento",;		//Descricao SPA
					"Filial de Processamento",;		//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor := {"Filial de processamento   ",;
						"do arquivo XML    ",;
						"Neogrid.                     "}					
										  
		aPHelpEng := {"Filial de processamento   ",;
						"do arquivo XML    ",;
						"Neogrid.                     "}			
					  
		aPHelpSpa := {"Filial de processamento   ",;
						"do arquivo XML    ",;
						"Neogrid.                     "}	
		
		PutHelp("PCKQ_FILPRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		
		/////////////////////
		//Campos tabela CKO//
		/////////////////////
		cOrdem:=RetornaOrdem("CKO",@aOrdem)
		IF (cOrdem == "01")	
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKO_FILIAL')	
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKO",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"CKO_FILIAL",;				//Campo
					"C",;						//Tipo
					FWSizeFilial(),;						//Tamanho
					0,;					   		//Decimal
					"Filial",;			       	//Titulo
					"Filial",;						//Titulo SPA
					"Filial",;						//Titulo ENG
					"Filial do Sistema",;   	//Descricao
					"Filial do Sistema",;	//Descricao SPA
					"Filial do Sistema",;	//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[1][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {"Filial do Sistema	"} 
					   					  
		aPHelpEng := {"System Branch		"}  
					  
		aPHelpSpa := {"Sucursal del sistema		"}   
		
		PutHelp("PCKO_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		
		IF !lExist .or. (CKO->(FieldPos('CKO_ARQUIV')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKO_ARQUIV')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKO",;					//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"CKO_ARQUIV",	;			//Campo
					"C",;						//Tipo
					Iif(lExist,TamSX3("CKO_ARQUIV")[1],30),;						//Tamanho
					0,;					   		//Decimal
					"Nome Arquivo",;		       //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG					
					"Nome do arquivo gerado",;//Descricao
					"Nome do arquivo gerado",;//Descricao SPA
					"Nome do arquivo gerado",;//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor := {"Nome do arquivo gerado no diretório,   ",;
					"para transmissão pelo Integrador da    ",;
					"NeoGrid.                               "}
										  
		aPHelpEng := {"Nome do arquivo gerado no diretório,   ",;
					"para transmissão pelo Integrador da    ",;
					"NeoGrid.                               "}					
					  
		aPHelpSpa := {"Nome do arquivo gerado no diretório,   ",;
					"para transmissão pelo Integrador da    ",;
					"NeoGrid.                               "}
		
		PutHelp("PCKO_ARQUIV",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		
		IF !lExist .or. (CKO->(FieldPos('CKO_STATUS')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKO_STATUS')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKO",;					//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKO_STATUS",	;			//Campo
					"C",;						//Tipo
					2,;							//Tamanho
					0,;					   		//Decimal
					"Status Arq.",; 			//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG					
					"Status do Arquivo",;	//Descricao
					"Status do Arquivo",;	//Descricao SPA
					"Status do Arquivo",;	//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor := {"STATUS do arquivo gerado.              "}					
										  
		aPHelpEng := {"STATUS do arquivo gerado.              "}
					  
		aPHelpSpa := {"STATUS do arquivo gerado.              "}
							
		PutHelp("PCKO_STATUS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		IF !lExist .or. (CKO->(FieldPos('CKO_DESSTA')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKO_DESSTA')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKO",;				//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKO_DESSTA",	;			//Campo
					"C",;						//Tipo
					40,;							//Tamanho
					0,;					   		//Decimal
					"Desc.STATUS",; 			//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG					
					"Descrição do STATUS",;	//Descricao
					"Descrição do STATUS",;	//Descricao SPA
					"Descrição do STATUS",;	//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor := {"Descrição sobre o STATUS do arquivo.   "}
					
		aPHelpEng := {"Descrição sobre o STATUS do arquivo.   "}				
					  
		aPHelpSpa := {"Descrição sobre o STATUS do arquivo.   "}
		
		PutHelp("PCKO_DESSTA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		IF !lExist .or. (CKO->(FieldPos('CKO_XMLENV')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKO_XMLENV')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKO",;				//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKO_XMLENV",	;			//Campo
					"M",;						//Tipo
					10,;						//Tamanho
					0,;					   		//Decimal
					"XML Envio",;		       //Titulo
					"XML Envio",;				//Titulo SPA
					"XML Envio",;				//Titulo ENG					
					"XML de envio para NeoGrid",;//Descricao
					"XML de envio para NeoGrid",;//Descricao SPA
					"XML de envio para NeoGrid",;//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {"XML criado pelo ERP e gravado no       ",;
					"diretório OUT do integrador da NeoGrid."}					
					  
		aPHelpEng := {"XML criado pelo ERP e gravado no       ",;
					"diretório OUT do integrador da NeoGrid."}					
					  
		aPHelpSpa := {"XML criado pelo ERP e gravado no       ",;
					"diretório OUT do integrador da NeoGrid."}
		
		PutHelp("PCKO_XMLENV",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		IF !lExist .or. (CKO->(FieldPos('CKO_XMLRET')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKO_XMLRET')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKO",;				//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKO_XMLRET",	;			//Campo
					"M",;						//Tipo
					10,;						//Tamanho
					0,;					   		//Decimal
					"XML Retorno",;		       //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG					
					"XML de retorno da NeoGrid",;//Descricao
					"XML de retorno da NeoGrid",;//Descricao SPA
					"XML de retorno da NeoGrid",;//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor := {"XML importado do diretório IN do inte- ",;
					"grador da NeoGrid, XML com a resposta  ",;
					"do XML gravado no campo CKO_XMLENV.    "}
										  
		aPHelpEng := {"XML importado do diretório IN do inte- ",;
					"grador da NeoGrid, XML com a resposta  ",;
					"do XML gravado no campo CKO_XMLENV.    "}					
					  
		aPHelpSpa := {"XML importado do diretório IN do inte- ",;
					"grador da NeoGrid, XML com a resposta  ",;
					"do XML gravado no campo CKO_XMLENV.    "}
		
		PutHelp("PCKO_XMLRET",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		IF !lExist .or. (CKO->(FieldPos('CKO_DT_GER')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKO_DT_GER')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKO",;					//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKO_DT_GER",	;			//Campo
					"D",;						//Tipo
					008,;						//Tamanho
					0,;					   		//Decimal
					"Data Geracao",;		    //Titulo
					"Data Geracao",;			//Titulo SPA
					"Data Geracao",;			//Titulo ENG					
					"Data de Geração Arquivo",;	//Descricao
					"Data de Geração Arquivo",;	//Descricao SPA
					"Data de Geração Arquivo",;	//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor := {"Data de geração do arquivo no         ",;
						"diretório para ser lido pelo integra- ",;
						"dor NeoGrid.                           "}					
										  
		aPHelpEng := {"Data de geração do arquivo no         ",;
						"diretório para ser lido pelo integra- ",;
						"dor NeoGrid.                           "}				
					  
		aPHelpSpa := {"Data de geração do arquivo no         ",;
						"diretório para ser lido pelo integra- ",;
						"dor NeoGrid.                           "}
		
		PutHelp("PCKO_DT_GER",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
			IF !lExist .or. (CKO->(FieldPos('CKO_HR_GER')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKO_HR_GER')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKO",;					//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKO_HR_GER",	;			//Campo
					"C",;						//Tipo
					008,;						//Tamanho
					0,;					   		//Decimal
					"Hora Geracao",;		    //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG					
					"Hora da Geração Arquivo",;	//Descricao
					"Hora da Geração Arquivo",;	//Descricao SPA
					"Hora da Geração Arquivo",;	//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor := {"Hora de geração do arquivo no         ",;
						"diretório para ser lido pelo integra- ",;
						"dor NeoGrid.                          "}					
										  
		aPHelpEng := {"Hora de geração do arquivo no         ",;
						"diretório para ser lido pelo integra- ",;
						"dor NeoGrid.                          "}				
					  
		aPHelpSpa := {"Hora de geração do arquivo no         ",;
						"diretório para ser lido pelo integra- ",;
						"dor NeoGrid.                          "}
		
		PutHelp("PCKO_HR_GER",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		
		IF !lExist .or. (CKO->(FieldPos('CKO_DT_RET')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKO_DT_RET')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKO",;					//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKO_DT_RET",	;			//Campo
					"D",;						//Tipo
					008,;						//Tamanho
					0,;					   		//Decimal
					"Data Retorno",;		    //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG					
					"Data de Retorno Arquivo",;		//Descricao
					"Data de Retorno Arquivo",;		//Descricao SPA
					"Data de Retorno Arquivo",;		//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor := {"Data da gravação do arquivo no dire - ",;
						"tório de arquivos de retorno pelo in -",;
						"tegrador da NeoGrid.                  "}					
										  
		aPHelpEng := {"Data da gravação do arquivo no dire - ",;
						"tório de arquivos de retorno pelo in -",;
						"tegrador da NeoGrid.                  "}						
					  
		aPHelpSpa := {"Data da gravação do arquivo no dire - ",;
						"tório de arquivos de retorno pelo in -",;
						"tegrador da NeoGrid.                  "}			
		
		PutHelp("PCKO_DT_RET",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		IF !lExist .or. (CKO->(FieldPos('CKO_HR_RET')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKO_HR_RET')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKO",;					//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKO_HR_RET",	;			//Campo
					"C",;						//Tipo
					008,;						//Tamanho
					0,;					   		//Decimal
					"Hora Retorno",;		    //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG					
					"Hora de Retorno Arquivo",;		//Descricao
					"Hora de Retorno Arquivo",;		//Descricao SPA
					"Hora de Retorno Arquivo",;		//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor := {"Hora da gravação do arquivo no dire - ",;
						"tório de arquivos de retorno pelo in -",;
						"tegrador da NeoGrid.                  "}					
										  
		aPHelpEng := {"Hora da gravação do arquivo no dire - ",;
						"tório de arquivos de retorno pelo in -",;
						"tegrador da NeoGrid.                  "}			
					  
		aPHelpSpa := {"Hora da gravação do arquivo no dire - ",;
						"tório de arquivos de retorno pelo in -",;
						"tegrador da NeoGrid.                  "}
		
		PutHelp("PCKO_HR_RET",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
			
		IF !lExist .or. (CKO->(FieldPos('CKO_IDERP')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKO_IDERP')
			lExist  := .T.			
		EndIf			
		
		Aadd(aSX3,{"CKO",;					//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKO_IDERP",;				//Campo
					"C",;						//Tipo
					50,;						//Tamanho
					0,;					   		//Decimal
					"ID ERP",;		 			//Titulo
					"ID ERP",;						//Titulo SPA
					"ID ERP",;						//Titulo ENG					
					"ID gerado pelo ERP",;	//Descricao
					"ID gerado pelo ERP",;	//Descricao SPA
					"ID gerado pelo ERP",;	//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor :=  {"ID gerado pelo ERP, utilizado para man-",;
					"ter as funcionalidades anteriores do   ",;
					"ERP sem o uso do novo TOTVS Colaboracao 2.0"}
					
		aPHelpEng :=  {"ID gerado pelo ERP, utilizado para man-",;
					"ter as funcionalidades anteriores do   ",;
					"ERP sem o uso do novo TOTVS Colaboracao  2.0"}				
					  
		aPHelpSpa :=  {"ID gerado pelo ERP, utilizado para man-",;
					"ter as funcionalidades anteriores do   ",;
					"ERP sem o uso do novo TOTVS Colaboracao 2.0"}
		
		PutHelp("PCKO_IDERP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
				
				
		IF !lExist .or. (CKO->(FieldPos('CKO_TP_MOV')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKO_TP_MOV')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKO",;					//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;			//Ordem
					"CKO_TP_MOV",	;			//Campo
					"C",;						//Tipo
					001,;						//Tamanho
					0,;					   		//Decimal
					"Tp. Moviment",;	       //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG					
					"Tipo do Movimento",; 	//Descricao
					"Tipo do Movimento",;	//Descricao SPA
					"Tipo do Movimento",;	//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
		
		aPHelpPor := {"Tipo do movimento: 1 - Emissão e       ",;
					"2 - Recebimento.                       "}
					
					  
		aPHelpEng := {"Tipo do movimento: 1 - Emissão e       ",;
					"2 - Recebimento.                       "}					
					  
		aPHelpSpa := {"Tipo do movimento: 1 - Emissão e       ",;
					"2 - Recebimento.                       "}
		
		PutHelp("PCKO_TP_MOV",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		IF !lExist .or. (CKO->(FieldPos('CKO_FLAG')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKO_FLAG')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKO",;					//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKO_FLAG",;				//Campo
					"C",;						//Tipo
					001,;	//Tamanho
					0,;					   		//Decimal
					"Flag Exp.",;		 			//Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG					
					"Flag de exportação",;	//Descricao
					"Flag de exportação",;	//Descricao SPA
					"Flag de exportação",;	//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor :={	"Flag de exportação utilizado para os   ",;
						"recebimetnos de documentos. Onde 1 -   ",;
						"Não Exportado e 2 - Exportado.         "}
					
		aPHelpEng :={	"Flag de exportação utilizado para os   ",;
						"recebimetnos de documentos. Onde 1 -   ",;
						"Não Exportado e 2 - Exportado.         "}				
					  
		aPHelpSpa :={	"Flag de exportação utilizado para os   ",;
						"recebimetnos de documentos. Onde 1 -   ",;
						"Não Exportado e 2 - Exportado.         "}
		
		PutHelp("PCKO_FLAG",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		IF !lExist .or. (CKO->(FieldPos('CKO_CODEDI')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKO_CODEDI')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{	"CKO",;				//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKO_CODEDI",	;			//Campo
					"C",;						//Tipo
					003,;						//Tamanho
					0,;					   		//Decimal
					"Codigo EDI",;		       //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG					
					"Codigo do EDI NeoGrid",;	//Descricao
					"Codigo do EDI NeoGrid",;	//Descricao SPA
					"Codigo do EDI NeoGrid",;	//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
		
		aPHelpPor := {"Codigo do EDI, este código se refere   ",;
					"ao tipo de documento/ transação que a  ",;
					"NeoGrid aguarda receber.               "}
										  
		aPHelpEng := {"Codigo do EDI, este código se refere   ",;
					"ao tipo de documento/ transação que a  ",;
					"NeoGrid aguarda receber.               "}					
					  
		aPHelpSpa := {"Codigo do EDI, este código se refere   ",;
					"ao tipo de documento/ transação que a  ",;
					"NeoGrid aguarda receber.               "}
		
		PutHelp("PCKO_CODEDI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		IF !lExist .or. (CKO->(FieldPos('CKO_DT_IMP')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKO_DT_IMP')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKO",;					//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKO_DT_IMP",	;			//Campo
					"D",;						//Tipo
					008,;						//Tamanho
					0,;					   		//Decimal
					"Data Import.",;		    //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG					
					"Data da Importação Arquiv",;	//Descricao
					"Data da Importação Arquiv",;	//Descricao SPA
					"Data da Importação Arquiv",;	//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor := {"Data de leitura do arquivo no diretó- ",;
						"rio de arquivos de retorno do integra-",;
						"dor da NeoGrid pelo Schedule de leitu-",;
						"ra"										  }					
										  
		aPHelpEng := {"Data de leitura do arquivo no diretó- ",;
						"rio de arquivos de retorno do integra-",;
						"dor da NeoGrid pelo Schedule de leitu-",;
						"ra"										  }			
					  
		aPHelpSpa := {"Data de leitura do arquivo no diretó- ",;
						"rio de arquivos de retorno do integra-",;
						"dor da NeoGrid pelo Schedule de leitu-",;
						"ra"										  }
		
		PutHelp("PCKO_DT_IMP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		IF !lExist .or. (CKO->(FieldPos('CKO_HR_IMP')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKO_HR_IMP')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKO",;					//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKO_HR_IMP",	;			//Campo
					"C",;						//Tipo
					008,;						//Tamanho
					0,;					   		//Decimal
					"Hora Import.",;		    //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG					
					"Hora de Importação Arq.",;	//Descricao
					"Hora de Importação Arq.",;	//Descricao SPA
					"Hora de Importação Arq.",;	//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor := {"Hora de leitura do arquivo no diretó- ",;
						"rio de arquivos de retorno do integra-",;
						"dor da NeoGrid pelo Schedule de leitu-",;
						"ra"										  }					
										  
		aPHelpEng := {"Hora de leitura do arquivo no diretó- ",;
						"rio de arquivos de retorno do integra-",;
						"dor da NeoGrid pelo Schedule de leitu-",;
						"ra"										  }			
					  
		aPHelpSpa := {"Hora de leitura do arquivo no diretó- ",;
						"rio de arquivos de retorno do integra-",;
						"dor da NeoGrid pelo Schedule de leitu-",;
						"ra"										  }	
		
		PutHelp("PCKO_HR_IMP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		///////////////////////
		//Alteração Materiais//
		///////////////////////
		
		IF !lExist .or. (CKO->(FieldPos('CKO_CODERR')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKO_CODERR')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKO",;					//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKO_CODERR",	;			//Campo
					"C",;						//Tipo
					006,;						//Tamanho
					0,;					   		//Decimal
					"Codigo do Erro",;		    //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG					
					"Codigo do Erro",;		//Descricao
					"Codigo do Erro",;		//Descricao SPA
					"Codigo do Erro",;		//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor := {"Código do erro de processamento       ",;
						"do XML Neogrid específico    ",;
						"para cada módulo.                     "}					
										  
		aPHelpEng := {"Código do erro de processamento       ",;
						"do XML Neogrid específico    ",;
						"para cada módulo.                     "}			
					  
		aPHelpSpa := {"Código do erro de processamento       ",;
						"do XML Neogrid específico    ",;
						"para cada módulo.                     "}
		
		PutHelp("PCKO_CODERR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		IF !lExist .or. (CKO->(FieldPos('CKO_EMPPRO')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKO_EMPPRO')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKO",;					//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKO_EMPPRO",	;			//Campo
					"C",;						//Tipo
					008,;						//Tamanho
					0,;					   		//Decimal
					"Empresa de Proc.",;		    //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG					
					"Empresa de Processamento",;		//Descricao
					"Empresa de Processamento",;		//Descricao SPA
					"Empresa de Processamento",;		//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor := {"Empresa de processamento   ",;
						"do arquivo XML    ",;
						"Neogrid.                     "}					
										  
		aPHelpEng := {"Empresa de processamento   ",;
						"do arquivo XML    ",;
						"Neogrid.                     "}			
					  
		aPHelpSpa := {"Empresa de processamento   ",;
						"do arquivo XML    ",;
						"Neogrid.                     "}	
		
		PutHelp("PCKO_EMPPRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		IF !lExist .or. (CKO->(FieldPos('CKO_FILPRO')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKO_FILPRO')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKO",;					//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKO_FILPRO",	;			//Campo
					"C",;						//Tipo
					008,;						//Tamanho
					0,;					   		//Decimal
					"Filial de Proc.",;		    //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG					
					"Filial de Processamento",;		//Descricao
					"Filial de Processamento",;		//Descricao SPA
					"Filial de Processamento",;		//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"S",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
			
		aPHelpPor := {"Filial de processamento   ",;
						"do arquivo XML    ",;
						"Neogrid.                     "}					
										  
		aPHelpEng := {"Filial de processamento   ",;
						"do arquivo XML    ",;
						"Neogrid.                     "}			
					  
		aPHelpSpa := {"Filial de processamento   ",;
						"do arquivo XML    ",;
						"Neogrid.                     "}	
		
		PutHelp("PCKO_FILPRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		
		
		/////////////////////
		//Campos tabela CKP//
		/////////////////////
		
		cOrdem:=RetornaOrdem("CKP",@aOrdem)
		IF (cOrdem == "01")
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKP_FILIAL')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKP",;				//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"CKP_FILIAL",;			//Campo
					"C",;						//Tipo
					FWSizeFilial(),;			//Tamanho
					0,;					   		//Decimal
					"Filial",;			       //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Filial do Sistema",;    //Descricao
					"@!",;						//Descricao SPA
					"",;						//Descricao ENG
					"",;						//Picture
					"",;						//VALID
					aPropCpos[1][2][1]	,;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[1][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {"Filial do Sistema	"} 
					   					  
		aPHelpEng := {"System Branch		"}  
					  
		aPHelpSpa := {"Sucursal del sistema		"}   
		
		PutHelp("PCKP_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		
		IF !lExist .or. (CKP->(FieldPos('CKP_PARAM')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKP_PARAM')
			lExist  := .T.			
		EndIf
		
		
		Aadd(aSX3,{"CKP",;					//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKP_PARAM",;				//Campo
					"C",;						//Tipo
					010,;						//Tamanho
					0,;					   		//Decimal
					"Parâmetro",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Parâmetro do TOTVS Colab.",;//Descricao
					"Parâmetro do TOTVS Colab.",;//Descricao SPA
					"Parâmetro do TOTVS Colab.",;//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {"Nome do parâmetro utilizado para as    ",;
						"rotinas do TOTVS Colaboração.          "} 
					   					  
		aPHelpEng := {"Nome do parâmetro utilizado para as    ",;
						"rotinas do TOTVS Colaboração.          "}  
					  
		aPHelpSpa := {"Nome do parâmetro utilizado para as    ",;
						"rotinas do TOTVS Colaboração.          "}
		
		PutHelp("PCKP_PARAM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
						
		IF !lExist .or. (CKP->(FieldPos('CKP_VALOR')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKP_VALOR')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKP",;					//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;					//Ordem
					"CKP_VALOR",;				//Campo
					"C",;						//Tipo
					100,;						//Tamanho
					0,;					   		//Decimal
					"Conteúdo",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Conteúdo do parâmetro",;//Descricao
					"Conteúdo do parâmetro",;//Descricao SPA
					"Conteúdo do parâmetro",;//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {"Conteúdo do parâmetro utilizado para as",;
						" rotinas do TOTVS Colaboração.         "} 
					   					  
		aPHelpEng := {"Nome do parâmetro utilizado para as    ",;
						"rotinas do TOTVS Colaboração.          "}  
					  
		aPHelpSpa := {"Nome do parâmetro utilizado para as    ",;
						"rotinas do TOTVS Colaboração.          "}   
		
		PutHelp("PCKP_VALOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		IF !lExist .or. (CKP->(FieldPos('CKP_DESCRI')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('CKP_DESCRI')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"CKP",;				//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"CKP_DESCRI",;				//Campo
					"C",;						//Tipo
					120,;						//Tamanho
					0,;					   		//Decimal
					"Descrição",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Descrição do parãmetro",;//Descricao
					"Descrição do parãmetro",;//Descricao SPA
					"Descrição do parãmetro",;//Descricao ENG
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {"Descrição do parâmetro para auxílio no ",;
						"entendimento do funcionamento do parâ- ",;
						"metro.                                 "} 
					   					  
		aPHelpEng := {"Descricao do parâmetro para auxílio no ",;
						"entendimento do funcionamento do parâ- ",;
						"metro.                                 "}  
					  
		aPHelpSpa := {"Descricao do parâmetro para auxílio no ",;
						"entendimento do funcionamento do parâ- ",;
						"metro.                                 "}
		
		PutHelp("PCKP_DESCRI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		/////////////////////
		//Campos tabela DHJ//
		/////////////////////
		
		cOrdem:=RetornaOrdem("DHJ",@aOrdem)
		IF (cOrdem == "01")	
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('DHJ_FILIAL')	
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"DHJ",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"DHJ_FILIAL",;				//Campo
					"C",;							//Tipo
					FWSizeFilial(),;				//Tamanho
					0,;					   			//Decimal
					"Filial",;			   			//Titulo
					"Sucursal",;					//Titulo SPA
					"Branch",;						//Titulo ENG
					"Filial do Sistema",;		//Descricao
					"Sucursal del Sistema",;		//Descricao SPA
					"Sytem Branch",;				//Descricao ENG
					"@!",;							//Picture
					"",;							//VALID
					aPropCpos[4][2][1],;			//USADO
					"",;							//RELACAO
					"",;	   						//F3
					1,;		   						//NIVEL
					aPropCpos[4][2][2],;			//RESERV
					"",;							//CHECK
					"",;							//TRIGGER
					"U",;							//PROPRI
					"N",;							//BROWSE
					"",;							//VISUAL
					"",;							//CONTEXT
					"",;							//OBRIGAT
					"",;							//VLDUSER
					"",;							//CBOX
					"",;							//CBOX SPA
					"",;							//CBOX ENG
					"",;							//PICTVAR
					"",;							//WHEN
					"",;							//INIBRW
					"",;							//SXG
					"",;							//FOLDER
					"S"})							//PYME
					
		aPHelpPor := {"Filial do Sistema "} 
					   					  
		aPHelpEng := {"Filial do Sistema"}  
					  
		aPHelpSpa := {"Filial do Sistema"}
		
		PutHelp("PDHJ_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		
				
		IF !lExist .or. (DHJ->(FieldPos('DHJ_TPOP')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('DHJ_TPOP')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"DHJ",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"DHJ_TPOP",;					//Campo
					"C",;							//Tipo
					6,;								//Tamanho
					0,;					   			//Decimal
					"Tp.Operação",;			   //Titulo
					"Tp.Operação",;				//Titulo SPA
					"Tp.Operação",;				//Titulo ENG
					"Tipo de Operação",;			//Descricao
					"Tipo de Operação",;			//Descricao SPA
					"Tipo de Operação",;			//Descricao ENG
					"@!",;							//Picture
					"A002VldTP()",;				//VALID
					"€€€€€€€€€€€€€€ ",;			//USADO
					"",;							//RELACAO
					"DJ",;	   						//F3
					1,;		   						//NIVEL
					"þA",;							//RESERV
					"",;							//CHECK
					"S",;							//TRIGGER
					"U",;							//PROPRI
					"S",;							//BROWSE
					"A",;							//VISUAL
					"R",;							//CONTEXT
					"",;							//OBRIGAT
					"",;							//VLDUSER
					"",;							//CBOX
					"",;							//CBOX SPA
					"",;							//CBOX ENG
					"",;							//PICTVAR
					"",;							//WHEN
					"",;							//INIBRW
					"",;							//SXG
					"",;							//FOLDER
					"S"})							//PYME

		aPHelpPor := {"Informar Tipo de Operação"} 
					   					  
		aPHelpEng := {"Informar Tipo de Operação"}  
					  
		aPHelpSpa := {"Informar Tipo de Operação"}
		
		PutHelp("PDHJ_TPOP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		
		IF !lExist .or. (DHJ->(FieldPos('DHJ_DESCTP')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('DHJ_DESCTP')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"DHJ",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"DHJ_DESCTP",;				//Campo
					"C",;							//Tipo
					55,;							//Tamanho
					0,;					   			//Decimal
					"Descrição",;			  		 //Titulo
					"Descrição",;					//Titulo SPA
					"Descrição",;					//Titulo ENG
					"Descricao TP de Operação",;//Descricao
					"Descricao TP de Operação",;//Descricao SPA
					"Descricao TP de Operacão",;//Descricao ENG
					"@!",;							//Picture
					"",;							//VALID
					"€€€€€€€€€€€€€€ ",;			//USADO
					"IF(!INCLUI,POSICIONE('SX5',1,XFILIAL('SX5')+'DJ'+DHJ->DHJ_TPOP,'X5_DESCRI'),'')",;	//RELACAO
					"",;	   						//F3
					1,;		   						//NIVEL
					"þA",;							//RESERV
					"",;							//CHECK
					"",;							//TRIGGER
					"U",;							//PROPRI
					"S",;							//BROWSE
					"V",;							//VISUAL
					"R",;							//CONTEXT
					"",;							//OBRIGAT
					"",;							//VLDUSER
					"",;							//CBOX
					"",;							//CBOX SPA
					"",;							//CBOX ENG
					"",;							//PICTVAR
					"",;							//WHEN
					"POSICIONE('SX5',1,XFILIAL('SX5')+'DJ'+FwFldGet('DHJ_TPOP'),'X5_DESCRI')",;	//INIBRW
					"",;							//SXG
					"",;							//FOLDER
					"S"})							//PYME
					
					
					
		aPHelpPor := {"Descrição do Tipo de Operação"} 
					   					  
		aPHelpEng := {"Descrição do Tipo de Operação"}  
					  
		aPHelpSpa := {"Descrição do Tipo de Operação"}
		
		PutHelp("PDHJ_DESCTP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		IF !lExist .or. (DHJ->(FieldPos('DHJ_CFOP')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('DHJ_CFOP')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"DHJ",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"DHJ_CFOP",;					//Campo
					"C",;							//Tipo
					6,;								//Tamanho
					0,;					   			//Decimal
					"CFOP",;			   //Titulo
					"CFOP",;				//Titulo SPA
					"CFOP",;				//Titulo ENG
					"CFOP",;			//Descricao
					"CFOP",;			//Descricao SPA
					"CFOP",;			//Descricao ENG
					"@!",;							//Picture
					"A002VldCF()",;				//VALID
					"€€€€€€€€€€€€€€ ",;			//USADO
					"",;							//RELACAO
					"13",;	   						//F3
					1,;		   						//NIVEL
					"þA",;							//RESERV
					"",;							//CHECK
					"S",;							//TRIGGER
					"U",;							//PROPRI
					"S",;							//BROWSE
					"A",;							//VISUAL
					"R",;							//CONTEXT
					"",;							//OBRIGAT
					"",;							//VLDUSER
					"",;							//CBOX
					"",;							//CBOX SPA
					"",;							//CBOX ENG
					"",;							//PICTVAR
					"",;							//WHEN
					"",;							//INIBRW
					"",;							//SXG
					"",;							//FOLDER
					"S"})							//PYME
					
					
					
		aPHelpPor := {"Informar o Código Fiscal de Operações e Prestações"} 
					   					  
		aPHelpEng := {"Informar o Código Fiscal de Operações e Prestações"}  
					  
		aPHelpSpa := {"Informar o Código Fiscal de Operações e Prestações"}
		
		PutHelp("PDHJ_CFOP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		
		IF !lExist .or. (DHJ->(FieldPos('DHJ_DESCCF')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('DHJ_DESCCF')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"DHJ",;						//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;//Ordem
					"DHJ_DESCCF",;				//Campo
					"C",;							//Tipo
					55,;							//Tamanho
					0,;					   			//Decimal
					"Descrição",;			  		 //Titulo
					"Descrição",;					//Titulo SPA
					"Descrição",;					//Titulo ENG
					"Descricao CFOP",;//Descricao
					"Descricao CFOP",;//Descricao SPA
					"Descricao CFOP",;//Descricao ENG
					"@!",;							//Picture
					"",;							//VALID
					"€€€€€€€€€€€€€€ ",;			//USADO
					"IF(!INCLUI,POSICIONE('SX5',1,XFILIAL('SX5')+'13'+DHJ->DHJ_CFOP,'X5_DESCRI'),'')",;	//RELACAO
					"",;	   						//F3
					1,;		   						//NIVEL
					"þA",;							//RESERV
					"",;							//CHECK
					"",;							//TRIGGER
					"U",;							//PROPRI
					"S",;							//BROWSE
					"V",;							//VISUAL
					"R",;							//CONTEXT
					"",;							//OBRIGAT
					"",;							//VLDUSER
					"",;							//CBOX
					"",;							//CBOX SPA
					"",;							//CBOX ENG
					"",;							//PICTVAR
					"",;							//WHEN
					"POSICIONE('SX5',1,XFILIAL('SX5')+'13'+FwFldGet('DHJ_CFOP'),'X5_DESCRI')",;	//INIBRW
					"",;							//SXG
					"",;							//FOLDER
					"S"})							//PYME
									
					
		aPHelpPor := {"Descrição do Código Fiscal de Operações e Prestações"} 
					   					  
		aPHelpEng := {"Descrição do Código Fiscal de Operações e Prestações"}  
					  
		aPHelpSpa := {"Descrição do Código Fiscal de Operações e Prestações"}
		
		PutHelp("PDHJ_DESCCF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

		/////////////////////
		//Campos tabela SDT//
		/////////////////////
		
		cOrdem := RetOrdCpo('DT_TES', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_TES",;				//Campo
					"C",;						//Tipo
					3,;						//Tamanho
					0,;					   		//Decimal
					"TES",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Tes de Entrada da Nota   ",;//Descricao
					"Tes de Entrada da Nota   ",;//Descricao SPA
					"Tes de Entrada da Nota   ",;//Descricao ENG
					"@!",;						//Picture
					"Existcpo('SF4').And.MaAvalTes('E',M->DT_TES).And.ColAtuImp()",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDT_TES",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	
		cOrdem := RetOrdCpo('DT_TESIPI', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_TESIPI",;				//Campo
					"N",;						//Tipo
					14,;						//Tamanho
					2,;					   		//Decimal
					"Vlr. IPI TES",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"IPI Calculado pela TES      ",;//Descricao
					"IPI Calculado pela TES      ",;//Descricao SPA
					"IPI Calculado pela TES      ",;//Descricao ENG
					"@E 99,999,999,999.99",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDT_TESIPI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		cOrdem := RetOrdCpo('DT_TESICM', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_TESICM",;				//Campo
					"N",;						//Tipo
					14,;						//Tamanho
					2,;					   		//Decimal
					"Vlr. ICMS TE",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"ICMS Calculado pela TES      ",;//Descricao
					"ICMS Calculado pela TES      ",;//Descricao SPA
					"ICMS Calculado pela TES      ",;//Descricao ENG
					"@E 99,999,999,999.99",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDT_TESICM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		cOrdem := RetOrdCpo('DT_TESISS', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_TESISS",;				//Campo
					"N",;						//Tipo
					14,;						//Tamanho
					2,;					   		//Decimal
					"Vlr. ISS TES",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"ISS Calculado pela TES      ",;//Descricao
					"ISS Calculado pela TES      ",;//Descricao SPA
					"ISS Calculado pela TES      ",;//Descricao ENG
					"@E 99,999,999,999.99",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDT_TESISS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		cOrdem := RetOrdCpo('DT_TESPIS', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_TESPIS",;				//Campo
					"N",;						//Tipo
					14,;						//Tamanho
					2,;					   		//Decimal
					"Vlr. PIS TES",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"PIS Calculado pela TES      ",;//Descricao
					"PIS Calculado pela TES      ",;//Descricao SPA
					"PIS Calculado pela TES      ",;//Descricao ENG
					"@E 99,999,999,999.99",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDT_TESPIS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		cOrdem := RetOrdCpo('DT_TESCOF', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_TESCOF",;				//Campo
					"N",;						//Tipo
					14,;						//Tamanho
					2,;					   		//Decimal
					"Vrl. COF TES",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"COFINS Calculado TES     ",;//Descricao
					"COFINS Calculado TES     ",;//Descricao SPA
					"COFINS Calculado TES     ",;//Descricao ENG
					"@E 99,999,999,999.99",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDT_TESCOF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		cOrdem := RetOrdCpo('DT_XMLIPI', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_XMLIPI",;				//Campo
					"N",;						//Tipo
					14,;						//Tamanho
					2,;					   		//Decimal
					"Vlr. IPI XML",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"IPI importado do XML     ",;//Descricao
					"IPI importado do XML     ",;//Descricao SPA
					"IPI importado do XML     ",;//Descricao ENG
					"@E 99,999,999,999.99",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDT_XMLIPI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		cOrdem := RetOrdCpo('DT_XMLICM', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_XMLICM",;				//Campo
					"N",;						//Tipo
					14,;						//Tamanho
					2,;					   		//Decimal
					"Vlr. ICM XML",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"ICMS importado do XML     ",;//Descricao
					"ICMS importado do XML     ",;//Descricao SPA
					"ICMS importado do XML     ",;//Descricao ENG
					"@E 99,999,999,999.99",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDT_XMLICM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		cOrdem := RetOrdCpo('DT_XMLISS', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_XMLISS",;				//Campo
					"N",;						//Tipo
					14,;						//Tamanho
					2,;					   		//Decimal
					"Vlr. ISS XML",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"ISS importado do XML     ",;//Descricao
					"ISS importado do XML     ",;//Descricao SPA
					"ISS importado do XML     ",;//Descricao ENG
					"@E 99,999,999,999.99",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDT_XMLISS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		cOrdem := RetOrdCpo('DT_XMLPIS', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_XMLPIS",;				//Campo
					"N",;						//Tipo
					14,;						//Tamanho
					2,;					   		//Decimal
					"Vlr. PIS XML",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"PIS importado do XML     ",;//Descricao
					"PIS importado do XML     ",;//Descricao SPA
					"PIS importado do XML     ",;//Descricao ENG
					"@E 99,999,999,999.99",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDT_XMLPIS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		cOrdem := RetOrdCpo('DT_XMLCOF', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_XMLCOF",;				//Campo
					"N",;						//Tipo
					14,;						//Tamanho
					2,;					   		//Decimal
					"Vlr. COF XML",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"COFINS importado do XML       ",;//Descricao
					"COFINS importado do XML       ",;//Descricao SPA
					"COFINS importado do XML       ",;//Descricao ENG
					"@E 99,999,999,999.99",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDT_XMLCOF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		cOrdem := RetOrdCpo('DT_ALIQIPI', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_ALIQIPI",;				//Campo
					"N",;						//Tipo
					6,;						//Tamanho
					2,;					   		//Decimal
					"Aliq. IPI  ",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Aliquota IPI             ",;//Descricao
					"Aliquota IPI             ",;//Descricao SPA
					"Aliquota IPI             ",;//Descricao ENG
					"@E 999.99",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDT_ALIQIPI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		cOrdem := RetOrdCpo('DT_ALIQICM', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_ALIQICM",;				//Campo
					"N",;						//Tipo
					6,;						//Tamanho
					2,;					   		//Decimal
					"Aliq. ICMS  ",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Aliquota ICMS             ",;//Descricao
					"Aliquota ICMS             ",;//Descricao SPA
					"Aliquota ICMS             ",;//Descricao ENG
					"@E 999.99",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDT_ALIQICM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		cOrdem := RetOrdCpo('DT_ALIQISS', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_ALIQISS",;				//Campo
					"N",;						//Tipo
					6,;						//Tamanho
					2,;					   		//Decimal
					"Aliq. ISS  ",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Aliquota ISS             ",;//Descricao
					"Aliquota ISS             ",;//Descricao SPA
					"Aliquota ISS             ",;//Descricao ENG
					"@E 999.99",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDT_ALIQISS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		cOrdem := RetOrdCpo('DT_ALIQPIS', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_ALIQPIS",;				//Campo
					"N",;						//Tipo
					6,;						//Tamanho
					2,;					   		//Decimal
					"Aliq. PIS  ",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Aliquota PIS             ",;//Descricao
					"Aliquota PIS             ",;//Descricao SPA
					"Aliquota PIS             ",;//Descricao ENG
					"@E 999.99",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDT_ALIQPIS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		cOrdem := RetOrdCpo('DT_ALIQCOF', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_ALIQCOF",;				//Campo
					"N",;						//Tipo
					6,;						//Tamanho
					2,;					   		//Decimal
					"Aliq. COF  ",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Aliquota COFINS             ",;//Descricao
					"Aliquota COFINS             ",;//Descricao SPA
					"Aliquota COFINS             ",;//Descricao ENG
					"@E 999.99",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDT_ALIQCOF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		cOrdem := RetOrdCpo('DT_XALQIPI', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_XALQIPI",;				//Campo
					"N",;						//Tipo
					6,;						//Tamanho
					2,;					   		//Decimal
					"Alq. IPI XML  ",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Aliquota IPI XML            ",;//Descricao
					"Aliquota IPI XML            ",;//Descricao
					"Aliquota IPI XML            ",;//Descricao
					"@E 999.99",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDT_XALQIPI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		cOrdem := RetOrdCpo('DT_XALQICM', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_XALQICM",;				//Campo
					"N",;						//Tipo
					6,;						//Tamanho
					2,;					   		//Decimal
					"Alq. ICM XML  ",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Aliquota ICMS XML            ",;//Descricao
					"Aliquota ICMS XML            ",;//Descricao
					"Aliquota ICMS XML            ",;//Descricao
					"@E 999.99",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDT_XALQICM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		cOrdem := RetOrdCpo('DT_XALQISS', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_XALQISS",;				//Campo
					"N",;						//Tipo
					6,;						//Tamanho
					2,;					   		//Decimal
					"Alq. ISS XML  ",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Aliquota ISS XML            ",;//Descricao
					"Aliquota ISS XML            ",;//Descricao
					"Aliquota ISS XML            ",;//Descricao
					"@E 999.99",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDT_XALQISS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		cOrdem := RetOrdCpo('DT_XALQPIS', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_XALQPIS",;				//Campo
					"N",;						//Tipo
					6,;						//Tamanho
					2,;					   		//Decimal
					"Alq. PIS XML  ",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Aliquota PIS XML            ",;//Descricao
					"Aliquota PIS XML            ",;//Descricao
					"Aliquota PIS XML            ",;//Descricao
					"@E 999.99",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDT_XALQPIS",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		cOrdem := RetOrdCpo('DT_XALQCOF', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_XALQCOF",;				//Campo
					"N",;						//Tipo
					6,;						//Tamanho
					2,;					   		//Decimal
					"Alq. COF XML  ",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Aliquota COFINS            ",;//Descricao
					"Aliquota COFINS            ",;//Descricao
					"Aliquota COFINS            ",;//Descricao
					"@E 999.99",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDT_XALQCOF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		cOrdem := RetOrdCpo('DT_CODCFOP', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_CODCFOP",;				//Campo
					"C",;						//Tipo
					4,;						//Tamanho
					0,;					   		//Decimal
					"Cod. CFOP     ",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Codigo da CFOP           ",;//Descricao
					"Codigo da CFOP           ",;//Descricao
					"Codigo da CFOP           ",;//Descricao
					"@!",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDT_CODCFOP",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					"01",;	//Ordem
					"DT_LEGENDA",;				//Campo
					"C",;						//Tipo
					13,;						//Tamanho
					0,;					   		//Decimal
					"",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Legenda            ",;//Descricao
					"Legenda            ",;//Descricao
					"Legenda            ",;//Descricao
					"@BMPS2",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"V",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDT_LEGENDA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		
		Aadd(aSX3,{"SD1",;			//Arquivo
					"01",;	//Ordem
					"D1_LEGENDA",;				//Campo
					"C",;						//Tipo
					13,;						//Tamanho
					0,;					   		//Decimal
					"",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Legenda            ",;//Descricao
					"Legenda            ",;//Descricao
					"Legenda            ",;//Descricao
					"@BMPS2",;						//Picture
					"",;						//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"V",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PD1_LEGENDA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		//ICMS ST
		cOrdem := RetOrdCpo('DT_TESICST', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_TESICST",;				//Campo
					"N",;						//Tipo
					14,;						//Tamanho
					2,;					   		//Decimal
					"ICMS ST TES",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Valor do ICMS ST Calc TES   ",;//Descricao
					"                         ",;//Descricao
					"                         ",;//Descricao
					"@E 99,999,999,999.99",;						//Picture
					""                 ,;	//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {"Valor do ICMS ST Calc TES",;
						"",;
						""} 
					   					  
		aPHelpEng := {"",;
						"",;
						""}  
					  
		aPHelpSpa := {"",;
						"",;
						""}
		
		PutHelp("PDT_TESICST",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		cOrdem := RetOrdCpo('DT_XMLICST', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_XMLICST",;				//Campo
					"N",;						//Tipo
					14,;						//Tamanho
					2,;					   		//Decimal
					"ICMS ST XML",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Valor do ICMS do XML",;//Descricao
					"                         ",;//Descricao
					"                         ",;//Descricao
					"@E 99,999,999,999.99",;						//Picture
					""                 ,;	//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {"Valor do ICMS do XML",;
						"",;
						""} 
					   					  
		aPHelpEng := {"",;
						"",;
						""}  
					  
		aPHelpSpa := {"",;
						"",;
						""}
		
		PutHelp("PDT_XMLICST",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		cOrdem := RetOrdCpo('DT_ALIICST', @aOrdem, @lExist, 'SDT', @aOrdAli)			 

		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_ALIICST",;				//Campo
					"N",;						//Tipo
					14,;						//Tamanho
					2,;					   		//Decimal
					"Al. ICMS ST TES",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Aliq. do ICMS ST Calc TES   ",;//Descricao
					"                         ",;//Descricao
					"                         ",;//Descricao
					"@E 99,999,999,999.99",;						//Picture
					""                 ,;	//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {"Aliquota do ICMS ST Calc TES",;
						"",;
						""} 
					   					  
		aPHelpEng := {"",;
						"",;
						""}  
					  
		aPHelpSpa := {"",;
						"",;
						""}
		
		PutHelp("PDT_ALIICST",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		cOrdem := RetOrdCpo('DT_XALICST', @aOrdem, @lExist, 'SDT', @aOrdAli)
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_XALICST",;				//Campo
					"N",;						//Tipo
					14,;						//Tamanho
					2,;					   		//Decimal
					"Al. IC ST XML",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Aliquota do ICMS do XML",;//Descricao
					"                         ",;//Descricao
					"                         ",;//Descricao
					"@E 99,999,999,999.99",;						//Picture
					""                 ,;	//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"A",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {"Aliquota do ICMS do XML",;
						"",;
						""} 
					   					  
		aPHelpEng := {"",;
						"",;
						""}  
					  
		aPHelpSpa := {"",;
						"",;
						""}
		
		PutHelp("PDT_XALICST",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		

cOrdem := RetOrdCpo('DT_CHVNFOR', @aOrdem, @lExist, 'SDT', @aOrdAli)
		
		Aadd(aSX3,{"SDT",;				//Arquivo
					cOrdem,;	//Ordem
					"DT_CHVNFOR",;				//Campo
					"C",;						//Tipo
					44,;						//Tamanho
					0,;					   		//Decimal
					"Chave NF Orig",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Chave NF Origem - CT-e   ",;//Descricao
					"                         ",;//Descricao
					"                         ",;//Descricao
					"@!",;						//Picture
					""                 ,;	//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {"Chave NF Orig",;
						"",;
						""} 
					   					  
		aPHelpEng := {"",;
						"",;
						""}  
					  
		aPHelpSpa := {"",;
						"",;
						""}
		
		PutHelp("PDT_CHVNFOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
				
		/////////////////////
		//Campos tabela SDS//
		/////////////////////
		aOrdem := {}
		
		cOrdem:=RetornaOrdem("SDS",@aOrdem)
		IF (cOrdem == "01")	
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('DS_FILIAL')	
			lExist  := .T.			
		EndIf
		
		IF !lExist .or. (SDS->(FieldPos('DS_TPCTE')) == 0)
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('DS_TPCTE')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"SDS",;				//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"DS_TPCTE",;				//Campo
					"C",;						//Tipo
					1,;						//Tamanho
					0,;					   		//Decimal
					"Tipo de CT-e",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Tipo de CT-e             ",;//Descricao
					"                         ",;//Descricao
					"                         ",;//Descricao
					"@!",;						//Picture
					"Pertence(' NCAS')",;	//VALID
					aPropCpos[4][2][1],;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"N=Normal;C=Complem.Valores;A=Anula.Valores;S=Substituto",;	//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {	"Tipo de CT-e",;
						"",;
						""} 
					   					  
		aPHelpEng := {	"",;
						"",;
						""}  
					  
		aPHelpSpa := {	"",;
						"",;
						""}
		
		PutHelp("PDS_TPCTE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
		//Chave Original da NF no CT-e
		IF SDS->(FieldPos('DS_CHVNFOR')) == 0
			cOrdem := Soma1(cOrdem)
			lExist  := .F.
		Else		 
			cOrdem2 := GetOrdem('DS_CHVNFOR')
			lExist  := .T.			
		EndIf
		
		Aadd(aSX3,{"SDS",;				//Arquivo
					IIf(lExist,cOrdem2,cOrdem),;	//Ordem
					"DS_CHVNFOR",;				//Campo
					"C",;						//Tipo
					44,;						//Tamanho
					0,;					   		//Decimal
					"Chave NF Orig",;			   //Titulo
					"",;						//Titulo SPA
					"",;						//Titulo ENG
					"Chave NF Origem - CT-e   ",;//Descricao
					"                         ",;//Descricao
					"                         ",;//Descricao
					"@!",;						//Picture
					""                 ,;	//VALID
					X3_USADO_NAOUSADO,;		//USADO
					"",;						//RELACAO
					"",;	   					//F3
					1,;		   					//NIVEL
					aPropCpos[4][2][2],;		//RESERV
					"",;						//CHECK
					"",;						//TRIGGER
					"S",;						//PROPRI
					"N",;						//BROWSE
					"V",;						//VISUAL
					"R",;						//CONTEXT
					"",;						//OBRIGAT
					"",;						//VLDUSER
					"",;						//CBOX
					"",;						//CBOX SPA
					"",;						//CBOX ENG
					"",;						//PICTVAR
					"",;						//WHEN
					"",;						//INIBRW
					"",;						//SXG
					"",;						//FOLDER
					"S"})						//PYME
					
		aPHelpPor := {"Chave NF Orig",;
						"",;
						""} 
					   					  
		aPHelpEng := {"",;
						"",;
						""}  
					  
		aPHelpSpa := {"",;
						"",;
						""}
		
		PutHelp("PDS_CHVNFOR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		
EndCase			

Return(aSX3)     


//-----------------------------------------------------------------------
/*/{Protheus.doc} CoAtuSX5
Retorna os dados para atualizacao do SX5 conforme update selecionado.

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0 

@param		cUpdate		Nome do Update que deve ser executado.

@return		aSX5		Array com dados para atualizacao do SX5
@obs		
/*/
//----------------------------------------------------------------------
Static Function ColAtuSX5(cUpdate)
Local aSX5    := {}

//Ainda nao utilizado, quando for necessario utilizar modelo abaixo como exemplo.

			
/*
			aadd(aSX5,{	'MN',; //Tabela
							'C010',;//Chave
							'A empresa comercial, <NOME_EMP>, com                   ',;// Descricao
							'.',; // Espanhol
							'.'}) // Ingles
			
			aadd(aSX5,{ 'MN',; //Tabela
							'C020',;//Chave
							'sede na cidade de <NOME_CID>, Estado de <NOME_EST>, na ',;// Descricao
							'.',; // Espanhol
							'.'}) // Ingles
		
			aadd(aSX5,{	'MN',; //Tabela
							'C021',;//Chave
							'<NOME_END>                                             ',;// Descricao
							'.',; // Espanhol
							'.'}) // Ingles
		
			aadd(aSX5,{	'MN',; //Tabela
							'C030',;//Chave
							',<NOME_BAIR>,  inscrita sob o  CNPJ  sob o No          ',;// Descricao
							'.',; // Espanhol
							'.'}) // Ingles
		
			aadd(aSX5,{	'MN',; //Tabela
							'C040',;//Chave
							'<NUM_CNPJ>, pela presente, autoriza os motoristas      ',;// Descricao
							'.',; // Espanhol
							'.'}) // Ingles
			
			aadd(aSX5,{	'MN',; //Tabela
							'C041',;//Chave
							'abaixo  relacio-                                       ',;// Descricao
							'.',; // Espanhol
							'.'}) // Ingles
		
			aadd(aSX5,{	'MN',; //Tabela
							'C050',;//Chave
							'nados a conduzir quaisquer veiculos de sua propriedade ',;// Descricao
							'.',; // Espanhol
							'.'})// Ingles
		
			aadd(aSX5,{	'MN',; // Tabela
							'C051',; //Chave
							'e  /  ou   arrenda-                                    ',; // Descricao
							'.',; // Espanhol
							'.'}) // Ingles
			
			aadd(aSX5,{	'MN',; // Tabela
							'C060',; // Chave
							'dos, tambem relacionados abaixo, nos termos do que     ',; // Descricao
							'.',;// Espanhol
							'.'})//Ingles
		
			aadd(aSX5,{	'MN',; // Tabeþa
							'C061',; //Chave
							'dispoe  a  Lei  Comple-                                ',; // Descricao
							'.',; // Espanhol
							'.'}) // Ingles
		
			aadd(aSX5,{	'MN',; // Tabela
							'C070',; // Chave
							'mentar No. 121 de 9 de fevereiro de 2006,  que cria o  ',; // Descricao
							'.',; // Espanhol
							'.'}) // Ingles
		
			aadd(aSX5,{	'MN',; // Tabela
							'C071',; // Chave
							'Sistema Nacional  de                                   ',; //Descricao
							'.',; // Espanhol
							'.'}) // Ingles
		
			aadd(aSX5,{	'MN',; // Tabela
							'C080',; // Chave
							'Prevencao, Fiscalizacao e Repressao ao Furto e Roubo   ',; // Descricao
							'.',; // Espanhol
							'.'}) //Ingles
		
			aadd(aSX5,{	'MN',; // Tabela
							'C081',; // Chave
							'de Veiculos de Cargas.                                 ',; // Descricao
							'.',;//Espanhol
							'.'}) // Ingles
		
			aadd(aSX5,{	'MN',; // Tabela
							'R010',; // Chave
							'Por se a expressao da verdade, firmamos a presente     ',; // Descricao
							'.',; // Espanhol
							'.'}) // Ingles
		
			aadd(aSX5,{	'MN',; // Tabela
							'R011',; // Chave
							'autorizacao para que                                   ',; // Descricao
							'.',; // Espanhol
							'.'}) // Ingles
		
			aadd(aSX5,{	'MN',; // Tabela
							'R020',; // Chave
							'surta seus juridicos e legais efeitos.                 ',; // Descricao
							'.',; // Espanhol
							'.'}) // Ingles
			
			aadd(aSX5,{	'MN',; // Tabela
							'R030',; // Chave
							'<NOME_CID>, <DIA_BASE> de <MES_BASE> de <ANO_BASE>     ',; // Descricao
							'.',; // Espanhol
							'.'}) // Ingles
		
			aadd(aSX5,{	'MN',; // Tabela
							'R040',;  //Chave
							'____________________________________________________   ',; // Descricao
							'.',; // Espanhol
							'.'}) // Ingles
		
			aadd(aSX5,{	'MN',; // Tabela
							'R050',; // Chave
							'Nome Supervisor - Matr. Supervisor                     ',; // Descricao
							'.',; // Espanhol
							'.'}) // Ingles
		
			aadd(aSX5,{	'MN',; // Tabela
							'R060',; // Chave
							'Este documento tem validade ate <VALIDADE> (150 dias ',; // Descricao
							'.',; // Espanhol
							'.'}) // Ingles
		
			aadd(aSX5,{	'MN',; // Tabela
							'R061',; // Chave
							'da data de emissao),                                 ',; // Descricao
							'.',; // Espanhol
							'.'}) // Ingles
		
			aadd(aSX5,{	'MN',; // Tabela
							'R070',; // Chave
							'copia nao tem validade legal.                        ',; // Descricao
							'.',; //Espanhol
							'.'}) // Ingles
*/		


	
Return(aSX5)

//-----------------------------------------------------------------------
/*/{Protheus.doc} CoAtuSX6
Retorna os dados para atualizacao do SX6 conforme update selecionado.

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0 

@param		cUpdate		Nome do Update que deve ser executado.

@return		aSX6		Array com dados para atualizacao do SX6
@obs		
/*/
//---------------------------------------------------------------------- 
Static Function ColAtuSX6(cUpdate)
Local aSX6 := {}

Do Case
	Case "UPDCOL001" $ cUpdate
		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;							//--X6_FIL
						"MV_TCNEW",;											//--X6_VAR
						"C",;													//--X6_TIPO
						"Documentos que utilizam o novo modelo TOTVS Colab.",;	//--X6_DESCRIC
						"Documentos que utilizam o novo modelo TOTVS Colab.",;	//--X6_DSCSPA
						"Documentos que utilizam o novo modelo TOTVS Colab.",;	//--X6_DSCENG
						"Onde:0-todos,1-NFE,2-CTE,3-NFS,4-MDe,5-MDfe,6-Re- ",;  //--X6_DESC1
						"Onde:0-todos,1-NFE,2-CTE,3-NFS,4-MDe,5-MDfe,6-Re- ",;	//--X6_DSCSPA1
						"Onde:0-todos,1-NFE,2-CTE,3-NFS,4-MDe,5-MDfe,6-Re- ",;	//--X6_DSCENG1
						"cebimento,7-EDI.                                  ",;	//--X6_DESC2
						"cebimento,7-EDI.                                  ",;	//--X6_DSCSPA2
						"cebimento,7-EDI.                                  ",;	//--X6_DSCENG2
						"",;													//--X6_CONTEUD
						"",;													//--X6_CONTSPA
						"",;													//--X6_CONTENG				
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG 
		
		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;							//--X6_FIL
						"MV_NGOUT",;											//--X6_VAR
						"C",;													//--X6_TIPO
						"Indicar caminho do diretório dentro do ROOTPATH   ",;	//--X6_DESCRIC
						"Indicar caminho do diretório dentro do ROOTPATH   ",;	//--X6_DSCSPA
						"Indicar caminho do diretório dentro do ROOTPATH   ",;	//--X6_DSCENG
						"do Protheus onde será gravado os arquivos a serem ",;  //--X6_DESC1
						"do Protheus onde será gravado os arquivos a serem ",;	//--X6_DSCSPA1
						"do Protheus onde será gravado os arquivos a serem ",;	//--X6_DSCENG1
						"enviados para NeoGrid. Ex:'\NeoGrid\OUT'          ",;	//--X6_DESC2
						"enviados para NeoGrid. Ex:'\NeoGrid\OUT'          ",;	//--X6_DSCSPA2
						"enviados para NeoGrid. Ex:'\NeoGrid\OUT'          ",;	//--X6_DSCENG2
						"",;													//--X6_CONTEUD
						"",;													//--X6_CONTSPA
						"",;													//--X6_CONTENG				
						"S",;													//--X6_PROPRI
						"S",;													//--X6_PYME
						"",;													//--X6_VALID
						"",;													//--X6_INIT
						"",;													//--X6_DEFPOR
						"",;													//--X6_DEFSPA
						"" })													//--X6_DEFENG 
		
		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						//--X6_FIL
					"MV_NGINN",;											//--X6_VAR
					"C",;													//--X6_TIPO
					"Indicar caminho do diretório dentro do ROOTPATH   ",;	//--X6_DESCRIC
					"Indicar caminho do diretório dentro do ROOTPATH   ",;	//--X6_DSCSPA
					"Indicar caminho do diretório dentro do ROOTPATH   ",;	//--X6_DSCENG
					"do Protheus onde será lido os arquivos de retorno ",;  //--X6_DESC1
					"do Protheus onde será lido os arquivos de retorno ",;	//--X6_DSCSPA1
					"do Protheus onde será lido os arquivos de retorno ",;	//--X6_DSCENG1
					"recebidos da NeoGrid. Ex:'\NeoGrid\IN'            ",;	//--X6_DESC2
					"recebidos da NeoGrid. Ex:'\NeoGrid\IN'            ",;	//--X6_DSCSPA2
					"recebidos da NeoGrid. Ex:'\NeoGrid\IN'            ",;	//--X6_DSCENG2
					"",;													//--X6_CONTEUD
					"",;													//--X6_CONTSPA
					"",;													//--X6_CONTENG				
					"S",;													//--X6_PROPRI
					"S",;													//--X6_PYME
					"",;													//--X6_VALID
					"",;													//--X6_INIT
					"",;													//--X6_DEFPOR
					"",;													//--X6_DEFSPA
					"" })													//--X6_DEFENG 
					
		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						//--X6_FIL
					"MV_NGLIDOS",;										//--X6_VAR
					"C",;													//--X6_TIPO
					"Indicar caminho do diretório dentro do ROOTPATH   ",;	//--X6_DESCRIC
					"Indicar caminho do diretório dentro do ROOTPATH   ",;	//--X6_DSCSPA
					"Indicar caminho do diretório dentro do ROOTPATH   ",;	//--X6_DSCENG
					"do Protheus onde será aramazenado os arquivos     ",;  //--X6_DESC1
					"do Protheus onde será aramazenado os arquivos     ",;	//--X6_DSCSPA1
					"do Protheus onde será aramazenado os arquivos     ",;	//--X6_DSCENG1
					"após lidos e processados.Ex:\NeoGrid\Lidos'       ",;	//--X6_DESC2
					"após lidos e processados.Ex:\NeoGrid\Lidos'       ",;	//--X6_DSCSPA2
					"após lidos e processados.Ex:\NeoGrid\Lidos'       ",;	//--X6_DSCENG2
					"",;													//--X6_CONTEUD
					"",;													//--X6_CONTSPA
					"",;													//--X6_CONTENG				
					"S",;													//--X6_PROPRI
					"S",;													//--X6_PYME
					"",;													//--X6_VALID
					"",;													//--X6_INIT
					"",;													//--X6_DEFPOR
					"",;													//--X6_DEFSPA
					"" })													//--X6_DEFENG
					
		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						//--X6_FIL
					"MV_NFDVIMP",;										//--X6_VAR
					"L",;													//--X6_TIPO
					"Habilita o tratamento de divergência de           ",;	//--X6_DESCRIC
					"Habilita o tratamento de divergência de           ",;	//--X6_DSCSPA
					"Habilita o tratamento de divergência de           ",;	//--X6_DSCENG
					"impostos para documentos vinculados a importação  ",;  //--X6_DESC1
					"impostos para documentos vinculados a importação  ",;	//--X6_DSCSPA1
					"impostos para documentos vinculados a importação  ",;	//--X6_DSCENG1
					"pelo TOTVS Colaboração                            ",;	//--X6_DESC2
					"pelo TOTVS Colaboração                            ",;	//--X6_DSCSPA2
					"pelo TOTVS Colaboração                            ",;	//--X6_DSCENG2
					"F",;													//--X6_CONTEUD
					"F",;													//--X6_CONTSPA
					"F",;													//--X6_CONTENG				
					"S",;													//--X6_PROPRI
					"S",;													//--X6_PYME
					"",;													//--X6_VALID
					"",;													//--X6_INIT
					"",;													//--X6_DEFPOR
					"",;													//--X6_DEFSPA
					"" })													//--X6_DEFENG
					
		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						//--X6_FIL
					"MV_NFVLDDI",;										//--X6_VAR
					"C",;													//--X6_TIPO
					"Define forma de tratamento de divergência na      ",;	//--X6_DESCRIC
					"Define forma de tratamento de divergência na      ",;	//--X6_DSCSPA
					"Define forma de tratamento de divergência na      ",;	//--X6_DSCENG
					"classificação do documento de entrada: 0=Ignora   ",;  //--X6_DESC1
					"classificação do documento de entrada: 0=Ignora   ",;	//--X6_DSCSPA1
					"classificação do documento de entrada: 0=Ignora   ",;	//--X6_DSCENG1
					"divergências;1=Solicita correção;2=Permite decisão",;	//--X6_DESC2
					"divergências;1=Solicita correção;2=Permite decisão",;	//--X6_DSCSPA2
					"divergências;1=Solicita correção;2=Permite decisão",;	//--X6_DSCENG2
					"0",;													//--X6_CONTEUD
					"0",;													//--X6_CONTSPA
					"0",;													//--X6_CONTENG				
					"S",;													//--X6_PROPRI
					"S",;													//--X6_PYME
					"",;													//--X6_VALID
					"",;													//--X6_INIT
					"",;													//--X6_DEFPOR
					"",;													//--X6_DEFSPA
					"" })													//--X6_DEFENG
					
		AAdd( aSX6,	{ 	Space(Len(cFilAnt)),;						//--X6_FIL
					"MV_DIVIZER",;										//--X6_VAR
					"L",;													//--X6_TIPO
					"Indica se zera a aliquota de imposto quando o     ",;	//--X6_DESCRIC
					"Indica se zera a aliquota de imposto quando o     ",;	//--X6_DSCSPA
					"Indica se zera a aliquota de imposto quando o     ",;	//--X6_DSCENG
					"valor do imposto for zero na analise de           ",;  //--X6_DESC1
					"valor do imposto for zero na analise de           ",;	//--X6_DSCSPA1
					"valor do imposto for zero na analise de           ",;	//--X6_DSCENG1
					"divergencias fiscais.                             ",;	//--X6_DESC2
					"divergencias fiscais.                             ",;	//--X6_DSCSPA2
					"divergencias fiscais.                             ",;	//--X6_DSCENG2
					"F",;													//--X6_CONTEUD
					"F",;													//--X6_CONTSPA
					"F",;													//--X6_CONTENG				
					"S",;													//--X6_PROPRI
					"S",;													//--X6_PYME
					"",;													//--X6_VALID
					"",;													//--X6_INIT
					"",;													//--X6_DEFPOR
					"",;													//--X6_DEFSPA
					"" })													//--X6_DEFENG
		
	EndCase
		
	

Return(aSX6)


//-----------------------------------------------------------------------
/*/{Protheus.doc} CoAtuSX7
Retorna os dados para atualizacao do SX7 conforme update selecionado.

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0 

@param		cUpdate		Nome do Update que deve ser executado.

@return		aSX7		Array com dados para atualizacao do SX7
@obs		
/*/
//---------------------------------------------------------------------- 
Static Function ColAtuSX7(cUpdate)

Local aSX7    := {}

Do Case
	Case "UPDCOL001" $ cUpdate

		dbSelectArea("SX7")
		SX7->(DbSetOrder(1))
		If !SX7->(MsSeek("DHJ_TPOP"))
			aadd(aSX7,{	"DHJ_TPOP",; //Campo
						"001",;				//Sequencia
						"POSICIONE('SX5',1,XFILIAL('SX5')+'DJ'+FwFldGet('DHJ_TPOP'),'X5_DESCRI')",;		//Regra
						"DHJ_DESCTP",;     	//Campo Dominio
						"P",;              	//Tipo
						"S",;  				//Posiciona?
						"SX5",;				//Alias
						1,;					//Ordem do Indice
						"XFILIAL('SX5')+'DJ'+FwFldGet('DHJ_TPOP')",;				//Chave
						"S",;				//Proprietario
						""})				//Condicao
		Endif
		
  		If !SX7->(MsSeek("DHJ_CFOP"))
			aadd(aSX7,{	"DHJ_CFOP",; //Campo
						"001",;				//Sequencia
						"POSICIONE('SX5',1,XFILIAL('SX5')+'13'+FwFldGet('DHJ_CFOP'),'X5_DESCRI')",;		//Regra
						"DHJ_DESCCF",;     	//Campo Dominio
						"P",;              	//Tipo
						"S",;  				//Posiciona?
						"SX5",;				//Alias
						1,;					//Ordem do Indice
						"xFilial('SX5')+'13'+FWFldGet('DHJ_CFOP')",;				//Chave
						"S",;				//Proprietario
						""})				//Condicao
		Endif
  
EndCase
	

Return(aSX7)



//-----------------------------------------------------------------------
/*/{Protheus.doc} CoAtuSXA
Retorna os dados para atualizacao do SXA conforme update selecionado.

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0 

@param		cUpdate		Nome do Update que deve ser executado.

@return		aSXA		Array com dados para atualizacao do SXA
@obs		
/*/
//---------------------------------------------------------------------- 
Static Function ColAtuSXA(cUpdate)

Local aSXA    := {}

/* Ainda nao utilizado, quando for necessario utilizar modelo abaixo como exemplo.
Do Case
	Case "NFE11R101" $ cUpdate 

		SXA->(dbSetOrder(1))
		
		//Pastas para Cadastro de Endereco de Cliente
		If SXA->(!dbSeek("DUL"+"1"))
			Aadd(aSXA,{"DUL",;		//Alias
				"1",;						//Ordem
				"Cadastrais",;			//Descricao Port.
				"",;						//Descricao Esp.
				"",;						//Descricao Eng.
				"S"})						//Propeitario
		EndIf
		
		//Pastas para Cadastro do Redespachante
		If SXA->(!dbSeek("DUL"+"2"))
			Aadd(aSXA,{"DUL",;		//Alias
				"2",;						//Ordem
				"Redespachante",;		//Descricao Port.
				"",;						//Descricao Esp.
				"",;						//Descricao Eng.
				"S"})						//Propeitario
		EndIf
EndCase
*/		

Return(aSXA)  
      

//-----------------------------------------------------------------------
/*/{Protheus.doc} CoAtuSXB
Retorna os dados para atualizacao do SXB conforme update selecionado.

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0 

@param		cUpdate		Nome do Update que deve ser executado.

@return		aSXB		Array com dados para atualizacao do SXB
@obs		
/*/
//---------------------------------------------------------------------- 
Static Function ColAtuSXB(cUpdate)

Local aSXB := {}

/* Ainda nao utilizado, quando for necessario utilizar modelo abaixo como exemplo.
Do Case
	Case "NFE11R101" $ cUpdate 
		//------------------------------------------------
		// Consulta DD7
		//------------------------------------------------
		aAdd( aSXB, { ;
			'DD7'																	, ; // Alias
			'1'																	, ; // Tipo
			'01'																	, ; // Sequencia
			'RE'																	, ; // Coluna
			'Aeroportos x Regiao'											, ; // Descricao
			'Aeropuerto vs Region'											, ; // Descricao SPA
			'Airports x Region'											, ; // Descricao ENG
			'DD7'																	} ) // Contem
		
		aAdd( aSXB, { ;
			'DD7'																	, ; // Alias
			'2'																	, ; // Tipo
			'01'																	, ; // Sequencia
			'01'																	, ; // Coluna
			''																		, ; // Descricao
			''																		, ; // Descricao SPA
			''																		, ; // Descricao ENG
			'TmsA320DD7()'														} ) // Contem
		
		aAdd( aSXB, { ;
			'DD7'																	, ; // Alias
			'5'																	, ; // Tipo
			'01'																	, ; // Sequencia
			''																		, ; // Coluna
			''																		, ; // Descricao
			''																		, ; // Descricao SPA
			''																		, ; // Descricao ENG
			'DD7->DD7_CODAER'													} ) // Contem

*/
	
Return(aSXB)

//-----------------------------------------------------------------------
/*/{Protheus.doc} CoAtuSX1
Retorna os dados para atualizacao do SX1 conforme update selecionado.

@author Douglas Parreja
@since 11/02/2014
@version 1.0 

@param		cUpdate		Nome do Update que deve ser executado.

@return		aSX1		Array com dados para atualizacao do SX1
@obs		
/*/
//---------------------------------------------------------------------- 

Static Function ColAtuSX1(cUpdate)

Local aSX1 := {}

Do Case	
	Case "NFE11R155" $ cUpdate
		
		AAdd( aSX1,	{ "AUTONFE",;								//--X1_GRUPO
						"01",;										//--X1_ORDEM
						"Serie",;									//--X1_PERGUNT
						"",;										//--X1_PERSPA
						"",; 										//--X1_PERENG
						"mv_ch1",;									//--X1_VARIAVL
						"C",; 										//--X1_TIPO
						03,; 										//--X1_TAMANHO
						00,; 										//--X1_DECIMAL
						00,;										//--X1_PRESEL
						"G",;	  									//--X1_GSC
						"",;	   									//--X1_VALID
						"mv_par01",;								//--X1_VAR01
						"",;		  								//--X1_DEF01
						"",;			   							//--X1_DEFSPA				
						"",;										//--X1_DEFENG1
						"",;										//--X1_CNT01
						"",;										//--X1_VAR02
						"",;										//--X1_DEF02
						"",;										//--X1_DEFSPA2
						"",;										//--X1_DEFENG2
						"",;										//--X1_CNT02
						"",;										//--X1_VAR03
						"",;										//--X1_DEF03
						"",;										//--X1_DEFSPA3
						"",;										//--X1_DEFENG3
						"",;										//--X1_CNT03
						"",;										//--X1_VAR04
						"",;										//--X1_DEF04
						"",;										//--X1_DEFSP4
						"",;										//--X1_DEFENG4
						"",;										//--X1_CNT04
						"",;										//--X1_VAR05
						"",;										//--X1_DEF05
						"",;										//--X1_DEFSPA5
						"",;										//--X1_DEFENG5
						"",;										//--X1_CNT05
						"",;										//--X1_F3
						"",;										//--X1_PYME
						"",;										//--X1_GRPSXG
						"",;										//--X1_HELP
						"",;										//--X1_PICTURE
						"" })										//--X1_IDFIL
												
EndCase


Return(aSX1)

                                      

//-----------------------------------------------------------------------
/*/{Protheus.doc} CoAtuHlp
Retorna a atualizacao do Help de campo conforme update selecionado.

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0 

@param		cUpdate		Nome do Update que deve ser executado.

@return		.T.			Retorno logico padrao.
@obs		
/*/
//---------------------------------------------------------------------- 

Static Function ColAtuHlp(cUpdate)

//+--------------------------------------------------------+
//| Ajustando os Helps de Campos                           |
//+--------------------------------------------------------+

Do Case	
	Case "NFE11R101" $ cUpdate
		//+-------------------------------+
		//| HELPS -> CAMPOS DA TABELA DEK |
		//+-------------------------------+
		PutHelp('',{'Descrever a Inf. Adicionais do Produto.','Este conteudo sera levado para a tag','<infAdprod> do XML da NF-e.'},{''},{''},.T.)
EndCase	                                                                          
*/

Return(.T.)

//-----------------------------------------------------------------------
/*/{Protheus.doc} ColUpd1Des
Retorna a Descricao de todos Updates

@author Rafael Iaquinto
@since 08.04.2011
@version 1.0 

@param		cUpdate		Nome do Update que deve ser executado.

@return		aRet		Array com as informaþoes dos UDATES.
@obs		
/*/
//---------------------------------------------------------------------- 
Function ColUpd1Des()

Local aPropCpos	:= {}
Local aRet		:= {}

Local cTab		:= "" 

aPropCpos	:= getPropSX3()

//+----------------------------------------------------------------------+
//| ESTRUTURA DO ARRAY aRET:                                             |
//+----------------------------------------------------------------------+
//| aRet[01] - (C) Numero sequencial conrforme implementado.             |
//| aRet[02] - (C) Nome da Function                                      |
//| aRet[03] - (C) Descritivo do Update                                  |
//| aRet[04] - (L) Situacao para determinar se o Update ja foi executado |
//| aRet[05] - (C) Numero do Chamado / Numero do BOPS       +             |
//| aRet[06] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)    |
//+----------------------------------------------------------------------+
DBSELECTAREA('SX6')

//UPDATE UPDCOL001
cTab:= Posicione('SX2',1,'CKQ','X2_ARQUIVO')
cTab+= "-" + Posicione('SX2',1,'CKO','X2_ARQUIVO')
cTab+= "-" + Posicione('SX2',1,'CKP','X2_ARQUIVO')

lUpdOk := "CKQ" $ cTab .And. "CKP" $ cTab .And. "CKO" $ cTab

AAdd( aRet, {"001",'UPDCOL001', 'TOTVS Colaboração 2.0',lUpdOk, 'TOTVS Colaboção 2.0 Updates'})


/*OBSERVAÃ+O - Quando o parÔmetro for do tipo C (Criado com conte·do vazio) ou do tipo L - 
utilizar o modelo que verifica o parÔmetro na SX6, desta forma o Status mudarß para 'Executado'
Ex: NFE11R107*/

Return( aRet )

Static Function RetornaOrdem(cTabela, aOrdem)
 
Local aAreaSX3 := SX3->(GetArea())
Local nX:= aScan(aOrdem,{ |x| x[1] == cTabela})

If nX > 0
	cProxOrdem:= Soma1(aOrdem[nX][2])
	aOrdem[nX][2]:= cProxOrdem 
Else
	dbSelectArea("SX3")
	dbSetOrder(1)
	If MsSeek(cTabela)
		Do While SX3->X3_ARQUIVO == cTabela .And. !SX3->(Eof())
			cOrdem := SX3->X3_ORDEM
			SX3->(dbSkip())
		Enddo
	Else
		cOrdem := "00"
	EndIf

	cProxOrdem := Soma1(cOrdem)
	aadd(aOrdem,{cTabela,cProxOrdem})
EndIf

SX3->(RestArea(aAreaSX3))

Return cProxOrdem
//-----------------------------------------------------------------------
/*/{Protheus.doc} GetOrdem
Retorna a ordem do campo na SX3

@author Natalia Sartori
@since 04.07.2012
@version 1.00 

@param		cCampo		Nome do campo a ser pesquisado

@return		cOrdem		Ordem do campo (X3_ORDEM)
/*/
//-----------------------------------------------------------------------                       
Static Function GetOrdem(cCampo)

Local cOrdem := ""
Local aAreaSX3 := SX3->(GetArea())
	
	dbSelectArea("SX3")
	dbSetOrder(2)
	If MsSeek(cCampo)
		cOrdem := SX3->X3_ORDEM		
	EndIf

	SX3->(RestArea(aAreaSX3))

Return cOrdem


//-----------------------------------------------------------------------
/*/{Protheus.doc} getPropSX3
Retorna um array com as propriedades de campos para o SX3 (X3_USO e X3_RESERV).

@return	aPropCpos	Array com as propriedades da campo.

@author		Marcos Taranta
@since		20/08/2012
@version	1.00
/*/
//-----------------------------------------------------------------------
static function getPropSX3()
	
	local	aPropCpos	:= {}
	
	local	nIndexSX3	:= 0
	local	nRecnoSX3	:= 0
	
	nIndexSX3	:= SX3->( indexOrd() )
	nRecnoSX3	:= SX3->( recno() )
	
	SX3->( dbSetOrder( 2 ) )
	
	AAdd( aPropCpos, {'FILIAL'} )
	AAdd( aPropCpos, {'OBRIGATORIO-NAO ALTERAVEL'} )
	AAdd( aPropCpos, {'VIRTUAL'} )
	AAdd( aPropCpos, {'NORMAL'} )
	AAdd( aPropCpos, {'OBRIGATORIO-ALTERAVEL'})
	//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Filial)
	If SX3->( MsSeek( "A1_FILIAL" ) )
		AAdd( aPropCpos[1], {SX3->X3_USADO, SX3->X3_RESERV} )
	EndIf
	//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Obrigatorio - Nao Alteravel)
	If SX3->( MsSeek( "F4_TEXTO" ) )
		AAdd( aPropCpos[2], {SX3->X3_USADO, SX3->X3_RESERV} )
	EndIf
	//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Virtual)
	If SX3->( MsSeek( "D7_OBS" ) )
		AAdd( aPropCpos[3], {SX3->X3_USADO, SX3->X3_RESERV} )
	EndIf
	//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Normal, sem obrigatoriedade)
	If SX3->( MsSeek( "B1_PICMRET" ) )
		AAdd( aPropCpos[4], {SX3->X3_USADO, SX3->X3_RESERV} )
	EndIf
	//--Pesquisa um campo OBRIGATORIO existente para gravar o Reserv e o Usado (Campo Obrigatorio - Alteravel)
	If SX3->( MsSeek( "A1_EST" ) )
		AAdd( aPropCpos[5], {SX3->X3_USADO, SX3->X3_RESERV} )
	EndIf
	
	SX3->( dbSetOrder( nIndexSX3 ) )
	SX3->( dbGoTo( nRecnoSX3 ) )
	
return aPropCpos

/* Ciro Pedreira - 30/08/2016 */
/* Retorna a proxima ordem do SX3 disponivel para a correta criacao do novo campo.*/

Static Function RetOrdCpo(cCampo, aOrdem, lExist, cAliasSx3, aOrdAli)

Local cOrdem2  := ''
Local cRet     := ''
Local nPosO    := AScan(aOrdAli, {|o| o[1] == cAliasSx3 })
Local cOrdSx3  := ''
Local cOrdSx32 := ''

Default aOrdem := {}

cCampo := PadR(cCampo, 10)

If nPosO == 0
	
	AAdd(aOrdAli, {cAliasSx3, RetornaOrdem(cAliasSx3, @aOrdem)})
	
	cOrdSx3 := aOrdAli[Len(aOrdAli)][2]
	
Else
	
	If (cAliasSx3)->(FieldPos(cCampo)) == 0
		
		cOrdSx3 := Soma1(aOrdAli[nPosO][2], 2)
		
		aOrdAli[nPosO][2] := cOrdSx3
		
	Else
		
		If Empty(GetOrdem(cCampo))
			
			cOrdSx3 := Soma1(aOrdAli[nPosO][2], 2)
			
			aOrdAli[nPosO][2] := cOrdSx3
			
		EndIf
		
	EndIf
	
EndIf

If (cOrdSx3 == "01")
	
	lExist := .F.
	cRet   := cOrdSx3
	
Else
	
	cOrdSx32 := GetOrdem(cCampo)
	
	If Empty(cOrdSx32)
		
		cRet := cOrdSx3
		
	Else
		
		cRet := cOrdSx32
		
	EndIf
	
	lExist := .T.
				
EndIf

Return cRet