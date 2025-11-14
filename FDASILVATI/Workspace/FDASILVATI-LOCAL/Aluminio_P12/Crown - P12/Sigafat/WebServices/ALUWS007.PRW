#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#Include "TbiCode.ch"
#INCLUDE "TOPCONN.CH"
#Include "Ap5mail.ch"    

#DEFINE DEFAULT_FTP 21    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ALUWS007   ³AUTOR: ³Alex Borges (MRC)      ³DATA: ³ 12/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Rotina que exporta arquivos para o FTP para integração     ³±±
±±³          ³ com o website do Cliente                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³12/02/14³ Chamado 295095                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³23/06/14³ Chamado 295095 - Envio das informações de    ³±±
±±³               ³        ³ posição de estoque do QlickView para o portal³±±
±±³               ³        ³ do cliente.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³26/06/14³ Chamado 295095 - Tratamento para executar via³±±
±±³               ³        ³  função e via job.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³17/07/14³ Chamado 295095 - Alteração do MsgRun, estava ³±±
±±³               ³        ³ dando problema via job.                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³28/07/14³ Chamado 301601 -  Nao enviar email quando um ³±±
±±³               ³        ³ grupo de cliente nao estiver cadastrado para ³±±
±±³               ³        ³ os relatorios do QlickView.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³07/08/14³ Chamado 295095 - Correção do envio para WS   ³±±
±±³               ³        ³ do campo CROWN_PLANT.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³11/08/14³ Chamado 295095 - Correção do envio da variavel±±
±±³               ³        ³ cCNPJMatriz, para enviar formatado.          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Alex Borges   ³19/08/14³ Chamado 295095 - Verificação de tabela        ±±
±±³               ³        ³ exclusivo ou compartilhado.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Alex Borges   ³18/05/16³ Chamado 345854 - Correção da função de cópia ³±±
±±³               ³        ³ de arquivos via JOB.                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function ALUWS007  

Private aEmpresas := {} // Alex Borges - 28/07/2014 - Chamado 301601

CONOUT("INICIO EXECUCAO ALUWS007 "+ Dtoc(MsDate())+" "+Time()) // Alex Borges - 28/07/2014 - Chamado 301601   

RPCSetType(3)    //não consumir licenças 
if Select("SX2") == 0  // Alex Borges 26/06/2014 - Chamado 295095
	PREPARE ENVIRONMENT EMPRESA "01" FILIAL "01"
	// Lista das empresas que serão exportadas para o FTP
	aEmpresas   := CTBSplit(GETMV("CE_PROCEMP"), ",")
	
	RESET ENVIRONMENT
	
	For i:= 1 To Len(aEmpresas)
		cEmpr := aEmpresas[i]
		PREPARE ENVIRONMENT EMPRESA cEmpr FILIAL "01"
		ProcEmpr(cEmpr )
		RESET ENVIRONMENT
	Next i
Else
	Processa({|| ProcEmpr(cEmpAnt )})
	
EndIf

CONOUT("FIM EXECUCAO ALUWS007 "+ Dtoc(MsDate())+" "+Time()) // Alex Borges - 28/07/2014 - Chamado 301601   

Return

Static Function ProcEmpr(Emp)

cFtp      	:= getmv("CE_NOMFTP")
cFTPFolder	:= getmv("CE_FTPFOLD")
cUser     	:= getmv("CE_FTPUSR")  
Senha     	:= getmv("CE_FTPSEN")
cEmails   	:= getmv("CE_MAILFTP")
cTokenId  	:= getmv("CE_TOKENID")
cToken    	:= getmv("CE_TOKEN")
aErro     	:= {}  
cErro     	:= "" 
cError    	:= "" 
cWarning  	:= ""

Private oErros 

// Verifica posição de Estoque gerado pelo QlickView
// Alex Borges - 23/06/14 - Chamado 295095
PosEstoq()

