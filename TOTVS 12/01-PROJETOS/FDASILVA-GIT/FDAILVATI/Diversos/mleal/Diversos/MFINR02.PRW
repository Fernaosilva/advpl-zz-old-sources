#INCLUDE "RWMAKE.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ BLTSANT  ³ Autor ³ Microsiga             ³ Data ³ 10/09/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³ Adaptacao MoviCarga ³ Marcelo Varella    ³ Data ³ 23/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ IMPRESSAO DO BOLETO LASER DO SANTANDER COM CODIGO DE BARRAS³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Clientes Microsiga                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MFINR02()
                                  
LOCAL	aPergs 		:= {} 
PRIVATE lExec    	:= .F.
PRIVATE cIndexName 	:= ''
PRIVATE cIndexKey  	:= ''
PRIVATE cFilter    	:= ''
Private cLogoSant  	:= "Santander.bmp"

Tamanho  := "M"
titulo   := "Impressao de Boleto com Codigo de Barras - Santander"
cDesc1   := "Este programa destina-se a impressao do Boleto com Codigo de Barras - Santander"
cDesc2   := ""
cDesc3   := ""
cString  := "SE1"
wnrel    := "BOLSAN"
lEnd     := .F.
cPerg    := "BLTSANSDY5"
aReturn  := {"Zebrado", 1,"Administracao", 2, 2, 1, "",1 }   
nLastKey := 0

dbSelectArea("SE1")

