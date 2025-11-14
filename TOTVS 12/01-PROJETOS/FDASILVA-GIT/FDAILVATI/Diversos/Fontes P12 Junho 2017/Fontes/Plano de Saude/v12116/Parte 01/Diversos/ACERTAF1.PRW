#include "PLSMGER.CH"
#include "PROTHEUS.CH"    
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  Ё  PLSHELCЁ Autor Ё DAHER                Ё Data Ё 05.05.2004 Ё╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё  Atualiza os helps de campo no hlpbase					  |╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function PLSHELC()  
Processa({|| PLSMMHEL1() }, "Processando...", "", .T.) 
return 

Static Function PLSMMHEL1
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis...                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
LOCAL nRegis 	:= 1 
LOCAL nTamanh	:= 0                        
LOCAL aCampos	:= {}   
LOCAL aCabec 	:= {{"Campo","@!",20}}  
LOCAL aCampFon  := {}       
LOCAL cCampo 	:= ""
LOCAL cTitulo	:= ""
LOCAL cNmCpo 	:= ""   
LOCAL lPls   	:= .F.
LOCAL lAlera 	:= .F. 
LOCAL nOrdSX3	 := 0
//variaveis dos helps especificos
LOCAL cTexto    := ""
LOCAL cTexto2   := ""
LOCAL cHelp     := ""
// controle para abortar
PRIVATE lAbortPrint:= .F.  


if ! MsgYesNo("Iniciar o processo?")
	return
endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria alias e indice para o arquivo de help...                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
IncProc("Criando Indices. Aguarde")
// abre arquivo HLPBASE
USE HLPBASE NEW EXCLUSIV ALIAS HLP 
// cria indice para ele
DbCreateInd("HLPINDEX","HELPXXX+HLP_1",{||HELP+HELP_1})  
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona area de trabalho...                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды    
DbSelectArea("SX3")
SX3->(DbGoTop())
SX3->(DbSetOrder(1))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicia o processo              											 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды                             
nRegSx3 := RecCount("SX3")        
ProcRegua(nRegSx3)