_cQuery := "SELECT * "
_cQuery += "  FROM "+ RetSqlName("PCC")
_cQuery += "WHERE PCC_ENVIAD = 'N' "
_cQuery += "  AND D_E_L_E_T_ = '' "
_cQuery  := ChangeQuery(_cQuery)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRB", .F., .F. )

// CONECTA NO FTP
if ftpconnect (cFtp, 21, cUser,Senha )
	//Alera a pasta para fazer upload
 	If FTPDirChange(cFTPFolder)
		DbSelectArea("TRB")
		Do While TRB->(!Eof())
	  		LwebOK := .F.
	   		//Define o nome do arquivo
			cArquivo   := RETFILENAME(TRB->PCC_ARQUIV)+substr(alltrim(TRB->PCC_ARQUIV),AT(".", alltrim(TRB->PCC_ARQUIV)),len(alltrim(TRB->PCC_ARQUIV)))         
			cArqEXT    := substr(alltrim(TRB->PCC_ARQUIV),AT(".", alltrim(TRB->PCC_ARQUIV))+1,len(alltrim(TRB->PCC_ARQUIV)))
		
	   		//cArquivo := Alltrim(STRTRAN(TRB->PCC_ARQUIV,GETMV("CE_ARQPORT"),""))
	   	//	cArquivo := TRB->PCC_ARQUIV
			If !File ( TRB->PCC_ARQUIV )
				_cUpdate := " UPDATE "+RetSqlName('PCC')+" SET PCC_ENVIAD = 'S' "
				_cUpdate += " WHERE PCC_FILIAL = '"+TRB->PCC_FILIAL+"' "
				_cUpdate += " AND   PCC_ID = '"+cValtoChar(TRB->PCC_ID)+"' "
				_cUpdate += " AND   D_E_L_E_T_ = ' ' "
	           
				If TCSQLExec(_cUpdate) != 0
					Aadd(aErro,{Len(aErro)+1,"Erro ao atualizar a Tabela PCC. '"+TCSQLERROR() +"' no FTP "+cFtp+" da empresa "+Emp+"."})
				Else
					TcSqlExec( "COMMIT" )
				EndIf					
			Else
				// Faz o upload do arquivo
				If !FTPUpLoad( TRB->PCC_ARQUIV,  cArquivo)
			    	Conout("NAO FOI POSSIVEL EFETUAR UPLOAD DO ARQUIVO "+TRB->PCC_ARQUIV)
			    	Aadd(aErro,{Len(aErro)+1,"Não foi Possivel efetuar UPLOAD do arquivo '"+TRB->PCC_ARQUIV+"' no FTP "+cFtp+" da empresa "+Emp+"."})
				Else 
	 				// Depois que efetua o upload envia o WS
	 				oWSARQUIVO := WSU_WSARQUIVO():New()
					cCNPJCli   		:= ""
					cNomeCli   		:= ""
					cCNPJMatriz     := ""  
					cNomeMatriz     := ""
					
					//Verifica se a tabela é compartilhada ou exclusiva e retorna a filial
					cFilSA1 := U_ChkTable(cEmpAnt,"SA1",TRB->PCC_FILIAL) //Alex Borges - 19/08/14 - Chamado 295095
					
					//Busca informações do cliente e tambem se ele pertence a um grupo de cliente
					DbSelectArea("SA1")
					DbSetOrder(1)
					If DbSeek(cFilSA1+TRB->PCC_CLIENT+TRB->PCC_LOJA)
						cCNPJCli    := SA1->A1_CGC
						cNomeCli    := SA1->A1_NREDUZ+"-"+SA1->A1_MUN
					EndIf 
					
					//Verifica se a tabela é compartilhada ou exclusiva e retorna a filial
					cFilACY := U_ChkTable(cEmpAnt,"ACY",TRB->PCC_FILIAL) //Alex Borges - 19/08/14 - Chamado 295095
					
					//Busca CNPJ e Nome da matriz do grupo de cliente
					cCNPJMatriz := POSICIONE("ACY",1,cFilACY+SA1->A1_GRPCLI,"ACY_A_CNPJ")
					cNomeMatriz := POSICIONE("ACY",1,cFilACY+SA1->A1_GRPCLI,"ACY_A_NOME")
					
					If Empty(cCNPJMatriz)
						cCNPJMatriz := cCNPJCli
						cNomeMatriz := cNomeCli
					Else
					
					EndIf
					//Constroi informaçoes sobre o arquivo
					If TRB->PCC_TIPO = '1'
						CDescription  := "XML" 
						cSubject      := "XML"
						cKeyWord      := "Arquivo XML"
					ElseIF TRB->PCC_TIPO = '2' 
						CDescription  := "DANFE"
						cSubject 	  := "DANFE por Página" 
						cKeyWord 	  := "Arquivo Danfe por página"
					ElseIF TRB->PCC_TIPO = '3'
						CDescription  := "LAUDO"
						cSubject      := "Laudo de Qualidade"
						cKeyWord 	  := "Arquivo do Laudo de Qualidade"
					ElseIF TRB->PCC_TIPO = '4'
						CDescription  := "ESTOQUE"
						cSubject      := "Posicao de Estoque"
						cKeyWord 	  := "Arquivo de Posicao de Estoque"
					EndIf
					
					// Alex Borges ³07/08/14³ Chamado 295095
					//Define o CNPJ da filial do registro
					If TRB->PCC_TIPO = '4'
						cCNPJCROWN := ""
					Else
						cCNPJCROWN := Transform(Posicione("SM0",1, Emp+TRB->PCC_FILIAL, "M0_CGC"),"@r 99.999.999/9999-99")
					EndIf
					
					//Depois que realizou o Upload envia o WebService do arquivo
		            bARQUIVOENVIA := { ||										           	; 
										oWSARQUIVO 		          		:= WSU_WSARQUIVO():New(),	            									;
										oWSARQUIVO:TOKEN_ID      		:= cTokenID,	                        									;
										oWSARQUIVO:TOKEN	      		:= cToken, 							  			 	  						;
										oWSARQUIVO:API 	      			:= "download",						 			  							;
										oWSARQUIVO:ACAO    				:= "incluir",                  					   							;	 			
									    oWSARQUIVO:DESCRIPTION  		:= CDescription+IIF(!Empty(TRB->PCC_NF),"-"+ALLTRIM(TRB->PCC_NF),""),		;
										oWSARQUIVO:MASK        			:= cArquivo,					  				   							;
										oWSARQUIVO:DOCUMENT_DATE 		:= TRB->PCC_EMISSA,				   				   							;
										oWSARQUIVO:MAN_NAME 			:= cNomeMatriz,			   										        	;
										oWSARQUIVO:MAN_CNPJ 			:= Transform(cCNPJMatriz,"@r 99.999.999/9999-99"),	  					    ;
										oWSARQUIVO:PLANT_CNPJ 		   	:= Transform(cCNPJCli,"@r 99.999.999/9999-99"),							    ;
								   		oWSARQUIVO:PLANT_NAME 		 	:= ALLTRIM(cNomeCli),					  				  	 				;
								   		oWSARQUIVO:CROWN_PLANT		 	:= cCNPJCROWN,	                                    						;
								   		oWSARQUIVO:PRODUCT_ID 			:= ALLTRIM(TRB->PCC_PRODUT),					 							;
								   		oWSARQUIVO:PRODUCT 				:= ALLTRIM(TRB->PCC_DESC), 					   	  							;
								   		oWSARQUIVO:QUANTITY 			:= cvaltoCHar(TRB->PCC_QTD),		   			 	 						;
								   		oWSARQUIVO:CERTIFICATE_ID 		:= IIF(TRB->PCC_TIPO = '3',RETFILENAME(cArquivo),""), 						;
								   		oWSARQUIVO:NF 					:= ALLTRIM(TRB->PCC_NF),						  	 						;
								   		oWSARQUIVO:EXTENSION 			:= UPPER(cArqEXT),															;
								   		oWSARQUIVO:SUBJECT 				:= cSubject,								   	   							;
								   		oWSARQUIVO:KEYWORD 				:= cKeyWord,					   			   	   							;
										oWSARQUIVO:ARQUIVOENVIA()					             			  			   							}	
		                                                                                                                  	
				  	//MsgRun( "Aguarde" , "Aguarde" , bARQUIVOENVIA )  // Alex Borges ³17/07/14³ Chamado 295095 - Não chama a rotina do WS via Job devido ao MSGRUN
	   				EVAL(bARQUIVOENVIA)
					
					cXML		:= StrTran(oWSARQUIVO:cARQUIVOENVIARESULT,CHR(10),"")
					oXML		:= XmlParser( alltrim(cXML) , "_" , cError , cWarning )
			        		        
			        // Verifica se a mensagem de erro.
					If Type("oXml:_RESPOSTA:_ERRO")=="U"
						// Verifica se a mensagem de retorno esta OK
						If Type("oXml:_RESPOSTA:_MENSAGEM")<>"U"
					   		cResultado	:= oXml:_RESPOSTA:_MENSAGEM:_CODIGO:Text
					   		
					   		If ( cResultado == "0" )
						 		LwebOK := .T.
					   		EndIf
					   		
						Else
							Aadd(aErro,{Len(aErro)+1,"Erro de Retorno WebService. Empresa "+Emp+"."})
						EndIf		
					Else
						// Se houver erros armazena no Array
			        	oErros := IIf(Type("oXml:_RESPOSTA:_ERRO")=="U",Nil,oXml:_RESPOSTA:_ERRO)
			        	oErros := IIf(ValType(oErros)=="O",{oErros},oErros)
						For x:=1 To len(oErros)
							Aadd(aErro,{Len(aErro)+1,oErros[x]:_TEXTO:TEXT+". Empresa "+Emp+"."}) 
						Next x
						If len(oErros) = 0
							Aadd(aErro,{Len(aErro)+1,"Erro de Retorno WebService. Empresa "+Emp+"."})
						End If
					EndIf        
			
					//Depois que enviou WebService, e a resposta foi OK, altera o registroa para Lido 
					If LwebOK
						_cUpdate := " UPDATE "+RetSqlName('PCC')+" SET PCC_ENVIAD = 'S' "
						_cUpdate += " WHERE PCC_FILIAL = '"+TRB->PCC_FILIAL+"' "
						_cUpdate += " AND   PCC_ID = '"+cValtoChar(TRB->PCC_ID)+"' "
						_cUpdate += " AND   D_E_L_E_T_ = ' ' "
		           
						If TCSQLExec(_cUpdate) != 0
							Aadd(aErro,{Len(aErro)+1,"Erro ao atualizar a Tabela PCC. '"+TCSQLERROR() +"' no FTP "+cFtp+" da empresa "+Emp+"."})
						Else
							TcSqlExec( "COMMIT" )
							//Exclui arquivo da pasta do Protheus
							Ferase(TRB->PCC_ARQUIV)	
						EndIf							
					EndIf
					
				EndIf
			EndIf	
			TRB->(dbSkip())
		Enddo
    Else
    	Aadd(aErro,{Len(aErro)+1,"Não foi Possivel alterar para a pasta "+cFTPFolder+" do ftp "+cFtp+" da empresa "+Emp+"."})
    EndIf
    TRB->(dbCloseArea())
	// DESCONECTA FTP
	ftpdisconnect()  

