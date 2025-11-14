#include "smgerinfo.ch"                                   
#include "Protheus.ch" 
#include "SDIC.CH"
   
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³smgerinfo ³ Autor ³ Thiago Cachello       ³ Data ³ 15.02.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que Exporta Dados - Fiscal e Financeiro - Bonagura    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                 
Function smgerinfo()
Local cDirAtu	:= SPACE(254)
Local nOpc		:= 0
 
	DEFINE MSDIALOG oDlg FROM 102,98  TO 355,584 TITLE STR0001 PIXEL  //"SmallERP"
	   DEFINE FONT oBold NAME "Arial" SIZE 0, -14 BOLD
	
	   @ 13 ,43  TO 15 ,270 LABEL '' OF oDlg PIXEL
	   @ 0, 0 BITMAP oBmp RESNAME "PROJETOAP" oF oDlg SIZE 40,140 NOBORDER WHEN .F. PIXEL
	   @ 5  ,47  SAY STR0002 FONT oBold Of oDlg PIXEL SIZE 184,9   //"Assistente de Exportação - Bonagura"
	   @ 22 ,47  SAY STR0003 Of oDlg PIXEL SIZE 182,40  //"Bem Vindo ao assistente de Exportação dos dados do SmallERP. Esta rotina permite que todos os dados da versao First sejam exportados para arquivo texto (TXT). Para prosseguir com a exportação informe o diretório onde os pacotes de exportação do First serão gravados."
	
	
	   @ 66 ,47  SAY STR0004 Of oDlg PIXEL SIZE 37 ,9   //"Diretorio"
	   @ 65 ,74  MSGET cDirAtu  OF oDlg PIXEL SIZE 95 ,9
	
		@ 64,168 BUTTON STR0005 SIZE 28 ,12   FONT oDlg:oFont ACTION  {|| cDirAtu := cGetFile("",;   //"Procurar"
		STR0006,0,"",.T.,GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_LOCALFLOPPY)  } OF oDlg PIXEL  //"Selecione o Arquivo"
	
	
		@113,140 BUTTON STR0007 SIZE 45 ,11  FONT oDlg:oFont ACTION (nOpc:=1,oDlg:End())  OF oDlg PIXEL    //"<< C&ancelar"
		@113,190 BUTTON STR0008 SIZE 45 ,11  FONT oDlg:oFont ACTION If(ChkDir(cDirAtu),(nOpc:=2,oDlg:End()),Nil)  OF oDlg PIXEL   //"&Continuar >>"
	    
	ACTIVATE MSDIALOG oDlg CENTERED
	
	If nOpc == 2
		Processa({||File1(cDirAtu + "File_" + ;
		AllTrim(If(Day(dDatabase) < 10, "0", "")) + ;
		AllTrim(Str(Day(dDatabase))) + ;		
		AllTrim(If(Month(dDatabase) < 10, "0", "")) + ;
		AllTrim(Str(Month(dDatabase))) + ;
		AllTrim(Str(Year(dDatabase),4,0)) + ".TXT")})	
	EndIf

Return .T.      

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ChkDir    ³ Autor ³ Thiago Cachello       ³ Data ³ 15.02.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tratamento de erro. Diretorio ou caminho inválido.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ChkDir(cDirAtu)

If Empty(cDirAtu)
	Help(2,"DIRERRO",STR0009,STR0010) //"Diretorio ou caminho inválido."###"Verifique o diretorio informado."
	Return .F.
EndIf
                                                                                                     
Return (.T.) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³File1     ³ Autor ³ Thiago Cachello       ³ Data ³ 15.02.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria Layout 1							     			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function File1(cName)
	Local nFileHandle := 0
	Local i           := 0
	Local nValPac     := 0
	Local lRet 		  := .T. 	
	Local aTempCab    := {}
	Local aTempItm    := {}
	Local aTempBx	  := {}		
	Local aImpostos1  := MaFisRelImp("MTR700",{"SF1","SD1"})		
	Local aImpostos2  := MaFisRelImp("MTR700",{"SF2","SD2"})
	Local aImpostos3  := MaFisRelImp("MTR700",{"SC5","SC6"})		
	Local aHeader1    := {;
		   		      {"STATUS",7},;
		   		      {"NUMERO",7},;
		   		      {"CNPJ",20},;
		   		      {"PARCELA",9},;
		   		      {"EMISSAO",12},;
		   	          {"VENCIMENTO",12},;
		   	          {"VALOR_TOTAL",15},;
		   	          {"VALOR_PARCELA",15},;
		   	          {"DESCONTO",15},;
		   	          {"VALOR_FRETE",15},;
		   	          {"VALOR_SEGURO",15},;
		   	          {"OUTRAS_DESP",15},;
		   	          {"FORNECEDOR",42},;
		   	          {"ENDERECO",50},;
		   	          {"FONE",22},;
		   	          {"FAX",22},;
		   	          {"BAIRRO",17},;
		   	          {"CIDADE",22},;
		   	          {"CEP",11},;
		   	          {"UF",4},;
		   	          {"UNIDADE",17},;
		   	          {"CFOP",8},;
		   	          {"GMF",4},;
		   	          {"PR",4},;
		   	          {"TIPO_ESP",14},;
		   	          {"TIPO_QTD",10},;
		   	          {"TIPO_MARCA",12},;
		   	          {"PESOBRUTO",15},;
		   	          {"PESOLIQUIDO",15},;
		   	          {"FRETE",7},;
		   	          {"CNPJ_TRA",20},;
		   	          {"FORNECEDOR_TRA",42},;
		   	          {"ENDERECO_TRA",50},;
		   	          {"FONE_TRA",22},;
		   	          {"FAX_TRA",22},;
		   	          {"BAIRRO_TRA",17},;
		   	          {"CIDADE_TRA",22},;
		   	          {"CEP_TRA",11},;
		   	          {"UF_TRA",8},;
		   	          {"OBS",202},;
		   	          {"CENTRO_CUSTO",22},;
		   	          {"IE",19}} 
	Local aHeader2    := {;  
		   		      {"STATUS",7},;	
		   		      {"TIPO",3},;
		   		      {"EMISSAO",12},;
		   		      {"DOCTO",8},;
		   		      {"SERIE",4},;
		   		      {"ESPECIENF",5},;
		   	          {"CFOP",7},;
		   	          {"ESTADO",4},;
		   	          {"CNPJ",20},;
		   	          {"PRO_CODIGO",22},;
		   	          {"PRO_DESCRICAO",52},;
		   	          {"PRO_CST",5},;
		   	          {"SEQUENCIA",5},;
		   	          {"CONTABIL",17},;
		   	          {"ALIQ_IPI",7},;
		   	          {"ISE_IPI",17},;
		   	          {"VLR_IPI",17},;
		   	          {"OUT_IPI",17},;
		   	          {"BASE_IPI",17},;
		   	          {"BASE_ICMS",17},;
		   	          {"ALIQ_ICMS",7},;
		   	          {"VLR_ICMS",17},;
		   	          {"ISE_ICMS",17},;
		   	          {"OUT_ICMS",17},;
		   	          {"BASE_ST",17},;
		   	          {"ALIQ_ST",7},;
		   	          {"VLR_ST",17},;
		   	          {"OBSERVACAO",102},;
		   	          {"ALIQ_ISS",7},;
		   	          {"VLR_ISS",17},;
		   	          {"CODIGO_SERVICO",17},;
		   	          {"CLASSIF_FISCAL",22},;
		   	          {"UNIDADE_PROD",7},;
		   	          {"QUANTIDADE",17},;
		   	          {"VLRUNITARIO",17},;
		   	          {"VLRTOTALPROD",17},;
		   	          {"VLRTOTALSERV",17},;
		   	          {"CUSTO_REAL",17},;
		   	          {"CUSTO_DOLAR",17},;
		   	          {"CENTRO_CUSTO",18}}
	Local aHeader3    := {;  
		   		      {"TIPO",8},;	
		   		      {"CNPJ",22},;
		   		      {"DOCTO",12},;
		   		      {"PARCELA",4},;
		   		      {"EMISSAO",12},;		   		      
		   		      {"VNCTO",12},;
		   	          {"QUITADO",18},;
		   	          {"DESCONTO",17},;
		   	          {"ACRESCIMO",17},;		   	          		   	            	          	   	          
		   	          {"DT.PAGTO",17},;
		   	          {"PARCIAL",3},;
		   	          {"CHEQUE",12},;
		   	          {"BANCO",7},;
		   	          {"AGENCIA",8},;		   	          		   	          
		   	          {"FLAG_R_P",1}}

        
nFileHandle := FCreate(cName) // abre o arquivo para gravacao	   	 
   	          
For i := 1 To Len(aHeader1)
	aAdd(aTempCab, Nil)
Next

For i := 1 To Len(aHeader2)
	aAdd(aTempItm, Nil)
Next

For i := 1 To Len(aHeader3)
	aAdd(aTempBx, Nil)
Next
        
MaFisSetLv(.T.) // executa a funcao de livros fiscais         
                                            

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Notas Fiscais de Entrada - Cabecalho				                                                          ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
SF1->(dbGoTop())
      