while SX3->(!Eof())	      
  	  //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
 	  //Ё Testa cancelamento do processo...                                        Ё
  	  //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
      If Interrupcao(lAbortPrint)
         Exit
      Endif   
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Exibe mensagem de processamento...                                       Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        IncProc("Registro Processado: "+alltrim(str(nRegis))+" / "+alltrim(str(nRegSx3)))  
      //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
      //Ё Guarda informacoem em variaveis                                          Ё
      //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
		cCampo := alltrim(SX3->X3_CAMPO)
		cTitulo:= alltrim(SX3->X3_TITULO)
		cNmCpo := alltrim(substr(cCampo,5,6))                             // Pega o NOMEDOCAMPO ex:. TABELA_NOMEDOCAMPO         
	    lPls   := Substr(cCampo,1,1)=="B" .AND. Substr(cCampo,4,1) == "_" // Verifica se o campo eh do PLS
	    lAlera := .F.
		nTamanh:= SX3->X3_TAMANHO        
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Somente trata se o campo for do pls        								 
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
		if lPls                                    
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  			//Ё procura o campo no arquivo de help ... se encontar deleta-o              |
  			//| todos os campos abaixo descritos devem estar nessa array para que seja   |
  			//| possivel a delecao dos helps existentes no DBF, aqui contidos            |
   			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды     
   			// deixa essa array aqui para facilitar a edicao
   			if (len(aCampFon) == 0)
   				aCampFon := {"USUARI","CODOPE","QTD","LIMFRA","TIPO","TXADM","VALUS","PAGATO","VALCOP","PERCOP","SOMCOM",;
   				"TBRFRE","EQUIPE","CODVEN","LOCCOB","COBTIP","USUMIN","VALFAI","VENCTO","DESCRI","CODCLI","CC","ITECTA","CODINT",;
   				"BENUTL","CGC","EMAIL","SITE","CEP","END","BAIRRO","CODMUN","VL2BOL","VLRIOF","NDIARN","NPERRN","CHVINT","VLRCOP",;
   				"CODRDA","OPERDA","ANO","MES","REGEXE","ESTEXE","REGSOL","ESTSOL","CLVL","RQE","CODLOC","CODESP","CID","CID2",;
   				"CID3","CID4","CID5","CIDSEC","GRPINT","OPESOL","PADINT","GRPINT","DESTIP","NREDUZ","GRPCOB","COBNIV",;
   				"PETRAC","QTD","DIARET","COBRET","TIPUSU","ESTCR","ESTCR2","SIGLCR","SIGCR2","CONREG","CONRE2",;
   				"FORMUL","VIGUS","PERDES","PERACR","CODDOC","VIGATE","VIGDE","NIVVAL","PERTAX","VLRTAX","CODDIA",;
   				"VLRMED","VLRFIL","VLRDIA","VLRMAT","CODSIG","NUMCR","UNCAR","CEPUSR","DATINI","DATFIN","MUN","DESMUN"}       
   			endif
   			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Ascan necessario para q nao sejam apagados helps ja escritos      								 
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			if Ascan(aCampFon,cNmCpo) <> 0    
	  			while HLP->( DbSeek( cCampo ) )
		 	  		HLP->(RecLock("HLP")) 
		 	  	  		HLP->(DbDelete()) 
  		 			HLP->(MsUnlock())   
			 	Enddo
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo UNIDADE DA CARNECIA em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    if (cNmCpo == "UNCAR")
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica uma unidade para a quantidade in-"
			   	    HLP->HLP_2 := "formada no campo anterior. Ex.: Qtd = 2,"    
		  	   		HLP->HLP_3 := "Unidade = Meses. Assim a carЙncia a ser"
					HLP->HLP_4 := "cumprida deverА ser de 2 meses."
					HLP->HLP_5 := ""
					HLP->(MsUnLock())           
			   	    lAlera := .T.  
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo VALOR MEDICAMENTO em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "DESMUN")
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica a descriГЦo do cСdigo informado"
			   	    HLP->HLP_2 := "para o mЗnicipo."    
		  	   		HLP->HLP_3 := ""
					HLP->HLP_4 := ""
					HLP->HLP_5 := ""
					HLP->(MsUnLock())
			   	    lAlera := .T. 
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo VALOR MEDICAMENTO em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "VLRMED" .AND. "Med" $ cTitulo .AND. nTamanh == 17)
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o valor diferenciado a ser cobra-"
			   	    HLP->HLP_2 := "pelo medicamento cadastrado."    
		  	   		HLP->HLP_3 := ""
					HLP->HLP_4 := ""
					HLP->HLP_5 := ""
					HLP->(MsUnLock())
			   	    lAlera := .T. 
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo VALOR MATERIAL em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "VLRMAT" .AND. "Mater" $ cTitulo .AND. nTamanh == 17)
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o valor diferenciado a ser cobra-"
			   	    HLP->HLP_2 := "pelo material cadastrado."    
		  	   		HLP->HLP_3 := ""
					HLP->HLP_4 := ""
					HLP->HLP_5 := ""
					HLP->(MsUnLock())
			   	    lAlera := .T. 
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo VALOR FILME em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "VLRFIL" .AND. "Filme" $ cTitulo .AND. nTamanh == 17)
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o valor diferenciado a ser cobra-"
			   	    HLP->HLP_2 := "pela sequЙncia de filme cadastrada."    
		  	   		HLP->HLP_3 := ""
					HLP->HLP_4 := ""
					HLP->HLP_5 := ""
					HLP->(MsUnLock())
			   	    lAlera := .T. 

				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo VALOR DIARIA em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "VLRDIA" .AND. "Diaria" $ cTitulo .AND. nTamanh == 17)
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o valor diferenciado a ser cobra-"
			   	    HLP->HLP_2 := "pela diАria cadastrada."    
		  	   		HLP->HLP_3 := ""
					HLP->HLP_4 := ""
					HLP->HLP_5 := ""
					HLP->(MsUnLock())
			   	    lAlera := .T. 
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo UN.MED.VALOR em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "CODDOC" .AND. "Un.Med.Valor" $ cTitulo .AND. nTamanh == 3)
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica a unidade de medida que represen-"
			   	    HLP->HLP_2 := "ta o valor informado. Esta unidade И"    
		  	   		HLP->HLP_3 := "buscada a partir do 'Cadastro de Unidade"
					HLP->HLP_4 := "de Medida' (DB3)."
					HLP->HLP_5 := ""
					HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	 
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo VIGENCIA ATE em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "VIGATE" .OR. cNmCpo == "VIGFIM" .OR. cNmCpo == "DATFIN")
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica a data para que as informaГУes"
			   	    HLP->HLP_2 := "aqui cadastradas nЦo mais vigorem."    
		  	   		HLP->HLP_3 := "No momento da utilizaГЦo destes dados"
					HLP->HLP_4 := "o sistema checa: Data Atual >= Data AtИ"
					HLP->HLP_5 := "Se SIM a operaГЦo И abortada."
					HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	 
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo VIGENCIA DE e DATA INICIAL em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "VIGDE" .OR. cNmCpo == "VIGINI"  .OR. cNmCpo == "DATINI")
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica a data para que as informaГУes"
			   	    HLP->HLP_2 := "aqui cadastradas entrem em vigor."    
		  	   		HLP->HLP_3 := "No momento da utilizaГЦo destes dados"
					HLP->HLP_4 := "o sistema checa: Data Atual >= Data De"
					HLP->HLP_5 := "Se SIM a operaГЦo И realizada."
					HLP->(MsUnLock())
			   	    lAlera := .T. 

				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo NIVEL VALIDO em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "NIVVAL" .AND. "Nivel" $ cTitulo)
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica se as informaГУes cadastradas nes"
			   	    HLP->HLP_2 := "te browse estЦo vАlidas. Este campo И ne"    
		  	   		HLP->HLP_3 := "cessАrio, pois, apСs a primeira moviment"
					HLP->HLP_4 := "aГЦo contendo os dados aqui cadastrados"
					HLP->HLP_5 := "nЦo serА possМvel a exclusЦo do registro"
					HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	 
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo PERCENTUAL DA TAXA em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "PERTAX" .AND. "Taxa" $ cTitulo .AND. nTamanh == 17)
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o percentual a ser multiplicado"
			   	    HLP->HLP_2 := "ao valor padrЦo da taxa."    
		  	   		HLP->HLP_3 := ""
					HLP->HLP_4 := ""
					HLP->HLP_5 := ""
					HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	 
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo VALOR TAXA em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "VLRTAX" .AND. "Taxa" $ cTitulo .AND. nTamanh == 17)
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o valor diferenciado a ser cobra-"
			   	    HLP->HLP_2 := "pela taxa cadastrada."    
		  	   		HLP->HLP_3 := ""
					HLP->HLP_4 := ""
					HLP->HLP_5 := ""
					HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	 
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo CODIGO TAXA em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "CODTAX" .AND. "Taxa" $ cTitulo .AND. nTamanh == 10)
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o cСdigo da tabela referente Юs"
			   	    HLP->HLP_2 := "taxas para as quais serЦo cadastrados va"
			   	    HLP->HLP_3 := "lores diferenciados."    
					HLP->(MsUnLock())
			   	    lAlera := .T. 
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo CODIGO DIARIA em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "CODDIA" .AND. "Diaria" $ cTitulo .AND. nTamanh == 3)
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o cСdigo da tabela referente Юs"
			   	    HLP->HLP_2 := "diАrias para as quais serЦo cadastrados"
			   	    HLP->HLP_3 := "valores diferenciados."    
					HLP->(MsUnLock())
			   	    lAlera := .T. 			   	 
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo FORMULA em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "FORMUL")
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica uma fСrmula para cАlculo do valor"
			   	    HLP->HLP_2 := "do CH. Caso 'ExpressЦo' deve ser informa"    
		  	   		HLP->HLP_3 := "da uma expressЦo RdMake para cАlculo."
					HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	 
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo VIGENCIA DA US em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "VIGUS")
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica a data a partir da qual serА co-"
			   	    HLP->HLP_2 := "brado o valor de US informado no campo"    
		  	   		HLP->HLP_3 := "anterior."
					HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	 
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo PERCENTUAL DE DESCONTO em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "PERDES")
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica um percentual a ser debitado do"
			   	    HLP->HLP_2 := "valor de pagamento do prestador referen"    
		  	   		HLP->HLP_3 := "te a serviГos prestados a beneficiАrios."
			   	    HLP->HLP_4 := "O cАlculo И realizado da seguinte forma:"
					HLP->HLP_5 := "VlrPag = (VlrPag*Desconto)/100"
					HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	 
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo PERCENTUAL DE ACRESCIMO em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "PERACR")
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica um percentual a ser adicionado ao"
			   	    HLP->HLP_2 := "valor de pagamento do prestador referen"    
		  	   		HLP->HLP_3 := "te a serviГos prestados a beneficiАrios."
			   	    HLP->HLP_4 := "O cАlculo И realizado da seguinte forma:"
					HLP->HLP_5 := "VlrPag=VlrPag+((VlrPag*nAcrescimo)/100)"
					HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	 
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo CONSELHO REGIONAL em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "CONREG" .or. cNmCpo == "CONRE2" .or. cNmCpo == "NUMCR")
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o nЗmero do registro deste presta"
			   	    HLP->HLP_2 := "dor no conselho regional."
					HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	 
		 		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo SIGLA CR em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "SIGLCR" .or. cNmCpo == "SIGCR2" .or. cNmCpo == "CODSIG")
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica a sigla do conselho regional em"
			   	    HLP->HLP_2 := "que este prestador encontra-se registra"
			   	    HLP->HLP_3 := "do."
					HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	 
       			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo ESTADO DO CR em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "ESTCR" .or. cNmCpo == "ESTCR2")
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o estado do conselho regional em"
			   	    HLP->HLP_2 := "que este prestador encontra-se registra"
			   	    HLP->HLP_3 := "do."
					HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	 
		 		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo TIPO USUARIO em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "TIPUSU")
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o tipo do usuАrio a que se refere"
			   	    HLP->HLP_2 := "tal cadastro. Estas informaГУes sЦo bus-"
			   	    HLP->HLP_3 := "cadas a partir do cadastro de 'TIPO DE"
			   	    HLP->HLP_4 := "USUARIO'."
					HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	 
		 		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo COBRA RETROATIVO em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "COBRET")
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Utilizado para os casos de cobranГa de" 
			   	    HLP->HLP_2 := "usuАrios que entraram no plano depois de"
			   	    HLP->HLP_3 := "jА ter sido emitida a cobranГa, se 'SIM'"
			   	    HLP->HLP_4 := "no mЙs seguinte serА cobrando o valor"
			   	    HLP->HLP_5 := "integral referente ao mЙs anterior."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	 
		 		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo DATA LIMITE RETROATIVO em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "DIARET")
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o dia de corte para cobranГa do" 
			   	    HLP->HLP_2 := "retroativo."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	 
		 		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo  em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "QTDSOL" .AND. nTamanh = 4 .AND. "So" $ cTitulo)
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica a quantidade mАxima de solicita-" 
			   	    HLP->HLP_2 := "ГУes deste procedimento em um determina-"
			   	    HLP->HLP_3 := "do perМodo prИ-estabelecido."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	   
		 		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo Quantidade de realizacoes em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "QTD" .AND. nTamanh = 4 .AND. "Qtd" $ cTitulo)
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica a quantidade mАxima de realiza-" 
			   	    HLP->HLP_2 := "ГУes deste procedimento em um determina-"
			   	    HLP->HLP_3 := "do perМodo prИ-estabelecido."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	  
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo PERMITE TROCA DE ACOMODACAO em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "PETRAC")
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica se serА permitida a troca de aco" 
			   	    HLP->HLP_2 := "modaГЦo de beneficiАrios em situaГУes de"
			   	    HLP->HLP_3 := "internaГЦo. Ex.: Troca de enfermaria pa"
			   	    HLP->HLP_4 := "ra apartamento, desde que seja paga a"
			   	    HLP->HLP_5 := "diferenГa entre valores."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	   
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo NIVEL DE COBRANCA em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "COBNIV" .AND. "Niv" $ cTitulo)
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica se a cobranГa serА neste nМvel." 
			   	    HLP->HLP_2 := "Ela poderА estar em GRUPO/EMPRESA,"
			   	    HLP->HLP_3 := "CONTRATO, SUBCONTRATO, FAMмLIA e"
			   	    HLP->HLP_4 := "USUаRIO."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	   
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo GRUPO DE COBRANCA em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "GRPCOB")
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Permite o agrupamento de deste nМvel de" 
			   	    HLP->HLP_2 := "relacionamento, para emissЦo de cobranГa"
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	    
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo NOME REDUZIDO em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "NREDUZ")
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica um descriГЦo reduzida do campo" 
			   	    HLP->HLP_2 := "descriГЦo informado anteriormente."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	    
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo TIPO DE ACOMODACAO em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "PADINT")
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o tipo de acomodaГЦo em que deve" 
			   	    HLP->HLP_2 := "rА se proceder a internaГЦo, ou indica o"
			   	    HLP->HLP_3 := "Tipo de AcomodaГЦo a que se refere as in"
			   	    HLP->HLP_4 := "formaГУes aqui cadastradas."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	    
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo GRUPO DE INTERNACAO em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "GRPINT")
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                         
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o grupo de internaГЦo para o qual" 
			   	    HLP->HLP_2 := "serЦo vАlidas as informaГУes/regras aqui"
			   	    HLP->HLP_3 := "cadastradas."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	 
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo CID em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "CID" .OR. cNmCpo == "CID2" .OR. cNmCpo == "CID3" .OR. ;
			    	cNmCpo == "CID4" .OR. cNmCpo == "CID5" .OR. cNmCpo == "CIDSEC") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "CСdigo do cadastro internacional de doen" 
			   	    HLP->HLP_2 := "Гas a que se refere tal cadastro/movimen"
			   	    HLP->HLP_3 := "taГЦo."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	 
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo ESPECIALIDADE em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "CODESP" .AND. "Espec" $ cTitulo) 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica a especialidade do prestador atra" 
			   	    HLP->HLP_2 := "vИs da qual serА(Цo) consolidado(s) o(s)"
			   	    HLP->HLP_3 := "atendimento(s) ao(s) beneficiАrio(s)."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	   
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo LOCAL DE ATENDIMENTO em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "CODLOC" .AND. "Loc" $ cTitulo) 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o Local de Atendimento aonde foi/" 
			   	    HLP->HLP_2 := "serА consolidado os atendimentos do pres"
			   	    HLP->HLP_3 := "tador informado."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	   
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo RQE em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "RQE") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o cСdigo de registro da especiali" 
			   	    HLP->HLP_2 := "dade, no orgЦo regulamentador."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	                                                                                              

				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo CLASSE DE VALOR CONTABIL em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "CLVL") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica a Classe de Valor ContАbil em que" 
			   	    HLP->HLP_2 := "se encaixa este nМvel de relacionamento."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	                                                                       
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo ESTSOL em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "ESTSOL") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Estado de registro do Solicitante." 
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	        
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo ESTEXE em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "ESTEXE") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Estado de registro do Executante." 
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	       
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo REGEXE em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "REGEXE") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "NЗmero de registro do Executante." 
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	        
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo REGSOL em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "REGSOL") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "NЗmero de registro do Solicitante." 
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	 
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo MES em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "MES") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o MйS base para manipulaГЦo das" 
		  	   		HLP->HLP_2 := "informaГУes aqui cadastradas."  
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			   	        
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo ANO em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "ANO") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o ANO base para manipulaГЦo das" 
		  	   		HLP->HLP_2 := "informaГУes aqui cadastradas."  
			   	    HLP->(MsUnLock())
			   	    lAlera := .T.
			   	 
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo OPERADORA DO SOLICITANTE em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "OPESOL") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica a operadora do prestador solici-" 
		  	   		HLP->HLP_2 := "tante dos serviГos."  
		  	   		HLP->HLP_3 := "Estes dados sЦo buscados a partir do ca"
		  	   		HLP->HLP_4 := "dastro de Operadoras (BA0)."  
			   	    HLP->(MsUnLock())
			   	    lAlera := .T.
			   	        
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo OPERADORA DA RDA em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "OPERDA") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica a operadora atravИs da qual a Re" 
		  	   		HLP->HLP_2 := "de de Atendimento estА autorizada a pres"  
		  	   		HLP->HLP_3 := "tar serviГos."   
		  	   		HLP->HLP_4 := "Estes dados sЦo buscados a partir do ca"
		  	   		HLP->HLP_5 := "dastro de Operadoras (BA0)."  
			   	    HLP->(MsUnLock())
			   	    lAlera := .T.
			   	    
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo CODRDA em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			   elseif (cNmCpo == "CODRDA") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o cСdigo da RDA para a qual se-" 
		  	   		HLP->HLP_2 := "rЦo vАlidas as informaГУes aqui cadas-"    
			   	    HLP->HLP_3 := "tradas. Observe que a Rede de Atendimen-" 
			   	    HLP->HLP_4 := "to estА diretamente relacionada Ю opera-"
			   	    HLP->HLP_5 := "dora informada."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T.
			   	    
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo VALOR CO-PARTICIPACAO em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "VLRCOP") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo 
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o valor fixo a ser atribuМdo Ю" 
		  	   		HLP->HLP_2 := "co-participaГЦo."    
			   	    HLP->(MsUnLock())
			   	    lAlera := .T.
			   	                                   
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo RENOVACAO CARTEIRINHA em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "NDIARN") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________  
		  	   		HLP->HLP_1 := "Indica em quantos dias, antes de vencer" 
		  	   		HLP->HLP_2 := "a validade do cartЦo de identificaГЦo,"    
			   	    HLP->HLP_3 := "o sistema deverА emitir automaticamente" 
			   	    HLP->HLP_4 := "a renovaГЦo." 
			   	    HLP->(MsUnLock())
			   	    lAlera := .T.
			   	       
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo PERIODO RENOVACAO CARTEIRINHA em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "NPERRN") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________  
		  	   		HLP->HLP_1 := "Indica de quanto em quanto tempo (perМ" 
		  	   		HLP->HLP_2 := "odo) o cartЦo de identificaГЦo deverА"    
			   	    HLP->HLP_3 := "ser renovado." 
			   	    HLP->(MsUnLock())
			   	    lAlera := .T.
			   	     		      
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo VALOR IOF em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "VLRIOF") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo 
		  	   		//lim 40 char  |________________________________________| 
		  	   		HLP->HLP_1 := "Informe o valor do IOF (Imposto sobre" 
		  	   		HLP->HLP_2 := "OperaГУs Financeiras), para este nМ-"    
			   	    HLP->HLP_3 := "vel de relacionamento."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T.
			   	     
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo SEGUNDA VIA DE BOLETO em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "VL2BOL") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                                  
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Informe o valor a ser atribuМdo a se-" 
		  	   		HLP->HLP_2 := "gunda via de boleto, para este nМvel"    
			   	    HLP->HLP_3 := "de relacionamento."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T.
			   	          
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo MUNICIPIO em todo o sistema         								 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "CODMUN" .OR. cNmCpo == "MUN") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                                
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o cСdigo referente ao MunicМpio" 
		  	   		HLP->HLP_2 := "em que se situa o endereГo informado"    
		  	   		HLP->HLP_3 := "Este cСdigo И buscado a partir do cadas-"
		  	   		HLP->HLP_4 := "tro de MunicМpios (BID)"
			   	    HLP->(MsUnLock())
			   	    lAlera := .T.
			   	          
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo BAIRO em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "BAIRRO") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o bairro em que se localiza o" 
		  	   		HLP->HLP_2 := "endereГo informado."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T.
			   	        
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo ENDERECO em todo o sistema         								 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "END") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                             
					//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica uma Avenida/Rua ou outro para" 
		  	   		HLP->HLP_2 := "identificaГЦo do cСdigo informado"
		  	   		HLP->HLP_3 := "no campo anterior."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T.
			   	       
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo CEP em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "CEP" .OR. cNmCpo == "CEPUSR") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                              
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o cСdigo de endereГamento Postal" 
		  	   		HLP->HLP_2 := "para o endereГo abaixo/acima."
		  	   		HLP->HLP_3 := "Este cСdigo И buscado a partir do"
		  	   		HLP->HLP_4 := "Cadastro de CEP (BC9)."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T.
			   	       
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo SITE em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "SITE") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo   
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica a home page desta instituiГЦo/pes" 
		  	   		HLP->HLP_2 := "soa, para fim cadastral."
		  	   		HLP->HLP_3 := "Esta informaГЦo nЦo possui validaГЦo,"
		  	   		HLP->HLP_4 := "portanto, confira os dados antes da"
		  	   		HLP->HLP_5 := "confirmaГЦo."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T.
			   	       
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo E-MAIL em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "EMAIL") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                                
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o endereГo eletrТnico desta" 
		  	   		HLP->HLP_2 := "instituiГЦo/pessoa, para fim cadastral."
		  	   		HLP->HLP_3 := "Esta informaГЦo nЦo possui validaГЦo,"
		  	   		HLP->HLP_4 := "portanto, confira os dados antes da"
		  	   		HLP->HLP_5 := "confirmaГЦo."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T.
			   	 
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo CGC em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "CGC") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                                  
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica um cСdigo vАlido de CGC/CNPJ." 
		  	   		HLP->HLP_2 := "Observe que tal cСdigo possui um dМgito"
		  	   		HLP->HLP_3 := "verificador em seu final, caso este nЦo"
		  	   		HLP->HLP_4 := "esteja correto o sistema alertarА o ope-"
		  	   		HLP->HLP_5 := "rador, exibindo uma mensagem de erro."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T.
			   	 
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo ATIVO em todo o sistema         								 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "BENUTL") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                                    
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica se as informaГУes aqui cadastra-" 
		  	   		HLP->HLP_2 := "das estЦo ATIVAS ou NцO. Este campo e-"
		  	   		HLP->HLP_3 := "xiste, pois apСs a primeira movimentaГЦo"
		  	   		HLP->HLP_4 := "de dados com este cСdigo, nЦo mais serА"
		  	   		HLP->HLP_5 := "permitida a exclusЦo do registro."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T.
			   	             			                                                          
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo USUARIO em todo o sistema         								 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif (cNmCpo == "USUARI") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                            
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o cСdigo da matrМcula do UsuАri-"
		  	   		HLP->HLP_2 := "o, para o qual, serЦo vАlidas as infor-"
		  	   		HLP->HLP_3 := "maГУes/regras abaixo cadastradas."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T.
			   	             
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo OPERADORA em todo o sistema         								 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			    
			    elseif ((cNmCpo == "CODINT" .OR. cNmCpo == "CODOPE" .OR. cNmCpo == "CHVINT")) 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                               
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o cСdigo da InstituiГЦo de SaЗde," 
		  	   		HLP->HLP_2 := "para a qual, serЦo vАlidas as informa-"
		  	   		HLP->HLP_3 := "ГУes abaixo cadastradas."
			   	    HLP->(MsUnLock())
			   		lAlera := .T.
			   	      
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo QTD na Co-participacao              								 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды            
				elseif (cNmCpo == "QTD" .AND. ("Qtd. AtИ" $ cTitulo) .AND. (nTamanh == 3) ) 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                                 
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica ATи QUAL quantidade de utiliza-" 
		  	   		HLP->HLP_2 := "ГУes a co-participaГЦo serА vАlida."
		  	   		HLP->HLP_3 := "Por Exemplo: Quantidade = 3 (trЙs)."
		  	   		HLP->HLP_4 := "Indica que atИ a 3╙ utilizaГЦo do proc."   
		  	   		HLP->HLP_5 := "pelo usuАrio, esta co-part. serА vАlida."    
			   	    HLP->(MsUnLock())
			   	    lAlera := .T.
			   	              
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo VLR FRANQUIA na Co-participacao              						 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				elseif (cNmCpo == "LIMFRA") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                                   
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o valor limite para cobranГa da" 
		  	   		HLP->HLP_2 := "co-participaГЦo. Por Exemplo:"
		  	   		HLP->HLP_3 := "Vlr. Franq. = R$ 40,00. Todos procedi"
		  	   		HLP->HLP_4 := "mentos abaixo deste valor o usuАrio paga"   
		  	   		HLP->HLP_5 := "a Co-Part., acima dele, paga a franquia."    
			   	    HLP->(MsUnLock())
			   	    lAlera := .T.
			   	      
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo TIPO na Co-participacao              								 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды    
			   elseif (cNmCpo == "TIPO" .AND. ("Reg" $ cTitulo)) 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo 
		  	   		//lim 40 char   ________________________________________ 
		  	   		HLP->HLP_1 := "Indica o tipo de regime de atendimento" 
		  	   		HLP->HLP_2 := "para o qual serА vАlida a regra de co-"
		  	   		HLP->HLP_3 := "participaГЦo aqui cadastrada."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T.
			   	                           
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo TAXA ADM na Co-participacao              							 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
			   elseif (cNmCpo == "TXADM") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo   
		  	   		//lim 40 char   ________________________________________   
		  	   	   	HLP->HLP_1 := "Indica a taxa fixa para manutenГЦo dos" 
		  	   		HLP->HLP_2 := "servicos de co-participaГЦo."
		  	   		HLP->HLP_3 := "Este valor serА cobrado do usuАrio"
		  	   		HLP->HLP_4 := "juntamente com o valor da co-parti-" 
		  	   		HLP->HLP_5 := "cipaГЦo."       
			   	    HLP->(MsUnLock()) 
			   	    lAlera := .T.
			          
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo VALOR US na Co-participacao              							 Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
			   elseif (cNmCpo == "VALUS") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo 
		  	   		//lim 40 char   ________________________________________     
		  	   	   	HLP->HLP_1 := "Indica o valor, diferenciado, da U.S a" 
		  	   		HLP->HLP_2 := "ser pago ao prestador em um atendimento" 
		  	   		HLP->HLP_3 := "a um usuАrio que se enquadre nesta regra."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			             
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo PAGAMENTO NO ATO na Co-participacao                                |
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
			   elseif (cNmCpo == "PAGATO") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                                   
		  	   		//lim 40 char   ________________________________________ 
		  	   	   	HLP->HLP_1 := "Indica se o pagamento da co-participaГЦo" 
		  	   		HLP->HLP_2 := "deve ser realizado no ato da autoriza-"
		  	   		HLP->HLP_3 := "ГЦo." 
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			      
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo VALOR DA COPARTICIPACAO na Co-participacao   
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
			   elseif (cNmCpo == "VALCOP") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                                  
		  	   		//lim 40 char   ________________________________________ 
		  	   	   	HLP->HLP_1 := "Indica o valor em reais a ser cobrado" 
		  	   		HLP->HLP_2 := "pela co-participaГЦo."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			     
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo PERCENTUAL DA COPARTICIPACAO na Co-participacao   
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
	     	   elseif (cNmCpo == "PERCOP") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                               
		  	   		//lim 40 char   ________________________________________ 
		  	   	   	HLP->HLP_1 := "Indica o percentual, sobre o valor total" 
		  	   		HLP->HLP_2 := "do procedimento, a ser cobrado pela co-"  
		  	   		HLP->HLP_3 := "participaГЦo."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			         
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo SOMENTE PARA COMPRA na Co-participacao   
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
		       elseif (cNmCpo == "SOMCOM") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                               
		  	   		//lim 40 char   ________________________________________ 
		  	   	   	HLP->HLP_1 := "Indica que a co-participaГЦo a ser cadas" 
		  	   		HLP->HLP_2 := "trada, somente serА vАlida para as situa"
		  	   		HLP->HLP_3 := "ГУes em que o usuАrio efetua a compra do"
		  	   		HLP->HLP_4 := "procedimento."       
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			     
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo TABELA DE REEMBOLSO 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды   
		       elseif (cNmCpo == "TBRFRE") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                               
		  	   		//lim 40 char   ________________________________________ 
		  	   	   	HLP->HLP_1 := "Indica a tabela de pagamento a ser utili" 
		  	   		HLP->HLP_2 := "zada para este nМvel de relacionamento,"
		  	   		HLP->HLP_3 := "em ocasioes que geram reembolso."       
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			       
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo EQUIPE
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
		       elseif (cNmCpo == "EQUIPE") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                               
		  	   		//lim 40 char   ________________________________________ 
		  	   	   	HLP->HLP_1 := "Indica a Equipe de Vendas que estА rela" 
		  	   		HLP->HLP_2 := "cionada a este nМvel. Esta informaГЦo"
		  	   		HLP->HLP_3 := "serА utilizada no momento do cАlculo de" 
		  	   		HLP->HLP_4 := "comissУes."      
			   	    HLP->(MsUnLock()) 
			   	    lAlera := .T.
			        
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo VENDEDOR
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
		       elseif (cNmCpo == "CODVEN") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                                 
		  	   		//lim 40 char   ________________________________________ 
		  	   	   	HLP->HLP_1 := "Indica o cСdigo do vendedor que estА rela" 
		  	   		HLP->HLP_2 := "cionado a este nМvel. Esta informaГЦo"
		  	   		HLP->HLP_3 := "serА utilizada no momento do cАlculo" 
		  	   		HLP->HLP_4 := "de comissУes."      
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			      
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo LOCAL DE COBRANCA
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
		       elseif (cNmCpo == "LOCCOB") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                                  
		  	   		//lim 40 char   ________________________________________ 
		  	   	   	HLP->HLP_1 := "SIM: o endereГo de cobranГa serА o que"
		  	   		HLP->HLP_2 := "estiver determinado no cadastro de cli-"
		  	   		HLP->HLP_3 := "entes definido para este nМvel."   
		  	   		HLP->HLP_4 := "NцO: o endereГo de cobranГa serА o defi-"
			   	    HLP->HLP_5 := "nido no nМvel acima."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			           
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo TIPO DE COBRANCA 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
		       elseif (cNmCpo == "COBTIP") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                                  
		  	   		//lim 40 char   ________________________________________ 
		  	   	   	HLP->HLP_1 := "Para cobranГa ABERTA serА gerado tantos"  
		  	   		HLP->HLP_2 := "tМtulos quantos forem as famМlias."
		  	   		HLP->HLP_3 := "FECHADA, serА gerado um tМtulo, somente"
		  	   		HLP->HLP_4 := "com os valores totais das famМlias."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			             
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo QTD MINIMA DE USUARIOS 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
		       elseif (cNmCpo == "USUMIN") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                                     
		  	   		//lim 40 char   ________________________________________ 
		  	   	   	HLP->HLP_1 := "Indica a quantidade mМnima de usuАrios" 
		  	   		HLP->HLP_2 := "que foi contratada. Se nЦo for atingida"
		  	   		HLP->HLP_3 := "esta quantidade, serА cobrado o valor"
		  	   		HLP->HLP_4 := "informado no campo Vlr. Usu Min por usuА" 
		  	   		HLP->HLP_5 := "rio."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T.         
			             
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
  				//Ё Campo VALOR FAIXA 
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
		       elseif (cNmCpo == "VALFAI" .AND. "Min" $ cTitulo) 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                             
		  	   		//lim 40 char   ________________________________________ 
		  	   	   	HLP->HLP_1 := "Indica o valor, por usuАrio, que serА ba"
		  	   	   	HLP->HLP_2 := "se para o cАlculo, referente Ю quantida-"
		  	   	   	HLP->HLP_3 := "de mМnima de usuАrios." 
			   	    HLP->(MsUnLock())                                      
			   	    lAlera := .T. 
			      
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo DIA DO VENCIMENTO
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
		       elseif (cNmCpo == "VENCTO") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                                  
		  	   		//lim 40 char   ________________________________________ 
		  	   	   	HLP->HLP_1 := "Indica o dia para vencimento da fatura" 
		  	   		HLP->HLP_2 := "do cliente informado. Sempre que infor-"     
		  	   		HLP->HLP_3 := "mado um cliente, em algum nМvel, serА o-"
		  	   		HLP->HLP_4 := "brigatСrio o cadastramento de um dia" 
		  	   		HLP->HLP_5 := "para vencimento da fatura."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			       
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo DESCRICAO
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
		       elseif (cNmCpo == "DESCRI" .OR. cNmCpo == "DESTIP") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                                
		  	   		//lim 40 char   ________________________________________ 
		  	   	   	HLP->HLP_1 := "Indica a descriГЦo referente ao cСdigo" 
		  	   		HLP->HLP_2 := "anteriormente informado. Esta pode con-"
		  	   		HLP->HLP_3 := "ter caracteres alfa-numИricos, entretan-"
		  	   		HLP->HLP_4 := "to, evite a utilizaГЦo de nЗmeros."
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			      
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo CLIENTE
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
		       elseif (cNmCpo == "CODCLI") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                              
		  	   		//lim 40 char   ________________________________________ 
		  	   	   	HLP->HLP_1 := "Indica o cСdigo do cliente para o qual"
		  	   		HLP->HLP_2 := "serА feito o relacionamento financeiro"
		  	   		HLP->HLP_3 := "neste nМvel." 
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			          
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Campo CENTRO DE CUSTO
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
		       elseif (cNmCpo == "CC") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                               
		  	   		//lim 40 char   ________________________________________ 
		  	   	   	HLP->HLP_1 := "Indica o Centro de Custo em que se encai-" 
		  	   		HLP->HLP_2 := "xa este nМvel de relacionamento."   
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
			      
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	 			//Ё Campo ITEM CONTA
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
 		       elseif (cNmCpo == "ITECTA") 
		 	   		HLP->(RecLock("HLP",.T.))     // Grava o help com a descricao informada
		  	   		HLP->HELPXXX  := cCampo                             
		  	   		//lim 40 char   ________________________________________ 
		  	   	   	HLP->HLP_1 := "Indica o Мtem da conta em que se encaixa" 
		  	   		HLP->HLP_2 := "este nМvel de relacionamento."   
			   	    HLP->(MsUnLock())
			   	    lAlera := .T. 
               endif
        	endif
        endif           
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё grava na matriz para ser exibida a janela final de campos alterados      |
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 			   	                 
		if lAlera 
			aadd(aCampos,{cCampo}) 
			HLP->(RecLock("HLP",.F.))   
				HLP->LP_CRIACAO := "APS"
			HLP->(MsUnLock())  
		endif        
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё incrementa                                                               |
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 	                                                       
	    SX3->(dbskip())
	    nRegis++   		