Else
	Aadd(aErro,{Len(aErro)+1,"Não foi Possivel conectar no FTP "+cFtp+" da empresa "+Emp+"."})
endif 

If Len(aErro) > 0
	For y := 1 To Len(aErro)
		cErro += cValToChar(aErro[y][1])+" - " + aErro[y][2] + Chr(13)+Chr(10)
	Next y  
	
	// Envia Email para o responsavel
	lRet := u_ENVIAEMAIL(GetMv("MV_RELACNT"),cEmails,cErro,"Erro Integração FTP","")

EndIf

Return  

// Alex Borges - 23/06/14 - Chamado 295095
Static Function PosEstoq()

//cEmails   	  := getmv("CE_MAILFTP")
cRelQlickView := Getmv("CE_QLICKVI")//Parametro onde fica armazenado o caminho do relatório de posição de estoque 
cArqQlickView := Getmv("CE_ARQLICK")//Parametro onde fica armazenado o nome do arquivo para pesquisa na pasta.

Private _cBody := ""
aPatch   := {}
aArqs    := {}
cArquivo := ""
cFileTXT := ""
AADD(aPatch , cRelQlickView ) 
AADD(aArqs  , cArqQlickView )  

For _nA := 1 To Len(aPatch)
	For _nB := 1 To Len(aArqs)
		cPatchTXT := aPatch[_nA]
		cFileTXT  := aArqs[_nB]
		cMascara := cPatchTXT+cFileTXT
		aLer := directory(cMascara)
		//Verifica quantos arquivos TXT irá processar 
		For _nC := 1 To Len(aLer)
			cArquivo := cPatchTXT+aLer[_nC,1]
			cFileTXT := StrTran(aLer[_nC,1], ".PDF", "")
			Processa({|| ProcPDF(cArquivo,cFileTXT)})
        Next
	Next