While !SF1->(Eof())
	
	If Empty(SF1->F1_DTEXP)	 // Exporta apenas os lancamentos sem data	                   
  	
  		For i := 1 To Len(aHeader1)
 			aTempCab[i] := Nil			
   		Next
   				   				   				   			   		
   		nValPac := 0	   		
		
		aTempCab[01] := "CADNF" 
		aTempCab[02] := SF1->F1_DOC
		aTempCab[05] := If(Day(SF1->F1_EMISSAO) < 10, "0", "") + AllTrim(Str(Day(SF1->F1_EMISSAO))) + "/" + ;
						If(Month(SF1->F1_EMISSAO) < 10, "0", "") + AllTrim(Str(Month(SF1->F1_EMISSAO))) + "/" +;
						AllTrim(Str(Year(SF1->F1_EMISSAO),4,0)) 			
		aTempCab[07] := AllTrim(StrTran(Transform(SF1->F1_VALBRUT,"@E 9999999999.99"),',','.'))
		aTempCab[09] := AllTrim(StrTran(Transform(SF1->F1_VALDESC,"@E 9999999999.99"),',','.'))
		aTempCab[10] := AllTrim(StrTran(Transform(SF1->F1_FRETE,"@E 9999999999.99"),',','.'))
		aTempCab[11] := ""			
		aTempCab[12] := AllTrim(StrTran(Transform(SF1->F1_DESPESA,"@E 9999999999.99"),',','.'))
		aTempCab[23] := "N"	
		aTempCab[24] := "P" 
		aTempCab[25] := SF1->F1_ESPVOL
		aTempCab[26] := SF1->F1_QTDVOL
		aTempCab[27] := SF1->F1_MARCA
		aTempCab[28] := AllTrim(StrTran(Transform(SF1->F1_PESBRUT,"@E 99999999.9999"),',','.'))
		aTempCab[29] := ""
		aTempCab[31] := ""
		aTempCab[32] := ""
		aTempCab[33] := ""
		aTempCab[34] := ""
		aTempCab[35] := ""
		aTempCab[36] := ""
		aTempCab[37] := ""
		aTempCab[38] := ""
		aTempCab[39] := ""
		aTempCab[40] := ""
		aTempCab[41] := ""	
		aTempCab[42] := ""
			                   
		// busca os dados do cliente ou fornecedor	
		SA1->(dbSetOrder(1))			
		If SA1->(dbSeek(SF1->F1_PESSOA)) 
			aTempCab[03] := StrTran(StrTran(StrTran(SA1->A1_CGC, '-', ''), '/', ''), '.', '')
			aTempCab[13] := SA1->A1_NOME
			aTempCab[14] := SA1->A1_END
			aTempCab[15] := SA1->A1_FONE
			aTempCab[16] := SA1->A1_CELULAR
			aTempCab[17] := SA1->A1_BAIRRO
			aTempCab[18] := SA1->A1_MUN
			aTempCab[19] := SA1->A1_CEP
			aTempCab[20] := SA1->A1_EST
			aTempCab[21] := SA1->A1_MUN	
		EndIf
			
		// Abre a funcao fiscal  
		MaFisIni( SF1->F1_PESSOA, "F", SF1->F1_TIPO, SA1->A1_TIPO,aImpostos1,,,"MTR700")
	
		// localiza o CFOP do primeiro item da nota para gravar no cabecalho
		SD1->(dbSetOrder(1))
		If SD1->(dbSeek(SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_PESSOA + SF1->F1_TIPO))
			aTempCab[22] := SD1->D1_CFOP
		EndIf
            
		// frete = 1-> CIF ou 2-> FOB
		If SF1->F1_FRETE == 0	
			aTempCab[30] := "2"
		Else
			aTempCab[30] := "1"			
		EndIf
		
		// caso existir duplicatas compoe a quantidade e valor(es) da(s) parcela(s)
		//  e muda o fleg de mov. financeiras para (S)            
		SE2->(dbSetOrder(2))
		SE2->(dbSeek(SF1->F1_PESSOA + SF1->F1_DOC))									
		
		While !SE2->(Eof()) .And. SE2->E2_PESSOA == SF1->F1_PESSOA;
		                    .And. SE2->E2_NUM    == SF1->F1_DOC			                    	
		
			If SE2->E2_SERIE  == SF1->F1_SERIE																		
		
				If AllTrim(SE2->E2_PARCELA) == ""
				   	aTempCab[04] := "01"				    	
				Else                                
				   	aTempCab[04] := SE2->E2_PARCELA				    				    
				EndIf															
		
			 	aTempCab[06] := If(Day(SE2->E2_VENCTO) < 10, "0", "") + AllTrim(Str(Day(SE2->E2_VENCTO))) + "/" + ;
								If(Month(SE2->E2_VENCTO) < 10, "0", "") + AllTrim(Str(Month(SE2->E2_VENCTO))) + "/" +;
								AllTrim(Str(Year(SE2->E2_VENCTO),4,0))							
				aTempCab[08] := AllTrim(StrTran(Transform(SE2->E2_VALOR,"@E 9999999999.99"),',','.'))
				aTempCab[23] := "S"					
				nValPac := nValPac + SE2->E2_VALOR											 
				GravaCab(aTempCab,aHeader1,nFileHandle) // Chama a funcao que grava os dados ( cabecalho ) no TXT
		
			EndIf					
		
			SE2->(dbSkip())
		EndDo
		     
		// indica que a TES do item nao gera titulo na SE2
		// altera a qtdade e o valor da parcela
		// volta o fleg de mov. financeiras para (N)         			
		SD1->(dbSetOrder(1))				
		If SD1->(dbSeek(SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_PESSOA + SF1->F1_TIPO))
		
			If SF4->(dbSeek(SD1->D1_TES)) .And. SF4->F4_DUPLIC == "2" 
				aTempCab[04] := "01"
		   		aTempCab[06] := ""
				aTempCab[08] := AllTrim(StrTran(Transform(SF1->F1_VALBRUT-nValPac,"@E 9999999999.99"),',','.')) 
				aTempCab[23] := "N"
				GravaCab(aTempCab,aHeader1,nFileHandle) // Chama a funcao que grava os dados ( cabecalho ) no TXT					
			EndIf
		
		EndIf

		// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		// ³ seleciona os itens da nota - detalhe do documento											   	  			  ³
		// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		SD1->(dbSetOrder(1))
		SD1->(dbSeek(SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_PESSOA + SF1->F1_TIPO))			
		
		cNumPed := ""
		nItem   := 0 
		
		While !SD1->(Eof()) .And. SD1->D1_PESSOA == SF1->F1_PESSOA;
	                    	.And. SD1->D1_DOC    == SF1->F1_DOC;
	                    	.And. SD1->D1_SERIE  == SF1->F1_SERIE;
	                    	.And. SD1->D1_TIPO   == SF1->F1_TIPO
              			  	       				       					       	
	   		// "EXCPED" - Gera linha de exclusao do pedido de compra (caso existir) referente a NF						    
			SC8->(dbSetOrder(1))			    
			If SC8->(dbSeek(SD1->D1_NUMPED + SD1->D1_ITEMPC)) .And. SC8->C8_QUJE >= SC8->C8_QUANT

				SC7->(dbSetOrder(1))
				If SC7->(dbSeek(SC8->C8_NUMPED)) .And. !Empty(SC7->C7_DTEXP) .And. cNumPed <> SC7->C7_NUMPED				
			   		cNumPed := SC7->C7_NUMPED
			   		
			   		aTempCab[01] := "EXCPED"
					aTempCab[02] := SC7->C7_NUMPED
		            
		            // busca os dados do cliente ou fornecedor            
					SA1->(dbSetOrder(1))						
					If SA1->(dbSeek(SC7->C7_PESSOA)) 
						aTempCab[03] := StrTran(StrTran(StrTran(SA1->A1_CGC, '-', ''), '/', ''), '.', '')	
					EndIf
					
					aTempCab[24] := "P"
					
					For i := 1 To Len(aTempCab)
		 				If !(i == 1 .Or. i == 2 .Or. i == 3 .Or. i == 24)	
		 					aTempCab[i] := ""
		 				EndIf
					Next
					
					GravaCab(aTempCab,aHeader1,nFileHandle) // Chama a funcao que grava os dados ( cabecalho ) no TXT								              			
		   			
		   			For i := 1 To Len(aHeader1)
		 				aTempCab[i] := Nil
		   			Next				   			
				EndIf    
			
			EndIf		   					       	
	       				       	
	       	nItem ++ 
	        
	        // Adiciona o item da nf a funcao fiscal
   				MaFisAdd( SD1->D1_CODPROD, SD1->D1_TES, SD1->D1_QUANT, SD1->D1_PRCUNI,  SD1->D1_VALDESC,,,,SD1->D1_FRETE,SD1->D1_DESPESA,0,0,SD1->D1_TOTAL,0,0,0)
	        	  	                    				                    				                    	
	  		For i := 1 To Len(aHeader2)
	 			aTempItm[i] := Nil			
	   		Next			 
                                                    
			aLivro := Nil
			aLivro := MaFisRet(nItem,"IT_LIVRO")
			 
			aTempItm[01] := "ITENF"					
			aTempItm[02] := "E"
			aTempItm[03] := If(Day(SD1->D1_EMISSAO) < 10, "0", "") + AllTrim(Str(Day(SD1->D1_EMISSAO))) + "/" + ;
							If(Month(SD1->D1_EMISSAO) < 10, "0", "") + AllTrim(Str(Month(SD1->D1_EMISSAO))) + "/" +;
							AllTrim(Str(Year(SD1->D1_EMISSAO),4,0))
			aTempItm[04] := SD1->D1_DOC
			aTempItm[05] := SD1->D1_SERIE
			aTempItm[06] := ""
			aTempItm[07] := SD1->D1_CFOP
			aTempItm[08] := ""									   
			aTempItm[10] := SD1->D1_CODPROD 
			aTempItm[13] := SD1->D1_ITEM										
			aTempItm[14] := AllTrim(StrTran(Transform(aLivro[3],"@E 9999999999.99"),',','.')) //SD1->D1_TOTAL - aLivro[3]
			aTempItm[15] := AllTrim(StrTran(Transform(SD1->D1_IPI,"@E 99.99"),',','.')) 
			aTempItm[16] := AllTrim(StrTran(Transform(aLivro[10],"@E 9999999999.99"),',','.'))                                     
			aTempItm[17] := AllTrim(StrTran(Transform(SD1->D1_VALIPI,"@E 9999999999.99"),',','.'))	 //SD1->D1_VALIPI - aLivro[9]
			aTempItm[18] := AllTrim(StrTran(Transform(aLivro[11],"@E 9999999999.99"),',','.'))													                   
			
			If SD1->D1_VALIPI <> 0 
				aTempItm[19] := AllTrim(StrTran(Transform(SD1->D1_BASEIPI,"@E 9999999999.99"),',','.')) //SD1->D1_BASEIPI - aLivro[8]
			Else
				aTempItm[19] := ""					
			EndIf
			
			If SD1->D1_VALICM <> 0 
				aTempItm[20] := AllTrim(StrTran(Transform(SD1->D1_BASEICM,"@E 9999999999.99"),',','.')) //SD1->D1_BASEICM - aLivro[4]
			Else
			 	aTempItm[20] := ""
			EndIf
			
			aTempItm[21] := AllTrim(StrTran(Transform(SD1->D1_PICM,"@E 99.99"),',','.')) //SD1->D1_PICM - aLivro[2]
			aTempItm[22] := AllTrim(StrTran(Transform(SD1->D1_VALICM,"@E 9999999999.99"),',','.')) //SD1->D1_VALICM - aLivro[5]
			aTempItm[23] := AllTrim(StrTran(Transform(aLivro[6],"@E 9999999999.99"),',','.'))
			aTempItm[24] := AllTrim(StrTran(Transform(aLivro[7],"@E 9999999999.99"),',','.'))
			aTempItm[25] := ""
			aTempItm[26] := ""
			aTempItm[27] := ""
			aTempItm[28] := ""
			aTempItm[29] := AllTrim(StrTran(Transform(SD1->D1_ALIQISS,"@E 99.99"),',','.'))
			aTempItm[30] := AllTrim(StrTran(Transform(SD1->D1_VALISS,"@E 9999999999.99"),',','.'))
			aTempItm[31] := ""
			aTempItm[33] := SD1->D1_CODUM
			aTempItm[34] := AllTrim(StrTran(Transform(SD1->D1_QUANT,"@E 99,999,999,999.99999"),',','.'))
			aTempItm[35] := AllTrim(StrTran(Transform(SD1->D1_PRCUNI,"@E 99,999,999,999.99999"),',','.'))
			aTempItm[36] := AllTrim(StrTran(Transform(SD1->D1_TOTAL,"@E 99,999,999,999.99"),',','.')) 
                
                If SD1->D1_VALISS <> 0
				aTempItm[37] := AllTrim(StrTran(Transform(SD1->D1_TOTAL,"@E 9999999999.99"),',','.')) 
                Else
				aTempItm[37] := ""
                EndIf
			
			aTempItm[38] := AllTrim(StrTran(Transform(SD1->D1_PRCUNI,"@E 9999999999.99"),',','.')) 
			aTempItm[39] := ""
			aTempItm[40] := ""
				                
			// busca os dados do cliente ou fornecedor					
			SA1->(dbSetOrder(1))				
			If SA1->(dbSeek(SD1->D1_PESSOA)) 
				aTempItm[09] := StrTran(StrTran(StrTran(SA1->A1_CGC, '-', ''), '/', ''), '.', '')
			EndIf		    
                                
            // busca os dados do produto 
			SB1->(dbSetOrder(1))				
			If SB1->(dbSeek(SD1->D1_CODPROD)) 
				aTempItm[11] := SB1->B1_DESCRI
				aTempItm[12] := SB1->B1_CODCST
				aTempItm[32] := SB1->B1_CLFISC
			EndIf															
			
			GravaCab(aTempItm,aHeader2,nFileHandle) // Chama a funcao que grava os dados ( detalhe ) no TXT         
        
			SD1->(dbSkip())
	    EndDo // fim da selecao dos itens da nota - detalhe do documento			
	    
	    MaFisEnd() // Finaliza a funcao fiscal
		 
		// Atualiza com a DataBase os Lancamentos exportados          
		RecLock("SF1",.F.)
		SF1->F1_DTEXP := dDataBase()
		MsUnlock()
			
	EndIf
	
	SF1->(dbSkip())