enddo      


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё HELPS ESPECIFICOS                                    
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 	  
IncProc("Lendo o arquivo TXT. Aguarde")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё abre o txt                                         
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
FT_FUSE("EDICAO_helpscampo.TXT")
FT_FGOTOP() 

While !FT_FEOF()
	IncProc("Processando helps especМficos.(do TXT)")
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Le a linha completa do txt pula e pega a descicao	                             
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
	cHelp := alltrim( FT_FREADLN() )
		FT_FSKIP() // pula linha para pegar a descricao
	cTexto:= alltrim( FT_FREADLN() )
   		FT_FSKIP() // pula a linha para pegar o proximo help                                   	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё grava os dados do txt no dbf    									  	
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё se ja existe no dbf deleta-o								  			 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
		while HLP->( DbSeek(cHelp) )
		    HLP->( RecLock("HLP") )
		    	HLP->( DbDelete() ) 
			HLP->( MsUnlock() )   
		enddo
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё inicia a gravacao de fato								  		     	 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			
   		HLP->( RecLock("HLP",.T.) )
	   		HLP->HELPXXX   := cHelp
	   		HLP->HLP_1  := substr(cTexto,1,40)
	   		HLP->HLP_2  := substr(cTexto,41,40)
	   		HLP->HLP_3  := substr(cTexto,81,40)
	   		HLP->HLP_4  := substr(cTexto,121,40)
	   		HLP->HLP_5  := substr(cTexto,161,40)
	   		HLP->LP_CRIACAO := "APS"		
	    HLP->( MsUnlock() )
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё adiciona na matriz para exibiГЦo final                                        
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 	    
	    aadd(aCampos,{cHelp})  