Next   

If !Empty( _cBody )
	// Envia Email para o responsavel
	u_ENVIAEMAIL(GetMv("MV_RELACNT"),cEmails,_cBody,"Erro Inserção Tabela Interface PCC - Posição de Estoque ","")
EndIF

Return


// Alex Borges - 24/06/14 - Chamado 295095
Static Function ProcPDF(cArqOrigem,cFileTXT)

cPastaArq    := GETMV("CE_ARQPORT")
cCodCliente  := ""
cLojaCLiente := ""

cGrupoCliente := substr(cFileTXT, LEN(cFileTXT)-1,2)
DBSelectArea("ACY")                      
DbSetOrder(1)      
If !DbSeek(xFilial("ACY")+cGrupoCliente)  
	_cBody += "Não existe o grupo de cliente '"+cGrupoCliente+"' no Cadastro de Grupo de Clientes para o arquivo '"+cFileTXT+"'."+Chr(13)+Chr(10)
	Return
Else
	cCNPJ := ACY->ACY_A_CNPJ
	If !Empty(cCNPJ)
		DBSelectArea("SA1")                      
		DbSetOrder(3)      
		If DbSeek(xFilial("SA1")+cCNPJ)
			cCodCliente  := SA1->A1_COD
			cLojaCLiente := SA1->A1_LOJA
		Else
			// Alex Borges 28/07/2014 - Chamado 301601
			//_cBody += "Não existe o CNPJ "+cCNPJ+" cadastrado no Cadastro de Clientes para o grupo de cliente "+cGrupoCliente+" -"+Alltrim(ACY->ACY_DESCRI)+". favor verificar."+Chr(13)+Chr(10)
			Return
		EndIf
	Else
		// Alex Borges 28/07/2014 - Chamado 301601
		//_cBody += "Não existe CNPJ cadastrado no Cadastro de Grupo de Cliente "+cGrupoCliente+" -"+Alltrim(ACY->ACY_DESCRI)+"." +Chr(13)+Chr(10)
		Return
	EndIf  