EndDo // fim da selecao do cabecalho da nota
            

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Notas Fiscais de Saida - Cabecalho															   	  			  ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
SF2->(dbGoTop())		

While !SF2->(Eof()) 

	If Empty(SF2->F2_DTEXP) // Exporta apenas os lancamentos sem data		

  		For i := 1 To Len(aHeader1)
 			aTempCab[i] := Nil
   		Next
   		
   		// "EXCPED" - Gera linha de exclusao do pedido de venda (caso existir) referente a NF
		SC5->(dbSetOrder(2))										
		If SC5->(dbSeek(SF2->F2_DOC+SF2->F2_SERIE)) .And. ; 
			SC5->C5_PESSOA == SF2->F2_PESSOA .And. ; 
			SC5->C5_TIPO == SF2->F2_TIPO .And. !Empty(SC5->C5_DTEXP)  
											   		
	   		aTempCab[01] := "EXCPED"
			aTempCab[02] := SC5->C5_NUM
        
            // busca os dados do cliente ou fornecedor            
			SA1->(dbSetOrder(1))						
			If SA1->(dbSeek(SC5->C5_PESSOA)) 
				aTempCab[03] := StrTran(StrTran(StrTran(SA1->A1_CGC, '-', ''), '/', ''), '.', '')	
			EndIf
		
			aTempCab[24] := "R"
			
			For i := 1 To Len(aTempCab)
 				If !(i == 1 .Or. i == 2 .Or. i == 3 .Or. i == 24)	
 					aTempCab[i] := ""
 				EndIf
			Next
			
			GravaCab(aTempCab,aHeader1,nFileHandle) // Chama a funcao que grava os dados ( cabecalho ) no TXT								              			
   		
   			For i := 1 To Len(aHeader1)
 				aTempCab[i] := Nil
   			Next
   		
   		EndIf
   		
   		nValPac := 0	   		
   		
		aTempCab[01] := "CADNF" 
		aTempCab[02] := SF2->F2_DOC
		aTempCab[05] := If(Day(SF2->F2_EMISSAO) < 10, "0", "") + AllTrim(Str(Day(SF2->F2_EMISSAO))) + "/" + ;
						If(Month(SF2->F2_EMISSAO) < 10, "0", "") + AllTrim(Str(Month(SF2->F2_EMISSAO))) + "/" +;
						AllTrim(Str(Year(SF2->F2_EMISSAO),4,0)) 			
		aTempCab[07] := AllTrim(StrTran(Transform(SF2->F2_VALBRUT,"@E 9999999999.99"),',','.')) 
		aTempCab[09] := AllTrim(StrTran(Transform(SF2->F2_VALDESC,"@E 9999999999.99"),',','.'))						
		aTempCab[10] := AllTrim(StrTran(Transform(SF2->F2_FRETE,"@E 9999999999.99"),',','.'))
		aTempCab[11] := ""			
		aTempCab[12] := AllTrim(StrTran(Transform(SF2->F2_DESPESA,"@E 9999999999.99"),',','.'))
		aTempCab[23] := "N"	
		aTempCab[24] := "R" 
		aTempCab[25] := SF2->F2_ESPVOL
		aTempCab[26] := SF2->F2_QTDVOL
		aTempCab[27] := SF2->F2_MARCA
		aTempCab[28] := AllTrim(StrTran(Transform(SF2->F2_PESBRUT,"@E 99999999.9999"),',','.'))
		aTempCab[29] := AllTrim(StrTran(Transform(SF2->F2_PESLIQ,"@E 99999999.9999"),',','.'))
                            
		// frete = 1-> CIF ou 2-> FOB
		If SF2->F2_FRETE == 0	
			aTempCab[30] := "2"
		Else
			aTempCab[30] := "1"			
		EndIf
		    
		// busca os dados da transportadora			
		If SA1->(dbSeek(SF2->F2_TRANSP)) 
			aTempCab[31] := StrTran(StrTran(StrTran(SA1->A1_CGC, '-', ''), '/', ''), '.', '')
			aTempCab[32] := SA1->A1_NOME
			aTempCab[33] := SA1->A1_END
			aTempCab[34] := SA1->A1_FONE
			aTempCab[35] := SA1->A1_CELULAR
			aTempCab[36] := SA1->A1_BAIRRO
			aTempCab[37] := SA1->A1_MUN
			aTempCab[38] := SA1->A1_CEP
			aTempCab[39] := SA1->A1_EST
		EndIf 
		
		aTempCab[40] := SF2->F2_MENNOTA
		aTempCab[41] := ""	
   		                                
  		// busca os dados do cliente ou fornecedor
		SA1->(dbSetOrder(1))						
		If SA1->(dbSeek(SF2->F2_PESSOA)) 
			aTempCab[03] := StrTran(StrTran(StrTran(SA1->A1_CGC, '-', ''), '/', ''), '.', '')
			aTempCab[13] := SA1->A1_NOME
			aTempCab[14] := SA1->A1_END
			aTempCab[15] := SA1->A1_FONE
			aTempCab[16] := SA1->A1_CELULAR
			aTempCab[17] := SA1->A1_BAIRRO
			aTempCab[18] := SA1->A1_MUN
			aTempCab[19] := SA1->A1_CEP
			aTempCab[20] := SA1->A1_EST
			aTempCab[21] := SA1->A1_MUN					
		EndIf
 
 			// Abre a funcao fiscal  
		MaFisIni( SF2->F2_PESSOA, "C", SF2->F2_TIPO, SA1->A1_TIPO,aImpostos2,,,"MTR700")           
 
		// localiza o CFOP do primeiro item da nota para gravar no cabecalho
		SD2->(dbSetOrder(1))
		If SD2->(dbSeek(SF2->F2_DOC + SF2->F2_SERIE + SF2->F2_PESSOA + SF2->F2_TIPO))
			aTempCab[22] := SD2->D2_CFOP
		EndIf				
		      
		// caso existir duplicatas compoe a quantidade e valor(es) da(s) parcela(s)
		//  e muda o fleg de mov. financeiras para (S)			
   			SE1->(dbSetOrder(2))
		SE1->(dbSeek(SF2->F2_PESSOA + SF2->F2_DOC))
				
		While !SE1->(Eof()) .And. SE1->E1_PESSOA == SF2->F2_PESSOA;
		                    .And. SE1->E1_NUM    == SF2->F2_DOC
		                    	
			If SE1->E1_SERIE  == SF2->F2_SERIE    		  
	   				
				If AllTrim(SE1->E1_PARCELA) == ""
				   	aTempCab[04] := "01"				    	
				Else                                
				   	aTempCab[04] := SE1->E1_PARCELA				    				    
				EndIf	   				
                           						
				aTempCab[06] := If(Day(SE1->E1_VENCTO) < 10, "0", "") + AllTrim(Str(Day(SE1->E1_VENCTO))) + "/" + ;
								If(Month(SE1->E1_VENCTO) < 10, "0", "") + AllTrim(Str(Month(SE1->E1_VENCTO))) + "/" +;
								AllTrim(Str(Year(SE1->E1_VENCTO),4,0))			
				aTempCab[08] := AllTrim(StrTran(Transform(SE1->E1_VALOR,"@E 9999999999.99"),',','.'))	
				aTempCab[23] := "S"
				
				nValPac := nValPac + SE1->E1_VALOR	   		
		                
				GravaCab(aTempCab,aHeader1,nFileHandle) // Chama a funcao que grava os dados ( cabecalho ) no TXT
			
			EndIf
			
			SE1->(dbSkip())
		EndDo
   		        
		// indica que a TES do item nao gera titulo na SE1
		// altera a qtdade e o valor da parcela
		// volta o fleg de mov. financeiras para (N)	   		   
		SD2->(dbSetOrder(1))
		If SD2->(dbSeek(SF2->F2_DOC + SF2->F2_SERIE + SF2->F2_PESSOA + SF2->F2_TIPO))
			
			If SF4->(dbSeek(SD2->D2_TES)) .And. SF4->F4_DUPLIC == "2" // indica que a TES do item nao gera titulo na SE1 
				aTempCab[04] := "01"
		   		aTempCab[06] := ""
				aTempCab[08] := AllTrim(StrTran(Transform(SF2->F2_VALBRUT-nValPac,"@E 9999999999.99"),',','.')) 
				aTempCab[23] := "N"
				GravaCab(aTempCab,aHeader1,nFileHandle) // Chama a funcao que grava os dados ( cabecalho ) no TXT					
			EndIf
			
		EndIf
   		
		// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		// ³ seleciona os itens da nota - detalhe do documento											   	  			  ³
		// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SD2->(dbSetOrder(1))
		SD2->(dbSeek(SF2->F2_DOC + SF2->F2_SERIE + SF2->F2_PESSOA + SF2->F2_TIPO))
		            
		nItem := 0			
		
		While !SD2->(Eof()) .And. SD2->D2_PESSOA == SF2->F2_PESSOA;
	                    	.And. SD2->D2_DOC    == SF2->F2_DOC;
	                    	.And. SD2->D2_SERIE  == SF2->F2_SERIE;
	                    	.And. SD2->D2_TIPO   == SF2->F2_TIPO			                    				                    	
	  		
	       	nItem ++ 
	        
	        // Adiciona o item da nf a funcao fiscal
   				MaFisAdd( SD2->D2_CODPROD, SD2->D2_TES, SD2->D2_QUANT, SD2->D2_PRCUNI,  SD2->D2_VALDESC,,,,SD2->D2_FRETE,SD2->D2_DESPESA,0,0,SD2->D2_TOTAL,0,0,0)
	        	                    				                    				                    	
	  		For i := 1 To Len(aHeader2)
	 			aTempItm[i] := Nil			
	   		Next			 
                                                    
			aLivro := Nil
			aLivro := MaFisRet(nItem,"IT_LIVRO")			 

			aTempItm[01] := "ITENF"					
			aTempItm[02] := "S"
			aTempItm[03] := If(Day(SD2->D2_EMISSAO) < 10, "0", "") + AllTrim(Str(Day(SD2->D2_EMISSAO))) + "/" + ;
							If(Month(SD2->D2_EMISSAO) < 10, "0", "") + AllTrim(Str(Month(SD2->D2_EMISSAO))) + "/" +;
							AllTrim(Str(Year(SD2->D2_EMISSAO),4,0))
			aTempItm[04] := SD2->D2_DOC
			aTempItm[05] := SD2->D2_SERIE
			aTempItm[06] := ""
			aTempItm[07] := SD2->D2_CFOP
			aTempItm[08] := ""									   
			aTempItm[10] := SD2->D2_CODPROD 
			aTempItm[13] := SD2->D2_ITEM										
			aTempItm[14] := AllTrim(StrTran(Transform(aLivro[3],"@E 9999999999.99"),',','.')) //SD2->D2_TOTAL - aLivro[3]
			aTempItm[15] := AllTrim(StrTran(Transform(SD2->D2_IPI,"@E 99.99"),',','.')) 
			aTempItm[16] := AllTrim(StrTran(Transform(aLivro[10],"@E 9999999999.99"),',','.'))                                     
			aTempItm[17] := AllTrim(StrTran(Transform(SD2->D2_VALIPI,"@E 9999999999.99"),',','.'))	 //SD2->D2_VALIPI - aLivro[9]
			aTempItm[18] := AllTrim(StrTran(Transform(aLivro[11],"@E 9999999999.99"),',','.'))													                   
			
			If SD2->D2_VALIPI <> 0 
				aTempItm[19] := AllTrim(StrTran(Transform(SD2->D2_BASEIPI,"@E 9999999999.99"),',','.')) //SD2->D2_BASEIPI - aLivro[8]
			Else
				aTempItm[19] := ""					
			EndIf
			
			If SD2->D2_VALICM <> 0 
				aTempItm[20] := AllTrim(StrTran(Transform(SD2->D2_BASEICM,"@E 9999999999.99"),',','.')) //SD2->D2_BASEICM - aLivro[4]
			Else
			 	aTempItm[20] := ""
			EndIf
			
			aTempItm[21] := AllTrim(StrTran(Transform(SD2->D2_PICM,"@E 99.99"),',','.')) //SD2->D2_PICM - aLivro[2]
			aTempItm[22] := AllTrim(StrTran(Transform(SD2->D2_VALICM,"@E 9999999999.99"),',','.')) //SD2->D2_VALICM - aLivro[5]
			aTempItm[23] := AllTrim(StrTran(Transform(aLivro[6],"@E 9999999999.99"),',','.'))
			aTempItm[24] := AllTrim(StrTran(Transform(aLivro[7],"@E 9999999999.99"),',','.'))
			aTempItm[25] := ""
			aTempItm[26] := ""
			aTempItm[27] := ""
			aTempItm[28] := ""
			aTempItm[29] := AllTrim(StrTran(Transform(SD2->D2_ALIQISS,"@E 99.99"),',','.'))
			aTempItm[30] := SD2->D2_VALISS
			aTempItm[31] := ""
			aTempItm[33] := SD2->D2_CODUM
			aTempItm[34] := AllTrim(StrTran(Transform(SD2->D2_QUANT,"@E 99,999,999,999.99999"),',','.'))
			aTempItm[35] := AllTrim(StrTran(Transform(SD2->D2_PRCUNI,"@E 99,999,999,999.99999"),',','.'))
			aTempItm[36] := AllTrim(StrTran(Transform(SD2->D2_TOTAL,"@E 99,999,999,999.99"),',','.')) 
                
                If SD2->D2_VALISS <> 0
				aTempItm[37] := AllTrim(StrTran(Transform(SD2->D2_TOTAL,"@E 9999999999.99"),',','.')) 
                Else
				aTempItm[37] := ""
                EndIf
			
			aTempItm[38] := AllTrim(StrTran(Transform(SD2->D2_PRCUNI,"@E 99,999,999,999.99999"),',','.')) 
			aTempItm[39] := ""
			aTempItm[40] := ""
				                
			// busca os dados do cliente ou fornecedor					
			SA1->(dbSetOrder(1))
			If SA1->(dbSeek(SD2->D2_PESSOA)) 
				aTempItm[09] := StrTran(StrTran(StrTran(SA1->A1_CGC, '-', ''), '/', ''), '.', '')
			EndIf		    
                                
            // busca os dados do produto	             
			SB1->(dbSetOrder(1))				
			If SB1->(dbSeek(SD2->D2_CODPROD)) 
				aTempItm[11] := SB1->B1_DESCRI
				aTempItm[12] := SB1->B1_CODCST
				aTempItm[32] := SB1->B1_CLFISC					
			EndIf															
						
			GravaCab(aTempItm,aHeader2,nFileHandle) // Chama a funcao que grava os dados ( detalhe ) no TXT             
        
			SD2->(dbSkip())
	    EndDo // fim da selecao dos itens da nota - detalhe do documento					
                      
		// Atualiza com a DataBase os Lancamentos exportados          
		Reclock("SF2",.F.)
		SF2->F2_DTEXP := dDataBase()
		MsUnLock()             
             
	    MaFisEnd() // Finaliza a funcao fiscal                 
        
        EndIf                               
	
	SF2->(dbSkip())