EndDo        
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё fecha o txt aberto                                        
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 	
FT_FUSE()       

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё HELPS DE PROGRAMA                                   
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 	  
IncProc("Lendo o arquivo TXT. Aguarde")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё abre o txt                                         
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
FT_FUSE("EDICAO_helpsprog.TXT")
FT_FGOTOP() 

While !FT_FEOF()
	IncProc("Processando HELPS de PROGRAMA. Aguarde")
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Le a linha completa do txt pula e pega a descicao	                             
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
	cHelp := alltrim( FT_FREADLN() )
		FT_FSKIP() // pula linha para pegar o prob
	cTexto:= alltrim( FT_FREADLN() )
   		FT_FSKIP() // pula linha para pegar a sol
   	cTexto2:= alltrim( FT_FREADLN() )                                 	
    	FT_FSKIP() // pula a linha para pegar o proximo help  
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё grava os dados do txt no dbf    									  	
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё se ja existe no dbf deleta-o								  			 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  
		while HLP->( DbSeek(cHelp) )
		    HLP->( RecLock("HLP") )
		    	HLP->( DbDelete() ) 
			HLP->( MsUnlock() )   
		enddo
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё inicia a gravacao de fato								  		     	 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды  			
   		HLP->( RecLock("HLP",.T.) )
	   		HLP->HELPXXX   := cHelp
	   		HLP->HLP_1  := substr(cTexto,1,40)
	   		HLP->HLP_2  := substr(cTexto,41,40)
	   		HLP->HLP_3  := substr(cTexto,81,40)
	   		HLP->HLP_4  := substr(cTexto,121,40)
	   		HLP->HLP_5  := substr(cTexto,161,40)
			HLP->HLS_1  := substr(cTexto2,1,40)
	   		HLP->HLS_2  := substr(cTexto2,41,40)
	   		HLP->HLS_3  := substr(cTexto2,81,40)
	   		HLP->HLS_4  := substr(cTexto2,121,40)
	   		HLP->HLS_5  := substr(cTexto2,161,40)
	   		HLP->LP_CRIACAO := "APS"		
	    HLP->( MsUnlock() )
EndDo        
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё fecha o txt aberto                                        
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 	
FT_FUSE()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё exibe campos alterados                                                              
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
if (len (aCampos) <> 0)                                                           
	PLSCRIGEN(aCampos,aCabec,"<<< CAMPOS ALTERADOS >>> " + "TOTAL ALTERACOES: [" + alltrim(str(len(aCampos))) + "]")   
endif    

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё fecha alias                                                            
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
HLP->(DbCloseArea())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё fim do programa                                                            
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
return               