EndIf

//Define o novo nome do arquivo
cArqDestino  := cPastaArq+cFileTXT+"_"+cCNPJ+"_"+substr(dTos(dDatabase),7,2)+substr(dTos(dDatabase),5,2)+substr(dTos(dDatabase),3,2)+".pdf"
lInsere :=.T.

If File (cArqDestino )
	// Deleta o arquivo existente na pasta                                                         
	Ferase(cArqDestino)
EndIf

//AvCpyFile(cArqOrigem,cArqDestino,.T.) // Alex Borges - 18/05/16 - Chamado 345854
__CopyFile(cArqOrigem, cArqDestino) 
			
_cQuery3  := "SELECT PCC_ENVIAD "
_cQuery3  += "  FROM " + RetSqlName("PCC")
_cQuery3  += " WHERE PCC_FILIAL = '"+xFilial("PCC")+"' "
_cQuery3  += "   AND PCC_CLIENT = '"+cCodCliente+"' "
_cQuery3  += "   AND PCC_LOJA   = '"+cLojaCLiente+"' "
_cQuery3  += "   AND PCC_TIPO   = '4'"
_cQuery3  += "   AND PCC_ARQUIV = '"+cArqDestino+"' "
_cQuery3  += "   AND D_E_L_E_T_ = ''"
		