EndDo // fim da selecao do cabecalho da nota		
                                                                                                       
  
// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Pedido de Venda - Cabecalho																   	  			  ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
SC5->(dbSetOrder(1))
SC5->(dbGoTop())		

While !SC5->(Eof())
	
	// Exporta apenas os lancamentos sem data e e que nao gerou nota fiscal (previsao de vendas)	 
 	If Empty(SC5->C5_DTEXP) .And. Empty(SC5->C5_NUMNF)
  	
  		For i := 1 To Len(aHeader1)
 			aTempCab[i] := Nil			
   		Next
   		                                 
		aTempCab[01] := "CADPED" 
		aTempCab[02] := SC5->C5_NUM			
		aTempCab[04] := "01"				    	
		aTempCab[05] := If(Day(SC5->C5_EMISSAO) < 10, "0", "") + AllTrim(Str(Day(SC5->C5_EMISSAO))) + "/" + ;
						If(Month(SC5->C5_EMISSAO) < 10, "0", "") + AllTrim(Str(Month(SC5->C5_EMISSAO))) + "/" +;
						AllTrim(Str(Year(SC5->C5_EMISSAO),4,0))			
		aTempCab[07] := AllTrim(StrTran(Transform(SC5->C5_VALBRUT,"@E 9999999999.99"),',','.'))
		aTempCab[08] := AllTrim(StrTran(Transform(SC5->C5_VALBRUT,"@E 9999999999.99"),',','.'))
		aTempCab[09] := AllTrim(StrTran(Transform(SC5->C5_VALDESC,"@E 9999999999.99"),',','.'))
		aTempCab[10] := AllTrim(StrTran(Transform(SC5->C5_FRETE,"@E 9999999999.99"),',','.'))
		aTempCab[11] := ""			
		aTempCab[12] := AllTrim(StrTran(Transform(SC5->C5_DESPESA,"@E 9999999999.99"),',','.'))					
		aTempCab[24] := "R" 
		aTempCab[25] := SC5->C5_ESPVOL
		aTempCab[26] := SC5->C5_QTDVOL
		aTempCab[27] := SC5->C5_MARCA
		aTempCab[28] := AllTrim(StrTran(Transform(SC5->C5_PESBRUT,"@E 99999999.9999"),',','.'))
		aTempCab[29] := AllTrim(StrTran(Transform(SC5->C5_PESLIQ,"@E 99999999.9999"),',','.')) 
		
		// frete = 1-> CIF ou 2-> FOB			
		If SC5->C5_FRETE == 0	
			aTempCab[30] := "2"
		Else
			aTempCab[30] := "1"			
		EndIf
		
		// localiza o CFOP do primeiro item da nota para gravar no cabecalho
		SC6->(dbSetOrder(1))
		If SC6->(dbSeek(SC5->C5_NUM))
			aTempCab[22] := SC6->C6_CFOP
		EndIf
		
		// busca os dados da transportadora	
		If SA1->(dbSeek(SC5->C5_TRANSP)) 
			aTempCab[31] := StrTran(StrTran(StrTran(SA1->A1_CGC, '-', ''), '/', ''), '.', '')
			aTempCab[32] := SA1->A1_NOME
			aTempCab[33] := SA1->A1_END
			aTempCab[34] := SA1->A1_FONE
			aTempCab[35] := SA1->A1_CELULAR
			aTempCab[36] := SA1->A1_BAIRRO
			aTempCab[37] := SA1->A1_MUN
			aTempCab[38] := SA1->A1_CEP
			aTempCab[39] := SA1->A1_EST
		EndIf 
			
		aTempCab[40] := SC5->C5_MENNOTA
		aTempCab[41] := ""	
                                          
      // busca os dados do cliente ou fornecedor            
		SA1->(dbSetOrder(1))						
		If SA1->(dbSeek(SC5->C5_PESSOA)) 
			aTempCab[03] := StrTran(StrTran(StrTran(SA1->A1_CGC, '-', ''), '/', ''), '.', '')
			aTempCab[13] := SA1->A1_NOME
			aTempCab[14] := SA1->A1_END
			aTempCab[15] := SA1->A1_FONE
			aTempCab[16] := SA1->A1_CELULAR
			aTempCab[17] := SA1->A1_BAIRRO
			aTempCab[18] := SA1->A1_MUN
			aTempCab[19] := SA1->A1_CEP
			aTempCab[20] := SA1->A1_EST
			aTempCab[21] := SA1->A1_MUN				
		EndIf 
		
 			// Abre a funcao fiscal  
		MaFisIni( SC5->C5_PESSOA, "C", SC5->C5_TIPO, SA1->A1_TIPO,aImpostos3,,,"MTR700") 			
		
		SE1->(dbSetOrder(2))
		If SE1->(dbSeek(SC5->C5_PESSOA + SC5->C5_NUM))	 // Verifica a data de vencimento						
			aTempCab[06] := If(Day(SE1->E1_VENCTO) < 10, "0", "") + AllTrim(Str(Day(SE1->E1_VENCTO))) + "/" + ;
							If(Month(SE1->E1_VENCTO) < 10, "0", "") + AllTrim(Str(Month(SE1->E1_VENCTO))) + "/" +;
							AllTrim(Str(Year(SE1->E1_VENCTO),4,0))				
		Else
			aTempCab[06] := If(Day(SC5->C5_EMISSAO) < 10, "0", "") + AllTrim(Str(Day(SC5->C5_EMISSAO))) + "/" + ;
							If(Month(SC5->C5_EMISSAO) < 10, "0", "") + AllTrim(Str(Month(SC5->C5_EMISSAO))) + "/" +;
							AllTrim(Str(Year(SC5->C5_EMISSAO),4,0))							
		EndIf			
		
		If SC6->(dbSeek(SC5->C5_NUM)) // Verifica o item quanto a TES ( duplicata )							
			If SF4->(dbSeek(SC6->C6_TES)) .And. SF4->F4_DUPLIC == "1"  // Posiciona TES
	  			aTempCab[23] := "S"	
			Else
				aTempCab[23] := "N"					  					  			 							
			EndIf				
		Else
			aTempCab[23] := "N"	
		EndIf										
    			
		GravaCab(aTempCab,aHeader1,nFileHandle) // Chama a funcao que grava os dados ( cabecalho ) no TXT								              
                   
		// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		// ³ seleciona os itens do Pedido de Venda														   	  			  ³
		// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SC6->(dbSetOrder(1))
		SC6->(dbSeek(SC5->C5_NUM))
		            
		nItem := 0			
		
		While !SC6->(Eof()) .And. SC6->C6_NUM == SC5->C5_NUM
					                    				                    	
	       	nItem ++ 
	       	
	        // Adiciona o item da nf a funcao fiscal
   				MaFisAdd( SC6->C6_CODPROD, SC6->C6_TES, SC6->C6_QUANT, SC6->C6_PRCUNI,  SC6->C6_VALDESC,,,,SC6->C6_FRETE,SC6->C6_DESPESA,0,0,SC6->C6_TOTAL,0,0,0)
	        	                    				                    				                    	
	  		For i := 1 To Len(aHeader2)
	 			aTempItm[i] := Nil			
	   		Next			 
                                                    
			aLivro := Nil
			aLivro := MaFisRet(nItem,"IT_LIVRO")			 
			 
			aTempItm[01] := "ITENF"					
			aTempItm[02] := "S"
			aTempItm[03] := If(Day(SC5->C5_EMISSAO) < 10, "0", "") + AllTrim(Str(Day(SC5->C5_EMISSAO))) + "/" + ;
							If(Month(SC5->C5_EMISSAO) < 10, "0", "") + AllTrim(Str(Month(SC5->C5_EMISSAO))) + "/" +;
							AllTrim(Str(Year(SC5->C5_EMISSAO),4,0))
			aTempItm[04] := SC6->C6_NUM
			aTempItm[05] := ""
			aTempItm[06] := ""
			aTempItm[07] := SC6->C6_CFOP
			aTempItm[08] := ""									   
			aTempItm[10] := SC6->C6_CODPROD 
			aTempItm[13] := SC6->C6_ITEM										
			aTempItm[14] := AllTrim(StrTran(Transform(aLivro[3],"@E 9999999999.99"),',','.')) //SC6->C6_TOTAL
			aTempItm[15] := AllTrim(StrTran(Transform(SC6->C6_IPI,"@E 99.99"),',','.')) 
			aTempItm[16] := AllTrim(StrTran(Transform(aLivro[10],"@E 9999999999.99"),',','.'))                                     
			aTempItm[17] := AllTrim(StrTran(Transform(SC6->C6_VALIPI,"@E 9999999999.99"),',','.'))	 //SC6->C6_VALIPI - aLivro[9]
			aTempItm[18] := AllTrim(StrTran(Transform(aLivro[11],"@E 9999999999.99"),',','.'))													                   
			
			If SC6->C6_VALIPI <> 0 
				aTempItm[19] := AllTrim(StrTran(Transform(SC6->C6_BASEIPI,"@E 9999999999.99"),',','.')) //SC6->C6_BASEIPI - aLivro[8]
			Else
				aTempItm[19] := ""					
			EndIf
			
			If SC6->C6_VALICM <> 0 
				aTempItm[20] := AllTrim(StrTran(Transform(SC6->C6_BASEICM,"@E 9999999999.99"),',','.')) //SC6->C6_BASEICM - aLivro[4]
			Else
			 	aTempItm[20] := ""
			EndIf
			
			aTempItm[21] := AllTrim(StrTran(Transform(SC6->C6_PICM,"@E 99.99"),',','.')) //SC6->C6_PICM - aLivro[2]
			aTempItm[22] := AllTrim(StrTran(Transform(SC6->C6_VALICM,"@E 9999999999.99"),',','.')) //SC6->C6_VALICM - aLivro[5]
			aTempItm[23] := AllTrim(StrTran(Transform(aLivro[6],"@E 9999999999.99"),',','.'))
			aTempItm[24] := AllTrim(StrTran(Transform(aLivro[7],"@E 9999999999.99"),',','.'))
			aTempItm[25] := ""
			aTempItm[26] := ""
			aTempItm[27] := ""
			aTempItm[28] := ""
			aTempItm[29] := AllTrim(StrTran(Transform(SC6->C6_ALIQISS,"@E 99.99"),',','.'))
			aTempItm[30] := AllTrim(StrTran(Transform(SC6->C6_VALISS,"@E 9999999999.99"),',','.'))
			aTempItm[31] := ""
			aTempItm[33] := SC6->C6_CODUM
			aTempItm[34] := AllTrim(StrTran(Transform(SC6->C6_QUANT,"@E 99,999,999,999.99999"),',','.'))
			aTempItm[35] := AllTrim(StrTran(Transform(SC6->C6_PRCUNI,"@E 99,999,999,999.99999"),',','.'))
			aTempItm[36] := AllTrim(StrTran(Transform(SC6->C6_TOTAL,"@E 99,999,999,999.99"),',','.')) 
                
                If SC6->C6_VALISS <> 0
				aTempItm[37] := AllTrim(StrTran(Transform(SC6->C6_TOTAL,"@E 9999999999.99"),',','.')) 
                Else
				aTempItm[37] := ""
                EndIf				
			
			aTempItm[38] := AllTrim(StrTran(Transform(SC6->C6_PRCUNI,"@E 99,999,999,999.99999"),',','.')) 
			aTempItm[39] := ""
			aTempItm[40] := ""
				    			
			// busca os dados do cliente ou fornecedor					    														
			SA1->(dbSetOrder(1))
			If SA1->(dbSeek(SC5->C5_PESSOA)) 
				aTempItm[09] := StrTran(StrTran(StrTran(SA1->A1_CGC, '-', ''), '/', ''), '.', '')
			EndIf		    
                                
            // busca os dados do produto	             
			SB1->(dbSetOrder(1))				
			If SB1->(dbSeek(SC6->C6_CODPROD)) 
				aTempItm[11] := SB1->B1_DESCRI
				aTempItm[12] := SB1->B1_CODCST
				aTempItm[32] := SB1->B1_CLFISC					
			EndIf															

			GravaCab(aTempItm,aHeader2,nFileHandle) // Chama a funcao que grava os dados ( detalhe ) no TXT             
        
			SC6->(dbSkip())
	    EndDo // fim da selecao dos itens do Pedido de Venda - detalhe do documento					
 		    
	    MaFisEnd() // Finaliza a funcao fiscal 		
 		    
		// Atualiza com a DataBase os Lancamentos exportados          
		Reclock("SC5",.F.)
		SC5->C5_DTEXP := dDataBase()
		MsUnLock()
		 		
	EndIf
	
	SC5->(dbSkip())