Aadd(aPergs,{"De Prefixo"		,"","","mv_ch1","C",3,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{"Ate Prefixo"		,"","","mv_ch2","C",3,0,0,"G","","MV_PAR02","","","","ZZZ","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{"De Numero"		,"","","mv_ch3","C",9,0,0,"G","","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{"Ate Numero"		,"","","mv_ch4","C",9,0,0,"G","","MV_PAR04","","","","ZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{"De Parcela"		,"","","mv_ch5","C",2,0,0,"G","","MV_PAR05","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{"Ate Parcela"		,"","","mv_ch6","C",2,0,0,"G","","MV_PAR06","","","","ZZ","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{"Banco      "		,"","","mv_ch7","C",3,0,0,"G","MV_PAR07 == '033' .And. ExistCpo('SEE',MV_PAR07) ","MV_PAR07","","","","","","","","","","","","","","","","","","","","","","","","","SEE","","","",""})
Aadd(aPergs,{"Agencia  "		,"","","mv_ch8","C",5,0,0,"G","ExistCpo('SEE',MV_PAR07+MV_PAR08)","MV_PAR08","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{"Conta    "		,"","","mv_ch9","C",10,0,0,"G","ExistCpo('SEE',MV_PAR07+MV_PAR08+MV_PAR09)","MV_PAR09","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{"Sub-Conta"		,"","","mv_cha","C",3,0,0,"G","ExistCpo('SEE',MV_PAR07+MV_PAR08+MV_PAR09+MV_PAR10)","MV_PAR10","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{"De Cliente"		,"","","mv_chb","C",6,0,0,"G","","MV_PAR11","","","","","","","","","","","","","","","","","","","","","","","","","SA1","","","",""})
Aadd(aPergs,{"Ate Cliente"		,"","","mv_chc","C",6,0,0,"G","","MV_PAR12","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SA1","","","",""})
Aadd(aPergs,{"De Loja"			,"","","mv_chd","C",2,0,0,"G","","MV_PAR13","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{"Ate Loja"			,"","","mv_che","C",2,0,0,"G","","MV_PAR14","","","","ZZ","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{"De Emissao"		,"","","mv_chf","D",8,0,0,"G","","MV_PAR15","","","","01/01/01","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{"Ate Emissao"		,"","","mv_chg","D",8,0,0,"G","","MV_PAR16","","","","31/12/49","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{"De Vencimento"	,"","","mv_chh","D",8,0,0,"G","","MV_PAR17","","","","01/01/01","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{"Ate Vencimento"	,"","","mv_chi","D",8,0,0,"G","","MV_PAR18","","","","31/12/49","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{"% Multa"          ,"","","mv_chj","N",11,2,0,"G","","MV_PAR19","",	"",		"",		"",			"","",		"",		"",		"","","","","","","","","","","","","","","","","",		"","","",""})
Aadd(aPergs,{"% Mora Diaria"    ,"","","mv_chk","N",11,2,0,"G","","MV_PAR20","",	"",		"",		"   ",			"","",		"",		"",		"","","","","","","","","","","","","","","","","",		"","","",""})
Aadd(aPergs,{"Mensagem 1"       ,"","","mv_chl","C",40,0,0,"G","","MV_PAR21","",	"",		"",		"   ",			"","",		"",		"",		"","","","","","","","","","","","","","","","","",		"","","",""})
Aadd(aPergs,{"Mensagem 2"       ,"","","mv_chm","C",40,0,0,"G","","MV_PAR22","",	"",		"",		"   ",			"","",		"",		"",		"","","","","","","","","","","","","","","","","",		"","","",""})
Aadd(aPergs,{"Dias de Protesto" ,"","","mv_chn","C",02,0,0,"G","","MV_PAR23","",	"",		"",		"   ",			"","",		"",		"",		"","","","","","","","","","","","","","","","","",		"","","",""})
Aadd(aPergs,{"Do Bordero      " ,"","","mv_cho","C",06,0,0,"G","","MV_PAR24","",	"",		"",		"   ",			"","",		"",		"",		"","","","","","","","","","","","","","","","","",		"","","",""})
Aadd(aPergs,{"Ate o Bordero   " ,"","","mv_chp","C",06,0,0,"G","","MV_PAR25","",	"",		"",		"   ",			"","",		"",		"",		"","","","","","","","","","","","","","","","","",		"","","",""})
AjustaSx1(cPerg,aPergs)

Pergunte (cPerg,.T.)

Wnrel := SetPrint(cString,Wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,,,Tamanho,,)

If nLastKey == 27
	Set Filter to
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter to
	Return
Endif

cIndexName	:= Criatrab(Nil,.F.)
//cIndexKey	:= "E1_CLIENTE+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+DTOS(E1_EMISSAO)"
cIndexKey	:= "E1_NUM+E1_PARCELA+E1_TIPO+DTOS(E1_EMISSAO)"
cFilter		+= "E1_FILIAL=='"+xFilial("SE1")+"'.And.E1_SALDO>0.And."
cFilter		+= "E1_PREFIXO>='" + MV_PAR01 + "'.And.E1_PREFIXO<='" + MV_PAR02 + "'.And." 
cFilter		+= "E1_NUM>='" + MV_PAR03 + "'.And.E1_NUM<='" + MV_PAR04 + "'.And."
cFilter		+= "E1_PORTADO ='" + MV_PAR07 + "' .And."
cFilter		+= "E1_PARCELA>='" + MV_PAR05 + "'.And.E1_PARCELA<='" + MV_PAR06 + "'.And."
cFilter		+= "E1_CLIENTE>='" + MV_PAR11 + "'.And.E1_CLIENTE<='" + MV_PAR12 + "'.And."
cFilter		+= "E1_NUMBOR>='" + MV_PAR24 + "'.And.E1_NUMBOR<='" + MV_PAR25 + "'.And."
cFilter		+= "E1_LOJA>='" + MV_PAR13 + "'.And.E1_LOJA<='"+MV_PAR14+"'.And."
cFilter		+= "DTOS(E1_EMISSAO)>='"+DTOS(mv_par15)+"'.and.DTOS(E1_EMISSAO)<='"+DTOS(mv_par16)+"'.And."
cFilter		+= 'DTOS(E1_VENCREA)>="'+DTOS(mv_par17)+'".and.DTOS(E1_VENCREA)<="'+DTOS(mv_par18)+'".And.'
cFilter		+= "!(E1_TIPO$MVABATIM)"

IndRegua("SE1", cIndexName, cIndexKey,, cFilter, "Aguarde selecionando registros....")
DbSelectArea("SE1")
#IFNDEF TOP
	DbSetIndex(cIndexName + OrdBagExt())
#ENDIF
dbGoTop()

@ 001,001 TO 400,700 DIALOG oDlg TITLE "Selecao de Titulos"
@ 001,001 TO 170,350 BROWSE "SE1" MARK "E1_OK"
@ 180,310 BMPBUTTON TYPE 01 ACTION (lExec := .T.,Close(oDlg))
@ 180,280 BMPBUTTON TYPE 02 ACTION (lExec := .F.,Close(oDlg))
ACTIVATE DIALOG oDlg CENTERED
	
dbGoTop()
If lExec

	//Posiciona o SA6 (Parametros de Bancos)
	DbSelectArea("SA6")
	DbSetOrder(1)
	If !DbSeek(xFilial("SA6") + MV_PAR07 + MV_PAR08 + MV_PAR09 )
       Aviso( "Atenção ! " , "O Banco : " + Alltrim(MV_PAR07) + " Agencia : " + Alltrim(MV_PAR08) + " Conta : " + Alltrim(MV_PAR09) + " nào foram encontrados no cadastro de bancos !" , {"Ok"} , 1 , "Banco não encontrado !" )
       Return
	Endif
	
	//Posiciona na Arq de Parametros CNAB
	DbSelectArea("SEE")
	DbSetOrder(1)
	If !DbSeek(xFilial("SEE") + MV_PAR07 + MV_PAR08 + MV_PAR09 + MV_PAR10)
       Aviso( "Atenção ! " , "Não existem parametros de bancos Cnab (SEE) cadastrados para a o Banco : " + Alltrim(MV_PAR07) + " Agencia : " + Alltrim(MV_PAR08) + " Conta : " + Alltrim(MV_PAR09) + " e Sub-Conta : " + Alltrim(MV_PAR10) + " . Cadastre os Parametros de Bancos antes de Imprimir o Boleto !" , {"Ok"} , 1 , "Parametros Bancos" )
       Return
    Endif   

	Processa({|lEnd|MontaRel()})

Endif
RetIndex("SE1")
Ferase(cIndexName+OrdBagExt())

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  MontaRel³ Autor ³ Microsiga             ³ Data ³ 23/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ IMPRESSAO DO BOLETO LASER DO SANTANDER C/ CODIGO DE BARRAS ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Clientes Microsiga                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MontaRel()
LOCAL oPrint
LOCAL nX := 0
Local cNroDoc :=  " "
LOCAL aDadosEmp    := {	SM0->M0_NOMECOM                                    								  	,; //[1]Nome da Empresa
								SM0->M0_ENDCOB                                     						  	,; //[2]Endereço
								AllTrim(SM0->M0_BAIRCOB)+", "+AllTrim(SM0->M0_CIDCOB)+", "+SM0->M0_ESTCOB ,; //[3]Complemento
								"CEP: "+Subs(SM0->M0_CEPCOB,1,5)+"-"+Subs(SM0->M0_CEPCOB,6,3)             ,; //[4]CEP
								"PABX/FAX: "+SM0->M0_TEL                                                  	,; //[5]Telefones
								"CNPJ: "+Subs(SM0->M0_CGC,1,2)+"."+Subs(SM0->M0_CGC,3,3)+"."				+; //[6]
								Subs(SM0->M0_CGC,6,3)+"/"+Subs(SM0->M0_CGC,9,4)+"-"						+; //[6]
								Subs(SM0->M0_CGC,13,2)                                                    	,; //[6]CGC
								"I.E.: "+Subs(SM0->M0_INSC,1,3)+"."+Subs(SM0->M0_INSC,4,3)+"."			+; //[7]
								Subs(SM0->M0_INSC,7,3)+"."+Subs(SM0->M0_INSC,10,3)                         }  //[7]I.E

LOCAL aDadosTit
LOCAL aDadosBanco
LOCAL aDatSacado
LOCAL aBolText     := {""																			,;  //[1] Linha Branco           
 					   ""																			,;  //[2] Linha Branco
 					   ""																			,;  //[3] Linha Branco
					   ""																			,;  //[4] Linha Branco
					   ""																			}   //[5] Linha Branco

LOCAL nI           := 1
LOCAL aCB_RN_NN    := {}
LOCAL nVlrAbat		:= 0

oPrint:= TMSPrinter():New( "Boleto Laser" )
oPrint:SetPortrait() // ou SetLandscape()
oPrint:StartPage()   // Inicia uma nova página

DbSelectArea("SE1")
dbGoTop()
ProcRegua(RecCount())
Do While SE1->(!EOF())
	If Marked("E1_OK")
	
			//Posiciona o SA1 (Cliente)
			DbSelectArea("SA1")
			DbSetOrder(1) 
		
			If !DbSeek(xFilial("SA1") + SE1->E1_CLIENTE + SE1->E1_LOJA )
	           Aviso( "Atenção !" , "O Cliente  : " + SE1->E1_CLIENTE + " Loja : " + SE1->E1_LOJA + " não foi encontrado ! O Boleto não será Impresso !" , {"Ok"} , 1 , "Cliente não Encontrado !" )
		       DbSelectArea("SE1")
	    	   DbSkip()
	    	   Loop
	    	Endif

			If Empty (SE1->E1_NUMBCO)
		   		U_MFINA02( SE1->E1_PREFIXO , SE1->E1_NUM , SE1->E1_PARCELA , SE1->E1_TIPO , SE1->E1_CLIENTE , SE1->E1_LOJA , SEE->EE_CODIGO , SUBSTR(SEE->EE_AGENCIA, 1, 5) , SUBSTR(SEE->EE_CONTA,1,10) , Alltrim(SEE->EE_SUBCTA) )
			EndIf   
			
	    	DbSelectArea("SEE")
			DbSetOrder(1)
			aDadosBanco  := {SEE->EE_CODIGO                    						,;	// [1]Numero do Banco
	   	                   	"Santander Banespa"	            	                	,; 	// [2]Nome do Banco
			               	SUBSTR(SEE->EE_AGENCIA, 1, 4)                       	,;	// [3]Agência
	   	                "0"+SUBSTR(SEE->EE_CONTA,1,8)								,; 	// [4]Conta Corrente
	   	                   	SUBSTR(SEE->EE_CONTA,Len(AllTrim(SEE->EE_CONTA)),1) 	,;	// [5]Dígito da conta corrente
	   	                   	SUBSTR(SEE->EE_SUBCTA,1,3)								,; 	// [6]Carteira
	   	                   	SUBSTR(SEE->EE_CODEMP,1,7)								} 	// [7]Dígito do Cedente
	   	
			If Empty(SA1->A1_ENDCOB) .OR. Empty(SA1->A1_CEPC) 
				aDatSacado   := {AllTrim(SA1->A1_NOME)           	,;     	// [1]Razão Social
				AllTrim(SA1->A1_COD )+"-"+SA1->A1_LOJA           	,;     	// [2]Código
				AllTrim(SA1->A1_END )+"-"+AllTrim(SA1->A1_BAIRRO)	,;     	// [3]Endereço
				AllTrim(SA1->A1_MUN )                            	,;  	// [4]Cidade
				SA1->A1_EST                                      	,;    	// [5]Estado
				SA1->A1_CEP                                      	,;     	// [6]CEP
				SA1->A1_CGC										 	,;  	// [7]CGC
				SA1->A1_PESSOA										}		// [8]PESSOA
			Else
				aDatSacado   := {AllTrim(SA1->A1_NOME)          	,;   	// [1]Razão Social
				AllTrim(SA1->A1_COD )+"-"+SA1->A1_LOJA           	,;   	// [2]Código
				AllTrim(SA1->A1_ENDCOB)+"-"+AllTrim(SA1->A1_BAIRROC),;   	// [3]Endereço
				AllTrim(SA1->A1_MUNC)	                     		,;   	// [4]Cidade
				SA1->A1_ESTC	                                    ,;   	// [5]Estado
				SA1->A1_CEPC                                    	,;   	// [6]CEP
				SA1->A1_CGC											,;		// [7]CGC
				SA1->A1_PESSOA										}		// [8]PESSOA
			Endif

			//Aqui é separado os dados para composicao do Nosso Numero do Santander
			//Que é o digito no modulo 10 da juncao dos campos Agencia + Conta + Carteira + NossoNumero
			nNrBancario := SUBSTR(SE1->E1_NUMBCO ,1,7)
			nNrBanc		:= "00000" + Alltrim(nNrBancario)
			nDVNrBanc	:= Modulo11a(nNrBanc) 


			aDadosTit	:= {AllTrim(SE1->E1_NUM)+AllTrim(SE1->E1_PARCELA)		,;  // [1] Número do título
								SE1->E1_EMISSAO                      			,;  // [2] Data da emissão do título
								dDataBase                    	     			,;  // [3] Data da emissão do boleto
								SE1->E1_VENCREA                       			,;  // [4] Data do vencimento
								U_MFINA01()                          			,;  // [5] Valor do título - Alterado por César Moura em 20/03/2007								
								SUBSTR(SE1->E1_NUMBCO,1,7)		     			,;  // [6] Nosso número (Ver fórmula para calculo)
								SE1->E1_PREFIXO                      			,;	// [7] Prefixo da NF
								SE1->E1_VALJUR									,;	// [8] Valor Mora Diaria
								SE1->E1_TIPO									}   // [9] Tipo

			//Monta codigo de barras
			aCB_RN_NN    := Ret_cBarra(Subs(aDadosBanco[1],1,3),nNrBancario,aDadosTit[5],SE1->E1_VENCREA,nDVNrBanc,aDadosBanco[3],aDadosBanco[4],aDadosBanco[6],aDadosBanco[7])
			
			   // Faz o tratamento das Mensagens que serão impressas no boleto        
   

	aBolText := {"","","","",""}                                               
	
		
    If (MV_PAR19)=0
		aBolText[1] 	:= ""
	Else
//		aBolText[1] 	:= "Após o vencimento cobrar multa de R$  "+ALLTRIM(MV_PAR19)
		aBolText[1] 	:= "Após o vencimento cobrar multa de R$  "+Alltrim(Transform(((aDadosTit[5])*(MV_PAR19/100)),"@E 99,999,999.99"))	
	EndIF	    
	            
	If (MV_PAR20) = 0
		aBolText[2] 	:= ""
	Else
		aBolText[2] 	:= 	"Após Vencimento Mora Diária de R$ "+Alltrim(Transform(((aDadosTit[5])*(MV_PAR20/100))/30,"@E 99,999,999.99"))	
	EndIF	                
	
	If Empty(MV_PAR23)
		aBolText[3] 	:= ""
	Else
		aBolText[3] 	:= 	"Título sujeito a protesto após "+Alltrim(MV_PAR23)	+" dias do vencimento "
	EndIF	                
	
	aBolText[4]	:= 	MV_PAR21

	aBolText[5]	:= 	MV_PAR22

			
			Impress(oPrint,aDadosEmp,aDadosTit,aDadosBanco,aDatSacado,aBolText,aCB_RN_NN,nDVNrBanc)
			nX := nX + 1
        
        dbSkip()
        loop
	EndIf
	dbSkip()
	IncProc()
	nI := nI + 1
EndDo
oPrint:EndPage()     // Finaliza a página
oPrint:Preview()     // Visualiza antes de imprimir
Return nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  Impress ³ Autor ³ Microsiga             ³ Data ³ 23/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ IMPRESS BOLETO LASER DO ITAU COM CODIGO DE BARRAS          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Clientes Microsiga                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Impress(oPrint,aDadosEmp,aDadosTit,aDadosBanco,aDatSacado,aBolText,aCB_RN_NN,nDVNrBanc)
LOCAL oFont8
LOCAL oFont9
LOCAL oFont11c
LOCAL oFont10
LOCAL oFont10A
LOCAL oFont14
LOCAL oFont16n
LOCAL oFont15
LOCAL oFont14n
LOCAL oFont24
LOCAL nI := 0

//Parametros de TFont.New()
//1.Nome da Fonte (Windows)
//3.Tamanho em Pixels
//5.Bold (T/F)
oFont8   := TFont():New("Arial",9,8,.T.,.F.,5,.T.,5,.T.,.F.)
oFont9   := TFont():New("Arial",9,9,.T.,.F.,5,.T.,5,.T.,.F.)
oFont11c := TFont():New("Courier New",9,11,.T.,.T.,5,.T.,5,.T.,.F.)
oFont10a := TFont():New("Arial",9,10,.T.,.F.,5,.T.,5,.T.,.F.)
oFont10  := TFont():New("Arial",9,10,.T.,.T.,5,.T.,5,.T.,.F.)
oFont14  := TFont():New("Arial",9,14,.T.,.T.,5,.T.,5,.T.,.F.)
oFont18  := TFont():New("Arial",9,18,.T.,.T.,5,.T.,5,.T.,.F.)
oFont20  := TFont():New("Arial",9,20,.T.,.T.,5,.T.,5,.T.,.F.)
oFont21  := TFont():New("Arial",9,21,.T.,.T.,5,.T.,5,.T.,.F.)
oFont16n := TFont():New("Arial",9,16,.T.,.F.,5,.T.,5,.T.,.F.)
oFont15  := TFont():New("Arial",9,15,.T.,.T.,5,.T.,5,.T.,.F.)
oFont15n := TFont():New("Arial",9,15,.T.,.F.,5,.T.,5,.T.,.F.)
oFont14n := TFont():New("Arial",9,14,.T.,.F.,5,.T.,5,.T.,.F.)
oFont24  := TFont():New("Arial",9,24,.T.,.T.,5,.T.,5,.T.,.F.)

oPrint:StartPage()   // Inicia uma nova página

/********************/
/* RECIBO DO SACADO */
/********************/

nRow2 := 0

oPrint:SayBitmap(0132,0100,cLogoSant,400,079)	// Imprime o Logo do Banco

oPrint:Line (nRow2+0210,100,nRow2+0210,2300)
oPrint:Line (nRow2+0210,500,nRow2+0130, 500)
oPrint:Line (nRow2+0210,710,nRow2+0130, 710)

oPrint:Say  (nRow2+0135,515,"033-7"				,oFont20)		// [1]Numero do Banco
oPrint:Say  (nRow2+0144,1800,"Recibo do Sacado"	,oFont10)

oPrint:Line (nRow2+0310,100,nRow2+0310,2300 )
oPrint:Line (nRow2+0410,100,nRow2+0410,2300 )
oPrint:Line (nRow2+0480,100,nRow2+0480,2300 )
oPrint:Line (nRow2+0550,100,nRow2+0550,2300 )

oPrint:Line (nRow2+0410,500,nRow2+0480,500)
oPrint:Line (nRow2+0480,750,nRow2+0550,750)
oPrint:Line (nRow2+0410,1000,nRow2+0550,1000)
oPrint:Line (nRow2+0410,1300,nRow2+0480,1300)
oPrint:Line (nRow2+0410,1480,nRow2+0550,1480)

oPrint:Say  (nRow2+0210,100 ,"Local de Pagamento",oFont8)
oPrint:Say  (nRow2+0225,400 ,"Ate o vencimento pague preferencialmente nas agencias do Santander."	,oFont10a)
oPrint:Say  (nRow2+0265,400 ,"Apos o vencimento pague somente no Santander."						,oFont10a)

oPrint:Say  (nRow2+0210,1810,"Vencimento"                                     ,oFont8)
cString:= 	StrZero(Day(aDadosTit[4]),2) +"/"+ StrZero(Month(aDadosTit[4]),2) +"/"+ Right(Str(Year(aDadosTit[4])),4)
nCol  := 	1910+(374-(len(cString)*22))
oPrint:Say  (nRow2+0250,nCol,cString,oFont11c)

oPrint:Say  (nRow2+0310,100 ,"Cedente"                                        ,oFont8)
oPrint:Say  (nRow2+0350,100 ,aDadosEmp[1]+"                  - "+aDadosEmp[6]	,oFont8) //Nome + CNPJ alterado Leandro


oPrint:Say  (nRow2+0310,1810,"Agência/Código Cedente",oFont8)
cString:=  	SUBSTR(aDadosBanco[3],1,4) + " / " + Alltrim(aDadosBanco[7]) 
nCol  := 	1910+(370-(len(cString)*22))
oPrint:Say  (nRow2+0350,nCol,cString,oFont11c)

oPrint:Say  (nRow2+0410,100 ,"Data do Documento"                              ,oFont8)
oPrint:Say  (nRow2+0440,100, StrZero(Day(aDadosTit[2]),2) +"/"+ StrZero(Month(aDadosTit[2]),2) +"/"+ Right(Str(Year(aDadosTit[2])),4),oFont10)

oPrint:Say  (nRow2+0410,505 ,"Nro.Documento"                                  ,oFont8)
oPrint:Say  (nRow2+0440,605 ,aDadosTit[7]+aDadosTit[1]						,oFont10) //Prefixo +Numero+Parcela

oPrint:Say  (nRow2+0410,1005,"Espécie Doc."                                   ,oFont8)
oPrint:Say  (nRow2+0440,1050,"DM"											,oFont10) //Tipo do Titulo

oPrint:Say  (nRow2+0410,1305,"Aceite"                                         ,oFont8)
oPrint:Say  (nRow2+0440,1400,"N"                                             ,oFont10)

oPrint:Say  (nRow2+0410,1485,"Data do Processamento"                          ,oFont8)
oPrint:Say  (nRow2+0440,1550,StrZero(Day(aDadosTit[3]),2) +"/"+ StrZero(Month(aDadosTit[3]),2) +"/"+ Right(Str(Year(aDadosTit[3])),4),oFont10) // Data impressao

oPrint:Say  (nRow2+0410,1810,"Nosso Número"                                   ,oFont8)
cString:=   "00000"+Alltrim(aDadosTit[6])+" "+Alltrim(str(nDVNrBanc))
nCol  :=    1660+(596-(len(cString)*22))
oPrint:Say  (nRow2+0440,nCol,cString,oFont11c)

oPrint:Say  (nRow2+0480,100 ,"Carteira"                                   	  ,oFont8)
oPrint:Say  (nRow2+0510,100 ,aDadosBanco[6] + " - Rapida Com Registro"   	  ,oFont10)

oPrint:Say  (nRow2+0480,755 ,"Espécie"                                        ,oFont8)
oPrint:Say  (nRow2+0510,805 ,"R$"                                             ,oFont10)

oPrint:Say  (nRow2+0480,1005,"Quantidade"                                     ,oFont8)
oPrint:Say  (nRow2+0480,1485,"Valor"                                          ,oFont8)

oPrint:Say  (nRow2+0480,1810,"Valor do Documento"                          	,oFont8)
cString:= 	Alltrim(Transform(aDadosTit[5],"@E 99,999,999.99"))
nCol  :=	1915+(374-(len(cString)*22))
oPrint:Say  (nRow2+0510,nCol,cString ,oFont11c)

oPrint:Say  (nRow2+0550,100 ,"Instruções (Todas informações deste bloqueto são de exclusiva responsabilidade do cedente)",oFont8)
oPrint:Say  (nRow2+0600,100 ,aBolText[1]														,oFont10)
oPrint:Say  (nRow2+0650,100 ,aBolText[2]														,oFont10)
oPrint:Say  (nRow2+0700,100 ,aBolText[3]														,oFont10)
oPrint:Say  (nRow2+0750,100 ,aBolText[4]														,oFont10)
oPrint:Say  (nRow2+0800,100 ,aBolText[5]														,oFont10)

oPrint:Say  (nRow2+0550,1810,"(-)Desconto/Abatimento"                         ,oFont8)
oPrint:Say  (nRow2+0620,1810,"(-)Outras Deduções"                             ,oFont8)
oPrint:Say  (nRow2+0690,1810,"(+)Mora/Multa"                                  ,oFont8)
oPrint:Say  (nRow2+0760,1810,"(+)Outros Acréscimos"                           ,oFont8)
oPrint:Say  (nRow2+0830,1810,"(=)Valor Cobrado"                               ,oFont8)

oPrint:Say  (nRow2+0900,100 ,"Sacado"                                         ,oFont8)
oPrint:Say  (nRow2+0930,400 ,aDatSacado[1]+" ("+aDatSacado[2]+")"             ,oFont10)
oPrint:Say  (nRow2+0983,400 ,aDatSacado[3]                                    ,oFont10)
oPrint:Say  (nRow2+1036,400 ,aDatSacado[6]+"    "+aDatSacado[4]+" - "+aDatSacado[5],oFont10) // CEP+Cidade+Estado

if aDatSacado[8] = "J"
   oPrint:Say (nRow2+1089,400 ,"CNPJ: "+TRANSFORM(aDatSacado[7],"@R 99.999.999/9999-99"),oFont10) // CGC
Else
   oPrint:Say (nRow2+1089,400 ,"CPF: "+TRANSFORM(aDatSacado[7],"@R 999.999.999-99"),oFont10) 	// CPF
EndIf

oPrint:Say  (nRow2+1145,100 ,"Sacador/Avalista",oFont8)
oPrint:Say  (nRow2+1185,1500,"Autenticação Mecânica",oFont8)

oPrint:Line (nRow2+0210,1800,nRow2+0900,1800 ) 
oPrint:Line (nRow2+0620,1800,nRow2+0620,2300 )
oPrint:Line (nRow2+0690,1800,nRow2+0690,2300 )
oPrint:Line (nRow2+0760,1800,nRow2+0760,2300 )
oPrint:Line (nRow2+0830,1800,nRow2+0830,2300 )
oPrint:Line (nRow2+0900,100 ,nRow2+0900,2300 )
oPrint:Line (nRow2+1140,100 ,nRow2+1140,2300 )


/*******************/
/* RECIBO DO CAIXA */
/*******************/

nRow3 := 0

For nI := 100 to 2300 step 50
	oPrint:Line(nRow3+1380, nI, nRow3+1380, nI+30)
Next nI

oPrint:SayBitmap(1422,100,cLogoSant,400,079)       	// Imprime o Logo do Banco

oPrint:Line (nRow3+1500,100,nRow3+1500,2300)
oPrint:Line (nRow3+1500,500,nRow3+1420, 500)
oPrint:Line (nRow3+1500,710,nRow3+1420, 710)

oPrint:Say  (nRow3+1425,515,"033-7"				,oFont20 )	// 	[1]Numero do Banco
oPrint:Say  (nRow3+1434,755,aCB_RN_NN[2]		,oFont14n)	//	Linha Digitavel do Codigo de Barras

oPrint:Line (nRow3+1600,100,nRow3+1600,2300 )
oPrint:Line (nRow3+1700,100,nRow3+1700,2300 )
oPrint:Line (nRow3+1770,100,nRow3+1770,2300 )
oPrint:Line (nRow3+1840,100,nRow3+1840,2300 )

oPrint:Line (nRow3+1700,500 ,nRow3+1770,500 )
oPrint:Line (nRow3+1770,750 ,nRow3+1840,750 )
oPrint:Line (nRow3+1700,1000,nRow3+1840,1000)
oPrint:Line (nRow3+1700,1300,nRow3+1770,1300)
oPrint:Line (nRow3+1700,1480,nRow3+1840,1480)

oPrint:Say  (nRow3+1500,100 ,"Local de Pagamento"													,oFont8)
oPrint:Say  (nRow3+1515,400 ,"Ate o vencimento pague preferencialmente nas agencias do Santander."	,oFont10a)
oPrint:Say  (nRow3+1555,400 ,"Apos o vencimento pague somente no Santander."						,oFont10a)

oPrint:Say  (nRow3+1500,1810,"Vencimento",oFont8)
cString:=   StrZero(Day(aDadosTit[4]),2) +"/"+ StrZero(Month(aDadosTit[4]),2) +"/"+ Right(Str(Year(aDadosTit[4])),4)
nCol  :=    1910+(374-(len(cString)*22))
oPrint:Say  (nRow3+1540,nCol,cString,oFont11c)

oPrint:Say  (nRow3+1600,100 ,"Cedente",oFont8)
oPrint:Say  (nRow3+1640,100 ,aDadosEmp[1]+"                - "+aDadosEmp[6]	,oFont8) //Nome + CNPJ

oPrint:Say  (nRow3+1600,1810,"Agência/Código Cedente",oFont8)
cString:=  	SUBSTR(aDadosBanco[3],1,4) + " / " + Alltrim(aDadosBanco[7])
nCol  := 	1910+(370-(len(cString)*22))
oPrint:Say  (nRow3+1640,nCol,cString ,oFont11c)

oPrint:Say  (nRow3+1700,100 ,"Data do Documento"                              ,oFont8)
oPrint:Say  (nRow3+1730,100, StrZero(Day(aDadosTit[2]),2) +"/"+ StrZero(Month(aDadosTit[2]),2) +"/"+ Right(Str(Year(aDadosTit[2])),4), oFont10)

oPrint:Say  (nRow3+1700,505 ,"Nro.Documento"                                  ,oFont8)
oPrint:Say  (nRow3+1730,605 ,aDadosTit[7]+aDadosTit[1]						,oFont10) //Prefixo +Numero+Parcela

oPrint:Say  (nRow3+1700,1005,"Espécie Doc."                                   ,oFont8)
oPrint:Say  (nRow3+1730,1050,"DM"  										,oFont10) //Tipo do Titulo

oPrint:Say  (nRow3+1700,1305,"Aceite"                                         ,oFont8)
oPrint:Say  (nRow3+1730,1400,"N"                                             ,oFont10)

oPrint:Say  (nRow3+1700,1485,"Data do Processamento"                          ,oFont8)
oPrint:Say  (nRow3+1730,1550,StrZero(Day(aDadosTit[3]),2) +"/"+ StrZero(Month(aDadosTit[3]),2) +"/"+ Right(Str(Year(aDadosTit[3])),4)                               ,oFont10) // Data impressao

oPrint:Say  (nRow3+1700,1810,"Nosso Número"                                   ,oFont8)
cString:=   "00000"+Alltrim(aDadosTit[6])+" "+Alltrim(str(nDVNrBanc))
nCol  :=	1660+(596-(len(cString)*22))
oPrint:Say  (nRow3+1730,nCol,cString,oFont11c)

oPrint:Say  (nRow3+1770,100 ,"Carteira"                                   	  ,oFont8)
oPrint:Say  (nRow3+1800,100 ,aDadosBanco[6] + " - Rapida Com Registro"   	  ,oFont10)

oPrint:Say  (nRow3+1770,755 ,"Espécie"                                        ,oFont8)
oPrint:Say  (nRow3+1800,805 ,"R$"                                             ,oFont10)

oPrint:Say  (nRow3+1770,1005,"Quantidade"                                     ,oFont8)
oPrint:Say  (nRow3+1770,1485,"Valor"                                          ,oFont8)

oPrint:Say  (nRow3+1770,1810,"Valor do Documento"                          	  ,oFont8)
cString:= 	Alltrim(Transform(aDadosTit[5],"@E 99,999,999.99"))
nCol  := 	1915+(374-(len(cString)*22))
oPrint:Say  (nRow3+1800,nCol,cString,oFont11c)

oPrint:Say  (nRow2+1840,100 ,"Instruções (Todas informações deste bloqueto são de exclusiva responsabilidade do cedente)",oFont8)
oPrint:Say  (nRow2+1890,100 ,aBolText[1]														,oFont10)
oPrint:Say  (nRow2+1940,100 ,aBolText[2]														,oFont10)
oPrint:Say  (nRow2+1990,100 ,aBolText[3]														,oFont10)
oPrint:Say  (nRow2+2040,100 ,aBolText[4]														,oFont10)
oPrint:Say  (nRow2+2090,100 ,aBolText[5]														,oFont10)

oPrint:Say  (nRow3+1840,1810,"(-)Desconto/Abatimento"                         ,oFont8)
oPrint:Say  (nRow3+1910,1810,"(-)Outras Deduções"                             ,oFont8)
oPrint:Say  (nRow3+1980,1810,"(+)Mora/Multa"                                  ,oFont8)
oPrint:Say  (nRow3+2050,1810,"(+)Outros Acréscimos"                           ,oFont8)
oPrint:Say  (nRow3+2120,1810,"(=)Valor Cobrado"                               ,oFont8)

oPrint:Say  (nRow3+2190,100 ,"Sacado"                                         ,oFont8)
oPrint:Say  (nRow3+2200,400 ,aDatSacado[1]+" ("+aDatSacado[2]+")"             ,oFont10)

if aDatSacado[8] = "J"
   oPrint:Say (nRow3+2200,1750,"CNPJ: "+TRANSFORM(aDatSacado[7],"@R 99.999.999/9999-99"),oFont10) // CGC
Else
   oPrint:Say (nRow3+2200,1750,"CPF: "+TRANSFORM(aDatSacado[7],"@R 999.999.999-99"),oFont10) 	// CPF
EndIf

oPrint:Say  (nRow3+2253,400 ,aDatSacado[3]                                    ,oFont10)
oPrint:Say  (nRow3+2306,400 ,aDatSacado[6]+"    "+aDatSacado[4]+" - "+aDatSacado[5],oFont10) // CEP+Cidade+Estado

oPrint:Say  (nRow3+2355,100 ,"Sacador/Avalista"                               ,oFont8)
oPrint:Say  (nRow3+2395,1500,"Autenticação Mecânica - Ficha de Compensação"                        ,oFont8)

oPrint:Line (nRow3+1500,1800,nRow3+2190,1800 )
oPrint:Line (nRow3+1910,1800,nRow3+1910,2300 )
oPrint:Line (nRow3+1980,1800,nRow3+1980,2300 )
oPrint:Line (nRow3+2050,1800,nRow3+2050,2300 )
oPrint:Line (nRow3+2120,1800,nRow3+2120,2300 )
oPrint:Line (nRow3+2190,100 ,nRow3+2190,2300 )

oPrint:Line (nRow3+2350,100,nRow3+2350,2300  )

//MSBAR("INT25",10.7,1,aCB_RN_NN[1],oPrint,.F.,Nil,Nil,0.014,0.7,Nil,Nil,"A",.F.)
MSBAR("INT25",21.5,1,aCB_RN_NN[1],oPrint,.F.,Nil,Nil,0.025,1.5,Nil,Nil,"A",.F.)

oPrint:EndPage() // Finaliza a página

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Modulo10 ³ Autor ³ Microsiga             ³ Data ³ 23/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calculo do Modulo 10                                       ³±±
±±³          ³ para calcular os Digitos Verificadores da Linha Digitavel  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Clientes Microsiga                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Modulo10(cData)
LOCAL L,D,P := 0
LOCAL B     := .F.
L := Len(cData)
B := .T.
D := 0
While L > 0
	P := Val(SubStr(cData, L, 1))
	If (B)
		P := P * 2
		If P > 9
			P := P - 9
		End
	End
	D := D + P
	L := L - 1
	B := !B
End
D := 10 - (Mod(D,10))
If D = 10
	D := 0
End
Return(D)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Modulo11 ³ Autor ³ Microsiga             ³ Data ³ 23/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calculo do Modulo 11                                       ³±±
±±³          ³ para calcular o Dig Verificador do Codigo de Barras        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Clientes Microsiga                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Modulo11(cData)
LOCAL L, D, P := 0
L := Len(cdata)
D := 0
P := 1
While L > 0
	P := P + 1
	D := D + (Val(SubStr(cData, L, 1)) * P)
	If P = 9
		P := 1
	End
	L := L - 1
End
D := D * 10
D := (mod(D,11))
If (D == 0 .Or. D == 1 .Or. D == 10)
	D := 1
End
Return(D)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MODULO NN³ Autor   ³ Microsiga         ³ Data ³ 13/10/2003 ³±±
±±³          ³ Adaptacao para GG  ³ Marcelo Varella   ³ Data ³ 17/01/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ IMPRESSAO DO BOLETO LASER DO BANESPA COM CODIGO DE BARRAS  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Clientes Microsiga                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Modulo11A(cData)
LOCAL L, D, P := 0
L := Len(cdata)
D := 0
P := 1
While L > 0
	P := P + 1
	D := D + (Val(SubStr(cData, L, 1)) * P)
	If P = 9
		P := 1
	End
	L := L - 1
End
D := mod(D,11)
If (D == 10)
	D := 1
ElseIf (D == 0 .Or. D == 1)
	D := 0                
ElseIf (D <> 0 .Or. D <> 1 .Or. D <> 10)
	D := 11 - D
EndIf
Return(D)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Ret_cBarra³ Autor ³ Microsiga             ³ Data ³ 23/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Prepara os dados do Codigo de Barras e Linha Digitavel     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Clientes Microsiga                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Ret_cBarra(cBanco,nNrBancario,nValor,dVencto,nDVNrBanc,nAgencia,nConta,nNrCart,nNrCedente)

//LOCAL cValorFinal := strzero(int(nValor*100),10)
LOCAL cValorFinal 	:= strzero(nValor*100,10)  //ALTERADO DIA 09/03/2011 - WILDER
LOCAL nDvnn			:= 0
LOCAL nDvcb			:= 0
LOCAL nDv			:= 0
LOCAL cNN			:= ''
LOCAL cRN			:= ''
LOCAL cCB			:= ''
LOCAL cS			:= ''
LOCAL cFator      	:= strzero(dVencto - ctod("07/10/97"),4)

//----------------------------------
//	 Definicao do CODIGO DE BARRAS
//----------------------------------
//cS:= cBanco + "9" + cFator +  cValorFinal + "9" + Alltrim(nNrCedente) + "00000" + Alltrim(nNrBancario) + Alltrim(nDVNrBanc) + "0" + Alltrim(nNrCart)
cS:= cBanco + "9" + cFator +  cValorFinal + "9" + Alltrim(nNrCedente) + "00000" + Alltrim(nNrBancario) + Alltrim(STR(nDVNrBanc)) + Alltrim(nNrCart)

cS1:= cBanco + "9" + cFator +  cValorFinal + "9" + Alltrim(nNrCedente) + "00000" + Alltrim(nNrBancario) + Alltrim(str(nDVNrBanc)) + "0" + Alltrim(nNrCart)

nDvcb := modulo11(Substr(cS1,1,43))

//nDvcb := Modulo11("0339489500001275009200000800000012054200101")
cCB   := SubStr(cS, 1, 4) + Alltrim(str(nDvcb)) + SubStr(cS,5,39)
cCodBar:= SubStr(cS1, 1, 4) + Alltrim(str(nDvcb)) + SubStr(cS1,5,39)

//-------- Definicao da LINHA DIGITAVEL (Representacao Numerica)
//	Campo 1			Campo 2			Campo 3			Campo 4		Campo 5
//	AAABC.CCDDX		DDDDD.DDFFFY	FGGGG.GGHHHZ	K			UUUUVVVVVVVVVV

// 	CAMPO 1:
//	AAA	= Codigo do banco na Camara de Compensacao
//	  B = Codigo da moeda, sempre 9
//	CCC = Codigo da Carteira de Cobranca
//	 DD = Dois primeiros digitos no nosso numero
//	  X = DAC que amarra o campo, calculado pelo Modulo 10 da String do campo

cS1   := cBanco + "9" + SubStr(cCB,20,5)
nDv1  := modulo10(cS1)
cLD1  := SubStr(cS1, 1, 5) + '.' + SubStr(cS1, 6, 4) + AllTrim(Str(nDv1)) + '  '

// 	CAMPO 2:
//	DDDDDD = Restante do Nosso Numero
//	     E = DAC do campo Agencia/Conta/Carteira/Nosso Numero
//	   FFF = Tres primeiros numero	s que identificam a agencia
//	     Y = DAC que amarra o campo, calculado pelo Modulo 10 da String do campo

cS2	:= SubStr(cCB,25,10)
nDv2:= modulo10(cS2)
cLD2:= SubStr(cS2, 1, 5) + '.' + SubStr(cS2, 6, 5) + AllTrim(Str(nDv2)) + '  '

// 	CAMPO 3:
//	     F = Restante do numero que identifica a agencia
//	GGGGGG = Numero da Conta + DAC da mesma
//	   HHH = Zeros (Nao utilizado)
//	     Z = DAC que amarra o campo, calculado pelo Modulo 10 da String do campo
//cS3   := SubStr(cCB,35,10)
cS3   := SUBSTR(CCB,35,6)+"0"+SUBSTR(CCB,41,3)
nDv3  := modulo10(cS3)
cLD3  := SubStr(cS3, 1, 5) + '.' + SubStr(cS3, 6, 5) + AllTrim(Str(nDv3)) + '   '

//	CAMPO 4:
//	     K = DAC do Codigo de Barras
cLD4  := AllTrim(Str(nDvcb)) + '   '

// 	CAMPO 5:
//	      UUUU = Fator de Vencimento
//	VVVVVVVVVV = Valor do Titulo
cLD5  := cFator + cValorFinal

cLD	  := cLD1 + cLD2 + cLD3 + cLD4 + cLD5

Return({cCodBar,cLD})


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSx1    ³ Autor ³ Microsiga            	³ Data ³ 23/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica/cria SX1 a partir de matriz para verificacao          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Clientes Microsiga                    	  	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1(cPerg, aPergs)

Local _sAlias	:= Alias()
Local aCposSX1	:= {}
Local nX 		:= 0
Local lAltera	:= .F.
Local nCondicao
Local cKey		:= ""
Local nJ			:= 0

aCposSX1:={"X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO",;
			"X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID",;
			"X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01",;
			"X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02",;
			"X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03",;
			"X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04",;
			"X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05",;
			"X1_F3", "X1_GRPSXG", "X1_PYME","X1_HELP" }

dbSelectArea("SX1")
dbSetOrder(1)
For nX:=1 to Len(aPergs)
	lAltera := .F.
	If MsSeek(cPerg+Right(aPergs[nX][11], 2))
		If (ValType(aPergs[nX][Len(aPergs[nx])]) = "B" .And.;
			 Eval(aPergs[nX][Len(aPergs[nx])], aPergs[nX] ))
			aPergs[nX] := ASize(aPergs[nX], Len(aPergs[nX]) - 1)
			lAltera := .T.
		Endif
	Endif
	
	If ! lAltera .And. Found() .And. X1_TIPO <> aPergs[nX][5]	
 		lAltera := .T.		// Garanto que o tipo da pergunta esteja correto
 	Endif	
	
	If ! Found() .Or. lAltera
		RecLock("SX1",If(lAltera, .F., .T.))
		Replace X1_GRUPO with cPerg
		Replace X1_ORDEM with Right(aPergs[nX][11], 2)
		For nj:=1 to Len(aCposSX1)
			If 	Len(aPergs[nX]) >= nJ .And. aPergs[nX][nJ] <> Nil .And.;
				FieldPos(AllTrim(aCposSX1[nJ])) > 0
				Replace &(AllTrim(aCposSX1[nJ])) With aPergs[nx][nj]
			Endif
		Next nj
		MsUnlock()
		cKey := "P."+AllTrim(X1_GRUPO)+AllTrim(X1_ORDEM)+"."

		If ValType(aPergs[nx][Len(aPergs[nx])]) = "A"
			aHelpSpa := aPergs[nx][Len(aPergs[nx])]
		Else
			aHelpSpa := {}
		Endif
		
		If ValType(aPergs[nx][Len(aPergs[nx])-1]) = "A"
			aHelpEng := aPergs[nx][Len(aPergs[nx])-1]
		Else
			aHelpEng := {}
		Endif

		If ValType(aPergs[nx][Len(aPergs[nx])-2]) = "A"
			aHelpPor := aPergs[nx][Len(aPergs[nx])-2]
		Else
			aHelpPor := {}
		Endif

		PutSX1Help(cKey,aHelpPor,aHelpEng,aHelpSpa)
	Endif
Next