_cQuery3  := ChangeQuery(_cQuery3)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery3), "TEMP3", .F., .F. )
DbSelectArea("TEMP3")
Do While !Eof()
	If TEMP3->PCC_ENVIAD = "S"
		// Deleta o arquivo existente na pasta                                                         
		Ferase(cArqDestino)
	EndIf
	lInsere := .F.			
	TEMP3->(dbSkip())
EndDo
TEMP3->(dbCloseArea())
    
// Insere na tabela de Interface
If lInsere
	dbSelectArea("PCC")
	RecLock("PCC",.T.)
    PCC_FILIAL := xFilial("PCC")
	PCC_ID     := GETMV("CE_SEQID")+1
    PutMv("CE_SEQID",PCC_ID)
    PCC_EMISSA := dDatabase
    PCC_CLIENT := cCodCliente
    PCC_LOJA   := cLojaCLiente
    PCC_TIPO   := "4"
    PCC_ARQUIV := cArqDestino
    PCC_ENVIAD := "N"
	MsUnlock()
EndIF	

// Deleta o arquivo existente na pasta      
Ferase(cArqOrigem)

Return


User Function ENVIAEMAIL(cFrom,cTos,cMensagem,cSubject,cAttachment)

Local nI
Local lRet := .T.
Local cError
Local cServer 	:= ALLTRIM(GetMv("MV_RELSERV")) 
Local cConta 	:= ALLTRIM(GetMv("MV_RELACNT"))
Local cPassword := ALLTRIM(GetMv("MV_RELPSW"))
Local lAutentica:= GetMv("MV_RELAUTH")   

CONNECT SMTP SERVER cServer ACCOUNT cConta PASSWORD cPassword RESULT lOk

If lOk    // teste se a conexao com o servidor smtp teve sucesso
	
	If lAutentica == .T.
		If !MAILAUTh(cConta,cPassword)  //se servidor de email requer autenticação utilizar esta função
			//	If lMensagem
			Aviso(	"Erro no envio do e-Mail",	"Nao foi possível autenticação ",{"Fechar"},2)
			//	EndIf
			lOk := .F.
				lRet := .f.
		endif
	endif
	
	If lOk    // teste se a conexao com o servidor smtp teve sucesso
		
		If cAttachment == ""
			SEND MAIL FROM cFrom TO cTos SUBJECT cSubject BODY cMensagem RESULT lEnv
		Else
			SEND MAIL FROM cFrom TO cTos SUBJECT cSubject BODY cMensagem ATTACHMENT cAttachment RESULT lEnv
		Endif
		
		If !lEnv
			GET MAIL ERROR cError
			Aviso("Erro no envio do e-Mail",cError,{"Fechar"},2)
			lRet := .f.
		Endif
		
		DISCONNECT SMTP SERVER	RESULT lFim
		
	Endif
Else
	lRet := .F.
Endif

Return lRet 


User Function ChkTable(cEmpr,cTable,cFil)
//Alex Borges - 19/08/14 - Chamado 295095

cModo := ""
cFilRet := ""
					
DbSelectArea("SX2")
If DbSeek( cTable )
   cModo := X2_MODO
Endif

If cModo = 'E'
	cFilRet := cFil
Else
	cFilRet := SPACE(2)
EndIf

Return cFilRet