EndDo // fim da selecao do cabecalho Pedido de Venda

       
// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Pedido de Compra - Cabecalho																   	  			  ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		 		
SC7->(dbSetOrder(1)) 	
SC7->(dbGoTop())  				

While !SC7->(Eof())				
			
	If SC7->C7_STATUS == "1" .Or. SC7->C7_STATUS == "2" // Exporta apenas os lancamentos Pendente ou Parcialmente Atendido		  		
  	
  		For i := 1 To Len(aHeader1)
 			aTempCab[i] := Nil			
   		Next
   					                                    
		aTempCab[01] := "CADPED" 
		aTempCab[02] := SC7->C7_NUMPED			
		aTempCab[04] := "01"				    	
		aTempCab[05] := If(Day(SC7->C7_EMISSAO) < 10, "0", "") + AllTrim(Str(Day(SC7->C7_EMISSAO))) + "/" + ;
						If(Month(SC7->C7_EMISSAO) < 10, "0", "") + AllTrim(Str(Month(SC7->C7_EMISSAO))) + "/" +;
						AllTrim(Str(Year(SC7->C7_EMISSAO),4,0))		   
		aTempCab[09] := ""
		aTempCab[10] := ""
		aTempCab[11] := ""			
		aTempCab[12] := ""					
		aTempCab[24] := "P" 
		aTempCab[25] := ""
		aTempCab[26] := ""
		aTempCab[27] := ""
		aTempCab[28] := ""
		aTempCab[29] := ""
		aTempCab[30] := "" 
		aTempCab[31] := ""
		aTempCab[32] := ""
		aTempCab[33] := ""
		aTempCab[34] := ""
		aTempCab[35] := ""
		aTempCab[36] := ""
		aTempCab[37] := ""
		aTempCab[38] := ""
		aTempCab[39] := ""				
		aTempCab[40] := ""
		aTempCab[41] := ""	
		aTempCab[42] := ""
                        
		If SC8->(dbSeek(SC7->C7_NUMPED)) .And. SC8->C8_QUJE < SC8->C8_QUANT // Verifica o CFOP
			If SB1->(dbSeek(SC8->C8_CODPROD)) .And. !Empty(SB1->B1_TE) // Posiciona Produto 
				If SF4->(dbSeek(SB1->B1_TE)) // Posiciona TES
					aTempCab[22] := SF4->F4_CF
				Else
			   		aTempCab[22] := ""				  			
				EndIf
			Else
				aTempCab[22] := ""
			EndIf
		EndIf
            	            
            // soma o valor total do pedido
		nSC8_Total := 0
		
		SC8->(dbSetOrder(1))
		SC8->(dbSeek(SC7->C7_NUMPED))
		
		While !SC8->(Eof()) .And. SC8->C8_NUMPED == SC7->C7_NUMPED
			
			If SC8->C8_QUJE < SC8->C8_QUANT
		   //	nSC8_Total := nSC8_Total + SC8->C8_TOTAL
		   		nSC8_Total := nSC8_Total + (SC8->C8_QUANT-SC8->C8_QUJE)*SC8->C8_PRCUNI
			EndIf

			SC8->(dbSkip())
	    EndDo
	    
	    aTempCab[07] := AllTrim(StrTran(Transform(nSC8_Total,"@E 9999999999.99"),',','.'))
		aTempCab[08] := AllTrim(StrTran(Transform(nSC8_Total,"@E 9999999999.99"),',','.'))		    

		// busca os dados do cliente ou fornecedor
		SA1->(dbSetOrder(1))						                                              
		If SA1->(dbSeek(SC7->C7_PESSOA)) 
			aTempCab[03] := StrTran(StrTran(StrTran(SA1->A1_CGC, '-', ''), '/', ''), '.', '')
			aTempCab[13] := SA1->A1_NOME
			aTempCab[14] := SA1->A1_END
			aTempCab[15] := SA1->A1_FONE
			aTempCab[16] := SA1->A1_CELULAR
			aTempCab[17] := SA1->A1_BAIRRO
			aTempCab[18] := SA1->A1_MUN
			aTempCab[19] := SA1->A1_CEP
			aTempCab[20] := SA1->A1_EST 
			aTempCab[21] := SA1->A1_MUN				
		EndIf
    	    
		SE2->(dbSetOrder(2))
		If SE2->(dbSeek(SC7->C7_PESSOA + SC7->C7_NUMPED)) // Verifica a data de vencimento						
			aTempCab[06] := If(Day(SE2->E2_VENCTO) < 10, "0", "") + AllTrim(Str(Day(SE2->E2_VENCTO))) + "/" + ;
							If(Month(SE2->E2_VENCTO) < 10, "0", "") + AllTrim(Str(Month(SE2->E2_VENCTO))) + "/" +;
							AllTrim(Str(Year(SE2->E2_VENCTO),4,0))				
		Else
			aTempCab[06] := If(Day(SC7->C7_EMISSAO) < 10, "0", "") + AllTrim(Str(Day(SC7->C7_EMISSAO))) + "/" + ;
							If(Month(SC7->C7_EMISSAO) < 10, "0", "") + AllTrim(Str(Month(SC7->C7_EMISSAO))) + "/" +;
							AllTrim(Str(Year(SC7->C7_EMISSAO),4,0))							
		EndIf	    	
		
		If SC8->(dbSeek(SC7->C7_NUMPED)) .And. SC8->C8_QUJE < SC8->C8_QUANT // Verifica o item quanto a TES ( duplicata )							
			If SB1->(dbSeek(SC8->C8_CODPROD)) .And. !Empty(SB1->B1_TE) // Posiciona Produto 
				If SF4->(dbSeek(SB1->B1_TE)) .And. SF4->F4_DUPLIC == "1" // Posiciona TES
			 		aTempCab[23] := "S"
				Else
					aTempCab[23] := "N"					  			
				EndIf
			Else
				aTempCab[23] := "N"	
			EndIf					
		EndIf	    	

		GravaCab(aTempCab,aHeader1,nFileHandle)	// Chama a funcao que grava os dados ( cabecalho ) no TXT							              
    				               
		// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		// ³ seleciona os itens do Pedido de Compra														   	  			  ³
		// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SC8->(dbSetOrder(1))
		SC8->(dbSeek(SC7->C7_NUMPED))
		
		While !SC8->(Eof()) .And. SC8->C8_NUMPED == SC7->C7_NUMPED

			If SC8->C8_QUJE < SC8->C8_QUANT 

		  		For i := 1 To Len(aHeader2)
		 			aTempItm[i] := Nil			
		   		Next			 
				 
				aTempItm[01] := "ITENF"					
				aTempItm[02] := "E"
				aTempItm[03] := If(Day(SC7->C7_EMISSAO) < 10, "0", "") + AllTrim(Str(Day(SC7->C7_EMISSAO))) + "/" + ;
								If(Month(SC7->C7_EMISSAO) < 10, "0", "") + AllTrim(Str(Month(SC7->C7_EMISSAO))) + "/" +;
								AllTrim(Str(Year(SC7->C7_EMISSAO),4,0))
				aTempItm[04] := SC8->C8_NUMPED
				aTempItm[05] := ""
				aTempItm[06] := ""
				aTempItm[08] := ""									   
				aTempItm[10] := SC8->C8_CODPROD 
				aTempItm[13] := SC8->C8_ITEM										
				aTempItm[14] := AllTrim(StrTran(Transform((SC8->C8_QUANT-SC8->C8_QUJE)*SC8->C8_PRCUNI,"@E 99,999,999,999.99999"),',','.')) 
				aTempItm[15] := ""
				aTempItm[16] := ""  
				aTempItm[17] := ""
				aTempItm[18] := ""													
				aTempItm[19] := ""
				aTempItm[20] := ""
				aTempItm[21] := ""
				aTempItm[22] := ""
				aTempItm[23] := ""
				aTempItm[24] := ""
				aTempItm[25] := ""
				aTempItm[26] := ""
				aTempItm[27] := ""
				aTempItm[28] := ""
				aTempItm[29] := ""
				aTempItm[30] := ""
				aTempItm[31] := ""
				aTempItm[33] := SC8->C8_CODUM
				aTempItm[34] := AllTrim(StrTran(Transform(SC8->C8_QUANT-SC8->C8_QUJE,"@E 99,999,999,999.99999"),',','.'))  
				aTempItm[35] := AllTrim(StrTran(Transform(SC8->C8_PRCUNI,"@E 99,999,999,999.99999"),',','.'))  
				aTempItm[36] := AllTrim(StrTran(Transform((SC8->C8_QUANT-SC8->C8_QUJE)*SC8->C8_PRCUNI,"@E 99,999,999,999.99999"),',','.'))  
				aTempItm[37] := AllTrim(StrTran(Transform((SC8->C8_QUANT-SC8->C8_QUJE)*SC8->C8_PRCUNI,"@E 99,999,999,999.99999"),',','.'))  
				aTempItm[38] := AllTrim(StrTran(Transform(SC8->C8_PRCUNI,"@E 99,999,999,999.99999"),',','.'))  
				aTempItm[39] := ""
				aTempItm[40] := ""
					                
				// busca os dados do cliente ou fornecedor	
				SA1->(dbSetOrder(1))				
				If SA1->(dbSeek(SC8->C8_PESSOA)) 
					aTempItm[09] := StrTran(StrTran(StrTran(SA1->A1_CGC, '-', ''), '/', ''), '.', '')
				EndIf		    
	                                
	            // busca os dados do produto	             
				SB1->(dbSetOrder(1))				
				If SB1->(dbSeek(SC8->C8_CODPROD)) 
					aTempItm[11] := SB1->B1_DESCRI
					aTempItm[12] := SB1->B1_CODCST
					aTempItm[32] := SB1->B1_CLFISC					
				EndIf															
				
				// Verifica o CFOP
				If SB1->(dbSeek(SC8->C8_CODPROD)) .And. !Empty(SB1->B1_TE) // Posiciona Produto 
					If SF4->(dbSeek(SB1->B1_TE)) // Posiciona TES
						aTempItm[07] := SF4->F4_CF
					Else
				   		aTempItm[07] := ""				  			
					EndIf
				Else
					aTempItm[07] := ""
				EndIf				 				
							
				GravaCab(aTempItm,aHeader2,nFileHandle) // Chama a funcao que grava os dados ( detalhe ) no TXT            					
			
			EndIf
	                    				                   		        
			SC8->(dbSkip())
	    EndDo // fim da selecao dos itens do Pedido de Compra - detalhe do documento					
 		            
		// Atualiza com a DataBase os Lancamentos exportados          
		Reclock("SC7",.F.)
		SC7->C7_DTEXP := dDataBase()
		MsUnLock()				 		
 		
 		EndIf   
 		
	SC7->(dbSkip())
EndDo // fim da selecao do cabecalho Pedido de Compra				      


// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Titulos a pagar sem documento de entrada				                                                      ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
SE2->(dbGoTop())
      
While !SE2->(Eof())

	If Empty(SE2->E2_DTEXP)	 // Exporta apenas os lancamentos sem data

		lRet := .T.
	
	    // verifica se existe NF de entrada
		SF1->(dbSetOrder(2))
		SF1->(dbSeek(SE2->E2_PESSOA + SE2->E2_NUM + SE2->E2_SERIE))									
		
		While !SF1->(Eof())	.And. SE2->E2_PESSOA == SF1->F1_PESSOA;
							.And. SE2->E2_NUM    == SF1->F1_DOC;
							.And. SE2->E2_SERIE  == SF1->F1_SERIE			                    	
		
			If SE2->E2_TIPO == "1" //NF. de entrada
				lRet := .F.								
			EndIf

			SF1->(dbSkip())
		EndDo
		
		If lRet
				 																					
	  		For i := 1 To Len(aHeader1)
	 			aTempCab[i] := Nil			
	   		Next
	   		
			For i := 1 To Len(aTempCab)
 				aTempCab[i] := ""
			Next		   				   		
	   		
			aTempCab[01] := "CADFAT"
			aTempCab[02] := SE2->E2_NUM
			aTempCab[04] := SE2->E2_PARCELA
			aTempCab[05] := If(Day(SE2->E2_EMISSAO) < 10, "0", "") + AllTrim(Str(Day(SE2->E2_EMISSAO))) + "/" + ;
							If(Month(SE2->E2_EMISSAO) < 10, "0", "") + AllTrim(Str(Month(SE2->E2_EMISSAO))) + "/" +;
							AllTrim(Str(Year(SE2->E2_EMISSAO),4,0)) 			
		 	aTempCab[06] := If(Day(SE2->E2_VENCTO) < 10, "0", "") + AllTrim(Str(Day(SE2->E2_VENCTO))) + "/" + ;
							If(Month(SE2->E2_VENCTO) < 10, "0", "") + AllTrim(Str(Month(SE2->E2_VENCTO))) + "/" +;
							AllTrim(Str(Year(SE2->E2_VENCTO),4,0))							      								
			aTempCab[07] := AllTrim(StrTran(Transform(SE2->E2_VALOR,"@E 9999999999.99"),',','.'))
			aTempCab[23] := "S"	
			aTempCab[24] := "P" 				
 				aTempCab[40] := SE2->E2_DESCRI				

			// busca os dados do cliente ou fornecedor	
			SA1->(dbSetOrder(1))			
			If SA1->(dbSeek(SE2->E2_PESSOA)) 
				aTempCab[03] := StrTran(StrTran(StrTran(SA1->A1_CGC, '-', ''), '/', ''), '.', '')
				aTempCab[13] := SA1->A1_NOME
				aTempCab[14] := SA1->A1_END
				aTempCab[15] := SA1->A1_FONE
				aTempCab[16] := SA1->A1_CELULAR
				aTempCab[17] := SA1->A1_BAIRRO
				aTempCab[18] := SA1->A1_MUN
				aTempCab[19] := SA1->A1_CEP
				aTempCab[20] := SA1->A1_EST
				aTempCab[21] := SA1->A1_MUN	
			EndIf
                                                       
                // Chama a funcao que grava os dados ( cabecalho ) no TXT
			GravaCab(aTempCab,aHeader1,nFileHandle)

			// Atualiza com a DataBase os Lancamentos exportados          
			RecLock("SE2",.F.)
			SE2->E2_DTEXP := dDataBase()
			MsUnlock()
		
		EndIf
				
	EndIf

	SE2->(dbSkip())
EndDo // fim da selecao do cabecalho do titulo


// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Titulos a pagar sem documento de saida				                                                          ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
SE1->(dbGoTop())
      
While !SE1->(Eof())

	If Empty(SE1->E1_DTEXP)	 // Exporta apenas os lancamentos sem data

		lRet := .T.
	
	    // verifica se existe NF de saida
		SF2->(dbSetOrder(2))
		SF2->(dbSeek(SE1->E1_PESSOA + SE1->E1_NUM + SE1->E1_SERIE))									
		
		While !SF2->(Eof())	.And. SE1->E1_PESSOA == SF2->F2_PESSOA;
							.And. SE1->E1_NUM    == SF2->F2_DOC;
							.And. SE1->E1_SERIE  == SF2->F2_SERIE			                    	
		
			If SE1->E1_TIPO == "2" //NF. de saida
				lRet := .F.								
			EndIf

			SF2->(dbSkip())
		EndDo
		
		If lRet
				 																					
	  		For i := 1 To Len(aHeader1)
	 			aTempCab[i] := Nil			
	   		Next
	   		
			For i := 1 To Len(aTempCab)
 				aTempCab[i] := ""
			Next		   				   		
	   		
			aTempCab[01] := "CADFAT"
			aTempCab[02] := SE1->E1_NUM
			aTempCab[04] := SE1->E1_PARCELA
			aTempCab[05] := If(Day(SE1->E1_EMISSAO) < 10, "0", "") + AllTrim(Str(Day(SE1->E1_EMISSAO))) + "/" + ;
							If(Month(SE1->E1_EMISSAO) < 10, "0", "") + AllTrim(Str(Month(SE1->E1_EMISSAO))) + "/" +;
							AllTrim(Str(Year(SE1->E1_EMISSAO),4,0)) 			
		 	aTempCab[06] := If(Day(SE1->E1_VENCTO) < 10, "0", "") + AllTrim(Str(Day(SE1->E1_VENCTO))) + "/" + ;
							If(Month(SE1->E1_VENCTO) < 10, "0", "") + AllTrim(Str(Month(SE1->E1_VENCTO))) + "/" +;
							AllTrim(Str(Year(SE1->E1_VENCTO),4,0))							      								
			aTempCab[07] := AllTrim(StrTran(Transform(SE1->E1_VALOR,"@E 9999999999.99"),',','.'))
			aTempCab[23] := "S"	
			aTempCab[24] := "R" 				
 				aTempCab[40] := SE1->E1_DESCRI				

			// busca os dados do cliente ou fornecedor	
			SA1->(dbSetOrder(1))			
			If SA1->(dbSeek(SE1->E1_PESSOA)) 
				aTempCab[03] := StrTran(StrTran(StrTran(SA1->A1_CGC, '-', ''), '/', ''), '.', '')
				aTempCab[13] := SA1->A1_NOME
				aTempCab[14] := SA1->A1_END
				aTempCab[15] := SA1->A1_FONE
				aTempCab[16] := SA1->A1_CELULAR
				aTempCab[17] := SA1->A1_BAIRRO
				aTempCab[18] := SA1->A1_MUN
				aTempCab[19] := SA1->A1_CEP
				aTempCab[20] := SA1->A1_EST
				aTempCab[21] := SA1->A1_MUN	
			EndIf
                                                       
                // Chama a funcao que grava os dados ( cabecalho ) no TXT
			GravaCab(aTempCab,aHeader1,nFileHandle)

			// Atualiza com a DataBase os Lancamentos exportados          
			RecLock("SE1",.F.)
			SE1->E1_DTEXP := dDataBase()
			MsUnlock()
		
		EndIf
				
	EndIf

	SE1->(dbSkip())
EndDo // fim da selecao do cabecalho do titulo


// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Baixa dos titulos a pagar
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
SE5->(dbGoTop())
      
While !SE5->(Eof())
     
	If Empty(SE5->E5_DTEXP)
	
		SE2->(dbSetOrder(1))
		SE2->(dbSeek(SE5->E5_NUM + SE5->E5_PARCELA + SE5->E5_TIPO + SE5->E5_PESSOA))									
		
		While !SE2->(Eof())	.And. SE2->E2_NUM		== SE5->E5_NUM;
							.And. SE2->E2_PARCELA	== SE5->E5_PARCELA;
							.And. SE2->E2_TIPO		== SE5->E5_TIPO;
							.And. SE2->E2_PESSOA	== SE5->E5_PESSOA		                    	
		
			If SE2->E2_SERIE == SE5->E5_SERIE .And. SE5->E5_RECPAG == "P"

		  		For i := 1 To Len(aHeader3)
		 			aTempBx[i] := Nil			
		   		Next
		   		
				aTempBx[01] := "BAIXA"
				SA1->(dbSetOrder(1))			
				If SA1->(dbSeek(SE2->E2_PESSOA)) 
					aTempBx[02] := StrTran(StrTran(StrTran(SA1->A1_CGC, '-', ''), '/', ''), '.', '')	
				EndIf
				aTempBx[03] := SE2->E2_NUM
				aTempBx[04] := SE2->E2_PARCELA
				aTempBx[05] := If(Day(SE2->E2_EMISSAO) < 10, "0", "") + AllTrim(Str(Day(SE2->E2_EMISSAO))) + "/" + ;
								If(Month(SE2->E2_EMISSAO) < 10, "0", "") + AllTrim(Str(Month(SE2->E2_EMISSAO))) + "/" +;
								AllTrim(Str(Year(SE2->E2_EMISSAO),4,0)) 			
			 	aTempBx[06] := If(Day(SE2->E2_VENCTO) < 10, "0", "") + AllTrim(Str(Day(SE2->E2_VENCTO))) + "/" + ;
								If(Month(SE2->E2_VENCTO) < 10, "0", "") + AllTrim(Str(Month(SE2->E2_VENCTO))) + "/" +;
								AllTrim(Str(Year(SE2->E2_VENCTO),4,0))							      									
				aTempBx[07] := AllTrim(StrTran(Transform(SE5->E5_VALPAG,"@E 9999999999.99"),',','.'))
				aTempBx[08] := AllTrim(StrTran(Transform(SE5->E5_DESC,"@E 9999999999.99"),',','.'))
				aTempBx[09] := AllTrim(StrTran(Transform(SE5->E5_JUROS+SE5->E5_MULTA,"@E 9999999999.99"),',','.'))	
			 	aTempBx[10] := If(Day(SE5->E5_DATA) < 10, "0", "") + AllTrim(Str(Day(SE5->E5_DATA))) + "/" + ;
								If(Month(SE5->E5_DATA) < 10, "0", "") + AllTrim(Str(Month(SE5->E5_DATA))) + "/" +;
								AllTrim(Str(Year(SE5->E5_DATA),4,0))							      									
				If SE2->E2_STATUS == "1" 
					aTempBx[11] := "N"
				Else
					aTempBx[11] := "S"					             
                EndIf
				aTempBx[12] := SE5->E5_NUMCHEQ
				aTempBx[13] := SE5->E5_BANCO
				aTempBx[14] := SE5->E5_AGENCIA
				aTempBx[15] := "P" 				

				GravaCab(aTempBx,aHeader3,nFileHandle)
	
				RecLock("SE5",.F.)
				SE5->E5_DTEXP := dDataBase()
				MsUnlock()
										
			EndIf

			SE2->(dbSkip())
		EndDo
    
	EndIf

	SE5->(dbSkip())
EndDo						


// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Baixa dos titulos a receber
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
SE5->(dbGoTop())
      
While !SE5->(Eof()) 
     
	If Empty(SE5->E5_DTEXP)
	
		SE1->(dbSetOrder(1))
		SE1->(dbSeek(SE5->E5_NUM + SE5->E5_PARCELA + SE5->E5_TIPO + SE5->E5_PESSOA))									
		
		While !SE1->(Eof())	.And. SE1->E1_NUM		== SE5->E5_NUM;
							.And. SE1->E1_PARCELA	== SE5->E5_PARCELA;
							.And. SE1->E1_TIPO		== SE5->E5_TIPO;
							.And. SE1->E1_PESSOA	== SE5->E5_PESSOA		                    	
		
			If SE1->E1_SERIE == SE5->E5_SERIE .And. SE5->E5_RECPAG == "R"

		  		For i := 1 To Len(aHeader3)
		 			aTempBx[i] := Nil			
		   		Next

				For i := 1 To Len(aTempBx)
	 				aTempBx[i] := ""
				Next		   				   		
			   		
				aTempBx[01] := "BAIXA"
				SA1->(dbSetOrder(1))			
				If SA1->(dbSeek(SE1->E1_PESSOA)) 
					aTempBx[02] := StrTran(StrTran(StrTran(SA1->A1_CGC, '-', ''), '/', ''), '.', '')	
				EndIf
				aTempBx[03] := SE1->E1_NUM
				aTempBx[04] := SE1->E1_PARCELA
				aTempBx[05] := If(Day(SE1->E1_EMISSAO) < 10, "0", "") + AllTrim(Str(Day(SE1->E1_EMISSAO))) + "/" + ;
								If(Month(SE1->E1_EMISSAO) < 10, "0", "") + AllTrim(Str(Month(SE1->E1_EMISSAO))) + "/" +;
								AllTrim(Str(Year(SE1->E1_EMISSAO),4,0)) 			
			 	aTempBx[06] := If(Day(SE1->E1_VENCTO) < 10, "0", "") + AllTrim(Str(Day(SE1->E1_VENCTO))) + "/" + ;
								If(Month(SE1->E1_VENCTO) < 10, "0", "") + AllTrim(Str(Month(SE1->E1_VENCTO))) + "/" +;
								AllTrim(Str(Year(SE1->E1_VENCTO),4,0))							      									
				aTempBx[07] := AllTrim(StrTran(Transform(SE5->E5_VALPAG,"@E 9999999999.99"),',','.'))
				aTempBx[08] := AllTrim(StrTran(Transform(SE5->E5_DESC,"@E 9999999999.99"),',','.'))
				aTempBx[09] := AllTrim(StrTran(Transform(SE5->E5_JUROS+SE5->E5_MULTA,"@E 9999999999.99"),',','.'))	
			 	aTempBx[10] := If(Day(SE5->E5_DATA) < 10, "0", "") + AllTrim(Str(Day(SE5->E5_DATA))) + "/" + ;
								If(Month(SE5->E5_DATA) < 10, "0", "") + AllTrim(Str(Month(SE5->E5_DATA))) + "/" +;
								AllTrim(Str(Year(SE5->E5_DATA),4,0))							      									
				If SE1->E1_STATUS == "1" 
					aTempBx[11] := "N"
				Else
					aTempBx[11] := "S"					             
                EndIf
				aTempBx[12] := SE5->E5_NUMCHEQ
				aTempBx[13] := SE5->E5_BANCO
				aTempBx[14] := SE5->E5_AGENCIA
				aTempBx[15] := "R" 				

				GravaCab(aTempBx,aHeader3,nFileHandle)
	
				RecLock("SE5",.F.)
				SE5->E5_DTEXP := dDataBase()
				MsUnlock()
										
			EndIf

			SE1->(dbSkip())
		EndDo
    
	EndIf

	SE5->(dbSkip())
EndDo						


FClose(nFileHandle) // finaliza o arquivo de gravacao

MaFisSetLv(.F.) // Desabilita o calculo do livro fiscal 

Return .T. 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GravaCab  ³ Autor ³ Thiago Cachello       ³ Data ³ 15.02.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava informacoes no arquivo TXT.				            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GravaCab(aTemp,aHeader,nFileHandle)
Local cResCab     := ""	
Local nCount      := 0		

	For nCount := 1 To Len(aTemp)			
		// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		// ³ ajusta o tamanho para ser gravado no arquivo e concatena o sinal ; no final do campo				          ³
		// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	 
		cResCab := PadR(aTemp[nCount], aHeader[nCount][2]) + ";"                					
			  
		FWrite(nFileHandle, cResCab) // cabecalho do documento
	Next 		
					 
	FWrite(nFileHandle, Chr(13) + Chr(10)) // nova linha																

Return (.T.)